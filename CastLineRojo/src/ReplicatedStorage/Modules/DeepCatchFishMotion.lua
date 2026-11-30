local DeepCatchFishMotion = {}
local TAU = math.pi * 2
local Presets

local Options = {
	ApproachStyle = { SteepRise = true, Straight = true, WideArc = true },
	ApproachPace = { BurstGlide = true, LateBurst = true, Even = true },
	StruggleStyle = { Flutter = true, SideThrash = true, Dive = true },
	SwimStyle = { Hover = true, Sprint = true, Bank = true },
}

function DeepCatchFishMotion.Resolve(fish)
	local profile = {}
	if fish then
		for field, allowed in Options do
			local value = fish[field]
			if type(value) == "string" and allowed[value] then
				profile[field] = value
			end
		end
		if type(fish.POVProfile) == "string" and Presets[fish.POVProfile] then
			profile.POVProfile = fish.POVProfile
			local amplitude, tempo = fish.POVAmplitude, fish.POVTempo
			profile.POVAmplitude = if type(amplitude) == "number" and amplitude == amplitude
				then math.clamp(amplitude, 0.85, 1.15) else 1
			profile.POVTempo = if type(tempo) == "number" and tempo == tempo
				then math.clamp(tempo, 0.90, 1.10) else 1
		end
	end
	return profile
end

local function smoothstep(value)
	local alpha = math.clamp(value, 0, 1)
	return alpha * alpha * (3 - 2 * alpha)
end

function DeepCatchFishMotion.Travel(pace, progress)
	if pace == "BurstGlide" then
		-- Integrate two propulsion pulses. The fish keeps moving between them.
		return progress - 0.62 * math.sin(2 * TAU * progress) / (2 * TAU)
			+ 0.14 * math.sin(TAU * progress) / TAU
	elseif pace == "LateBurst" then
		return 0.45 * progress + 0.55 * progress ^ 3
	end
	return progress
end

local function stroke(progress, start, peak, finish)
	return smoothstep((progress - start) / (peak - start))
		* (1 - smoothstep((progress - peak) / (finish - peak)))
end

function DeepCatchFishMotion.ApproachOffset(style, progress, remaining, mirror, distance)
	local baseline = remaining * remaining * distance
	if style == "SteepRise" then
		local kicks = stroke(progress, 0.12, 0.25, 0.32) + stroke(progress, 0.37, 0.50, 0.60)
		return 0, -0.52 * baseline + 3.4 * kicks
	elseif style == "Straight" then
		local weave = smoothstep((progress - 0.03) / 0.16)
			- 2 * smoothstep((progress - 0.19) / 0.28) + smoothstep((progress - 0.47) / 0.28)
		return mirror * 5.5 * weave, 0.46 * baseline
	end
	return mirror * 12 * stroke(progress, -0.10, 0.32, 0.94), 0
end

function DeepCatchFishMotion.Struggle(style, elapsed, mirror)
	if style == "Flutter" then
		local phase = TAU * 2.7 * elapsed
		return 0.58, 0.20 * math.sin(phase) * mirror, 0, 0.32 * math.cos(phase) * mirror, 0
	elseif style == "SideThrash" then
		local phase = TAU * 1.65 * elapsed
		return 0.55, 0.73 * math.sin(phase) * mirror, 0, 0.85 * math.cos(phase) * mirror, 0
	end
	local phase = TAU * elapsed / 1.25
	local plunge = (0.5 - 0.5 * math.cos(phase)) ^ 2
	return 0.46 + 0.18 * plunge, 0.26 * math.sin(phase) * mirror, -0.38 * plunge,
		0.36 * plunge * mirror, -0.58 * math.sin(phase)
end

function DeepCatchFishMotion.Camera(style, progress, mirror)
	local fade = 1 - smoothstep((progress - 0.905) / 0.095)
	if style == "Hover" then
		return 0, 0, 0.8 * fade
	elseif style == "Sprint" then
		local boost = smoothstep((progress - 0.6) / 0.23) * fade
		return 0, 8 * boost, 0.85 * fade
	end
	local bank = smoothstep(progress / 0.33) * (1 - smoothstep((progress - 0.60) / 0.34))
	return math.rad(9) * mirror * bank, 0, 0.84 * fade
end

local function ease(progress, first, last)
	local t = math.clamp((progress - first) / (last - first), 0, 1)
	return t ^ 3 * (10 + t * (-15 + t * 6))
end

local function pulse(progress, first, peak, last)
	return ease(progress, first, peak) * (1 - ease(progress, peak, last))
end

local function propulsion(progress)
	return pulse(progress, 0.09, 0.22, 0.38) + pulse(progress, 0.40, 0.55, 0.76)
end

Presets = {
	Seahorse = {
		lead = 0.48,
		path = function(p, remaining, distance)
			local liftsRemaining = 2 - ease(p, 0.12, 0.36) - ease(p, 0.39, 0.65)
			return 0, -0.32 * distance * remaining ^ 2 - 2.4 * liftsRemaining
		end,
	},
	Bottom = {
		lead = 0.42,
		path = function(p, remaining, distance)
			return 0, -0.18 * distance * remaining ^ 2 - 3.5 * (1 - ease(p, 0.53, 0.92))
		end,
	},
	Heavy = {
		lead = 0.48,
		roll = 3,
		path = function(p)
			return 6 * pulse(p, -0.12, 0.43, 0.96), 0
		end,
	},
	Ray = {
		lead = 0.68,
		roll = 9,
		path = function(p)
			return 12 * pulse(p, -0.10, 0.32, 0.94), 0
		end,
	},
	Dolphin = {
		lead = 0.56,
		path = function(p)
			return 0, 4.5 * pulse(p, 0.03, 0.47, 0.94)
		end,
	},
	Wave = {
		lead = 0.54,
		path = function(p)
			return 3 * math.sin(TAU * 2 * p) * ease(p, 0, 0.09) * (1 - ease(p, 0.74, 0.94)), 0
		end,
	},
	Paddle = {
		lead = 0.44,
		path = function(p)
			local first, second = pulse(p, 0.04, 0.22, 0.42), pulse(p, 0.43, 0.61, 0.86)
			return 1.25 * (first - second), 0.9 * (first + second)
		end,
	},
	Jet = {
		pace = "BurstGlide",
		lead = 0.40,
		fov = function(p)
			return 5 * propulsion(p)
		end,
	},
	Cruise = {
		lead = 0.57,
		path = function(p, remaining, distance)
			return 5 * pulse(p, 0.23, 0.60, 0.95), 0.23 * distance * remaining ^ 2
		end,
	},
	Dart = {
		pace = "LateBurst",
		lead = 0.65,
		fov = function(p)
			return 8 * pulse(p, 0.58, 0.83, 1)
		end,
		path = function(p, remaining, distance)
			local weave = ease(p, 0.02, 0.21) - 2 * ease(p, 0.21, 0.49) + ease(p, 0.49, 0.77)
			return 5.5 * weave, 0.46 * distance * remaining ^ 2
		end,
	},
	Reef = {
		lead = 0.50,
		path = function(p)
			return 1.9 * pulse(p, 0.05, 0.23, 0.43) - 1.5 * pulse(p, 0.43, 0.57, 0.78), 0
		end,
	},
}

local function profileProgress(profile, progress)
	return progress + (profile.POVTempo - 1) * progress * (1 - progress)
end

function DeepCatchFishMotion.SampleApproach(profile, progress, mirror, distance)
	local preset = Presets[profile.POVProfile]
	local p = profileProgress(profile, progress)
	local remaining = 1 - DeepCatchFishMotion.Travel(preset.pace, p)
	local lateral, vertical = 0, 0
	if preset.path then
		lateral, vertical = preset.path(p, remaining, distance)
	end
	return remaining, lateral * mirror * profile.POVAmplitude, vertical * profile.POVAmplitude
end

function DeepCatchFishMotion.SampleCamera(profile, progress, mirror)
	local preset = Presets[profile.POVProfile]
	local p = profileProgress(profile, progress)
	local fade = 1 - ease(progress, 0.905, 1)
	local roll = if preset.roll then preset.roll * ease(p, 0, 0.33) * (1 - ease(p, 0.60, 0.94)) else 0
	local fov = if preset.fov then preset.fov(p) else 0
	return math.rad(roll * mirror) * profile.POVAmplitude * fade, fov * profile.POVAmplitude * fade, preset.lead * fade
end

return DeepCatchFishMotion
