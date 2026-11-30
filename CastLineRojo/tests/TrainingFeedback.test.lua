local progressPath = "../src/ReplicatedStorage/Modules/TrainingProgress"
local depthPath = "../src/ReplicatedStorage/Modules/FishingDepth"
local Progress = require(progressPath)
local feedbackChunk = assert(loadstring(assert(io.open("src/ReplicatedStorage/Modules/TrainingFeedback.lua")):read("*a")))
setfenv(feedbackChunk, setmetatable({
	script = { Parent = { TrainingProgress = progressPath, FishingDepth = depthPath } },
}, { __index = getfenv() }))
local Feedback = feedbackChunk()
local Levels = assert(loadstring(assert(io.open("src/ReplicatedFirst/Data/TrainingLevelsData.lua")):read("*a")))()
local function snapshot(revision, level, xp, active)
	return {
		revision = revision,
		level = level,
		xp = xp,
		active = active ~= false,
	}
end
local start = snapshot(1, 1, 0)
assert(Feedback.GetChanges(nil, start, Levels).xp == 0, "Initial state must not award visual XP")
assert(Feedback.GetChanges(start, snapshot(2, 1, 1), Levels).xp == 1, "Normal rep")
assert(Feedback.GetChanges(start, snapshot(2, 1, 2), Levels).xp == 2, "DoubleTrain rep")
local duplicate = Feedback.GetChanges(start, start, Levels)
assert(duplicate.xp == 0 and duplicate.strength == 0, "Duplicate snapshot")
assert(Feedback.GetChanges(start, snapshot(0, 1, 5), Levels).xp == 0, "Stale snapshot")
assert(Feedback.GetChanges(start, snapshot(2, 1, 0), Levels).xp == 0, "Equipment purchase alone")
local old = snapshot(1, 1, Levels["1"].XpToNextLevel - 1)
local change = Feedback.GetChanges(old, snapshot(2, 2, 1), Levels)
assert(change.xp == 2 and change.levels == 1 and change.strength == 10, "Level-up carries XP and strength")
change = Feedback.GetChanges(old, snapshot(2, 3, 3), Levels)
assert(
	change.xp == 4 + Levels["2"].XpToNextLevel and change.levels == 2 and change.strength == 20,
	"One combined multi-level celebration"
)
change = Feedback.GetChanges(old, snapshot(2, 2, 1), Levels, 0.1)
assert(change.strength == 11, "Rod boost must affect the increase shown to the player")
change = Feedback.GetChanges(old, snapshot(2, 3, 3), Levels, 0.25)
assert(change.strength == 25, "Use the difference of the rounded strength totals across levels")
local before1001 = snapshot(1, 1000, Progress.GetLevel(Levels, 1000).XpToNextLevel - 1)
change = Feedback.GetChanges(before1001, snapshot(2, 1001, 2), Levels)
assert(change.xp == 3 and change.levels == 1 and change.strength == 10, "Level-up feedback supports four-digit levels")
assert(Feedback.GetChanges(snapshot(1, 1500, 0), snapshot(2, 1500, 0), Levels).xp == 0, "No fictitious XP at MAX")
change = Feedback.GetChanges(snapshot(1, 1499, Progress.GetLevel(Levels, 1499).XpToNextLevel - 1), snapshot(2, 1500, 0), Levels)
assert(change.xp == 1 and change.levels == 1, "Last level only shows applied XP")
assert(Feedback.GetChanges(start, snapshot(2, 1, 1, false), Levels).xp == 0, "Stop must not emit")
assert(
	Feedback.GetChanges(snapshot(1, 1, 1, false), snapshot(2, 1, 2), Levels).xp == 0,
	"Reentry establishes a fresh baseline"
)
assert(Feedback.GetChanges(snapshot(1, 3, 0), start, Levels).xp == 0, "Profile replacement must not replay rewards")
