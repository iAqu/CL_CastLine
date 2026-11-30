-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local Procedural = require(game:GetService("ReplicatedStorage").Shared.Modules.VFX.Procedural)
local Numbers, Emitter = Procedural.Numbers, Procedural.Emitter
local t2 = {
    Glow = "rbxassetid://115477331088510",
    Soft = "rbxassetid://5076152048",
    Wisp = "rbxassetid://6490035152",
    Ember = "rbxassetid://112948575743023",
    Fire = "rbxasset://textures/particles/fire_main.dds",
    Smoke = "rbxasset://textures/particles/smoke_main.dds",
    Droplet = "rbxassetid://16865903588",
    Sheet = "rbxassetid://79030998505257",
    Foam = "rbxassetid://104813428933603",
    Ripple = "rbxassetid://81118633430849",
    Bubble = "rbxassetid://77024587778878"
}
local t1 = {}

t1.Tex = t2

local t3 = {
    Flame = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(236, 214, 255)),
        ColorSequenceKeypoint.new(0.4, Color3.fromRGB(170, 110, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(80, 40, 170))
    }),
    Spirit = ColorSequence.new(Color3.fromRGB(226, 236, 255), Color3.fromRGB(170, 150, 255)),
    Toll = ColorSequence.new(Color3.fromRGB(196, 160, 255)),
    TollCore = ColorSequence.new(Color3.fromRGB(255, 246, 226)),
    Shadow = ColorSequence.new(Color3.fromRGB(14, 8, 26)),
    DeepWarm = ColorSequence.new(Color3.fromRGB(255, 186, 96)),
    DeepCool = ColorSequence.new(Color3.fromRGB(176, 120, 255)),
    Water = ColorSequence.new(Color3.fromRGB(235, 250, 255), Color3.fromRGB(175, 225, 255)),
    Fog = ColorSequence.new(Color3.fromRGB(116, 98, 158), Color3.fromRGB(78, 88, 126)),
    Breath = ColorSequence.new(Color3.fromRGB(214, 190, 255), Color3.fromRGB(120, 80, 210)),
    Lantern = ColorSequence.new(Color3.fromRGB(255, 196, 110)),
    Eye = ColorSequence.new(Color3.fromRGB(236, 196, 255), Color3.fromRGB(176, 110, 255))
}

t1.Color = t3

local t4 = {
    Flame = 12,
    SpireGlow = 2.5,
    Spirits = 4,
    Shadow = 3,
    DeepGlow = 2.4,
    DeepSouls = 2.5,
    Pour = 70,
    PourMist = 10,
    Fog = 6,
    Wake = 18,
    Bubbles = 14,
    Lantern = 2,
    EyeGlow = 9,
    Breath = 22
}

t1.Rate = t4

local t5 = {
    High = 1,
    Medium = 0.6,
    Low = 0.35
}
local t6 = {
    Scale = 2,
    Layers = {
        { Vector3.new(6, 2.4, 6), 2.4 },
        { Vector3.new(8.5, 3, 8.5), 5 },
        { Vector3.new(10.5, 3.4, 10.5), 8.1 },
        { Vector3.new(12.5, 3, 12.5), 11.2 },
        { Vector3.new(14.5, 1.6, 14.5), 13.4 }
    },
    Yoke = { Vector3.new(16, 1.6, 2.2), 0.8 },
    Clapper = { Vector3.new(2.6, 2.6, 2.6), 12.2 },
    Color = Color3.fromRGB(196, 168, 255),
    YokeColor = Color3.fromRGB(70, 56, 104),
    Light = {
        Range = 60,
        Brightness = 1.6,
        Color = Color3.fromRGB(200, 170, 255)
    }
}

t1.BellSpec = t6
t1.Numbers = Numbers
t1.Emitter = Emitter

function t1.Ghost(p1, p2, p3) -- line: 97
    local Part = Instance.new("Part")

    Part.Name = p1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = p2
    Part.CFrame = CFrame.new(0, -5000, 0)
    Part.Parent = p3

    return Part
end

function t1.Tier() -- line: 113
    -- upvalues: Players (copy), t5 (copy)
    local LocalPlayer = Players.LocalPlayer

    return LocalPlayer and t5[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1
end

local function splashSet(p4) -- line: 118
    -- upvalues: Numbers (copy), Emitter (copy), t2 (copy), t3 (copy)
    return {
        Host = p4,
        Sheets = Emitter(p4, {
            LightEmission = 0.3,
            LightInfluence = 0.6,
            Acceleration = Vector3.new(0, -90, 0),
            Texture = t2.Sheet,
            Color = t3.Water,
            Size = Numbers(0, 6, 0.35, 16, 1, 10),
            Transparency = Numbers(0, 0.15, 0.6, 0.35, 1, 1),
            Lifetime = NumberRange.new(1.1, 1.8),
            Speed = NumberRange.new(40, 85),
            SpreadAngle = Vector2.new(28, 28),
            Rotation = NumberRange.new(-25, 25),
            RotSpeed = NumberRange.new(-30, 30),
            EmissionDirection = Enum.NormalId.Top
        }),
        Droplets = Emitter(p4, {
            LightEmission = 0.4,
            LightInfluence = 0.5,
            Acceleration = Vector3.new(0, -110, 0),
            Drag = 0.4,
            Texture = t2.Droplet,
            Color = t3.Water,
            Size = Numbers(0, 1.6, 1, 0.6),
            Transparency = Numbers(0, 0.1, 1, 0.8),
            Lifetime = NumberRange.new(1.2, 2.2),
            Speed = NumberRange.new(30, 95),
            SpreadAngle = Vector2.new(55, 55),
            EmissionDirection = Enum.NormalId.Top
        }),
        Mist = Emitter(p4, {
            LightEmission = 0.2,
            LightInfluence = 0.6,
            Acceleration = Vector3.new(0, 3, 0),
            Drag = 1.2,
            Texture = t2.Smoke,
            Color = t3.Water,
            Size = Numbers(0, 14, 1, 36),
            Transparency = Numbers(0, 0.55, 1, 1),
            Lifetime = NumberRange.new(2, 3.4),
            Speed = NumberRange.new(8, 22),
            SpreadAngle = Vector2.new(70, 70),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-20, 20),
            EmissionDirection = Enum.NormalId.Top
        }),
        Ring = Emitter(p4, {
            LightEmission = 0.4,
            LightInfluence = 0.5,
            Texture = t2.Ripple,
            Color = t3.Water,
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(0, 0),
            Speed = NumberRange.new(0.01),
            Size = Numbers(0, 10, 1, 90),
            Transparency = Numbers(0, 0.25, 1, 1),
            Lifetime = NumberRange.new(1.6, 2.2)
        })
    }
end

local function attachTo(p5, p6, p7, p8) -- line: 182
    local Attachment = Instance.new("Attachment")

    Attachment.Name = p8
    Attachment.CFrame = p6:Inverse() * CFrame.new(p7)
    Attachment.Parent = p5

    return Attachment
end

function t1.Build(p9) -- line: 191
    -- upvalues: Numbers (copy), Emitter (copy), t1 (copy), t2 (copy), t3 (copy), t6 (copy), splashSet (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = "WraithEventFX"

    local Rig = p9.Rig
    local t7 = {
        NextPool = 1,
        Folder = Folder,
        Tier = t1.Tier(),
        Pools = {},
        Flames = {},
        Lanterns = {}
    }
    local t8 = {}

    for _, v1 in ipairs(Rig.Pieces) do
        t8[v1.Name] = v1
    end

    local Hull = t8.Hull

    assert(Hull, "wraith_fx_missing_hull")

    for i = 1, 6 do
        local v2 = Rig.Points["Spire" .. i]

        if v2 then
            local Part, Rest = Hull.Part, Hull.Rest
            local v3 = "WraithSpire" .. i
            local Attachment = Instance.new("Attachment")

            Attachment.Name = v3
            Attachment.CFrame = Rest:Inverse() * CFrame.new(v2)
            Attachment.Parent = Part

            local v4 = if i == 1 then 1.35 else 1

            table.insert(t7.Flames, {
                Lit = 0,
                Point = v2,
                Fire = Emitter(Attachment, {
                    Acceleration = Vector3.new(0, 10, 0),
                    Drag = 1,
                    Texture = t2.Fire,
                    Color = t3.Flame,
                    Size = Numbers(0, v4 * 2.2, 0.3, v4 * 4.2, 1, 0),
                    Transparency = Numbers(0, 0.2, 0.7, 0.45, 1, 1),
                    Lifetime = NumberRange.new(0.7, 1.15),
                    Speed = NumberRange.new(4, 8),
                    SpreadAngle = Vector2.new(12, 12),
                    Rotation = NumberRange.new(-20, 20),
                    RotSpeed = NumberRange.new(-50, 50),
                    EmissionDirection = Enum.NormalId.Top
                }),
                Glow = Emitter(Attachment, {
                    LockedToPart = true,
                    Texture = t2.Glow,
                    Color = t3.Toll,
                    Size = Numbers(0, v4 * 9, 0.5, v4 * 12, 1, v4 * 9),
                    Transparency = Numbers(0, 1, 0.3, 0.6, 0.7, 0.65, 1, 1),
                    Lifetime = NumberRange.new(0.9, 1.3),
                    Speed = NumberRange.new(0)
                })
            })
        end
    end

    local Part = Instance.new("Part")

    Part.Name = "WraithSpirits"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(60, 40, 110)
    Part.CFrame = CFrame.new(0, -5000, 0)
    Part.Parent = Folder
    t7.SpiritPart = Part
    t7.Spirits = Emitter(Part, {
        Acceleration = Vector3.new(0, 5, 0),
        Drag = 0.5,
        Texture = t2.Wisp,
        Color = t3.Spirit,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Size = Numbers(0, 0, 0.15, 5, 0.7, 3.5, 1, 0),
        Transparency = Numbers(0, 1, 0.15, 0.25, 0.8, 0.45, 1, 1),
        Lifetime = NumberRange.new(3.2, 5),
        Speed = NumberRange.new(5, 12),
        SpreadAngle = Vector2.new(25, 25),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-35, 35),
        EmissionDirection = Enum.NormalId.Top
    })

    local t10 = {
        Shown = 0,
        Parts = {},
        Offsets = {}
    }

    local function bellPart(p10, p11, p12, p13) -- line: 264
        -- upvalues: Folder (copy), t10 (copy), t6 (copy)
        local Part = Instance.new("Part")

        Part.Name = p10
        Part.Size = p11 * t6.Scale
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Material = Enum.Material.Neon
        Part.Color = p13
        Part.Transparency = 1
        Part.CFrame = CFrame.new(0, -5000, 0)
        Part.Parent = Folder
        table.insert(t10.Parts, Part)
        table.insert(t10.Offsets, {
            Size = p11,
            Drop = p12
        })

        return Part
    end

    local v5 = bellPart("WraithBellYoke", t6.Yoke[1], t6.Yoke[2], t6.YokeColor)

    for v6, v7 in ipairs(t6.Layers) do
        bellPart("WraithBell" .. v6, v7[1], v7[2], t6.Color)
    end

    bellPart("WraithBellClapper", t6.Clapper[1], t6.Clapper[2], t6.YokeColor)

    local PointLight = Instance.new("PointLight")

    PointLight.Range = t6.Light.Range
    PointLight.Brightness = 0
    PointLight.Color = t6.Light.Color
    PointLight.Shadows = false
    PointLight.Parent = t10.Parts[3]
    t10.Light = PointLight
    t10.Glow = Emitter(v5, {
        LockedToPart = true,
        ZOffset = -2,
        Texture = t2.Glow,
        Color = t3.Toll,
        Size = Numbers(0, 42, 0.5, 54, 1, 42),
        Transparency = Numbers(0, 1, 0.3, 0.55, 0.7, 0.6, 1, 1),
        Lifetime = NumberRange.new(0.6, 0.9),
        Speed = NumberRange.new(0)
    })
    t7.Bell = t10

    local Part2 = Instance.new("Part")

    Part2.Name = "WraithToll"
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Transparency = 1
    Part2.Size = Vector3.new(40, 1, 40)
    Part2.CFrame = CFrame.new(0, -5000, 0)
    Part2.Parent = Folder
    t7.TollPart = Part2
    t7.Shock = Emitter(Part2, {
        LightEmission = 0.75,
        Texture = t2.Ripple,
        Color = t3.Toll,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Size = Numbers(0, 30, 1, 760),
        Transparency = Numbers(0, 0.1, 0.55, 0.5, 1, 1),
        Lifetime = NumberRange.new(2.3, 2.5)
    })
    t7.ShockCore = Emitter(Part2, {
        LightEmission = 0.9,
        Texture = t2.Ripple,
        Color = t3.TollCore,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Size = Numbers(0, 20, 1, 380),
        Transparency = Numbers(0, 0.05, 0.5, 0.55, 1, 1),
        Lifetime = NumberRange.new(1.2, 1.3)
    })
    t7.TollMist = Emitter(Part2, {
        Drag = 1.6,
        LightEmission = 0.1,
        LightInfluence = 0.5,
        Texture = t2.Smoke,
        Color = t3.Fog,
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
        Size = Numbers(0, 16, 0.5, 34, 1, 44),
        Transparency = Numbers(0, 1, 0.2, 0.7, 0.75, 0.82, 1, 1),
        Lifetime = NumberRange.new(2.4, 3.4),
        Speed = NumberRange.new(70, 110),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-20, 20)
    })
    t7.Strike = Emitter(v5, {
        Drag = 2,
        Texture = t2.Ember,
        Color = t3.Spirit,
        Size = Numbers(0, 2.2, 1, 0),
        Transparency = Numbers(0, 0, 1, 1),
        Lifetime = NumberRange.new(0.6, 1.2),
        Speed = NumberRange.new(30, 70),
        SpreadAngle = Vector2.new(180, 180),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-200, 200)
    })
    t7.Shadows = {}

    for i = 1, 3 do
        local v8 = "WraithShadow" .. i
        local Part = Instance.new("Part")

        Part.Name = v8
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(4, 0.2, 4)
        Part.CFrame = CFrame.new(0, -5000, 0)
        Part.Parent = Folder
        table.insert(t7.Shadows, {
            Part = Part,
            Along = (i - 2) * 95,
            Emitter = Emitter(Part, {
                LightEmission = 0,
                LightInfluence = 0,
                Texture = t2.Soft,
                Color = t3.Shadow,
                Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
                EmissionDirection = Enum.NormalId.Top,
                Speed = NumberRange.new(0.01),
                Size = Numbers(0, 150, 1, 170),
                Transparency = Numbers(0, 1, 0.35, 0.45, 0.7, 0.5, 1, 1),
                Lifetime = NumberRange.new(1.6, 2),
                Rotation = NumberRange.new(0, 360)
            })
        })
    end

    t7.Deep = {}

    for i = 1, 4 do
        local v9 = "WraithDeepGlow" .. i
        local Part = Instance.new("Part")

        Part.Name = v9
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(30, 1, 30)
        Part.CFrame = CFrame.new(0, -5000, 0)
        Part.Parent = Folder
        table.insert(t7.Deep, {
            Part = Part,
            Point = Vector3.new(if i % 2 == 0 then 30 else -30, 10, i * 32 + -110),
            Souls = Emitter(Part, {
                Acceleration = Vector3.new(0, 4, 0),
                Texture = t2.Wisp,
                Color = t3.Spirit,
                Shape = Enum.ParticleEmitterShape.Box,
                Size = Numbers(0, 0, 0.2, 4, 0.8, 3, 1, 0),
                Transparency = Numbers(0, 1, 0.2, 0.3, 0.8, 0.45, 1, 1),
                Lifetime = NumberRange.new(2.4, 3.6),
                Speed = NumberRange.new(6, 12),
                SpreadAngle = Vector2.new(20, 20),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-40, 40),
                EmissionDirection = Enum.NormalId.Top
            }),
            Emitter = Emitter(Part, {
                LockedToPart = true,
                Texture = t2.Glow,
                Color = if i % 2 == 0 then t3.DeepWarm else t3.DeepCool,
                Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
                EmissionDirection = Enum.NormalId.Top,
                Speed = NumberRange.new(0.01),
                Size = Numbers(0, 60, 0.5, 84, 1, 64),
                Transparency = Numbers(0, 1, 0.3, 0.28, 0.7, 0.34, 1, 1),
                Lifetime = NumberRange.new(1.1, 1.5),
                Rotation = NumberRange.new(0, 360)
            })
        })
    end

    local Part3 = Instance.new("Part")

    Part3.Name = "WraithPour"
    Part3.Anchored = true
    Part3.CanCollide = false
    Part3.CanQuery = false
    Part3.CanTouch = false
    Part3.CastShadow = false
    Part3.Transparency = 1
    Part3.Size = Vector3.new(62, 6, 190)
    Part3.CFrame = CFrame.new(0, -5000, 0)
    Part3.Parent = Folder
    t7.PourPart = Part3
    t7.Pour = Emitter(Part3, {
        LightEmission = 0.3,
        LightInfluence = 0.6,
        Acceleration = Vector3.new(0, -70, 0),
        Texture = t2.Sheet,
        Color = t3.Water,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Size = Numbers(0, 5, 0.5, 9, 1, 6),
        Transparency = Numbers(0, 0.2, 0.7, 0.45, 1, 1),
        Lifetime = NumberRange.new(1.2, 1.8),
        Speed = NumberRange.new(2, 6),
        SpreadAngle = Vector2.new(20, 20),
        Rotation = NumberRange.new(-15, 15),
        EmissionDirection = Enum.NormalId.Bottom
    })
    t7.PourMist = Emitter(Part3, {
        LightEmission = 0.2,
        LightInfluence = 0.6,
        Acceleration = Vector3.new(0, -8, 0),
        Drag = 1,
        Texture = t2.Smoke,
        Color = t3.Water,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Size = Numbers(0, 10, 1, 26),
        Transparency = Numbers(0, 0.6, 1, 1),
        Lifetime = NumberRange.new(1.8, 2.8),
        Speed = NumberRange.new(2, 6),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-15, 15)
    })

    local Part4 = Instance.new("Part")

    Part4.Name = "WraithFog"
    Part4.Anchored = true
    Part4.CanCollide = false
    Part4.CanQuery = false
    Part4.CanTouch = false
    Part4.CastShadow = false
    Part4.Transparency = 1
    Part4.Size = Vector3.new(160, 2, 160)
    Part4.CFrame = CFrame.new(0, -5000, 0)
    Part4.Parent = Folder
    Part4.CFrame = CFrame.new(p9.Post + Vector3.new(0, 4, 0))
    t7.FogPart = Part4
    t7.Fog = Emitter(Part4, {
        Drag = 0.25,
        Acceleration = Vector3.new(0, 0.4, 0),
        LightEmission = 0.08,
        LightInfluence = 0.5,
        Texture = t2.Smoke,
        Color = t3.Fog,
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
        Size = Numbers(0, 24, 0.5, 48, 1, 62),
        Transparency = Numbers(0, 1, 0.25, 0.82, 0.75, 0.86, 1, 1),
        Lifetime = NumberRange.new(10, 14),
        Speed = NumberRange.new(6, 13),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-8, 8)
    })

    local Part5 = Instance.new("Part")

    Part5.Name = "WraithWake"
    Part5.Anchored = true
    Part5.CanCollide = false
    Part5.CanQuery = false
    Part5.CanTouch = false
    Part5.CastShadow = false
    Part5.Transparency = 1
    Part5.Size = Vector3.new(70, 1, 70)
    Part5.CFrame = CFrame.new(0, -5000, 0)
    Part5.Parent = Folder
    t7.WakePart = Part5
    t7.Foam = Emitter(Part5, {
        LightEmission = 0.3,
        LightInfluence = 0.6,
        Texture = t2.Foam,
        Color = t3.Water,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Size = Numbers(0, 9, 1, 26),
        Transparency = Numbers(0, 0.35, 1, 1),
        Lifetime = NumberRange.new(2.6, 3.8),
        Rotation = NumberRange.new(0, 360)
    })
    t7.Spray = Emitter(Part5, {
        LightEmission = 0.4,
        LightInfluence = 0.5,
        Acceleration = Vector3.new(0, -70, 0),
        Texture = t2.Droplet,
        Color = t3.Water,
        Size = Numbers(0, 1.3, 1, 0.4),
        Transparency = Numbers(0, 0.2, 1, 1),
        Lifetime = NumberRange.new(0.7, 1.2),
        Speed = NumberRange.new(14, 28),
        SpreadAngle = Vector2.new(40, 40),
        EmissionDirection = Enum.NormalId.Top
    })

    local Part6, Rest = Hull.Part, Hull.Rest
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "WraithBubbles"
    Attachment.CFrame = Rest:Inverse() * CFrame.new((Vector3.new(0, -20, -120)))
    Attachment.Parent = Part6
    t7.Bubbles = Emitter(Attachment, {
        Acceleration = Vector3.new(0, 14, 0),
        Texture = t2.Bubble,
        Color = t3.Water,
        Size = Numbers(0, 0.9, 1, 2.6),
        Transparency = Numbers(0, 0.3, 1, 1),
        Lifetime = NumberRange.new(1.6, 2.6),
        Speed = NumberRange.new(4, 10),
        SpreadAngle = Vector2.new(180, 180)
    })

    local Part7, Rest2 = Hull.Part, Hull.Rest
    local v11 = Rig.Points.Mouth or Vector3.new(0, -46, -128)
    local Attachment2 = Instance.new("Attachment")

    Attachment2.Name = "WraithMouth"
    Attachment2.CFrame = Rest2:Inverse() * CFrame.new(v11)
    Attachment2.Parent = Part7
    Attachment2.CFrame *= CFrame.Angles(0.17453292519943295, 0, 0)
    t7.Mouth = Attachment2
    t7.Breath = Emitter(Attachment2, {
        LightEmission = 0.4,
        Drag = 1.4,
        Texture = t2.Smoke,
        Color = t3.Breath,
        Size = Numbers(0, 8, 1, 34),
        Transparency = Numbers(0, 0.45, 1, 1),
        Lifetime = NumberRange.new(1.4, 2.2),
        Speed = NumberRange.new(24, 44),
        SpreadAngle = Vector2.new(22, 22),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-60, 60),
        EmissionDirection = Enum.NormalId.Front
    })
    t7.BreathSouls = Emitter(Attachment2, {
        Drag = 1.2,
        Acceleration = Vector3.new(0, 8, 0),
        Texture = t2.Wisp,
        Color = t3.Spirit,
        Size = Numbers(0, 0, 0.2, 4, 1, 0),
        Transparency = Numbers(0, 1, 0.2, 0.2, 1, 1),
        Lifetime = NumberRange.new(1.6, 2.6),
        Speed = NumberRange.new(30, 55),
        SpreadAngle = Vector2.new(30, 30),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-80, 80),
        EmissionDirection = Enum.NormalId.Front
    })

    local Part8, Rest3 = Hull.Part, Hull.Rest
    local v12 = Rig.Points.Blowhole or Vector3.new(0, 7, -104)
    local Attachment3 = Instance.new("Attachment")

    Attachment3.Name = "WraithBlowhole"
    Attachment3.CFrame = Rest3:Inverse() * CFrame.new(v12)
    Attachment3.Parent = Part8
    t7.Blowhole = Attachment3
    t7.Spout = Emitter(Attachment3, {
        LightEmission = 0.35,
        Acceleration = Vector3.new(0, -20, 0),
        Drag = 0.9,
        Texture = t2.Smoke,
        Color = t3.Breath,
        Size = Numbers(0, 6, 0.4, 16, 1, 30),
        Transparency = Numbers(0, 0.3, 0.6, 0.55, 1, 1),
        Lifetime = NumberRange.new(1.6, 2.4),
        Speed = NumberRange.new(70, 100),
        SpreadAngle = Vector2.new(7, 7),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-40, 40),
        EmissionDirection = Enum.NormalId.Top
    })
    t7.SpoutSouls = Emitter(Attachment3, {
        Drag = 0.7,
        Texture = t2.Wisp,
        Color = t3.Spirit,
        Size = Numbers(0, 0, 0.2, 5, 1, 0),
        Transparency = Numbers(0, 1, 0.2, 0.15, 1, 1),
        Lifetime = NumberRange.new(2.4, 3.6),
        Speed = NumberRange.new(55, 90),
        SpreadAngle = Vector2.new(14, 14),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-60, 60),
        EmissionDirection = Enum.NormalId.Top
    })

    for _, v13 in ipairs(Rig.LanternGlows) do
        local Attachment = Instance.new("Attachment")

        Attachment.Name = "WraithLanternHalo"
        Attachment.Parent = v13.Part
        table.insert(t7.Lanterns, Emitter(Attachment, {
            LockedToPart = true,
            ZOffset = -1,
            Texture = t2.Soft,
            Color = t3.Lantern,
            Size = Numbers(0, 12, 0.5, 16, 1, 12),
            Transparency = Numbers(0, 1, 0.3, 0.7, 0.7, 0.72, 1, 1),
            Lifetime = NumberRange.new(0.9, 1.3),
            Speed = NumberRange.new(0)
        }))
    end

    t7.Eyes = {}

    for v14, v15 in ipairs(Rig.Eyes) do
        local v16 = "WraithEyeGlow" .. v14
        local Part = Instance.new("Part")

        Part.Name = v16
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(1, 1, 1)
        Part.CFrame = CFrame.new(0, -5000, 0)
        Part.Parent = Folder
        t7.Eyes[v14] = {
            Part = v15.Part,
            Host = Part,
            Glow = Emitter(Part, {
                LockedToPart = true,
                ZOffset = 1.5,
                Texture = t2.Glow,
                Color = t3.Eye,
                Size = Numbers(0, 7, 0.4, 10, 1, 8),
                Transparency = Numbers(0, 1, 0.15, 0.25, 0.6, 0.35, 1, 1),
                Lifetime = NumberRange.new(0.45, 0.9),
                Speed = NumberRange.new(0),
                Rotation = NumberRange.new(0, 360)
            })
        }
    end

    local Highlight = Instance.new("Highlight")

    Highlight.Name = "WraithGhost"
    Highlight.Adornee = p9.Model
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.FillColor = Color3.fromRGB(170, 120, 255)
    Highlight.OutlineColor = Color3.fromRGB(226, 206, 255)
    Highlight.FillTransparency = 1
    Highlight.OutlineTransparency = 1
    Highlight.Enabled = false
    Highlight.Parent = Folder
    t7.Highlight = Highlight

    for i = 1, 3 do
        local Pools = t7.Pools
        local v17 = "WraithSplash" .. i
        local Part = Instance.new("Part")

        Part.Name = v17
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(24, 1, 24)
        Part.CFrame = CFrame.new(0, -5000, 0)
        Part.Parent = Folder
        table.insert(Pools, (splashSet(Part)))
    end

    Folder.Parent = p9.FXParent or workspace

    return t7
end

function t1.Emit(p14, p15, p16) -- line: 643
    if p15 <= 0 then
        return
    end

    p14:Emit((math.max(1, (math.floor(p15 * p16 + 0.5)))))
end

function t1.Splash(p17, p18, p19) -- line: 651
    -- upvalues: Numbers (copy)
    local FX = p17.FX
    local v21 = FX.Pools[FX.NextPool]

    FX.NextPool = FX.NextPool % #FX.Pools + 1
    v21.Host.CFrame = CFrame.new(p18)
    v21.Host.Size = Vector3.new(p19 * 14 + 8, 1, p19 * 14 + 8)

    local v24 = math.max(1, p19)
    local v25 = math.sqrt(v24)

    v21.Sheets.Size = Numbers(0, v24 * 6, 0.35, v24 * 16, 1, v24 * 10)
    v21.Sheets.Speed = NumberRange.new(v25 * 40, v25 * 85)
    v21.Mist.Size = Numbers(0, v24 * 14, 1, v24 * 36)
    v21.Droplets.Size = Numbers(0, v25 * 1.6, 1, v25 * 0.6)

    local Tier = FX.Tier
    local Sheets = v21.Sheets
    local v26 = p19 * 10

    if not (v26 <= 0) then
        Sheets:Emit((math.max(1, (math.floor(v26 * Tier + 0.5)))))
    end

    local Droplets = v21.Droplets
    local v29 = p19 * 26

    if not (v29 <= 0) then
        Droplets:Emit((math.max(1, (math.floor(v29 * Tier + 0.5)))))
    end

    local Mist = v21.Mist
    local v32 = p19 * 6

    if not (v32 <= 0) then
        Mist:Emit((math.max(1, (math.floor(v32 * Tier + 0.5)))))
    end

    local Ring = v21.Ring
    local v35 = if p19 >= 0.8 then 2 else 1

    if v35 <= 0 then
        return
    end

    Ring:Emit((math.max(1, (math.floor(v35 * 1 + 0.5)))))
end

function t1.Toll(p20, p21, p22) -- line: 672
    local FX = p20.FX

    p22 = p22 or 1
    FX.TollPart.CFrame = CFrame.new(p21.X, p21.Y + 0.6, p21.Z)
    FX.Shock:Emit(1)

    if p22 >= 1 then
        FX.ShockCore:Emit(1)
        task.delay(0.16, function() -- line: 679
            -- upvalues: FX (copy)
            if FX.Shock.Parent then
                FX.Shock:Emit(1)
            end
        end)
    end

    local TollMist = FX.TollMist
    local v39 = 26 * p22
    local Tier = FX.Tier

    if not (v39 <= 0) then
        TollMist:Emit((math.max(1, (math.floor(v39 * Tier + 0.5)))))
    end

    local Strike = FX.Strike
    local v42 = 30 * p22
    local Tier2 = FX.Tier

    if not (v42 <= 0) then
        Strike:Emit((math.max(1, (math.floor(v42 * Tier2 + 0.5)))))
    end

    local Spirits = FX.Spirits
    local v45 = 34 * p22
    local Tier3 = FX.Tier

    if v45 <= 0 then
        return
    end

    Spirits:Emit((math.max(1, (math.floor(v45 * Tier3 + 0.5)))))
end

function t1.Breath(p23, p24) -- line: 690
    local FX = p23.FX
    local Breath, Tier = FX.Breath, FX.Tier

    if not (p24 <= 0) then
        Breath:Emit((math.max(1, (math.floor(p24 * Tier + 0.5)))))
    end

    local BreathSouls = FX.BreathSouls
    local v51 = math.ceil(p24 * 0.5)
    local Tier2 = FX.Tier

    if v51 <= 0 then
        return
    end

    BreathSouls:Emit((math.max(1, (math.floor(v51 * Tier2 + 0.5)))))
end

function t1.Spout(p25, p26) -- line: 696
    local FX = p25.FX
    local Spout, Tier = FX.Spout, FX.Tier

    if not (p26 <= 0) then
        Spout:Emit((math.max(1, (math.floor(p26 * Tier + 0.5)))))
    end

    local SpoutSouls = FX.SpoutSouls
    local v57 = math.ceil(p26 * 0.6)
    local Tier2 = FX.Tier

    if v57 <= 0 then
        return
    end

    SpoutSouls:Emit((math.max(1, (math.floor(v57 * Tier2 + 0.5)))))
end

function t1.EyeSnap(p27) -- line: 702
    for _, v60 in ipairs(p27.FX.Eyes) do
        v60.Host.CFrame = CFrame.new(v60.Part.Position)
        v60.Glow:Emit(3)
    end
end

function t1.PoseBell(p28, p29, p30, p31) -- line: 711
    -- upvalues: t6 (copy)
    local Bell = p28.FX.Bell
    local Root = p28.Root
    local Bell2 = p28.Rig.Points.Bell

    if not Root or not Bell2 or p29 <= 0.01 and Bell.Shown <= 0.01 then
        return
    end

    Bell.Shown = p29

    local v61 = p28.ModelScale or 1
    local v62 = Root * CFrame.new(Bell2 * v61) * CFrame.Angles(0, 0, p30)
    local v63 = table.create(#Bell.Parts)

    for v64, v65 in ipairs(Bell.Offsets) do
        local v66 = v65.Drop * t6.Scale
        local v67 = Bell.Parts[v64]

        if v64 == #Bell.Parts then
            v63[v64] = v62 * CFrame.Angles(0, 0, p30 * 0.6) * CFrame.new(0, -v66 * v61, 0)
        else
            v63[v64] = v62 * CFrame.new(0, -v66 * v61, 0)
        end

        local v68 = 1 - p29 * (if v64 == 1 or v64 == #Bell.Parts then 0.7 else 0.62)

        if math.abs(v67.Transparency - v68) > 0.02 then
            v67.Transparency = v68
        end
    end

    workspace:BulkMoveTo(Bell.Parts, v63, Enum.BulkMoveMode.FireCFrameChanged)
    Bell.Light.Brightness = t6.Light.Brightness * p31 * p29

    local Glow = Bell.Glow

    if p29 > 0.05 then
        Glow.Rate = p29 * 3
    else
        Glow.Rate = 0
    end
end

function t1.Step(p32, p33, p34) -- line: 744
    -- upvalues: t1 (copy), t4 (copy)
    local FX = p32.FX
    local v70 = t1.Tier()

    FX.Tier = v70

    local Root, WaterY = p32.Root, p32.WaterY
    local v71 = p32.ModelScale or 1
    local v72 = p33.Flames or 0

    for v73, v74 in ipairs(FX.Flames) do
        local v75 = if type(v72) == "table" then v72[v73] or 0 else v72

        v74.Fire.Rate = t4.Flame * v75 * v70
        v74.Glow.Rate = t4.SpireGlow * v75
    end

    if Root then
        local v76 = p33.Spirits or 0

        if v76 > 0 or FX.SpiritsOn then
            FX.SpiritPart.CFrame = Root * CFrame.new(Vector3.new(0, 34, -30) * v71)
            FX.SpiritPart.Size = Vector3.new(60, 40, 110) * v71
        end

        FX.SpiritsOn = v76 > 0
        FX.Spirits.Rate = t4.Spirits * v76 * v70

        local v77 = p33.Shadow or 0
        local v78 = Root.LookVector * Vector3.new(1, 0, 1)
        local v79 = if v78.Magnitude > 0.001 then v78.Unit else Vector3.new(0, 0, -1)
        local RootPosition = Root.Position

        for _, v80 in ipairs(FX.Shadows) do
            if v77 > 0 then
                local v81 = RootPosition + v79 * (-v80.Along * v71)

                v80.Part.CFrame = CFrame.new(v81.X, WaterY + 0.3, v81.Z)
            end

            v80.Emitter.Rate = t4.Shadow * v77
        end

        local v82 = p33.DeepGlow or 0

        for _, v83 in ipairs(FX.Deep) do
            if v82 > 0 then
                local v84 = Root * (v83.Point * v71)

                v83.Part.CFrame = CFrame.new(v84.X, WaterY + 2.2, v84.Z)
            end

            v83.Emitter.Rate = t4.DeepGlow * v82
            v83.Souls.Rate = t4.DeepSouls * v82 * v70
        end

        local v85 = p33.Pour or 0

        if v85 > 0 then
            FX.PourPart.CFrame = Root * CFrame.new(Vector3.new(0, 22, -40) * v71)
            FX.PourPart.Size = Vector3.new(62, 6, 190) * v71
        end

        FX.Pour.Rate = t4.Pour * v85 * v70
        FX.PourMist.Rate = t4.PourMist * v85 * v70
    end

    FX.Fog.Rate = t4.Fog * (p33.Fog or 0) * v70

    if p34 then
        FX.WakePart.CFrame = CFrame.new(p34)
    end

    local v86 = p34 and p33.Wake or 0

    FX.Foam.Rate = t4.Wake * v86 * v70
    FX.Spray.Rate = t4.Wake * 0.8 * v86 * v70
    FX.Bubbles.Rate = t4.Bubbles * (p33.Bubbles or 0) * v70
    FX.Breath.Rate = t4.Breath * (p33.Breath or 0) * v70

    for _, v87 in ipairs(FX.Lanterns) do
        v87.Rate = t4.Lantern * (p33.Lantern or 0)
    end

    local v88 = p33.EyeGlow or 0

    for _, v89 in ipairs(FX.Eyes) do
        if v88 > 0 then
            v89.Host.CFrame = CFrame.new(v89.Part.Position)
        end

        v89.Glow.Rate = t4.EyeGlow * v88
    end

    local v92 = math.max(p33.Ghost or 0, p33.Rim or 0)
    local Highlight = FX.Highlight

    if v92 > 0.02 then
        Highlight.Enabled = true
        Highlight.FillTransparency = 1 - v92 * 0.32
        Highlight.OutlineTransparency = 1 - v92 * 0.75
    elseif Highlight.Enabled then
        Highlight.Enabled = false
    end
end

function t1.Release(p35, p36) -- line: 832
    -- upvalues: Debris (copy)
    local FX = p35.FX

    if not FX then
        return
    end

    for _, descendant in ipairs(FX.Folder:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Rate = 0
        end
    end

    for _, v93 in ipairs(p35.Rig and p35.Rig.Pieces or {}) do
        for _, child in ipairs(v93.Part:GetChildren()) do
            if child:IsA("Attachment") then
                for _, child in ipairs(child:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child.Rate = 0
                    end
                end
            end
        end
    end

    FX.Highlight.Enabled = false

    if FX.Bell.Light then
        FX.Bell.Light.Brightness = 0
    end

    if p36 then
        FX.Folder:Destroy()
    else
        Debris:AddItem(FX.Folder, 15)
    end
end

return t1
