local function read(path)
	local file = assert(io.open(path, "r"))
	local source = file:read("*a")
	file:close()
	return source
end

local source = read("src/ReplicatedStorage/Modules/ButtonAnimation.lua")
local function signal()
	local result = { connections = {} }
	function result:Connect(callback)
		local connection = { Connected = true, callback = callback }
		function connection:Disconnect()
			self.Connected = false
		end
		table.insert(self.connections, connection)
		return connection
	end
	function result:Fire(...)
		for _, connection in ipairs(table.clone(self.connections)) do
			if connection.Connected then
				connection.callback(...)
			end
		end
	end
	function result:Count()
		local count = 0
		for _, connection in ipairs(self.connections) do
			if connection.Connected then
				count += 1
			end
		end
		return count
	end
	return result
end

local function dim(x, xo, y, yo)
	return { X = { Scale = x, Offset = xo }, Y = { Scale = y, Offset = yo } }
end

local function button(offset, useUIScale)
	local result = { Size = dim(0.5, offset or 0, 0.25, offset or 0), signals = {},
		Visible = true, Interactable = true, InputBegan = signal(), screen = nil }
	for _, name in ipairs({
		"Activated", "MouseEnter", "MouseLeave", "MouseButton1Down", "MouseButton1Up",
		"SelectionGained", "SelectionLost", "Destroying",
	}) do
		result[name] = signal()
		table.insert(result.signals, result[name])
	end
	function result:IsA(class)
		return class == "GuiButton"
	end
	function result:FindFirstChild(name)
		return rawget(self, name)
	end
	function result:FindFirstChildOfClass(class)
		if class == "UIScale" then
			return self.UIScale or self.ExistingScale
		end
	end
	function result:GetAttribute(name)
		return self.attributes and self.attributes[name]
	end
	function result:TweenSize(size, direction, style, duration)
		self.Size = size
		self.lastTween = { direction = direction, style = style, duration = duration }
	end
	if useUIScale then
		result.UIScale = { Scale = 1, IsA = function(_, class) return class == "UIScale" end }
	end
	function result:FindFirstAncestorWhichIsA() return self.screen end
	function result:GetPropertyChangedSignal(name)
		self[name .. "Changed"] = self[name .. "Changed"] or signal()
		return self[name .. "Changed"]
	end
	return result
end

local function harness(existing, tagged)
	local h = { required = {}, sounds = {}, waits = 0 }
	local gui = { descendants = existing or {}, DescendantAdded = signal() }
	local collection = { added = signal(), tagged = tagged or {} }
	function gui:GetDescendants()
		assert(self.DescendantAdded:Count() == 1, "Subscribe to descendants before scanning")
		assert(collection.added:Count() == 1, "Subscribe to tags before scanning")
		if h.onScan then h.onScan() end
		return table.clone(self.descendants)
	end
	function collection:GetTagged() return self.tagged end
	function collection:GetInstanceAddedSignal() return self.added end
	local sound = {}
	local modules = {
		SoundHelper = { PlaySound = function(value) table.insert(h.sounds, value) end },
		Constants = { SoundRes = { GUI_BUTTON_CLICK = sound } },
	}
	local services = {
		UserInputService = { InputBegan = signal(), InputChanged = signal(), InputEnded = signal(), WindowFocusReleased = signal() },
		GuiService = {},
		CollectionService = collection,
		Players = { LocalPlayer = { WaitForChild = function(_, name)
			assert(name == "PlayerGui")
			h.waits += 1
			return gui
		end } },
		ReplicatedStorage = { Modules = modules },
		TweenService = { Create = function(_, target, info, goals)
			local tween = { Completed = signal(), Cancel = function() end }
			function tween.Completed:Once(callback)
				local connection
				connection = self:Connect(function(...)
					connection:Disconnect()
					callback(...)
				end)
			end
			function tween:Play()
				for key, value in pairs(goals) do target[key] = value end
				h.lastTweenInfo = info
				h.lastTween = self
			end
			return tween
		end },
	}
	local chunk = assert(loadstring(source, "ButtonAnimation"))
	setfenv(chunk, setmetatable({
		game = { GetService = function(_, name) return assert(services[name], name) end },
		require = function(value)
			table.insert(h.required, value)
			return value
		end,
		UDim2 = { new = dim },
		Instance = { new = function(class)
			assert(class == "UIScale")
			return setmetatable({ Name = class, Scale = 1, IsA = function(_, name) return name == class end }, {
				__newindex = function(instance, key, value)
					rawset(instance, key, value)
					if key == "Parent" then
						assert(not value.UIScale, "Only create one UIScale per button")
						value.UIScale = instance
					end
				end,
			})
		end },
		TweenInfo = { new = function(duration) return { Time = duration } end },
		Enum = {
			EasingDirection = { Out = "Out" }, EasingStyle = { Quad = "Quad", Back = "Back" },
			UserInputType = { MouseButton1 = "MouseButton1", Touch = "Touch" },
			KeyCode = { ButtonA = "ButtonA" }, PlaybackState = { Completed = "Completed" },
		},
		task = { defer = function(f) f() end },
	}, { __index = getfenv() }))
	h.module, h.gui, h.collection, h.sound = chunk(), gui, collection, sound
	h.input, h.navigation = services.UserInputService, services.GuiService
	return h
end

-- Module loading and registration must work without loading audio/data dependencies.
local early, offset, scaledOffset = button(), button(20), button(20, true)
local h = harness({ early, offset, scaledOffset })
assert(#h.required == 0 and h.waits == 0, "Requiring animation must not wait for GUI or load sound/data modules")
h.module.Start()
h.module.Start()
assert(h.waits == 1 and h.gui.DescendantAdded:Count() == 1 and h.collection.added:Count() == 1,
	"Start is idempotent")
assert(early.MouseEnter:Count() == 1, "Bind existing scale buttons")
assert(offset.MouseEnter:Count() == 0 and scaledOffset.MouseEnter:Count() == 0,
	"Automatic registration still excludes offset buttons, including those with UIScale")

local late = button()
h.gui.DescendantAdded:Fire(late)
assert(late.MouseEnter:Count() == 1, "Bind an untagged button arriving after startup")
local screen = { IsA = function() return false end }
h.gui.DescendantAdded:Fire(screen)
for _ = 1, 5 do
	local descendant = button()
	h.gui.DescendantAdded:Fire(descendant)
	assert(descendant.MouseEnter:Count() == 1, "Bind every button in a late ScreenGui subtree")
end
h.collection.added:Fire(screen)
h.gui.DescendantAdded:Fire(offset)
assert(offset.MouseEnter:Count() == 0)
h.collection.added:Fire(offset)
h.module.SetUp(scaledOffset)
assert(offset.MouseEnter:Count() == 1 and scaledOffset.MouseEnter:Count() == 1,
	"Tagged and manually registered offset buttons remain supported")

-- Scan/event overlap, explicit setup, and tags must share the same registration.
for _ = 1, 3 do
	h.gui.DescendantAdded:Fire(late)
	h.collection.added:Fire(late)
	h.module.SetUp(late)
end
assert(late.MouseEnter:Count() == 1 and late.Activated:Count() == 1, "Never duplicate callbacks")
h.module.SetUp(late, 1.05)
h.gui.DescendantAdded:Fire(late)
h.collection.added:Fire(late)
late.MouseEnter:Fire()
assert(math.abs(late.Size.X.Scale - 0.525) < 1e-9, "Explicit hover multiplier overrides automatic registration")
assert(late.lastTween.duration == 0.15)
late.MouseLeave:Fire()
assert(late.Size.X.Scale == 0.5 and late.lastTween.duration == 0.2)
late.MouseButton1Down:Fire()
assert(math.abs(late.Size.X.Scale - 0.5 / 1.1) < 1e-9 and late.lastTween.duration == 0.05)
late.MouseButton1Up:Fire()
assert(late.Size.X.Scale == 0.5)
late.SelectionGained:Fire()
assert(math.abs(late.Size.X.Scale - 0.525) < 1e-9)
late.SelectionLost:Fire()
assert(late.Size.X.Scale == 0.5)
assert(#h.required == 0, "Hover, press and gamepad animation do not load audio dependencies")
late.Activated:Fire()
assert(#h.sounds == 1 and h.sounds[1] == h.sound and #h.required == 2, "One activation plays one lazy-loaded sound")

-- UIScale callbacks read the current multiplier too, and keep the existing timings.
local scaled = button(0, true)
h.gui.DescendantAdded:Fire(scaled)
h.module.SetUp(scaled, 1.05)
h.module.SetUp(scaled)
scaled.MouseEnter:Fire()
assert(scaled.UIScale.Scale == 1.05 and scaled.Size.X.Scale == 0.5 and h.lastTweenInfo.Time == 0.1)
scaled.MouseButton1Down:Fire()
assert(scaled.UIScale.Scale == 1)
scaled.MouseButton1Up:Fire()
assert(scaled.UIScale.Scale == 1.05)
scaled.MouseLeave:Fire()
assert(scaled.UIScale.Scale == 1)
scaled.SelectionGained:Fire()
assert(scaled.UIScale.Scale == 1.05)
scaled.SelectionLost:Fire()
assert(scaled.UIScale.Scale == 1 and scaled.MouseEnter:Count() == 1)

-- STOP is first registered at its prefab size, then its controller owns the base size.
local stop = button()
stop.Size = dim(0.16, 0, 0.07, 0)
local training = harness({ stop })
training.module.Start()
assert(stop.MouseEnter:Count() == 1 and stop.UIScale == nil)
training.module.SetUp(stop, nil, true)
local stopScale = assert(stop.UIScale, "Responsive buttons must animate a UIScale")
training.module.SetUp(stop, nil, true)
training.collection.added:Fire(stop)
assert(stop.UIScale == stopScale)
for _, event in ipairs(stop.signals) do
	assert(event:Count() == 1, "Switching animation modes replaces the original listeners")
end
stop.Size = dim(0, 210, 0, 64)
stop.MouseEnter:Fire()
assert(stopScale.Scale == 1.1 and training.lastTweenInfo.Time == 0.1)
assert(stop.Size.X.Offset == 210 and stop.Size.Y.Offset == 64 and stop.lastTween == nil)
stop.Size = dim(0, 144, 0, 48)
assert(stopScale.Scale == 1.1, "Layout updates during hover preserve animation scale")
stop.MouseButton1Down:Fire()
assert(stopScale.Scale == 1 and stop.lastTween == nil)
stop.MouseButton1Up:Fire()
assert(stopScale.Scale == 1.1 and stop.lastTween == nil)
stop.MouseLeave:Fire()
assert(stopScale.Scale == 1 and stop.Size.X.Offset == 144 and stop.Size.Y.Offset == 48)
stop.SelectionGained:Fire()
assert(stopScale.Scale == 1.1)
stop.SelectionLost:Fire()
assert(stopScale.Scale == 1)
stop.Activated:Fire()
assert(#training.sounds == 1)
stop.Destroying:Fire()
for _, event in ipairs(stop.signals) do
	assert(event:Count() == 0)
end

local responsive = button(20)
responsive.Parent = {}
local controls = harness()
controls.module.SetUpPress(responsive)
controls.module.SetUpPress(responsive)
assert(responsive.Activated:Count() == 1, "Repeated UI opens reuse the same callback")
for _, kind in ipairs({ "MouseButton1", "Touch" }) do
	local input = { UserInputType = kind }
	responsive.InputBegan:Fire(input)
	assert(responsive.UIScale.Scale == 0.94)
	responsive.Activated:Fire()
	assert(responsive.UIScale.Scale == 1.04)
	controls.lastTween.Completed:Fire("Completed")
	assert(responsive.UIScale.Scale == 1)
end
controls.navigation.SelectedObject = responsive
local gamepad = { KeyCode = "ButtonA", UserInputType = "Gamepad1" }
controls.input.InputBegan:Fire(gamepad)
assert(responsive.UIScale.Scale == 0.94, "The focused button responds to the confirm key")
responsive.SelectionLost:Fire()
assert(responsive.UIScale.Scale == 1, "Losing selection cancels the press")
assert(#controls.sounds == 2, "Only activations play the click sound")
responsive.Destroying:Fire()
assert(controls.input.InputBegan:Count() == 0, "Destroyed buttons release global input listeners")

local responsive = button(20)
local existingScale = button(20, true).UIScale
responsive.ExistingScale = existingScale
training.module.SetUp(responsive, nil, true)
responsive.MouseEnter:Fire()
assert(existingScale.Scale == 1.1 and responsive.UIScale == nil, "Reuse an existing UIScale of any name")

-- Destroy disconnects every callback; a replacement GUI can bind normally.
late.Destroying:Fire()
for _, event in ipairs(late.signals) do
	assert(event:Count() == 0, "Destroying a button disconnects every managed connection")
end
late.Activated:Fire()
assert(#h.sounds == 1)
local replacement = button()
h.gui.DescendantAdded:Fire(replacement)
assert(replacement.MouseEnter:Count() == 1, "Bind replacement buttons after GUI recreation")
-- A mock can be reused to verify that registration and captured size were also released.
late.Size = dim(0.8, 0, 0.6, 0)
h.module.SetUp(late)
late.MouseEnter:Fire()
assert(math.abs(late.Size.X.Scale - 0.88) < 1e-9, "Destroyed state does not retain the old multiplier or size")

local beforeStart, initiallyTagged, duringScan = button(), button(20), button()
local overlap = harness({ beforeStart }, { initiallyTagged })
overlap.module.SetUp(beforeStart, 1.05)
overlap.onScan = function()
	overlap.gui.DescendantAdded:Fire(beforeStart)
	overlap.gui.DescendantAdded:Fire(duringScan)
end
overlap.module.Start()
beforeStart.MouseEnter:Fire()
assert(math.abs(beforeStart.Size.X.Scale - 0.525) < 1e-9 and beforeStart.MouseEnter:Count() == 1,
	"Startup scanning preserves manual setup performed before Start")
assert(initiallyTagged.MouseEnter:Count() == 1 and duringScan.MouseEnter:Count() == 1,
	"Initial tags and arrivals during scanning are covered")

-- TopbarPlus parents its click region before calculating the final hit area.
-- A global animation must never capture and restore that temporary zero size.
local topbar = button()
topbar.attributes = { CorrespondingIconUID = "inventory-icon" }
topbar.Size = dim(0, 0, 0, 0)
local topbarHarness = harness({ topbar }, { topbar })
topbarHarness.module.Start()
topbarHarness.gui.DescendantAdded:Fire(topbar)
topbarHarness.module.SetUp(topbar)
topbar.Size = dim(0, 36, 1, 0)
for _ = 1, 4 do
	topbar.MouseEnter:Fire()
	topbar.MouseButton1Down:Fire()
	topbar.MouseButton1Up:Fire()
	topbar.MouseLeave:Fire()
	assert(topbar.Size.X.Offset == 36 and topbar.Size.Y.Scale == 1,
		"TopbarPlus retains its clickable area across repeated pointer interactions")
end
assert(topbar.MouseEnter:Count() == 0 and topbar.Activated:Count() == 0,
	"Third-party icon inputs keep their own animation and activation handlers")
