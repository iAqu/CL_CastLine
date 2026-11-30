local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Knit = require(ReplicatedStorage.Packages.Knit)
local Constants = require(ReplicatedStorage.Modules.Constants)
local Progress = require(ReplicatedStorage.Modules.TrainingProgress)
local Config = require(ReplicatedStorage.Modules.TrainingConfig)
local Grip = require(ReplicatedStorage.Modules.TrainingGrip)
local Gate = require(ReplicatedStorage.Modules.GameplayInputGate)
local ButtonAnimation = require(ReplicatedStorage.Modules.ButtonAnimation)
local GuiAnimation = require(ReplicatedStorage.Modules.GuiAnimation)
local Loading = require(ReplicatedFirst.LoadingAttributes)
local Rods = require(ReplicatedFirst.Data.RodsData)
local NumberUtil = require(ReplicatedStorage.Modules.NumberUtil)
local Notification = require(ReplicatedStorage.Modules.NotificationClient)
local PlotUtil = require(ReplicatedStorage.Modules.PlotWorkspaceUtil)
local Feedback = require(ReplicatedStorage.Modules.TrainingFeedback)
local BonusView = require(ReplicatedStorage.Modules.TrainingBonusView)
local BonusTheme = require(ReplicatedStorage.Modules.TrainingBonusTheme)
local UIEffects = require(ReplicatedStorage.Modules.TrainingUIEffects)
local BackpackState = require(ReplicatedStorage.Modules.TrainingBackpackState)
local Presentation = require(ReplicatedStorage.Modules.TrainingPresentation)
local SoundHelper = require(ReplicatedStorage.Modules.SoundHelper)
local Items = require(ReplicatedFirst.Data.TrainingData)
local Levels = require(ReplicatedFirst.Data.TrainingLevelsData)
local Controller = Knit.CreateController({ Name = "TrainingController" })
local player = Players.LocalPlayer
local STOP_WIDTH, STOP_HEIGHT = 152, 48

local function createUpgradeDisplay(anchor)
	local models = ReplicatedStorage:FindFirstChild("Models")
	local pads = models and models:FindFirstChild("TrainingPads")
	local template = pads and pads:FindFirstChild("TrainingUgprade")
	if not template or not template:IsA("Model") then
		return nil
	end
	local model = template:Clone()
	if not model then
		return nil
	end
	model.Name = "TrainingUpgradeDisplay"
	for _, part in ipairs(model:GetDescendants()) do
		if part:IsA("BasePart") then
			part.Anchored, part.CanCollide, part.CanTouch, part.CanQuery = true, false, false, false
		end
	end
	-- The model and the thin scene marker both use local X as the vertical axis.
	local box, size = model:GetBoundingBox()
	local bottom = model:GetPivot():PointToObjectSpace(box.Position).X - size.X / 2
	model:PivotTo(anchor.CFrame * CFrame.new(anchor.Size.X / 2 - bottom, 0, 0))
	model.Parent = anchor
	return model
end

function Controller:GetSnapshot()
	return self._snapshot
end

function Controller:KnitStart()
	local connections, alive = {}, true
	local function listen(signal, callback)
		local connection = signal:Connect(callback)
		table.insert(connections, connection)
		return connection
	end
	local playerGui = player:WaitForChild("PlayerGui")
	local gui = playerGui:WaitForChild("TrainingGui", 15)
	if not gui then
		warn("TrainingController: install the TrainingGui prefab before playing")
		return
	end
	local titles = playerGui:WaitForChild("TitleGui")
	local titleTemplate = titles:WaitForChild("TrainingUpgradeTemplate", 15)
	if gui:GetAttribute("TrainingPrefabVersion") ~= 2 or not titleTemplate then
		warn("TrainingController: install version 2 training prefabs before playing")
		return
	end
	local xpBar = gui.XPBar
	local stopButton = gui.StopButton
	gui.Enabled = false
	gui.Info.Visible = false
	-- Keep the animation separate from the button size computed during layout.
	ButtonAnimation.SetUpPress(stopButton)
	stopButton.Visible = true
	stopButton.Active = true
	stopButton.Interactable = true
	stopButton.Selectable = true
	local stopAspect = stopButton:FindFirstChildOfClass("UIAspectRatioConstraint")
	if stopAspect then
		stopAspect.AspectRatio = STOP_WIDTH / STOP_HEIGHT
		stopAspect.DominantAxis = Enum.DominantAxis.Width
	end
	local effects = UIEffects.new(gui)
	local backpack = BackpackState.new(playerGui, function()
		return Gate.IsActive("Fishing") or player:GetAttribute("FishingIntroActive") == true
	end)
	listen(playerGui.ChildAdded, function(child)
		if child.Name == "BackpackGui" then
			backpack:Step()
		end
	end)
	local service = Knit.GetService("TrainingService")
	local snapshot, feedbackPrevious, boundPlot, boundAnchor, prompt, billboard, titleAnchor, priceTween
	local presentation, entryPlot, closedEntryId = nil, nil, 0
	local bonusView, pendingBonusId
	local pendingLevelUpStrength
	local levelFillEndsAt, pendingRep, liftSample
	local upgradeDisplay
	local allowed, allowedPending, fetching, upgrading, stopping = nil, false, false, false, false
	local fetchAt, elapsed = 0, 0
	local balance, affordable = 0, false
	local function getOwnedPlot()
		local plot = PlotUtil.getPlotBySlot(player:GetAttribute("PlotSlotId"))
		return if plot and plot:GetAttribute("OwnerUserId") == player.UserId then plot else nil
	end
	local function canTrain()
		local hatch = playerGui:FindFirstChild("EggHatchResultGui")
		local offline = playerGui:FindFirstChild("OfflineResultGui")
		return player:GetAttribute(Loading.LOADING_SCREEN_DONE) == true
			and not Gate.IsActive("Fishing")
			and not player:GetAttribute("FishingIntroActive")
			and not (hatch and hatch.Enabled)
			and not (offline and offline.Enabled)
			and GuiAnimation.IsAllPopupGuisClosed()
	end
	local function clearPresentation()
		presentation:Stop()
		entryPlot = nil
		pendingLevelUpStrength = nil
		levelFillEndsAt, pendingRep, liftSample = nil, nil, nil
		gui.Enabled = false
		Gate.SetActive("Training", self, false)
		backpack:SetActive(false)
		bonusView:Clear()
		effects:Clear()
	end
	local function pulsePrice(amount, duration)
		if not alive or not billboard or not billboard.Parent then
			return
		end
		if priceTween then
			priceTween:Cancel()
		end
		local scale = billboard.Holder.PriceHolder.Price.PulseScale
		scale.Scale = 1 + amount
		priceTween = TweenService:Create(
			scale,
			TweenInfo.new(duration, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out),
			{ Scale = 1 }
		)
		priceTween:Play()
	end
	local function refreshUpgrade()
		if not alive or not prompt or not billboard or not snapshot then
			return
		end
		local nextItem = Progress.GetNextEquipment(Items, snapshot.trainingId)
		prompt.Enabled = nextItem ~= nil and not upgrading and not Gate.IsActive("Fishing")
		local holder = billboard.Holder
		local price = holder.PriceHolder.Price
		price.Text = if nextItem then "$" .. NumberUtil.FormatItemPriceCompact(nextItem.Price) else "MAX"
		holder.Xp.Text = if nextItem
			then `+{NumberUtil.FormatNumberStartKWithDecimal(nextItem.XpPerRep * snapshot.multiplier, 1)} XP / rep`
			else `+{NumberUtil.FormatNumberStartKWithDecimal(snapshot.xpPerRep, 1)} XP / rep`
		local canAfford = nextItem ~= nil and balance >= nextItem.Price
		local first, second = Color3.fromRGB(255, 220, 90), Color3.fromRGB(240, 160, 20)
		if nextItem then
			first = if canAfford then Color3.fromRGB(152, 246, 72) else Color3.fromRGB(250, 75, 75)
			second = if canAfford then Color3.fromRGB(98, 204, 34) else Color3.fromRGB(195, 22, 22)
		end
		price.Gradient.Color = ColorSequence.new(first, second)
		holder.Arrow.Visible = canAfford
		if canAfford and not affordable then
			pulsePrice(0.25, 0.5)
		end
		affordable = canAfford
	end
	local cancelEntry
	local function flushLevelUp()
		if levelFillEndsAt or pendingLevelUpStrength == nil or not gui.Enabled or not presentation:PlayLevelUp() then
			return
		end
		local strength = pendingLevelUpStrength
		pendingLevelUpStrength = nil
		local character = player.Character
		local root = character and character:FindFirstChild("HumanoidRootPart")
		effects:LevelUp(strength, root)
	end
	local function showProgress(value, instant)
		xpBar.LevelLabel.Text = "Level " .. value.level
		xpBar.XPLabel.Text = if value.xpToNextLevel > 0
			then NumberUtil.FormatNumberStartKWithDecimal(value.xp, 1) .. "/" .. NumberUtil.FormatNumberStartKWithDecimal(
				value.xpToNextLevel,
				1
			)
			else "MAX"
		local ratio = if value.xpToNextLevel > 0 then math.clamp(value.xp / value.xpToNextLevel, 0, 1) else 1
		effects:SetFill(ratio, instant)
	end
	local function apply(value)
		if not alive or not value or (snapshot and value.revision <= snapshot.revision) then
			return
		end
		local rod = Rods[player:GetAttribute("EquippedRodId")]
		local change = Feedback.GetChanges(feedbackPrevious, value, Levels, rod and rod.StrengthBoost)
		local previousEntryId = feedbackPrevious and feedbackPrevious.entryId
		local instantFill = not value.active
			or not feedbackPrevious
			or not feedbackPrevious.active
			or value.level ~= feedbackPrevious.level
		feedbackPrevious = value
		snapshot = value
		self._snapshot = value
		if billboard then
			billboard.Enabled = not value.active
		end
		local id = value.entryId
		local presentedId = presentation:GetEntryId()
		if presentedId and presentedId ~= id then
			clearPresentation()
			presentedId = nil
		end
		if id and id > closedEntryId then
			if value.active and presentedId == id then
				presentation:Confirm(id)
				backpack:SetActive(true)
			elseif not presentedId then
				local character = player.Character
				local root = character and character:FindFirstChild("HumanoidRootPart")
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				local plot = getOwnedPlot()
				if not value.active and canTrain() and plot and root and humanoid and humanoid.Health > 0 then
					entryPlot = plot
					Gate.SetActive("Training", self, true)
					presentation:Begin(id, character, root, humanoid)
				else
					cancelEntry(id)
				end
			end
		end
		if change.levels > 0 and id and id == presentedId and id == previousEntryId then
			pendingLevelUpStrength = (pendingLevelUpStrength or 0) + change.strength
			if gui.Enabled and not levelFillEndsAt then
				levelFillEndsAt = os.clock() + 0.15
				effects:SetFill(1, false, 0.15)
			end
		end
		if not levelFillEndsAt then
			showProgress(value, instantFill)
			flushLevelUp()
		end
		if gui.Enabled and change.xp > 0 then
			local boosted = value.bonusActive and value.bonusActive.endsAt > workspace:GetServerTimeNow()
			pendingRep = {
				xp = change.xp + (if pendingRep then pendingRep.xp else 0),
				accent = if boosted then BonusTheme.Accent else nil,
				deadline = if pendingRep then pendingRep.deadline else os.clock() + 0.12,
			}
		end
		refreshUpgrade()
	end
	local function flushTimedFeedback(now, root, peak)
		if pendingRep and (peak or now >= pendingRep.deadline) then
			effects:Rep(pendingRep.xp, root, pendingRep.accent)
			pendingRep = nil
		end
		if levelFillEndsAt and now >= levelFillEndsAt then
			levelFillEndsAt = nil
			showProgress(snapshot, true)
			flushLevelUp()
		end
	end
	cancelEntry = function(id)
		closedEntryId = math.max(closedEntryId, id)
		if presentation:GetEntryId() == id then
			clearPresentation()
		end
		service:ResolveEntry(id, false):andThen(apply):catch(function()
			warn("TrainingController: could not cancel training entry")
		end)
	end
	bonusView = BonusView.new(gui, stopButton, function(offerId)
		local offer = snapshot and snapshot.bonusOffer
		if stopping or pendingBonusId == offerId or not gui.Enabled or not offer or offer.id ~= offerId
			or offer.expiresAt <= workspace:GetServerTimeNow()
		then
			return
		end
		pendingBonusId = offerId
		service:ClaimBonus(offerId):andThen(apply):catch(function()
			warn("TrainingController: could not claim training bonus")
		end):finally(function()
			if pendingBonusId == offerId then
				pendingBonusId = nil
			end
		end)
		return true
	end, function(endsAt)
		local character = player.Character
		effects:Bonus(character and character:FindFirstChild("HumanoidRootPart"), endsAt)
		SoundHelper.PlaySound(Constants.SoundRes.GUI_BUTTON_CLICK)
	end)
	local function canKeepEntry()
		return canTrain() and entryPlot ~= nil and getOwnedPlot() == entryPlot
	end
	presentation = Presentation.new(playerGui, function(id)
		if not canKeepEntry() then
			cancelEntry(id)
			return
		end
		service:ResolveEntry(id, true):andThen(apply):catch(function()
			if presentation:GetEntryId() == id then
				cancelEntry(id)
			end
		end)
	end, function()
		if canKeepEntry() then
			gui.Enabled = true
		else
			cancelEntry(presentation:GetEntryId())
		end
	end, cancelEntry, flushLevelUp)
	local function bindPlot()
		local plot = getOwnedPlot()
		local anchor = plot and plot:FindFirstChild("TrainingUpgradeAnchor")
		if anchor and not anchor:IsA("BasePart") then
			anchor = nil
		end
		if upgradeDisplay and (not anchor or upgradeDisplay.Parent ~= anchor) then
			upgradeDisplay:Destroy()
			upgradeDisplay = nil
		end
		if anchor and not upgradeDisplay then
			upgradeDisplay = createUpgradeDisplay(anchor)
		end
		if boundPlot == plot and boundAnchor == anchor and (not anchor or (prompt and prompt.Parent == anchor)) then
			return
		end
		effects:Clear()
		feedbackPrevious = nil
		if priceTween then
			priceTween:Cancel()
			priceTween = nil
		end
		if prompt then
			prompt:Destroy()
		end
		if billboard then
			billboard:Destroy()
		end
		if titleAnchor then
			titleAnchor:Destroy()
		end
		boundPlot, boundAnchor, prompt, billboard, affordable = plot, anchor, nil, nil, false
		titleAnchor = nil
		if not anchor then
			return
		end
		prompt = gui.Templates.UpgradePrompt:Clone()
		prompt.Name = "TrainingUpgradePrompt"
		prompt.ActionText = "UPGRADE"
		prompt.ObjectText = ""
		prompt:SetAttribute("StudsOffsetWorldSpace", Vector3.new(0, 2, 0))
		prompt:SetAttribute("ActionTextStrokeScale", 0.08)
		prompt.Parent = anchor
		billboard = titleTemplate:Clone()
		billboard.Name = "TrainingUpgradeTitle"
		-- Keep the reference's world height stable on the rotated, thin scene marker.
		titleAnchor = gui.Templates.UpgradeTitleAnchor:Clone()
		titleAnchor.Position = anchor.CFrame:VectorToObjectSpace(billboard.StudsOffsetWorldSpace)
		titleAnchor.Parent = anchor
		billboard.StudsOffsetWorldSpace = Vector3.zero
		billboard.Adornee = titleAnchor
		billboard.Enabled = snapshot == nil or not snapshot.active
		billboard.Parent = anchor
		prompt.Triggered:Connect(function()
			if upgrading or not snapshot or Gate.IsActive("Fishing") then
				return
			end
			upgrading = true
			SoundHelper.PlaySound(Constants.SoundRes.GUI_BUTTON_CLICK)
			refreshUpgrade()
			service
				:Upgrade(snapshot.trainingId)
				:andThen(function(result)
					if result and result.ok then
						apply(result.state)
						SoundHelper.PlayCashRegister()
						if billboard then
							pulsePrice(0.3, 0.6)
						end
						Notification.GreenNotify("Training equipment upgraded!")
					else
						Notification.RedNotify(result and result.message or "Could not upgrade training.")
					end
				end)
				:catch(function()
					Notification.RedNotify("Could not upgrade training. Please try again.")
				end)
				:finally(function()
					upgrading = false
					refreshUpgrade()
				end)
		end)
		refreshUpgrade()
	end
	local function requestStop(jump)
		if stopping or not snapshot or not snapshot.active then
			return
		end
		stopping = true
		local character = player.Character
		service
			:Stop()
			:andThen(function(value)
				apply(value)
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				if
					jump
					and value
					and not value.active
					and character == player.Character
					and humanoid
					and humanoid.Health > 0
				then
					humanoid.Jump = true
					humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end)
			:catch(function()
				Notification.RedNotify("Could not stop training. Please try again.")
			end)
			:finally(function()
				stopping = false
			end)
	end
	listen(stopButton.Activated, function()
		requestStop(false)
	end)
	listen(UserInputService.JumpRequest, function()
		if bonusView.button and GuiService.SelectedObject == bonusView.button
			and string.match(UserInputService:GetLastInputType().Name, "^Gamepad")
		then
			return
		end
		if not Gate.IsUiBlockingWorld() then
			local entryId = presentation:GetEntryId()
			if entryId and snapshot and not snapshot.active then
				cancelEntry(entryId)
			else
				requestStop(true)
			end
		end
	end)
	local deathConnection
	local function clearCharacter()
		local entryId = presentation:GetEntryId()
		if entryId then
			cancelEntry(entryId)
		end
		feedbackPrevious = nil
		if deathConnection then
			deathConnection:Disconnect()
			deathConnection = nil
		end
	end
	local function bindCharacter(character)
		clearCharacter()
		local humanoid = character:WaitForChild("Humanoid", 10)
		if alive and humanoid and character == player.Character then
			deathConnection = humanoid.Died:Connect(clearCharacter)
		end
	end
	listen(player.CharacterRemoving, clearCharacter)
	listen(player.CharacterAdded, bindCharacter)
	local function checkEntry()
		local entryId = presentation:GetEntryId()
		if entryId and not canKeepEntry() then
			cancelEntry(entryId)
		end
	end
	listen(player:GetAttributeChangedSignal("PlotSlotId"), checkEntry)
	listen(Gate.ContextChanged, function(contextName)
		if contextName == "Fishing" then
			checkEntry()
		end
	end)
	if player.Character then
		task.spawn(bindCharacter, player.Character)
	end
	gui.Destroying:Connect(function()
		alive = false
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
		clearCharacter()
		self._snapshot = nil
		backpack:Destroy()
		Gate.SetActive("Training", self, false)
		service:SetAllowed(false):catch(function()
			warn("TrainingController: could not stop training after UI removal")
		end)
		if upgradeDisplay then
			upgradeDisplay:Destroy()
			upgradeDisplay = nil
		end
		if prompt then
			prompt:Destroy()
		end
		if billboard then
			billboard:Destroy()
		end
		if titleAnchor then
			titleAnchor:Destroy()
		end
		if priceTween then
			priceTween:Cancel()
		end
	end)
	listen(service.Changed, apply)
	listen(RunService.PreRender, function()
		effects:UpdateBonusCharacter()
		for _, other in ipairs(Players:GetPlayers()) do
			if other.Character then
				Grip.Update(other.Character)
			end
		end
		if not gui.Enabled or not snapshot or not snapshot.active then
			liftSample = nil
			return
		end
		local now = os.clock()
		local character = player.Character
		local root = character and character:FindFirstChild("HumanoidRootPart")
		local barbell = character and character:FindFirstChild("TrainingBarbell")
		local handle = barbell and barbell:IsA("Model") and barbell.PrimaryPart
		local peak = false
		if handle and root and root:IsA("BasePart") then
			local height = root.CFrame:PointToObjectSpace(handle.Position).Y / character:GetScale()
			if not liftSample or liftSample.handle ~= handle then
				liftSample = { handle = handle, previous = height, low = height, peakAt = -math.huge }
			end
			local sample = liftSample
			local delta = height - sample.previous
			sample.previous = height
			if delta < -0.004 and sample.rising then
				sample.rising, sample.low = false, height
				if now - sample.peakAt >= 0.14 then
					sample.peakAt, peak = now, true
					effects:RepImpact(barbell)
				end
			elseif delta > 0.004 and height - sample.low >= 0.12 then
				sample.rising = true
			elseif not sample.rising then
				sample.low = math.min(sample.low, height)
			end
		else
			liftSample = nil
		end
		flushTimedFeedback(now, root, peak)
	end)
	listen(Knit.GetService("PlayerDataService").WinsChanged, function(value)
		balance = value
		refreshUpgrade()
	end)
	task.spawn(function()
		local cash = player:WaitForChild("leaderstats"):WaitForChild("💵Cash")
		if not alive then
			return
		end
		balance = cash.Value
		listen(cash:GetPropertyChangedSignal("Value"), function()
			balance = cash.Value
			refreshUpgrade()
		end)
		refreshUpgrade()
	end)
	listen(RunService.Heartbeat, function(dt)
		elapsed += dt
		if elapsed < Config.ScanInterval then
			return
		end
		elapsed = 0
		backpack:Step()
		local now = os.clock()
		local size = gui.Effects.AbsoluteSize
		local width = math.min(size.X - 32, math.max(320, math.min(720, size.X * 0.46)))
		local height = math.clamp(width / 12.3, 32, 44)
		xpBar.Size = UDim2.fromOffset(width, height)
		local controlScale = BonusView.GetScale(size.Y)
		local stopHeight = math.round(STOP_HEIGHT * controlScale)
		local stopBottom = math.min(size.Y * 0.86, size.Y * 0.965 - height - 10)
		stopButton.Size = UDim2.fromOffset(math.round(STOP_WIDTH * controlScale), stopHeight)
		stopButton.Position = UDim2.new(0.5, 0, 0, stopBottom)
		if gui.Enabled and snapshot and snapshot.active and snapshot.entryId == presentation:GetEntryId() then
			bonusView:Update(snapshot.bonusOffer, snapshot.bonusActive, workspace:GetServerTimeNow(),
				not stopping and pendingBonusId == nil, controlScale)
		end
		if billboard then
			billboard.Holder.Arrow.Position =
				UDim2.fromScale(0.5, if affordable then math.sin(now * 5) * 0.05 + 1.02 else 1.02)
			billboard.Holder.PriceHolder.BreathScale.Scale = if affordable then math.sin(now * 3.2) * 0.04 + 1 else 1
		end
		if not snapshot and not fetching and now >= fetchAt then
			fetching = true
			service
				:GetState()
				:andThen(apply)
				:catch(function()
					warn("TrainingController: training state unavailable; retrying")
				end)
				:finally(function()
					fetching, fetchAt = false, os.clock() + 2
				end)
		end
		checkEntry()
		local permit = snapshot ~= nil and canTrain()
		if permit ~= allowed and not allowedPending then
			allowedPending = true
			service
				:SetAllowed(permit)
				:andThen(function(ok)
					if ok then
						allowed = permit
					end
				end)
				:catch(function()
					allowed = nil
				end)
				:finally(function()
					allowedPending = false
				end)
		end
		bindPlot()
	end)
end

return Controller
