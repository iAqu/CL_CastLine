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
local MIN_RAY_VIEWPORT_FRACTION = 0.18
local MAX_RING_VIEWPORT_FRACTION = 0.58
local RAY_TRANSPARENCY = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.25, 0.18),
	NumberSequenceKeypoint.new(0.47, 0),
	NumberSequenceKeypoint.new(0.88, 0.72),
	NumberSequenceKeypoint.new(1, 1),
})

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
	local ray = Instance.new("Frame")
	ray.Name = "Ray"
	ray.AnchorPoint = Vector2.new(0.5, 1)
	ray.Position = UDim2.fromScale(0.5, 0.5)
	ray.Size = if index % 2 == 1 then UDim2.fromScale(0.084, 0.5) else UDim2.fromScale(0.057, 0.42)
	ray.BorderSizePixel = 0
	ray.BackgroundColor3 = color
	ray.BackgroundTransparency = 1
	local gradient = Instance.new("UIGradient")
	gradient.Rotation = 90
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

local function projectBounds(camera, fish, shortSide)
	local box, size = fish:GetBoundingBox()
	local cameraFrame = camera.CFrame
	local fromCamera = box.Position - cameraFrame.Position
	local centerDepth = fromCamera:Dot(cameraFrame.LookVector)
	if centerDepth <= 0.1 then
		return nil
	end
	local half = size * 0.5
	local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
	local farDepth = 0
	local intersectsNearPlane = false
	for _, x in { -half.X, half.X } do
		for _, y in { -half.Y, half.Y } do
			for _, z in { -half.Z, half.Z } do
				local point = camera:WorldToViewportPoint(box:PointToWorldSpace(Vector3.new(x, y, z)))
				farDepth = math.max(farDepth, point.Z)
				if point.Z <= 0.1 then
					intersectsNearPlane = true
				else
					minX, minY = math.min(minX, point.X), math.min(minY, point.Y)
					maxX, maxY = math.max(maxX, point.X), math.max(maxY, point.Y)
				end
			end
		end
	end

	-- Moving along this ray preserves the screen center while putting the whole fish in front.
	local anchorPosition = cameraFrame.Position + fromCamera * ((farDepth + 0.1) / centerDepth)
	local anchorPixel = camera:WorldToViewportPoint(anchorPosition)
	local unitPixel = camera:WorldToViewportPoint(anchorPosition + cameraFrame.RightVector)
	local pixelsPerStud = (unitPixel - anchorPixel).Magnitude
	if pixelsPerStud <= 0 then
		return nil
	end
	local fishPixels = if intersectsNearPlane then shortSide else math.max(maxX - minX, maxY - minY)
	return anchorPosition, fishPixels, pixelsPerStud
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
		sizeRatio = 1.58 + 0.08 * level,
		maxRayViewportFraction = 0.60 + 0.02 * math.min(level, 5),
		opacity = math.min(0.34 + 0.04 * level, 0.78),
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
	local anchorPosition, fishPixels, pixelsPerStud = projectBounds(camera, self.fish, shortSide)
	if not anchorPosition then
		self.billboard.Enabled = false
		return true
	end

	local rayDiameter = math.clamp(
		fishPixels * self.sizeRatio,
		shortSide * MIN_RAY_VIEWPORT_FRACTION,
		shortSide * self.maxRayViewportFraction
	)
	local diameter = rayDiameter / pixelsPerStud
	local opening = easeOut(math.min(age / OPEN_TIME, 1))
	local opacity = self.opacity * (0.44 + 0.56 * opening)
	self.anchor.Position = anchorPosition
	self.billboard.Size = UDim2.fromScale(diameter, diameter)
	self.billboard.Enabled = true
	local rayScale = 0.66 + 0.34 * opening
	self.rotor.Size = UDim2.fromScale(rayScale, rayScale)
	self.rotor.Rotation = (age * self.speed) % 360
	for _, ray in self.rays do
		ray.BackgroundTransparency = 1 - opacity
	end
	-- The rings keep their own screen size when the rays grow to fill more of the view.
	local ringScale = math.min(fishPixels * self.ringSizeRatio, shortSide * MAX_RING_VIEWPORT_FRACTION) / rayDiameter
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
