-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local Lighting = game:GetService("Lighting")
local ContentProvider = game:GetService("ContentProvider")
local Players = game:GetService("Players")
local BossEventConfig = require(ReplicatedStorage.Shared.Config.BossEventConfig)
local PrefabFolder = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder)
local SFXFolder = require(ReplicatedStorage.Shared.Utils.Common.SFXFolder)
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local Time = require(ReplicatedStorage.Shared.Modules.Time)
local lerp = math.lerp
local Sequence = require(ReplicatedStorage.Shared.Modules.VFX.Procedural).Sequence
local t1 = {
    Views = {},
    Primed = false,
    SilentNext = {},
    Warm = {},
    SoundsWarm = false,
    RaisedFor = {},
    Held = {},
    Unseen = {},
    Choreography = require(script:WaitForChild("Choreography")),
    KrakenShow = require(script:WaitForChild("KrakenShow")),
    Arrivals = require(script:WaitForChild("Arrivals"))
}
local _ = {
    BreachSuffix = "Breach",
    RumbleSuffix = "Rumble",
    FarSuffix = "Far",
    FarRoarSpeed = 1,
    FarNoticeSpeed = 1.1,
    FarSinkSpeed = 0.85,
    RoarSpeed = 0.85,
    NoticeRoarSpeed = 1.2,
    NoticeRoarGain = 0.7,
    SinkRoarSpeed = 0.72,
    SinkRoarGain = 0.9,
    RoarGap = 180,
    LungeHitSpeed = 0.75,
    LungeHitGain = 1.1
}
local t2 = {
    SwellPulses = 3,
    GlowAt = 0.35,
    GlowTime = 1.6,
    FlareDeg = 3,
    ApexGlow = 1.9,
    RoarAt = 0.9,
    PulseSaturation = 0.15,
    PulseIn = 0.35,
    PulseOut = 1.8,
    PulseColor = Color3.fromRGB(198, 172, 255)
}
local _ = {
    FirstGap = 6,
    GapMin = 14,
    GapMax = 26,
    RoarShare = 0.3,
    ArmRelaxRate = 3
}
local _ = {
    LiftDeg = 5,
    LiftTime = 1.7,
    HoldTime = 0.3,
    DropTime = 0.45,
    RecoverTime = 1.6,
    Dip = 14,
    MaxDropDeg = 28,
    FxScale = 0.45
}
local _ = {
    Time = 2.8,
    RiseShare = 0.4,
    Lift = 10,
    LeanDeg = 4,
    CurlDeg = 4,
    Glow = 1.8
}
local _ = {
    CastRush = 3,
    HandoverTime = 0.8,
    MinChase = 1.5
}
local _ = {
    At = 1,
    Rate = 3
}
local _ = {
    Bubbles = 40,
    Size = 8
}
local _ = {
    Offset = Vector3.new(60000, -200, 0),
    Boot = 8,
    Again = 4
}
local _ = {
    Bubbles = 70,
    Streaks = 18
}
local v1 = Color3.fromRGB(128, 100, 170)
local v2 = Color3.fromRGB(44, 28, 92)
local v3 = Color3.fromRGB(236, 250, 255)
local v4 = Color3.fromRGB(214, 244, 255)
local v5 = Color3.new(1, 1, 1)
local t3 = {
    Breach = {
        Column = 60,
        Droplets = 220,
        Streaks = 50,
        Mist = 14,
        Rings = true,
        Echo = true,
        Sound = true,
        Hit = true,
        Pulse = true
    },
    Clear = {
        Curtain = 180
    },
    Plunge = {
        Column = 28,
        Droplets = 110,
        Streaks = 22,
        Mist = 8,
        Rings = true,
        Sound = true
    },
    Close = {
        Droplets = 40,
        Mist = 6,
        Rings = true
    },
    Dive = {
        Column = 22,
        Droplets = 90,
        Streaks = 20,
        Mist = 4,
        Rings = true,
        Sound = true
    },
    Slap = {
        Column = 14,
        Droplets = 70,
        Streaks = 18,
        Mist = 3,
        Rings = true,
        Echo = true,
        Sound = true,
        Speed = 0.7,
        Gain = 1.6
    },
    Peek = {
        Droplets = 50,
        Mist = 6,
        Rings = true
    },
    Crash = {
        Column = 90,
        Droplets = 320,
        Streaks = 80,
        Mist = 22,
        Rings = true,
        Echo = true,
        Sound = true,
        Speed = 0.38,
        Gain = 2.8
    },
    Veil = {
        Droplets = 70,
        Mist = 10,
        Curtain = 120,
        Rings = true
    },
    Dome = {
        Droplets = 120,
        Mist = 12,
        Curtain = 90,
        Rings = true,
        Sound = true,
        Speed = 0.32,
        Gain = 2.2
    },
    Erupt = {
        Column = 95,
        Droplets = 340,
        Streaks = 90,
        Mist = 24,
        Curtain = 220,
        Rings = true,
        Echo = true,
        Sound = true,
        Hit = true,
        Pulse = true,
        Speed = 0.36,
        Gain = 2.8
    },
    Surge = {
        Column = 45,
        Droplets = 170,
        Streaks = 40,
        Mist = 10,
        Curtain = 120,
        Rings = true,
        Sound = true,
        Speed = 0.42,
        Gain = 2
    }
}

local function ease(p1, p2, p3) -- line: 254
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p1, 0, 1), p2, p3)
end

local function approach(p4, p5, p6, p7) -- line: 258
    return p4 + (p5 - p4) * (1 - math.exp(-p6 * p7))
end

local function clampMagnitude(p8, p9) -- line: 262
    local Magnitude = p8.Magnitude

    if not (p9 < Magnitude and Magnitude > 1E-06) then
        return p8
    end

    return p8 * (p9 / Magnitude)
end

local function ghostPart(p10, p11, p12, p13) -- line: 270
    local Part = Instance.new("Part")

    Part.Name = p10
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = p11
    Part.Position = p12
    Part.Parent = p13

    return Part
end

local function emitter(p14, p15) -- line: 285
    -- upvalues: v3 (copy)
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.Color = ColorSequence.new(v3)

    for v8, v9 in pairs(p15) do
        if v8 == "Color" and typeof(v9) == "Color3" then
            ParticleEmitter.Color = ColorSequence.new(v9)
        else
            ParticleEmitter[v8] = v9
        end
    end

    ParticleEmitter.Parent = p14

    return ParticleEmitter
end

local function armTipY(p16, p17, p18) -- line: 304
    local v10 = CFrame.identity
    local v11 = math.rad(p18)

    for _, v12 in ipairs(p17.Joints) do
        v10 = v10 * v12.To * CFrame.fromAxisAngle(p17.CurlAxis, v11) * v12.From
    end

    local v13 = p17.Segments[#p17.Joints]
    local v14 = if not (v13 and v13[1]) then CFrame.identity else p16.Rest[v13[1]]

    return (p16.Root * v10 * v14).Position.Y
end

local function solveSlapCurl(p19, p20, p21) -- line: 315
    -- upvalues: armTipY (copy)
    if p21 < armTipY(p19, p20, -28 * p20.LiftSign) then
        return nil
    end

    local n1 = -28
    local n2 = 0

    for _ = 1, 24 do
        local v15 = (n1 + n2) / 2

        if p21 < armTipY(p19, p20, v15 * p20.LiftSign) then
            n2 = v15
        else
            n1 = v15
        end
    end

    return (n1 + n2) / 2
end

local function waterSurfaceY() -- line: 331
    local Water = workspace:FindFirstChild("Water")
    local Water2 = Water and Water:FindFirstChild("Water")

    if Water2 then
        local n3 = (-1e999)

        for _, descendant in ipairs(Water2:GetDescendants()) do
            if descendant:IsA("BasePart") then
                n3 = math.max(n3, descendant.Position.Y + descendant.Size.Y / 2)
            end
        end

        if n3 > (-1e999) then
            return n3
        end
    end

    return 15.55
end

function t1.BuildRig(_, p23) -- line: 347
    local Pivot = p23:GetPivot()
    local t4 = {
        Root = Pivot,
        Parts = {},
        Rest = {},
        Body = {},
        Arms = {},
        Glow = {},
        Fade = {},
        EyeYs = {}
    }
    local t5 = {}
    local n4 = (-1e999)
    local n5 = 1e999
    local v17 = Vector3.new(0, 0, 0)
    local n6 = 0

    for _, descendant in ipairs(p23:GetDescendants()) do
        if descendant:IsA("BasePart") then
            table.insert(t4.Parts, descendant)

            local v18 = #t4.Parts
            local v19 = Pivot:ToObjectSpace(descendant.CFrame)

            t4.Rest[v18] = v19

            if descendant.Material == Enum.Material.Neon then
                table.insert(t4.Glow, {
                    Part = descendant,
                    Color = descendant.Color,
                    Dim = descendant.Color:Lerp(Color3.new(), 0.85),
                    Eye = string.sub(descendant.Name, 1, 3) == "Eye"
                })

                if string.sub(descendant.Name, 1, 3) == "Eye" then
                    table.insert(t4.EyeYs, v19.Y)
                    t4.EyePart = t4.EyePart or descendant
                end
            else
                table.insert(t4.Fade, {
                    descendant,
                    descendant.Transparency
                })

                for _, child in ipairs(descendant:GetChildren()) do
                    if child:IsA("Texture") then
                        table.insert(t4.Fade, {
                            child,
                            child.Transparency
                        })
                    end
                end
            end

            local v20, v21 = string.match(descendant.Name, "^Arm(%d+)%a+(%d+)$")

            if v20 then
                local v22 = tonumber(v20)
                local v23 = t5[v22] or {
                    Members = {},
                    Joints = {}
                }

                t5[v22] = v23
                table.insert(v23.Members, {
                    Index = v18,
                    Segment = tonumber(v21)
                })

                if string.match(descendant.Name, "^Arm%d+Segment%d+$") then
                    local Joint = descendant:FindFirstChild("Joint")
                    local v24 = (descendant.Size.Z - descendant.Size.X * 0.22) / 2
                    local Joints = v23.Joints
                    local v25 = tonumber(v21)

                    if Joint and Joint:IsA("Attachment") then
                        Joints[v25] = Pivot:PointToObjectSpace(Joint.WorldPosition)
                    else
                        Joints[v25] = v19:PointToWorldSpace((Vector3.new(0, 0, v24)))
                    end
                end
            else
                table.insert(t4.Body, v18)

                local v28 = (math.abs(v19.RightVector.Y) * descendant.Size.X + math.abs(v19.UpVector.Y) * descendant.Size.Y + math.abs(v19.LookVector.Y) * descendant.Size.Z) / 2

                n4 = math.max(n4, v19.Y + v28)
                n5 = math.min(n5, v19.Y - v28)
                v17 += v19.Position
                n6 += 1
            end
        end
    end

    local v31 = p23.PrimaryPart and p23.PrimaryPart:FindFirstChild("Center")
    local v32 = if not (v31 and v31:IsA("Attachment")) then v17 / math.max(n6, 1) else Pivot:PointToObjectSpace(v31.WorldPosition)
    local v33 = Random.new()

    for v34, v35 in pairs(t5) do
        local v36 = v35.Joints[1]

        v36 = v36 and Vector3.new(v36.X - v32.X, 0, v36.Z - v32.Z)

        if not v36 or v36.Magnitude < 0.001 then
            for _, v43 in ipairs(v35.Members) do
                table.insert(t4.Body, v43.Index)
            end
        else
            local t10 = {
                Arm = v34,
                Joints = {},
                Segments = {},
                CurlAxis = v36.Unit:Cross((Vector3.new(0, 1, 0))),
                Phase = v33:NextNumber(0, 6.283185307179586),
                Speed = v33:NextNumber(0.85, 1.15)
            }
            local n7 = 1

            while v35.Joints[n7] do
                local v40 = v35.Joints[n7]

                t10.Joints[n7] = {
                    To = CFrame.new(v40),
                    From = CFrame.new(-v40)
                }
                t10.Segments[n7] = {}
                n7 += 1
            end

            for _, v41 in ipairs(v35.Members) do
                local v42 = t10.Segments[v41.Segment]

                if v42 then
                    table.insert(v42, v41.Index)
                else
                    table.insert(t4.Body, v41.Index)
                end
            end

            table.insert(t4.Arms, t10)
        end
    end

    local v44 = Pivot:PointToWorldSpace(v32)

    t4.Center = Vector3.new(v44.X, 0, v44.Z)
    t4.TopY = Pivot.Y + n4
    t4.BaseY = Pivot.Y + n5
    t4.Lean = CFrame.new(v32.X, n5, v32.Z)
    t4.LeanInverse = t4.Lean:Inverse()

    local n8 = 0

    for _, v45 in ipairs(t4.EyeYs) do
        n8 += v45
    end

    t4.EyeDrop = if #t4.EyeYs > 0 then -(n8 / #t4.EyeYs) else 0

    return t4
end

function t1.ApplyFade(_, p25, p26) -- line: 473
    -- upvalues: lerp (copy)
    local v46 = math.clamp(p26, 0, 1)

    if not (p25.Fade and math.abs(p25.Fade - v46) < 0.002) then
        for _, v49 in ipairs(p25.Rig.Fade) do
            v49[1].Transparency = lerp(1, v49[2], v46)
        end

        p25.Fade = v46
    end
end

function t1.FadeByDepth(p27, p28, p29) -- line: 484
    p27:ApplyFade(p28, 1 - (p28.WaterY - (p28.Rig.TopY + p29)) / 50)
end

function t1.SetScale(_, p31, p32) -- line: 489
    p31.Scale = p32
    p31.Model:ScaleTo(p31.BaseScale * p32)
end

local function splashSet(p33, p34) -- line: 494
    -- upvalues: Sequence (copy), v3 (copy), v4 (copy), emitter (copy)
    local v52 = math.sqrt(p34)

    return {
        Column = emitter(p33, {
            Enabled = false,
            Texture = "rbxasset://textures/particles/smoke_main.dds",
            Acceleration = Vector3.new(0, -70, 0),
            Drag = 0.6,
            Color = v4,
            Lifetime = NumberRange.new(1.6, 2.4),
            Speed = NumberRange.new(v52 * 90, v52 * 150),
            SpreadAngle = Vector2.new(18, 18),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-30, 30),
            Size = Sequence({
                {
                    0,
                    p34 * 18
                },
                {
                    0.4,
                    p34 * 40
                },
                {
                    1,
                    p34 * 56
                }
            }),
            Transparency = Sequence({
                { 0, 0.3 },
                { 0.6, 0.6 },
                { 1, 1 }
            })
        }),
        Droplets = emitter(p33, {
            Enabled = false,
            Texture = "rbxassetid://16865903588",
            Acceleration = Vector3.new(0, -90, 0),
            Drag = 0.4,
            Color = v4,
            Lifetime = NumberRange.new(1.4, 2.4),
            Speed = NumberRange.new(v52 * 70, v52 * 130),
            SpreadAngle = Vector2.new(35, 35),
            Size = Sequence({
                {
                    0,
                    p34 * 4
                },
                {
                    1,
                    p34 * 2
                }
            }),
            Transparency = Sequence({
                { 0, 0.1 },
                { 0.8, 0.3 },
                { 1, 1 }
            })
        }),
        Streaks = emitter(p33, {
            Enabled = false,
            Texture = "rbxassetid://10439119562",
            Acceleration = Vector3.new(0, -50, 0),
            Drag = 1.8,
            Color = v3,
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Lifetime = NumberRange.new(0.6, 1),
            Speed = NumberRange.new(v52 * 110, v52 * 180),
            SpreadAngle = Vector2.new(30, 30),
            Size = Sequence({
                {
                    0,
                    p34 * 18
                },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0.2 },
                { 1, 1 }
            })
        }),
        Mist = emitter(p33, {
            Enabled = false,
            Texture = "rbxasset://textures/particles/smoke_main.dds",
            Acceleration = Vector3.new(0, -4, 0),
            Drag = 0.8,
            Lifetime = NumberRange.new(2.5, 3.5),
            Speed = NumberRange.new(v52 * 8, v52 * 18),
            SpreadAngle = Vector2.new(60, 60),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-10, 10),
            Size = Sequence({
                {
                    0,
                    p34 * 50
                },
                {
                    1,
                    p34 * 120
                }
            }),
            Transparency = Sequence({
                { 0, 0.55 },
                { 0.3, 0.7 },
                { 1, 1 }
            })
        }),
        Ring = emitter(p33, {
            Enabled = false,
            Texture = "rbxassetid://10176632695",
            Lifetime = NumberRange.new(1.8),
            Speed = NumberRange.new(0.25),
            SpreadAngle = Vector2.new(0, 0),
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Size = Sequence({
                {
                    0,
                    p34 * 70
                },
                {
                    1,
                    p34 * 560
                }
            }),
            Transparency = Sequence({
                { 0, 0.25 },
                { 0.6, 0.55 },
                { 1, 1 }
            })
        }),
        Echo = emitter(p33, {
            Enabled = false,
            Texture = "rbxassetid://10176632695",
            Lifetime = NumberRange.new(1.4),
            Speed = NumberRange.new(0.25),
            SpreadAngle = Vector2.new(0, 0),
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Size = Sequence({
                {
                    0,
                    p34 * 40
                },
                {
                    1,
                    p34 * 360
                }
            }),
            Transparency = Sequence({
                { 0, 0.3 },
                { 0.6, 0.6 },
                { 1, 1 }
            })
        })
    }
end

function t1.BuildFX(_, p36) -- line: 579
    -- upvalues: Sequence (copy), v3 (copy), v4 (copy), emitter (copy), splashSet (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = "BossEventFX_" .. p36.Name

    local Center = p36.Rig.Center
    local WaterY = p36.WaterY
    local v54 = Vector3.new(Center.X, WaterY + 0.5, Center.Z)
    local Part = Instance.new("Part")

    Part.Name = "Surface"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(190, 1, 190)
    Part.Position = v54
    Part.Parent = Folder

    local v56 = Vector3.new(Center.X, WaterY + 0.5, Center.Z)
    local Part2 = Instance.new("Part")

    Part2.Name = "Splash"
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Transparency = 1
    Part2.Size = Vector3.new(120, 1, 120)
    Part2.Position = v56
    Part2.Parent = Folder

    local v58 = Vector3.new(Center.X, WaterY + 55, Center.Z)
    local Part3 = Instance.new("Part")

    Part3.Name = "Curtain"
    Part3.Anchored = true
    Part3.CanCollide = false
    Part3.CanQuery = false
    Part3.CanTouch = false
    Part3.CastShadow = false
    Part3.Transparency = 1
    Part3.Size = Vector3.new(150, 100, 150)
    Part3.Position = v58
    Part3.Parent = Folder

    local v60 = Vector3.new(Center.X, WaterY + 0.5, Center.Z)
    local Part4 = Instance.new("Part")

    Part4.Name = "Slap"
    Part4.Anchored = true
    Part4.CanCollide = false
    Part4.CanQuery = false
    Part4.CanTouch = false
    Part4.CastShadow = false
    Part4.Transparency = 1
    Part4.Size = Vector3.new(2, 1, 2)
    Part4.Position = v60
    Part4.Parent = Folder

    local v61 = Vector3.new(Center.X, WaterY, Center.Z)
    local Part5 = Instance.new("Part")

    Part5.Name = "Breath"
    Part5.Anchored = true
    Part5.CanCollide = false
    Part5.CanQuery = false
    Part5.CanTouch = false
    Part5.CastShadow = false
    Part5.Transparency = 1
    Part5.Size = Vector3.new(6, 6, 6)
    Part5.Position = v61
    Part5.Parent = Folder

    local v62 = Vector3.new(Center.X, WaterY, Center.Z)
    local Part6 = Instance.new("Part")

    Part6.Name = "Lunge"
    Part6.Anchored = true
    Part6.CanCollide = false
    Part6.CanQuery = false
    Part6.CanTouch = false
    Part6.CastShadow = false
    Part6.Transparency = 1
    Part6.Size = Vector3.new(2, 2, 2)
    Part6.Position = v62
    Part6.Parent = Folder

    local t11 = {
        Folder = Folder,
        Surface = Part,
        SplashPart = Part2,
        CurtainPart = Part3,
        SlapPart = Part4,
        BreathPart = Part5,
        LungePart = Part6,
        Splash = splashSet(Part2, 1),
        Slap = splashSet(Part4, 0.45),
        Bubbles = emitter(Part, {
            Texture = "rbxassetid://77024587778878",
            Acceleration = Vector3.new(0, 8, 0),
            Color = v4,
            Lifetime = NumberRange.new(0.9, 1.6),
            Speed = NumberRange.new(6, 14),
            SpreadAngle = Vector2.new(12, 12),
            Size = Sequence({
                { 0, 2 },
                { 0.5, 5 },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0.35 },
                { 0.7, 0.5 },
                { 1, 1 }
            })
        }),
        Foam = emitter(Part, {
            Texture = "rbxasset://textures/particles/smoke_main.dds",
            Lifetime = NumberRange.new(2, 3.2),
            Speed = NumberRange.new(1, 4),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-15, 15),
            Size = Sequence({
                { 0, 16 },
                { 1, 38 }
            }),
            Transparency = Sequence({
                { 0, 1 },
                { 0.2, 0.72 },
                { 1, 1 }
            })
        }),
        Swell = emitter(Part, {
            Enabled = false,
            Texture = "rbxassetid://10176632695",
            Lifetime = NumberRange.new(2.2),
            Speed = NumberRange.new(0.25),
            SpreadAngle = Vector2.new(0, 0),
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Size = Sequence({
                { 0, 30 },
                { 1, 420 }
            }),
            Transparency = Sequence({
                { 0, 0.55 },
                { 0.5, 0.75 },
                { 1, 1 }
            })
        }),
        Spray = emitter(Part, {
            LockedToPart = false,
            Texture = "rbxassetid://16865903588",
            Acceleration = Vector3.new(0, -110, 0),
            Color = v4,
            Lifetime = NumberRange.new(0.7, 1.2),
            Speed = NumberRange.new(30, 70),
            SpreadAngle = Vector2.new(40, 40),
            Size = Sequence({
                { 0, 3 },
                { 1, 1.5 }
            }),
            Transparency = Sequence({
                { 0, 0.2 },
                { 1, 1 }
            })
        }),
        Breath = emitter(Part5, {
            LockedToPart = false,
            Texture = "rbxassetid://77024587778878",
            Acceleration = Vector3.new(0, 6, 0),
            Color = v4,
            Lifetime = NumberRange.new(1.2, 2),
            Speed = NumberRange.new(4, 9),
            SpreadAngle = Vector2.new(25, 25),
            Size = Sequence({
                { 0, 8 },
                { 0.6, 13.6 },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0.4 },
                { 0.7, 0.55 },
                { 1, 1 }
            })
        }),
        Lunge = emitter(Part6, {
            Enabled = false,
            LockedToPart = false,
            Texture = "rbxassetid://77024587778878",
            Acceleration = Vector3.new(0, 6, 0),
            Color = v4,
            Lifetime = NumberRange.new(0.8, 1.4),
            Speed = NumberRange.new(6, 14),
            SpreadAngle = Vector2.new(180, 180),
            Size = Sequence({
                { 0, 1 },
                { 0.4, 2.5 },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0.3 },
                { 1, 1 }
            })
        }),
        LungeStreaks = emitter(Part6, {
            Enabled = false,
            LockedToPart = false,
            Texture = "rbxassetid://10439119562",
            Drag = 3,
            Color = v3,
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Lifetime = NumberRange.new(0.3, 0.45),
            Speed = NumberRange.new(20, 36),
            SpreadAngle = Vector2.new(180, 180),
            Size = Sequence({
                { 0, 4 },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0.3 },
                { 1, 1 }
            })
        })
    }

    t11.Curtain = emitter(Part3, {
        Enabled = false,
        LockedToPart = false,
        Texture = "rbxassetid://16865903588",
        Acceleration = Vector3.new(0, -90, 0),
        Color = v4,
        EmissionDirection = Enum.NormalId.Bottom,
        Lifetime = NumberRange.new(1.2, 1.8),
        Speed = NumberRange.new(0, 8),
        SpreadAngle = Vector2.new(20, 20),
        Size = Sequence({
            { 0, 3 },
            { 1, 2 }
        }),
        Transparency = Sequence({
            { 0, 0.15 },
            { 1, 1 }
        })
    })
    Folder.Parent = workspace

    return t11
end

function t1.Center(_, p38) -- line: 705
    local v63 = p38.Rig.Center + (p38.Travel or Vector3.new(0, 0, 0))

    return (Vector3.new(v63.X, p38.WaterY, v63.Z))
end

function t1.PlaceFX(p39, p40) -- line: 710
    local FX = p40.FX
    local v64 = p39:Center(p40)

    FX.Surface.Position = v64 + Vector3.new(0, 0.5, 0)
    FX.SplashPart.Position = v64 + Vector3.new(0, 0.5, 0)
    FX.CurtainPart.Position = v64 + Vector3.new(0, 55, 0)

    local EyePart = p40.Rig.EyePart

    if EyePart then
        FX.BreathPart.Position = EyePart.Position
    end
end

function t1.SetBreathScale(_, p42, p43) -- line: 722
    -- upvalues: Sequence (copy)
    if not (p42.BreathScale and math.abs(p42.BreathScale - p43) < 0.05) then
        p42.BreathScale = p43
        p42.FX.Breath.Size = Sequence({
            {
                0,
                8 * p43
            },
            {
                0.6,
                13.6 * p43
            },
            { 1, 0 }
        })
    end
end

function t1.IsNear(p44, p45, p46) -- line: 730
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        return (CurrentCamera.CFrame.Position - p44:Center(p45)).Magnitude <= p46
    end

    return false
end

function t1.InView(_, p48, p49) -- line: 738
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return false
    end

    local ViewportSize = CurrentCamera.ViewportSize

    if ViewportSize.Y <= 0 then
        return false
    end

    local v67 = CurrentCamera.CFrame:PointToObjectSpace(p48)
    local v68 = -v67.Z

    if v68 < -p49 then
        return false
    end

    local v69 = math.rad(CurrentCamera.FieldOfView) / 2 + 0.17453292519943295
    local v72 = math.atan(math.tan(math.rad(CurrentCamera.FieldOfView) / 2) * ViewportSize.X / ViewportSize.Y) + 0.17453292519943295

    if not (math.abs(v67.X) <= v68 * math.tan(v72) + p49 / math.cos(v72)) then
        return false
    end

    return math.abs(v67.Y) <= v68 * math.tan(v69) + p49 / math.cos(v69)
end

function t1.PlayEventSound(p50, p51, p52, p53, p54) -- line: 758
    -- upvalues: SoundService (copy)
    if not p50:IsNear(p51, 2500) then
        return false
    end

    local BossEvents = SoundService:FindFirstChild("BossEvents")
    local v73 = BossEvents and BossEvents:FindFirstChild(p51.Name .. p52)

    if v73 and v73:IsA("Sound") then
        p50.Modules.Sound.Play({
            Name = v73.Name,
            PlaybackSpeed = p53 or 1,
            VolumeScale = p54
        })

        return true
    end

    return false
end

function t1.RoarReady(p55) -- line: 772
    local LastRoarAt = p55.LastRoarAt

    if LastRoarAt == nil then
        return true
    end

    return os.clock() - LastRoarAt >= 180
end

function t1.PlayRoar(p56, p57, p58, p59) -- line: 777
    if p56:PlayEventSound(p57, "", p58 or 0.85, p59) then
        p56.LastRoarAt = os.clock()
    end
end

function t1.PlayFarRoar(p60, p61, p62, p63) -- line: 783
    -- upvalues: SoundService (copy)
    local BossEvents = SoundService:FindFirstChild("BossEvents")

    if BossEvents and BossEvents:FindFirstChild(p61.Name .. "Far") then
        if p60:PlayEventSound(p61, "Far", p62 or 1, p63) then
            p60.LastRoarAt = os.clock()
        end
    else
        p60:PlayRoar(p61, nil, p63)
    end
end

function t1.PlayRumble(p64, p65, p66, p67) -- line: 794
    p64:PlayEventSound(p65, "Rumble", p66, p67)
end

function t1.PlayClone(p68, p69, p70, p71, p72) -- line: 798
    if p68:IsNear(p69, 2500) then
        p68.Modules.Sound.Play({
            Name = p70,
            PlaybackSpeed = p71,
            VolumeScale = p72
        })
    end
end

function t1.Splash(p73, p74, p75, p76) -- line: 806
    -- upvalues: Players (copy), t3 (copy)
    local v74 = p76
    local v75 = t3[p75]
    local FX = p74.FX

    p76 = p76 or FX.Splash
    v74 = p76

    if not (v75 and p73:IsNear(p74, 4000)) then
        return
    end

    local v77 = ({
        High = 1,
        Medium = 0.6,
        Low = 0.35
    })[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1

    for _, v78 in ipairs({ "Column", "Droplets", "Streaks", "Mist" }) do
        if v75[v78] then
            p76[v78]:Emit((math.max(1, (math.floor(v75[v78] * v77 + 0.5)))))
        end
    end

    if v75.Curtain then
        FX.Curtain:Emit((math.max(1, (math.floor(v75.Curtain * v77 + 0.5)))))
    end

    if v75.Rings or v75.Echo then
        if v75.Rings then
            p76.Ring:Emit(1)
        end

        task.delay(0.12, function() -- line: 828
            -- upvalues: v74 (ref), v75 (copy), v77 (copy)
            if v74.Ring.Parent then
                if v75.Rings then
                    v74.Echo:Emit(1)
                end

                if v75.Echo then
                    v74.Column:Emit((math.floor((v75.Column or 0) * 0.5 * v77)))
                    v74.Streaks:Emit((math.floor((v75.Streaks or 0) * 0.5 * v77)))
                end
            end
        end)
    end

    if v75.Sound then
        p73:PlayClone(p74, "CastImpact", v75.Speed or 0.45, v75.Gain or 2.4)
    end

    if v75.Hit then
        p73:PlayEventSound(p74, "Breach")
    end

    if v75.Pulse and p74.Loud then
        p73:Pulse(p74)
    end
end

function t1.SpawnPose(_, p78) -- line: 853
    -- upvalues: TweenService (copy), lerp (copy), t2 (copy), ease (copy)
    local v86 = (p78 - 2.2) / 2.8
    local v88 = math.clamp((p78 - 2.2 - 2.8) / 2, 0, 1)
    local v89

    if p78 < 2.2 then
        local v90 = p78 / 2.2
        local Quad = Enum.EasingStyle.Quad
        local In = Enum.EasingDirection.In

        v89 = TweenService:GetValue(math.clamp(v90, 0, 1), Quad, In) * 40 + -340
    else
        v89 = if v86 < 1 then lerp(-300, 24, ease(v86, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)) else lerp(24, 0, ease(v88, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut))
    end

    local Sine = Enum.EasingStyle.Sine
    local Out = Enum.EasingDirection.Out
    local v91 = TweenService:GetValue(math.clamp(v86, 0, 1), Sine, Out) * 5
    local Sine2 = Enum.EasingStyle.Sine
    local InOut = Enum.EasingDirection.InOut
    local v92 = v91 * (1 - TweenService:GetValue(math.clamp(v88, 0, 1), Sine2, InOut))
    local v93 = (p78 - 3.18) / 3.0199999999999996
    local Back = Enum.EasingStyle.Back
    local Out2 = Enum.EasingDirection.Out
    local Value = TweenService:GetValue(math.clamp(v93, 0, 1), Back, Out2)
    local v94 = (v88 - 0.4) / 0.6
    local Sine3 = Enum.EasingStyle.Sine
    local InOut2 = Enum.EasingDirection.InOut
    local Value2 = TweenService:GetValue(math.clamp(v94, 0, 1), Sine3, InOut2)
    local v95 = lerp(-6, t2.FlareDeg, Value) * (1 - Value2)
    local v96 = (p78 - 2.2 * t2.GlowAt) / t2.GlowTime
    local Quad = Enum.EasingStyle.Quad
    local Out3 = Enum.EasingDirection.Out
    local Value3 = TweenService:GetValue(math.clamp(v96, 0, 1), Quad, Out3)
    local v97

    if v86 < 1 then
        local v98 = (v86 - 0.85) / 0.15
        local Quad = Enum.EasingStyle.Quad
        local In = Enum.EasingDirection.In

        v97 = TweenService:GetValue(math.clamp(v98, 0, 1), Quad, In)
    else
        local Quad = Enum.EasingStyle.Quad
        local Out = Enum.EasingDirection.Out

        v97 = 1 - TweenService:GetValue(math.clamp(v88, 0, 1), Quad, Out)
    end

    return v89, v92, v95, v88, Value3 + (t2.ApexGlow - 1) * v97
end

function t1.SinkPose(_, p80, p81) -- line: 883
    -- upvalues: TweenService (copy), lerp (copy), ease (copy)
    local v99 = p81 / 1.1
    local Sine = Enum.EasingStyle.Sine
    local Out = Enum.EasingDirection.Out
    local Value = TweenService:GetValue(math.clamp(v99, 0, 1), Sine, Out)
    local v100 = (p81 - 1.1) / 3.4
    local v101, v102, v103

    if p81 < 1.1 then
        v101 = Value * 14
        v102 = Value * 3
        v103 = Value * 3
    else
        local v104

        if p80.SinkDriven then
            local v105 = v100 * 1.4
            local Sine = Enum.EasingStyle.Sine
            local Out = Enum.EasingDirection.Out

            v104 = TweenService:GetValue(math.clamp(v105, 0, 1), Sine, Out)
        else
            local Quad = Enum.EasingStyle.Quad
            local In = Enum.EasingDirection.In

            v104 = TweenService:GetValue(math.clamp(v100, 0, 1), Quad, In)
        end

        v101 = lerp(p80.SinkFrom, -370, v104)
        v102 = lerp(p80.SinkLean or 3, -8, ease(v100, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut))
        v103 = lerp(p80.SinkCurl or 3, 7, ease(v100, Enum.EasingStyle.Sine, Enum.EasingDirection.Out))
    end

    local v108 = p80.SinkFlare or 1
    local v109

    if p81 < 1.1 then
        v109 = 1 + (v108 - 1) * Value
    else
        local v110 = v100 * 2
        local Quad = Enum.EasingStyle.Quad
        local In = Enum.EasingDirection.In

        v109 = lerp(v108, 0, (TweenService:GetValue(math.clamp(v110, 0, 1), Quad, In)))
    end

    return v101, v102, v103, 1 - Value, v109
end

function t1.Pose(p82, p83, p84, p85, p86, p87, p88, p89) -- line: 908
    -- upvalues: v5 (copy)
    local Rig, Phase = p83.Rig, p83.Phase
    local v112 = math.sin(Phase * 6.283185307179586 / 7) * 5 * p87
    local v115 = math.rad(math.sin(Phase * 6.283185307179586 / 9.5) * 1.2) * p87
    local v118 = math.rad(p85 + math.sin(Phase * 6.283185307179586 / 12 + 1.3) * 0.8 * p87)
    local v119 = p83.Scale or 1

    local function scaled(p90) -- line: 916
        -- upvalues: v119 (copy)
        if v119 == 1 then
            return p90
        end

        return CFrame.new(p90.Position * v119) * p90.Rotation
    end

    local Lean = Rig.Lean

    if v119 ~= 1 then
        Lean = CFrame.new(Lean.Position * v119) * Lean.Rotation
    end

    local v120 = CFrame.new(0, p84 + v112, 0) * Lean * CFrame.Angles(v118, 0, v115) * Lean:Inverse()
    local Root = Rig.Root

    if p83.Travel or p83.Yaw then
        Root = CFrame.new(Rig.Root.Position + (p83.Travel or Vector3.new(0, 0, 0))) * CFrame.fromEulerAnglesYXZ(p83.Pitch or 0, p83.Yaw or 0, p83.Roll or 0) * Rig.Root.Rotation
    end

    local CFrames = p83.CFrames
    local Rest = Rig.Rest
    local v121 = Root * v120

    if p83.Swim then
        local Choreography = p82.Choreography

        for _, v122 in ipairs(Rig.Body) do
            CFrames[v122] = v121 * Choreography.RigidRest(p83, v122, v119)
        end
    else
        for _, v123 in ipairs(Rig.Body) do
            local v124 = Rest[v123]

            if v119 ~= 1 then
                v124 = CFrame.new(v124.Position * v119) * v124.Rotation
            end

            CFrames[v123] = v121 * v124
        end
    end

    local v125 = (p83.WaveScale or 1) * (p83.Writhe or 1)
    local ArmCurl, ArmWhip, ArmSwing = p83.ArmCurl, p83.ArmWhip, p83.ArmSwing

    for _, v126 in ipairs(Rig.Arms) do
        local v128 = math.max(#v126.Joints - 1, 1)
        local v129 = (ArmCurl and ArmCurl[v126.Arm] or 0) + (ArmWhip and ArmWhip[v126.Arm] or 0)
        local v130 = ArmSwing and ArmSwing[v126.Arm] or 0
        local v131 = v120

        for v132, v133 in ipairs(v126.Joints) do
            local v134 = (0.3 + 0.7 * (v132 - 1) / v128) * v125
            local v135 = Phase * 1.1 * v126.Speed - v132 * 0.55 + v126.Phase
            local v137 = math.rad(p86 + v129 + 3.2 * v134 * math.sin(v135))
            local v141 = math.rad(2.4 * v134 * math.sin(v135 * 0.73 + v126.Phase)) + (if v132 == 1 then v130 else 0)
            local To = v133.To

            if v119 ~= 1 then
                To = CFrame.new(To.Position * v119) * To.Rotation
            end

            local v142 = v131 * To * CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v141) * CFrame.fromAxisAngle(v126.CurlAxis, v137)
            local From = v133.From

            if v119 ~= 1 then
                From = CFrame.new(From.Position * v119) * From.Rotation
            end

            v131 = v142 * From

            local v143 = Root * v131

            for _, v144 in ipairs(v126.Segments[v132]) do
                local v145 = Rest[v144]

                if v119 ~= 1 then
                    v145 = CFrame.new(v145.Position * v119) * v145.Rotation
                end

                CFrames[v144] = v143 * v145
            end
        end

        local v146 = v126.Segments[#v126.Joints]

        if v146 and v146[1] then
            v126.Tip = CFrames[v146[1]].Position
        end
    end

    local v149 = math.min(p88, 1) * 0.25 * (math.sin(Phase * 6.283185307179586 / 3.2) * 0.5 + 0.5) * (p83.WaveScale or 1)
    local v150 = p83.EyeLid or 1

    for _, v151 in ipairs(Rig.Glow) do
        local v152 = if v151.Eye then v150 else 1
        local v153 = v151.Dim:Lerp(v151.Color, math.min(p88, 1) * v152)

        v151.Part.Color = v153:Lerp(v5, (math.clamp((v149 + math.max(p88 - 1, 0)) * v152, 0, 1)))
    end

    if p89 then
        workspace:BulkMoveTo(Rig.Parts, CFrames, Enum.BulkMoveMode.FireCFrameChanged)
    else
        for v156, v157 in ipairs(Rig.Parts) do
            v157.CFrame = CFrames[v156]
        end
    end
end

function t1.SetRates(p91, p92) -- line: 991
    -- upvalues: TweenService (copy), lerp (copy)
    local Clock = p92.Clock
    local v158, v159, v160, v161

    if p92.State == "Spawning" then
        local v162 = Clock * (p92.RiseSpeed or 1)

        if p92.Grand then
            v158, v159 = p91.KrakenShow.Rates(p92, v162, 100, 16, 8, 5)
        elseif v162 < 2.2 then
            local v163 = v162 / 2.2
            local Quad = Enum.EasingStyle.Quad
            local Out = Enum.EasingDirection.Out
            local Value = TweenService:GetValue(math.clamp(v163, 0, 1), Quad, Out)

            v158 = Value * 100
            v159 = Value * 16
        else
            local v164 = (v162 - 2.2 - 2.8) / 2
            local Sine = Enum.EasingStyle.Sine
            local InOut = Enum.EasingDirection.InOut
            local Value = TweenService:GetValue(math.clamp(v164, 0, 1), Sine, InOut)

            v158 = lerp(50, 8, Value)
            v159 = lerp(16, 5, Value)
        end

        v161 = 0
        v160 = 0
    elseif p92.State == "Sinking" and p92.Submerged then
        v158 = 120
        v159 = 18
        v161 = 0
        v160 = 0
    elseif p92.State == "Gone" then
        v158 = 0
        v159 = 0
        v161 = 0
        v160 = 0
    elseif p92.State == "Stalking" then
        local Stalk = p92.Stalk

        if Stalk.Encounter then
            if Stalk.Encounter.Phase == "Approach" or Stalk.Encounter.Phase == "Shrink" then
                v158 = 160
                v159 = 20

                local v166 = math.sqrt(p92.Scale or 1)

                v160 = 40 * (p92.Fade or 0) * v166
                p91:SetBreathScale(p92, v166)
            else
                v158 = 0
                v159 = 0
                v160 = 0
            end

            v161 = 0
        else
            if Stalk.Phase == "Lurk" then
                v158 = 0
                v159 = 0
                v161 = 0
            else
                local v168 = math.clamp(Stalk.Vel.Magnitude / 320, 0, 1)

                v158 = v168 * 90
                v159 = v168 * 12
                v161 = v168 * 70
            end

            v160 = 0
        end
    else
        v158 = 8
        v159 = 5
        v161 = 0
        v160 = 0
    end

    p92.FX.Bubbles.Rate = v158
    p92.FX.Foam.Rate = v159
    p92.FX.Spray.Rate = v161
    p92.FX.Breath.Rate = v160
end

function t1.Cross(p93, p94, p95) -- line: 1035
    local WaterY = p94.WaterY
    local v169 = p94.Rig.TopY + p95
    local v170 = p94.Rig.BaseY + p95
    local LastTop, LastBase = p94.LastTop, p94.LastBase

    p94.LastTop = v169
    p94.LastBase = v170

    if not LastTop then
        return
    end

    if LastTop < WaterY and WaterY <= v169 then
        p93:Splash(p94, p94.Grand and p94.State == "Spawning" and "Dome" or "Breach")
    end

    if LastBase < WaterY and WaterY <= v170 then
        p93:Splash(p94, "Clear")
    end

    if WaterY <= LastBase and v170 < WaterY then
        p93:Splash(p94, "Plunge")
    end

    if not (WaterY <= LastTop and v169 < WaterY) then
        return
    end

    p94.Submerged = true
    p93:Splash(p94, "Close")

    if p94.State == "Sinking" and not p94.Swim then
        p93.KrakenShow.Gulp(p93, p94)
    end
end

function t1.Cinematic(p96) -- line: 1063
    return p96.Controllers and p96.Controllers.ThrowCinematic
end

function t1.FishSchool(p97) -- line: 1067
    local v171 = p97:Cinematic()

    return v171 and v171.Sub and v171.Sub.FishSchool
end

function t1.WaterZones(p98) -- line: 1072
    local v172 = p98:Cinematic()

    return v172 and v172.Sub and v172.Sub.WaterZones
end

function t1.OwnsBoss(p99, p100, p101) -- line: 1077
    -- upvalues: BossEventConfig (copy)
    if p101.BossIndex == nil then
        return false
    end

    local v173 = BossEventConfig.Events[p100.Name]
    local v174 = p99:FishSchool()
    local v175 = v174 and v174:FindByIndex(p101.BossIndex)

    if v175 and v173 and v173.Encounter then
        return v175.name == v173.Encounter.Fish
    end

    return false
end

function t1.WatchCast(p102, p103) -- line: 1090
    -- upvalues: BossEventConfig (copy), Sea (copy)
    local v176 = p102:Cinematic()
    local Active = v176 and v176.Active and v176.ActiveLanding and v176.ArcFrom

    if not Active or p103.Cast then
        if not Active and p103.Cast then
            p103.Cast = nil
            p102:OnCastEnded(p103)

            return
        end
    else
        local CAST_AXIS, CAST_RIGHT = Sea.CAST_AXIS, Sea.CAST_RIGHT
        local ArcFrom, ActiveLanding = v176.ArcFrom, v176.ActiveLanding

        p103.Cast = {
            Start = ArcFrom,
            Landing = ActiveLanding,
            Axis = CAST_AXIS,
            Far = -CAST_RIGHT,
            Reach = BossEventConfig.Reach(p103.Name, ArcFrom, CAST_AXIS) or 1e999,
            Boss = p102:OwnsBoss(p103, v176),
            Eligible = BossEventConfig.Eligible(p103.Name, (ActiveLanding - ArcFrom):Dot(CAST_AXIS), ArcFrom, CAST_AXIS)
        }
    end

    if p103.Cast and not p103.Cast.Boss then
        p103.Cast.Boss = p102:OwnsBoss(p103, v176)
    end

    if p103.Cast and not p103.Cast.Taken then
        p102:TakeCast(p103, p103.Cast)
    end
end

function t1.TakeCast(p104, p105, p106) -- line: 1121
    if p105.State ~= "Idle" and p105.State ~= "Spawning" then
        return
    end

    local v177 = p104:Cinematic()
    local DiveStart = v177 and (v177.DiveStart or v177.HoldStart or v177.PullStart or v177.ReturnStart)

    if not p106.Eligible or DiveStart then
        if p106.Boss then
            p106.Taken = true
            p105.RiseSpeed = nil
            p104:BeginStalk(p105)

            local v178 = p105.WaterY - p105.Rig.TopY - 120

            p105.Stalk.Phase = "Lurk"
            p105.Stalk.Depth = v178
            p105.Stalk.TargetDepth = v178
            p105.Stalk.Handover = nil
            p105.LastTop = nil
            p105.LastBase = nil
            p105.Model.Parent = nil
        end
    else
        local v179 = p105.Clock * (p105.RiseSpeed or 1)

        if p105.State ~= "Spawning" or p105.Swim == nil and not (v179 < (if p105.Grand then p104.KrakenShow.RiseEnd(p105) else 5)) then
            p106.Taken = true
            p105.RiseSpeed = nil
            p104:BeginStalk(p105)
        elseif not p105.RiseSpeed then
            p105.RiseSpeed = 3
            p105.Clock = v179 / 3
        end
    end
end

function t1.BeginStalk(p107, p108) -- line: 1154
    local v180 = p107:Center(p108)

    p108.State = "Stalking"
    p108.Stalk = {
        Phase = "Notice",
        Clock = 0,
        Vel = Vector3.new(0, 0, 0),
        Pitch = 0,
        Roll = 0,
        Pos = Vector3.new(v180.X, 0, v180.Z),
        Post = Vector3.new(v180.X, 0, v180.Z),
        Depth = p108.Offset or 0,
        TargetDepth = p108.Offset or 0,
        Handover = {
            Lean = p108.LastLean or 0,
            Curl = p108.LastCurl or 0,
            Sway = p108.LastSway or 1,
            Glow = p108.LastGlow or 1
        }
    }
    p108.Yaw = p108.Yaw or 0
    p108.Gesture = nil
    p108.Grand = nil
end

function t1.StepStalk(p109, p110, p111) -- line: 1174
    -- upvalues: TweenService (copy)
    local Stalk, Rig, Cast = p110.Stalk, p110.Rig, p110.Cast
    local v181 = p109:Cinematic()

    Stalk.Clock += p111

    local v182 = p110.WaterY - Rig.BaseY + (p110.SurfaceLift or -45)
    local v183 = p110.WaterY - Rig.TopY - 120
    local v184 = v181 and v181.HangPoint
    local v185, v186

    if Stalk.Phase == "Notice" then
        Stalk.TargetDepth = v182
        v186 = Cast and Cast.Start

        if not Stalk.Noticed then
            Stalk.Noticed = true

            if p109:RoarReady() then
                p109:PlayFarRoar(p110, 1.1, 0.7)
            end

            p110.FX.Swell:Emit(1)
        end

        v185 = math.sin(math.clamp(Stalk.Clock / 2.2, 0, 1) * 3.141592653589793) * 0.7 + 1

        if Cast then
            if v184 and (v184 - Cast.Start):Dot(Cast.Axis) >= Cast.Reach - 400 then
                Stalk.Phase = "Race"
                Stalk.RaceAt = Stalk.Clock
            end
        else
            Stalk.Phase = "Dive"
        end
    else
        v185 = 1
    end

    local v189

    if Stalk.Phase == "Race" then
        Stalk.TargetDepth = v182

        local v190 = if Cast and v184 then (Cast.Landing - v184):Dot(Cast.Axis) else 0
        local v191 = Stalk.BaitSpeed or 0
        local v192 = Stalk.Clock - (Stalk.RaceAt or 0) >= 1.5
        local DiveStart = v181 and (v181.DiveStart or v181.HoldStart or v181.PullStart)

        if Cast and v184 and not DiveStart and (not v192 or not (v190 <= math.max(v191, 60) * 1)) then
            local v193 = 0

            if Stalk.LastBait then
                local v194 = (v184 - Stalk.LastBait) * Vector3.new(1, 0, 1) / math.max(p111, 1E-04)
                local Magnitude = v194.Magnitude

                if Magnitude > 2000 and Magnitude > 1E-06 then
                    v194 *= 2000 / Magnitude
                end

                local v196 = 1 - math.exp(p111 * -6)

                Stalk.BaitVel = (Stalk.BaitVel or v194):Lerp(v194, v196)
                Stalk.BaitSpeed = Stalk.BaitVel.Magnitude
                v193 = Stalk.BaitSpeed
            end

            Stalk.LastBait = v184

            local v197 = v181.Sub and v181.Sub.ThrowCamera
            local v198 = if v197 then v197.SIDE_DISTANCE * (v197.ZoomScale or 1) else 20
            local v200 = math.clamp(v198 * 0.8, 80, 320)
            local v202 = math.clamp(v198 * 1.6, 150, 420)
            local v203 = (v184 - Cast.Start):Dot(Cast.Axis)
            local v204 = (Stalk.Post - Cast.Start):Dot(Cast.Axis)
            local v207 = Cast.Start * Vector3.new(1, 0, 1) + Cast.Axis * math.max(v203 - v200, v204) + Cast.Far * v202 - Stalk.Pos
            local v209 = math.max(320, v193 * 1.4)

            if v203 < v204 then
                local v210 = v207 - Cast.Axis * v207:Dot(Cast.Axis)

                v189 = Cast.Axis * (v193 * 0.75) + v210 * 4

                local Magnitude = v189.Magnitude

                if v209 < Magnitude and Magnitude > 1E-06 then
                    v189 *= v209 / Magnitude
                end
            else
                v189 = (Stalk.BaitVel or Vector3.new(0, 0, 0)) + v207 * 4

                local Magnitude = v189.Magnitude

                if v209 < Magnitude and Magnitude > 1E-06 then
                    v189 *= v209 / Magnitude
                end
            end
        else
            Stalk.Phase = "Dive"
            Stalk.DiveAt = Stalk.Clock
            p110.FX.Bubbles:Emit(140)
            p109:Splash(p110, "Dive")
        end
    end

    local v211

    if Stalk.Phase == "Dive" then
        Stalk.TargetDepth = v183

        local v212 = (Stalk.Clock - (Stalk.DiveAt or Stalk.Clock)) / 1.2
        local Quad = Enum.EasingStyle.Quad
        local In = Enum.EasingDirection.In

        v211 = 1 - TweenService:GetValue(math.clamp(v212, 0, 1), Quad, In)

        if Stalk.Depth <= v183 + 30 then
            Stalk.Phase = "Lurk"
            Stalk.Vel = Vector3.new(0, 0, 0)
            p110.Model.Parent = nil
        end
    else
        v211 = v185
    end

    local v213, v214

    if Stalk.Phase == "Lurk" then
        if Cast and Cast.Taken and Cast.Boss and not Stalk.Encounter and v181.HoldStart then
            p109:StartBuildup(p110)
        end

        if Stalk.Encounter then
            v213, v214 = p109:StepBuildup(p110, p111)

            if p110.State ~= "Stalking" then
                return Stalk.Depth, 0, 0, 0, v213
            end

            if Stalk.Encounter and Stalk.Encounter.Arrival then
                return Stalk.Depth, 0, v214 or 0, 0, v213
            end
        else
            local Taken = if Cast then Cast.Taken else nil

            if not Cast or not Taken then
                p109:GoHome(p110)

                return v183, 0, 0, 0, 0
            end

            v213 = 0
            v214 = nil
        end
    else
        v213 = v211
    end

    local v215 = if Stalk.Phase == "Dive" then 4 else 2.2
    local Depth, Depth2 = Stalk.Depth, Stalk.Depth

    Stalk.Depth = Depth2 + (Stalk.TargetDepth - Depth2) * (1 - math.exp(-v215 * p111))

    local v218 = (Stalk.Depth - Depth) / math.max(p111, 1E-04)

    if v189 then
        local Vel = Stalk.Vel
        local v219 = v189 - Stalk.Vel
        local v220 = p111 * 1200
        local Magnitude = v219.Magnitude

        if v220 < Magnitude and Magnitude > 1E-06 then
            v219 *= v220 / Magnitude
        end

        Stalk.Vel = Vel + v219
    else
        Stalk.Vel = Stalk.Vel * math.exp(p111 * -0.9)
    end

    Stalk.Pos += Stalk.Vel * p111

    local Magnitude = Stalk.Vel.Magnitude
    local Unit

    if Magnitude > 8 then
        Unit = Stalk.Vel.Unit

        if Stalk.Phase == "Race" and v184 then
            local v222 = (v184 - Vector3.new(Stalk.Pos.X, v184.Y, Stalk.Pos.Z)) * Vector3.new(1, 0, 1)

            if v222.Magnitude > 0.001 then
                Unit = Unit:Lerp(v222.Unit, 0.6)
            end
        end
    elseif Stalk.Phase ~= "Race" or not Cast then
        if v186 then
            Unit = v186 - Vector3.new(Stalk.Pos.X, v186.Y, Stalk.Pos.Z)
        end
    else
        Unit = -Cast.Axis
    end

    local v223 = 0

    if Unit and Unit.Magnitude > 0.001 then
        local v227 = math.clamp((math.atan2(Unit.X, Unit.Z) - (p110.Yaw or 0) + 3.141592653589793) % 6.283185307179586 - 3.141592653589793, p111 * -1.7, p111 * 1.7)

        p110.Yaw = (p110.Yaw or 0) + v227
        v223 = v227 / math.max(p111, 1E-04)
    end

    local Roll = Stalk.Roll

    Stalk.Roll = Roll + (math.clamp(-v223 * 0.55, -0.24434609527920614, 0.24434609527920614) - Roll) * (1 - math.exp(p111 * -3))

    local Pitch = Stalk.Pitch

    Stalk.Pitch = Pitch + (math.clamp(v218 * 0.012, -0.2792526803190927, 0.2792526803190927) - Pitch) * (1 - math.exp(p111 * -3))
    p110.Roll = Stalk.Roll
    p110.Pitch = Stalk.Pitch
    p110.Travel = Stalk.Pos - Rig.Center
    p109:PlaceFX(p110)

    local v235 = math.clamp(Magnitude / 320, 0, 1)
    local v239 = v235 * -5 + v235 * 3.5 * math.sin(p110.Phase * 6.283185307179586 * 0.55)

    if Stalk.Phase == "Dive" or Stalk.Phase == "Lurk" then
        local v241 = math.clamp(Stalk.Clock - (Stalk.DiveAt or 0), 0, 1)

        v239 += (6 - v239) * (1 - math.exp(v241 * -1))
    end

    local v244 = Stalk.Sway or 1

    Stalk.Sway = v244 + (0.35 - v244) * (1 - math.exp(p111 * -3))

    return Stalk.Depth, 0, v214 or v239, if Stalk.Encounter then 0 else Stalk.Sway, v213
end

function t1.StartBuildup(p112, p113) -- line: 1328
    local Stalk = p113.Stalk
    local v247 = p112:Cinematic()

    Stalk.Encounter = {
        Phase = "Quiet",
        Clock = 0,
        Elapsed = 0,
        NextTremble = 0
    }

    if v247 then
        Stalk.Encounter.AimWasLocked = v247.AimLocked == true
        v247.AimLocked = true
    end

    Stalk.Vel = Vector3.new(0, 0, 0)
    Stalk.Roll = 0
    Stalk.Pitch = 0
    p113.Roll = 0
    p113.Pitch = 0
    p112:ApplyFade(p113, 0)
    p112:PlaceEncounter(p113, 420)
    p112:StartDrone(p113)
    p112.Arrivals.Start(p112, p113)
end

function t1.PlaceEncounter(p114, p115, p116, p117) -- line: 1345
    local Stalk, Cast = p115.Stalk, p115.Cast
    local v248 = p114:Cinematic()
    local Rig = p115.Rig
    local HangPoint = if v248 then v248.HangPoint or Cast.Landing else Cast.Landing
    local ActiveLanding = if v248 then v248.ActiveLanding or Cast.Landing else Cast.Landing
    local v249 = Vector3.new(ActiveLanding.X, HangPoint.Y, ActiveLanding.Z)

    p115.Yaw = math.atan2(-Cast.Far.X, -Cast.Far.Z)

    local v254 = v249 * Vector3.new(1, 0, 1) + Cast.Far * p116 + Vector3.new(0, HangPoint.Y + Rig.EyeDrop * (p115.Scale or 1), 0)

    if p117 and p117 > 0 then
        v254 = v254:Lerp(HangPoint - (CFrame.Angles(0, p115.Yaw, 0) * Rig.Root.Rotation):VectorToWorldSpace(Stalk.Encounter.Mouth or Vector3.new(0, 0, -24)), (math.clamp(p117, 0, 1)))
    end

    p115.Travel = v254 * Vector3.new(1, 0, 1) - Rig.Root.Position * Vector3.new(1, 0, 1)
    Stalk.Pos = p115.Travel + Rig.Center
    Stalk.Depth = v254.Y - Rig.Root.Y
    Stalk.TargetDepth = Stalk.Depth
    p114:PlaceFX(p115)
end

function t1.StepBuildup(p118, p119, p120) -- line: 1370
    -- upvalues: TweenService (copy), lerp (copy)
    local Stalk = p119.Stalk
    local Encounter = Stalk.Encounter
    local v255 = p118:Cinematic()

    if Encounter.Arrival then
        return p118.Arrivals.Step(p118, p119, p120)
    end

    Encounter.Clock += p120
    Encounter.Elapsed += p120

    if v255 then
        if v255.AimOffset then
            v255.AimOffset = v255.AimOffset * math.exp(p120 * -1.5)
        end

        if Encounter.Clock >= Encounter.NextTremble then
            Encounter.NextTremble = Encounter.Clock + 0.7
            v255:BaitTug((Vector3.new(0, -3, 0)))
        end
    end

    if not Encounter.Scattered and Encounter.Elapsed >= 1 then
        Encounter.Scattered = true

        local v257 = p118:FishSchool()

        if v257 and v255 and v255.HangPoint then
            v257:Scatter(v255.HangPoint, 3)
        end

        p118:PlayRumble(p119, 0.6, 0.8)
    end

    if not Encounter.Tinted and Encounter.Elapsed >= 1 then
        Encounter.Tinted = true
        p118:TintIn()
    end

    local Phase = Encounter.Phase

    if Phase == "Quiet" then
        if Encounter.Clock >= 0.8 then
            Encounter.Phase = "Eyes"
            Encounter.Clock = 0
            p118:PlayClone(p119, "Thunder", 0.55, 1.2)
            p118:PlaceEncounter(p119, 420)
            p118:Pose(p119, Stalk.Depth, 0, 0, 0, 0, false)
            p119.Model.Parent = workspace
        end

        p118:PlaceEncounter(p119, 420)

        return 0, nil
    end

    if Phase == "Eyes" then
        local v258 = Encounter.Clock / 0.6
        local Quad = Enum.EasingStyle.Quad
        local Out = Enum.EasingDirection.Out
        local Value = TweenService:GetValue(math.clamp(v258, 0, 1), Quad, Out)

        p118:PlaceEncounter(p119, 420)

        if Encounter.Clock >= 0.6 then
            Encounter.Phase = "Approach"
            Encounter.Clock = 0
            p118:PlayRoar(p119)
        end

        return Value * 1.6, nil
    end

    if Phase == "Approach" then
        local v260 = math.clamp(Encounter.Clock / 2.2, 0, 1)
        local Quad = Enum.EasingStyle.Quad
        local InOut = Enum.EasingDirection.InOut
        local Value = TweenService:GetValue(math.clamp(v260, 0, 1), Quad, InOut)

        p118:SetScale(p119, (lerp(1, 0.45, Value)))
        p118:PlaceEncounter(p119, (lerp(420, 220, Value)))
        p118:ApplyFade(p119, (v260 - 0.1) / 0.5)

        local v262 = math.sin(p119.Phase * 6.283185307179586 * 0.55) * 3.5 + -4

        if v260 >= 1 then
            Encounter.Phase = "Shrink"
            Encounter.Clock = 0

            local v263 = p118:FishSchool()
            local v264 = v263 and v263:BossFish()
            local v265 = p119.Model:GetExtentsSize().X / (p119.Scale or 1)

            if v264 and v264.model and v265 > 0 then
                Encounter.FishScale = v264.model:GetExtentsSize().X / v265
            else
                Encounter.FishScale = 0.1
            end

            v264 = v264 and v264.model and v264.model.PrimaryPart

            local BaitAttachment = v264 and v264:FindFirstChild("BaitAttachment")

            if not (BaitAttachment and BaitAttachment:IsA("Attachment")) then
                Encounter.Mouth = Vector3.new(0, 0, -24)
            else
                Encounter.Mouth = BaitAttachment.Position
            end
        end

        return lerp(1.6, 1, v260), v262
    end

    if Phase ~= "Shrink" then
        return 0, nil
    end

    local v267 = math.clamp(Encounter.Clock / 1, 0, 1)
    local Sine = Enum.EasingStyle.Sine
    local InOut = Enum.EasingDirection.InOut
    local Value = TweenService:GetValue(math.clamp(v267, 0, 1), Sine, InOut)

    p118:SetScale(p119, (lerp(0.45, Encounter.FishScale, Value)))
    p118:PlaceEncounter(p119, 220, Value)
    p119.WaveScale = 1 - Value

    if v267 >= 1 then
        p118:HandOff(p119)
    end

    return 1, (math.sin(p119.Phase * 6.283185307179586 * 0.55) * 3.5 + -4) * (1 - Value)
end

function t1.HandOff(p121, p122) -- line: 1460
    local Rig, Stalk = p122.Rig, p122.Stalk
    local v270 = CFrame.new(Rig.Root.Position + p122.Travel + Vector3.new(0, Stalk.Depth, 0)) * CFrame.Angles(0, p122.Yaw or 0, 0) * Rig.Root.Rotation

    p121:StopDrone()
    p121:ReleaseAim(Stalk.Encounter)
    p121:TintOut()

    local v271 = p121:FishSchool()

    if v271 and p122.Cast then
        v271:RevealBoss(p122.Cast.Far, v270)
    end

    local v272 = p121:Cinematic()
    local v273 = v272 and v272.HangPoint
    local v274 = Stalk.Encounter.Arrival ~= nil

    if v273 and not v274 then
        local FX = p122.FX

        FX.LungePart.Position = v273
        FX.Lunge:Emit(70)
        FX.LungeStreaks:Emit(18)
    end

    if not v274 then
        p121:PlayClone(p122, "Thunder", 0.75, 1.1)
    end

    p122.Encounter = Stalk.Encounter
    p122.Stalk = nil
    p122.State = "Gone"
    p122.Model.Parent = nil
end

function t1.ReleaseAim(p123, p124) -- line: 1491
    if p124 and p124.Arrival then
        p123.Arrivals.Release(p123, p124)
    end

    local v275 = p123:Cinematic()

    if p124 and v275 and p124.AimWasLocked ~= nil then
        v275.AimLocked = p124.AimWasLocked
        p124.AimWasLocked = nil
    end
end

function t1.OnCastEnded(p125, p126) -- line: 1503
    if p126.State == "Gone" then
        p125:GoHome(p126)
    elseif p126.Encounter then
        p125:TintOut()
        p125:StopDrone()
        p125:ReleaseAim(p126.Encounter)
        p126.Encounter = nil

        if p126.State ~= "Sinking" then
            p125:Sink(p126)
        end
    elseif p126.State == "Stalking" then
        local Stalk = p126.Stalk

        if Stalk.Encounter then
            p125:TintOut()
            p125:StopDrone()
            p125:ReleaseAim(Stalk.Encounter)
            Stalk.Encounter = nil
        end

        if Stalk.Phase == "Notice" or Stalk.Phase == "Race" then
            Stalk.Phase = "Dive"
            Stalk.DiveAt = Stalk.Clock
        end
    end
end

function t1.OnCaught(p127) -- line: 1529
    -- upvalues: BossEventConfig (copy)
    for _, v276 in pairs(p127.Views) do
        if v276.Encounter then
            BossEventConfig.MarkDone(v276.Name)
        end
    end
end

function t1.OnEscape(p128) -- line: 1537
    for _, v277 in pairs(p128.Views) do
        if v277.Encounter then
            p128:TintOut()
            p128:StopDrone()
            p128:ReleaseAim(v277.Encounter)
            v277.Encounter = nil

            if v277.State ~= "Sinking" and v277.State ~= "Gone" then
                p128:Sink(v277)
            end
        end
    end
end

function t1.GoHome(p129, p130) -- line: 1551
    p129.SilentNext[p130.Name] = true
    p129:Remove(p130)
end

function t1.TintIn(p131) -- line: 1556
    -- upvalues: TweenService (copy), Lighting (copy), v1 (copy), v2 (copy), v5 (copy)
    local Tint = p131.Tint

    if not Tint then
        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

        ColorCorrectionEffect.Name = "BossEventTint"
        ColorCorrectionEffect.TintColor = v5
        ColorCorrectionEffect.Saturation = 0
        ColorCorrectionEffect.Brightness = 0
        ColorCorrectionEffect.Parent = Lighting
        Tint = {
            Effect = ColorCorrectionEffect
        }
        p131.Tint = Tint
    end

    Tint.Token = {}
    TweenService:Create(Tint.Effect, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Saturation = -0.35,
        Brightness = -0.12,
        TintColor = v1
    }):Play()

    local v278 = p131:WaterZones()

    if v278 then
        v278:SetOverlay(v2, 1.5, Enum.EasingDirection.Out)
    end
end

function t1.TintOut(p132) -- line: 1580
    -- upvalues: TweenService (copy), v5 (copy)
    local Tint = p132.Tint

    if not Tint then
        return
    end

    local t13 = {}

    Tint.Token = t13
    TweenService:Create(Tint.Effect, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        Saturation = 0,
        Brightness = 0,
        TintColor = v5
    }):Play()

    local v279 = p132:WaterZones()

    if v279 then
        v279:SetOverlay(nil, 1.6, Enum.EasingDirection.InOut)
    end

    task.delay(1.6500000000000001, function() -- line: 1596
        -- upvalues: p132 (copy), Tint (copy), t13 (copy)
        if Tint.Token == t13 then
            Tint.Effect:Destroy()

            if p132.Tint == Tint then
                p132.Tint = nil
            end
        end
    end)
end

function t1.StartDrone(p133, p134) -- line: 1607
    -- upvalues: SoundService (copy), TweenService (copy), SFXFolder (copy)
    p133:StopDrone()

    if p133:IsNear(p134, 2500) then
        local v280 = SoundService:FindFirstChild("Growth", true)

        if v280 and v280:IsA("Sound") then
            local clone = v280:Clone()

            clone.Name = "BossEventDrone"
            clone.Looped = true
            clone.PlaybackSpeed = 0.5
            clone.Volume = 0
            clone.Parent = SFXFolder()
            clone:Play()
            TweenService:Create(clone, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Volume = 0.9
            }):Play()
            p133.Drone = clone
        end
    end
end

function t1.StopDrone(p135) -- line: 1627
    -- upvalues: TweenService (copy), Debris (copy)
    local Drone = p135.Drone

    p135.Drone = nil

    if Drone then
        TweenService:Create(Drone, TweenInfo.new(0.8), {
            Volume = 0
        }):Play()
        Debris:AddItem(Drone, 0.8500000000000001)
    end
end

function t1.Pulse(p136, p137) -- line: 1637
    -- upvalues: TweenService (copy), Debris (copy), Lighting (copy), t2 (copy), v5 (copy)
    if not p136:IsNear(p137, 2500) then
        return
    end

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

    ColorCorrectionEffect.Name = "BossEventPulse"
    ColorCorrectionEffect.TintColor = v5
    ColorCorrectionEffect.Parent = Lighting
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(t2.PulseIn, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        TintColor = p137.PulseColor or t2.PulseColor,
        Saturation = t2.PulseSaturation
    }):Play()
    task.delay(t2.PulseIn, function() -- line: 1649
        -- upvalues: ColorCorrectionEffect (copy), TweenService (copy), t2 (copy), v5 (copy)
        if ColorCorrectionEffect.Parent then
            TweenService:Create(ColorCorrectionEffect, TweenInfo.new(t2.PulseOut, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Saturation = 0,
                TintColor = v5
            }):Play()
        end
    end)
    Debris:AddItem(ColorCorrectionEffect, t2.PulseIn + t2.PulseOut + 0.1)
end

function t1.StepSwells(_, p139, p140) -- line: 1661
    -- upvalues: t2 (copy)
    local v282 = p139.Swells or 0

    while v282 < t2.SwellPulses and 2.2 * (v282 + 0.5) / t2.SwellPulses <= p140 do
        v282 += 1
        p139.FX.Swell:Emit(1)
    end

    p139.Swells = v282
end

function t1.StepGesture(p141, p142, p143) -- line: 1670
    -- upvalues: TweenService (copy), lerp (copy), ease (copy)
    local Gesture = p142.Gesture
    local v283 = Gesture

    if not Gesture then
        p142.NextGesture = p142.NextGesture or p142.Clock + 6

        if p142.Clock >= p142.NextGesture then
            v283 = p141:StartGesture(p142)
        end
    end

    if v283 then
        v283.Clock += p143

        local Clock = v283.Clock

        if p141.KrakenShow.Owns(v283.Kind) then
            local v284, v285, v286, v287, v288 = p141.KrakenShow.StepGesture(p141, p142, v283, p143)

            if v288 then
                p141:EndGesture(p142)
            end

            return v284, v285, v286, v287
        end

        if v283.Kind == "Roar" then
            local v289 = Clock / 2.8
            local v290

            if v289 < 0.4 then
                local v291 = v289 / 0.4
                local Back = Enum.EasingStyle.Back
                local Out = Enum.EasingDirection.Out

                v290 = TweenService:GetValue(math.clamp(v291, 0, 1), Back, Out)
            else
                local v292 = (v289 - 0.4) / 0.6
                local Sine = Enum.EasingStyle.Sine
                local InOut = Enum.EasingDirection.InOut

                v290 = 1 - TweenService:GetValue(math.clamp(v292, 0, 1), Sine, InOut)
            end

            for _, v293 in ipairs(p142.Rig.Arms) do
                p142.ArmCurl[v293.Arm] = 4 * v290 * v293.LiftSign
            end

            if v289 >= 1 then
                p141:EndGesture(p142)
            end

            return 10 * v290, 4 * v290, 0, 1 + 0.8 * v290
        end

        local Chain = v283.Chain
        local v294

        if Clock < 1.7 then
            local v295 = Clock / 1.7
            local Back = Enum.EasingStyle.Back
            local Out = Enum.EasingDirection.Out

            v294 = 5 * TweenService:GetValue(math.clamp(v295, 0, 1), Back, Out)
        elseif Clock < 2 then
            v294 = 5
        elseif Clock < 2.45 then
            v294 = lerp(5, Chain.SlapCurl, ease((Clock - 2) / 0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In))
        else
            local v297 = (Clock - 2.45) / 1.6
            local SlapCurl = Chain.SlapCurl
            local Sine = Enum.EasingStyle.Sine
            local InOut = Enum.EasingDirection.InOut

            v294 = SlapCurl * (1 - TweenService:GetValue(math.clamp(v297, 0, 1), Sine, InOut))

            if v297 >= 1 then
                p141:EndGesture(p142)
            end
        end

        p142.ArmCurl[Chain.Arm] = v294 * Chain.LiftSign

        local Tip = Chain.Tip

        if Tip and not v283.Splashed and Clock >= 2 and Tip.Y < p142.WaterY then
            v283.Splashed = true
            p142.FX.SlapPart.Position = Vector3.new(Tip.X, p142.WaterY + 0.5, Tip.Z)
            p141:Splash(p142, "Slap", p142.FX.Slap)
        end
    end

    return 0, 0, 0, 1
end

function t1.StartGesture(p144, p145) -- line: 1734
    local Rig = p145.Rig
    local v299 = Random.new()

    p145.ArmCurl = p145.ArmCurl or {}

    local t15 = {}

    for _, v300 in ipairs(Rig.Arms) do
        if v300.SlapCurl then
            table.insert(t15, v300)
        end
    end

    local v301 = if p145.Kraken then p144.KrakenShow.Pick(v299, #t15 > 0) elseif v299:NextNumber() < 0.3 or #t15 == 0 then "Roar" else "Slap"
    local v302

    if p144.KrakenShow.Owns(v301) then
        v302 = p144.KrakenShow.StartGesture(p145, v301, if #t15 > 0 then t15[v299:NextInteger(1, #t15)] else nil)
    elseif v301 == "Roar" then
        v302 = {
            Kind = "Roar",
            Clock = 0
        }

        if p144:RoarReady() then
            p144:PlayFarRoar(p145, 1 * v299:NextNumber(0.92, 1.08))
        end
    else
        v302 = {
            Kind = "Slap",
            Clock = 0,
            Chain = t15[v299:NextInteger(1, #t15)]
        }
    end

    p145.Gesture = v302

    return v302
end

function t1.EndGesture(_, p147) -- line: 1763
    p147.Gesture = nil
    p147.NextGesture = p147.Clock + Random.new():NextNumber(14, 26)
end

function t1.RelaxArms(_, p149, p150) -- line: 1768
    for v303, v304 in pairs(p149.ArmCurl) do
        local v307 = v304 + (0 - v304) * (1 - math.exp(p150 * -3))
        local ArmCurl = p149.ArmCurl

        if math.abs(v307) < 0.05 then
            v307 = nil
        end

        ArmCurl[v303] = v307
    end

    if next(p149.ArmCurl) == nil then
        p149.ArmCurl = nil
    end
end

function t1.Mark(_, p152, p153) -- line: 1778
    if p152.Marks[p153] then
        return false
    end

    p152.Marks[p153] = true

    return true
end

function t1.Hold(p154, p155, p156) -- line: 1786
    p154.Held[p155] = os.clock() + p156

    local v308 = p154.Views[p155]

    if v308 and v308.State == "Spawning" then
        p154:Remove(v308)
    end
end

function t1.Stage(p157, p158) -- line: 1794
    -- upvalues: BossEventConfig (copy)
    local v309 = BossEventConfig.Events[p158]

    if not (v309 and p157:Draws(v309)) then
        return nil
    end

    p157.Held[p158] = nil
    p157.SilentNext[p158] = nil
    p157:Spawn(p158, v309, true, true)

    local v310 = p157.Views[p158]

    if v310 and not BossEventConfig.IsActive(p158) then
        v310.Show = true
    end

    return v310
end

function t1.Release(p159, p160) -- line: 1809
    p159.Held[p160] = nil

    local v311 = p159.Views[p160]

    if v311 then
        v311.Show = nil
        v311.TimeScale = nil
    end
end

function t1.StepView(p161, p162, p163) -- line: 1818
    -- upvalues: TweenService (copy), lerp (copy), t2 (copy)
    local v312 = p163 * (p162.TimeScale or 1)

    p162.Clock += v312
    p162.Phase += v312
    p161:WatchCast(p162)

    if p162.Swim and (p162.State == "Spawning" or p162.State == "Idle" or p162.State == "Sinking" and p162.Swim.Leaving) then
        p161.Choreography.Step(p161, p162, v312)
    else
        if p162.Swim then
            p161.Choreography.Rigid(p162, v312)
        end

        if p162.State ~= "Idle" then
            p162.EyeLid = nil
        end

        local v313, v314, v315, v316, v317, v318

        if p162.State == "Spawning" then
            local v319 = p162.Clock * (p162.RiseSpeed or 1)

            if p162.Grand then
                v313, v314, v315, v316, v317 = p161.KrakenShow.Entrance(p161, p162, v319)
            else
                v313, v314, v315, v316, v317 = p161:SpawnPose(v319)
                p161:StepSwells(p162, v319)

                if p162.Loud and not p162.Roared and 2.2 + 2.8 * t2.RoarAt <= v319 then
                    p162.Roared = true
                    p161:PlayFarRoar(p162)
                end

                if v319 >= 7 then
                    p162.State = "Idle"
                    p162.RiseSpeed = nil
                end
            end

            v318 = false
        elseif p162.State == "Idle" then
            v313, v314, v315, v317 = p161:StepGesture(p162, v312)
            v316 = 1
            v318 = false
            p161.KrakenShow.Idle(p161, p162, v312)
        elseif p162.State == "Sinking" then
            v313, v314, v315, v316, v317 = p161:SinkPose(p162, p162.Clock)
            v318 = false
            p161.KrakenShow.StepExit(p162, p162.Clock, 1.1, 3.4)
        else
            if p162.State == "Gone" then
                p161:SetRates(p162)

                return
            end

            if p162.State == "Stalking" then
                v313, v314, v315, v316, v317 = p161:StepStalk(p162, v312)

                if not p161.Views[p162.Name] or p162.State ~= "Stalking" then
                    return
                end

                local v320 = p162.Stalk and p162.Stalk.Encounter

                v318 = p162.Stalk ~= nil and p162.Stalk.Phase == "Lurk" and (not v320 or v320.Phase == "Quiet")

                local v321 = p162.Stalk and p162.Stalk.Handover

                if v321 then
                    local v322 = p162.Stalk.Clock / 0.8
                    local Sine = Enum.EasingStyle.Sine
                    local InOut = Enum.EasingDirection.InOut
                    local Value = TweenService:GetValue(math.clamp(v322, 0, 1), Sine, InOut)

                    if Value >= 1 then
                        p162.Stalk.Handover = nil
                    else
                        v314 = lerp(v321.Lean, v314, Value)
                        v315 = lerp(v321.Curl, v315, Value)
                        v316 = lerp(v321.Sway, v316, Value)
                        v317 = lerp(v321.Glow, v317, Value)
                    end
                end
            else
                v313 = 0
                v314 = 0
                v315 = 0
                v316 = 1
                v317 = 1
                v318 = false
            end
        end

        p162.Offset = v313
        p162.LastLean = v314
        p162.LastCurl = v315
        p162.LastSway = v316
        p162.LastGlow = v317
        p161:SetRates(p162)

        if v318 then
            p162.LastTop = nil
            p162.LastBase = nil
        elseif not (p162.Stalk and p162.Stalk.Encounter and (p162.Stalk.Encounter.Phase == "Shrink" or p162.Stalk.Encounter.Phase == "Arrival")) then
            p161:Cross(p162, v313)
        end

        if p162.State == "Sinking" or not (p162.State ~= "Stalking" or p162.Stalk and p162.Stalk.Encounter) then
            p161:FadeByDepth(p162, v313)
        end

        if p162.ArmCurl and not p162.Gesture then
            p161:RelaxArms(p162, v312)
        end

        if not (p162.Gesture or p162.State ~= "Idle" and p162.State ~= "Stalking") then
            p161.KrakenShow.Relax(p162, v312)
        end

        p161.KrakenShow.Step(p161, p162, v312)

        if not v318 and p162.Model.Parent and p161:IsNear(p162, 4000) then
            p161:Pose(p162, v313, v314, v315, v316, v317, true)

            if p162.Stalk and p162.Stalk.Encounter and p162.Stalk.Encounter.Arrival then
                p161.Arrivals.AfterPose(p161, p162)
            end
        end

        if p162.State == "Sinking" and p162.Clock >= 4.5 then
            p161:Finish(p162)
        end
    end
end

function t1.Prewarm(p164, p165, p166) -- line: 1916
    -- upvalues: SoundService (copy), ContentProvider (copy), PrefabFolder (copy)
    if p164.Warm[p165] then
        return
    end

    local BossEvents = PrefabFolder.Get("BossEvents")
    local v323 = BossEvents and BossEvents:FindFirstChild(p166.Prefab)

    if v323 and v323:IsA("Model") then
        local clone = v323:Clone()

        clone.Name = "BossEventWarm_" .. p165

        local t16 = {}
        local t17 = {}

        for _, descendant in ipairs(clone:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
                table.insert(t16, descendant)
                table.insert(t17, descendant.CFrame)
            end
        end

        clone:PivotTo(clone:GetPivot() + Vector3.new(60000, -200, 0))
        clone.Parent = workspace
        p164.Warm[p165] = {
            Model = clone,
            Parts = t16,
            Home = t17,
            Prefab = v323
        }
        task.spawn(function() -- line: 1943
            -- upvalues: p164 (copy), clone (copy), SoundService (copy), ContentProvider (copy)
            local t18 = {
                clone
            }
            local BossEvents = SoundService:FindFirstChild("BossEvents")

            if BossEvents and not p164.SoundsWarm then
                p164.SoundsWarm = true
                table.insert(t18, BossEvents)
            end

            local function v324() -- line: 1950
                -- upvalues: t18 (copy), ContentProvider (copy)
                ContentProvider:PreloadAsync(t18)
            end

            pcall(v324)
        end)
    end
end

function t1.TakeModel(p167, p168, p169, p170) -- line: 1956
    local v325 = p167.Warm[p168]

    p167.Warm[p168] = nil
    task.delay(4, function() -- line: 1959
        -- upvalues: p167 (copy), p168 (copy), p169 (copy)
        p167:Prewarm(p168, p169)
    end)

    if v325 then
        if v325.Prefab == p170 and v325.Model.Parent then
            workspace:BulkMoveTo(v325.Parts, v325.Home, Enum.BulkMoveMode.FireCFrameChanged)
            v325.Model.WorldPivot = p170:GetPivot()

            return v325.Model
        end

        v325.Model:Destroy()
    end

    local clone = p170:Clone()

    for _, descendant in ipairs(clone:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end

    return clone
end

function t1.StripStudTex(_, p172) -- line: 1984
    -- upvalues: Players (copy)
    local EventPerformanceTier = Players.LocalPlayer:GetAttribute("EventPerformanceTier")

    if EventPerformanceTier ~= nil and EventPerformanceTier ~= "High" then
        for _, descendant in ipairs(p172:GetDescendants()) do
            if descendant:IsA("Texture") and descendant.Name == "StudTex" then
                descendant:Destroy()
            end
        end
    end
end

function t1.Spawn(p173, p174, p175, p176, p177) -- line: 1996
    -- upvalues: PrefabFolder (copy), armTipY (copy), solveSlapCurl (copy), waterSurfaceY (copy)
    local v326 = p173.Views[p174]

    if v326 then
        p173:Remove(v326)
    end

    local BossEvents = PrefabFolder.Get("BossEvents")
    local v327 = BossEvents and BossEvents:FindFirstChild(p175.Prefab)

    if v327 and v327:IsA("Model") then
        local v328 = p173:TakeModel(p174, p175, v327)

        v328.Name = "BossEvent_" .. p174
        p173:StripStudTex(v328)

        local v329 = p173:BuildRig(v328)
        local t19 = {
            Clock = 0,
            Phase = 0,
            Offset = 0,
            Name = p174,
            Model = v328,
            Rig = v329,
            CFrames = table.create(#v329.Parts),
            BaseScale = v328:GetScale(),
            State = p176 and "Spawning" or "Idle",
            WaterY = waterSurfaceY(),
            Marks = {}
        }

        t19.FX = p173:BuildFX(t19)

        for _, v330 in ipairs(v329.Arms) do
            v330.LiftSign = armTipY(v329, v330, 4) > armTipY(v329, v330, 0) and 1 or -1
            v330.SlapCurl = solveSlapCurl(v329, v330, t19.WaterY - 14)
        end

        local v331 = p173.SilentNext[p174]

        p173.SilentNext[p174] = nil
        t19.Loud = p176 and not v331

        if not p175.Choreography and #v329.Arms > 0 then
            local v332 = if p177 then nil
                elseif t19.Loud then "Grand"
                elseif p176 then "Return"
                else nil

            t19.Grand = v332
            p173.KrakenShow.Build(p173, t19)
        end

        local v333 = p175.Choreography and p173.Choreography.Specs[p175.Choreography]

        if v333 then
            p173.Choreography.Begin(p173, t19, p175, v333, if not p176 then "Patrol" elseif v331 then "Return" else "Entrance")
        elseif p176 then
            t19.Offset = -340
            p173:Pose(t19, -340, 0, t19.Grand and 0 or -6, 0, 0, false)
        else
            p173:Pose(t19, 0, 0, 0, 1, 1, false)

            local TopY, BaseY = v329.TopY, v329.BaseY

            t19.LastTop = TopY
            t19.LastBase = BaseY
        end

        v328.Parent = workspace
        p173.Views[p174] = t19

        if p176 then
            p173:PlayRumble(t19, 0.75, 1.1)

            local v334

            if not v331 and not p177 then
                v334 = p173.Controllers and p173.Controllers.Hud.MapNotifications

                if v334 then
                    v334:Event(p175.DisplayName, Color3.fromHex(p175.Color))
                end
            end
        end
    else
        warn(string.format("[BossEvent] prefab %s missing for %s", tostring(p175.Prefab), p174))
    end
end

function t1.Sink(p178, p179, p180) -- line: 2066
    local v335

    if p179.State == "Idle" then
        v335 = not p180

        if v335 then
            v335 = not p179.Swim
            v335 = v335 and math.abs(p179.Offset or 0) < 4
        end
    else
        v335 = false
    end

    local v337 = not p180 and (p179.State == "Idle" or p179.State == "Spawning")

    if v337 and p179.Swim and p178.Choreography.Leave(p178, p179) then
        return
    end

    local Encounter = p179.Encounter or p179.Stalk and p179.Stalk.Encounter

    if Encounter then
        p178:TintOut()
        p178:StopDrone()
        p178:ReleaseAim(Encounter)
    end

    p179.Encounter = nil
    p179.Gesture = nil
    p179.SinkDriven = nil
    p179.SinkFlare = v335 and 1.5 or 1

    if v335 then
        p179.SinkFrom = 14
        p179.SinkLean = nil
        p179.SinkCurl = nil
    else
        p179.SinkFrom = p179.Offset
        p179.SinkLean = p179.LastLean
        p179.SinkCurl = p179.LastCurl
    end

    p179.Clock = v335 and 0 or 1.1
    p179.State = "Sinking"
    p179.Stalk = nil
    p179.RiseSpeed = nil

    if p179.Swim then
        p178.Choreography.Exit(p178, p179)
    else
        p178.KrakenShow.Exit(p179, v337)
    end

    if v335 then
        p178:PlayFarRoar(p179, 0.85, 0.9)
        p178:PlayRumble(p179, 0.7, 1)
    end
end

function t1.Finish(p181, p182) -- line: 2100
    -- upvalues: Debris (copy)
    if p181.Views[p182.Name] == p182 then
        p181.Views[p182.Name] = nil
    end

    if p182.Travel and p182.Travel.Magnitude > 1 then
        p181.SilentNext[p182.Name] = true
    end

    p182.Model:Destroy()
    p181.KrakenShow.Stop(p182)
    p181.Choreography.Dispose(p182)

    local FX = p182.FX

    task.delay(2.2, function() -- line: 2112
        -- upvalues: FX (copy)
        FX.Bubbles.Enabled = false
        FX.Foam.Enabled = false
    end)
    Debris:AddItem(FX.Folder, 5.800000000000001)
end

function t1.Remove(p183, p184) -- line: 2119
    if p183.Views[p184.Name] == p184 then
        p183.Views[p184.Name] = nil
    end

    local Encounter = p184.Encounter or p184.Stalk and p184.Stalk.Encounter

    if Encounter then
        p183:TintOut()
        p183:StopDrone()
        p183:ReleaseAim(Encounter)
    end

    p184.Model:Destroy()
    p184.FX.Folder:Destroy()
    p183.Choreography.Dispose(p184)
end

function t1.Draws(_, p186) -- line: 2134
    return (p186.Renderer or "BossEvent") == "BossEvent"
end

function t1.ForcedCast(p187, p188) -- line: 2138
    local Encounter = p188.Encounter
    local v338 = p187:Cinematic()

    if Encounter and v338 and v338.ActiveLanding and v338.BossIndex then
        local v339 = p187:FishSchool()
        local v340 = v339 and v339:FindByIndex(v338.BossIndex)

        return if v340 and v340.name == Encounter.Fish then v338.ThrowId else nil
    end

    return nil
end

function t1.Check(p189) -- line: 2149
    -- upvalues: BossEventConfig (copy), Time (copy)
    local v341 = Time.Now()

    if BossEventConfig.ClientWorld() then
        for v342, v343 in pairs(BossEventConfig.Events) do
            if p189:Draws(v343) then
                local v344 = BossEventConfig.IsActive(v342, v341)
                local v345 = if v344 then nil else p189:ForcedCast(v343)
                local v346 = p189.Views[v342]

                if not v344 then
                    p189.Unseen[v342] = nil
                end

                if v345 then
                    local v347 = p189.Held[v342]

                    if v346 and v346.Show and v346.ShowFor and not p189.Views[v346.ShowFor] then
                        local v348 = p189.Held[v346.ShowFor]

                        if not v348 or not (os.clock() < v348) then
                            v346.Show = nil
                        end
                    end

                    if v344 then
                        if not v346 and (not v347 or not (os.clock() < v347)) then
                            p189:Spawn(v342, v343, p189.Primed and not p189.Unseen[v342])
                            p189.Unseen[v342] = nil
                        end
                    elseif not v346 and p189.RaisedFor[v342] ~= v345 then
                        p189.RaisedFor[v342] = v345
                        p189:Spawn(v342, v343, false)

                        local v349 = p189.Views[v342]

                        if v349 then
                            v349.Model.Parent = nil
                        end
                    end
                elseif BossEventConfig.DrawnHere(v342) then
                    local v350 = p189.Held[v342]

                    if v346 and v346.Show and v346.ShowFor and not p189.Views[v346.ShowFor] then
                        local v351 = p189.Held[v346.ShowFor]

                        if not v351 or not (os.clock() < v351) then
                            v346.Show = nil
                        end
                    end

                    if v344 then
                        if not v346 and (not v350 or not (os.clock() < v350)) then
                            p189:Spawn(v342, v343, p189.Primed and not p189.Unseen[v342])
                            p189.Unseen[v342] = nil
                        end
                    elseif v346 then
                        if v346.State ~= "Sinking" and not v346.Show then
                            p189:Sink(v346)
                        end
                    else
                        p189.SilentNext[v342] = nil
                    end
                else
                    if v346 then
                        p189:Remove(v346)
                    end

                    if v344 then
                        p189.Unseen[v342] = true
                    end
                end
            end
        end

        p189.Primed = true
    end
end

function t1.Init(p190) -- line: 2204
    -- upvalues: RunService (copy), BossEventConfig (copy)
    task.delay(8, function() -- line: 2205
        -- upvalues: p190 (copy), BossEventConfig (copy)
        for v352, v353 in pairs(BossEventConfig.Events) do
            if p190:Draws(v353) and BossEventConfig.DrawnHere(v352) then
                local Prewarm = p190.Prewarm
                local ok, result = pcall(Prewarm, p190, v352, v353)

                if not ok then
                    warn(string.format("[BossEvent] prewarm of %s failed: %s", v352, (tostring(result))))
                end

                task.wait()
            end
        end
    end)
    RunService.Heartbeat:Connect(function(p191) -- line: 2218
        -- upvalues: p190 (copy)
        for _, v354 in pairs(p190.Views) do
            local StepView = p190.StepView
            local ok, result = pcall(StepView, p190, v354, p191)

            if not ok then
                warn(string.format("[BossEvent] %s stopped: %s", v354.Name, (tostring(result))))
                p190:Remove(v354)
            end
        end
    end)
    task.spawn(function() -- line: 2228
        -- upvalues: p190 (copy)
        while true do
            local Check = p190.Check
            local ok, result = pcall(Check, p190)

            if not ok then
                warn(string.format("[BossEvent] check failed: %s", (tostring(result))))
            end

            task.wait(0.5)
        end
    end)
end

return t1
