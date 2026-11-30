local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local CAMERA_BINDING = "CastLineTrainingCamera"
local COVER_DURATION = 0.12
local REVEAL_DURATION = 0.24
local ENTRY_TIMEOUT = 2.5
local CAMERA_OFFSET = Vector3.new(5.6, 3.6, -8.4)
local TARGET_OFFSET = Vector3.new(0, 0.6, 0)
local FIELD_OF_VIEW = 62
local LEVEL_UP_FOV = 69
local LEVEL_UP_FOV_ATTACK = 0.06
local LEVEL_UP_FOV_RETURN = 0.50
local LEVEL_UP_SHAKE_DURATION = 0.30
local LEVEL_UP_SHAKE_ATTACK = 0.03
local LEVEL_UP_SHAKE_OFFSET = 0.10

local Presentation = {}
Presentation.__index = Presentation

local function makeCover(playerGui)
	local gui = Instance.new("ScreenGui")
	gui.Name = "TrainingTransitionGui"
	gui.ScreenInsets = Enum.ScreenInsets.None
	gui.ClipToDeviceSafeArea = false
	gui.ResetOnSpawn = false
	gui.DisplayOrder = 10000
	local cover = Instance.new("Frame")
	cover.Name = "Cover"
	cover.Size = UDim2.fromScale(1, 1)
	cover.BackgroundColor3 = Color3.new(0, 0, 0)
	cover.BackgroundTransparency = 1
	cover.BorderSizePixel = 0
	cover.Active = true
	cover.Parent = gui
	gui.Parent = playerGui
	return gui, cover
end

function Presentation.new(playerGui, onCovered, onReveal, onAbort, onRevealed)
	return setmetatable({
		playerGui = playerGui,
		onCovered = onCovered,
		onReveal = onReveal,
		onAbort = onAbort,
		onRevealed = onRevealed,
	}, Presentation)
end

function Presentation:GetEntryId()
	return self.entry and self.entry.id
end

function Presentation:Begin(id, character, root, humanoid)
	local gui, cover = makeCover(self.playerGui)
	self.entry = {
		id = id,
		character = character,
		root = root,
		humanoid = humanoid,
		gui = gui,
		cover = cover,
		deadline = os.clock() + ENTRY_TIMEOUT,
		phase = "covering",
		elapsed = 0,
	}
	RunService:BindToRenderStep(CAMERA_BINDING, Enum.RenderPriority.Camera.Value + 5, function(dt)
		self:_step(dt)
	end)
end

function Presentation:Confirm(id)
	local entry = self.entry
	if entry and entry.id == id and entry.phase == "waiting" then
		entry.confirmed = true
	end
end

local function takeCamera(entry, camera)
	local rootFrame = entry.root.CFrame
	local target = rootFrame:PointToWorldSpace(TARGET_OFFSET)
	entry.base = CFrame.lookAt(rootFrame:PointToWorldSpace(CAMERA_OFFSET), target)
	entry.focus = CFrame.new(target)
	entry.camera = camera
	entry.previousCamera = {
		kind = camera.CameraType,
		subject = camera.CameraSubject,
		fov = camera.FieldOfView,
		cframe = camera.CFrame,
		focus = camera.Focus,
		rootPosition = rootFrame.Position,
	}
	camera.CameraType = Enum.CameraType.Scriptable
	camera.FieldOfView = FIELD_OF_VIEW
	entry.sway = 0
end

local function shakeStrength(pulse)
	if not pulse then
		return 0
	end
	local elapsed = pulse.elapsed
	if elapsed < LEVEL_UP_SHAKE_ATTACK then
		return pulse.shakeFrom + (1 - pulse.shakeFrom) * elapsed / LEVEL_UP_SHAKE_ATTACK
	end
	local decay = (LEVEL_UP_SHAKE_DURATION - elapsed) / (LEVEL_UP_SHAKE_DURATION - LEVEL_UP_SHAKE_ATTACK)
	return math.max(decay, 0) ^ 2
end

function Presentation:PlayLevelUp()
	local entry = self.entry
	if
		not entry
		or entry.phase ~= "training"
		or Workspace.CurrentCamera ~= entry.camera
		or entry.camera.CameraType ~= Enum.CameraType.Scriptable
	then
		return false
	end
	entry.levelUp = { elapsed = 0, fovFrom = entry.camera.FieldOfView, shakeFrom = shakeStrength(entry.levelUp) }
	return true
end

local function updateLevelUp(entry, dt)
	local pulse = entry.levelUp
	if not pulse then
		return 0
	end
	pulse.elapsed += dt
	local elapsed = pulse.elapsed
	if elapsed < LEVEL_UP_FOV_ATTACK then
		entry.camera.FieldOfView = pulse.fovFrom
			+ (LEVEL_UP_FOV - pulse.fovFrom) * elapsed / LEVEL_UP_FOV_ATTACK
	else
		local progress = math.min((elapsed - LEVEL_UP_FOV_ATTACK) / LEVEL_UP_FOV_RETURN, 1)
		local ease = progress * progress * (3 - 2 * progress)
		entry.camera.FieldOfView = LEVEL_UP_FOV - (LEVEL_UP_FOV - FIELD_OF_VIEW) * ease
		if progress == 1 then
			entry.levelUp = nil
		end
	end
	return LEVEL_UP_SHAKE_OFFSET * shakeStrength(pulse)
end

local function updateCamera(entry, dt)
	entry.sway += dt
	local t = entry.sway
	local x = math.clamp(math.noise(t * 0.86, 11) * 2, -1, 1)
	local y = math.clamp(math.noise(t * 0.69, 23) * 2, -1, 1)
	local z = math.clamp(math.noise(t * 0.53, 37) * 2, -1, 1)
	local shake = updateLevelUp(entry, dt)
	local position = CFrame.new(
		x * 0.048 + math.sin(t * 43) * shake * 0.8,
		y * 0.033 + math.cos(t * 57) * shake * 0.6,
		z * 0.011
	)
	local rotation = CFrame.Angles(math.rad(y * 0.35), math.rad(x * 0.35), math.rad(z * 0.2))
	entry.camera.CFrame = entry.base * position * rotation
	entry.camera.Focus = entry.focus
end

function Presentation:Stop()
	local entry = self.entry
	if not entry then
		return
	end
	self.entry = nil
	RunService:UnbindFromRenderStep(CAMERA_BINDING)
	if entry.gui then
		entry.gui:Destroy()
	end
	local camera, previous = entry.camera, entry.previousCamera
	if camera and Workspace.CurrentCamera == camera and camera.CameraType == Enum.CameraType.Scriptable then
		local character = Players.LocalPlayer.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local subject = previous.subject
		if character ~= entry.character or not (subject and subject.Parent) then
			subject = humanoid
		end
		if subject then
			camera.CameraSubject = subject
		end
		local offset = if character == entry.character and entry.root.Parent
			then entry.root.Position - previous.rootPosition
			else Vector3.zero
		camera.CFrame = previous.cframe + offset
		camera.Focus = previous.focus + offset
		camera.FieldOfView = previous.fov
		camera.CameraType = previous.kind
	end
end

function Presentation:_step(dt)
	local entry = self.entry
	if not entry then
		return
	end
	local phase = entry.phase
	if
		Players.LocalPlayer.Character ~= entry.character
		or entry.root.Parent ~= entry.character
		or entry.humanoid.Parent ~= entry.character
		or entry.humanoid.Health <= 0
		or (entry.gui and not entry.gui.Parent)
		or (entry.camera and (
			Workspace.CurrentCamera ~= entry.camera or entry.camera.CameraType ~= Enum.CameraType.Scriptable
		))
		or (phase ~= "revealing" and phase ~= "training" and os.clock() >= entry.deadline)
	then
		self.onAbort(entry.id)
		return
	end

	if phase == "covering" then
		entry.elapsed += dt
		local progress = math.min(entry.elapsed / COVER_DURATION, 1)
		entry.cover.BackgroundTransparency = 1 - progress
		if progress == 1 then
			entry.phase = "black"
		end
	elseif phase == "black" then
		-- The previous render drew a fully opaque frame before the server can move the character.
		entry.phase = "waiting"
		self.onCovered(entry.id)
	elseif phase == "waiting" then
		local camera = Workspace.CurrentCamera
		if
			entry.confirmed
			and entry.root.Anchored
			and entry.character:FindFirstChild("TrainingBarbell")
			and camera
			and camera.CameraType ~= Enum.CameraType.Scriptable
		then
			takeCamera(entry, camera)
			entry.phase = "framed"
		end
	elseif phase == "framed" then
		-- Leave one opaque render for the first training camera frame.
		entry.phase = "revealing"
		entry.elapsed = 0
		self.onReveal()
	elseif phase == "revealing" then
		entry.elapsed += dt
		local progress = math.min(entry.elapsed / REVEAL_DURATION, 1)
		entry.cover.BackgroundTransparency = progress
		if progress == 1 then
			entry.gui:Destroy()
			entry.gui, entry.cover = nil, nil
			entry.phase = "training"
			self.onRevealed()
		end
	end
	if self.entry == entry and entry.camera then
		updateCamera(entry, dt)
	end
end

return Presentation
