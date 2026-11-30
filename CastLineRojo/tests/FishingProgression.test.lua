local new = require("./helpers/FishingHarness")
local h = new()
local P, C = h.progression, h.baitConfig
local function data(name)
	local f = assert(io.open("src/ReplicatedFirst/Data/" .. name .. ".lua"))
	local s = f:read("*a")
	f:close()
	return assert(loadstring(s))()
end
local fishes, rods = data("FishesData"), data("RodsData")
local function closeTo(actual, expected)
	assert(math.abs(actual - expected) < 1e-9, tostring(actual) .. " differs from " .. tostring(expected))
end

do
	local sample = {
		NextNumber = function()
			return 0.85
		end,
	}
	local pool, pity = P.BuildPool(fishes, rods.Rod_101, rods, function()
		return true
	end)
	local progress = P.Ensure({ FishingIntroVersion = 1 })
	assert(P.Choose(pool, progress, "Rod_101", pity, sample).band == 2)
	assert(P.Choose(pool, progress, "Rod_101", pity, sample, 2).band == 3)
	local state = P.GetRod(progress, "Rod_101")
	state.MissHigh = pity - 1
	local candidates = P.GetCandidates(pool, progress, "Rod_101", pity)
	local base, baseTotal = P.GetWeights(candidates)
	local boosted, boostedTotal = P.GetWeights(candidates, 2)
	for index, entry in ipairs(candidates) do
		assert(entry.band == 3)
		closeTo(base[index] / baseTotal, boosted[index] / boostedTotal)
	end
	assert(state.MissHigh == pity - 1, "Calculating odds must not advance pity")
end

for _, mode in ipairs({ "owned", "restricted", "unknown", "midCast" }) do
	local fisher = new()
	fisher.profile.Data.FishingIntroVersion = 1
	fisher.profile.Data.GamePasses = { MegaLuck = mode ~= "midCast" }
	fisher.restrictPaid, fisher.noPolicy = mode == "restricted", mode == "unknown"
	fisher.sample = 0.85
	fisher.begin("NONE")
	local cast = fisher.castAt(1)
	assert(cast.ok and cast.odds.boosted == (mode == "owned"))
	fisher.profile.Data.GamePasses.MegaLuck = true
	fisher.advance(5)
	local first = fisher.client:NextRound(fisher.player, fisher.token, 0)
	assert(first.ok and first.odds.boosted == cast.odds.boosted)
	local total = 0
	for index, row in ipairs(first.odds.rows) do
		total += row.chance
		closeTo(row.chance, cast.odds.rows[index].chance)
	end
	closeTo(total, 1)
	fisher.now = first.retryAt + 0.1
	local retry = fisher.client:NextRound(fisher.player, fisher.token, first.round)
	assert(retry.ok and retry.fishId == first.fishId and retry.odds.boosted == first.odds.boosted)
	if mode == "midCast" then
		fisher.cancel()
		fisher.begin("NONE")
		assert(fisher.castAt(1).odds.boosted, "An in-session grant starts on the next cast")
	end
end
for _, old in ipairs({
	{ FishingIntroVersion = 1 },
	{ TotalItemWeightTenths = 1 },
	{ Items = { old = {} } },
	{ IndexDiscoveryLog = { Fish_101 = true } },
}) do
	assert(P.Ensure(old).NewbieComplete, "Legacy players must not receive replayed onboarding")
end
assert(not P.Ensure({}).NewbieComplete)
local legacy = {
	Wins = 123,
	Items = { fish = {} },
	FishingProgress = {
		Version = 1,
		Count = 6,
		Seen = { Fish_101 = true },
		GotHigh = true,
		GotMax = false,
		NewbieComplete = false,
		Rods = {
			Rod_101 = { MissHigh = 3, Pending = { BaitId = "NONE" } },
			Rod_102 = { MissHigh = 1, Pending = { BaitId = "Bait_102" } },
		},
		Credits = { Rod_101 = 2 },
		Receipts = { receipt = "Rod_101" },
		ReceiptRevision = 2,
	},
}
local migrated = P.Ensure(legacy)
assert(migrated.Version == 2 and migrated == P.Ensure(legacy))
assert(migrated.Rods.Rod_101.Pending == nil and migrated.Rods.Rod_102.Pending == nil)
assert(migrated.Rods.Rod_101.MissHigh == 3 and migrated.Rods.Rod_102.MissHigh == 1)
assert(migrated.Count == 6 and migrated.Seen.Fish_101 and migrated.GotHigh and not migrated.NewbieComplete)
assert(migrated.Credits.Rod_101 == 2 and migrated.Receipts.receipt == "Rod_101" and migrated.ReceiptRevision == 2)
assert(legacy.Wins == 123 and legacy.Items.fish)
local ranges = h.roll.BuildMutationRanges(data("MutationsData"))
for tier, expected in ipairs({ { 7000, 2500, 500 }, { 0, 8000, 2000 }, { 0, 2000, 8000 }, { 0, 0, 10000 } }) do
	local tally = { Golden = 0, Diamond = 0, Rainbow = 0 }
	for i = 0, 9999 do
		local id = P.RollMutation(tier, C, ranges, {
			NextNumber = function()
				return (i + 0.5) / 10000
			end,
		})
		tally[id] += 1
	end
	assert(tally.Golden == expected[1] and tally.Diamond == expected[2] and tally.Rainbow == expected[3])
end
assert(P.RollMutation(0, C, ranges, {
	NextNumber = function()
		return 0.9
	end,
}) == nil)
local p = P.Ensure({})
assert(P.GrantReceipt(p, "Rod_101", "receipt-1"))
assert(not P.GrantReceipt(p, "Rod_101", "receipt-1") and p.Credits.Rod_101 == 1)
