local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(script.Parent.FishingConfig)
local Effects = {}

function Effects.UpdateRipple(ripple, now, waterY)
	local settings = Config.WaterRipple
	local alpha = math.clamp((now - ripple.started) / settings.Lifetime, 0, 1)
	ripple.gui.Enabled = now >= ripple.started
	local expansion = 1 - (1 - alpha) ^ settings.ExpansionPower
	local size = (settings.StartDiameter + (settings.EndDiameter - settings.StartDiameter) * expansion)
		* ripple.strength
	ripple.part.Size = Vector3.new(size, 0.02, size)
	ripple.part.CFrame = CFrame.new(ripple.position.X, waterY + 0.04, ripple.position.Z)
	ripple.stroke.Transparency = alpha ^ settings.FadePower
	return alpha == 1
end

function Effects.Update(effect, now)
	for index = #effect.emissions, 1, -1 do
		local burst = effect.emissions[index]
		if now >= burst.at then
			if not burst.emitted then
				burst.emitted = true
				if now < burst.endsAt + burst.emitter.Lifetime.Max then
					burst.emitter:Emit(burst.count)
				end
			end
			burst.emitter.Enabled = now < burst.endsAt
			if now >= burst.endsAt then
				table.remove(effect.emissions, index)
			end
		end
	end
end

function Effects.Ripple(self, startedAt, position, strength, now, waterY)
	if waterY == nil and not Config.WaterRipple.Enabled then
		return
	end
	local part = Instance.new("Part")
	part.Name, part.Anchored, part.Transparency = "WaterRipple", true, 1
	part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
	local gui = Instance.new("SurfaceGui")
	gui.Face, gui.CanvasSize, gui.LightInfluence = Enum.NormalId.Top, Vector2.new(256, 256), 0
	gui:SetAttribute("FishingBillboardExempt", true)
	gui.Parent = part
	local ring = Instance.new("Frame")
	ring.Size, ring.Position, ring.BackgroundTransparency = UDim2.fromScale(0.9, 0.9), UDim2.fromScale(0.05, 0.05), 1
	ring.Parent = gui
	local corner = Instance.new("UICorner")
	corner.CornerRadius, corner.Parent = UDim.new(1, 0), ring
	local stroke = Instance.new("UIStroke")
	stroke.Thickness, stroke.Color, stroke.Parent = 3, Color3.fromRGB(220, 250, 255), ring
	local ripple =
		{ part = part, gui = gui, stroke = stroke, started = startedAt, position = position, strength = strength }
	waterY = waterY or self:_waterTarget().Y
	Effects.UpdateRipple(ripple, now or startedAt, waterY)
	self.ripples = self.ripples or {}
	table.insert(self.ripples, ripple)
	part.Parent = self.folder
end

function Effects.NibbleRipple(self, now, position)
	self:_ripple(now, position, 0.25)
end

function Effects.Nibble(self, now, position)
	self:_sound("Splash", Config.Sounds.Splash.Volume * 0.25, 1.05)
	self:_playWaterVFX(now, Config.WaterVFX.Light, Vector3.new(position.X, self:_waterTarget().Y, position.Z))
end

function Effects.Play(owner, now, group, name, position, direction, scale, continuous)
	local vfx = ReplicatedStorage:FindFirstChild("VFX")
	local folder = vfx and vfx:FindFirstChild(group)
	local template = folder and folder:FindFirstChild(name)
	if not (template and (template:IsA("Model") or template:IsA("BasePart"))) then
		local path = group .. "." .. name
		owner.warnedWaterVFX = owner.warnedWaterVFX or {}
		if not owner.warnedWaterVFX[path] then
			owner.warnedWaterVFX[path] = true
			warn("FishingCastSequence: VFX." .. path .. " is missing")
		end
		return
	end
	local model = template:Clone()
	local isWaterVFX = group == "WaterVFX"
	local isEntry = isWaterVFX and name == Config.WaterVFX.Entry
	if isEntry then
		scale = Config.WaterVFX.EntryScale
	end
	local originalParticles = {}
	if scale and (isEntry or (isWaterVFX and name == Config.WaterVFX.Exit)) then
		for _, instance in ipairs(model:GetDescendants()) do
			if instance:IsA("ParticleEmitter") then
				table.insert(originalParticles, { instance, instance.Size, instance.Speed, instance.Acceleration })
			end
		end
	end
	if scale and model:IsA("Model") then
		model:ScaleTo(template:GetScale() * scale)
	elseif scale and model:IsA("BasePart") then
		model.Size *= scale
		for _, instance in ipairs(model:GetDescendants()) do
			if instance:IsA("Attachment") then
				instance.Position *= scale
			end
		end
	end
	-- 从缩放前的数值覆盖，避免 ScaleTo 和粒子空间参数重复缩放。
	for _, original in ipairs(originalParticles) do
		local points = {}
		for _, key in ipairs(original[2].Keypoints) do
			table.insert(points, NumberSequenceKeypoint.new(key.Time, key.Value * scale, key.Envelope * scale))
		end
		original[1].Size = NumberSequence.new(points)
		original[1].Speed = NumberRange.new(original[3].Min * scale, original[3].Max * scale)
		original[1].Acceleration = original[4] * scale
	end
	local descendants = model:GetDescendants()
	table.insert(descendants, model)
	for _, descendant in ipairs(descendants) do
		if descendant:IsA("BasePart") then
			descendant.Anchored, descendant.CanCollide = true, false
			descendant.CanTouch, descendant.CanQuery = false, false
		elseif not continuous and descendant:IsA("ParticleEmitter") then
			descendant.Enabled = false
		end
	end
	local rotation = template:GetPivot().Rotation
	if direction then
		local horizontal = direction * Vector3.new(1, 0, 1)
		if horizontal.Magnitude > 0.00001 then
			rotation = CFrame.lookAt(Vector3.zero, horizontal.Unit) * rotation
		end
	end
	model:PivotTo(CFrame.new(position) * rotation)
	model.Parent = owner.folder
	if continuous then
		return { model = model, rotation = rotation }
	end
	local effect = { model = model, rotation = rotation, started = now, expiresAt = now, emissions = {} }
	owner.waterVFX = owner.waterVFX or {}
	table.insert(owner.waterVFX, effect)
	for _, descendant in ipairs(descendants) do
		if descendant:IsA("ParticleEmitter") then
			local at = now + (descendant:GetAttribute("EmitDelay") or 0)
			local endsAt = at + (descendant:GetAttribute("EmitDuration") or 0)
			effect.expiresAt = math.max(effect.expiresAt, endsAt + descendant.Lifetime.Max + 0.1)
			table.insert(effect.emissions, {
				emitter = descendant,
				count = descendant:GetAttribute("EmitCount") or 1,
				at = at,
				endsAt = endsAt,
			})
		end
	end
	Effects.Update(effect, now)
	return effect
end

function Effects.PlayStruggle(owner, now, position, direction, fishScale, fishDiameter)
	local settings = Config.WaterVFX
	local baseScale = settings.StruggleScale * math.max(1, fishScale or 1)
	local diameterScale = math.min(settings.StruggleDiameterScaleCap, (fishDiameter or 0) / settings.StruggleStudsPerScale)
	return Effects.Play(owner, now, "WaterVFX", settings.Struggle, position, direction, math.max(baseScale, diameterScale))
end

local diveSettings = Config.DiveVFX

local function createSideBubbles(parent, rate)
	local anchor = Instance.new("Attachment")
	anchor.Parent = parent
	local emitter = Instance.new("ParticleEmitter")
	emitter.Name = "RisingBubbles"
	emitter.Texture = diveSettings.BubbleTexture
	emitter.Color = ColorSequence.new(Color3.fromRGB(194, 238, 255))
	emitter.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.16, 0.07),
		NumberSequenceKeypoint.new(1, 0.27, 0.10),
	})
	emitter.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.45),
		NumberSequenceKeypoint.new(0.12, 0.25),
		NumberSequenceKeypoint.new(1, 1),
	})
	emitter.EmissionDirection, emitter.SpreadAngle = Enum.NormalId.Top, Vector2.new(18, 18)
	emitter.Speed, emitter.Lifetime = NumberRange.new(2, 3), NumberRange.new(0.35, 0.55)
	emitter.LockedToPart, emitter.VelocityInheritance = true, 0
	emitter.LightInfluence, emitter.LightEmission = 0.35, 0.15
	emitter.Rate = rate
	emitter.Enabled, emitter.Parent = false, anchor
	return emitter
end

local function diveBaitTop(owner)
	local bait = owner.bait
	local position = bait.Position
	return if owner.baitTop then owner.baitTop.WorldPosition else position + Vector3.yAxis * bait.Size.Y * 0.5
end

local function getTemplateBubbleAnchor(model)
	local torso = model and model:FindFirstChild("Torso")
	local anchor = torso and torso:FindFirstChild("Attachment3")
	return if anchor and anchor:IsA("Attachment") then anchor else nil
end

local function createBaitBubbles(touchEnabled)
	local carrier = Instance.new("Part")
	carrier.Name, carrier.Size, carrier.Transparency = "FishingBaitBubbles", Vector3.one * 0.1, 1
	carrier.Anchored, carrier.CanCollide, carrier.CanTouch, carrier.CanQuery = true, false, false, false
	local rate = diveSettings.BubbleRate * (if touchEnabled then 0.5 else 1)
	local sides = { createSideBubbles(carrier, rate), createSideBubbles(carrier, rate) }
	local top = Instance.new("Attachment")
	top.Name, top.Parent = "BaitTop", carrier

	local vfx = ReplicatedStorage:FindFirstChild("VFX")
	local fishing = vfx and vfx:FindFirstChild("Fishing")
	local source = getTemplateBubbleAnchor(fishing and fishing:FindFirstChild("BaitSinksVFX"))
	if source then
		for _, original in source:GetChildren() do
			if original:IsA("ParticleEmitter") and original.Enabled then
				local emitter = original:Clone()
				emitter.Speed, emitter.Lifetime = NumberRange.new(2, 3), NumberRange.new(0.3, 0.5)
				emitter.Acceleration, emitter.Drag = Vector3.zero, 0
				emitter.SpreadAngle = Vector2.new(24, 24)
				emitter.Size = NumberSequence.new(original.Size.Keypoints[1].Value * 0.3, 0)
				emitter.LockedToPart, emitter.VelocityInheritance = true, 0
				emitter.Enabled, emitter.Parent = false, top
			end
		end
	end
	return { carrier = carrier, sides = sides, top = top }
end

function Effects.ClearBaitBubbles(owner)
	local bubbles = owner.baitBubbles
	if bubbles then
		bubbles.carrier:Destroy()
		owner.baitBubbles = nil
	end
end

function Effects.UpdateBaitBubbles(owner, waterY, touchEnabled)
	local position = owner.bait.Position
	local depth = waterY - position.Y
	local bubbles = owner.baitBubbles
	if owner.baitVisible == false or depth <= 0 then
		Effects.ClearBaitBubbles(owner)
		return
	end
	if not bubbles and depth < diveSettings.BubbleDepth then
		return
	end
	bubbles = bubbles or createBaitBubbles(touchEnabled)
	bubbles.carrier.CFrame = CFrame.new(position)
	bubbles.top.Position = diveBaitTop(owner) - position
	local right = owner.forward:Cross(Vector3.yAxis)
	for index, side in { -1, 1 } do
		local emitter = bubbles.sides[index]
		emitter.Parent.Position = right * side * owner.bait.Size.X * 0.4
	end
	if not owner.baitBubbles then
		owner.baitBubbles = bubbles
		bubbles.carrier.Parent = owner.folder
		for _, emitter in bubbles.carrier:GetDescendants() do
			if emitter:IsA("ParticleEmitter") then
				emitter.Enabled = true
				emitter:Emit(1)
			end
		end
	end
end

local function positionDive(dive, baitTop)
	local rotation = dive.effect.rotation
	dive.effect.model:PivotTo(CFrame.new(baitTop - rotation:VectorToWorldSpace(dive.mount)) * rotation)
end

function Effects.UpdateDive(owner, now)
	local baitTop = diveBaitTop(owner)
	local dive = owner.diveVFX
	if not dive then
		local effect = Effects.Play(owner, now, "Fishing", "BaitSinksVFX", baitTop, nil, nil, true)
		dive = { effect = effect, mount = Vector3.zero }
		owner.diveVFX = dive
		if effect then
			local torso = effect.model:FindFirstChild("Torso")
			local anchor = torso and torso:FindFirstChild("B")
			if anchor and anchor:IsA("Attachment") then
				dive.mount = effect.model:GetPivot():PointToObjectSpace(anchor.WorldPosition)
			end
			local bubbleAnchor = getTemplateBubbleAnchor(effect.model)
			-- 模板气泡单独挂在鱼饵上，水流退场时继续播放。
			if bubbleAnchor then
				for _, item in bubbleAnchor:GetChildren() do
					if item:IsA("ParticleEmitter") then
						item:Destroy()
					end
				end
			end
			for _, item in effect.model:GetDescendants() do
				if item:IsA("ParticleEmitter") and item.Enabled then
					item.LockedToPart = true
				end
			end
		end
	end
	if dive.effect then
		positionDive(dive, baitTop)
	end
end

local function startDiveFade(dive, now)
	local fade = { startedAt = now, transparency = {}, brightness = {} }
	for _, item in dive.effect.model:GetDescendants() do
		if item:IsA("ParticleEmitter") and item.Enabled then
			fade.transparency[item] = item.Transparency
			item.Enabled = false
		elseif item:IsA("Beam") and item.Enabled then
			fade.transparency[item] = item.Transparency
		elseif item:IsA("Light") and item.Enabled then
			fade.brightness[item] = item.Brightness
		end
	end
	dive.fade = fade
end

function Effects.StopDive(owner, now, immediate)
	local dive = owner.diveVFX
	if immediate or not dive.effect or (dive.fade and now - dive.fade.startedAt >= diveSettings.FadeTime) then
		if dive.effect then
			dive.effect.model:Destroy()
		end
		owner.diveVFX = nil
		return
	end
	if not dive.fade then
		startDiveFade(dive, now)
	end
	local fade = dive.fade
	positionDive(dive, diveBaitTop(owner))
	local alpha = math.clamp((now - fade.startedAt) / diveSettings.FadeTime, 0, 1)
	for item, original in pairs(fade.transparency) do
		local keys = {}
		for _, key in original.Keypoints do
			local value = key.Value + (1 - key.Value) * alpha
			table.insert(keys, NumberSequenceKeypoint.new(key.Time, value, key.Envelope * (1 - alpha)))
		end
		item.Transparency = NumberSequence.new(keys)
	end
	for light, brightness in pairs(fade.brightness) do
		light.Brightness = brightness * (1 - alpha)
	end
end

local waterLightSettings = Config.WaitingLight
local settledShafts = {
	{ -7, 3, -1 },
	{ 2, 13, 1 },
	{ 13, 15, 0 },
}

local function createWaitingLight(owner, now, surface)
	-- Reuse this cast's layout if the waiting light is recreated after a missed bite.
	if not owner.waitingLightSeed then
		owner.waitingLightSeed = Random.new():NextInteger(1, 2147483647)
	end
	local random = Random.new(owner.waitingLightSeed)
	local depth = owner.fishingDepth
	local blend = math.sqrt(math.clamp((depth - waterLightSettings.ShallowDepth)
		/ (waterLightSettings.DeepDepth - waterLightSettings.ShallowDepth), 0, 1))
	local shallow, deep = waterLightSettings.Shallow, waterLightSettings.Deep
	local color = Color3.fromRGB(unpack(shallow.Color)):Lerp(Color3.fromRGB(unpack(deep.Color)), blend)
	local length = math.lerp(shallow.Length, deep.Length, blend)
	local width = math.lerp(shallow.Width, deep.Width, blend)
	local right, forward = owner.forward:Cross(Vector3.yAxis), owner.forward
	local slant = math.lerp(0.20, 0.28, blend)
	local direction = (-right * slant + forward * 0.08 - Vector3.yAxis).Unit
	local height = math.min(depth - 0.35, length * 0.45)

	local carrier = Instance.new("Part")
	carrier.Name = "FishingWaitingLight"
	carrier.Size, carrier.Transparency, carrier.CastShadow = Vector3.one * 0.1, 1, false
	carrier.Anchored, carrier.CanCollide, carrier.CanTouch, carrier.CanQuery = true, false, false, false
	carrier.Position = surface - Vector3.yAxis * depth

	local light = {
		carrier = carrier,
		shafts = {},
		right = right,
		startedAt = now,
		strength = 0,
		softOpacity = math.lerp(shallow.Opacity, deep.Opacity, blend) * waterLightSettings.SoftOpacityScale,
		coreOpacity = math.lerp(shallow.CoreOpacity, deep.CoreOpacity, blend),
		edgeFade = math.lerp(0.20, 0.34, blend),
	}
	for index, offset in ipairs(settledShafts) do
		local across = offset[1] + random:NextNumber(-1.25, 1.25)
		local ahead = offset[2] + random:NextNumber(-1.25, 1.25)
		local lengthOffset = offset[3] * 2.6 + random:NextNumber(-1.4, 1.4)
		local top = right * across + forward * ahead + Vector3.yAxis * height
		local bottom = top + direction * (length + lengthOffset)
		local a0, a1 = Instance.new("Attachment"), Instance.new("Attachment")
		a0.Position, a1.Position = top, bottom
		a0.Parent, a1.Parent = carrier, carrier
		local beam = Instance.new("Beam")
		beam.Name = "WaterLightShaft"
		beam.Attachment0, beam.Attachment1 = a0, a1
		beam.FaceCamera, beam.LightInfluence, beam.LightEmission = true, 0, 0.68
		beam.Width0, beam.Width1, beam.Segments = width * 0.42, width, 6
		-- Stretch the mask along the shaft to feather across its width.
		beam.Texture, beam.TextureMode = waterLightSettings.SoftMask, Enum.TextureMode.Stretch
		beam.TextureLength, beam.TextureSpeed = 1, 0
		beam.Color = ColorSequence.new(color)
		beam.Transparency = NumberSequence.new(1)
		local core = beam:Clone()
		core.Name, core.Texture = "WaterLightCore", ""
		core.Width0 *= waterLightSettings.CoreWidthScale
		core.Width1 *= waterLightSettings.CoreWidthScale
		beam.Parent = carrier
		core.Parent = carrier
		table.insert(light.shafts, {
			beam = beam,
			core = core,
			top = top,
			bottom = bottom,
			swaySpeed = random:NextNumber(0.70, 0.90),
			swayPhase = index * 2 + random:NextNumber(-0.70, 0.70),
			swayDistance = random:NextNumber(0.63, 0.87),
		})
	end
	carrier.Parent = owner.folder
	return light
end

local function waitingLightTransparency(edgeFade, opacity)
	return NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(edgeFade, 1 - opacity),
		NumberSequenceKeypoint.new(1 - edgeFade, 1 - opacity * 0.72),
		NumberSequenceKeypoint.new(1, 1),
	})
end

local function updateWaitingLight(light, now, strength)
	local softTransparency, coreTransparency
	if strength ~= light.strength then
		light.strength = strength
		softTransparency = waitingLightTransparency(light.edgeFade, light.softOpacity * strength)
		coreTransparency = waitingLightTransparency(light.edgeFade, light.coreOpacity * strength)
	end
	for _, shaft in ipairs(light.shafts) do
		local sway = light.right * (math.sin(now * shaft.swaySpeed + shaft.swayPhase) * shaft.swayDistance)
		shaft.beam.Attachment0.Position = shaft.top + sway
		shaft.beam.Attachment1.Position = shaft.bottom + sway
		if softTransparency then
			shaft.beam.Transparency = softTransparency
			shaft.core.Transparency = coreTransparency
		end
	end
end

function Effects.ClearWaitingLight(owner)
	local light = owner.waitingLight
	if light then
		light.carrier:Destroy()
		owner.waitingLight = nil
	end
end

function Effects.UpdateWaitingLight(owner, now, surface, active)
	local light = owner.waitingLight
	local strength
	if active then
		if not light then
			light = createWaitingLight(owner, now, surface)
			owner.waitingLight = light
		end
		if light.fadeAt then
			light.startedAt = now - waterLightSettings.FadeIn * light.strength
			light.fadeAt = nil
		end
		strength = math.clamp((now - light.startedAt) / waterLightSettings.FadeIn, 0, 1)
	elseif light then
		if not light.fadeAt then
			light.fadeAt, light.fadeFrom = now, light.strength
		end
		strength = light.fadeFrom * math.max(0, 1 - (now - light.fadeAt) / waterLightSettings.FadeOut)
		if strength <= 0 then
			Effects.ClearWaitingLight(owner)
			return
		end
	else
		return
	end
	updateWaitingLight(light, now, strength)
end

return Effects
