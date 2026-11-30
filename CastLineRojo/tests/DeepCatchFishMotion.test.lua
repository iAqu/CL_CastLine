local path = "src/ReplicatedStorage/Modules/DeepCatchFishMotion.lua"
local file = assert(io.open(path, "r"))
local Motion = assert(loadstring(file:read("*a")))()
file:close()

local fishDataFile = assert(io.open("src/ReplicatedFirst/Data/FishesData.lua", "r"))
local fish = assert(loadstring(fishDataFile:read("*a")))()
fishDataFile:close()

local valid = {
	ApproachStyle = "WideArc",
	ApproachPace = "Even",
	StruggleStyle = "Dive",
	SwimStyle = "Bank",
}
for field in valid do
	for _, invalid in { "Default", "Unknown", "", 3 } do
		local source = table.clone(valid)
		source[field] = invalid
		local resolved = Motion.Resolve(source)
		for key, value in valid do
			assert(resolved[key] == (if key == field then nil else value), key)
		end
	end
end
assert(next(Motion.Resolve(nil)) == nil and next(Motion.Resolve({})) == nil)
for id, style in { Fish_102 = "SteepRise", Fish_107 = "Straight", Fish_607 = "WideArc" } do
	assert(Motion.Resolve(fish[id]).ApproachStyle == style)
end
assert(next(Motion.Resolve({ ApproachStyle = "Default", POVProfile = "Unknown" })) == nil)
local counts = {}
for id, config in fish do
	local profile = Motion.Resolve(config)
	assert(profile.POVProfile == config.POVProfile, id)
	assert(profile.POVAmplitude == config.POVAmplitude and profile.POVTempo == config.POVTempo, id)
	counts[profile.POVProfile] = (counts[profile.POVProfile] or 0) + 1
	for index = 0, 120 do
		local progress = index / 120
		local remaining, side, vertical = Motion.SampleApproach(profile, progress, 1, 24)
		local mirroredRemaining, mirroredSide, mirroredVertical = Motion.SampleApproach(profile, progress, -1, 24)
		local roll, fov, lead = Motion.SampleCamera(profile, progress, 1)
		local mirroredRoll, mirroredFov, mirroredLead = Motion.SampleCamera(profile, progress, -1)
		assert(remaining == mirroredRemaining and side == -mirroredSide and vertical == mirroredVertical, id)
		assert(roll == -mirroredRoll and fov == mirroredFov and lead == mirroredLead, id)
		if index == 120 then
			assert(remaining == 0 and side == 0 and vertical == 0 and roll == 0 and fov == 0 and lead == 0, id)
		end
	end
end
for profile, count in { Seahorse = 4, Bottom = 13, Heavy = 17, Ray = 9, Dolphin = 5, Wave = 8,
	Paddle = 11, Jet = 4, Cruise = 13, Dart = 11, Reef = 36 } do
	assert(counts[profile] == count, profile)
end

local seahorse = Motion.Resolve(fish.Fish_102)
local function height(progress)
	local remaining, _, vertical = Motion.SampleApproach(seahorse, progress, 1, 24)
	return -24 * remaining / math.sqrt(2) + vertical
end
for _, rate in { 30, 60 } do
	local duration = 4.72
	for frame = 1, math.floor(rate * duration) do
		assert(height(frame / (rate * duration)) > height((frame - 1) / (rate * duration)), "Seahorse dipped")
	end
end
local function climbSpeed(progress)
	return (height(progress + 0.001) - height(progress - 0.001)) / 0.002
end
assert(climbSpeed(0.24) > climbSpeed(0.375) + 12)
assert(climbSpeed(0.52) > climbSpeed(0.375) + 12)

for _, pace in { "Even", "BurstGlide", "LateBurst" } do
	assert(Motion.Travel(pace, 0) == 0)
	assert(math.abs(Motion.Travel(pace, 1) - 1) < 1e-9)
	for index = 1, 100 do
		assert(Motion.Travel(pace, index / 100) > Motion.Travel(pace, (index - 1) / 100), pace)
	end
end
local function speed(pace, at)
	return (Motion.Travel(pace, at + 0.001) - Motion.Travel(pace, at - 0.001)) / 0.002
end
assert(speed("LateBurst", 0.9) > 2 * speed("LateBurst", 0.3))
assert(speed("BurstGlide", 0.25) > 4 * speed("BurstGlide", 0.5))
assert(speed("BurstGlide", 0.75) > 4 * speed("BurstGlide", 0.5))
for _, style in { "SteepRise", "Straight", "WideArc" } do
	local lateral, depth = Motion.ApproachOffset(style, 1, 0, 1, 24)
	assert(lateral == 0 and depth == 0, style)
end
local left = Motion.ApproachOffset("WideArc", 0.32, 0.68, -1, 24)
local right = Motion.ApproachOffset("WideArc", 0.32, 0.68, 1, 24)
assert(left == -right and right == 12)
assert(Motion.ApproachOffset("Straight", 0.19, 0.81, 1, 24) == 5.5)
assert(Motion.ApproachOffset("Straight", 0.47, 0.53, 1, 24) == -5.5)
assert(Motion.ApproachOffset("Straight", 0.80, 0.20, 1, 24) == 0)
local _, glide = Motion.ApproachOffset("SteepRise", 0.34, 0.70, 1, 24)
for _, peak in { 0.25, 0.50 } do
	local side, height = Motion.ApproachOffset("SteepRise", peak, 0.70, 1, 24)
	assert(side == 0 and math.abs(height - glide - 3.4) < 1e-8)
end

for _, style in { "Flutter", "SideThrash", "Dive" } do
	for index = 0, 300 do
		local forward, lateral, depth = Motion.Struggle(style, index / 60, 1)
		assert(forward ^ 2 + lateral ^ 2 + depth ^ 2 <= 1, style)
		local _, mirrored = Motion.Struggle(style, index / 60, -1)
		assert(lateral == -mirrored)
	end
end
local _, _, deepest = Motion.Struggle("Dive", 1.25 / 2, 1)
local _, _, recovered = Motion.Struggle("Dive", 1.25, 1)
assert(deepest < -0.3 and recovered == 0)

for _, style in { "Hover", "Sprint", "Bank" } do
	local roll, fov, lead = Motion.Camera(style, 1, 1)
	assert(roll == 0 and fov == 0 and lead == 0, style)
end
local sprintRoll, sprintFov = Motion.Camera("Sprint", 0.83, 1)
assert(sprintRoll == 0 and sprintFov > 7 and sprintFov <= 8)
local bankRoll = Motion.Camera("Bank", 0.5, 1)
assert(bankRoll == -Motion.Camera("Bank", 0.5, -1) and bankRoll == math.rad(9))
