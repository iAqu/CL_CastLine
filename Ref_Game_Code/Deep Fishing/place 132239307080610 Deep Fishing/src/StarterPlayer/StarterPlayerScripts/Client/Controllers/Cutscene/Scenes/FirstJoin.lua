-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local PrefabFolder = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder)
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local Iris = require(ReplicatedStorage.Shared.Modules.UI.Iris)
local Mutation = require(ReplicatedStorage.Shared.Modules.Items.Mutation)
local ParticleVFX = require(ReplicatedStorage.Shared.Modules.VFX.ParticleVFX)
local MutationConfig = require(ReplicatedStorage.Shared.Config.MutationConfig)
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local Sequence = require(ReplicatedStorage.Shared.Modules.VFX.Procedural).Sequence
local Unit = Vector3.new(Sea.CAST_AXIS.X, 0, Sea.CAST_AXIS.Z).Unit
local Unit2 = Vector3.new(Sea.CAST_RIGHT.X, 0, Sea.CAST_RIGHT.Z).Unit
local t1 = {
    {
        Index = 5,
        Offset = Vector3.new(12, 30, -22),
        Scale = 0.7
    },
    {
        Index = 2,
        Offset = Vector3.new(34, 44, 8),
        Scale = 0.8
    },
    {
        Index = 3,
        Offset = Vector3.new(-34, 40, 22),
        Scale = 0.8
    },
    {
        Index = 10,
        Offset = Vector3.new(8, 48, 44),
        Scale = 1
    },
    {
        Index = 1,
        Offset = Vector3.new(-16, 42, -46),
        Scale = 0.8
    }
}
local v1 = Color3.fromRGB(196, 206, 232)
local v2 = Color3.fromRGB(255, 250, 240)
local t2 = {
    0.05, 0.09, 0.14, 0.18
}
local Electro = MutationConfig.Electro or MutationConfig.Mutations and MutationConfig.Mutations.Electro
local v3, v4

if Electro then
    local PrimaryColor = Electro.PrimaryColor

    if PrimaryColor then
        v3 = PrimaryColor
        v4 = true
    else
        local SurfaceColor = Electro.SurfaceColor

        if SurfaceColor then
            v3 = SurfaceColor
            v4 = true
        else
            v4 = false
        end
    end
else
    v4 = false
end

if not v4 then
    v3 = Color3.fromRGB(250, 220, 60)
end

local t3 = {
    0.9, 0.7, 0.6
}
local t4 = {
    0.05, 0.55, 1, 1.38, 1.7, 1.98
}
local t5 = {
    62, 50
}
local t6 = {
    55, 66
}
local t7 = {
    40, 34
}
local t8 = {
    50, 44
}
local t9 = {
    36, 30
}
local t10 = {
    60, 54
}
local t11 = {
    55, 50
}
local t12 = {
    50, 45
}
local t13 = {
    -0.45, 0.25
}
local t14 = {
    1.1, 1.25, 1.4
}
local v5 = Color3.fromRGB(214, 244, 255)
local v6 = Color3.fromRGB(236, 250, 255)
local v7 = Color3.fromRGB(255, 214, 90)

local function offset(p1, p2) -- line: 194
    -- upvalues: Unit (copy), Unit2 (copy)
    return p1 + Unit2 * p2.X + Vector3.new(0, 1, 0) * p2.Y + Unit * p2.Z
end

local function bezier(p3, p4, p5, p6) -- line: 198
    local v8 = 1 - p6

    return p3 * (v8 * v8) + p4 * (v8 * 2 * p6) + p5 * (p6 * p6), (p4 - p3) * (v8 * 2) + (p5 - p4) * (p6 * 2)
end

local function splash(p7, p8, p9) -- line: 203
    -- upvalues: Sequence (copy), v5 (copy), v6 (copy)
    local v9 = p7:Anchor(p8, 6)
    local v11 = p7:Emitter(v9, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.25,
        Drag = 0.6,
        Color = ColorSequence.new(v6, v5),
        Lifetime = NumberRange.new(1.1, 1.9),
        Speed = NumberRange.new(p9 * 40, p9 * 75),
        SpreadAngle = Vector2.new(14, 14),
        Acceleration = Vector3.new(0, p9 * -45, 0),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-40, 40),
        Size = Sequence({
            {
                0,
                p9 * 5
            },
            {
                1,
                p9 * 15
            }
        }),
        Transparency = Sequence({
            { 0, 0.35 },
            { 0.7, 0.6 },
            { 1, 1 }
        })
    })
    local v13 = p7:Emitter(v9, {
        Texture = "rbxassetid://16865903588",
        LightEmission = 0.3,
        Color = ColorSequence.new(Color3.new(1, 1, 1), v5),
        Lifetime = NumberRange.new(1.3, 2.3),
        Speed = NumberRange.new(p9 * 40, p9 * 90),
        SpreadAngle = Vector2.new(38, 38),
        Acceleration = Vector3.new(0, p9 * -90, 0),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            {
                0,
                p9 * 1.3
            },
            {
                1,
                p9 * 0.5
            }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 0.8, 0.3 },
            { 1, 1 }
        })
    })
    local v14 = p7:Emitter(v9, {
        Texture = "rbxassetid://10176632695",
        Color = ColorSequence.new(v6),
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Lifetime = NumberRange.new(1.6),
        Size = Sequence({
            {
                0,
                p9 * 6
            },
            {
                1,
                p9 * 55
            }
        }),
        Transparency = Sequence({
            { 0, 0.15 },
            { 1, 1 }
        })
    })

    v11:Emit((math.max(4, (math.floor(p9 * 34)))))
    v13:Emit((math.max(8, (math.floor(p9 * 110)))))
    v14:Emit(1)
end

local function ripple(p10, p11, p12) -- line: 246
    -- upvalues: Sequence (copy), v6 (copy)
    p10:Emitter(p10:Anchor(Vector3.new(p11.X, 15.620000000000001, p11.Z), 3), {
        Texture = "rbxassetid://10176632695",
        Color = ColorSequence.new(v6),
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Lifetime = NumberRange.new(1.1),
        Size = Sequence({
            {
                0,
                p12 * 0.6
            },
            {
                1,
                p12 * 6
            }
        }),
        Transparency = Sequence({
            { 0, 0.3 },
            { 1, 1 }
        })
    }):Emit(1)
end

local function catchBurst(p13, p14) -- line: 263
    -- upvalues: Sequence (copy), v7 (copy)
    local v19 = p13:Anchor(p14, 4)

    local function emitter(p15) -- line: 265
        -- upvalues: p13 (copy), v19 (copy)
        p15.LightEmission = 1
        p15.LightInfluence = 0
        p15.LockedToPart = true

        return p13:Emitter(v19, p15)
    end

    local t17 = {
        Texture = "rbxassetid://6967022163",
        Color = ColorSequence.new(Color3.new(1, 1, 1), v7),
        Lifetime = NumberRange.new(0.25),
        Speed = NumberRange.new(0),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            { 0, 9 },
            { 1, 2 }
        }),
        Transparency = Sequence({
            { 0, 0 },
            { 1, 1 }
        }),
        LightEmission = 1
    }

    t17.LightInfluence = 0
    t17.LockedToPart = true

    local v20 = p13:Emitter(v19, t17)
    local t18 = {
        Texture = "rbxassetid://10176632695",
        Color = ColorSequence.new(v7),
        Lifetime = NumberRange.new(0.5),
        Speed = NumberRange.new(0),
        Size = Sequence({
            { 0, 1.5 },
            { 1, 14 }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 1, 1 }
        }),
        LightEmission = 1,
        LightInfluence = 0
    }

    t18.LockedToPart = true

    local v21 = p13:Emitter(v19, t18)
    local v22 = p13:Emitter(v19, {
        Texture = "rbxassetid://8068783649",
        Acceleration = Vector3.new(0, -40, 0),
        Drag = 1.5,
        Color = ColorSequence.new(v7, Color3.fromRGB(255, 246, 200)),
        Lifetime = NumberRange.new(0.7, 1.2),
        Speed = NumberRange.new(14, 26),
        SpreadAngle = Vector2.new(180, 180),
        Size = Sequence({
            { 0, 0.7 },
            { 1, 0.2 }
        }),
        Transparency = Sequence({
            { 0, 0 },
            { 0.8, 0.2 },
            { 1, 1 }
        }),
        LightEmission = 1,
        LightInfluence = 0,
        LockedToPart = true
    })
    local v23 = p13:Emitter(v19, {
        Texture = "rbxassetid://10439119562",
        Drag = 3,
        Color = ColorSequence.new(Color3.fromRGB(255, 240, 180)),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Lifetime = NumberRange.new(0.25, 0.4),
        Speed = NumberRange.new(30, 45),
        SpreadAngle = Vector2.new(180, 180),
        Size = Sequence({
            { 0, 1.1 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 1, 1 }
        }),
        LightEmission = 1,
        LightInfluence = 0,
        LockedToPart = true
    })

    v20:Emit(1)
    v21:Emit(1)
    v22:Emit(36)
    v23:Emit(14)
    task.delay(0.09, function() -- line: 314
        -- upvalues: v20 (copy)
        if v20.Parent then
            v20:Emit(1)
        end
    end)
end

local function breachBurst(p16, p17) -- line: 329
    -- upvalues: Sequence (copy), v5 (copy), v6 (copy)
    local v24 = p16:Anchor(p17 + Vector3.new(0, 1.5, 0), 5)

    local function emitter(p18) -- line: 331
        -- upvalues: p16 (copy), v24 (copy)
        p18.LightEmission = 1
        p18.LightInfluence = 0

        return p16:Emitter(v24, p18)
    end

    local t21 = {
        Texture = "rbxassetid://10176632695",
        Color = ColorSequence.new(v6),
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Lifetime = NumberRange.new(1.3),
        Size = Sequence({
            { 0, 4 },
            { 1, 70 }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 1, 1 }
        })
    }

    t21.LightEmission = 1
    t21.LightInfluence = 0

    local v25 = p16:Emitter(v24, t21)
    local v26 = p16:Emitter(v24, {
        Texture = "rbxassetid://10439119562",
        Acceleration = Vector3.new(0, -80, 0),
        Color = ColorSequence.new(Color3.new(1, 1, 1), v5),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Lifetime = NumberRange.new(0.6, 1),
        Speed = NumberRange.new(60, 110),
        SpreadAngle = Vector2.new(28, 28),
        Size = Sequence({
            { 0, 1.6 },
            { 1, 0.4 }
        }),
        Transparency = Sequence({
            { 0, 0.15 },
            { 1, 1 }
        }),
        LightEmission = 1,
        LightInfluence = 0
    })
    local v27 = p16:Emitter(v24, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        Drag = 1.2,
        Color = ColorSequence.new(v6),
        Lifetime = NumberRange.new(2, 3),
        Speed = NumberRange.new(8, 16),
        SpreadAngle = Vector2.new(180, 180),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            { 0, 18 },
            { 1, 46 }
        }),
        Transparency = Sequence({
            { 0, 0.55 },
            { 1, 1 }
        }),
        LightEmission = 1,
        LightInfluence = 0
    })

    v25:Emit(1)
    v26:Emit(30)
    v27:Emit(10)
    task.delay(0.14, function() -- line: 371
        -- upvalues: v25 (copy)
        if v25.Parent then
            v25:Emit(1)
        end
    end)
end

local function makeBobber(p19) -- line: 378
    local function ball(p20, p21) -- line: 379
        -- upvalues: p19 (copy)
        local Part = Instance.new("Part")

        Part.Shape = Enum.PartType.Ball
        Part.Size = Vector3.new(1, 1, 1) * p21
        Part.Color = p20
        Part.Material = Enum.Material.SmoothPlastic
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Parent = p19.Folder

        return Part
    end

    local v28 = Color3.fromRGB(240, 240, 240)
    local Part = Instance.new("Part")

    Part.Shape = Enum.PartType.Ball
    Part.Size = Vector3.new(1, 1, 1)
    Part.Color = v28
    Part.Material = Enum.Material.SmoothPlastic
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Parent = p19.Folder

    local v29 = Color3.fromRGB(215, 45, 45)
    local Part2 = Instance.new("Part")

    Part2.Shape = Enum.PartType.Ball
    Part2.Size = Vector3.new(0.92, 0.92, 0.92)
    Part2.Color = v29
    Part2.Material = Enum.Material.SmoothPlastic
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Transparency = 1
    Part2.Parent = p19.Folder

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local t24 = {
        Position = Vector3.new(0, 0, 0),
        Attachment = Attachment
    }

    function t24.Place(p22) -- line: 400
        -- upvalues: Part (copy), Part2 (copy), t24 (copy)
        t24.Position = p22
        Part.CFrame = CFrame.new(p22)
        Part2.CFrame = CFrame.new(p22 + Vector3.new(0, 0.18, 0))
    end

    function t24.Show(p23) -- line: 405
        -- upvalues: Part (copy), Part2 (copy)
        Part2.Transparency = p23 and 0 or 1
        Part.Transparency = p23 and 0 or 1
    end

    return t24
end

local function prepareFish(p24, p25) -- line: 414
    local Hitbox = p25:FindFirstChild("Hitbox")

    if not (Hitbox and Hitbox:IsA("BasePart")) then
        p25:Destroy()

        return nil
    end

    p25.PrimaryPart = Hitbox
    Hitbox.Transparency = 1

    local n1 = 0
    local n2 = 0

    for _, descendant in ipairs(p25:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false

            if descendant ~= Hitbox then
                local v30 = Hitbox.CFrame:ToObjectSpace(descendant.CFrame)

                n1 = math.max(n1, v30.Y + descendant.Size.Y / 2)
                n2 = math.min(n2, v30.Z - descendant.Size.Z / 2)
            end
        elseif descendant:IsA("LuaSourceContainer") then
            descendant:Destroy()
        end
    end

    local BaitAttachment = Hitbox:FindFirstChild("BaitAttachment")

    if not (BaitAttachment and BaitAttachment:IsA("Attachment")) then
        BaitAttachment = Instance.new("Attachment")
        BaitAttachment.Name = "BaitAttachment"
        BaitAttachment.Position = Vector3.new(0, 0, n2 * 0.9)
        BaitAttachment.Parent = Hitbox
    end

    p25.Parent = p24.Folder

    return {
        Model = p25,
        Mouth = BaitAttachment,
        FinTop = n1
    }
end

local function thunderSound(p26, p27) -- line: 454
    -- upvalues: SoundService (copy), Debris (copy)
    local Sound = Instance.new("Sound")

    Sound.Name = "CutsceneThunder"
    Sound.SoundId = "rbxassetid://128355632799090"
    Sound.SoundGroup = SoundService:FindFirstChild("SFX")
    Sound.Volume = p26 * 2
    Sound.PlaybackSpeed = p27
    Sound.Parent = SoundService
    Sound:Play()
    Debris:AddItem(Sound, 15)
end

local function buildStorm(p28, p29) -- line: 466
    -- upvalues: TweenService (copy), PrefabFolder (copy), Smoothstep (copy), Unit (copy), Unit2 (copy), t1 (copy), v1 (copy), v2 (copy)
    local MutationEvents = PrefabFolder.Get("MutationEvents")
    local Thunder = MutationEvents and MutationEvents:FindFirstChild("Thunder")
    local StormClouds = Thunder and Thunder:FindFirstChild("StormClouds")
    local t25 = {
        Clouds = {},
        Strike = Thunder and Thunder:FindFirstChild("ThunderStrike")
    }
    local v34 = if StormClouds then StormClouds:GetChildren() else {}

    for _, v35 in ipairs(t1) do
        local v36 = v34[v35.Index]

        if v36 and v36:IsA("Model") then
            local clone = v36:Clone()

            clone:ScaleTo(v35.Scale)

            local Offset = v35.Offset
            local v37 = p29 + Unit2 * Offset.X + Vector3.new(0, 1, 0) * Offset.Y + Unit * Offset.Z
            local BoundingBox, BoundingBox2 = clone:GetBoundingBox()

            clone:PivotTo(clone:GetPivot() + (v37 - BoundingBox.Position))

            local t26 = {}

            for _, descendant in ipairs(clone:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = true
                    descendant.CanCollide = false
                    descendant.CanQuery = false
                    descendant.CanTouch = false
                    descendant.CastShadow = false
                    t26[descendant] = descendant.Transparency
                    descendant.Transparency = 1
                end
            end

            clone.Parent = p28.Folder
            table.insert(t25.Clouds, {
                Model = clone,
                Parts = t26,
                Bottom = v37 - Vector3.new(0, 1, 0) * BoundingBox2.Y * 0.35
            })
        end
    end

    local elapsed = os.clock()

    p28:OnStep(function(p30) -- line: 499
        -- upvalues: t25 (copy), elapsed (copy), Smoothstep (copy), Unit2 (copy)
        local v38 = Smoothstep((os.clock() - elapsed) / 1.2)
        local v39 = Unit2 * 0.8 * p30

        for _, v40 in ipairs(t25.Clouds) do
            if not v40.Shown then
                for v41, v42 in pairs(v40.Parts) do
                    v41.Transparency = 1 - (1 - v42) * v38
                end

                v40.Shown = v38 >= 1
            end

            v40.Model:PivotTo(v40.Model:GetPivot() + v39)
            v40.Bottom += v39
        end
    end)

    if p28.GradeFx then
        TweenService:Create(p28.GradeFx, TweenInfo.new(1.2), {
            TintColor = v1
        }):Play()
    end

    function t25.Clear() -- line: 517
        -- upvalues: p28 (copy), TweenService (copy), v2 (copy)
        if p28.GradeFx then
            TweenService:Create(p28.GradeFx, TweenInfo.new(1), {
                TintColor = v2
            }):Play()
        end
    end

    return t25
end

local function boltSegment(p31, p32, p33, p34, p35) -- line: 525
    local Magnitude = (p33 - p32).Magnitude

    if not (Magnitude < 0.001) then
        for _, v43 in ipairs({
                { p34, p35 },
                {
                    p34 * 0.45,
                    Color3.new(1, 1, 1)
                }
            }) do
            local Part = Instance.new("Part")

            Part.Name = "Segment"
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.CastShadow = false
            Part.Material = Enum.Material.Neon
            Part.Color = v43[2]
            Part.Size = Vector3.new(v43[1], v43[1], Magnitude + v43[1])
            Part.CFrame = CFrame.lookAt(p32:Lerp(p33, 0.5), p33)
            Part.Parent = p31
        end
    end
end

local function jaggedPath(p36, p37, p38, p39) -- line: 548
    local Unit = (p37 - p36).Unit
    local v47 = Unit:Cross((Vector3.new(0, 1, 0)))

    if v47.Magnitude < 0.001 then
        v47 = Unit:Cross((Vector3.new(1, 0, 0)))
    end

    local Unit2 = v47.Unit
    local Unit3 = Unit:Cross(Unit2).Unit
    local t28 = {
        p36
    }

    for i = 1, p38 do
        local v48 = p36:Lerp(p37, i / p38)

        if i < p38 then
            v48 += Unit2 * ((math.random() * 2 - 1) * p39) + Unit3 * ((math.random() * 2 - 1) * p39)
        end

        table.insert(t28, v48)
    end

    return t28
end

local function strikeBolt(p40, p41, p42, p43, p44) -- line: 570
    -- upvalues: Debris (copy), t2 (copy), boltSegment (copy), jaggedPath (copy)
    p44 = p44 or 1

    local Model = Instance.new("Model")

    Model.Name = "StormBolt"

    local v50 = jaggedPath(p41, p42, 8, 2.2 * p44)

    for i = 2, #v50 do
        boltSegment(Model, v50[i - 1], v50[i], 0.6 * p44, p43)
    end

    local v51 = p42 - p41

    for _ = 1, 2 do
        local v53 = v50[math.random(2, (math.max(2, #v50 - 2)))]
        local v56 = Vector3.new(math.random() - 0.5, 0, math.random() - 0.5) * 1.6
        local v57 = v51.Magnitude * 0.35 * (0.6 + math.random() * 0.6)
        local v58 = jaggedPath(v53, v53 + (v51.Unit + v56).Unit * v57, 3, 1.32 * p44)

        for i = 2, #v58 do
            boltSegment(Model, v58[i - 1], v58[i], 0.27 * p44, p43)
        end
    end

    Model.Parent = p40.Folder

    local function show(p45) -- line: 590
        -- upvalues: Model (copy)
        for _, child in ipairs(Model:GetChildren()) do
            if child:IsA("BasePart") then
                child.Transparency = p45 and 0 or 1
            end
        end
    end

    for v59, v60 in ipairs(t2) do
        task.delay(v60, show, v59 % 2 == 0)
    end

    Debris:AddItem(Model, 0.45)
end

local function electricSparks(p46, p47) -- line: 604
    -- upvalues: Sequence (copy), v3 (ref)
    local v61 = p46:Anchor(p47, 3)

    local function emitter(p48) -- line: 606
        -- upvalues: p46 (copy), v61 (copy)
        p48.LightEmission = 1
        p48.LightInfluence = 0

        return p46:Emitter(v61, p48)
    end

    local t29 = {
        Texture = "rbxassetid://6967022163",
        Color = ColorSequence.new(Color3.new(1, 1, 1), v3),
        Lifetime = NumberRange.new(0.3),
        Speed = NumberRange.new(0),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            { 0, 14 },
            { 1, 3 }
        }),
        Transparency = Sequence({
            { 0, 0 },
            { 1, 1 }
        }),
        LightEmission = 1
    }

    t29.LightInfluence = 0

    local v62 = p46:Emitter(v61, t29)
    local v63 = p46:Emitter(v61, {
        Texture = "rbxassetid://10439119562",
        Drag = 4,
        Color = ColorSequence.new(Color3.new(1, 1, 1), v3),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Lifetime = NumberRange.new(0.2, 0.45),
        Speed = NumberRange.new(25, 50),
        SpreadAngle = Vector2.new(180, 180),
        Size = Sequence({
            { 0, 1.2 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0 },
            { 1, 1 }
        }),
        LightEmission = 1,
        LightInfluence = 0
    })
    local v64 = p46:Emitter(v61, {
        Texture = "rbxassetid://8068783649",
        Acceleration = Vector3.new(0, -25, 0),
        Drag = 2,
        Color = ColorSequence.new(v3, Color3.new(1, 1, 1)),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(8, 20),
        SpreadAngle = Vector2.new(180, 180),
        Size = Sequence({
            { 0, 0.6 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0 },
            { 1, 1 }
        }),
        LightEmission = 1,
        LightInfluence = 0
    })

    v62:Emit(1)
    v63:Emit(28)
    v64:Emit(24)
end

local function strikeBurst(p49, p50, p51) -- line: 650
    -- upvalues: Debris (copy)
    if not p50 then
        return
    end

    local clone = p50:Clone()

    clone.Anchored = true
    clone.Position = p51 + Vector3.new(0, 1.22, 0)
    clone.Parent = p49.Folder

    for _, descendant in ipairs(clone:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local EmitCount = descendant:GetAttribute("EmitCount")
            local v65 = EmitCount

            if typeof(EmitCount) ~= "number" then
                v65 = 1
                EmitCount = 1
            end

            local EmitDelay = descendant:GetAttribute("EmitDelay")

            if typeof(EmitDelay) == "number" and EmitDelay > 0 then
                task.delay(EmitDelay, function() -- line: 664
                    -- upvalues: descendant (copy), v65 (ref)
                    if descendant.Parent then
                        descendant:Emit(v65)
                    end
                end)
            else
                descendant:Emit(EmitCount)
            end
        end
    end

    Debris:AddItem(clone, 2)
end

local function buildFish(p52) -- line: 677
    -- upvalues: PrefabFolder (copy), prepareFish (copy)
    local Fish = PrefabFolder.Get("Fish")
    local v67 = Fish and Fish:FindFirstChild("World 1")
    local Default = v67 and v67:FindFirstChild("Default")
    local v68 = Default and Default:FindFirstChild("Great White Shark")

    if v68 and v68:IsA("Model") then
        return (prepareFish(p52, v68:Clone()))
    end

    warn(string.format("[Cutscene] fish %s not found", "Great White Shark"))

    return nil
end

local function electrify(p53, p54) -- line: 693
    -- upvalues: PrefabFolder (copy), Mutation (copy), ParticleVFX (copy), prepareFish (copy)
    local Fish = PrefabFolder.Get("Fish")
    local v69 = Fish and Fish:FindFirstChild("World 1")
    local Mutated = v69 and v69:FindFirstChild("Mutated")
    local v70 = Mutated and Mutated:FindFirstChild("Great White Shark")

    if v70 and v70:IsA("Model") then
        local clone = v70:Clone()
        local Apply = Mutation.Apply
        local Electro, Electro2 = pcall(Apply, clone, "Electro")

        if Electro then
            local v71 = prepareFish(p53, clone)

            if not (v71 and p54.Model.Parent) then
                return false
            end

            v71.Model:ScaleTo(p54.Model:GetScale())
            v71.Model:PivotTo(p54.Model:GetPivot())
            ParticleVFX.Wear(v71.Model.PrimaryPart, ParticleVFX.Mutation("Electro"))

            local LeapBody = p54.Model.PrimaryPart:FindFirstChild("LeapBody")

            if LeapBody then
                LeapBody.Parent = v71.Model.PrimaryPart
            end

            p54.Model:Destroy()
            p54.Model = v71.Model
            p54.Mouth = v71.Mouth

            return true
        end

        warn(string.format("[Cutscene] could not apply %s: %s", "Electro", (tostring(Electro2))))
        clone:Destroy()

        return false
    end

    warn(string.format("[Cutscene] no Mutated %s prefab", "Great White Shark"))

    return false
end

local function lerpShot(p55, p56, p57, p58, p59) -- line: 726
    -- upvalues: Smoothstep (copy)
    return function(p60) -- line: 727
        -- upvalues: p55 (copy), p56 (copy), p57 (copy), p58 (copy), p59 (copy), Smoothstep (copy)
        local v72 = Smoothstep(p60 / p58)

        return CFrame.lookAt(p55:Lerp(p56, v72), p57), p59[1] + (p59[2] - p59[1]) * v72
    end
end

return function(p61, p62) -- line: 733
    -- upvalues: RunService (copy), SoundService (copy), TweenService (copy), Debris (copy), PrefabFolder (copy), HideAll (copy), Iris (copy), Smoothstep (copy), Sequence (copy), Unit (copy), Unit2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), t7 (copy), t8 (copy), t9 (copy), t10 (copy), t11 (copy), t12 (copy), t13 (copy), t14 (copy), v5 (copy), v6 (copy), v7 (copy), splash (copy), ripple (copy), catchBurst (copy), breachBurst (copy), makeBobber (copy), buildStorm (copy), strikeBolt (copy), electricSparks (copy), v3 (ref), strikeBurst (copy), buildFish (copy), electrify (copy)
    local v73 = p62 and p62.HandOff

    p61:HoldDaylight()

    local v74 = p61:CloneRig(CFrame.lookAt(Vector3.new(-1244, 17.29, 89), Vector3.new(-1244, 17.29, 89) + Unit))

    if not v74 then
        warn("[Cutscene] could not clone the player's character")

        return
    end

    local RootPosition = v74.Root.Position
    local v75 = Vector3.new(-1244, 15.57, 89) + Unit * 46
    local Rod = PrefabFolder.Get("Rod")

    Rod = Rod and (Rod:FindFirstChild("Bronze Rod") or Rod:FindFirstChildWhichIsA("Tool"))

    local v76, v77 = p61:AttachRod(v74, Rod)

    if not v77 then
        local Attachment = Instance.new("Attachment")

        v77 = Attachment
        Attachment.Parent = v74.Model:FindFirstChild("RightHand") or v74.Root
    end

    local RodBack = v74.Model:FindFirstChild("RodBack")

    local function showBackRod(p63) -- line: 753
        -- upvalues: RodBack (copy)
        for _, v78 in ipairs(RodBack and RodBack:GetDescendants() or {}) do
            if v78:IsA("BasePart") then
                v78.LocalTransparencyModifier = p63 and 0 or 1
            end
        end
    end

    showBackRod(false)

    local function anim(p64) -- line: 762
        -- upvalues: p61 (copy), v74 (copy)
        return p61:LoadAnim(v74.Animator, p64)
    end

    local v79 = p61:LoadAnim(v74.Animator, "Rod Idle")
    local v80 = p61:LoadAnim(v74.Animator, "Rod Throw (Idle To Hold)")
    local v81 = p61:LoadAnim(v74.Animator, "Rod Throw (Hold)")
    local v82 = p61:LoadAnim(v74.Animator, "Rod Throw (Hold To Throw)")
    local RightUpperArm = v74.Model:FindFirstChild("RightUpperArm")
    local v83 = p61.Joint(RightUpperArm and RightUpperArm:FindFirstChild("RightShoulder"))
    local LeftUpperArm = v74.Model:FindFirstChild("LeftUpperArm")
    local v84 = p61.Joint(LeftUpperArm and LeftUpperArm:FindFirstChild("LeftShoulder"))

    local function headPos() -- line: 775
        -- upvalues: v74 (copy)
        if v74.Head then
            return v74.Head.Position
        end

        return v74.Root.Position + Vector3.new(0, 1.5, 0)
    end

    local function stopAllTracks(p65) -- line: 781
        -- upvalues: p61 (copy), v74 (copy)
        for v85 in pairs(p61.Tracks) do
            if v85.IsPlaying then
                v85:Stop(p65)
            end
        end

        for _, v86 in ipairs(v74.Animator:GetPlayingAnimationTracks()) do
            v86:Stop(p65)
        end
    end

    p61:HideOthers()
    Iris:Build()

    if HideAll.IsPushed() then
        HideAll.Keep(Iris.ScreenGui)
    end

    local v87 = buildFish(p61)

    local function placeFish(p66) -- line: 801
        -- upvalues: v87 (copy)
        if v87 then
            v87.Model:PivotTo(p66)
        end
    end

    local v88 = CFrame.new(v75 - Vector3.new(0, 60, 0))

    if v87 then
        v87.Model:PivotTo(v88)
    end

    local v89 = makeBobber(p61)

    v89.Place(v77.WorldPosition)

    local Beam = Instance.new("Beam")

    Beam.Attachment0 = v77
    Beam.Attachment1 = v89.Attachment
    Beam.Width0 = 0.07
    Beam.Width1 = 0.07
    Beam.FaceCamera = true
    Beam.Segments = 2
    Beam.Color = ColorSequence.new(Color3.fromRGB(240, 240, 240))
    Beam.Transparency = NumberSequence.new(0.15)
    Beam.LightEmission = 0.2
    Beam.Enabled = false
    Beam.Parent = p61.Folder

    local v90 = "Hidden"
    local n3 = 0
    local v91 = Vector3.new(0, 0, 0)
    local n4 = 0
    local t32 = {}

    p61:OnStep(function() -- line: 827
        -- upvalues: v75 (copy), v89 (copy), v90 (ref), n3 (ref), v91 (ref), n4 (ref), t32 (ref), Unit2 (copy)
        local elapsed = os.clock()

        if v90 == "Flight" then
            local v93 = math.clamp((elapsed - n3) / 1, 0, 1)

            v89.Place(v91:Lerp(v75, v93) + Vector3.new(0, 1, 0) * (v93 * 64 * (1 - v93) + v93 * 0.3))
        elseif v90 == "Float" then
            local v94 = elapsed - n4
            local n5 = 0

            for _, v95 in ipairs(t32) do
                local v96 = (v94 - v95[1]) / v95[3]

                if v96 > 0 and v96 < 1 then
                    n5 -= v95[2] * math.sin(v96 * 3.141592653589793)
                end
            end

            local v102 = Unit2 * math.sin(v94 * 31) * 0.06 * math.clamp(-n5, 0, 1)

            v89.Place(v75 + Vector3.new(0, 1, 0) * (n5 + 0.3 + math.sin(elapsed * 2.4) * 0.08) + v102)
        end
    end)

    local v105 = p61:Sound("TravelWaterBed", 1, 0.18)

    if v105 then
        p61:Track(v105)
    end

    p61:Letterbox(true, 0.5)

    local v106 = (if v74.Head then v74.Head.Position else v74.Root.Position + Vector3.new(0, 1.5, 0)) + Vector3.new(-0, -0.6, -0, -0)
    local v107 = RootPosition + Unit2 * -10 + Vector3.new(0, 1, 0) + Unit * 30
    local v108 = RootPosition + Unit2 * -5 + Vector3.new(0, 0.5, 0) + Unit * 12
    local n6 = 1.3

    p61:Shot(function(p67) -- line: 727
        -- upvalues: v106 (copy), v107 (copy), v108 (copy), n6 (copy), Smoothstep (copy), t5 (copy)
        local v109 = Smoothstep(p67 / n6)

        return CFrame.lookAt(v107:Lerp(v108, v109), v106), t5[1] + (t5[2] - t5[1]) * v109
    end)
    p61:Play(v79, 0, 1, true)
    p61:Sound("TravelWhoosh", 1, 0.45)

    local v110 = true

    task.delay(0.55, function() -- line: 858
        -- upvalues: p61 (copy), v80 (copy), v81 (copy), v110 (ref)
        local v111 = p61:Play(v80, 0.12, 1, false)

        p61:Sound("Reel", 1.5, 0.2)

        if v111 then
            v111.Stopped:Once(function() -- line: 862
                -- upvalues: p61 (copy), v81 (copy), v110 (ref)
                if v110 then
                    p61:Play(v81, 0.15, 1, true)
                end
            end)
        end
    end)
    p61:Wait(1.3)

    local v112 = RootPosition + Unit * 25 + Vector3.new(0, 2, 0)
    local v113 = RootPosition + Unit2 * 3.200000047683716 + Vector3.new(0, 3.2, 0) + Unit * -8

    p61:Shot(function(p68, p69) -- line: 874
        -- upvalues: RootPosition (copy), v89 (copy), v90 (ref), v112 (ref), v113 (copy), Smoothstep (copy), Unit (copy), t6 (copy)
        local v114 = if v90 == "Hidden" then RootPosition + Unit * 25 + Vector3.new(0, 2, 0) else v89.Position

        v112 = v112:Lerp(v114, 1 - math.exp(-4 * p69))

        local v117 = Smoothstep(p68 / 1.1833)

        return CFrame.lookAt(v113, v112), t6[1] + (t6[2] - t6[1]) * v117
    end)
    v110 = false

    if v81 then
        v81:Stop(0.08)
    end

    p61:Play(v82, 0.08, 1, false)
    p61:Sound("Throw", 1, nil)
    task.delay(1.3333, function() -- line: 886
        -- upvalues: p61 (copy), v79 (copy)
        p61:Play(v79, 0.25, 1, true)
    end)
    p61:Wait(0.1833)
    p61:Sound("ThrowPerfect", 1, 0.4)
    v91 = v77.WorldPosition
    n3 = os.clock()
    v90 = "Flight"
    v89.Show(true)
    Beam.Enabled = true
    p61:Wait(1)
    v90 = "Float"
    n4 = os.clock()
    splash(p61, v75, 0.1)
    ripple(p61, v75, 1.2)
    p61:Sound("CastImpact", 1.1, nil)
    p61:Wait(0.3)

    local v118 = buildStorm(p61, v75)
    local v119 = v75 + Unit2 * -2.5 + Vector3.new(0, 2.8, 0) + Unit * -5.5
    local v120 = v75 + Unit2 * -2.125 + Vector3.new(0, 2.38, 0) + Unit * -4.675000190734863
    local v121 = v75 + Vector3.new(0, 0.3, 0)
    local n7 = 0.6

    p61:Shot(function(p70) -- line: 727
        -- upvalues: v119 (copy), v120 (copy), v121 (copy), n7 (copy), Smoothstep (copy), t7 (copy)
        local v122 = Smoothstep(p70 / n7)

        return CFrame.lookAt(v119:Lerp(v120, v122), v121), t7[1] + (t7[2] - t7[1]) * v122
    end)
    n4 = os.clock()
    t32 = { { 0.2, 0.3, 0.22 } }
    task.delay(0.2, function() -- line: 911
        -- upvalues: p61 (copy), v75 (copy), ripple (copy)
        ripple(p61, v75, 1.4)
        p61:Sound("WaterPop", 1.15, 0.5)
    end)
    p61:Wait(0.6)

    local v123 = v75 + Unit2 * 24 + Vector3.new(0, 0, 0) + Unit * 8
    local v124 = v75 + Unit2 * 6 + Vector3.new(0, 0, 0) + Unit * 11
    local v125 = if v87 then v87.Mouth.Position else Vector3.new(0, 0, 0)

    local function fishByMouth(p71, p72, p73) -- line: 922
        -- upvalues: v125 (copy), Unit2 (copy)
        local v126 = Vector3.new(p72.X, 0, p72.Z)

        if v126.Magnitude < 0.001 then
            v126 = -Unit2
        end

        local v127 = CFrame.lookAt(Vector3.new(0, 0, 0), v126.Unit) * CFrame.Angles(0.2, 0, 0) * p73

        return CFrame.new(p71 - v127:VectorToWorldSpace(v125)) * v127
    end

    local v128 = p61:Anchor(v123)
    local Parent = v128.Parent
    local v129 = p61:Emitter(v128, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.2,
        Acceleration = Vector3.new(0, -12, 0),
        Rate = 45,
        Color = ColorSequence.new(v6, v5),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(3, 7),
        SpreadAngle = Vector2.new(60, 60),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            { 0, 1.2 },
            { 1, 3.2 }
        }),
        Transparency = Sequence({
            { 0, 0.4 },
            { 1, 1 }
        })
    })

    v129.Enabled = true

    local v130 = "Fin"
    local elapsed = os.clock()
    local v131 = false
    local t33 = {}

    t33[1] = v123

    local v132 = -Unit2
    local v133 = v75
    local n8 = 0
    local n9 = 0

    p61:OnStep(function(p74) -- line: 963
        -- upvalues: p61 (copy), v75 (copy), v87 (copy), v89 (copy), v123 (copy), v124 (copy), fishByMouth (copy), Parent (copy), v130 (ref), elapsed (ref), v131 (ref), t33 (copy), v132 (ref), v133 (ref), n8 (ref), n9 (ref), Smoothstep (copy), Unit (copy), Unit2 (copy), splash (copy), ripple (copy)
        if v130 == "Done" then
            return
        end

        local v134 = os.clock() - elapsed
        local v135, v136, v137

        if v130 == "Fin" then
            local v139 = math.clamp(Smoothstep(v134 / 1.3) * 0.85 + v134 / 1.3 * 0.15, 0, 1)
            local v140 = 1 - v139
            local v141 = v123 * (v140 * v140) + v124 * (v140 * 2 * v139) + v75 * (v139 * v139)
            local v142 = (v124 - v123) * (v140 * 2) + (v75 - v124) * (v139 * 2)
            local v143 = Vector3.new(v141.X, 15.22, v141.Z)

            if not (v139 < 1) then
                v142 = v132
            end

            v135 = v143
            v136 = v142
            v137 = CFrame.Angles(0, math.sin(v134 * 6) * 0.1, 0)
        elseif v130 == "Fight" then
            local v145 = Smoothstep(v134 / 0.4)
            local v149 = v75 + Unit2 * (math.sin(v134 * 2.6) * 5 * v145) + Unit * (math.sin(v134 * 2.6 * 0.63) * 2.5 * v145)

            v135 = Vector3.new(v149.X, math.sin(v134 * 9) * 0.25 + 15.22, v149.Z)

            local v152 = v135 - t33[1]

            v136 = if v152.Magnitude > 0.001 then v132:Lerp(v152.Unit, 1 - math.exp(-8 * p74)) else v132
            v137 = CFrame.Angles(0, math.sin(v134 * 15) * 0.3, math.sin(v134 * 11) * 0.2)
        else
            local v158 = Smoothstep(v134 / 0.4)

            v135 = v133:Lerp(v75 - Vector3.new(0, 8, 0), v158)
            v136 = v132
            v137 = CFrame.Angles(-0.7 * v158, 0, 0)
        end

        t33[1] = v135
        v132 = v136

        local v159 = fishByMouth(v135, v136, v137)

        if v87 then
            v87.Model:PivotTo(v159)
        end

        if v131 then
            local v160 = if v130 == "Dive" then v135.Y + 0.4 else math.max(v135.Y + 0.4, 15.620000000000001)

            v89.Place((Vector3.new(v135.X, v160, v135.Z)))
        end

        local Position = v159.Position

        Parent.CFrame = CFrame.new(Position.X, 15.77, Position.Z)

        if v130 ~= "Dive" and n8 <= v134 then
            n8 = v134 + 0.22
            ripple(p61, Position, 1.8)
        end

        if v130 == "Fight" and n9 <= v134 then
            n9 = v134 + 0.3
            splash(p61, Vector3.new(Position.X, 15.57, Position.Z) - v159.LookVector * 5, 0.18)
        end
    end)

    local v162 = v75 + Unit2 * -12 + Vector3.new(0, 2.2, 0) + Unit * -9
    local v163 = v75 + Unit2 * -9.600000381469727 + Vector3.new(0, 1.7600001, 0) + Unit * -7.200000286102295
    local v164 = v75 + Unit2 * 6 + Vector3.new(0, 0.6, 0)
    local n10 = 1.65

    p61:Shot(function(p75) -- line: 727
        -- upvalues: v162 (copy), v163 (copy), v164 (copy), n10 (copy), Smoothstep (copy), t8 (copy)
        local v165 = Smoothstep(p75 / n10)

        return CFrame.lookAt(v162:Lerp(v163, v165), v164), t8[1] + (t8[2] - t8[1]) * v165
    end)
    task.delay(0.5850000000000001, function() -- line: 1010
        -- upvalues: p61 (copy), v75 (copy), v118 (copy), v130 (ref), t33 (copy), SoundService (copy), Debris (copy), Unit (copy), Unit2 (copy), splash (copy), strikeBolt (copy), v3 (ref), strikeBurst (copy)
        if not p61.Folder.Parent or v130 ~= "Fin" then
            return
        end

        local v166 = v75 + Unit2 * -12 + Vector3.new(0, 2.2, 0) + Unit * -9
        local Unit3 = Vector3.new(t33[1].X - v166.X, 0, t33[1].Z - v166.Z).Unit
        local v169 = Unit3:Cross((Vector3.new(0, 1, 0)))
        local v170 = t33[1] + Unit3 * 22 + v169 * 6
        local v171 = Vector3.new(v170.X, 15.57, v170.Z)

        strikeBolt(p61, v171 + Vector3.new(0, 40, 0) + v169 * 6, v171, v3, 0.8)
        strikeBurst(p61, v118.Strike, v171)
        splash(p61, v171, 0.45)
        p61:Shake(0.008, 4)

        local Sound = Instance.new("Sound")

        Sound.Name = "CutsceneThunder"
        Sound.SoundId = "rbxassetid://128355632799090"
        Sound.SoundGroup = SoundService:FindFirstChild("SFX")
        Sound.Volume = 1.4
        Sound.PlaybackSpeed = 1.05
        Sound.Parent = SoundService
        Sound:Play()
        Debris:AddItem(Sound, 15)
    end)
    p61:Sound("KrakenRumble", 1.2, 0.45)
    p61:Sound("TravelSplash", 1.3, 0.25)
    task.delay(0.7150000000000001, function() -- line: 1027
        -- upvalues: p61 (copy), n4 (ref), t32 (ref)
        n4 = os.clock()
        t32 = {
            { 0, 0.35, 0.25 },
            { 0.3, 0.45, 0.25 }
        }
        p61:Sound("WaterPop", 1.3, 0.5)
    end)
    p61:Wait(1.3)
    v131 = true
    v90 = "Hooked"
    splash(p61, v75, 0.3)
    ripple(p61, v75, 2.5)
    p61:Sound("CastImpact", 0.85, 0.9)
    p61:Sound("WaterPop", 0.8, 0.7)
    p61:Shake(0.004, 5)
    p61:Wait(0.35)

    local function jointOf(p76, p77) -- line: 1046
        -- upvalues: v74 (copy)
        local v172 = v74.Model:FindFirstChild(p76)

        return v172 and v172:FindFirstChild(p77)
    end

    local UpperTorso = v74.Model:FindFirstChild("UpperTorso")
    local Waist = UpperTorso and UpperTorso:FindFirstChild("Waist")
    local RightUpperArm2 = v74.Model:FindFirstChild("RightUpperArm")
    local RightShoulder = RightUpperArm2 and RightUpperArm2:FindFirstChild("RightShoulder")
    local LeftUpperArm2 = v74.Model:FindFirstChild("LeftUpperArm")
    local t34 = {
        RightShoulder,
        LeftUpperArm2 and LeftUpperArm2:FindFirstChild("LeftShoulder")
    }
    local Handle = v76 and v76:FindFirstChild("Handle")
    local t35 = {}
    local n11 = 1

    if Handle and Handle:IsA("BasePart") then
        for _, descendant in ipairs(v76:GetDescendants()) do
            if descendant:IsA("Motor6D") and (descendant.Part0 == Handle or descendant.Part1 == Handle) then
                table.insert(t35, descendant)
            end
        end

        LeftUpperArm2 = v77.Parent

        if LeftUpperArm2 and LeftUpperArm2:IsA("BasePart") and LeftUpperArm2 ~= Handle then
            local v173 = Handle.CFrame:ToObjectSpace(LeftUpperArm2.CFrame)

            if ((Handle.CFrame * CFrame.Angles(0.017453292519943295, 0, 0) * v173 * v77.CFrame).Position - v77.WorldPosition):Dot(Handle.CFrame.UpVector) > 0 then
                n11 = -1
            end
        end
    end

    local function bendRod(p78) -- line: 1069
        -- upvalues: t35 (copy), n11 (ref), Handle (copy)
        local v174 = math.rad(p78) * n11

        for _, v175 in ipairs(t35) do
            if v175.Parent then
                if v175.Part1 == Handle then
                    v175.Transform = v175.C1:Inverse() * CFrame.Angles(-v174, 0, 0) * v175.C1
                else
                    v175.Transform = v175.C0:Inverse() * CFrame.Angles(v174, 0, 0) * v175.C0
                end
            end
        end
    end

    local t36 = {}

    t36[1] = 0

    local n12 = 0
    local connection = RunService.Stepped:Connect(function(_, p80) -- line: 1085
        -- upvalues: t34 (copy), bendRod (copy), t36 (copy), n12 (ref), Waist (copy)
        n12 *= math.exp(-6 * p80)

        if Waist then
            Waist.Transform *= CFrame.Angles(t36[1] * (n12 * 0.22 + 0.18), 0, 0)
        end

        for _, v178 in ipairs(t34) do
            v178.Transform *= CFrame.Angles(t36[1] * 0.35 * n12, 0, 0)
        end

        local v180 = math.sin(os.clock() * 17 * 3.141592653589793 * 2) * 1.3

        bendRod(t36[1] * (n12 * 16 + 18 + v180))
    end)

    local function releaseHaul() -- line: 1096
        -- upvalues: bendRod (copy), connection (copy), Waist (copy)
        connection:Disconnect()
        bendRod(0)

        if Waist then
            Waist.Transform = CFrame.identity
        end
    end

    p61:Track(releaseHaul)
    v130 = "Fight"
    elapsed = os.clock()
    n8 = 0
    n9 = 0
    v133 = t33[1]

    if v79 and not v79.IsPlaying then
        p61:Play(v79, 0.1, 1, true)
    end

    task.spawn(function() -- line: 1110
        -- upvalues: p61 (copy), t36 (copy)
        local elapsed = os.clock()

        while t36[1] < 1 and p61.Folder.Parent do
            t36[1] = math.min((os.clock() - elapsed) / 0.35, 1)
            task.wait()
        end
    end)
    p61:Shot(function(p81) -- line: 1117
        -- upvalues: v74 (copy), Smoothstep (copy), Unit (copy), Unit2 (copy), t9 (copy)
        local v182 = if v74.Head then v74.Head.Position else v74.Root.Position + Vector3.new(0, 1.5, 0)
        local v183 = v182 + Unit * (3.2 - 0.6 * Smoothstep(p81 / 0.5)) + Vector3.new(0, 0.1, 0) + Unit2 * -0.8
        local v184 = t9[1] + (t9[2] - t9[1]) * Smoothstep(p81 / 0.15)

        return CFrame.lookAt(v183, v182), v184
    end)
    p61:Punch(0.06, 5, 0.35)
    p61:Sound("WaterPop", 0.7, 0.6)

    local v185 = os.clock() + 0.5 + 2.2 + 0.4
    local insert = task.delay

    insert(math.max(0, v185 - os.clock() - 1.14), function() -- line: 1126
        -- upvalues: p61 (copy)
        if p61.Folder.Parent then
            p61:Sound("TravelRiser", 1, 0.5)
        end
    end)
    p61:Wait(0.5)
    v185 = os.clock()

    local delay

    for v187, v188 in ipairs(t4) do
        delay = task.delay
        delay(v188, function() -- line: 1136
            -- upvalues: p61 (copy), v130 (ref), n12 (ref), v187 (copy), t4 (copy)
            if not p61.Folder.Parent or v130 ~= "Fight" then
                return
            end

            local v189 = v187 / #t4

            n12 = 1
            p61:Shake(0.004 + 0.006 * v189, 5)

            local v190 = p61:Sound("Reel", 1 + 0.12 * v187, 0.35 + 0.1 * v189)

            if v190 then
                task.delay(0.28, function() -- line: 1145
                    -- upvalues: v190 (copy)
                    v190:Stop()
                end)
            end

            p61:Sound("WaterPop", 0.8 + 0.1 * v187, 0.45)

            if v187 % 2 == 0 then
                p61:Sound("TravelSplash", 1.1 + 0.05 * v187, 0.35)
            end
        end)
    end

    p61:Sound("KrakenRumble", 1, 0.55)

    local v191 = RootPosition + Unit2 * -6 + Vector3.new(0, 1.5, 0) + Unit * -4

    p61:Shot(function(p82) -- line: 1159
        -- upvalues: t33 (copy), v191 (copy), Smoothstep (copy), Unit (copy), t3 (copy), t11 (copy)
        local v192 = Smoothstep(p82 / t3[1])

        return CFrame.lookAt(v191:Lerp(v191 + Unit * 1.5, v192), t33[1] + Vector3.new(0, 1, 0)), t11[1] + (t11[2] - t11[1]) * v192
    end)
    p61:Wait(t3[1])
    p61:Shot(function(p83) -- line: 1165
        -- upvalues: v74 (copy), Smoothstep (copy), Unit (copy), Unit2 (copy), t3 (copy), t12 (copy)
        local v193 = if v74.Head then v74.Head.Position else v74.Root.Position + Vector3.new(0, 1.5, 0)
        local v194 = Smoothstep(p83 / t3[2])
        local v195 = v193 + Unit2 * 3 + Vector3.new(0, 0.3, 0) + Unit * 7.5 - Unit * 0.8 * v194

        return CFrame.lookAt(v195, v193 + Vector3.new(-0, -1, -0, -0)), t12[1] + (t12[2] - t12[1]) * v194
    end)
    p61:Wait(t3[2])
    p61:Shot(function() -- line: 1173
        -- upvalues: t33 (copy), Unit (copy), Unit2 (copy)
        return CFrame.lookAt(t33[1] + Unit2 * -9 + Vector3.new(0, 2.4, 0) + Unit * -5, t33[1] + Vector3.new(0, 0.5, 0)), 50
    end)
    p61:Wait((math.max(0, 2.2 - (os.clock() - v185))))
    v130 = "Dive"
    elapsed = os.clock()
    n8 = 0
    n9 = 0
    v133 = t33[1]

    local v196 = Vector3.new(v133.X, 15.57, v133.Z)
    local v197 = v196 + Unit2 * -2.125 + Vector3.new(0, 2.38, 0) + Unit * -4.675000190734863
    local v198 = v196 + Unit2 * -1.75 + Vector3.new(0, 1.9599999, 0) + Unit * -3.8499999046325684
    local v199 = v196 + Vector3.new(0, 0.2, 0)
    local t37 = {
        34, 31
    }
    local n13 = 0.4

    p61:Shot(function(p84) -- line: 727
        -- upvalues: v197 (copy), v198 (copy), v199 (copy), t37 (copy), n13 (copy), Smoothstep (copy)
        local v200 = Smoothstep(p84 / n13)

        return CFrame.lookAt(v197:Lerp(v198, v200), v199), t37[1] + (t37[2] - t37[1]) * v200
    end)
    v129.Enabled = false
    v196 = p61:Emitter(p61:Anchor(v196 - Vector3.new(0, 0.3, 0)), {
        Texture = "rbxassetid://77024587778878",
        Rate = 80,
        Color = ColorSequence.new(v6),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(6, 12),
        SpreadAngle = Vector2.new(35, 35),
        Size = NumberSequence.new(0.6),
        Transparency = Sequence({
            { 0, 0.2 },
            { 1, 1 }
        })
    })
    v196.Enabled = true

    if v105 then
        TweenService:Create(v105, TweenInfo.new(0.25), {
            Volume = 0.03
        }):Play()
    end

    p61:Wait(0.4)
    v196.Enabled = false
    v130 = "Done"
    t36[1] = 0
    connection:Disconnect()
    bendRod(0)

    if Waist then
        Waist.Transform = CFrame.identity
    end

    if v105 then
        TweenService:Create(v105, TweenInfo.new(0.4), {
            Volume = 0.18
        }):Play()
    end

    local v201 = false
    local X = p61:Play(v80, 0.06, 1.7, false)

    if X then
        X.Stopped:Once(function() -- line: 1211
            -- upvalues: p61 (copy), v81 (copy), v201 (ref)
            if not v201 then
                p61:Play(v81, 0.12, 1, true)
            end
        end)
    end

    p61:Pose(v74.Neck, 0.25, 0, 0, 0.4)
    p61:Pose(v74.Waist, 0.22, 0, 0, 0.35, Enum.EasingStyle.Back)
    splash(p61, v75, 1.25)
    breachBurst(p61, v75)
    p61:Sound("KrakenBreach", 1.1, 0.7)
    p61:Sound("TravelSplash", 1, 1)
    p61:Sound("CastImpact", 0.5, 1.2)
    p61:Punch(0.14, 10, 0.6)
    p61:Shake(0.012, 2.5)
    X = if v74.Head then v74.Head.Position else v74.Root.Position + Vector3.new(0, 1.5, 0)

    local v202 = X + Vector3.new(0, 1.7, 0)
    local v203 = v75 - Vector3.new(0, 8, 0)

    v129 = (v203 + v202) / 2

    local v186 = v129.X
    local Z = 55.14 - 0.5 * (v203.Y + v202.Y)

    delay = v129.Z

    local v204 = Vector3.new(v186, Z, delay)
    local n14 = 0
    local v205 = false
    local v206 = v87 == nil

    if v87 then
        v90 = "Hooked"
        v89.Show(true)
        delay = Instance.new("Attachment")
        delay.Name = "LeapBody"
        delay.Parent = v87.Model.PrimaryPart

        local v207 = false

        local function strikeShark() -- line: 1248
            -- upvalues: p61 (copy), v87 (copy), v118 (copy), SoundService (copy), Debris (copy), Unit2 (copy), strikeBolt (copy), electricSparks (copy), v3 (ref), strikeBurst (copy), electrify (copy)
            local Position = v87.Model:GetPivot().Position
            local v208 = v118.Clouds[1]

            strikeBolt(p61, if v208 then v208.Bottom else Position + Vector3.new(0, 24, 0) + Unit2 * 10, Position, v3)
            strikeBurst(p61, v118.Strike, Position)
            electricSparks(p61, Position)
            p61:Punch(0.3, 8, 0.5)
            p61:Shake(0.01, 3)

            local Sound = Instance.new("Sound")

            Sound.Name = "CutsceneThunder"
            Sound.SoundId = "rbxassetid://128355632799090"
            Sound.SoundGroup = SoundService:FindFirstChild("SFX")
            Sound.Volume = 1.8
            Sound.PlaybackSpeed = 1
            Sound.Parent = SoundService
            Sound:Play()
            Debris:AddItem(Sound, 15)
            p61:Sound("Zap", 1, 0.8)
            task.delay(0.07, function() -- line: 1259
                -- upvalues: p61 (copy), v87 (copy), electrify (copy)
                if p61.Folder.Parent then
                    electrify(p61, v87)
                end
            end)
        end

        local v210 = p61:Emitter(delay, {
            Texture = "rbxassetid://16865903588",
            LightEmission = 0.3,
            Acceleration = Vector3.new(0, -70, 0),
            Rate = 140,
            Color = ColorSequence.new(Color3.new(1, 1, 1), v5),
            Lifetime = NumberRange.new(0.6, 1.1),
            Speed = NumberRange.new(2, 6),
            SpreadAngle = Vector2.new(180, 180),
            Rotation = NumberRange.new(0, 360),
            Size = Sequence({
                { 0, 0.9 },
                { 1, 0.3 }
            }),
            Transparency = Sequence({
                { 0, 0.1 },
                { 0.8, 0.3 },
                { 1, 1 }
            })
        })

        v210.Enabled = true

        local v211 = p61:Emitter(delay, {
            Texture = "rbxassetid://8068783649",
            LightEmission = 1,
            LightInfluence = 0,
            Rate = 28,
            Color = ColorSequence.new(Color3.new(1, 1, 1), v5),
            Lifetime = NumberRange.new(0.4, 0.7),
            Speed = NumberRange.new(3, 8),
            SpreadAngle = Vector2.new(180, 180),
            Size = Sequence({
                { 0, 0.8 },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0 },
                { 1, 1 }
            })
        })

        p61:OnStep(function(_, p86) -- line: 1291
            -- upvalues: p61 (copy), v83 (copy), v84 (copy), stopAllTracks (copy), v87 (copy), v89 (copy), v201 (ref), v202 (copy), v203 (copy), v204 (copy), n14 (ref), v205 (ref), v206 (ref), v207 (ref), strikeShark (copy), v210 (copy), v211 (copy), Smoothstep (copy), Unit (copy)
            if v206 then
                return
            end

            local v213 = n14

            n14 = math.min(v213 + p86 / 1, 1)

            local v214 = n14
            local v215 = 1 - v214
            local v216 = v203 * (v215 * v215) + v204 * (v215 * 2 * v214) + v202 * (v214 * v214)
            local v217 = (v204 - v203) * (v215 * 2) + (v202 - v204) * (v214 * 2)

            if v217.Magnitude < 0.001 then
                v217 = -Unit
            end

            local v218 = 1 - 0.55 * Smoothstep((n14 - 0.6) / 0.4)

            if math.abs(v87.Model:GetScale() - v218) > 0.01 then
                v87.Model:ScaleTo(v218)
            end

            local v220 = CFrame.Angles(0, 0, 6.283185307179586 * Smoothstep(n14))
            local v221 = CFrame.lookAt(v216, v216 + v217) * v220

            if v87 then
                v87.Model:PivotTo(v221)
            end

            v89.Place(v87.Mouth.WorldPosition)

            if not v205 and n14 >= 0.42 then
                v205 = true
                p61:RampTimeScale(0.2, 0.2)
                v211.Enabled = true
                p61:Sound("CatchVeryRare", 0.85, 0.6)
                p61:Sound("Twinkle", 0.9, 0.5)
                task.delay(1.1, function() -- line: 1314
                    -- upvalues: p61 (copy)
                    p61:RampTimeScale(1, 0.3)
                    p61:Sound("Swoosh", 1.1, 0.5)
                end)
            end

            if not v207 and n14 >= 0.46 then
                v207 = true
                task.spawn(strikeShark)
            end

            if not v201 and n14 >= 0.78 then
                v201 = true
                stopAllTracks(0.1)
                v210.Enabled = false
                v211.Enabled = false
                p61:Pose(v83, 2.9, 0, 0.3, 0.25, Enum.EasingStyle.Back)
                p61:Pose(v84, 2.9, 0, -0.3, 0.25, Enum.EasingStyle.Back)
            end

            if n14 >= 1 then
                v206 = true
            end
        end)
    end

    local v222 = RootPosition + Unit2 * -22 + Vector3.new(-0, -2, -0, -0) + Unit * 18
    local v223 = v75 + Vector3.new(0, 5, 0)

    p61:Shot(function(p87, p88) -- line: 1339
        -- upvalues: RootPosition (copy), v87 (copy), v205 (ref), v222 (copy), v223 (ref), Smoothstep (copy), t10 (copy)
        local v224 = if v87 then v87.Model:GetPivot().Position:Lerp(RootPosition, 0.25) else RootPosition

        v223 = v223:Lerp(v224, 1 - math.exp(-5 * p88))

        local v228 = t10[1] + (t10[2] - t10[1]) * (if v205 then Smoothstep(p87 / 1.5) else 0)

        return CFrame.lookAt(v222, v223), v228
    end)

    local v229 = os.clock() + 8

    while not v206 and os.clock() < v229 do
        task.wait()
    end

    p61:SetTimeScale(1)
    Beam.Enabled = false
    v89.Show(false)

    if v76 then
        v76:Destroy()
    end

    stopAllTracks(0.1)
    showBackRod(true)
    v118.Clear()
    p61:Pose(v74.Neck, 0.3, 0, 0, 0.25)
    p61:Pose(v74.Waist, -0.05, 0, 0, 0.3)

    local elapsed2 = os.clock()

    if v87 then
        v87.Model:ScaleTo(0.45)
        p61:Emitter(p61:Anchor(v202), {
            Texture = "rbxassetid://8068783649",
            LightEmission = 1,
            LightInfluence = 0,
            Acceleration = Vector3.new(0, 2, 0),
            Rate = 14,
            Color = ColorSequence.new(v7, Color3.fromRGB(255, 246, 200)),
            Lifetime = NumberRange.new(0.8, 1.3),
            Speed = NumberRange.new(1, 3),
            SpreadAngle = Vector2.new(180, 180),
            Size = Sequence({
                { 0, 0.5 },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0.1 },
                { 1, 1 }
            })
        }).Enabled = true
        p61:OnStep(function() -- line: 1380
            -- upvalues: v74 (copy), v87 (copy), elapsed2 (copy), Unit2 (copy)
            local v230 = os.clock() - elapsed2
            local v233 = math.abs((math.sin(v230 * 7))) * 0.12
            local v237 = CFrame.Angles(0, math.sin(v230 * 11) * 0.18, math.sin(v230 * 7) * 0.05)
            local v238 = (if v74.Head then v74.Head.Position else v74.Root.Position + Vector3.new(0, 1.5, 0)) + Vector3.new(0, 1, 0) * (v233 + 1.7)
            local v239 = CFrame.lookAt(v238, v238 + Unit2) * v237

            if v87 then
                v87.Model:PivotTo(v239)
            end
        end)
    end

    catchBurst(p61, v202)
    p61:Punch(0.15, 6, 0.4)
    p61:Sound("Magic_Explosion", 1.1, 0.45)
    p61:Sound("Twinkle", 1.2, 0.5)

    for v240, v241 in ipairs(t14) do
        task.delay(0.25 + (v240 - 1) * 0.22, function() -- line: 1393
            -- upvalues: p61 (copy), v74 (copy), v240 (copy), v241 (copy)
            local v242 = if v240 % 2 == 1 then 1 else -1

            p61:Pose(v74.Neck, 0.3, 0, v242 * 0.14, 0.14)
            p61:Sound("BubblePop", v241, 0.35)
        end)
    end

    p61:Shot(function(p89) -- line: 1399
        -- upvalues: v74 (copy), Smoothstep (copy), Unit (copy), Unit2 (copy), t13 (copy)
        local v243 = if v74.Head then v74.Head.Position else v74.Root.Position + Vector3.new(0, 1.5, 0)
        local v244 = t13[1] + (t13[2] - t13[1]) * Smoothstep(p89 / 2)
        local v245 = v243 + (Unit * math.cos(v244) + Unit2 * math.sin(v244)) * 12 + Vector3.new(-0, -0.3, -0, -0)

        return CFrame.lookAt(v245, v243 + Vector3.new(0, 1.2, 0)), 55
    end)
    p61:Wait(1.5)
    p61:Sound("Swoosh", 0.9, 0.5)
    Iris:In()
    v74.Model:Destroy()

    if v87 then
        v87.Model:Destroy()
    end

    if v105 then
        v105:Stop()
    end

    if v73 then
        v105 = p61.Player.Character

        local HumanoidRootPart = v105 and v105:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart then
            local Unit = Vector3.new(HumanoidRootPart.CFrame.LookVector.X, 0, HumanoidRootPart.CFrame.LookVector.Z).Unit
            local v246 = HumanoidRootPart.Position + Vector3.new(0, 1.5, 0)

            p61:Shot(function() -- line: 1425
                -- upvalues: Unit (copy), v246 (copy)
                return CFrame.lookAt(v246 + Unit * 11 + Vector3.new(0, 3, 0), v246), 70
            end)
        end

        p61.KeepCamera = true
        v73()
    end

    task.delay(0.16999999999999998, function() -- line: 1433
        -- upvalues: Iris (copy)
        Iris:Out()
    end)
    p61:Wait(0.12)
end
