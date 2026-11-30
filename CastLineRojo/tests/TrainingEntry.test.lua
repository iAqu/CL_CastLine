local function noop() end
local modules = "../src/ReplicatedStorage/Modules/"
local config = require(modules .. "TrainingConfig")
local progress = require(modules .. "TrainingProgress")
local zero, spawn, outside = {}, {}, {}
local now, inside, fishing = 100, true, false
local data = { Training = { Level = 1, Xp = 0, TrainingID = "Training_101" }, Wins = 5000 }
local attributes, published = {}, {}
local humanoid = {
	Health = 100,
	WalkSpeed = 16,
	AutoRotate = true,
	Move = noop,
	UnequipTools = noop,
	FindFirstChildOfClass = noop,
}
local point = setmetatable({}, { __sub = function() return { Magnitude = 0 } end })
local root = { Anchored = false, Position = point }
-- Multiplication is immaterial to the service test. The real character lock still places the root.
local gripFrame = setmetatable({}, { __mul = noop })
local hand = { CFrame = setmetatable({}, { __mul = function() return gripFrame end }) }
local character = { pivot = outside, pivots = 0 }
function character:FindFirstChild(name)
	return if name == "HumanoidRootPart" then root elseif name == "RightHand" then hand else nil
end
function character:FindFirstChildOfClass(name)
	return if name == "Humanoid" then humanoid else nil
end
function character:GetPivot() return self.pivot end
function character:PivotTo(frame)
	self.pivot = frame
	self.pivots += 1
end
root.Parent, humanoid.Parent = character, character
local player = { UserId = 1, Character = character }
function player:SetAttribute(name, value) attributes[name] = value end
local plot = {
	GetAttribute = function() return player.UserId end,
	FindFirstChild = function() return { Position = point } end,
}
local spot = {
	Contains = function() return inside end,
	SpawnCFrame = function() return spawn end,
	ExitCFrame = function() return outside end,
}
local equipped, destroyed = 0, 0
local handle = {
	IsA = function() return true end,
	CFrame = { ToObjectSpace = noop },
}
local template = {}
function template:Clone()
	equipped += 1
	return {
		PrimaryPart = handle,
		GetDescendants = function() return {} end,
		PivotTo = noop,
		GetPivot = noop,
		Destroy = function() destroyed += 1 end,
	}
end
local nextAssetsAvailable = false
local knitServices = {
	PlotSlotService = { GetPlayerPlot = function() return plot end },
	FishingService = { IsActive = function() return fishing end },
	FishingIntroService = { IsActive = function() return false end },
}
local dependencies = {
	Knit = {
		CreateService = function(service) service.Client.Server = service; return service end,
		CreateSignal = function()
			return { Fire = function(_, _, value) table.insert(published, value) end }
		end,
		GetService = function(name) return knitServices[name] end,
	},
	TrainingProgress = progress,
	TrainingConfig = config,
	FishingOnboarding = require(modules .. "FishingOnboarding"),
	TrainingSpotUtil = spot,
	TrainingGrip = { GetC0 = function() return gripFrame end },
	TrainingDisplay = {
		Sync = noop,
		GetTemplates = function(item)
			return if item.TrainingID == "Training_113" and not nextAssetsAvailable then nil else template
		end,
	},
	TrainingData = {
		Training_101 = { TrainingID = "Training_101", LayoutOrder = 1, XpPerRep = 1 },
		Training_112 = { TrainingID = "Training_112", LayoutOrder = 12, XpPerRep = 2048 },
		Training_113 = { TrainingID = "Training_113", LayoutOrder = 13, XpPerRep = 4096, Price = 2500 },
	},
	TrainingLevelsData = { { Level = 1, XpToNextLevel = 100 }, { Level = 2, XpToNextLevel = 0 } },
	PlayerDataService = {
		GetProfile = function() return { Data = data } end,
		AdjustWins = function(_, _, delta)
			data.Wins += delta
			return true
		end,
	},
	OnboardingAnalyticsService = { Growth = noop },
}
local names = setmetatable({}, { __index = function(_, name) return name end })
local lock = assert(loadstring(assert(io.open("src/ReplicatedStorage/Modules/TrainingCharacterLock.lua")):read("*a")))
setfenv(lock, setmetatable({ Vector3 = { zero = zero } }, { __index = getfenv() }))
dependencies.TrainingCharacterLock = lock()
local chunk = assert(loadstring(assert(io.open("src/ServerScriptService/Services/TrainingService.lua")):read("*a")))
setfenv(chunk, setmetatable({
	game = { GetService = function(_, name)
		if name == "ReplicatedStorage" then
			return {
				Modules = names,
				Packages = names,
				FindFirstChild = noop,
			}
		end
		return { Data = names }
	end },
	script = { Parent = names },
	require = function(name) return dependencies[name] or {} end,
	os = { clock = function() return now end, time = function() return now end },
	workspace = { GetServerTimeNow = function()
		return now
	end },
	Vector3 = { zero = zero },
	Instance = { new = function() return {} end },
}, { __index = getfenv() }))
local service = chunk()
local client = service.Client
local function step(dt)
	service:_step(player, dt or config.ScanInterval)
	return service:GetSnapshot(player)
end
local function leaveAndReenter()
	inside = false
	step()
	inside = true
	return assert(step().entryId)
end

client:SetAllowed(player, true)
local pending = step()
local first = assert(pending.entryId)
assert(not pending.active and attributes.IsTraining == false and not root.Anchored and equipped == 0)
assert(character.pivot == outside and not data.Training.ResumeActive)
assert(step(config.RepInterval * 10).xp == 0 and step().entryId == first)
assert(not client:ResolveEntry(player, first + 1, true).active and published[#published].entryId == first)

now += config.EntryTimeout
assert(client:ResolveEntry(player, first, true).entryId == nil)
assert(step().entryId == nil and not root.Anchored and equipped == 0)
local second = leaveAndReenter()
assert(second > first and client:ResolveEntry(player, first, false).entryId == second)
local active = client:ResolveEntry(player, second, true)
assert(active.active and active.entryId == second and attributes.IsTraining)
assert(root.Anchored and character.pivot == spawn and equipped == 1 and data.Training.ResumeActive)
assert(client:ResolveEntry(player, second, true).revision == active.revision and character.pivots == 1)
assert(step(config.RepInterval * 2).xp == 2)
assert(not client:Stop(player).active and not root.Anchored and character.pivot == outside and destroyed == 1)
client:Stop(player)
assert(character.pivots == 2 and not data.Training.ResumeActive)

local third = leaveAndReenter()
inside = false
assert(client:ResolveEntry(player, third, true).entryId == nil)
assert(equipped == 1 and not root.Anchored)
inside = true
local fourth = assert(step().entryId)
fishing = true
assert(step().entryId == nil)
assert(not client:ResolveEntry(player, fourth, true).active)
fishing = false
local fifth = assert(step().entryId)
assert(client:ResolveEntry(player, fifth, true).active)
humanoid.Health = 0
assert(step().entryId == nil and not root.Anchored and destroyed == 2)
humanoid.Health = 100
local sixth = assert(step().entryId)
assert(client:ResolveEntry(player, fifth, false).entryId == sixth)
assert(client:ResolveEntry(player, sixth, false).entryId == nil and step().entryId == nil)

data.Training.TrainingID = "Training_112"
assert(client:ResolveEntry(player, leaveAndReenter(), true).active)
local originalBarbell = service:_state(player).barbell
assert(not client:Upgrade(player, "Training_112").ok)
assert(data.Wins == 5000 and data.Training.TrainingID == "Training_112")
assert(service:_state(player).barbell == originalBarbell)
nextAssetsAvailable = true
assert(client:Upgrade(player, "Training_112").ok)
assert(data.Wins == 2500 and data.Training.TrainingID == "Training_113")
assert(service:GetSnapshot(player).active and service:_state(player).barbell ~= originalBarbell)

client:Stop(player)
data.Training.TrainingID = "Training_101"
assert(client:ResolveEntry(player, leaveAndReenter(), true).active, "Start a fresh training session")
local state = service:_state(player)
local function advanceTo(time)
	local dt = time - now
	now = time
	return step(dt)
end

local function hasOfferDelayAfter(time)
	local nextOffer = state.nextBonusAt
	return nextOffer ~= nil and nextOffer >= time + 4 and nextOffer <= time + 6
end

assert(hasOfferDelayAfter(now), "First offer is scheduled 4–6 seconds after entry")
assert(advanceTo(state.nextBonusAt - 0.25).bonusOffer == nil, "No offer before its deadline")
local missed = assert(advanceTo(state.nextBonusAt).bonusOffer, "First scheduled offer appears")
assert(missed.expiresAt == now + 5, "Each offer lasts five seconds")
now = missed.expiresAt
assert(not client:ClaimBonus(player, missed.id).bonusActive, "An expired offer cannot be claimed")
assert(not step(0).bonusOffer and hasOfferDelayAfter(missed.expiresAt), "An expired offer starts a fresh 4–6 second wait")

data.Training.Xp = 0
local offer = assert(advanceTo(state.nextBonusAt).bonusOffer, "The next offer appears")
assert(offer.id > missed.id and not client:ClaimBonus(player, missed.id).bonusActive, "Prior offer IDs remain invalid")
inside = false
assert(not client:ClaimBonus(player, offer.id).bonusActive, "Claim requires the player to be in the training zone")
inside = true
data.GamePasses = { DoubleTrain = true }
data.Training.Xp, state.elapsed = 0, 0
local startedBatch = now
local speed = 1
state.track = { AdjustSpeed = function(_, value) speed = value end, Stop = noop, Destroy = noop }
now += 0.75
local boosted = client:ClaimBonus(player, offer.id)
assert(boosted.bonusOffer == nil and boosted.bonusActive.id == offer.id and speed == 3, "Claim consumes the offer and triples animation speed")
assert(boosted.bonusActive.endsAt == now + 5 and boosted.xp == 0 and boosted.xpPerRep == 2, "Claim starts a five-second boost without awarding XP early")
assert(client:ClaimBonus(player, offer.id).revision == boosted.revision, "A duplicate claim cannot alter the snapshot")
now = startedBatch + 6
local expired = step(6)
assert(expired.xp == 2 * 2 + 10 * 6 and expired.bonusActive == nil and speed == 1, "Only ten of twelve batched reps earn 6× XP with DoubleTrain")
assert(hasOfferDelayAfter(boosted.bonusActive.endsAt), "The 4–6 second cooldown starts at the boost expiry")

data.Training.Xp = 0
data.FishingOnboarding = { Stage = "StopTraining" }
assert(not advanceTo(state.nextBonusAt).bonusOffer and state.nextBonusAt == nil, "The tutorial suppresses bonus offers")
data.FishingOnboarding.Stage = "Complete"
assert(not step(0).bonusOffer and hasOfferDelayAfter(now), "Leaving the tutorial starts a new wait")
data.Training.Level, data.Training.Xp = 2, 0
assert(not advanceTo(state.nextBonusAt).bonusOffer and state.nextBonusAt == nil, "MAX suppresses bonus offers")
data.Training.Level = 1
step(0)
local beforeStop = assert(advanceTo(state.nextBonusAt).bonusOffer, "Offer returns after restoring a trainable level")
data.GamePasses = {}
data.Training.Xp, state.elapsed = 0, 0
state.track = { AdjustSpeed = function(_, value) speed = value end, Stop = noop, Destroy = noop }
assert(client:ClaimBonus(player, beforeStop.id).bonusActive, "The pending offer can be claimed before stopping")
assert(step(0.5).xp == 3 and speed == 3, "An ordinary player's boosted rep earns 3× XP and plays at 3× speed")
assert(not client:Stop(player).bonusActive and state.nextBonusAt == nil and speed == 1, "Stop clears boost and schedule and restores animation speed")
assert(client:ResolveEntry(player, leaveAndReenter(), true).active, "Re-entry starts a new session")
assert(not client:ClaimBonus(player, beforeStop.id).bonusActive and hasOfferDelayAfter(now), "The previous offer cannot cross training sessions")
