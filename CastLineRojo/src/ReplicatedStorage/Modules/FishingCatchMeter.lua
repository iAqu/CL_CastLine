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
	local edge = Instance.new("UIStroke")
	edge.Name, edge.ApplyStrokeMode = "CatchFeedback", Enum.ApplyStrokeMode.Border
	edge.Transparency, edge.Parent = 1, bar
	local promptScale = prompt:FindFirstChildOfClass("UIScale") or Instance.new("UIScale")
	local ownsPromptScale = promptScale.Parent == nil
	promptScale.Parent = prompt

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
		originalPromptVisible = prompt.Visible,
		promptScale = promptScale,
		originalPromptScale = promptScale.Scale,
		ownsPromptScale = ownsPromptScale,
		edge = edge,
		finger = finger,
		fingerScale = scale,
	}, FishingCatchMeter)
end

function FishingCatchMeter:Update(visible, progress, now, prompt, pullAt, caughtAt, escapedAt)
	local won = caughtAt and now - caughtAt < 0.15
	local lost = escapedAt and now - escapedAt < 0.18
	if not visible and not won and not lost then
		self.gui.Enabled = false
		self.visibleSince = nil
		self.lastPrompt, self.promptAt = nil, nil
		self.prompt.Visible = self.originalPromptVisible
		self.promptScale.Scale = self.originalPromptScale
		self.edge.Transparency = 1
		return
	end

	progress = if won then 1 else progress
	local y = 1 - math.clamp(progress, 0, 1)
	self.marker.Position = UDim2.new(self.markerX.Scale, self.markerX.Offset, y, 0)
	self.gradient.Offset = Vector2.new(0, y - 0.5)

	local input = UserInputService.PreferredInput
	if not self.promptAt or self.lastPrompt ~= prompt then
		self.lastPrompt, self.promptAt = prompt, now
	end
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
	self.prompt.Visible = visible and not won and not lost
	local promptTime = math.clamp((now - self.promptAt) / 0.14, 0, 1)
	self.promptScale.Scale = self.originalPromptScale
		* (1 + (if prompt == "Hook" then 0.13 else 0) * math.sin(math.pi * promptTime))
	local pull = if pullAt then 1 - math.clamp((now - pullAt) / 0.11, 0, 1) else 0
	local warning = if prompt == "Surge" then 1 - math.clamp((now - self.promptAt) / 0.20, 0, 1) else 0
	local terminal = if won then 1 - (now - caughtAt) / 0.15 elseif lost then 1 - (now - escapedAt) / 0.18 else 0
	self.edge.Color = if lost then Color3.fromRGB(255, 110, 110)
		elseif won then Color3.fromRGB(195, 255, 124)
		elseif warning > 0 then Color3.fromRGB(255, 191, 68)
		else Color3.fromRGB(227, 255, 255)
	local intensity = math.max(pull, warning, terminal)
	self.edge.Thickness = 2 + 2 * intensity
	self.edge.Transparency = 1 - 0.8 * intensity
	self.gui.Enabled = true
end

function FishingCatchMeter:Destroy()
	self.gui.Enabled = false
	self.prompt.Text = self.originalPromptText
	self.prompt.Visible = self.originalPromptVisible
	self.promptScale.Scale = self.originalPromptScale
	if self.ownsPromptScale then
		self.promptScale:Destroy()
	end
	self.edge:Destroy()
	self.finger:Destroy()
end

return FishingCatchMeter
