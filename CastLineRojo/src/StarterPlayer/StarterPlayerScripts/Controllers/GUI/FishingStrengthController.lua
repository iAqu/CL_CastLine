local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local Modules = ReplicatedStorage.Modules
local Knit = require(ReplicatedStorage.Packages.Knit)
local Depth = require(Modules.FishingDepth)
local GameplayInputGate = require(Modules.GameplayInputGate)
local GuiAnimation = require(Modules.GuiAnimation)
local LoadingAttributes = require(ReplicatedFirst.LoadingAttributes)
local NotificationClient = require(Modules.NotificationClient)
local Onboarding = require(Modules.FishingOnboarding)
local NumberUtil = require(Modules.NumberUtil)

local data = ReplicatedFirst:WaitForChild("Data")
local Rods = require(data:WaitForChild("RodsData"))
local Zones = Depth.Sort(require(data:WaitForChild("ZonesData")))
local MINIMUM = Zones[1].MinDepth + Depth.Margin
local ADJUST_ACTION = "AdjustFishingStrength"
local player = Players.LocalPlayer

local Controller = Knit.CreateController({ Name = "FishingStrengthController" })

local function getStrength(): number?
	local level = player:GetAttribute("TrainingLevel")
	local rod = Rods[player:GetAttribute("EquippedRodId")]
	if type(level) == "number" and rod then
		return Depth.Strength(level, rod.StrengthBoost, player:GetAttribute("FishingStrengthOffset"))
	end
	return nil
end

local function isBusy(): boolean
	return player:GetAttribute("PlayerProfileReady") ~= true
		or player:GetAttribute(LoadingAttributes.LOADING_SCREEN_DONE) ~= true
		or player:GetAttribute("IsTraining") == true
		or player:GetAttribute("FishingIntroActive") == true
		or Onboarding.IsActiveStage(player:GetAttribute(Onboarding.StageAttribute))
		or GameplayInputGate.IsActive("Fishing")
		or GameplayInputGate.IsActive("Training")
end

function Controller:KnitStart()
	local playerGui = player:WaitForChild("PlayerGui")
	local gui = playerGui:WaitForChild("ThrowPowerGui", 10)
	if not gui or not gui:IsA("ScreenGui") then
		return
	end
	gui.Enabled = false
	local legacyClose = gui:FindFirstChild("ThrowPowerGuiController")
	if legacyClose and legacyClose:IsA("LocalScript") then
		-- The old listener waits for an Exit under Top. The panel now binds its actual close button.
		legacyClose.Enabled = false
	end

	local home = playerGui:WaitForChild("HomeGui")
	local bottom = home.BottomFrame
	local button = bottom.CurrencyFrame.Weight:FindFirstChild("ImageButton")
	if not button or not button:IsA("GuiButton") then
		warn("FishingStrengthController: the strength button is missing")
		return
	end
	local meter = gui.Meter
	local rail, fill, marker = meter.Bar, meter.Bar.Fill, meter.Bar.Marker
	local powerLabel, maxLabel = meter.Top.PowerLabel, meter.Top.MaxLabel
	local landingLabel = meter.Bottom.LandingLabel
	local closeButton = meter:FindFirstChild("0.5, 0.5")
	local service = Knit.GetService("FishingService")
	local open = false
	local strength, maximum
	local confirmed = Depth.NormalizeStrengthLimit(player:GetAttribute(Depth.StrengthLimitAttribute))
	local preview, pending, drag, key
	local requestGate = {}

	meter.Visible = false
	rail.Active, rail.Selectable = true, true

	local function render()
		if not open or not strength or not maximum then
			return
		end
		local choice = preview or pending or confirmed
		local target, zone = Depth.GetCastTarget(Zones, strength, choice)
		local fraction = if maximum > MINIMUM then (target - MINIMUM) / (maximum - MINIMUM) else 1
		fill.Size = UDim2.new(fraction, 0, fill.Size.Y.Scale, fill.Size.Y.Offset)
		marker.Position = UDim2.new(fraction, 0, marker.Position.Y.Scale, marker.Position.Y.Offset)
		powerLabel.Text = NumberUtil.FormatNumberWithComma(target)
		maxLabel.Visible = choice == 0
		landingLabel.Text = string.format('Lands in: <font color="#FFB746">%s</font>', zone.DisplayName)
	end

	local function close()
		if not open then
			return
		end
		open, drag, key, preview = false, nil, nil, nil
		ContextActionService:UnbindAction(ADJUST_ACTION)
		gui.Enabled, meter.Visible = false, false
		GuiAnimation.PopModal(gui)
	end

	local function refresh()
		strength = getStrength()
		maximum = strength and Depth.GetCastTarget(Zones, strength)
		if open and (isBusy() or not home.Enabled or not bottom.Visible or not bottom.Interactable or not maximum) then
			close()
		else
			render()
		end
	end

	local function submit()
		local nextLimit = preview
		preview = nil
		if nextLimit == nil or nextLimit == confirmed then
			render()
			return
		end
		pending = nextLimit
		GameplayInputGate.SetActive("Popup", requestGate, true)
		local function finish(result)
			if result and result.ok then
				confirmed = result.limit
			else
				confirmed = Depth.NormalizeStrengthLimit(player:GetAttribute(Depth.StrengthLimitAttribute))
			end
			pending = nil
			GameplayInputGate.SetActive("Popup", requestGate, false)
			render()
			if not (result and result.ok) then
				NotificationClient.RedNotify(result and result.message or "Couldn't change fishing strength.")
			end
		end
		service:SetStrengthLimit(nextLimit):andThen(finish):catch(function()
			finish(nil)
		end)
	end

	local function previewAt(x: number)
		if not maximum or rail.AbsoluteSize.X <= 0 then
			return
		end
		local fraction = math.clamp((x - rail.AbsolutePosition.X) / math.max(1, rail.AbsoluteSize.X - 1), 0, 1)
		local requested = math.round(MINIMUM + (maximum - MINIMUM) * fraction)
		preview = if requested == maximum then 0 else Depth.GetCastTarget(Zones, strength, requested)
		render()
	end

	local function previewStep(direction: number)
		if not maximum or maximum <= MINIMUM then
			return
		end
		local current = Depth.GetCastTarget(Zones, strength, confirmed)
		local step = math.max(1, math.round((maximum - MINIMUM) / 100))
		local requested = math.clamp(current + step * direction, MINIMUM, maximum)
		local target = Depth.GetCastTarget(Zones, strength, requested)
		if direction > 0 and target == current and current < maximum then
			for _, zone in Zones do
				local firstDepth = zone.MinDepth + Depth.Margin
				if firstDepth > current then
					target = firstDepth
					break
				end
			end
		end
		preview = if target == maximum then 0 else target
		render()
	end

	local function adjust(_actionName, state: Enum.UserInputState, input: InputObject)
		if not open or GuiService.MenuIsOpen or UserInputService:GetFocusedTextBox() then
			return Enum.ContextActionResult.Pass
		end
		if state == Enum.UserInputState.Begin and not pending and not drag and not key then
			key = input.KeyCode
			local toLeft = key == Enum.KeyCode.Left or key == Enum.KeyCode.DPadLeft
			previewStep(if toLeft then -1 else 1)
		elseif key == input.KeyCode and state == Enum.UserInputState.End then
			key = nil
			submit()
		elseif key == input.KeyCode and state == Enum.UserInputState.Cancel then
			key, preview = nil, nil
			render()
		end
		return Enum.ContextActionResult.Sink
	end

	button.Activated:Connect(function()
		if open then
			close()
			return
		end
		refresh()
		if not maximum or isBusy()
			or not GameplayInputGate.IsPlacementActionAllowed() or not GuiAnimation.IsAllPopupGuisClosed()
		then
			return
		end
		open = true
		gui.Enabled, meter.Visible = true, true
		GuiAnimation.PushModal(gui, rail, close)
		ContextActionService:BindActionAtPriority(ADJUST_ACTION, adjust, false, Enum.ContextActionPriority.High.Value,
			Enum.KeyCode.Left, Enum.KeyCode.Right, Enum.KeyCode.DPadLeft, Enum.KeyCode.DPadRight)
		render()
	end)

	if closeButton and closeButton:IsA("GuiButton") then
		closeButton.Activated:Connect(close)
	end

	UserInputService.InputBegan:Connect(function(input)
		if not open or pending or drag or key or maximum <= MINIMUM
			or (input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch)
		then
			return
		end
		local x, y = input.Position.X, input.Position.Y
		local position, size = rail.AbsolutePosition, rail.AbsoluteSize
		local verticalPadding = math.max(0, (44 - size.Y) / 2)
		local horizontalPadding = marker.AbsoluteSize.X / 2
		if closeButton then
			local origin, bounds = closeButton.AbsolutePosition, closeButton.AbsoluteSize
			if x >= origin.X and x <= origin.X + bounds.X and y >= origin.Y and y <= origin.Y + bounds.Y then
				return
			end
		end
		if x >= position.X - horizontalPadding and x <= position.X + size.X + horizontalPadding
			and y >= position.Y - verticalPadding and y <= position.Y + size.Y + verticalPadding
		then
			drag = input
			previewAt(x)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if drag and (input == drag or (drag.UserInputType == Enum.UserInputType.MouseButton1
			and input.UserInputType == Enum.UserInputType.MouseMovement))
		then
			previewAt(input.Position.X)
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input == drag or (drag and drag.UserInputType == Enum.UserInputType.MouseButton1
			and input.UserInputType == Enum.UserInputType.MouseButton1)
		then
			drag = nil
			if input.UserInputState == Enum.UserInputState.End then
				previewAt(input.Position.X)
				submit()
			else
				preview = nil
				render()
			end
		end
	end)

	for _, attribute in { "TrainingLevel", "EquippedRodId", "FishingStrengthOffset", "PlayerProfileReady",
		"FishingIntroActive", "IsTraining", Onboarding.StageAttribute } do
		player:GetAttributeChangedSignal(attribute):Connect(refresh)
	end
	player:GetAttributeChangedSignal(Depth.StrengthLimitAttribute):Connect(function()
		confirmed = Depth.NormalizeStrengthLimit(player:GetAttribute(Depth.StrengthLimitAttribute))
		render()
	end)
	home:GetPropertyChangedSignal("Enabled"):Connect(refresh)
	bottom:GetPropertyChangedSignal("Visible"):Connect(refresh)
	bottom:GetPropertyChangedSignal("Interactable"):Connect(refresh)
	gui:GetPropertyChangedSignal("Enabled"):Connect(function()
		if not gui.Enabled then
			close()
		end
	end)
	GameplayInputGate.ContextChanged:Connect(refresh)
	player.CharacterRemoving:Connect(close)
	GuiService.MenuOpened:Connect(close)
	UserInputService.WindowFocusReleased:Connect(close)
	UserInputService.TextBoxFocused:Connect(close)
end

return Controller
