local modules = "src/ReplicatedStorage/Modules/"
local function read(path)
	return assert(io.open(path)):read("*a")
end

local function noop() end
local function tuple(...)
	return { ... }
end
local vector = { X = 0, Y = 0 }
local function zeroVector()
	return vector
end
setmetatable(vector, { __add = zeroVector, __sub = zeroVector, __mul = zeroVector, __div = zeroVector })

local fill = { Size = { 0, 1 } }
local track = { Fill = fill, PulseScale = { Scale = 1 } }
local bar = {
	Track = track,
	PulseScale = { Scale = 1 },
	LevelLabel = {},
	XPLabel = {},
	AbsolutePosition = vector,
	AbsoluteSize = vector,
}
local confetti, popups = 0, {}
local overlayCanvas = { AbsolutePosition = vector }
local gui = {
	XPBar = bar,
	Effects = { AbsolutePosition = vector },
	Templates = {
		ConfettiPiece = {
			Clone = function()
				confetti += 1
				return { Destroy = noop }
			end,
		},
	},
}
local cannons, activeCannon = 0, false
local cannon = {
	getCanvas = function(source)
		assert(source == gui.Effects)
		return overlayCanvas
	end,
	setPieceSize = function(_, baseSize)
		assert(baseSize[1] == 8 and baseSize[2] == 8)
	end,
	clear = function(parent)
		assert(parent == gui or parent == gui.Effects)
		if parent == gui then
			activeCannon = false
		end
	end,
	play = function(parent, preset, options)
		assert(parent == gui and preset == "sideCannons" and options.startDelay == 0.12)
		assert(not activeCannon, "A new launch replaces the previous side cannons")
		activeCannon = true
		cannons += 1
	end,
}

local latestFillTween
local tweenService = {}
function tweenService:Create(object, info, properties)
	local tween = { Completed = {}, info = info }
	function tween.Completed:Once(callback)
		tween.completed = callback
	end
	function tween:Play()
		if object == fill then
			latestFillTween = self
		elseif properties.BackgroundTransparency then
			assert(object.Parent == overlayCanvas, "Experience confetti must render on the shared overlay")
		end
	end
	function tween:Cancel()
		if not self.finished then
			self.finished = true
			self.cancelled = true
			self.completed()
		end
	end
	function tween:Finish()
		assert(not self.cancelled, "A cancelled tween must never overwrite the current progress")
		for key, value in pairs(properties) do
			object[key] = value
		end
		self.finished = true
		self.completed()
	end
	return tween
end

local function minimum(_, value)
	return value
end
local formats = { FormatNumberStartKWithDecimal = tostring }
local effectsChunk = assert(loadstring(read(modules .. "TrainingUIEffects.lua")))
setfenv(
	effectsChunk,
	setmetatable({
		game = {
			GetService = function()
				return tweenService
			end,
		},
		script = { Parent = { UiConfettiUtil = "UiConfettiUtil" } },
		require = function(name)
			return if name == "UiConfettiUtil" then cannon else formats
		end,
		Color3 = { fromRGB = tuple, new = tuple },
		Vector2 = { new = tuple },
		Vector3 = { new = zeroVector },
		UDim2 = { fromScale = tuple, fromOffset = tuple },
		Enum = { EasingStyle = { Quad = "Quad", Elastic = "Elastic" }, EasingDirection = { Out = "Out" },
			ApplyStrokeMode = { Border = "Border" } },
		Instance = { new = function() return { Destroy = noop } end },
		TweenInfo = { new = tuple },
		Random = {
			new = function()
				return { NextNumber = minimum, NextInteger = minimum }
			end,
		},
		workspace = { CurrentCamera = { CFrame = { RightVector = vector, UpVector = vector } } },
		task = { delay = noop },
	}, { __index = getfenv() })
)
local effects = effectsChunk().new(gui)
local powerText
local activeTitles = 0
function effects:_popup(template, _, labelText)
	table.insert(popups, template)
	if template == "WeightPopup" then
		powerText = labelText
	end
	if template ~= "XpPopup" then
		activeTitles += 1
		local popup = {
			Destroy = function() activeTitles -= 1 end,
		}
		self.objects[popup] = true
		return popup
	end
	return nil
end

-- Exercise the callback shared by all snapshot deliveries without starting Roblox input and plot listeners.
local controller = read("src/StarterPlayer/StarterPlayerScripts/Controllers/TrainingController.lua")
local clearStart = assert(controller:find("\tlocal function clearPresentation()", 1, true))
local clearEnd = assert(controller:find("\tlocal function pulsePrice", clearStart, true))
local start = assert(controller:find("\tlocal function flushLevelUp()", 1, true))
local finish = assert(controller:find("\tcancelEntry = function", start, true))
local applyChunk = assert(loadstring(
	"local snapshot, feedbackPrevious, pendingLevelUpStrength, levelFillEndsAt, pendingRep, liftSample\n"
		.. controller:sub(clearStart, clearEnd - 1)
		.. controller:sub(start, finish - 1)
		.. "\nreturn apply, flushLevelUp, flushTimedFeedback"
))
local progressPath = "../src/ReplicatedStorage/Modules/TrainingProgress"
local depthPath = "../src/ReplicatedStorage/Modules/FishingDepth"
local Progress = require(progressPath)
local feedbackChunk = assert(loadstring(read(modules .. "TrainingFeedback.lua")))
setfenv(feedbackChunk, setmetatable({
	script = { Parent = { TrainingProgress = progressPath, FishingDepth = depthPath } },
}, { __index = getfenv() }))
local levels = assert(loadstring(read("src/ReplicatedFirst/Data/TrainingLevelsData.lua")))()
local firstThreshold = levels["19"].XpToNextLevel
local nextThreshold = levels["20"].XpToNextLevel
local multiThreshold = levels["22"].XpToNextLevel
local state = {}
local title = { Enabled = true }
local presentedId, fullyRevealed, cameraPulses = nil, true, 0
local now = 0
setfenv(
	applyChunk,
	setmetatable({
		alive = true,
		self = state,
		gui = gui,
		billboard = title,
		xpBar = bar,
		effects = effects,
		bonusView = { Clear = noop },
		NumberUtil = formats,
		Feedback = feedbackChunk(),
		Levels = levels,
		player = { GetAttribute = function() return "Rod_101" end },
		Rods = { Rod_101 = { StrengthBoost = 0.1 } },
		Gate = { SetActive = noop },
		backpack = { SetActive = noop },
		closedEntryId = 0,
		presentation = {
			GetEntryId = function() return presentedId end,
			Confirm = noop,
			Stop = function() presentedId = nil end,
			PlayLevelUp = function()
				if fullyRevealed then
					cameraPulses += 1
				end
				return fullyRevealed
			end,
		},
		refreshUpgrade = noop,
		os = { clock = function() return now end },
	}, { __index = getfenv() })
)
local apply, flushLevelUp, flushTimedFeedback = applyChunk()

local function send(revision, level, xp, active, deferFeedback)
	now += 0.25
	if active ~= false and not presentedId then
		presentedId = revision
		gui.Enabled = true
	end
	local row = Progress.GetLevel(levels, level)
	apply({
		revision = revision,
		level = level,
		xp = xp,
		xpToNextLevel = row.XpToNextLevel,
		maxCatchWeight = row.MaxCatchWeight,
		active = active ~= false,
		entryId = if active ~= false then presentedId else nil,
	})
	if gui.Enabled and not deferFeedback then
		flushTimedFeedback(now + 0.16)
	end
end

local function assertWidth(expected)
	assert(fill.Size[1] == expected, "The fill must match the current level's experience")
	assert(bar.PulseScale.Scale == 1 and track.PulseScale.Scale == 1, "Reward feedback must not resize the bar")
end

local firstXp = firstThreshold - 5
send(1, 19, firstXp)
assert(not title.Enabled, "Confirmed training hides the upgrade title")
assertWidth(firstXp / firstThreshold)
for xp = firstXp + 1, firstXp + 3 do
	send(xp - firstXp + 1, 19, xp)
	assertWidth((xp - 1) / firstThreshold)
	assert(latestFillTween.info[1] == 0.3 and latestFillTween.info[2] == "Quad")
	latestFillTween:Finish()
	assertWidth(xp / firstThreshold)
end
assert(#popups == 3 and popups[3] == "XpPopup")
assert(cameraPulses == 0 and cannons == 0)

send(5, 19, firstXp + 4)
local pendingFill = latestFillTween
send(6, 19, firstXp + 4)
assert(latestFillTween == pendingFill and not pendingFill.cancelled, "Same target must reuse the current tween")
send(5, 19, firstXp, false)
send(6, 19, firstXp, false)
assert(not title.Enabled, "An out-of-order stop cannot show the title during training")
assert(state._snapshot.revision == 6 and gui.Enabled and bar.XPLabel.Text == (firstXp + 4) .. "/" .. firstThreshold)

send(7, 20, 1, true, true)
assert(bar.LevelLabel.Text == "Level 19" and cameraPulses == 0, "Finish showing the old level before celebrating")
assert(latestFillTween.info[1] == 0.15, "Complete the old bar on level-up")
latestFillTween:Finish()
assertWidth(1)
flushTimedFeedback(now + 0.16)
assert(pendingFill.cancelled and bar.LevelLabel.Text == "Level 20" and bar.XPLabel.Text == "1/" .. nextThreshold)
assertWidth(1 / nextThreshold)
assert(popups[#popups - 1] == "LevelPopup" and popups[#popups] == "WeightPopup" and confetti == 26)
assert(cameraPulses == 1 and cannons == 1)
assert(powerText == "Power +11")
send(8, 22, 4)
assert(bar.LevelLabel.Text == "Level 22" and bar.XPLabel.Text == "4/" .. multiThreshold and confetti == 52)
assert(powerText == "Power +22")
assert(cameraPulses == 2 and cannons == 2, "A multi-level snapshot has one celebration")
assert(activeTitles == 2, "A rapid level-up replaces the previous title pair")
assert(not title.Enabled, "Leveling up keeps the equipment title hidden")
assertWidth(4 / multiThreshold)

send(9, 22, 5)
local interruptedFill = latestFillTween
send(10, 22, 5, false)
apply({ revision = 9, active = true, bonusActive = { id = 8, endsAt = 123 } })
assert(state._snapshot.revision == 10 and not state._snapshot.bonusActive, "A late bonus reply cannot reopen training")
assert(not gui.Enabled and interruptedFill.cancelled, "Stopping must cancel animated fill")
assert(not activeCannon, "Stopping cancels side cannons")
assert(activeTitles == 0, "Stopping removes the remaining title pair")
assert(title.Enabled, "Confirmed exit restores the equipment title")
send(11, 22, 5)
assert(gui.Enabled and latestFillTween == interruptedFill)
assert(not title.Enabled, "A new training session hides the equipment title again")
assertWidth(5 / multiThreshold)

send(12, 1499, 0, false)
send(13, 1499, 0)
send(14, 1500, 0)
assert(bar.LevelLabel.Text == "Level 1500" and bar.XPLabel.Text == "MAX")
assertWidth(1)
send(15, 1500, 0)
assert(latestFillTween.info[1] == 0.15, "Repeated MAX snapshots must not start another tween")
assertWidth(1)

send(16, 1500, 0, false)
send(17, 19, 0)
fullyRevealed, gui.Enabled = false, false
send(18, 20, 0)
send(19, 21, 0)
send(19, 21, 0)
assert(cameraPulses == 3 and cannons == 3, "Suppress queued celebrations beneath the cover")
fullyRevealed, gui.Enabled = true, true
flushLevelUp()
flushLevelUp()
assert(cameraPulses == 4 and cannons == 4 and powerText == "Power +22")
fullyRevealed = false
send(20, 22, 0)
send(21, 22, 0, false)
send(22, 22, 0)
fullyRevealed = true
flushLevelUp()
assert(cameraPulses == 4 and cannons == 4 and not activeCannon, "A new entry drops an interrupted celebration")
