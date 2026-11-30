local new = require("./helpers/FishingHarness")

local function catch(level, bait, event)
	local h = new()
	for _, fish in h.fishes do
		fish.DefaultWeight = 12
	end
	h.profile.Data.Training = { Level = level }
	h.maxCatchWeight = 10 * level
	if event then
		h.activeEvent = h.fishes.Event
		h.eventWindow = { SlotId = 1, StartsAt = h.now, EndsAt = h.now + 60 }
	end
	h.begin(bait)
	local cast = h.castAt(1)
	assert(cast.ok)
	-- The current cast keeps its original bait even if the equipped slot changes.
	h.profile.Data.EquippedBaitId = "Bait_121"
	h.sample = 0.3
	h.advance(5)
	h.round = h.client:NextRound(h.player, h.token, 0)
	assert(h.round.ok and h.round.maxCatchWeight == nil)
	local hooked = h.hook()
	assert(hooked.ok and h.lastOptions.Weight == h.round.weight and hooked.weight == h.round.weight)
	return cast, h.round
end

local shallow, ordinary = catch(1, "NONE", false)
local deep, deepOrdinary = catch(20, "NONE", false)
assert(shallow.odds.name == "Shallows" and deep.odds.name == "Coral Reef")
assert(ordinary.weight == 12 and deepOrdinary.weight == ordinary.weight)
for _, event in { false, true } do
	local cast, first = catch(1, "Bait_102", event)
	local _, second = catch(20, "Bait_102", event)
	assert(cast.luck == 2 and first.luck == 2)
	assert(first.weight == 40.5 and second.weight == first.weight)
	if event then
		assert(first.fishId == "Event" and second.fishId == first.fishId)
	end
end
