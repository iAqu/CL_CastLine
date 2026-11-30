-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local v1 = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local LeviathanEventConfig = require(v1.Shared.Config.LeviathanEventConfig)
local PrefabFolder = require(v1.Shared.Modules.World.PrefabFolder)
local Sea = require(v1.Shared.Modules.World.Sea)
local Smoothstep = require(v1.Shared.Modules.Math.Smoothstep)
local Sequence = require(v1.Shared.Modules.VFX.Procedural).Sequence

v1 = {
    Arrival = require(script:WaitForChild("Arrival")),
    View = nil,
    Primed = false,
    RaisedFor = nil,
    Unseen = false
}

local _ = {
    Y = 14,
    Speed = 84,
    Bob = 8,
    BobPeriod = 11,
    Surge = 0.12,
    SurgePeriod = 17,
    BobIn = 4
}
local t1 = {
    Height = 1000,
    Lead = 2.6,
    Width = 150,
    Grow = 1.1,
    Fade = 0.8,
    CoreWidth = 0.34,
    CoreFade = 0.45,
    MoteRate = 90,
    SwellEvery = 0.9,
    Color = Color3.fromRGB(255, 208, 92)
}
local t2 = {
    Time = 11.4,
    Impact = 2.4,
    BreachAt = 7.1,
    RoarAt = 6.6,
    CrownAt = 6.9,
    GlowFrom = 5.4,
    CometStreaks = 70,
    CometEmbers = 40,
    Tidal = 10,
    TidalRadius = 34,
    Height = {
        {
            0,
            t1.Height,
            -300
        },
        { 2.4, 0, -820 },
        { 3.5, -420, 0 },
        { 4.9, -230, 150 },
        { 6.1, 0, 290 },
        { 7.1, 250, 0 },
        { 8.1, 0, -290 },
        { 8.9, -170, 0 },
        { 11.4, 14, 0 }
    },
    Speed = {
        { 0, 5 },
        { 2.4, 10 },
        { 3.5, 8 },
        { 4.9, 30 },
        { 6.1, 95 },
        { 7.1, 150 },
        { 8.1, 200 },
        { 11.4, 84 }
    },
    TidalDrops = { 18, 30 },
    TidalPuffs = { 3, 6 }
}
local t3 = {
    Amp = 0.07,
    HeadShare = 0.12,
    Falloff = 1.8,
    Length = 1.15,
    BeatHz = 0.27,
    Heave = 0.02,
    HeaveHead = 0.05,
    HeaveLag = 1.5707963267948966,
    RollDeg = 4.5,
    RollLag = 0.7,
    Bank = 0.8,
    BankMax = 22,
    BankRate = 2.2
}
local t4 = {
    FirstGap = 9,
    GapMin = 16,
    GapMax = 27,
    ShowDistance = 700,
    Patience = 14,
    BreachTime = 6.2,
    SurgeTime = 3.4,
    SurgeSpeed = 1.8,
    SurgeDip = -34,
    RoarTime = 2.8,
    RoarLift = 62,
    RoarGlow = 1,
    DipSpeed = 1.25,
    Weights = {
        Breach = 0.35,
        Dip = 0.3,
        Surge = 0.15,
        Roar = 0.2
    },
    BreachCurve = {
        { 0, 0, 0 },
        { 0.85, -78, 0 },
        { 2.25, 215, 120 },
        { 2.95, 250, 0 },
        { 4.05, 20, -330 },
        { 4.9, -70, 0 },
        { 6.2, 0, 0 }
    },
    BreachSpeedCurve = {
        { 0, 1 },
        { 0.85, 0.72 },
        { 2.2, 2.9 },
        { 3.2, 2.4 },
        { 5, 1 }
    },
    DipCurve = {
        { 0, 0, 0 },
        { 1.6, -80, -90 },
        { 2.8, -165, 0 },
        { 7, -155, 0 },
        { 8.8, -50, 90 },
        { 9.8, 0, 0 }
    }
}
local t5 = {
    Time = 6.4,
    Tail = 2.4,
    RoarAt = 1.2,
    AfterglowDelay = 0.9,
    AfterglowMotes = 80,
    AfterglowEmbers = 40,
    Height = {
        { 0, 14, 0 },
        { 1.3, 96, 0 },
        { 2.1, 88, -30 },
        { 4.4, -420, -260 },
        { 6.4, -900, -200 }
    },
    Speed = {
        { 0, 84 },
        { 1.3, 46 },
        { 2.1, 60 },
        { 4.4, 210 },
        { 6.4, 240 }
    }
}
local _ = {
    Scale = 0.45,
    Width = 1,
    Lag = 0.25
}
local t6 = {
    Gain = 0.8,
    Approach = 45,
    MinSpeed = 30,
    MaxSpeed = 320,
    Accel = 200,
    Brake = 1500,
    Turn = 0.9,
    LatAccel = 120,
    TurnSlow = 0.35
}
local t7 = {
    MinCast = 150,
    ShoreRadius = 400,
    Side = 600,
    Lead = 120,
    Weave = 40,
    WeavePeriod = 9,
    SpeedRate = 8,
    RoarGap = 150,
    Steer = {
        Gain = 2.5,
        Approach = 3000,
        MinSpeed = 40,
        MaxSpeed = 6000,
        Accel = 5000,
        Brake = 5000,
        Turn = 1.2,
        LatAccel = 2500,
        TurnSlow = 0.35
    }
}
local t8 = {
    MaxTime = 6,
    Height = {
        { 0, 14, 0 },
        { 0.8, -50, -150 },
        { 1.8, -250, -160 },
        { 2.6, -320, 0 }
    },
    Speed = {
        { 0, 84 },
        { 0.8, 190 },
        { 1.8, 300 },
        { 2.6, 280 }
    }
}
local t9 = {
    { 0, -200, 0 },
    { 1.1, -80, 150 },
    { 1.7, 30, 50 },
    { 2.5, 14, 0 }
}
local t10 = {
    Delay = 3,
    Height = {
        { 0, -200, 0 },
        { 1.8, -60, 150 },
        { 2.7, 120, 110 },
        { 3.3, 150, 0 },
        { 4.3, 20, -170 },
        { 5.1, -30, 0 },
        { 6.3, 14, 0 }
    },
    Speed = {
        { 0, 1 },
        { 1.8, 2.4 },
        { 3.3, 2.2 },
        { 5.1, 1 }
    }
}
local t11 = {
    Across = 320,
    Along = 150,
    Pace = 0.8,
    CenterOut = t7.Side
}
local t12 = {
    Early = 0.1,
    Side = 110,
    TurnIn = 2,
    MinSpeed = 220,
    LiftRef = 700,
    LiftMax = 2,
    RateMin = 0.75,
    RateMax = 1.35,
    Carry = 0.6,
    EscortMin = 1.5,
    RoarAt = 1.6,
    GlowFrom = 1.2,
    Height = {
        { 0, 0, 0 },
        { 1, -90, 0 },
        { 2.3, 220, 200 },
        { 3, 300, 0 },
        { 3.9, 70, -340 },
        { 5, -240, -170 },
        { 6.2, -320, 0 }
    }
}
local _ = {
    Side = 220,
    Below = 10,
    Span = 350,
    Speed = 130,
    DepthRate = 1.5,
    After = 0.8,
    Carry = 0.3,
    FadeOff = 0.8,
    Glow = 0.6,
    MaxTime = 16
}
local t13 = {
    Name = "LeviathanEventGrade",
    Saturation = 0.06,
    In = 1.4,
    Out = 2.2,
    PulseSaturation = 0.22,
    PulseContrast = 0.08,
    PulseIn = 0.22,
    PulseOut = 1.9,
    Tint = Color3.fromRGB(255, 249, 235),
    PulseTint = Color3.fromRGB(255, 206, 120)
}
local v2 = Color3.fromRGB(236, 250, 255)
local v3 = Color3.fromRGB(214, 244, 255)
local v4 = Color3.fromRGB(255, 212, 108)
local v5 = Color3.new(1, 1, 1)
local t14 = {
    Herald = {
        Fallback = "Growth",
        Speed = 0.42,
        Gain = 1.1
    },
    Rift = {
        Fallback = "Magic_Logo",
        Speed = 0.7,
        Gain = 0.85
    },
    Fall = {
        Fallback = "WindWoosh",
        Speed = 0.5,
        Gain = 1.35
    },
    Impact = {
        Fallback = "Thunder",
        Speed = 0.5,
        Gain = 1.3
    },
    Boom = {
        Fallback = "Magic_Explosion",
        Speed = 0.58,
        Gain = 1.1
    },
    Splash = {
        Fallback = "CastImpact",
        Speed = 0.42,
        Gain = 2.6
    },
    Swipe = {
        Fallback = "CastImpact",
        Speed = 0.72,
        Gain = 1.5
    },
    Roar = {
        Fallback = "KrakenFar",
        Speed = 0.66,
        Gain = 1.15
    },
    Crown = {
        Fallback = "Twinkle",
        Speed = 0.75,
        Gain = 0.9
    },
    Rumble = {
        Fallback = "KrakenRumble",
        Speed = 0.6,
        Gain = 1
    },
    Thump = {
        Fallback = "CastImpact",
        Speed = 0.32,
        Gain = 1.4
    },
    Whoosh = {
        Fallback = "WindWoosh",
        Speed = 0.85,
        Gain = 1.2
    },
    Chomp = {
        Fallback = "JackChomp",
        Speed = 0.7,
        Gain = 1.1
    },
    Swish = {
        Fallback = "WindWoosh",
        Speed = 1.5,
        Gain = 0.8
    }
}
local t15 = {
    Impact = {
        Column = 58,
        Droplets = 190,
        Streaks = 54,
        Mist = 10,
        Rings = true,
        Echo = true,
        Curtain = 120,
        Sound = "Splash",
        Hit = "Impact",
        Boom = true,
        Pulse = true
    },
    Breach = {
        Column = 30,
        Droplets = 110,
        Streaks = 28,
        Mist = 7,
        Rings = true,
        Echo = true,
        Curtain = 90,
        Sound = "Splash"
    },
    Plunge = {
        Column = 22,
        Droplets = 85,
        Streaks = 18,
        Mist = 5,
        Rings = true,
        Sound = "Splash"
    },
    Swipe = {
        Column = 10,
        Droplets = 46,
        Streaks = 12,
        Mist = 2,
        Rings = true,
        Sound = "Swipe"
    }
}
local t16 = {
    1.7, 0.9, 0.6
}
local t17 = {
    0.6, 1, 1.5
}
local t18 = {
    Range = 60,
    Brightness = 2.4,
    Color = Color3.fromRGB(255, 226, 150)
}
local t19 = {
    High = 1,
    Medium = 0.6,
    Low = 0.35
}

local function swell(p1) -- line: 380
    local v7 = math.sin(math.clamp(p1, 0, 1) * 3.141592653589793)

    return v7 * v7
end

local function hermite(p2, p3) -- line: 385
    if p3 <= p2[1][1] then
        return p2[1][2]
    end

    local v8 = p2[#p2]

    if not (v8[1] <= p3) then
        for i = 1, #p2 - 1 do
            local v9 = p2[i]
            local v10 = p2[i + 1]

            if p3 <= v10[1] then
                local v11 = v10[1] - v9[1]
                local v12 = (p3 - v9[1]) / v11
                local v13 = v12 * v12
                local v14 = v13 * v12

                return (2 * v14 - 3 * v13 + 1) * v9[2] + (v14 - 2 * v13 + v12) * v11 * v9[3] + (-2 * v14 + 3 * v13) * v10[2] + (v14 - v13) * v11 * v10[3]
            end
        end
    end

    return v8[2]
end

local self = setmetatable({}, {
    __mode = "k"
})

local function ramp(p4, p5) -- line: 412
    -- upvalues: hermite (copy), self (copy)
    local v16 = self[p4]

    if not v16 then
        v16 = {}

        for v17, v18 in ipairs(p4) do
            local v19 = p4[v17 - 1]
            local v20 = p4[v17 + 1]
            local v21 = 0

            if v19 and v20 then
                local v22 = v18[1] - v19[1]
                local v23 = v20[1] - v18[1]
                local v24 = (v18[2] - v19[2]) / v22
                local v25 = (v20[2] - v18[2]) / v23

                v21 = if v24 * v25 > 0 then 3 * (v22 + v23) / ((2 * v23 + v22) / v24 + (v23 + 2 * v22) / v25) else 0
            end

            v16[v17] = {
                v18[1],
                v18[2],
                v21
            }
        end

        self[p4] = v16
    end

    return (hermite(v16, p5))
end

local function entranceRun(p6) -- line: 433
    -- upvalues: t2 (copy), ramp (copy)
    local n1 = 0

    for i = 0, 159 do
        n1 += ramp(t2.Speed, (i + 0.5) / 160 * p6) * (p6 / 160)
    end

    return n1
end

local function rebased(p7, p8, p9) -- line: 442
    local t22 = {
        {
            p7[1][1],
            p8,
            p9 or p7[1][3]
        }
    }

    for i = 2, #p7 do
        t22[i] = p7[i]
    end

    return t22
end

local function peakTime(p10) -- line: 450
    local v28 = p10[1]

    for _, v29 in ipairs(p10) do
        if v29[2] > v28[2] then
            v28 = v29
        end
    end

    return v28[1]
end

local BreachCurve = t4.BreachCurve
local v30 = BreachCurve[1]

for _, v31 in ipairs(BreachCurve) do
    if v31[2] > v30[2] then
        v30 = v31
    end
end

local v32 = v30[1]

local function ghostPart(p11, p12, p13, p14) -- line: 462
    local Part = Instance.new("Part")

    Part.Name = p11
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = p12
    Part.Position = p13
    Part.Parent = p14

    return Part
end

local function emitter(p15, p16) -- line: 477
    -- upvalues: v2 (copy)
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.Color = ColorSequence.new(v2)

    for v33, v34 in pairs(p16) do
        if v33 == "Color" and typeof(v34) == "Color3" then
            ParticleEmitter.Color = ColorSequence.new(v34)
        else
            ParticleEmitter[v33] = v34
        end
    end

    ParticleEmitter.Parent = p15

    return ParticleEmitter
end

local function waterSurfaceY() -- line: 496
    local Water = workspace:FindFirstChild("Water")
    local Water2 = Water and Water:FindFirstChild("Water")

    if Water2 then
        local n2 = (-1e999)

        for _, descendant in ipairs(Water2:GetDescendants()) do
            if descendant:IsA("BasePart") then
                n2 = math.max(n2, descendant.Position.Y + descendant.Size.Y / 2)
            end
        end

        if n2 > (-1e999) then
            return n2
        end
    end

    return 15.55
end

local function transport(p17, p18, p19) -- line: 512
    local v36 = p18:Cross(p19)
    local Magnitude = v36.Magnitude

    if Magnitude < 1E-06 then
        return p17
    end

    local v38 = math.asin((math.clamp(Magnitude, -1, 1)))

    if p18:Dot(p19) < 0 then
        v38 = 3.141592653589793 - v38
    end

    return CFrame.fromAxisAngle(v36.Unit, v38) * p17
end

local function frameFrom(p20, p21, p22, p23) -- line: 525
    local v39 = p21:Cross(p22)

    if v39.Magnitude < 1E-04 then
        v39 = p21:Cross((Vector3.new(0, 1, 0)))
    end

    local Unit = v39.Unit
    local Unit2 = Unit:Cross(p21).Unit

    return CFrame.fromMatrix(p20, Unit, Unit2, -p21) * CFrame.Angles(0, 0, p23)
end

function v1.TierScale(_) -- line: 535
    -- upvalues: Players (copy), t19 (copy)
    return t19[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1
end

function v1.Ellipse(_, p26, p27, p28, p29) -- line: 540
    local v40 = p26 + p27 * p29.CenterOut
    local t24 = {}
    local t25 = {
        0
    }

    for i = 0, 512 do
        local v41 = i / 512 * 6.283185307179586

        t24[i + 1] = v40 + p28 * (p29.Across * math.cos(v41)) + p27 * (p29.Along * math.sin(v41))

        if i > 0 then
            t25[i + 1] = t25[i] + (t24[i + 1] - t24[i]).Magnitude
        end
    end

    return {
        Points = t24,
        Arc = t25,
        Total = t25[#t25]
    }
end

function v1.DropTarget(_) -- line: 553
    -- upvalues: LeviathanEventConfig (copy)
    local v42 = workspace

    for _, v43 in ipairs(LeviathanEventConfig.DropPart) do
        v42 = v42 and v42:FindFirstChild(v43)
    end

    if v42 and v42:IsA("BasePart") then
        return v42.Position
    end

    warn(string.format("leviathan_drop_part_missing: workspace.%s -- the show falls back to LeviathanEventConfig.Anchor", table.concat(LeviathanEventConfig.DropPart, ".")))

    return nil
end

function v1.Frame(_) -- line: 566
    -- upvalues: LeviathanEventConfig (copy)
    local Anchor = LeviathanEventConfig.Anchor
    local v44 = Vector3.new(Anchor.X, 0, Anchor.Z)
    local Heading = LeviathanEventConfig.Heading
    local v45 = Vector3.new(Heading.X, 0, Heading.Z)
    local v46 = if v45.Magnitude > 1E-04 then v45.Unit else Vector3.new(0, 0, -1)

    return v44, v46, (Vector3.new(-v46.Z, 0, v46.X))
end

function v1.BuildPath(p32) -- line: 575
    -- upvalues: LeviathanEventConfig (copy), t2 (copy), entranceRun (copy)
    local v48, v49, v50 = p32:Frame()
    local Path = LeviathanEventConfig.Path
    local v51 = p32:Ellipse(v48, v49, v50, Path)
    local v52 = p32:DropTarget()

    if v52 then
        local v53 = p32:PathAt(v51, v51.Total * 0.75 - entranceRun(t2.BreachAt))

        v51 = p32:Ellipse(v48 + Vector3.new(v52.X - v53.X, 0, v52.Z - v53.Z), v49, v50, Path)
    end

    v51.Origin = v48

    return v51
end

function v1.PathAt(_, p34, p35) -- line: 589
    local Arc = p34.Arc
    local v56 = p35 % p34.Total
    local v57 = 1
    local v58 = #Arc

    while v58 - v57 > 1 do
        local v59 = (v57 + v58) // 2

        if Arc[v59] <= v56 then
            v57 = v59
        else
            v58 = v59
        end
    end

    local v60 = Arc[v58] - Arc[v57]
    local v61 = if v60 > 1E-06 then (v56 - Arc[v57]) / v60 else 0

    return p34.Points[v57]:Lerp(p34.Points[v58], v61)
end

function v1.NearestArc(_, p37, p38) -- line: 606
    local n3 = 1
    local n4 = 1e999

    for v62, v63 in ipairs(p37.Points) do
        local Magnitude = Vector3.new(v63.X - p38.X, 0, v63.Z - p38.Z).Magnitude

        if Magnitude < n4 then
            n4 = Magnitude
            n3 = v62
        end
    end

    return p37.Arc[n3]
end

function v1.BuildRig(_, p40) -- line: 617
    -- upvalues: t18 (copy)
    local v66 = p40.PrimaryPart or p40:FindFirstChild("Hitbox")

    assert(v66 and v66:IsA("BasePart"), "CrownbreakerLeviathanModel has no Hitbox")

    local v68 = v66.CFrame:Inverse()
    local t26 = {
        Parts = {},
        Rest = {},
        Behind = {},
        Faded = {},
        BaseTransparency = {},
        Neon = {},
        NeonColor = {}
    }
    local t27 = {}
    local n5 = 1e999
    local n6 = (-1e999)
    local n7 = (-1e999)

    for _, child in ipairs(p40:GetChildren()) do
        if child:IsA("BasePart") then
            local v69 = v68 * child.CFrame
            local Z = v69.Position.Z
            local v70 = child.Size * 0.5

            n7 = math.max(n7, v69.Position.Y + math.abs(v69.RightVector.Y) * v70.X + math.abs(v69.UpVector.Y) * v70.Y + math.abs(v69.LookVector.Y) * v70.Z)
            table.insert(t26.Parts, child)
            table.insert(t26.Rest, v69)
            table.insert(t27, Z)
            table.insert(t26.BaseTransparency, child.Transparency)
            n5 = math.min(n5, Z)
            n6 = math.max(n6, Z)

            if child.Material == Enum.Material.Neon then
                table.insert(t26.Neon, child)
                table.insert(t26.NeonColor, child.Color)
            end
        end
    end

    for v74, v75 in ipairs(t27) do
        t26.Behind[v74] = v75 - n5
        t26.Faded[v74] = 0
    end

    t26.Length = math.max(n6 - n5, 1)
    t26.Count = #t26.Parts
    t26.Top = n7

    local n8 = (-1e999)
    local v77

    for _, v78 in ipairs(t26.Neon) do
        local Y = (v68 * v78.CFrame).Position.Y

        if n8 < Y then
            n8 = Y
            v77 = v78
        end
    end

    if v77 then
        local PointLight = Instance.new("PointLight")

        PointLight.Name = "CrownLight"
        PointLight.Color = t18.Color
        PointLight.Range = t18.Range
        PointLight.Brightness = 0
        PointLight.Shadows = false
        PointLight.Parent = v77
        t26.Light = PointLight
    end

    return t26
end

local function splashSet(p41, p42) -- line: 680
    -- upvalues: Sequence (copy), v2 (copy), v3 (copy), v4 (copy), emitter (copy)
    local v79 = math.sqrt(p42)

    return {
        Column = emitter(p41, {
            Enabled = false,
            Texture = "rbxasset://textures/particles/smoke_main.dds",
            LightEmission = 0.35,
            Acceleration = Vector3.new(0, -70, 0),
            Drag = 0.6,
            Color = v3,
            Lifetime = NumberRange.new(2.4, 3.6),
            Speed = NumberRange.new(v79 * 110, v79 * 190),
            SpreadAngle = Vector2.new(20, 20),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-30, 30),
            Size = Sequence({
                {
                    0,
                    p42 * 22
                },
                {
                    0.4,
                    p42 * 52
                },
                {
                    1,
                    p42 * 74
                }
            }),
            Transparency = Sequence({
                { 0, 0.45 },
                { 0.6, 0.7 },
                { 1, 1 }
            })
        }),
        Droplets = emitter(p41, {
            Enabled = false,
            Texture = "rbxassetid://16865903588",
            Acceleration = Vector3.new(0, -90, 0),
            Drag = 0.4,
            Color = v3,
            Lifetime = NumberRange.new(1.5, 2.6),
            Speed = NumberRange.new(v79 * 90, v79 * 170),
            SpreadAngle = Vector2.new(38, 38),
            Size = Sequence({
                {
                    0,
                    p42 * 10
                },
                {
                    1,
                    p42 * 5
                }
            }),
            Transparency = Sequence({
                { 0, 0.25 },
                { 0.8, 0.45 },
                { 1, 1 }
            })
        }),
        Streaks = emitter(p41, {
            Enabled = false,
            Texture = "rbxassetid://10439119562",
            Acceleration = Vector3.new(0, -50, 0),
            Drag = 1.8,
            Color = v2,
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Lifetime = NumberRange.new(0.7, 1.1),
            Speed = NumberRange.new(v79 * 140, v79 * 230),
            SpreadAngle = Vector2.new(32, 32),
            Size = Sequence({
                {
                    0,
                    p42 * 38
                },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0.3 },
                { 1, 1 }
            })
        }),
        Mist = emitter(p41, {
            Enabled = false,
            Texture = "rbxasset://textures/particles/smoke_main.dds",
            LightEmission = 0.2,
            Acceleration = Vector3.new(0, -4, 0),
            Lifetime = NumberRange.new(3.6, 5.2),
            Speed = NumberRange.new(v79 * 10, v79 * 22),
            SpreadAngle = Vector2.new(60, 60),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-10, 10),
            Size = Sequence({
                {
                    0,
                    p42 * 60
                },
                {
                    1,
                    p42 * 150
                }
            }),
            Transparency = Sequence({
                { 0, 0.72 },
                { 0.3, 0.82 },
                { 1, 1 }
            })
        }),
        Ring = emitter(p41, {
            Enabled = false,
            Texture = "rbxassetid://10176632695",
            Color = v4,
            Lifetime = NumberRange.new(2.2),
            Speed = NumberRange.new(0.25),
            SpreadAngle = Vector2.new(0, 0),
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Size = Sequence({
                {
                    0,
                    p42 * 110
                },
                {
                    1,
                    p42 * 900
                }
            }),
            Transparency = Sequence({
                { 0, 0.25 },
                { 0.6, 0.6 },
                { 1, 1 }
            })
        }),
        Echo = emitter(p41, {
            Enabled = false,
            Texture = "rbxassetid://10176632695",
            Lifetime = NumberRange.new(1.7),
            Speed = NumberRange.new(0.25),
            SpreadAngle = Vector2.new(0, 0),
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Size = Sequence({
                {
                    0,
                    p42 * 70
                },
                {
                    1,
                    p42 * 620
                }
            }),
            Transparency = Sequence({
                { 0, 0.3 },
                { 0.6, 0.65 },
                { 1, 1 }
            })
        })
    }
end

local function wakeSet(p43) -- line: 767
    -- upvalues: Sequence (copy), v3 (copy), emitter (copy)
    return {
        Foam = emitter(p43, {
            LockedToPart = false,
            Texture = "rbxasset://textures/particles/smoke_main.dds",
            LightEmission = 0.4,
            Lifetime = NumberRange.new(2.4, 3.6),
            Speed = NumberRange.new(1, 5),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-15, 15),
            Size = Sequence({
                { 0, 24 },
                { 1, 58 }
            }),
            Transparency = Sequence({
                { 0, 1 },
                { 0.25, 0.8 },
                { 1, 1 }
            })
        }),
        Bubbles = emitter(p43, {
            LockedToPart = false,
            Texture = "rbxassetid://77024587778878",
            Acceleration = Vector3.new(0, 8, 0),
            Color = v3,
            Lifetime = NumberRange.new(1, 1.8),
            Speed = NumberRange.new(8, 18),
            SpreadAngle = Vector2.new(14, 14),
            Size = Sequence({
                { 0, 5 },
                { 0.5, 12 },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0.45 },
                { 0.7, 0.62 },
                { 1, 1 }
            })
        }),
        Spray = emitter(p43, {
            LockedToPart = false,
            Texture = "rbxassetid://16865903588",
            Acceleration = Vector3.new(0, -110, 0),
            Color = v3,
            Lifetime = NumberRange.new(0.8, 1.4),
            Speed = NumberRange.new(34, 78),
            SpreadAngle = Vector2.new(42, 42),
            Size = Sequence({
                { 0, 9 },
                { 1, 5 }
            }),
            Transparency = Sequence({
                { 0, 0.2 },
                { 1, 1 }
            })
        })
    }
end

function v1.BuildFX(p44, p45) -- line: 809
    -- upvalues: Sequence (copy), v3 (copy), v4 (copy), emitter (copy), splashSet (copy), wakeSet (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = "LeviathanEventFX"

    local WaterY = p45.WaterY
    local v80 = p44:PathAt(p45.Path, p45.EntryArc)
    local v81 = Vector3.new(v80.X, WaterY, v80.Z)
    local v82 = v81 + Vector3.new(0, 0.5, 0)
    local Part = Instance.new("Part")

    Part.Name = "Splash"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(180, 1, 180)
    Part.Position = v82
    Part.Parent = Folder

    local v83 = v81 + Vector3.new(0, 0.5, 0)
    local Part2 = Instance.new("Part")

    Part2.Name = "Swipe"
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Transparency = 1
    Part2.Size = Vector3.new(120, 1, 120)
    Part2.Position = v83
    Part2.Parent = Folder

    local v84 = v81 + Vector3.new(0, 90, 0)
    local Part3 = Instance.new("Part")

    Part3.Name = "Curtain"
    Part3.Anchored = true
    Part3.CanCollide = false
    Part3.CanQuery = false
    Part3.CanTouch = false
    Part3.CastShadow = false
    Part3.Transparency = 1
    Part3.Size = Vector3.new(180, 150, 180)
    Part3.Position = v84
    Part3.Parent = Folder

    local v85 = v81 + Vector3.new(0, 30, 0)
    local Part4 = Instance.new("Part")

    Part4.Name = "Aura"
    Part4.Anchored = true
    Part4.CanCollide = false
    Part4.CanQuery = false
    Part4.CanTouch = false
    Part4.CastShadow = false
    Part4.Transparency = 1
    Part4.Size = Vector3.new(160, 40, 160)
    Part4.Position = v85
    Part4.Parent = Folder

    local t28 = {
        Folder = Folder,
        SplashPart = Part,
        CurtainPart = Part3,
        AuraPart = Part4,
        Splash = splashSet(Part, 1),
        Swipe = splashSet(Part2, 0.45),
        Wakes = {},
        WakeParts = {}
    }

    for i = 1, 3 do
        local v86 = "Wake" .. i
        local v87 = v81 + Vector3.new(0, 0.5, 0)
        local Part = Instance.new("Part")

        Part.Name = v86
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(110, 1, 110)
        Part.Position = v87
        Part.Parent = Folder
        t28.WakeParts[i] = Part
        t28.Wakes[i] = wakeSet(Part)
    end

    t28.Aura = emitter(Part4, {
        LockedToPart = false,
        Texture = "rbxassetid://16865903588",
        Acceleration = Vector3.new(0, 10, 0),
        Drag = 0.7,
        Color = v4,
        Lifetime = NumberRange.new(2.2, 3.6),
        Speed = NumberRange.new(6, 20),
        SpreadAngle = Vector2.new(30, 30),
        Size = Sequence({
            { 0, 0 },
            { 0.25, 15 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.35 },
            { 0.7, 0.55 },
            { 1, 1 }
        })
    })
    t28.Swell = emitter(Part, {
        Enabled = false,
        Texture = "rbxassetid://10176632695",
        Color = v4,
        Lifetime = NumberRange.new(2.6),
        Speed = NumberRange.new(0.25),
        SpreadAngle = Vector2.new(0, 0),
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Size = Sequence({
            { 0, 60 },
            { 1, 760 }
        }),
        Transparency = Sequence({
            { 0, 0.5 },
            { 0.5, 0.72 },
            { 1, 1 }
        })
    })
    t28.Curtain = emitter(Part3, {
        Enabled = false,
        LockedToPart = false,
        Texture = "rbxassetid://16865903588",
        Acceleration = Vector3.new(0, -90, 0),
        Color = v3,
        EmissionDirection = Enum.NormalId.Bottom,
        Lifetime = NumberRange.new(1.4, 2.2),
        Speed = NumberRange.new(0, 10),
        SpreadAngle = Vector2.new(22, 22),
        Size = Sequence({
            { 0, 11 },
            { 1, 6 }
        }),
        Transparency = Sequence({
            { 0, 0.15 },
            { 1, 1 }
        })
    })
    t28.Emitters = {}

    for _, descendant in ipairs(Folder:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            table.insert(t28.Emitters, descendant)
        end
    end

    Folder.Parent = workspace

    return t28
end

function v1.BuildRift(_, p47) -- line: 889
    -- upvalues: Sequence (copy), t1 (copy), v4 (copy), emitter (copy)
    local RiftBase = p47.RiftBase
    local v88 = t1.Height + p47.Rig.Length + 200

    local function column(p48) -- line: 893
        -- upvalues: p47 (copy), RiftBase (copy), v88 (copy), t1 (copy)
        local Part = Instance.new("Part")

        Part.Name = p48
        Part.Shape = Enum.PartType.Cylinder
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Material = Enum.Material.Neon
        Part.Color = t1.Color
        Part.Transparency = 1
        Part.Size = Vector3.new(v88, 0.2, 0.2)
        Part.CFrame = CFrame.new(RiftBase + Vector3.new(0, v88 / 2, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)
        Part.Parent = p47.FX.Folder

        return Part
    end

    local Rift = column("Rift")

    p47.FX.RiftCore = column("RiftCore")

    local v90 = RiftBase + Vector3.new(0, 95, 0)
    local Folder = p47.FX.Folder
    local Part = Instance.new("Part")

    Part.Name = "RiftColumn"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(120, 190, 120)
    Part.Position = v90
    Part.Parent = Folder
    p47.FX.Rift = Rift
    p47.FX.RiftColumn = Part
    p47.FX.Motes = emitter(Part, {
        LockedToPart = false,
        Texture = "rbxassetid://10439119562",
        Drag = 0.4,
        Color = v4,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Lifetime = NumberRange.new(1.6, 2.6),
        Speed = NumberRange.new(90, 200),
        SpreadAngle = Vector2.new(12, 12),
        EmissionDirection = Enum.NormalId.Top,
        Size = Sequence({
            { 0, 14 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.25 },
            { 1, 1 }
        })
    })
end

function v1.Center(_, p50) -- line: 932
    local LastPosition = p50.LastPosition

    return (Vector3.new(LastPosition.X, p50.WaterY, LastPosition.Z))
end

function v1.IsNear(p51, p52, p53) -- line: 937
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        return (CurrentCamera.CFrame.Position - p51:Center(p52)).Magnitude <= p53
    end

    return false
end

function v1.Play(p54, p55, p56, p57, p58) -- line: 945
    -- upvalues: SoundService (copy), t14 (copy)
    local v91 = t14[p56]

    if not (v91 and p54:IsNear(p55, 3200)) then
        return false
    end

    local BossEvents = SoundService:FindFirstChild("BossEvents")
    local v92 = BossEvents and BossEvents:FindFirstChild("Leviathan" .. p56) or SoundService:FindFirstChild(v91.Fallback, true)

    if v92 and v92:IsA("Sound") then
        p54.Modules.Sound.Play({
            Name = v92.Name,
            PlaybackSpeed = v91.Speed * (p57 or 1),
            VolumeScale = v91.Gain * (p58 or 1)
        })

        return true
    end

    return false
end

function v1.Splash(p59, p60, p61, p62, p63) -- line: 968
    -- upvalues: t15 (copy)
    local v93 = t15[p61]

    if not (v93 and p59:IsNear(p60, 6000)) then
        return
    end

    p62.Column.Parent.Position = Vector3.new(p63.X, p60.WaterY + 0.5, p63.Z)

    local v95 = p59:TierScale()

    for _, v96 in ipairs({ "Column", "Droplets", "Streaks", "Mist" }) do
        if v93[v96] then
            p62[v96]:Emit((math.max(math.floor(v93[v96] * v95), 1)))
        end
    end

    if v93.Curtain then
        p60.FX.Curtain:Emit((math.max(math.floor(v93.Curtain * v95), 1)))
    end

    if v93.Rings then
        p62.Ring:Emit(1)
        task.delay(0.12, function() -- line: 988
            -- upvalues: p62 (copy), v93 (copy), v95 (copy)
            if p62.Ring.Parent then
                p62.Echo:Emit(1)

                if v93.Echo then
                    p62.Column:Emit((math.floor((v93.Column or 0) * 0.5 * v95)))
                    p62.Streaks:Emit((math.floor((v93.Streaks or 0) * 0.5 * v95)))
                end
            end
        end)
    end

    if v93.Sound then
        p59:Play(p60, v93.Sound)
    end

    if v93.Hit then
        p59:Play(p60, v93.Hit)
    end

    if v93.Boom then
        task.delay(0.08, function() -- line: 1007
            -- upvalues: p59 (copy), p60 (copy)
            p59:Play(p60, "Boom")
        end)
    end

    if v93.Pulse then
        p59:Pulse(p60)
    end

    if p61 == "Impact" then
        p59:TidalRing(p60, p63)
    end
end

function v1.Pulse(p64, p65) -- line: 1019
    -- upvalues: TweenService (copy), Debris (copy), Lighting (copy), t13 (copy), v5 (copy)
    if not p64:IsNear(p65, 3200) then
        return
    end

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

    ColorCorrectionEffect.Name = "LeviathanEventPulse"
    ColorCorrectionEffect.TintColor = v5
    ColorCorrectionEffect.Parent = Lighting
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(t13.PulseIn, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        TintColor = t13.PulseTint,
        Saturation = t13.PulseSaturation,
        Contrast = t13.PulseContrast
    }):Play()
    task.delay(t13.PulseIn, function() -- line: 1032
        -- upvalues: ColorCorrectionEffect (copy), TweenService (copy), t13 (copy), v5 (copy)
        if ColorCorrectionEffect.Parent then
            TweenService:Create(ColorCorrectionEffect, TweenInfo.new(t13.PulseOut, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Saturation = 0,
                Contrast = 0,
                TintColor = v5
            }):Play()
        end
    end)
    Debris:AddItem(ColorCorrectionEffect, t13.PulseIn + t13.PulseOut + 0.1)
end

function v1.GradeIn(p66) -- line: 1045
    -- upvalues: TweenService (copy), Lighting (copy), t13 (copy), v5 (copy)
    if p66.Grade then
        return
    end

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

    ColorCorrectionEffect.Name = t13.Name
    ColorCorrectionEffect.TintColor = v5
    ColorCorrectionEffect.Parent = Lighting
    p66.Grade = ColorCorrectionEffect
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(t13.In, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        TintColor = t13.Tint,
        Saturation = t13.Saturation
    }):Play()
end

function v1.GradeOut(p67) -- line: 1060
    -- upvalues: TweenService (copy), Debris (copy), t13 (copy), v5 (copy)
    local Grade = p67.Grade

    p67.Grade = nil

    if Grade then
        TweenService:Create(Grade, TweenInfo.new(t13.Out, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Saturation = 0,
            TintColor = v5
        }):Play()
        Debris:AddItem(Grade, t13.Out + 0.1)
    end
end

function v1.HeadHeight(_, p69, p70) -- line: 1073
    -- upvalues: Smoothstep (copy), t2 (copy), t4 (copy), hermite (copy)
    local v104 = p69.Clock + p70

    if p69.State == "Entrance" then
        return (hermite(t2.Height, v104))
    end

    if p69.State == "Sinking" then
        return (hermite(p69.SinkHeight, v104))
    end

    if p69.State == "Dive" then
        return (hermite(p69.DiveHeight, v104))
    end

    if p69.State == "Strike" then
        return (hermite(p69.Strike.Height, v104))
    end

    if p69.State == "Deep" then
        return p69.DeepHeight + p69.DeepClimb * p70
    end

    local Lift = p69.Lift
    local v105, v106

    if Lift then
        v105 = Lift[#Lift][1]
        v106 = v104 < v105
    end

    if Lift and v106 then
        return (hermite(Lift, v104))
    end

    if not Lift then
        v105 = 0
    end

    local v109 = 14 + 8 * Smoothstep((v104 - v105) / 4) * math.sin(v104 / 11 * 6.283185307179586)
    local Gesture = p69.Gesture

    if Gesture then
        local v110 = Gesture.Clock + p70

        if Gesture.Kind == "Breach" then
            return v109 + hermite(t4.BreachCurve, v110)
        end

        if Gesture.Kind == "Dip" then
            return v109 + hermite(t4.DipCurve, v110)
        end

        local v113 = math.sin(math.clamp(v110 / Gesture.Duration, 0, 1) * 3.141592653589793)
        local v114 = v113 * v113

        v109 += (if Gesture.Kind == "Roar" then t4.RoarLift else t4.SurgeDip) * v114
    end

    return v109
end

function v1.HeadSpeed(p71, p72) -- line: 1116
    -- upvalues: t2 (copy), ramp (copy)
    if p72.State == "Entrance" then
        return (ramp(t2.Speed, p72.Clock))
    end

    if p72.State == "Sinking" then
        return (ramp(p72.SinkSpeed, p72.Clock))
    end

    if p72.State == "Dive" then
        return (ramp(p72.DiveSpeed, p72.Clock))
    end

    return p71:CruiseSpeed(p72)
end

function v1.CruiseSpeed(_, p74) -- line: 1129
    -- upvalues: t4 (copy), ramp (copy)
    local v116 = 84 * (1 + 0.12 * math.sin(p74.Clock / 17 * 6.283185307179586))
    local Lift = p74.Lift

    if p74.LiftPace and Lift and p74.Clock < Lift[#Lift][1] then
        v116 *= ramp(p74.LiftPace, p74.Clock)
    end

    local Gesture = p74.Gesture

    if Gesture then
        if Gesture.Kind == "Breach" then
            return v116 * ramp(t4.BreachSpeedCurve, Gesture.Clock)
        end

        local v119 = math.sin(math.clamp(Gesture.Clock / Gesture.Duration, 0, 1) * 3.141592653589793)
        local v120 = v119 * v119

        if Gesture.Kind == "Surge" then
            return v116 * (1 + (t4.SurgeSpeed - 1) * v120)
        end

        if Gesture.Kind == "Dip" then
            return v116 * (1 + (t4.DipSpeed - 1) * v120)
        end

        v116 *= 1 - v120 * 0.45
    end

    return v116
end

function v1.HeadPoint(p75, p76, p77) -- line: 1153
    local v121 = if p76.Free then p76.Flat + p76.Vel * p77 else p75:PathAt(p76.Path, p76.Distance + p75:HeadSpeed(p76) * p77)

    return (Vector3.new(v121.X, p76.WaterY + p75:HeadHeight(p76, p77), v121.Z))
end

function v1.PushTrail(_, p79, p80) -- line: 1163
    local Trail = p79.Trail

    table.insert(Trail, {
        Arc = p79.Arc,
        CF = p80
    })

    local v123 = p79.Arc - p79.Rig.Length - 80
    local v124 = p79.Start

    while v124 < #Trail - 1 and Trail[v124 + 1].Arc < v123 do
        v124 += 1
    end

    if v124 > 600 then
        local v125 = #Trail - v124 + 1

        table.move(Trail, v124, #Trail, 1)

        for i = v125 + 1, #Trail do
            Trail[i] = nil
        end

        v124 = 1
    end

    p79.Start = v124
end

function v1.SampleTrail(_, p82, p83) -- line: 1183
    local Trail, Start = p82.Trail, p82.Start
    local v126 = #Trail

    if p83 <= Trail[Start].Arc then
        return Trail[Start].CF
    end

    if Trail[v126].Arc <= p83 then
        return Trail[v126].CF
    end

    while v126 - Start > 1 do
        local v127 = (Start + v126) // 2

        if Trail[v127].Arc <= p83 then
            Start = v127
        else
            v126 = v127
        end
    end

    local v128 = Trail[v126].Arc - Trail[Start].Arc
    local v129 = if v128 > 1E-06 then (p83 - Trail[Start].Arc) / v128 else 0

    return Trail[Start].CF:Lerp(Trail[v126].CF, v129)
end

local function swayAt(p84, p85) -- line: 1206
    local Rig = p84.Rig
    local v131 = 0.12 + 0.88 * math.clamp(p85 / Rig.Length, 0, 1) ^ 1.8

    return 0.07 * Rig.Length * v131 * p84.Beat * math.sin(p84.Phase - p84.Wavenumber * p85)
end

local function heaveAt(p86, p87) -- line: 1213
    local Rig = p86.Rig
    local v135 = 0.05 + 0.95 * math.clamp(p87 / Rig.Length, 0, 1) ^ 1.8

    return 0.02 * Rig.Length * v135 * p86.Beat * math.sin(p86.Phase - p86.Wavenumber * p87 + 1.5707963267948966)
end

function v1.Pose(p88, p89) -- line: 1220
    -- upvalues: t3 (copy)
    local Rig, CFrames = p89.Rig, p89.CFrames
    local v138 = Rig.Length * 0.02
    local v139 = 0.07853981633974483 * p89.Beat
    local WaterY = p89.WaterY
    local Faded = Rig.Faded
    local v140 = p89.Veil or 0
    local v141 = p89.DeepFade or 1

    for i = 1, Rig.Count do
        local v142 = Rig.Behind[i]
        local v143 = p88:SampleTrail(p89, p89.Arc - v142)
        local Rig2 = p89.Rig
        local v145 = math.clamp(v142 / Rig2.Length, 0, 1)
        local v146 = t3.HeadShare + (1 - t3.HeadShare) * v145 ^ t3.Falloff
        local v149 = t3.Amp * Rig2.Length * v146 * p89.Beat * math.sin(p89.Phase - p89.Wavenumber * v142)
        local Rig3 = p89.Rig
        local v151 = math.clamp(v142 / Rig3.Length, 0, 1)
        local v152 = t3.HeaveHead + (1 - t3.HeaveHead) * v151 ^ t3.Falloff
        local v155 = t3.Heave * Rig3.Length * v152 * p89.Beat * math.sin(p89.Phase - p89.Wavenumber * v142 + t3.HeaveLag)
        local v156 = v142 + v138
        local Rig4 = p89.Rig
        local v158 = math.clamp(v156 / Rig4.Length, 0, 1)
        local v159 = t3.HeadShare + (1 - t3.HeadShare) * v158 ^ t3.Falloff
        local v162 = t3.Amp * Rig4.Length * v159 * p89.Beat * math.sin(p89.Phase - p89.Wavenumber * v156)
        local v163 = v142 - v138
        local Rig5 = p89.Rig
        local v165 = math.clamp(v163 / Rig5.Length, 0, 1)
        local v166 = t3.HeadShare + (1 - t3.HeadShare) * v165 ^ t3.Falloff
        local v169 = (v162 - t3.Amp * Rig5.Length * v166 * p89.Beat * math.sin(p89.Phase - p89.Wavenumber * v163)) / (2 * v138)
        local v170 = v142 + v138
        local Rig6 = p89.Rig
        local v172 = math.clamp(v170 / Rig6.Length, 0, 1)
        local v173 = t3.HeaveHead + (1 - t3.HeaveHead) * v172 ^ t3.Falloff
        local v176 = t3.Heave * Rig6.Length * v173 * p89.Beat * math.sin(p89.Phase - p89.Wavenumber * v170 + t3.HeaveLag)
        local v177 = v142 - v138
        local Rig7 = p89.Rig
        local v179 = math.clamp(v177 / Rig7.Length, 0, 1)
        local v180 = t3.HeaveHead + (1 - t3.HeaveHead) * v179 ^ t3.Falloff
        local v183 = (v176 - t3.Heave * Rig7.Length * v180 * p89.Beat * math.sin(p89.Phase - p89.Wavenumber * v177 + t3.HeaveLag)) / (2 * v138)
        local v185 = v139 * math.sin(p89.Phase - p89.Wavenumber * v142 + 0.7)
        local v186 = Rig.Rest[i]
        local v187 = v143 * CFrame.new(v149, v155, 0) * CFrame.fromEulerAnglesYXZ(-math.atan(v183), math.atan(v169), v185) * CFrame.new(0, 0, -v186.Position.Z) * v186

        CFrames[i] = v187

        local v190 = math.max(math.clamp((WaterY - v187.Position.Y) / 500, 0, 1) * v141, v140)

        if math.abs(v190 - Faded[i]) >= 0.04 then
            Faded[i] = v190

            local v192 = Rig.BaseTransparency[i]

            Rig.Parts[i].Transparency = v192 + (1 - v192) * v190
        end
    end

    workspace:BulkMoveTo(Rig.Parts, CFrames, Enum.BulkMoveMode.FireCFrameChanged)
    p89.Station = {
        p88:SampleTrail(p89, p89.Arc).Position,
        p88:SampleTrail(p89, p89.Arc - Rig.Length * 0.5).Position,
        p88:SampleTrail(p89, p89.Arc - Rig.Length).Position
    }
end

function v1.SetGlow(_, p91, p92) -- line: 1263
    -- upvalues: v5 (copy), t18 (copy)
    local Glow = p91.Glow
    local v193 = if Glow then math.abs(p91.Glow - p92) < 0.03 else nil

    if Glow and v193 then
        return
    end

    p91.Glow = p92

    local Rig = p91.Rig
    local v195 = math.clamp(p92, 0, 1)

    for v196, v197 in ipairs(Rig.Neon) do
        v197.Color = Rig.NeonColor[v196]:Lerp(v5, v195)
    end

    if Rig.Light then
        Rig.Light.Brightness = t18.Brightness * v195
    end
end

function v1.PlaceFX(_, p94) -- line: 1278
    local FX, Station, WaterY = p94.FX, p94.Station, p94.WaterY
    local v198 = Station[1]

    FX.WakeParts[1].Position = Vector3.new(v198.X, WaterY + 0.5, v198.Z)

    local v201 = Station[2]

    FX.WakeParts[2].Position = Vector3.new(v201.X, WaterY + 0.5, v201.Z)

    local v204 = Station[3]

    FX.WakeParts[3].Position = Vector3.new(v204.X, WaterY + 0.5, v204.Z)

    local v207 = Station[1]

    if Station[2].Y > v207.Y then
        v207 = Station[2]
    end

    FX.CurtainPart.Position = Vector3.new(v207.X, math.max(v207.Y, WaterY + 90), v207.Z)
    FX.AuraPart.Position = Station[2] + Vector3.new(0, 24, 0)
end

function v1.SetRates(p95, p96) -- line: 1294
    -- upvalues: t16 (copy), t17 (copy)
    local v210 = p95:TierScale()
    local v211 = p96.Height > -30
    local v213 = math.clamp(p96.Speed / 84, 0.4, 3)

    for v214, v215 in ipairs(p96.FX.Wakes) do
        local v216 = t16[v214]
        local v217 = t17[v214]

        v215.Foam.Rate = (if v211 then 34 * v216 else 8) * v210
        v215.Bubbles.Rate = (v211 and 44 or 79.2) * v217 * v210
        v215.Spray.Rate = (if v211 then v213 * 45 * v216 else 0) * v210
    end

    p96.FX.Aura.Rate = (v211 and 45 or 0) * v210
end

function v1.StepCrossings(p97, p98) -- line: 1307
    local Height = p98.Height
    local v218 = p98.LastHeight or Height

    p98.LastHeight = Height

    if v218 > 0 and Height <= 0 then
        local PlungeKind = p98.PlungeKind

        if not PlungeKind then
            PlungeKind = if p98.Entered then "Plunge" else "Impact"
        end

        p98.PlungeKind = nil
        p98.Entered = true
        p97:Splash(p98, PlungeKind, p98.FX.Splash, p98.Station[1])
    elseif v218 <= 0 and Height > 0 then
        p97:Splash(p98, "Breach", p98.FX.Splash, p98.Station[1])
    end

    local v219 = p98.Station[3].Y - p98.WaterY
    local v220 = p98.LastTailY or v219

    p98.LastTailY = v219

    if p98.Entered and v220 > 0 ~= (v219 > 0) then
        p97:Splash(p98, "Swipe", p98.FX.Swipe, p98.Station[3])
    end
end

function v1.StepRift(p99, p100, p101) -- line: 1329
    -- upvalues: TweenService (copy), Debris (copy), Smoothstep (copy), t1 (copy), t2 (copy)
    local Rift = p100.FX.Rift

    if not Rift then
        return
    end

    local RiftCore = p100.FX.RiftCore

    p100.RiftClock += p101

    local RiftClock = p100.RiftClock

    if t1.Lead + t2.Impact <= RiftClock then
        p100.FX.Motes.Rate = 0
        p100.FX.Rift = nil

        local v221 = TweenInfo.new(t1.Grow, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

        for _, v222 in ipairs({ Rift, RiftCore }) do
            TweenService:Create(v222, v221, {
                Transparency = 1
            }):Play()
            Debris:AddItem(v222, t1.Grow + 0.1)
        end

        Debris:AddItem(p100.FX.RiftColumn, t1.Grow + 4)
    else
        local v223 = Smoothstep(RiftClock / t1.Grow)
        local v225 = math.max(t1.Width * v223, 0.2)

        Rift.Transparency = 1 - (1 - t1.Fade) * v223
        Rift.Size = Vector3.new(Rift.Size.X, v225, v225)
        RiftCore.Transparency = 1 - (1 - t1.CoreFade) * v223
        RiftCore.Size = Vector3.new(RiftCore.Size.X, v225 * t1.CoreWidth, v225 * t1.CoreWidth)
        p100.FX.Motes.Rate = t1.MoteRate * v223 * p99:TierScale()

        local v228 = p100.RiftSwells or 0

        if (v228 + 1) * t1.SwellEvery <= RiftClock then
            p100.RiftSwells = v228 + 1
            p100.FX.Swell:Emit(1)
        end
    end
end

function v1.StartGesture(_, p103, p104) -- line: 1365
    -- upvalues: t4 (copy)
    local v229 = p104 or "Breach"

    if not p104 then
        local v230 = math.random()
        local n9 = 0

        for v231, v232 in pairs(t4.Weights) do
            n9 += v232

            if v230 <= n9 then
                v229 = v231
                break
            end
        end
    end

    local BreachTime = t4.BreachTime

    if v229 == "Surge" then
        BreachTime = t4.SurgeTime
    elseif v229 == "Roar" then
        BreachTime = t4.RoarTime
    elseif v229 == "Dip" then
        BreachTime = t4.DipCurve[#t4.DipCurve][1]
    end

    p103.Gesture = {
        Clock = 0,
        Fired = false,
        Kind = v229,
        Duration = BreachTime
    }
    p103.NextGesture = p103.Clock + BreachTime + math.random(t4.GapMin, t4.GapMax)
end

function v1.StepGesture(p105, p106, p107) -- line: 1391
    -- upvalues: t4 (copy)
    local Gesture = p106.Gesture

    if Gesture then
        Gesture.Clock += p107

        if Gesture.Clock >= Gesture.Duration then
            p106.Gesture = nil

            return 0
        end

        local v234 = math.sin(Gesture.Clock / Gesture.Duration * 3.141592653589793)

        if Gesture.Kind == "Roar" then
            if not Gesture.Fired and Gesture.Clock >= t4.RoarTime * 0.3 then
                Gesture.Fired = true
                p105:Play(p106, "Roar")
                p105:Play(p106, "Crown", 1, 0.7)
                p106.FX.Swell:Emit(1)
            end

            return t4.RoarGlow * v234
        end

        if not Gesture.Fired then
            if Gesture.Kind ~= "Breach" or not (Gesture.Clock >= t4.BreachTime * 0.45) then
                if Gesture.Kind == "Surge" or Gesture.Kind == "Dip" then
                    Gesture.Fired = true
                    p106.FX.Swell:Emit(1)
                end
            else
                Gesture.Fired = true
                p105:Play(p106, "Roar", 1.1, 0.85)
            end
        end

        return v234 * 0.45
    end

    local Magnitude = (Vector3.new(p106.LastPosition.X, 0, p106.LastPosition.Z) - p106.Path.Origin).Magnitude
    local v235 = Magnitude < (p106.ShoreDistance or 1e999)

    p106.ShoreDistance = Magnitude

    if p106.Clock >= p106.NextGesture and (p106.State == "Linger" or Magnitude <= t4.ShowDistance and v235 or p106.Clock >= p106.NextGesture + t4.Patience) then
        p105:StartGesture(p106)
    end

    return 0
end

function v1.StepComet(p108, p109) -- line: 1436
    -- upvalues: Sequence (copy), t2 (copy), v4 (copy), emitter (copy)
    local Comet = p109.Comet
    local v236

    if Comet ~= nil then
        v236 = Comet
    else
        local v237 = p109.Rig.Light and p109.Rig.Light.Parent

        if not v237 then
            p109.Comet = false

            return
        end

        local Attachment = Instance.new("Attachment")

        Attachment.Name = "Comet"
        Attachment.Parent = v237
        v236 = {
            Streaks = emitter(Attachment, {
                LockedToPart = false,
                Texture = "rbxassetid://10439119562",
                Drag = 1,
                Color = v4,
                Orientation = Enum.ParticleOrientation.VelocityParallel,
                Lifetime = NumberRange.new(0.6, 1.1),
                Speed = NumberRange.new(2, 10),
                SpreadAngle = Vector2.new(180, 180),
                Size = Sequence({
                    { 0, 16 },
                    { 1, 0 }
                }),
                Transparency = Sequence({
                    { 0, 0.25 },
                    { 1, 1 }
                })
            }),
            Embers = emitter(Attachment, {
                LockedToPart = false,
                Texture = "rbxassetid://16865903588",
                Acceleration = Vector3.new(0, 6, 0),
                Drag = 0.8,
                Color = v4,
                Lifetime = NumberRange.new(1.2, 2.2),
                Speed = NumberRange.new(4, 16),
                SpreadAngle = Vector2.new(180, 180),
                Size = Sequence({
                    { 0, 0 },
                    { 0.2, 8 },
                    { 1, 0 }
                }),
                Transparency = Sequence({
                    { 0, 0.3 },
                    { 0.7, 0.5 },
                    { 1, 1 }
                })
            })
        }
        p109.Comet = v236
    end

    if v236 then
        local v238 = p109.State == "Entrance" and p109.Clock < t2.Impact and (p109.Height or 0) > 0

        if v238 ~= v236.On then
            v236.On = v238

            local v239 = p108:TierScale()
            local Streaks = v236.Streaks

            if v238 then
                Streaks.Rate = t2.CometStreaks * v239
            else
                Streaks.Rate = 0
            end

            local Embers = v236.Embers

            if v238 then
                Embers.Rate = t2.CometEmbers * v239
            else
                Embers.Rate = 0
            end
        end
    end
end

function v1.TidalRing(p110, p111, p112) -- line: 1487
    -- upvalues: Debris (copy), Sequence (copy), t2 (copy), v3 (copy), emitter (copy)
    local v240 = p110:TierScale()
    local v241 = Random.new()
    local v242 = v241:NextNumber(0, 6.283185307179586)

    for i = 1, t2.Tidal do
        local v243 = v242 + 6.283185307179586 * (i - 1) / t2.Tidal + v241:NextNumber(-0.22, 0.22)
        local v246 = Vector3.new(math.cos(v243), 0, (math.sin(v243)))
        local v248 = Vector3.new(p112.X, p111.WaterY + 1, p112.Z) + v246 * t2.TidalRadius * v241:NextNumber(0.8, 1.25)
        local v250 = math.rad((v241:NextNumber(28, 48)))
        local Unit = (v246 * math.cos(v250) + Vector3.new(0, 1, 0) * math.sin(v250)).Unit
        local Folder = p111.FX.Folder
        local Part = Instance.new("Part")

        Part.Name = "Tidal"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(8, 2, 8)
        Part.Position = v248
        Part.Parent = Folder
        Part.CFrame = CFrame.lookAt(v248, v248 + Unit)

        local v251 = emitter(Part, {
            LockedToPart = false,
            Texture = "rbxassetid://16865903588",
            Acceleration = Vector3.new(0, -95, 0),
            Drag = 0.35,
            Color = v3,
            EmissionDirection = Enum.NormalId.Front,
            Lifetime = NumberRange.new(1.3, 2.1),
            Speed = NumberRange.new(80, 150),
            SpreadAngle = Vector2.new(10, 16),
            Size = Sequence({
                { 0, 5 },
                { 1, 2.5 }
            }),
            Transparency = Sequence({
                { 0, 0.1 },
                { 0.8, 0.35 },
                { 1, 1 }
            })
        })
        local v252 = emitter(Part, {
            LockedToPart = false,
            Texture = "rbxasset://textures/particles/smoke_main.dds",
            Acceleration = Vector3.new(0, -60, 0),
            Drag = 0.7,
            Color = v3,
            EmissionDirection = Enum.NormalId.Front,
            Lifetime = NumberRange.new(1.4, 2.2),
            Speed = NumberRange.new(55, 100),
            SpreadAngle = Vector2.new(8, 12),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-25, 25),
            Size = Sequence({
                { 0, 14 },
                { 0.4, 32 },
                { 1, 46 }
            }),
            Transparency = Sequence({
                { 0, 0.3 },
                { 0.6, 0.6 },
                { 1, 1 }
            })
        })

        v251:Emit((math.max(math.floor(v241:NextInteger(t2.TidalDrops[1], t2.TidalDrops[2]) * v240), 4)))
        v252:Emit((math.max(math.floor(v241:NextInteger(t2.TidalPuffs[1], t2.TidalPuffs[2]) * v240), 1)))
        Debris:AddItem(Part, 2.6)
    end
end

function v1.StepEntrance(p113, p114) -- line: 1533
    -- upvalues: t2 (copy)
    local Clock = p114.Clock

    p113:StepComet(p114)

    if not p114.RoarFired and t2.RoarAt <= Clock then
        p114.RoarFired = true
        p113:Play(p114, "Roar", 1, 1.2)
    end

    if not p114.CrownFired and t2.CrownAt <= Clock then
        p114.CrownFired = true
        p113:Play(p114, "Crown")
    end

    if t2.Time <= Clock then
        p113:GoFree(p114)
        p114.Clock = 0
        p113:Join(p114, "Cruise", p114.Patrol)

        local Cast = p114.Cast

        if Cast and Cast.Catchable and not Cast.Skipped then
            p113:Vanish(p114)
        end

        return 0
    end

    return math.clamp((Clock - t2.GlowFrom) / (t2.Time - t2.GlowFrom), 0, 1) * 0.8
end

function v1.Warp(_, p116) -- line: 1557
    -- upvalues: t2 (copy), v32 (copy)
    local Clock, v258

    if p116.State == "Entrance" then
        Clock = p116.Clock
        v258 = t2.BreachAt
    else
        if p116.State ~= "Cruise" and p116.State ~= "Linger" or not p116.Gesture or p116.Gesture.Kind ~= "Breach" then
            return 1
        end

        Clock = p116.Gesture.Clock
        v258 = v32
    end

    local v259 = (Clock - v258 - 0.25) / 1

    if math.abs(v259) >= 1 then
        return 1
    end

    local v261 = math.cos(v259 * 3.141592653589793 / 2)

    return 1 - 0.55 * v261 * v261
end

function v1.SetTimeScale(_, p118, p119) -- line: 1575
    local v262 = p118.TimeScale or 1

    if v262 == p119 or p119 < 1 and math.abs(v262 - p119) < 0.02 then
        return
    end

    p118.TimeScale = p119

    for _, v265 in ipairs(p118.FX.Emitters) do
        v265.TimeScale = p119
    end
end

function v1.StepView(p120, p121, p122) -- line: 1586
    -- upvalues: t5 (copy), transport (copy), frameFrom (copy)
    local v266 = math.min(p122, 0.1)

    p120:StepRift(p121, v266)
    p120:WatchCast(p121, v266)

    local v267 = p121.State == "Hidden"
    local v268

    if v267 then
        p120:StepHidden(p121, v266)
        v268 = p121.State == "Hidden"
    end

    if (not v267 or not v268) and p121.Model.Parent ~= nil then
        local v269 = p120:Warp(p121)

        p120:SetTimeScale(p121, v269)

        local v270 = v266 * v269

        p121.Clock = p121.Clock + v270 * (if p121.State == "Strike" then p120:StrikeRate(p121) else 1)

        local n10 = 0

        if p121.State == "Entrance" then
            n10 = p120:StepEntrance(p121)
        elseif p121.State == "Cruise" or p121.State == "Linger" then
            n10 = p120:StepGesture(p121, v270)
        elseif p121.State == "Escort" then
            p120:StepEscort(p121)
        elseif p121.State == "Strike" then
            n10 = p120:StepStrike(p121)
        elseif p121.State == "Deep" then
            n10 = p120:StepDeep(p121, v270)
        elseif p121.State == "Sinking" then
            if not p121.RoarFired and p121.Clock >= t5.RoarAt then
                p121.RoarFired = true
                p120:Play(p121, "Roar", 0.9, 1.1)
                p121.FX.Swell:Emit(1)
            end

            local Height = p121.Height

            if not p121.Hole and Height and p121.SinkLastHeight and p121.SinkLastHeight >= 0 and Height < 0 then
                local v271 = p120:HeadPoint(p121, 0)

                p121.Hole = Vector3.new(v271.X, p121.WaterY, v271.Z)
                p121.HoleAt = p121.Clock
            end

            p121.SinkLastHeight = Height

            if p121.Hole and not p121.Afterglow and p121.Clock >= p121.HoleAt + t5.AfterglowDelay then
                p121.Afterglow = true
                p120:Afterglow(p121, p121.Hole)
            end

            if p121.Clock >= t5.Time then
                p120:Finish(p121)

                return
            end
        end

        if p121.State == "Hidden" then
            return
        end

        if p121.Free then
            p120:StepFree(p121, v270)
        else
            p121.Speed = p120:HeadSpeed(p121)
            p121.Distance += p121.Speed * v270
        end

        local v273 = math.min(p121.Speed / 84, 3)

        p121.Beat = math.clamp(v273 - 1, 0, 2) * 0.5 + 1
        p121.Phase += 1.6964600329384885 * (v273 * 0.3 + 0.7) * v270

        local v275 = p120:HeadPoint(p121, 0)
        local v276 = p120:HeadPoint(p121, 0.06) - v275
        local v277 = if v276.Magnitude > 1E-04 then v276.Unit else p121.Direction
        local v279 = p121.Direction:Lerp(v277, 1 - math.exp(-v270 / 0.12))

        if v279.Magnitude > 0.001 then
            v277 = v279.Unit
        end

        p121.Height = v275.Y - p121.WaterY
        p121.Climb = v276.Y / 0.06
        p121.Up = transport(p121.Up, p121.Direction, v277)

        local v280 = Vector3.new(0, 1, 0) - v277 * (Vector3.new(0, 1, 0)):Dot(v277)

        if v280.Magnitude > 0.12 then
            local v282 = p121.Up:Lerp(v280.Unit, (math.clamp(v270 * 4, 0, 1)))

            if v282.Magnitude > 0.001 then
                p121.Up = v282.Unit
            else
                p121.Up = v280.Unit
            end
        end

        local v283 = Vector3.new(p121.Direction.X, 0, p121.Direction.Z)
        local v284 = Vector3.new(v277.X, 0, v277.Z)

        if v283.Magnitude > 1E-04 and v284.Magnitude > 1E-04 and v270 > 0 then
            local v288 = math.rad((math.clamp(math.deg(v283.Unit:Cross(v284.Unit):Dot((Vector3.new(0, 1, 0))) / v270) * 0.8, -22, 22)))

            p121.Roll = p121.Roll + (v288 - p121.Roll) * math.clamp(2.2 * v270, 0, 1)
        end

        p121.Arc += (v275 - p121.LastPosition).Magnitude
        p121.LastPosition = v275
        p121.Direction = v277
        p120:PushTrail(p121, (frameFrom(v275, v277, p121.Up, p121.Roll)))

        if p120:IsNear(p121, 6000) then
            p120:Pose(p121)
            p120:PlaceFX(p121)
            p120:SetRates(p121)

            if not p121.Near then
                p121.Near = true
                p121.LastHeight = p121.Height
                p121.LastTailY = p121.Station[3].Y - p121.WaterY
            end

            p120:StepCrossings(p121)
            p120:SetGlow(p121, (math.max(n10, math.sin(p121.Clock / 3.6 * 6.283185307179586) * 0.18 + 0.22)))
            p120:StepVanish(p121, v270)
        else
            p121.Near = false

            if p121.State == "Dive" or p121.Veiling or p121.State == "Strike" and p121.Clock >= p121.Strike.Re then
                p120:Hide(p121)
            end
        end
    end
end

local function flatten(p123) -- line: 1701
    return (Vector3.new(p123.X, 0, p123.Z))
end

local function rotateFlat(p124, p125, p126) -- line: 1705
    local v294 = math.atan2(p124:Cross(p125).Y, (p124:Dot(p125)))

    return CFrame.fromAxisAngle(Vector3.new(0, 1, 0), (math.clamp(v294, -p126, p126))):VectorToWorldSpace(p124)
end

function v1.SeedTrail(_, p128, p129, p130) -- line: 1710
    -- upvalues: frameFrom (copy)
    local Rig = p128.Rig
    local v296 = if math.abs(p130.Y) > 0.95 then Vector3.new(0, 0, -1) else Vector3.new(0, 1, 0)

    p128.Direction = p130
    p128.Up = p130:Cross(v296):Cross(p130).Unit
    p128.Roll = 0
    p128.LastPosition = p129
    p128.Height = p129.Y - p128.WaterY
    p128.Climb = 0
    p128.Trail = {}
    p128.Start = 1
    p128.Arc = 0

    local v297 = Rig.Length / 48
    local v298 = frameFrom(p129, p130, p128.Up, 0)

    for i = math.ceil((Rig.Length + 80) / v297), 1, -1 do
        local v300 = i * v297

        table.insert(p128.Trail, {
            Arc = -v300,
            CF = v298 - p130 * v300
        })
    end

    table.insert(p128.Trail, {
        Arc = 0,
        CF = v298
    })
end

function v1.GoFree(_, p132) -- line: 1732
    local Direction = p132.Direction
    local v301 = Vector3.new(Direction.X, 0, Direction.Z)

    p132.Free = true

    local LastPosition = p132.LastPosition

    p132.Flat = Vector3.new(LastPosition.X, 0, LastPosition.Z)

    if v301.Magnitude > 0.001 then
        p132.Heading = v301.Unit
    else
        p132.Heading = Vector3.new(0, 0, -1)
    end

    p132.Vel = p132.Heading * p132.Speed
end

function v1.Join(p133, p134, p135, p136) -- line: 1740
    -- upvalues: t4 (copy)
    local v302 = p133:NearestArc(p136, p134.Flat)
    local v303 = p133:PathAt(p136, v302 + 4) - p133:PathAt(p136, v302)
    local v304 = Vector3.new(v303.X, 0, v303.Z)
    local Lift = p134.Lift

    p134.State = p135
    p134.Gesture = nil
    p134.NextGesture = math.max(p134.Clock, if Lift then Lift[#Lift][1] else 0) + t4.FirstGap
    p134.Carrot = v302
    p134.CarrotDir = v304:Dot(p134.Heading) < 0 and -1 or 1
end

function v1.Steer(_, p138, p139, p140, p141, p142) -- line: 1751
    local v306 = p139 - p138.Flat
    local v307 = Vector3.new(v306.X, 0, v306.Z) * p142.Gain

    if v307.Magnitude > p142.Approach then
        v307 = v307.Unit * p142.Approach
    end

    local v308 = Vector3.new(p140.X, 0, p140.Z) + v307
    local Magnitude = v308.Magnitude
    local Magnitude2 = p138.Vel.Magnitude
    local Heading = p138.Heading

    if Magnitude > 0.001 then
        local v309 = v308 / Magnitude
        local v311 = math.min(p142.Turn, p142.LatAccel / math.max(Magnitude2, 1)) * p141
        local v313 = math.atan2(Heading:Cross(v309).Y, (Heading:Dot(v309)))

        Heading = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), (math.clamp(v313, -v311, v311))):VectorToWorldSpace(Heading)
        Magnitude *= math.clamp(0.5 + 0.5 * Heading:Dot(v309), p142.TurnSlow, 1)
    end

    local v316 = math.clamp(Magnitude, p142.MinSpeed, p142.MaxSpeed)
    local v317 = (if Magnitude2 < v316 then p142.Accel else p142.Brake) * p141
    local v320 = Magnitude2 + math.clamp(v316 - Magnitude2, -v317, v317)

    p138.Heading = Heading
    p138.Vel = Heading * v320
    p138.Flat += p138.Vel * p141
end

function v1.Pursue(p143, p144, p145, p146, p147, p148) -- line: 1773
    local v321 = p144.CarrotDir or 1
    local v322 = p143:PathAt(p145, p144.Carrot)
    local v323 = Vector3.new(v322.X, 0, v322.Z) - p144.Flat

    if v323.Magnitude > 60 then
        p143:Steer(p144, v322, v323.Unit * p146, p147, p148)
    else
        p144.Carrot += p146 * p147 * v321

        local v324 = p143:PathAt(p145, p144.Carrot)
        local v325 = p143:PathAt(p145, p144.Carrot + 4 * v321) - v324
        local v326 = Vector3.new(v325.X, 0, v325.Z)

        p143:Steer(p144, v324, if v326.Magnitude > 1E-04 then v326.Unit * p146 else Vector3.new(0, 0, 0), p147, p148)
    end
end

function v1.StepFree(p149, p150, p151) -- line: 1787
    -- upvalues: t6 (copy), t7 (copy), t11 (copy)
    local State = p150.State

    if State == "Cruise" then
        p149:Pursue(p150, p150.Patrol, p149:CruiseSpeed(p150), p151, t6)
    elseif State == "Linger" then
        p149:Pursue(p150, p150.Orbit, p149:CruiseSpeed(p150) * t11.Pace, p151, t6)
    elseif State == "Escort" then
        local v327, v328 = p149:EscortTarget(p150)

        p149:Steer(p150, v327, v328, p151, t7.Steer)
    elseif State == "Strike" then
        local v329, v330 = p149:StrikeTarget(p150)

        p149:Steer(p150, v329, v330, p151, t7.Steer)
    elseif State == "Deep" then
        local v331, v332 = p149:DeepTarget(p150, p151)

        p149:Steer(p150, v331, v332, p151, t6)
    else
        p150.Vel = p150.Heading * p149:HeadSpeed(p150)
        p150.Flat += p150.Vel * p151
    end

    p150.Speed = p150.Vel.Magnitude
end

function v1.Cinematic(p152) -- line: 1809
    return p152.Controllers and p152.Controllers.ThrowCinematic
end

function v1.ReadCast(_, p154, p155) -- line: 1813
    -- upvalues: LeviathanEventConfig (copy), Sea (copy), t7 (copy)
    local ArcFrom = p155.ArcFrom
    local v333 = Vector3.new(ArcFrom.X, 0, ArcFrom.Z)
    local ActiveLanding = p155.ActiveLanding
    local v334 = Vector3.new(ActiveLanding.X, 0, ActiveLanding.Z)
    local v335 = v334 - v333
    local Anchor = LeviathanEventConfig.Anchor
    local Unit, v336

    if v335.Magnitude < t7.MinCast or (v333 - Vector3.new(Anchor.X, 0, Anchor.Z)).Magnitude > t7.ShoreRadius then
        return false
    else
        Unit = v335.Unit

        local CAST_RIGHT = Sea.CAST_RIGHT

        v336 = CAST_RIGHT - Unit * CAST_RIGHT:Dot(Unit)

        if v336.Magnitude < 0.001 then
            v336 = Vector3.new(-Unit.Z, 0, Unit.X)
        end
    end

    local v339 = p155.Sub and p155.Sub.FishSchool
    local v340 = false

    for _, v341 in ipairs(v339 and v339.Fish or {}) do
        if v341.name == LeviathanEventConfig.FishName then
            v340 = true
            break
        end
    end

    return {
        BaitSpeed = 0,
        Start = v333,
        Landing = v334,
        Axis = Unit,
        Far = -v336.Unit,
        Along = v335.Magnitude,
        Catchable = v340,
        Skipped = p154.State == "Sinking" or p154.State == "Entrance" and not v340
    }
end

function v1.WatchCast(p156, p157, p158) -- line: 1849
    -- upvalues: t7 (copy)
    local v342 = p156:Cinematic()
    local Active = v342 and v342.Active and v342.ActiveLanding and v342.ArcFrom

    if not Active or p157.Cast ~= nil then
        if not Active and p157.Cast ~= nil then
            local Cast = p157.Cast

            p157.Cast = nil

            if Cast then
                p156:OnCastEnded(p157)
            end

            return
        end
    else
        p157.Cast = p156:ReadCast(p157, v342)

        if p157.Cast then
            p156:OnCastStarted(p157)
        end
    end

    local Cast = p157.Cast

    if not Cast then
        return
    end

    local HangPoint = v342.HangPoint

    if HangPoint then
        local v343 = (Vector3.new(HangPoint.X, 0, HangPoint.Z) - Cast.Start):Dot(Cast.Axis)

        if Cast.BaitAlong and p158 > 0 then
            local v345 = math.max((v343 - Cast.BaitAlong) / p158, 0)

            Cast.BaitSpeed = Cast.BaitSpeed + (v345 - Cast.BaitSpeed) * (1 - math.exp(-t7.SpeedRate * p158))
        end

        Cast.BaitAlong = v343
    end

    Cast.Landed = (v342.DiveStart or v342.HoldStart or v342.PullStart or v342.ReturnStart) ~= nil
end

function v1.TimeToSplash(p159) -- line: 1882
    local v348 = p159:Cinematic()
    local v349

    if not v348 or v348.DiveStart or v348.HoldStart or v348.PullStart or v348.ReturnStart then
        return 0
    else
        v349 = v348.BounceList or {}
    end

    local elapsed = os.clock()
    local v351, v352

    if v348.ArcStart and v348.ArcDuration then
        v352 = math.max(v348.ArcStart + v348.ArcDuration - elapsed, 0)
        v351 = 1
    elseif v348.BounceStart then
        local v354 = v348.BounceIndex or 1
        local v355 = v349[v354]

        v352 = if v355 then math.max(v348.BounceStart + (v355.Duration or 0.3) - elapsed, 0) else 0
        v351 = v354 + 1
    else
        v352 = v348.ArcDuration or 0
        v351 = 1
    end

    for i = v351, #v349 do
        v352 += v349[i].Duration or 0.3
    end

    return v352 / math.max(v348:CastSpeed(), 1)
end

function v1.OnCastStarted(p160, p161) -- line: 1906
    local State = p161.State

    if not (p161.Cast.Skipped or State ~= "Cruise" and State ~= "Linger" and State ~= "Escort") then
        p160:Vanish(p161)
    end
end

function v1.OnCastEnded(p162, p163) -- line: 1913
    if p163.State ~= "Escort" and p163.State ~= "Linger" then
        if p163.State == "Hidden" then
            p163.HiddenFor = 0
        end
    else
        p162:Vanish(p163)
    end
end

function v1.IsSeen(_, p165) -- line: 1921
    -- upvalues: Lighting (copy)
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera and p165.Station and p165.Model.Parent then
        local CFramePosition = CurrentCamera.CFrame.Position
        local v358 = Vector3.new(0, p165.Rig.Top, 0)

        for _, v359 in ipairs(p165.Station) do
            for _, v360 in ipairs({
                    v359,
                    v359 + v358
                }) do
                if (v360 - CFramePosition).Magnitude < Lighting.FogEnd then
                    local _, v361 = CurrentCamera:WorldToViewportPoint(v360)

                    if v361 then
                        return true
                    end
                end
            end
        end

        return false
    end

    return false
end

function v1.Vanish(p166, p167) -- line: 1941
    -- upvalues: t8 (copy), rebased (copy)
    if not p167.Veiling then
        if p166:IsSeen(p167) then
            p167.State = "Dive"
            p167.Clock = 0
            p167.Gesture = nil
            p167.Lift = nil
            p167.LiftPace = nil
            p167.DiveHeight = rebased(t8.Height, p167.Height, p167.Climb)
            p167.DiveSpeed = rebased(t8.Speed, p167.Speed)
        else
            p166:Hide(p167)
        end
    end
end

function v1.Hide(p168, p169) -- line: 1958
    p169.Model.Parent = nil
    p169.State = "Hidden"
    p169.HiddenFor = 0
    p169.Veiling = false
    p169.Gesture = nil
    p169.Lift = nil
    p169.LiftPace = nil

    for _, v362 in ipairs(p169.FX.Wakes) do
        v362.Foam.Rate = 0
        v362.Bubbles.Rate = 0
        v362.Spray.Rate = 0
    end

    p169.FX.Aura.Rate = 0
    p168:SetTimeScale(p169, 1)
end

function v1.StepVanish(p170, p171, p172) -- line: 1975
    -- upvalues: t8 (copy)
    if p171.Veiling then
        p171.Veil = math.min((p171.Veil or 0) + p172 / 0.6, 1)

        if p171.Veil >= 1 then
            p170:Hide(p171)
        end
    else
        local Strike = p171.Strike
        local v364 = p171.State == "Dive"

        if not (v364 or p171.State == "Strike" and p171.Clock >= Strike.Re and not Strike.DeepDue) then
            return
        end

        if p170:IsSeen(p171) then
            local v365 = p171.WaterY - (p171.Rig.Top + 20)
            local Station = p171.Station
            local v366 = Station[1].Y < v365 and Station[2].Y < v365 and Station[3].Y < v365
            local v367 = if v364 then p171.Clock >= t8.MaxTime else p171.Clock >= Strike.End + t8.MaxTime * 0.5

            if v366 or v367 then
                p171.Veiling = true
            end
        else
            p170:Hide(p171)
        end
    end
end

function v1.Reappear(p173, p174, p175, p176, p177, p178, p179) -- line: 2002
    p174.State = p175
    p174.Clock = 0
    p174.Gesture = nil
    p174.Free = true
    p174.Flat = p176
    p174.Heading = p177
    p174.Vel = p177 * p178
    p174.Speed = p178
    p174.Veil = 0
    p174.Veiling = false
    p174.DeepFade = nil
    p174.Near = false
    p173:SeedTrail(p174, Vector3.new(p176.X, p174.WaterY + p179, p176.Z), p177)
    p173:Pose(p174)
    p173:PlaceFX(p174)
    p174.Model.Parent = workspace
end

function v1.RiseOn(p180, p181, p182, p183, p184, p185, p186) -- line: 2021
    -- upvalues: t4 (copy)
    local v369 = p180:PathAt(p183, p184)
    local v370 = p180:PathAt(p183, p184 + 4) - v369
    local v371 = Vector3.new(v370.X, 0, v370.Z)

    p181.Lift = p185
    p181.LiftPace = p186
    p181.Carrot = p184
    p181.CarrotDir = 1
    p180:Reappear(p181, p182, Vector3.new(v369.X, 0, v369.Z), if v371.Magnitude > 1E-04 then v371.Unit else Vector3.new(0, 0, -1), 84, p185[1][2])
    p181.NextGesture = p185[#p185][1] + t4.FirstGap
end

function v1.RiseHome(p187, p188) -- line: 2032
    -- upvalues: t10 (copy)
    local Patrol = p188.Patrol

    p187:RiseOn(p188, "Cruise", Patrol, Patrol.Total * (0.75 + (math.random() - 0.5) * 0.3), t10.Height, t10.Speed)
end

function v1.RiseEscort(p189, p190) -- line: 2037
    -- upvalues: t7 (copy), t9 (copy)
    local Cast = p190.Cast
    local v372 = Cast.Start + Cast.Axis * ((Cast.BaitAlong or 0) + t7.Lead) + Cast.Far * t7.Side

    p190.Lift = t9
    p190.LiftPace = nil
    p189:Reappear(p190, "Escort", v372, Cast.Axis, math.max(Cast.BaitSpeed, t7.Steer.MinSpeed), -200)
    p190.RoarDue = os.clock() - (p189.LastRoarAt or (-1e999)) >= t7.RoarGap
end

function v1.RiseLinger(p191, p192) -- line: 2046
    -- upvalues: t9 (copy), t11 (copy)
    local Cast = p192.Cast

    p192.Orbit = p191:Ellipse(Cast.Landing, Cast.Far, Cast.Axis, t11)
    p191:RiseOn(p192, "Linger", p192.Orbit, math.random() * p192.Orbit.Total, t9, nil)
end

function v1.StartLinger(p193, p194) -- line: 2052
    -- upvalues: t11 (copy)
    local Cast = p194.Cast

    p194.Orbit = p193:Ellipse(Cast.Landing, Cast.Far, Cast.Axis, t11)
    p193:Join(p194, "Linger", p194.Orbit)

    local Lift = p194.Lift

    if not (Lift and p194.Clock < Lift[#Lift][1]) then
        p193:StartGesture(p194, "Dip")
    end
end

function v1.StepHidden(p195, p196, p197) -- line: 2062
    -- upvalues: t10 (copy), t12 (copy)
    p196.HiddenFor += p197

    if not (p196.HiddenFor < 0.25) then
        local Cast = p196.Cast

        if not Cast or Cast.Skipped then
            if p196.HiddenFor >= t10.Delay then
                p195:RiseHome(p196)
            end
        elseif not Cast.Struck then
            if Cast.Catchable then
                local v373 = p195:TimeToSplash()
                local v374 = p195:StrikeShape(p195:StrikePace(Cast)).Re + t12.Early

                if Cast.Landed or v373 <= v374 then
                    p195:StartStrike(p196)
                elseif v374 + t12.EscortMin < v373 then
                    p195:RiseEscort(p196)
                end
            elseif Cast.Landed then
                p195:RiseLinger(p196)
            else
                p195:RiseEscort(p196)
            end
        end
    end
end

function v1.StepEscort(p198, p199) -- line: 2096
    -- upvalues: t12 (copy)
    local Cast = p199.Cast

    if Cast then
        if p199.RoarDue and p199.Height > 0 then
            p199.RoarDue = false
            p198.LastRoarAt = os.clock()
            p198:Play(p199, "Roar", 1.05, 0.9)
        end

        if not Cast.Catchable or Cast.Struck then
            if Cast.Landed then
                p198:StartLinger(p199)
            end
        elseif Cast.Landed or p198:TimeToSplash() <= p198:StrikeShape(p198:StrikePace(Cast)).Re + t12.Early then
            p198:StartStrike(p199)
        end
    end
end

function v1.EscortTarget(_, p201) -- line: 2116
    -- upvalues: t7 (copy)
    local Cast = p201.Cast

    if not Cast then
        return p201.Flat, p201.Vel
    end

    local v376 = t7.Side + t7.Weave * math.sin(p201.Clock / t7.WeavePeriod * 6.283185307179586)

    return Cast.Start + Cast.Axis * ((Cast.BaitAlong or 0) + t7.Lead) + Cast.Far * v376, Cast.Axis * Cast.BaitSpeed
end

function v1.StrikePace(_, p203) -- line: 2125
    -- upvalues: t12 (copy)
    if p203.Landed then
        return t12.MinSpeed
    end

    return (math.max(p203.BaitSpeed, t12.MinSpeed))
end

local t33 = {}

function v1.StrikeShape(_, p205) -- line: 2131
    -- upvalues: t12 (copy), hermite (copy), t33 (copy)
    local v379 = math.floor(math.clamp(p205 / t12.LiftRef, 1, t12.LiftMax) * 20 + 0.5) / 20
    local v380 = t33[v379]

    if v380 then
        return v380
    end

    local t34 = {}

    for v381, v382 in ipairs(t12.Height) do
        if v382[2] > 0 then
            t34[v381] = {
                v382[1],
                v382[2] * v379,
                v382[3] * v379
            }
        else
            t34[v381] = v382
        end
    end

    local v383 = t34[1]

    for _, v384 in ipairs(t34) do
        if v384[2] > v383[2] then
            v383 = v384
        end
    end

    local v385 = v383[1]
    local v386 = t34[#t34][1]

    for i = 0, 400 do
        local v387 = v385 + i * 0.01

        if hermite(t34, v387) <= 0 then
            v386 = v387
            break
        end
    end

    local t35 = {
        Keys = t34,
        Apex = v385,
        Re = v386,
        End = t34[#t34][1]
    }

    t33[v379] = t35

    return t35
end

function v1.StartStrike(p206, p207) -- line: 2156
    -- upvalues: t7 (copy), rebased (copy)
    local Cast = p207.Cast
    local v388 = p206:StrikePace(Cast)
    local v389 = p206:StrikeShape(v388)
    local v390 = p207.State == "Hidden"

    Cast.Struck = true

    local Keys = v389.Keys
    local v392 = if v390 then -200 else p207.Height
    local v391 = if v390 then 0 else p207.Climb

    p207.Strike = {
        Height = rebased(Keys, v392, v391),
        Re = v389.Re,
        Apex = v389.Apex,
        End = v389.End,
        Pace = v388,
        Start = Cast.Start,
        Axis = Cast.Axis,
        Far = Cast.Far,
        Along = Cast.Along,
        Side0 = if v390 then t7.Side else (p207.Flat - Cast.Start):Dot(Cast.Far)
    }
    p207.StrikeRateNow = 1
    p207.Lift = nil
    p207.LiftPace = nil

    if v390 then
        p206:Reappear(p207, "Strike", Cast.Start + Cast.Axis * (Cast.Along - v388 * v389.Re) + Cast.Far * t7.Side, Cast.Axis, v388, -200)
    else
        p207.State = "Strike"
        p207.Clock = 0
        p207.Gesture = nil
    end
end

function v1.StrikeRate(p208, p209) -- line: 2187
    -- upvalues: t12 (copy)
    local Strike, Cast = p209.Strike, p209.Cast
    local n11 = 1

    if Strike and Cast then
        if Cast.Landed then
        elseif p209.Clock < Strike.Re then
            local v393 = p208:TimeToSplash() - t12.Early

            n11 = if v393 > 0.05 then math.clamp((Strike.Re - p209.Clock) / v393, t12.RateMin, t12.RateMax) else t12.RateMax
        end
    end

    p209.StrikeRateNow = n11

    return n11
end

function v1.StrikeTarget(_, p211) -- line: 2199
    -- upvalues: Smoothstep (copy), t12 (copy)
    local Strike, Cast = p211.Strike, p211.Cast

    if Cast and not Cast.Landed then
        Strike.Pace = math.max(Cast.BaitSpeed, t12.MinSpeed)
    end

    local Pace = Strike.Pace
    local v395 = (Strike.Re - p211.Clock) / (p211.StrikeRateNow or 1)
    local v396

    if v395 > 0 then
        v396 = Strike.Along - Pace * v395
    else
        local v397 = if Strike.DeepDue then 0.3 else t12.Carry
        local v399 = math.exp(v395 / v397)

        v396 = Strike.Along + Pace * v397 * (1 - v399)
        Pace *= v399
    end

    local v400 = Strike.Side0 + (t12.Side - Strike.Side0) * Smoothstep(p211.Clock / t12.TurnIn)

    return Strike.Start + Strike.Axis * v396 + Strike.Far * v400, Strike.Axis * Pace
end

function v1.StepStrike(p212, p213) -- line: 2221
    -- upvalues: t12 (copy)
    local Strike, Clock = p213.Strike, p213.Clock

    if not Strike.Roared and t12.RoarAt <= Clock then
        Strike.Roared = true
        p212.LastRoarAt = os.clock()
        p212:Play(p213, "Roar", 0.95, 1.3)
        p213.FX.Swell:Emit(1)
    end

    if not Strike.Armed and Strike.Apex <= Clock then
        Strike.Armed = true
        p213.PlungeKind = "Impact"
        p212:Play(p213, "Crown")
    end

    if Clock < Strike.Re then
        return (math.clamp((Clock - t12.GlowFrom) / (Strike.Apex - t12.GlowFrom), 0, 1))
    end

    if Strike.DeepDue == nil then
        if p213.Cast ~= nil then
            Strike.DeepDue = not p212.Arrival.Owns(p212)
        else
            Strike.DeepDue = false
        end
    end

    if Strike.DeepDue then
        local Cast = p213.Cast

        if Cast then
            if Cast.Landed and Strike.Re + 0.8 <= Clock then
                p212:StartDeep(p213)

                return 0.6
            end
        else
            Strike.DeepDue = false
        end
    end

    return (math.clamp(1 - (Clock - Strike.Re) / 1.2, 0, 1))
end

function v1.StartDeep(p214, p215) -- line: 2253
    p215.State = "Deep"
    p215.Clock = 0
    p215.DeepHeight = p215.Height
    p215.DeepClimb = p215.Climb or 0
    p215.DeepPass = 0
    p215.DeepFade = 1
    p214:Play(p215, "Roar", 0.8, 1.1)
end

function v1.StepDeep(p216, p217, p218) -- line: 2263
    local v403 = p216:Cinematic()
    local v404 = v403 and v403.HangPoint

    if v404 then
        local v407 = math.min(v404.Y - p217.WaterY - 10, -(p217.Rig.Top + 20))
        local DeepHeight = p217.DeepHeight

        p217.DeepHeight = DeepHeight + (v407 - DeepHeight) * (1 - math.exp(-1.5 * p218))

        if p218 > 0 then
            p217.DeepClimb = (p217.DeepHeight - DeepHeight) / p218
        else
            p217.DeepClimb = 0
        end
    end

    p217.DeepFade = math.max(p217.DeepFade - p218 / 0.8, 0)

    local v411 = p217.DeepPass > 700 + p217.Rig.Length or p217.Clock >= 16

    if not (p217.Veiling or not v411 and p217.Cast) then
        p217.Veiling = true
    end

    return 0.6
end

function v1.DeepTarget(_, p220, p221) -- line: 2280
    local Strike, Cast = p220.Strike, p220.Cast
    local v412 = if not (Cast and Cast.BaitAlong) then Strike.Along else Cast.BaitAlong
    local v413 = Strike.Start + Strike.Axis * (v412 + 350 - p220.DeepPass) + Strike.Far * 220
    local v414 = v413 - p220.Flat

    if v414.Magnitude > 120 then
        return v413, v414.Unit * 130
    end

    p220.DeepPass += 130 * p221

    return v413, -Strike.Axis * 130
end

function v1.Prefab(_) -- line: 2293
    -- upvalues: LeviathanEventConfig (copy), PrefabFolder (copy)
    local v415 = PrefabFolder.Get(LeviathanEventConfig.PrefabFolder)
    local v416 = v415 and v415:FindFirstChild(LeviathanEventConfig.PrefabParent)
    local v417 = v416 and v416:FindFirstChild(LeviathanEventConfig.Prefab)

    return if v417 and v417:IsA("Model") then v417 else nil
end

function v1.Spawn(p223, p224) -- line: 2300
    -- upvalues: LeviathanEventConfig (copy), t1 (copy), t2 (copy), t4 (copy), entranceRun (copy), waterSurfaceY (copy)
    local v418 = p223:Prefab()

    if not v418 then
        warn(string.format("leviathan_prefab_missing: %s.%s.%s", LeviathanEventConfig.PrefabFolder, LeviathanEventConfig.PrefabParent, LeviathanEventConfig.Prefab))

        return
    end

    local clone = v418:Clone()

    clone.Name = "LeviathanEvent"

    for _, descendant in ipairs(clone:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end

    clone:ScaleTo(LeviathanEventConfig.Scale)

    local v419 = p223:BuildPath()
    local v420 = p223:BuildRig(clone)
    local t37 = {
        Start = 1,
        Arc = 0,
        Clock = 0,
        Phase = 0,
        Roll = 0,
        Beat = 1,
        RiftClock = 0,
        Model = clone,
        Rig = v420,
        Path = v419,
        Patrol = v419,
        CFrames = table.create(v420.Count),
        Trail = {},
        NextGesture = t4.FirstGap,
        WaterY = waterSurfaceY(),
        Wavenumber = 6.283185307179586 / (1.15 * v420.Length),
        State = p224 and "Entrance" or "Cruise",
        Entered = not p224
    }
    local v421 = v419.Total * 0.75

    t37.Distance = if p224 then v421 - entranceRun(t2.BreachAt) else v421
    t37.EntryArc = if p224 then t37.Distance + entranceRun(t2.Impact) else v421

    if not p224 then
        local v423 = t37.Patrol.Total * 0.75
        local v424 = p223:PathAt(t37.Patrol, v423)

        t37.Free = true
        t37.Flat = v424

        local v425 = p223:PathAt(t37.Patrol, v423 + 4) - v424

        t37.Heading = Vector3.new(v425.X, 0, v425.Z).Unit
        t37.Vel = t37.Heading * 84
        t37.Carrot = v423
        t37.CarrotDir = 1
    end

    t37.Speed = p223:HeadSpeed(t37)

    local v426 = p223:HeadPoint(t37, 0)
    local v427 = p223:HeadPoint(t37, 0.06) - v426

    p223:SeedTrail(t37, v426, if v427.Magnitude > 1E-04 then v427.Unit else Vector3.new(0, -1, 0))
    t37.RiftBase = Vector3.new(v426.X, t37.WaterY, v426.Z)
    t37.FX = p223:BuildFX(t37)
    p223.View = t37
    p223:Pose(t37)
    p223:PlaceFX(t37)
    p223:SetGlow(t37, 0.22)
    p223:GradeIn()

    if not p224 then
        clone.Parent = workspace

        return
    end

    p223:BuildRift(t37)
    p223:Play(t37, "Herald")
    p223:Play(t37, "Rift")
    t37.FX.SplashPart.Position = t37.RiftBase + Vector3.new(0, 0.5, 0)
    t37.FX.Swell:Emit(1)

    local v429 = p223.Controllers and p223.Controllers.Hud.MapNotifications
    local v430 = LeviathanEventConfig.Entry()

    if v429 and v430 then
        v429:Event(v430.DisplayName, Color3.fromHex(v430.Color))
    end

    task.delay(t1.Lead, function() -- line: 2386
        -- upvalues: p223 (copy), t37 (copy)
        if p223.View == t37 and t37.Model.Parent == nil then
            t37.Model.Parent = workspace
            p223:Play(t37, "Fall")
        end
    end)
end

function v1.Sink(p225, p226) -- line: 2394
    -- upvalues: t5 (copy), rebased (copy)
    if p226.State == "Sinking" then
        return
    end

    if p226.Model.Parent ~= nil then
        p226.SinkHeight = rebased(t5.Height, p226.Height, p226.Climb)
        p226.SinkSpeed = rebased(t5.Speed, p226.Speed)

        if p226.Comet then
            p226.Comet.Streaks.Rate = 0
            p226.Comet.Embers.Rate = 0
        end

        p226.State = "Sinking"
        p226.Clock = 0
        p226.Gesture = nil
        p226.RoarFired = false
        p225:GradeOut()
    else
        p225:Remove(p226)
    end
end

function v1.Afterglow(p227, p228, p229) -- line: 2416
    -- upvalues: Sequence (copy), t5 (copy), v4 (copy), emitter (copy)
    if not p227:IsNear(p228, 6000) then
        return
    end

    local v431 = p227:TierScale()
    local v432 = p229 + Vector3.new(0, 0.5, 0)
    local Folder = p228.FX.Folder
    local Part = Instance.new("Part")

    Part.Name = "Afterglow"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(70, 1, 70)
    Part.Position = v432
    Part.Parent = Folder

    local v433 = emitter(Part, {
        LockedToPart = false,
        Texture = "rbxassetid://10439119562",
        Drag = 0.5,
        Color = v4,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(1.6, 2.6),
        Speed = NumberRange.new(60, 150),
        SpreadAngle = Vector2.new(10, 10),
        Size = Sequence({
            { 0, 12 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.3 },
            { 1, 1 }
        })
    })
    local v434 = emitter(Part, {
        LockedToPart = false,
        Texture = "rbxassetid://16865903588",
        Acceleration = Vector3.new(0, 8, 0),
        Drag = 0.7,
        Color = v4,
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(2.4, 3.6),
        Speed = NumberRange.new(6, 18),
        SpreadAngle = Vector2.new(35, 35),
        Size = Sequence({
            { 0, 0 },
            { 0.25, 9 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.3 },
            { 0.7, 0.5 },
            { 1, 1 }
        })
    })
    local v435 = emitter(Part, {
        Texture = "rbxassetid://10176632695",
        Color = v4,
        EmissionDirection = Enum.NormalId.Top,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Lifetime = NumberRange.new(2.2),
        Speed = NumberRange.new(0.25),
        SpreadAngle = Vector2.new(0, 0),
        Size = Sequence({
            { 0, 30 },
            { 1, 420 }
        }),
        Transparency = Sequence({
            { 0, 0.45 },
            { 0.5, 0.7 },
            { 1, 1 }
        })
    })

    v433:Emit((math.max(math.floor(t5.AfterglowMotes * v431), 16)))
    v434:Emit((math.max(math.floor(t5.AfterglowEmbers * v431), 8)))
    v435:Emit(1)
    task.delay(0.3, function() -- line: 2462
        -- upvalues: v435 (copy)
        if v435.Parent then
            v435:Emit(1)
        end
    end)
end

function v1.Finish(p230, p231) -- line: 2469
    -- upvalues: Debris (copy), t5 (copy)
    if p230.View == p231 then
        p230.View = nil
    end

    p231.Model:Destroy()

    local FX = p231.FX

    task.delay(t5.Tail, function() -- line: 2476
        -- upvalues: FX (copy)
        for _, v440 in ipairs(FX.Wakes) do
            v440.Foam.Enabled = false
            v440.Bubbles.Enabled = false
            v440.Spray.Enabled = false
        end

        FX.Aura.Enabled = false
    end)
    Debris:AddItem(FX.Folder, t5.Tail + 4)
end

function v1.Remove(p232, p233) -- line: 2487
    if p232.View == p233 then
        p232.View = nil
    end

    p233.Model:Destroy()
    p233.FX.Folder:Destroy()
    p232:GradeOut()
end

function v1.ForcedCast(p234) -- line: 2496
    -- upvalues: LeviathanEventConfig (copy)
    local v441 = p234:Cinematic()

    if v441 and v441.Active and v441.ActiveLanding then
        local v442 = v441.Sub and v441.Sub.FishSchool

        for _, v443 in ipairs(v442 and v442.Fish or {}) do
            if v443.name == LeviathanEventConfig.FishName then
                return v441.ThrowId
            end
        end

        return nil
    end

    return nil
end

function v1.Check(p235) -- line: 2510
    -- upvalues: LeviathanEventConfig (copy)
    local v444 = LeviathanEventConfig.ShownHere()

    if v444 == nil then
        return
    end

    local v445 = LeviathanEventConfig.IsActive()
    local v446 = if v445 then nil else p235:ForcedCast()
    local View = p235.View

    if not (v444 or v446) then
        if View then
            p235:Remove(View)
        end

        p235.Unseen = v445
    elseif not v445 or View then
        if v446 then
            if not View and p235.RaisedFor ~= v446 then
                p235.RaisedFor = v446
                p235:Spawn(false)
            end
        elseif not v445 and View then
            p235:Sink(View)
        end
    else
        local v447 = p235.Primed and not p235.Unseen

        p235:Spawn(v447)
        p235.Unseen = false
    end

    p235.Primed = true
end

function v1.Init(p236) -- line: 2540
    -- upvalues: RunService (copy)
    p236:PreloadWhenDue("Leviathan", function() -- line: 2541
        -- upvalues: p236 (copy)
        return p236:Prefab()
    end)
    p236.Arrival.Connect(p236)
    RunService.Heartbeat:Connect(function(p237) -- line: 2547
        -- upvalues: p236 (copy)
        local View = p236.View

        if not View then
            return
        end

        local StepView = p236.StepView
        local ok, result = pcall(StepView, p236, View, p237)

        if not ok then
            warn(string.format("[LeviathanEvent] stopped: %s", (tostring(result))))
            p236:Remove(View)
        end
    end)
    task.spawn(function() -- line: 2559
        -- upvalues: p236 (copy)
        while true do
            local Check = p236.Check
            local ok, result = pcall(Check, p236)

            if not ok then
                warn(string.format("[LeviathanEvent] check failed: %s", (tostring(result))))
            end

            task.wait(0.5)
        end
    end)
end

return v1
