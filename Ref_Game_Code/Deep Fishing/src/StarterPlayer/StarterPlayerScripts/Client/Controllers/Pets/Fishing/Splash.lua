-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local Numbers = require(game:GetService("ReplicatedStorage").Shared.Modules.VFX.Procedural).Numbers
local _ = {
    Droplet = "rbxassetid://16865903588",
    Ring = "rbxassetid://10176632695",
    Smoke = "rbxasset://textures/particles/smoke_main.dds",
    Sparkle = "rbxassetid://6490035152",
    Spark = "rbxasset://textures/particles/sparkles_main.dds",
    Fire = "rbxasset://textures/particles/fire_main.dds",
    Bubble = "rbxassetid://77024587778878",
    BeamCore = "rbxassetid://5310883966"
}
local v1 = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(215, 242, 255))
local v2 = ColorSequence.new(Color3.fromRGB(255, 255, 255))
local v3 = ColorSequence.new(Color3.fromRGB(232, 214, 172), Color3.fromRGB(205, 182, 140))
local t1 = {
    High = 1,
    Medium = 0.6,
    Low = 0.35
}
local t2 = {
    Splash = { "SFX", "TravelSplash" },
    Pop = { "Fishing", "WaterPop" },
    Drop = { "Fishing", "WaterDrop" },
    Bite = { "Fishing", "FishBite" },
    Swoosh = { "UI", "Swoosh" },
    Whoosh = { "SFX", "TravelWhoosh" },
    Magic = { "SoundPack", "Magical_Pop" },
    Shimmer = { "SoundPack", "Magical_Shield" },
    Thud = { "SFX", "WhaleDiveThunk" },
    Bright = { "Fishing", "BrightPop" },
    Bubble = { "UI", "BubblePop" }
}
local t3 = {
    Folder = nil
}

local function emitter(p1, p2) -- line: 55
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LockedToPart = false

    for v4, v5 in pairs(p2) do
        ParticleEmitter[v4] = v5
    end

    ParticleEmitter.Parent = p1

    return ParticleEmitter
end

local function ghost(p3, p4, p5) -- line: 68
    -- upvalues: Debris (copy), t3 (copy)
    local Part = Instance.new("Part")

    Part.Name = p5 or "PetFishFX"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(p3)
    Part.Parent = t3.Folder

    if p4 > 0 then
        Debris:AddItem(Part, p4)
    end

    return Part
end

local function aimed(p6, p7) -- line: 87
    local Attachment = Instance.new("Attachment")
    local v6 = if p7.Magnitude > 0.001 then p7.Unit else Vector3.new(0, 1, 0)
    local v7 = v6:Cross((Vector3.new(0, 0, 1)))

    if v7.Magnitude < 0.001 then
        v7 = v6:Cross((Vector3.new(1, 0, 0)))
    end

    local Unit = v7.Unit

    Attachment.CFrame = p6.CFrame:ToObjectSpace(CFrame.fromMatrix(p6.Position, Unit, v6))
    Attachment.Parent = p6

    return Attachment
end

local function tier() -- line: 100
    -- upvalues: Players (copy), t1 (copy)
    local LocalPlayer = Players.LocalPlayer

    return t1[LocalPlayer and LocalPlayer:GetAttribute("EventPerformanceTier")] or 1
end

local function count(p8) -- line: 105
    -- upvalues: Players (copy), t1 (copy)
    local LocalPlayer = Players.LocalPlayer

    return (math.max(1, (math.floor(p8 * (t1[LocalPlayer and LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) + 0.5))))
end

local function flatRing(p9, p10) -- line: 109
    -- upvalues: v2 (copy)
    local t4 = {
        Texture = "rbxassetid://10176632695",
        LightEmission = 0.5,
        ZOffset = 0.2,
        Color = v2,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        SpreadAngle = Vector2.zero
    }

    for v10, v11 in pairs(p10) do
        t4[v10] = v11
    end

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LockedToPart = false

    for v12, v13 in pairs(t4) do
        ParticleEmitter[v12] = v13
    end

    ParticleEmitter.Parent = p9

    return ParticleEmitter
end

function t3.Splash(p11, p12, p13) -- line: 128
    -- upvalues: Debris (copy), Players (copy), Numbers (copy), v1 (copy), t1 (copy), t3 (copy), flatRing (copy)
    local v14 = (p13 or 1) * p12
    local v15 = math.sqrt(v14)
    local v17 = math.min(v14, 1 + 0.55 * (v14 - 1))
    local v18 = p11 + Vector3.new(0, 0.15, 0)
    local Part = Instance.new("Part")

    Part.Name = "PetFishFX"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(v18)
    Part.Parent = t3.Folder
    Debris:AddItem(Part, 2.2)

    local t5 = {
        Texture = "rbxassetid://16865903588",
        LightEmission = 0.25,
        LightInfluence = 0.6,
        Acceleration = Vector3.new(0, -70, 0),
        Color = v1,
        Size = Numbers(0, v15 * 0.8, 1, v15 * 0.4),
        Transparency = Numbers(0, 0, 0.75, 0.25, 1, 1),
        Lifetime = NumberRange.new(0.55, 1),
        Speed = NumberRange.new(v15 * 9, v15 * 19),
        SpreadAngle = Vector2.new(34, 34),
        Rotation = NumberRange.new(0, 360),
        EmissionDirection = Enum.NormalId.Top
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LockedToPart = false

    for v19, v20 in pairs(t5) do
        ParticleEmitter[v19] = v20
    end

    ParticleEmitter.Parent = Part

    local t6 = {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.15,
        LightInfluence = 0.7,
        Acceleration = Vector3.new(0, -16, 0),
        Drag = 1.5,
        Color = v1,
        Size = Numbers(0, v17 * 0.9, 0.4, v17 * 2.4, 1, v17 * 3.2),
        Transparency = Numbers(0, 0.3, 0.5, 0.6, 1, 1),
        Lifetime = NumberRange.new(0.6, 0.95),
        Speed = NumberRange.new(v15 * 5, v15 * 11),
        SpreadAngle = Vector2.new(18, 18),
        Rotation = NumberRange.new(0, 360),
        EmissionDirection = Enum.NormalId.Top
    }
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Rate = 0
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LockedToPart = false

    for v21, v22 in pairs(t6) do
        ParticleEmitter2[v21] = v22
    end

    ParticleEmitter2.Parent = Part

    local v23 = flatRing(Part, {
        Size = Numbers(0, 0.6 * v14, 0.4, 4.2 * v14, 1, 6 * v14),
        Transparency = Numbers(0, 0.08, 0.6, 0.5, 1, 1),
        Lifetime = NumberRange.new(1)
    })
    local v25 = math.min(p13 or 1, 2) * 22
    local LocalPlayer = Players.LocalPlayer

    ParticleEmitter:Emit((math.max(1, (math.floor(v25 * (t1[LocalPlayer and LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) + 0.5)))))

    local LocalPlayer2 = Players.LocalPlayer

    ParticleEmitter2:Emit((math.max(1, (math.floor((t1[LocalPlayer2 and LocalPlayer2:GetAttribute("EventPerformanceTier")] or 1) * 5 + 0.5)))))
    v23:Emit(1)
    task.delay(0.13, function() -- line: 171
        -- upvalues: v14 (copy), v23 (copy), Numbers (copy)
        if v23.Parent then
            v23.Lifetime = NumberRange.new(1.3)
            v23.Size = Numbers(0, 0.4 * v14, 1, 4.4 * v14)
            v23.Transparency = Numbers(0, 0.45, 1, 1)
            v23:Emit(1)
        end
    end)
end

function t3.Ripple(p14, p15, p16) -- line: 182
    -- upvalues: Debris (copy), Players (copy), Numbers (copy), v1 (copy), t1 (copy), t3 (copy), flatRing (copy)
    p16 = p16 or 1

    local v31 = p14 + Vector3.new(0, 0.08, 0)
    local Part = Instance.new("Part")

    Part.Name = "PetFishFX"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(v31)
    Part.Parent = t3.Folder
    Debris:AddItem(Part, 1.2)
    flatRing(Part, {
        Size = Numbers(0, p15 * 0.3, 1, p15 * 2.8 * p16),
        Transparency = Numbers(0, 0.15 + 0.3 * (1 - p16), 1, 1),
        Lifetime = NumberRange.new(0.8)
    }):Emit(1)

    if not (p16 >= 0.5) then
        return
    end

    local LocalPlayer = Players.LocalPlayer

    if not ((t1[LocalPlayer and LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) > 0.5) then
        return
    end

    local t7 = {
        Texture = "rbxassetid://16865903588",
        LightEmission = 0.25,
        LightInfluence = 0.6,
        Acceleration = Vector3.new(0, -50, 0),
        Color = v1,
        Size = Numbers(0, p15 * 0.28, 1, p15 * 0.12),
        Transparency = Numbers(0, 0.15, 1, 1),
        Lifetime = NumberRange.new(0.3, 0.5),
        Speed = NumberRange.new(p15 * 3, p15 * 6),
        SpreadAngle = Vector2.new(30, 30),
        EmissionDirection = Enum.NormalId.Top
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LockedToPart = false

    for v32, v33 in pairs(t7) do
        ParticleEmitter[v32] = v33
    end

    ParticleEmitter.Parent = Part
    ParticleEmitter:Emit(2)
end

function t3.Kick(p17, p18, p19) -- line: 210
    -- upvalues: Debris (copy), Players (copy), Numbers (copy), v1 (copy), t1 (copy), t3 (copy), aimed (copy)
    local v34 = p17 + Vector3.new(0, 0.1, 0)
    local Part = Instance.new("Part")

    Part.Name = "PetFishFX"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(v34)
    Part.Parent = t3.Folder
    Debris:AddItem(Part, 1)

    local v35 = aimed(Part, p18.Unit + Vector3.new(0, 1.1, 0))
    local t8 = {
        Texture = "rbxassetid://16865903588",
        LightEmission = 0.25,
        LightInfluence = 0.6,
        Acceleration = Vector3.new(0, -55, 0),
        Color = v1,
        Size = Numbers(0, p19 * 0.45, 1, p19 * 0.2),
        Transparency = Numbers(0, 0, 1, 1),
        Lifetime = NumberRange.new(0.35, 0.6),
        Speed = NumberRange.new(p19 * 5, p19 * 10),
        SpreadAngle = Vector2.new(25, 25),
        EmissionDirection = Enum.NormalId.Top
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LockedToPart = false

    for v36, v37 in pairs(t8) do
        ParticleEmitter[v36] = v37
    end

    ParticleEmitter.Parent = v35

    local LocalPlayer = Players.LocalPlayer

    ParticleEmitter:Emit((math.max(1, (math.floor((t1[LocalPlayer and LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 6 + 0.5)))))
end

function t3.Shake(p20, p21) -- line: 230
    -- upvalues: Debris (copy), Players (copy), Numbers (copy), v1 (copy), t1 (copy), t3 (copy)
    local Part = Instance.new("Part")

    Part.Name = "PetFishFX"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(p20)
    Part.Parent = t3.Folder
    Debris:AddItem(Part, 1.4)

    local t9 = {
        Texture = "rbxassetid://16865903588",
        LightEmission = 0.25,
        LightInfluence = 0.6,
        Acceleration = Vector3.new(0, -45, 0),
        Color = v1,
        Size = Numbers(0, p21 * 0.36, 1, p21 * 0.16),
        Transparency = Numbers(0, 0.05, 0.8, 0.4, 1, 1),
        Lifetime = NumberRange.new(0.4, 0.75),
        Speed = NumberRange.new(p21 * 7, p21 * 13),
        SpreadAngle = Vector2.new(80, 80),
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        Rotation = NumberRange.new(0, 360),
        EmissionDirection = Enum.NormalId.Top
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LockedToPart = false

    for v40, v41 in pairs(t9) do
        ParticleEmitter[v40] = v41
    end

    ParticleEmitter.Parent = Part
    ParticleEmitter.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward

    local LocalPlayer = Players.LocalPlayer

    ParticleEmitter:Emit((math.max(1, (math.floor((t1[LocalPlayer and LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 22 + 0.5)))))

    return ParticleEmitter
end

function t3.Dust(p22, p23, p24) -- line: 254
    -- upvalues: Debris (copy), Players (copy), Numbers (copy), v3 (copy), t1 (copy), t3 (copy)
    local v44 = (p24 or 1) * p23
    local v45 = p22 + Vector3.new(0, 0.2, 0)
    local Part = Instance.new("Part")

    Part.Name = "PetFishFX"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(v45)
    Part.Parent = t3.Folder
    Debris:AddItem(Part, 1.8)

    local t10 = {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0,
        LightInfluence = 1,
        Acceleration = Vector3.new(0, 1.5, 0),
        Drag = 3,
        Color = v3,
        Size = Numbers(0, 0.7 * v44, 1, 2.6 * v44),
        Transparency = Numbers(0, 0.45, 1, 1),
        Lifetime = NumberRange.new(0.7, 1.2),
        Speed = NumberRange.new(3 * v44, 7 * v44),
        SpreadAngle = Vector2.new(78, 78),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-40, 40),
        EmissionDirection = Enum.NormalId.Top
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LockedToPart = false

    for v46, v47 in pairs(t10) do
        ParticleEmitter[v46] = v47
    end

    ParticleEmitter.Parent = Part

    local v48 = if (p24 or 1) > 1.2 then 9 else 4
    local LocalPlayer = Players.LocalPlayer

    ParticleEmitter:Emit((math.max(1, (math.floor(v48 * (t1[LocalPlayer and LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) + 0.5)))))
end

function t3.Geyser(p25, p26) -- line: 278
    -- upvalues: Debris (copy), Players (copy), Numbers (copy), v1 (copy), t1 (copy), t3 (copy), flatRing (copy)
    local v51 = math.sqrt(p26)
    local v52 = p25 + Vector3.new(0, 0.2, 0)
    local Part = Instance.new("Part")

    Part.Name = "PetFishFX"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(v52)
    Part.Parent = t3.Folder
    Debris:AddItem(Part, 2.6)

    local t11 = {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.15,
        LightInfluence = 0.7,
        Acceleration = Vector3.new(0, -38, 0),
        Drag = 0.6,
        Color = v1,
        Size = Numbers(0, p26 * 1.2, 0.4, p26 * 3, 1, p26 * 4.2),
        Transparency = Numbers(0, 0.15, 0.6, 0.5, 1, 1),
        Lifetime = NumberRange.new(0.9, 1.4),
        Speed = NumberRange.new(v51 * 18, v51 * 30),
        SpreadAngle = Vector2.new(8, 8),
        Rotation = NumberRange.new(0, 360),
        Shape = Enum.ParticleEmitterShape.Disc,
        EmissionDirection = Enum.NormalId.Top
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LockedToPart = false

    for v53, v54 in pairs(t11) do
        ParticleEmitter[v53] = v54
    end

    ParticleEmitter.Parent = Part

    local t12 = {
        Texture = "rbxassetid://16865903588",
        LightEmission = 0.25,
        LightInfluence = 0.6,
        Acceleration = Vector3.new(0, -70, 0),
        Color = v1,
        Size = Numbers(0, v51 * 0.6, 1, v51 * 0.3),
        Transparency = Numbers(0, 0.05, 0.8, 0.35, 1, 1),
        Lifetime = NumberRange.new(0.8, 1.3),
        Speed = NumberRange.new(v51 * 16, v51 * 30),
        SpreadAngle = Vector2.new(22, 22),
        Rotation = NumberRange.new(0, 360),
        EmissionDirection = Enum.NormalId.Top
    }
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Rate = 0
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LockedToPart = false

    for v55, v56 in pairs(t12) do
        ParticleEmitter2[v55] = v56
    end

    ParticleEmitter2.Parent = Part

    local v57 = flatRing(Part, {
        Size = Numbers(0, p26 * 1, 0.35, p26 * 6, 1, p26 * 9),
        Transparency = Numbers(0, 0.15, 0.6, 0.55, 1, 1),
        Lifetime = NumberRange.new(1.2)
    })
    local LocalPlayer = Players.LocalPlayer

    ParticleEmitter:Emit((math.max(1, (math.floor((t1[LocalPlayer and LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 7 + 0.5)))))

    local LocalPlayer2 = Players.LocalPlayer

    ParticleEmitter2:Emit((math.max(1, (math.floor((t1[LocalPlayer2 and LocalPlayer2:GetAttribute("EventPerformanceTier")] or 1) * 20 + 0.5)))))
    v57:Emit(1)
end

function t3.Bubbles(p27, p28, p29) -- line: 322
    -- upvalues: Debris (copy), Players (copy), Numbers (copy), t1 (copy), t3 (copy)
    local v62 = p27 - Vector3.new(0, 0.3, 0)
    local Part = Instance.new("Part")

    Part.Name = "PetFishFX"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(v62)
    Part.Parent = t3.Folder
    Debris:AddItem(Part, 1.6)

    local t13 = {
        Texture = "rbxassetid://77024587778878",
        LightEmission = 0.4,
        Color = ColorSequence.new(Color3.fromRGB(230, 248, 255)),
        Size = Numbers(0, p28 * 0.15, 1, p28 * 0.4),
        Transparency = Numbers(0, 0.3, 1, 1),
        Lifetime = NumberRange.new(0.5, 1),
        Speed = NumberRange.new(1.5, 4),
        SpreadAngle = Vector2.new(25, 25),
        Shape = Enum.ParticleEmitterShape.Box,
        EmissionDirection = Enum.NormalId.Top
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LockedToPart = false

    for v63, v64 in pairs(t13) do
        ParticleEmitter[v63] = v64
    end

    ParticleEmitter.Parent = Part
    Part.Size = Vector3.new(p28 * 1.2, 0.2, p28 * 1.2)
    p29 = p29 or 5

    local LocalPlayer = Players.LocalPlayer

    ParticleEmitter:Emit((math.max(1, (math.floor(p29 * (t1[LocalPlayer and LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) + 0.5)))))
end

function t3.Sparkles(p30, p31, p32, p33) -- line: 341
    -- upvalues: Debris (copy), Players (copy), Numbers (copy), t1 (copy), t3 (copy)
    local Part = Instance.new("Part")

    Part.Name = "PetFishFX"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(p30)
    Part.Parent = t3.Folder
    Debris:AddItem(Part, 1.6)

    local t14 = {
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        LightEmission = 0.35,
        Drag = 3,
        Acceleration = Vector3.new(0, 2, 0),
        Color = ColorSequence.new(p31:Lerp(Color3.new(1, 1, 1), 0.3), p31),
        Size = Numbers(0, 0, 0.25, p32 * 0.65, 1, 0),
        Transparency = Numbers(0, 0.1, 1, 0.6),
        Lifetime = NumberRange.new(0.6, 1.1),
        Speed = NumberRange.new(p32 * 2, p32 * 6),
        SpreadAngle = Vector2.new(180, 180),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-120, 120)
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LockedToPart = false

    for v70, v71 in pairs(t14) do
        ParticleEmitter[v70] = v71
    end

    ParticleEmitter.Parent = Part
    p33 = p33 or 10

    local LocalPlayer = Players.LocalPlayer

    ParticleEmitter:Emit((math.max(1, (math.floor(p33 * (t1[LocalPlayer and LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) + 0.5)))))
end

function t3.Puff(p34, p35, p36, p37) -- line: 361
    -- upvalues: Debris (copy), Players (copy), Numbers (copy), t1 (copy), t3 (copy), aimed (copy)
    local Part = Instance.new("Part")

    Part.Name = "PetFishFX"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(p34)
    Part.Parent = t3.Folder
    Debris:AddItem(Part, 1.2)

    local v75 = aimed(Part, p35)
    local t15 = {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.1,
        LightInfluence = 0.8,
        Drag = 2,
        Color = ColorSequence.new(p37 or Color3.fromRGB(240, 248, 255)),
        Size = Numbers(0, p36 * 0.25, 1, p36 * 1.1),
        Transparency = Numbers(0, 0.5, 1, 1),
        Lifetime = NumberRange.new(0.5, 0.8),
        Speed = NumberRange.new(p36 * 2, p36 * 4),
        SpreadAngle = Vector2.new(15, 15),
        Rotation = NumberRange.new(0, 360),
        EmissionDirection = Enum.NormalId.Top
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LockedToPart = false

    for v76, v77 in pairs(t15) do
        ParticleEmitter[v76] = v77
    end

    ParticleEmitter.Parent = v75

    local LocalPlayer = Players.LocalPlayer

    ParticleEmitter:Emit((math.max(1, (math.floor((t1[LocalPlayer and LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 3 + 0.5)))))
end

function t3.Slash(p38, p39, p40, p41) -- line: 383
    -- upvalues: Debris (copy), t3 (copy)
    local Position = p38.Position
    local Part = Instance.new("Part")

    Part.Name = "PetFishFX"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(Position)
    Part.Parent = t3.Folder
    Debris:AddItem(Part, 0.6)

    local v80 = ColorSequence.new(Color3.new(1, 1, 1), p40 or Color3.fromRGB(150, 215, 255))
    local t16 = {}

    p41 = p41 or 1

    for i = 1, p41 do
        local v82 = (i - (p41 + 1) / 2) * 0.35 * p39
        local Attachment = Instance.new("Attachment")
        local Attachment2 = Instance.new("Attachment")

        Attachment.CFrame = Part.CFrame:ToObjectSpace(p38 * CFrame.new(p39 * -1.3, p39 * 0.9 + v82, 0))
        Attachment2.CFrame = Part.CFrame:ToObjectSpace(p38 * CFrame.new(p39 * 1.3, p39 * -0.7 + v82, 0))
        Attachment.Parent = Part
        Attachment2.Parent = Part

        local Beam = Instance.new("Beam")

        Beam.Attachment0 = Attachment
        Beam.Attachment1 = Attachment2
        Beam.Texture = "rbxassetid://5310883966"
        Beam.TextureMode = Enum.TextureMode.Stretch
        Beam.Color = v80
        Beam.LightEmission = 0.6
        Beam.LightInfluence = 0
        Beam.FaceCamera = true
        Beam.Width0 = p39 * 0.08
        Beam.Width1 = p39 * 0.45
        Beam.CurveSize0 = p39 * -0.9
        Beam.CurveSize1 = p39 * 0.9
        Beam.Transparency = NumberSequence.new(0)
        Beam.Parent = Part
        table.insert(t16, Beam)
    end

    local elapsed = os.clock()

    task.spawn(function() -- line: 414
        -- upvalues: Part (copy), t16 (copy), elapsed (copy)
        while Part.Parent do
            local v84 = math.clamp((os.clock() - elapsed) / 0.28, 0, 1)

            for _, v85 in ipairs(t16) do
                v85.Transparency = NumberSequence.new(v84)
            end

            if v84 >= 1 then
                break
            end

            task.wait()
        end
    end)
end

function t3.Rune(p42, p43, p44) -- line: 429
    -- upvalues: Debris (copy), Numbers (copy), t3 (copy), flatRing (copy)
    local v86 = p42 + Vector3.new(0, 0.12, 0)
    local Part = Instance.new("Part")

    Part.Name = "PetFishFX"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(v86)
    Part.Parent = t3.Folder
    Debris:AddItem(Part, 2.6)

    local v87 = flatRing(Part, {
        LightEmission = 0.3,
        Color = ColorSequence.new(p43:Lerp(Color3.new(1, 1, 1), 0.25), p43),
        Size = Numbers(0, p44 * 0.5, 1, p44 * 5),
        Transparency = Numbers(0, 0.1, 0.7, 0.4, 1, 1),
        Lifetime = NumberRange.new(1.6),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(40, 70)
    })
    local v88 = flatRing(Part, {
        LightEmission = 0.3,
        Color = ColorSequence.new(p43),
        Size = Numbers(0, p44 * 1, 1, p44 * 3.4),
        Transparency = Numbers(0, 0.3, 1, 1),
        Lifetime = NumberRange.new(1.1)
    })

    v87:Emit(1)
    task.delay(0.35, function() -- line: 448
        -- upvalues: v88 (copy)
        if v88.Parent then
            v88:Emit(1)
        end
    end)
end

local function handle(p45, p46, p47) -- line: 456
    -- upvalues: Debris (copy)
    return {
        Move = function(p48, p49) -- Move | line: 458
            -- upvalues: p45 (copy)
            if not (p49 and p49.Magnitude > 0.001) then
                p45.CFrame = CFrame.new(p48)
            else
                p45.CFrame = CFrame.lookAt(p48, p48 + p49)
            end
        end,
        Stop = function() -- Stop | line: 465
            -- upvalues: p45 (copy), p46 (copy), p47 (copy), Debris (copy)
            for _, v89 in ipairs(p46) do
                v89.Enabled = false
            end

            Debris:AddItem(p45, p47)
        end
    }
end

function t3.Wake(p50) -- line: 476
    -- upvalues: Players (copy), Numbers (copy), v1 (copy), t1 (copy), t3 (copy), flatRing (copy), handle (copy)
    local Part = Instance.new("Part")

    Part.Name = "PetFishWake"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new((Vector3.new(0, 0, 0)))
    Part.Parent = t3.Folder
    Part.Size = Vector3.new(p50 * 0.8, 0.2, p50 * 0.8)

    local Attachment = Instance.new("Attachment")

    Attachment.CFrame = CFrame.Angles(-1.0471975511965976, 0, 0)
    Attachment.Parent = Part

    local t18 = {
        Texture = "rbxassetid://16865903588",
        LightEmission = 0.25,
        LightInfluence = 0.6,
        Acceleration = Vector3.new(0, -50, 0),
        Color = v1,
        Size = Numbers(0, p50 * 0.5, 1, p50 * 0.22),
        Transparency = Numbers(0, 0, 1, 1),
        Lifetime = NumberRange.new(0.35, 0.6),
        Speed = NumberRange.new(p50 * 5, p50 * 11),
        SpreadAngle = Vector2.new(35, 20)
    }
    local LocalPlayer = Players.LocalPlayer

    t18.Rate = (t1[LocalPlayer and LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 40
    t18.EmissionDirection = Enum.NormalId.Top

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LockedToPart = false

    for v92, v93 in pairs(t18) do
        ParticleEmitter[v92] = v93
    end

    ParticleEmitter.Parent = Attachment

    local t19 = {
        Size = Numbers(0, p50 * 0.5, 1, p50 * 3),
        Transparency = Numbers(0, 0.2, 1, 1),
        Lifetime = NumberRange.new(0.9)
    }
    local LocalPlayer2 = Players.LocalPlayer

    t19.Rate = (t1[LocalPlayer2 and LocalPlayer2:GetAttribute("EventPerformanceTier")] or 1) * 9

    local v94 = flatRing(Part, t19)
    local t20 = {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.1,
        LightInfluence = 0.8,
        Color = v1,
        Size = Numbers(0, p50 * 0.6, 1, p50 * 2.2),
        Transparency = Numbers(0, 0.45, 1, 1),
        Lifetime = NumberRange.new(0.5, 0.8),
        Speed = NumberRange.new(1, 3)
    }
    local LocalPlayer3 = Players.LocalPlayer

    t20.Rate = (t1[LocalPlayer3 and LocalPlayer3:GetAttribute("EventPerformanceTier")] or 1) * 8
    t20.EmissionDirection = Enum.NormalId.Top

    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Rate = 0
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LockedToPart = false

    for v95, v96 in pairs(t20) do
        ParticleEmitter2[v95] = v96
    end

    ParticleEmitter2.Parent = Part
    ParticleEmitter.Enabled = true
    v94.Enabled = true
    ParticleEmitter2.Enabled = true

    return (handle(Part, { ParticleEmitter, v94, ParticleEmitter2 }, 1))
end

function t3.Spray(p51) -- line: 521
    -- upvalues: Players (copy), Numbers (copy), v1 (copy), t1 (copy), t3 (copy), handle (copy)
    local Part = Instance.new("Part")

    Part.Name = "PetFishSpray"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new((Vector3.new(0, 0, 0)))
    Part.Parent = t3.Folder

    local Attachment = Instance.new("Attachment")

    Attachment.CFrame = CFrame.Angles(-1.5707963267948966, 0, 0)
    Attachment.Parent = Part

    local v97 = math.sqrt(p51)
    local t21 = {
        Texture = "rbxassetid://16865903588",
        LightEmission = 0.25,
        LightInfluence = 0.6,
        Acceleration = Vector3.new(0, -48, 0),
        Color = v1,
        Size = Numbers(0, v97 * 0.45, 1, v97 * 0.75),
        Transparency = Numbers(0, 0.05, 0.85, 0.35, 1, 1),
        Lifetime = NumberRange.new(1.1, 1.4),
        Speed = NumberRange.new(30, 36),
        SpreadAngle = Vector2.new(4, 4)
    }
    local LocalPlayer = Players.LocalPlayer

    t21.Rate = (t1[LocalPlayer and LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 70
    t21.Rotation = NumberRange.new(0, 360)

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LockedToPart = false

    for v98, v99 in pairs(t21) do
        ParticleEmitter[v98] = v99
    end

    ParticleEmitter.Parent = Attachment

    local t22 = {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.1,
        LightInfluence = 0.8,
        Acceleration = Vector3.new(0, -20, 0),
        Drag = 1.2,
        Color = v1,
        Size = Numbers(0, v97 * 0.4, 1, v97 * 1.8),
        Transparency = Numbers(0, 0.55, 1, 1),
        Lifetime = NumberRange.new(0.6, 0.9),
        Speed = NumberRange.new(16, 24),
        SpreadAngle = Vector2.new(10, 10)
    }
    local LocalPlayer2 = Players.LocalPlayer

    t22.Rate = (t1[LocalPlayer2 and LocalPlayer2:GetAttribute("EventPerformanceTier")] or 1) * 14

    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Rate = 0
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LockedToPart = false

    for v100, v101 in pairs(t22) do
        ParticleEmitter2[v100] = v101
    end

    ParticleEmitter2.Parent = Attachment
    ParticleEmitter.Enabled = true
    ParticleEmitter2.Enabled = true

    return (handle(Part, { ParticleEmitter, ParticleEmitter2 }, 1.5))
end

function t3.Foxfire(p52, p53, p54) -- line: 561
    -- upvalues: Debris (copy), Players (copy), Numbers (copy), t1 (copy), t3 (copy)
    local t23 = {}
    local t24 = {}

    for i = 1, p54 do
        local Part = Instance.new("Part")

        Part.Name = "PetFishWisp"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.CFrame = CFrame.new((Vector3.new(0, 0, 0)))
        Part.Parent = t3.Folder

        local t25 = {
            Texture = "rbxasset://textures/particles/fire_main.dds",
            LightEmission = 0.3,
            Acceleration = Vector3.new(0, 3, 0),
            Color = ColorSequence.new(p53:Lerp(Color3.new(1, 1, 1), 0.4), p53),
            Size = Numbers(0, p52 * 0.75, 1, 0),
            Transparency = Numbers(0, 0.15, 1, 1),
            Lifetime = NumberRange.new(0.35, 0.55),
            Speed = NumberRange.new(0.5, 1.5),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-90, 90)
        }
        local LocalPlayer = Players.LocalPlayer

        t25.Rate = (t1[LocalPlayer and LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 22
        t25.EmissionDirection = Enum.NormalId.Top

        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Rate = 0
        ParticleEmitter.LightInfluence = 0
        ParticleEmitter.LightEmission = 1
        ParticleEmitter.LockedToPart = false

        for v102, v103 in pairs(t25) do
            ParticleEmitter[v102] = v103
        end

        ParticleEmitter.Parent = Part

        local t26 = {
            Texture = "rbxassetid://6490035152",
            LightEmission = 0.2,
            LockedToPart = true,
            Color = ColorSequence.new(p53),
            Size = Numbers(0, p52 * 0.9, 1, p52 * 0.6),
            Transparency = Numbers(0, 0.45, 1, 1),
            Lifetime = NumberRange.new(0.25)
        }
        local LocalPlayer2 = Players.LocalPlayer

        t26.Rate = (t1[LocalPlayer2 and LocalPlayer2:GetAttribute("EventPerformanceTier")] or 1) * 10

        local ParticleEmitter2 = Instance.new("ParticleEmitter")

        ParticleEmitter2.Rate = 0
        ParticleEmitter2.LightInfluence = 0
        ParticleEmitter2.LightEmission = 1
        ParticleEmitter2.LockedToPart = false

        for v104, v105 in pairs(t26) do
            ParticleEmitter2[v104] = v105
        end

        ParticleEmitter2.Parent = Part
        ParticleEmitter.Enabled = true
        ParticleEmitter2.Enabled = true
        t23[i] = Part
        table.insert(t24, ParticleEmitter)
        table.insert(t24, ParticleEmitter2)
    end

    return {
        Move = function(p55, p56) -- Move | line: 596
            -- upvalues: t23 (copy)
            local v106 = t23[p55]

            if v106 then
                v106.CFrame = CFrame.new(p56)
            end
        end,
        Stop = function() -- Stop | line: 602
            -- upvalues: t23 (copy), t24 (copy), Debris (copy)
            for _, v107 in ipairs(t24) do
                v107.Enabled = false
            end

            for _, v108 in ipairs(t23) do
                Debris:AddItem(v108, 0.8)
            end
        end
    }
end

function t3.Aura(p57, p58) -- line: 614
    -- upvalues: Players (copy), Numbers (copy), t1 (copy), t3 (copy), handle (copy)
    local Part = Instance.new("Part")

    Part.Name = "PetFishAura"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new((Vector3.new(0, 0, 0)))
    Part.Parent = t3.Folder

    local t28 = {
        Texture = "rbxassetid://10176632695",
        LightEmission = 0.3,
        Rate = 5,
        LockedToPart = true,
        Color = ColorSequence.new(p58:Lerp(Color3.new(1, 1, 1), 0.3), p58),
        Size = Numbers(0, p57 * 1.6, 1, p57 * 2.3),
        Transparency = Numbers(0, 0.15, 1, 1),
        Lifetime = NumberRange.new(0.6)
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LockedToPart = false

    for v109, v110 in pairs(t28) do
        ParticleEmitter[v109] = v110
    end

    ParticleEmitter.Parent = Part

    local t29 = {
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        LightEmission = 0.3,
        Color = ColorSequence.new(p58:Lerp(Color3.new(1, 1, 1), 0.3), p58),
        Size = Numbers(0, 0, 0.3, p57 * 0.45, 1, 0),
        Transparency = Numbers(0, 0.2, 1, 0.8),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(1, 3),
        SpreadAngle = Vector2.new(180, 180)
    }
    local LocalPlayer = Players.LocalPlayer

    t29.Rate = (t1[LocalPlayer and LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 14

    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Rate = 0
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LockedToPart = false

    for v111, v112 in pairs(t29) do
        ParticleEmitter2[v111] = v112
    end

    ParticleEmitter2.Parent = Part
    ParticleEmitter.Enabled = true
    ParticleEmitter2.Enabled = true

    return (handle(Part, { ParticleEmitter, ParticleEmitter2 }, 1))
end

function t3.Sound(p59, p60, p61, p62) -- line: 642
    -- upvalues: Debris (copy), SoundService (copy), t2 (copy), t3 (copy)
    local v113 = t2[p59]
    local v114 = SoundService

    for _, v115 in ipairs(v113 or {}) do
        v114 = v114 and v114:FindFirstChild(v115)
    end

    if not (v113 and v114 and v114:IsA("Sound")) then
        return
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera and (CurrentCamera.CFrame.Position - p60).Magnitude > 140 then
        return
    end

    local Part = Instance.new("Part")

    Part.Name = "PetFishSound"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(p60)
    Part.Parent = t3.Folder
    Debris:AddItem(Part, 8)

    local clone = v114:Clone()

    clone.Looped = false
    clone.Volume = v114.Volume * (p61 or 1)
    clone.PlaybackSpeed = p62 or 1
    clone.RollOffMode = Enum.RollOffMode.InverseTapered
    clone.RollOffMinDistance = 14
    clone.RollOffMaxDistance = 140
    clone.Parent = Part
    clone:Play()
end

return t3
