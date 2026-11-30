local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Modules = ReplicatedStorage.Modules
local Config = require(Modules.FishingConfig)
local Constants = require(Modules.Constants)
local PetFeatureConfig = require(Modules.PetFeatureConfig)
local Assets = require(Modules.FishingAssets)
local BiteSequence = require(Modules.FishingBiteSequence)
local ProjectileMath = require(Modules.FishingProjectileMath)
local RodInventory = require(Modules.RodInventory)
local FishingRoll = require(Modules.FishingRoll)
local Progression = require(Modules.FishingProgression)
local BaitInventory = require(Modules.BaitInventory)
local Depth = require(Modules.FishingDepth)
local ZoneRoll = require(Modules.FishingZoneRoll)
local FishingSpotUtil = require(Modules.FishingSpotUtil)
local ObserverState = require(Modules.FishingObserverState)
local Onboarding = require(Modules.FishingOnboarding)
local Knit = require(ReplicatedStorage.Packages.Knit)
local ItemGrantUtil = require(script.Parent.ItemGrantUtil)
local PlayerDataService = require(script.Parent.PlayerDataService)
local PaidItemPolicy = require(script.Parent.PaidItemPolicy)
local Analytics = require(script.Parent.OnboardingAnalyticsService)

local data = ReplicatedFirst:WaitForChild("Data")
local FishesData = require(data:WaitForChild("FishesData"))
local EggsData = if PetFeatureConfig.Enabled then require(data:WaitForChild("EggsData")) else {}
local BaitsData = require(data:WaitForChild("BaitsData"))
local RodsData = require(data:WaitForChild("RodsData"))
local zones = Depth.Sort(require(data:WaitForChild("ZonesData")))
local pools = ZoneRoll.BuildPools(FishesData, Assets.GetFish)
local mutationRanges = FishingRoll.BuildMutationRanges(require(data:WaitForChild("MutationsData")))
local FishingService = Knit.CreateService({
	Name = "FishingService",
	Client = {
		AnalyticsPresentation = Knit.CreateSignal(),
		CatchEscaped = Knit.CreateSignal(),
		CatchHooked = Knit.CreateSignal(),
	},
})

local sessions = {}
local presentations = {}
local nextPresentationId = 0
local random = Random.new()
local ROUND_LEAD_SECONDS = 0.35
local START_TIMEOUT = 60
local START_HORIZONTAL_TOLERANCE = 5

local function failure(message: string, code: string?)
	return { ok = false, message = message, code = code }
end

local function getLiveCharacter(player: Player): (Model?, BasePart?, Humanoid?)
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if root and root:IsA("BasePart") and humanoid and humanoid.Health > 0 then
		return character, root, humanoid
	end
	return nil, nil, nil
end

local function getSession(player: Player, token)
	local state = sessions[player]
	if state and state.token == token and getLiveCharacter(player) == state.character then
		return state
	end
	return nil
end

local function getStrength(playerData, rod)
	local training = playerData.Training
	return Depth.Strength(training and training.Level or 1, rod.StrengthBoost, training and training.StrengthOffset)
end

local function ownsUltraLuck(profile)
	local passes = profile.Data.GamePasses
	return passes and passes[Constants.GAMEPASS.MEGA_LUCK] == true
end

local function getCastOdds(state, pending)
	local odds = { name = state.zoneName or state.castRating, boosted = false }
	if pending and pending.Kind == "Egg" then
		local egg = EggsData[pending.FishId]
		odds.rows = { { name = egg.DisplayName or egg.EggId, chance = 1 } }
		return odds
	end
	odds.variants = Progression.GetMutationOdds(0, { MutationWeights = {} }, mutationRanges)
	if state.eventFish then
		local fish = FishesData[state.eventFish.FishId]
		odds.rows = { { name = fish.DisplayName or fish.FishID, chance = 1 } }
		return odds
	end
	odds.rows = {}
	for _, row in ipairs(state.fishOdds) do
		table.insert(odds.rows, { name = row.fish.DisplayName, chance = row.chance })
	end
	odds.boosted = state.highBandMultiplier > 1
	if state.round == 0 and #state.eggPool > 0 then
		local eggChance = Config.EggCatchChance
		for _, row in ipairs(odds.rows) do
			row.chance *= 1 - eggChance
		end
		local total = 0
		for _, entry in ipairs(state.eggPool) do
			total += entry.weight
		end
		for _, entry in ipairs(state.eggPool) do
			table.insert(odds.rows, {
				name = entry.fish.DisplayName or entry.fish.EggId,
				chance = entry.weight / total * eggChance,
			})
		end
	end
	return odds
end

local function clearPresentation(player: Player, state)
	if presentations[player] ~= state then
		return
	end
	presentations[player] = nil
	state.deathConnection:Disconnect()
	state.character:SetAttribute(ObserverState.Attribute, nil)
end

local function replicatePresentation(state)
	state.character:SetAttribute(ObserverState.Attribute, ObserverState.Encode(state.presentation))
end

local function publishPresentation(state, phase, now)
	state.presentation.phase = phase
	state.presentation.startedAt = now
	replicatePresentation(state)
end

local function scheduleCatchPresentation(player, state, pending, pressedAt, isNewDiscovery)
	if presentations[player] ~= state or getSession(player, state.token) ~= state then
		return
	end
	local now = Workspace:GetServerTimeNow()
	local liftAt = if state.deepCatch then now else math.max(now, pressedAt + state.struggleTime)
	local bite = state.presentation.bite
	if bite and bite.round == state.round then
		bite.hookedAt, bite.liftAt = pressedAt, liftAt
		replicatePresentation(state)
	end
	task.delay(liftAt - now, function()
		if presentations[player] ~= state or getSession(player, state.token) ~= state then
			return
		end
		state.presentation.bite = nil
		state.presentation.catchKind = pending.Kind
		state.presentation.catchId = pending.FishId
		state.presentation.weight = pending.Weight
		state.presentation.mutationId = pending.MutationId
		state.presentation.isNewDiscovery = isNewDiscovery
		publishPresentation(state, "Catch", liftAt)
	end)
	task.delay(START_TIMEOUT, function()
		clearPresentation(player, state)
	end)
end

local function beginFishing(player: Player, eventSlotId: number?)
	local character, root, humanoid = getLiveCharacter(player)
	if not character or not root or not humanoid then
		return failure("Fishing character unavailable")
	end
	local profile = PlayerDataService:GetProfile(player)
	if not profile or (eventSlotId ~= nil and not profile:IsActive()) then
		return failure("Your fishing data is still loading", "ProfileNotReady")
	end
	local plot = Knit.GetService("PlotSlotService"):GetPlayerPlot(player)
	local part = FishingSpotUtil.GetStartPart(plot)
	if eventSlotId == nil and (not part or not FishingSpotUtil.Contains(part, root, START_HORIZONTAL_TOLERANCE)) then
		return failure("Stand at your fishing spot to start fishing", "OutsideFishingSpot")
	end
	local existing = sessions[player]
	local now = Workspace:GetServerTimeNow()
	if existing and existing.character == character and existing.expiresAt > now then
		return failure("Already fishing")
	end
	local rodId = RodInventory.GetEquippedId(profile.Data)
	local rod = RodsData[rodId]
	if not rod then
		return failure("Fishing rod unavailable")
	end
	local training = Knit.GetService("TrainingService")
	if eventSlotId == nil then
		training:Stop(player, false)
	end
	Progression.Ensure(profile.Data)
	local onboarding = profile.Data.FishingOnboarding
	local stage = onboarding and onboarding.Stage
	local destination
	if eventSlotId ~= nil then
		if root.Anchored
			or humanoid.Sit
			or player:GetAttribute("IsTraining") == true
			or Onboarding.IsActiveStage(stage)
			or Knit.GetService("FishingIntroService"):IsActive(player)
		then
			return failure("Finish what you're doing before joining Secret Fish.", "FishingBusy")
		end
		if part and plot:GetAttribute("OwnerUserId") == player.UserId then
			destination = FishingSpotUtil.GetEntryRootCFrame(part, root, humanoid)
		end
		if not destination then
			return failure("Your fishing spot is unavailable.", "MissingFishingSpot")
		end
	end
	local lesson = if stage == "FirstCatch"
		or (stage == "FinalCatch" and Onboarding.IsUpgradedRod(rod, RodsData[Onboarding.RewardRodId]))
		then stage else nil
	local baitId = BaitInventory.Reconcile(profile.Data)
	local bait = BaitsData[baitId]
	local baitPart = BaitInventory.GetAsset(baitId)
	if not baitPart then
		return failure("Bait model unavailable")
	end
	local strengthLimit = if Onboarding.IsActiveStage(stage) then 0 else profile.Data.FishingStrengthLimit
	local castTarget = Depth.GetCastTarget(zones, getStrength(profile.Data, rod), strengthLimit)
	if not castTarget then
		return failure("Fishing zones unavailable")
	end
	now = Workspace:GetServerTimeNow()
	local eventFish
	local fish, window = Knit.GetService("EventFishService"):GetActiveFish(now)
	if eventSlotId ~= nil and (not fish or not window or window.SlotId ~= eventSlotId) then
		return failure("This Secret Fish event has ended.", "EventExpired")
	end
	if fish and not lesson then
		eventFish = {
			FishId = fish.FishID,
			SlotId = window.SlotId,
			StartsAt = window.StartsAt,
			EndsAt = window.EndsAt,
		}
	end
	local token = HttpService:GenerateGUID(false)
	if destination then
		training:Stop(player, false)
		character:PivotTo(destination * root.CFrame:ToObjectSpace(character:GetPivot()))
		root.AssemblyLinearVelocity, root.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
	end
	local previousPresentation = presentations[player]
	if previousPresentation then
		clearPresentation(player, previousPresentation)
	end
	nextPresentationId += 1
	local state = {
		token = token,
		plot = plot,
		rod = rod,
		rodId = rodId,
		lesson = lesson,
		baitId = baitId,
		bait = bait,
		baitSize = baitPart.Size * Config.BaitFlightScale,
		castTarget = castTarget,
		initialYaw = random:NextNumber(0, 2 * math.pi),
		meterStartsAt = now + 0.25,
		eggPool = if PetFeatureConfig.Enabled then FishingRoll.GetEggPool(EggsData, math.huge, Assets.GetEgg) else {},
		eventFish = eventFish,
		character = character,
		phase = "Preparing",
		expiresAt = math.huge,
		round = 0,
		presentation = {
			id = nextPresentationId,
			plot = plot.Name,
			rodId = rodId,
		},
	}
	state.presentation.baitId, state.presentation.initialYaw = baitId, state.initialYaw
	sessions[player], presentations[player] = state, state
	state.deathConnection = humanoid.Died:Connect(function()
		if sessions[player] == state then
			sessions[player] = nil
		end
		clearPresentation(player, state)
	end)
	publishPresentation(state, "Preparing", now)
	if ownsUltraLuck(profile) then
		task.defer(PaidItemPolicy.Get, player)
	end
	return {
		ok = true,
		token = token,
		rodId = rodId,
		baitId = baitId,
		initialYaw = state.initialYaw,
		meterStartsAt = state.meterStartsAt,
		lesson = lesson,
		maxDepth = state.castTarget,
		eventFish = eventFish,
	}
end

function FishingService.Client:Begin(player: Player)
	return beginFishing(player)
end

function FishingService.Client:SetStrengthLimit(player: Player, limit: unknown)
	local profile = PlayerDataService:GetProfile(player)
	if not profile or not profile:IsActive() then
		return failure("Your fishing data is still loading", "ProfileNotReady")
	end
	local playerData = profile.Data
	local onboarding = playerData.FishingOnboarding
	if not getLiveCharacter(player)
		or FishingService:IsActive(player)
		or player:GetAttribute("IsTraining") == true
		or Onboarding.IsActiveStage(onboarding and onboarding.Stage)
		or Knit.GetService("FishingIntroService"):IsActive(player)
	then
		return failure("Finish what you're doing before adjusting strength.", "FishingBusy")
	end
	if type(limit) ~= "number" or Depth.NormalizeStrengthLimit(limit) ~= limit then
		return failure("Invalid fishing strength", "InvalidFishingStrength")
	end
	local rod = RodsData[RodInventory.GetEquippedId(playerData)]
	if not rod then
		return failure("Fishing rod unavailable")
	end
	local strength = getStrength(playerData, rod)
	local maximum = Depth.GetCastTarget(zones, strength)
	if not maximum or limit > maximum then
		return failure("That strength is outside your current range.", "InvalidFishingStrength")
	end
	local selection = if limit == 0 then 0 else Depth.GetCastTarget(zones, strength, limit)
	playerData.FishingStrengthLimit = selection
	player:SetAttribute(Depth.StrengthLimitAttribute, selection)
	return { ok = true, limit = selection }
end

function FishingService.Client:JoinEvent(player: Player, slotId: number)
	if typeof(slotId) ~= "number" then
		return failure("This Secret Fish event has ended.", "EventExpired")
	end
	return beginFishing(player, slotId)
end

function FishingService.Client:Cast(player: Player, token)
	local state = getSession(player, token)
	local receivedAt = Workspace:GetServerTimeNow()
	if not state or state.phase ~= "Preparing" or receivedAt < state.meterStartsAt then
		return failure("Cast unavailable")
	end
	local elapsed = receivedAt - state.meterStartsAt - Config.GetFishingInputDelay(player)
	local progress = Config.GetCastMeterProgress(elapsed)
	local depth, zone, zoneIndex = Depth.Cast(zones, state.castTarget, progress)
	if not depth or not zone then
		return failure("Fishing depth unavailable", "InvalidFishingDepth")
	end
	local ordinary = not state.eventFish
	local pool = pools[zone.ZoneId]
	if ordinary and (not pool or #pool == 0) then
		return failure("No fish available in " .. zone.DisplayName, "EmptyFishingZone")
	end
	local prototype = Workspace:FindFirstChild("RoundPondPrototype")
	local diveZones = prototype and prototype:FindFirstChild("DiveZones")
	local top = diveZones and diveZones:GetAttribute("TopY")
	if typeof(top) ~= "number" or math.abs(top) >= math.huge or top ~= top then
		return failure("Fishing water level unavailable", "MissingFishingWaterLevel")
	end
	local profile = PlayerDataService:GetProfile(player)
	if not profile then
		return failure("Fishing data unavailable")
	end
	local policy
	if ordinary and ownsUltraLuck(profile) then
		policy = PaidItemPolicy.GetCached(player)
		if not policy then
			task.defer(PaidItemPolicy.Get, player)
		end
	end
	state.highBandMultiplier = if policy and policy.ArePaidRandomItemsRestricted == false
		then Progression.ULTRA_LUCK_HIGH_BAND_WEIGHT else 1
	state.fishingDepth = depth
	state.zoneName = zone.DisplayName
	state.revealZoneProbability = if ordinary and not state.lesson
		then Depth.GetRevealZoneProbability(zoneIndex, #zones)
		else nil
	state.diveTime = Config.GetDiveTime(state.fishingDepth)
	state.castLuck = state.bait.BaitPower + 1
	state.fishOdds = if ordinary
		then ZoneRoll.GetOdds(pool, zoneIndex, (depth - zone.MinDepth) / (zone.MaxDepth - zone.MinDepth),
			state.bait.BaitPower, state.highBandMultiplier)
		else nil
	state.targetY = top - depth
	local now = Workspace:GetServerTimeNow()
	local rating = Config.GetCastRating(progress)
	state.castProgress, state.castRating = progress, rating.Id
	local distance = Config.FixedCastDistance
	state.phase, state.distance = "Waiting", distance
	local flightTime = ProjectileMath.FlightTime(distance)
	local presentation = Config.GetCastProfile(state.castRating)
	state.earliestLanding = now + presentation.LeadTime + presentation.ReleaseTime + flightTime
	state.spin = state.initialYaw + flightTime * 7
	state.expiresAt = math.huge
	state.presentation.distance, state.presentation.castRating = distance, state.castRating
	state.presentation.depth, state.presentation.targetY, state.presentation.diveTime =
		state.fishingDepth, state.targetY, state.diveTime
	publishPresentation(state, "Cast", now)
	if state.lesson then
		Analytics:Step(player, state.lesson .. "Cast")
	end
	if Analytics:SampleFishingCast() then
		state.sampledCast = true
		Analytics:Growth(player, "CL_FishingCast_v1", 1, state.rodId, state.bait.BaitPower, state.castRating)
	end
	return {
		ok = true,
		distance = distance,
		castRating = state.castRating,
		castProgress = progress,
		odds = getCastOdds(state),
		depth = state.fishingDepth,
		targetY = state.targetY,
		diveTime = state.diveTime,
		luck = state.castLuck,
	}
end

local function deepCatchProgress(catch, biteAt)
	return {
		progress = catch.progress,
		lastTapAt = catch.lastTapAt or catch.hookedAt or biteAt,
		sequence = catch.sequence,
		hookedAt = catch.hookedAt,
	}
end

local function escapeDeepCatch(player, state, catch)
	state.phase, state.pending = "Escaped", nil
	state.expiresAt = catch.deadline + START_TIMEOUT
	local result = failure(Config.Bite.Text.Escaped, "CatchEscaped")
	state.hookResult = result

	local bite = state.presentation.bite
	if bite and bite.round == state.round then
		bite.escapedAt = catch.deadline
		replicatePresentation(state)
	end
	FishingService.Client.CatchEscaped:Fire(player, state.token, state.round)

	-- The player normally closes the session when the empty reel starts.
	task.delay(START_TIMEOUT, function()
		if sessions[player] == state then
			sessions[player] = nil
			clearPresentation(player, state)
		end
	end)
	return result
end

local function scheduleDeepCatchEscape(player, state, catch, delaySeconds)
	task.delay(delaySeconds, function()
		if getSession(player, state.token) ~= state or state.deepCatch ~= catch or state.phase ~= "Waiting" then
			return
		end
		local remaining = catch.deadline - Workspace:GetServerTimeNow()
		if remaining > 0 then
			scheduleDeepCatchEscape(player, state, catch, remaining)
		else
			escapeDeepCatch(player, state, catch)
		end
	end)
end

local function startDeepCatch(player, state, catch, hookedAt, perfect)
	catch.hookedAt = hookedAt
	catch.progress = if perfect then Config.DeepCatch.PerfectProgress else Config.DeepCatch.InitialProgress
	catch.deadline = hookedAt + Config.GetCatchDeadline(catch.progress, 0, catch.surges)
	state.presentation.bite.hookedAt = hookedAt
	replicatePresentation(state)
	FishingService.Client.CatchHooked:Fire(player, state.token, state.round, deepCatchProgress(catch, state.biteAt))
	scheduleDeepCatchEscape(player, state, catch, math.max(0, catch.deadline - Workspace:GetServerTimeNow()))
end

local function autoHookDeepCatch(player, state, catch, now)
	if not catch.hookedAt and now >= catch.autoHookAt then
		startDeepCatch(player, state, catch, catch.autoHookAt, false)
	end
end

local function scheduleDeepCatchAutoHook(player, state, catch)
	task.delay(math.max(0, catch.autoHookAt - Workspace:GetServerTimeNow()), function()
		if getSession(player, state.token) ~= state or state.deepCatch ~= catch or state.phase ~= "Waiting"
			or catch.hookedAt then
			return
		end
		local now = Workspace:GetServerTimeNow()
		if now < catch.autoHookAt then
			scheduleDeepCatchAutoHook(player, state, catch)
		else
			autoHookDeepCatch(player, state, catch, now)
		end
	end)
end

function FishingService.Client:NextRound(player: Player, token, previousRound)
	local state = getSession(player, token)
	local now = Workspace:GetServerTimeNow()
	if
		not state
		or state.phase ~= "Waiting"
		or previousRound ~= state.round
	then
		return failure("Fishing round unavailable")
	end
	local nextRoundAt = state.retryAt or state.earliestLanding
	if now < nextRoundAt then
		return { ok = false, code = "RoundNotReady", retryAfter = nextRoundAt - now }
	end
	local startedAt = now + ROUND_LEAD_SECONDS
	local luck = state.castLuck
	local profile = PlayerDataService:GetProfile(player)
	if not profile then
		return failure("Fishing data unavailable")
	end
	local pending = state.pending
	local odds = getCastOdds(state, pending)
	if not pending or pending.Kind == "Fish" then
		local eventFish = state.eventFish
		local kind, fish, chance = "Fish", nil, 1
		if eventFish then
			fish = FishesData[eventFish.FishId]
		elseif state.round == 0 and #state.eggPool > 0 and random:NextNumber() < Config.EggCatchChance then
			kind, fish = "Egg", FishingRoll.Choose(state.eggPool, 1, random)
		else
			local row = ZoneRoll.Choose(state.fishOdds, random)
			fish = row and row.fish
			chance = row and row.chance or 0
			if state.round == 0 and #state.eggPool > 0 then
				chance *= 1 - Config.EggCatchChance
			end
		end
		if not fish then
			return failure("Catch unavailable")
		end
		local weight = if kind == "Egg" then FishingRoll.RollWeight(fish.DefaultWeight, math.huge, random) else fish.DefaultWeight
		local mutationId, mutationChance = FishingRoll.RollMutation(mutationRanges, random)
		local catchChanceDenominator, revealChanceDenominator, castCatchProbability
		if kind == "Fish" then
			local rolledWeight, _, sizeChance = FishingRoll.RollWeightLucky(fish.DefaultWeight, math.huge, luck, random)
			weight = rolledWeight
			local probability = chance * mutationChance * sizeChance
			local denominator = 1 / probability
			if denominator < math.huge then
				catchChanceDenominator = math.max(1, math.round(denominator))
				if state.revealZoneProbability then
					local revealDenominator = 1 / (probability * state.revealZoneProbability)
					if revealDenominator < math.huge then
						revealChanceDenominator = math.round(revealDenominator)
						castCatchProbability = probability
					end
				end
			end
		end
		pending = {
			Id = HttpService:GenerateGUID(false),
			Kind = kind,
			FishId = if kind == "Fish" then fish.FishID else fish.EggId,
			Weight = weight,
			MutationId = mutationId,
			CatchChanceDenominator = catchChanceDenominator,
			RevealChanceDenominator = revealChanceDenominator,
			CastCatchProbability = castCatchProbability,
		}
	end
	local catchKind = pending.Kind
	local fish = if catchKind == "Egg" then EggsData[pending.FishId] else FishesData[pending.FishId]
	local template = fish and (if catchKind == "Egg" then Assets.GetEgg(fish.Model) else Assets.GetFish(fish.Model))
	if not template then
		return failure("Fish model unavailable")
	end
	local seed, motionSeed = random:NextInteger(1, 2 ^ 30), random:NextInteger(1, 2 ^ 30)
	local readyAt = if state.round == 0 then startedAt + Config.GetLandingSettleTime(state.diveTime) else startedAt
	local entrance = Config.GetDeepCatchEntrance(catchKind, false, state.fishingDepth)
	if entrance and state.round == 0 then
		local transition = Config.Transition.DeepCatch
		readyAt += transition.Cover + transition.Hold
	end
	local biteAt, biteEndsAt, struggleTime, displayScale = BiteSequence.GetBiteWindow(
		template,
		state.baitSize,
		startedAt,
		readyAt,
		seed,
		motionSeed,
		state.spin,
		fish,
		catchKind,
		false,
		pending.Weight,
		entrance
	)
	state.deepCatch = if entrance then {
		progress = Config.DeepCatch.InitialProgress,
		sequence = 0,
		autoHookAt = biteAt + Config.DeepCatch.AutoHookTime,
		surges = Config.GetCatchSurges(Random.new(seed)),
	} else nil
	state.pending = pending
	state.round += 1
	state.hookResult = nil
	state.roundLuck = luck
	state.fishId = pending.FishId
	state.catchKind, state.catchId = catchKind, if catchKind == "Egg" then fish.EggId else fish.FishID
	state.biteAt, state.biteEndsAt, state.struggleTime = biteAt, biteEndsAt, struggleTime
	state.retryAt = biteEndsAt + Config.Bite.EscapeTime
	state.presentation.bite = if catchKind == "Fish" then {
		round = state.round,
		fishId = fish.FishID,
		scale = displayScale,
		entrance = entrance,
		startedAt = startedAt,
		readyAt = readyAt,
		biteAt = biteAt,
		biteEndsAt = if biteEndsAt < math.huge then biteEndsAt else nil,
		retryAt = if biteEndsAt < math.huge then biteEndsAt + Config.Bite.EscapeTime else nil,
		seed = seed,
		motionSeed = motionSeed,
	} else nil
	replicatePresentation(state)
	if state.deepCatch then
		scheduleDeepCatchAutoHook(player, state, state.deepCatch)
	end
	return {
		ok = true,
		round = state.round,
		fishId = fish.FishID,
		catchKind = state.catchKind,
		catchId = state.catchId,
		weight = pending.Weight,
		startedAt = startedAt,
		readyAt = readyAt,
		entrance = entrance,
		biteAt = biteAt,
		biteEndsAt = if entrance then nil else biteEndsAt,
		retryAt = if entrance then nil else state.retryAt,
		seed = seed,
		motionSeed = motionSeed,
		luck = state.roundLuck,
		castRating = state.castRating,
		odds = odds,
		sentAt = Workspace:GetServerTimeNow(),
	}
end

local function claimHook(player, state, pending, pressedAt, now)
	local profile = PlayerDataService:GetProfile(player)
	if not profile then
		state.phase = "Waiting"
		return failure("Fishing data unavailable")
	end
	if pending.Kind == "Egg" then
		-- Eggs use the pet inventory grant flow.
		if not PetFeatureConfig.Enabled then
			state.phase = "Waiting"
			return failure(PetFeatureConfig.DisabledMessage)
		end
		local uuid, eggError = Knit.GetService("EggService"):GiveEgg(player, pending.FishId)
		if not uuid then
			state.phase = "Waiting"
			return failure(eggError or "Could not store the egg")
		end
		state.pending = nil
		state.phase, state.expiresAt = "Claimed", now + START_TIMEOUT
		scheduleCatchPresentation(player, state, pending, pressedAt, false)
		return { ok = true, catchKind = "Egg", catchId = pending.FishId, eggUid = uuid }
	end
	local baitPower = state.bait.BaitPower
	local committed = false
	local succeeded, granted, err = pcall(ItemGrantUtil.Grant, player, pending.FishId, {
		Weight = pending.Weight,
		MutationId = pending.MutationId,
		InstanceId = pending.Id,
		CountTowardTotalWeight = true,
		RecordFishingCatch = true,
		BeforeCommit = function()
			if
				PlayerDataService:GetProfile(player) ~= profile
				or getSession(player, state.token) ~= state
				or state.pending ~= pending
			then
				return false, "Catch no longer active"
			end
			return true
		end,
		OnCommitted = function()
			state.caughtUid = pending.Id
			state.pending = nil
			committed = true
			if state.lesson == "FirstCatch" and Onboarding.Advance(player, profile.Data, "FirstCatch", "PlaceFish", pending.Id) then
				Analytics:Step(player, "FirstCatchCaught")
			elseif state.lesson == "FinalCatch" and Onboarding.Advance(player, profile.Data, "FinalCatch", "Complete") then
				Analytics:Step(player, "FinalCatchCaught")
			end
			if state.sampledCast then
				Analytics:Growth(player, "CL_FishingCatch_v1", pending.Weight, state.rodId, baitPower, state.castRating)
				Analytics:Growth(player, "CL_FishWeight_v1", pending.Weight, pending.FishId, state.rodId,
					pending.MutationId or "None")
			end
		end,
	})
	if not committed then
		state.phase = "Waiting"
		warn("FishingService: " .. tostring(if succeeded then err else granted))
		return failure(
			if succeeded then (err or "Could not put the fish in your backpack") else "Could not store your catch"
		)
	end
	state.phase, state.expiresAt = "Claimed", now + START_TIMEOUT
	local isNewDiscovery = succeeded and granted and granted.IsNewDiscovery == true or false
	scheduleCatchPresentation(player, state, pending, pressedAt, isNewDiscovery)
	if not succeeded then
		warn("FishingService: catch committed; presentation failed: " .. tostring(granted))
	end
	return {
		ok = true,
		weight = pending.Weight,
		catchKind = "Fish",
		catchId = pending.FishId,
		mutationId = pending.MutationId,
		catchChanceDenominator = pending.CatchChanceDenominator,
		revealChanceDenominator = pending.RevealChanceDenominator,
		castCatchProbability = pending.CastCatchProbability,
		isNewDiscovery = isNewDiscovery,
	}
end

function FishingService.Client:Hook(player: Player, token, round, clickTime)
	local state = getSession(player, token)
	local now = Workspace:GetServerTimeNow()
	local pending = state and state.pending
	if
		not state
		or not pending
		or state.phase ~= "Waiting"
		or state.round == 0
		or state.round ~= round
		or state.deepCatch
	then
		return failure("Missed the bite")
	end
	local pressedAt = Config.GetHookTime(now, clickTime, state.biteAt, state.biteEndsAt, player:GetNetworkPing())
	if not pressedAt then
		local result = failure("Missed the bite")
		state.hookResult = result
		return result
	end

	-- A duplicate request cannot grant again while this call is waiting for the backpack.
	state.hookResult = nil
	state.phase = "Claiming"
	local result = claimHook(player, state, pending, pressedAt, now)
	state.hookResult = result
	return result
end

function FishingService.Client:TapCatch(player: Player, token, round, sequence)
	local state = getSession(player, token)
	if not state or state.round ~= round or not state.deepCatch then
		return failure("Fishing round unavailable")
	end
	if state.hookResult then
		return { catchResult = state.hookResult, hookedAt = state.deepCatch.hookedAt }
	end
	if state.phase == "Claiming" then
		return { pending = true, hookedAt = state.deepCatch.hookedAt }
	end
	local now = Workspace:GetServerTimeNow()
	if state.phase ~= "Waiting" or not state.pending then
		return failure("Fishing round unavailable")
	end
	local catch = state.deepCatch
	autoHookDeepCatch(player, state, catch, now)
	if catch.deadline and now >= catch.deadline then
		return { catchResult = escapeDeepCatch(player, state, catch) }
	end
	if now < state.biteAt or type(sequence) ~= "number" or sequence % 1 ~= 0 or sequence <= catch.sequence then
		return deepCatchProgress(catch, state.biteAt)
	end
	catch.sequence = sequence
	local settings = Config.DeepCatch
	local lastTapAt = catch.lastTapAt
	if lastTapAt and now - lastTapAt < settings.MinTapInterval - 0.000001 then
		return deepCatchProgress(catch, state.biteAt)
	end

	catch.lastTapAt = now
	if not catch.hookedAt then
		startDeepCatch(player, state, catch, now, now <= state.biteAt + settings.PerfectHookTime)
		return deepCatchProgress(catch, state.biteAt)
	end
	local elapsed = now - catch.hookedAt
	local progressAt = if lastTapAt then lastTapAt - catch.hookedAt else 0
	local progress = Config.GetCatchProgress(catch.progress, progressAt, elapsed, catch.surges)
	catch.progress = math.min(1, progress + settings.TapGain)
	if catch.progress < 1 then
		catch.deadline = catch.hookedAt + Config.GetCatchDeadline(catch.progress, elapsed, catch.surges)
		return deepCatchProgress(catch, state.biteAt)
	end

	-- Switch state before the grant can yield. All competing taps share this one result.
	state.phase = "Claiming"
	local result = claimHook(player, state, state.pending, catch.hookedAt, now)
	if not result.ok then
		state.phase = "CatchFailed"
		clearPresentation(player, state)
	end
	state.hookResult = result
	return { catchResult = result, hookedAt = catch.hookedAt }
end

function FishingService.Client:GetHookResult(player, token, round)
	local state = getSession(player, token)
	if not state or state.round == 0 or state.round ~= round then
		return { status = "Unknown" }
	end
	local catch = state.deepCatch
	if state.hookResult then
		return { status = if state.hookResult.ok then "Succeeded" else "Rejected", result = state.hookResult,
			hookedAt = catch and catch.hookedAt }
	end
	local reply = if catch then deepCatchProgress(catch, state.biteAt) else {}
	reply.status = if state.phase == "Claiming" then "Pending" else "Unknown"
	return reply
end

function FishingService.Client:Cancel(player: Player, token, finished, emptyReelRound)
	local state = sessions[player]
	if state and state.token == token then
		sessions[player] = nil
		if
			finished ~= true
			and (state.phase == "Waiting" or state.phase == "Escaped")
			and state.round > 0
			and state.round == emptyReelRound
			and getLiveCharacter(player) == state.character
		then
			local now = Workspace:GetServerTimeNow()
			state.presentation.bite = nil
			state.presentation.expiresAt = now + ObserverState.EmptyReelDuration
			publishPresentation(state, "EmptyReel", now)
			task.delay(ObserverState.EmptyReelDuration, function()
				clearPresentation(player, state)
			end)
		else
			clearPresentation(player, state)
		end
		if finished == true and state.phase == "Claimed" and state.caughtUid then
			if state.lesson then
				Analytics:Detail(player, state.lesson, "ContinueConfirmed")
			end
			ItemGrantUtil.EquipCaughtFish(player, state.character, state.caughtUid)
			return state.caughtUid
		end
	end
end

function FishingService:IsActive(player)
	local state = sessions[player]
	return state ~= nil and getLiveCharacter(player) == state.character
end

function FishingService:KnitStart()
	self.Client.AnalyticsPresentation:Connect(function(player, token, detail)
		local state = getSession(player, token)
		if state and state.lesson then
			Analytics:FishingPresentation(player, state.lesson, state.phase, state.round, detail)
		end
	end)
	local slotService = Knit.GetService("PlotSlotService")
	slotService.SlotReleased:Connect(function(plot)
		for player, state in pairs(presentations) do
			if state.plot == plot and plot:GetAttribute("OwnerUserId") ~= player.UserId then
				if sessions[player] == state then
					sessions[player] = nil
				end
				clearPresentation(player, state)
			end
		end
	end)
	local function bind(player: Player)
		player.CharacterRemoving:Connect(function(character)
			local state = sessions[player]
			if state and state.character == character then
				sessions[player] = nil
			end
			local presentation = presentations[player]
			if presentation and presentation.character == character then
				clearPresentation(player, presentation)
			end
		end)
	end
	Players.PlayerAdded:Connect(bind)
	Players.PlayerRemoving:Connect(function(player)
		sessions[player] = nil
		local presentation = presentations[player]
		if presentation then
			clearPresentation(player, presentation)
		end
	end)
	for _, player in ipairs(Players:GetPlayers()) do
		bind(player)
	end
end

return FishingService
