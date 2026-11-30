local ZoneRoll = {}

local CENTERS = { 2, 5, 7.7 }
local CEILINGS = { 0.5, 0.75, 1 }

function ZoneRoll.BuildPools(fishes, hasModel)
	local pools = {}
	for _, fish in pairs(fishes) do
		if type(fish.ZoneRank) == "number" and fish.ZoneRank > 0 and hasModel(fish.Model) then
			local pool = pools[fish.Zone]
			if not pool then
				pool = {}
				pools[fish.Zone] = pool
			end
			table.insert(pool, fish)
		end
	end
	for _, pool in pairs(pools) do
		table.sort(pool, function(a, b)
			return a.ZoneRank < b.ZoneRank
		end)
	end
	return pools
end

local function baitCenter(power: number, zoneIndex: number): number
	local effective = math.clamp(power - math.floor(17 * (zoneIndex - 1) / 14), 0.25, 3)
	if effective < 1 then
		return 1 + (effective - 0.25) / 0.75
	elseif effective < 2 then
		return 2 + (effective - 1) * 3
	end
	return 5 + (effective - 2) * 2.7
end

function ZoneRoll.GetOdds(pool, zoneIndex: number, depthFraction: number, power: number, highMultiplier: number?)
	local scaled = math.clamp(depthFraction, 0, 1) * 3
	local segment = math.min(3, math.floor(scaled) + 1)
	local within = scaled - (segment - 1)
	local count = #pool
	local limit = math.ceil(count * CEILINGS[segment])
	local scale = 7 / math.max(1, count - 1)
	local ceiling = 1 + (limit - 1) * scale
	local center = math.min(ceiling + 0.5, 0.6 * (CENTERS[segment] + 1.2 * within) + 0.4 * baitCenter(power, zoneIndex))
	local odds, total = {}, 0
	for rank = 1, limit do
		local delta = (1 + (rank - 1) * scale - center) / 0.85
		local bonus = if rank > limit - math.ceil(limit / 3) then highMultiplier or 1 else 1
		local weight = math.exp(-delta * delta) * bonus
		odds[rank] = { fish = pool[rank], chance = weight }
		total += weight
	end
	for _, row in ipairs(odds) do
		row.chance /= total
	end
	return odds
end

function ZoneRoll.Choose(odds, random: Random)
	local remaining = random:NextNumber()
	for _, row in ipairs(odds) do
		remaining -= row.chance
		if remaining < 0 then
			return row
		end
	end
	return odds[#odds]
end

return ZoneRoll
