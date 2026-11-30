local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local RarityConfig = require(script.Parent.RarityConfig)
local RarityPresentation = require(script.Parent.RarityPresentation)

local Backlight = {}
Backlight.__index = Backlight

local OPEN_TIME = 0.25
local RING_PERIOD = 0.72
local RING_INTERVAL = 0.18
local RING_DURATION = 0.62
local RING_RARITY = RarityConfig.Get("Legendary").Index
local SMALL_RAY_VIEWPORT_FRACTION = 0.21
local SMALL_RAY_SCALE = 0.2
local RAY_TEXTURE = "rbxasset://textures/gradient.png"
local RAY_TRANSPARENCY = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.16, 0.39),
	NumberSequenceKeypoint.new(0.31, 0.04),
	NumberSequenceKeypoint.new(0.60, 0),
	NumberSequenceKeypoint.new(0.86, 0.22),
	NumberSequenceKeypoint.new(1, 1),
})

if RunService:IsClient() then
	task.defer(function()
		local contentProvider = game:GetService("ContentProvider")
		contentProvider:PreloadAsync({ RAY_TEXTURE })
	end)
end

local function easeOut(progress)
	return 1 - (1 - progress) ^ 2
end

local function centeredFrame(name, parent, size)
	local frame = Instance.new("Frame")
	frame.Name = name
	frame.BackgroundTransparency = 1
	frame.BorderSizePixel = 0
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Position = UDim2.fromScale(0.5, 0.5)
	frame.Size = size
	frame.Parent = parent
	return frame
end

local function addRay(parent, index, count, color)
	local pivot = centeredFrame("RayPivot", parent, UDim2.fromScale(1, 1))
	pivot.Rotation = (index - 1) * 360 / count
	local long = index % 2 == 1
	local length = if long then 0.5 else 0.42
	local width = if long then 0.19 else 0.13
	local ray = Instance.new("ImageLabel")
	ray.Name = "Ray"
	ray.AnchorPoint = Vector2.new(0.5, 0.5)
	ray.Position = UDim2.fromScale(0.5, 0.5 - length / 2)
	ray.Size = UDim2.fromScale(length, width)
	-- The rotated texture feathers the sides and the gradient fades along the ray.
	ray.Rotation = 90
	ray.BorderSizePixel = 0
	ray.BackgroundColor3 = color
	ray.BackgroundTransparency = 1
	ray.Image = RAY_TEXTURE
	ray.ImageColor3 = color
	ray.ImageTransparency = 1
	local gradient = Instance.new("UIGradient")
	gradient.Transparency = RAY_TRANSPARENCY
	gradient.Parent = ray
	ray.Parent = pivot
	return ray
end

local function addRing(parent, color)
	local ring = centeredFrame("Ring", parent, UDim2.fromScale(0, 0))
	ring.Visible = false
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0.5, 0)
	corner.Parent = ring
	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 2
	stroke.Color = color
	stroke.Transparency = 1
	stroke.Parent = ring
	return { frame = ring, stroke = stroke }
end

local function fitBehindFish(camera, fish)
	local box, size = fish:GetBoundingBox()
	local cameraFrame = camera.CFrame
	local relative = cameraFrame:ToObjectSpace(box)
	local centerDepth = -relative.Position.Z
	if centerDepth <= 0.1 then
		return nil
	end

	-- Measure at the fish's center plane so an off-screen corner cannot distort its size.
	local right, up, look = relative.RightVector, relative.UpVector, relative.LookVector
	local width = math.abs(right.X) * size.X + math.abs(up.X) * size.Y + math.abs(look.X) * size.Z
	local height = math.abs(right.Y) * size.X + math.abs(up.Y) * size.Y + math.abs(look.Y) * size.Z
	local depth = math.abs(right.Z) * size.X + math.abs(up.Z) * size.Y + math.abs(look.Z) * size.Z
	-- Compensate for placing the billboard farther away along the same sight line.
	local depthRatio = (centerDepth + depth * 0.5 + 0.1) / centerDepth
	local anchorPosition = cameraFrame:PointToWorldSpace(relative.Position * depthRatio)
	local anchorPixel = camera:WorldToViewportPoint(anchorPosition)
	local unitPixel = camera:WorldToViewportPoint(anchorPosition + cameraFrame.RightVector)
	local pixelsPerStud = (unitPixel - anchorPixel).Magnitude
	if pixelsPerStud <= 0 then
		return nil
	end
	local rayBodyDiameter = math.max(width, height) * depthRatio
	local ringBodyDiameter = math.sqrt(width * height) * depthRatio
	return anchorPosition, rayBodyDiameter, ringBodyDiameter, pixelsPerStud
end

function Backlight.new(bite, now)
	local rarity = bite.fishConfig and bite.fishConfig.Rarity
	local index = RarityConfig.Get(rarity).Index
	local level = index - 1
	local color = RarityPresentation.GetColor(rarity)
	local count = math.min(8 + 2 * level, 24)

	local anchor = Instance.new("Part")
	anchor.Name = "FishingShowcaseBacklight"
	anchor.Anchored = true
	anchor.Transparency = 1
	anchor.CastShadow = false
	anchor.CanCollide, anchor.CanTouch, anchor.CanQuery = false, false, false
	local billboard = Instance.new("BillboardGui")
	billboard.Name = "Backlight"
	billboard:SetAttribute("FishingBillboardExempt", true)
	billboard.Adornee = anchor
	billboard.AlwaysOnTop = false
	billboard.LightInfluence = 0
	billboard.ClipsDescendants = false
	billboard.Enabled = false
	billboard.Parent = anchor
	local rotor = centeredFrame("Rays", billboard, UDim2.fromScale(1, 1))
	local rays = {}
	for i = 1, count do
		rays[i] = addRay(rotor, i, count, color)
	end
	local rings = {}
	if index >= RING_RARITY then
		rings = { addRing(billboard, color), addRing(billboard, color) }
	end
	anchor.Parent = bite.owner.folder

	return setmetatable({
		fish = bite.fish,
		anchor = anchor,
		billboard = billboard,
		rotor = rotor,
		rays = rays,
		rings = rings,
		startedAt = now,
		speed = 18 + 4 * level,
		sizeRatio = 1.72 + 0.08 * level,
		opacity = math.min(0.70 + 0.024 * level, 0.99),
		ringSizeRatio = 1.4 + 0.02 * level,
	}, Backlight)
end

function Backlight:Destroy()
	self.anchor:Destroy()
end

function Backlight:Update(now)
	local age = math.max(0, now - self.startedAt)
	if not self.fish.Parent or not self.anchor.Parent then
		self:Destroy()
		return false
	end
	local camera = Workspace.CurrentCamera
	local viewport = camera and camera.ViewportSize
	if not viewport or math.min(viewport.X, viewport.Y) <= 1 then
		self.billboard.Enabled = false
		return true
	end
	local shortSide = math.min(viewport.X, viewport.Y)
	local anchorPosition, rayBodyDiameter, ringBodyDiameter, pixelsPerStud = fitBehindFish(camera, self.fish)
	if not anchorPosition then
		self.billboard.Enabled = false
		return true
	end

	local rayDiameter = rayBodyDiameter * self.sizeRatio
	local smallRayDiameter = shortSide * SMALL_RAY_VIEWPORT_FRACTION / pixelsPerStud
	-- Keep small fish readable while their ray sizes still grow with the model.
	local diameter = math.max(rayDiameter, smallRayDiameter + (rayDiameter - smallRayDiameter) * SMALL_RAY_SCALE)
	local opening = easeOut(math.min(age / OPEN_TIME, 1))
	local opacity = self.opacity * (0.44 + 0.56 * opening)
	self.anchor.Position = anchorPosition
	self.billboard.Size = UDim2.fromScale(diameter, diameter)
	self.billboard.Enabled = true
	local rayScale = 0.66 + 0.34 * opening
	self.rotor.Size = UDim2.fromScale(rayScale, rayScale)
	self.rotor.Rotation = (age * self.speed) % 360
	-- The image can take a frame to bind after its content is cached.
	local loadingTransparency = 1 - 0.45 * opacity
	for _, ray in self.rays do
		ray.ImageTransparency = 1 - opacity
		ray.BackgroundTransparency = if ray.IsLoaded then 1 else loadingTransparency
	end
	local ringScale = ringBodyDiameter * self.ringSizeRatio / diameter
	for index, ring in self.rings do
		local ringAge = age - (index - 1) * RING_INTERVAL
		local progress = (ringAge % RING_PERIOD) / RING_DURATION
		ring.frame.Visible = ringAge >= 0 and progress < 1
		if ring.frame.Visible then
			local scale = (0.65 + 0.65 * easeOut(progress)) * ringScale
			ring.frame.Size = UDim2.fromScale(scale, scale)
			ring.stroke.Transparency = 1 - 0.64 * (1 - progress) ^ 1.4
		end
	end
	return true
end

return Backlight
