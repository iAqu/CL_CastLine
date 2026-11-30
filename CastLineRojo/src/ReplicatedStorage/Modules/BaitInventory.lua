local ReplicatedFirst = game:GetService("ReplicatedFirst")
local Assets = require(script.Parent.FishingAssets)
local BaitsData = require(ReplicatedFirst:WaitForChild("Data"):WaitForChild("BaitsData"))

local Inventory = { DefaultId = "Bait_101" }

function Inventory.GetAsset(id: string)
	local bait = BaitsData[id]
	if bait then
		return Assets.GetBait(if id == Inventory.DefaultId then nil else bait.Model)
	end
	return nil, nil
end

function Inventory.Reconcile(data)
	if type(data.OwnedBaits) ~= "table" then
		data.OwnedBaits = {}
	end
	data.OwnedBaits[Inventory.DefaultId] = true
	if not data.OwnedBaits[data.EquippedBaitId] or not Inventory.GetAsset(data.EquippedBaitId) then
		data.EquippedBaitId = Inventory.DefaultId
	end
	return data.EquippedBaitId
end

return Inventory
