local path = "src/StarterPlayer/StarterPlayerScripts/Controllers/GUI/HomeGuiController.lua"
local source = assert(io.open(path)):read("*a")
local first = assert(source:find("local function bindStrengthDisplay()", 1, true))
local last = assert(source:find("\nfunction HomeGuiController:Init()", first, true))
local bind = assert(loadstring(source:sub(first, last - 1) .. "\nreturn bindStrengthDisplay"))
local start = assert(source:find("function HomeGuiController:KnitStart()", last, true))
assert(source:find("bindStrengthDisplay()", start, true), "Home must bind strength during startup")

local attributes, callbacks = {}, {}
local player = {}
function player:GetAttribute(name)
	return attributes[name]
end
function player:GetAttributeChangedSignal(name)
	return {
		Connect = function(_, callback)
			callbacks[name] = callback
		end,
	}
end
local function setAttribute(name, value)
	attributes[name] = value
	callbacks[name]()
end

local shadow = { Text = "999 kg", IsA = function() return true end }
local foreground = table.clone(shadow)
setfenv(bind, setmetatable({
	StrengthShadowLabel = shadow,
	StrengthLabel = foreground,
	localPlayer = player,
	Rods = { Rod_101 = { StrengthBoost = 0.1 }, Rod_102 = { StrengthBoost = 0.2 } },
	Depth = require("../src/ReplicatedStorage/Modules/FishingDepth"),
	NumberUtil = { FormatNumberStartKWithDecimal = tostring },
}, { __index = getfenv() }))
bind()()

local function expect(text)
	assert(shadow.Text == text and foreground.Text == text, "Both layers must show " .. text)
end
expect("")
setAttribute("TrainingLevel", 1)
expect("")
setAttribute("EquippedRodId", "Rod_101")
expect("52")
setAttribute("EquippedRodId", "Rod_102")
expect("57")
setAttribute("TrainingLevel", 2)
expect("69")
setAttribute("EquippedRodId", "Rod_101")
expect("63")
setAttribute("FishingStrengthOffset", 37)
expect("100")
setAttribute("TrainingLevel", 3)
expect("111")
