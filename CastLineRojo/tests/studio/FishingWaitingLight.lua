-- Studio Client. Check the settled light at the cast's frame boundaries.
local storage = game:GetService("ReplicatedStorage")
local Cast = require(storage.Modules.FishingCastSequence)
local Config = require(storage.Modules.FishingConfig)
local Water = require(storage.Modules.WaterSurfaceUtil)
local Effects = require(storage.Modules.FishingWaterEffects)
local folder = Instance.new("Folder")
folder.Name, folder.Parent = "FishingWaitingLightValidation", workspace

local top = assert(Water.GetWaterTop())
local surface = Vector3.new(top.Position.X, assert(Water.GetWaterSurfaceY(top)), top.Position.Z)
local underwater = { CFrame = CFrame.new(surface - Vector3.yAxis * 15) }
local above = { CFrame = CFrame.new(surface + Vector3.yAxis * 2) }
local endAt = 10

local function create(depth)
	local container = Instance.new("Folder")
	container.Parent = folder
	return setmetatable({
		folder = container,
		forward = Vector3.zAxis,
		fishingDepth = depth,
		landedAt = 8,
		diveTime = 2,
		phase = "Waiting",
		_waterTarget = function() return surface end,
	}, Cast)
end

local function carrier(owner)
	return owner.folder:FindFirstChild("FishingWaitingLight")
end

local function assertClear(owner)
	assert(#owner.folder:GetChildren() == 0, "Water lights remained")
end

local function peakOpacity(beam)
	local opacity = 0
	for _, key in beam.Transparency.Keypoints do
		opacity = math.max(opacity, 1 - key.Value)
	end
	return opacity
end

local function measure(owner, shortest, longest)
	assert(#owner.folder:GetChildren() == 1, "The settled light should be the only light group")
	local part = assert(carrier(owner), "Settled light is missing")
	local count, coreCount, opacity, coreOpacity = 0, 0, 0, 0
	local cores = {}
	for _, child in part:GetChildren() do
		if child:IsA("Beam") and child.Name == "WaterLightCore" then
			assert(child.Attachment0 and not cores[child.Attachment0], "Light core had a missing or shared start")
			cores[child.Attachment0] = child
			coreCount += 1
		end
	end
	local color, width
	for _, beam in part:GetChildren() do
		if beam:IsA("Beam") and beam.Name ~= "WaterLightCore" then
			count += 1
			assert(beam.Texture == Config.WaitingLight.SoftMask, "Beam is missing its soft edges")
			assert(beam.TextureMode == Enum.TextureMode.Stretch and beam.TextureLength == 1 and beam.TextureSpeed == 0,
				"Soft mask should stretch once without scrolling")
			local core = assert(cores[beam.Attachment0], "Shaft is missing its core")
			assert(core.Attachment1 == beam.Attachment1 and core.Texture == "", "Light core was not coaxial or solid")
			for _, property in { "Width0", "Width1" } do
				assert(math.abs(core[property] / beam[property] - 0.55) < 0.001, "Light core taper or width is wrong")
			end
			local keys, softKeys = core.Transparency.Keypoints, beam.Transparency.Keypoints
			assert(#keys == #softKeys and keys[1].Value == 1 and keys[#keys].Value == 1, "Core ends did not feather")
			for index, key in keys do
				assert(key.Time == softKeys[index].Time, "Core and soft edge did not share the fade profile")
			end
			local origin, finish = beam.Attachment0.WorldPosition, beam.Attachment1.WorldPosition
			assert(origin.Y < surface.Y and finish.Y < origin.Y, "Beam did not shine down from underwater")
			if shortest then
				local length = (origin - finish).Magnitude
				assert(length >= shortest - 0.001 and length <= longest + 0.001, "Beam length is out of range")
			end
			opacity = math.max(opacity, peakOpacity(beam))
			coreOpacity = math.max(coreOpacity, peakOpacity(core))
			color, width = beam.Color.Keypoints[1].Value, beam.Width1
		end
	end
	assert(count == 3 and coreCount == count, "Each water light group should contain three paired shafts")
	return { count = count, opacity = opacity, coreOpacity = coreOpacity, color = color, width = width }
end

local ok, result = xpcall(function()
	local shallow, middle, deep = create(8), create(3300), create(6856)
	shallow.waitingLightSeed = 1234
	middle.bite = { timeline = { phase = "Settling", deepCatch = true } }
	for _, owner in { shallow, middle, deep } do
		owner:_updateWaitingLight(endAt - 1, above)
		assertClear(owner)
		owner:_updateWaitingLight(endAt - 0.5, underwater)
		assertClear(owner)
		owner:_updateWaitingLight(endAt - 0.01, underwater)
		assertClear(owner)
		owner:_updateWaitingLight(endAt, underwater)
		local initial = measure(owner)
		assert(initial.opacity <= 0.001 and initial.coreOpacity <= 0.001, "Settled group did not begin transparent")
		owner:_updateWaitingLight(endAt + 0.125, underwater)
		local halfway = measure(owner)
		assert(halfway.opacity > 0 and halfway.coreOpacity > 0, "Settled group did not fade in")
		owner:_updateWaitingLight(endAt + 0.26, underwater)
		local full = measure(owner)
		assert(math.abs(halfway.opacity / full.opacity - 0.5) < 0.01
			and math.abs(halfway.coreOpacity / full.coreOpacity - 0.5) < 0.01, "Settled layers faded in at different rates")
	end

	local a, b, c = measure(shallow, 46, 54), measure(middle, 38, 54),
		measure(deep, 38, 46)
	assert(a.width < b.width and b.width < c.width, "Depth did not widen the settled beams")
	assert(a.color.G > b.color.G and b.color.G > c.color.G, "Depth did not shift the beam color")
	assert(a.opacity > b.opacity and b.opacity > c.opacity and c.opacity >= 0.20, "Deep beams became too faint")
	assert(math.abs(a.opacity - 0.49 * 0.85) < 0.001 and math.abs(c.opacity - 0.38 * 0.85) < 0.001,
		"Soft edges did not reach the intended opacity")
	assert(a.coreOpacity > b.coreOpacity and b.coreOpacity > c.coreOpacity and math.abs(a.coreOpacity - 0.19) < 0.001
		and math.abs(c.coreOpacity - 0.17) < 0.001, "Core opacity did not blend with depth")

	local anchor = carrier(shallow).Position
	local originalShafts = shallow.waitingLight.shafts
	assert((anchor - (surface - Vector3.yAxis * shallow.fishingDepth)).Magnitude < 0.002, "Wrong settled anchor")
	local nextCast = create(shallow.fishingDepth)
	nextCast.waitingLightSeed = 5678
	nextCast:_updateWaitingLight(endAt, underwater)
	local changedPosition, changedLength, changedSway = false, false, false
	for index, original in ipairs(originalShafts) do
		local nextShaft = nextCast.waitingLight.shafts[index]
		changedPosition = changedPosition or (original.top - nextShaft.top).Magnitude > 0.001
		changedLength = changedLength
			or math.abs((original.bottom - original.top).Magnitude - (nextShaft.bottom - nextShaft.top).Magnitude) > 0.001
		changedSway = changedSway or original.swaySpeed ~= nextShaft.swaySpeed
			or original.swayPhase ~= nextShaft.swayPhase or original.swayDistance ~= nextShaft.swayDistance
	end
	assert(changedPosition and changedLength and changedSway, "A new cast did not vary all three beam properties")
	shallow.bite = { timeline = { phase = "Approaching" } }
	for _, phase in { "Approaching", "Holding", "Nibbling" } do
		shallow.phase, shallow.bite.timeline.phase = phase, phase
		shallow:_updateWaitingLight(endAt + 1, underwater)
		assert(carrier(shallow).Position == anchor, "Light anchor moved during approach")
	end
	shallow.phase, shallow.bite.timeline.phase = "Bite", "Bite"
	shallow:_updateWaitingLight(endAt + 2, underwater)
	shallow:_updateWaitingLight(endAt + 2.10, underwater)
	local fading = measure(shallow)
	assert(math.abs(fading.opacity / a.opacity - 0.5) < 0.01
		and math.abs(fading.coreOpacity / a.coreOpacity - 0.5) < 0.01, "Settled layers faded out at different rates")
	shallow:_updateWaitingLight(endAt + 2.21, underwater)
	assertClear(shallow)
	shallow.phase, shallow.bite.timeline.phase = "Escaped", "Escaped"
	shallow:_updateWaitingLight(endAt + 3, underwater)
	assertClear(shallow)
	shallow.phase, shallow.bite.timeline.phase = "Waiting", "Waiting"
	shallow:_updateWaitingLight(endAt + 3.1, underwater)
	shallow:_updateWaitingLight(endAt + 3.4, underwater)
	assert(measure(shallow).opacity > 0, "Retry did not restore the settled light")
	assert(carrier(shallow).Position == anchor, "Retry moved the settled anchor")
	for index, original in ipairs(originalShafts) do
		local restored = shallow.waitingLight.shafts[index]
		assert(restored.top == original.top and restored.bottom == original.bottom, "Retry changed the beam layout")
		assert(restored.swaySpeed == original.swaySpeed and restored.swayPhase == original.swayPhase
			and restored.swayDistance == original.swayDistance, "Retry changed the beam sway")
	end
	shallow.phase = "Reeling"
	shallow:_updateWaitingLight(endAt + 3.41, underwater)
	assertClear(shallow)

	local contact = Config.GetDeepCatchContactTime()
	local entranceTime = contact - 0.01
	deep.phase = "Approaching"
	deep.bite = { timeline = {
		phase = "Approaching",
		deepCatch = true,
		GetDeepCatchEntranceTime = function() return entranceTime end,
	} }
	deep:_updateWaitingLight(endAt + 1, underwater)
	assert(measure(deep).opacity == c.opacity, "Deep approach dimmed before contact")
	entranceTime = contact
	deep:_updateWaitingLight(endAt + 1.01, underwater)
	deep:_updateWaitingLight(endAt + 1.11, underwater)
	assert(measure(deep).opacity < c.opacity, "Deep contact did not dim before Bite")
	deep:_updateWaitingLight(endAt + 1.12, above)
	assertClear(deep)

	Effects.ClearWaitingLight(middle)
	assertClear(middle)
	local surfaceCast = create(0)
	surfaceCast:_updateWaitingLight(endAt + 1, underwater)
	assertClear(surfaceCast)
	return { shallow = a, middle = b, deep = c, settled = a.count, touch = game:GetService("UserInputService").TouchEnabled }
end, debug.traceback)

folder:Destroy()
assert(ok, result)
return result
