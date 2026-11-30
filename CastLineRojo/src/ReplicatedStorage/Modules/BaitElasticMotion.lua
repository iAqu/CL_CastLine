local Config = require(script.Parent.FishingConfig)
local Settings = Config.BaitElastic
local BaitElasticMotion = {}
local WATER_LIGHT_HEIGHT = 0.75

local function smooth(alpha)
	alpha = math.clamp(alpha, 0, 1)
	return alpha * alpha * (3 - 2 * alpha)
end

-- 与弹性变形独立；按飞行进度采样，不随帧率累积。
function BaitElasticMotion.SampleFlightGrowth(progress)
	return 1 + (Config.BaitFlightScale - 1) * smooth(progress)
end

-- 落水时将均匀放大提交为逻辑尺寸，后续咬饵、收竿和取景共用。
function BaitElasticMotion.CommitFlightGrowth(owner)
	if owner.baitGrowthCommitted then
		return
	end
	local factor = Config.BaitFlightScale
	owner.baitBaseSize = BaitElasticMotion.BaseSize(owner) * factor
	if owner.baitParts then
		for _, original in pairs(owner.baitParts) do
			original.size *= factor
			original.offset = CFrame.new(original.offset.Position * factor) * original.offset.Rotation
		end
	end
	if owner.baitTop then
		owner.baitTopOffset *= factor
	end
	owner.baitGrowthCommitted = true
	-- 新基础尺寸已包含倍率；只保留当前的弹性变形，保持落水帧连续。
	BaitElasticMotion.Apply(owner, owner.bait.CFrame, owner.baitVisualScale / factor)
end

-- 独立的均匀出现缩放，与各阶段的保体积弹性缩放相乘。
function BaitElasticMotion.SampleAppear(elapsed)
	local settings = Config.BaitAppear
	local scale
	if elapsed < settings.PeakTime then
		scale = settings.StartScale + (settings.PeakScale - settings.StartScale) * smooth(elapsed / settings.PeakTime)
	else
		scale = settings.PeakScale
			+ (1 - settings.PeakScale) * smooth((elapsed - settings.PeakTime) / (settings.Duration - settings.PeakTime))
	end
	local fill = settings.FillTransparency + (1 - settings.FillTransparency) * smooth(elapsed / settings.Duration)
	return scale, fill
end

-- 纯时间采样；不积分、不抽随机数，也不读取上一帧变形后的尺寸。
function BaitElasticMotion.Rebound(alpha)
	if alpha <= 0 or alpha >= 1 then
		return 0
	end
	local previous = 0
	for index, finish in ipairs(Settings.LobeEnds) do
		if alpha < finish then
			local progress = (alpha - previous) / (finish - previous)
			return Settings.LobeAmplitudes[index] * math.sin(math.pi * progress) ^ 2
		end
		previous = finish
	end
	return 0
end

-- 从回弹顶点衔接两次余弹；首尾速度为零。
function BaitElasticMotion.Settle(alpha)
	alpha = math.clamp(alpha, 0, 1)
	return (1 - smooth(alpha)) * math.cos(math.pi * 2 * alpha)
end

function BaitElasticMotion.Scale(stretch)
	local y = math.clamp(stretch, Settings.MinStretch, Settings.MaxStretch)
	local side = 1 / math.sqrt(y)
	return Vector3.new(side, y, side)
end

function BaitElasticMotion.BaseSize(owner)
	return owner.baitBaseSize or owner.bait.Size
end

local function fade(elapsed, duration)
	return smooth(elapsed / Settings.BlendTime) * smooth((duration - elapsed) / Settings.BlendTime)
end

-- offset 为原始饵高的倍数；收竿位移由弹簧驱动，提鱼另用共享 Rebound 采样。
function BaitElasticMotion.Sample(phase, elapsed, duration, nibbleSpeed, nibbleAttackTime)
	elapsed = math.max(0, elapsed)
	local offset, stretch = 0, 1
	if phase == "Preparing" or phase == "Waiting" or phase == "Holding" or phase == "Approaching" then
		local wave = math.sin(elapsed * Settings.IdleFrequency) * fade(elapsed, duration or math.huge)
		offset, stretch = Settings.IdleHeight * wave, 1 + Settings.IdleStretch * wave
	elseif phase == "Casting" then
		local wave = 0
		for _, at in ipairs({ 0, Config.FrontShotTime, Config.OrbitShotTime }) do
			wave += BaitElasticMotion.Rebound((elapsed - Config.CastLeadTime - at) / Settings.HeldPulseTime)
		end
		local weight = fade(elapsed, Config.CastLeadTime + Config.ReleaseTime)
		offset, stretch = -Settings.HeldHeight * wave * weight, 1 + Settings.FlightStretch * wave * weight
	elseif phase == "Flying" then
		stretch = 1 + Settings.FlightStretch * math.sin(math.pi * math.clamp(elapsed / duration, 0, 1)) ^ 2
	elseif phase == "Settling" then
		local landing = Config.Landing
		local reboundEnd = landing.SinkTime + landing.ReboundTime
		if elapsed < landing.SinkTime then
			stretch = 1 + (Settings.MinStretch - 1) * smooth(elapsed / landing.SinkTime)
		elseif elapsed < reboundEnd then
			stretch = Settings.MinStretch
				+ (Settings.MaxStretch - Settings.MinStretch)
					* smooth((elapsed - landing.SinkTime) / landing.ReboundTime)
		else
			stretch = 1
				+ (Settings.MaxStretch - 1) * BaitElasticMotion.Settle((elapsed - reboundEnd) / landing.SettleTime)
		end
	elseif phase == "Nibbling" then
		local nibble = Config.Bite.Nibble
		local speed = nibbleSpeed or 1
		local attackTime = nibbleAttackTime or nibble.AttackTime / speed
		-- 前冲按实际用时采样，触碰后的回弹继续使用原来的节奏。
		elapsed = if elapsed < attackTime
			then elapsed / attackTime * nibble.AttackTime
			else nibble.AttackTime + (elapsed - attackTime) * speed
		local retreatAt = nibble.AttackTime + nibble.ContactTime
		local release = smooth((elapsed - retreatAt) / nibble.ReboundTime)
		local pressure = smooth(elapsed / nibble.AttackTime) * (1 - release)
		local bounceAt = retreatAt + nibble.ReboundTime
		local wave = BaitElasticMotion.Rebound((elapsed - bounceAt) / (Config.Bite.NibbleTime - bounceAt))
		offset = Settings.NibbleBounceHeight * wave
		stretch = 1 + (Settings.MinStretch - 1) * pressure + (Settings.MaxStretch - 1) * wave
	elseif phase == "Bite" then
		local sinkTime = Config.Bite.BiteSinkTime
		local recovery = math.clamp((duration or Config.Bite.HookWindow) - sinkTime, 0.001, Settings.BiteRecoverTime)
		local alpha = (elapsed - sinkTime) / recovery
		local pressure = smooth(elapsed / sinkTime) * (1 - smooth(alpha))
		local wave = BaitElasticMotion.Rebound(alpha)
		offset = -Settings.BiteOvershoot * pressure + Settings.BiteBounceHeight * wave
		stretch = 1 + (Settings.MinStretch - 1) * pressure + (Settings.MaxStretch - 1) * wave
	elseif phase == "Struggling" then
		local wave = BaitElasticMotion.Rebound((elapsed % Settings.StrugglePulseTime) / Settings.StrugglePulseTime)
		wave *= fade(elapsed, duration or Config.Bite.StruggleTime)
		offset, stretch = Settings.StruggleHeight * wave, 1 + Settings.StruggleStretch * wave
	elseif phase == "Escaped" then
		local recover = smooth(elapsed / Settings.BlendTime)
		local wave =
			BaitElasticMotion.Rebound((elapsed - Settings.BlendTime) / (Config.Bite.EscapeTime - Settings.BlendTime))
		offset = -Config.Bite.BiteDepthFraction * (1 - recover) + Settings.NibbleBounceHeight * wave
		stretch = 1 + (Settings.MaxStretch - 1) * wave
	elseif phase == "Reeling" then
		local reel = Config.Reel
		local riseEnd = reel.SinkTime + Settings.ReelRiseTime
		if elapsed < reel.SinkTime then
			stretch = 1 + (Settings.MinStretch - 1) * smooth(elapsed / reel.SinkTime)
		elseif elapsed < riseEnd then
			stretch = Settings.MinStretch
				+ (1 - Settings.MinStretch) * smooth((elapsed - reel.SinkTime) / Settings.ReelRiseTime)
				+ Settings.FlightStretch * math.sin(math.pi * (elapsed - reel.SinkTime) / Settings.ReelRiseTime) ^ 2
		else
			stretch = 1
				+ (Settings.MaxStretch - 1)
					* BaitElasticMotion.Rebound((elapsed - riseEnd) / Settings.ReelBounceTime)
		end
	end
	return offset, BaitElasticMotion.Scale(stretch)
end

function BaitElasticMotion.CloneVisual(owner, template)
	local visual = template:Clone()
	local bait = if visual:IsA("Model")
		then assert(visual.PrimaryPart, "Bait model is missing its PrimaryPart")
		else visual
	owner.bait = bait
	owner.baitBaseSize, owner.baitVisualScale = bait.Size, Vector3.one
	owner.baitAppearance = { [bait] = bait.Transparency }
	if visual:IsA("Model") then
		owner.baitParts = {}
		local top = bait:FindFirstChild("Top")
		if top and top:IsA("Attachment") then
			owner.baitTop, owner.baitTopOffset = top, top.Position
		end
	end
	for _, descendant in ipairs(visual:GetDescendants()) do
		if
			descendant:IsA("BaseScript")
			or descendant:IsA("JointInstance")
			or descendant:IsA("Constraint")
			or descendant:IsA("WeldConstraint")
		then
			descendant:Destroy()
		elseif descendant:IsA("BasePart") or descendant:IsA("Decal") or descendant:IsA("Texture") then
			owner.baitAppearance[descendant] = descendant.Transparency
			if owner.baitParts and descendant:IsA("BasePart") and descendant ~= bait then
				owner.baitParts[descendant] = {
					size = descendant.Size,
					offset = bait.CFrame:ToObjectSpace(descendant.CFrame),
				}
				descendant.Anchored, descendant.CanCollide, descendant.CanTouch, descendant.CanQuery =
					true, false, false, false
			end
		end
	end
	visual.Name = "FishBait"
	bait.Anchored, bait.CanCollide, bait.CanTouch, bait.CanQuery = true, false, false, false

	-- 将光源放在饵身上方，让光线照到鱼饵的外表面。
	local lightOrigin = Instance.new("Attachment")
	lightOrigin.Name = "BaitWaterLightOrigin"
	lightOrigin.Position = Vector3.yAxis * (bait.Size.Y * WATER_LIGHT_HEIGHT)
	lightOrigin.Parent = bait

	local light = Instance.new("PointLight")
	light.Name = "BaitWaterLight"
	light.Color = Color3.fromRGB(195, 235, 255)
	light.Brightness = 6
	light.Range = 12
	light.Shadows = false
	light.Enabled = false
	light.Parent = lightOrigin
	owner.baitLight, owner.baitLightOrigin = light, lightOrigin

	return visual
end

-- 所有正式呈现共用此入口；相同帧重复呈现也不会累乘尺寸。
function BaitElasticMotion.Apply(owner, frame, scale)
	owner.baitBaseSize = BaitElasticMotion.BaseSize(owner)
	owner.baitVisualScale = scale
	owner.bait.Size = owner.baitBaseSize * scale
	owner.bait.CFrame = frame
	if owner.baitLightOrigin then
		owner.baitLightOrigin.Position = Vector3.yAxis * (owner.bait.Size.Y * WATER_LIGHT_HEIGHT)
	end
	if owner.baitParts then
		for part, original in pairs(owner.baitParts) do
			part.Size = original.size * scale
			part.CFrame = frame * CFrame.new(original.offset.Position * scale) * original.offset.Rotation
		end
	end
	if owner.baitTop then
		owner.baitTop.Position = owner.baitTopOffset * scale
	end
	if owner.trailA then
		owner.trailA.Position = Vector3.yAxis * owner.bait.Size.Y * 0.25
		owner.trailB.Position = -owner.trailA.Position
	end
end

return BaitElasticMotion
