local function vector(x, y)
	return { X = x, Y = y }
end

local function signal()
	local listeners = {}
	local event = {}
	function event:Connect(callback)
		local connection = { Connected = true }
		function connection:Disconnect()
			self.Connected = false
		end
		table.insert(listeners, { connection = connection, callback = callback })
		return connection
	end
	function event:Once(callback)
		local connection
		connection = self:Connect(function(...)
			connection:Disconnect()
			callback(...)
		end)
		return connection
	end
	function event:Fire(...)
		for _, listener in ipairs(listeners) do
			if listener.connection.Connected then
				listener.callback(...)
			end
		end
	end
	function event:Count()
		local count = 0
		for _, listener in ipairs(listeners) do
			if listener.connection.Connected then
				count += 1
			end
		end
		return count
	end
	return event
end

local function properties(object)
	local signals = {}
	function object:GetPropertyChangedSignal(name)
		if not signals[name] then
			signals[name] = signal()
		end
		return signals[name]
	end
	return object
end

local workspace = properties({})
local input = properties({ TouchEnabled = true, MouseEnabled = false })
local services = { Workspace = workspace, UserInputService = input }
local file = assert(io.open("src/ReplicatedStorage/Modules/UIAdaptiveLayout.lua", "r"))
local chunk = assert(loadstring(file:read("*a"), "UIAdaptiveLayout"))
file:close()
local layout = setfenv(chunk, setmetatable({
	game = { GetService = function(_, name) return services[name] end },
	Vector2 = { new = vector },
	Enum = { SizeConstraint = { RelativeXX = "RelativeXX", RelativeYY = "RelativeYY" } },
}, { __index = getfenv() }))()

local function expectScale(actual, expected, message)
	assert(actual and math.abs(actual - expected) < 0.00001, message .. " (got " .. tostring(actual) .. ")")
end

local size, anchor, center, safe = vector(100, 40), vector(250, 50), vector(0.5, 0.5), vector(500, 460)
for _, case in ipairs({
	{ vector(749, 381), true, 1.2, "landscape touch phone" },
	{ vector(749, 499), true, 1.2, "below the phone threshold" },
	{ vector(749, 500), true, 1.1, "at the tablet threshold, despite a shorter safe area" },
	{ vector(749, 381), false, 1.0, "mouse on a short viewport" },
}) do
	expectScale(layout.ComputeScale(size, anchor, center, safe, case[1], case[2]), case[3], case[4])
end

local fullViewport = vector(749, 381)
local smallSafe = vector(100, 100)
expectScale(layout.ComputeScale(size, vector(50, 50), center, smallSafe, fullViewport, true), 0.95, "width budget")
expectScale(layout.ComputeScale(size, vector(25, 50), center, smallSafe, fullViewport, true), 0.5, "left edge budget")
expectScale(layout.ComputeScale(size, vector(80, 50), center, smallSafe, fullViewport, true), 0.4, "right edge budget")
expectScale(layout.ComputeScale(vector(40, 60), vector(50, 15), center, smallSafe, fullViewport, true), 0.5, "top edge budget")
expectScale(layout.ComputeScale(vector(40, 60), vector(50, 70), vector(0.5, 0), smallSafe, fullViewport, true), 0.5, "bottom edge budget")
assert(layout.ComputeScale(size, anchor, center, vector(500, 0), fullViewport, true) == nil, "Wait for a measured safe area")
assert(layout.ComputeScale(size, anchor, center, safe, vector(0, 0), true) == nil, "Wait for a measured viewport")

local camera = properties({ ViewportSize = fullViewport })
local screen = properties({ AbsoluteSize = vector(0, 0) })
local frame = {
	Size = { X = { Scale = 0.62, Offset = 0 }, Y = { Scale = 0.24, Offset = 0 } },
	SizeConstraint = "RelativeYY",
	Position = { X = { Scale = 0.5, Offset = 0 }, Y = { Scale = 0, Offset = 15 } },
	AnchorPoint = vector(0.5, 0),
	Destroying = signal(),
}
local scale = { Scale = 1 }
local refresh = layout.BindFrame(screen, frame, scale)
assert(scale.Scale == 1, "Missing measurements leave the authored scale available")

workspace.CurrentCamera = camera
workspace:GetPropertyChangedSignal("CurrentCamera"):Fire()
screen.AbsoluteSize = vector(749, 323)
screen:GetPropertyChangedSignal("AbsoluteSize"):Fire()
expectScale(scale.Scale, 1.2, "A first valid measurement scales a phone")

frame.Position = { X = { Scale = 0.5, Offset = 0 }, Y = { Scale = -0.4, Offset = -64 } }
screen.AbsoluteSize = vector(160, 400)
screen:GetPropertyChangedSignal("AbsoluteSize"):Fire()
expectScale(scale.Scale, 160 * 0.95 / (400 * 0.62), "The window fits using the captured resting position during its tween")
screen.AbsoluteSize = vector(749, 323)
screen:GetPropertyChangedSignal("AbsoluteSize"):Fire()
expectScale(scale.Scale, 1.2, "Restoring available width restores the phone multiplier")

input.TouchEnabled = false
input:GetPropertyChangedSignal("TouchEnabled"):Fire()
expectScale(scale.Scale, 1, "Turning off touch uses the desktop multiplier")
input.TouchEnabled = true
input.MouseEnabled = true
input:GetPropertyChangedSignal("MouseEnabled"):Fire()
expectScale(scale.Scale, 1, "A connected mouse, including on touch hardware, uses the desktop multiplier")
input.MouseEnabled = false
input:GetPropertyChangedSignal("MouseEnabled"):Fire()
expectScale(scale.Scale, 1.2, "Removing the mouse restores the touch multiplier")

local alternateCamera = properties({ ViewportSize = vector(1024, 768) })
workspace.CurrentCamera = alternateCamera
workspace:GetPropertyChangedSignal("CurrentCamera"):Fire()
assert(camera:GetPropertyChangedSignal("ViewportSize"):Count() == 0, "Camera replacement disconnects the old listener")
expectScale(scale.Scale, 1.1, "A replacement camera updates the device breakpoint")
alternateCamera.ViewportSize = fullViewport
alternateCamera:GetPropertyChangedSignal("ViewportSize"):Fire()
expectScale(scale.Scale, 1.2, "Viewport changes refresh the scale")

screen.AbsoluteSize = vector(0, 0)
refresh()
expectScale(scale.Scale, 1.2, "An invalid measurement retains the last valid scale")
frame.Destroying:Fire()
for _, listener in ipairs({
	screen:GetPropertyChangedSignal("AbsoluteSize"),
	input:GetPropertyChangedSignal("TouchEnabled"),
	input:GetPropertyChangedSignal("MouseEnabled"),
	workspace:GetPropertyChangedSignal("CurrentCamera"),
	alternateCamera:GetPropertyChangedSignal("ViewportSize"),
}) do
	assert(listener:Count() == 0, "Destroying the frame disconnects all external observers")
end
screen.AbsoluteSize = vector(160, 400)
refresh()
expectScale(scale.Scale, 1.2, "A retained refresh callback is inert after destruction")
