local function loadSource(path, environment)
	local file = assert(io.open(path, "r"))
	local source = file:read("*a")
	file:close()
	return assert(load(source, path, "t", environment or getfenv()))()
end

local root = "src/ReplicatedStorage/Modules/"
local config = loadSource(root .. "FishingConfig.lua")
assert(config.MutationMaxChance == 0.5 and config.RodWeightLimitEnabled == false)
assert(config.WaitLuckMaxMultiplier == nil and config.WaitLuckRampSeconds == nil)
local rarities = {
	ByName = { Common = { Index = 1 }, Rare = { Index = 3 } },
	Normalize = function(name)
		return name
	end,
}
local roll = loadSource(
	root .. "FishingRoll.lua",
	setmetatable({
		script = {
			Parent = { FishingConfig = config, PetFeatureConfig = { Enabled = false }, RarityConfig = rarities },
		},
		require = function(value)
			return value
		end,
	}, { __index = getfenv() })
)

local mutations = loadSource("src/ReplicatedFirst/Data/MutationsData.lua")
local ranges = roll.BuildMutationRanges(mutations)
local function close(actual, expected)
	assert(actual and math.abs(actual / expected - 1) < 1e-12, tostring(actual))
end
for _, case in {
	{ sample = 0, id = "Golden", chance = 0.10 },
	{ sample = 0.10, id = "Diamond", chance = 0.05 },
	{ sample = 0.15, id = "Rainbow", chance = 0.02 },
	{ sample = 0.17, chance = 0.83 },
} do
	local id, chance = roll.RollMutation(ranges, { NextNumber = function() return case.sample end })
	assert(id == case.id)
	close(chance, case.chance)
end
for _, luck in ipairs({ -1, 0, 1, 2, 10, 100000, math.huge }) do
	local calls = 0
	local rng = {
		NextNumber = function()
			calls += 1
			return 0.15
		end,
	}
	assert(roll.RollMutationLucky(ranges, luck, rng) == "Rainbow" and calls == 1)
end

local function rollWeight(luck, samples, limit)
	local calls = 0
	local weight, steps, chance = roll.RollWeightLucky(10, limit or math.huge, luck, {
		NextNumber = function()
			calls += 1
			return assert(samples[calls], "Unexpected size roll")
		end,
	})
	assert(calls == #samples)
	return weight, steps, chance
end

for _, luck in ipairs({ -1, 0, 1, 0 / 0, math.huge }) do
	assert(roll.GetLuckRollCount(luck) == 1)
	assert(rollWeight(luck, { 0.2 }) == 10)
end
assert(roll.GetLuckRollCount(2) == 2 and roll.GetLuckRollCount(4) == 3)
assert(roll.GetLuckRollCount(16) == 5 and roll.GetLuckRollCount(21) == 5)
assert(rollWeight(1, { 0.3 }) == 10)
assert(rollWeight(2, { 0.359, 0.272 }) == 33.75, "One growth step at 2x luck")
assert(rollWeight(2, { 0.359, 0.270, 0.99 }) == 113.90625, "Keep the second step at its conditional odds")
assert(rollWeight(2, { 0.361 }) == 10, "Two base rolls give a 36 percent chance to grow")
local _, _, baseChance = rollWeight(1, { 0.3 })
close(baseChance, 0.8)
local _, _, oneStepChance = rollWeight(1, { 0.19, 0.3 })
close(oneStepChance, 0.15)
local _, _, luckyOneStepChance = rollWeight(2, { 0.30, 0.3 })
close(luckyOneStepChance, 0.36 - 0.0975)
local maxWeight, maxSteps, maxChance = rollWeight(21, table.create(40, 0))
assert(maxSteps == 40 and math.abs(maxWeight / (10 * 1.5 ^ 120) - 1) < 1e-12)
close(maxChance, 5 * 0.2 * 0.25 * 0.3 * 0.35 * 0.4 ^ 36)
for _, luck in { 1, 2, 21 } do
	local total = 0
	for step = 0, 40 do
		local samples = table.create(step, 0)
		if step < 40 then
			samples[step + 1] = 0.99
		end
		local _, rolledSteps, chance = rollWeight(luck, samples)
		assert(rolledSteps == step)
		total += chance
	end
	close(total, 1)
end

config.RodWeightLimitEnabled = true
local _, cappedSteps, cappedChance = rollWeight(2, { 0.3 }, 33.75)
assert(cappedSteps == 1)
close(cappedChance, 0.36)
local _, zeroSteps, zeroStepChance = rollWeight(2, {}, 10)
assert(zeroSteps == 0)
close(zeroStepChance, 1)
config.RodWeightLimitEnabled = false

-- A configured baseline above 50% is no longer thinned by the retired luck cap.
local certain = roll.BuildMutationRanges({ Golden = { MutationId = "Golden", Index = 1, Chance = 1, PriceRate = 1.5 } })
assert(roll.RollMutationLucky(certain, 100, {
	NextNumber = function()
		return 0.99
	end,
}) == "Golden")
