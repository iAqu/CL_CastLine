local ReplicatedFirst = game:GetService("ReplicatedFirst")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Modules = ReplicatedStorage.Modules
local Knit = require(ReplicatedStorage.Packages.Knit)
local BaitInventory = require(Modules.BaitInventory)
local RodShopZone = require(Modules.RodShopZone)
local PlayerData = require(script.Parent.PlayerDataService)
local BaitsData = require(ReplicatedFirst:WaitForChild("Data"):WaitForChild("BaitsData"))

local Service = Knit.CreateService({
	Name = "BaitShopService",
	Client = { InventoryChanged = Knit.CreateSignal() },
})
local buying = {}

local function failure(message: string)
	return { ok = false, message = message }
end

local function snapshot(data)
	return {
		ok = true,
		equippedBaitId = BaitInventory.Reconcile(data),
		ownedBaits = table.clone(data.OwnedBaits),
	}
end

local function change(player, id, buy)
	local bait = if type(id) == "string" then BaitsData[id] else nil
	if not bait or not BaitInventory.GetAsset(id) then
		return failure("Bait unavailable")
	end
	local profile = PlayerData:GetProfile(player)
	if not profile or not profile:IsActive() then
		return failure("Your bait inventory is still loading")
	end
	local plot = Knit.GetService("PlotSlotService"):GetPlayerPlot(player)
	local anchor = RodShopZone.GetAnchor(plot, "BaitShopAnchor")
	if not anchor or not RodShopZone.Contains(anchor, player.Character, RodShopZone.ExitMargin) then
		return failure("Visit your bait shop")
	end
	if Knit.GetService("FishingService"):IsActive(player) then
		return failure("Finish fishing before changing bait")
	end

	local data = profile.Data
	BaitInventory.Reconcile(data)
	if buy then
		if data.OwnedBaits[id] or buying[player] then
			return failure("You already own this bait or a purchase is pending")
		end
		if type(bait.Price) ~= "number" or bait.Price <= 0 or bait.Price > data.Wins then
			return failure("Not enough cash")
		end
		buying[player] = true
		local ok, charged = pcall(PlayerData.AdjustWins, PlayerData, player, -bait.Price)
		buying[player] = nil
		if not ok or not charged then
			return failure("Could not purchase bait")
		end
		data.OwnedBaits[id] = true
	elseif not data.OwnedBaits[id] then
		return failure("You do not own this bait")
	end

	data.EquippedBaitId = id
	player:SetAttribute("EquippedBaitId", id)
	local result = snapshot(data)
	Service.Client.InventoryChanged:Fire(player, result)
	return result
end

function Service.Client:GetState(player)
	local profile = PlayerData:GetProfile(player)
	return if profile then snapshot(profile.Data) else failure("Your bait inventory is still loading")
end

function Service.Client:BuyBait(player, id)
	return change(player, id, true)
end

function Service.Client:EquipBait(player, id)
	return change(player, id, false)
end

return Service
