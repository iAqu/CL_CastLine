local Depth = require("../src/ReplicatedStorage/Modules/FishingDepth")
local Zones = Depth.Sort(require("../src/ReplicatedFirst/Data/ZonesData"))
local Harness = require("./helpers/FishingHarness")

assert(Depth.GetCastTarget(Zones, 7, 0) == nil)
for _, case in {
	{ strength = 52, limit = 8, target = 8, zone = 1 },
	{ strength = 170, limit = 0, target = 160, zone = 1 },
	{ strength = 300, limit = 160, target = 160, zone = 1 },
	{ strength = 300, limit = 175, target = 160, zone = 1 },
	{ strength = 300, limit = 176, target = 176, zone = 2 },
	{ strength = 160, limit = 176, target = 160, zone = 1 },
	{ strength = 20000, limit = 0, target = 6856, zone = 15 },
} do
	local target, zone = Depth.GetCastTarget(Zones, case.strength, case.limit)
	assert(target == case.target and zone == Zones[case.zone])
end

local player = Harness(false)
local data = player.profile.Data
data.Training = { Level = 13 }
local function set(limit)
	return player.client:SetStrengthLimit(player.player, limit)
end

assert(player.begin().maxDepth == 184, "Existing saves default to auto maximum")
assert(not set(8).ok, "A cast in progress cannot change the preference")
player.cancel()

for _, invalid in { "80", true, {}, -1, 7, 8.5, 185, math.huge, 0 / 0 } do
	assert(not set(invalid).ok, "The server must reject invalid values")
end
assert(not set(nil).ok)
assert(data.FishingStrengthLimit == nil)

player.ready = false
assert(not set(8).ok)
player.ready = true
player.player:SetAttribute("IsTraining", true)
assert(not set(8).ok)
player.player:SetAttribute("IsTraining", false)
player.introActive = true
assert(not set(8).ok)
player.introActive = false

local saved = set(175)
assert(saved.ok and saved.limit == 160 and data.FishingStrengthLimit == 160)
assert(player.player:GetAttribute("FishingStrengthLimit") == 160)
assert(player.begin().maxDepth == 160)
local shallowCast = player.castAt(0)
assert(shallowCast.ok and shallowCast.depth == 140 and shallowCast.odds.name == "Shallows")
player.cancel()

assert(set(176).ok)
data.Training.Level = 12
assert(player.begin().maxDepth == 160 and data.FishingStrengthLimit == 176)
player.cancel()
data.EquippedRodId = "Rod_102"
assert(player.begin().maxDepth == 176)
player.cancel()

local rejoined = Harness(false)
rejoined.profile.Data = table.clone(data)
assert(rejoined.begin().maxDepth == 176, "A loaded save retains the absolute choice")
rejoined.cancel()

data.FishingOnboarding = { Stage = "FirstCatch" }
assert(not set(8).ok)
local lesson = player.begin()
assert(lesson.lesson == "FirstCatch" and lesson.maxDepth == 189)
player.cancel()
data.FishingOnboarding = { Stage = "Complete" }

assert(set(8).ok)
player.activeEvent = player.fishes.Event
player.eventWindow = { SlotId = 1, StartsAt = player.now, EndsAt = player.now + 30 }
local event = player.begin()
assert(event.eventFish.FishId == "Event" and event.maxDepth == 8)
local eventCast = player.castAt(1)
assert(eventCast.ok and eventCast.depth == 8 and eventCast.odds.rows[1].chance == 1)
player.cancel()
player.now = player.eventWindow.EndsAt

data.Training.StrengthOffset = 12
assert(set(0).ok and data.FishingStrengthLimit == 0)
assert(player.begin().maxDepth == 201, "Auto maximum must also include the administrator offset")
player.cancel()
data.Training.Level = 13
assert(player.begin().maxDepth == 213, "Auto maximum follows later training")
