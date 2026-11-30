-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local Device = require(ReplicatedStorage.Shared.Modules.Interaction.Device)
local PetArea = require(ReplicatedStorage.Shared.Modules.Pond.PetArea)
local LocalPlayer = Players.LocalPlayer
local v1 = Color3.fromRGB(255, 215, 80)
local v2 = Color3.fromRGB(255, 221, 51)
local v3 = Color3.fromRGB(40, 28, 18)
local v4 = Color3.fromRGB(224, 204, 162)
local t1 = {
    Common = 0.5,
    Uncommon = 0.65,
    Rare = 0.85,
    Epic = 1.05,
    Legendary = 1.3,
    Mythic = 1.6,
    Secret = 1.75,
    Exclusive = 1.6
}
local t2 = {
    Streak = "rbxassetid://10439119562",
    Speck = "rbxassetid://8068783649",
    Starburst = "rbxassetid://6967022163",
    Starburst2 = "rbxassetid://2850138336",
    Ring = "rbxassetid://10176632695",
    Glint = "rbxasset://textures/particles/sparkles_main.dds"
}
local t3 = {
    Knock = {
        Name = "U9EggThud",
        Volume = 0.6
    },
    Rattle = {
        Name = "U9EggRattle",
        Volume = 0.55
    },
    Crack = {
        Name = "U9GenEggCrack",
        Volume = 0.6
    },
    Burst = {
        Name = "U9GenEggBurst",
        Volume = 0.6
    },
    Tick = {
        Name = "Popping",
        Volume = 0.18,
        Speed = 2.2,
        Vary = 0.06
    },
    Hit = {
        Name = "U9TitleHit",
        Volume = 0.55
    },
    Shimmer = {
        Name = "U9Shimmer",
        Volume = 0.5
    },
    Shiny = {
        Name = "ConfettiBurst",
        Volume = 0.5
    },
    Firework = {
        Name = "FireworkBurst",
        Volume = 0.35
    },
    Discovery = {
        Name = "Levelup",
        Volume = 0.45
    },
    Land = {
        Name = "Popping",
        Volume = 0.4,
        Vary = 0.08
    },
    Place = {
        Name = "U9Plop",
        Volume = 0.5,
        Vary = 0.08
    },
    PlaceThud = {
        Name = "U9EggThud",
        Volume = 0.3
    },
    Ready = {
        Name = "U9Shimmer",
        Volume = 0.45
    },
    Heartbeat = {
        Name = "U9EggThud",
        Volume = 0.35,
        Speed = 0.75
    }
}
local t4 = {
    Shake = "SFX.U9EggRattle",
    Strain = "SFX.U9EggRattle",
    Knock = "SFX.U9EggThud",
    Heartbeat = "SFX.U9EggThud",
    Grow = "SFX.U9GenEggRiser",
    Explosion = "SFX.U9GenEggBurst"
}
local t5 = {
    FX = false,
    Textures = t2
}

local function easeOutQuart(p1) -- line: 149
    return 1 - (1 - p1) ^ 4
end

local function easeInOutSine(p2) -- line: 153
    return -(math.cos(3.141592653589793 * p2) - 1) / 2
end

local function spring(p3) -- line: 158
    return 1 - math.exp(p3 * -7) * math.cos(p3 * 9)
end

local function anchorPart(p4, p5, p6) -- line: 163
    local Part = Instance.new("Part")

    Part.Name = p6
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Position = p5
    Part.Parent = p4

    return Part
end

local function styleEmitter(p7, p8) -- line: 179
    -- upvalues: t2 (copy)
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = p8.Texture or t2.Glint

    if p8.Orientation then
        ParticleEmitter.Orientation = p8.Orientation
    end

    ParticleEmitter.Rate = p8.Rate or 0
    ParticleEmitter.Lifetime = p8.Lifetime or NumberRange.new(0.5, 0.9)
    ParticleEmitter.Speed = p8.Speed or NumberRange.new(10, 20)
    ParticleEmitter.SpreadAngle = p8.Spread or Vector2.new(180, 180)
    ParticleEmitter.Size = p8.Size or NumberSequence.new(0.6, 0)
    ParticleEmitter.Transparency = p8.Transparency or NumberSequence.new(0.15, 1)
    ParticleEmitter.LightEmission = p8.LightEmission or 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Color = p8.Color or ColorSequence.new(Color3.new(1, 1, 1))

    if p8.Acceleration then
        ParticleEmitter.Acceleration = p8.Acceleration
    end

    if p8.Drag then
        ParticleEmitter.Drag = p8.Drag
    end

    if p8.Rotation then
        ParticleEmitter.Rotation = p8.Rotation
        ParticleEmitter.RotSpeed = p8.RotSpeed or NumberRange.new(0)
    end

    ParticleEmitter.Parent = p7

    return ParticleEmitter
end

function t5.Sound(p9, p10, p11) -- line: 209
    -- upvalues: t3 (copy)
    local v9 = t3[p10]

    if v9 then
        local v10 = (v9.Speed or 1) * (1 + (math.random() * 2 - 1) * (v9.Vary or 0))

        if p11 then
            p9.Modules.Sound.PlayAt({
                RollOffMaxDistance = 140,
                Name = v9.Name,
                Position = p11,
                Volume = v9.Volume,
                PlaybackSpeed = v10
            })
        else
            p9.Modules.Sound.Play({
                Name = v9.Name,
                Volume = v9.Volume,
                PlaybackSpeed = v10
            })
        end
    end
end

function t5.RarityColor(p12, p13) -- line: 222
    local RaritySequence = p12.Utils.Text.Visuals.RaritySequence

    p13 = p13 or "Common"

    local ok, result = pcall(RaritySequence, p13)

    if not ok or typeof(result) ~= "ColorSequence" then
        return Color3.fromRGB(255, 255, 255)
    end

    return result.Keypoints[1].Value
end

function t5.Level(_, p15, p16) -- line: 231
    -- upvalues: t1 (copy)
    local v12 = t1[p15 or ""] or 0.5

    if p16 then
        v12 += 0.25
    end

    return (math.min(v12, 1.85))
end

function t5.Watching(p17, p18) -- line: 240
    if not p18.Presentation then
        return p17.Controllers.Islands:CurrentPond() == p18.Owner
    end

    local Cancelled = p18.Presentation.Cancelled

    return not (Cancelled and Cancelled())
end

function t5.Burst(_, p20, p21, p22, p23, p24) -- line: 250
    -- upvalues: RunService (copy), Debris (copy), t2 (copy), styleEmitter (copy)
    local Part = Instance.new("Part")

    Part.Name = "RevealBurst"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Position = p20
    Part.Parent = p24
    styleEmitter(Part, {
        LightEmission = 0.7,
        Drag = 4,
        Texture = t2.Glint,
        Color = ColorSequence.new(p21, Color3.new(1, 1, 1)),
        Size = NumberSequence.new(0.9, 0),
        Transparency = NumberSequence.new(0, 1),
        Lifetime = NumberRange.new(0.5, 1),
        Speed = NumberRange.new(8, 16)
    }):Emit(p22)

    local Part2 = Instance.new("Part")

    Part2.Name = "RevealRing"
    Part2.Shape = Enum.PartType.Cylinder
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Material = Enum.Material.Neon
    Part2.Color = p21
    Part2.Size = Vector3.new(0.15, 0.5, 0.5)
    Part2.CFrame = CFrame.new(p20) * CFrame.Angles(0, 0, 1.5707963267948966)
    Part2.Parent = p24
    task.spawn(function() -- line: 277
        -- upvalues: p23 (copy), Part2 (copy), RunService (copy)
        local elapsed = os.clock()

        while Part2.Parent do
            local v14 = math.min((os.clock() - elapsed) / 0.45, 1)
            local v15 = p23 * (1 - (1 - v14) ^ 4) + 0.5

            Part2.Size = Vector3.new(0.15, v15, v15)
            Part2.Transparency = v14 * 0.8 + 0.2

            if v14 >= 1 then
                break
            end

            RunService.Heartbeat:Wait()
        end

        Part2:Destroy()
    end)
    Debris:AddItem(Part, 1.5)
end

function t5.HouseBurst(_, p26, p27, p28, p29, p30, p31) -- line: 296
    -- upvalues: Debris (copy), t2 (copy), styleEmitter (copy)
    local Part = Instance.new("Part")

    Part.Name = "RevealHit"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Position = p26
    Part.Parent = p30

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part
    Debris:AddItem(Part, 2.5)

    local v16 = p27 * (p28 * 0.21 + 0.13)
    local v18 = math.min(1, p28 * 0.275 + 0.45)
    local v19 = Color3.new(1, 1, 1)
    local v20 = ColorSequence.new({
        ColorSequenceKeypoint.new(0, v19:Lerp(p29, 0.35)),
        ColorSequenceKeypoint.new(0.45, p29),
        ColorSequenceKeypoint.new(1, p29:Lerp(Color3.new(), 0.35))
    })

    local function flashStar(p32) -- line: 310
        -- upvalues: Attachment (copy), v16 (copy), v20 (copy), styleEmitter (copy)
        return (styleEmitter(Attachment, {
            Texture = p32,
            Lifetime = NumberRange.new(0.34, 0.46),
            Speed = NumberRange.new(0),
            Rotation = NumberRange.new(0, 360),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.25, v16 * 5),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.6, 0.2),
                NumberSequenceKeypoint.new(1, 1)
            }),
            Color = v20
        }))
    end

    local v21 = flashStar(t2.Starburst)
    local v22 = flashStar(t2.Starburst2)
    local v23 = styleEmitter(Attachment, {
        Texture = t2.Ring,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Lifetime = NumberRange.new(0.5, 0.62),
        Speed = NumberRange.new(0),
        Rotation = NumberRange.new(0, 360),
        Size = NumberSequence.new(v16 * 0.6, v16 * (p28 * 3 + 3)),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.5, 0.45),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Color = v20
    })
    local v25 = styleEmitter(Attachment, {
        Drag = 2.2,
        Texture = t2.Speck,
        Lifetime = NumberRange.new(0.6, 1.15),
        Speed = NumberRange.new(p27 * 2.2 * v18, p27 * 5 * v18),
        Acceleration = Vector3.new(0, -p27 * 3, 0),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-320, 320),
        Size = NumberSequence.new(v16 * 0.5, 0),
        Transparency = NumberSequence.new(0, 1),
        Color = ColorSequence.new(p29, v19)
    })
    local v26 = styleEmitter(Attachment, {
        Drag = 3,
        Texture = t2.Streak,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Lifetime = NumberRange.new(0.4, 0.7),
        Speed = NumberRange.new(p27 * 4 * v18, p27 * 8 * v18),
        Size = NumberSequence.new(v16 * 0.9, 0),
        Transparency = NumberSequence.new(0, 1),
        Color = v20
    })

    v21:Emit(p28 >= 1.3 and 2 or 1)
    v23:Emit(1)
    v25:Emit((math.max(10, (math.round((p28 - 1) * 56 + 34)))))
    v26:Emit((math.max(4, (math.round((p28 - 1) * 16 + 10)))))
    task.delay(0.06, function() -- line: 372
        -- upvalues: v22 (copy)
        if v22.Parent then
            v22:Emit(1)
        end
    end)

    if p28 >= 0.95 then
        task.delay(0.09, function() -- line: 378
            -- upvalues: v21 (copy), v23 (copy)
            if v21.Parent then
                v21:Emit(1)
                v23:Emit(1)
            end
        end)
    end

    if not p31 then
        return
    end

    styleEmitter(Attachment, {
        Drag = 2,
        Acceleration = Vector3.new(0, 8, 0),
        Texture = t2.Streak,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Lifetime = NumberRange.new(0.4, 0.65),
        Speed = NumberRange.new(p27 * 3 * v18, p27 * 5 * v18),
        Spread = Vector2.new(14, 14),
        Size = NumberSequence.new(v16 * 1.1, 0),
        Transparency = NumberSequence.new(0, 1),
        Color = v20
    }):Emit((math.round(p28 * 4 + 8)))
end

function t5.StageRing(_, p34, p35, p36, p37, p38) -- line: 403
    -- upvalues: t2 (copy), styleEmitter (copy)
    local Part = Instance.new("Part")

    Part.Name = "RevealStage"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Position = p34
    Part.Parent = p38

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local t7 = {}
    local v33 = styleEmitter(Attachment, {
        Rate = 2.5,
        LightEmission = 0.8,
        Texture = t2.Ring,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Lifetime = NumberRange.new(1.2),
        Speed = NumberRange.new(0),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-24, 24),
        Size = NumberSequence.new(p35 * 1.7, p35 * 2.1),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.3, 0.62),
            NumberSequenceKeypoint.new(0.7, 0.66),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Color = ColorSequence.new(p37)
    })

    v33.ZOffset = -1
    table.insert(t7, v33)

    if p36 >= 1.1 then
        local v34 = styleEmitter(Attachment, {
            Rate = 1.6,
            LightEmission = 0.8,
            Texture = t2.Ring,
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Lifetime = NumberRange.new(1.5),
            Speed = NumberRange.new(0),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(14, 14),
            Size = NumberSequence.new(p35 * 2.4, p35 * 2.9),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.3, 0.78),
                NumberSequenceKeypoint.new(1, 1)
            }),
            Color = ColorSequence.new(p37:Lerp(Color3.new(1, 1, 1), 0.4))
        })

        v34.ZOffset = -1
        table.insert(t7, v34)
    end

    return t7
end

function t5.Dust(_, p40, p41, p42, p43) -- line: 453
    -- upvalues: Debris (copy), v4 (copy), t2 (copy), styleEmitter (copy)
    local v35 = p40 + Vector3.new(0, 0.1, 0)
    local Part = Instance.new("Part")

    Part.Name = "RevealDust"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Position = v35
    Part.Parent = p43

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part
    Debris:AddItem(Part, 1.5)
    styleEmitter(Attachment, {
        LightEmission = 0.5,
        Texture = t2.Ring,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Lifetime = NumberRange.new(0.45),
        Speed = NumberRange.new(0),
        Rotation = NumberRange.new(0, 360),
        Size = NumberSequence.new(p41 * 0.4, p41 * 2.2),
        Transparency = NumberSequence.new(0.35, 1),
        Color = ColorSequence.new(p42 or v4)
    }):Emit(1)
    styleEmitter(Attachment, {
        Drag = 4,
        Acceleration = Vector3.new(0, -10, 0),
        LightEmission = 0,
        Texture = t2.Speck,
        Lifetime = NumberRange.new(0.4, 0.75),
        Speed = NumberRange.new(p41 * 1.2, p41 * 2.6),
        Spread = Vector2.new(75, 75),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-200, 200),
        Size = NumberSequence.new(0.35, 0),
        Transparency = NumberSequence.new(0.1, 1),
        Color = ColorSequence.new(v4)
    }):Emit((math.floor(p41 * 2 + 8)))
end

function t5.PetModel(p44, p45, p46, p47, p48) -- line: 488
    local Pet = p44.Content.Item.Pet
    local GetInstance = Pet.GetInstance
    local t9 = {
        Name = p45,
        Data = {
            Shiny = p46 or nil
        }
    }
    local ok, result = pcall(GetInstance, Pet, t9)

    if not ok or not result then
        return nil
    end

    for _, descendant in ipairs(result:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        elseif descendant:IsA("LuaSourceContainer") then
            descendant:Destroy()
        elseif descendant:IsA("ProximityPrompt") then
            descendant:Destroy()
        elseif descendant:IsA("BillboardGui") then
            descendant:Destroy()
        end
    end

    local _, BoundingBox = result:GetBoundingBox()

    result:ScaleTo(result:GetScale() * p47 / math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z, 0.001))

    local BoundingBox2, BoundingBox3 = result:GetBoundingBox()
    local t10 = {
        Model = result,
        Name = p45,
        Base = result:GetScale(),
        Height = BoundingBox3.Y,
        Width = math.max(BoundingBox3.X, BoundingBox3.Z),
        Bottom = result:GetPivot():PointToObjectSpace((BoundingBox2 * CFrame.new(0, -BoundingBox3.Y / 2, 0)).Position)
    }

    result.Parent = p48

    return t10
end

function t5.Pose(_, p50, p51, p52, p53) -- line: 521
    local Model = p50.Model

    if math.abs(Model:GetScale() - p50.Base * p53) > 5E-04 * p50.Base then
        Model:ScaleTo((math.max(p50.Base * p53, p50.Base * 0.001)))
    end

    Model:PivotTo(CFrame.new(p51) * p52 * CFrame.new(-p50.Bottom * p53))
end

local function addSilhouette(p54) -- line: 530
    local Highlight = Instance.new("Highlight")

    Highlight.Name = "SilhouetteHighlight"
    Highlight.FillColor = Color3.new(0, 0, 0)
    Highlight.FillTransparency = 0
    Highlight.OutlineColor = Color3.new(0, 0, 0)
    Highlight.OutlineTransparency = 1
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.Parent = p54

    return Highlight
end

local function addWinnerHighlight(p55, p56) -- line: 543
    -- upvalues: TweenService (copy)
    local Highlight = Instance.new("Highlight")

    Highlight.Name = "WinnerHighlight"
    Highlight.FillColor = Color3.new(1, 1, 1):Lerp(p56, 0.3)
    Highlight.FillTransparency = 0.45
    Highlight.OutlineColor = p56
    Highlight.OutlineTransparency = 0
    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    Highlight.Parent = p55
    TweenService:Create(Highlight, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FillTransparency = 1
    }):Play()

    return Highlight
end

function t5.SimpleCrack(p57, p58, p59, p60, p61) -- line: 558
    -- upvalues: RunService (copy), Debris (copy)
    local v42 = p59:ToObjectSpace((p58:GetPivot()))
    local Scale = p58:GetScale()
    local BoundingBox, BoundingBox2 = p58:GetBoundingBox()
    local BoundingBoxPosition = BoundingBox.Position
    local elapsed = os.clock()
    local t11 = {
        0.15, 0.35, 0.55, 0.72, 0.86
    }
    local n1 = 0

    while true do
        local v43 = (os.clock() - elapsed) / 2.2

        if v43 >= 1 then
            break
        end

        if n1 < #t11 and t11[n1 + 1] <= v43 then
            n1 += 1
            p57:Sound(n1 <= 3 and "Knock" or "Crack", BoundingBoxPosition)
        end

        local v46 = math.rad(4 + 14 * v43)
        local v48 = math.sin(os.clock() * (18 + 20 * v43)) * v46

        p58:ScaleTo(Scale * (1 + 0.12 * v43))
        p58:PivotTo(p59 * CFrame.Angles(v48 * 0.4, 0, v48) * v42)
        RunService.Heartbeat:Wait()
    end

    p57:Sound("Burst", BoundingBoxPosition)

    for _, descendant in ipairs(p58:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local v49 = descendant.Position - BoundingBoxPosition
            local v50 = if v49.Magnitude > 0.01 then v49.Unit else Vector3.new(0, 1, 0)
            local _CFrame = descendant.CFrame
            local v51 = CFrame.Angles(math.random() * 3, math.random() * 3, math.random() * 3)

            task.spawn(function() -- line: 590
                -- upvalues: descendant (copy), _CFrame (copy), v51 (copy), v50 (copy), RunService (copy)
                local elapsed = os.clock()

                while descendant.Parent do
                    local v53 = math.min((os.clock() - elapsed) / 0.6, 1)

                    descendant.CFrame = (_CFrame + v50 * 6 * (1 - (1 - v53) ^ 4) + Vector3.new(0, v53 * 3 - v53 * 6 * v53, 0)) * v51:Lerp(CFrame.identity, 1 - v53)
                    descendant.Transparency = v53

                    if v53 >= 1 then
                        break
                    end

                    RunService.Heartbeat:Wait()
                end
            end)
        end
    end

    Debris:AddItem(p58, 0.8)
    p57:Burst(BoundingBoxPosition, p60, 40, BoundingBox2.Y * 2.5, p61)

    return BoundingBoxPosition
end

function t5.Crack(p62, p63, p64, p65, p66) -- line: 609
    -- upvalues: t4 (copy)
    local CrackSequence = script:FindFirstChild("CrackSequence")

    if CrackSequence then
        local _require = require
        local ok, result = pcall(_require, CrackSequence)

        if ok and type(result) == "table" and result.Play then
            return result.Play(p63, p64, {
                TimeScale = 0.75,
                Parent = p66,
                Tint = p65,
                Sounds = t4
            })
        end
    end

    return p62:SimpleCrack(p63, p64, p65, p66)
end

function t5.Pool(p67, p68) -- line: 626
    local t12 = {}
    local n2 = 0

    for v56, v57 in pairs(p68.Odds) do
        if p67.Content.Item.Pet.Items[v56] then
            table.insert(t12, {
                Name = v56,
                Odds = v57
            })
            n2 += v57
        end
    end

    table.sort(t12, function(p69, p70) -- line: 634
        return p69.Odds > p70.Odds
    end)

    return t12, n2
end

function t5.Conveyor(_, p72) -- line: 644
    local Position = p72.Position
    local v58 = -p72.LookVector * Vector3.new(1, 0, 1)
    local v59 = if v58.Magnitude > 0.01 then v58.Unit else Vector3.new(0, 0, -1)
    local v60 = Position + Vector3.new(0, 0.5, 0)

    return v60, Vector3.new(-v59.Z, 0, v59.X), CFrame.lookAt(v60, v60 + v59).Rotation
end

function t5.Reel(p73, p74, p75, p76, p77, p78, p79, p80) -- line: 655
    -- upvalues: RunService (copy), addSilhouette (copy)
    local v62, v63 = p73:Pool(p75)

    if #v62 == 0 then
        return nil
    end

    local function pick() -- line: 660
        -- upvalues: v62 (copy), v63 (copy)
        local v64 = math.random() * v63

        for _, v65 in ipairs(v62) do
            v64 -= v65.Odds

            if v64 < 0 then
                return v65.Name
            end
        end

        return v62[#v62].Name
    end

    local t14 = {}

    for i = 1, 26 do
        t14[i] = pick()
    end

    t14[22] = p74.Pet

    local Name = v62[#v62].Name

    if Name ~= p74.Pet and math.random() < 0.1 then
        t14[23] = Name
    end

    local PE07 = p73.Config.PolishConfig.PE07
    local v66 = if PE07.Enabled and p80 and p80 >= 1.25 then PE07.Stretch else 0
    local v67 = 1 - PE07.TailShare
    local t15 = {}
    local t16 = {}
    local elapsed = os.clock()
    local n3 = 0
    local v68

    while true do
        local v69 = os.clock() - elapsed
        local v71 = math.min(v69 / 4, 1)

        if v66 > 0 and v67 < v71 then
            local v72 = v69 - v67 * 4

            v71 = math.min(v67 + PE07.TailShare * v72 / (PE07.TailShare * 4 + v66), 1)

            if v71 < 1 and n3 <= os.clock() then
                n3 = os.clock() + PE07.BeatEvery
                p73:Sound("Heartbeat", p76)
            end
        end

        local v74 = (1 - (1 - v71) ^ 4) * 19.4

        for i = 1, 26 do
            local v75 = 3.6 - (i - 1) * 1 + v74
            local v76 = v75 >= 0 and v75 <= 4
            local v77 = t15[i]
            local v78 = v77

            if v76 and v77 == nil then
                v78 = p73:PetModel(t14[i], i == 22 and p74.Shiny, 2.6, p79)

                if v78 then
                    v78.Silhouette = addSilhouette(v78.Model)
                end

                t15[i] = v78 or false
            end

            if v78 then
                if v76 then
                    local v80 = math.abs(v75 - 2)
                    local v81 = if v80 <= 1 then 1 - v80 * 0.45 * v80 else (2 - v80) * 0.55

                    p73:Pose(v78, p76 + p77 * (v75 - 2) * 2.6, p78, (math.max(v81, 0.02)))

                    local Silhouette = v78.Silhouette

                    if v80 >= 0.32 then
                        Silhouette.FillTransparency = 0
                    else
                        Silhouette.FillTransparency = 1 - v80 / 0.32
                    end
                elseif i ~= 22 then
                    v78.Model:Destroy()
                    t15[i] = false
                end
            end

            if v75 >= 2 and not t16[i] then
                t16[i] = true

                if v71 < 1 or i == 22 then
                    p73:Sound("Tick", p76)
                end
            end
        end

        if p73:Watching(p74) then
            if v71 >= 1 then
                v68 = false
                break
            end

            RunService.Heartbeat:Wait()
            continue
        end

        v68 = true
        break
    end

    local v82 = t15[22] or nil

    t15[22] = nil

    for _, v83 in pairs(t15) do
        if v83 then
            local Scale = v83.Model:GetScale()

            task.spawn(function() -- line: 745
                -- upvalues: v83 (copy), Scale (copy), RunService (copy)
                local elapsed = os.clock()

                while v83.Model.Parent do
                    local v85 = math.min((os.clock() - elapsed) / 0.25, 1)

                    v83.Model:ScaleTo((math.max(Scale * (1 - v85), v83.Base * 0.001)))

                    if v85 >= 1 then
                        break
                    end

                    RunService.Heartbeat:Wait()
                end

                v83.Model:Destroy()
            end)
        end
    end

    return if not v68 then v82 else nil
end

function t5.NameTag(p81, p82, p83, p84) -- line: 768
    -- upvalues: TweenService (copy), Device (copy), v2 (copy), v3 (copy)
    local v88 = p81.Content.Item.Pet.Items[p82.Pet]
    local Rarity = v88 and v88.Rarity or ""
    local v89 = if Device:Get() == "Mobile" then 1.25 else 1
    local ViewportSize = workspace.CurrentCamera.ViewportSize
    local v92 = math.min(v89 * 300, ViewportSize.X * 0.45)
    local v93 = v92 * 100 / 300
    local Part = Instance.new("Part")

    Part.Name = "RevealTag"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Position = p83
    Part.Parent = p84

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "HatchTag"
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    BillboardGui.SizeOffset = Vector2.new(0, 0.5)
    BillboardGui.Size = UDim2.fromOffset(v92 * 0.6, v93 * 0.6)
    BillboardGui.Adornee = Part
    BillboardGui.Parent = Part

    local t17 = {
        Gui = BillboardGui,
        Labels = {},
        Strokes = {},
        Tweens = {}
    }

    local function line(p85, p86, p87, p88) -- line: 788
        -- upvalues: BillboardGui (copy), t17 (copy), v3 (copy)
        local TextLabel = Instance.new("TextLabel")

        TextLabel.Name = p85
        TextLabel.BackgroundTransparency = 1
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        TextLabel.Position = UDim2.fromScale(p87.X, p87.Y)
        TextLabel.Size = UDim2.fromScale(p88.X, p88.Y)
        TextLabel.Font = Enum.Font.FredokaOne
        TextLabel.TextScaled = true
        TextLabel.Text = p86
        TextLabel.TextColor3 = Color3.new(1, 1, 1)
        TextLabel.Parent = BillboardGui

        local UIStroke = Instance.new("UIStroke")

        UIStroke.Color = v3
        UIStroke.Thickness = 3
        UIStroke.Parent = TextLabel
        table.insert(t17.Labels, TextLabel)
        table.insert(t17.Strokes, UIStroke)

        return TextLabel
    end

    local v94 = line("PetName", tostring(p82.Pet), Vector2.new(0.5, 0.32), Vector2.new(1, 0.64))
    local v95 = line("Rarity", string.upper(Rarity), Vector2.new(0.5, 0.81), Vector2.new(1, 0.3))

    if v88 then
        p81.Utils.Text.Visuals.PaintRarity(v94, Rarity)
        p81.Utils.Text.Visuals.PaintRarity(v95, Rarity)
    end

    local v96 = if p82.New and p82.Shiny then "NEW SHINY!"
        elseif p82.New then "NEW DISCOVERY!"
        elseif p82.Shiny then "SHINY!"
        else nil

    if v96 then
        local v97 = line("Badge", v96, Vector2.new(0.5, -0.17), Vector2.new(0.82, 0.38))

        v97.TextColor3 = v2

        local UIScale = Instance.new("UIScale")

        UIScale.Scale = 0
        UIScale.Parent = v97
        TweenService:Create(UIScale, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play()
        task.delay(0.4, function() -- line: 827
            -- upvalues: t17 (copy), UIScale (copy), TweenService (copy)
            if UIScale.Parent then
                local tween = TweenService:Create(UIScale, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                    Scale = 1.08
                })

                tween:Play()
                table.insert(t17.Tweens, tween)
            end
        end)

        if p82.New then
            p81:Sound("Discovery", p83)
        end
    end

    TweenService:Create(BillboardGui, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.fromOffset(v92, v93)
    }):Play()

    return t17
end

function t5.FadeTag(_, p90) -- line: 845
    -- upvalues: TweenService (copy)
    local v98 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    for _, v99 in ipairs(p90.Tweens) do
        v99:Cancel()
    end

    for _, v100 in ipairs(p90.Labels) do
        TweenService:Create(v100, v98, {
            TextTransparency = 1
        }):Play()
    end

    for _, v101 in ipairs(p90.Strokes) do
        TweenService:Create(v101, v98, {
            Transparency = 1
        }):Play()
    end
end

function t5.PlayIdle(p91, p92) -- line: 858
    local v102 = p91.Config.PetConfig.Animations[p92.Name]
    local v103 = p92.Model:FindFirstChildWhichIsA("Animator", true)

    if v102 and v102.Idle and v103 then
        local Animation = Instance.new("Animation")

        Animation.AnimationId = v102.Idle

        local LoadAnimation = v103.LoadAnimation
        local ok, result = pcall(LoadAnimation, v103, Animation)

        if ok and result then
            result.Looped = true
            result:Play(0.2)
        end
    end
end

function t5.LandingTarget(p93, p94, p95) -- line: 875
    -- upvalues: Players (copy), PetArea (copy)
    local Presentation = p94.Presentation

    if Presentation then
        return Presentation.Landing, Presentation.LandingScale or 1
    end

    local PlayerByUserId = Players:GetPlayerByUserId(p94.Owner)

    PlayerByUserId = PlayerByUserId and PlayerByUserId.Character and PlayerByUserId.Character:FindFirstChild("HumanoidRootPart")

    if p94.Destination == "Follow" then
        local v104 = p93.Content.Item.Pet.Items[p94.Pet]
        local v105 = if v104 then p93.Config.PetConfig.SizeOf(v104) else 2.6

        if not PlayerByUserId then
            return nil, 0
        end

        local Position = (PlayerByUserId.CFrame * CFrame.new(2.5, 0, 3)).Position

        return Vector3.new(Position.X, PlayerByUserId.Position.Y - 3, Position.Z), v105 / 2.6
    end

    if p94.Destination == "Pond" then
        local Center = p93.Config.PetConfig.Pond.Center
        local v107 = Vector3.new(Center.X, p95.Y, Center.Z) - p95
        local v109 = p95 + (if v107.Magnitude > 0.01 then v107.Unit * math.min(v107.Magnitude, 10) else Vector3.new(0, 0, 0))
        local t18 = {
            p93.FX,
            p93.Folder
        }

        for _, player in ipairs(Players:GetPlayers()) do
            if player.Character then
                table.insert(t18, player.Character)
            end
        end

        local v110 = RaycastParams.new()

        v110.FilterType = Enum.RaycastFilterType.Exclude
        v110.FilterDescendantsInstances = t18

        local v111 = workspace:Raycast(v109 + Vector3.new(0, 6, 0), Vector3.new(0, -14, 0), v110)

        if v111 then
            v109 = Vector3.new(v109.X, v111.Position.Y, v109.Z)
        end

        local v112 = p93.Config.PetConfig.Pond.Margin + 0.1
        local n4 = 20
        local v113

        for _, v114 in ipairs(p93.Controllers.Pets:PondArea() or {}) do
            local v115 = PetArea.Clamp(v114, v109, v112)
            local Magnitude = ((v115 - v109) * Vector3.new(1, 0, 1)).Magnitude

            if Magnitude < n4 then
                n4 = Magnitude
                v113 = v115
            end
        end

        if v113 then
            p94.Landing = v113
        else
            v113 = v109
        end

        return v113, 0.5
    end

    if PlayerByUserId then
        return PlayerByUserId.Position, 0.05
    end

    return nil, 0
end

function t5.Toast(p96, p97) -- line: 928
    local v116 = if p97.Destination == "Follow" then "It's following you" elseif p97.Destination == "Pond" then "Sent to your pond" else "Sent to your inventory"

    p96.Utils.Messaging.Notification({
        Style = "Reward",
        Duration = 4,
        Text = string.format("%s%s%s hatched! %s", if p97.New then "NEW " else "", if p97.Shiny then "<rainbow>Shiny</rainbow> " else "", tostring(p97.Pet), v116),
        Confetti = p97.Shiny == true
    })
end

function t5.Play(p98, p99, p100, p101, p102) -- line: 944
    p102 = p102 or Instance.new("Folder")
    p102.Name = "Reveal" .. tostring(p99.Ticket)
    p102.Parent = p98.FX

    if p100 then
        p100.Parent = p102
    end

    p98:Stage(p99, p100, p101, p102)
    p102:Destroy()
end

function t5.Stage(p103, p104, p105, p106, p107) -- line: 955
    -- upvalues: LocalPlayer (copy)
    local v120 = p103.Config.PetConfig.GetEgg(p104.Egg)

    if not v120 or not p106 then
        if p105 then
            p105:Destroy()
        end
    else
        p103:Show(p104, p105, v120, p106, p107)
    end

    if p104.Owner == LocalPlayer.UserId then
        p103:Toast(p104)
        p103.Events.Client("HatchEgg"):Fire(true, "Done", p104.Ticket, p104.Landing)
    end
end

function t5.Present(p108, p109, p110, p111, p112) -- line: 973
    p112 = p112 or {}

    local v122 = table.clone(p109)

    v122.Presentation = p112
    v122.Ticket = v122.Ticket or "Present"

    local Folder = Instance.new("Folder")

    Folder.Name = "RevealPresent"
    Folder.Parent = p112.Parent or p108.FX

    if p110 then
        p110.Parent = Folder
    end

    local v123 = p108.Config.PetConfig.GetEgg(v122.Egg)

    if v123 then
        local Show = p108.Show
        local ok, result = pcall(Show, p108, v122, p110, v123, p111, Folder)

        if not ok then
            warn(string.format("hatchery_present_failed: %s", (tostring(result))))
        end
    end

    Folder:Destroy()
end

function t5.Show(p113, p114, p115, p116, p117, p118) -- line: 995
    -- upvalues: RunService (copy), TweenService (copy), LocalPlayer (copy), v1 (copy), addWinnerHighlight (copy)
    local PetConfig = p113.Config.PetConfig
    local v124 = p113.Content.Item.Pet.Items[p114.Pet]
    local v125 = p113:RarityColor(v124 and v124.Rarity)
    local v126 = if p114.Shiny then v1 else v125
    local v127 = p113:Level(v124 and v124.Rarity, p114.Shiny)
    local v128 = 1.5 * (p114.Presentation and p114.Presentation.WinnerScale or 1)
    local result = p115

    if not p115 then
        local Egg = p113.Content.Item.Egg
        local GetInstance = Egg.GetInstance
        local ItemName = PetConfig.ItemName
        local ok

        ok, result = pcall(GetInstance, Egg, ItemName(p116))

        if ok and result then
            for _, descendant in ipairs(result:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = true
                    descendant.CanCollide = false
                    descendant.CanQuery = false
                    descendant.CanTouch = false
                end
            end

            local _, BoundingBox = result:GetBoundingBox()

            result:ScaleTo(result:GetScale() * (p116.EggSize or PetConfig.Hatchery.EggSize) / math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z, 0.001))
            result.Parent = p118
        else
            result = p115
        end
    end

    if result then
        result:PivotTo(p117)

        local BoundingBox, BoundingBox2 = result:GetBoundingBox()

        result:PivotTo(p117 + Vector3.new(0, p117.Position.Y - (BoundingBox.Position.Y - BoundingBox2.Y / 2), 0))

        local Crack = p113.Crack
        local ok, result2 = pcall(Crack, p113, result, p117, v125, p118)

        if not ok then
            warn(string.format("hatchery_crack_failed: %s", (tostring(result2))))

            if result.Parent then
                result:Destroy()
            end
        end
    end

    if not p113:Watching(p114) then
        return
    end

    local v131, v132, v133 = p113:Conveyor(p117)
    local v134 = p113:Reel(p114, p116, v131, v132, v133, p118, v127)

    if not v134 then
        return
    end

    task.wait(0.35)

    if v134.Silhouette then
        v134.Silhouette:Destroy()
    end

    local v135 = v134.Height * v128
    local v137 = v131 + Vector3.new(0, v135 * 0.5, 0)
    local v138 = v127 >= 1.25

    p113:Sound("Hit", v137)
    p113:Sound("Shimmer", v137)

    if v138 then
        p113:Sound("Firework", v137)
    end

    if p114.Shiny then
        p113:Sound("Shiny", v137)
    end

    local v139 = addWinnerHighlight(v134.Model, v126)

    p113:HouseBurst(v137, v135, v127, v126, p118, v138)

    local v140 = if v127 >= 0.8 then p113:StageRing(v131 + Vector3.new(0, 0.1, 0), v134.Width * v128, v127, v126, p118) else {}
    local v142 = p113:NameTag(p114, v131 + Vector3.new(0, v135 + 0.6 + 0.8, 0), p118)

    p113:PlayIdle(v134)

    local elapsed = os.clock()

    while v134.Model.Parent do
        local v144 = math.min((os.clock() - elapsed) / 0.6, 1)

        p113:Pose(v134, v131, v133, 1 + (v128 - 1) * (1 - math.exp(v144 * -7) * math.cos(v144 * 9)))

        if v144 >= 1 then
            break
        end

        RunService.Heartbeat:Wait()
    end

    local elapsed2 = os.clock()

    while true do
        if v134.Model.Parent then
            if p113:Watching(p114) then
                local v150 = math.min((os.clock() - elapsed2) / 1.4, 1)
                local v152 = -(math.cos(3.141592653589793 * v150) - 1) / 2

                p113:Pose(v134, v131 + Vector3.new(0, math.sin(3.141592653589793 * v152) * 0.6, 0), v133 * CFrame.Angles(0, 6.283185307179586 * v152, 0), v128)

                if v150 >= 1 then
                    break
                end

                RunService.Heartbeat:Wait()
                continue
            end

            return
        end

        break
    end

    p113:FadeTag(v142)

    for _, v155 in ipairs(v140) do
        v155.Enabled = false
    end

    TweenService:Create(v139, TweenInfo.new(0.7200000000000001), {
        OutlineTransparency = 1
    }):Play()

    local v156, v157 = p113:LandingTarget(p114, v131)
    local elapsed3 = os.clock()

    while v134.Model.Parent do
        local v159 = math.min((os.clock() - elapsed3) / 0.9, 1)
        local v160, v161
        local v162 = v133

        if v156 then
            local v164 = -(math.cos(3.141592653589793 * v159) - 1) / 2

            v160 = v131:Lerp(v156, v164) + Vector3.new(0, v164 * 12 * (1 - v164), 0)
            v161 = v128 + (v157 - v128) * v164

            local v167 = (v156 - v131) * Vector3.new(1, 0, 1)

            if v167.Magnitude > 0.1 then
                v162 = CFrame.lookAt(Vector3.new(0, 0, 0), v167.Unit)
            end
        else
            v160 = v131
            v161 = v128 * (1 - (1 - (1 - v159) ^ 4))
        end

        p113:Pose(v134, v160, v162, (math.max(v161, 0.01)))

        if v159 >= 1 then
            break
        end

        RunService.Heartbeat:Wait()
    end

    local v168 = v156 or v131

    if p114.Destination == "Inventory" then
        p113:Sound("Land", v168)
        p113:Burst(v168, v126, 20, 3, p113.FX)
    else
        p113:Sound("Land", v168 + Vector3.new(0, 1, 0))
        p113:Dust(v168, math.max(v134.Width * v157, 2), v126, p113.FX)
        p113:Burst(v168 + Vector3.new(0, 1, 0), v126, 20, 4, p113.FX)
    end

    if p114.Owner == LocalPlayer.UserId and not p114.Presentation and (p114.Destination == "Follow" or p114.Destination == "Pond") then
        v134.Model.Parent = p113.FX
        p113.Controllers.Pets:ExpectHatch(p114.Pet, v134.Model)
    else
        v134.Model:Destroy()
    end
end

function t5.Init(p119) -- line: 1143
    local Folder = Instance.new("Folder")

    Folder.Name = "HatcheryReveal"
    Folder.Parent = workspace
    p119.FX = Folder
end

return t5
