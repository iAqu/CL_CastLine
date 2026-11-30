local Depth = require("../src/ReplicatedStorage/Modules/FishingDepth")
local Progress = require("../src/ReplicatedStorage/Modules/TrainingProgress")
local server = "src/ServerScriptService/"

local player = { attributes = {} }
function player:SetAttribute(name, value)
	self.attributes[name] = value
end

local profile = { Data = {
	Strength = 10,
	EquippedRodId = "Rod_101",
	Training = { Level = 47, Xp = 3, TrainingID = "Training_101" },
} }
local dataService = {}
function dataService:GetProfile(target)
	return if target == player then profile else nil
end
function dataService:AdjustStrength(_, amount)
	profile.Data.Strength += amount
end

local changes = {}
local modules = {
	Knit = {
		CreateService = function(info)
			return info
		end,
		CreateSignal = function()
			return { Fire = function(_, target, snapshot)
				assert(target == player)
				table.insert(changes, snapshot)
			end }
		end,
	},
	TrainingProgress = Progress,
	FishingDepth = Depth,
	RodInventory = { GetEquippedId = function(data) return data.EquippedRodId end },
	RodsData = { Rod_101 = { StrengthBoost = 0.1 }, Rod_102 = { StrengthBoost = 0.2 } },
	TrainingData = { Training_101 = { XpPerRep = 1 } },
	TrainingLevelsData = {
		["47"] = { Level = 47, XpToNextLevel = 5, MaxCatchWeight = 470 },
		["48"] = { Level = 48, XpToNextLevel = 0, MaxCatchWeight = 480 },
	},
	TrainingConfig = { RepInterval = 1 },
	PlayerDataService = dataService,
}
local moduleNames = setmetatable({}, { __index = function(_, name) return name end })
local services = {
	ServerScriptService = { Services = moduleNames },
	ReplicatedFirst = { Data = moduleNames },
	ReplicatedStorage = { Modules = moduleNames, Packages = moduleNames },
}
local environment = setmetatable({
	game = { GetService = function(_, name) return services[name] end },
	script = { Parent = moduleNames },
	require = function(name) return modules[name] or {} end,
}, { __index = getfenv() })
local function loadModule(path)
	local source = assert(io.open(server .. path)):read("*a")
	return setfenv(assert(loadstring(source)), environment)()
end

local training = loadModule("Services/TrainingService.lua")
modules.TrainingService = training
local command = loadModule("Cmdr/Commands/AdjustPlayerStrengthServer.lua")
local context = { Executor = player }
local function strength(boost)
	local data = profile.Data.Training
	return Depth.Strength(data.Level, boost, data.StrengthOffset)
end

assert(strength(0.1) == 558, "Existing saves start with the rod-adjusted training strength")
local result = command(context, player, 600)
assert(strength(0.1) == 600, "Cmdr must change fishing strength instead of the legacy Rebirth strength")
assert(result == "Power set to 600.")
assert(profile.Data.Strength == 10 and profile.Data.Training.Level == 47 and profile.Data.Training.Xp == 3)
assert(player.attributes.FishingStrengthOffset == 42 and changes[#changes].strengthOffset == 42)
assert(strength(0.2) == 651, "Other rods still use their own boost")
profile.Data.Training = table.clone(profile.Data.Training)
assert(training:GetSnapshot(player).strengthOffset == 42, "A reloaded training record retains the adjustment")

local trainingData = profile.Data.Training
assert(Progress.Advance(trainingData, 2, modules.TrainingLevelsData) == 1)
assert(strength(0.1) == 611, "Training still adds strength after a Cmdr adjustment")
assert(command(context, player, 0) == "Power set to 0.")
assert(strength(0.1) == 0 and strength(0) == 0)
assert(command(context, player, math.huge) == "Enter a finite nonnegative Power value.")
assert(command(context, {}, 600) == "No profile found for player.")
assert(strength(0.1) == 0)

local newFishing = require("./helpers/FishingHarness")
local fishing = newFishing()
fishing.profile.Data.Training = { Level = 1, StrengthOffset = 30 }
fishing.begin()
local cast = fishing.castAt(1)
assert(cast.ok and cast.depth == 82, "The server must use adjusted strength for the next cast")
