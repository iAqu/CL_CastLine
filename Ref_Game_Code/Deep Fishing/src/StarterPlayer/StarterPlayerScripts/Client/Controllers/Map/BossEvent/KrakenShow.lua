-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local SeaLife = require(script.Parent.Parent:WaitForChild("SeaLife"))
local lerp = math.lerp
local Sequence = require(game:GetService("ReplicatedStorage").Shared.Modules.VFX.Procedural).Sequence
local t1 = {}

Color3.new(1, 1, 1)

local v1 = Color3.fromRGB(236, 250, 255)
local v2 = Color3.fromRGB(214, 244, 255)
local v3 = Color3.fromRGB(18, 10, 44)
local t2 = {
    From = 290,
    To = 340,
    Until = 375,
    Gone = 395,
    Lift = 24,
    Scale = 0.92,
    Brightness = 0.8,
    Facing = { 0.05, 0.35 }
}
local t3 = {
    High = 1,
    Medium = 0.6,
    Low = 0.35
}
local t4 = {
    Depth = 340,
    Omen = 2.6,
    OmenTo = -305,
    Dome = 4.4,
    DomeTo = -165,
    Dip = 5,
    DipTo = -182,
    Erupt = 6.3,
    Overshoot = 34,
    Done = 9.2,
    SpringHz = 0.55,
    SpringDamp = 1.7,
    RoarAt = 5.2,
    LeanDome = 3,
    LeanApex = -7,
    TrailDeg = -9,
    FlareDeg = 5,
    WhipTime = 0.8,
    WhipSpread = 0.35,
    Writhe = 1.4,
    GlowFrom = 1,
    GlowIn = 1.6,
    DipGlow = 1.7,
    ApexGlow = 1.9,
    PourFrom = 2.9,
    EruptAt = 5.08,
    EruptKind = "Erupt",
    TipsUntil = 6.9,
    Maelstrom = 1,
    Swells = { 0.4, 1.3, 2.2, 3.3, 4.45, 4.6 },
    Rumbles = {
        { 2.65, 0.62, 1.1 },
        { 4.4, 0.5, 1.3 }
    }
}
local t5 = {
    Grand = t4,
    Return = {
        Depth = 340,
        Omen = 0.9,
        OmenTo = -300,
        Dome = 2.3,
        DomeTo = -175,
        Dip = 2.7,
        DipTo = -188,
        Erupt = 3.7,
        Overshoot = 22,
        Done = 6,
        SpringHz = 0.6,
        SpringDamp = 1.9,
        LeanDome = 2,
        LeanApex = -4,
        TrailDeg = -8,
        FlareDeg = 4,
        WhipTime = 0.7,
        WhipSpread = 0.25,
        Writhe = 0.9,
        GlowFrom = 0.2,
        GlowIn = 1.2,
        DipGlow = 1.4,
        ApexGlow = 1.3,
        PourFrom = 1.3,
        EruptAt = 2.76,
        EruptKind = "Surge",
        TipsUntil = 4.3,
        Maelstrom = 0,
        Swells = { 0.4, 2.4 },
        Rumbles = { { 2.4, 0.6, 0.9 } }
    }
}
local v4 = t4

local function pick(p1) -- line: 131
    -- upvalues: t4 (copy), t5 (copy), v4 (ref)
    v4 = t5[p1.Grand] or t4
end

function t1.RiseEnd(p2) -- line: 137
    -- upvalues: t4 (copy), t5 (copy)
    return (t5[p2.Grand] or t4).Erupt
end

local t6 = {
    Rings = 2.4,
    Inflow = 34,
    Shade = 1.3,
    Hosts = 7,
    Inward = 38,
    Spin = 0.32,
    Rate = 2.2,
    Radius = { 120, 190 },
    SpurtGap = { 0.14, 0.32 },
    SpurtRadius = { 30, 170 },
    SpurtDrops = { 22, 38 },
    SpurtPuffs = { 4, 8 }
}
local _ = {
    Rate = 150,
    Height = 110,
    Width = 150
}
local t7 = {
    From = 0.5,
    Spread = 2,
    Gravity = 62,
    Wag = 0.3,
    WagHz = 3,
    Count = { 5, 7 },
    Radius = { 70, 160 },
    Length = { 9, 15 },
    Out = { 40, 65 },
    Up = { 38, 52 }
}
local t8 = {
    MaxDeg = 20,
    Rate = 0.7,
    DriftDeg = 5,
    DriftHz = 0.045,
    GlanceGap = { 10, 22 },
    GlanceFor = { 1.8, 3.2 },
    GlanceDeg = { 12, 22 }
}
local t9 = {
    Close = 0.07,
    Shut = 0.06,
    Open = 0.16,
    Double = 0.25,
    DoubleAt = 0.34,
    Floor = 0.06,
    Gap = { 3.2, 7.5 }
}

t1.Weights = {
    Roar = 0.25,
    Slap = 0.3,
    Sweep = 0.25,
    Submerge = 0.2
}

local _ = {
    Lower = 1.1,
    Sweep = 1.9,
    Raise = 1.5,
    Skim = 1,
    SwingDeg = 17,
    SprayRate = 110,
    StreakRate = 34,
    Wet = 12,
    FromSegment = 4
}
local _ = {
    Down = 2.4,
    Hold = 2.6,
    Up = 0.95,
    Settle = 2,
    Depth = -97,
    Over = 18,
    Lean = 4,
    Rear = -4,
    Fold = -5,
    Flare = 4,
    Glare = 1.55
}
local _ = {
    ReachDeg = 6,
    FoldDeg = -4,
    Writhe = 0.6,
    GulpDelay = 0.3,
    GulpBubbles = 170,
    GulpColumn = 26
}

local function ease(p3, p4, p5) -- line: 239
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p3, 0, 1), p4 or Enum.EasingStyle.Sine, p5 or Enum.EasingDirection.InOut)
end

local function approach(p6, p7, p8, p9) -- line: 243
    return p6 + (p7 - p6) * (1 - math.exp(-p8 * p9))
end

local function ghostPart(p10, p11, p12, p13) -- line: 247
    local Part = Instance.new("Part")

    Part.Name = p10
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = p11
    Part.CFrame = p12
    Part.Parent = p13

    return Part
end

local function emitter(p14, p15) -- line: 262
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true

    for v7, v8 in pairs(p15) do
        ParticleEmitter[v7] = v8
    end

    ParticleEmitter.Parent = p14

    return ParticleEmitter
end

local function bump(p16) -- line: 276
    local v10 = math.sin(math.clamp(p16, 0, 1) * 3.141592653589793)

    return v10 * v10
end

local function spring(p17, p18, p19, p20) -- line: 283
    -- upvalues: TweenService (copy)
    local v11 = 6.283185307179586 * p19
    local v18 = math.exp(-p20 * p17) * (math.cos(v11 * p17) + p20 / v11 * math.sin(v11 * p17))
    local v20 = math.min(0.9, p18 * 0.4)

    return v18 * (1 - TweenService:GetValue(math.clamp((p17 - (p18 - v20)) / v20, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut))
end

local function wrap(p21) -- line: 290
    return (p21 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end

local function tierScale() -- line: 294
    -- upvalues: Players (copy), t3 (copy)
    return t3[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1
end

local function count(p22, p23) -- line: 299
    return (math.max(1, (math.floor(p23 * (p22.Tier or 1) + 0.5))))
end

local function setRate(p24, p25, p26) -- line: 303
    local v24 = p24.Rates[p25] or 0
    local v25 = p26 * (p24.Tier or 1)

    if v25 < 0.05 then
        v25 = 0
    end

    if v25 == 0 and v24 ~= 0 or math.abs(v24 - v25) > 0.05 then
        p24.Rates[p25] = v25
        p25.Rate = v25
    end
end

function t1.Build(_, p28) -- line: 316
    -- upvalues: Players (copy), Sequence (copy), v1 (copy), v2 (copy), v3 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), v4 (ref), t6 (copy), t7 (copy), t8 (copy), t9 (copy)
    local Rig = p28.Rig
    local Folder = p28.FX.Folder
    local WaterY = p28.WaterY
    local v29 = Vector3.new(Rig.Center.X, WaterY, Rig.Center.Z)
    local v30 = Random.new()
    local v31 = Vector3.new(0, 0, 0)
    local n1 = 0

    for _, v32 in ipairs(Rig.Glow) do
        if v32.Eye then
            v31 += v32.Part.Position
            n1 += 1
        end
    end

    local v33 = if n1 > 0 then (v31 / n1 - v29) * Vector3.new(1, 0, 1) else Vector3.new(0, 0, 1)

    if v33.Magnitude < 0.001 then
        v33 = Vector3.new(0, 0, 1)
    end

    for v34, v35 in ipairs(Rig.Parts) do
        if v35.Material == Enum.Material.Neon and string.sub(v35.Name, 1, 3) == "Eye" then
            Rig.Rest[v34] += Rig.Root:VectorToObjectSpace(v33.Unit * 2.4)
        end
    end

    local t10 = {}

    for _, v36 in ipairs(Rig.Parts) do
        if v36.Material == Enum.Material.Neon then
            local v37 = string.sub(v36.Name, 1, 3) ~= "Eye"
            local BillboardGui = Instance.new("BillboardGui")

            BillboardGui.Name = "FarGlow"
            BillboardGui.Enabled = false
            BillboardGui.LightInfluence = 0
            BillboardGui.Brightness = t2.Brightness
            BillboardGui.StudsOffset = Vector3.new(0, 0, t2.Lift)
            BillboardGui.Adornee = v36
            BillboardGui.Parent = Folder

            local Frame = Instance.new("Frame")

            Frame.BorderSizePixel = 0
            Frame.AnchorPoint = Vector2.new(0.5, 0.5)
            Frame.Position = UDim2.fromScale(0.5, 0.5)

            if v37 then
                Frame.Size = UDim2.fromScale(0.7, 0.7)
            else
                Frame.Size = UDim2.fromScale(1, 1)
            end

            Frame.Rotation = v37 and 45 or 0
            Frame.BackgroundTransparency = 1
            Frame.Parent = BillboardGui
            table.insert(t10, {
                Part = v36,
                Gui = BillboardGui,
                Card = Frame,
                Gem = v37
            })
        end
    end

    local Root = Rig.Root

    for _, v38 in ipairs(Rig.Parts) do
        if v38.Name == "Body" then
            Root = v38
            break
        end
    end

    local t12 = {
        Spin = 0,
        Random = v30,
        Rates = {},
        Tier = t3[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1,
        FarGlow = t10,
        Head = Root,
        Want = {
            Rings = 0,
            Inflow = 0,
            Shade = 0
        },
        Have = {
            Rings = 0,
            Inflow = 0,
            Shade = 0
        },
        RestYaw = math.atan2(v33.X, v33.Z),
        Drift = v30:NextNumber(0, 6.283185307179586),
        NextBlink = v30:NextNumber(t9.Gap[1], t9.Gap[2]),
        NextGlance = v30:NextNumber(t8.GlanceGap[1], t8.GlanceGap[2]),
        Inflow = {}
    }

    p28.Kraken = t12

    local v39 = CFrame.new(v29 + Vector3.new(0, 0.6, 0))
    local Part = Instance.new("Part")

    Part.Name = "Maelstrom"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(6, 1, 6)
    Part.CFrame = v39
    Part.Parent = Folder
    t12.Center = Part

    local Center = t12.Center
    local t13 = {
        Texture = "rbxassetid://10176632695",
        Color = ColorSequence.new(v1:Lerp(Color3.fromRGB(190, 210, 255), 0.25)),
        EmissionDirection = Enum.NormalId.Top,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Speed = NumberRange.new(0.25),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(60, 140),
        Lifetime = NumberRange.new(2.6, 3.4),
        Size = Sequence({
            { 0, 380, 30 },
            { 0.65, 150, 15 },
            { 1, 40 }
        }),
        Transparency = Sequence({
            { 0, 1 },
            { 0.25, 0.5 },
            { 0.8, 0.68 },
            { 1, 1 }
        })
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true

    for v40, v41 in pairs(t13) do
        ParticleEmitter[v40] = v41
    end

    ParticleEmitter.Parent = Center
    t12.Rings = ParticleEmitter

    local Center2 = t12.Center
    local t14 = {
        Texture = "rbxassetid://115477331088510",
        LightEmission = 0,
        Color = ColorSequence.new(v3),
        EmissionDirection = Enum.NormalId.Top,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Speed = NumberRange.new(0.01),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-8, 8),
        Lifetime = NumberRange.new(2.2, 2.8),
        Size = Sequence({
            { 0, 240, 20 },
            { 0.5, 300, 20 },
            { 1, 330 }
        }),
        Transparency = Sequence({
            { 0, 1 },
            { 0.3, 0.55 },
            { 0.7, 0.62 },
            { 1, 1 }
        })
    }
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Rate = 0
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.LockedToPart = true

    for v42, v43 in pairs(t14) do
        ParticleEmitter2[v42] = v43
    end

    ParticleEmitter2.Parent = Center2
    t12.Shade = ParticleEmitter2

    local v44 = v30:NextNumber(0, 6.283185307179586)

    for i = 1, t6.Hosts do
        local v45 = v44 + 6.283185307179586 * (i - 1) / t6.Hosts + v30:NextNumber(-0.25, 0.25)
        local v46 = v30:NextNumber(t6.Radius[1], t6.Radius[2])
        local v47 = CFrame.new(v29)
        local Part = Instance.new("Part")

        Part.Name = "Inflow"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(14, 1, 14)
        Part.CFrame = v47
        Part.Parent = Folder

        local t15 = {
            LockedToPart = false,
            Texture = "rbxassetid://10439119562",
            Drag = 0.25,
            Color = ColorSequence.new(v1),
            EmissionDirection = Enum.NormalId.Front,
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Speed = NumberRange.new(v30:NextNumber(42, 52), v30:NextNumber(62, 78)),
            SpreadAngle = Vector2.new(8, 2),
            Lifetime = NumberRange.new(1.5, 2.3),
            Size = Sequence({
                { 0, 0 },
                {
                    0.2,
                    v30:NextNumber(11, 16)
                },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 1 },
                { 0.15, 0.4 },
                { 0.75, 0.6 },
                { 1, 1 }
            })
        }
        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Rate = 0
        ParticleEmitter.LightEmission = 1
        ParticleEmitter.LightInfluence = 0
        ParticleEmitter.LockedToPart = true

        for v48, v49 in pairs(t15) do
            ParticleEmitter[v48] = v49
        end

        ParticleEmitter.Parent = Part
        table.insert(t12.Inflow, {
            Host = Part,
            Particles = ParticleEmitter,
            Angle = v45,
            Radius = v46,
            Share = v30:NextNumber(0.7, 1.3)
        })
        ParticleEmitter.Rate = 0
    end

    local v50 = CFrame.new(v29)
    local Part2 = Instance.new("Part")

    Part2.Name = "Spurt"
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Transparency = 1
    Part2.Size = Vector3.new(8, 1, 8)
    Part2.CFrame = v50
    Part2.Parent = Folder
    t12.SpurtPart = Part2

    local SpurtPart = t12.SpurtPart
    local t17 = {
        LockedToPart = false,
        Texture = "rbxassetid://16865903588",
        Acceleration = Vector3.new(0, -100, 0),
        Drag = 0.3,
        Color = ColorSequence.new(v2),
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(55, 115),
        SpreadAngle = Vector2.new(14, 14),
        Lifetime = NumberRange.new(1.1, 1.9),
        Size = Sequence({
            { 0, 4.6 },
            { 1, 2.4 }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 0.8, 0.3 },
            { 1, 1 }
        })
    }
    local ParticleEmitter3 = Instance.new("ParticleEmitter")

    ParticleEmitter3.Rate = 0
    ParticleEmitter3.LightEmission = 1
    ParticleEmitter3.LightInfluence = 0
    ParticleEmitter3.LockedToPart = true

    for v51, v52 in pairs(t17) do
        ParticleEmitter3[v51] = v52
    end

    ParticleEmitter3.Parent = SpurtPart
    t12.SpurtDrops = ParticleEmitter3

    local SpurtPart2 = t12.SpurtPart
    local t18 = {
        LockedToPart = false,
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        Acceleration = Vector3.new(0, -55, 0),
        Drag = 0.8,
        Color = ColorSequence.new(v2),
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(45, 90),
        SpreadAngle = Vector2.new(9, 9),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-25, 25),
        Lifetime = NumberRange.new(1.2, 1.9),
        Size = Sequence({
            { 0, 12 },
            { 0.4, 26 },
            { 1, 38 }
        }),
        Transparency = Sequence({
            { 0, 0.35 },
            { 0.6, 0.65 },
            { 1, 1 }
        })
    }
    local ParticleEmitter4 = Instance.new("ParticleEmitter")

    ParticleEmitter4.Rate = 0
    ParticleEmitter4.LightEmission = 1
    ParticleEmitter4.LightInfluence = 0
    ParticleEmitter4.LockedToPart = true

    for v53, v54 in pairs(t18) do
        ParticleEmitter4[v53] = v54
    end

    ParticleEmitter4.Parent = SpurtPart2
    t12.SpurtColumn = ParticleEmitter4
    t12.NextSpurt = 0

    local v55 = CFrame.new(v29 + Vector3.new(0, 55, 0))
    local Part3 = Instance.new("Part")

    Part3.Name = "Pour"
    Part3.Anchored = true
    Part3.CanCollide = false
    Part3.CanQuery = false
    Part3.CanTouch = false
    Part3.CastShadow = false
    Part3.Transparency = 1
    Part3.Size = Vector3.new(150, 110, 150)
    Part3.CFrame = v55
    Part3.Parent = Folder
    t12.PourPart = Part3

    local PourPart = t12.PourPart
    local t19 = {
        LockedToPart = false,
        Texture = "rbxassetid://10439119562",
        Acceleration = Vector3.new(0, -150, 0),
        Color = ColorSequence.new(v1),
        EmissionDirection = Enum.NormalId.Bottom,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Speed = NumberRange.new(4, 14),
        SpreadAngle = Vector2.new(6, 6),
        Lifetime = NumberRange.new(0.6, 1),
        Size = Sequence({
            { 0, 6 },
            { 0.5, 11 },
            { 1, 7 }
        }),
        Transparency = Sequence({
            { 0, 0.25 },
            { 0.7, 0.4 },
            { 1, 1 }
        })
    }
    local ParticleEmitter5 = Instance.new("ParticleEmitter")

    ParticleEmitter5.Rate = 0
    ParticleEmitter5.LightEmission = 1
    ParticleEmitter5.LightInfluence = 0
    ParticleEmitter5.LockedToPart = true

    for v56, v57 in pairs(t19) do
        ParticleEmitter5[v56] = v57
    end

    ParticleEmitter5.Parent = PourPart
    t12.Pour = ParticleEmitter5

    local v58 = CFrame.new(v29)
    local Part4 = Instance.new("Part")

    Part4.Name = "Sweep"
    Part4.Anchored = true
    Part4.CanCollide = false
    Part4.CanQuery = false
    Part4.CanTouch = false
    Part4.CastShadow = false
    Part4.Transparency = 1
    Part4.Size = Vector3.new(10, 1, 10)
    Part4.CFrame = v58
    Part4.Parent = Folder
    t12.SweepPart = Part4

    local SweepPart = t12.SweepPart
    local t20 = {
        LockedToPart = false,
        Texture = "rbxassetid://16865903588",
        Acceleration = Vector3.new(0, -95, 0),
        Drag = 0.35,
        Color = ColorSequence.new(v2),
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(40, 85),
        SpreadAngle = Vector2.new(28, 28),
        Lifetime = NumberRange.new(1, 1.6),
        Size = Sequence({
            { 0, 3.2 },
            { 1, 1.6 }
        }),
        Transparency = Sequence({
            { 0, 0.12 },
            { 0.8, 0.35 },
            { 1, 1 }
        })
    }
    local ParticleEmitter6 = Instance.new("ParticleEmitter")

    ParticleEmitter6.Rate = 0
    ParticleEmitter6.LightEmission = 1
    ParticleEmitter6.LightInfluence = 0
    ParticleEmitter6.LockedToPart = true

    for v59, v60 in pairs(t20) do
        ParticleEmitter6[v59] = v60
    end

    ParticleEmitter6.Parent = SweepPart
    t12.SweepSpray = ParticleEmitter6

    local SweepPart2 = t12.SweepPart
    local t21 = {
        LockedToPart = false,
        Texture = "rbxassetid://10439119562",
        Acceleration = Vector3.new(0, -60, 0),
        Drag = 1.4,
        Color = ColorSequence.new(v1),
        EmissionDirection = Enum.NormalId.Top,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Speed = NumberRange.new(70, 120),
        SpreadAngle = Vector2.new(22, 22),
        Lifetime = NumberRange.new(0.5, 0.8),
        Size = Sequence({
            { 0, 12 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.25 },
            { 1, 1 }
        })
    }
    local ParticleEmitter7 = Instance.new("ParticleEmitter")

    ParticleEmitter7.Rate = 0
    ParticleEmitter7.LightEmission = 1
    ParticleEmitter7.LightInfluence = 0
    ParticleEmitter7.LockedToPart = true

    for v61, v62 in pairs(t21) do
        ParticleEmitter7[v61] = v62
    end

    ParticleEmitter7.Parent = SweepPart2
    t12.SweepStreaks = ParticleEmitter7

    local v63 = CFrame.new(v29)
    local Part5 = Instance.new("Part")

    Part5.Name = "Tip"
    Part5.Anchored = true
    Part5.CanCollide = false
    Part5.CanQuery = false
    Part5.CanTouch = false
    Part5.CastShadow = false
    Part5.Transparency = 1
    Part5.Size = Vector3.new(6, 1, 6)
    Part5.CFrame = v63
    Part5.Parent = Folder
    t12.TipPart = Part5

    local TipPart = t12.TipPart
    local t22 = {
        LockedToPart = false,
        Texture = "rbxassetid://16865903588",
        Acceleration = Vector3.new(0, -100, 0),
        Drag = 0.3,
        Color = ColorSequence.new(v2),
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(55, 105),
        SpreadAngle = Vector2.new(24, 24),
        Lifetime = NumberRange.new(1, 1.7),
        Size = Sequence({
            { 0, 3.6 },
            { 1, 1.8 }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 0.8, 0.3 },
            { 1, 1 }
        })
    }
    local ParticleEmitter8 = Instance.new("ParticleEmitter")

    ParticleEmitter8.Rate = 0
    ParticleEmitter8.LightEmission = 1
    ParticleEmitter8.LightInfluence = 0
    ParticleEmitter8.LockedToPart = true

    for v64, v65 in pairs(t22) do
        ParticleEmitter8[v64] = v65
    end

    ParticleEmitter8.Parent = TipPart
    t12.TipSpray = ParticleEmitter8

    local TipPart2 = t12.TipPart
    local t23 = {
        LockedToPart = false,
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        Acceleration = Vector3.new(0, -60, 0),
        Drag = 0.7,
        Color = ColorSequence.new(v2),
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(45, 80),
        SpreadAngle = Vector2.new(14, 14),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-25, 25),
        Lifetime = NumberRange.new(1.1, 1.6),
        Size = Sequence({
            { 0, 8 },
            { 0.4, 18 },
            { 1, 26 }
        }),
        Transparency = Sequence({
            { 0, 0.35 },
            { 0.6, 0.65 },
            { 1, 1 }
        })
    }
    local ParticleEmitter9 = Instance.new("ParticleEmitter")

    ParticleEmitter9.Rate = 0
    ParticleEmitter9.LightEmission = 1
    ParticleEmitter9.LightInfluence = 0
    ParticleEmitter9.LockedToPart = true

    for v66, v67 in pairs(t23) do
        ParticleEmitter9[v66] = v67
    end

    ParticleEmitter9.Parent = TipPart2
    t12.TipColumn = ParticleEmitter9

    local v68 = CFrame.new(v29 + Vector3.new(0, 0.5, 0))
    local Part6 = Instance.new("Part")

    Part6.Name = "Gulp"
    Part6.Anchored = true
    Part6.CanCollide = false
    Part6.CanQuery = false
    Part6.CanTouch = false
    Part6.CastShadow = false
    Part6.Transparency = 1
    Part6.Size = Vector3.new(40, 1, 40)
    Part6.CFrame = v68
    Part6.Parent = Folder
    t12.GulpPart = Part6

    local GulpPart = t12.GulpPart
    local t24 = {
        LockedToPart = false,
        Texture = "rbxassetid://77024587778878",
        Acceleration = Vector3.new(0, 6, 0),
        Drag = 0.6,
        Color = ColorSequence.new(v2),
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(10, 34),
        SpreadAngle = Vector2.new(30, 30),
        Lifetime = NumberRange.new(1, 2),
        Size = Sequence({
            { 0, 3 },
            { 0.4, 8, 2 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.3 },
            { 0.7, 0.5 },
            { 1, 1 }
        })
    }
    local ParticleEmitter10 = Instance.new("ParticleEmitter")

    ParticleEmitter10.Rate = 0
    ParticleEmitter10.LightEmission = 1
    ParticleEmitter10.LightInfluence = 0
    ParticleEmitter10.LockedToPart = true

    for v69, v70 in pairs(t24) do
        ParticleEmitter10[v69] = v70
    end

    ParticleEmitter10.Parent = GulpPart
    t12.GulpBubbles = ParticleEmitter10

    local GulpPart2 = t12.GulpPart
    local t25 = {
        LockedToPart = false,
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        Acceleration = Vector3.new(0, -70, 0),
        Drag = 0.6,
        Color = ColorSequence.new(v2),
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(60, 110),
        SpreadAngle = Vector2.new(10, 10),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-30, 30),
        Lifetime = NumberRange.new(1.4, 2),
        Size = Sequence({
            { 0, 14 },
            { 0.4, 30 },
            { 1, 44 }
        }),
        Transparency = Sequence({
            { 0, 0.3 },
            { 0.6, 0.6 },
            { 1, 1 }
        })
    }
    local ParticleEmitter11 = Instance.new("ParticleEmitter")

    ParticleEmitter11.Rate = 0
    ParticleEmitter11.LightEmission = 1
    ParticleEmitter11.LightInfluence = 0
    ParticleEmitter11.LockedToPart = true

    for v71, v72 in pairs(t25) do
        ParticleEmitter11[v71] = v72
    end

    ParticleEmitter11.Parent = GulpPart2
    t12.GulpColumn = ParticleEmitter11

    local GulpPart3 = t12.GulpPart
    local t26 = {
        Texture = "rbxassetid://10176632695",
        Color = ColorSequence.new(v1),
        EmissionDirection = Enum.NormalId.Top,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Speed = NumberRange.new(0.25),
        Lifetime = NumberRange.new(1.6),
        Size = Sequence({
            { 0, 30 },
            { 1, 300, 30 }
        }),
        Transparency = Sequence({
            { 0, 0.3 },
            { 0.6, 0.6 },
            { 1, 1 }
        })
    }
    local ParticleEmitter12 = Instance.new("ParticleEmitter")

    ParticleEmitter12.Rate = 0
    ParticleEmitter12.LightEmission = 1
    ParticleEmitter12.LightInfluence = 0
    ParticleEmitter12.LockedToPart = true

    for v73, v74 in pairs(t26) do
        ParticleEmitter12[v73] = v74
    end

    ParticleEmitter12.Parent = GulpPart3
    t12.GulpRing = ParticleEmitter12

    if p28.Grand then
        v4 = t5[p28.Grand] or t4
        p28.ArmWhip = {}
        t12.Delay = {}
        t12.TipWet = {}

        for _, v75 in ipairs(Rig.Arms) do
            t12.Delay[v75.Arm] = v30:NextNumber(0, v4.WhipSpread)
            p28.ArmWhip[v75.Arm] = v4.TrailDeg * (v75.LiftSign or 1)
            t12.TipWet[v75.Arm] = true
        end

        if p28.Grand == "Grand" and Players.LocalPlayer:GetAttribute("EventPerformanceTier") ~= "Low" then
            t12.Flee = {}

            local v76 = v30:NextNumber(0, 6.283185307179586)
            local v77 = v30:NextInteger(t7.Count[1], t7.Count[2])

            for i = 1, v77 do
                table.insert(t12.Flee, {
                    At = t7.From + v30:NextNumber(0, t7.Spread),
                    Angle = v76 + 6.283185307179586 * (i - 1) / v77 + v30:NextNumber(-0.4, 0.4),
                    Radius = v30:NextNumber(t7.Radius[1], t7.Radius[2]),
                    Length = v30:NextNumber(t7.Length[1], t7.Length[2]),
                    Out = v30:NextNumber(t7.Out[1], t7.Out[2]),
                    Up = v30:NextNumber(t7.Up[1], t7.Up[2]),
                    Phase = v30:NextNumber(0, 6.283185307179586)
                })
            end
        end
    end

    return t12
end

local function fleeFrame(p29) -- line: 626
    -- upvalues: t7 (copy)
    local T = p29.T

    return p29.Start + p29.Dir * p29.Out * T + Vector3.new(0, p29.Up * T - 0.5 * t7.Gravity * T * T, 0), p29.Dir * p29.Out + Vector3.new(0, p29.Up - t7.Gravity * T, 0)
end

local function launchFish(p30, p31, _, p33) -- line: 634
    -- upvalues: SeaLife (copy), t7 (copy)
    local v83 = p30:Center(p31)

    p33.Dir = Vector3.new(math.cos(p33.Angle), 0, (math.sin(p33.Angle)))
    p33.Start = v83 + p33.Dir * p33.Radius - Vector3.new(0, p33.Length * 0.5, 0)
    p33.T = 0
    p33.Above = false
    p33.Model = SeaLife.BuildFish(p33.Length, p31.FX.Folder)

    local T = p33.T
    local v90 = p33.Start + p33.Dir * p33.Out * T + Vector3.new(0, p33.Up * T - 0.5 * t7.Gravity * T * T, 0)
    local v93 = p33.Dir * p33.Out + Vector3.new(0, p33.Up - t7.Gravity * T, 0)

    p33.Model:PivotTo(CFrame.lookAt(v90, v90 + v93))
end

local function stepFlee(p34, p35, p36) -- line: 646
    -- upvalues: t7 (copy)
    local Flee = p35.Flee

    if Flee then
        local WaterY = p34.WaterY

        for _, v94 in ipairs(Flee) do
            local Model = v94.Model

            if Model and not v94.Done then
                if Model.Parent then
                    v94.T += p36

                    local T = v94.T
                    local v97 = v94.Start + v94.Dir * v94.Out * T + Vector3.new(0, v94.Up * T - 0.5 * t7.Gravity * T * T, 0)
                    local v100 = v94.Dir * v94.Out + Vector3.new(0, v94.Up - t7.Gravity * T, 0)
                    local v102 = math.sin(v94.T * t7.WagHz * 6.283185307179586 + v94.Phase) * t7.Wag

                    Model:PivotTo(CFrame.lookAt(v97, v97 + v100) * CFrame.Angles(0, v102, 0))

                    local v103 = WaterY < v97.Y

                    if v103 ~= v94.Above then
                        v94.Above = v103
                        p35.TipPart.Position = Vector3.new(v97.X, WaterY + 0.5, v97.Z)
                        p35.TipSpray:Emit((math.max(1, (math.floor(p35.Random:NextInteger(8, 14) * (p35.Tier or 1) + 0.5)))))
                        p35.TipColumn:Emit(v103 and 1 or 2)
                    end

                    if v100.Y < 0 and v97.Y < WaterY - v94.Length then
                        v94.Done = true
                        Model:Destroy()
                    end
                else
                    v94.Done = true
                end
            end
        end
    end
end

local function stepFarGlow(_, p38, p39) -- line: 680
    -- upvalues: Players (copy), t2 (copy)
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local CFramePosition = CurrentCamera.CFrame.Position
    local v107 = Players.LocalPlayer:GetAttribute("EventPerformanceTier") == "Low"
    local v109 = math.clamp(((CFramePosition - p39.Head.Position).Magnitude - t2.Until) / (t2.Gone - t2.Until), 0, 1)
    local v110 = 1 - v109 * v109 * (3 - v109 * 2)

    for _, v111 in ipairs(p39.FarGlow) do
        local Part = v111.Part
        local v113 = math.clamp(((CFramePosition - Part.Position).Magnitude - t2.From) / (t2.To - t2.From), 0, 1)
        local v114 = if v107 then 0 else v113 * v113 * (3 - v113 * 2) * v110
        local v115 = if v114 > 0 and Part.Parent and Part.Position.Y > p38.WaterY then v114 * math.clamp((Part.CFrame.LookVector:Dot((CFramePosition - Part.Position).Unit) - t2.Facing[1]) / (t2.Facing[2] - t2.Facing[1]), 0, 1) else 0
        local v117 = v115 > 0.01

        if v111.Gui.Enabled ~= v117 then
            v111.Gui.Enabled = v117
        end

        if v117 then
            local v118 = Part.Size * t2.Scale
            local v119 = math.min(v118.X, v118.Y) * 1.42
            local Gui = v111.Gui

            if v111.Gem then
                Gui.Size = UDim2.new(v119, 0, v119, 0)
            else
                Gui.Size = UDim2.new(v118.X, 0, v118.Y, 0)
            end

            v111.Card.BackgroundColor3 = Part.Color
            v111.Card.BackgroundTransparency = 1 - v115
        end
    end
end

function t1.Step(p40, p41, p42) -- line: 714
    -- upvalues: Players (copy), t3 (copy), t6 (copy), stepFlee (copy), stepFarGlow (copy)
    local Kraken = p41.Kraken

    if not Kraken then
        return
    end

    Kraken.Tier = t3[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1
    stepFarGlow(p40, p41, Kraken)
    stepFlee(p41, Kraken, p42)

    local Have, Want = Kraken.Have, Kraken.Want
    local v120 = false

    for v121, v122 in pairs(Want) do
        local v123 = Have[v121]
        local v126 = v123 + (v122 - v123) * (1 - math.exp(p42 * -2.2))

        if v122 == 0 and v126 < 0.01 then
            v126 = 0
        end

        Have[v121] = v126
        v120 = v120 or v126 > 0
    end

    if not (v120 or Kraken.Busy) then
        return
    end

    Kraken.Busy = v120

    local v127 = p40:Center(p41)

    Kraken.Center.Position = v127 + Vector3.new(0, 0.6, 0)

    local Rings = Kraken.Rings
    local v128 = t6.Rings * Have.Rings
    local v129 = Kraken.Rates[Rings] or 0
    local v130 = v128 * (Kraken.Tier or 1)

    if v130 < 0.05 then
        v130 = 0
    end

    if v130 == 0 and v129 ~= 0 or math.abs(v129 - v130) > 0.05 then
        Kraken.Rates[Rings] = v130
        Rings.Rate = v130
    end

    if Have.Rings > 0.3 then
        Kraken.NextSpurt -= p42 * Have.Rings

        if Kraken.NextSpurt <= 0 then
            local Random = Kraken.Random

            Kraken.NextSpurt = Random:NextNumber(t6.SpurtGap[1], t6.SpurtGap[2])

            local v134 = Random:NextNumber(0, 6.283185307179586)
            local v135 = Random:NextNumber(t6.SpurtRadius[1], t6.SpurtRadius[2])

            Kraken.SpurtPart.Position = v127 + Vector3.new(math.cos(v134) * v135, 0.5, math.sin(v134) * v135)
            Kraken.SpurtDrops:Emit((math.max(1, (math.floor(Random:NextInteger(t6.SpurtDrops[1], t6.SpurtDrops[2]) * (Kraken.Tier or 1) + 0.5)))))
            Kraken.SpurtColumn:Emit((math.max(1, (math.floor(Random:NextInteger(t6.SpurtPuffs[1], t6.SpurtPuffs[2]) * (Kraken.Tier or 1) + 0.5)))))
        end
    end

    local Shade = Kraken.Shade
    local v142 = t6.Shade * Have.Shade
    local v143 = Kraken.Rates[Shade] or 0
    local v144 = v142 * (Kraken.Tier or 1)

    if v144 < 0.05 then
        v144 = 0
    end

    if v144 == 0 and v143 ~= 0 or math.abs(v143 - v144) > 0.05 then
        Kraken.Rates[Shade] = v144
        Shade.Rate = v144
    end

    Kraken.Spin += t6.Spin * p42 * (0.4 + 0.6 * Have.Inflow)

    for _, v148 in ipairs(Kraken.Inflow) do
        local v149 = v148.Angle + Kraken.Spin
        local v152 = Vector3.new(math.cos(v149), 0, (math.sin(v149)))
        local Unit = (Vector3.new(-v152.Z, 0, v152.X) * math.cos((math.rad(t6.Inward))) - v152 * math.sin((math.rad(t6.Inward)))).Unit
        local v158 = v127 + v152 * v148.Radius + Vector3.new(0, 0.8, 0)

        v148.Host.CFrame = CFrame.lookAt(v158, v158 + Unit)

        local Particles = v148.Particles
        local v159 = t6.Inflow * v148.Share * Have.Inflow
        local v160 = Kraken.Rates[Particles] or 0
        local v161 = v159 * (Kraken.Tier or 1)

        if v161 < 0.05 then
            v161 = 0
        end

        local v162 = v161 == 0
        local v163, v164, v165

        if v162 then
            v163 = v160 == 0
        else
            v164 = v160 - v161
            v165 = math.abs(v164) > 0.05
        end

        if v162 and not v163 or not v162 and v165 then
            Kraken.Rates[Particles] = v161
            Particles.Rate = v161
        elseif v162 then
            v164 = v160 - v161
            v165 = math.abs(v164) > 0.05

            if v165 then
                Kraken.Rates[Particles] = v161
                Particles.Rate = v161
            end
        end
    end
end

function t1.SetMaelstrom(p43, p44, p45, p46) -- line: 767
    local Kraken = p43.Kraken

    if not Kraken then
        return
    end

    local Want, Want2, Want3 = Kraken.Want, Kraken.Want, Kraken.Want

    Want.Rings = p44
    Want2.Inflow = p45
    Want3.Shade = p46
end

local function once(p47, p48) -- line: 775
    if p47.Marks[p48] then
        return false
    end

    p47.Marks[p48] = true

    return true
end

local function tipBurst(p49, p50, p51) -- line: 784
    p51.TipPart.Position = Vector3.new(p50.X, p49.WaterY + 0.5, p50.Z)
    p51.TipSpray:Emit((math.max(1, (math.floor(p51.Random:NextInteger(26, 40) * (p51.Tier or 1) + 0.5)))))
    p51.TipColumn:Emit((math.max(1, (math.floor(p51.Random:NextInteger(5, 8) * (p51.Tier or 1) + 0.5)))))
end

local function grandOffset(p52) -- line: 790
    -- upvalues: TweenService (copy), lerp (copy), v4 (ref), ease (copy)
    if p52 < v4.Omen then
        return (lerp(-v4.Depth, v4.OmenTo, ease(p52 / v4.Omen, Enum.EasingStyle.Quad, Enum.EasingDirection.In)))
    end

    if p52 < v4.Dome then
        return (lerp(v4.OmenTo, v4.DomeTo, ease((p52 - v4.Omen) / (v4.Dome - v4.Omen))))
    end

    if p52 < v4.Dip then
        return (lerp(v4.DomeTo, v4.DipTo, ease((p52 - v4.Dome) / (v4.Dip - v4.Dome))))
    end

    if p52 < v4.Erupt then
        return (lerp(v4.DipTo, v4.Overshoot, ease((p52 - v4.Dip) / (v4.Erupt - v4.Dip), Enum.EasingStyle.Quart, Enum.EasingDirection.Out)))
    end

    local Overshoot = v4.Overshoot
    local v176 = p52 - v4.Erupt
    local v177 = v4.Done - v4.Erupt
    local SpringHz, SpringDamp = v4.SpringHz, v4.SpringDamp
    local v178 = 6.283185307179586 * SpringHz
    local v185 = math.exp(-SpringDamp * v176) * (math.cos(v178 * v176) + SpringDamp / v178 * math.sin(v178 * v176))
    local v187 = math.min(0.9, v177 * 0.4)

    return Overshoot * (v185 * (1 - TweenService:GetValue(math.clamp((v176 - (v177 - v187)) / v187, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)))
end

function t1.Entrance(p53, p54, p55) -- line: 805
    -- upvalues: TweenService (copy), lerp (copy), t1 (copy), t4 (copy), t5 (copy), v4 (ref), ease (copy), launchFish (copy), tipBurst (copy), grandOffset (copy)
    local Kraken, Rig = p54.Kraken, p54.Rig

    v4 = t5[p54.Grand] or t4

    local v189 = grandOffset(p55)
    local v190

    if p55 < v4.Dip then
        v190 = v4.LeanDome * TweenService:GetValue(math.clamp((p55 - v4.Omen) / (v4.Dome - v4.Omen), 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
    elseif p55 < v4.Erupt then
        v190 = lerp(v4.LeanDome, v4.LeanApex, ease((p55 - v4.Dip) / (v4.Erupt - v4.Dip), Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
    else
        local LeanApex = v4.LeanApex
        local v193 = p55 - v4.Erupt
        local v194 = v4.Done - v4.Erupt
        local SpringHz, SpringDamp = v4.SpringHz, v4.SpringDamp
        local v195 = 6.283185307179586 * SpringHz
        local v202 = math.exp(-SpringDamp * v193) * (math.cos(v195 * v193) + SpringDamp / v195 * math.sin(v195 * v193))
        local v204 = math.min(0.9, v194 * 0.4)

        v190 = LeanApex * (v202 * (1 - TweenService:GetValue(math.clamp((v193 - (v194 - v204)) / v204, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)))
    end

    local v206 = p54.ArmWhip or {}

    p54.ArmWhip = v206

    for _, v207 in ipairs(Rig.Arms) do
        local v208 = v4.Dip + (Kraken.Delay and Kraken.Delay[v207.Arm] or 0)
        local v209 = if p55 < v208 then v4.TrailDeg elseif p55 < v208 + v4.WhipTime then lerp(v4.TrailDeg, v4.FlareDeg, ease((p55 - v208) / v4.WhipTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out)) else v4.FlareDeg * (1 - TweenService:GetValue(math.clamp((p55 - v208 - v4.WhipTime) / (v4.Done - v208 - v4.WhipTime), 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut))

        v206[v207.Arm] = v209 * (v207.LiftSign or 1)

        local Tip = v207.Tip

        if Tip and Kraken.TipWet and v4.Dip <= p55 and p55 < v4.TipsUntil then
            local v212 = Tip.Y < p54.WaterY

            if Kraken.TipWet[v207.Arm] and not v212 then
                tipBurst(p54, Tip, Kraken)
            end

            Kraken.TipWet[v207.Arm] = v212
        end
    end

    p54.Writhe = 1 + v4.Writhe * (if p55 < v4.Dip then 0 else 1 - TweenService:GetValue(math.clamp((p55 - v4.Erupt) / (v4.Done - v4.Erupt), 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut))

    local v215 = (p55 - v4.GlowFrom) / v4.GlowIn
    local Quad = Enum.EasingStyle.Quad
    local Out = Enum.EasingDirection.Out
    local Value = TweenService:GetValue(math.clamp(v215, 0, 1), Quad or Enum.EasingStyle.Sine, Out or Enum.EasingDirection.InOut)
    local v216 = v4.DipGlow - 1
    local v219 = math.sin(math.clamp((p55 - v4.Dome) / (v4.Dip + 0.4 - v4.Dome), 0, 1) * 3.141592653589793)
    local v220 = Value + v216 * (v219 * v219)

    if v4.Dip <= p55 then
        local v221 = (p55 - v4.Dip) / (v4.Erupt - v4.Dip)
        local Quad = Enum.EasingStyle.Quad
        local In = Enum.EasingDirection.In
        local Value = TweenService:GetValue(math.clamp(v221, 0, 1), Quad or Enum.EasingStyle.Sine, In or Enum.EasingDirection.InOut)
        local v224 = (p55 - v4.Erupt) / 1.4
        local Quad2 = Enum.EasingStyle.Quad
        local Out = Enum.EasingDirection.Out
        local Value2 = TweenService:GetValue(math.clamp(v224, 0, 1), Quad2 or Enum.EasingStyle.Sine, Out or Enum.EasingDirection.InOut)

        v220 += (v4.ApexGlow - 1) * Value * (1 - Value2)
    end

    local Value2 = TweenService:GetValue(math.clamp((p55 - v4.Erupt) / (v4.Done - v4.Erupt), 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

    for v226, v227 in ipairs(v4.Swells) do
        if v227 <= p55 then
            local v228 = "Swell" .. v226

            if not p54.Marks[v228] then
                p54.Marks[v228] = true
                p54.FX.Swell:Emit(1)
            end
        end
    end

    if Kraken.Flee then
        for _, v229 in ipairs(Kraken.Flee) do
            if not v229.Model and v229.At <= p55 then
                launchFish(p53, p54, Kraken, v229)
            end
        end
    end

    for v230, v231 in ipairs(v4.Rumbles) do
        if v231[1] <= p55 then
            local v232 = "Rumble" .. v230

            if not p54.Marks[v232] then
                p54.Marks[v232] = true
                p53:PlayRumble(p54, v231[2], v231[3])
            end
        end
    end

    local v233 = v4.PourFrom <= p55 and p55 < v4.Dip

    if v233 ~= (Kraken.Pouring == true) then
        Kraken.Pouring = v233
        Kraken.PourPart.Position = p53:Center(p54) + Vector3.new(0, 55, 0)

        local Pour = Kraken.Pour
        local v234 = if v233 then 150 else 0
        local v235 = Kraken.Rates[Pour] or 0
        local v236 = v234 * (Kraken.Tier or 1)

        if v236 < 0.05 then
            v236 = 0
        end

        if v236 == 0 and v235 ~= 0 or math.abs(v235 - v236) > 0.05 then
            Kraken.Rates[Pour] = v236
            Pour.Rate = v236
        end
    end

    if v4.EruptAt <= p55 and not p54.Marks.Erupt then
        p54.Marks.Erupt = true
        p53:Splash(p54, v4.EruptKind)
    end

    if v4.RoarAt and v4.RoarAt <= p55 and not p54.Marks.GrandRoar then
        p54.Marks.GrandRoar = true
        p54.Roared = true
        p53:PlayFarRoar(p54)
    end

    if p55 < v4.Dip then
        local Maelstrom = v4.Maelstrom
        local v240 = p55 / 1.8
        local Sine = Enum.EasingStyle.Sine
        local Out = Enum.EasingDirection.Out
        local v243 = Maelstrom * TweenService:GetValue(math.clamp(v240, 0, 1), Sine or Enum.EasingStyle.Sine, Out or Enum.EasingDirection.InOut)

        t1.SetMaelstrom(p54, v243, v243, v243)
    else
        t1.SetMaelstrom(p54, 0, 0, 0)
    end

    if v4.Done <= p55 then
        p54.State = "Idle"
        p54.RiseSpeed = nil
        p54.Grand = nil
        p54.Writhe = nil
        p54.ArmWhip = nil
    end

    return v189, v190, 0, Value2, v220
end

function t1.Rates(p56, p57, p58, p59, p60, p61) -- line: 909
    -- upvalues: TweenService (copy), lerp (copy), t4 (copy), t5 (copy), v4 (ref)
    v4 = t5[p56.Grand] or t4

    if p57 < v4.Dip then
        local v244 = p57 / v4.Omen
        local Quad = Enum.EasingStyle.Quad
        local Out = Enum.EasingDirection.Out
        local Value = TweenService:GetValue(math.clamp(v244, 0, 1), Quad or Enum.EasingStyle.Sine, Out or Enum.EasingDirection.InOut)

        return p58 * Value, p59 * Value
    end

    local Value = TweenService:GetValue(math.clamp((p57 - v4.Erupt) / (v4.Done - v4.Erupt), 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

    return lerp(p58 * 0.6, p60, Value), (lerp(p59, p61, Value))
end

function t1.Idle(p62, p63, p64) -- line: 920
    -- upvalues: TweenService (copy), t8 (copy), t9 (copy), ease (copy)
    local Kraken = p63.Kraken

    if not Kraken then
        return
    end

    local Clock = p63.Clock

    if not p63.ShowFor then
        local CurrentCamera = workspace.CurrentCamera
        local v247 = 0

        if CurrentCamera then
            local v248 = (CurrentCamera.CFrame.Position - p62:Center(p63)) * Vector3.new(1, 0, 1)

            if v248.Magnitude > 1 then
                local v249 = math.rad(t8.MaxDeg)

                v247 = math.clamp((math.atan2(v248.X, v248.Z) - Kraken.RestYaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793, -v249, v249)
            end
        end

        if Kraken.NextGlance <= Clock then
            local Random = Kraken.Random

            Kraken.Glance = math.rad((Random:NextNumber(t8.GlanceDeg[1], t8.GlanceDeg[2]))) * (Random:NextNumber() < 0.5 and -1 or 1)
            Kraken.GlanceUntil = Clock + Random:NextNumber(t8.GlanceFor[1], t8.GlanceFor[2])
            Kraken.NextGlance = Kraken.GlanceUntil + Random:NextNumber(t8.GlanceGap[1], t8.GlanceGap[2])
        end

        if not (Kraken.Glance and Clock < Kraken.GlanceUntil) then
            Kraken.Glance = nil
        else
            v247 += Kraken.Glance
        end

        local v255 = v247 + math.rad(t8.DriftDeg) * math.sin(Clock * 6.283185307179586 * t8.DriftHz + Kraken.Drift)
        local v256 = p63.Yaw or 0
        local Rate = t8.Rate

        p63.Yaw = v256 + (v255 - v256) * (1 - math.exp(-Rate * p64))
    end

    if Kraken.NextBlink <= Clock then
        Kraken.BlinkAt = Clock
        Kraken.DoubleBlink = Kraken.Random:NextNumber() < t9.Double
        Kraken.NextBlink = Clock + Kraken.Random:NextNumber(t9.Gap[1], t9.Gap[2])
    end

    local v259

    if Kraken.BlinkAt then
        local function shut(p65) -- line: 959
            -- upvalues: TweenService (copy), t9 (copy), ease (copy)
            if p65 < 0 then
                return 1
            end

            if p65 < t9.Close then
                local v260 = p65 / t9.Close
                local Quad = Enum.EasingStyle.Quad
                local In = Enum.EasingDirection.In

                return 1 - TweenService:GetValue(math.clamp(v260, 0, 1), Quad or Enum.EasingStyle.Sine, In or Enum.EasingDirection.InOut)
            end

            if p65 < t9.Close + t9.Shut then
                return 0
            end

            return ease((p65 - t9.Close - t9.Shut) / t9.Open, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        end

        local v261 = Clock - Kraken.BlinkAt
        local v262 = shut(v261)

        if Kraken.DoubleBlink then
            v262 = math.min(v262, shut(v261 - t9.DoubleAt))
        end

        v259 = v262

        if t9.DoubleAt + t9.Close + t9.Shut + t9.Open < v261 then
            Kraken.BlinkAt = nil
        end
    else
        v259 = 1
    end

    p63.EyeLid = t9.Floor + (1 - t9.Floor) * v259
end

function t1.Pick(p66, p67) -- line: 982
    -- upvalues: t1 (copy)
    local Weights = t1.Weights
    local v264 = Weights.Roar + Weights.Submerge + (if p67 then Weights.Slap + Weights.Sweep else 0)
    local v265 = p66:NextNumber() * v264

    for _, v266 in ipairs({ "Roar", "Submerge", "Slap", "Sweep" }) do
        if p67 or v266 ~= "Slap" and v266 ~= "Sweep" then
            v265 -= Weights[v266]

            if v265 < 0 then
                return v266
            end
        end
    end

    return "Roar"
end

function t1.Owns(p68) -- line: 997
    if p68 == "Sweep" then
        return true
    end

    return p68 == "Submerge"
end

function t1.StartGesture(p69, p70, p71) -- line: 1001
    local Kraken = p69.Kraken
    local t28 = {
        Clock = 0,
        Kind = p70,
        Chain = p71
    }

    if p70 == "Sweep" and Kraken then
        t28.Side = Kraken.Random:NextNumber() < 0.5 and -1 or 1
    end

    return t28
end

function t1.StepGesture(p72, p73, p74, _) -- line: 1011
    -- upvalues: TweenService (copy), lerp (copy), ease (copy)
    local Kraken = p73.Kraken
    local Clock = p74.Clock

    if p74.Kind == "Sweep" then
        local Chain = p74.Chain
        local v267 = (Chain.SlapCurl or 0) * 1
        local v268 = 0.29670597283903605 * (p74.Side or 1)
        local v269, v270

        if Clock < 1.1 then
            local Value = TweenService:GetValue(math.clamp(Clock / 1.1, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

            v267 *= Value
            v269 = -v268 * Value
            v270 = false
        elseif Clock < 3 then
            v269 = lerp(-v268, v268, (TweenService:GetValue(math.clamp((Clock - 1.1) / 1.9, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)))
            v270 = true
        else
            local Value = TweenService:GetValue(math.clamp((Clock - 3) / 1.5, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

            v267 *= 1 - Value
            v269 = v268 * (1 - Value)
            v270 = false
        end

        p73.ArmCurl[Chain.Arm] = v267 * (Chain.LiftSign or 1)
        p73.ArmSwing = p73.ArmSwing or {}
        p73.ArmSwing[Chain.Arm] = v269

        local v276

        for i = 4, #Chain.Joints do
            local v277 = Chain.Segments[i]

            v277 = v277 and v277[1] and p73.CFrames[v277[1]]

            local v278 = v276

            if v277 and (not v276 or v277.Position.Y < v276.Y) then
                v278 = v277.Position
            end

            v276 = v278
        end

        if v270 then
            v270 = v276 ~= nil and v276.Y < p73.WaterY + 12
        end

        if Kraken then
            if v270 and v276 then
                Kraken.SweepPart.Position = Vector3.new(v276.X, p73.WaterY + 0.5, v276.Z)
            end

            local v281 = if v270 then math.sin(math.clamp((Clock - 1.1) / 1.9, 0, 1) * 3.141592653589793) else 0
            local SweepSpray = Kraken.SweepSpray
            local v284 = 110 * v281
            local v285 = Kraken.Rates[SweepSpray] or 0
            local v286 = v284 * (Kraken.Tier or 1)

            if v286 < 0.05 then
                v286 = 0
            end

            if v286 == 0 and v285 ~= 0 or math.abs(v285 - v286) > 0.05 then
                Kraken.Rates[SweepSpray] = v286
                SweepSpray.Rate = v286
            end

            local SweepStreaks = Kraken.SweepStreaks
            local v290 = 34 * v281
            local v291 = Kraken.Rates[SweepStreaks] or 0
            local v292 = v290 * (Kraken.Tier or 1)

            if v292 < 0.05 then
                v292 = 0
            end

            if v292 == 0 and v291 ~= 0 or math.abs(v291 - v292) > 0.05 then
                Kraken.Rates[SweepStreaks] = v292
                SweepStreaks.Rate = v292
            end

            if v270 and not p74.Hissed then
                p74.Hissed = true
                p72:PlayClone(p73, "CastImpact", 0.55, 1.6)
            end
        end

        return 0, 0, 0, 1, Clock >= 4.5
    end

    local v296, v297, v298, v299

    if Clock < 2.4 then
        local Value = TweenService:GetValue(math.clamp(Clock / 2.4, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

        v296 = -97 * Value
        v297 = 4 * Value
        v298 = -5 * Value
        v299 = 1 + 0.55 * Value
    elseif Clock < 5 then
        v296 = -97 + math.sin((Clock - 2.4) / 2.6 * 6.283185307179586) * 2.5
        v297 = 4
        v298 = -5
        v299 = 1.55
    elseif Clock < 5.95 then
        local v302 = (Clock - 5) / 0.95
        local Quart = Enum.EasingStyle.Quart
        local Out = Enum.EasingDirection.Out
        local Value = TweenService:GetValue(math.clamp(v302, 0, 1), Quart or Enum.EasingStyle.Sine, Out or Enum.EasingDirection.InOut)

        v296 = lerp(-97, 18, Value)
        v297 = lerp(4, -4, Value)
        v298 = lerp(-5, 4, ease((Clock - 5) / 0.95, Enum.EasingStyle.Back, Enum.EasingDirection.Out))
        v299 = lerp(1.55, 1.3, Value)

        if not p74.Surged then
            p74.Surged = true
            p72:PlayRumble(p73, 0.8, 1)
            p73.FX.Swell:Emit(1)
        end
    else
        local v306 = Clock - 5.95
        local v314 = math.exp(v306 * -2) * (math.cos(3.7699111843077517 * v306) + 0.5305164769729844 * math.sin(3.7699111843077517 * v306)) * (1 - TweenService:GetValue(math.clamp((v306 - 1.2) / 0.8, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut))

        v296 = 18 * v314
        v297 = -4 * v314
        v298 = 4 * (1 - TweenService:GetValue(math.clamp(v306 / 2, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut))
        v299 = (1 - TweenService:GetValue(math.clamp(v306 / 2, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)) * 0.3 + 1
    end

    p73.ArmWhip = p73.ArmWhip or {}

    for _, v317 in ipairs(p73.Rig.Arms) do
        p73.ArmWhip[v317.Arm] = v298 * (v317.LiftSign or 1)
    end

    return v296, v297, 0, v299, Clock >= 7.95
end

function t1.Relax(p76, p77) -- line: 1101
    for _, v318 in ipairs({ "ArmSwing", "ArmWhip" }) do
        local v319 = p76[v318]

        if v319 then
            for v320, v321 in pairs(v319) do
                local v324 = v321 + (0 - v321) * (1 - math.exp(p77 * -3))

                if math.abs(v324) < 0.002 then
                    v324 = nil
                end

                v319[v320] = v324
            end

            if next(v319) == nil then
                p76[v318] = nil
            end
        end
    end

    if p76.Writhe then
        local Writhe = p76.Writhe

        p76.Writhe = Writhe + (1 - Writhe) * (1 - math.exp(p77 * -2))

        if math.abs(p76.Writhe - 1) < 0.01 then
            p76.Writhe = nil
        end
    end

    local Kraken = p76.Kraken

    if not (Kraken and (Kraken.Rates[Kraken.SweepSpray] or 0) > 0) then
        return
    end

    local SweepSpray = Kraken.SweepSpray
    local v328 = Kraken.Rates[SweepSpray] or 0
    local v329 = 0 * (Kraken.Tier or 1)

    if v329 < 0.05 then
        v329 = 0
    end

    if v329 == 0 and v328 ~= 0 or math.abs(v328 - v329) > 0.05 then
        Kraken.Rates[SweepSpray] = v329
        SweepSpray.Rate = v329
    end

    local SweepStreaks = Kraken.SweepStreaks
    local v333 = Kraken.Rates[SweepStreaks] or 0
    local v334 = 0 * (Kraken.Tier or 1)

    if v334 < 0.05 then
        v334 = 0
    end

    if v334 == 0 and v333 ~= 0 or math.abs(v333 - v334) > 0.05 then
        Kraken.Rates[SweepStreaks] = v334
        SweepStreaks.Rate = v334
    end
end

function t1.Exit(p78, p79) -- line: 1129
    -- upvalues: t1 (copy)
    local Kraken = p78.Kraken

    if not Kraken then
        return
    end

    local Arms = p78.Rig.Arms

    Kraken.Exit = {
        Wet = false,
        Reach = if #Arms > 0 then Arms[Kraken.Random:NextInteger(1, #Arms)] else nil
    }
    p78.Grand = nil
    Kraken.Pouring = false

    local Pour = Kraken.Pour
    local v338 = Kraken.Rates[Pour] or 0
    local v339 = 0 * (Kraken.Tier or 1)

    if v339 < 0.05 then
        v339 = 0
    end

    if v339 == 0 and v338 ~= 0 or math.abs(v338 - v339) > 0.05 then
        Kraken.Rates[Pour] = v339
        Pour.Rate = v339
    end

    local SweepSpray = Kraken.SweepSpray
    local v343 = Kraken.Rates[SweepSpray] or 0
    local v344 = 0 * (Kraken.Tier or 1)

    if v344 < 0.05 then
        v344 = 0
    end

    if v344 == 0 and v343 ~= 0 or math.abs(v343 - v344) > 0.05 then
        Kraken.Rates[SweepSpray] = v344
        SweepSpray.Rate = v344
    end

    local SweepStreaks = Kraken.SweepStreaks
    local v348 = Kraken.Rates[SweepStreaks] or 0
    local v349 = 0 * (Kraken.Tier or 1)

    if v349 < 0.05 then
        v349 = 0
    end

    if v349 == 0 and v348 ~= 0 or math.abs(v348 - v349) > 0.05 then
        Kraken.Rates[SweepStreaks] = v349
        SweepStreaks.Rate = v349
    end

    local v353 = p78.Rig.TopY + (p78.Offset or 0) > p78.WaterY

    if not p79 or not v353 then
        t1.SetMaelstrom(p78, 0, 0, 0)
    else
        t1.SetMaelstrom(p78, 1, 0.8, 0.8)
    end
end

function t1.StepExit(p80, p81, p82, p83) -- line: 1152
    -- upvalues: TweenService (copy), t1 (copy), tipBurst (copy)
    local Kraken = p80.Kraken
    local v354 = Kraken and Kraken.Exit

    if not v354 then
        return
    end

    local Value = TweenService:GetValue(math.clamp((p81 - p82) / p83, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

    p80.ArmWhip = p80.ArmWhip or {}

    for _, v356 in ipairs(p80.Rig.Arms) do
        local v357 = v356 == v354.Reach and 6 or -4

        p80.ArmWhip[v356.Arm] = v357 * Value * (v356.LiftSign or 1)
    end

    p80.Writhe = 1 + 0.6 * Value

    if not Kraken.Gulped and p82 + p83 * 0.97 <= p81 then
        t1.Stop(p80)
    end

    local v358 = v354.Reach and v354.Reach.Tip

    if not v358 then
        return
    end

    local v359 = v358.Y < p80.WaterY

    if v359 and not v354.Wet and p82 < p81 then
        tipBurst(p80, v358, Kraken)
    end

    v354.Wet = v359
end

function t1.Stop(p84) -- line: 1181
    local Kraken = p84.Kraken

    if not Kraken then
        return
    end

    local Want, Want2, Want3 = Kraken.Want, Kraken.Want, Kraken.Want

    Want.Rings = 0
    Want2.Inflow = 0
    Want3.Shade = 0

    local Have, Have2, Have3 = Kraken.Have, Kraken.Have, Kraken.Have

    Have.Rings = 0
    Have2.Inflow = 0
    Have3.Shade = 0

    local Rings = Kraken.Rings
    local v360 = Kraken.Rates[Rings] or 0
    local v361 = 0 * (Kraken.Tier or 1)

    if v361 < 0.05 then
        v361 = 0
    end

    if v361 == 0 and v360 ~= 0 or math.abs(v360 - v361) > 0.05 then
        Kraken.Rates[Rings] = v361
        Rings.Rate = v361
    end

    local Shade = Kraken.Shade
    local v365 = Kraken.Rates[Shade] or 0
    local v366 = 0 * (Kraken.Tier or 1)

    if v366 < 0.05 then
        v366 = 0
    end

    if v366 == 0 and v365 ~= 0 or math.abs(v365 - v366) > 0.05 then
        Kraken.Rates[Shade] = v366
        Shade.Rate = v366
    end

    local Pour = Kraken.Pour
    local v370 = Kraken.Rates[Pour] or 0
    local v371 = 0 * (Kraken.Tier or 1)

    if v371 < 0.05 then
        v371 = 0
    end

    if v371 == 0 and v370 ~= 0 or math.abs(v370 - v371) > 0.05 then
        Kraken.Rates[Pour] = v371
        Pour.Rate = v371
    end

    local SweepSpray = Kraken.SweepSpray
    local v375 = Kraken.Rates[SweepSpray] or 0
    local v376 = 0 * (Kraken.Tier or 1)

    if v376 < 0.05 then
        v376 = 0
    end

    if v376 == 0 and v375 ~= 0 or math.abs(v375 - v376) > 0.05 then
        Kraken.Rates[SweepSpray] = v376
        SweepSpray.Rate = v376
    end

    local SweepStreaks = Kraken.SweepStreaks
    local v380 = Kraken.Rates[SweepStreaks] or 0
    local v381 = 0 * (Kraken.Tier or 1)

    if v381 < 0.05 then
        v381 = 0
    end

    if v381 == 0 and v380 ~= 0 or math.abs(v380 - v381) > 0.05 then
        Kraken.Rates[SweepStreaks] = v381
        SweepStreaks.Rate = v381
    end

    for _, v385 in ipairs(Kraken.Inflow) do
        local Particles = v385.Particles
        local v386 = Kraken.Rates[Particles] or 0
        local v387 = 0 * (Kraken.Tier or 1)

        if v387 < 0.05 then
            v387 = 0
        end

        local v388 = v387 == 0
        local v389, v390, v391

        if v388 then
            v389 = v386 == 0
        else
            v390 = v386 - v387
            v391 = math.abs(v390) > 0.05
        end

        if v388 and not v389 or not v388 and v391 then
            Kraken.Rates[Particles] = v387
            Particles.Rate = v387
        elseif v388 then
            v390 = v386 - v387
            v391 = math.abs(v390) > 0.05

            if v391 then
                Kraken.Rates[Particles] = v387
                Particles.Rate = v387
            end
        end
    end

    for _, v392 in ipairs(Kraken.Flee or {}) do
        if v392.Model then
            v392.Model:Destroy()
        end

        v392.Done = true
    end
end

function t1.Gulp(p85, p86) -- line: 1205
    -- upvalues: t1 (copy)
    local Kraken = p86.Kraken

    if not Kraken or Kraken.Gulped then
        return
    end

    Kraken.Gulped = true
    t1.Stop(p86)

    local v393 = p85:Center(p86)
    local Folder = p86.FX.Folder

    task.delay(0.3, function() -- line: 1214
        -- upvalues: p85 (copy), p86 (copy), Kraken (copy), v393 (copy), Folder (copy)
        if Folder.Parent then
            Kraken.GulpPart.Position = v393 + Vector3.new(0, 0.5, 0)
            Kraken.GulpBubbles:Emit((math.max(1, (math.floor(170 * (Kraken.Tier or 1) + 0.5)))))
            Kraken.GulpColumn:Emit((math.max(1, (math.floor(26 * (Kraken.Tier or 1) + 0.5)))))
            Kraken.GulpRing:Emit(1)
            p85:PlayRumble(p86, 0.55, 0.9)
        end
    end)
end

return t1
