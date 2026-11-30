-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local FXSprites = require(ReplicatedStorage.Shared.Modules.VFX.FXSprites)
local t1 = {
    High = 1,
    Medium = 0.6,
    Low = 0.35
}
local t2 = {
    Sprites = FXSprites,
    TEX = {
        Streak = "rbxassetid://10439119562",
        Ring = "rbxassetid://10176632695",
        Starburst = "rbxassetid://6967022163",
        Speck = "rbxassetid://8068783649",
        Soft = "rbxassetid://6490035152",
        Glow = "rbxassetid://5076152048",
        Bloom = "rbxassetid://15878619597",
        Glint = "rbxassetid://122774206578249",
        Bubble = "rbxassetid://77024587778878",
        Lightning = "rbxassetid://16664675233",
        Crack = "rbxassetid://16937229477",
        Fire = "rbxasset://textures/particles/fire_main.dds",
        Snowflake = "rbxassetid://123616693755041",
        Ink = "rbxassetid://124691020584550",
        Corona = "rbxassetid://79173238720998"
    },
    Roll = function(p1, p2) -- Roll | line: 37
        return p1 + math.random() * (p2 - p1)
    end,
    Seq = function(p3) -- Seq | line: 41
        local v1 = table.create(#p3)

        for v2, v3 in ipairs(p3) do
            v1[v2] = NumberSequenceKeypoint.new(v3[1], v3[2], v3[3] or 0)
        end

        return NumberSequence.new(v1)
    end
}

function t2.TierScale() -- line: 49
    -- upvalues: Players (copy), t1 (copy)
    return t1[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1
end

function t2.Amount(p4, p5) -- line: 53
    return (math.max(1, (math.round(p4 * p5))))
end

function t2.With(p6, p7) -- line: 57
    for v6, v7 in pairs(p7) do
        p6[v6] = v7
    end

    return p6
end

function t2.Emitter(p8, p9) -- line: 64
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)

    for v8, v9 in pairs(p9) do
        ParticleEmitter[v8] = v9
    end

    ParticleEmitter.Parent = p8

    return ParticleEmitter
end

function t2.Block(p10, p11) -- line: 79
    local v10 = Instance.new(p11 or "Part")

    v10.Name = p10
    v10.Anchored = true
    v10.CanCollide = false
    v10.CanQuery = false
    v10.CanTouch = false
    v10.CastShadow = false
    v10.Massless = true
    v10.TopSurface = Enum.SurfaceType.Smooth
    v10.BottomSurface = Enum.SurfaceType.Smooth

    return v10
end

function t2.Host(p12, p13, p14, p15, p16) -- line: 93
    -- upvalues: Debris (copy), t2 (copy)
    local v11 = t2.Block(p12)

    v11.Transparency = 1
    v11.Size = p14
    v11.CFrame = p13
    v11.Parent = p16 or workspace

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = v11
    Attachment.WorldCFrame = CFrame.new(p13.Position)

    if p15 then
        Debris:AddItem(v11, p15)
    end

    return v11, Attachment
end

function t2.BoltPath(p17, p18, p19, p20) -- line: 108
    -- upvalues: t2 (copy)
    local Unit = (p18 - p17).Unit
    local v12 = Unit:Cross((Vector3.new(0, 1, 0)))

    if v12.Magnitude < 0.001 then
        v12 = Unit:Cross((Vector3.new(1, 0, 0)))
    end

    local Unit2 = v12.Unit
    local Unit3 = Unit:Cross(Unit2).Unit
    local v13 = table.create(p19 + 1)

    v13[1] = p17

    for i = 1, p19 do
        local v14 = p17:Lerp(p18, i / p19)

        if i < p19 then
            v14 += Unit2 * t2.Roll(-p20, p20) + Unit3 * t2.Roll(-p20, p20)
        end

        v13[i + 1] = v14
    end

    return v13
end

function t2.BoltBeam(p21, p22, p23, p24, p25) -- line: 128
    local Beam = Instance.new("Beam")

    Beam.Attachment0 = p21
    Beam.Attachment1 = p22
    Beam.FaceCamera = true
    Beam.Segments = 1
    Beam.LightEmission = 1
    Beam.LightInfluence = 0
    Beam.Width0 = p23
    Beam.Width1 = p23
    Beam.Color = ColorSequence.new(p24)
    Beam.Parent = p25

    return Beam
end

function t2.BoltParts(p26, p27, p28, p29) -- line: 143
    -- upvalues: t2 (copy)
    local Spine = t2.Block("Spine")

    Spine.Transparency = 1
    Spine.Size = Vector3.new(0.2, 0.2, 0.2)
    Spine.CFrame = CFrame.new(p26[1])
    Spine.Parent = p29

    local Attachment

    for _, v15 in ipairs(p26) do
        local Attachment2 = Instance.new("Attachment")

        Attachment2.Position = v15 - p26[1]
        Attachment2.Parent = Spine

        if Attachment then
            t2.BoltBeam(Attachment, Attachment2, p27 * 1.6, p28, Spine)
        end

        Attachment = Attachment2
    end
end

local function setShown(p30, p31) -- line: 161
    for _, descendant in ipairs(p30:GetDescendants()) do
        if descendant:IsA("Beam") then
            descendant.Enabled = p31
        end
    end
end

function t2.Strike(p32, p33, p34, p35, p36) -- line: 169
    -- upvalues: Debris (copy), TweenService (copy), t2 (copy), setShown (copy)
    if (p33 - p32).Magnitude < 0.05 then
        return nil
    end

    local Model = Instance.new("Model")

    Model.Name = "AbilityBolt"

    local v16 = t2.BoltPath(p32, p33, p34.Segments, p34.Jitter)

    t2.BoltParts(v16, p34.Thickness, p35, Model)

    for _ = 1, p34.Forks or 0 do
        local v18 = math.random(2, (math.max(#v16 - 2, 2)))
        local v19 = v16[v18]
        local v22 = v19 + ((v16[v18 + 1] - v19).Unit + Vector3.new(t2.Roll(-1, 1), t2.Roll(-0.6, 0.2), t2.Roll(-1, 1))).Unit * (p34.ForkLength * t2.Roll(0.6, 1.2))

        t2.BoltParts(t2.BoltPath(v19, v22, 3, p34.Jitter * 0.5), p34.ForkThickness, p35, Model)
    end

    Model.Parent = p36 or workspace
    Debris:AddItem(Model, p34.Life + 0.1)
    task.spawn(function() -- line: 187
        -- upvalues: p34 (copy), Model (copy), TweenService (copy), setShown (copy)
        task.wait(p34.Flicker)
        setShown(Model, false)
        task.wait(p34.Flicker * 0.5)
        setShown(Model, true)
        task.wait((math.max(p34.Life - p34.Fade - p34.Flicker * 1.5, 0)))

        for _, descendant in ipairs(Model:GetDescendants()) do
            if descendant:IsA("Beam") then
                TweenService:Create(descendant, TweenInfo.new(p34.Fade), {
                    Width0 = 0,
                    Width1 = 0
                }):Play()
            end
        end
    end)

    return Model
end

function t2.Lightning(p37, p38) -- line: 202
    -- upvalues: t2 (copy)
    return {
        FlipbookStartRandom = true,
        Texture = t2.TEX.Lightning,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4,
        FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
        Color = ColorSequence.new(p38, p37),
        Rotation = NumberRange.new(0, 360),
        Transparency = t2.Seq({
            { 0, 0 },
            { 0.8, 0 },
            { 1, 1 }
        })
    }
end

function t2.Sheet(p39) -- line: 214
    -- upvalues: FXSprites (copy), t2 (copy)
    return {
        LightEmission = 0.12,
        LightInfluence = 0.7,
        Acceleration = Vector3.new(0, -78, 0),
        Drag = 0.5,
        Texture = FXSprites.WaterSheet,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Color = ColorSequence.new(p39),
        Transparency = t2.Seq({
            { 0, 0.2 },
            { 0.55, 0.4 },
            { 1, 1 }
        })
    }
end

function t2.Drop(p40) -- line: 227
    -- upvalues: FXSprites (copy), t2 (copy)
    return {
        LightEmission = 0.4,
        LightInfluence = 0.6,
        Texture = FXSprites.SoftBall,
        Color = ColorSequence.new(p40),
        Transparency = t2.Seq({
            { 0, 0.1 },
            { 1, 0.6 }
        })
    }
end

function t2.Flat(p41, p42) -- line: 237
    return {
        Texture = p41,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(0, 0),
        Color = p42,
        Speed = NumberRange.new(0.01),
        Rotation = NumberRange.new(0, 360)
    }
end

function t2.Ripple(p43) -- line: 249
    -- upvalues: FXSprites (copy), t2 (copy)
    return t2.With(t2.Flat(FXSprites.Ripple, ColorSequence.new(p43)), {
        LightEmission = 0.3,
        LightInfluence = 0.5
    })
end

function t2.BodyFlash(p44, p45, p46, p47) -- line: 256
    -- upvalues: Debris (copy), TweenService (copy)
    local Highlight = Instance.new("Highlight")

    Highlight.Name = "AbilityFlash"
    Highlight.Adornee = p44.Character
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.FillColor = p45
    Highlight.OutlineColor = p45
    Highlight.FillTransparency = p46
    Highlight.OutlineTransparency = 0.2
    Highlight.Parent = p44.Folder
    TweenService:Create(Highlight, TweenInfo.new(p47, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FillTransparency = 1,
        OutlineTransparency = 1
    }):Play()
    Debris:AddItem(Highlight, p47 + 0.05)
end

function t2.Live(p48, p49) -- line: 273
    table.insert(p48.Live, p49)

    return p49
end

function t2.PlayAt(p50, p51, p52, p53, p54) -- line: 278
    p50.Modules.Sound.PlayAt({
        RollOffMinDistance = 60,
        Name = p51,
        Position = p52,
        Volume = p53,
        PlaybackSpeed = p54
    })
end

function t2.Burst(p55, p56, p57) -- line: 288
    -- upvalues: t2 (copy)
    local v24 = t2.Emitter(p55, p56)

    v24:Emit(p57)

    return v24
end

function t2.Spark(p58, p59) -- line: 294
    -- upvalues: t2 (copy)
    return {
        Texture = t2.TEX.Speck,
        Color = ColorSequence.new(p58, p59 or p58),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-400, 400)
    }
end

function t2.Streak(p60, p61) -- line: 303
    -- upvalues: t2 (copy)
    return {
        Texture = t2.TEX.Streak,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Color = ColorSequence.new(p60, p61 or p60),
        Rotation = NumberRange.new(90)
    }
end

function t2.Under(p62, p63) -- line: 312
    return {
        LightEmission = 0.25,
        LightInfluence = 0.3,
        Texture = p62,
        Color = ColorSequence.new(p63 or Color3.new(1, 1, 1))
    }
end

function t2.Tween(p64, p65, p66, p67, p68) -- line: 321
    -- upvalues: TweenService (copy)
    local tween = TweenService:Create(p64, TweenInfo.new(p65, p67 or Enum.EasingStyle.Quad, p68 or Enum.EasingDirection.Out), p66)

    tween:Play()

    return tween
end

function t2.Chunk(p69, p70, p71, p72, p73, p74) -- line: 327
    -- upvalues: t2 (copy)
    local v25 = t2.Block(p69, p74)

    v25.Material = Enum.Material.SmoothPlastic
    v25.Color = p72
    v25.Size = p70
    v25.CFrame = p71
    v25.Parent = p73

    return v25
end

function t2.Vanish(p75, p76, p77) -- line: 337
    -- upvalues: Debris (copy), t2 (copy)
    task.delay(p77 or 0, function() -- line: 338
        -- upvalues: p75 (copy), p76 (copy), Debris (copy), t2 (copy)
        if p75.Parent then
            t2.Tween(p75, p76, {
                Transparency = 1
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            Debris:AddItem(p75, p76 + 0.05)
        end
    end)
end

function t2.Later(p78, p79, p80) -- line: 346
    task.delay(p78, function() -- line: 347
        -- upvalues: p79 (copy), p80 (copy)
        if p79() then
            p80()
        end
    end)
end

function t2.NearFish(p81, p82, p83) -- line: 354
    local FishSchool = p81.Cinematic.Sub.FishSchool
    local t4 = {}

    for _, v26 in ipairs(FishSchool.Fish or {}) do
        local model = v26.model and v26.model.Parent and v26.model.PrimaryPart

        if model and not v26.caught and not v26.boss and not v26.escaped and not v26.special then
            table.insert(t4, {
                Fish = v26,
                Part = model,
                Distance = (model.Position - p82).Magnitude
            })
        end
    end

    table.sort(t4, function(p84, p85) -- line: 363
        return p84.Distance < p85.Distance
    end)

    for i = #t4, p83 + 1, -1 do
        t4[i] = nil
    end

    return t4
end

return t2
