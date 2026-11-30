local ContentProvider = game:GetService("ContentProvider")
local UserInputService = game:GetService("UserInputService")
local InstructionView = require(script.Parent.FishingInstructionView)

local FishingCatchMeter = {}
FishingCatchMeter.__index = FishingCatchMeter

local TAP_ICON = "rbxasset://textures/ui/Controls/TouchTapIcon.png"

function FishingCatchMeter.new(playerGui)
	local gui = playerGui:FindFirstChild("CastMeterGui_new")
	if not gui or not gui:IsA("ScreenGui") then
		warn("Fishing catch meter template CastMeterGui_new is missing")
		return nil
	end

	local holder = gui.Meter
	local bar, prompt = holder.Bar, holder.Prompt
	local marker = bar.Marker
	local gradient = assert(bar:FindFirstChildOfClass("UIGradient"), "CastMeterGui_new.Meter.Bar is missing its gradient")
	gui.Enabled = false

	local finger = InstructionView.CreateTapFinger(prompt, prompt.ZIndex + 1, TAP_ICON)
	finger.Name = "CatchTapFinger"
	finger.Position = UDim2.fromScale(0.5, -1.1)
	finger.Size = UDim2.fromScale(1, 2)
	finger.Visible = true
	local aspect = Instance.new("UIAspectRatioConstraint")
	aspect.DominantAxis = Enum.DominantAxis.Height
	aspect.Parent = finger
	local scale = Instance.new("UIScale")
	scale.Parent = finger
	task.spawn(function()
		ContentProvider:PreloadAsync({ finger })
	end)

	return setmetatable({
		gui = gui,
		marker = marker,
		markerX = marker.Position.X,
		gradient = gradient,
		prompt = prompt,
		originalPromptText = prompt.Text,
		finger = finger,
		fingerScale = scale,
	}, FishingCatchMeter)
end

function FishingCatchMeter:Update(visible, progress, now, prompt)
	if not visible then
		self.gui.Enabled = false
		self.visibleSince = nil
		return
	end

	local y = 1 - math.clamp(progress, 0, 1)
	self.marker.Position = UDim2.new(self.markerX.Scale, self.markerX.Offset, y, 0)
	self.gradient.Offset = Vector2.new(0, y - 0.5)

	local input = UserInputService.PreferredInput
	if prompt == "Hook" then
		self.prompt.Text = if input == Enum.PreferredInput.Gamepad then "PRESS A TO HOOK!"
			elseif input == Enum.PreferredInput.Touch then "TAP TO HOOK!"
			else "CLICK TO HOOK!"
	elseif prompt == "Surge" then
		self.prompt.Text = "HOLD ON!"
	else
		self.prompt.Text = if input == Enum.PreferredInput.Gamepad then "PRESS A REPEATEDLY!"
			elseif input == Enum.PreferredInput.Touch then "TAP FAST!"
			else "CLICK FAST!"
	end

	self.visibleSince = self.visibleSince or now
	local press = 0.5 - 0.5 * math.cos((now - self.visibleSince) * math.pi * 2 / 0.36)
	self.fingerScale.Scale = 1 - press * 0.15
	self.gui.Enabled = true
end

function FishingCatchMeter:Destroy()
	self.gui.Enabled = false
	self.prompt.Text = self.originalPromptText
	self.finger:Destroy()
end

return FishingCatchMeter
