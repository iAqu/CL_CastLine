-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local StrokeSize = require(game:GetService("ReplicatedStorage").Shared.Utils.Text.StrokeSize)
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Debris = game:GetService("Debris")
local Lighting = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")
local SFXFolder = require(game.ReplicatedStorage.Shared.Utils.Common.SFXFolder)
local t1 = {}
local t2 = {
    Common = "CatchCommon",
    Uncommon = "CatchRare",
    Rare = "CatchRare",
    Epic = "CatchVeryRare",
    Legendary = "CatchVeryRare",
    Mythic = "CatchSecret",
    Secret = "CatchSecret",
    Exotic = "CatchSecret",
    Divine = "CatchSecret"
}
local t3 = {
    Secret = Color3.fromRGB(255, 120, 255),
    Exotic = Color3.fromRGB(188, 96, 246)
}
local v1 = Color3.fromRGB(255, 226, 110)
local v2 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Bold)
local t4 = {
    {
        Name = "PerfectFireGlow",
        Texture = "rbxassetid://5076152048",
        LightEmission = 1,
        Rate = 7,
        Spread = 0,
        ZOffset = -1,
        Color = ColorSequence.new(Color3.fromRGB(255, 190, 80)),
        Lifetime = NumberRange.new(0.4, 0.55),
        Speed = NumberRange.new(0, 0),
        Size = {
            { 0, 2.6 },
            { 0.5, 3.4 },
            { 1, 2.8 }
        },
        Transparency = {
            { 0, 1 },
            { 0.3, 0.72 },
            { 0.7, 0.72 },
            { 1, 1 }
        }
    },
    {
        Name = "PerfectFire",
        Texture = "rbxassetid://6490035152",
        LightEmission = 1,
        Rate = 48,
        Spread = 5,
        Drag = 0.6,
        ZOffset = -0.5,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 226, 110)),
            ColorSequenceKeypoint.new(0.4, Color3.fromRGB(255, 160, 40)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 80, 30))
        }),
        Lifetime = NumberRange.new(0.24, 0.4),
        Speed = NumberRange.new(14, 22),
        Size = {
            { 0, 2.1 },
            { 0.3, 1.5 },
            { 1, 0.12 }
        },
        Transparency = {
            { 0, 0.2 },
            { 0.6, 0.4 },
            { 1, 1 }
        }
    },
    {
        Name = "PerfectFireCore",
        Texture = "rbxassetid://6490035152",
        LightEmission = 1,
        Rate = 30,
        Spread = 3,
        Drag = 0.6,
        ZOffset = -0.4,
        Color = ColorSequence.new(Color3.fromRGB(255, 250, 215), Color3.fromRGB(255, 220, 120)),
        Lifetime = NumberRange.new(0.12, 0.2),
        Speed = NumberRange.new(12, 18),
        Size = {
            { 0, 1.2 },
            { 1, 0.1 }
        },
        Transparency = {
            { 0, 0.5 },
            { 1, 1 }
        }
    },
    {
        Name = "PerfectFireStreak",
        Texture = "rbxassetid://10439119562",
        LightEmission = 1,
        Rate = 9,
        Spread = 7,
        ZOffset = -0.4,
        Parallel = true,
        Color = ColorSequence.new(Color3.fromRGB(255, 232, 150)),
        Lifetime = NumberRange.new(0.2, 0.32),
        Speed = NumberRange.new(20, 30),
        Size = {
            { 0, 0.9 },
            { 1, 0.5 }
        },
        Transparency = {
            { 0, 1 },
            { 0.2, 0.35 },
            { 1, 1 }
        }
    },
    {
        Name = "PerfectFireSpark",
        Texture = "rbxassetid://6490035152",
        LightEmission = 1,
        Rate = 12,
        Spread = 20,
        Drag = 1.2,
        ZOffset = 0,
        Lift = 5,
        Spin = 420,
        Color = ColorSequence.new(Color3.fromRGB(255, 224, 130), Color3.fromRGB(255, 130, 40)),
        Lifetime = NumberRange.new(0.4, 0.75),
        Speed = NumberRange.new(12, 24),
        Size = {
            { 0, 0.45 },
            { 0.6, 0.35 },
            { 1, 0 }
        },
        Transparency = {
            { 0, 0 },
            { 0.7, 0.2 },
            { 1, 1 }
        }
    }
}
local v3 = Color3.new(1, 1, 1)
local v4 = Color3.fromRGB(225, 245, 255)
local t5 = {
    "Music",
    "Fishing",
    "SFX",
    "Economy",
    "UI",
    "Mutations",
    "SoundPack"
}
local t6 = {
    PLUNGE_BASE = 0.35,
    PLUNGE_PER_SCALE = 0.75,
    PLUNGE_JET_DELAY = 0.12,
    PLUNGE_LIFE = 2.6,
    BREACH_LIFE = 2.4,
    Sprites = require(game.ReplicatedStorage.Shared.Modules.VFX.FXSprites),
    Sea = require(game.ReplicatedStorage.Shared.Modules.World.Sea),
    SPRAY = Color3.fromRGB(232, 248, 255),
    FOAM = Color3.fromRGB(240, 252, 255),
    DESTROY_FLASH = Color3.fromRGB(255, 196, 110),
    DESTROY_HOT = Color3.fromRGB(255, 118, 40),
    DESTROY_DUST = Color3.fromRGB(236, 228, 214),
    seq = function(p1) -- seq | line: 242
        local v5 = table.create(#p1)

        for v6, v7 in ipairs(p1) do
            v5[v6] = NumberSequenceKeypoint.new(v7[1], v7[2], v7[3] or 0)
        end

        return NumberSequence.new(v5)
    end
}

function t6.emitter(p2, p3) -- line: 250
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(0, 0)

    for v8, v9 in pairs(p3) do
        ParticleEmitter[v8] = v9
    end

    ParticleEmitter.Parent = p2

    return ParticleEmitter
end

function t6.host(p4, p5, p6, p7) -- line: 265
    -- upvalues: Debris (copy)
    local Part = Instance.new("Part")

    Part.Name = p4
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(p6 * 2, 0.2, p6 * 2)
    Part.CFrame = p5
    Part.Parent = workspace

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part
    Attachment.WorldCFrame = CFrame.new(p5.Position)
    Debris:AddItem(Part, p7)

    return Part, Attachment
end

function t6.ring(p8, p9, p10, p11, p12, p13, p14) -- line: 285
    -- upvalues: t6 (copy)
    local v12 = t6.emitter(p8, {
        LightEmission = 0.3,
        LightInfluence = 0.5,
        Texture = t6.Sprites.Ripple,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Color = ColorSequence.new(t6.SPRAY),
        Lifetime = NumberRange.new(p12),
        Speed = NumberRange.new(0.01),
        Rotation = NumberRange.new(0, 360),
        Size = t6.seq({
            { 0, p9 },
            { 0.38, p10 },
            { 1, p11 }
        }),
        Transparency = t6.seq({
            {
                0,
                1 - p13
            },
            {
                0.55,
                1 - p13 * 0.6
            },
            { 1, 1 }
        })
    })

    if p14 then
        task.delay(p14, function() -- line: 302
            -- upvalues: v12 (copy)
            if v12.Parent then
                v12:Emit(1)
            end
        end)
    else
        v12:Emit(1)
    end
end

function t6.foam(p15, p16, p17) -- line: 309
    -- upvalues: t6 (copy)
    t6.emitter(p15, {
        LightEmission = 0.15,
        LightInfluence = 0.8,
        Texture = t6.Sprites.Foam,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Color = ColorSequence.new(t6.FOAM),
        Lifetime = NumberRange.new(p17),
        Speed = NumberRange.new(0.01),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-10, 10),
        Size = t6.seq({
            {
                0,
                p16 * 0.3
            },
            {
                0.25,
                p16 * 0.8
            },
            { 1, p16 }
        }),
        Transparency = t6.seq({
            { 0, 0.2 },
            { 0.4, 0.45 },
            { 1, 1 }
        })
    }):Emit(1)
end

function t6.sheets(p18, p19) -- line: 326
    -- upvalues: t6 (copy)
    local t7 = {
        LightEmission = 0.12,
        LightInfluence = 0.7,
        Acceleration = Vector3.new(0, -78, 0),
        Drag = 0.5,
        Texture = t6.Sprites.WaterSheet,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Color = ColorSequence.new(t6.SPRAY),
        Transparency = t6.seq({
            { 0, 0.2 },
            { 0.55, 0.4 },
            { 1, 1 }
        })
    }

    for v13, v14 in pairs(p19) do
        t7[v13] = v14
    end

    return t6.emitter(p18, t7)
end

function t6.drops(p20, p21, p22, p23) -- line: 343
    -- upvalues: t6 (copy)
    t6.emitter(p20, {
        LightEmission = 0.4,
        LightInfluence = 0.6,
        Acceleration = Vector3.new(0, -88, 0),
        Texture = t6.Sprites.SoftBall,
        Color = ColorSequence.new(t6.SPRAY),
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(0.5, 0.95),
        Speed = NumberRange.new(p21 * 11, p21 * 24),
        SpreadAngle = Vector2.new(p23, p23),
        Size = t6.seq({
            {
                0,
                p21 * 0.24
            },
            {
                1,
                p21 * 0.1
            }
        }),
        Transparency = t6.seq({
            { 0, 0.1 },
            { 1, 0.6 }
        })
    }):Emit(p22)
end

local t8 = {
    Common = 0,
    Uncommon = 0.3,
    Rare = 0.6,
    Epic = 0.9,
    Legendary = 1.2,
    Mythic = 1.55,
    Secret = 1.85,
    Exotic = 2.1,
    Divine = 2.35
}
local t9 = {
    Mythic = true,
    Secret = true,
    Exotic = true,
    Divine = true
}

local function hookEmitter(p24, p25, p26) -- line: 422
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Color = ColorSequence.new(p25)
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(0.7, 0.4),
        NumberSequenceKeypoint.new(1, 1)
    })

    for v15, v16 in pairs(p26) do
        ParticleEmitter[v15] = v16
    end

    ParticleEmitter.Parent = p24

    return ParticleEmitter
end

local function keys(p27) -- line: 444
    local v17 = table.create(#p27)

    for v18, v19 in ipairs(p27) do
        v17[v18] = NumberSequenceKeypoint.new(v19[1], v19[2], v19[3] or 0)
    end

    return NumberSequence.new(v17)
end

function t1.StartReelLoop(p28) -- line: 452
    -- upvalues: SoundService (copy), SFXFolder (copy)
    p28:StopReelLoop()

    local v20 = SoundService:FindFirstChild("Reel", true)

    if not v20 then
        return
    end

    local clone = v20:Clone()

    clone.Name = "ReelLoop"
    clone.Looped = true
    clone.Parent = SFXFolder()
    clone:Play()
    p28.ReelSound = clone
end

function t1.StopReelLoop(p29) -- line: 466
    if p29.ReelSound then
        p29.ReelSound:Stop()
        p29.ReelSound:Destroy()
        p29.ReelSound = nil
    end
end

function t1.SetReelLoad(p30, p31) -- line: 474
    local ReelSound = p30.ReelSound

    if ReelSound then
        ReelSound.PlaybackSpeed = math.min(p31 * 0.035 + 1, 1.4)
    end
end

function t1.PlayPitched(p32, p33, p34, p35) -- line: 481
    p32.Modules.Sound.Play({
        Name = p33,
        Volume = p34,
        PlaybackSpeed = p35
    })
end

function t1.SettlePuff(p36, p37) -- line: 490
    -- upvalues: Debris (copy)
    if rawget(p36, "Simple") then
        p36:PlayPitched("BubblePop", 0.3, 0.8)
    else
        local Part = Instance.new("Part")

        Part.Name = "SettleHost"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Transparency = 1
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.CFrame = CFrame.new(p37)
        Part.Parent = workspace

        local Attachment = Instance.new("Attachment")

        Attachment.Parent = Part

        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Texture = "rbxasset://textures/particles/smoke_main.dds"
        ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(150, 172, 178))
        ParticleEmitter.LightEmission = 0
        ParticleEmitter.Lifetime = NumberRange.new(0.7, 1.1)
        ParticleEmitter.Speed = NumberRange.new(1, 2.2)
        ParticleEmitter.SpreadAngle = Vector2.new(70, 70)
        ParticleEmitter.EmissionDirection = Enum.NormalId.Top
        ParticleEmitter.Acceleration = Vector3.new(0, 1.5, 0)
        ParticleEmitter.Rate = 0
        ParticleEmitter.Rotation = NumberRange.new(0, 360)
        ParticleEmitter.RotSpeed = NumberRange.new(-40, 40)
        ParticleEmitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1.1),
            NumberSequenceKeypoint.new(1, 2.4)
        })
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.72),
            NumberSequenceKeypoint.new(1, 1)
        })
        ParticleEmitter.Parent = Attachment
        ParticleEmitter:Emit(4)

        local ParticleEmitter2 = Instance.new("ParticleEmitter")

        ParticleEmitter2.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        ParticleEmitter2.Color = ColorSequence.new(Color3.fromRGB(205, 235, 255))
        ParticleEmitter2.LightEmission = 0.3
        ParticleEmitter2.Lifetime = NumberRange.new(0.5, 0.9)
        ParticleEmitter2.Speed = NumberRange.new(2, 4)
        ParticleEmitter2.SpreadAngle = Vector2.new(180, 180)
        ParticleEmitter2.Acceleration = Vector3.new(0, 12, 0)
        ParticleEmitter2.Rate = 0
        ParticleEmitter2.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.25),
            NumberSequenceKeypoint.new(1, 0)
        })
        ParticleEmitter2.Parent = Attachment
        ParticleEmitter2:Emit(9)
        p36:PlayPitched("BubblePop", 0.3, 0.8)
        Debris:AddItem(Part, 1.5)
    end
end

function t1.UpdateDepthLook(p38, p39) -- line: 551
    p38.Cinematic.Sub.DepthLook:Update(p39)
end

function t1.StartWind(p40, p41) -- line: 555
    -- upvalues: TweenService (copy), SoundService (copy), SFXFolder (copy)
    p40:StopWind()
    p41 = p41 or "Wind"

    local v23 = if p41 == "WindWoosh" then 0.04 else 0.25
    local v24 = SoundService:FindFirstChild(p41, true)

    if not v24 then
        return
    end

    local clone = v24:Clone()

    clone.Name = "WindOneShot"
    clone.Looped = p41 == "Wind"
    clone.Volume = 0
    clone.Parent = SFXFolder()
    clone:Play()
    TweenService:Create(clone, TweenInfo.new(v23), {
        Volume = v24.Volume
    }):Play()
    p40.WindSound = clone
    p40.WindBasePlayback = clone.PlaybackSpeed
    p40:ApplyCloudWind(clone)
end

function t1.SetWindRush(p42, p43) -- line: 575
    local WindSound = p42.WindSound

    if not WindSound then
        return
    end

    local v26 = math.clamp(p43 + ((p42.Cinematic.Sub.ThrowCamera.ZoomScale or 1) - 1) * 0.05, 0, 1.3)

    WindSound.PlaybackSpeed = (p42.WindBasePlayback or 1) * (v26 * 0.18 + 1)
end

function t1.StopWind(p44) -- line: 585
    -- upvalues: TweenService (copy), Debris (copy)
    p44.WindPending = nil

    local WindSound = p44.WindSound

    p44.WindSound = nil

    if WindSound then
        TweenService:Create(WindSound, TweenInfo.new(0.3), {
            Volume = 0
        }):Play()
        Debris:AddItem(WindSound, 0.35)
    end
end

function t1.CloudBurst(p45, p46) -- line: 596
    p45:PlayPitched("CastImpact", (p46 and 1 or 0.6) * 0.6, 0.45)
end

function t1.ApplyCloudWind(p47, p48) -- line: 603
    -- upvalues: TweenService (copy), SoundService (copy)
    if p47.AboveClouds then
        local SoundGroup = p48.SoundGroup
        local v27 = if SoundGroup then p47.CloudVolumes[SoundGroup] or SoundGroup.Volume else 1

        p47.CloudWindGroup = SoundGroup
        p48.SoundGroup = nil

        local v28 = SoundService:FindFirstChild("Wind", true)
        local Volume = if v28 then v28.Volume else p48.Volume

        TweenService:Create(p48, TweenInfo.new(0.5), {
            Volume = Volume * v27 * 1.6
        }):Play()
    end
end

function t1.SetAboveClouds(p49, p50, p51) -- line: 616
    -- upvalues: TweenService (copy), Debris (copy), SoundService (copy), t5 (copy)
    if (p49.AboveClouds or false) == p50 then
        return
    end

    p49.AboveClouds = p50
    p49.CloudVolumes = p49.CloudVolumes or {}

    local v29 = if p51 then 0 elseif p50 then 0.5 else 1.1
    local v30 = TweenInfo.new(v29, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    for _, v31 in ipairs(t5) do
        local v32 = SoundService:FindFirstChild(v31)

        if v32 and v32:IsA("SoundGroup") then
            if p50 then
                p49.CloudVolumes[v32] = v32.Volume

                local EqualizerSoundEffect = Instance.new("EqualizerSoundEffect")

                EqualizerSoundEffect.Name = "CloudMuffle"
                EqualizerSoundEffect.HighGain = 0
                EqualizerSoundEffect.MidGain = 0
                EqualizerSoundEffect.LowGain = 0
                EqualizerSoundEffect.Parent = v32
                TweenService:Create(v32, v30, {
                    Volume = v32.Volume * 0.12
                }):Play()
                TweenService:Create(EqualizerSoundEffect, v30, {
                    HighGain = -24,
                    MidGain = -8
                }):Play()
            else
                local v33 = p49.CloudVolumes[v32]

                p49.CloudVolumes[v32] = nil

                if v33 then
                    TweenService:Create(v32, v30, {
                        Volume = v33
                    }):Play()
                end

                local CloudMuffle = v32:FindFirstChild("CloudMuffle")

                if CloudMuffle then
                    TweenService:Create(CloudMuffle, v30, {
                        HighGain = 0,
                        MidGain = 0
                    }):Play()
                    Debris:AddItem(CloudMuffle, v29 + 0.05)
                end
            end
        end
    end

    local WindSound = p49.WindSound

    if p50 then
        if WindSound then
            p49:ApplyCloudWind(WindSound)
        end
    else
        if WindSound then
            WindSound.SoundGroup = p49.CloudWindGroup

            local v35 = SoundService:FindFirstChild(if WindSound.Looped then "Wind" else "WindWoosh", true)

            if v35 then
                TweenService:Create(WindSound, v30, {
                    Volume = v35.Volume
                }):Play()
            end
        end

        p49.CloudWindGroup = nil
    end
end

function t1.UpdateAltitudeBand(p52, p53, p54, p55) -- line: 672
    if p55 and p53 and p54 then
        local v36 = p53.Y - p54.Y

        if p52.AboveClouds or not (v36 >= 110) then
            if p52.AboveClouds and v36 < 98 then
                p52:CloudBurst(false)
                p52:SetAboveClouds(false)
            end
        else
            p52:CloudBurst(true)
            p52:SetAboveClouds(true)
        end
    elseif p52.AboveClouds then
        p52:SetAboveClouds(false)
    end
end

function t1.ImpactSound(p56, p57) -- line: 692
    local V02 = p56.Config.PolishConfig.V02

    if V02.Enabled then
        local v37 = V02.PickRadius
        local v38

        for _, v39 in ipairs(p56.Cinematic.Obstacles or {}) do
            if v39.Parent then
                local Magnitude = (v39:GetPivot().Position - p57).Magnitude

                if Magnitude <= v37 then
                    v37 = Magnitude
                    v38 = v39
                end
            end
        end

        local v40 = v38 and V02.Kinds[v38.Name]
        local v41 = v40 and V02.Sounds[v40]

        if v41 then
            return {
                Name = v41.Name,
                Volume = v41.Volume,
                PlaybackSpeed = 1 + (math.random() * 2 - 1) * V02.Vary
            }
        end
    end

    return "Magical_Pop"
end

function t1.BounceImpact(p58, p59, _) -- line: 718
    p58.Modules.Sound.Play(p58:ImpactSound(p59))
    p58.Cinematic.Sub.ThrowCamera:Shake(0.6)
    p58.Cinematic.Sub.ThrowCamera:ZoomPunch(0.22)
end

function t1.ShatterModel(_, p62, p63) -- line: 739
    -- upvalues: TweenService (copy)
    local t10 = {}

    for _, v42 in ipairs(p62:QueryDescendants("BasePart")) do
        if not (v42.Transparency > 0.5) then
            table.insert(t10, v42)
        end
    end

    if #t10 == 0 then
        return
    end

    local n1 = 2.2

    local function countFor(p64) -- line: 752
        -- upvalues: n1 (ref)
        return math.max(1, (math.round(p64.X / n1))), math.max(1, (math.round(p64.Y / n1))), (math.max(1, (math.round(p64.Z / n1))))
    end

    local n2 = 0

    for _, v51 in ipairs(t10) do
        local Size = v51.Size
        local v54 = math.max(1, (math.round(Size.X / n1)))
        local v57 = math.max(1, (math.round(Size.Y / n1)))
        local v60 = math.max(1, (math.round(Size.Z / n1)))

        n2 += v54 * v57 * v60
    end

    if n2 > 350 then
        local v61 = (n2 / 350) ^ 0.3333333333333333

        n1 *= v61
    end

    local v62 = Random.new()
    local BoundingBox, BoundingBox2 = p62:GetBoundingBox()
    local BoundingBoxPosition = BoundingBox.Position
    local v64 = math.clamp(BoundingBox2.Magnitude / 12, 1, 4)
    local Folder = Instance.new("Folder")

    Folder.Name = "ObstacleShards"
    Folder.Parent = workspace

    local t11 = {}

    for _, v65 in ipairs(t10) do
        local Size = v65.Size
        local v68 = math.max(1, (math.round(Size.X / n1)))
        local v71 = math.max(1, (math.round(Size.Y / n1)))
        local v74 = math.max(1, (math.round(Size.Z / n1)))
        local v78 = Vector3.new(Size.X / v68, Size.Y / v71, Size.Z / v74)

        for i = 1, v68 do
            for j = 1, v71 do
                for k = 1, v74 do
                    local v79 = v65.CFrame * CFrame.new((i - 0.5) * v78.X - Size.X / 2, (j - 0.5) * v78.Y - Size.Y / 2, (k - 0.5) * v78.Z - Size.Z / 2)
                    local Part = Instance.new("Part")

                    Part.Size = v78
                    Part.CFrame = v79
                    Part.Color = v65.Color:Lerp(Color3.new(1, 1, 1), 0.12)
                    Part.Material = v65.Material
                    Part.Transparency = 0.15
                    Part.Anchored = true
                    Part.CanCollide = false
                    Part.CanQuery = false
                    Part.CanTouch = false
                    Part.CastShadow = false
                    Part.Parent = Folder

                    local v80 = v79.Position - BoundingBoxPosition
                    local v83 = (if v80.Magnitude > 0.01 then v80.Unit else Vector3.new(v62:NextNumber(-1, 1), v62:NextNumber(0, 1), v62:NextNumber(-1, 1)).Unit) * v62:NextNumber(5, 14)

                    if p63 then
                        v83 += p63 * v62:NextNumber(14, 30)
                    end

                    table.insert(t11, {
                        Part = Part,
                        Start = v79,
                        Travel = v83 * v64,
                        Axis = Vector3.new(v62:NextNumber(-1, 1), v62:NextNumber(-1, 1), v62:NextNumber(-1, 1)).Unit,
                        Spin = math.rad((v62:NextNumber(-220, 220)))
                    })
                end
            end
        end
    end

    task.spawn(function() -- line: 819
        -- upvalues: Folder (copy), t11 (copy), TweenService (copy)
        local elapsed = os.clock()

        while true do
            local v88 = math.min((os.clock() - elapsed) / 0.8, 1)
            local Value = TweenService:GetValue(v88, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

            for _, v89 in ipairs(t11) do
                v89.Part.CFrame = (v89.Start + v89.Travel * Value) * CFrame.fromAxisAngle(v89.Axis, v89.Spin * v88)
                v89.Part.Transparency = v88 * 0.85 + 0.15
            end

            if v88 >= 1 then
                break
            end

            task.wait()
        end

        Folder:Destroy()
    end)
end

function t1.BounceSplash(p65, p66) -- line: 839
    -- upvalues: t6 (copy)
    local Water = workspace:FindFirstChild("Water")
    local Water2 = Water and Water:FindFirstChild("Water")
    local Y = p66.Y

    if Water2 then
        local v90 = RaycastParams.new()

        v90.FilterType = Enum.RaycastFilterType.Include
        v90.FilterDescendantsInstances = { Water2 }

        local v91 = workspace:Raycast(p66 + Vector3.new(0, 10, 0), Vector3.new(0, -50, 0), v90)

        if v91 then
            Y = v91.Position.Y
        end
    end

    p65.Modules.Sound.Play("WaterDrop")

    local v92 = Vector3.new(p66.X, Y, p66.Z)
    local Cinematic = rawget(p65, "Cinematic")
    local v93 = Cinematic and Cinematic.ArcVelocity
    local v94 = if v93 then v93 * Vector3.new(1, 0, 1) else Vector3.new(0, 0, 0)
    local v95 = if v94.Magnitude > 0.001 then CFrame.fromAxisAngle((Vector3.new(0, 1, 0)):Cross(v94.Unit), 0.6632251157578453) else CFrame.identity
    local v96, v97 = t6.host("SkipHost", CFrame.new(v92) * v95, 0.3, 2)

    t6.sheets(v96, {
        ShapePartial = 0.7,
        Shape = Enum.ParticleEmitterShape.Disc,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(0.4, 0.6),
        Speed = NumberRange.new(9, 14),
        SpreadAngle = Vector2.new(14, 14),
        Size = t6.seq({
            { 0, 0.35 },
            { 0.3, 1 },
            { 1, 0.55 }
        })
    }):Emit(6)
    t6.ring(v97, 0.6, 3.5, 5, 0.7, 0.75)
    t6.foam(v97, 2.4, 1.6)
end

function t1.DepthCeiling(p67, p68) -- line: 876
    local RarityDepth = p67.Content.Item.Fish.RarityDepth

    local function v98() -- line: 879
        -- upvalues: p67 (copy)
        return p67.Config.WorldsConfig.ForPlayerData(p67.PlayerData:Get())
    end

    local ok, result = pcall(v98)
    local v99 = if ok and result and result.DepthScale then result.DepthScale else 1
    local n3 = 1

    for v100, v101 in pairs(p67.Config.RarityConfig.Items) do
        local v102 = RarityDepth and RarityDepth[v100]

        if v102 and v102.Min and v102.Min * v99 <= p68 and n3 < v101.Order then
            n3 = v101.Order
        end
    end

    return n3
end

function t1.GetVignette(_) -- line: 895
    -- upvalues: Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
    local Vignette = PlayerGui and PlayerGui:FindFirstChild("Vignette")
    local Vignette2 = Vignette and Vignette:FindFirstChild("Vignette")

    return if Vignette2 and Vignette2:IsA("ImageLabel") then Vignette2 else nil
end

function t1.RarityFlash(p70, p71) -- line: 905
    -- upvalues: TweenService (copy)
    local v103 = p70.Config.RarityConfig.GetOrder(p71)

    if v103 and not (v103 < math.max(p70:DepthCeiling(p70.Cinematic.MaxDepth or 0) - 1, 3)) then
        local Vignette = p70:GetVignette()

        if Vignette then
            local t13 = {}

            p70.FlashToken = t13
            Vignette.ImageColor3 = p70:RarityVFXColor(p71)
            Vignette.ImageTransparency = 1
            Vignette.Visible = true
            TweenService:Create(Vignette, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageTransparency = 0.5
            }):Play()
            task.delay(0.16999999999999998, function() -- line: 930
                -- upvalues: p70 (copy), Vignette (copy), t13 (copy), TweenService (copy)
                if p70.FlashToken == t13 then
                    TweenService:Create(Vignette, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        ImageTransparency = 1
                    }):Play()
                    task.delay(0.39999999999999997, function() -- line: 937
                        -- upvalues: p70 (copy), Vignette (copy), t13 (copy)
                        if p70.FlashToken == t13 then
                            p70.FlashToken = nil
                            p70:RestoreVignetteHold(Vignette)
                        end
                    end)
                end
            end)
        end
    end
end

function t1.PlayRaritySting(p72, p73) -- line: 947
    -- upvalues: SoundService (copy), t2 (copy)
    local C05 = p72.Config.PolishConfig.C05
    local v105 = C05.Enabled and C05.Stings[p73] or t2[p73]

    if not (v105 and SoundService:FindFirstChild(v105, true)) then
        return
    end

    p72.StingAt = p72.StingAt or {}
    p72.StingQueued = p72.StingQueued or {}

    local elapsed = os.clock()
    local v107 = p72.StingAt[v105]

    if not v107 or not (elapsed - v107 < 0.15) then
        p72.StingAt[v105] = elapsed
        p72.Modules.Sound.Play(v105)

        return
    end

    if not p72.StingQueued[v105] then
        p72.StingQueued[v105] = true
        p72.StingAt[v105] = v107 + 0.15
        task.delay(v107 + 0.15 - elapsed, function() -- line: 964
            -- upvalues: p72 (copy), v105 (copy)
            if p72.StingQueued then
                p72.StingQueued[v105] = nil
            end

            p72.Modules.Sound.Play(v105)
        end)
    end
end

function t1.ResetThrow(p74) -- line: 977
    p74:StopReelLoop()
    p74:SetAboveClouds(false, true)
    p74:StopWind()
    p74:StopPerfectFire()
    p74:StopBaitHighlight()
    p74:StopSpeedLines()
    p74.StingAt = {}
    p74.StingQueued = {}
    p74.TearOutToken = nil
    p74.FlashToken = nil
    p74.ProductHold = nil
    p74.FrostHighlights = 0

    local Vignette = p74:GetVignette()

    if Vignette then
        Vignette.Visible = false
        Vignette.ImageTransparency = 1
    end

    p74.SplashedIn = false
    p74.SplashedOut = false
    p74.PrevBaitY = nil
    p74.DiscoveredThisThrow = {}
end

function t1.EnsureSpeedLines(p75) -- line: 1001
    local SpeedLinesPart = p75.SpeedLinesPart

    if SpeedLinesPart and SpeedLinesPart.Parent then
        return p75.SpeedLinesEmitter
    end

    local Part = Instance.new("Part")

    Part.Name = "SpeedLinesRig"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(30, 24, 30)
    Part.Parent = workspace.CurrentCamera

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Name = "SpeedLines"
    ParticleEmitter.Texture = "rbxassetid://99582998515060"
    ParticleEmitter.Color = ColorSequence.new(Color3.new(1, 1, 1))
    ParticleEmitter.LightEmission = 0.4
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityParallel
    ParticleEmitter.EmissionDirection = Enum.NormalId.Front
    ParticleEmitter.Lifetime = NumberRange.new(0.35, 0.55)
    ParticleEmitter.Speed = NumberRange.new(30, 55)
    ParticleEmitter.Rate = 0
    ParticleEmitter.Size = NumberSequence.new(0.22)
    ParticleEmitter.Squash = NumberSequence.new(-3)
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, 0.55),
        NumberSequenceKeypoint.new(0.8, 0.55),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Parent = Part
    p75.SpeedLinesPart = Part
    p75.SpeedLinesEmitter = ParticleEmitter

    return ParticleEmitter
end

function t1.UpdateSpeedLines(p76) -- line: 1042
    if rawget(p76, "Simple") then
        return
    end

    local FlightKey = p76.Cinematic.FlightKey
    local v108 = FlightKey == "arc" or FlightKey == "return"
    local v109 = p76.Cinematic.ArcVelocity or Vector3.new(0, 0, 0)
    local v110 = if v108 then v109.Magnitude else 0

    if v110 <= 70 then
        local SpeedLinesEmitter = p76.SpeedLinesEmitter

        if SpeedLinesEmitter and SpeedLinesEmitter.Parent then
            SpeedLinesEmitter.Rate = 0
        end
    else
        local v111 = p76:EnsureSpeedLines()
        local CurrentCamera = workspace.CurrentCamera
        local Unit = v109.Unit
        local v112 = CurrentCamera.CFrame.Position + Unit * 14
        local v113 = if math.abs(Unit.Y) > 0.99 then Vector3.new(1, 0, 0) else Vector3.new(0, 1, 0)

        p76.SpeedLinesPart.CFrame = CFrame.lookAt(v112, v112 - Unit, v113)
        v111.Rate = math.clamp((v110 - 70) / 190, 0, 1) * 45
    end
end

function t1.StopSpeedLines(p77) -- line: 1067
    -- upvalues: Debris (copy)
    local SpeedLinesPart = p77.SpeedLinesPart

    p77.SpeedLinesPart = nil
    p77.SpeedLinesEmitter = nil

    if SpeedLinesPart and SpeedLinesPart.Parent then
        local ParticleEmitter = SpeedLinesPart:FindFirstChildOfClass("ParticleEmitter")

        if ParticleEmitter then
            ParticleEmitter.Rate = 0
            ParticleEmitter.Enabled = false
        end

        Debris:AddItem(SpeedLinesPart, 0.8)
    end
end

function t1.StartPerfectFire(p78, p79) -- line: 1081
    -- upvalues: t4 (copy)
    p78:StopPerfectFire()

    local Attachment = Instance.new("Attachment")

    Attachment.Name = "PerfectFireAttachment"
    Attachment.Parent = p79

    local t14 = {}

    for _, v115 in ipairs(t4) do
        local t15 = {}

        for _, v116 in ipairs(v115.Transparency) do
            table.insert(t15, NumberSequenceKeypoint.new(v116[1], v116[2]))
        end

        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Name = v115.Name
        ParticleEmitter.Texture = v115.Texture
        ParticleEmitter.Color = v115.Color
        ParticleEmitter.LightEmission = v115.LightEmission
        ParticleEmitter.LightInfluence = 0
        ParticleEmitter.LockedToPart = true
        ParticleEmitter.EmissionDirection = Enum.NormalId.Back
        ParticleEmitter.Lifetime = v115.Lifetime
        ParticleEmitter.Rate = v115.Rate
        ParticleEmitter.SpreadAngle = Vector2.new(v115.Spread, v115.Spread)
        ParticleEmitter.Drag = v115.Drag or 0
        ParticleEmitter.Transparency = NumberSequence.new(t15)

        if v115.Parallel then
            ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityParallel
            ParticleEmitter.Rotation = NumberRange.new(90)
            ParticleEmitter.Squash = NumberSequence.new(1.4)
        else
            ParticleEmitter.Rotation = NumberRange.new(0, 360)
            ParticleEmitter.RotSpeed = NumberRange.new(-(v115.Spin or 0), v115.Spin or 0)
        end

        ParticleEmitter.Parent = Attachment
        table.insert(t14, {
            Emitter = ParticleEmitter,
            Info = v115
        })
    end

    local ActiveLanding = p78.Cinematic.ActiveLanding

    p78.PerfectFire = Attachment
    p78.PerfectFireLayers = t14
    p78.PerfectFireLast = p79.Position
    p78.PerfectFireDir = nil
    p78:AimPerfectFire(if typeof(ActiveLanding) == "Vector3" then ActiveLanding - p79.Position else p79.CFrame.LookVector)
    p78.PerfectFireDiameter = math.max(p79.Size.X, 0.5)
    p78.PerfectFireScale = nil
    p78:ScalePerfectFire(1)
end

function t1.AimPerfectFire(p80, p81) -- line: 1129
    local PerfectFire = p80.PerfectFire
    local v119 = PerfectFire and PerfectFire.Parent

    if not (v119 and v119:IsA("BasePart")) then
        return
    end

    if p81.Magnitude > 0.05 then
        p80.PerfectFireDir = p81.Unit
    end

    local PerfectFireDir = p80.PerfectFireDir

    if not PerfectFireDir then
        return
    end

    local v120 = if math.abs(PerfectFireDir.Y) > 0.99 then Vector3.new(1, 0, 0) else Vector3.new(0, 1, 0)

    PerfectFire.WorldCFrame = CFrame.lookAlong(v119.Position, PerfectFireDir, v120)
end

function t1.ScalePerfectFire(p82, p83) -- line: 1149
    local PerfectFire = p82.PerfectFire
    local v121 = PerfectFire and PerfectFire.Parent

    if not (v121 and v121:IsA("BasePart")) then
        return
    end

    local PerfectFireLast = p82.PerfectFireLast

    p82.PerfectFireLast = v121.Position
    p82:AimPerfectFire(if PerfectFireLast then v121.Position - PerfectFireLast else Vector3.new(0, 0, 0))

    local v122 = math.clamp(p83, 1, 16)
    local PerfectFireScale = p82.PerfectFireScale
    local v123 = if PerfectFireScale then math.abs(v122 - PerfectFireScale) / PerfectFireScale < 0.08 else nil

    if PerfectFireScale and v123 then
        return
    end

    p82.PerfectFireScale = v122

    local v125 = (p82.PerfectFireDiameter or 1) * v122

    for _, v126 in ipairs(p82.PerfectFireLayers or {}) do
        local Info, Emitter = v126.Info, v126.Emitter
        local t17 = {}

        for _, v127 in ipairs(Info.Size) do
            table.insert(t17, NumberSequenceKeypoint.new(v127[1], v127[2] * v125))
        end

        Emitter.Size = NumberSequence.new(t17)
        Emitter.Speed = NumberRange.new(Info.Speed.Min * v125, Info.Speed.Max * v125)
        Emitter.ZOffset = Info.ZOffset * v125
        Emitter.Acceleration = Vector3.new(0, (Info.Lift or 0) * v125, 0)
    end
end

function t1.StopPerfectFire(p84) -- line: 1182
    -- upvalues: Debris (copy)
    local PerfectFire = p84.PerfectFire

    p84.PerfectFire = nil
    p84.PerfectFireLayers = nil
    p84.PerfectFireLast = nil
    p84.PerfectFireDir = nil
    p84.PerfectFireScale = nil

    if PerfectFire and PerfectFire.Parent then
        for _, child in ipairs(PerfectFire:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child.Enabled = false
                child.TimeScale = 4
            end
        end

        Debris:AddItem(PerfectFire, 0.4)
    end
end

function t1.StartBaitHighlight(p85) -- line: 1200
    -- upvalues: v3 (copy)
    p85:StopBaitHighlight()

    local ActiveBait = p85.Cinematic.ActiveBait

    if ActiveBait and ActiveBait.Parent then
        local Highlight = Instance.new("Highlight")

        Highlight.Name = "BaitHighlight"
        Highlight.Adornee = ActiveBait:FindFirstChildOfClass("Model") or ActiveBait
        Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        Highlight.FillColor = v3
        Highlight.FillTransparency = 0.7
        Highlight.OutlineColor = v3
        Highlight.OutlineTransparency = 0
        Highlight.Parent = ActiveBait
        p85.BaitHighlight = Highlight
    end
end

function t1.StopBaitHighlight(p86) -- line: 1223
    local BaitHighlight = p86.BaitHighlight

    p86.BaitHighlight = nil

    if BaitHighlight then
        BaitHighlight:Destroy()
    end
end

function t1.RarityVFXColor(p87, p88) -- line: 1231
    -- upvalues: t3 (copy)
    local v131 = t3[p88]

    if v131 then
        return v131
    end

    return p87.Content.Colors:RarityToColor3(if p88 == "Mythic" then "Mythical" else p88)
end

function t1.IsNewSpecies(p89, p90) -- line: 1239
    local v132 = p89.PlayerData:Get()

    if v132 and v132.Index and v132.Index.Fish and v132.Index.Fish[p90] then
        return false
    end

    p89.DiscoveredThisThrow = p89.DiscoveredThisThrow or {}

    if p89.DiscoveredThisThrow[p90] then
        return false
    end

    p89.DiscoveredThisThrow[p90] = true

    return true
end

function t1.DiscoveryBurst(p91, p92, p93) -- line: 1253
    -- upvalues: TweenService (copy), Debris (copy), v1 (copy), v2 (copy), t8 (copy), hookEmitter (copy), keys (copy)
    local C07 = p91.Config.PolishConfig.C07
    local v133 = if C07.Enabled and p93 and t8[C07.From] <= p93 then p93 else 0
    local v134 = v133 > 0 and t8[C07.SecondFrom] <= v133

    if v134 then
        p91:PlayPitched("Twinkle", nil, C07.TwinklePitch)
    else
        p91.Modules.Sound.Play("Twinkle")
    end

    if not rawget(p91, "Simple") then
        local v135 = math.clamp(p92.Size.Magnitude, 1.5, 11)
        local Attachment = Instance.new("Attachment")

        Attachment.Parent = p92
        Debris:AddItem(Attachment, if v134 then math.max(1.3, C07.SecondDelay + C07.SecondLife + 0.1) else 1.3)
        hookEmitter(Attachment, v1, {
            Texture = "rbxassetid://122774206578249",
            Drag = 2.5,
            Color = ColorSequence.new(v1, Color3.new(1, 1, 1)),
            Lifetime = NumberRange.new(0.55, 0.9),
            Speed = NumberRange.new(v135 * 1.1, v135 * 2.2),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-150, 150),
            Size = keys({
                {
                    0,
                    v135 * 0.08
                },
                {
                    0.4,
                    v135 * 0.1
                },
                { 1, 0 }
            })
        }):Emit((math.round(12 * (1 + C07.GlintGrow * v133))))

        local v140 = hookEmitter(Attachment, v1, {
            Texture = "rbxassetid://10176632695",
            ZOffset = -0.6,
            Lifetime = NumberRange.new(0.55),
            Size = keys({
                {
                    0,
                    v135 * 0.3
                },
                {
                    1,
                    v135 * 1.3 * (1 + C07.RingGrow * v133)
                }
            }),
            Transparency = keys({
                { 0, 0.05 },
                { 0.5, 0.45 },
                { 1, 1 }
            })
        })

        v140:Emit(1)
        task.delay(0.14, function() -- line: 1293
            -- upvalues: v140 (copy)
            if v140.Parent then
                v140:Emit(1)
            end
        end)

        if v134 then
            local v141 = hookEmitter(Attachment, v1, {
                Texture = "rbxassetid://10176632695",
                ZOffset = -0.7,
                Lifetime = NumberRange.new(C07.SecondLife),
                Size = keys({
                    {
                        0,
                        v135 * 0.6
                    },
                    {
                        1,
                        1.3 * C07.SecondScale * v135
                    }
                }),
                Transparency = keys({
                    { 0, 0.15 },
                    { 0.6, 0.55 },
                    { 1, 1 }
                })
            })

            task.delay(C07.SecondDelay, function() -- line: 1307
                -- upvalues: v141 (copy)
                if v141.Parent then
                    v141:Emit(1)
                end
            end)
        end
    end

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "DiscoveryTag"
    BillboardGui.Size = UDim2.fromOffset(160, 40)
    BillboardGui.StudsOffset = Vector3.new(0, 4.2, 0)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = 250
    BillboardGui.Adornee = p92
    BillboardGui.Parent = p92

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v2
    TextLabel.Text = "NEW!"
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = v1
    TextLabel.TextStrokeColor3 = Color3.fromRGB(30, 30, 40)
    TextLabel.TextStrokeTransparency = 0.25
    TextLabel.Parent = BillboardGui

    local UIScale = Instance.new("UIScale")

    UIScale.Scale = 0.4
    UIScale.Parent = TextLabel
    TweenService:Create(UIScale, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1.15
    }):Play()
    TweenService:Create(BillboardGui, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        StudsOffset = Vector3.new(0, 7.5, 0)
    }):Play()
    TweenService:Create(TextLabel, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        TextTransparency = 1,
        TextStrokeTransparency = 1
    }):Play()
    Debris:AddItem(BillboardGui, 1.3)
end

function t1.Splash(_, p95, p96, p97, p98) -- line: 1349
    -- upvalues: t6 (copy)
    local v142 = t6.PLUNGE_BASE + t6.PLUNGE_PER_SCALE * p96
    local v144 = math.clamp((p96 - 1) / 0.9, 0, 1)
    local v146 = math.max(p96 - 1.9, 0)
    local v147 = if p97 then (Vector3.new(0, 1, 0)):Cross(p97) else Vector3.new(0, 0, 0)
    local v148 = if not (v147.Magnitude > 0.001 and (p98 or 0) > 0) then CFrame.identity else CFrame.fromAxisAngle(v147.Unit, p98)
    local v149, v150 = t6.host("SplashHost", CFrame.new(p95) * v148, 0.4 * v142, t6.PLUNGE_LIFE)

    t6.sheets(v149, {
        ShapePartial = 0.7,
        Shape = Enum.ParticleEmitterShape.Disc,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(0.5, 0.75),
        Speed = NumberRange.new(12 * v142, 19 * v142),
        SpreadAngle = Vector2.new(16, 16),
        Size = t6.seq({
            {
                0,
                0.45 * v142
            },
            {
                0.3,
                1.35 * v142
            },
            {
                1,
                0.8 * v142
            }
        })
    }):Emit((math.min(math.round(v144 * 7 + 9 + v146 * 2), 20)))

    local v154 = t6.sheets(v150, {
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(0.6, 0.8),
        Speed = NumberRange.new(17 * v142, 23 * v142),
        SpreadAngle = Vector2.new(4, 4),
        Size = t6.seq({
            {
                0,
                0.5 * v142
            },
            {
                0.35,
                1.5 * v142
            },
            {
                1,
                0.9 * v142
            }
        })
    })

    task.delay(t6.PLUNGE_JET_DELAY, function() -- line: 1378
        -- upvalues: v144 (copy), v154 (copy)
        if v154.Parent then
            v154:Emit(math.round(v144) + 1)
        end
    end)
    t6.drops(v150, v142, math.min(math.round(v144 * 14 + 12 + v146 * 4), 40), 40)
    t6.ring(v150, 0.8 * v142, 5 * v142, 7.5 * v142, 0.85, 0.8)
    t6.ring(v150, 0.6 * v142, 6.5 * v142, 11 * v142, 1.3, 0.6, 0.16)
    t6.foam(v150, 4 * v142, 2.2)

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = v149
    t6.emitter(Attachment, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.15,
        LightInfluence = 1,
        Acceleration = Vector3.new(0, -60, 0),
        Color = ColorSequence.new(t6.SPRAY),
        Lifetime = NumberRange.new(0.25, 0.5),
        Speed = NumberRange.new(p96 * 9, p96 * 15),
        SpreadAngle = Vector2.new(25, 25),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-120, 120),
        Size = t6.seq({
            {
                0,
                p96 * 1.1
            },
            {
                1,
                p96 * 0.3
            }
        }),
        Transparency = t6.seq({
            { 0, 0.35 },
            { 1, 1 }
        })
    }):Emit((math.floor(p96 * 18)))
    t6.emitter(Attachment, {
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        LightEmission = 0.4,
        LightInfluence = 1,
        Acceleration = Vector3.new(0, -85, 0),
        Color = ColorSequence.new(t6.FOAM),
        Lifetime = NumberRange.new(0.3, 0.55),
        Speed = NumberRange.new(p96 * 14, p96 * 22),
        SpreadAngle = Vector2.new(35, 35),
        Size = t6.seq({
            {
                0,
                p96 * 0.4
            },
            { 1, 0 }
        })
    }):Emit((math.floor(p96 * 12)))

    if not (v144 > 0.3) then
        return
    end

    t6.emitter(v150, {
        LightInfluence = 1,
        Acceleration = Vector3.new(0, 1.5, 0),
        Texture = t6.Sprites.Smoke,
        Color = ColorSequence.new(t6.SPRAY),
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(0.9, 1.4),
        Speed = NumberRange.new(2, 5),
        SpreadAngle = Vector2.new(70, 70),
        Rotation = NumberRange.new(0, 360),
        Size = t6.seq({
            {
                0,
                1.4 * v142
            },
            {
                1,
                3.6 * v142
            }
        }),
        Transparency = t6.seq({
            { 0, 0.75 },
            { 1, 1 }
        })
    }):Emit(math.round(v144 * 2) + 3)
end

function t1.CheckEntrySplash(p99, p100, p101) -- line: 1435
    -- upvalues: t6 (copy)
    if not (p100 and p101) then
        return
    end

    local PrevBaitY = p99.PrevBaitY

    p99.PrevBaitY = p100.Y
    p99:SetBaitUnder(p100.Y < p101.Y)

    local v163, EntryVelocity, v164

    if not PrevBaitY or p99.SplashedIn then
        v164 = true
    elseif p101.Y <= PrevBaitY and p100.Y < p101.Y then
        p99.SplashedIn = true
        v163 = math.clamp(((p99.Cinematic.ArcVelocity or Vector3.new(0, 0, 0)).Magnitude - 40) / 180, 0, 1)
        EntryVelocity = p99.Cinematic.EntryVelocity or p99.Cinematic.ArcVelocity or Vector3.new(0, 0, 0)
        v164 = false
    else
        v164 = true
    end

    if v164 then
        return
    end

    local v166 = EntryVelocity * Vector3.new(1, 0, 1)
    local v167 = if EntryVelocity.Magnitude > 0.001 then v166.Magnitude / EntryVelocity.Magnitude else 0

    p99:Splash(Vector3.new(p100.X, t6.Sea.SurfaceY() + 0.05, p100.Z), v163 * 0.8999999999999999 + 1, if v166.Magnitude > 0.001 then v166.Unit else nil, v163 * 0.5585053606381855 * v167)
    p99:PlayPitched("CastImpact", v163 * 0.30000000000000004 + 0.5, 1 - v163 * 0.15)
    p99.Modules.Sound.Play("WaterPop")
    p99:StopWind()
    p99:StartReelLoop()
    p99:StopPerfectFire()
    p99.Cinematic:StopTrailFX()
    p99:StartBaitHighlight()
    p99:DiveBubbles(v163)
    p99.Cinematic.Sub.ThrowCamera:Shake(v163 * 0.35 + 0.1)
end

function t1.DiveBubbles(p102, p103) -- line: 1472
    -- upvalues: TweenService (copy), Debris (copy)
    if rawget(p102, "Simple") then
        return
    end

    local ActiveBait = p102.Cinematic.ActiveBait

    if ActiveBait and ActiveBait.Parent then
        local Attachment = Instance.new("Attachment")

        Attachment.Name = "DiveBubbles"
        Attachment.Parent = ActiveBait

        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(215, 240, 255))
        ParticleEmitter.LightEmission = 0.25
        ParticleEmitter.Lifetime = NumberRange.new(0.55, 0.95)
        ParticleEmitter.Speed = NumberRange.new(0.5, 2)
        ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
        ParticleEmitter.Acceleration = Vector3.new(0, 9, 0)
        ParticleEmitter.Drag = 1.5
        ParticleEmitter.Rotation = NumberRange.new(0, 360)
        ParticleEmitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.12),
            NumberSequenceKeypoint.new(0.6, 0.26),
            NumberSequenceKeypoint.new(1, 0)
        })
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.25),
            NumberSequenceKeypoint.new(1, 1)
        })
        ParticleEmitter.Rate = (p103 * 0.4 + 0.6) * 55
        ParticleEmitter.Enabled = false
        ParticleEmitter.Parent = Attachment
        Debris:AddItem(Attachment, 1.96)
        task.delay(0.06, function() -- line: 1506
            -- upvalues: p103 (copy), ParticleEmitter (copy), TweenService (copy)
            if ParticleEmitter.Parent then
                ParticleEmitter.Enabled = true
                ParticleEmitter:Emit((math.floor((p103 + 1) * 10)))
                TweenService:Create(ParticleEmitter, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Rate = 0
                }):Play()
            end
        end)
    end
end

function t1.OnCatchWindow(p104, p105, p106) -- line: 1516
    -- upvalues: TweenService (copy)
    if p105 then
        return
    end

    if p104.SplashedIn and not p104.SplashedOut then
        p104.SplashedOut = true

        local ReelSound = p104.ReelSound

        if ReelSound then
            TweenService:Create(ReelSound, TweenInfo.new(0.35), {
                PlaybackSpeed = ReelSound.PlaybackSpeed * 1.3
            }):Play()
        end

        local t18 = {}

        p104.TearOutToken = t18
        task.delay(p106 or 0, function() -- line: 1532
            -- upvalues: p104 (copy), t18 (copy)
            if p104.TearOutToken == t18 then
                p104.TearOutToken = nil
                p104:TearOut()
            end
        end)
    end
end

local function makeDrip(p107, p108) -- line: 1541
    -- upvalues: Debris (copy)
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Name = "DripEmitter"
    ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(235, 250, 255))
    ParticleEmitter.LightEmission = 0.3
    ParticleEmitter.Lifetime = NumberRange.new(0.3, 0.5)
    ParticleEmitter.Speed = NumberRange.new(1, 2)
    ParticleEmitter.SpreadAngle = Vector2.new(12, 12)
    ParticleEmitter.EmissionDirection = Enum.NormalId.Bottom
    ParticleEmitter.Acceleration = Vector3.new(0, -70, 0)
    ParticleEmitter.Rate = p108
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.25),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.Parent = p107
    task.delay(0.9, function() -- line: 1558
        -- upvalues: ParticleEmitter (copy), Debris (copy)
        if ParticleEmitter.Parent then
            ParticleEmitter.Enabled = false
            Debris:AddItem(ParticleEmitter, 0.6)
        end
    end)
end

local function burstHost(p109, p110, p111) -- line: 1566
    -- upvalues: Debris (copy)
    local Part = Instance.new("Part")

    Part.Name = p109
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = p110
    Part.Parent = workspace

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part
    Debris:AddItem(Part, p111)

    return Part, Attachment
end

local function flashEmitter(p112, p113, p114) -- line: 1584
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxassetid://6967022163"
    ParticleEmitter.Color = ColorSequence.new(p113)
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Lifetime = NumberRange.new(0.28)
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.Rate = 0
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.25, p114),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.6, 0.2),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Parent = p112

    return ParticleEmitter
end

function t1.DestroyBurst(p115, p116, p117) -- line: 1612
    -- upvalues: t6 (copy), burstHost (copy), flashEmitter (copy)
    local v171 = math.clamp(p117 or 1, 1, 6)

    for v172, v173 in pairs({
            CastImpact = 0.55,
            Magical_Pop = 0.7
        }) do
        p115.Modules.Sound.Play({
            Name = v172,
            PlaybackSpeed = v173
        })
    end

    p115.Cinematic.Sub.ThrowCamera:Shake(0.8999999999999999)
    p115.Cinematic.Sub.ThrowCamera:ZoomPunch(0.32)

    if rawget(p115, "Simple") then
        return
    end

    local ArcVelocity = p115.Cinematic.ArcVelocity
    local v174 = if not (ArcVelocity and ArcVelocity.Magnitude > 1) then Vector3.new(0, 0, -1) else ArcVelocity.Unit
    local _, v175 = burstHost("DestroyHost", CFrame.lookAt(p116, p116 + v174), 1.6)

    flashEmitter(v175, t6.DESTROY_FLASH, v171 * 4):Emit(1)
    task.delay(0.05, function() -- line: 1629
        -- upvalues: v171 (copy), v175 (copy), t6 (copy), flashEmitter (copy)
        if v175.Parent then
            flashEmitter(v175, t6.DESTROY_HOT, v171 * 2.8):Emit(1)
        end
    end)

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxassetid://10176632695"
    ParticleEmitter.Color = ColorSequence.new(t6.DESTROY_FLASH)
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.Lifetime = NumberRange.new(0.4)
    ParticleEmitter.Rate = 0
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, v171 * 1),
        NumberSequenceKeypoint.new(1, v171 * 9)
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.25),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Parent = v175
    ParticleEmitter:Emit(1)

    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Texture = "rbxassetid://10439119562"
    ParticleEmitter2.Color = ColorSequence.new(Color3.new(1, 1, 1), t6.DESTROY_HOT)
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.Orientation = Enum.ParticleOrientation.VelocityParallel
    ParticleEmitter2.Rotation = NumberRange.new(90)
    ParticleEmitter2.EmissionDirection = Enum.NormalId.Front
    ParticleEmitter2.SpreadAngle = Vector2.new(38, 38)
    ParticleEmitter2.Lifetime = NumberRange.new(0.3, 0.5)
    ParticleEmitter2.Speed = NumberRange.new(v171 * 45, v171 * 90)
    ParticleEmitter2.Drag = 4
    ParticleEmitter2.Acceleration = Vector3.new(0, -40, 0)
    ParticleEmitter2.Rate = 0
    ParticleEmitter2.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, v171 * 0.9),
        NumberSequenceKeypoint.new(1, v171 * 0.2)
    })
    ParticleEmitter2.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.05),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter2.Parent = v175
    ParticleEmitter2:Emit((math.min(math.round(v171 ^ 0.7 * 10), 30)))

    local ParticleEmitter3 = Instance.new("ParticleEmitter")

    ParticleEmitter3.Texture = "rbxasset://textures/particles/smoke_main.dds"
    ParticleEmitter3.Color = ColorSequence.new(t6.DESTROY_DUST)
    ParticleEmitter3.LightEmission = 0
    ParticleEmitter3.LightInfluence = 1
    ParticleEmitter3.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter3.Lifetime = NumberRange.new(0.8, 1.2)
    ParticleEmitter3.Speed = NumberRange.new(v171 * 3, v171 * 8)
    ParticleEmitter3.Drag = 2
    ParticleEmitter3.Rate = 0
    ParticleEmitter3.Rotation = NumberRange.new(0, 360)
    ParticleEmitter3.RotSpeed = NumberRange.new(-40, 40)
    ParticleEmitter3.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, v171 * 2),
        NumberSequenceKeypoint.new(1, v171 * 5)
    })
    ParticleEmitter3.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.55),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter3.Parent = v175
    ParticleEmitter3:Emit(5)
end

function t1.HaulColor(p118) -- line: 1707
    -- upvalues: v4 (copy)
    local n4 = -1
    local v178

    for _, v179 in ipairs(p118.Cinematic.Sub.FishSchool.Fish or {}) do
        if v179.caught and n4 < (v179.markerScore or 0) then
            v178 = v179
            n4 = v179.markerScore or 0
        end
    end

    if not v178 then
        return v4
    end

    local v180 = if v178.mutation then p118.Config.MutationConfig.Get(v178.mutation) else nil

    if v180 and v180.SurfaceColor then
        return v180.SurfaceColor
    end

    local v181 = p118.Content.Item.Fish:Get(v178.name, true)

    return p118:RarityVFXColor(v181 and v181.Rarity or "Common")
end

function t1.Breach(p119, p120, p121, p122, p123) -- line: 1728
    -- upvalues: v4 (copy), t6 (copy), flashEmitter (copy)
    if rawget(p119, "Simple") then
        local _, v182 = t6.host("BreachHost", CFrame.new(p120), 0.3, 1.4)

        t6.ring(v182, p121 * 0.8, p121 * 4, p121 * 6, 0.8, 0.7)
    else
        local v183, v184 = t6.host("BreachHost", CFrame.new(p120), p121 * 0.35, t6.BREACH_LIFE)

        t6.sheets(v184, {
            Acceleration = Vector3.new(0, -110, 0),
            Drag = 0.4,
            EmissionDirection = Enum.NormalId.Top,
            Lifetime = NumberRange.new(0.45, 0.7),
            Speed = NumberRange.new(p121 * 26, p121 * 40),
            SpreadAngle = Vector2.new(9, 9),
            Size = t6.seq({
                {
                    0,
                    p121 * 0.6
                },
                {
                    0.3,
                    p121 * 1.9
                },
                {
                    1,
                    p121 * 1
                }
            })
        }):Emit((math.min(math.round(p121 * 9), 22)))
        t6.sheets(v183, {
            ShapePartial = 0.6,
            Shape = Enum.ParticleEmitterShape.Disc,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
            ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
            EmissionDirection = Enum.NormalId.Top,
            Lifetime = NumberRange.new(0.45, 0.65),
            Speed = NumberRange.new(p121 * 10, p121 * 15),
            SpreadAngle = Vector2.new(26, 26),
            Size = t6.seq({
                {
                    0,
                    p121 * 0.4
                },
                {
                    0.3,
                    p121 * 1.1
                },
                {
                    1,
                    p121 * 0.6
                }
            })
        }):Emit((math.min(math.round(p121 * 4 + 6), 16)))

        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Texture = "rbxassetid://16865903588"
        ParticleEmitter.Color = ColorSequence.new(v4)
        ParticleEmitter.LightEmission = 0.5
        ParticleEmitter.LightInfluence = 0
        ParticleEmitter.EmissionDirection = Enum.NormalId.Top
        ParticleEmitter.SpreadAngle = Vector2.new(55, 55)
        ParticleEmitter.Lifetime = NumberRange.new(0.4, 0.7)
        ParticleEmitter.Speed = NumberRange.new(p121 * 16, p121 * 30)
        ParticleEmitter.Acceleration = Vector3.new(0, -95, 0)
        ParticleEmitter.Rate = 0
        ParticleEmitter.Rotation = NumberRange.new(0, 360)
        ParticleEmitter.RotSpeed = NumberRange.new(-200, 200)
        ParticleEmitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, p121 * 0.5),
            NumberSequenceKeypoint.new(1, p121 * 0.15)
        })
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1),
            NumberSequenceKeypoint.new(0.7, 0.3),
            NumberSequenceKeypoint.new(1, 1)
        })
        ParticleEmitter.Parent = v184
        ParticleEmitter:Emit((math.floor(p121 * 30)))

        local ParticleEmitter2 = Instance.new("ParticleEmitter")

        ParticleEmitter2.Texture = "rbxassetid://10439119562"
        ParticleEmitter2.Color = p123 or ColorSequence.new(v4, p122)
        ParticleEmitter2.LightEmission = 1
        ParticleEmitter2.LightInfluence = 0
        ParticleEmitter2.Orientation = Enum.ParticleOrientation.VelocityParallel
        ParticleEmitter2.Rotation = NumberRange.new(90)
        ParticleEmitter2.EmissionDirection = Enum.NormalId.Top
        ParticleEmitter2.SpreadAngle = Vector2.new(28, 28)
        ParticleEmitter2.Lifetime = NumberRange.new(0.25, 0.4)
        ParticleEmitter2.Speed = NumberRange.new(p121 * 35, p121 * 60)
        ParticleEmitter2.Acceleration = Vector3.new(0, -60, 0)
        ParticleEmitter2.Drag = 3
        ParticleEmitter2.Rate = 0
        ParticleEmitter2.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, p121 * 0.9),
            NumberSequenceKeypoint.new(1, p121 * 0.2)
        })
        ParticleEmitter2.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1),
            NumberSequenceKeypoint.new(1, 1)
        })
        ParticleEmitter2.Parent = v184
        ParticleEmitter2:Emit((math.floor(p121 * 14)))

        local v193 = flashEmitter(v184, p122, p121 * 4.5)

        v193:Emit(1)
        task.delay(0.09, function() -- line: 1811
            -- upvalues: v193 (copy)
            if v193.Parent then
                v193:Emit(1)
            end
        end)
        t6.ring(v184, p121 * 1, p121 * 6, p121 * 9, 0.8, 0.8)
        t6.ring(v184, p121 * 0.8, p121 * 9, p121 * 17, 1.2, 0.55, 0.1)
        t6.foam(v184, p121 * 4.5, 2)
    end
end

function t1.StampRarity(p124) -- line: 1824
    local C11 = p124.Config.PolishConfig.C11

    if not C11.Enabled then
        return nil
    end

    local n5 = (-1e999)
    local rarity

    for _, v194 in ipairs(p124.Cinematic.Sub.FishSchool.Fish or {}) do
        local caught = v194.caught and not (v194.special or v194.boss) and v194.rarity and p124.Config.RarityConfig.GetOrder(v194.rarity)

        if caught and n5 < caught then
            n5 = caught
            rarity = v194.rarity
        end
    end

    return if rarity and C11.Rarities[rarity] then rarity else nil
end

function t1.RarityStamp(p125, p126, p127) -- line: 1841
    -- upvalues: TweenService (copy), Debris (copy), v2 (copy)
    local C11 = p125.Config.PolishConfig.C11
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "RarityStamp"
    Attachment.WorldPosition = p126 + Vector3.new(0, C11.Above, 0)
    Attachment.Parent = workspace.Terrain
    Debris:AddItem(Attachment, C11.SlamTime + C11.BounceTime + C11.Hold + C11.FadeTime + 0.1)

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Size = UDim2.fromScale(C11.Width, C11.Height)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    BillboardGui.Adornee = Attachment
    BillboardGui.Parent = Attachment

    local TextLabel = Instance.new("TextLabel")

    TextLabel.BackgroundTransparency = 1
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.fromScale(0.5, 0.5)
    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.FontFace = v2
    TextLabel.TextScaled = true
    TextLabel.Text = string.format(C11.Format, string.upper(p127))
    TextLabel.Rotation = C11.TiltFrom
    TextLabel.Parent = BillboardGui

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = C11.StrokeColor
    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Thickness = C11.Stroke
    UIStroke.Parent = TextLabel
    p125.Utils.Text.Visuals.PaintRarity(TextLabel, p127)

    local UIScale = Instance.new("UIScale")

    UIScale.Scale = C11.SlamFrom
    UIScale.Parent = TextLabel

    local v195 = TweenInfo.new(C11.SlamTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

    TweenService:Create(UIScale, v195, {
        Scale = 1
    }):Play()
    TweenService:Create(TextLabel, v195, {
        Rotation = C11.Tilt
    }):Play()
    task.delay(C11.SlamTime, function() -- line: 1880
        -- upvalues: C11 (copy), BillboardGui (copy), UIScale (copy), TweenService (copy)
        if BillboardGui.Parent then
            TweenService:Create(UIScale, TweenInfo.new(C11.BounceTime / 2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, true), {
                Scale = C11.Bounce
            }):Play()
        end
    end)
    task.delay(C11.SlamTime + C11.BounceTime + C11.Hold, function() -- line: 1886
        -- upvalues: C11 (copy), BillboardGui (copy), TextLabel (copy), UIStroke (copy), TweenService (copy)
        if BillboardGui.Parent then
            local v197 = TweenInfo.new(C11.FadeTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

            TweenService:Create(BillboardGui, v197, {
                StudsOffsetWorldSpace = Vector3.new(0, C11.Rise, 0)
            }):Play()
            TweenService:Create(TextLabel, v197, {
                TextTransparency = 1
            }):Play()
            TweenService:Create(UIStroke, v197, {
                Transparency = 1
            }):Play()
        end
    end)
end

function t1.LineSnap(p128, p129, p130, p131) -- line: 1900
    -- upvalues: burstHost (copy), flashEmitter (copy)
    if rawget(p128, "Simple") then
        return
    end

    local _, v199 = burstHost("SnapHost", if (p130 - p129).Magnitude > 0.001 then CFrame.lookAt(p129, p130) else CFrame.new(p129), 0.8)
    local v200 = p128:HaulColor()
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxassetid://10439119562"
    ParticleEmitter.Color = ColorSequence.new(Color3.new(1, 1, 1), v200)
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityParallel
    ParticleEmitter.EmissionDirection = Enum.NormalId.Front
    ParticleEmitter.SpreadAngle = Vector2.new(10, 10)
    ParticleEmitter.Lifetime = NumberRange.new(0.18, 0.3)
    ParticleEmitter.Speed = NumberRange.new(p131 * 60, p131 * 110)
    ParticleEmitter.Drag = 4
    ParticleEmitter.Rate = 0
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, p131 * 1.2),
        NumberSequenceKeypoint.new(1, p131 * 0.3)
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Parent = v199
    ParticleEmitter:Emit((math.floor(p131 * 10)))
    flashEmitter(v199, v200, p131 * 3.2):Emit(1)
end

function t1.ArrivalBurst(p132, p133, p134) -- line: 1937
    -- upvalues: v4 (copy), burstHost (copy), flashEmitter (copy)
    if rawget(p132, "Simple") then
        return
    end

    local _, v202 = burstHost("ArrivalHost", CFrame.new(p133), 1.2)
    local v203 = p132:HaulColor()
    local v204 = p134 * 0.8
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxassetid://16865903588"
    ParticleEmitter.Color = ColorSequence.new(v4)
    ParticleEmitter.LightEmission = 0.5
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.SpreadAngle = Vector2.new(70, 70)
    ParticleEmitter.Lifetime = NumberRange.new(0.35, 0.6)
    ParticleEmitter.Speed = NumberRange.new(v204 * 6, v204 * 13)
    ParticleEmitter.Acceleration = Vector3.new(0, -80, 0)
    ParticleEmitter.Rate = 0
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.RotSpeed = NumberRange.new(-200, 200)
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, v204 * 0.3),
        NumberSequenceKeypoint.new(1, v204 * 0.1)
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Parent = v202
    ParticleEmitter:Emit((math.floor(v204 * 18)))
    flashEmitter(v202, v203, v204 * 2.6):Emit(1)
end

function t1.TearOut(p135) -- line: 1971
    -- upvalues: t6 (copy), makeDrip (copy)
    p135.Modules.Sound.Play("WaterDrop")
    p135.Modules.Sound.Play("WaterPop")

    local Haptics = rawget(p135.Controllers.Input, "Haptics")

    if Haptics then
        Haptics:Pulse("Breach")
    end

    p135:StopReelLoop()
    p135:StopBaitHighlight()

    local Cinematic = p135.Cinematic
    local v206 = Cinematic:HaulScale()

    Cinematic.Sub.RodFlex:Release()
    Cinematic.Sub.FishSchool:KickCaught(14 * v206)

    local t20 = {}

    p135.WindPending = t20
    task.delay(Cinematic:SnapDelay() + 0.05, function() -- line: 1992
        -- upvalues: p135 (copy), t20 (copy)
        if p135.WindPending == t20 then
            p135.WindPending = nil
            p135:StartWind("WindWoosh")
        end
    end)

    local HangPoint, ActiveLanding = Cinematic.HangPoint, Cinematic.ActiveLanding

    if HangPoint and ActiveLanding then
        local v208 = Vector3.new(HangPoint.X, t6.Sea.SurfaceY() + 0.05, HangPoint.Z)
        local v209 = p135:StampRarity()

        p135:Breach(v208, 1.15 * v206, p135:HaulColor(), if v209 then p135.Utils.Text.Visuals.RaritySequence(v209) else nil)

        if v209 then
            p135:RarityStamp(v208, v209)
        end
    end

    if not rawget(p135, "Simple") then
        local ActiveBait = Cinematic.ActiveBait

        if ActiveBait and ActiveBait.Parent then
            makeDrip(ActiveBait, 14)
        end

        for _, v213 in ipairs(Cinematic.Sub.FishSchool.Fish or {}) do
            local caught = v213.caught and v213.model and v213.model.PrimaryPart

            if caught and v213.model.Parent then
                makeDrip(caught, 10)
            end
        end
    end

    Cinematic.Sub.RareShowcase:Begin()
end

function t1.EnsureUnderwaterEffects(_) -- line: 2028
    -- upvalues: Lighting (copy)
    local UnderwaterColor = Lighting:FindFirstChild("UnderwaterColor")

    if not UnderwaterColor then
        UnderwaterColor = Instance.new("ColorCorrectionEffect")
        UnderwaterColor.Name = "UnderwaterColor"
        UnderwaterColor.Parent = Lighting
    end

    return UnderwaterColor
end

local function waterSheet() -- line: 2046
    local Water = workspace:FindFirstChild("Water")
    local Water2 = Water and Water:FindFirstChild("Water")

    return if Water2 and Water2:IsA("Model") then Water2 else nil
end

local function waterWall() -- line: 2052
    local Water = workspace:FindFirstChild("Water")
    local WaterWall = Water and Water:FindFirstChild("WaterWall")

    return if WaterWall and WaterWall:IsA("Model") then WaterWall else nil
end

function t1.WaterWallFaces(p137, p138) -- line: 2058
    if p137.WaterWallAuthored then
        return p137.WaterWallAuthored
    end

    local t21 = {}

    for _, child in ipairs(p138:GetChildren()) do
        if child:IsA("BasePart") then
            t21[child] = child.Transparency
        end
    end

    p137.WaterWallAuthored = t21

    return p137.WaterWallAuthored
end

function t1.WaterWallLines(p139, p140) -- line: 2071
    if p139.WaterWallLineParts then
        return p139.WaterWallLineParts
    end

    local t22 = {}

    for _, child in ipairs(p140:GetChildren()) do
        for _, descendant in ipairs(child:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Name == "Line" then
                table.insert(t22, descendant)
            end
        end
    end

    p139.WaterWallLineParts = t22

    return p139.WaterWallLineParts
end

function t1.UpdateWaterWallLines(p141, p142) -- line: 2086
    -- upvalues: TweenService (copy)
    local v214 = p141.WaterWallActive == true and not p141.BaitUnder and not p141.Submerged

    if p141.WaterWallLinesShown == v214 and not p142 then
        return
    end

    p141.WaterWallLinesShown = v214

    local Water = workspace:FindFirstChild("Water")
    local WaterWall = Water and Water:FindFirstChild("WaterWall")

    if not (WaterWall and WaterWall:IsA("Model")) then
        return
    end

    local v215 = if v214 then 0 else 1
    local v216 = TweenInfo.new(if v214 then 0.35 else 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    for _, v217 in ipairs(p141:WaterWallLines(WaterWall)) do
        if v217.Parent then
            if p142 then
                v217.Transparency = v215
            else
                TweenService:Create(v217, v216, {
                    Transparency = v215
                }):Play()
            end
        end
    end
end

function t1.SetBaitUnder(p143, p144) -- line: 2115
    if p143.BaitUnder ~= p144 then
        p143.BaitUnder = p144
        p143:UpdateWaterWallLines()
    end
end

function t1.SetWaterWallVisible(p145, p146, p147) -- line: 2123
    -- upvalues: TweenService (copy)
    local Water = workspace:FindFirstChild("Water")
    local WaterWall = Water and Water:FindFirstChild("WaterWall")

    if not (WaterWall and WaterWall:IsA("Model")) then
        return
    end

    local v218 = TweenInfo.new(if p146 then 0.35 else 0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    for v219, v220 in pairs(p145:WaterWallFaces(WaterWall)) do
        if v219.Parent then
            local v221 = if p146 then v220 else 1

            if p147 then
                v219.Transparency = v221
            else
                TweenService:Create(v219, v218, {
                    Transparency = v221
                }):Play()
            end
        end
    end
end

function t1.StartWaterWall(p148) -- line: 2146
    -- upvalues: RunService (copy)
    local Water = workspace:FindFirstChild("Water")
    local WaterWall = Water and Water:FindFirstChild("WaterWall")

    if not (WaterWall and WaterWall:IsA("Model")) then
        WaterWall = nil
    end

    if not WaterWall then
        return
    end

    p148.WaterWallToken = nil
    p148:SetWaterWallVisible(true)
    p148.WaterWallActive = true
    p148.BaitUnder = false
    p148:UpdateWaterWallLines()

    if not p148.WaterWallPivot then
        p148.WaterWallPivot = WaterWall:GetPivot()
    end

    if p148.WaterWallConn then
        return
    end

    local WaterWallPivot = p148.WaterWallPivot

    p148.WaterWallConn = RunService.RenderStepped:Connect(function() -- line: 2166
        -- upvalues: WaterWall (ref), WaterWallPivot (copy)
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            WaterWall:PivotTo(CFrame.new(WaterWallPivot.Position.X, WaterWallPivot.Position.Y, CurrentCamera.CFrame.Position.Z) * WaterWallPivot.Rotation)
        end
    end)
end

function t1.StopWaterWall(p149) -- line: 2175
    p149:SetWaterWallVisible(false)
    p149.WaterWallActive = false
    p149:UpdateWaterWallLines()

    local t23 = {}

    p149.WaterWallToken = t23
    task.delay(0.6, function() -- line: 2182
        -- upvalues: p149 (copy), t23 (copy)
        if p149.WaterWallToken ~= t23 then
            return
        end

        p149.WaterWallToken = nil

        if p149.WaterWallConn then
            p149.WaterWallConn:Disconnect()
            p149.WaterWallConn = nil
        end

        local WaterWallPivot = p149.WaterWallPivot
        local v222

        if WaterWallPivot then
            local Water = workspace:FindFirstChild("Water")
            local WaterWall = Water and Water:FindFirstChild("WaterWall")

            if WaterWall and WaterWall:IsA("Model") then
                v222 = WaterWall
            end
        else
            v222 = WaterWallPivot
        end

        if v222 then
            v222:PivotTo(p149.WaterWallPivot)
        end
    end)
end

function t1.StartWaterFollow(p150) -- line: 2200
    -- upvalues: RunService (copy)
    local Water = workspace:FindFirstChild("Water")
    local Water2 = Water and Water:FindFirstChild("Water")

    if not (Water2 and Water2:IsA("Model")) then
        Water2 = nil
    end

    if Water2 then
        if not p150.WaterPivot then
            p150.WaterPivot = Water2:GetPivot()
        end

        if not p150.WaterConn then
            local WaterPivot = p150.WaterPivot
            local v223
            local RenderStepped = RunService.RenderStepped
            local Water = Water2

            p150.WaterConn = RenderStepped:Connect(function() -- line: 2217
                -- upvalues: WaterPivot (copy), v223 (ref), Water (copy)
                local CurrentCamera = workspace.CurrentCamera

                if not CurrentCamera then
                    return
                end

                local v225 = math.round((CurrentCamera.CFrame.Position.Z - WaterPivot.Position.Z) / 24)

                if v225 == v223 then
                    return
                end

                v223 = v225
                Water:PivotTo(WaterPivot + Vector3.new(0, 0, v225 * 24))
            end)
        end
    end
end

function t1.StopWaterFollow(p151) -- line: 2231
    if p151.WaterConn then
        p151.WaterConn:Disconnect()
        p151.WaterConn = nil
    end

    local WaterPivot = p151.WaterPivot
    local v227

    if WaterPivot then
        local Water = workspace:FindFirstChild("Water")
        local Water2 = Water and Water:FindFirstChild("Water")

        if Water2 and Water2:IsA("Model") then
            v227 = Water2
        end
    else
        v227 = WaterPivot
    end

    if v227 then
        v227:PivotTo(p151.WaterPivot)
    end
end

function t1.Init(p152) -- line: 2243
    p152:SetWaterWallVisible(false, true)
    p152:UpdateWaterWallLines(true)
end

function t1.EnsureUnderwaterCam(p153) -- line: 2252
    local UnderwaterCamRig = rawget(p153, "UnderwaterCamRig")

    if UnderwaterCamRig and UnderwaterCamRig.Parent then
        return UnderwaterCamRig
    end

    local UnderwaterCam = p153.Prefabs:WaitForChild("Assets"):FindFirstChild("UnderwaterCam")

    if UnderwaterCam then
        local clone = UnderwaterCam:Clone()

        clone.Name = "UnderwaterCamRig"

        local t24 = {}
        local t25 = {}

        for _, descendant in ipairs(clone:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local TimeScale_Start = descendant:GetAttribute("TimeScale_Start")

                if typeof(TimeScale_Start) == "number" then
                    descendant.TimeScale = TimeScale_Start
                end

                table.insert(t24, descendant)

                if string.find(string.lower(descendant.Name), "light") then
                    table.insert(t25, {
                        descendant,
                        descendant.Rate
                    })
                end
            elseif descendant:IsA("Beam") then
                table.insert(t24, descendant)
            end
        end

        clone.Parent = workspace.CurrentCamera
        p153.UnderwaterCamRig = clone
        p153.UnderwaterCamToggles = t24
        p153.UnderwaterSunlight = t25

        return clone
    end

    warn("underwater_cam_prefab_missing: Prefabs.UnderwaterCam")

    return nil
end

function t1.WindLines(p154) -- line: 2291
    -- upvalues: Players (copy)
    local WindLinesModule = rawget(p154, "WindLinesModule")

    if WindLinesModule ~= nil then
        return WindLinesModule or nil
    end

    local PlayerScripts = Players.LocalPlayer:FindFirstChild("PlayerScripts")
    local WindController = PlayerScripts and PlayerScripts:FindFirstChild("WindController")
    local WindLines = WindController and WindController:FindFirstChild("WindLines")
    local result

    if WindLines then
        local _require = require
        local ok

        ok, result = pcall(_require, WindLines)

        if not ok or type(result) ~= "table" or not result.SetEnabled then
            result = false
        end
    else
        result = false
    end

    p154.WindLinesModule = result

    return result or nil
end

function t1.SetUnderwaterCam(p155, p156) -- line: 2312
    -- upvalues: RunService (copy)
    if rawget(p155, "UnderwaterCamActive") == p156 then
        return
    end

    p155.UnderwaterCamActive = p156

    local v228 = p155:WindLines()

    if v228 then
        v228:SetEnabled(not p156)
    end

    local t27 = {}

    p155.UnderwaterCamToken = t27

    if p156 then
        if not rawget(p155, "Simple") then
            local v229 = p155:EnsureUnderwaterCam()

            if v229 then
                local CurrentCamera = workspace.CurrentCamera

                if CurrentCamera then
                    v229:PivotTo(CurrentCamera.CFrame)
                end

                p155.UnderwaterCamConn = RunService.RenderStepped:Connect(function() -- line: 2352
                    -- upvalues: v229 (copy)
                    local CurrentCamera = workspace.CurrentCamera

                    if CurrentCamera and v229.Parent then
                        v229:PivotTo(CurrentCamera.CFrame)
                    end
                end)

                local EmitModule = p155.Vendors.EmitModule

                if not EmitModule.setup then
                    EmitModule.init()
                end

                local v230 = v229:FindFirstChild("Underwater Particles")

                if v230 then
                    EmitModule.emit(v230)
                end

                task.delay(0.2, function() -- line: 2368
                    -- upvalues: p155 (copy), t27 (copy)
                    if p155.UnderwaterCamToken ~= t27 then
                        return
                    end

                    for _, v231 in ipairs(rawget(p155, "UnderwaterCamToggles") or {}) do
                        v231.Enabled = true
                    end
                end)
            end
        end
    else
        if p155.UnderwaterCamConn then
            p155.UnderwaterCamConn:Disconnect()
            p155.UnderwaterCamConn = nil
        end

        for _, v232 in ipairs(rawget(p155, "UnderwaterCamToggles") or {}) do
            v232.Enabled = false

            if v232:IsA("ParticleEmitter") then
                v232:Clear()
            end
        end
    end
end

function t1.SetUnderwaterHaze(p157, p158) -- line: 2378
    p157.Cinematic.Sub.DepthLook:SetHaze(p158)
end

function t1.SetSubmerged(p159, p160) -- line: 2382
    if p159.Submerged == p160 then
        return
    end

    p159.Submerged = p160
    p159.SubmergedAt = os.clock()
    p159:UpdateWaterWallLines()
    p159:SetUnderwaterCam(p160)

    local DepthLook = p159.Cinematic.Sub.DepthLook

    if p160 then
        DepthLook:Enter()
    else
        DepthLook:Exit()
    end

    local MutationEvent = rawget(p159.Controllers.Map, "MutationEvent")

    if MutationEvent then
        MutationEvent.SkyUnderwater = p160
        MutationEvent:RefreshSky()
    end

    local ActiveBait = p159.Cinematic.ActiveBait

    if ActiveBait and ActiveBait.Parent then
        local MoteEmitter = ActiveBait:FindFirstChild("MoteEmitter")

        if p160 and not MoteEmitter and not rawget(p159, "Simple") then
            MoteEmitter = Instance.new("ParticleEmitter")
            MoteEmitter.Name = "MoteEmitter"
            MoteEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
            MoteEmitter.Color = ColorSequence.new(Color3.fromRGB(200, 230, 255))
            MoteEmitter.LightEmission = 0.15
            MoteEmitter.Lifetime = NumberRange.new(1.2, 2)
            MoteEmitter.Speed = NumberRange.new(0.4, 1.2)
            MoteEmitter.SpreadAngle = Vector2.new(180, 180)
            MoteEmitter.Rate = 8
            MoteEmitter.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.12),
                NumberSequenceKeypoint.new(1, 0)
            })
            MoteEmitter.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.4),
                NumberSequenceKeypoint.new(1, 1)
            })
            MoteEmitter.Parent = ActiveBait
        end

        if MoteEmitter then
            MoteEmitter.Enabled = p160
        end
    end
end

local v233 = Color3.fromRGB(30, 30, 40)

function t1.ShowCatchText(p161, p162, p163, p164) -- line: 2437
    -- upvalues: StrokeSize (copy), TweenService (copy), Debris (copy), v2 (copy), v233 (copy)
    if not p163 then
        return
    end

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "CatchPopup"
    BillboardGui.Size = UDim2.fromOffset(240, 54)
    BillboardGui.StudsOffset = Vector3.new(0, 2, 0)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = 250
    BillboardGui.Adornee = p163
    BillboardGui.Parent = p163

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v2
    TextLabel.RichText = true
    TextLabel.Text = p161.Modules.Items.ItemDataToText.GetRichTextPrefix({
        Name = p162,
        Data = {
            Mutation = p164
        }
    }) .. "+1 " .. p162
    TextLabel.TextScaled = true

    local function v234() -- line: 2460
        -- upvalues: p161 (copy), p162 (copy)
        return p161.Content.Item.Fish:Get(p162, true)
    end

    local ok, result = pcall(v234)
    local v235 = if ok and result and result.Rarity then result.Rarity else "Common"

    if v235 == "Mythic" then
        v235 = "Mythical"
    end

    TextLabel.TextColor3 = p161.Content.Colors:RarityToColor3(v235)
    TextLabel.TextStrokeTransparency = 1

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = v233
    StrokeSize.Apply(UIStroke, 2.5)
    UIStroke.Transparency = 0.15
    UIStroke.LineJoinMode = Enum.LineJoinMode.Round
    UIStroke.Parent = TextLabel
    TextLabel.Parent = BillboardGui

    local UIScale = Instance.new("UIScale")

    UIScale.Scale = 0.6
    UIScale.Parent = TextLabel
    TweenService:Create(UIScale, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play()
    TweenService:Create(BillboardGui, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        StudsOffset = Vector3.new(0, 5.5, 0)
    }):Play()

    local v236 = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

    TweenService:Create(TextLabel, v236, {
        TextTransparency = 1
    }):Play()
    TweenService:Create(UIStroke, v236, {
        Transparency = 1
    }):Play()
    Debris:AddItem(BillboardGui, 1.1)
end

function t1.CatchScalePulse(_, p166) -- line: 2498
    -- upvalues: TweenService (copy)
    local Scale = p166:GetScale()
    local NumberValue = Instance.new("NumberValue")

    NumberValue.Value = Scale

    local connection = NumberValue.Changed:Connect(function(p167) -- line: 2503
        -- upvalues: p166 (copy)
        if p166.Parent then
            p166:ScaleTo(p167)
        end
    end)

    local function finish() -- line: 2509
        -- upvalues: p166 (copy), Scale (copy), NumberValue (copy), connection (copy)
        connection:Disconnect()

        if p166.Parent then
            p166:ScaleTo(Scale)
        end

        NumberValue:Destroy()
    end

    local tween = TweenService:Create(NumberValue, TweenInfo.new(0.09, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Value = Scale * 1.18
    })

    tween.Completed:Connect(function() -- line: 2522
        -- upvalues: Scale (copy), NumberValue (copy), finish (copy), TweenService (copy)
        local tween = TweenService:Create(NumberValue, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Value = Scale
        })

        tween.Completed:Connect(finish)
        tween:Play()
    end)
    tween:Play()
end

function t1.CatchPop(p168, p169) -- line: 2534
    -- upvalues: t8 (copy), t9 (copy)
    local PrimaryPart = p169.model.PrimaryPart

    if not PrimaryPart then
        return
    end

    local v237 = p168.Content.Item.Fish:Get(p169.name, true)
    local Rarity = v237 and v237.Rarity or "Common"
    local v238 = if p169.special then p169.findRarity or "Common" else Rarity
    local v239 = if p169.mutation then p168.Config.MutationConfig.Get(p169.mutation) else nil
    local v240 = if v239 then v239.SurfaceColor else p168:RarityVFXColor(v238)

    if p169.special then
        Rarity = p169.findRarity
    end

    if Rarity then
        p168:PlayRaritySting(Rarity)
        p168:RarityFlash(Rarity)
    end

    p168.Cinematic.Sub.RareShowcase:Prime()

    local v241 = (t8[v238] or 0) + (if v239 then 0.35 else 0)
    local v242 = t9[v238] == true or v239 ~= nil and (v239.SellMultiplier or 0) >= 5
    local v243 = p168:IsNewSpecies(p169.name)

    p168:HookBurst(PrimaryPart, v240, v241, v242, p168.Cinematic:CaughtFishCount())
    task.delay(0.07, function() -- line: 2570
        -- upvalues: p168 (copy), p169 (copy), PrimaryPart (copy), v241 (copy), v243 (copy), v240 (copy)
        if PrimaryPart.Parent then
            p168:HookFlash(p169.model, v240, v241)

            if v243 then
                p168:DiscoveryBurst(PrimaryPart, v241)
            end
        end
    end)
end

function t1.HookBurst(p170, p171, p172, p173, p174, p175) -- line: 2581
    -- upvalues: Debris (copy), hookEmitter (copy), keys (copy)
    if rawget(p170, "Simple") then
        return
    end

    local v244 = math.clamp(p171.Size.Magnitude, 1.5, 11) * (p173 * 0.22 + 1) * (if p174 then 1.15 else 1)
    local elapsed = os.clock()
    local v245 = elapsed - (rawget(p170, "HookBurstAt") or 0) < 0.15
    local v246 = if v245 then 0.35 else 1

    p170.HookBurstAt = elapsed

    local v248 = math.clamp((p175 or 1) - 1, 0, 10)
    local v249 = v246 * (v248 * 0.05 + 1)
    local BaitAttachment = p171:FindFirstChild("BaitAttachment")
    local v250 = if not (BaitAttachment and BaitAttachment:IsA("Attachment")) then p171.Position else BaitAttachment.WorldPosition
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "HookBurst"
    Attachment.Parent = p171
    Attachment.WorldCFrame = CFrame.new(v250)
    Debris:AddItem(Attachment, 1.5)

    local v252 = math.clamp((1 - p173 / 0.6) * 0.3, 0, 0.3)
    local v253 = Color3.new(1, 1, 1)
    local v254 = v253:Lerp(p172, 0.45)
    local v255 = v253:Lerp(p172, 0.35)

    hookEmitter(Attachment, v254, {
        Texture = "rbxassetid://10176632695",
        ZOffset = -0.4,
        Lifetime = NumberRange.new(0.1),
        Size = keys({
            {
                0,
                v244 * 0.75
            },
            {
                0.45,
                v244 * 0.6000000000000001
            },
            {
                1,
                v244 * 0.05
            }
        }),
        Transparency = keys({
            { 0, 0.85 },
            {
                0.6,
                v252 * 0.4 + 0.45
            },
            { 1, 0.6 }
        })
    }):Emit(1)

    if not v245 then
        local v256 = v244 * 0.5
        local Part = Instance.new("Part")

        Part.Name = "HookGulp"
        Part.Shape = Enum.PartType.Ball
        Part.Size = Vector3.new(1, 1, 1) * (v256 * 2)
        Part.Transparency = 1
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Massless = true
        Part.CFrame = CFrame.new(v250)

        local WeldConstraint = Instance.new("WeldConstraint")

        WeldConstraint.Part0 = p171
        WeldConstraint.Part1 = Part
        WeldConstraint.Parent = Part
        Part.Parent = workspace
        Debris:AddItem(Part, 0.2)
        hookEmitter(Part, v254, {
            Texture = "rbxassetid://10439119562",
            Shape = Enum.ParticleEmitterShape.Sphere,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
            ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
            SpreadAngle = Vector2.zero,
            Lifetime = NumberRange.new(0.085, 0.1),
            Speed = NumberRange.new(v256 / 0.1),
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Rotation = NumberRange.new(90),
            Squash = NumberSequence.new(1.4),
            Size = keys({
                {
                    0,
                    v244 * 0.04
                },
                {
                    0.4,
                    v244 * 0.13
                },
                {
                    1,
                    v244 * 0.02
                }
            }),
            Transparency = keys({
                { 0, 0.85 },
                { 0.4, 0.45 },
                { 1, 0.75 }
            })
        }):Emit((math.round((p173 * 4 + 4) * v249)))
    end

    task.delay(0.07, function() -- line: 2657
        -- upvalues: p171 (copy), p172 (copy), p173 (copy), p174 (copy), v244 (copy), v245 (copy), v248 (copy), v249 (copy), Attachment (copy), v252 (copy), v253 (copy), v255 (copy), Debris (copy), hookEmitter (copy), keys (copy)
        if Attachment.Parent then
            local v259 = v244 * 0.5 * (v248 * 0.025 + 1)

            hookEmitter(Attachment, v253, {
                Texture = "rbxassetid://122774206578249",
                ZOffset = 1,
                Color = ColorSequence.new(v253, v253:Lerp(p172, 0.6)),
                Lifetime = NumberRange.new(0.2, 0.26),
                Rotation = NumberRange.new(0, 90),
                RotSpeed = NumberRange.new(-40, 40),
                Size = keys({
                    { 0, 0 },
                    { 0.12, v259 },
                    {
                        0.45,
                        v259 * 0.5
                    },
                    { 1, 0 }
                }),
                Transparency = keys({
                    { 0, 0 },
                    { 0.6, 0.15 },
                    { 1, 1 }
                })
            }):Emit(2)
            hookEmitter(Attachment, v253:Lerp(p172, 0.3), {
                Texture = "rbxassetid://15878619597",
                ZOffset = 0.8,
                Lifetime = NumberRange.new(0.14),
                Size = keys({
                    {
                        0,
                        v259 * 0.5
                    },
                    {
                        0.3,
                        v259 * 0.7
                    },
                    {
                        1,
                        v259 * 0.4
                    }
                }),
                Transparency = keys({
                    { 0, 0.2 },
                    { 1, 1 }
                })
            }):Emit(1)

            local v260 = hookEmitter(Attachment, p172, {
                Texture = "rbxassetid://10176632695",
                ZOffset = -0.5,
                Lifetime = NumberRange.new(0.32, 0.38),
                Size = keys({
                    {
                        0,
                        v244 * 0.12
                    },
                    {
                        0.35,
                        v244 * 0.41250000000000003
                    },
                    {
                        1,
                        v244 * 0.55
                    }
                }),
                Transparency = keys({
                    {
                        0,
                        v252 + 0.05
                    },
                    { 0.5, 0.5 },
                    { 1, 1 }
                })
            })

            v260:Emit(1)

            for i = 1, (if p173 >= 0.3 then 1 else 0) + (if p174 then 1 else 0) do
                task.delay(i * 0.09, function() -- line: 2693
                    -- upvalues: v260 (copy)
                    if v260.Parent then
                        v260:Emit(1)
                    end
                end)
            end

            local v262 = math.min(v244 * 0.06, 0.5)

            hookEmitter(Attachment, v255, {
                Texture = "rbxassetid://77024587778878",
                LockedToPart = false,
                Drag = 2.5,
                Lifetime = NumberRange.new(0.6, 1),
                Speed = NumberRange.new(v244 * 0.4, v244 * 1.3),
                Acceleration = Vector3.new(0, v244 * 0.8 + 3, 0),
                Size = keys({
                    {
                        0,
                        v262 * 0.5,
                        v262 * 0.15
                    },
                    {
                        0.5,
                        v262,
                        v262 * 0.35
                    },
                    { 1, 0 }
                }),
                Transparency = keys({
                    { 0, 0.15 },
                    { 0.75, 0.45 },
                    { 1, 1 }
                })
            }):Emit((math.round((p173 * 8 + 5) * v249)))

            if p173 >= 0.6 and p171.Parent then
                local Attachment2 = Instance.new("Attachment")

                Attachment2.Name = "HookJaw"
                Attachment2.Parent = p171

                local WorldPosition = Attachment.WorldPosition
                local v266 = WorldPosition - p171.Position
                local v267 = if v266.Magnitude > 0.1 then v266.Unit else p171.CFrame.LookVector

                Attachment2.WorldCFrame = CFrame.lookAt(WorldPosition, WorldPosition + v267)
                Debris:AddItem(Attachment2, 0.4)
                hookEmitter(Attachment2, p172, {
                    Texture = "rbxassetid://10439119562",
                    LockedToPart = false,
                    Drag = 7,
                    EmissionDirection = Enum.NormalId.Front,
                    SpreadAngle = Vector2.new(40, 40),
                    Lifetime = NumberRange.new(0.16, 0.26),
                    Speed = NumberRange.new(v244 * 3, v244 * 6),
                    Orientation = Enum.ParticleOrientation.VelocityParallel,
                    Rotation = NumberRange.new(90),
                    Squash = NumberSequence.new(1.4),
                    Size = keys({
                        {
                            0,
                            v244 * 0.13
                        },
                        { 1, 0 }
                    })
                }):Emit((math.round((p173 * 5 + 2) * v249)))
            end

            if p173 >= 0.5 and not v245 then
                hookEmitter(Attachment, p172, {
                    Texture = "rbxassetid://122774206578249",
                    Drag = 1.5,
                    Lifetime = NumberRange.new(0.5, 0.8),
                    Speed = NumberRange.new(v244 * 0.4, v244),
                    Acceleration = Vector3.new(0, v244 * 0.3, 0),
                    Rotation = NumberRange.new(0, 360),
                    RotSpeed = NumberRange.new(-90, 90),
                    Size = keys({
                        {
                            0,
                            v244 * 0.05
                        },
                        {
                            0.6,
                            v244 * 0.065
                        },
                        { 1, 0 }
                    })
                }):Emit((math.max(1, (math.round(p173 * 2.5 * v249)))))
            end

            if p173 >= 0.9 and not v245 then
                local v276 = hookEmitter(p171, v253:Lerp(p172, 0.25), {
                    Name = "HookShimmer",
                    Texture = "rbxassetid://122774206578249",
                    ZOffset = 0.6,
                    Shape = Enum.ParticleEmitterShape.Sphere,
                    ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
                    Lifetime = NumberRange.new(0.5, 0.9),
                    Speed = NumberRange.new(0, v244 * 0.15),
                    Acceleration = Vector3.new(0, v244 * 0.25, 0),
                    Rotation = NumberRange.new(0, 360),
                    RotSpeed = NumberRange.new(-120, 120),
                    Size = keys({
                        { 0, 0 },
                        {
                            0.25,
                            v244 * 0.09,
                            v244 * 0.03
                        },
                        { 1, 0 }
                    }),
                    Transparency = keys({
                        { 0, 0.1 },
                        { 0.7, 0.3 },
                        { 1, 1 }
                    })
                })

                v276:Emit((math.round(((p173 - 0.9) * 8 + 6) * v249)))
                Debris:AddItem(v276, 1)
            end

            if p173 >= 1.2 and not v245 then
                local Attachment = Instance.new("Attachment")

                Attachment.Name = "HookGlow"
                Attachment.Parent = p171
                Debris:AddItem(Attachment, 0.7)
                hookEmitter(Attachment, p172, {
                    Texture = "rbxassetid://15878619597",
                    ZOffset = -1.5,
                    Lifetime = NumberRange.new(0.55),
                    Size = keys({
                        {
                            0,
                            v244 * 0.47250000000000003
                        },
                        {
                            0.3,
                            v244 * 0.9450000000000001
                        },
                        {
                            1,
                            v244 * 1.05
                        }
                    }),
                    Transparency = keys({
                        { 0, 1 },
                        { 0.2, 0.62 },
                        { 1, 1 }
                    })
                }):Emit(1)
            end

            if not p174 then
                return
            end

            hookEmitter(Attachment, v255, {
                Texture = "rbxassetid://77024587778878",
                LockedToPart = false,
                Drag = 1.2,
                Acceleration = Vector3.new(0, 6, 0),
                EmissionDirection = Enum.NormalId.Top,
                SpreadAngle = Vector2.new(12, 12),
                Lifetime = NumberRange.new(0.8, 1.2),
                Speed = NumberRange.new(v244 * 0.6, v244),
                Size = keys({
                    {
                        0,
                        v262 * 0.6,
                        v262 * 0.2
                    },
                    {
                        0.5,
                        v262,
                        v262 * 0.3
                    },
                    { 1, 0 }
                }),
                Transparency = keys({
                    { 0, 0.1 },
                    { 0.75, 0.4 },
                    { 1, 1 }
                })
            }):Emit((math.round((p173 * 5 + 10) * v249)))
        end
    end)
end

function t1.HookFlash(_, p177, p178, p179) -- line: 2806
    -- upvalues: TweenService (copy), Debris (copy)
    local v281 = math.clamp(p179 * 0.3 + 0.5, 0.5, 1.1)
    local Highlight = Instance.new("Highlight")

    Highlight.Name = "HookFlash"
    Highlight.FillColor = p178
    Highlight.OutlineColor = Color3.new(1, 1, 1):Lerp(p178, 0.5)
    Highlight.FillTransparency = math.clamp(1 - v281 * 0.7, 0, 1)
    Highlight.OutlineTransparency = 0
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.Adornee = p177
    Highlight.Parent = p177

    local v283 = math.clamp(v281, 0.8, 1.2) * 0.3

    TweenService:Create(Highlight, TweenInfo.new(v283, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FillTransparency = 1,
        OutlineTransparency = 1
    }):Play()
    Debris:AddItem(Highlight, v283 + 0.05)
end

local v284 = Color3.new(1, 1, 1)
local v285 = Color3.fromRGB(20, 22, 34)

local function productRamp(p180) -- line: 2857
    -- upvalues: v284 (copy)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, v284:Lerp(p180, 0.35)),
        ColorSequenceKeypoint.new(0.45, p180),
        ColorSequenceKeypoint.new(1, p180:Lerp(Color3.new(), 0.35))
    })
end

local function productHost(p181, p182) -- line: 2865
    local Part = Instance.new("Part")

    Part.Name = p181
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Position = p182
    Part.Parent = workspace

    return Part
end

local function productEmitter(p183, p184) -- line: 2881
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.05),
        NumberSequenceKeypoint.new(1, 1)
    })

    for v286, v287 in pairs(p184) do
        if v286 == "Color" and typeof(v287) == "Color3" then
            ParticleEmitter.Color = ColorSequence.new(v287)
        else
            ParticleEmitter[v286] = v287
        end
    end

    if p184.Rotation and not p184.RotSpeed then
        ParticleEmitter.RotSpeed = NumberRange.new(0)
    end

    ParticleEmitter.Parent = p183

    return ParticleEmitter
end

function t1.ProductPulse(p185, p186, p187, p188) -- line: 2911
    -- upvalues: TweenService (copy)
    local Vignette = p185:GetVignette()

    if not Vignette then
        return
    end

    local t31 = {}

    p185.FlashToken = t31

    if p188 then
        p185.ProductHold = {
            Color = p186,
            Transparency = p188
        }
    end

    Vignette.ImageColor3 = p186
    Vignette.Visible = true
    TweenService:Create(Vignette, TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageTransparency = p187 or 0.55
    }):Play()
    task.delay(0.06, function() -- line: 2926
        -- upvalues: p185 (copy), p188 (copy), Vignette (copy), t31 (copy), TweenService (copy)
        if p185.FlashToken == t31 then
            TweenService:Create(Vignette, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageTransparency = p188 or 1
            }):Play()
            task.delay(0.6000000000000001, function() -- line: 2933
                -- upvalues: p185 (copy), Vignette (copy), t31 (copy)
                if p185.FlashToken == t31 then
                    p185.FlashToken = nil
                    p185:RestoreVignetteHold(Vignette)
                end
            end)
        end
    end)
end

function t1.RestoreVignetteHold(p189, p190) -- line: 2945
    p190 = p190 or p189:GetVignette()

    if p190 then
        local ProductHold = rawget(p189, "ProductHold")

        if ProductHold then
            p190.ImageColor3 = ProductHold.Color
            p190.ImageTransparency = ProductHold.Transparency
            p190.Visible = true
        else
            p190.ImageTransparency = 1
            p190.Visible = false
        end
    end
end

function t1.ClearProductFX(p191) -- line: 2962
    p191.ProductHold = nil
    p191.FrostHighlights = 0

    if rawget(p191, "FlashToken") == nil then
        p191:RestoreVignetteHold()
    end
end

function t1.ProductBanner(p192, p193, p194, p195) -- line: 2973
    -- upvalues: StrokeSize (copy), TweenService (copy), Debris (copy), v2 (copy), v285 (copy)
    local Part = p195

    if not (p195 and p195.Parent) then
        local v289 = p192.Cinematic.HangPoint or Vector3.new(0, 0, 0)

        Part = Instance.new("Part")
        Part.Name = "ProductBannerHost"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.Position = v289
        Part.Parent = workspace
        Debris:AddItem(Part, 1.55)
    end

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "ProductBanner"
    BillboardGui.Size = UDim2.fromOffset(360, 84)
    BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = 400
    BillboardGui.Adornee = Part
    BillboardGui.Parent = Part

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v2
    TextLabel.Text = p193
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = p194
    TextLabel.TextStrokeTransparency = 1

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = v285
    StrokeSize.Apply(UIStroke, 3)
    UIStroke.Transparency = 0.1
    UIStroke.LineJoinMode = Enum.LineJoinMode.Round
    UIStroke.Parent = TextLabel
    TextLabel.Parent = BillboardGui

    local UIScale = Instance.new("UIScale")

    UIScale.Scale = 0.35
    UIScale.Parent = TextLabel
    TweenService:Create(UIScale, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play()
    TweenService:Create(BillboardGui, TweenInfo.new(1.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        StudsOffset = Vector3.new(0, 6.5, 0)
    }):Play()
    task.delay(0.7425000000000002, function() -- line: 3012
        -- upvalues: TextLabel (copy), UIStroke (copy), TweenService (copy)
        if TextLabel.Parent then
            local v290 = TweenInfo.new(0.6075, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

            TweenService:Create(TextLabel, v290, {
                TextTransparency = 1
            }):Play()
            TweenService:Create(UIStroke, v290, {
                Transparency = 1
            }):Play()
        end
    end)
    Debris:AddItem(BillboardGui, 1.4500000000000002)
end

function t1.ProductWave(p196, p197, p198, p199) -- line: 3028
    -- upvalues: Debris (copy), v284 (copy), productRamp (copy), productEmitter (copy)
    p199 = p199 or {}

    local v292 = p196.Cinematic.RenderPoint or p196.Cinematic.HangPoint

    if not v292 then
        return
    end

    local Part = Instance.new("Part")

    Part.Name = "ProductWaveHost"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Position = v292
    Part.Parent = workspace
    Debris:AddItem(Part, 2.2)

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local v293 = productRamp(p197)

    productEmitter(Attachment, {
        Texture = "rbxassetid://10176632695",
        ZOffset = -0.5,
        Color = v293,
        Lifetime = NumberRange.new(p199.ringTime or 0.7),
        Speed = NumberRange.new(0.25),
        SpreadAngle = Vector2.new(0, 0),
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Size = NumberSequence.new(1.5, p198),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.6, 0.5),
            NumberSequenceKeypoint.new(1, 1)
        })
    }):Emit(1)

    local v294 = productEmitter(Attachment, {
        Texture = "rbxassetid://6967022163",
        ZOffset = 0.5,
        Color = v293,
        Lifetime = NumberRange.new(0.36, 0.46),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.25, p199.starSize or 9),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.6, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Rotation = NumberRange.new(0, 360)
    })

    v294:Emit(1)

    if p199.frost then
        productEmitter(Attachment, {
            Texture = "rbxassetid://122774206578249",
            Drag = 3,
            Acceleration = Vector3.new(0, -1.5, 0),
            Color = ColorSequence.new(p197, v284),
            Lifetime = NumberRange.new(0.8, 1.4),
            Speed = NumberRange.new(6, 14),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.2),
                NumberSequenceKeypoint.new(0.3, 0.7),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-90, 90)
        }):Emit(p199.debris or 40)
    else
        productEmitter(Attachment, {
            Texture = "rbxassetid://8068783649",
            Drag = 2.5,
            Acceleration = Vector3.new(0, -6, 0),
            Color = ColorSequence.new(p197, v284),
            Lifetime = NumberRange.new(0.6, 1.1),
            Speed = NumberRange.new(10, 22),
            Size = NumberSequence.new(0.7, 0),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-320, 320)
        }):Emit(p199.debris or 28)
    end

    productEmitter(Attachment, {
        Texture = "rbxassetid://10439119562",
        Drag = 3,
        Color = v293,
        Lifetime = NumberRange.new(0.4, 0.7),
        Speed = NumberRange.new(16, 30),
        Size = NumberSequence.new(1.2, 0),
        Orientation = Enum.ParticleOrientation.VelocityParallel
    }):Emit(p199.streaks or 14)
    task.delay(0.09, function() -- line: 3113
        -- upvalues: v294 (copy)
        if v294.Parent then
            v294:Emit(1)
        end
    end)
end

function t1.FrostFish(p200, p201, p202) -- line: 3124
    -- upvalues: TweenService (copy), Debris (copy), v284 (copy), productEmitter (copy)
    local model = p201.model
    local v295 = model and model.Parent and model.PrimaryPart

    if not v295 then
        return
    end

    local v296 = rawget(p200, "FrostHighlights") or 0

    if v296 < 16 and not model:FindFirstChild("FrostRim") then
        p200.FrostHighlights = v296 + 1

        local Highlight = Instance.new("Highlight")

        Highlight.Name = "FrostRim"
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
        Highlight.FillColor = p202
        Highlight.OutlineColor = p202
        Highlight.FillTransparency = 0.55
        Highlight.OutlineTransparency = 0
        Highlight.Adornee = model
        Highlight.Parent = model
        TweenService:Create(Highlight, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FillTransparency = 0.9,
            OutlineTransparency = 0.35
        }):Play()
    end

    local Attachment = Instance.new("Attachment")

    Attachment.Name = "FrostPuff"
    Attachment.Parent = v295
    productEmitter(Attachment, {
        Texture = "rbxassetid://122774206578249",
        Drag = 2,
        Acceleration = Vector3.new(0, -1.2, 0),
        ZOffset = 0.4,
        Color = ColorSequence.new(v284, p202),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(2, 5),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.3, 0.55),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Rotation = NumberRange.new(0, 360)
    }):Emit(7)
    Debris:AddItem(Attachment, 1.2)

    local v297 = productEmitter(v295, {
        Name = "FrostGlints",
        Texture = "rbxassetid://122774206578249",
        Acceleration = Vector3.new(0, -1.5, 0),
        ZOffset = 0.4,
        Color = ColorSequence.new(p202, v284),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Lifetime = NumberRange.new(0.6, 1),
        Speed = NumberRange.new(0.4, 1.2),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.3, 0.42),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.35),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Rotation = NumberRange.new(0, 360)
    })

    v297.Rate = 1.4
    v297.Enabled = true
end

function t1.PullTrail(_, p204, p205, p206) -- line: 3193
    -- upvalues: Debris (copy)
    local v298 = p204 and p204.PrimaryPart

    if v298 and p204.Parent then
        local v300 = math.max(v298.Size.Y * 0.35, 0.15)
        local Attachment = Instance.new("Attachment")

        Attachment.Position = Vector3.new(0, v300, 0)
        Attachment.Parent = v298

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Position = Vector3.new(0, -v300, 0)
        Attachment2.Parent = v298

        local Trail = Instance.new("Trail")

        Trail.Attachment0 = Attachment
        Trail.Attachment1 = Attachment2
        Trail.Lifetime = 0.3
        Trail.MinLength = 0.05
        Trail.FaceCamera = true
        Trail.LightEmission = 1
        Trail.LightInfluence = 0
        Trail.Color = ColorSequence.new(p205)
        Trail.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.3),
            NumberSequenceKeypoint.new(1, 1)
        })
        Trail.WidthScale = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(1, 0)
        })
        Trail.Parent = v298
        p206 = p206 or 0.5
        task.delay(p206, function() -- line: 3224
            -- upvalues: Trail (copy)
            if Trail.Parent then
                Trail.Enabled = false
            end
        end)

        local v303 = p206 + 0.3 + 0.1

        Debris:AddItem(Trail, v303)
        Debris:AddItem(Attachment, v303)
        Debris:AddItem(Attachment2, v303)
    end
end

function t1.ArrivalPuff(_, p208, p209) -- line: 3236
    -- upvalues: Debris (copy), productEmitter (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Parent = p208
    productEmitter(Attachment, {
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        LightEmission = 0.5,
        Acceleration = Vector3.new(0, 10, 0),
        Color = ColorSequence.new(p209, Color3.fromRGB(225, 245, 255)),
        Lifetime = NumberRange.new(0.4, 0.7),
        Speed = NumberRange.new(3, 7),
        Size = NumberSequence.new(0.45, 0),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-120, 120)
    }):Emit(12)
    productEmitter(Attachment, {
        Texture = "rbxassetid://10176632695",
        ZOffset = -0.5,
        Color = p209,
        Lifetime = NumberRange.new(0.4),
        Size = NumberSequence.new(0.5, 6),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        })
    }):Emit(1)
    Debris:AddItem(Attachment, 1)
end

function t1.ScaleIn(_, p211, p212, p213) -- line: 3266
    -- upvalues: TweenService (copy)
    if p211.Parent then
        local NumberValue = Instance.new("NumberValue")

        NumberValue.Value = p212 * 0.2
        p211:ScaleTo(NumberValue.Value)

        local connection = NumberValue.Changed:Connect(function(p214) -- line: 3273
            -- upvalues: p211 (copy)
            if p211.Parent then
                p211:ScaleTo(p214)
            end
        end)
        local tween = TweenService:Create(NumberValue, TweenInfo.new(p213 or 0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Value = p212
        })

        tween.Completed:Connect(function() -- line: 3279
            -- upvalues: p211 (copy), p212 (copy), NumberValue (copy), connection (copy)
            connection:Disconnect()

            if p211.Parent then
                p211:ScaleTo(p212)
            end

            NumberValue:Destroy()
        end)
        tween:Play()
    end
end

return t1
