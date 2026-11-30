local Depth = require("../src/ReplicatedStorage/Modules/FishingDepth")
local Roll = require("../src/ReplicatedStorage/Modules/FishingZoneRoll")
local Zones = Depth.Sort(require("../src/ReplicatedFirst/Data/ZonesData"))
local Fishes = require("../src/ReplicatedFirst/Data/FishesData")
local Harness = require("./helpers/FishingHarness")

local all = Depth.GetReachable(Zones, Depth.Strength(1500, 2.7))
assert(#all == 15 and all[#all].maximum == 6856)
local revealProbabilitySum = 0
for index in ipairs(Zones) do
	local probability = Depth.GetRevealZoneProbability(index, #Zones)
	revealProbabilitySum += probability
	if index > 1 then
		assert(math.abs(probability / Depth.GetRevealZoneProbability(index - 1, #Zones) - 0.8) < 1e-12)
	end
end
assert(math.abs(revealProbabilitySum - 1) < 1e-12)
for index, denominator in { [1] = 482, [8] = 2300, [15] = 10969 } do
	assert(math.round(1 / (0.01 * Depth.GetRevealZoneProbability(index, #Zones))) == denominator)
end
assert(#Depth.GetReachable(Zones, Depth.Strength(13)) == 1)
assert(#Depth.GetReachable(Zones, Depth.Strength(14)) == 2)
assert(#Depth.GetReachable(Zones, Depth.Strength(575)) == 14)
assert(#Depth.GetReachable(Zones, Depth.Strength(576)) == 15)
assert(Depth.GetReachable(Zones, Depth.Strength(681))[15].maximum == 6848)
assert(Depth.GetReachable(Zones, Depth.Strength(682))[15].maximum == 6856)
for i, zone in ipairs(Zones) do
	assert(Depth.GetZoneAtDepth(Zones, zone.MinDepth) == zone, "Exact boundaries belong to the deeper zone")
	local rank = math.max(0, math.ceil((zone.MinDepth + Depth.Margin - 48) / 10))
	assert(#Depth.GetReachable(Zones, Depth.Strength(rank + 1)) == i)
	if i > 1 then
		assert(#Depth.GetReachable(Zones, Depth.Strength(rank)) == i - 1)
	end
end

local function castAtLevel(level, progress)
	local player = Harness(false)
	player.profile.Data.Training = { Level = level }
	player.begin()
	local cast = player.castAt(progress)
	assert(cast.ok)
	assert(player.presentation().depth == cast.depth and player.presentation().diveTime == cast.diveTime)
	assert(cast.targetY == 770.614 - cast.depth and player.presentation().targetY == cast.targetY)
	return cast
end

local shallowWeak, shallowFull = castAtLevel(12, 0), castAtLevel(12, 1)
local reefWeak, reefFull = castAtLevel(13, 0), castAtLevel(13, 1)
assert(shallowWeak.depth == 140 and shallowFull.depth == 160)
assert(shallowWeak.odds.name == Zones[1].DisplayName and shallowFull.odds.name == Zones[1].DisplayName)
assert(reefWeak.depth == 176 and reefFull.depth == 184)
assert(reefWeak.odds.name == "Coral Reef" and reefFull.odds.name == "Coral Reef")

local pools = Roll.BuildPools(Fishes, function()
	return true
end)
local ordinary, special = 0, 0
for _, fish in pairs(Fishes) do
	if fish.Rarity == "Event" or fish.Rarity == "Exclusive" then
		assert(fish.ZoneRank == 0)
		special += 1
	end
end
for _, zone in ipairs(Zones) do
	for rank, fish in ipairs(pools[zone.ZoneId]) do
		assert(fish.Zone == zone.ZoneId and fish.ZoneRank == rank)
		assert(fish.Rarity ~= "Event" and fish.Rarity ~= "Exclusive")
		ordinary += 1
	end
end
assert(ordinary == 120 and special == 11)
assert(#pools.Zone_12 == 9 and #pools.Zone_13 == 7)
assert(#Roll.GetOdds(pools.Zone_12, 12, 0.2, 15) == 5)
assert(#Roll.GetOdds(pools.Zone_13, 13, 0.5, 17) == 6)
assert(#Roll.GetOdds(pools.Zone_12, 12, 0.8, 15) == 9)
local low = Roll.GetOdds(pools.Zone_1, 1, 0.84, 0)
local high = Roll.GetOdds(pools.Zone_1, 1, 0.84, 2)
local bonus = Roll.GetOdds(pools.Zone_1, 1, 0.84, 2, 2)
local sum = 0
for _, row in ipairs(high) do
	sum += row.chance
end
assert(math.abs(sum - 1) < 1e-12)
assert(low[8].chance < high[8].chance and high[8].chance < bonus[8].chance)
assert(Roll.Choose(high, {
	NextNumber = function()
		return 0.9999999
	end,
}).fish == high[8].fish)

local h = Harness(false)
h.profile.Data.Training = { Level = 20 }
local entry = h.begin("Bait_102")
assert(entry.baitId == "Bait_102" and entry.baitQuotes == nil and entry.reachable == nil)
assert(h.client.SelectBait == nil and h.presentation().phase == "Preparing")
local funds = h.profile.Data.Wins
h.sample = 0.5
local cast = h.castAt(1)
assert(cast.ok and cast.depth == 261 and cast.odds.name == "Coral Reef")
assert(h.presentation().depth == cast.depth and h.presentation().baitId == entry.baitId)
h.advance(6)
local result = h.client:NextRound(h.player, h.token, 0)
assert(result.ok and result.fishId and result.maxCatchWeight == nil)
assert(result.odds.rows[1].chance == cast.odds.rows[1].chance)
h.round = result
local hit = h.hook()
assert(hit.ok and hit.catchChanceDenominator >= 1 and hit.weight == result.weight)
assert(funds == h.profile.Data.Wins, "Ordinary casts do not charge once a bait is owned")

for _, case in {
	{ pets = false, missFirst = false, denominator = 6667 },
	{ pets = true, missFirst = false, denominator = 7407 },
	{ pets = true, missFirst = true, denominator = 6667 },
	{ pets = false, missFirst = false, denominator = 6667, level = 20 },
} do
	local catch = Harness(false, case.pets)
	catch.profile.Data.Training = { Level = case.level or 1 }
	catch.zoneRoll.GetOdds = function(pool)
		return { { fish = pool[1], chance = 0.05 }, { fish = pool[2], chance = 0.95 } }
	end
	catch.begin()
	local castInfo = catch.castAt(1)
	local firstSpeciesChance = if case.pets then 0.045 else 0.05
	assert(math.abs(castInfo.odds.rows[1].chance - firstSpeciesChance) < 1e-12)

	local samples = if case.pets then { 0.2, 0.01, 0.16, 0.19, 0.30 } else { 0.01, 0.16, 0.19, 0.30 }
	catch.rng.NextNumber = function()
		return assert(table.remove(samples, 1), "Unexpected chance draw")
	end
	catch.advance(6)
	local round = catch.client:NextRound(catch.player, catch.token, 0)
	assert(round.ok and #samples == 0 and round.catchChanceDenominator == nil
		and round.revealChanceDenominator == nil and round.castCatchProbability == nil)
	if case.missFirst then
		catch.now = round.retryAt
		samples = { 0.01, 0.16, 0.19, 0.30 }
		round = catch.client:NextRound(catch.player, catch.token, round.round)
		assert(round.ok and #samples == 0)
	end
	catch.round = round
	local result = catch.hook()
	assert(result.ok and result.mutationId == "Rainbow" and result.weight == round.weight)
	assert(result.weight == catch.fishes[result.catchId].DefaultWeight * 3.375)
	assert(result.catchChanceDenominator == case.denominator, "Show the actual joint probability for the round")
	local probability = (if case.pets and not case.missFirst then 0.045 else 0.05) * 0.02 * 0.15
	local zoneIndex = if case.level then 2 else 1
	assert(math.abs(result.castCatchProbability - probability) < 1e-12)
	assert(result.revealChanceDenominator == math.round(1 / (probability * Depth.GetRevealZoneProbability(zoneIndex, #Zones))))
	local recovered = catch.client:GetHookResult(catch.player, catch.token, round.round)
	assert(recovered.result.catchChanceDenominator == result.catchChanceDenominator)
	assert(recovered.result.revealChanceDenominator == result.revealChanceDenominator
		and recovered.result.castCatchProbability == result.castCatchProbability)
	assert(recovered.result.weight == result.weight and recovered.result.mutationId == result.mutationId)
end
