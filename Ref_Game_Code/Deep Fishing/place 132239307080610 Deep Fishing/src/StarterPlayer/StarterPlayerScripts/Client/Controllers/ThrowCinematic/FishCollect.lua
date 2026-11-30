-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Debris = game:GetService("Debris")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local AutoDeleteConfig = require(ReplicatedStorage.Shared.Config.AutoDeleteConfig)
local ParticleVFX = require(ReplicatedStorage.Shared.Modules.VFX.ParticleVFX)
local Sound = require(ReplicatedStorage.Shared.Modules.Sound)
local t1 = {}
local v1 = Color3.fromRGB(255, 214, 70)
local v2 = Color3.fromRGB(70, 50, 55)
local v3 = Color3.fromRGB(255, 55, 45)
local v4 = Color3.fromRGB(60, 235, 95)
local v5 = #AutoDeleteConfig.Rarities + 3
local t2 = {
    Mythic = true,
    Secret = true,
    Exotic = true,
    Divine = true
}

local function verdictKey(p1, p2) -- line: 199
    return tostring(p1) .. "\000" .. tostring(p2)
end

local function popFrom(p3) -- line: 203
    if not p3 then
        return nil
    end

    for _, v6 in ipairs(p3) do
        if not v6.Taken then
            v6.Taken = true

            return v6.Outcome
        end
    end

    return nil
end

local function popVerdict(p4, p5, p6) -- line: 220
    if not p4 then
        return nil
    end

    local v7 = p4.Exact[tostring(p5) .. "\000" .. tostring(p6)]
    local Outcome

    if v7 then
        local v8 = false

        for _, v9 in ipairs(v7) do
            if not v9.Taken then
                v9.Taken = true
                Outcome = v9.Outcome
                v8 = true
                break
            end
        end

        if not v8 then
            Outcome = nil
        end
    end

    if not Outcome then
        local v10 = p4.ByName[p5]

        if not v10 then
            return nil
        end

        for _, v11 in ipairs(v10) do
            if not v11.Taken then
                v11.Taken = true

                return v11.Outcome
            end
        end

        Outcome = nil
    end

    return Outcome
end

local function applyScale(p7, p8) -- line: 231
    if p7.appliedScale ~= p8 then
        p7.appliedScale = p8
        p7.model:ScaleTo(p8)
    end
end

local function fadeModel(p9, p10) -- line: 239
    -- upvalues: ParticleVFX (copy)
    local fadeParts = p9.fadeParts

    if not fadeParts then
        fadeParts = {}

        for _, descendant in ipairs(p9.model:GetDescendants()) do
            if descendant:IsA("BasePart") or descendant:IsA("Decal") or descendant:IsA("Texture") then
                table.insert(fadeParts, {
                    obj = descendant,
                    base = descendant.Transparency
                })
            elseif descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false
            end
        end

        ParticleVFX.Unwear(p9.model.PrimaryPart)
        p9.fadeParts = fadeParts
    end

    for _, v12 in ipairs(fadeParts) do
        v12.obj.Transparency = v12.base + (1 - v12.base) * p10
    end

    if p9.highlight then
        p9.highlight.FillTransparency = p10 * 0.44999999999999996 + 0.55
        p9.highlight.OutlineTransparency = p10
    end
end

local function easeOutBack(p11) -- line: 267
    local v13 = p11 - 1

    return v13 * 2.70158 * v13 * v13 + 1 + v13 * 1.70158 * v13
end

local function easeOutCubic(p12) -- line: 274
    local v14 = 1 - p12

    return 1 - v14 * v14 * v14
end

local function easeInQuad(p13) -- line: 279
    return p13 * p13
end

local function collectVolume(p14) -- line: 283
    return math.sqrt(12 / math.max(p14 or 0, 12)) * 0.12
end

local function playCollect(p15, p16, p17, p18) -- line: 287
    -- upvalues: Sound (copy)
    Sound.Play({
        Name = p16,
        Parent = p15,
        Volume = p18 or 0.12,
        PlaybackSpeed = p17
    })
end

local function burstEmitter(p19, p20, p21, p22) -- line: 294
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Color = ColorSequence.new(p20)
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(0.7, 0.4),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.LockedToPart = p21

    for v17, v18 in pairs(p22) do
        ParticleEmitter[v17] = v18
    end

    ParticleEmitter.Parent = p19

    return ParticleEmitter
end

local function burstHost(p23, p24, p25) -- line: 326
    -- upvalues: Debris (copy)
    local Attachment = Instance.new("Attachment")

    if p24 then
        Attachment.Parent = p24
        Attachment.WorldPosition = p23
    else
        local Part = Instance.new("Part")

        Part.Name = "CollectBurst"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.CFrame = CFrame.new(p23)
        Part.Parent = workspace
        Attachment.Parent = Part
        Debris:AddItem(Part, p25)
    end

    Debris:AddItem(Attachment, p25)

    return Attachment
end

local function collectBurst(p26, p27, p28, p29, p30, p31) -- line: 352
    -- upvalues: burstEmitter (copy), burstHost (copy)
    local v19 = if p29 then p28 * 1.35 else p28
    local v20 = burstHost(p26, p30, 1.4)

    if p31 and not p29 then
        local v21 = burstEmitter(v20, p27, true, {
            Texture = "rbxassetid://8068783649",
            Drag = 2.5,
            Acceleration = Vector3.new(0, -10, 0),
            Color = ColorSequence.new(p27, Color3.new(1, 1, 1)),
            Lifetime = NumberRange.new(0.3, 0.5),
            Speed = NumberRange.new(v19 * 4, v19 * 8),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v19 * 0.35),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Rotation = NumberRange.new(0, 360)
        })
        local v22 = burstEmitter(v20, p27, true, {
            Texture = "rbxassetid://122774206578249",
            Lifetime = NumberRange.new(0.3, 0.45),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.3, v19 * 0.9),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Rotation = NumberRange.new(0, 360)
        })

        v21:Emit((math.round(v19 * 3 + 4)))
        v22:Emit(1)
    else
        local v24 = burstEmitter(v20, p27, true, {
            Texture = "rbxassetid://6967022163",
            ZOffset = 0.5,
            Lifetime = NumberRange.new(0.28, 0.36),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.25, v19 * 3.2),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.6, 0.2),
                NumberSequenceKeypoint.new(1, 1)
            }),
            Rotation = NumberRange.new(0, 360)
        })
        local v25 = burstEmitter(v20, p27, true, {
            Texture = "rbxassetid://10176632695",
            ZOffset = -0.5,
            Lifetime = NumberRange.new(0.38, 0.46),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v19 * 0.6),
                NumberSequenceKeypoint.new(1, v19 * 6)
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.5, 0.45),
                NumberSequenceKeypoint.new(1, 1)
            })
        })
        local v26 = burstEmitter(v20, p27, true, {
            Texture = "rbxassetid://8068783649",
            Drag = 2.2,
            Acceleration = Vector3.new(0, -14, 0),
            Color = ColorSequence.new(p27, Color3.new(1, 1, 1)),
            Lifetime = NumberRange.new(0.45, 0.8),
            Speed = NumberRange.new(v19 * 7, v19 * 15),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v19 * 0.5),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-320, 320)
        })
        local v27 = burstEmitter(v20, p27, true, {
            Texture = "rbxassetid://10439119562",
            Drag = 3,
            Lifetime = NumberRange.new(0.3, 0.5),
            Speed = NumberRange.new(v19 * 12, v19 * 24),
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v19 * 1.1),
                NumberSequenceKeypoint.new(1, 0)
            })
        })
        local v28 = burstEmitter(v20, p27, true, {
            Texture = "rbxassetid://122774206578249",
            Drag = 1,
            Acceleration = Vector3.new(0, 2, 0),
            Lifetime = NumberRange.new(0.45, 0.75),
            Speed = NumberRange.new(1.5, 3),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v19 * 0.35),
                NumberSequenceKeypoint.new(0.6, v19 * 0.45),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-90, 90)
        })

        v24:Emit(1)
        v25:Emit(1)
        v26:Emit((math.round(v19 * 10 + 12)))
        v27:Emit((math.round(v19 * 5 + 6)))
        v28:Emit((math.round(v19 * 3)))

        if not p29 then
            return
        end

        burstEmitter(v20, p27, true, {
            Texture = "rbxassetid://10439119562",
            Drag = 2,
            Acceleration = Vector3.new(0, 8, 0),
            Lifetime = NumberRange.new(0.4, 0.65),
            Speed = NumberRange.new(v19 * 14, v19 * 22),
            SpreadAngle = Vector2.new(14, 14),
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v19 * 1.3),
                NumberSequenceKeypoint.new(1, 0)
            })
        }):Emit((math.round(v19 * 4 + 8)))
        task.delay(0.09, function() -- line: 481
            -- upvalues: v24 (copy)
            if v24.Parent then
                v24:Emit(1)
            end
        end)
        task.delay(0.12, function() -- line: 486
            -- upvalues: v25 (copy)
            if v25.Parent then
                v25:Emit(1)
            end
        end)
    end
end

local function sellPop(p32, p33) -- line: 497
    -- upvalues: v1 (copy), v4 (copy), burstEmitter (copy), burstHost (copy)
    local v34 = burstHost(p32, p33, 1.4)
    local v35 = burstEmitter(v34, v1, true, {
        Texture = "rbxassetid://6967022163",
        ZOffset = 0.5,
        Lifetime = NumberRange.new(0.22, 0.28),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.3, 2.2),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Rotation = NumberRange.new(0, 360)
    })
    local v36 = burstEmitter(v34, Color3.new(1, 1, 1), true, {
        Texture = "rbxassetid://118752980911128",
        LightEmission = 0.3,
        Acceleration = Vector3.new(0, -28, 0),
        Drag = 0.6,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4,
        FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
        Lifetime = NumberRange.new(0.6, 0.9),
        Speed = NumberRange.new(7, 11),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(35, 35),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.55),
            NumberSequenceKeypoint.new(0.8, 0.55),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.8, 0),
            NumberSequenceKeypoint.new(1, 1)
        })
    })
    local v37 = burstEmitter(v34, v4, true, {
        Texture = "rbxassetid://12100762480",
        LightEmission = 0.4,
        Drag = 1.5,
        Lifetime = NumberRange.new(0.7, 0.9),
        Speed = NumberRange.new(2, 3.5),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(25, 25),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.2, 0.7),
            NumberSequenceKeypoint.new(1, 0.5)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.7, 0.1),
            NumberSequenceKeypoint.new(1, 1)
        })
    })

    v35:Emit(1)
    v36:Emit(7)
    v37:Emit(2)
end

local function deletePoof(p34, p35) -- line: 562
    -- upvalues: v2 (copy), v3 (copy), burstEmitter (copy), burstHost (copy)
    local v38 = burstHost(p34, p35, 1.4)
    local v39 = burstEmitter(v38, v2, true, {
        Texture = "rbxassetid://86412927336769",
        LightEmission = 0,
        Acceleration = Vector3.new(0, 1.5, 0),
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4,
        FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
        Lifetime = NumberRange.new(0.55, 0.75),
        Speed = NumberRange.new(0.5, 1.5),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1.4),
            NumberSequenceKeypoint.new(1, 3)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.6, 0.4),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-60, 60)
    })
    local v40 = burstEmitter(v38, v3, true, {
        Texture = "rbxassetid://8068783649",
        Drag = 1.5,
        Acceleration = Vector3.new(0, -30, 0),
        Color = ColorSequence.new(v3, Color3.fromRGB(90, 20, 20)),
        Lifetime = NumberRange.new(0.45, 0.7),
        Speed = NumberRange.new(4, 8),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.35),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-400, 400)
    })
    local v41 = burstEmitter(v38, v3, true, {
        Texture = "rbxassetid://10176632695",
        ZOffset = -0.5,
        Lifetime = NumberRange.new(0.25, 0.3),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.4),
            NumberSequenceKeypoint.new(1, 3)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1),
            NumberSequenceKeypoint.new(1, 1)
        })
    })

    v39:Emit(3)
    v40:Emit(10)
    v41:Emit(1)
end

local function flatRing(p36, p37, p38, p39, p40, p41) -- line: 619
    -- upvalues: burstEmitter (copy)
    return (burstEmitter(p36, p37, true, {
        Texture = "rbxassetid://10176632695",
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(0, 0),
        Speed = NumberRange.new((math.max(p41, 0.01))),
        Lifetime = NumberRange.new(p40 * 0.9, p40),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, p38),
            NumberSequenceKeypoint.new(1, p39)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.5, 0.4),
            NumberSequenceKeypoint.new(1, 1)
        })
    }))
end

local function starFlash(p42, p43, p44) -- line: 639
    -- upvalues: burstEmitter (copy)
    return (burstEmitter(p42, p43, true, {
        Texture = "rbxassetid://6967022163",
        ZOffset = 0.5,
        Lifetime = NumberRange.new(0.22, 0.3),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.25, p44),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.05),
            NumberSequenceKeypoint.new(0.6, 0.25),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Rotation = NumberRange.new(0, 360)
    }))
end

local function weightedSparks(p45, p46, p47) -- line: 658
    -- upvalues: burstEmitter (copy)
    return (burstEmitter(p45, p46, true, {
        Texture = "rbxassetid://8068783649",
        Drag = 2.2,
        Acceleration = Vector3.new(0, -14, 0),
        Color = ColorSequence.new(p46, Color3.new(1, 1, 1)),
        Lifetime = NumberRange.new(0.45, 0.8),
        Speed = NumberRange.new(p47 * 7, p47 * 15),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, p47 * 0.45),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-320, 320)
    }))
end

local function absorbBurst(p48, p49, p50, p51, p52) -- line: 679
    -- upvalues: burstEmitter (copy), burstHost (copy), flatRing (copy), starFlash (copy), weightedSparks (copy)
    local v42 = burstHost(p48, p52, 1.4)
    local v43 = starFlash(v42, p49, p50 * 1.7)
    local v44 = flatRing(v42, p49, p50 * 0.6, p50 * 5.5, 0.42, 0)
    local v45 = weightedSparks(v42, p49, p50)
    local v46 = burstEmitter(v42, p49, true, {
        Texture = "rbxassetid://10439119562",
        Drag = 3,
        Lifetime = NumberRange.new(0.3, 0.45),
        Speed = NumberRange.new(p50 * 12, p50 * 22),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, p50 * 0.9),
            NumberSequenceKeypoint.new(1, 0)
        })
    })

    v43:Emit(1)
    v44:Emit(1)
    v45:Emit((math.round(p50 * 8 + 10)))
    v46:Emit((math.round(p50 * 4 + 5)))

    if not p51 then
        return
    end

    local v49 = flatRing(v42, p49, p50 * 0.4, p50 * 4, 0.65, 2.5)

    burstEmitter(v42, p49, true, {
        Texture = "rbxassetid://10439119562",
        Drag = 2,
        Acceleration = Vector3.new(0, 8, 0),
        Lifetime = NumberRange.new(0.4, 0.6),
        Speed = NumberRange.new(p50 * 14, p50 * 22),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(14, 14),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, p50 * 1.1),
            NumberSequenceKeypoint.new(1, 0)
        })
    }):Emit((math.round(p50 * 4 + 6)))
    task.delay(0.09, function() -- line: 717
        -- upvalues: v43 (copy)
        if v43.Parent then
            v43:Emit(1)
        end
    end)
    task.delay(0.12, function() -- line: 722
        -- upvalues: v49 (copy)
        if v49.Parent then
            v49:Emit(1)
        end
    end)
end

local function crownPop(p53, p54, p55, p56) -- line: 732
    -- upvalues: burstEmitter (copy), burstHost (copy), flatRing (copy), starFlash (copy)
    local v52 = p55 * 0.4 + 1
    local v53 = burstHost(p53, p56, 1.4)
    local v54 = starFlash(v53, p54, v52 * 1.8)
    local v55 = flatRing(v53, p54, v52 * 0.8, v52 * 5, 0.45, 0)
    local v56 = burstEmitter(v53, p54, true, {
        Texture = "rbxassetid://122774206578249",
        Drag = 1.5,
        Acceleration = Vector3.new(0, -4, 0),
        Lifetime = NumberRange.new(0.6, 0.95),
        Speed = NumberRange.new(2, 4.5),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, v52 * 0.3),
            NumberSequenceKeypoint.new(0.5, v52 * 0.45),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-120, 120)
    })

    v54:Emit(1)
    v55:Emit(1)
    v56:Emit((math.round(p55 * 5 + 4)))
end

local function trophyLanding(p57, p58, p59, p60, p61) -- line: 760
    -- upvalues: burstEmitter (copy), burstHost (copy), flatRing (copy), starFlash (copy), weightedSparks (copy)
    local v58 = p61 * 0.5 + 1
    local v59 = burstHost(p59, p57, 1.4)
    local v60 = starFlash(v59, p60, v58 * 2.2)

    v60:Emit(1)
    weightedSparks(v59, p60, v58):Emit((math.round(p61 * 10 + 14)))
    task.delay(0.09, function() -- line: 767
        -- upvalues: v60 (copy)
        if v60.Parent then
            v60:Emit(1)
        end
    end)

    local Humanoid = p58:FindFirstChildOfClass("Humanoid")
    local v63 = p57.Size.Y * 0.5 + (if Humanoid then Humanoid.HipHeight else 2) - 0.15
    local v64 = p57.Position - Vector3.new(0, v63, 0)
    local v65 = burstHost(v64, p57, 1.4)

    flatRing(v65, p60, 1, v58 * 11, 0.5, 0):Emit(1)

    local v66 = flatRing(v65, p60, 0.6, v58 * 7, 0.75, 3)

    task.delay(0.12, function() -- line: 779
        -- upvalues: v66 (copy)
        if v66.Parent then
            v66:Emit(1)
        end
    end)
    burstEmitter(v65, p60, true, {
        Texture = "rbxassetid://122774206578249",
        Drag = 1,
        Acceleration = Vector3.new(0, 3, 0),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(60, 60),
        Lifetime = NumberRange.new(0.8, 1.2),
        Speed = NumberRange.new(3, 6),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.25),
            NumberSequenceKeypoint.new(0.5, 0.4),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Rotation = NumberRange.new(0, 360)
    }):Emit((math.round(p61 * 6 + 6)))

    local v70 = math.round(p61 * 5 + 7)
    local v71 = math.random() * 3.141592653589793 * 2

    for i = 1, v70 do
        local v72 = v71 + (i - 1) / v70 * 3.141592653589793 * 2 + (math.random() - 0.5) * 0.7
        local v73 = 1.4 + math.random() * 0.9
        local v78 = burstEmitter(burstHost(v64 + Vector3.new(math.cos(v72) * v73, math.random() * 0.6, math.sin(v72) * v73), p57, 1.4), p60, true, {
            Texture = "rbxassetid://10439119562",
            Drag = 2.5,
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(4, 4),
            Lifetime = NumberRange.new(0.35, 0.55),
            Speed = NumberRange.new(v58 * 16, v58 * 28),
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, (0.7 + math.random() * 0.4) * v58),
                NumberSequenceKeypoint.new(1, 0)
            })
        })

        task.delay(math.random() * 0.1, function() -- line: 819
            -- upvalues: v78 (copy)
            if v78.Parent then
                v78:Emit(math.random() < 0.4 and 2 or 1)
            end
        end)
    end
end

local function tokenScale(p62, p63, p64) -- line: 829
    local ExtentsSize = p62:GetExtentsSize()
    local v79 = math.max(ExtentsSize.X, ExtentsSize.Y, ExtentsSize.Z, 0.05)

    return p62:GetScale() * math.min(p63 / v79, p64)
end

local function ringTilt(p65, p66) -- line: 835
    local v81 = p65 * 1.3

    return CFrame.fromAxisAngle(Vector3.new(math.cos(v81), 0, (math.sin(v81))), p66 * 0.38)
end

local function attachTrail(p67, p68) -- line: 842
    local PrimaryPart = p67.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local v85 = math.max(PrimaryPart.Size.Y * 0.35, 0.15)
    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, v85, 0)
    Attachment.Parent = PrimaryPart

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, -v85, 0)
    Attachment2.Parent = PrimaryPart

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.Lifetime = 0.22
    Trail.MinLength = 0.05
    Trail.FaceCamera = true
    Trail.LightEmission = 1
    Trail.LightInfluence = 0
    Trail.Color = ColorSequence.new(p68)
    Trail.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.3),
        NumberSequenceKeypoint.new(1, 1)
    })
    Trail.WidthScale = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(1, 0)
    })
    Trail.Parent = PrimaryPart

    return Trail
end

t1.FULL_LANDINGS = 4
t1.MAX_FLYERS = 10

function t1.Burst(_, p70, p71, p72, p73, p74, p75) -- line: 881
    -- upvalues: collectBurst (copy)
    collectBurst(p70, p71, p72, p73, p74, p75)
end

function t1.Absorb(_, p77, p78, p79, p80, p81, p82) -- line: 887
    -- upvalues: collectBurst (copy), absorbBurst (copy)
    if not p82 or p80 then
        absorbBurst(p77, p78, if p80 then p79 * 1.35 else p79, p80, p81)
    else
        collectBurst(p77, p78, p79, false, p81, true)
    end
end

function t1.TokenScale(_, p84, p85) -- line: 896
    local ExtentsSize = p84:GetExtentsSize()
    local v88 = math.max(ExtentsSize.X, ExtentsSize.Y, ExtentsSize.Z, 0.05)

    return p84:GetScale() * math.min(p85 / v88, 1.25)
end

function t1.AbsorbFlash(p86, p87, p88, p89) -- line: 905
    -- upvalues: TweenService (copy)
    local Flash = p86.Flash

    if not (Flash and Flash.Parent) then
        Flash = Instance.new("Highlight")
        Flash.Name = "CollectFlash"
        Flash.DepthMode = Enum.HighlightDepthMode.Occluded
        Flash.Adornee = p87
        Flash.Parent = p87
        p86.Flash = Flash
    end

    Flash.FillColor = p88
    Flash.OutlineColor = p88
    Flash.FillTransparency = math.clamp(1 - p89 * 0.7, 0.45, 1)
    Flash.OutlineTransparency = 0
    TweenService:Create(Flash, TweenInfo.new(p89 * 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FillTransparency = 1,
        OutlineTransparency = 1
    }):Play()
end

function t1.Stop(p90) -- line: 927
    -- upvalues: Debris (copy)
    p90.Token = nil
    p90.Verdicts = nil
    p90.CollectStart = nil
    p90.Highlights = 0
    p90.Collected = 0
    p90.SoldPlayed = false

    if p90.Flash then
        Debris:AddItem(p90.Flash, 1)
        p90.Flash = nil
    end

    if p90.Conn then
        p90.Conn:Disconnect()
        p90.Conn = nil
    end

    local Entries = p90.Entries

    p90.Entries = nil

    if Entries then
        for _, v91 in ipairs(Entries) do
            if v91.model and v91.model.Parent then
                v91.model:Destroy()
            end
        end
    end
end

function t1.Init(p91) -- line: 958
    p91.Events.Client("FishesReceivedNotification"):Connect(function(p92, p93) -- line: 959
        -- upvalues: p91 (copy)
        if p93 and (p93.Offline or p93.Pet) then
            return
        end

        p91:SetVerdicts(p92)
    end)
end

function t1.SetVerdicts(p94, p95) -- line: 975
    if p94.Entries and type(p95) == "table" then
        local v92 = p94.PlayerData:Get()
        local v93 = if p95.Name then { p95 } else p95
        local t4 = {
            Exact = {},
            ByName = {}
        }

        for _, v94 in ipairs(v93) do
            local t5 = {
                Outcome = if v94.AutoDeleted then "Deleted" elseif v94.AutoSold or p94.Modules.Items.AutoDelete.WouldSell(v92, v94.Rarity, v94.Mutation) then "Sold" else "Kept"
            }
            local Name, Mutation = v94.Name, v94.Mutation
            local v95 = tostring(Name) .. "\000" .. tostring(Mutation)

            t4.Exact[v95] = t4.Exact[v95] or {}
            table.insert(t4.Exact[v95], t5)
            t4.ByName[v94.Name] = t4.ByName[v94.Name] or {}
            table.insert(t4.ByName[v94.Name], t5)
        end

        p94.Verdicts = t4
        p94:ApplyVerdicts()
    end
end

function t1.ApplyVerdicts(p96) -- line: 1004
    local Entries = p96.Entries

    if not Entries then
        return
    end

    local t6 = {}

    for _, v98 in ipairs(Entries) do
        if not v98.outcome then
            local Verdicts = p96.Verdicts
            local name, mutation = v98.name, v98.mutation
            local Outcome

            if Verdicts then
                local v99 = Verdicts.Exact[tostring(name) .. "\000" .. tostring(mutation)]
                local Outcome2

                if v99 then
                    local v100 = false

                    for _, v101 in ipairs(v99) do
                        if not v101.Taken then
                            v101.Taken = true
                            Outcome2 = v101.Outcome
                            v100 = true
                            break
                        end
                    end

                    if not v100 then
                        Outcome2 = nil
                    end
                end

                if Outcome2 then
                    Outcome = Outcome2
                else
                    local v102 = Verdicts.ByName[name]

                    if v102 then
                        local v103 = false

                        for _, v104 in ipairs(v102) do
                            if not v104.Taken then
                                v104.Taken = true
                                Outcome = v104.Outcome
                                v103 = true
                                break
                            end
                        end

                        if not v103 then
                            Outcome = nil
                        end
                    else
                        Outcome = nil
                    end
                end
            end

            v98.outcome = Outcome or "Kept"

            if v98.outcome ~= "Kept" then
                p96:Mark(v98)
                table.insert(t6, v98)
            end
        end
    end

    if #t6 == 0 then
        return
    end

    table.sort(t6, function(p97, p98) -- line: 1022
        return p97.rank < p98.rank
    end)

    local v105 = os.clock() - (p96.Start or os.clock())
    local v107 = math.clamp(0.35 / #t6, 0.02, 0.08)

    for v108, v109 in ipairs(t6) do
        v109.exitAt = math.max(v105, v109.gatherAt + 0.3 + 0.08) + (v108 - 1) * v107
    end
end

function t1.Mark(p99, p100) -- line: 1033
    -- upvalues: v3 (copy), v4 (copy)
    if p100.outcome == "Sold" then
        p100.color = v4
    else
        p100.color = v3
    end

    local v111 = (p99.Highlights or 0) + 1

    p99.Highlights = v111

    if v111 > 24 then
        return
    end

    local Highlight = Instance.new("Highlight")

    Highlight.FillColor = p100.color
    Highlight.OutlineColor = p100.color
    Highlight.FillTransparency = 0.55
    Highlight.OutlineTransparency = 0
    Highlight.Adornee = p100.model
    Highlight.Parent = p100.model
    p100.highlight = Highlight
end

function t1.BeginCollect(p101, p102) -- line: 1056
    p101:ApplyVerdicts()

    local Entries = p101.Entries

    if not Entries then
        return
    end

    local t7 = {}

    for _, v112 in ipairs(Entries) do
        if v112.outcome == "Kept" then
            table.insert(t7, v112)
        end
    end

    local v113 = #t7

    p101.KeptTotal = v113
    table.sort(t7, function(p103, p104) -- line: 1073
        return p103.rank < p104.rank
    end)

    local v114 = t7[v113]
    local v116 = math.max(v113 - 1, 0)
    local v118 = math.clamp(0.9 / math.max(v116, 1), 0.035, 0.1)

    for i = 1, v116 do
        local v119 = t7[i]

        v119.collectAt = p102 + (i - 1) * v118
        v119.full = v119.big or v116 - i < 3
    end

    if v114 then
        v114.trophy = true
        v114.full = true
        v114.riseAt = p102

        local v120 = if v116 > 0 then p102 + (v116 - 1) * v118 + 0.3 else p102

        v114.collectAt = math.max(p102 + 0.35 + 0.3, v120 + 0.1 - 0.2)
    end

    p101.CollectStart = p102
end

function t1.Land(p105, p106, p107, p108, p109) -- line: 1098
    -- upvalues: Sound (copy), collectBurst (copy), absorbBurst (copy), trophyLanding (copy)
    local v123 = (p105.Collected or 0) + 1

    p105.Collected = v123
    p106.done = true
    p106.model:Destroy()

    local v124 = p105.KeptTotal <= v123

    if p106.trophy then
        trophyLanding(p108, p107, p109, p106.color, p106.level)
        p105:AbsorbFlash(p107, p106.color, 1 + 0.5 * p106.level)
    elseif p106.full then
        absorbBurst(p109, p106.color, p106.big and 1.35 or 1, p106.big, p108)
        p105:AbsorbFlash(p107, p106.color, p106.big and 1.2 or 0.55)
    else
        collectBurst(p109, p106.color, 0.8, false, p108, true)
    end

    local v128 = math.max(1, (math.ceil(p105.KeptTotal / 8)))

    if p106.full or v123 % v128 == 0 then
        local v130 = math.min(0.92 + v123 * 0.06, 1.7)
        local v133 = math.sqrt(12 / math.max(math.min(p105.KeptTotal, 12) or 0, 12)) * 0.12

        Sound.Play({
            Name = "Collect",
            Parent = p108,
            Volume = v133 or 0.12,
            PlaybackSpeed = v130
        })
    end

    if v124 then
        Sound.Play({
            Name = "Twinkle",
            Volume = 0.12,
            PlaybackSpeed = 1,
            Parent = p108
        })
    end
end

function t1.Play(p110, p111) -- line: 1125
    -- upvalues: Players (copy), RunService (copy), AutoDeleteConfig (copy), Sound (copy), v5 (copy), t2 (copy), fadeModel (copy), sellPop (copy), deletePoof (copy), crownPop (copy), attachTrail (copy)
    p110:Stop()

    if p111 and #p111 ~= 0 then
        local Character = Players.LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart then
            local Effects = p110.Cinematic.Sub.Effects
            local t8 = {}

            for _, v134 in ipairs(p111) do
                local model = v134.model

                if model and model.Parent and model.PrimaryPart then
                    local v135 = p110.Content.Item.Fish:Get(v134.name, true)
                    local v136 = v135 and v135.Rarity or "Common"
                    local v137 = if v134.mutation then p110.Config.MutationConfig.Get(v134.mutation) else nil

                    table.insert(t8, {
                        done = false,
                        model = model,
                        name = v134.name,
                        mutation = v134.mutation,
                        rank = (table.find(AutoDeleteConfig.Rarities, v136) or 1) + (v134.mutation and 3 or 0),
                        scale = model:GetScale(),
                        color = if v137 then v137.SurfaceColor else Effects:RarityVFXColor(v136),
                        big = t2[v136] == true or v137 ~= nil and (v137.SellMultiplier or 0) >= 5,
                        from = model:GetPivot().Position,
                        phase = math.random() * 6.2832
                    })
                end
            end

            local v138 = #t8

            if v138 ~= 0 then
                table.sort(t8, function(p112, p113) -- line: 1176
                    return p112.rank < p113.rank
                end)

                local v140 = math.max(v138 - 10, 0)
                local v141 = v138 - v140

                for i = 1, v140 do
                    local v142 = t8[i]

                    v142.outcome = "Dismissed"
                    v142.dismissAt = (i - 1) * 0.012
                    v142.gatherAt = 0
                end

                local v143 = v140 + 1
                local n1 = 0
                local n2 = 0

                for i = v143, v138 do
                    local v144 = t8[i]

                    v144.level = math.clamp((v144.rank - 1) / (v5 - 1), 0, 1)

                    local v146 = 1.7 + 1.4000000000000001 * v144.level
                    local model = v144.model
                    local ExtentsSize = model:GetExtentsSize()
                    local v147 = math.max(ExtentsSize.X, ExtentsSize.Y, ExtentsSize.Z, 0.05)

                    v144.displayScale = model:GetScale() * math.min(v146 / v147, 1.25)

                    local model2 = v144.model
                    local v149 = 3.2 + 1.3999999999999995 * v144.level
                    local ExtentsSize2 = model2:GetExtentsSize()
                    local v150 = math.max(ExtentsSize2.X, ExtentsSize2.Y, ExtentsSize2.Z, 0.05)

                    v144.trophyScale = model2:GetScale() * math.min(v149 / v150, 1e999)

                    local v152 = v144.model:GetExtentsSize() * (v144.displayScale / v144.scale)
                    local v153 = math.max(v152.X, v152.Y, v152.Z) * 1.18

                    n1 = math.max(n1, v153)
                    n2 += v153
                end

                local v157 = math.clamp(math.max(n1 * 0.5 + 1.2, n2 / 0.85 / 6.283185307179586), 3.4, 5)
                local v159 = math.clamp(v157 + 2.6, 6, 8)
                local v160 = (v141 - 1) * 0.035 + 0.3 + 0.4

                for i = v140 + 1, v138 do
                    local v161 = i - v140

                    t8[i].angle = (v161 - 1) / v141 * 3.141592653589793 * 2
                    t8[i].gatherAt = (v161 - 1) * 0.035
                end

                local t10 = {}

                p110.Token = t10
                p110.Entries = t8
                p110.SwirlEnd = v160
                p110.CollectStart = nil
                p110.KeptTotal = v141

                local elapsed = os.clock()

                p110.Start = elapsed
                p110.Collected = 0
                p110.Conn = RunService.RenderStepped:Connect(function() -- line: 1232
                    -- upvalues: p110 (copy), t8 (copy), v157 (copy), v159 (copy), t10 (copy), elapsed (copy), Players (copy), Sound (copy), fadeModel (copy), sellPop (copy), deletePoof (copy), crownPop (copy), attachTrail (copy)
                    if p110.Token ~= t10 then
                        return
                    end

                    local Character = Players.LocalPlayer.Character
                    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

                    if not HumanoidRootPart or not HumanoidRootPart:IsA("BasePart") then
                        p110:Stop()

                        return
                    end

                    local v162 = Character:FindFirstChild("UpperTorso") or Character:FindFirstChild("Torso")
                    local Position = if not (v162 and v162:IsA("BasePart")) then HumanoidRootPart.Position else v162.Position

                    v162 = os.clock() - elapsed

                    if not p110.CollectStart and p110.SwirlEnd <= v162 and (p110.Verdicts or p110.SwirlEnd + 1 <= v162) then
                        p110:BeginCollect(v162)
                    end

                    local n3 = 0

                    for _, v163 in ipairs(t8) do
                        if not v163.done then
                            local model = v163.model

                            if model and model.Parent then
                                n3 += 1

                                if v163.dismissAt then
                                    local v164 = (v162 - v163.dismissAt) / 0.3
                                    local v165 = math.clamp(v164, 0, 1)

                                    if v165 > 0 then
                                        v164 = v165 * v165

                                        local v167 = math.max(v163.scale * (1 - v164), 0.01)

                                        if v163.appliedScale ~= v167 then
                                            v163.appliedScale = v167
                                            v163.model:ScaleTo(v167)
                                        end

                                        fadeModel(v163, v164)

                                        if v165 >= 1 then
                                            v163.done = true
                                            n3 -= 1
                                            model:Destroy()
                                        end
                                    end
                                else
                                    local v168 = v162 - v163.gatherAt

                                    if not (v168 <= 0) then
                                        local v169 = v163.angle + v162 * 2.6
                                        local v171 = math.sin(v162 * 3 + v163.phase) * 0.45
                                        local v172 = if v163.collectAt then v162 - v163.collectAt else -1
                                        local v170 = if v163.exitAt then v162 - v163.exitAt else -1
                                        local _ = CFrame.identity

                                        if v170 > 0 then
                                            local v173, v174, v175, v176, v177

                                            if not v163.exitRot then
                                                v173 = -math.sin(v169)
                                                v174 = math.cos(v169)
                                                v176 = Vector3.new(v173, 0, v174)
                                                v175 = CFrame.lookAt(Vector3.new(0, 0, 0), v176)
                                                v174 = CFrame.Angles
                                                v177 = v162 * 3.4 + v163.phase
                                                v163.exitRot = v175 * v174(0, 0, math.sin(v177) * 0.15)
                                            end

                                            v176 = math.clamp(v170 / 0.4, 0, 1)
                                            v173 = Position + (v163.ringOffset or Vector3.new(0, 0.15, 0))
                                            v175 = v163.displayScale * (1 + 0.18 * (v163.ringClosed or 1))

                                            local v178

                                            if v163.outcome == "Sold" then
                                                local sin = v176 * 1.6

                                                sin = math.min(sin, 1) - 1
                                                v178 = v173 + Vector3.new(0, (sin * 2.70158 * sin * sin + 1 + sin * 1.70158 * sin) * 1.2, 0)

                                                local fromAxisAngle = math.max(v175 * (if v176 < 0.6 then v176 / 0.6 * 0.15 + 1 else (1 - (v176 - 0.6) / 0.4) * 1.15), 0.01)

                                                if v163.appliedScale ~= fromAxisAngle then
                                                    v163.appliedScale = fromAxisAngle
                                                    v163.model:ScaleTo(fromAxisAngle)
                                                end

                                                v174 = CFrame.new(v178) * CFrame.Angles(0, v176 * v176 * 26, 0) * v163.exitRot
                                            else
                                                local v179 = v176 * 0.18

                                                v177 = math.random() - 0.5

                                                local fromAxisAngle = Vector3.new(v177, math.random() - 0.5, math.random() - 0.5) * 2 * v179

                                                v178 = v173 + Vector3.new(0, v176 * v176 * -1.4, 0) + fromAxisAngle

                                                local new = math.max(v175 * (1 - v176 * v176 * 0.85), 0.01)

                                                if v163.appliedScale ~= new then
                                                    v163.appliedScale = new
                                                    v163.model:ScaleTo(new)
                                                end

                                                v174 = CFrame.new(v178) * v163.exitRot * CFrame.Angles(0, 0, (math.random() - 0.5) * 0.6 * v176)
                                            end

                                            fadeModel(v163, (math.max(0, (v176 - 0.7) / 0.3)))

                                            if v176 >= 1 then
                                                v163.done = true
                                                n3 -= 1
                                                model:Destroy()

                                                if v163.outcome == "Sold" then
                                                    sellPop(v178, HumanoidRootPart)

                                                    if not p110.SoldPlayed then
                                                        p110.SoldPlayed = true
                                                        Sound.Play({
                                                            Name = "Sell",
                                                            Volume = 0.12,
                                                            PlaybackSpeed = 1,
                                                            Parent = HumanoidRootPart
                                                        })
                                                    end
                                                else
                                                    deletePoof(v178, HumanoidRootPart)
                                                end
                                            else
                                                model:PivotTo(v174)
                                            end
                                        elseif v163.trophy and v163.riseAt <= v162 then
                                            local v182, v183

                                            if not v163.riseFrom then
                                                v163.riseFrom = v163.ringOffset or Vector3.new(0, 0.15, 0)
                                                v183, v182 = model:GetPivot():ToOrientation()
                                                v163.yaw = v182
                                            end

                                            v183 = v162 - v163.collectAt

                                            if v183 <= 0 then
                                                v182 = math.clamp((v162 - v163.riseAt) / 0.35, 0, 1)

                                                local v184 = Vector3.new(0, math.sin(v162 * 4 + v163.phase) * 0.12 * v182 + 3.9, 0)
                                                local v187 = v163.riseFrom
                                                local v188 = v182 - 1

                                                v163.crownOffset = v187:Lerp(v184, v188 * 2.70158 * v188 * v188 + 1 + v188 * 1.70158 * v188)

                                                local v189 = Position + v163.crownOffset

                                                v184 = v163.displayScale * 1.18

                                                local fromAxisAngle = v163.trophyScale - v184

                                                v188 = 1 - v182
                                                v187 = v184 + fromAxisAngle * (1 - v188 * v188 * v188)

                                                if v163.appliedScale ~= v187 then
                                                    v163.appliedScale = v187
                                                    v163.model:ScaleTo(v187)
                                                end

                                                if v182 >= 1 and not v163.crowned then
                                                    v163.crowned = true
                                                    crownPop(v189, v163.color, v163.level, HumanoidRootPart)
                                                end

                                                v163.yawNow = v163.yaw + (v162 - v163.riseAt) * 5
                                                model:PivotTo(CFrame.new(v189) * CFrame.Angles(0, v163.yawNow, 0) * CFrame.Angles(0, 0, math.sin(v162 * 2.6 + v163.phase) * 0.12))
                                            else
                                                if not v163.trail then
                                                    v163.trail = attachTrail(model, v163.color)
                                                end

                                                local v191 = v183 / 0.2

                                                v182 = math.clamp(v191, 0, 1)

                                                if v182 >= 1 then
                                                    n3 -= 1
                                                    p110:Land(v163, Character, HumanoidRootPart, Position)
                                                else
                                                    v183 = v182 * v182 * v182

                                                    local v192 = Position + (v163.crownOffset or Vector3.new(0, 3.9, 0)) * (1 - v183)

                                                    v191 = math.max(v163.trophyScale * (1 - v183 * 0.9), 0.01)

                                                    if v163.appliedScale ~= v191 then
                                                        v163.appliedScale = v191
                                                        v163.model:ScaleTo(v191)
                                                    end

                                                    local fromAxisAngle = v182 * 2.5

                                                    fromAxisAngle = 1 - math.min(fromAxisAngle, 1)
                                                    v183 = -1.5707963267948966 * (1 - fromAxisAngle * fromAxisAngle * fromAxisAngle)
                                                    model:PivotTo(CFrame.new(v192) * CFrame.Angles(0, v163.yawNow or 0, 0) * CFrame.Angles(v183, 0, 0))
                                                end
                                            end
                                        elseif v172 <= 0 then
                                            local v195 = 1 - math.clamp((v162 - (v163.gatherAt + 0.3)) / 0.4, 0, 1)
                                            local v194 = 1 - v195 * v195 * v195
                                            local v196 = v159 + (v157 - v159) * v194

                                            v195 = v162 * 1.3

                                            local v197 = CFrame.fromAxisAngle(Vector3.new(math.cos(v195), 0, (math.sin(v195))), v194 * 0.38)
                                            local v198 = math.cos(v169) * v196

                                            v195 = Position + v197:VectorToWorldSpace((Vector3.new(v198, 0, math.sin(v169) * v196))) + Vector3.new(0, v194 * 0.3 + 0.15 + v171, 0)

                                            local v199 = math.clamp(v168 / 0.3, 0, 1)

                                            if v199 < 1 then
                                                local from = v163.from

                                                v198 = v199 - 1
                                                v195 = from:Lerp(v195, v198 * 2.70158 * v198 * v198 + 1 + v198 * 1.70158 * v198)
                                            end

                                            local v200 = v199 * 3

                                            v200 = 1 - math.min(v200, 1)

                                            local v201 = 1 - v200 * v200 * v200

                                            v199 = (v163.scale + (v163.displayScale - v163.scale) * v201) * (v194 * 0.18 + 1)

                                            if v163.appliedScale ~= v199 then
                                                v163.appliedScale = v199
                                                v163.model:ScaleTo(v199)
                                            end

                                            v163.ringOffset = v195 - Position
                                            v163.ringClosed = v194
                                            v196 = v197:VectorToWorldSpace((Vector3.new(-math.sin(v169), 0, (math.cos(v169)))))
                                            v172 = math.sin(v162 * 3.4 + v163.phase) * 0.15
                                            model:PivotTo(CFrame.lookAt(v195, v195 + v196, v197.UpVector) * CFrame.Angles(0, 0, v172))
                                        else
                                            if v163.full and not v163.trail then
                                                v163.trail = attachTrail(model, v163.color)
                                            end

                                            local v203 = math.clamp(v172 / 0.3, 0, 1)
                                            local v202 = v203 * v203

                                            v169 += v202 * 3.2

                                            local v204 = v157 * (1 - v202)
                                            local v205 = (v171 + 0.44999999999999996) * (1 - v202)
                                            local v206 = v162 * 1.3
                                            local v208 = CFrame.fromAxisAngle(Vector3.new(math.cos(v206), 0, (math.sin(v206))), 0.38)

                                            v204 = Position + v208:VectorToWorldSpace((Vector3.new(math.cos(v169) * v204, 0, math.sin(v169) * v204))) + Vector3.new(0, v205, 0)

                                            local fromAxisAngle = v163.displayScale * 1.18 * (1 - v202)

                                            v206 = math.max(fromAxisAngle, 0.01)

                                            if v163.appliedScale ~= v206 then
                                                v163.appliedScale = v206
                                                v163.model:ScaleTo(v206)
                                            end

                                            if v203 >= 1 then
                                                n3 -= 1
                                                p110:Land(v163, Character, HumanoidRootPart, Position)
                                            else
                                                v205 = -math.sin(v169)
                                                fromAxisAngle = math.cos(v169)
                                                v203 = v208:VectorToWorldSpace((Vector3.new(v205, 0, fromAxisAngle)))
                                                v202 = v162 * 3.4 + v163.phase
                                                v172 = math.sin(v202) * 0.15
                                                model:PivotTo(CFrame.lookAt(v204, v204 + v203, v208.UpVector) * CFrame.Angles(0, 0, v172))
                                            end
                                        end
                                    end
                                end
                            else
                                v163.done = true
                            end
                        end
                    end

                    if n3 <= 0 then
                        p110:Stop()
                    end
                end)
            end
        else
            for _, v211 in ipairs(p111) do
                if v211.model and v211.model.Parent then
                    v211.model:Destroy()
                end
            end
        end
    end
end

return t1
