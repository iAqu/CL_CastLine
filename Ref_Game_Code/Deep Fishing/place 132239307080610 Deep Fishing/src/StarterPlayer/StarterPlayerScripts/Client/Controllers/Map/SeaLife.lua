-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local CollectionService = game:GetService("CollectionService")
local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local FXSprites = require(ReplicatedStorage.Shared.Modules.VFX.FXSprites)
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local Sound = require(ReplicatedStorage.Shared.Modules.Sound)
local RandomRange = require(ReplicatedStorage.Shared.Modules.Math.RandomRange)
local Sequence = require(ReplicatedStorage.Shared.Modules.VFX.Procedural).Sequence
local t1 = {}
local v1 = Color3.fromRGB(255, 244, 214)
local v2 = Color3.fromRGB(200, 222, 255)
local v3 = Color3.fromRGB(232, 248, 255)
local v4 = Color3.fromRGB(70, 255, 214)
local v5 = Color3.fromRGB(60, 170, 255)
local v6 = Color3.fromRGB(38, 72, 112)
local v7 = Color3.fromRGB(30, 58, 92)
local v8 = Color3.fromRGB(200, 214, 222)
local v9 = Color3.fromRGB(20, 22, 28)
local t2 = {
    ["World 1"] = {
        Fish = {
            Back = v6,
            Fin = v7,
            Belly = v8,
            Eye = v9
        },
        GlowA = v4,
        GlowB = v5
    },
    ["World 2"] = {
        Fish = {
            Back = Color3.fromRGB(150, 132, 62),
            Fin = Color3.fromRGB(196, 168, 58),
            Belly = Color3.fromRGB(236, 226, 180),
            Eye = v9
        },
        GlowA = Color3.fromRGB(255, 214, 90),
        GlowB = Color3.fromRGB(90, 240, 190)
    },
    ["World 3"] = {
        Fish = {
            Back = Color3.fromRGB(96, 140, 186),
            Fin = Color3.fromRGB(150, 196, 232),
            Belly = Color3.fromRGB(232, 244, 255),
            Eye = v9
        },
        GlowA = Color3.fromRGB(200, 240, 255),
        GlowB = Color3.fromRGB(120, 190, 255)
    },
    ["World 4"] = {
        Fish = {
            Back = Color3.fromRGB(70, 28, 26),
            Fin = Color3.fromRGB(214, 78, 30),
            Belly = Color3.fromRGB(232, 150, 86),
            Eye = Color3.fromRGB(255, 200, 80)
        },
        GlowA = Color3.fromRGB(255, 150, 50),
        GlowB = Color3.fromRGB(255, 70, 40)
    },
    ["The Jungle"] = {
        Fish = {
            Back = Color3.fromRGB(46, 96, 52),
            Fin = Color3.fromRGB(196, 168, 58),
            Belly = Color3.fromRGB(226, 232, 190),
            Eye = v9
        },
        GlowA = Color3.fromRGB(180, 255, 110),
        GlowB = Color3.fromRGB(255, 214, 90)
    }
}

local function quality() -- line: 149
    -- upvalues: UserInputService (copy)
    local function v10() -- line: 150
        return UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value
    end

    local ok, result = pcall(v10)

    if not ok or result == 0 then
        if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
            return 0.55
        end

        return 0.7
    end

    return (math.clamp(0.45 + (result - 1) * 0.55 / 9, 0.45, 1))
end

local function ghost(p1, p2, p3, p4) -- line: 160
    local Part = Instance.new("Part")

    Part.Name = p1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = p4 or Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = p2
    Part.Parent = p3

    return Part
end

local function emitter(p5, p6) -- line: 175
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(0, 0)

    for v12, v13 in pairs(p6) do
        ParticleEmitter[v12] = v13
    end

    ParticleEmitter.Parent = p5

    return ParticleEmitter
end

local function plankton(p7, p8) -- line: 189
    -- upvalues: Sequence (copy)
    local v14 = 1 - p8 * p7

    return Sequence({
        {
            0, 1
        },
        {
            0.18,
            v14
        },
        {
            0.45,
            (math.min(v14 + 0.25, 1))
        },
        { 0.7, v14 },
        { 1, 1 }
    })
end

function t1.NightAlpha(p9) -- line: 194
    local DayNight = rawget(p9.Controllers.Map, "DayNight")

    return DayNight and DayNight.NightAlpha or 0
end

function t1.RebuildVolumes(p10) -- line: 199
    -- upvalues: CollectionService (copy)
    local t5 = {}

    for _, v16 in ipairs(CollectionService:GetTagged("water_parts")) do
        if v16:IsA("BasePart") then
            table.insert(t5, {
                CFrame = v16.CFrame,
                Half = v16.Size / 2
            })
        end
    end

    p10.Volumes = t5
end

function t1.RayParams(p11) -- line: 209
    -- upvalues: Players (copy)
    local elapsed = os.clock()

    if p11.Params and elapsed < (p11.ParamsAt or 0) then
        return p11.Params
    end

    local t7 = {
        p11.Folder
    }
    local Water = workspace:FindFirstChild("Water")

    if Water then
        table.insert(t7, Water)
    end

    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character then
            table.insert(t7, player.Character)
        end
    end

    local v17 = RaycastParams.new()

    v17.FilterType = Enum.RaycastFilterType.Exclude
    v17.FilterDescendantsInstances = t7
    v17.RespectCanCollide = true
    p11.Params = v17
    p11.ParamsAt = elapsed + 1

    return v17
end

function t1.OverWater(p12, p13) -- line: 234
    local v18 = false

    for _, v19 in ipairs(p12.Volumes) do
        local v20 = v19.CFrame:PointToObjectSpace((Vector3.new(p13.X, v19.CFrame.Position.Y, p13.Z)))

        if math.abs(v20.X) <= v19.Half.X and math.abs(v20.Z) <= v19.Half.Z then
            v18 = true
            break
        end
    end

    if not v18 then
        return false
    end

    local v22 = Vector3.new(p13.X, p12.SurfaceY + 60, p13.Z)
    local v23 = workspace:Raycast(v22, Vector3.new(0, -66, 0), p12:RayParams())

    return not (v23 and v23.Position.Y > p12.SurfaceY - 2)
end

local function playAt(p14, p15, p16, p17) -- line: 253
    -- upvalues: Sound (copy)
    if typeof(p15) == "Vector3" then
        Sound.PlayAt({
            Name = p14,
            Position = p15,
            PlaybackSpeed = p16,
            VolumeScale = p17
        })
    else
        Sound.Play({
            Name = p14,
            Parent = p15,
            PlaybackSpeed = p16,
            VolumeScale = p17
        })
    end
end

function t1.Splash(p18, p19, p20, p21) -- line: 262
    -- upvalues: Debris (copy), FXSprites (copy), Sequence (copy), v3 (copy), emitter (copy), plankton (copy)
    if p18.LiveSplashes >= 6 then
        return
    end

    p18.LiveSplashes += 1
    task.delay(2.6, function() -- line: 267
        -- upvalues: p18 (copy)
        p18.LiveSplashes -= 1
    end)

    local Q = p18.Q
    local v24 = p18:NightAlpha()
    local v25 = if p21 then p20 * 0.25 + 0.32 else p20 * 0.85 + 0.55
    local v26 = v25 * 0.35
    local v27 = CFrame.new(p19.X, p18.SurfaceY + 0.05, p19.Z)
    local Folder = p18.Folder
    local v30 = Vector3.new(v26 * 2, 0.2, v26 * 2)
    local Part = Instance.new("Part")

    Part.Name = "Splash"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = v30 or Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = v27
    Part.Parent = Folder

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part
    emitter(Part, {
        ShapePartial = 0.7,
        LightEmission = 0.12,
        LightInfluence = 0.7,
        Acceleration = Vector3.new(0, -78, 0),
        Drag = 0.5,
        Texture = FXSprites.WaterSheet,
        Shape = Enum.ParticleEmitterShape.Disc,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
        EmissionDirection = Enum.NormalId.Top,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Color = ColorSequence.new(v3),
        Lifetime = NumberRange.new(0.5, 0.75),
        Speed = NumberRange.new(v25 * 11, v25 * 17),
        SpreadAngle = Vector2.new(18, 18),
        Size = Sequence({
            {
                0,
                v25 * 0.4
            },
            {
                0.3,
                v25 * 1.2
            },
            {
                1,
                v25 * 0.7
            }
        }),
        Transparency = Sequence({
            { 0, 0.25 },
            { 0.55, 0.4 },
            { 1, 1 }
        })
    }):Emit((math.max(math.round((if p21 then math.round(p20 * 2) + 4 else math.round(p20 * 8) + 8) * (0.6 + 0.4 * Q)), 3)))

    if not p21 and p20 > 0.5 then
        emitter(Attachment, {
            LightEmission = 0.12,
            LightInfluence = 0.7,
            Acceleration = Vector3.new(0, -78, 0),
            Drag = 0.5,
            Texture = FXSprites.WaterSheet,
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Color = ColorSequence.new(v3),
            Lifetime = NumberRange.new(0.55, 0.75),
            Speed = NumberRange.new(v25 * 16, v25 * 20),
            SpreadAngle = Vector2.new(5, 5),
            Size = Sequence({
                {
                    0,
                    v25 * 0.4
                },
                {
                    0.3,
                    v25 * 1.2
                },
                {
                    1,
                    v25 * 0.7
                }
            }),
            Transparency = Sequence({
                { 0, 0.25 },
                { 0.55, 0.4 },
                { 1, 1 }
            })
        }):Emit(math.round(p20) + 1)
    end

    emitter(Attachment, {
        LightEmission = 0.4,
        LightInfluence = 0.6,
        Acceleration = Vector3.new(0, -88, 0),
        Texture = FXSprites.SoftBall,
        Color = ColorSequence.new(v3),
        Lifetime = NumberRange.new(0.55, 1),
        Speed = NumberRange.new(v25 * 11, v25 * 24),
        SpreadAngle = Vector2.new(42, 42),
        Size = Sequence({
            {
                0,
                v25 * 0.24
            },
            {
                1,
                v25 * 0.1
            }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 1, 0.6 }
        })
    }):Emit((math.round((if p21 then p20 * 4 + 6 else p20 * 16 + 12) * (0.6 + 0.4 * Q))))
    emitter(Attachment, {
        LightEmission = 0.3,
        LightInfluence = 0.5,
        Texture = FXSprites.Ripple,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Color = ColorSequence.new(v3),
        Lifetime = NumberRange.new(0.85),
        Speed = NumberRange.new(0.01),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            {
                0,
                v25 * 0.7
            },
            {
                0.35,
                v25 * 4.6
            },
            {
                1,
                v25 * 7
            }
        }),
        Transparency = Sequence({
            { 0, 0.2 },
            { 0.55, 0.5 },
            { 1, 1 }
        })
    }):Emit(1)

    local v39 = emitter(Attachment, {
        LightEmission = 0.3,
        LightInfluence = 0.5,
        Texture = FXSprites.Ripple,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Color = ColorSequence.new(v3),
        Lifetime = NumberRange.new(1.3),
        Speed = NumberRange.new(0.01),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            {
                0,
                v25 * 0.5
            },
            {
                0.4,
                v25 * 6
            },
            {
                1,
                v25 * 10.5
            }
        }),
        Transparency = Sequence({
            { 0, 0.4 },
            { 1, 1 }
        })
    })

    task.delay(0.16, function() -- line: 362
        -- upvalues: v39 (copy)
        if v39.Parent then
            v39:Emit(1)
        end
    end)

    if not p21 then
        emitter(Attachment, {
            LightEmission = 0.15,
            LightInfluence = 0.8,
            Texture = FXSprites.Foam,
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Color = ColorSequence.new(Color3.fromRGB(240, 252, 255)),
            Lifetime = NumberRange.new(2.2),
            Speed = NumberRange.new(0.01),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-10, 10),
            Size = Sequence({
                {
                    0,
                    v25 * 1.1
                },
                {
                    0.25,
                    v25 * 3
                },
                {
                    1,
                    v25 * 3.8
                }
            }),
            Transparency = Sequence({
                { 0, 0.2 },
                { 0.4, 0.45 },
                { 1, 1 }
            })
        }):Emit(1)

        if p20 > 0.2 then
            emitter(Attachment, {
                LightInfluence = 1,
                Acceleration = Vector3.new(0, 1.5, 0),
                Texture = FXSprites.Smoke,
                Color = ColorSequence.new(v3),
                Lifetime = NumberRange.new(0.9, 1.4),
                Speed = NumberRange.new(2, 5),
                SpreadAngle = Vector2.new(70, 70),
                Rotation = NumberRange.new(0, 360),
                Size = Sequence({
                    {
                        0,
                        v25 * 1.4
                    },
                    {
                        1,
                        v25 * 3.6
                    }
                }),
                Transparency = Sequence({
                    { 0, 0.75 },
                    { 1, 1 }
                })
            }):Emit(math.round(p20 * 2) + 3)
        end
    end

    if v24 > 0.05 then
        emitter(Attachment, {
            LightEmission = 1,
            Drag = 2.6,
            Texture = FXSprites.SoftBall,
            EmissionDirection = Enum.NormalId.Front,
            SpreadAngle = Vector2.new(0, 180),
            Color = ColorSequence.new(p18.Look.GlowA, p18.Look.GlowB),
            Lifetime = NumberRange.new(1.2, 2.4),
            Speed = NumberRange.new(v25 * 3, v25 * 8),
            Size = Sequence({
                { 0, 0.12 },
                {
                    0.3,
                    (v25 * 0.4 + 0.8) * 0.3
                },
                { 1, 0 }
            }),
            Transparency = plankton(v24, 0.85)
        }):Emit((math.round((if p21 then 8 else p20 * 12 + 14) * v24)))
    end

    Debris:AddItem(Part, 2.6)
end

function t1.EnsureWake(p22, p23, p24) -- line: 420
    -- upvalues: FXSprites (copy), Sequence (copy), v3 (copy), emitter (copy), plankton (copy)
    if p23.Wake and p23.Wake.Att.Parent then
        return p23.Wake
    end

    local Attachment = Instance.new("Attachment")

    Attachment.Name = "SeaLifeWake"
    Attachment.Parent = p24
    p23.Wake = {
        Night = -1,
        Att = Attachment,
        Rings = emitter(Attachment, {
            LightEmission = 0.25,
            LightInfluence = 0.6,
            Texture = FXSprites.Ripple,
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Color = ColorSequence.new(v3),
            Lifetime = NumberRange.new(1.5),
            Speed = NumberRange.new(0.01),
            Rotation = NumberRange.new(0, 360),
            Size = Sequence({
                { 0, 1 },
                { 0.4, 3.6 },
                { 1, 5.6 }
            }),
            Transparency = Sequence({
                { 0, 0.5 },
                { 0.4, 0.62 },
                { 1, 1 }
            })
        }),
        Foam = emitter(Attachment, {
            LightEmission = 0.15,
            LightInfluence = 0.8,
            Texture = FXSprites.Foam,
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Color = ColorSequence.new(Color3.fromRGB(240, 252, 255)),
            Lifetime = NumberRange.new(0.8, 1.1),
            Speed = NumberRange.new(0.01),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-20, 20),
            Size = Sequence({
                { 0, 0.7 },
                { 1, 1.9 }
            }),
            Transparency = Sequence({
                { 0, 0.45 },
                { 1, 1 }
            })
        }),
        Glow = emitter(Attachment, {
            LightEmission = 1,
            Drag = 2,
            Texture = FXSprites.SoftBall,
            Color = ColorSequence.new(p22.Look.GlowA, p22.Look.GlowB),
            Lifetime = NumberRange.new(1, 1.8),
            Speed = NumberRange.new(0.6, 2),
            EmissionDirection = Enum.NormalId.Front,
            SpreadAngle = Vector2.new(0, 180),
            Size = Sequence({
                { 0, 0.1 },
                { 0.3, 0.24 },
                { 1, 0 }
            }),
            Transparency = plankton(0, 0.85)
        }),
        Look = p22.Look
    }

    return p23.Wake
end

function t1.StopWake(_, p26) -- line: 468
    local Wake = p26.Wake

    if not Wake then
        return
    end

    Wake.Rings.Rate = 0
    Wake.Foam.Rate = 0
    Wake.Glow.Rate = 0

    if not p26.WakeOffAt then
        p26.WakeOffAt = os.clock()

        return
    end

    if os.clock() - p26.WakeOffAt > 2 then
        Wake.Att:Destroy()
        p26.Wake = nil
        p26.WakeOffAt = nil
    end
end

local function nearer(p27, p28) -- line: 485
    return p27.Dist < p28.Dist
end

function t1.StepCharacters(p29, p30, p31, p32, p33) -- line: 489
    -- upvalues: Players (copy), plankton (copy), playAt (copy), nearer (copy)
    local elapsed = os.clock()
    local SurfaceY, Seen, Swimmers = p29.SurfaceY, p29.Seen, p29.Swimmers

    table.clear(Seen)
    table.clear(Swimmers)

    for _, player in ipairs(Players:GetPlayers()) do
        local Character = player.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
            local Position = HumanoidRootPart.Position
            local Magnitude = (Position - p31).Magnitude

            if not (Magnitude > 160) then
                Seen[HumanoidRootPart] = true

                local v44 = p29.Tracked[HumanoidRootPart]

                if not v44 then
                    v44 = {
                        LastSplash = 0,
                        SwimCheckAt = 0,
                        Swimming = false,
                        Speed = 0,
                        Dir = Vector3.new(0, 0, 0),
                        PrevY = Position.Y,
                        PrevPos = Position
                    }
                    p29.Tracked[HumanoidRootPart] = v44
                end

                local v45 = (Position - v44.PrevPos) * Vector3.new(1, 0, 1)
                local v46 = v45.Magnitude / math.max(p30, 0.004166666666666667)

                if v45.Magnitude > 25 then
                    v46 = 0
                elseif v45.Magnitude > 0.001 then
                    v44.Dir = v45.Unit
                end

                v44.Speed = v44.Speed + (v46 - v44.Speed) * math.min(p30 * 8, 1)
                v44.PrevPos = Position

                local v49 = v44.PrevY - Position.Y
                local v52 = math.max(-HumanoidRootPart.AssemblyLinearVelocity.Y, v49 / math.max(p30, 0.004166666666666667))
                local v53 = SurfaceY + 2.6

                if v53 < v44.PrevY and Position.Y <= v53 and v49 <= 25 and v52 > 8 and elapsed - v44.LastSplash > 0.6 then
                    v44.LastSplash = elapsed

                    if p29:OverWater(Position) then
                        local v55 = math.clamp((v52 - 8) / 52, 0, 1)

                        p29:Splash(Position, v55)

                        if player ~= Players.LocalPlayer then
                            playAt("SeaSplash", HumanoidRootPart, 1, v55 * 0.5 + 0.3)
                        end

                        v44.Swimming = true
                        v44.SwimCheckAt = elapsed + 0.5
                    end
                end

                v44.PrevY = Position.Y

                if Position.Y < SurfaceY + 3 and Position.Y > SurfaceY - 8 then
                    if v44.SwimCheckAt <= elapsed then
                        v44.SwimCheckAt = elapsed + 0.5
                        v44.Swimming = p29:OverWater(Position)
                    end
                else
                    v44.Swimming = false
                end

                if v44.Swimming and Magnitude <= 120 then
                    v44.Root = HumanoidRootPart
                    v44.Dist = Magnitude
                    table.insert(Swimmers, v44)
                else
                    p29:StopWake(v44)
                end
            end
        end
    end

    table.sort(Swimmers, nearer)

    for v56, v57 in ipairs(Swimmers) do
        local Root = v57.Root

        if v56 > 6 then
            p29:StopWake(v57)
        else
            v57.WakeOffAt = nil

            local v58 = p29:EnsureWake(v57, Root)
            local RootPosition = Root.Position
            local Speed = v57.Speed
            local v59 = if Speed > 0.5 then v57.Dir * 0.8 else Vector3.new(0, 0, 0)

            v58.Att.WorldCFrame = CFrame.new(RootPosition.X + v59.X, SurfaceY + 0.06, RootPosition.Z + v59.Z)

            local v60 = Speed > 3

            v58.Rings.Rate = (if v60 then math.min(Speed, 20) * 0.12 + 2 else 0.6) * p32

            local Foam = v58.Foam

            if v60 then
                Foam.Rate = p32 * 2.5
            else
                Foam.Rate = 0
            end

            local Glow = v58.Glow

            if v60 and p33 > 0.05 then
                Glow.Rate = p33 * 16 * p32
            else
                Glow.Rate = 0
            end

            if v58.Look ~= p29.Look then
                v58.Look = p29.Look
                v58.Glow.Color = ColorSequence.new(p29.Look.GlowA, p29.Look.GlowB)
            end

            if math.abs(p33 - v58.Night) > 0.08 then
                v58.Night = p33
                v58.Glow.Transparency = plankton(p33, 0.85)
            end
        end
    end

    for v62, v63 in pairs(p29.Tracked) do
        if not Seen[v62] then
            if v63.Wake then
                v63.Wake.Att:Destroy()
            end

            p29.Tracked[v62] = nil
        end
    end
end

local function fishPart(p34, p35, p36, p37, p38) -- line: 598
    local v64 = Instance.new(p35)

    v64.Anchored = true
    v64.CanCollide = false
    v64.CanQuery = false
    v64.CanTouch = false
    v64.CastShadow = false
    v64.Material = Enum.Material.SmoothPlastic
    v64.Color = p38
    v64.Size = p36
    v64.CFrame = p37
    v64.Parent = p34

    return v64
end

local function buildFish(p39, p40, p41) -- line: 614
    -- upvalues: v6 (copy), v7 (copy), v8 (copy), v9 (copy)
    local Back = p41 and p41.Back or v6
    local Fin = p41 and p41.Fin or v7
    local Belly = p41 and p41.Belly or v8
    local Eye = p41 and p41.Eye or v9
    local Model = Instance.new("Model")

    Model.Name = "LeapingFish"

    local v68 = Vector3.new(p39 * 0.22, p39 * 0.36, p39 * 0.56)
    local identity = CFrame.identity
    local Part = Instance.new("Part")

    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.SmoothPlastic
    Part.Color = Back
    Part.Size = v68
    Part.CFrame = identity
    Part.Parent = Model
    Model.PrimaryPart = Part

    local v72 = Vector3.new(p39 * 0.23, p39 * 0.15, p39 * 0.5)
    local v73 = CFrame.new(0, p39 * -0.11, p39 * 0.01)
    local Part2 = Instance.new("Part")

    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Material = Enum.Material.SmoothPlastic
    Part2.Color = Belly
    Part2.Size = v72
    Part2.CFrame = v73
    Part2.Parent = Model

    local v77 = Vector3.new(p39 * 0.22, p39 * 0.18, p39 * 0.22)
    local v78 = CFrame.new(0, p39 * 0.09, p39 * -0.39)
    local WedgePart = Instance.new("WedgePart")

    WedgePart.Anchored = true
    WedgePart.CanCollide = false
    WedgePart.CanQuery = false
    WedgePart.CanTouch = false
    WedgePart.CastShadow = false
    WedgePart.Material = Enum.Material.SmoothPlastic
    WedgePart.Color = Back
    WedgePart.Size = v77
    WedgePart.CFrame = v78
    WedgePart.Parent = Model

    local v82 = Vector3.new(p39 * 0.22, p39 * 0.18, p39 * 0.22)
    local v83 = CFrame.new(0, p39 * -0.09, p39 * -0.39) * CFrame.Angles(0, 0, 3.141592653589793)
    local WedgePart2 = Instance.new("WedgePart")

    WedgePart2.Anchored = true
    WedgePart2.CanCollide = false
    WedgePart2.CanQuery = false
    WedgePart2.CanTouch = false
    WedgePart2.CastShadow = false
    WedgePart2.Material = Enum.Material.SmoothPlastic
    WedgePart2.Color = Belly
    WedgePart2.Size = v82
    WedgePart2.CFrame = v83
    WedgePart2.Parent = Model

    local v87 = Vector3.new(p39 * 0.12, p39 * 0.14, p39 * 0.18)
    local v88 = CFrame.new(0, 0, p39 * 0.34)
    local Part3 = Instance.new("Part")

    Part3.Anchored = true
    Part3.CanCollide = false
    Part3.CanQuery = false
    Part3.CanTouch = false
    Part3.CastShadow = false
    Part3.Material = Enum.Material.SmoothPlastic
    Part3.Color = Back
    Part3.Size = v87
    Part3.CFrame = v88
    Part3.Parent = Model

    local v92 = Vector3.new(p39 * 0.05, p39 * 0.26, p39 * 0.22)
    local v93 = CFrame.new(0, p39 * 0.12, p39 * 0.5)
    local WedgePart3 = Instance.new("WedgePart")

    WedgePart3.Anchored = true
    WedgePart3.CanCollide = false
    WedgePart3.CanQuery = false
    WedgePart3.CanTouch = false
    WedgePart3.CastShadow = false
    WedgePart3.Material = Enum.Material.SmoothPlastic
    WedgePart3.Color = Fin
    WedgePart3.Size = v92
    WedgePart3.CFrame = v93
    WedgePart3.Parent = Model

    local v97 = Vector3.new(p39 * 0.05, p39 * 0.26, p39 * 0.22)
    local v98 = CFrame.new(0, p39 * -0.12, p39 * 0.5) * CFrame.Angles(0, 0, 3.141592653589793)
    local WedgePart4 = Instance.new("WedgePart")

    WedgePart4.Anchored = true
    WedgePart4.CanCollide = false
    WedgePart4.CanQuery = false
    WedgePart4.CanTouch = false
    WedgePart4.CastShadow = false
    WedgePart4.Material = Enum.Material.SmoothPlastic
    WedgePart4.Color = Fin
    WedgePart4.Size = v97
    WedgePart4.CFrame = v98
    WedgePart4.Parent = Model

    local v102 = Vector3.new(p39 * 0.04, p39 * 0.14, p39 * 0.22)
    local v103 = CFrame.new(0, p39 * 0.25, p39 * 0.04)
    local WedgePart5 = Instance.new("WedgePart")

    WedgePart5.Anchored = true
    WedgePart5.CanCollide = false
    WedgePart5.CanQuery = false
    WedgePart5.CanTouch = false
    WedgePart5.CastShadow = false
    WedgePart5.Material = Enum.Material.SmoothPlastic
    WedgePart5.Color = Fin
    WedgePart5.Size = v102
    WedgePart5.CFrame = v103
    WedgePart5.Parent = Model

    for _, v104 in ipairs({ -1, 1 }) do
        local v108 = Vector3.new(p39 * 0.02, p39 * 0.06, p39 * 0.06)
        local v109 = CFrame.new(v104 * 0.115 * p39, p39 * 0.06, p39 * -0.22)
        local Part = Instance.new("Part")

        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Material = Enum.Material.SmoothPlastic
        Part.Color = Eye
        Part.Size = v108
        Part.CFrame = v109
        Part.Parent = Model
    end

    Model.Parent = p40

    return Model
end

t1.BuildFish = buildFish

function t1.Leap(p42, p43, p44) -- line: 644
    -- upvalues: RandomRange (copy), buildFish (copy)
    local v110 = RandomRange(2.6, 4.6)
    local v111 = RandomRange(17, 24)
    local v112 = RandomRange(7, 12)
    local v113 = 0.55 * v110
    local v116 = math.sqrt((math.max(v111 * v111 - 124 * v113, 0)))
    local v117 = p43 - Vector3.new(0, v113, 0) - p44 * v112 * ((v111 - v116) / 62)
    local v118 = buildFish(v110, p42.Folder, p42.Look.Fish)

    v118:PivotTo(CFrame.lookAt(v117, v117 + p44))
    table.insert(p42.Leapers, {
        Model = v118,
        Start = v117,
        Born = os.clock(),
        Across = p44,
        H = v112,
        Vy = v111,
        Total = 2 * v111 / 62,
        Out = (v111 - v116) / 62,
        In = (v111 + v116) / 62,
        Apex = v111 / 62,
        Pitch = 1.08 - 0.16 * (v110 - 2.6) / 1.9999999999999996,
        Phase = math.random() * 3.141592653589793 * 2
    })
end

local function leapAt(p45, p46) -- line: 671
    return p45.Start + p45.Across * p45.H * p46 + Vector3.new(0, p45.Vy * p46 - p46 * 31 * p46, 0)
end

function t1.StepLeapers(p47, p48) -- line: 675
    -- upvalues: FXSprites (copy), Sequence (copy), emitter (copy), playAt (copy)
    for i = #p47.Leapers, 1, -1 do
        local v121 = p47.Leapers[i]
        local v122 = p48 - v121.Born
        local v123 = true

        if v121.Total <= v122 then
        elseif v121.Model.Parent then
            local v126 = v121.Start + v121.Across * v121.H * v122 + Vector3.new(0, v121.Vy * v122 - v122 * 31 * v122, 0)
            local v129 = v121.Across * v121.H + Vector3.new(0, v121.Vy - 62 * v122, 0)
            local v131 = math.sin(v122 * 3.5 * 3.141592653589793 * 2 + v121.Phase) * 0.25

            v121.Model:PivotTo(CFrame.lookAt(v126, v126 + v129) * CFrame.Angles(0, v131, 0))

            if not v121.SplashedOut and v121.Out <= v122 then
                v121.SplashedOut = true

                local Out = v121.Out

                p47:Splash(v121.Start + v121.Across * v121.H * Out + Vector3.new(0, v121.Vy * Out - Out * 31 * Out, 0), 0.3, true)
            end

            v123 = false
        end

        if v123 then
            v121.Model:Destroy()
            table.remove(p47.Leapers, i)
        else
            if not v121.Glinted and v121.Apex <= v122 and p47:NightAlpha() < 0.5 then
                v121.Glinted = true
                emitter(v121.Model.PrimaryPart, {
                    LightEmission = 1,
                    LockedToPart = true,
                    ZOffset = 1,
                    Texture = FXSprites.Spark,
                    Color = ColorSequence.new(Color3.fromRGB(255, 252, 235)),
                    Lifetime = NumberRange.new(0.28),
                    Rotation = NumberRange.new(0, 90),
                    Size = Sequence({
                        { 0, 0 },
                        { 0.3, 1.1 },
                        { 1, 0 }
                    }),
                    Transparency = Sequence({
                        { 0, 0.1 },
                        { 1, 0.6 }
                    })
                }):Emit(1)
            end

            local v134, playAt2, v135

            if not v121.SplashedIn and v121.In <= v122 then
                v121.SplashedIn = true

                local In = v121.In

                v134 = v121.Start + v121.Across * v121.H * In + Vector3.new(0, v121.Vy * In - In * 31 * In, 0)
                p47:Splash(v134, 0.45, true)
                playAt2 = playAt
                v135 = if math.random() < 0.5 then "FishLeapPlop" else "FishLeapPlop2"
                playAt2(v135, v134, v121.Pitch, 1)
            end
        end
    end
end

function t1.EventsActive(p49) -- line: 719
    local MutationEvent = rawget(p49.Controllers.Map, "MutationEvent")

    if MutationEvent then
        for _, v138 in pairs(MutationEvent.ActiveEvents) do
            if v138 then
                return true
            end
        end
    end

    return false
end

function t1.Clearing(p50, p51) -- line: 731
    -- upvalues: Debris (copy), FXSprites (copy), Sequence (copy), v1 (copy), v2 (copy), v3 (copy), emitter (copy)
    local _CFrame = p51.CFrame

    if _CFrame.Position.Y < p50.SurfaceY + 0.5 then
        return
    end

    local v139 = _CFrame.LookVector * Vector3.new(1, 0, 1)
    local v140 = if v139.Magnitude > 0.1 then v139.Unit else Vector3.new(0, 0, -1)
    local v141 = Vector3.new(_CFrame.Position.X, p50.SurfaceY, _CFrame.Position.Z) + v140 * 30

    if not p50:OverWater(v141) then
        return
    end

    local v142 = p50:NightAlpha()
    local v143 = CFrame.new(v141.X, p50.SurfaceY + 0.15, v141.Z)
    local Folder = p50.Folder
    local Part = Instance.new("Part")

    Part.Name = "Clearing"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(70, 0.2, 70)
    Part.CFrame = v143
    Part.Parent = Folder

    local v144 = emitter(Part, {
        LightEmission = 1,
        Texture = FXSprites.Spark,
        Color = ColorSequence.new(v1:Lerp(v2, v142)),
        Lifetime = NumberRange.new(0.25, 0.5),
        Rotation = NumberRange.new(0, 90),
        Size = Sequence({
            { 0, 0 },
            { 0.3, 0.9 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.15 },
            { 1, 0.6 }
        }),
        Rate = 70 * p50.Q
    })

    emitter(Part, {
        LightInfluence = 1,
        Acceleration = Vector3.new(0, 1.2, 0),
        Texture = FXSprites.Smoke,
        Color = ColorSequence.new(v3),
        Lifetime = NumberRange.new(2.5, 3.5),
        Speed = NumberRange.new(1, 2),
        SpreadAngle = Vector2.new(20, 20),
        EmissionDirection = Enum.NormalId.Top,
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            { 0, 6 },
            { 1, 12 }
        }),
        Transparency = Sequence({
            { 0, 1 },
            { 0.3, 0.82 },
            { 1, 1 }
        })
    }):Emit(10)
    task.delay(3.5, function() -- line: 767
        -- upvalues: v144 (copy)
        v144.Enabled = false
    end)
    Debris:AddItem(Part, 7.3)
end

function t1.Quiet(p52) -- line: 773
    local Controllers = p52.Controllers
    local ThrowCinematic = rawget(Controllers, "ThrowCinematic")

    if ThrowCinematic and ThrowCinematic.Active then
        return true
    end

    local Cutscene = rawget(Controllers, "Cutscene")

    if Cutscene and Cutscene.IsBusy and Cutscene:IsBusy() or p52:EventsActive() then
        return true
    end

    local Character = Controllers.Character

    Character = Character and rawget(Controllers.Character, "Swimming")

    return Character ~= nil and Character.Underwater == true
end

function t1.TryLeap(p53, p54) -- line: 790
    -- upvalues: RandomRange (copy)
    local _CFrame = p54.CFrame
    local CFramePosition = _CFrame.Position

    if not (CFramePosition.Y < p53.SurfaceY + 0.5 or CFramePosition.Y > p53.SurfaceY + 140) then
        local v145 = _CFrame.LookVector * Vector3.new(1, 0, 1)

        if not (v145.Magnitude < 0.1) then
            local Unit = v145.Unit

            for _ = 1, 6 do
                local v147 = CFrame.Angles(0, math.rad((RandomRange(-50, 50))), 0):VectorToWorldSpace(Unit)
                local v148 = Vector3.new(CFramePosition.X, p53.SurfaceY, CFramePosition.Z) + v147 * RandomRange(55, 200)
                local v150 = Vector3.new(-v147.Z, 0, v147.X) * (if math.random() < 0.5 then 1 else -1)
                local v152 = CFrame.Angles(0, math.rad((RandomRange(-35, 35))), 0):VectorToWorldSpace(v150)

                if p53:OverWater(v148) and p53:OverWater(v148 + v152 * 8) and p53:OverWater(v148 - v152 * 8) then
                    local v153 = if math.random() < 0.14 then 3 else 1
                    local n1 = 0

                    for i = 1, v153 do
                        local v156 = v148 + v152 * (i - 1) * RandomRange(1.5, 3) + Vector3.new(RandomRange(-1.5, 1.5), 0, RandomRange(-1.5, 1.5))

                        task.delay(n1, function() -- line: 811
                            -- upvalues: p53 (copy), v152 (copy), v156 (copy)
                            if p53.Folder.Parent then
                                p53:Leap(v156, v152)
                            end
                        end)
                        n1 += RandomRange(0.18, 0.32)
                    end

                    return
                end
            end
        end
    end
end

function t1.EnsurePlankton(p55, p56) -- line: 823
    -- upvalues: FXSprites (copy), emitter (copy), plankton (copy)
    local Patches = p55.Patches

    if #Patches == 0 then
        for i = 1, 8 do
            local v157 = CFrame.new(0, -1000, 0)
            local Folder = p55.Folder
            local Part = Instance.new("Part")

            Part.Name = "Plankton"
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.CastShadow = false
            Part.Transparency = 1
            Part.Size = Vector3.new(20, 0.2, 20)
            Part.CFrame = v157
            Part.Parent = Folder
            Patches[i] = {
                Placed = false,
                Part = Part,
                Glow = emitter(Part, {
                    LightEmission = 1,
                    Enabled = false,
                    Texture = FXSprites.SoftBall,
                    Color = ColorSequence.new(p55.Look.GlowA, p55.Look.GlowB),
                    Lifetime = NumberRange.new(2.4, 4),
                    Speed = NumberRange.new(0.2, 0.6),
                    SpreadAngle = Vector2.new(180, 180),
                    Transparency = plankton(p56, 0.85)
                }),
                Haze = emitter(Part, {
                    LightEmission = 1,
                    Enabled = false,
                    Texture = FXSprites.SoftBall,
                    Color = ColorSequence.new(p55.Look.GlowB),
                    Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
                    Lifetime = NumberRange.new(4, 6),
                    Speed = NumberRange.new(0.01),
                    EmissionDirection = Enum.NormalId.Top,
                    Transparency = plankton(p56, 0.12)
                })
            }
        end

        p55.PlanktonNight = p56
    end

    return Patches
end

function t1.StepPlankton(p57, p58, p59, p60, p61) -- line: 856
    -- upvalues: RandomRange (copy), Sequence (copy), plankton (copy)
    local v158 = not p61 and p60 > 0.05 and p59 >= 0.5 and p58.CFrame.Position.Y > p57.SurfaceY

    if v158 then
        local v159 = p57:EnsurePlankton(p60)

        if p57.PlanktonLook ~= p57.Look then
            p57.PlanktonLook = p57.Look

            for _, v160 in ipairs(v159) do
                v160.Glow.Color = ColorSequence.new(p57.Look.GlowA, p57.Look.GlowB)
                v160.Haze.Color = ColorSequence.new(p57.Look.GlowB)
            end
        end

        if math.abs(p60 - (p57.PlanktonNight or 0)) > 0.08 then
            p57.PlanktonNight = p60

            for _, v162 in ipairs(v159) do
                v162.Glow.Transparency = plankton(p60, 0.85)
                v162.Haze.Transparency = plankton(p60, 0.12)
            end
        end

        local _CFrame = p58.CFrame
        local v163 = Vector3.new(_CFrame.Position.X, p57.SurfaceY, _CFrame.Position.Z)
        local v164 = _CFrame.LookVector * Vector3.new(1, 0, 1)
        local v165 = if v164.Magnitude > 0.1 then v164.Unit else Vector3.new(0, 0, -1)
        local v166 = false

        for _, v167 in ipairs(v159) do
            local v168 = v167.Part.Position - v163
            local v169 = not v167.Placed

            if not v169 then
                v169 = v168.Magnitude > 130 or v168.Unit:Dot(v165) < -0.2
            end

            if v169 and not v166 then
                v167.Placed = false
                v167.Glow.Enabled = false
                v167.Haze.Enabled = false

                local v171 = v163 + CFrame.Angles(0, math.rad((RandomRange(-70, 70))), 0):VectorToWorldSpace(v165) * RandomRange(14, 100)

                if p57:OverWater(v171) and p57:OverWater(v171 + Vector3.new(10, 0, 10)) and p57:OverWater(v171 - Vector3.new(10, 0, 10)) then
                    v167.Part.CFrame = CFrame.new(v171.X, p57.SurfaceY + 0.1, v171.Z) * CFrame.Angles(0, math.random() * 3.141592653589793, 0)
                    v167.Placed = true

                    local v173 = math.clamp((v171 - v163).Magnitude / 30, 1, 3) * 0.5

                    v167.Glow.Size = Sequence({
                        {
                            0,
                            v173 * 0.3
                        },
                        { 0.5, v173 },
                        {
                            1,
                            v173 * 0.25
                        }
                    })
                    v167.Glow.Rate = p59 * 6
                    v167.Glow.Enabled = true
                    v167.Haze.Size = Sequence({
                        { 0, 6 },
                        { 1, 11 }
                    })
                    v167.Haze.Rate = p59 * 0.7
                    v167.Haze.Enabled = true
                end

                v166 = true
            end
        end
    else
        for _, v174 in ipairs(p57.Patches) do
            v174.Glow.Enabled = false
            v174.Haze.Enabled = false
            v174.Placed = false
        end
    end
end

function t1.Step(p62, p63) -- line: 914
    -- upvalues: RandomRange (copy), t2 (copy), quality (copy)
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local Q = p62.Q
    local v175 = p62:NightAlpha()

    p62:StepCharacters(p63, CurrentCamera.CFrame.Position, Q, v175)
    p62:StepLeapers(os.clock())
    p62.AmbientClock += p63
    p62.AmbientFrames += 1

    if p62.AmbientClock < 0.25 then
        return
    end

    local v176 = p62.AmbientFrames / p62.AmbientClock

    p62.Fps += (v176 - p62.Fps) * 0.3
    p62.AmbientClock = 0
    p62.AmbientFrames = 0
    p62.Q = quality() * (p62.Fps < 40 and 0.6 or 1)

    local v177 = p62.PlayerData:Get()
    local World = v177 and v177.World or ""

    p62.Look = t2[World] or t2[p62.Config.WorldsConfig.KeyFromUIName(World) or ""] or t2["World 1"]

    local Q2 = p62.Q
    local v179 = p62:EventsActive()

    if p62.EventsWere and not v179 then
        local MutationEvent = rawget(p62.Controllers.Map, "MutationEvent")

        if not MutationEvent or not MutationEvent:CutsceneActive() then
            p62.Modules.Sound.Play("EventClearing")
        end

        p62:Clearing(CurrentCamera)
    end

    p62.EventsWere = v179

    local v180 = p62:Quiet()

    p62:StepPlankton(CurrentCamera, Q2, v175, v180)

    local elapsed = os.clock()

    if p62.NextLeap <= elapsed then
        p62.NextLeap = elapsed + RandomRange(9, 22) / Q2

        if not v180 and Q2 >= 0.55 then
            p62:TryLeap(CurrentCamera)
        end
    end
end

function t1.Init(p64) -- line: 961
    -- upvalues: CollectionService (copy), RunService (copy), Sea (copy), RandomRange (copy), t2 (copy), quality (copy)
    p64.SurfaceY = Sea.SurfaceY()
    p64.Tracked = {}
    p64.Seen = {}
    p64.Swimmers = {}
    p64.Q = quality()
    p64.Look = t2["World 1"]
    p64.PlanktonLook = false
    p64.EventsWere = false
    p64.LiveSplashes = 0
    p64.Leapers = {}
    p64.Patches = {}
    p64.AmbientClock = 0
    p64.AmbientFrames = 0
    p64.Fps = 60
    p64.NextLeap = os.clock() + RandomRange(9, 22)

    local Folder = Instance.new("Folder")

    Folder.Name = "SeaLifeFX"
    Folder.Parent = workspace
    p64.Folder = Folder
    p64:RebuildVolumes()
    CollectionService:GetInstanceAddedSignal("water_parts"):Connect(function() -- line: 983
        -- upvalues: p64 (copy)
        p64:RebuildVolumes()
    end)
    CollectionService:GetInstanceRemovedSignal("water_parts"):Connect(function() -- line: 986
        -- upvalues: p64 (copy)
        p64:RebuildVolumes()
    end)
    RunService.Heartbeat:Connect(function(p65) -- line: 990
        -- upvalues: p64 (copy)
        p64:Step(p65)
    end)
end

return t1
