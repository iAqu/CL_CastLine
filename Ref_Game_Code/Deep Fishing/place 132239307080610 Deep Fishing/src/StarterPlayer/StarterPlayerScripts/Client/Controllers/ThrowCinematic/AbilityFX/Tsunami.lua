-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local Kit = require(script.Parent.Kit)
local Roll, Seq, Emitter, With = Kit.Roll, Kit.Seq, Kit.Emitter, Kit.With
local Amount, TEX, Sprites = Kit.Amount, Kit.TEX, Kit.Sprites
local v1 = Color3.fromRGB(36, 120, 225)
local v2 = Color3.fromRGB(70, 160, 245)
local v3 = Color3.fromRGB(245, 252, 255)
local v4 = Color3.fromRGB(190, 228, 250)
local v5 = Color3.fromRGB(232, 248, 255)
local v6 = Color3.fromRGB(255, 255, 255)
local v7 = CFrame.Angles(0, 3.141592653589793, 0)
local t1 = {}

local function underwater(p1) -- line: 95
    -- upvalues: v6 (copy)
    return {
        LightEmission = 0.25,
        LightInfluence = 0.3,
        Texture = p1,
        Color = ColorSequence.new(v6)
    }
end

local function solid(p2, p3, p4, p5) -- line: 104
    -- upvalues: Kit (copy)
    local v8 = Kit.Block(p3, p2)

    v8.Material = Enum.Material.SmoothPlastic
    v8.Color = p4
    v8.Transparency = 1
    v8.Size = Vector3.new(1, 1, 1)
    v8.Parent = p5

    return v8
end

local function buildWave(p6, p7) -- line: 114
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), Sprites (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy)
    local v9 = math.max(3, Amount(6, p6.Tier))
    local v10 = if p6.Tier < 1 then 2 else 3
    local t2 = {
        Rise = 0,
        Sink = 0,
        Spread = 0,
        Fade = 0,
        Shown = -1,
        OverWater = false,
        ProbeAt = 0,
        Scale = 1,
        SizedAt = 0,
        Segments = table.create(v9),
        Parts = {},
        Frames = {},
        Solid = {},
        Position = p7
    }

    for i = 1, v9 do
        local v11 = (i - 1) / (v9 - 1) * 2 - 1
        local t3 = {
            Across = v11 * 0.5 + Roll(-0.04, 0.04),
            Profile = (1 - math.abs(v11) ^ 1.6 * 0.45) * Roll(0.85, 1.15),
            Length = 1 / v9 * Roll(1.1, 1.35),
            Back = math.abs(v11) ^ 2 * 1.1 + Roll(-0.15, 0.15)
        }

        t3.Yaw = math.rad((Roll(-6, 6)))
        t3.Phase = Roll(0, 6.283185307179586)

        local Folder = p6.Folder
        local WedgePart = Kit.Block("Swell", "WedgePart")

        WedgePart.Material = Enum.Material.SmoothPlastic
        WedgePart.Color = v1
        WedgePart.Transparency = 1
        WedgePart.Size = Vector3.new(1, 1, 1)
        WedgePart.Parent = Folder
        t3.Ramp = WedgePart

        local Folder2 = p6.Folder
        local WedgePart2 = Kit.Block("Face", "WedgePart")

        WedgePart2.Material = Enum.Material.SmoothPlastic
        WedgePart2.Color = v2
        WedgePart2.Transparency = 1
        WedgePart2.Size = Vector3.new(1, 1, 1)
        WedgePart2.Parent = Folder2
        t3.Face = WedgePart2
        t3.Foam = table.create(v10)
        table.insert(t2.Parts, t3.Ramp)
        table.insert(t2.Parts, t3.Face)

        for j = 1, v10 do
            local v13 = if math.random() < 0.3 then v4 else v3
            local Folder = p6.Folder
            local Part = Kit.Block("Foam", "Part")

            Part.Material = Enum.Material.SmoothPlastic
            Part.Color = v13
            Part.Transparency = 1
            Part.Size = Vector3.new(1, 1, 1)
            Part.Parent = Folder
            t3.Foam[j] = {
                Part = Part,
                Along = ((j - 0.5) / v10 - 0.5) * 0.9 + Roll(-0.08, 0.08),
                Forward = Roll(0.05, 0.45),
                Up = Roll(0.8, 1.02),
                Size = Vector3.new(Roll(0.3, 0.55), Roll(0.28, 0.5), Roll(0.3, 0.55)),
                Spin = Roll(2.5, 5),
                Angle = Roll(0, 6.283185307179586),
                Tilt = CFrame.Angles(0, Roll(0, 6.283185307179586), Roll(-0.5, 0.5)),
                Phase = Roll(0, 6.283185307179586)
            }
            table.insert(t2.Parts, Part)
        end

        t2.Segments[i] = t3
    end

    for _, v16 in ipairs(t2.Parts) do
        table.insert(t2.Solid, v16)
    end

    local Crest = Kit.Block("Crest")

    Crest.Transparency = 1
    Crest.Parent = p6.Folder

    local Wake = Kit.Block("Wake")

    Wake.Transparency = 1
    Wake.Parent = p6.Folder
    table.insert(t2.Parts, Crest)
    table.insert(t2.Parts, Wake)
    t2.Crest = Crest
    t2.Wake = Wake
    t2.Spray = Emitter(Crest, With(Kit.Sheet(v5), {
        Enabled = false,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(35, 35),
        Lifetime = NumberRange.new(0.4, 0.7),
        Rate = 30 * p6.Tier
    }))
    t2.Mist = Emitter(Crest, With(Kit.Drop(v5), {
        Enabled = false,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(50, 50),
        Lifetime = NumberRange.new(0.4, 0.8),
        Rate = 26 * p6.Tier
    }))
    t2.Trail = Emitter(Wake, With(Kit.Flat(Sprites.Foam, ColorSequence.new(v3)), {
        LightEmission = 0.15,
        LightInfluence = 0.8,
        Enabled = false,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Lifetime = NumberRange.new(1.2, 1.8),
        RotSpeed = NumberRange.new(-10, 10),
        Transparency = Seq({
            { 0, 1 },
            { 0.15, 0.35 },
            { 0.5, 0.55 },
            { 1, 1 }
        }),
        Rate = 5 * p6.Tier
    }))

    return t2
end

local function sizeWave(p8, p9) -- line: 210
    -- upvalues: Seq (copy)
    p8.SizedAt = p9

    local v17 = (p8.Width or 20) * p9
    local v18 = p9 * 2.6

    for _, v19 in ipairs(p8.Segments) do
        local v20 = v18 * v19.Profile
        local v21 = v19.Length * v17

        v19.Ramp.Size = Vector3.new(v21, v20, 3 * v20)
        v19.Face.Size = Vector3.new(v21 * 0.98, v20, 0.8 * v20)

        for _, v25 in ipairs(v19.Foam) do
            v25.Part.Size = v25.Size * v18
        end
    end

    p8.Crest.Size = Vector3.new(v17 * 0.85, v18 * 0.2, v18 * 0.4)
    p8.Wake.Size = Vector3.new(v17 * 0.8, 0.1, v18)
    p8.Spray.Size = Seq({
        {
            0,
            v18 * 0.25
        },
        {
            0.3,
            v18 * 0.6,
            v18 * 0.15
        },
        {
            1,
            v18 * 0.3
        }
    })
    p8.Spray.Speed = NumberRange.new(v18 * 1.4, v18 * 2.4)
    p8.Spray.Acceleration = Vector3.new(0, v18 * -6, 0)
    p8.Mist.Size = Seq({
        {
            0,
            v18 * 0.1,
            v18 * 0.03
        },
        {
            1,
            v18 * 0.04
        }
    })
    p8.Mist.Speed = NumberRange.new(v18 * 1.5, v18 * 3)
    p8.Mist.Acceleration = Vector3.new(0, v18 * -7, 0)
    p8.Trail.Size = Seq({
        {
            0,
            v18 * 0.5
        },
        {
            0.3,
            v18 * 1,
            v18 * 0.3
        },
        {
            1,
            v18 * 1.3
        }
    })
end

local function placeWave(p10, p11, p12, p13) -- line: 234
    -- upvalues: v7 (copy), sizeWave (copy)
    local v32 = p11.SizedAt <= 0
    local v33 = if not v32 then math.abs(p11.Scale - p11.SizedAt) / p11.SizedAt >= 0.08 else nil

    if v32 or v33 then
        sizeWave(p11, p11.Scale)
    end

    local SizedAt = p11.SizedAt
    local Dir, Right = p10.Dir, p10.Right
    local v35 = (p11.Width or 20) * SizedAt
    local v36 = 2.6 * SizedAt
    local v37 = p11.Rise * p11.Rise * (3 - 2 * p11.Rise)
    local Frames = p11.Frames
    local n1 = 0

    for _, v38 in ipairs(p11.Segments) do
        local v39 = v36 * v38.Profile
        local v41 = math.sin(p12 * 6 + v38.Phase) * 0.05 * v39
        local v42 = (1 - v37) * v39 * 1.05 + p11.Sink * v39 - v41
        local v43 = p11.Position + Right * (v38.Across * v35) - Dir * (v38.Back * v39)
        local v44 = CFrame.lookAt(v43, v43 + Dir) * CFrame.Angles(0, v38.Yaw, 0)
        local v45 = v38.Length * v35

        Frames[n1 + 1] = v44 * CFrame.new(0, v39 * 0.5 - v42, 3 * v39 * 0.5) * v7
        Frames[n1 + 2] = v44 * CFrame.new(0, v39 * 0.5 - v42, -0.8 * v39 * 0.5)
        n1 += 2

        local v46 = n1

        for _, v47 in ipairs(v38.Foam) do
            v47.Angle += v47.Spin * p13

            local v49 = math.sin(p12 * 6 * 1.7 + v47.Phase) * 0.05 * v36

            v46 += 1
            n1 = v46
            Frames[v46] = v44 * CFrame.new(v47.Along * v45, v39 * v47.Up - v42 + v49, -(v47.Forward + p11.Spread) * v39) * CFrame.Angles(-v47.Angle, 0, 0) * v47.Tilt
        end
    end

    local v50 = CFrame.lookAt(p11.Position, p11.Position + Dir)

    Frames[n1 + 1] = v50 * CFrame.new(0, v36 * (0.9 * v37 - p11.Sink), 0)
    Frames[n1 + 2] = v50 * CFrame.new(0, 0.05, 3 * v36 * 0.6)
    workspace:BulkMoveTo(p11.Parts, Frames, Enum.BulkMoveMode.FireCFrameChanged)

    local v52 = 1 - math.clamp(v37 * 3, 0, 1) * (1 - p11.Fade)

    if math.abs(v52 - p11.Shown) > 0.01 then
        p11.Shown = v52

        for _, v54 in ipairs(p11.Solid) do
            v54.Transparency = v52
        end
    end
end

function t1.Charge(p14, p15) -- line: 278
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), v5 (copy)
    local AbilityGather = Kit.Block("AbilityGather")

    AbilityGather.Transparency = 1
    AbilityGather.Size = Vector3.new(14, 5, 14)
    AbilityGather.CFrame = CFrame.new(p15.Ground + Vector3.new(0, 2.5, 0))
    AbilityGather.Parent = p15.Folder
    Kit.Live(p15, Emitter(AbilityGather, With(Kit.Drop(v5), {
        Acceleration = Vector3.new(0, 9, 0),
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
        SpreadAngle = Vector2.new(12, 12),
        Rate = 34 * p15.Tier,
        Lifetime = NumberRange.new(0.5, 0.75),
        Speed = NumberRange.new(7, 12),
        Size = Seq({
            { 0, 0 },
            { 0.2, 0.34, 0.1 },
            { 1, 0.1 }
        })
    })))
    Kit.Live(p15, Emitter(AbilityGather, With(Kit.Sheet(v5), {
        Acceleration = Vector3.new(0, 6, 0),
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
        SpreadAngle = Vector2.new(8, 8),
        Rate = 12 * p15.Tier,
        Lifetime = NumberRange.new(0.5, 0.7),
        Speed = NumberRange.new(8, 11),
        Size = Seq({
            { 0, 0.4 },
            { 0.4, 1.5, 0.4 },
            { 1, 0.5 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.25, 0.15 },
            { 1, 1 }
        })
    })))

    local _, v55 = Kit.Host("AbilityGatherFloor", CFrame.new(p15.Ground + Vector3.new(0, 0.08, 0)), Vector3.new(1, 1, 1), nil, p15.Folder)

    Kit.Live(p15, Emitter(v55, With(Kit.Ripple(v5), {
        Rate = 1.6,
        Lifetime = NumberRange.new(0.9),
        Size = Seq({
            { 0, 12 },
            { 1, 2 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.35, 0.4 },
            { 0.8, 0.5 },
            { 1, 1 }
        })
    }))):Emit(1)

    local v56 = p15.Line or p15.Root

    Kit.Live(p15, Emitter(v56, With(Kit.Drop(v5), {
        Acceleration = Vector3.new(0, -40, 0),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Rate = 12 * p15.Tier,
        Lifetime = NumberRange.new(0.4, 0.7),
        Speed = NumberRange.new(0.5, 2),
        Size = Seq({
            { 0, 0.22, 0.06 },
            { 1, 0.08 }
        })
    })))
    Kit.PlayAt(p14, "U9WaterRush", p15.Ground, 0.16, 1.2)
end

function t1.Flight(_, p17) -- line: 327
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), v5 (copy), buildWave (copy)
    local v57 = Emitter(p17.Att, With(Kit.Drop(v5), {
        Lifetime = NumberRange.new(0.35, 0.6),
        Rate = 12 * p17.Tier
    }))

    p17.Emitters = { v57 }
    table.insert(p17.Sized, function(p18, p19) -- line: 333
        -- upvalues: v57 (copy), Seq (copy)
        v57.Size = Seq({
            {
                0,
                p19 * 0.3,
                p19 * 0.1
            },
            {
                1,
                p19 * 0.1
            }
        })
        v57.Speed = NumberRange.new(p18 * 2, p18 * 6)
        v57.Acceleration = Vector3.new(0, p18 * -30, 0)
    end)

    local BaitPosition = p17.Bait.Position

    p17.Wave = buildWave(p17, (Vector3.new(BaitPosition.X, p17.SurfaceY, BaitPosition.Z)))
end

local function crash(p20, p21, p22) -- line: 342
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), Sprites (copy), v6 (copy)
    p20.Cinematic.Sub.Effects:Splash(p22, 2.4, p21.Dir, 0.4886921905584123)

    local v60 = p22 - Vector3.new(0, 2.5, 0)
    local v61 = Kit.Host("AbilitySurge", CFrame.lookAt(v60, v60 + p21.Dir), Vector3.new(10, 5, 8), 2.5)

    Emitter(v61, With({
        LightEmission = 0.25,
        LightInfluence = 0.3,
        Texture = Sprites.WaterSheet,
        Color = ColorSequence.new(v6)
    }, {
        Drag = 1.6,
        Acceleration = Vector3.new(0, 3, 0),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Front,
        SpreadAngle = Vector2.new(22, 14),
        Lifetime = NumberRange.new(0.7, 1.2),
        Speed = NumberRange.new(34, 58),
        Size = Seq({
            { 0, 0.6 },
            { 0.3, 2.4, 0.7 },
            { 1, 1.2 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.15, 0.2 },
            { 0.6, 0.45 },
            { 1, 1 }
        })
    })):Emit(Amount(20, p21.Tier))
    Emitter(v61, With({
        LightEmission = 0.25,
        LightInfluence = 0.3,
        Texture = TEX.Bubble,
        Color = ColorSequence.new(v6)
    }, {
        Drag = 1.8,
        Acceleration = Vector3.new(0, 7, 0),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Front,
        SpreadAngle = Vector2.new(28, 20),
        Lifetime = NumberRange.new(0.9, 1.6),
        Speed = NumberRange.new(18, 46),
        Size = Seq({
            { 0, 0.2 },
            { 0.3, 0.7, 0.3 },
            { 1, 0.3 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.1, 0.15 },
            { 0.7, 0.4 },
            { 1, 1 }
        })
    })):Emit(Amount(34, p21.Tier))
    Emitter(v61, With({
        LightEmission = 0.25,
        LightInfluence = 0.3,
        Texture = TEX.Bubble,
        Color = ColorSequence.new(v6)
    }, {
        Drag = 3,
        Acceleration = Vector3.new(0, 10, 0),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Bottom,
        SpreadAngle = Vector2.new(30, 30),
        Lifetime = NumberRange.new(0.8, 1.4),
        Speed = NumberRange.new(16, 30),
        Size = Seq({
            { 0, 0.2 },
            { 0.3, 0.6, 0.25 },
            { 1, 0.25 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.1, 0.15 },
            { 0.7, 0.4 },
            { 1, 1 }
        })
    })):Emit(Amount(26, p21.Tier))
    Emitter(v61, With({
        LightEmission = 0.25,
        LightInfluence = 0.3,
        Texture = Sprites.SoftBall,
        Color = ColorSequence.new(v6)
    }, {
        Drag = 2.5,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Bottom,
        SpreadAngle = Vector2.new(35, 35),
        Lifetime = NumberRange.new(0.8, 1.1),
        Speed = NumberRange.new(8, 14),
        Size = Seq({
            { 0, 2.5 },
            { 1, 6 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.15, 0.55 },
            { 1, 1 }
        })
    })):Emit(Amount(8, p21.Tier))
    Kit.PlayAt(p20, "U9WaterSurge", p22, 0.3, 1)
end

function t1.Step(p23, p24, p25, p26) -- line: 397
    -- upvalues: Sea (copy), placeWave (copy), crash (copy)
    local Wave = p24.Wave

    if Wave and not Wave.Done then
        local Crash = Wave.Crash

        if Crash then
            local v63 = math.clamp((p26 - Crash.Start) / 0.8, 0, 1)

            Wave.Position = Crash.From:Lerp(Crash.To, 1 - (1 - v63) * (1 - v63))
            Wave.Rise = math.min(Wave.Rise + p25 / 0.55, 1)

            if v63 < 0.3 then
                Wave.Sink = math.sin(v63 / 0.3 * 3.141592653589793 * 0.5) * -0.15
            else
                if not Crash.Broke then
                    Crash.Broke = true
                    Wave.Spray.Enabled = false
                    Wave.Mist.Enabled = false
                    Wave.Trail.Enabled = false
                    crash(p23, p24, Crash.At)
                end

                local v66 = (v63 - 0.3) / 0.7

                Wave.Sink = v66 * v66 * 1.3 + -0.15
                Wave.Spread = v66 * 1.2
                Wave.Fade = v66 * v66
            end

            placeWave(p24, Wave, p26, p25)

            if v63 >= 1 then
                Wave.Done = true
            end
        else
            Wave.Scale = math.clamp(p23.Cinematic.Sub.ThrowCamera.ZoomScale or 1, 1, 16)

            local BaitPosition = p24.Bait.Position
            local v68 = Vector3.new(BaitPosition.X, p24.SurfaceY, BaitPosition.Z) - p24.Dir * (1.56 * Wave.Scale)

            Wave.Position = Wave.Position:Lerp(v68, 1 - math.exp(-p25 * 9))

            if Wave.ProbeAt <= p26 then
                Wave.ProbeAt = p26 + 0.1
                Wave.OverWater = Sea.SurfaceAt(Wave.Position) ~= nil
            end

            local v70 = p25 / 0.55
            local Rise = Wave.Rise

            if not Wave.OverWater then
                v70 = -v70
            end

            Wave.Rise = math.clamp(Rise + v70, 0, 1)

            local v72 = Wave.Rise > 0.6

            if Wave.Spray.Enabled ~= v72 then
                Wave.Spray.Enabled = v72
                Wave.Mist.Enabled = v72
                Wave.Trail.Enabled = v72
            end

            placeWave(p24, Wave, p26, p25)
        end
    end
end

function t1.Land(_, p28, p29) -- line: 447
    local Wave = p28.Wave

    if not Wave then
        return
    end

    local v73 = 2.6 * Wave.Scale

    if Wave.Rise <= 0.05 then
        Wave.Position = p29 - p28.Dir * (0.6 * v73)
    end

    Wave.Crash = {
        Broke = false,
        Start = os.clock(),
        From = Wave.Position,
        To = p29 + p28.Dir * (0.5 * v73),
        At = p29
    }
end

function t1.Payoff(p30, p31) -- line: 465
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), Sprites (copy), v6 (copy)
    local v74 = p30.Cinematic.HangPoint or p31.Bait.Position
    local v75 = Kit.Host("AbilityPull", CFrame.new(v74), Vector3.new(40, 40, 40), 1.6, p31.Folder)
    local v76 = Emitter(v75, With({
        LightEmission = 0.25,
        LightInfluence = 0.3,
        Texture = Sprites.WaterSheet,
        Color = ColorSequence.new(v6)
    }, {
        Drag = 1,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
        SpreadAngle = Vector2.new(6, 6),
        Lifetime = NumberRange.new(0.5, 0.7),
        Speed = NumberRange.new(26, 36),
        Size = Seq({
            { 0, 0.3 },
            { 0.3, 1.8, 0.5 },
            { 1, 0.4 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.25, 0.25 },
            { 1, 1 }
        })
    }))
    local v77 = Emitter(v75, With({
        LightEmission = 0.25,
        LightInfluence = 0.3,
        Texture = TEX.Bubble,
        Color = ColorSequence.new(v6)
    }, {
        Drag = 1,
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
        SpreadAngle = Vector2.new(14, 14),
        Lifetime = NumberRange.new(0.6, 0.9),
        Speed = NumberRange.new(16, 24),
        Size = Seq({
            { 0, 0.15 },
            { 0.5, 0.5, 0.15 },
            { 1, 0.1 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.2, 0.2 },
            { 1, 1 }
        })
    }))

    v76:Emit(Amount(28, p31.Tier))
    v77:Emit(Amount(20, p31.Tier))
    task.delay(0.35, function() -- line: 493
        -- upvalues: p30 (copy), p31 (copy), v75 (copy), v76 (copy), v77 (copy), Amount (copy)
        if p30.CastRun == p31 and v75.Parent then
            v76:Emit(Amount(16.8, p31.Tier))
            v77:Emit(Amount(12, p31.Tier))
        end
    end)
end

function t1.Reveal(p32) -- line: 502
    -- upvalues: RunService (copy), Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), v5 (copy), buildWave (copy), placeWave (copy)
    local v78 = -p32.Back
    local t5 = {
        Folder = p32.Folder,
        Tier = p32.Tier,
        Dir = v78,
        Right = v78:Cross((Vector3.new(0, 1, 0))).Unit
    }
    local v79 = Vector3.new(p32.Ground.X, p32.FloorY, p32.Ground.Z)
    local v80 = v79 + p32.Back * 7
    local v81 = v79 + p32.Back * 2.5
    local v82 = buildWave(t5, v80)

    v82.Width = 5
    v82.Scale = 2 * p32.Scale

    local v83 = if p32.Short then 0.57 else 0.95
    local elapsed = os.clock()
    local v84 = false

    v82.Spray.Enabled = true
    v82.Mist.Enabled = true

    local connection

    connection = RunService.Heartbeat:Connect(function(p33) -- line: 517
        -- upvalues: p32 (copy), t5 (copy), v80 (copy), v81 (copy), v82 (copy), elapsed (copy), v84 (ref), connection (ref), v83 (copy), Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), v5 (copy), placeWave (copy)
        local elapsed2 = os.clock()
        local v86 = math.clamp((elapsed2 - elapsed) / v83, 0, 1)

        if not p32.Alive() or not v82.Crest.Parent then
            connection:Disconnect()

            return
        end

        v82.Position = v80:Lerp(v81, 1 - (1 - v86) * (1 - v86))
        v82.Rise = math.clamp(v86 * v83 / 0.3, 0, 1)

        if v86 >= 0.6 then
            if not v84 then
                v84 = true
                v82.Spray.Enabled = false
                v82.Mist.Enabled = false

                local _, v88 = Kit.Host("Crown", CFrame.new(p32.Ground + Vector3.new(0, 0.2, 0)), Vector3.new(1, 1, 1), nil, p32.Folder)

                Emitter(v88, With(Kit.Sheet(v5), {
                    EmissionDirection = Enum.NormalId.Top,
                    SpreadAngle = Vector2.new(40, 40),
                    Lifetime = NumberRange.new(0.5, 0.8),
                    Speed = NumberRange.new(16, 26),
                    Size = Seq({
                        { 0, 0.5 },
                        { 0.3, 1.5, 0.4 },
                        { 1, 0.6 }
                    })
                })):Emit(Amount(14, p32.Tier))
                Emitter(v88, With(Kit.Drop(v5), {
                    Acceleration = Vector3.new(0, -60, 0),
                    EmissionDirection = Enum.NormalId.Top,
                    SpreadAngle = Vector2.new(60, 60),
                    Lifetime = NumberRange.new(0.5, 0.9),
                    Speed = NumberRange.new(12, 24),
                    Size = Seq({
                        { 0, 0.3, 0.1 },
                        { 1, 0.1 }
                    })
                })):Emit(Amount(22, p32.Tier))
                p32.Play("U9WaterSurge", 0.16, 1)
            end

            local v89 = (v86 - 0.6) / 0.4

            v82.Sink = v89 * v89 * 1.3
            v82.Spread = v89 * 1.2
            v82.Fade = v89 * v89
        end

        placeWave(t5, v82, elapsed2, p33)

        if v86 >= 1 then
            connection:Disconnect()

            for _, v90 in ipairs(v82.Solid) do
                v90:Destroy()
            end
        end
    end)
end

return t1
