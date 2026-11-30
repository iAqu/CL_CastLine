-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ContentProvider = game:GetService("ContentProvider")
local Procedural = require(game:GetService("ReplicatedStorage").Shared.Modules.VFX.Procedural)
local Numbers, Sequence, Emitter = Procedural.Numbers, Procedural.Sequence, Procedural.Emitter
local _ = {
    Glow = "rbxassetid://115477331088510",
    Soft = "rbxassetid://5076152048",
    Wisp = "rbxassetid://6490035152",
    Droplet = "rbxassetid://16865903588",
    Foam = "rbxassetid://104813428933603",
    Ripple = "rbxassetid://81118633430849",
    Crown = "rbxassetid://89947826076519",
    Chunk = "rbxassetid://125688150633460"
}
local t2 = {
    Tide = ColorSequence.new(Color3.fromRGB(190, 240, 255), Color3.fromRGB(63, 169, 255)),
    Core = ColorSequence.new(Color3.fromRGB(240, 252, 255)),
    Gold = ColorSequence.new(Color3.fromRGB(255, 244, 190), Color3.fromRGB(255, 196, 70)),
    Water = ColorSequence.new(Color3.fromRGB(235, 250, 255), Color3.fromRGB(175, 225, 255)),
    Foam = ColorSequence.new(Color3.fromRGB(240, 249, 255))
}
local t3 = {
    High = 1,
    Medium = 0.6,
    Low = 0.35
}
local t1 = {}

t1.BEAM = {
    Width = 64,
    CoreWidth = 26,
    SkyReach = 900,
    Light = 4,
    LightRange = 60,
    Pulse = 0.05,
    PulseRate = 16
}
t1.TUBE = {
    Width = 46,
    CoreWidth = 22,
    Glass = 0.45,
    CoreGlass = 0.05,
    Tide = Color3.fromRGB(70, 180, 255),
    Gold = Color3.fromRGB(255, 170, 40),
    Core = Color3.fromRGB(235, 250, 255)
}
t1.RATE = {
    MouthGlow = 3,
    Gather = 46,
    Mist = 18,
    Ring = 4,
    Spray = 40,
    Steam = 9,
    Wake = 7,
    Froth = 16
}
t1.SPLASH = {
    Radius = 85,
    MinSpeed = 28,
    WakeSpeed = 12,
    Crowns = 2,
    CrownBase = 20,
    CrownPerSpeed = 0.8,
    CrownMin = 36,
    CrownMax = 200,
    CrownLight = 0.2,
    SkirtScale = 1.35,
    SkirtGlass = 0.3,
    EntryBoost = 1.4,
    FoamPatch = 3,
    PerSpeed = 0.045,
    MaxCount = 12,
    BaseSpeed = 45,
    SpeedLow = 0.3,
    SpeedHigh = 0.55,
    Gravity = 120,
    Carry = 0.25,
    MaxCarry = 60,
    DropShare = 2,
    EchoDelay = 0.22,
    BurstCrown = 90,
    BurstShare = 0.2
}
t1.SPOUT = {
    Every = 9.5,
    Count = 14
}
t1.BURST = {
    Bite = 26,
    Slap = 30,
    Muzzle = 5,
    Sky = 70
}
t1.ORB = {
    Pool = 6,
    Seconds = 1.4,
    Size = 3,
    PearlSize = 5,
    Arc = 40
}

local t4 = {
    "Neck",
    "Spine3",
    "TailJoint2"
}

local function ghost(p1, p2) -- line: 41
    local Part = Instance.new("Part")

    Part.Name = p1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(4, 1, 4)
    Part.CFrame = CFrame.new(0, -5000, 0)
    Part.Parent = p2

    return Part
end

local function beam(p3, p4, p5, p6, p7, p8) -- line: 56
    local Beam = Instance.new("Beam")

    Beam.Name = p3
    Beam.Attachment0 = p4
    Beam.Attachment1 = p5
    Beam.Color = p6
    Beam.LightEmission = 1
    Beam.LightInfluence = 0
    Beam.FaceCamera = true
    Beam.Segments = 1
    Beam.Width0 = 0
    Beam.Width1 = 0
    Beam.Enabled = false

    if p7 then
        Beam.Texture = p7
        Beam.TextureMode = Enum.TextureMode.Wrap
        Beam.TextureLength = 60
        Beam.TextureSpeed = 3
    end

    Beam.Parent = p8

    return Beam
end

local function tube(p9, p10) -- line: 79
    local Part = Instance.new("Part")

    Part.Name = p9
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(4, 1, 4)
    Part.CFrame = CFrame.new(0, -5000, 0)
    Part.Parent = p10
    Part.Shape = Enum.PartType.Cylinder
    Part.Material = Enum.Material.Neon

    return Part
end

local function stretch(p11, p12, p13, p14, p15, p16) -- line: 86
    if p16 <= 0.01 then
        p11.Transparency = 1
    else
        p11.Size = Vector3.new((p13 - p12).Magnitude, p14 * p16, p14 * p16)
        p11.CFrame = CFrame.lookAt(p12:Lerp(p13, 0.5), p13) * CFrame.Angles(0, 1.5707963267948966, 0)
        p11.Transparency = 1 - (1 - p15) * p16
    end
end

local function crownSize(p17) -- line: 97
    -- upvalues: Sequence (copy)
    return Sequence({
        {
            0,
            p17 * 0.25
        },
        {
            0.16,
            p17 * 1.06,
            p17 * 0.12
        },
        {
            0.32,
            p17,
            p17 * 0.12
        },
        {
            1,
            p17 * 0.9,
            p17 * 0.1
        }
    })
end

local function crown(p18) -- line: 101
    -- upvalues: Numbers (copy), Emitter (copy), t1 (copy), t2 (copy), crownSize (copy)
    return Emitter(p18, {
        Texture = "rbxassetid://89947826076519",
        LightEmission = 0,
        Acceleration = Vector3.new(0, -14, 0),
        Color = t2.Foam,
        LightInfluence = t1.SPLASH.CrownLight,
        Size = crownSize(t1.SPLASH.BurstCrown),
        Transparency = Numbers(0, 0, 0.6, 0.05, 1, 1),
        Lifetime = NumberRange.new(1.1, 1.5),
        Speed = NumberRange.new(2, 6),
        Rotation = NumberRange.new(-7, 7),
        EmissionDirection = Enum.NormalId.Top
    })
end

local function skirt(p19) -- line: 117
    -- upvalues: Numbers (copy), Emitter (copy), t1 (copy), t2 (copy), crownSize (copy)
    return Emitter(p19, {
        Texture = "rbxassetid://89947826076519",
        LightEmission = 0,
        Acceleration = Vector3.new(0, -8, 0),
        Color = t2.Foam,
        LightInfluence = t1.SPLASH.CrownLight,
        Size = crownSize(t1.SPLASH.BurstCrown * t1.SPLASH.SkirtScale),
        Squash = Numbers(0, -0.5, 1, -0.9),
        Transparency = Numbers(0, t1.SPLASH.SkirtGlass, 0.6, t1.SPLASH.SkirtGlass + 0.15, 1, 1),
        Lifetime = NumberRange.new(1.5, 2),
        Speed = NumberRange.new(1, 3),
        Rotation = NumberRange.new(-12, 12),
        EmissionDirection = Enum.NormalId.Top
    })
end

local function chunks(p20) -- line: 134
    -- upvalues: Numbers (copy), Sequence (copy), Emitter (copy), t1 (copy), t2 (copy)
    return Emitter(p20, {
        Texture = "rbxassetid://125688150633460",
        LightEmission = 0,
        Drag = 0.3,
        Color = t2.Foam,
        LightInfluence = t1.SPLASH.CrownLight,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Rotation = NumberRange.new(-90, -90),
        Size = Sequence({
            { 0, 9, 3 },
            { 0.2, 26, 8 },
            { 1, 15, 5 }
        }),
        Transparency = Numbers(0, 0, 0.7, 0.1, 1, 1),
        Lifetime = NumberRange.new(1, 2.2),
        Speed = NumberRange.new(90, 160),
        SpreadAngle = Vector2.new(28, 28),
        Acceleration = Vector3.new(0, -t1.SPLASH.Gravity, 0),
        EmissionDirection = Enum.NormalId.Top
    })
end

local function ripple(p21, p22, p23, p24, p25) -- line: 153
    -- upvalues: Numbers (copy), Emitter (copy), t2 (copy)
    return Emitter(p21, {
        Texture = "rbxassetid://81118633430849",
        LightEmission = 0.3,
        Color = t2.Water,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Rotation = NumberRange.new(0, 360),
        Size = Numbers(0, p22, 1, p23),
        Transparency = if p25 then Numbers(0, 0.1, 0.6, 0.35, 1, 1) else Numbers(0, 0.25, 1, 1),
        Lifetime = NumberRange.new(p24, p24),
        Speed = NumberRange.new(0.01, 0.01),
        EmissionDirection = Enum.NormalId.Top
    })
end

local function froth(p26) -- line: 168
    -- upvalues: Numbers (copy), Emitter (copy), t2 (copy)
    return Emitter(p26, {
        Texture = "rbxassetid://104813428933603",
        LightEmission = 0.2,
        LightInfluence = 0.8,
        Color = t2.Water,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Size = Numbers(0, 40, 1, 130),
        Transparency = Numbers(0, 1, 0.15, 0.45, 1, 1),
        Lifetime = NumberRange.new(3.2, 4.4),
        Speed = NumberRange.new(0.01, 0.01),
        EmissionDirection = Enum.NormalId.Top
    })
end

local function droplets(p27, p28, p29) -- line: 183
    -- upvalues: Numbers (copy), Emitter (copy), t2 (copy)
    return Emitter(p27, {
        Texture = "rbxassetid://16865903588",
        LightEmission = 0.4,
        Acceleration = Vector3.new(0, -110, 0),
        Color = t2.Water,
        Size = Numbers(0, p28, 1, p28 * 0.3),
        Transparency = Numbers(0, 0.1, 0.8, 0.3, 1, 1),
        Lifetime = NumberRange.new(0.9, 1.7),
        Speed = NumberRange.new(p29 * 0.5, p29),
        SpreadAngle = Vector2.new(40, 40),
        EmissionDirection = Enum.NormalId.Top
    })
end

function t1.Tier() -- line: 198
    -- upvalues: Players (copy), t3 (copy)
    local LocalPlayer = Players.LocalPlayer

    return LocalPlayer and t3[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1
end

function t1.Build(p30) -- line: 203
    -- upvalues: ContentProvider (copy), Numbers (copy), Emitter (copy), t1 (copy), t2 (copy), t4 (copy), crown (copy), skirt (copy), chunks (copy), ripple (copy), froth (copy), droplets (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = "RaidEventFX"
    Folder.Parent = p30.Folder

    local Part = Instance.new("Part")

    Part.Name = "Mouth"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(4, 1, 4)
    Part.CFrame = CFrame.new(0, -5000, 0)
    Part.Parent = Folder

    local Part2 = Instance.new("Part")

    Part2.Name = "Target"
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Transparency = 1
    Part2.Size = Vector3.new(4, 1, 4)
    Part2.CFrame = CFrame.new(0, -5000, 0)
    Part2.Parent = Folder

    local Part3 = Instance.new("Part")

    Part3.Name = "Gather"
    Part3.Anchored = true
    Part3.CanCollide = false
    Part3.CanQuery = false
    Part3.CanTouch = false
    Part3.CastShadow = false
    Part3.Transparency = 1
    Part3.Size = Vector3.new(4, 1, 4)
    Part3.CFrame = CFrame.new(0, -5000, 0)
    Part3.Parent = Folder
    Part3.Size = Vector3.new(150, 150, 150)

    local Part4 = Instance.new("Part")

    Part4.Name = "Sky"
    Part4.Anchored = true
    Part4.CanCollide = false
    Part4.CanQuery = false
    Part4.CanTouch = false
    Part4.CastShadow = false
    Part4.Transparency = 1
    Part4.Size = Vector3.new(4, 1, 4)
    Part4.CFrame = CFrame.new(0, -5000, 0)
    Part4.Parent = Folder

    local Part5 = Instance.new("Part")

    Part5.Name = "Spout"
    Part5.Anchored = true
    Part5.CanCollide = false
    Part5.CanQuery = false
    Part5.CanTouch = false
    Part5.CastShadow = false
    Part5.Transparency = 1
    Part5.Size = Vector3.new(4, 1, 4)
    Part5.CFrame = CFrame.new(0, -5000, 0)
    Part5.Parent = Folder

    local Part6 = Instance.new("Part")

    Part6.Name = "Burst"
    Part6.Anchored = true
    Part6.CanCollide = false
    Part6.CanQuery = false
    Part6.CanTouch = false
    Part6.CastShadow = false
    Part6.Transparency = 1
    Part6.Size = Vector3.new(4, 1, 4)
    Part6.CFrame = CFrame.new(0, -5000, 0)
    Part6.Parent = Folder
    Part6.Size = Vector3.new(40, 1, 40)

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Parent = Part2

    local PointLight = Instance.new("PointLight")

    PointLight.Color = Color3.fromRGB(120, 200, 255)
    PointLight.Range = t1.BEAM.LightRange
    PointLight.Brightness = 0
    PointLight.Shadows = false
    PointLight.Parent = Part

    local t7 = {
        Clock = 0,
        Folder = Folder,
        Mouth = Part,
        Target = Part2,
        GatherPart = Part3,
        SkyPart = Part4,
        SpoutPart = Part5,
        BurstPart = Part6,
        Light = PointLight,
        SpoutAt = t1.SPOUT.Every
    }
    local Part7 = Instance.new("Part")

    Part7.Name = "Tube"
    Part7.Anchored = true
    Part7.CanCollide = false
    Part7.CanQuery = false
    Part7.CanTouch = false
    Part7.CastShadow = false
    Part7.Transparency = 1
    Part7.Size = Vector3.new(4, 1, 4)
    Part7.CFrame = CFrame.new(0, -5000, 0)
    Part7.Parent = Folder
    Part7.Shape = Enum.PartType.Cylinder
    Part7.Material = Enum.Material.Neon
    t7.Tube = Part7

    local Part8 = Instance.new("Part")

    Part8.Name = "TubeCore"
    Part8.Anchored = true
    Part8.CanCollide = false
    Part8.CanQuery = false
    Part8.CanTouch = false
    Part8.CastShadow = false
    Part8.Transparency = 1
    Part8.Size = Vector3.new(4, 1, 4)
    Part8.CFrame = CFrame.new(0, -5000, 0)
    Part8.Parent = Folder
    Part8.Shape = Enum.PartType.Cylinder
    Part8.Material = Enum.Material.Neon
    t7.TubeCore = Part8

    local Tide = t2.Tide
    local Beam = Instance.new("Beam")

    Beam.Name = "Outer"
    Beam.Attachment0 = Attachment
    Beam.Attachment1 = Attachment2
    Beam.Color = Tide
    Beam.LightEmission = 1
    Beam.LightInfluence = 0
    Beam.FaceCamera = true
    Beam.Segments = 1
    Beam.Width0 = 0
    Beam.Width1 = 0
    Beam.Enabled = false
    Beam.Texture = "rbxassetid://6490035152"
    Beam.TextureMode = Enum.TextureMode.Wrap
    Beam.TextureLength = 60
    Beam.TextureSpeed = 3
    Beam.Parent = Part
    t7.Outer = Beam

    local Core = t2.Core
    local Beam2 = Instance.new("Beam")

    Beam2.Name = "Core"
    Beam2.Attachment0 = Attachment
    Beam2.Attachment1 = Attachment2
    Beam2.Color = Core
    Beam2.LightEmission = 1
    Beam2.LightInfluence = 0
    Beam2.FaceCamera = true
    Beam2.Segments = 1
    Beam2.Width0 = 0
    Beam2.Width1 = 0
    Beam2.Enabled = false
    Beam2.Parent = Part
    t7.Core = Beam2
    t7.Glow = Emitter(Part, {
        Texture = "rbxassetid://115477331088510",
        LockedToPart = true,
        Color = t2.Tide,
        Size = Numbers(0, 40, 0.5, 70, 1, 40),
        Transparency = Numbers(0, 1, 0.3, 0.55, 1, 1),
        Lifetime = NumberRange.new(1.2, 1.8),
        Speed = NumberRange.new(0, 0)
    })
    t7.Flash = Emitter(Part, {
        Texture = "rbxassetid://115477331088510",
        LightEmission = 1,
        LockedToPart = true,
        Color = t2.Core,
        Size = Numbers(0, 60, 0.25, 260, 1, 320),
        Transparency = Numbers(0, 0.2, 0.3, 0.5, 1, 1),
        Lifetime = NumberRange.new(0.5, 0.8),
        Speed = NumberRange.new(0, 0)
    })
    t7.Gather = Emitter(Part3, {
        Texture = "rbxassetid://115477331088510",
        LightEmission = 1,
        LockedToPart = true,
        Color = t2.Tide,
        Size = Numbers(0, 9, 0.7, 5, 1, 0),
        Transparency = Numbers(0, 1, 0.25, 0.1, 1, 0.2),
        Lifetime = NumberRange.new(0.8, 1),
        Speed = NumberRange.new(70, 80),
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
    })
    t7.Mist = Emitter(Part2, {
        Texture = "rbxassetid://5076152048",
        LightEmission = 0.3,
        Color = t2.Water,
        Size = Numbers(0, 30, 1, 90),
        Transparency = Numbers(0, 1, 0.2, 0.55, 1, 1),
        Lifetime = NumberRange.new(1.4, 2.4),
        Speed = NumberRange.new(14, 34),
        SpreadAngle = Vector2.new(50, 50),
        EmissionDirection = Enum.NormalId.Top
    })
    t7.Steam = Emitter(Part2, {
        Texture = "rbxassetid://5076152048",
        LightEmission = 0.2,
        Color = t2.Core,
        Size = Numbers(0, 26, 1, 120),
        Transparency = Numbers(0, 1, 0.15, 0.6, 1, 1),
        Lifetime = NumberRange.new(3, 4.5),
        Speed = NumberRange.new(6, 14),
        SpreadAngle = Vector2.new(20, 20),
        EmissionDirection = Enum.NormalId.Top
    })
    t7.Ring = ripple(Part2, 20, 170, 1.4)
    t7.Spray = droplets(Part2, 3.2, 90)
    t7.SkyBurst = Emitter(Part4, {
        Texture = "rbxassetid://115477331088510",
        LightEmission = 1,
        Acceleration = Vector3.new(0, -28, 0),
        Drag = 1.4,
        Color = t2.Gold,
        Size = Numbers(0, 16, 0.6, 10, 1, 0),
        Transparency = Numbers(0, 0, 0.7, 0.2, 1, 1),
        Lifetime = NumberRange.new(3, 5),
        Speed = NumberRange.new(60, 220),
        SpreadAngle = Vector2.new(180, 180)
    })
    t7.SpoutJet = Emitter(Part5, {
        Texture = "rbxassetid://5076152048",
        LightEmission = 0.3,
        Acceleration = Vector3.new(0, -60, 0),
        Color = t2.Water,
        Size = Numbers(0, 10, 1, 46),
        Transparency = Numbers(0, 0.3, 0.7, 0.6, 1, 1),
        Lifetime = NumberRange.new(1.4, 2.2),
        Speed = NumberRange.new(70, 120),
        SpreadAngle = Vector2.new(9, 9),
        EmissionDirection = Enum.NormalId.Top
    })
    t7.BurstCrown = crown(Part6)
    t7.BurstChunks = chunks(Part6)
    t7.BurstRing = ripple(Part6, 30, 240, 1.8)
    t7.BurstDrops = droplets(Part6, 4, 120)
    t7.Probes = {}
    t7.Orbs = {}
    t7.Free = {}

    for v4, v5 in ipairs(t4) do
        local v6 = "Probe" .. v5
        local Part = Instance.new("Part")

        Part.Name = v6
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(4, 1, 4)
        Part.CFrame = CFrame.new(0, -5000, 0)
        Part.Parent = Folder
        Part.Size = Vector3.new(90, 1, 90)
        t7.Probes[v4] = {
            Wet = false,
            Height = nil,
            Joint = v5,
            Part = Part,
            Crown = crown(Part),
            Skirt = skirt(Part),
            Chunks = chunks(Part),
            Drops = droplets(Part, 6, 150),
            Ring = ripple(Part, 60, 420, 3, true),
            Froth = froth(Part)
        }
    end

    for i = 1, t1.ORB.Pool do
        local Part = Instance.new("Part")

        Part.Name = "Orb"
        Part.Shape = Enum.PartType.Ball
        Part.Material = Enum.Material.Neon
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(1, 1, 1) * t1.ORB.Size
        Part.CFrame = CFrame.new(0, -5000, 0)

        local Attachment = Instance.new("Attachment")

        Attachment.Position = Vector3.new(0, 0.8, 0)
        Attachment.Parent = Part

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Position = Vector3.new(0, -0.8, 0)
        Attachment2.Parent = Part

        local Trail = Instance.new("Trail")

        Trail.Attachment0 = Attachment
        Trail.Attachment1 = Attachment2
        Trail.Lifetime = 0.4
        Trail.LightEmission = 1
        Trail.Transparency = Numbers(0, 0.3, 1, 1)
        Trail.Enabled = false
        Trail.Parent = Part
        Part.Parent = Folder
        t7.Free[i] = {
            Part = Part,
            Trail = Trail
        }
    end

    task.spawn(function() -- line: 380
        -- upvalues: ContentProvider (copy)
        local function v7() -- line: 381
            -- upvalues: ContentProvider (copy)
            ContentProvider:PreloadAsync({
                "rbxassetid://89947826076519",
                "rbxassetid://125688150633460"
            })
        end

        local ok, result = pcall(v7)

        if not ok then
            warn(string.format("[RaidEvent.FX] splash preload failed: %s", (tostring(result))))
        end
    end)

    return t7
end

function t1.Orb(p31, p32, p33) -- line: 391
    -- upvalues: t1 (copy)
    local FX = p31.FX
    local v8 = table.remove(FX.Free)

    if not v8 then
        return
    end

    local v9 = if p33 then Color3.fromRGB(255, 214, 110) else Color3.fromRGB(120, 210, 255)

    v8.From = p32
    v8.Age = 0
    v8.Part.Color = v9
    v8.Part.Size = Vector3.new(1, 1, 1) * (if p33 then t1.ORB.PearlSize else t1.ORB.Size)
    v8.Part.CFrame = CFrame.new(p32)
    v8.Part.Transparency = 1
    v8.Trail.Color = ColorSequence.new(v9)
    v8.Trail.Enabled = true
    table.insert(FX.Orbs, v8)
end

function t1.Splash(p34, p35, p36) -- line: 409
    -- upvalues: t1 (copy), crownSize (copy)
    local FX, Rig = p34.FX, p34.Rig
    local SPLASH = t1.SPLASH
    local WaterY = p34.WaterY

    for _, v10 in ipairs(FX.Probes) do
        local v11 = Rig:Point(v10.Joint)
        local v12 = v11.Y - WaterY
        local Height = v10.Height
        local v13 = v10.Point or v11

        v10.Height = v12
        v10.Point = v11
        v10.Part.CFrame = CFrame.new(v11.X, WaterY + 0.5, v11.Z)

        if v10.EchoAt and FX.Clock >= v10.EchoAt then
            v10.EchoAt = nil
            v10.Ring:Emit(1)
        end

        if Height == nil or p35 <= 0 then
            v10.Froth.Rate = 0
        else
            local v14 = (v12 - Height) / p35
            local v17 = Vector3.new(v11.X - v13.X, 0, v11.Z - v13.Z).Magnitude / p35

            if v17 > 900 then
                v10.Froth.Rate = 0
            else
                if Height < 0 ~= (v12 < 0) and math.abs(v14) > SPLASH.MinSpeed then
                    local v18 = math.abs(v14) * (if v14 < 0 then SPLASH.EntryBoost else 1)
                    local v22 = math.max(2, (math.floor(math.min(v18 * SPLASH.PerSpeed, SPLASH.MaxCount) * p36)))
                    local v24 = math.min(v17 * SPLASH.Carry, SPLASH.MaxCarry) / math.max(v17, 1)
                    local v26 = math.clamp(SPLASH.CrownBase + v18 * SPLASH.CrownPerSpeed, SPLASH.CrownMin, SPLASH.CrownMax)

                    v10.Crown.Size = crownSize(v26)
                    v10.Crown:Emit((math.max(1, (math.floor(SPLASH.Crowns * p36 + 0.5)))))
                    v10.Skirt.Size = crownSize(v26 * SPLASH.SkirtScale)
                    v10.Skirt:Emit(1)
                    v10.Froth:Emit((math.max(1, (math.floor(SPLASH.FoamPatch * p36)))))
                    v10.Chunks.Speed = NumberRange.new(SPLASH.BaseSpeed + v18 * SPLASH.SpeedLow, SPLASH.BaseSpeed + v18 * SPLASH.SpeedHigh)
                    v10.Chunks.Acceleration = Vector3.new((v11.X - v13.X) / p35 * v24, -SPLASH.Gravity, (v11.Z - v13.Z) / p35 * v24)
                    v10.Chunks:Emit(v22)
                    v10.Drops:Emit((math.floor(v22 * SPLASH.DropShare)))
                    v10.Ring:Emit(1)
                    v10.EchoAt = FX.Clock + SPLASH.EchoDelay
                end

                local v35 = math.abs(v12) < SPLASH.Radius
                local v37 = math.clamp((v17 + math.abs(v14) - SPLASH.WakeSpeed) / 60, 0, 1)
                local Froth = v10.Froth

                if v35 then
                    Froth.Rate = t1.RATE.Froth * v37 * p36
                else
                    Froth.Rate = 0
                end
            end
        end
    end
end

function t1.Step(p37, p38, p39, p40) -- line: 460
    -- upvalues: t1 (copy), t2 (copy), stretch (copy)
    local FX, Rig = p37.FX, p37.Rig
    local BEAM = t1.BEAM
    local v38 = t1.Tier()
    local v39 = Rig:Mouth(p39.Root)
    local LookVector = Rig.MouthFrame.LookVector
    local Beam, Gold = p39.Beam, p39.Gold

    FX.Mouth.CFrame = CFrame.new(v39)
    FX.GatherPart.CFrame = CFrame.new(v39)
    FX.Clock += p38

    local v41 = 1 + BEAM.Pulse * math.sin(FX.Clock * BEAM.PulseRate)
    local v42 = Beam > 0.01
    local v43

    if v42 then
        local v44

        if p39.Aim then
            v44 = true
            FX.Target.CFrame = CFrame.new(p39.Aim)
        else
            v44 = false
            FX.Target.CFrame = CFrame.new(v39 + LookVector * BEAM.SkyReach)
        end

        v43 = v44
        FX.SkyPart.CFrame = FX.Target.CFrame
    else
        v43 = false
    end

    local TUBE = t1.TUBE

    if FX.Gold ~= Gold then
        FX.Gold = Gold

        local v45 = if Gold then t2.Gold else t2.Tide
        local Tube = FX.Tube

        if Gold then
            Tube.Color = TUBE.Gold
        else
            Tube.Color = TUBE.Tide
        end

        FX.TubeCore.Color = TUBE.Core
        FX.Outer.Color = v45
        FX.Glow.Color = v45
        FX.Gather.Color = v45
    end

    local v46, v47

    if v42 then
        FX.BeamOn = v42
        v46 = Beam
        v47 = false
    elseif FX.BeamOn == false then
        v47 = true
    else
        v46 = 0
        v47 = false
        FX.BeamOn = v42
    end

    if not v47 then
        stretch(FX.Tube, v39, FX.Target.Position, TUBE.Width * v41, TUBE.Glass, v46)
        stretch(FX.TubeCore, v39, FX.Target.Position, TUBE.CoreWidth * v41, TUBE.CoreGlass, v46)
        FX.Outer.Enabled = v42
        FX.Core.Enabled = v42
        FX.Outer.Width0 = BEAM.Width * Beam
        FX.Outer.Width1 = BEAM.Width * Beam * 1.4
        FX.Core.Width0 = BEAM.CoreWidth * Beam
        FX.Core.Width1 = BEAM.CoreWidth * Beam
        FX.Outer.Transparency = NumberSequence.new(1 - 0.7 * Beam)
        FX.Core.Transparency = NumberSequence.new(1 - 0.9 * Beam)

        local v48 = if not v42 or not v43 then 0 else Beam * v38

        FX.Mist.Rate = t1.RATE.Mist * v48
        FX.Ring.Rate = t1.RATE.Ring * v48
        FX.Spray.Rate = t1.RATE.Spray * v48
        FX.Steam.Rate = t1.RATE.Steam * v48
    end

    FX.Light.Brightness = BEAM.Light * math.max(Beam, p39.Charge * 0.6)

    local v50 = if v39.Y > p37.WaterY - 20 then 1 else 0

    FX.Glow.Rate = t1.RATE.MouthGlow * (p40 * 0.2 + 0.4 + 1.6 * p39.Charge) * v50 * v38
    FX.Gather.Rate = t1.RATE.Gather * p39.Charge * v50 * v38
    t1.Splash(p37, p38, v38)

    if FX.Clock >= FX.SpoutAt then
        FX.SpoutAt = FX.Clock + t1.SPOUT.Every

        local Blowhole = Rig:Point("Blowhole")

        if p39.Mode == "Cruise" and Blowhole.Y > p37.WaterY + 8 and p39.Roar < 0.1 then
            FX.SpoutPart.CFrame = CFrame.new(Blowhole)
            FX.SpoutJet:Emit((math.max(3, (math.floor(t1.SPOUT.Count * v38)))))
            FX.Spouted = true
        end
    end

    local Orbs = FX.Orbs

    for i = #Orbs, 1, -1 do
        local v53 = Orbs[i]

        v53.Age += p38

        local v54 = v53.Age / t1.ORB.Seconds

        if v54 >= 1 then
            v53.Part.Transparency = 1
            v53.Part.CFrame = CFrame.new(0, -5000, 0)
            v53.Trail.Enabled = false
            table.remove(Orbs, i)
            table.insert(FX.Free, v53)
        else
            local v55 = v54 * v54
            local v59 = v53.From:Lerp(v39, v55) + Vector3.new(0, t1.ORB.Arc * math.sin(3.141592653589793 * v54), 0)

            v53.Part.CFrame = CFrame.new(v59)
            v53.Part.Transparency = math.max(1 - v54 * 6, (v54 - 0.85) / 0.15, 0)
        end
    end
end

function t1.Burst(p41, p42) -- line: 552
    -- upvalues: t1 (copy), t2 (copy)
    local FX, Rig = p41.FX, p41.Rig
    local v62 = t1.Tier()
    local v65 = math.max(1, (math.floor((t1.BURST[p42] or 10) * v62)))

    if p42 == "Bite" or p42 == "Slap" then
        local v66 = if p42 == "Bite" then Rig:Mouth(p41.Frame.Root) else Rig:Point("TailJoint4")

        FX.BurstPart.CFrame = CFrame.new(v66.X, p41.WaterY + 0.5, v66.Z)
        FX.BurstCrown:Emit((math.max(1, (math.floor(t1.SPLASH.Crowns * v62 + 0.5)))))
        FX.BurstChunks:Emit((math.max(2, (math.floor(v65 * t1.SPLASH.BurstShare)))))
        FX.BurstDrops:Emit(v65 * 2)
        FX.BurstRing:Emit((math.max(1, (math.floor(3 * v62)))))
    elseif p42 == "Muzzle" then
        local Flash = FX.Flash

        if p41.Frame.Gold then
            Flash.Color = t2.Gold
        else
            Flash.Color = t2.Core
        end

        FX.Flash:Emit(v65)
    elseif p42 == "Sky" then
        FX.SkyBurst:Emit(v65)
    end
end

return t1
