-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")
local t1 = {
    Lead = 16,
    MinLead = 6
}

local function ns(...) -- line: 26
    local t2 = { ... }
    local t3 = {}

    for i = 1, #t2, 2 do
        table.insert(t3, NumberSequenceKeypoint.new(t2[i], t2[i + 1]))
    end

    return NumberSequence.new(t3)
end

local function emitter(p1, p2) -- line: 35
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Rotation = NumberRange.new(0, 360)

    for v3, v4 in pairs(p2) do
        ParticleEmitter[v3] = v4
    end

    ParticleEmitter.Parent = p1

    return ParticleEmitter
end

local function holder(p3, p4) -- line: 47
    local Part = Instance.new("Part")

    Part.Name = p3
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.CFrame = CFrame.new(p4)
    Part.Parent = workspace

    return Part
end

function t1.Polish(p5) -- line: 62
    return p5.Config.PolishConfig.W10
end

function t1.Handles(p6, p7) -- line: 67
    local v5 = p6:Polish()

    return v5.Enabled and p7 ~= nil and v5.Kinds[p7] ~= nil
end

function t1.CanFire(_, _, p10) -- line: 72
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return true
    end

    local v6 = CurrentCamera:WorldToViewportPoint(p10.Position)
    local ViewportSize = CurrentCamera.ViewportSize

    if v6.Z > 0 and v6.X >= ViewportSize.X * 0.04 and v6.X <= ViewportSize.X * 0.96 and v6.Y >= ViewportSize.Y * 0.04 then
        return v6.Y <= ViewportSize.Y * 0.96
    end

    return false
end

function t1.BeginFrost(_, p12, p13, p14) -- line: 85
    -- upvalues: ns (copy), emitter (copy)
    local Highlight = Instance.new("Highlight")

    Highlight.Name = "MutationRevealFrost"
    Highlight.Adornee = p14
    Highlight.FillColor = p13.Color
    Highlight.OutlineColor = p13.Edge
    Highlight.FillTransparency = 1
    Highlight.OutlineTransparency = 1
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.Parent = p12.Anchor
    p12.Glaze = Highlight

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = p12.Anchor
    table.insert(p12.Emitters, (emitter(Attachment, {
        Texture = "rbxassetid://123616693755041",
        LockedToPart = true,
        Color = ColorSequence.new(p13.Color),
        Size = ns(0, 0, 0.3, p12.Body * p13.FlakeSize, 1, 0),
        Transparency = ns(0, 1, 0.2, 0.25, 1, 1),
        Lifetime = NumberRange.new(0.4, 0.7),
        Speed = NumberRange.new(p12.Body * 0.4, p12.Body * 0.9),
        SpreadAngle = Vector2.new(180, 180),
        RotSpeed = NumberRange.new(-90, 90),
        Rate = p13.Rate
    })))
end

function t1.StepFrost(_, p16, p17, p18) -- line: 112
    p16.Glaze.FillTransparency = 1 - p17.Fill * p18 * p18
    p16.Glaze.OutlineTransparency = 1 - p18
end

function t1.BeginRain(_, p20, p21) -- line: 118
    -- upvalues: ns (copy), emitter (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, p20.Body * p21.Height, 0)
    Attachment.Parent = p20.Anchor
    table.insert(p20.Emitters, (emitter(Attachment, {
        Texture = "rbxassetid://10439119562",
        LockedToPart = true,
        Color = ColorSequence.new(p21.Color),
        Size = NumberSequence.new(p20.Body * p21.StreakSize),
        Transparency = ns(0, 1, 0.15, 0.2, 1, 0.6),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Rotation = NumberRange.new(90),
        Squash = NumberSequence.new(1.6),
        EmissionDirection = Enum.NormalId.Bottom,
        Lifetime = NumberRange.new(p20.Body * p21.Height / p21.Speed),
        Speed = NumberRange.new(p21.Speed),
        SpreadAngle = Vector2.new(4, 4),
        Rate = p21.Rate
    })))
end

function t1.BeginStar(_, p23, p24, p25) -- line: 140
    -- upvalues: ns (copy), emitter (copy)
    p23.From = Vector3.new((if math.random() < 0.5 then -1 else 1) * p23.Body * p24.Side, p23.Body * p24.Height, 0)

    local v12 = p25.Position + p23.From
    local Part = Instance.new("Part")

    Part.Name = "MutationRevealStar"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.CFrame = CFrame.new(v12)
    Part.Parent = workspace
    p23.Star = Part

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part
    table.insert(p23.Emitters, (emitter(Attachment, {
        Texture = "rbxassetid://6490035152",
        Color = ColorSequence.new(Color3.new(1, 1, 1), p24.Color),
        Size = ns(0, p23.Body * p24.HeadSize, 1, 0),
        Transparency = ns(0, 0, 1, 1),
        Lifetime = NumberRange.new(0.25, 0.4),
        Speed = NumberRange.new(0),
        RotSpeed = NumberRange.new(-180, 180),
        Rate = p24.Rate
    })))

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(p23.Body * 0.12, 0, 0)
    Attachment2.Parent = Part

    local Attachment3 = Instance.new("Attachment")

    Attachment3.Position = Vector3.new(-p23.Body * 0.12, 0, 0)
    Attachment3.Parent = Part

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment2
    Trail.Attachment1 = Attachment3
    Trail.Lifetime = p24.Tail
    Trail.FaceCamera = true
    Trail.LightEmission = 1
    Trail.LightInfluence = 0
    Trail.Color = ColorSequence.new(Color3.new(1, 1, 1), p24.Color)
    Trail.Transparency = ns(0, 0.1, 1, 1)
    Trail.WidthScale = ns(0, 1, 1, 0)
    Trail.Parent = Part
end

function t1.StepStar(_, p27, _, p29, p30) -- line: 176
    p27.Star.CFrame = CFrame.new(p30.Position + p27.From * (1 - p29 * p29))
end

function t1.BeginMoon(_, p32, p33) -- line: 181
    -- upvalues: ns (copy), emitter (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, p32.Body * p33.Height, 0)
    Attachment.Parent = p32.Anchor

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Parent = p32.Anchor

    local Beam = Instance.new("Beam")

    Beam.Attachment0 = Attachment
    Beam.Attachment1 = Attachment2
    Beam.FaceCamera = true
    Beam.LightEmission = 1
    Beam.LightInfluence = 0
    Beam.Color = ColorSequence.new(p33.Color)
    Beam.Transparency = NumberSequence.new(1)
    Beam.Width0 = p32.Body * p33.Width
    Beam.Width1 = p32.Body * p33.Width
    Beam.Segments = 1
    Beam.Parent = p32.Anchor
    p32.Ray = Beam
    table.insert(p32.Emitters, (emitter(Attachment2, {
        Texture = "rbxasset://textures/particles/explosion01_implosion_main.dds",
        LockedToPart = true,
        Color = ColorSequence.new(p33.Color),
        LightEmission = p33.MoteGlow,
        Size = ns(0, 0, 0.3, p32.Body * p33.MoteSize, 1, 0),
        Transparency = ns(0, 1, 0.3, 0.4, 1, 1),
        Lifetime = NumberRange.new(0.6, 1),
        Speed = NumberRange.new(p32.Body * 0.6, p32.Body * 1.2),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(25, 25),
        Rate = p33.Rate
    })))
end

function t1.StepMoon(_, p35, p36, p37) -- line: 215
    -- upvalues: ns (copy)
    local v18 = p35.Body * p36.Width * (1 - p36.Narrow * p37)

    p35.Ray.Width0 = v18 * 1.6
    p35.Ray.Width1 = v18
    p35.Ray.Transparency = ns(0, 1, 0.3, 1 - p36.Peak * p37, 1, 1 - p36.Peak * p37)
end

function t1.Fire(p38, p39, p40, p41) -- line: 223
    -- upvalues: RunService (copy)
    local pendingMutation, model = p39.pendingMutation, p39.model
    local v19 = model and model.PrimaryPart
    local v20 = p38:Polish()
    local v21 = pendingMutation and v20.Kinds[pendingMutation]
    local v22, t4

    if not v21 or not v19 or p39.reveal or p39.fighting then
        return
    else
        v22 = v20[v21]
        t4 = {
            Connection = false,
            Kind = v21,
            Mutation = pendingMutation,
            Started = os.clock(),
            Time = v22.Time * p38.Cinematic.Sub.MutationStrike:Pace(v22.Time, p40, p41)
        }

        local v24 = math.max(v19.Size.X, v19.Size.Y, v19.Size.Z)
        local BodyMin, BodyMax = v20.BodyMin, v20.BodyMax

        t4.Body = math.clamp(v24, BodyMin, BodyMax)

        local Position = v19.Position
        local Part = Instance.new("Part")

        Part.Name = "MutationReveal"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(1, 1, 1)
        Part.CFrame = CFrame.new(Position)
        Part.Parent = workspace
        t4.Anchor = Part
        t4.Emitters = {}
        p39.reveal = t4

        if v21 == "Frost" then
            p38:BeginFrost(t4, v22, model)
        elseif v21 == "Rain" then
            p38:BeginRain(t4, v22)
        elseif v21 == "Star" then
            p38:BeginStar(t4, v22, v19)
        else
            p38:BeginMoon(t4, v22)
        end
    end

    local Effects = p38.Cinematic.Sub.Effects

    if Effects and Effects.PlayPitched and v22.StartSound then
        Effects:PlayPitched(v22.StartSound, v22.StartVolume, v22.StartPitch)
    end

    local Heartbeat = RunService.Heartbeat

    t4.Connection = Heartbeat:Connect(function() -- line: 258
        -- upvalues: p38 (copy), p39 (copy), v21 (copy), v22 (ref), t4 (ref)
        local model = p39.model and p39.model.Parent and p39.model.PrimaryPart

        if p39.reveal ~= t4 or not model then
            p38:Cancel(p39, t4)

            return
        end

        t4.Anchor.CFrame = CFrame.new(model.Position)

        local v26 = math.min((os.clock() - t4.Started) / t4.Time, 1)

        if v21 == "Frost" then
            p38:StepFrost(t4, v22, v26)
        elseif v21 == "Star" then
            p38:StepStar(t4, v22, v26, model)
        elseif v21 == "Moon" then
            p38:StepMoon(t4, v22, v26)
        end

        if v26 >= 1 then
            p38:Land(p39, t4)
        end
    end)
end

function t1.Teardown(p42, p43) -- line: 280
    -- upvalues: Debris (copy)
    if p43.Connection then
        p43.Connection:Disconnect()
    end

    for _, v27 in ipairs(p43.Emitters) do
        v27.Enabled = false
    end

    if p43.Glaze then
        p43.Glaze:Destroy()
    end

    if p43.Ray then
        p43.Ray:Destroy()
    end

    Debris:AddItem(p43.Anchor, p42:Polish().Linger)

    if p43.Star then
        Debris:AddItem(p43.Star, p42:Polish().Linger)
    end
end

function t1.Burst(_, p45, p46, p47) -- line: 300
    -- upvalues: ns (copy), emitter (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Parent = p45.Anchor
    p45.Anchor.CFrame = CFrame.new(p47.Position)
    emitter(Attachment, {
        Rate = 0,
        Enabled = false,
        Texture = (p45.Kind == "Rain" or p45.Kind == "Moon") and "rbxasset://textures/particles/explosion01_implosion_main.dds" or "rbxasset://textures/particles/sparkles_main.dds",
        Color = ColorSequence.new(Color3.new(1, 1, 1), p46.Color),
        Size = ns(0, p45.Body * p46.BurstSize, 1, 0),
        Transparency = ns(0, 0.1, 1, 1),
        Lifetime = NumberRange.new(0.35, 0.6),
        Speed = NumberRange.new(p45.Body * p46.BurstSpeed * 0.6, p45.Body * p46.BurstSpeed),
        SpreadAngle = Vector2.new(180, p45.Kind == "Rain" and 25 or 180),
        Acceleration = Vector3.new(0, p46.BurstFall, 0)
    }):Emit(p46.BurstCount)
end

function t1.Land(p48, p49, p50) -- line: 320
    p48:Teardown(p50)
    p49.reveal = nil

    if p49.pendingMutation ~= p50.Mutation then
        return
    end

    p49.pendingMutation = nil

    local v28 = p48:Polish()[p50.Kind]
    local MutationStrike = p48.Cinematic.Sub.MutationStrike

    if not (MutationStrike:Swap(p49, p50.Mutation) and p49.model.PrimaryPart) then
        return
    end

    local PrimaryPart = p49.model.PrimaryPart

    p48:Burst(p50, v28, PrimaryPart)

    local v29 = p48.Config.MutationConfig.Get(p50.Mutation)

    MutationStrike:ShowMutatedText(PrimaryPart, if v29 then v29.PrimaryColor else v28.Color)

    local Effects = p48.Cinematic.Sub.Effects

    if Effects and Effects.PlayPitched then
        Effects:PlayPitched(v28.LandSound, v28.LandVolume, v28.LandPitch)
    end
end

function t1.Cancel(p51, p52, p53) -- line: 344
    p53 = p53 or p52.reveal

    if p53 then
        if p52.reveal == p53 then
            p52.reveal = nil
        end

        p51:Teardown(p53)
    end
end

return t1
