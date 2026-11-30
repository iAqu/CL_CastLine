local new = require("./helpers/FishingHarness")
local Config = require("../src/ReplicatedStorage/Modules/FishingConfig")

local function near(actual, expected, message)
	assert(math.abs(actual - expected) < 1e-5, message)
end

local function cast(studio, surgeSample)
	local h = new(true)
	h.studio, h.surgeSample = studio, surgeSample
	h.begin("NONE")
	h.cast()
	return h
end

local function tap(h, sequence)
	return h.client:TapCatch(h.player, h.token, h.round.round, sequence)
end

local function lookup(h)
	return h.client:GetHookResult(h.player, h.token, h.round.round)
end

local function watch(h, signal, collect)
	local events = {}
	signal:Connect(function(player, token, round, sample)
		assert(player == h.player and token == h.token and round == h.round.round)
		table.insert(events, if collect then sample else h.now)
	end)
	return events
end

local function surges(sample)
	return Config.GetCatchSurges({
		NextNumber = function(_, minimum, maximum)
			return minimum + (maximum - minimum) * sample
		end,
	})
end

local h = cast(true)
local round = h.round
local hooked = watch(h, h.client.CatchHooked, true)
assert(round.entrance == "Rise" and round.biteEndsAt == nil and round.retryAt == nil)
near(round.biteAt - round.readyAt, 5, "The rise keeps its five-second entrance")
near(round.readyAt - round.startedAt - h.presentation().diveTime, 0.35 + 0.36, "Wait for landing and the blackout")
assert(not h.presentation().bite.hookedAt, "Observers wait through the bite")
h.now = round.biteAt - 0.1
local early = tap(h, 1)
assert(early.progress == 0.35 and early.sequence == 0 and not early.hookedAt and h.grants == 0)
assert(not h.client:TapCatch(h.player, h.token, round.round + 1, 1).ok, "Reject a tap from a different round")
h.now = round.biteAt + 0.55
assert(not h.client:Hook(h.player, h.token, round.round, h.now).ok, "Only the deep catch endpoint handles this hook")
local firstTap = tap(h, 1)
local hookedAt = h.now
assert(firstTap.progress == 0.47 and firstTap.hookedAt == hookedAt, "The perfect hook includes 0.55 seconds")
assert(#hooked == 1 and hooked[1].progress == 0.47 and h.presentation().bite.hookedAt == hookedAt)
assert(lookup(h).sequence == 1 and lookup(h).hookedAt == hookedAt)
h.advance(0.04)
assert(tap(h, 2).progress == 0.47, "A rate-limited tap must not add progress")
h.advance(0.04)
assert(tap(h, 2).progress == 0.47, "A duplicate sequence must not add progress")
near(tap(h, 3).progress, 0.545, "A valid reel tap counts even in the first 0.1 seconds")
h.advance(0.08)
local loss = 0.125 * ((0.16 - 0.1) - (0.65 / 16) * (0.16 ^ 2 - 0.1 ^ 2))
near(tap(h, 4).progress, 0.62 - loss, "A previous click does not reset the decay timer")

local normal = cast(false)
normal.now = normal.round.biteAt + 0.551
assert(tap(normal, 1).progress == 0.35, "A late hook starts combat without a bonus")
local elapsed = 0.105
near(Config.GetCatchProgress(0.35, 0, 0.1, {}), 0.35, "Progress holds for the first 0.1 seconds")
assert(Config.GetCatchProgress(0.35, 0, elapsed, {}) < 0.35, "Progress falls just after 0.1 seconds")
local ordinary = Config.GetCatchProgress(0.47, 0, 1.25, {})
local struggling = Config.GetCatchProgress(0.47, 0, 1.25, { 1 })
local extraLoss = 0.13 * (1 - 0.65 * ((1 + 1.25) / 2) / 8)
near(ordinary - struggling, extraLoss, "A surge spreads its scaled loss over 0.25 seconds")
assert(not Config.IsCatchSurgeWarning(0.599, { 1 }) and Config.IsCatchSurgeWarning(0.6, { 1 }))
assert(Config.IsCatchSurgeWarning(1.24, { 1 }) and not Config.IsCatchSurgeWarning(1.25, { 1 }))
near(Config.GetCatchProgress(0.1, 1, 1.5, { 1.1 }), 0.1, "The first 1.5 seconds have a 10% floor")
near(Config.GetCatchProgress(0.1, 1, 1.5, { 1.1 }),
	Config.GetCatchProgress(0.1, 1, 1.500001, { 1.1 }), "The protection must end without a jump")
near(Config.GetCatchProgress(0.5, 8, 9, {}), 0.5 - 0.125 * 0.35, "The slowest decay persists after 8 seconds")

local idle = cast(false)
local idleHooks = watch(idle, idle.client.CatchHooked, true)
local escaped = watch(idle, idle.client.CatchEscaped, false)
local autoAt = idle.round.biteAt + 1.6
idle.advance(autoAt - idle.now - 0.001)
assert(#idleHooks == 0 and #escaped == 0 and lookup(idle).progress == 0.35, "Preserve the unhooked meter until 1.6 seconds")
idle.advance(autoAt - idle.now)
assert(#idleHooks == 1 and idleHooks[1].hookedAt == autoAt and idleHooks[1].progress == 0.35)
assert(idle.presentation().bite.hookedAt == autoAt, "Observers receive the automatic hook")
local escapeAt = autoAt + Config.GetCatchDeadline(0.35, 0, surges(0.5))
idle.advance(escapeAt - idle.now - 0.001)
assert(#escaped == 0, "An automatic hook can still be reeled until its meter drains")
idle.now = escapeAt
assert(tap(idle, 1).catchResult.code == "CatchEscaped" and idle.grants == 0, "An input at the deadline loses the catch")
idle.advance(0)
assert(#escaped == 1, "Only one escape signal is sent")
near(idle.presentation().bite.escapedAt, escapeAt, "Observers receive the same escape time")
local rejected = lookup(idle)
assert(rejected.status == "Rejected" and tap(idle, 2).catchResult == rejected.result)
assert(not idle.client:NextRound(idle.player, idle.token, idle.round.round).ok)
idle.client:Cancel(idle.player, idle.token, false, idle.round.round)
local empty = idle.presentation()
assert(empty.phase == "EmptyReel" and empty.bite == nil and not idle.service:IsActive(idle.player))
idle.client:Cancel(idle.player, idle.token, false, idle.round.round)
assert(idle.presentation() == empty)
idle.advance(1)
assert(idle.presentation() == nil and #escaped == 1)

local autoRace = cast(false)
local raceHooks = watch(autoRace, autoRace.client.CatchHooked, true)
autoRace.now = autoRace.round.biteAt + 1.6
local autoReel = tap(autoRace, 1)
assert(autoReel.progress == 0.425 and autoReel.hookedAt == autoRace.now, "A tap at the automatic hook time counts as reeling")
autoRace.advance(0)
assert(#raceHooks == 1, "The scheduled hook must not repeat a hook initialized by a tap")

for _, sample in { 0, 0.5, 1 } do
	for _, perfect in { true, false } do
		local success = cast(true, sample)
		local successEvents = watch(success, success.client.CatchEscaped, false)
		success.now = success.round.biteAt + (if perfect then 0.2 else 0.8)
		local hook = tap(success, 1)
		success.onGrant = function()
			success.advance(3)
			assert(#successEvents == 0, "An in-flight award cannot be interrupted by the escape timer")
			assert(tap(success, 99).pending and lookup(success).status == "Pending")
		end
		local result, elapsedAtWin
		for sequence = 2, 22 do
			success.advance(0.2)
			local reelTime = success.now - hook.hookedAt
			local reply = tap(success, sequence)
			if reply.catchResult then
				result, elapsedAtWin = reply.catchResult, reelTime
				break
			end
			assert(reply.progress > 0 and reply.progress < 1 and success.grants == 0)
			assert(reply.hookedAt == hook.hookedAt)
		end
		assert(result and result.ok and success.grants == 1, "The full meter grants one catch")
		local minTime, maxTime = (if perfect then 2.6 else 3), (if perfect then 3 else 3.4)
		assert(elapsedAtWin >= minTime - 1e-5 and elapsedAtWin <= maxTime + 1e-5,
			"Five accepted clicks per second must finish in the expected window")
		assert(tap(success, 100).catchResult == result and success.grants == 1)
		assert(lookup(success).status == "Succeeded" and lookup(success).result == result)
		success.advance(0)
		assert(success.presentation().phase == "Catch" and success.presentation().catchId == result.catchId)
	end
end

local timeout = cast(false)
timeout.now = timeout.round.biteAt + 0.2
local snapshot = tap(timeout, 1)
local timeoutHookAt = snapshot.hookedAt
local sequence = 1
local schedule = surges(0.5)
for step = 1, 179 do
	local time = step / 10
	timeout.advance(timeoutHookAt + time - timeout.now)
	local progress = Config.GetCatchProgress(snapshot.progress, snapshot.lastTapAt - timeoutHookAt, time, schedule)
	if progress < 0.45 then
		sequence += 1
		snapshot = tap(timeout, sequence)
		assert(snapshot.progress > 0 and snapshot.progress < 1)
	end
end
assert(lookup(timeout).status == "Unknown", "Keeping some progress alive reaches the full fight duration")
timeout.now = timeoutHookAt + 18
assert(tap(timeout, sequence + 1).catchResult.code == "CatchEscaped", "The 18-second cutoff applies above zero progress")

for _, tapBeforeCancel in { true, false } do
	local canceled = cast(true)
	local canceledHooks = watch(canceled, canceled.client.CatchHooked, true)
	local canceledEvents = watch(canceled, canceled.client.CatchEscaped, false)
	if tapBeforeCancel then
		canceled.now = canceled.round.biteAt
		assert(tap(canceled, 1).progress == 0.47)
	end
	canceled.cancel()
	canceled.begin("NONE")
	local replacement = canceled.presentation()
	canceled.advance(62)
	assert(canceled.presentation() == replacement and canceled.grants == 0 and #canceledEvents == 0)
	assert(#canceledHooks == (if tapBeforeCancel then 1 else 0), "An old timer must not hook a replacement cast")
end
