local new = require("./helpers/FishingHarness")
local h = new()
local roll = h.roll
local config = assert(loadstring(assert(io.open("src/ReplicatedStorage/Modules/FishingConfig.lua")):read("*a")))()
-- Preserve the optional legacy cap's growth-boundary regression tests.
local file = assert(io.open("src/ReplicatedStorage/Modules/FishingRoll.lua"))
local source = file:read("*a")
file:close()
config.RodWeightLimitEnabled = true
roll = assert(load(
	source,
	"roll",
	"t",
	setmetatable({
		script = { Parent = { FishingConfig = config, PetFeatureConfig = { Enabled = false } } },
		require = function(v)
			return v
		end,
	}, { __index = getfenv() })
))()
local function weightRoll(defaultWeight, maxWeight, values)
	local calls = 0
	local weight = roll.RollWeight(defaultWeight, maxWeight, {
		NextNumber = function()
			calls += 1
			return assert(values[calls], "Unexpected weight roll")
		end,
	})
	assert(calls == #values, "Expected each supplied weight roll to be used")
	return weight
end

assert(weightRoll(1, 10, { 0.2 }) == 1, "A failed first step keeps the base weight")
assert(weightRoll(1, 10, { 0.19 }) == 3.375, "Keep the first full step when the second would exceed the cap")
assert(weightRoll(1, 3.375, { 0.19 }) == 3.375, "Allow a rolled weight exactly at the cap")
assert(weightRoll(10, 10, {}) == 10, "Skip growth when the base weight is already at the cap")
assert(
	weightRoll(1, 1_000_000, { 0.19, 0.24, 0.29, 0.34, 0.39, 0.39, 0.4 }) == 1.5 ^ 18,
	"Increase the growth chance up to 40 percent"
)
local maxStepsWeight = weightRoll(1, 1e23, table.create(40, 0))
assert(math.abs(maxStepsWeight / 1.5 ^ 120 - 1) < 1e-12, "Stop growth after 40 successful steps")

h.ready = false
assert(h.client:Begin(h.player).code == "ProfileNotReady")
h.ready = true
local plot = h.plot
h.plot = nil
assert(not h.client:Begin(h.player).ok)
h.plot = plot
h.rootPart.Position.Z = 10.01
assert(h.client:Begin(h.player).code == "OutsideFishingSpot", "Reject positions beyond the horizontal tolerance")
h.rootPart.Position.Z = 0
for _, height in { -10, 20 } do
	local entry = new()
	entry.rootPart.Position.Y = height
	entry.rootPart.Position.Z = 10
	assert(entry.client:Begin(entry.player).ok, "Allow either height at the server's horizontal tolerance boundary")
end
h.begin()
assert(not h.client:Begin(h.player).ok)
assert(h.client.SelectBait == nil)
assert(not h.client:Cast(h.player, "wrong").ok)
h.profile.Data.Wins = 100
assert(h.castAt(0.65).distance == 30)
local earlyRound = h.client:NextRound(h.player, h.token, 0)
assert(earlyRound.code == "RoundNotReady" and earlyRound.retryAfter > 0, "Only an early valid round is retryable")
assert(h.client:NextRound(h.player, h.token, 9).code ~= "RoundNotReady", "A wrong round is still rejected")
h.now += 5
h.sample = 0
local firstRound = h.client:NextRound(h.player, h.token, 0)
assert(firstRound.ok and h.fishes[firstRound.fishId].Rarity == "Common", "Open the first round with the selected rod")
assert(firstRound.readyAt > firstRound.startedAt, "First round must wait for the dive")
assert(not h.client:Hook(h.player, h.token, 1, h.now).ok, "No early hook")
assert(h.client:GetHookResult(h.player, h.token, 1).status == "Rejected")
assert(not h.client:NextRound(h.player, h.token, 1).ok, "No early next round")
h.now = firstRound.retryAt
h.sample = 0.99
h.fishes.Fish_110.DisplayChance = 100
h.round = h.client:NextRound(h.player, h.token, firstRound.round)
assert(
	h.round.ok and h.round.round == 2 and h.round.fishId ~= firstRound.fishId,
	"Missing the first bite must roll a fresh fish from the same rod pool"
)
assert(h.round.readyAt == h.round.startedAt, "Retries start with the bait already at depth")
assert(
	h.round.weight == h.fishes[h.round.fishId].DefaultWeight and h.round.mutationId == nil,
	"Present the new fish's weight and conceal its mutation"
)
assert(h.round.castRating == firstRound.castRating and h.round.luck == firstRound.luck, "Reuse the cast settings")
local progress = h.profile.Data.FishingProgress
assert(
	progress.Count == 0 and next(progress.Rods) == nil and h.profile.Data.Wins == 100,
	"A missed bite does not progress pity or spend cash"
)
assert(not h.client:NextRound(h.player, h.token, firstRound.round).ok, "Reject a replayed round request")
h.now = h.round.readyAt + 1.1
assert(not h.client:Hook(h.player, h.token, firstRound.round).ok, "An old hook cannot claim a new fish")

h.failGrant = true
local failedCatch
h.onGrant = function(options)
	failedCatch = options
end
assert(not h.hook().ok and h.grants == 0 and h.profile.Data.Wins == 100, "Failed grants do not spend cash")
assert(failedCatch.MutationId == nil, "Mutation rolls are independent of bait")
h.failGrant = false
h.sample = 0
h.onGrant = function(options)
	assert(
		options.InstanceId == failedCatch.InstanceId
			and options.MutationId == failedCatch.MutationId
			and options.Weight == failedCatch.Weight,
		"Grant failure preserves the catch, mutation, and weight within the same round"
	)
	assert(h.client:GetHookResult(h.player, h.token, h.round.round).status == "Pending")
	assert(not h.client:Hook(h.player, h.token, h.round.round, h.now).ok, "Reentrant hook cannot grant twice")
	assert(not h.client:Begin(h.player).ok, "An active claim still owns the fishing session")
end
local caught = h.hook()
assert(caught.ok and caught.catchId == h.round.fishId and h.lastFish == h.round.fishId, "Grant the fish on screen")
assert(
	caught.weight == h.round.weight and caught.mutationId == nil and caught.catchChanceDenominator >= 1,
	"Use the new round's weight, mutation, and catch chance"
)
assert(h.grants == 1 and h.profile.Data.Wins == 100 and progress.Count == 0, "Charge and record one successful catch")
assert(h.lastFish == h.round.fishId, "Only grant the fish actually caught")
assert(not h.hook().ok and h.grants == 1)
local confirmed = h.client:GetHookResult(h.player, h.token, h.round.round)
assert(confirmed.status == "Succeeded" and confirmed.result.weight == caught.weight and h.grants == 1)
assert(h.client:GetHookResult(h.player, h.token, firstRound.round).status == "Unknown")
h.onGrant = nil
local finishedUid = h.client:Cancel(h.player, h.token, true)
assert(finishedUid == h.lastOptions.InstanceId and h.client:Cancel(h.player, h.token, true) == nil,
	"Only a completed fish return reports its committed instance ID")
h.profile.Data.EquippedRodId = "Rod_103"
h.begin("NONE")
h.profile.Data.EquippedRodId = "Rod_101"
h.cast()
assert(h.presentation().rodId == "Rod_103", "Session snapshots its rod")
assert(h.hook().ok and h.grants == 2)
h.cancel()
h.begin("NONE")
h.now += 100
assert(h.client:Cast(h.player, h.token, 1).ok, "Long preparation remains valid")
local secret = new()
secret.activeEvent = secret.fishes.Event
local endsAt = secret.now + 15
secret.eventWindow = { SlotId = 1, StartsAt = secret.now, EndsAt = endsAt }
local eventSession = secret.begin()
assert(eventSession.eventFish.FishId == secret.activeEvent.FishID)
assert(eventSession.eventFish.SlotId == 1 and eventSession.eventFish.EndsAt == endsAt)
secret.now = endsAt
secret.sample = 0
local eventRound = secret.cast()
assert(eventRound.fishId == secret.activeEvent.FishID, "A cast after expiry must use the event locked on entry")
secret.fishes.EventB = table.clone(secret.fishes.Event)
secret.fishes.EventB.FishID = "EventB"
secret.activeEvent = secret.fishes.EventB
secret.eventWindow = { SlotId = 2, StartsAt = secret.now, EndsAt = secret.now + 15 }
secret.now = eventRound.retryAt
secret.sample = 0.99
secret.round = secret.client:NextRound(secret.player, secret.token, eventRound.round)
assert(secret.round.ok and secret.round.fishId == eventRound.fishId, "A replacement event must not change this cast")
local secretCatch = secret.hook()
assert(secretCatch.ok and secretCatch.catchId == eventRound.fishId and secret.profile.Data.FishingProgress.Count == 0)
assert(secretCatch.mutationId == nil, "Event mutations are independent of bait")
assert(secretCatch.catchChanceDenominator == math.round(1 / (0.83 * 0.8)),
	"The event fish species is guaranteed")
assert(secretCatch.revealChanceDenominator == nil and secretCatch.castCatchProbability == nil)
secret.cancel()
assert(secret.begin().eventFish.FishId == "EventB", "The next entry may participate in the replacement event")
secret.cancel()
secret.now = secret.eventWindow.EndsAt
assert(not secret.begin("NONE").eventFish, "Event eligibility closes at the exact deadline")
secret.eventWindow = { SlotId = 3, StartsAt = secret.now, EndsAt = secret.now + 15 }
assert(secret.cast().fishId ~= "EventB", "An event starting after entry must not apply to the current cast")
assert(secret.hook().ok and secret.profile.Data.FishingProgress.Count == 0)

local join = new()
local slot = -7
join.activeEvent = join.fishes.Event
join.eventWindow = { SlotId = slot, StartsAt = join.now, EndsAt = join.now + 15 }
join.rootPart.Position.Z = -1000
local character = join.player.Character
local rootPart = character:FindFirstChild("HumanoidRootPart")
local pivot, destination, landed = {}, {}, {}
local teleports = 0
character.GetPivot = function()
	return pivot
end
character.PivotTo = function(_, target)
	assert(target == landed, "Teleport to the server's fishing spot, using the character pivot offset")
	teleports += 1
end
rootPart.CFrame = {
	ToObjectSpace = function(_, value)
		assert(value == pivot, "Use the live character pivot")
		return pivot
	end,
}
setmetatable(destination, {
	__mul = function(_, offset)
		assert(offset == pivot, "Apply the character pivot offset")
		return landed
	end,
})
join.fishingSpot.GetEntryRootCFrame = function(spot, root, humanoid)
	assert(
		spot == join.plot:FindFirstChild("FishingStartPart") and root == rootPart and humanoid == join.humanoid,
		"Resolve the landing from the player's own plot and character"
	)
	return destination
end
assert(join.client:JoinEvent(join.player, slot + 1).code == "EventExpired", "Reject a different event slot")
join.plot.OwnerUserId = 123
assert(join.client:JoinEvent(join.player, slot).code == "MissingFishingSpot", "Reject an unowned fishing spot")
join.plot.OwnerUserId = join.player.UserId
join.player.IsTraining = true
assert(join.client:JoinEvent(join.player, slot).code == "FishingBusy", "Protect active training")
join.player.IsTraining = nil
join.introActive = true
assert(join.client:JoinEvent(join.player, slot).code == "FishingBusy", "Protect the opening sequence")
join.introActive = false
assert(teleports == 0, "Rejected joins must leave the player in place")
assert(join.client:Begin(join.player).code == "OutsideFishingSpot", "Regular entry still requires the trigger")
join.profile.Data.FishingStrengthLimit = 8
local joined = join.client:JoinEvent(join.player, slot)
assert(
	joined.ok and joined.eventFish.SlotId == slot and joined.baitId == "Bait_101",
	"Join opens standard bait selection for the requested event"
)
assert(joined.maxDepth == 8, "Joining an event from its banner uses the saved strength")
assert(not join.client:JoinEvent(join.player, slot).ok and teleports == 1, "Do not teleport twice during one session")
join.now = join.eventWindow.EndsAt
local joinedCast = join.client:Cast(join.player, joined.token)
assert(joinedCast.ok and joinedCast.depth == 8, "Honor the event session and saved depth after the deadline")
join.client:Cancel(join.player, joined.token)
assert(
	join.client:JoinEvent(join.player, slot).code == "EventExpired" and teleports == 1,
	"Reject joins at the deadline"
)

-- A presentation failure after the profile commit must never duplicate payment or grants.
local broken = new()
broken.begin("Bait_102")
broken.cast()
broken.throwAfterCommit = true
assert(broken.hook().ok and broken.grants == 1)

local guide = new(true)
local progress = { Version = 2, Stage = "FirstCatch" }
local guideData = guide.profile.Data
guideData.FishingOnboarding = progress
guideData.Wins = 0
guideData.Training = { Level = 1 }
guide.activeEvent = guide.fishes.Event
guide.eventWindow = { SlotId = 1, StartsAt = guide.now, EndsAt = guide.now + 900 }

local function reelGuide(h)
	h.now = h.round.biteAt + 0.1
	for sequence = 1, 21 do
		local reply = h.client:TapCatch(h.player, h.token, h.round.round, sequence)
		if reply.catchResult then
			return reply.catchResult
		end
		h.advance(0.2)
	end
	error("Five clicks per second should finish the guided catch")
end

local entry = guide.begin("NONE")
assert(entry.lesson == "FirstCatch" and entry.maxDepth == 52 and entry.eventFish == nil)
local round = guide.cast()
assert(round.entrance == "Rise" and round.fishId ~= "Event", "The first guide cast uses the normal water zone")
assert(not guide.client:Hook(guide.player, guide.token, round.round, round.biteAt).ok)
guide.advance(round.biteAt - guide.now + 6)
assert(guide.client:GetHookResult(guide.player, guide.token, round.round).status == "Rejected")
assert(progress.Stage == "FirstCatch" and guide.grants == 0, "A failed first cast is retryable")
guide.cancel()
guide.begin("NONE")
guide.cast()
local firstGuideCatch = reelGuide(guide)
assert(firstGuideCatch.ok and guide.grants == 1)
assert(firstGuideCatch.catchChanceDenominator >= 1
	and firstGuideCatch.revealChanceDenominator == nil and firstGuideCatch.castCatchProbability == nil)
local firstUid = guide.lastOptions.InstanceId
assert(progress.Stage == "PlaceFish" and progress.FishUid == firstUid)
assert(guide.client:TapCatch(guide.player, guide.token, guide.round.round, 22).catchResult.ok and guide.grants == 1)
guide.client:Cancel(guide.player, guide.token, true)
guide.client:Cancel(guide.player, guide.token, true)
assert(#guide.equippedCatches == 1 and guide.equippedCatches[1] == firstUid)

progress.Stage = "FinalCatch"
guideData.Training.Level = 3
assert(guide.begin("NONE").lesson == nil, "The starter rod cannot complete the final milestone")
guide.cancel()
guideData.EquippedRodId = "Rod_102"
local upgraded = guide.begin("Bait_102")
assert(upgraded.lesson == "FinalCatch" and upgraded.maxDepth == 81 and upgraded.baitId == "Bait_102")
round = guide.cast()
assert(round.entrance == "Rise" and round.fishId ~= "Event" and round.mutationId == nil)
guide.failGrant = true
assert(not reelGuide(guide).ok and progress.Stage == "FinalCatch" and guide.grants == 1)
guide.cancel()
guide.failGrant = false
guide.begin("Bait_102")
guide.cast()
assert(reelGuide(guide).ok and progress.Stage == "Complete" and guideData.Wins == 0 and guide.grants == 2)
guide.client:Cancel(guide.player, guide.token, true)
guide.client:Cancel(guide.player, guide.token, true)
assert(#guide.equippedCatches == 2 and guide.equippedCatches[2] == guide.lastOptions.InstanceId)
local logged = {}
for _, record in guide.analytics do
	logged[record[2]] = (logged[record[2]] or 0) + 1
end
assert(logged.FirstCatchCast == 2 and logged.FirstCatchCaught == 1 and logged.FinalCatchCaught == 1)

for _, baits in ipairs({ { "NONE", "Bait_102" }, { "Bait_102", "Bait_104" } }) do
	local returning = new()
	local cash = returning.profile.Data.Wins
	local oldToken = returning.begin(baits[1]).token
	local oldRound = returning.cast()
	local progress = returning.profile.Data.FishingProgress
	local rod = returning.progression.GetRod(progress, "Rod_101")
	assert(rod.Pending == nil, "An active catch must not be written to the profile")
	returning.cancel()
	assert(progress.Count == 0 and rod.MissHigh == 0)
	assert(returning.profile.Data.Wins == cash and returning.grants == 0)
	if baits[1] == "NONE" then
		progress.Version = 1
		rod.Pending = { BaitId = "NONE", FishId = oldRound.fishId }
		returning.reload()
	end
	returning.sample = 0.99
	local reopened = returning.begin(baits[2])
	assert(progress.Version == 2 and rod.Pending == nil)
	assert(reopened.token ~= oldToken and reopened.baitId == baits[2])
	assert(reopened.pendingBaitId == nil, "Returning must allow a new bait selection")
	assert(not returning.client:NextRound(returning.player, oldToken, oldRound.round).ok)
	assert(not returning.client:Hook(returning.player, oldToken, oldRound.round, returning.now).ok)
	returning.client:Cancel(returning.player, oldToken)
	local freshRound = returning.cast()
	assert(freshRound.fishId ~= oldRound.fishId, "A new session must draw a fresh catch")
	assert(returning.hook().ok)
	assert(returning.profile.Data.Wins == cash and returning.grants == 1)
	assert(not returning.hook().ok)
end

local racing = new()
local cash = racing.profile.Data.Wins
racing.begin("Bait_102")
racing.cast()
local replacement
racing.onGrant = function()
	racing.cancel()
	replacement = racing.begin("NONE")
end
assert(not racing.hook().ok, "Exiting before the grant commits must cancel the old catch")
assert(replacement and racing.grants == 0 and racing.profile.Data.Wins == cash)
assert(racing.profile.Data.FishingProgress.Count == 0)
racing.onGrant = nil
racing.cast()
assert(racing.hook().ok and racing.grants == 1 and racing.profile.Data.Wins == cash)

local completed = new()
local startingCash = completed.profile.Data.Wins
local settledToken = completed.begin("Bait_102").token
local settledRound = completed.cast()
completed.afterGrant = function()
	completed.cancel()
	completed.begin("Bait_104")
end
assert(completed.hook().ok, "An exit after commit must preserve the completed catch")
assert(completed.grants == 1 and completed.profile.Data.Wins == startingCash)
assert(completed.profile.Data.FishingProgress.Count == 0)
assert(not completed.client:Hook(completed.player, settledToken, settledRound.round, completed.now).ok)
assert(completed.castAt(1).ok, "Old claim completion must leave the new session intact")
assert(not broken.hook().ok and broken.grants == 1)
-- Death and replacement characters cannot use the old session.
local dead = new()
dead.begin("NONE")
dead.cast()
dead.humanoid.Health = 0
assert(not dead.hook().ok and dead.grants == 0)
dead.humanoid.Health = 100
dead.player.Character = {
	FindFirstChild = function()
		return nil
	end,
	FindFirstChildOfClass = function()
		return nil
	end,
}
assert(not dead.hook().ok and dead.grants == 0)
