local modulesPath = "src/ReplicatedStorage/Modules/"
local Config = require("../src/ReplicatedStorage/Modules/FishingConfig")

local vector = {}
local function vec(x, y, z)
	return setmetatable({ X = x, Y = y, Z = z }, vector)
end
vector.__add = function(a, b)
	return vec(a.X + b.X, a.Y + b.Y, a.Z + b.Z)
end
vector.__sub = function(a, b)
	return vec(a.X - b.X, a.Y - b.Y, a.Z - b.Z)
end
vector.__mul = function(a, b)
	return vec(a.X * b, a.Y * b, a.Z * b)
end
vector.__div = function(a, b)
	return a * (1 / b)
end

local frame = {
	__mul = function(a)
		return a
	end,
}
local Vector3 = { new = vec, yAxis = vec(0, 1, 0), one = vec(1, 1, 1) }
local CFrame = {
	new = function(position)
		return setmetatable({ Position = position }, frame)
	end,
	Angles = function()
		return setmetatable({}, frame)
	end,
}
local function noop() end
local modules = setmetatable({
	FishingConfig = Config,
	BaitElasticMotion = {
		Apply = function(owner, pose)
			owner.bait.Position = pose.Position
		end,
		Sample = function()
			return 0, Vector3.one
		end,
		SampleFlightGrowth = function()
			return 1
		end,
	},
	WaterEffects = { Play = noop },
}, {
	__index = function()
		return {}
	end,
})
local env = setmetatable({
	game = { GetService = noop },
	script = { Parent = modules },
	require = function(module)
		return module
	end,
	Vector3 = Vector3,
	CFrame = CFrame,
}, { __index = getfenv() })
local function loadModule(name)
	local file = assert(io.open(modulesPath .. name .. ".lua", "r"))
	local source = file:read("*a")
	file:close()
	return setfenv(assert(loadstring(source, name)), env)()
end
modules.FishingProjectileMath = loadModule("FishingProjectileMath")
local ObserverVisual = loadModule("FishingObserverVisual")

local waterY = 12
local distance = Config.FixedCastDistance
local profile = Config.CastProfiles.Normal
local releaseAt = profile.LeadTime + profile.ReleaseTime
local flightTime = modules.FishingProjectileMath.FlightTime(distance)
local landingAt = releaseAt + flightTime

for _, direction in ipairs({ vec(1, 0, 0), vec(0, 0, -1) }) do
	local observer = setmetatable({
		launch = vec(15, 17, -8),
		forward = direction,
		tip = { WorldPosition = vec(15, 17, -8) },
		folder = {},
		bait = {},
		baitBaseSize = Vector3.one,
		baitVisual = {},
		baitLight = {},
		line = {},
		endpoint = {},
		castProfile = profile,
		actionPlayed = true,
		characterVFX = { Update = noop },
		_finishCast = noop,
	}, ObserverVisual)
	local target = observer.launch + direction * distance
	local state = { phase = "Preparing", startedAt = 0, initialYaw = 0, distance = distance }
	observer:Update(state, 0, waterY)
	assert(
		observer.line.Enabled and observer.endpoint.Position == observer.bait.Position,
		"The line follows the held bait"
	)
	state.phase = "Cast"
	observer:Update(state, releaseAt + flightTime * 0.5, waterY)
	assert(observer.endpoint.Position == observer.bait.Position, "The line follows the airborne bait")
	local function expectWaterline()
		local endpoint = observer.endpoint.Position
		assert(
			endpoint.X == target.X and endpoint.Y == waterY and endpoint.Z == target.Z,
			"The line ends at the forward water entry point"
		)
	end
	for _, depth in ipairs({ 168, 600, 1500 }) do
		state.depth, state.targetY, state.diveTime = depth, waterY - depth, Config.GetDiveTime(depth)
		observer:Update(state, landingAt + state.diveTime * 0.5, waterY)
		assert(observer.bait.Position.Y < waterY, "The bait dives below the line")
		expectWaterline()
		observer:Update(state, landingAt + state.diveTime + 1, waterY)
		assert(
			math.abs(observer.bait.Position.Y - state.targetY) <= Config.BaitElastic.IdleHeight,
			"The settled bait still uses the fishing depth"
		)
		expectWaterline()
	end
	observer._updateFishShadow = function()
		return CFrame.new(vec(target.X + 3, state.targetY - 5, target.Z)), Vector3.one
	end
	observer:Update(state, landingAt + state.diveTime + 2, waterY, nil, nil, {})
	assert(observer.bait.Position.X == target.X + 3, "Fish motion still moves the underwater bait")
	expectWaterline()
end
