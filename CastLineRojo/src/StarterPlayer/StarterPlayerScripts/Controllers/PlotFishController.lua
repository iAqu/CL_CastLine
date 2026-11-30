local ContextActionService = game:GetService("ContextActionService")
local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local FishInventoryData = require(ReplicatedStorage.Modules.FishInventoryData)
local FishTitleUtil = require(ReplicatedStorage.Modules.FishTitleUtil)
local FishingCatchCard = require(ReplicatedStorage.Modules.FishingCatchCard)
local FishingWaterEffects = require(ReplicatedStorage.Modules.FishingWaterEffects)
local Knit = require(ReplicatedStorage.Packages.Knit)
local FishAnimationController = require(ReplicatedStorage.Modules.FishAnimationController)
local GameplayInputGate = require(ReplicatedStorage.Modules.GameplayInputGate)
local DropVFXUtil = require(ReplicatedStorage.Modules.DropVFXUtil)
local ItemTitlePositionUtil = require(ReplicatedStorage.Modules.ItemTitlePositionUtil)
local ItemToolUtil = require(ReplicatedStorage.Modules.ItemToolUtil)
local MutationDataUtil = require(ReplicatedStorage.Modules.MutationDataUtil)
local MutationVisualUtil = require(ReplicatedStorage.Modules.MutationVisualUtil)
local NotificationClient = require(ReplicatedStorage.Modules.NotificationClient)
local PlotFullGui = require(ReplicatedStorage.Modules.PlotFullGui)
local PlotFishIncome = require(ReplicatedStorage.Modules.PlotFishIncome)
local PlotUpgradeData = require(ReplicatedStorage.Modules.PlotUpgradeData)
local PlotFishMotion = require(ReplicatedStorage.Modules.PlotFishMotion)
local PlotWorkspaceUtil = require(ReplicatedStorage.Modules.PlotWorkspaceUtil)

local LOCAL_PLAYER = Players.LocalPlayer
local TITLE_HOME_HEIGHT_OFFSET = 2
local DISPLAY_RECHECK_SECONDS = 0.25
local GAMEPAD_PLACE_ACTION = "PlacePlotFish"

local PlotFishController = Knit.CreateController({ Name = "PlotFishController" })

local function setDisplayPartProperties(model: Model)
	for _, descendant in ipairs(model:GetDescendants()) do
		if descendant:IsA("BasePart") then
			descendant.Anchored = true
			descendant.CanCollide = false
			descendant.CanTouch = false
			descendant.CanQuery = false
		end
	end
end

local function makeMarker(name: string): Part
	local part = Instance.new("Part")
	part.Name = name
	part.Anchored = true
	part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
	part.CastShadow = false
	part.Transparency = 1
	return part
end

local function createPreview(): Part
	local marker = makeMarker("FishEntryPreview")
	marker.Size = Vector3.new(0.04, 1.5, 1.5)
	marker.Shape = Enum.PartType.Cylinder
	marker.Material = Enum.Material.Neon
	marker.Color = Color3.fromRGB(136, 235, 255)
	marker.Parent = Workspace
	return marker
end

local function splash(position: Vector3)
	local effects = ReplicatedStorage:FindFirstChild("VFX")
	local fishing = effects and effects:FindFirstChild("Fishing")
	local template = fishing and fishing:FindFirstChild("Splash")
	if not template or not template:IsA("BasePart") then
		warn("PlotFishController: VFX.Fishing.Splash is missing")
		return
	end
	local part = template:Clone()
	part.Anchored = true
	part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
	part.CFrame = CFrame.new(position)
	part.Parent = Workspace
	for _, descendant in part:GetDescendants() do
		if descendant:IsA("ParticleEmitter") then
			descendant.Enabled = false
			descendant:Emit(math.max(1, math.floor((descendant:GetAttribute("BurstCount") or 1) * 0.6)))
		end
	end
	Debris:AddItem(part, 2)
end

local function getHeldTool(): Tool?
	local character = LOCAL_PLAYER.Character
	return character and character:FindFirstChildOfClass("Tool")
end

local function getCarriedFish(uid: string): Tool?
	local held = getHeldTool()
	if ItemToolUtil.GetInstanceId(held) == uid then
		return held
	end
	local backpack = LOCAL_PLAYER:FindFirstChildOfClass("Backpack")
	local tool = backpack and backpack:FindFirstChild("Item_" .. uid)
	return if tool and tool:IsA("Tool") and ItemToolUtil.GetInstanceId(tool) == uid then tool else nil
end

local function getHeldFishPivot(tool: Tool): CFrame?
	local handle = tool:FindFirstChild("Handle")
	local offset = tool:GetAttribute(ItemToolUtil.VISUAL_PIVOT_OFFSET_ATTRIBUTE)
	if handle and handle:IsA("BasePart") and typeof(offset) == "CFrame" then
		return handle.CFrame * offset
	end
	return nil
end

local function getRoot(): BasePart?
	local character = LOCAL_PLAYER.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local root = character and character:FindFirstChild("HumanoidRootPart")
	return if humanoid and humanoid.Health > 0 and root and root:IsA("BasePart") then root else nil
end

function PlotFishController:KnitStart()
	local service = Knit.GetService("PlotFishService")
	local upgradeService = Knit.GetService("PlotUpgradeService")
	local plotRoot
	local displays = {}
	local placements, ripples = {}, {}
	local preview = createPreview()
	local requestInFlight = false
	local closeFullGui
	local catchCard, catchUid, replicationDeadline
	local outsideHintedTool

	local function clearCatch()
		catchUid, replicationDeadline = nil, nil
		if catchCard then
			catchCard:Hide()
		end
	end

	local function updateCatchCard()
		if not catchUid then
			return
		end
		local tool = getCarriedFish(catchUid)
		if not tool then
			if not replicationDeadline or os.clock() >= replicationDeadline then
				clearCatch()
			end
			return
		end
		replicationDeadline = nil
		local item = FishInventoryData[tool:GetAttribute(ItemToolUtil.ITEM_ID_ATTRIBUTE)]
		if not item then
			clearCatch()
			return
		end
		if not GameplayInputGate.IsPlacementActionAllowed() then
			catchCard:Hide()
			return
		end
		local mutationId = MutationDataUtil.NormalizeMutationId(tool:GetAttribute(ItemToolUtil.MUTATION_ID_ATTRIBUTE))
		local mutation = MutationDataUtil.GetConfig(mutationId)
		local name = if mutation then mutation.DisplayName .. " " .. item.DisplayName else item.DisplayName
		local rate = PlotFishIncome.GetCpsPrice(
			item,
			MutationDataUtil.GetEarnCashRate(mutationId),
			LOCAL_PLAYER:GetAttribute(PlotFishIncome.BEST_CPS_ATTRIBUTE),
			tool:GetAttribute(ItemToolUtil.WEIGHT_ATTRIBUTE)
		) * (LOCAL_PLAYER:GetAttribute(PlotFishIncome.MULTIPLIER_ATTRIBUTE) or 1)
		catchCard:Show(name, rate, requestInFlight)
	end

	LOCAL_PLAYER.CharacterRemoving:Connect(function()
		clearCatch()
		outsideHintedTool = nil
		table.clear(placements)
		if closeFullGui then
			closeFullGui()
			closeFullGui = nil
		end
	end)
	GameplayInputGate.ContextChanged:Connect(function(context)
		if context == "Fishing" and GameplayInputGate.IsActive("Fishing") then
			clearCatch()
		else
			task.defer(updateCatchCard)
		end
	end)
	UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function()
		if catchCard then
			catchCard:UpdateFocus()
		end
	end)

	local function request(callback, fallback: string, onSuccess, onRejected, onFinished)
		if requestInFlight then
			return
		end
		requestInFlight = true
		updateCatchCard()
		callback()
			:andThen(function(response)
				if response and response.ok then
					if onSuccess then
						onSuccess(response)
					end
				elseif not onRejected or not onRejected(response) then
					NotificationClient.RedNotify((response and response.message) or fallback)
				end
			end)
			:catch(function()
				NotificationClient.RedNotify(fallback)
			end)
			:finally(function()
				requestInFlight = false
				if onFinished then
					onFinished()
				end
				updateCatchCard()
			end)
	end

	local function getLocalPlot(): Instance?
		local slot = LOCAL_PLAYER:GetAttribute("PlotSlotId")
		local plot = plotRoot and typeof(slot) == "number" and plotRoot:FindFirstChild("Plot_" .. tostring(slot))
		return if plot and plot:GetAttribute("OwnerUserId") == LOCAL_PLAYER.UserId then plot else nil
	end

	local function getPlacement(tool)
		local uid = ItemToolUtil.GetInstanceId(tool)
		if not uid or not GameplayInputGate.IsPlacementActionAllowed() then
			return nil
		end
		local plot = getLocalPlot()
		local boundary = plot and PlotFishMotion.GetBoundary(plot)
		local root = getRoot()
		if not boundary or not root then
			return nil
		end
		local entry = PlotFishMotion.GetEntry(boundary, root)
		if not entry then
			return nil, nil, nil, nil, true
		end
		local folder = plot:FindFirstChild(PlotFishMotion.FOLDER_NAME)
		local occupied = {}
		if folder and folder:GetAttribute("OwnerUserId") == LOCAL_PLAYER.UserId then
			for _, fish in folder:GetChildren() do
				local slot = fish:GetAttribute("Slot")
				if typeof(slot) == "number" then
					occupied[slot] = true
				end
			end
		end
		local emptySlot
		for slot = 1, PlotUpgradeData.GetCapacity(LOCAL_PLAYER:GetAttribute("PlotUpgradeLevel")) do
			if not occupied[slot] then
				emptySlot = slot
				break
			end
		end
		return uid, boundary, entry, emptySlot
	end

	local function requestPlacement(uid, callback, fallback, onSuccess, onRejected)
		if requestInFlight then
			return
		end
		local held = getHeldTool()
		local tool = if held and ItemToolUtil.GetInstanceId(held) == uid then held else nil
		local character = LOCAL_PLAYER.Character
		local placement = {
			plot = getLocalPlot(),
			expires = Workspace:GetServerTimeNow() + 4,
			tool = tool,
			origin = if tool then getHeldFishPivot(tool) else nil,
		}
		placements[uid] = placement
		request(callback, fallback, function(response)
			if placements[uid] == placement and typeof(response.position) == "Vector3" then
				placement.position = response.position
				placement.expires = Workspace:GetServerTimeNow() + 2
			end
			if onSuccess then
				onSuccess(response)
			end
		end, function(response)
			return character ~= LOCAL_PLAYER.Character or (onRejected and onRejected(response))
		end, function()
			if placements[uid] == placement and not placement.position then
				placements[uid] = nil
			end
		end)
	end

	local function showFull(uid, full)
		if not getCarriedFish(uid) or not GameplayInputGate.IsPlacementActionAllowed() then
			return false
		end
		local plot = getLocalPlot()
		local boundary = plot and PlotFishMotion.GetBoundary(plot)
		local root = getRoot()
		local canExpand = boundary and root and PlotFishMotion.GetEntry(boundary, root, plot)
		local function expand()
			request(function()
				return upgradeService:RequestUpgrade(full.level, true)
			end, "Could not upgrade your plot.", function(response)
				NotificationClient.GreenNotify("Plot upgraded! " .. response.capacity .. " fish slots")
			end)
		end
		closeFullGui = PlotFullGui.Open(full, function()
			requestPlacement(uid, function()
				return service:RequestSwap(uid, full.swap.uid, full.swap.rate)
			end, "Could not swap fish.", function()
				if catchUid == uid then
					clearCatch()
				end
				NotificationClient.GreenNotify("Fish swapped!")
			end)
		end, if canExpand then expand else nil, function()
			local myFish = Knit.GetController("MyFishGuiController")
			if myFish.Open then
				myFish.Open()
			end
		end)
		return closeFullGui ~= nil
	end

	local function place(uid, fromUI)
		requestPlacement(
			uid,
			function()
				return if fromUI then service:RequestPlaceFromUI(uid) else service:RequestPlace(uid)
			end,
			"Could not place this fish.",
			function()
				if catchUid == uid then
					clearCatch()
				end
				NotificationClient.GreenNotify("Fish placed!")
			end,
			function(response)
				return response and response.full and showFull(uid, response.full)
			end
		)
	end

	function self.ShowCatch(uid: string)
		if not catchCard then
			local playerGui = LOCAL_PLAYER:FindFirstChildOfClass("PlayerGui")
			local template = playerGui and playerGui:FindFirstChild("ConfirmGui")
			if not template then
				return
			end
			catchCard = FishingCatchCard.new(template, function()
				if catchUid and not requestInFlight and GameplayInputGate.IsPlacementActionAllowed() then
					place(catchUid, true)
				end
			end, function()
				if not requestInFlight then
					clearCatch()
				end
			end)
		end
		catchUid, replicationDeadline = uid, os.clock() + 2
		updateCatchCard()
	end

	local function tryPlace(): boolean
		local held = getHeldTool()
		local uid, _, _, _, outside = getPlacement(held)
		if not uid then
			if outside and not requestInFlight and outsideHintedTool ~= held then
				outsideHintedTool = held
				NotificationClient.WhiteNotify("Return to your plot to place fish by hand.")
			end
			return outside == true
		end
		place(uid, false)
		return true
	end

	local function addDisplay(fish, plot, boundary, ownerId, now, entry)
		if not fish:IsA("Configuration") then
			return
		end
		local weight, itemId = fish:GetAttribute("Weight"), fish:GetAttribute("ItemId")
		local item = typeof(itemId) == "string" and FishInventoryData[itemId]
		local started = fish:GetAttribute("StartedAt")
		local move = PlotFishMotion.Decode(fish:GetAttribute(PlotFishMotion.MOVE_ATTRIBUTE))
		if not item or typeof(weight) ~= "number" or typeof(started) ~= "number" or not move then
			return
		end
		local mutationId = MutationDataUtil.NormalizeMutationId(fish:GetAttribute("MutationId"))
		local geometry = PlotFishMotion.GetGeometry(item, weight, boundary)
		if not geometry then
			return
		end
		local model = geometry.template:Clone()
		model.Name = "PlotFish_" .. fish.Name
		model:ScaleTo(model:GetScale() * geometry.scale)
		setDisplayPartProperties(model)
		local bodyToPivot = model.PrimaryPart.CFrame:ToObjectSpace(model:GetPivot())
		local floatPhase = PlotFishMotion.GetFloatPhase(fish.Name)
		local pose = PlotFishMotion.Sample(boundary, geometry.height, move, now, floatPhase)
		if entry then
			placements[fish.Name] = nil
			entry.started = now
			if entry.origin then
				local startBody = entry.origin * bodyToPivot:Inverse()
				entry.arc = PlotFishMotion.CreateThrow(boundary, startBody, entry.position, geometry.bottom)
			end
			entry.ring = preview:Clone()
			entry.ring.Name = "FishEntryRing"
			entry.ring.CFrame = CFrame.new(entry.position) * boundary.CFrame.Rotation * CFrame.Angles(0, 0, math.pi * 0.5)
			entry.ring.Transparency = 0.35
			entry.ring.Parent = plot
			pose = if entry.arc then entry.arc.origin
				else PlotFishMotion.SampleEntry(boundary, entry.position, pose, geometry.radius, geometry.bottom, 0)
		end
		model:PivotTo(pose * bodyToPivot)
		if ownerId == LOCAL_PLAYER.UserId then
			local outline = Instance.new("Highlight")
			outline.Name = "PlotFishOutline"
			outline.Adornee = model
			outline.FillTransparency = 1
			outline.OutlineColor = Color3.new(0, 0, 0)
			outline.OutlineTransparency = 0
			outline.DepthMode = Enum.HighlightDepthMode.Occluded
			outline.Parent = model
		end
		model.Parent = plot

		MutationVisualUtil.Apply(model, mutationId, geometry.template.Name)
		if item.IsRareReward == 1 then
			DropVFXUtil.AttachRarityPointLight(model, item.Rarity)
		end
		local titleAnchor = makeMarker("FishTitleAnchor")
		titleAnchor.Size = Vector3.new(0.1, 0.1, 0.1)
		titleAnchor.Position = pose.Position
		titleAnchor.Parent = model
		local titleGui = StarterGui:FindFirstChild("TitleGui")
		local owner = Players:GetPlayerByUserId(ownerId)
		local title, playIncome = FishTitleUtil.Create(titleGui, item, mutationId, owner, weight, true, entry ~= nil)
		if title then
			title.Enabled = true
			title.Adornee = titleAnchor
			title.Parent = titleAnchor
			ItemTitlePositionUtil.ApplyBottomOffset(title, model, TITLE_HOME_HEIGHT_OFFSET)
		end

		local display = {
			boundary = boundary,
			uprightSwimmer = geometry.uprightSwimmer,
			bodyToPivot = bodyToPivot,
			model = model,
			ownerId = ownerId,
			mutationId = mutationId,
			height = geometry.height,
			radius = geometry.radius,
			bottom = geometry.bottom,
			entry = entry,
			playIncome = playIncome,
			floatPhase = floatPhase,
			move = move,
			started = started,
		}
		displays[fish] = display
		display.moveChanged = fish:GetAttributeChangedSignal(PlotFishMotion.MOVE_ATTRIBUTE):Connect(function()
			local updated = PlotFishMotion.Decode(fish:GetAttribute(PlotFishMotion.MOVE_ATTRIBUTE))
			if updated then
				display.move = updated
			end
		end)
	end

	local function removeDisplay(fish: Instance)
		local display = displays[fish]
		if display then
			displays[fish] = nil
			display.moveChanged:Disconnect()
			if display.animation then
				display.animation:Destroy()
			end
			if display.entry then
				display.entry.ring:Destroy()
			end
			display.model:Destroy()
		end
	end

	local function reconcileDisplays(now)
		local areas = Workspace:FindFirstChild("Areas")
		plotRoot = areas and areas:FindFirstChild("Plot")
		local present = {}
		for _, plot in if plotRoot then plotRoot:GetChildren() else {} do
			if not PlotWorkspaceUtil.isValidPlot(plot) then
				continue
			end
			local folder = plot:FindFirstChild(PlotFishMotion.FOLDER_NAME)
			local ownerId = plot:GetAttribute("OwnerUserId")
			local boundary = PlotFishMotion.GetBoundary(plot)
			if not boundary or not folder or typeof(ownerId) ~= "number"
				or ownerId == 0 or folder:GetAttribute("OwnerUserId") ~= ownerId
			then
				continue
			end
			for _, fish in folder:GetChildren() do
				present[fish] = true
				local display = displays[fish]
				if display and (display.boundary ~= boundary or display.ownerId ~= ownerId
					or display.model.Parent ~= plot
					or display.mutationId ~= MutationDataUtil.NormalizeMutationId(fish:GetAttribute("MutationId")))
				then
					removeDisplay(fish)
					display = nil
				end
				local placement = if ownerId == LOCAL_PLAYER.UserId then placements[fish.Name] else nil
				if not display and (not placement or placement.plot ~= plot) then
					addDisplay(fish, plot, boundary, ownerId, now)
				end
			end
		end
		for fish in displays do
			if not present[fish] then
				removeDisplay(fish)
			end
		end
	end

	UserInputService.InputBegan:Connect(function(input, processed)
		if
			not processed
			and input.UserInputType == Enum.UserInputType.MouseButton1
			and UserInputService.PreferredInput ~= Enum.PreferredInput.Touch
		then
			tryPlace()
		end
	end)
	UserInputService.TouchTapInWorld:Connect(function(_, processed)
		if not processed then
			tryPlace()
		end
	end)
	ContextActionService:BindActionAtPriority(GAMEPAD_PLACE_ACTION, function(_, state)
		if state == Enum.UserInputState.Begin and tryPlace() then
			return Enum.ContextActionResult.Sink
		end
		return Enum.ContextActionResult.Pass
	end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.ButtonR2)

	task.spawn(function()
		while LOCAL_PLAYER.Parent do
			reconcileDisplays(Workspace:GetServerTimeNow())
			updateCatchCard()
			task.wait(DISPLAY_RECHECK_SECONDS)
		end
	end)

	RunService.RenderStepped:Connect(function()
		local now = Workspace:GetServerTimeNow()
		local held = getHeldTool()
		if held ~= outsideHintedTool then
			outsideHintedTool = nil
		end
		for uid, placement in placements do
			if now >= placement.expires then
				placements[uid] = nil
			elseif held and held == placement.tool then
				placement.origin = getHeldFishPivot(held) or placement.origin
			elseif placement.position then
				local plot = placement.plot
				local ownerId = LOCAL_PLAYER.UserId
				local folder = plot and plot:IsDescendantOf(Workspace) and plot:FindFirstChild(PlotFishMotion.FOLDER_NAME)
				if folder and folder:GetAttribute("OwnerUserId") == ownerId and plot:GetAttribute("OwnerUserId") == ownerId then
					local fish = folder:FindFirstChild(uid)
					local boundary = PlotFishMotion.GetBoundary(plot)
					if fish and boundary and not displays[fish] then
						addDisplay(fish, plot, boundary, ownerId, now, placement)
					end
				end
			end
		end
		for index = #ripples, 1, -1 do
			local ripple = ripples[index]
			if FishingWaterEffects.UpdateRipple(ripple, now, ripple.position.Y) then
				ripple.part:Destroy()
				table.remove(ripples, index)
			end
		end
		for _, display in displays do
			local pose, swimWeight = PlotFishMotion.Sample(display.boundary, display.height, display.move, now, display.floatPhase)
			local bank, kick = PlotFishMotion.SwimAccent(display.move, now)
			local entry = display.entry
			if entry then
				local elapsed = now - entry.started
				local contact = if entry.arc then entry.arc.duration else PlotFishMotion.ENTRY_CONTACT
				local settleElapsed = elapsed - contact + PlotFishMotion.ENTRY_CONTACT
				local squeeze = math.clamp(elapsed / contact, 0, 1)
				entry.ring.Size = Vector3.new(0.04, 1.5 - squeeze * 1.0, 1.5 - squeeze * 1.0)
				entry.ring.Transparency = 0.35 + squeeze * 0.65
				if elapsed >= contact and not entry.splashed then
					entry.splashed = true
					splash(entry.position)
					FishingWaterEffects.Ripple({
						folder = Workspace,
						ripples = ripples,
					}, now, entry.position, 0.55, now, entry.position.Y)
					if display.playIncome then
						display.playIncome()
					end
				end
				if settleElapsed >= PlotFishMotion.ENTRY_DURATION then
					entry.ring:Destroy()
					display.entry = nil
				elseif entry.arc and elapsed < contact then
					pose = PlotFishMotion.SampleThrow(entry.arc, pose.Rotation, elapsed)
					bank = 0
				else
					pose = PlotFishMotion.SampleEntry(display.boundary, entry.position, pose, display.radius, display.bottom, settleElapsed)
					kick = math.max(kick, math.sin(math.pi * math.clamp((elapsed - contact) / 0.25, 0, 1)))
					bank *= math.clamp((elapsed - contact) / (PlotFishMotion.ENTRY_DURATION - PlotFishMotion.ENTRY_CONTACT), 0, 1)
				end
			end
			display.model:PivotTo(PlotFishMotion.DisplayPose(pose, bank, display.uprightSwimmer) * display.bodyToPivot)
			if not display.animation then
				display.animation = FishAnimationController.new(display.model, display.started, nil, "SwimLoop")
			end
			display.animation:Update("Holding", display.started, now, nil, math.min(1, swimWeight + 0.35 * kick))
		end

		if not held then
			if preview.Transparency ~= 1 then
				preview.Transparency = 1
			end
			return
		end
		local _, boundary, entry, slot = getPlacement(held)
		local item = held and FishInventoryData[held:GetAttribute(ItemToolUtil.ITEM_ID_ATTRIBUTE)]
		local weight = held and held:GetAttribute(ItemToolUtil.WEIGHT_ATTRIBUTE)
		local geometry = boundary
			and slot
			and item
			and typeof(weight) == "number"
			and PlotFishMotion.GetGeometry(item, weight, boundary)
		preview.Transparency = if geometry then 0.28 else 1
		if geometry then
			local point = PlotFishMotion.GetSurfacePoint(boundary, entry)
			preview.CFrame = CFrame.new(point) * boundary.CFrame.Rotation * CFrame.Angles(0, 0, math.pi * 0.5)
		end
	end)
end

return PlotFishController
