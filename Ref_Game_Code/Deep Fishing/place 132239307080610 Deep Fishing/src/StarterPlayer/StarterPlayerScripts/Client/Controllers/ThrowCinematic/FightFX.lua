-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local FXSprites = require(ReplicatedStorage.Shared.Modules.VFX.FXSprites)
local SFXFolder = require(ReplicatedStorage.Shared.Utils.Common.SFXFolder)

require(ReplicatedStorage.Shared.Modules.Math.RandomRange)

local Sequence = require(ReplicatedStorage.Shared.Modules.VFX.Procedural).Sequence
local t1 = {}
local v1 = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(140, 235, 255))
local v2 = ColorSequence.new(Color3.fromRGB(190, 205, 215), Color3.fromRGB(120, 140, 155))
local v3 = Color3.fromRGB(200, 245, 255)
local v4 = Color3.fromRGB(178, 210, 214)
local v5 = Color3.fromRGB(215, 242, 255)
local v6 = Color3.fromRGB(165, 190, 200)
local v7 = Color3.fromRGB(255, 255, 255)
local v8 = Color3.fromRGB(200, 222, 232)

local function emitter(p1, p2) -- line: 75
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(0, 0)

    for v9, v10 in pairs(p2) do
        ParticleEmitter[v9] = v10
    end

    ParticleEmitter.Parent = p1

    return ParticleEmitter
end

local function bezier(p3, p4, p5, p6, p7) -- line: 90
    local v11 = 1 - p7

    return p3 * (v11 * v11 * v11) + p4 * (v11 * 3 * v11 * p7) + p5 * (v11 * 3 * p7 * p7) + p6 * (p7 * p7 * p7)
end

function t1.Init(p8) -- line: 95
    p8.FightNow = false
    p8.FightMade = 0
    p8.FightPull = 0
    p8.FightRig = false
end

function t1.Wake(p9) -- line: 102
    -- upvalues: RunService (copy)
    if not rawget(p9, "StepConnection") then
        p9.StepConnection = RunService.Heartbeat:Connect(function() -- line: 106
            -- upvalues: p9 (copy)
            p9:Step()
        end)
    end
end

function t1.Notice(p10, p11) -- line: 111
    -- upvalues: Debris (copy), FXSprites (copy), Sequence (copy), v7 (copy), emitter (copy)
    local v12, v13 = p10:FishParts(p11)

    if not v12 then
        return
    end

    local v14 = math.clamp(v12.Size.Magnitude, 1.5, 11)
    local v15 = p10.Sub.Effects:RarityVFXColor(if p11.boss then "Exotic" else p11.rarity or "Secret")
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "NoticeEye"
    Attachment.Position = v13.Position * 0.78 + Vector3.new(0, v12.Size.Y * 0.18, 0)
    Attachment.Parent = v12

    local v18 = emitter(Attachment, {
        LightEmission = 1,
        LockedToPart = true,
        ZOffset = 1,
        Texture = FXSprites.Spark,
        Color = ColorSequence.new(v7, v15),
        Lifetime = NumberRange.new(0.45),
        Rotation = NumberRange.new(0, 90),
        Size = Sequence({
            { 0, 0 },
            {
                0.18,
                v14 * 0.42
            },
            {
                0.45,
                v14 * 0.147
            },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0 },
            { 0.6, 0.3 },
            { 1, 1 }
        })
    })

    v18:Emit(1)
    task.delay(0.07, function() -- line: 134
        -- upvalues: v18 (copy)
        if v18.Parent then
            v18.Rotation = NumberRange.new(45)
            v18:Emit(1)
        end
    end)

    local v19 = emitter(v12, {
        LightEmission = 0.5,
        LockedToPart = true,
        ZOffset = -1,
        Texture = FXSprites.Ripple,
        Color = ColorSequence.new(v15),
        Lifetime = NumberRange.new(1.3),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            {
                0,
                v14 * 0.4
            },
            {
                0.5,
                v14 * 1.9500000000000002
            },
            {
                1,
                v14 * 2.6
            }
        }),
        Transparency = Sequence({
            { 0, 0.35 },
            { 0.5, 0.6 },
            { 1, 1 }
        })
    })

    v19:Emit(1)
    Debris:AddItem(Attachment, 0.6)
    Debris:AddItem(v19, 1.5)
end

function t1.StepNotice(p12) -- line: 156
    local v20 = p12.Sub and p12.Sub.FishSchool
    local v21 = v20 and rawget(v20, "Fish")
    local Simple = if v21 then rawget(p12.Cinematic, "Simple") else nil

    if v21 and not Simple then
        for _, v22 in ipairs(v21) do
            if v22.rareNoticed and not v22.noticeShown then
                if v22.caught or v22.escaped or v22.fighting then
                    v22.noticeShown = true
                elseif p12:FishParts(v22) then
                    v22.noticeShown = true
                    p12:Notice(v22)
                end
            end
        end
    end
end

function t1.FishParts(_, p14) -- line: 175
    local v23 = p14 and p14.model
    local v24 = v23 and v23.PrimaryPart

    if v24 then
        local BaitAttachment = v24:FindFirstChild("BaitAttachment")

        if BaitAttachment and BaitAttachment:IsA("Attachment") then
            return v24, BaitAttachment
        end
    end

    return nil
end

function t1.Begin(p15, p16) -- line: 185
    -- upvalues: FXSprites (copy), Sequence (copy), v3 (copy), v4 (copy), v5 (copy), emitter (copy)
    if not rawget(p15.Cinematic, "Simple") then
        local v25, v26 = p15:FishParts(p16.fish)

        if v25 then
            if p15.FightRig then
                p15:Dispose(p15.FightRig)
            end

            local v27 = math.clamp(v25.Size.Magnitude, 1.5, 11)
            local Folder = Instance.new("Folder")

            Folder.Name = "FightFX"
            Folder.Parent = workspace

            local Attachment = Instance.new("Attachment")

            Attachment.Name = "FightMouth"
            Attachment.Position = v26.Position
            Attachment.Parent = v25

            local Attachment2 = Instance.new("Attachment")

            Attachment2.Name = "FightTail"
            Attachment2.Position = -v26.Position
            Attachment2.Parent = v25

            local t2 = {
                Ending = false,
                EndAt = 0,
                Folder = Folder,
                Beads = {},
                Hitbox = v25,
                Span = v27,
                Mouth = Attachment,
                Tail = Attachment2,
                Ring = emitter(Attachment, {
                    LightEmission = 0.6,
                    LockedToPart = true,
                    Texture = FXSprites.Ripple,
                    Color = ColorSequence.new(v3),
                    Lifetime = NumberRange.new(0.22),
                    Rotation = NumberRange.new(0, 360),
                    Transparency = Sequence({
                        { 0, 0.25 },
                        { 1, 1 }
                    })
                }),
                Bubbles = emitter(Attachment, {
                    LightEmission = 0.3,
                    Acceleration = Vector3.new(0, 7, 0),
                    Drag = 2,
                    Texture = FXSprites.SoftBall,
                    Color = ColorSequence.new(v5),
                    Lifetime = NumberRange.new(0.5, 0.9),
                    Speed = NumberRange.new(2, 5),
                    SpreadAngle = Vector2.new(180, 180),
                    Size = Sequence({
                        {
                            0,
                            v27 * 0.07
                        },
                        { 1, 0 }
                    }),
                    Transparency = Sequence({
                        { 0, 0.2 },
                        { 1, 1 }
                    })
                }),
                Bite = emitter(Attachment, {
                    LockedToPart = true,
                    ZOffset = 0.5,
                    Texture = FXSprites.Spark,
                    Color = ColorSequence.new(Color3.fromRGB(255, 255, 255)),
                    Lifetime = NumberRange.new(0.14, 0.2),
                    Rotation = NumberRange.new(0, 90),
                    Size = Sequence({
                        { 0, 0 },
                        {
                            0.3,
                            v27 * 0.22
                        },
                        { 1, 0 }
                    }),
                    Transparency = Sequence({
                        { 0, 0.1 },
                        { 1, 0.7 }
                    })
                }),
                Silt = emitter(Attachment2, {
                    LightEmission = 0,
                    LightInfluence = 1,
                    Drag = 3,
                    Texture = FXSprites.Smoke,
                    Color = ColorSequence.new(v4),
                    Lifetime = NumberRange.new(0.6, 1),
                    Speed = NumberRange.new(4, 9),
                    SpreadAngle = Vector2.new(30, 30),
                    Rotation = NumberRange.new(0, 360),
                    RotSpeed = NumberRange.new(-60, 60),
                    Size = Sequence({
                        {
                            0,
                            v27 * 0.25
                        },
                        {
                            1,
                            v27 * 0.7
                        }
                    }),
                    Transparency = Sequence({
                        { 0, 0.55 },
                        { 1, 1 }
                    })
                }),
                Churn = emitter(Attachment2, {
                    LightEmission = 0.3,
                    Acceleration = Vector3.new(0, 8, 0),
                    Drag = 2.5,
                    Texture = FXSprites.SoftBall,
                    Color = ColorSequence.new(v5),
                    Lifetime = NumberRange.new(0.5, 0.9),
                    Speed = NumberRange.new(6, 12),
                    SpreadAngle = Vector2.new(35, 35),
                    Size = Sequence({
                        {
                            0,
                            v27 * 0.06
                        },
                        { 1, 0 }
                    }),
                    Transparency = Sequence({
                        { 0, 0.25 },
                        { 1, 1 }
                    })
                }),
                Flicks = emitter(Attachment2, {
                    LightEmission = 0.4,
                    Drag = 6,
                    Texture = FXSprites.SoftBall,
                    Color = ColorSequence.new(v5),
                    Orientation = Enum.ParticleOrientation.VelocityParallel,
                    Squash = Sequence({
                        { 0, 2.2 },
                        { 1, 1.4 }
                    }),
                    Lifetime = NumberRange.new(0.2, 0.3),
                    Speed = NumberRange.new(14, 20),
                    SpreadAngle = Vector2.new(20, 20),
                    Size = Sequence({
                        {
                            0,
                            v27 * 0.09
                        },
                        { 1, 0 }
                    }),
                    Transparency = Sequence({
                        { 0, 0.35 },
                        { 1, 1 }
                    })
                })
            }

            p15.FightRig = t2
            p15:AimChurn(t2)

            for i = 1, 5 do
                local Part = Instance.new("Part")

                Part.Name = "Bead"
                Part.Anchored = true
                Part.CanCollide = false
                Part.CanQuery = false
                Part.CanTouch = false
                Part.CastShadow = false
                Part.Transparency = 1
                Part.Size = Vector3.new(0.2, 0.2, 0.2)
                Part.CFrame = CFrame.new(0, -1000, 0)
                Part.Parent = Folder

                local Attachment = Instance.new("Attachment")

                Attachment.Parent = Part

                local Attachment2 = Instance.new("Attachment")

                Attachment2.Parent = Part

                local Trail = Instance.new("Trail")

                Trail.Attachment0 = Attachment
                Trail.Attachment1 = Attachment2
                Trail.FaceCamera = true
                Trail.LightEmission = 1
                Trail.LightInfluence = 0
                Trail.MinLength = 0.05
                Trail.Transparency = Sequence({
                    { 0, 0.2 },
                    { 1, 1 }
                })
                Trail.WidthScale = Sequence({
                    { 0, 1 },
                    { 1, 0 }
                })
                Trail.Enabled = false
                Trail.Parent = Part

                local v28 = emitter(Part, {
                    LockedToPart = true,
                    Enabled = false,
                    Texture = FXSprites.SoftBall,
                    Lifetime = NumberRange.new(0.07),
                    Transparency = Sequence({
                        { 0, 0.15 },
                        { 1, 1 }
                    })
                })

                t2.Beads[i] = {
                    Busy = false,
                    Host = Part,
                    A0 = Attachment,
                    A1 = Attachment2,
                    Trail = Trail,
                    Head = v28
                }
            end
        end
    end
end

function t1.LinePoint(p17, p18, p19) -- line: 335
    local FightRig = p17.FightRig

    if not FightRig then
        return nil
    end

    local UnderLine = rawget(p17.Cinematic, "UnderLine")
    local v29, v30, v31, v32

    if UnderLine and UnderLine.Attachment0 and UnderLine.Attachment1 then
        local Attachment0, Attachment1 = UnderLine.Attachment0, UnderLine.Attachment1

        v30 = Attachment0.WorldPosition
        v29 = Attachment1.WorldPosition
        v31 = v30 + Attachment0.WorldAxis * UnderLine.CurveSize0
        v32 = v29 - Attachment1.WorldAxis * UnderLine.CurveSize1
    else
        v32 = FightRig.Mouth.WorldPosition
        v29 = v32
        v30 = v32 + Vector3.new(0, 26, 0)
        v31 = v30
    end

    local v34 = math.clamp(1 - 26 / math.max((v29 - v30).Magnitude, 0.001), 0, 1)
    local v35 = if p19 then 1 - (1 - v34) * p18 else v34 + (1 - v34) * p18
    local v36 = 1 - v35
    local v37 = v30 * (v36 * v36 * v36) + v31 * (v36 * 3 * v36 * v35) + v32 * (v36 * 3 * v35 * v35) + v29 * (v35 * v35 * v35)
    local v39 = math.clamp(v35 + (if p19 then -0.01 else 0.01), 0, 1)
    local v40 = 1 - v39

    return v37, v30 * (v40 * v40 * v40) + v31 * (v40 * 3 * v40 * v39) + v32 * (v40 * 3 * v39 * v39) + v29 * (v39 * v39 * v39) - v37
end

function t1.LaunchBead(p20, p21, p22) -- line: 360
    -- upvalues: Sequence (copy), v1 (copy), v2 (copy)
    local FightRig = p20.FightRig

    if FightRig then
        for _, v41 in ipairs(FightRig.Beads) do
            if not v41.Busy then
                v41.Busy = true
                v41.Born = os.clock()
                v41.Slack = p22 == true
                v41.Progress = p21

                local v42 = p21 * 0.25 + 0.22

                v41.A0.Position = Vector3.new(v42 / 2, 0, 0)
                v41.A1.Position = Vector3.new(-v42 / 2, 0, 0)

                local Trail = v41.Trail

                if p22 then
                    Trail.Color = v2
                else
                    Trail.Color = v1
                end

                local Trail2 = v41.Trail

                if p22 then
                    Trail2.Lifetime = 0.16
                else
                    Trail2.Lifetime = p21 * 0.03 + 0.045
                end

                local Head = v41.Head

                if p22 then
                    Head.Color = v2
                else
                    Head.Color = v1
                end

                v41.Head.LightEmission = p22 and 0.3 or 1
                v41.Head.Size = Sequence({
                    {
                        0,
                        v42 * 2.2
                    },
                    {
                        1,
                        v42 * 0.6
                    }
                })
                v41.Head.Rate = 60

                local v45 = p20:LinePoint(0, v41.Slack)

                if v45 then
                    v41.Host.CFrame = CFrame.new(v45)
                end

                v41.Trail:Clear()
                v41.Trail.Enabled = true
                v41.Head.Enabled = true

                return
            end
        end
    end
end

function t1.Jolt(p23, p24) -- line: 392
    -- upvalues: Sequence (copy)
    local FightRig = p23.FightRig

    if not FightRig then
        return
    end

    local Span = FightRig.Span
    local v46 = 0.3 * Span * (p24 * 0.5 + 1)

    FightRig.Ring.Size = Sequence({
        {
            0,
            0.15 * Span
        },
        {
            0.4,
            v46 * 0.8
        },
        { 1, v46 }
    })
    FightRig.Ring:Emit(1)
    FightRig.Bubbles:Emit(math.round(p24 * 4) + 3)

    if p24 >= 0.8 then
        FightRig.Bite:Emit(2)
    end
end

function t1.StepBeads(p25) -- line: 407
    local FightRig = p25.FightRig

    if not FightRig then
        return
    end

    local elapsed = os.clock()
    local v48 = false

    for _, v49 in ipairs(FightRig.Beads) do
        if v49.Busy then
            local v50 = if v49.Slack then 0.42 else 0.16
            local v52 = math.clamp((elapsed - v49.Born) / v50, 0, 1)
            local v53, v54 = p25:LinePoint(if v49.Slack then 1 - (1 - v52) * (1 - v52) else v52 ^ 1.6, v49.Slack)

            if v53 then
                local Host = v49.Host

                if v54 and v54.Magnitude > 1E-04 then
                    Host.CFrame = CFrame.lookAt(v53, v53 + v54)
                else
                    Host.CFrame = CFrame.new(v53)
                end
            end

            if v52 >= 1 then
                v49.Busy = false
                v49.Trail.Enabled = false
                v49.Head.Enabled = false

                if not v49.Slack and not FightRig.Ending then
                    p25:Jolt(v49.Progress)
                end
            end

            v48 = true
        end
    end

    if FightRig.Ending and (not v48 or elapsed - FightRig.EndAt > 1) then
        p25:Dispose(FightRig)
    end
end

function t1.AimChurn(_, p27) -- line: 444
    local TailPosition = p27.Tail.Position
    local v55 = if TailPosition.Magnitude > 0.001 then TailPosition.Unit else Vector3.new(0, 0, 1)
    local v56 = v55:Cross((Vector3.new(0, 1, 0)))
    local v57 = if v56.Magnitude > 0.001 then v56.Unit else Vector3.new(1, 0, 0)

    p27.ChurnSide = -(p27.ChurnSide or 1)

    local Unit = (v57 * p27.ChurnSide + v55 * 0.35).Unit
    local v58 = Unit:Cross((Vector3.new(0, 1, 0)))
    local v59 = if v58.Magnitude > 0.01 then v58.Unit else Vector3.new(1, 0, 0)

    p27.Tail.CFrame = CFrame.fromMatrix(p27.Tail.Position, v59, Unit)
end

function t1.Churn(p28, p29) -- line: 457
    local FightRig = p28.FightRig

    if not FightRig then
        return
    end

    local v61 = 1 - math.clamp(p29.progress or 0, 0, 1) * 0.6

    FightRig.Silt:Emit((math.max(math.round(v61 * 3), 1)))
    FightRig.Churn:Emit((math.max(math.round(v61 * 6), 2)))
    FightRig.Flicks:Emit((math.max(math.round(v61 * 3), 1)))
    p28:AimChurn(FightRig)
end

function t1.Escape(p30, _) -- line: 469
    -- upvalues: Debris (copy), FXSprites (copy), Sequence (copy), v5 (copy), v6 (copy), v8 (copy), emitter (copy)
    local FightRig = p30.FightRig

    if not FightRig then
        return
    end

    local Span = FightRig.Span
    local WorldPosition = FightRig.Mouth.WorldPosition
    local Part = Instance.new("Part")

    Part.Name = "Escape"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(WorldPosition)
    Part.Parent = workspace

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part
    emitter(Attachment, {
        LightEmission = 0,
        LightInfluence = 1,
        Drag = 2.5,
        Texture = FXSprites.Smoke,
        Color = ColorSequence.new(v6),
        Lifetime = NumberRange.new(0.8, 1.3),
        Speed = NumberRange.new(3, 8),
        SpreadAngle = Vector2.new(180, 180),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-50, 50),
        Size = Sequence({
            {
                0,
                0.25 * Span
            },
            {
                1,
                0.8 * Span
            }
        }),
        Transparency = Sequence({
            { 0, 0.6 },
            { 1, 1 }
        })
    }):Emit(6)
    emitter(Attachment, {
        LightEmission = 0.25,
        Acceleration = Vector3.new(0, 9, 0),
        Drag = 2,
        Texture = FXSprites.SoftBall,
        Color = ColorSequence.new(v8),
        Lifetime = NumberRange.new(0.6, 1.1),
        Speed = NumberRange.new(4, 10),
        SpreadAngle = Vector2.new(180, 180),
        Size = Sequence({
            {
                0,
                0.08 * Span
            },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.3 },
            { 1, 1 }
        })
    }):Emit(18)
    Debris:AddItem(Part, 1.6)

    local Tail = FightRig.Tail

    if Tail.Parent then
        local v68 = emitter(Tail, {
            LightEmission = 0.2,
            Rate = 40,
            Texture = FXSprites.SoftBall,
            Color = ColorSequence.new(Color3.fromRGB(210, 235, 245)),
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Squash = Sequence({
                { 0, 1.4 },
                { 1, 0.4 }
            }),
            Lifetime = NumberRange.new(0.5, 0.9),
            Speed = NumberRange.new(1, 3),
            SpreadAngle = Vector2.new(40, 40),
            Size = Sequence({
                {
                    0,
                    0.08 * Span
                },
                {
                    1,
                    0.22 * Span
                }
            }),
            Transparency = Sequence({
                { 0, 0.5 },
                { 1, 1 }
            })
        })
        local v69 = emitter(Tail, {
            LightEmission = 0.3,
            Acceleration = Vector3.new(0, 8, 0),
            Rate = 20,
            Texture = FXSprites.SoftBall,
            Color = ColorSequence.new(v5),
            Lifetime = NumberRange.new(0.5, 0.9),
            Speed = NumberRange.new(1, 3),
            SpreadAngle = Vector2.new(60, 60),
            Size = Sequence({
                {
                    0,
                    0.06 * Span
                },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0.3 },
                { 1, 1 }
            })
        })

        task.delay(1.1, function() -- line: 545
            -- upvalues: v68 (copy), v69 (copy)
            v68.Enabled = false
            v69.Enabled = false
        end)
    end

    p30:LaunchBead(0, true)
    p30.Cinematic:BaitTug((Vector3.new(0, 18, 0)))
end

function t1.Voices(p32, p33, p34) -- line: 555
    -- upvalues: SoundService (copy), SFXFolder (copy)
    p32.SoundPool = p32.SoundPool or {}

    local v70 = p32.SoundPool[p33]

    if v70 and #v70 > 0 and v70[1].Parent then
        return v70
    end

    local t3 = {}
    local v71 = SoundService:FindFirstChild(p33, true)

    if v71 and v71:IsA("Sound") then
        for _ = 1, p34 do
            local clone = v71:Clone()

            clone.Parent = SFXFolder()
            table.insert(t3, clone)
        end
    end

    p32.SoundPool[p33] = t3

    return t3
end

function t1.PlayVoice(p35, p36, p37, p38, p39, p40) -- line: 574
    local v72 = p35:Voices(p36, p37)

    if #v72 == 0 then
        return
    end

    p35.SoundTurn = p35.SoundTurn or {}

    local v73 = (p35.SoundTurn[p36] or 0) % #v72 + 1

    p35.SoundTurn[p36] = v73

    local v74 = v72[v73]

    v74.Volume = p38
    v74.PlaybackSpeed = p39
    v74.PlaybackRegionsEnabled = p40 ~= nil

    if p40 then
        v74.PlaybackRegion = NumberRange.new(0, p40)
    end

    v74.TimePosition = 0
    v74:Play()
end

function t1.End(p41, p42) -- line: 593
    local FightRig = p41.FightRig

    if not FightRig or FightRig.Ending then
        return
    else
        local fish = p42.fish
        local C03 = p41.Config.PolishConfig.C03

        if not fish or not fish.escaped or fish.caught then
            if C03.Enabled and (p42.progress or 0) >= 1 then
                p41:PlayVoice("FightSnap", 1, C03.SnapVolume, C03.SnapPitch)
            end
        else
            p41:Escape(p42)
        end
    end

    FightRig.Ending = true
    FightRig.EndAt = os.clock()
end

function t1.Dispose(p43, p44) -- line: 609
    if p43.FightRig == p44 then
        p43.FightRig = false
    end

    p44.Folder:Destroy()
    task.delay(2.1, function() -- line: 615
        -- upvalues: p44 (copy)
        p44.Mouth:Destroy()
        p44.Tail:Destroy()
    end)
end

function t1.Step(p45) -- line: 621
    local v76 = p45.Sub and p45.Sub.CatchMinigame
    local v77 = if v76 then rawget(v76, "Fight") else nil
    local FightNow = p45.FightNow

    if (v77 or false) ~= FightNow then
        if FightNow then
            p45:End(FightNow)
        end

        p45.FightNow = v77 or false

        if v77 then
            p45.FightMade = v77.made or 0
            p45.FightPull = v77.nextPull or 0
            p45:Begin(v77)
        end
    end

    local FightRig = p45.FightRig

    if v77 and FightRig and not FightRig.Ending then
        local C03 = p45.Config.PolishConfig.C03

        if (v77.made or 0) > p45.FightMade then
            p45.FightMade = v77.made

            local v79 = math.clamp(v77.progress or 0, 0, 1)

            p45:LaunchBead(v79)

            if C03.Enabled then
                local v80 = C03.RatchetPitchLow + (C03.RatchetPitchHigh - C03.RatchetPitchLow) * v79

                p45:PlayVoice("FightRatchet", C03.RatchetVoices, C03.RatchetVolume, v80, C03.RatchetSlice)
            end
        end

        local v81 = v77.nextPull or 0

        if v81 ~= p45.FightPull then
            p45.FightPull = v81
            p45:Churn(v77)

            if C03.Enabled then
                p45:PlayVoice("FightCreak", C03.CreakVoices, C03.CreakVolume, C03.CreakPitch)
            end
        end
    end

    p45:StepBeads()

    if rawget(p45.Cinematic, "Active") then
        p45:StepNotice()
    elseif not (p45.FightNow or p45.FightRig) then
        local StepConnection = rawget(p45, "StepConnection")

        if StepConnection then
            StepConnection:Disconnect()
            p45.StepConnection = nil
        end
    end
end

return t1
