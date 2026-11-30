-- Presentation-only deltas. Rewards remain entirely server-owned.
local Progress = require(script.Parent.TrainingProgress)
local Depth = require(script.Parent.FishingDepth)
local Feedback = {}

function Feedback.GetChanges(previous, current, levels, rodBoost: number?)
	local result = { xp = 0, levels = 0, strength = 0 }
	if not previous or not current.active or not previous.active or current.revision <= previous.revision then
		return result
	end
	if current.level < previous.level then
		return result
	end
	local earned = current.xp - previous.xp
	for level = previous.level, current.level - 1 do
		local row = Progress.GetLevel(levels, level)
		if not row then
			return result
		end
		earned += row.XpToNextLevel
	end
	result.xp = math.max(0, earned)
	result.levels = current.level - previous.level
	if result.levels > 0 then
		local offset = current.strengthOffset
		result.strength = Depth.Strength(current.level, rodBoost, offset) - Depth.Strength(previous.level, rodBoost, offset)
	end
	return result
end

return Feedback
