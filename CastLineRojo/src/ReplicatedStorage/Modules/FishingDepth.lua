local Depth = {}

Depth.Margin = 8
Depth.MeterBonus = 20
Depth.StrengthLimitAttribute = "FishingStrengthLimit"
local REVEAL_WEIGHT_DECAY = 0.8

function Depth.GetRevealZoneProbability(index: number, count: number): number
	local totalWeight = (1 - REVEAL_WEIGHT_DECAY ^ count) / (1 - REVEAL_WEIGHT_DECAY)
	return REVEAL_WEIGHT_DECAY ^ (index - 1) / totalWeight
end

function Depth.Strength(level: number, boost: number?, offset: number?): number
	local boosted = math.floor((48 + 10 * (math.max(1, level) - 1)) * (1 + (boost or 0)))
	return math.max(0, boosted + (offset or 0))
end

function Depth.Sort(zones)
	local ordered = {}
	for _, zone in pairs(zones) do
		table.insert(ordered, zone)
	end
	table.sort(ordered, function(a, b)
		return a.MinDepth < b.MinDepth
	end)
	return ordered
end

function Depth.GetReachable(ordered, strength: number)
	local reachable = {}
	for _, zone in ipairs(ordered) do
		local minimum = zone.MinDepth + Depth.Margin
		if minimum > strength then
			break
		end
		table.insert(reachable, {
			id = zone.ZoneId,
			name = zone.DisplayName,
			minimum = minimum,
			maximum = math.min(strength, zone.MaxDepth - Depth.Margin),
		})
	end
	return reachable
end

function Depth.NormalizeStrengthLimit(value: unknown): number
	if type(value) == "number" and value >= Depth.Margin and value < math.huge and value % 1 == 0 then
		return value
	end
	return 0
end

function Depth.GetCastTarget(ordered, strength: number, strengthLimit: number?)
	local limit = Depth.NormalizeStrengthLimit(strengthLimit)
	local ceiling = if limit > 0 then math.min(strength, limit) else strength
	for index = #ordered, 1, -1 do
		local zone = ordered[index]
		if ceiling >= zone.MinDepth + Depth.Margin then
			return math.min(ceiling, zone.MaxDepth - Depth.Margin), zone
		end
	end
	return nil, nil
end

function Depth.GetZoneAtDepth(ordered, depth: number)
	for i, zone in ipairs(ordered) do
		if depth >= zone.MinDepth and depth < zone.MaxDepth then
			return zone, i
		end
	end
	return nil
end

function Depth.Cast(ordered, target: number, progress: number)
	for _, zone in ipairs(ordered) do
		local minimum = zone.MinDepth + Depth.Margin
		if target >= minimum and target <= zone.MaxDepth - Depth.Margin then
			local start = math.max(minimum, target - Depth.MeterBonus)
			local actual = start + math.round((target - start) * math.clamp(progress, 0, 1))
			local landedZone, index = Depth.GetZoneAtDepth(ordered, actual)
			return actual, landedZone, index
		end
	end
	return nil
end

return Depth
