local vector = {}
local function vec(x, y, z)
	return setmetatable({ x = x, y = y, z = z }, vector)
end
function vector.__add(a, b) return vec(a.x + b.x, a.y + b.y, a.z + b.z) end
function vector.__sub(a, b) return vec(a.x - b.x, a.y - b.y, a.z - b.z) end
local zero = vec(0, 0, 0)
local frame = {}
local function pose(position, angles)
	return setmetatable({ Position = position, angles = angles or zero }, frame)
end
function frame.__mul(a, b) return pose(a.Position + b.Position, a.angles + b.angles) end
function frame.__add(a, b) return pose(a.Position + b, a.angles) end
frame.__index = {
	PointToWorldSpace = function(self, point) return self.Position + point end,
}
local humanoid = { Health = 100 }
local root = { Anchored = false, Position = zero, CFrame = pose(zero) }
local character = {}
function character:FindFirstChild(name)
	return if name == "TrainingBarbell" then self.barbell else nil
end
function character:FindFirstChildOfClass() return humanoid end
root.Parent, humanoid.Parent = character, character
local camera = {
	CameraType = "Custom",
	CameraSubject = humanoid,
	FieldOfView = 71,
	CFrame = pose(vec(0, 6, 10)),
	Focus = pose(zero),
}
local world = { CurrentCamera = camera }
local playerGui = {}
local now, render, coverGui, cover = 0, nil, nil, nil
local runService = {
	BindToRenderStep = function(_, _, _, callback)
		assert(not render, "Only one training render binding may be active")
		render = callback
	end,
	UnbindFromRenderStep = function() render = nil end,
}
local function step(dt)
	now += dt
	assert(render)(dt)
end
local source = assert(io.open("src/ReplicatedStorage/Modules/TrainingPresentation.lua")):read("*a")
local chunk = assert(loadstring(source))
setfenv(chunk, setmetatable({
	game = { GetService = function(_, name)
		return ({ Players = { LocalPlayer = { Character = character } }, RunService = runService, Workspace = world })[name]
	end },
	os = { clock = function() return now end },
	Vector3 = { new = vec, zero = zero },
	CFrame = {
		new = function(x, y, z) return pose(if y ~= nil then vec(x, y, z) else x) end,
		lookAt = function(position) return pose(position) end,
		Angles = function(x, y, z) return pose(zero, vec(x, y, z)) end,
	},
	Enum = {
		ScreenInsets = { None = "None" },
		RenderPriority = { Camera = { Value = 100 } },
		CameraType = { Custom = "Custom", Scriptable = "Scriptable" },
	},
	Instance = { new = function(class)
		local object = { Destroy = function(self) self.Parent = nil end }
		if class == "ScreenGui" then coverGui = object else cover = object end
		return object
	end },
	Color3 = { new = vec },
	UDim2 = { fromScale = vec },
}, { __index = getfenv() }))
local Presentation = chunk()
local acknowledged, revealed, aborted, fullyRevealed = 0, 0, 0, 0
local presentation
presentation = Presentation.new(playerGui, function(id)
	assert(id == presentation:GetEntryId() and cover.BackgroundTransparency == 0)
	acknowledged += 1
end, function()
	assert(camera.CameraType == "Scriptable" and cover.BackgroundTransparency == 0)
	revealed += 1
end, function()
	aborted += 1
	presentation:Stop()
end, function()
	fullyRevealed += 1
end)

presentation:Begin(1, character, root, humanoid)
assert(coverGui.Parent == playerGui and coverGui.ScreenInsets == "None")
step(0.06)
assert(cover.BackgroundTransparency == 0.5 and acknowledged == 0 and camera.CameraType == "Custom")
step(0.06)
assert(cover.BackgroundTransparency == 0 and acknowledged == 0, "Render one fully opaque frame before confirming")
step(1 / 60)
assert(acknowledged == 1 and revealed == 0)
root.Anchored = true
presentation:Confirm(2)
step(1 / 60)
assert(camera.CameraType == "Custom", "Ignore an out-of-date confirmation")
presentation:Confirm(1)
step(1 / 60)
assert(camera.CameraType == "Custom", "Wait for both the lock and the barbell")
character.barbell = {}
step(1 / 60)
assert(camera.CameraType == "Scriptable" and camera.FieldOfView == 62 and revealed == 0)
step(1 / 60)
assert(revealed == 1 and cover.BackgroundTransparency == 0)
step(0.12)
assert(cover.BackgroundTransparency == 0.5 and not presentation:PlayLevelUp() and fullyRevealed == 0)
step(0.12)
assert(not coverGui.Parent and render and fullyRevealed == 1)
local swayStart = camera.CFrame.Position
for _ = 1, 600 do
	step(1 / 60)
	local pos, angles = camera.CFrame.Position, camera.CFrame.angles
	local offset = pos - vec(5.6, 3.6, -8.4)
	assert(math.sqrt(offset.x ^ 2 + offset.y ^ 2 + offset.z ^ 2) <= 0.06)
	assert(math.abs(angles.x) <= math.rad(0.35) and math.abs(angles.y) <= math.rad(0.35))
	assert(math.abs(angles.z) <= math.rad(0.2))
end
assert(camera.CFrame.Position.x ~= swayStart.x, "The camera should continue to sway")
assert(presentation:PlayLevelUp())
step(0.03)
assert(camera.FieldOfView == 65.5)
local t = presentation.entry.sway
local expected = vec(
	5.6 + math.clamp(math.noise(t * 0.86, 11) * 2, -1, 1) * 0.048,
	3.6 + math.clamp(math.noise(t * 0.69, 23) * 2, -1, 1) * 0.033,
	-8.4 + math.clamp(math.noise(t * 0.53, 37) * 2, -1, 1) * 0.011
)
local added = camera.CFrame.Position - expected
local magnitude = math.sqrt(added.x ^ 2 + added.y ^ 2 + added.z ^ 2)
assert(magnitude > 0.01 and magnitude <= 0.10, "Level-up shake is additional and bounded")
step(0.03)
assert(camera.FieldOfView == 69)
step(0.20)
local returningFov = camera.FieldOfView
assert(returningFov > 62 and returningFov < 69)
assert(presentation:PlayLevelUp())
step(0)
assert(camera.FieldOfView == returningFov, "A fresh pulse starts at the current FOV")
step(0.06)
assert(camera.FieldOfView == 69, "Overlapping FOV pulses must stay at the same peak")
step(0.50)
assert(camera.FieldOfView == 62 and not presentation.entry.levelUp)
assert(presentation:PlayLevelUp())
step(0.06)
presentation:Stop()
assert(not render and camera.CameraType == "Custom" and camera.FieldOfView == 71 and camera.CameraSubject == humanoid)
assert(camera.CFrame.Position.y == 6 and camera.Focus.Position.y == 0)

presentation:Begin(2, character, root, humanoid)
step(0.12)
step(1 / 60)
step(2.5)
assert(aborted == 1 and not render and not coverGui.Parent and camera.CameraType == "Custom")
presentation:Begin(3, character, root, humanoid)
step(0.12)
step(1 / 60)
presentation:Confirm(3)
step(1 / 60)
humanoid.Health = 0
step(1 / 60)
assert(aborted == 2 and not render and not coverGui.Parent and camera.CameraType == "Custom")
