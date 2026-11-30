local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Modules = ReplicatedStorage.Modules
local FishInventoryData = require(Modules.FishInventoryData)
local FishingSpotUtil = require(Modules.FishingSpotUtil)
local Gate = require(Modules.GameplayInputGate)
local ItemToolUtil = require(Modules.ItemToolUtil)
local Knit = require(ReplicatedStorage.Packages.Knit)
local Loading = require(ReplicatedFirst.LoadingAttributes)
local Onboarding = require(Modules.FishingOnboarding)
local PlotFishMotion = require(Modules.PlotFishMotion)
local PlotWorkspaceUtil = require(Modules.PlotWorkspaceUtil)
local View = require(Modules.FishingInstructionView)
local TutorialClickMask = require(Modules.TutorialClickMask)

local player = Players.LocalPlayer
local Controller = Knit.CreateController({ Name = "FishingOnboardingController" })
local ARROW_TEXTURE = "rbxassetid://94490357052336"
local TRAINING_PROMPT = `TRAIN TO LEVEL {Onboarding.TrainingLevel}`
local yellow = Color3.fromRGB(255, 205, 0)

local function fishUid(tool)
	local uid = ItemToolUtil.GetInstanceId(tool)
	return if uid and FishInventoryData[tool:GetAttribute(ItemToolUtil.ITEM_ID_ATTRIBUTE)] then uid else nil
end

local function createRoute(playerGui)
	local from = Instance.new("Attachment")
	from.Name, from.Parent = "FishingGuideFrom", Workspace.Terrain
	local target = Instance.new("Attachment")
	target.Name, target.Parent = "FishingGuideTarget", Workspace.Terrain
	local beam = Instance.new("Beam")
	beam.Name = "FishingGuideBeam"
	beam.Attachment0, beam.Attachment1 = from, target
	beam.FaceCamera, beam.Width0, beam.Width1 = true, 8, 8
	beam.Segments = 16
	beam.LightInfluence = 0
	beam.TextureMode, beam.TextureLength, beam.TextureSpeed = Enum.TextureMode.Static, 12, 1
	beam.Enabled, beam.Parent = false, from

	local marker = Instance.new("BillboardGui")
	marker.Name = "FishingGuideMarker"
	marker.AlwaysOnTop, marker.Enabled = true, false
	marker.Size = UDim2.fromOffset(48, 48)
	marker.Adornee, marker.Parent = target, playerGui
	local arrow = StarterGui.TitleGui.TrainingUpgradeTemplate.Holder.Arrow:Clone()
	arrow.Visible, arrow.Position, arrow.Size = true, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1)
	arrow.AnchorPoint, arrow.Rotation = Vector2.zero, 0
	arrow.TextScaled, arrow.TextColor3, arrow.Parent = true, yellow, marker
	return from, target, beam, marker
end

local function cloneWaterRaceRoute()
	local source = ReplicatedStorage:FindFirstChild("FishingGuideTemplate")
	local route = source and source:Clone()
	local holder = route and route:FindFirstChild("Beam Holder")
	local endpoint = route and route:FindFirstChild("Beam Part")
	local beam = holder and holder:FindFirstChildWhichIsA("Beam", true)
	if not holder or not endpoint or not holder:IsA("BasePart") or not endpoint:IsA("BasePart")
		or not beam or not beam.Attachment0 or not beam.Attachment0:IsDescendantOf(holder)
		or not beam.Attachment1 or not beam.Attachment1:IsDescendantOf(endpoint)
	then
		if route then
			route:Destroy()
		end
		return nil
	end
	route.Name = "FishingGuideRoute"
	route.Parent = Workspace
	beam.Enabled = false
	return route, holder, endpoint, beam
end

local function visible(target)
	if not target then
		return false
	end
	local parent = target
	while parent do
		if parent:IsA("GuiObject") and not parent.Visible then
			return false
		end
		if parent:IsA("ScreenGui") then
			return parent.Enabled
		end
		parent = parent.Parent
	end
	return false
end

local function findFishSlot(playerGui, uid)
	local backpack = playerGui:FindFirstChild("BackpackGui")
	local fallback
	if backpack then
		for _, reference in backpack:GetDescendants() do
			if reference.Name == "ToolReference" and reference:IsA("ObjectValue") and visible(reference.Parent) then
				local id = fishUid(reference.Value)
				if id == uid and id then
					return reference.Parent
				elseif id and not fallback then
					fallback = reference.Parent
				end
			end
		end
	end
	return fallback
end

local function hasFish(playerInventory)
	if not playerInventory then
		return false
	end
	for _, tool in playerInventory:GetChildren() do
		if fishUid(tool) then
			return true
		end
	end
	return false
end

function Controller:KnitStart()
	local playerGui = player:WaitForChild("PlayerGui")
	playerGui:WaitForChild("FishingSequenceGui")
	local shop = Knit.GetController("RodShopGuiController")
	local analytics = Knit.GetService("OnboardingAnalyticsService").GuidePresentation
	local observed = {}
	local function report(detail)
		if detail and not observed[detail] then
			observed[detail] = true
			analytics:Fire(detail)
		end
	end
	local gui, label, mask
	local from, target, beam, marker, waterRaceRoute
	local lastStage, trainAt
	local slot, nextSlotCheck

	local function clear()
		if gui then
			gui:Destroy()
			if waterRaceRoute then
				waterRaceRoute:Destroy()
			else
				marker:Destroy()
				from:Destroy()
				target:Destroy()
			end
			gui, mask = nil, nil
		end
	end

	local function hideRoute()
		beam.Enabled = false
		if marker then
			marker.Enabled = false
		end
	end

	RunService.RenderStepped:Connect(function()
		local stage = player:GetAttribute(Onboarding.StageAttribute)
		if not Onboarding.IsActiveStage(stage) then
			clear()
			return
		end
		if not gui then
			gui, label = View.CreateLabel(playerGui, "FishingOnboardingGui")
			gui.ScreenInsets, gui.ClipToDeviceSafeArea = Enum.ScreenInsets.None, false
			label.ZIndex = 3
			mask = TutorialClickMask.new(gui)
			waterRaceRoute, from, target, beam = cloneWaterRaceRoute()
			if not waterRaceRoute then
				from, target, beam, marker = createRoute(playerGui)
			else
				marker = nil
			end
			beam.Texture = ARROW_TEXTURE
			beam.Color = ColorSequence.new(Color3.new(1, 1, 1))
			beam.Transparency = NumberSequence.new(0)
		end
		local now = os.clock()
		if stage ~= lastStage then
			if lastStage == "PlaceFish" and stage == "Train" then
				trainAt = now + 1
			end
			lastStage = stage
			slot, nextSlotCheck = nil, 0
		end
		label.Visible = false
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if not root or not humanoid or humanoid.Health <= 0 or GuiService.MenuIsOpen
			or UserInputService:GetFocusedTextBox() or player:GetAttribute("FishingIntroActive")
			or player:GetAttribute(Loading.LOADING_SCREEN_DONE) ~= true or Gate.IsActive("Fishing")
		then
			hideRoute()
			mask:Clear()
			return
		end

		local plot = PlotWorkspaceUtil.getPlotBySlot(player:GetAttribute("PlotSlotId"))
		if not plot or plot:GetAttribute("OwnerUserId") ~= player.UserId then
			hideRoute()
			mask:Clear()
			return
		end

		local destination, message, detail, pointAt
		local labelY = 0.78
		local shopTarget, shopDetail
		if (stage == "RodReward" or stage == "FinalCatch") and shop.GetOnboardingTarget then
			shopTarget, shopDetail = shop:GetOnboardingTarget()
		end
		if shopTarget then
			detail = shopDetail
			labelY = 0.92
			if detail == "RodPurchasePrompt" then
				message = "BUY PARK ROD"
			elseif detail == "RodEquipPrompt" then
				message = "EQUIP PARK ROD"
			elseif detail == "RodShopClosePrompt" then
				message = "CLOSE THE ROD SHOP"
			end
			if message then
				pointAt = shopTarget
			end
		elseif player:GetAttribute("IsTraining") then
			if stage == "StopTraining" then
				message, detail, labelY = "PRESS STOP", "StopTrainingPrompt", 0.70
				local training = playerGui:FindFirstChild("TrainingGui")
				pointAt = training and training:FindFirstChild("StopButton")
			elseif stage == "Train" then
				message, detail = TRAINING_PROMPT, "TrainingPrompt"
			end
		elseif stage == "PlaceFish" and not Gate.IsActive("Popup") then
			local held = character:FindFirstChildOfClass("Tool")
			local boundary = PlotFishMotion.GetBoundary(plot)
			local worldBlocked = Gate.IsUiBlockingWorld()
			if fishUid(held) then
				report("FishHeld")
				if boundary and not worldBlocked then
					if PlotFishMotion.GetEntry(boundary, root, plot) then
						local input = UserInputService.PreferredInput
						message = if input == Enum.PreferredInput.Gamepad then "PRESS R2 TO PLACE"
							elseif input == Enum.PreferredInput.Touch then "TAP TO PLACE"
							else "CLICK TO PLACE"
						detail = "PlacementPrompt"
					else
						destination, message, detail = boundary, "PLACE YOUR FISH AT HOME", "PlacementRoute"
					end
				end
			else
				if now >= nextSlotCheck then
					slot = findFishSlot(playerGui, player:GetAttribute(Onboarding.FishAttribute))
					nextSlotCheck = now + 0.15
				end
				if visible(slot) then
					message, detail, labelY = "HOLD YOUR FISH", "HoldFishPrompt", 0.70
					pointAt = slot
				elseif hasFish(player:FindFirstChildOfClass("Backpack")) then
					if not worldBlocked then
						message, detail = "OPEN YOUR BACKPACK", "BackpackPrompt"
					end
				elseif not worldBlocked then
					message, detail = "CATCH A FISH TO PLACE", "ReplacementFishRoute"
					destination = FishingSpotUtil.GetStartPart(plot)
				end
			end
		elseif not Gate.IsUiBlockingWorld() then
			if stage == "FirstCatch" or stage == "FinalCatch" then
				message, detail = if stage == "FirstCatch" then "GO TO YOUR DOCK" else "CAST WITH YOUR NEW ROD",
					if stage == "FirstCatch" then "FirstDockRoute" else "FinalLessonRoute"
				destination = FishingSpotUtil.GetStartPart(plot)
			elseif stage == "RodReward" then
				message, destination, detail = "GET YOUR NEW ROD", plot:FindFirstChild("RodShopAnchor"), "RodShopRoute"
			elseif (stage == "Train" or stage == "StopTraining") and now >= (trainAt or 0) then
				message, destination = "TRAIN TO CATCH BIGGER FISH", plot:FindFirstChild("TrainingAnchor")
				detail = if stage == "Train" then "TrainingRoute" else "ResumeTrainingRoute"
			end
		end

		if destination and destination:IsA("BasePart") then
			local startPosition = root.Position
			local endPosition = destination.Position + Vector3.yAxis * 2.4
			local distance = (Vector2.new(startPosition.X, startPosition.Z)
				- Vector2.new(destination.Position.X, destination.Position.Z)).Magnitude
			if waterRaceRoute then
				-- Center the beam attachment while preserving its authored transform in the holder.
				local attachmentOffset = beam.Attachment0.WorldPosition - from.Position
				from.Position, target.Position = startPosition - attachmentOffset, endPosition
				beam.Enabled = distance > 4
			else
				from.WorldPosition, target.WorldPosition = startPosition, endPosition
				marker.StudsOffsetWorldSpace = Vector3.yAxis * (2.8 + math.sin(now * 5) * 0.35)
				beam.Enabled, marker.Enabled = distance > 4, true
			end
		else
			hideRoute()
		end
		mask:Update(if pointAt and pointAt:IsA("GuiObject") and pointAt.Interactable then pointAt else nil)
		if message then
			View.SetResponsiveTextLimit(label, 72)
			label.Text, label.TextColor3, label.Visible = message, yellow, true
			label.Position = UDim2.fromScale(0.5, labelY)
			report(detail)
		end
	end)
end

return Controller
