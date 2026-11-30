local baits = require("../src/ReplicatedFirst/Data/BaitsData")
local source = assert(io.open("src/ServerScriptService/Services/BaitShopService.lua")):read("*a")
local data = { Wins = 100 }
local profile = {
	Data = data,
	IsActive = function()
		return true
	end,
}
local player = {
	SetAttribute = function(self, key, value)
		self[key] = value
	end,
}
local atShop, fishing, charges, signals = false, false, 0, 0
local profileService = {
	GetProfile = function()
		return profile
	end,
	AdjustWins = function(_, _, amount)
		data.Wins += amount
		charges += 1
		return true
	end,
}
local zone = {
	GetAnchor = function(plot, name)
		assert(name == "BaitShopAnchor")
		return plot
	end,
	Contains = function()
		return atShop
	end,
	ExitMargin = 2,
}
local modules = {
	BaitInventory = {
		GetAsset = function(id)
			return baits[id]
		end,
		Reconcile = function(record)
			record.OwnedBaits = record.OwnedBaits or { Bait_101 = true }
			record.EquippedBaitId = record.EquippedBaitId or "Bait_101"
			return record.EquippedBaitId
		end,
	},
	RodShopZone = zone,
}
local knit = {
	CreateService = function(service)
		return service
	end,
	CreateSignal = function()
		return {
			Fire = function()
				signals += 1
			end,
		}
	end,
	GetService = function(name)
		if name == "PlotSlotService" then
			return {
				GetPlayerPlot = function()
					return {}
				end,
			}
		end
		return {
			IsActive = function()
				return fishing
			end,
		}
	end,
}
local services = {
	ReplicatedFirst = {
		WaitForChild = function()
			return {
				WaitForChild = function()
					return baits
				end,
			}
		end,
	},
	ReplicatedStorage = { Modules = modules, Packages = { Knit = knit } },
}
local env = setmetatable({
	game = {
		GetService = function(_, name)
			return services[name]
		end,
	},
	script = { Parent = { PlayerDataService = profileService } },
	require = function(value)
		return value
	end,
}, { __index = getfenv() })
local shop = assert(load(source, "BaitShopService", "t", env))().Client
assert(shop:GetState(player).ownedBaits.Bait_101)
assert(not shop:BuyBait(player, "Bait_102").ok and charges == 0)
atShop = true
assert(not shop:BuyBait(player, "Bait_103").ok)
assert(not shop:EquipBait(player, "Bait_102").ok)
fishing = true
assert(not shop:BuyBait(player, "Bait_102").ok)
fishing = false
assert(shop:BuyBait(player, "Bait_102").equippedBaitId == "Bait_102" and data.Wins == 50)
assert(not shop:BuyBait(player, "Bait_102").ok and charges == 1)
assert(shop:EquipBait(player, "Bait_101").ok and player.EquippedBaitId == "Bait_101")
assert(shop:EquipBait(player, "Bait_102").ok and shop:GetState(player).ownedBaits.Bait_102)
assert(signals == 3)
