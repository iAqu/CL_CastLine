-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local Procedural = require(game:GetService("ReplicatedStorage").Shared.Modules.VFX.Procedural)
local Numbers, Emitter = Procedural.Numbers, Procedural.Emitter
local t2 = {
    Ember = "rbxassetid://112948575743023",
    Glow = "rbxassetid://115477331088510",
    Soft = "rbxassetid://5076152048",
    Wisp = "rbxassetid://6490035152",
    Bat = "rbxassetid://77635974228030",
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
    Candle = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 226, 140)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 150, 40)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 70, 20))
    }),
    Ghost = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(214, 255, 150)),
        ColorSequenceKeypoint.new(0.45, Color3.fromRGB(120, 245, 80)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 140, 70))
    }),
    Fog = ColorSequence.new(Color3.fromRGB(118, 96, 150), Color3.fromRGB(86, 74, 118)),
    Water = ColorSequence.new(Color3.fromRGB(235, 250, 255), Color3.fromRGB(175, 225, 255)),
    Bat = ColorSequence.new(Color3.fromRGB(24, 16, 32)),
    Smoke = ColorSequence.new(Color3.fromRGB(70, 62, 80), Color3.fromRGB(40, 36, 48))
}

t1.Color = t3

local t4 = {
    Embers = 7,
    Halo = 2.2,
    DeepGlow = 3,
    Wisps = 9,
    Fog = 7,
    Wake = 22,
    Bubbles = 14,
    BatStream = 34,
    Ripple = 1.6,
    EyeGlow = 9,
    EyeWisps = 12,
    LanternGlow = 6
}

t1.Rate = t4

local t5 = {
    High = 1,
    Medium = 0.6,
    Low = 0.35
}

t1.Numbers = Numbers
t1.Emitter = Emitter

function t1.Ghost(p1, p2, p3) -- line: 75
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

function t1.Tier() -- line: 91
    -- upvalues: Players (copy), t5 (copy)
    local LocalPlayer = Players.LocalPlayer

    return LocalPlayer and t5[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1
end

local function splashSet(p4) -- line: 97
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

function t1.Build(p5) -- line: 162
    -- upvalues: Numbers (copy), Emitter (copy), t1 (copy), t2 (copy), t3 (copy), splashSet (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = "JackEventFX"

    local Rig = p5.Rig
    local t6 = {
        NextPool = 1,
        Folder = Folder,
        Tier = t1.Tier(),
        Pools = {}
    }
    local Part = Rig.Lure.Part
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "JackLantern"
    Attachment.Parent = Part
    t6.LureAttach = Attachment
    t6.Embers = Emitter(Attachment, {
        Acceleration = Vector3.new(0, 9, 0),
        Drag = 0.8,
        Texture = t2.Ember,
        Color = t3.Candle,
        Size = Numbers(0, 0.9, 0.5, 1.4, 1, 0),
        Transparency = Numbers(0, 0.2, 0.7, 0.35, 1, 1),
        Lifetime = NumberRange.new(1.4, 2.4),
        Speed = NumberRange.new(4, 9),
        SpreadAngle = Vector2.new(35, 35),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-90, 90),
        EmissionDirection = Enum.NormalId.Top
    })
    t6.Halo = Emitter(Attachment, {
        LockedToPart = true,
        ZOffset = -2,
        Texture = t2.Soft,
        Color = ColorSequence.new(Color3.fromRGB(255, 150, 50)),
        Size = Numbers(0, 20, 0.5, 26, 1, 20),
        Transparency = Numbers(0, 1, 0.3, 0.72, 0.7, 0.75, 1, 1),
        Lifetime = NumberRange.new(0.9, 1.3),
        Speed = NumberRange.new(0)
    })
    t6.Eyes = {}

    for v1, v2 in ipairs(Rig.Eyes or {}) do
        local v3 = "JackEyeGlow" .. v1
        local Part = Instance.new("Part")

        Part.Name = v3
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(1, 1, 1)
        Part.CFrame = CFrame.new(0, -5000, 0)
        Part.Parent = Folder
        t6.Eyes[v1] = {
            Part = v2.Part,
            Host = Part,
            Glow = Emitter(Part, {
                LockedToPart = true,
                ZOffset = 1.5,
                Texture = t2.Glow,
                Color = ColorSequence.new(Color3.fromRGB(175, 255, 120), Color3.fromRGB(90, 230, 80)),
                Size = Numbers(0, 8, 0.4, 12, 1, 9),
                Transparency = Numbers(0, 1, 0.15, 0.25, 0.6, 0.35, 1, 1),
                Lifetime = NumberRange.new(0.45, 0.9),
                Speed = NumberRange.new(0),
                Rotation = NumberRange.new(0, 360)
            }),
            Wisps = Emitter(Part, {
                Acceleration = Vector3.new(0, 5, 0),
                Drag = 0.6,
                Texture = t2.Fire,
                Color = t3.Ghost,
                Size = Numbers(0, 0.5, 0.3, 1.4, 1, 0),
                Transparency = Numbers(0, 0.3, 0.7, 0.5, 1, 1),
                Lifetime = NumberRange.new(0.6, 1.1),
                Speed = NumberRange.new(2, 5),
                SpreadAngle = Vector2.new(25, 25),
                Rotation = NumberRange.new(-20, 20),
                RotSpeed = NumberRange.new(-40, 40),
                EmissionDirection = Enum.NormalId.Top
            })
        }
    end

    local Part2 = Instance.new("Part")

    Part2.Name = "JackLanternGlow"
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Transparency = 1
    Part2.Size = Vector3.new(1, 1, 1)
    Part2.CFrame = CFrame.new(0, -5000, 0)
    Part2.Parent = Folder
    t6.LanternHost = Part2
    t6.LanternGlow = Emitter(Part2, {
        LockedToPart = true,
        ZOffset = -1,
        Texture = t2.Glow,
        Color = ColorSequence.new(Color3.fromRGB(255, 196, 96), Color3.fromRGB(255, 130, 40)),
        Size = Numbers(0, 8, 0.45, 12, 1, 9),
        Transparency = Numbers(0, 1, 0.2, 0.35, 0.65, 0.45, 1, 1),
        Lifetime = NumberRange.new(0.5, 0.95),
        Speed = NumberRange.new(0),
        Rotation = NumberRange.new(0, 360)
    })

    local Part3 = Instance.new("Part")

    Part3.Name = "JackDeepGlow"
    Part3.Anchored = true
    Part3.CanCollide = false
    Part3.CanQuery = false
    Part3.CanTouch = false
    Part3.CastShadow = false
    Part3.Transparency = 1
    Part3.Size = Vector3.new(4, 4, 4)
    Part3.CFrame = CFrame.new(0, -5000, 0)
    Part3.Parent = Folder
    t6.DeepPart = Part3
    t6.DeepGlow = Emitter(Part3, {
        LockedToPart = true,
        Texture = t2.Glow,
        Color = ColorSequence.new(Color3.fromRGB(255, 160, 60)),
        Size = Numbers(0, 40, 0.5, 58, 1, 44),
        Transparency = Numbers(0, 1, 0.3, 0.45, 0.7, 0.5, 1, 1),
        Lifetime = NumberRange.new(1, 1.4),
        Speed = NumberRange.new(0)
    })

    local Part4 = Instance.new("Part")

    Part4.Name = "JackLanternRipple"
    Part4.Anchored = true
    Part4.CanCollide = false
    Part4.CanQuery = false
    Part4.CanTouch = false
    Part4.CastShadow = false
    Part4.Transparency = 1
    Part4.Size = Vector3.new(4, 0.2, 4)
    Part4.CFrame = CFrame.new(0, -5000, 0)
    Part4.Parent = Folder
    t6.RipplePart = Part4
    t6.Ripple = Emitter(Part4, {
        LightEmission = 0.4,
        LightInfluence = 0.5,
        Texture = t2.Ripple,
        Color = t3.Water,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Size = Numbers(0, 3, 1, 24),
        Transparency = Numbers(0, 0.5, 0.6, 0.75, 1, 1),
        Lifetime = NumberRange.new(1.6, 2.4),
        Rotation = NumberRange.new(0, 360)
    })

    local Part5 = Instance.new("Part")

    Part5.Name = "JackStalkRipple"
    Part5.Anchored = true
    Part5.CanCollide = false
    Part5.CanQuery = false
    Part5.CanTouch = false
    Part5.CastShadow = false
    Part5.Transparency = 1
    Part5.Size = Vector3.new(2, 0.2, 2)
    Part5.CFrame = CFrame.new(0, -5000, 0)
    Part5.Parent = Folder
    t6.StalkRipplePart = Part5
    t6.StalkRipple = Emitter(Part5, {
        LightEmission = 0.4,
        LightInfluence = 0.5,
        Texture = t2.Ripple,
        Color = t3.Water,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Size = Numbers(0, 2, 1, 16),
        Transparency = Numbers(0, 0.45, 0.6, 0.75, 1, 1),
        Lifetime = NumberRange.new(1.4, 2),
        Rotation = NumberRange.new(0, 360)
    })

    local Part6 = Instance.new("Part")

    Part6.Name = "JackWisps"
    Part6.Anchored = true
    Part6.CanCollide = false
    Part6.CanQuery = false
    Part6.CanTouch = false
    Part6.CastShadow = false
    Part6.Transparency = 1
    Part6.Size = Vector3.new(70, 70, 70)
    Part6.CFrame = CFrame.new(0, -5000, 0)
    Part6.Parent = Folder
    t6.WispPart = Part6
    t6.Wisps = Emitter(Part6, {
        Drag = 0.4,
        Texture = t2.Wisp,
        Color = t3.Candle,
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
        Size = Numbers(0, 0, 0.2, 1.6, 0.8, 1.1, 1, 0),
        Transparency = Numbers(0, 1, 0.2, 0.2, 0.85, 0.3, 1, 1),
        Lifetime = NumberRange.new(2.2, 3.2),
        Speed = NumberRange.new(9, 16),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-40, 40)
    })

    local Part7 = Instance.new("Part")

    Part7.Name = "JackFog"
    Part7.Anchored = true
    Part7.CanCollide = false
    Part7.CanQuery = false
    Part7.CanTouch = false
    Part7.CastShadow = false
    Part7.Transparency = 1
    Part7.Size = Vector3.new(120, 2, 120)
    Part7.CFrame = CFrame.new(0, -5000, 0)
    Part7.Parent = Folder
    Part7.CFrame = CFrame.new(p5.Post + Vector3.new(0, 4, 0))
    t6.FogPart = Part7
    t6.Fog = Emitter(Part7, {
        Drag = 0.25,
        Acceleration = Vector3.new(0, 0.4, 0),
        LightEmission = 0.08,
        LightInfluence = 0.5,
        Texture = t2.Smoke,
        Color = t3.Fog,
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
        Size = Numbers(0, 22, 0.5, 44, 1, 58),
        Transparency = Numbers(0, 1, 0.25, 0.8, 0.75, 0.84, 1, 1),
        Lifetime = NumberRange.new(10, 14),
        Speed = NumberRange.new(6, 13),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-8, 8)
    })

    local Part8

    for _, v4 in ipairs(Rig.Pieces) do
        if v4.Role == "Head" then
            Part8 = v4.Part
            break
        end
    end

    assert(Part8, "jack_fx_no_head")

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Name = "JackMouth"

    local v5 = CFrame.new(0, -36, -70) * CFrame.Angles(0.6108652381980153, 0, 0)

    Attachment2.CFrame = Part8.CFrame:ToObjectSpace(p5.RestRoot * v5)
    Attachment2.Parent = Part8
    t6.Mouth = Attachment2
    t6.Bats = Emitter(Attachment2, {
        FlipbookStartRandom = true,
        LightEmission = 0,
        Drag = 0.7,
        Acceleration = Vector3.new(0, 7, 0),
        Texture = t2.Bat,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
        FlipbookMode = Enum.ParticleFlipbookMode.Loop,
        FlipbookFramerate = NumberRange.new(10, 15),
        Color = t3.Bat,
        Size = Numbers(0, 3.5, 0.15, 6.5, 1, 5.5),
        Transparency = Numbers(0, 1, 0.06, 0.05, 0.85, 0.1, 1, 1),
        Lifetime = NumberRange.new(2.6, 4.2),
        Speed = NumberRange.new(55, 95),
        SpreadAngle = Vector2.new(40, 40),
        EmissionDirection = Enum.NormalId.Front
    })
    t6.Breath = Emitter(Attachment2, {
        LightEmission = 0.35,
        Drag = 1.4,
        Texture = t2.Smoke,
        Color = t3.Ghost,
        Size = Numbers(0, 6, 1, 26),
        Transparency = Numbers(0, 0.45, 1, 1),
        Lifetime = NumberRange.new(1.2, 2),
        Speed = NumberRange.new(20, 40),
        SpreadAngle = Vector2.new(25, 25),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-60, 60),
        EmissionDirection = Enum.NormalId.Front
    })
    t6.MouthEmbers = Emitter(Attachment2, {
        Drag = 1.6,
        Acceleration = Vector3.new(0, 12, 0),
        Texture = t2.Ember,
        Color = t3.Ghost,
        Size = Numbers(0, 1.6, 1, 0),
        Transparency = Numbers(0, 0.1, 1, 1),
        Lifetime = NumberRange.new(1, 1.8),
        Speed = NumberRange.new(30, 70),
        SpreadAngle = Vector2.new(50, 50),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-200, 200),
        EmissionDirection = Enum.NormalId.Front
    })

    local Part9 = Instance.new("Part")

    Part9.Name = "JackWake"
    Part9.Anchored = true
    Part9.CanCollide = false
    Part9.CanQuery = false
    Part9.CanTouch = false
    Part9.CastShadow = false
    Part9.Transparency = 1
    Part9.Size = Vector3.new(60, 1, 60)
    Part9.CFrame = CFrame.new(0, -5000, 0)
    Part9.Parent = Folder
    t6.WakePart = Part9
    t6.Foam = Emitter(Part9, {
        LightEmission = 0.3,
        LightInfluence = 0.6,
        Texture = t2.Foam,
        Color = t3.Water,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Size = Numbers(0, 8, 1, 22),
        Transparency = Numbers(0, 0.35, 1, 1),
        Lifetime = NumberRange.new(2.4, 3.6),
        Rotation = NumberRange.new(0, 360)
    })
    t6.Spray = Emitter(Part9, {
        LightEmission = 0.4,
        LightInfluence = 0.5,
        Acceleration = Vector3.new(0, -70, 0),
        Texture = t2.Droplet,
        Color = t3.Water,
        Size = Numbers(0, 1.2, 1, 0.4),
        Transparency = Numbers(0, 0.2, 1, 1),
        Lifetime = NumberRange.new(0.7, 1.2),
        Speed = NumberRange.new(14, 28),
        SpreadAngle = Vector2.new(40, 40),
        EmissionDirection = Enum.NormalId.Top
    })

    local Attachment3 = Instance.new("Attachment")

    Attachment3.Name = "JackBubbles"
    Attachment3.CFrame = Part8.CFrame:ToObjectSpace(p5.RestRoot * CFrame.new(0, 10, -60))
    Attachment3.Parent = Part8
    t6.Bubbles = Emitter(Attachment3, {
        Acceleration = Vector3.new(0, 14, 0),
        Texture = t2.Bubble,
        Color = t3.Water,
        Size = Numbers(0, 0.8, 1, 2.4),
        Transparency = Numbers(0, 0.3, 1, 1),
        Lifetime = NumberRange.new(1.6, 2.6),
        Speed = NumberRange.new(4, 10),
        SpreadAngle = Vector2.new(180, 180)
    })

    local Part10 = Instance.new("Part")

    Part10.Name = "JackSlam"
    Part10.Anchored = true
    Part10.CanCollide = false
    Part10.CanQuery = false
    Part10.CanTouch = false
    Part10.CastShadow = false
    Part10.Transparency = 1
    Part10.Size = Vector3.new(30, 1, 30)
    Part10.CFrame = CFrame.new(0, -5000, 0)
    Part10.Parent = Folder
    t6.SlamPart = Part10
    t6.GhostFire = Emitter(Part10, {
        Drag = 1.7,
        Acceleration = Vector3.new(0, 16, 0),
        Texture = t2.Fire,
        Color = t3.Ghost,
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
        Size = Numbers(0, 3, 0.25, 9, 1, 0),
        Transparency = Numbers(0, 0.15, 0.7, 0.35, 1, 1),
        Lifetime = NumberRange.new(1.1, 1.9),
        Speed = NumberRange.new(55, 95),
        Rotation = NumberRange.new(-20, 20),
        RotSpeed = NumberRange.new(-40, 40)
    })
    t6.Shock = Emitter(Part10, {
        LightEmission = 0.6,
        Texture = t2.Ripple,
        Color = ColorSequence.new(Color3.fromRGB(190, 255, 150)),
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Size = Numbers(0, 16, 1, 240),
        Transparency = Numbers(0, 0.2, 0.6, 0.55, 1, 1),
        Lifetime = NumberRange.new(1.5, 1.7)
    })
    t6.Snuff = Emitter(Attachment, {
        LightEmission = 0,
        LightInfluence = 0.6,
        Acceleration = Vector3.new(0, 6, 0),
        Drag = 0.8,
        Texture = t2.Smoke,
        Color = t3.Smoke,
        Size = Numbers(0, 4, 1, 16),
        Transparency = Numbers(0, 0.3, 1, 1),
        Lifetime = NumberRange.new(1.6, 2.4),
        Speed = NumberRange.new(4, 10),
        SpreadAngle = Vector2.new(30, 30),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-30, 30),
        EmissionDirection = Enum.NormalId.Top
    })

    for i = 1, 3 do
        local Pools = t6.Pools
        local v6 = "JackSplash" .. i
        local Part = Instance.new("Part")

        Part.Name = v6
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

    Folder.Parent = workspace

    return t6
end

function t1.Emit(p6, p7, p8) -- line: 506
    if p7 <= 0 then
        return
    end

    p6:Emit((math.max(1, (math.floor(p7 * p8 + 0.5)))))
end

function t1.Splash(p9, p10, p11) -- line: 515
    -- upvalues: Numbers (copy)
    local FX = p9.FX
    local v10 = FX.Pools[FX.NextPool]

    FX.NextPool = FX.NextPool % #FX.Pools + 1
    v10.Host.CFrame = CFrame.new(p10)
    v10.Host.Size = Vector3.new(p11 * 14 + 8, 1, p11 * 14 + 8)

    local v13 = math.max(1, p11)
    local v14 = math.sqrt(v13)

    v10.Sheets.Size = Numbers(0, v13 * 6, 0.35, v13 * 16, 1, v13 * 10)
    v10.Sheets.Speed = NumberRange.new(v14 * 40, v14 * 85)
    v10.Sheets.Transparency = Numbers(0, v13 > 1 and 0.05 or 0.15, 0.6, 0.35, 1, 1)
    v10.Mist.Size = Numbers(0, v13 * 14, 1, v13 * 36)
    v10.Droplets.Size = Numbers(0, v14 * 1.6, 1, v14 * 0.6)

    local Tier = FX.Tier
    local Sheets = v10.Sheets
    local v15 = p11 * 10

    if not (v15 <= 0) then
        Sheets:Emit((math.max(1, (math.floor(v15 * Tier + 0.5)))))
    end

    local Droplets = v10.Droplets
    local v18 = p11 * 26

    if not (v18 <= 0) then
        Droplets:Emit((math.max(1, (math.floor(v18 * Tier + 0.5)))))
    end

    local Mist = v10.Mist
    local v21 = p11 * 6

    if not (v21 <= 0) then
        Mist:Emit((math.max(1, (math.floor(v21 * Tier + 0.5)))))
    end

    local Ring = v10.Ring
    local v24 = if p11 >= 0.8 then 2 else 1

    if v24 <= 0 then
        return
    end

    Ring:Emit((math.max(1, (math.floor(v24 * 1 + 0.5)))))
end

function t1.Slam(p12, p13, p14) -- line: 539
    local FX = p12.FX

    p14 = p14 or 1
    FX.SlamPart.CFrame = CFrame.new(p13.X, p13.Y + 1, p13.Z)

    local GhostFire = FX.GhostFire
    local v28 = 70 * p14
    local Tier = FX.Tier

    if not (v28 <= 0) then
        GhostFire:Emit((math.max(1, (math.floor(v28 * Tier + 0.5)))))
    end

    FX.Shock:Emit(1)

    if not (p14 < 1) then
        task.delay(0.12, function() -- line: 548
            -- upvalues: FX (copy)
            if FX.Shock.Parent then
                FX.Shock:Emit(1)
            end
        end)
    end
end

function t1.Bats(p15, p16, p17) -- line: 556
    -- upvalues: t4 (copy)
    local FX = p15.FX
    local Bats, Tier = FX.Bats, FX.Tier

    if not (p16 <= 0) then
        Bats:Emit((math.max(1, (math.floor(p16 * Tier + 0.5)))))
    end

    if not (p17 > 0) then
        return
    end

    FX.Bats.Rate = t4.BatStream * FX.Tier

    local t7 = {}

    FX.BatToken = t7
    task.delay(p17, function() -- line: 563
        -- upvalues: FX (copy), t7 (copy)
        if FX.BatToken == t7 and FX.Bats.Parent then
            FX.Bats.Rate = 0
        end
    end)
end

function t1.Breath(p18, p19) -- line: 571
    local FX = p18.FX
    local Breath, Tier = FX.Breath, FX.Tier

    if not (p19 <= 0) then
        Breath:Emit((math.max(1, (math.floor(p19 * Tier + 0.5)))))
    end

    local MouthEmbers = FX.MouthEmbers
    local v35 = p19 * 2
    local Tier2 = FX.Tier

    if v35 <= 0 then
        return
    end

    MouthEmbers:Emit((math.max(1, (math.floor(v35 * Tier2 + 0.5)))))
end

function t1.EyeSnap(p20) -- line: 578
    for _, v38 in ipairs(p20.FX.Eyes) do
        v38.Host.CFrame = CFrame.new(v38.Part.Position)
        v38.Glow:Emit(3)
    end
end

function t1.Step(p21, p22, p23) -- line: 587
    -- upvalues: t1 (copy), t4 (copy)
    local FX = p21.FX
    local v39 = t1.Tier()

    FX.Tier = v39

    local LureWorld = p21.LureWorld

    if LureWorld then
        FX.DeepPart.CFrame = CFrame.new(LureWorld)
        FX.WispPart.CFrame = CFrame.new(LureWorld)
        FX.RipplePart.CFrame = CFrame.new(LureWorld.X, p21.WaterY + 0.15, LureWorld.Z)
    end

    FX.Ripple.Rate = t4.Ripple * (p22.Ripple or 0)

    local StalkWater = p21.StalkWater

    if StalkWater then
        FX.StalkRipplePart.CFrame = CFrame.new(StalkWater.X, p21.WaterY + 0.15, StalkWater.Z)
    end

    local StalkRipple = FX.StalkRipple

    if StalkWater then
        StalkRipple.Rate = t4.Ripple
    else
        StalkRipple.Rate = 0
    end

    if p23 then
        FX.WakePart.CFrame = CFrame.new(p23)
    end

    FX.Embers.Rate = t4.Embers * (p22.Embers or 0) * v39
    FX.Halo.Rate = t4.Halo * (p22.Halo or 0)
    FX.DeepGlow.Rate = t4.DeepGlow * (p22.DeepGlow or 0)
    FX.Wisps.Rate = t4.Wisps * (p22.Wisps or 0) * v39
    FX.Fog.Rate = t4.Fog * (p22.Fog or 0) * v39

    local v40 = p23 and p22.Wake or 0

    FX.Foam.Rate = t4.Wake * v40 * v39
    FX.Spray.Rate = t4.Wake * 0.8 * v40 * v39
    FX.Bubbles.Rate = t4.Bubbles * (p22.Bubbles or 0) * v39

    local v41 = p22.LanternGlow or 0

    if LureWorld and v41 > 0 then
        FX.LanternHost.CFrame = CFrame.new(LureWorld)
    end

    FX.LanternGlow.Rate = t4.LanternGlow * v41

    local v42 = p22.EyeGlow or 0
    local v43 = p22.EyeWisps or 0

    for _, v44 in ipairs(FX.Eyes) do
        if v42 > 0 or v43 > 0 then
            v44.Host.CFrame = CFrame.new(v44.Part.Position)
        end

        v44.Glow.Rate = t4.EyeGlow * v42
        v44.Wisps.Rate = t4.EyeWisps * v43 * v39
    end
end

function t1.Release(p24, p25) -- line: 632
    -- upvalues: Debris (copy)
    local FX = p24.FX

    if not FX then
        return
    end

    for _, descendant in ipairs(FX.Folder:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Rate = 0
        end
    end

    local Bats, Embers, Halo, Bubbles = FX.Bats, FX.Embers, FX.Halo, FX.Bubbles

    Bats.Rate = 0
    Embers.Rate = 0
    Halo.Rate = 0
    Bubbles.Rate = 0

    if p25 then
        FX.Folder:Destroy()
    else
        Debris:AddItem(FX.Folder, 15)
    end
end

return t1
