local Run = game:GetService("RunService")
if not Run:IsStudio() or workspace:GetAttribute("StudioUseMockProfiles") ~= true then
	return
end

local RS = game:GetService("ReplicatedStorage")
local Knit = require(RS.Packages.Knit)
local Cast = require(RS.Modules.FishingCastSequence)
local Config = require(RS.Modules.FishingConfig)
local input = { UserInputType = Enum.UserInputType.Gamepad1, KeyCode = Enum.KeyCode.ButtonA }
local probe = Instance.new("Folder")
probe.Name = "FishingBacklightLiveProbe"
probe.Parent = workspace
local observed, firstReveal, samples, enabled, maxCenterError, lastLight, lastTapAt
local update = Cast.Update

function Cast:Update(now, dt)
	if probe:GetAttribute("Freeze") and self == observed and firstReveal then
		return
	end
	update(self, now, dt)
	if not self.destroyed then
		observed = self
	end
end

Run.Heartbeat:Connect(function()
	local sequence = observed
	if not sequence or sequence.destroyed then
		if lastLight then
			probe:SetAttribute("Cleaned", lastLight.anchor.Parent == nil and lastLight.billboard.Parent == nil)
		end
		probe:SetAttribute("ActivePhase", "None")
		return
	end
	local phase, now = sequence.phase, os.clock()
	local tutorial = sequence.options.tutorial == true
	probe:SetAttribute("Flow", if tutorial then "Intro" else "Fishing")
	probe:SetAttribute("ActivePhase", phase)
	local bite = sequence.bite
	local light = bite and bite.showcaseBacklight
	local reveal = sequence.gui.Enabled and sequence.gui.RevealInfo.Visible
	if light then
		if light ~= lastLight then
			firstReveal, lastLight = now, light
			samples, enabled, maxCenterError = 0, 0, 0
			probe:SetAttribute("FirstRotation", light.rotor.Rotation)
			probe:SetAttribute("Cleaned", nil)
		end
		local ray = light.rays[1]
		local loaded = not ray:IsA("ImageLabel") or ray.IsLoaded
		probe:SetAttribute("RayTextureLoaded", loaded)
		if samples == 0 then
			probe:SetAttribute("RayLoadedAtReveal", loaded)
		end
		local camera = workspace.CurrentCamera
		local fishPixel = camera:WorldToViewportPoint(bite.fish:GetBoundingBox().Position)
		local anchorPixel = camera:WorldToViewportPoint(light.anchor.Position)
		local centerError = (Vector2.new(fishPixel.X, fishPixel.Y) - Vector2.new(anchorPixel.X, anchorPixel.Y)).Magnitude
		maxCenterError = math.max(maxCenterError, centerError)
		samples += 1
		enabled += if light.billboard.Enabled then 1 else 0
		probe:SetAttribute("Enabled", light.billboard.Enabled)
		probe:SetAttribute("Fish", bite.fishConfig.DisplayName)
		probe:SetAttribute("Rarity", bite.fishConfig.Rarity)
		probe:SetAttribute("Exempt", light.billboard:GetAttribute("FishingBillboardExempt") == true)
		probe:SetAttribute("XYPixelsError", maxCenterError)
		probe:SetAttribute("FishDepth", fishPixel.Z)
		probe:SetAttribute("AnchorDepth", anchorPixel.Z)
		probe:SetAttribute("RevealVisible", reveal)
		probe:SetAttribute("Samples", samples)
		probe:SetAttribute("EnabledSamples", enabled)
		probe:SetAttribute("LastRotation", light.rotor.Rotation)
		probe:SetAttribute("RingCount", #light.rings)
		probe:SetAttribute("HeldSeconds", now - firstReveal)
	end
	if reveal and probe:GetAttribute("ExitRequested") then
		if tutorial then
			Knit.GetController("FishingIntroController"):HandleInput(input, false)
		else
			Knit.GetController("FishingController"):HandleFishingInput(input, false, true)
		end
		return
	end
	if not probe:GetAttribute("AutoInput") then
		return
	end
	if phase == "Preparing" then
		local target = sequence.options.meterStartsAt
		if target and workspace:GetServerTimeNow() >= target + 0.22 then
			if tutorial then
				Knit.GetController("FishingIntroController"):HandleInput(input, false)
			else
				Knit.GetController("FishingController"):HandleFishingInput(input, false, true)
			end
		end
	elseif phase == "Bite" or (bite and bite.timeline.deepCatch and phase == "Struggling") then
		if not lastTapAt or now - lastTapAt >= Config.DeepCatch.MinTapInterval + 0.018 then
			lastTapAt = now
			if tutorial then
				Knit.GetController("FishingIntroController"):HandleInput(input, false)
			else
				Knit.GetController("FishingController"):HandleFishingInput(input, false, true)
			end
		end
	end
end)
