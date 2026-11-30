-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local WhaleEventConfig = require(ReplicatedStorage.Shared.Config.WhaleEventConfig)
local PetConfig = require(ReplicatedStorage.Shared.Config.PetConfig)
local WorldsConfig = require(ReplicatedStorage.Shared.Config.WorldsConfig)
local PrefabFolder = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder)
local SFXFolder = require(ReplicatedStorage.Shared.Utils.Common.SFXFolder)
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local Procedural = require(ReplicatedStorage.Shared.Modules.VFX.Procedural)
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local Numbers, Emitter = Procedural.Numbers, Procedural.Emitter
local t1 = {
    View = nil,
    RunKey = nil,
    Spots = {},
    Primed = false,
    EggsWereOpen = false,
    Flight = nil,
    BossTint = false,
    ForcedFor = false
}
local t2 = {
    High = 1,
    Medium = 0.6,
    Low = 0.35
}
local _ = {
    From = "FishStuds",
    To = "BossFishStuds"
}

local function bossStuds(p1) -- line: 41
    for _, descendant in ipairs(p1:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.MaterialVariant == "FishStuds" then
            descendant.MaterialVariant = "BossFishStuds"
        end
    end
end

local t3 = {
    Scale = 8.5,
    Origin = Vector3.new(-1260, 0, 88.5),
    SampleStep = 2,
    TimeStep = 0.03333333333333333,
    SoundDistance = 4000,
    BankGain = 110,
    BankMax = 0.5585053606381855,
    BankSmooth = 25,
    TrailTail = 12,
    HiddenParts = {
        Splash = true,
        Droplet = true
    }
}
local t4 = {
    { -120, 330, -720, 105 },
    { -60, 255, -380, 95 },
    { -25, 210, -150, 85 },
    { -15, 180, 0, 80 },
    { 100, 142, 190, 92 },
    { 240, 126, 330, 88 },
    { 258, 116, 440, 72 },
    { 190, 106, 510, 64 },
    { 40, 105, 575, 64 },
    { -110, 108, 640, 64 },
    { -230, 150, 680, 62 },
    { -310, 210, 610, 52 },
    { -280, 150, 500, 80 },
    { -220, -10, 430, 130 },
    { -195, -260, 400, 70 }
}
local t5 = {
    Bob = 3,
    BobPeriod = 5.3
}
local t6 = {
    Amp = 0.045,
    Base = 0.12,
    Period = 3.4,
    Waves = 0.55
}
local t7 = {
    Amp = 0.3839724354387525,
    Period = 2.8,
    TipGain = 0.7,
    TipLag = 0.7
}
local t8 = {
    PalmDeg = 5,
    FlowerDeg = 6,
    BushDeg = 3,
    Period = 2.8,
    WindPer100 = 5,
    WindMax = 9,
    SpoutKick = 8,
    PalmRadius = 0.06
}
local t9 = {
    Time = 1.3,
    Lift = 5,
    FlapBoost = 0.6,
    Dip = 0.4,
    DipTime = 0.6,
    PitchDeg = 5
}
local t10 = {
    FromKnot = 8,
    Offset = -20,
    Spacing = 75,
    Gravity = 110,
    Size = 13,
    SizeStep = 0.1,
    Spin = 2.4,
    Targets = {
        { 130, 290 },
        { 55, 365 },
        { -5, 420 },
        { -70, 490 },
        { -125, 555 }
    },
    FlightTime = { 2.5, 2.5, 2.6, 2.7, 2.9 }
}
local _ = {
    Time = 5,
    Ride = 0.3,
    Dip = 6,
    Damp = 1.8,
    Freq = 4.2,
    Rock = 0.15707963267948966,
    Settle = 1.2
}
local _ = {
    Time = 2.4,
    Depth = 34,
    Tilt = 0.4363323129985824
}
local _ = {
    Height = 150,
    Width = 13,
    TopWidth = 5,
    Sleeve = 1.9,
    In = 0.5,
    Out = 1.2
}
local t11 = {
    Radius = 420,
    Rate = 45
}
local t12 = {
    Name = "WhaleEventGrade",
    Saturation = 0.06,
    In = 2.5,
    Out = 3,
    Tint = Color3.fromRGB(255, 243, 250)
}
local t13 = {
    Petal = "rbxassetid://124305266805283",
    Sparkle = "rbxassetid://6490035152",
    Ring = "rbxassetid://10176632695",
    Droplet = "rbxassetid://16865903588",
    Smoke = "rbxasset://textures/particles/smoke_main.dds",
    Glint = "rbxassetid://122774206578249",
    Bubble = "rbxassetid://77024587778878",
    Star = "rbxassetid://6967022163",
    BeamCore = "rbxassetid://5310883966",
    BeamWisp = "rbxassetid://10171855090"
}
local v1 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 92, 168)),
    ColorSequenceKeypoint.new(0.6, Color3.fromRGB(255, 120, 186)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 160, 208))
})
local v2 = ColorSequence.new(Color3.fromRGB(235, 250, 255), Color3.fromRGB(170, 225, 255))
local t14 = {
    Common = Color3.fromRGB(235, 238, 245),
    Uncommon = Color3.fromRGB(120, 235, 120),
    Rare = Color3.fromRGB(90, 190, 255),
    Epic = Color3.fromRGB(190, 110, 255),
    Legendary = Color3.fromRGB(255, 205, 70),
    Mythic = Color3.fromRGB(255, 80, 80)
}
local t15 = {
    Call = {
        Name = "WhaleCall",
        Gain = 1,
        Speed = 0.85
    },
    PassBy = {
        Name = "WhalePassBy",
        Gain = 1,
        Speed = 0.9
    },
    Flyover = {
        Name = "WhaleFlyover",
        Gain = 1,
        Speed = 1
    },
    Geyser = {
        Name = "WhaleGeyser",
        Gain = 1,
        Speed = 1.1,
        FadeAt = 2.4,
        FadeTime = 1
    },
    Spout = {
        Name = "WhaleSpout",
        Gain = 0.6,
        Speed = 1
    },
    Splash = {
        Name = "TravelSplash",
        Gain = 1,
        Speed = 1
    },
    Pop = {
        Name = "Magical_Pop",
        Gain = 0.55,
        Speed = 1
    },
    Dive = {
        Name = "WhaleDive",
        Gain = 1,
        Speed = 0.85
    },
    Thunk = {
        Name = "WhaleDiveThunk",
        Gain = 1,
        Speed = 0.8
    },
    Open = {
        Name = "Magic_Logo",
        Gain = 0.6,
        Speed = 1
    }
}
local _ = {
    Near = 250,
    Far = 1100,
    Floor = 0.4
}
local t16 = {
    Egg = {
        Column = 16,
        Droplets = 22,
        Petals = 10,
        Mist = 4,
        Size = 1,
        Ring = 26
    },
    Dive = {
        Column = 46,
        Droplets = 70,
        Petals = 36,
        Mist = 14,
        Size = 3.2,
        Ring = 150
    },
    Fluke = {
        Column = 26,
        Droplets = 40,
        Petals = 16,
        Mist = 8,
        Size = 2,
        Ring = 90
    }
}
local t17 = {
    Behind = 140,
    Height = 45,
    Size = Vector3.new(320, 70, 60),
    Rate = 60,
    RampIn = 4,
    FadeLead = 1.5,
    FadeTime = 2.5,
    Burst = 140,
    Floating = 46,
    FloatSpread = 70,
    SpoutBuild = 1.1,
    SpoutIdle = 5,
    SpoutPeak = 42,
    Speed = NumberRange.new(55, 95),
    FloatLife = NumberRange.new(9, 13)
}

local function bump(p2) -- line: 251
    if p2 <= 0 or p2 >= 1 then
        return 0
    end

    return (math.sin(3.141592653589793 * p2))
end

local function catmullRom(p3, p4, p5, p6, p7) -- line: 258
    local v4 = p7 * p7
    local v5 = p7 * p7 * p7

    return (p4 * 2 + (p5 - p3) * p7 + (p3 * 2 - p4 * 5 + p5 * 4 - p6) * v4 + (p4 * 3 - p3 - p5 * 3 + p6) * v5) * 0.5
end

local function frameFrom(p8, p9, p10) -- line: 263
    local v6 = p9:Cross((Vector3.new(0, 1, 0)))

    if v6.Magnitude < 0.001 then
        v6 = Vector3.new(1, 0, 0)
    end

    local Unit = v6.Unit
    local Unit2 = Unit:Cross(p9).Unit

    return CFrame.fromMatrix(p8, Unit, Unit2, -p9) * CFrame.Angles(0, 0, p10)
end

local function ghostPart(p11, p12, p13) -- line: 273
    local Part = Instance.new("Part")

    Part.Name = p11
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.CFrame = CFrame.new(p12)
    Part.Parent = p13

    return Part
end

local function swayAt(p14, p15, p16, p17, p18) -- line: 287
    local v7 = 6.283185307179586 * p15 / p14.Period + p14.Phase
    local Amp = p14.Amp
    local v8 = Amp * math.sin(v7)
    local v12 = p16 - p17 + 0.45 * Amp * math.sin(v7 * 0.77 + 1.9)
    local v13 = p14.Hinge * p18

    return CFrame.new(v13) * CFrame.Angles(v12, 0, v8) * CFrame.new(-v13)
end

local function heave(p19, p20, p21) -- line: 296
    -- upvalues: t6 (copy)
    local v15 = math.clamp(p19 / p21, 0, 1)
    local v16 = t6.Base + (1 - t6.Base) * v15 * v15
    local v17 = 6.283185307179586 * (p20 / t6.Period - v15 * t6.Waves)
    local v18 = t6.Amp * p21

    return v18 * v16 * math.sin(v17), v18 * ((1 - t6.Base) * 2 * v15 / p21 * math.sin(v17) - v16 * math.cos(v17) * 6.283185307179586 * t6.Waves / p21)
end

t1.Shared = {
    Show = t3,
    Body = t5,
    Tail = t6,
    Flap = t7,
    Gesture = t9,
    Rain = t11,
    Tex = t13,
    PetalColor = v1,
    Heave = heave,
    FrameFrom = frameFrom,
    Emitter = Emitter,
    Numbers = Numbers,
    Ghost = ghostPart,
    Sway = swayAt,
    SwaySpec = t8
}
t1.Stay = require(script:WaitForChild("Stay"))

function t1.TierScale(_) -- line: 325
    -- upvalues: Players (copy), t2 (copy)
    return t2[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1
end

function t1.Prefab(_) -- line: 330
    -- upvalues: WhaleEventConfig (copy), PrefabFolder (copy)
    local Fish = PrefabFolder.Get("Fish")
    local Exclusive = Fish and Fish:FindFirstChild("Exclusive")
    local v19 = Exclusive and Exclusive:FindFirstChild(WhaleEventConfig.FishName)

    return if v19 and v19:IsA("Model") then v19 else nil
end

function t1.Measure(_, p25) -- line: 337
    -- upvalues: t3 (copy)
    local v20 = p25.PrimaryPart or p25:FindFirstChild("Hitbox")
    local v21 = v20.CFrame:Inverse()
    local v22 = Vector3.new(0, 0, 0)
    local n1 = (-1e999)

    for _, descendant in ipairs(p25:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name == "Spout" or descendant.Name == "SpoutDroplet") then
            local Position = (v21 * descendant.CFrame).Position
            local v23 = Position.Y + descendant.Size.Y / 2

            if n1 < v23 then
                n1 = v23
                v22 = Vector3.new(Position.X, v23, Position.Z)
            end
        end
    end

    return {
        Spout = v22 * t3.Scale,
        Front = -v20.Size.Z / 2 * t3.Scale,
        Length = v20.Size.Z * t3.Scale
    }
end

function t1.Knots(_, p27) -- line: 358
    -- upvalues: Sea (copy), t3 (copy), t4 (copy)
    local CAST_AXIS, CAST_RIGHT = Sea.CAST_AXIS, Sea.CAST_RIGHT
    local v24 = Vector3.new(t3.Origin.X, p27, t3.Origin.Z)
    local t18 = {}
    local t19 = {}

    for v25, v26 in ipairs(t4) do
        t18[v25] = v24 + CAST_RIGHT * v26[1] + Vector3.new(0, 1, 0) * v26[2] + CAST_AXIS * v26[3]
        t19[v25] = v26[4]
    end

    return t18, t19
end

function t1.BuildFlight(p28, p29) -- line: 369
    -- upvalues: Smoothstep (copy), t3 (copy), frameFrom (copy)
    local v27, v28 = p28:Knots(p29)
    local v29 = #v27
    local t20 = {
        v27[1]
    }
    local t21 = {
        0
    }
    local t22 = {
        0
    }

    for i = 1, v29 - 1 do
        local v30 = v27[math.max(i - 1, 1)]
        local v31 = v27[math.min(i + 2, v29)]

        for j = 1, 64 do
            local v32 = v27[i]
            local v33 = v27[i + 1]
            local v34 = j / 64
            local v35 = v34 * v34
            local v36 = v34 * v34 * v34
            local v37 = (v32 * 2 + (v33 - v30) * v34 + (v30 * 2 - v32 * 5 + v33 * 4 - v31) * v35 + (v32 * 3 - v30 - v33 * 3 + v31) * v36) * 0.5

            table.insert(t21, t21[#t21] + (v37 - t20[#t20]).Magnitude)
            table.insert(t20, v37)
        end

        t22[i + 1] = t21[#t21]
    end

    local v39 = t21[#t21]
    local SampleStep = t3.SampleStep
    local v41 = math.floor(v39 / SampleStep) + 1
    local v42 = table.create(v41)
    local n2 = 1

    for i = 1, v41 do
        local v43 = (i - 1) * SampleStep

        while n2 < #t20 - 1 and t21[n2 + 1] < v43 do
            n2 += 1
        end

        local v44 = t21[n2 + 1] - t21[n2]
        local v45 = if v44 > 1E-06 then math.clamp((v43 - t21[n2]) / v44, 0, 1) else 0

        v42[i] = t20[n2]:Lerp(t20[n2 + 1], v45)
    end

    local v47 = table.create(v41)
    local v48 = table.create(v41)

    for i = 1, v41 do
        v47[i] = (v42[math.min(i + 1, v41)] - v42[math.max(i - 1, 1)]).Unit
    end

    for i = 1, v41 do
        v48[i] = v47[math.max(i - 1, 1)]:Cross(v47[math.min(i + 1, v41)]).Y / (2 * SampleStep)
    end

    local v51 = table.create(v41)

    for i = 1, v41 do
        local v53 = math.max(1, i - t3.BankSmooth)
        local v55 = math.min(v41, i + t3.BankSmooth)
        local n3 = 0
        local n4 = 0

        for j = v53, v55 do
            n3 += v48[j]
            n4 += 1
        end

        local v57 = t3.BankMax * math.tanh(n3 / n4 * t3.BankGain / t3.BankMax)

        v51[i] = frameFrom(v42[i], v47[i], v57)
    end

    local function speedAt(p30) -- line: 419
        -- upvalues: v28 (copy), v29 (copy), t22 (copy), Smoothstep (copy)
        for i = 1, v29 - 1 do
            if p30 <= t22[i + 1] or i == v29 - 1 then
                local v60 = Smoothstep((p30 - t22[i]) / math.max(t22[i + 1] - t22[i], 1E-06))

                return v28[i] + (v28[i + 1] - v28[i]) * v60
            end
        end

        return v28[v29]
    end

    local t23 = {
        0
    }
    local v61 = table.create(v41, 0)
    local v62 = t3.TimeStep / 8
    local n5 = 0
    local n6 = 0
    local n7 = 0
    local n8 = 2

    while n5 < v39 do
        n5 = math.min(n5 + speedAt(n5) * v62, v39)
        n6 += v62
        n7 += 1

        while n8 <= v41 and (n8 - 1) * SampleStep <= n5 do
            v61[n8] = n6
            n8 += 1
        end

        if n7 % 8 == 0 then
            table.insert(t23, n5)
        end
    end

    table.insert(t23, v39)

    return {
        WaterY = p29,
        KnotArc = t22,
        Frames = v51,
        Positions = v42,
        Tangents = v47,
        Samples = v41,
        Total = v39,
        Step = SampleStep,
        Arcs = t23,
        TimeAt = v61,
        Duration = n6
    }
end

function t1.ArcAt(_, p32, p33) -- line: 462
    -- upvalues: t3 (copy)
    if p33 <= 0 then
        return 0
    end

    local v64 = p33 / t3.TimeStep
    local v65 = math.floor(v64) + 1
    local Arcs = p32.Arcs

    if #Arcs <= v65 then
        return p32.Total
    end

    return Arcs[v65] + (Arcs[v65 + 1] - Arcs[v65]) * (v64 - (v65 - 1))
end

function t1.TimeAtArc(_, p35, p36) -- line: 475
    local v68 = math.clamp(math.floor(p36 / p35.Step) + 1, 1, p35.Samples)

    return p35.TimeAt[v68]
end

function t1.FrameAt(_, p38, p39) -- line: 480
    if p39 <= 0 then
        return p38.Frames[1] + p38.Tangents[1] * p39
    end

    local v69 = p39 / p38.Step
    local v70 = math.floor(v69) + 1

    if p38.Samples <= v70 then
        return p38.Frames[p38.Samples] + p38.Tangents[p38.Samples] * (p39 - (p38.Samples - 1) * p38.Step)
    end

    return p38.Frames[v70]:Lerp(p38.Frames[v70 + 1], v69 - (v70 - 1))
end

function t1.DiveArc(_, p41) -- line: 492
    -- upvalues: Sea (copy), t3 (copy)
    local CAST_AXIS = Sea.CAST_AXIS

    for i = 2, p41.Samples do
        local v71 = p41.Positions[i]

        if v71.Y < p41.WaterY and (v71 - t3.Origin):Dot(CAST_AXIS) > 0 then
            return (i - 1) * p41.Step
        end
    end

    return p41.Total
end

function t1.OverheadArc(_, p43) -- line: 503
    -- upvalues: t3 (copy)
    local v72 = Vector3.new(t3.Origin.X, 0, t3.Origin.Z)
    local n9 = 0
    local n10 = 1e999

    for v73, v74 in ipairs(p43.Positions) do
        local Magnitude = (Vector3.new(v74.X, 0, v74.Z) - v72).Magnitude

        if Magnitude < n10 then
            n10 = Magnitude
            n9 = (v73 - 1) * p43.Step
        end
    end

    return n9
end

function t1.PlanDrops(p44, p45, p46) -- line: 515
    -- upvalues: WhaleEventConfig (copy), PetConfig (copy), Sea (copy), t3 (copy), t10 (copy), t14 (copy)
    local t24 = {}

    for i = 1, #t10.Targets do
        local v75 = WhaleEventConfig.Eggs[i] or WhaleEventConfig.Eggs[#WhaleEventConfig.Eggs]
        local v76 = PetConfig.EggOfItem(v75.Item)
        local v77 = p45.KnotArc[t10.FromKnot] + t10.Offset + (i - 1) * t10.Spacing
        local v78 = p44:TimeAtArc(p45, v77)
        local v80 = p44:FrameAt(p45, v77 - (p46.Spout.Z - p46.Front)) * Vector3.new(p46.Spout.X, p46.Spout.Y, 0)
        local v81 = t10.Targets[i] or t10.Targets[#t10.Targets]
        local v82 = Vector3.new(t3.Origin.X, p45.WaterY, t3.Origin.Z) + Sea.CAST_RIGHT * v81[1] + Sea.CAST_AXIS * v81[2]
        local v83 = t10.FlightTime[i] or t10.FlightTime[#t10.FlightTime]
        local v86 = (v82 - v80) / v83 + Vector3.new(0, 0.5 * t10.Gravity * v83, 0)
        local v87 = if #t10.Targets > 1 then (i - 1) / (#t10.Targets - 1) else 1
        local t25 = {
            Index = i,
            Item = v75.Item
        }

        t25.Model = v76 and v76.Model

        local Rarity = if v76 then v76.Rarity else nil

        t25.Color = t14[if not v76 or not Rarity then "" else Rarity] or t14.Common
        t25.Level = v87
        t25.Time = v78
        t25.Launch = v80
        t25.Velocity = v86
        t25.LandTime = v83
        t25.Landing = Vector3.new(v82.X, p45.WaterY, v82.Z)
        t25.DoneAt = v78 + v83 + 5 + 2.4
        t24[i] = t25
    end

    return t24
end

function t1.WorldDrop(p47, p48) -- line: 548
    -- upvalues: WhaleEventConfig (copy), PetConfig (copy), t10 (copy), t14 (copy)
    if p47.Presenting or p48.ForWorld then
        return p48
    end

    local v89 = WhaleEventConfig.WorldEggs(p47:WorldNumber())

    if #v89 == 0 then
        return nil
    end

    local v91 = v89[math.floor((p48.Index - 1) * #v89 / #t10.Targets) + 1] or v89[#v89]
    local v92 = PetConfig.EggOfItem(v91.Item)
    local v93 = table.clone(p48)

    v93.Item = v91.Item
    v93.Model = v92 and v92.Model
    v93.Color = t14[v92 and v92.Rarity or ""] or t14.Common
    v93.ForWorld = true

    return v93
end

function t1.WorldNumber(p49) -- line: 566
    -- upvalues: WorldsConfig (copy)
    local v94 = p49.PlayerData:Get()
    local v95 = v94 and WorldsConfig.ForPlayerData(v94)

    return v95 and v95.WorldNumber or 0
end

function t1.Plan(p50) -- line: 572
    -- upvalues: WhaleEventConfig (copy), Sea (copy)
    if p50.Flight then
        return p50.Flight
    end

    local v96 = p50:Prefab()

    if v96 then
        local v97 = p50:Measure(v96)
        local v98 = p50:BuildFlight(Sea.SurfaceY())

        v98.Measure = v97
        v98.Drops = p50:PlanDrops(v98, v97)
        v98.Overhead = p50:TimeAtArc(v98, p50:OverheadArc(v98))
        v98.DiveArc = p50:DiveArc(v98)
        v98.DiveTime = p50:TimeAtArc(v98, v98.DiveArc)
        v98.FlukeTime = p50:TimeAtArc(v98, v98.DiveArc + v97.Length)
        v98.EndTime = math.min(p50:TimeAtArc(v98, v98.DiveArc + v97.Length + 30), v98.Duration)

        local n11 = 0

        for _, v100 in ipairs(v98.Drops) do
            n11 = math.max(n11, v100.Time + v100.LandTime)
        end

        v98.LastLanding = n11

        if WhaleEventConfig.LeadSeconds() + 0.5 < n11 then
            warn(string.format("whale_event_lead_short: last egg lands at %.1f s, BossEventConfig Whale LeadSeconds is %g", n11, WhaleEventConfig.LeadSeconds()))
        end

        p50.Flight = v98

        return v98
    end

    warn(string.format("whale_event_prefab_missing: Prefabs Fish.Exclusive[%q]", WhaleEventConfig.FishName))

    return nil
end

function t1.BuildRig(_, p52, p53) -- line: 602
    -- upvalues: t3 (copy), t8 (copy)
    local v102 = p52.PrimaryPart or p52:FindFirstChild("Hitbox")
    local v103 = v102.CFrame:Inverse()
    local t26 = {
        Parts = {},
        Rest = {},
        Z = {},
        Flap = {},
        Side = {},
        Front = p53.Front,
        Length = p53.Length,
        Origin = v102.CFrame
    }
    local t27 = {
        [1] = 1e999,
        [-1] = 1e999
    }
    local t28 = {
        [1] = 0,
        [-1] = 0
    }
    local t29 = {
        [1] = 0,
        [-1] = 0
    }
    local t30 = {
        [1] = 0,
        [-1] = 0
    }
    local t31 = {
        [1] = 1e999,
        [-1] = 1e999
    }
    local t32 = {
        [1] = 0,
        [-1] = 0
    }
    local t33 = {
        [1] = 0,
        [-1] = 0
    }
    local t34 = {
        [1] = 0,
        [-1] = 0
    }

    for _, descendant in ipairs(p52:GetDescendants()) do
        if descendant:IsA("WeldConstraint") or descendant:IsA("Weld") then
            descendant:Destroy()
        end
    end

    for _, descendant in ipairs(p52:GetDescendants()) do
        if descendant:IsA("BasePart") then
            if descendant == v102 or t3.HiddenParts[descendant.Name] then
                descendant:Destroy()
            else
                descendant.Anchored = true
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
                descendant.CastShadow = false

                local v104 = v103 * descendant.CFrame
                local Position = v104.Position

                table.insert(t26.Parts, descendant)
                table.insert(t26.Rest, v104)
                table.insert(t26.Z, Position.Z)

                local v105 = #t26.Parts

                if descendant.Name == "Flipper" or descendant.Name == "FlipperTip" then
                    local v106 = if Position.X >= 0 then 1 else -1

                    t26.Side[v105] = v106
                    t26.Flap[v105] = descendant.Name == "FlipperTip" and "Tip" or "Root"

                    local v108 = math.abs(Position.X) - math.min(descendant.Size.X, descendant.Size.Z) / 2

                    if descendant.Name == "Flipper" then
                        t27[v106] = math.min(t27[v106], v108)
                        t28[v106] += Position.Y
                        t29[v106] += Position.Z
                        t30[v106] += 1
                    else
                        t31[v106] = math.min(t31[v106], v108)
                        t32[v106] += Position.Y
                        t33[v106] += Position.Z
                        t34[v106] += 1
                    end
                end
            end
        end
    end

    t26.Sway = {}

    local t35 = {}
    local t36 = {}

    local function foot(p54) -- line: 655
        -- upvalues: t26 (copy)
        local v111 = t26.Rest[p54]
        local Size = t26.Parts[p54].Size
        local v114 = (math.abs(v111.RightVector.Y) * Size.X + math.abs(v111.UpVector.Y) * Size.Y + math.abs(v111.LookVector.Y) * Size.Z) / 2

        return v111.Position - Vector3.new(0, v114, 0)
    end

    local function nearest(p55, p56) -- line: 660
        local n12 = 1e999
        local v115

        for _, v116 in ipairs(p55) do
            local Magnitude = Vector2.new(v116.Hinge.X - p56.X, v116.Hinge.Z - p56.Z).Magnitude

            if Magnitude < n12 then
                n12 = Magnitude
                v115 = v116
            end
        end

        return v115, n12
    end

    local function seeded(p57, p58) -- line: 670
        -- upvalues: t8 (copy)
        return {
            Amp = math.rad(p58),
            Period = t8.Period * (p57 * 0.618 % 1 * 0.3 + 0.85),
            Phase = p57 * 2.399 % 6.283185307179586
        }
    end

    for v117, v118 in ipairs(t26.Parts) do
        if v118.Name == "PalmTrunk" then
            local v119 = foot(v117)
            local v120, v121 = nearest(t35, v119)

            if v120 and v121 < t8.PalmRadius * t26.Length then
                if v119.Y < v120.Hinge.Y then
                    v120.Hinge = Vector3.new(v120.Hinge.X, v119.Y, v120.Hinge.Z)
                end
            else
                local v122 = #t35 + 1

                table.insert(t35, {
                    Amp = math.rad(t8.PalmDeg),
                    Period = t8.Period * (v122 * 0.618 % 1 * 0.3 + 0.85),
                    Phase = v122 * 2.399 % 6.283185307179586,
                    Hinge = v119
                })
            end
        elseif v118.Name == "FlowerCore" then
            local v123 = #t36 + 11
            local t38 = {
                Amp = math.rad(t8.FlowerDeg),
                Period = t8.Period * (v123 * 0.618 % 1 * 0.3 + 0.85),
                Phase = v123 * 2.399 % 6.283185307179586,
                Hinge = foot(v117)
            }

            table.insert(t36, t38)
            t26.Sway[v117] = t38
        end
    end

    for v124, v125 in ipairs(t26.Parts) do
        local Name = v125.Name

        if Name == "PalmTrunk" or Name == "PalmLeaf" or Name == "PalmTuft" then
            t26.Sway[v124] = nearest(t35, t26.Rest[v124].Position)
        elseif Name == "FlowerPetals" then
            t26.Sway[v124] = nearest(t36, t26.Rest[v124].Position)
        elseif Name == "Bush" then
            local v126 = v124 + 23
            local t39 = {
                Amp = math.rad(t8.BushDeg),
                Period = t8.Period * (v126 * 0.618 % 1 * 0.3 + 0.85),
                Phase = v126 * 2.399 % 6.283185307179586,
                Hinge = foot(v124)
            }

            t26.Sway[v124] = t39
        end
    end

    local t40 = {}

    t26.Hinge = {}
    t26.TipHinge = t40

    for _, v127 in ipairs({ 1, -1 }) do
        local v129 = math.max(t30[v127], 1)
        local v131 = math.max(t34[v127], 1)

        t26.Hinge[v127] = Vector3.new(v127 * (if t27[v127] < 1e999 then t27[v127] else 0), t28[v127] / v129, t29[v127] / v129)
        t26.TipHinge[v127] = Vector3.new(v127 * (if t31[v127] < 1e999 then t31[v127] else 0), t32[v127] / v131, t33[v127] / v131)
    end

    t26.Count = #t26.Parts

    return t26
end

function t1.Gesture(_, p60, p61) -- line: 721
    -- upvalues: t9 (copy)
    local n13 = 0

    for _, v138 in ipairs(p60.Flight.Drops) do
        local v139 = (p61 - v138.Time + 0.15) / t9.Time
        local v142 = n13 + (if v139 <= 0 or v139 >= 1 then 0 else math.sin(3.141592653589793 * v139))
        local Dip = t9.Dip
        local v143 = (p61 - v138.Time + 0.15 + t9.DipTime) / t9.DipTime

        n13 = v142 - Dip * (if v143 <= 0 or v143 >= 1 then 0 else math.sin(3.141592653589793 * v143))
    end

    return n13
end

function t1.Pose(p62, p63, p64) -- line: 730
    -- upvalues: t5 (copy), t7 (copy), t8 (copy), t9 (copy), swayAt (copy), heave (copy)
    local Flight, Rig = p63.Flight, p63.Rig
    local v146 = p62:ArcAt(Flight, p64)
    local v147 = p62:Gesture(p63, p64)
    local v149 = t5.Bob * math.sin(6.283185307179586 * p64 / t5.BobPeriod) + v147 * t9.Lift
    local v150 = t7.Amp * (1 + v147 * t9.FlapBoost)
    local v151 = 6.283185307179586 * p64 / t7.Period
    local v152 = math.sin(v151) * v150
    local v154 = math.sin(v151 - t7.TipLag) * v150 * t7.TipGain
    local CFrames = p63.CFrames
    local v157 = math.rad((math.min((v146 - p62:ArcAt(Flight, p64 - 0.25)) / 0.25 / 100 * t8.WindPer100, t8.WindMax)))
    local v159 = math.rad(v147 * t8.SpoutKick)
    local v160 = Rig.Sway or {}
    local v162 = math.tan(math.rad(t9.PitchDeg) * v147)
    local v163 = Rig.Length * 0.5

    for i = 1, Rig.Count do
        local v164 = Rig.Z[i]
        local v165 = v164 - Rig.Front
        local v166, v167 = heave(v165, p64, Rig.Length)
        local v168 = v166 + (v163 - v165) * v162
        local v169 = v167 - v162
        local v170 = p62:FrameAt(Flight, v146 - v165) * CFrame.new(0, v168 + v149, 0) * CFrame.Angles(-math.atan(v169), 0, 0) * CFrame.new(0, 0, -v164)
        local v171 = v160[i]

        if v171 then
            v170 *= swayAt(v171, p64, v157, v159, 1)
        end

        local v172 = Rig.Flap[i]

        if v172 then
            local v173 = Rig.Side[i]
            local v174 = Rig.Hinge[v173]

            v170 = v170 * CFrame.new(v174) * CFrame.Angles(0, 0, v173 * v152) * CFrame.new(-v174)

            if v172 == "Tip" then
                local v175 = Rig.TipHinge[v173]

                v170 = v170 * CFrame.new(v175) * CFrame.Angles(0, 0, v173 * v154) * CFrame.new(-v175)
            end
        end

        CFrames[i] = v170 * Rig.Rest[i]
    end

    workspace:BulkMoveTo(Rig.Parts, CFrames, Enum.BulkMoveMode.FireCFrameChanged)
    p63.Arc = v146
end

function t1.Play(p65, p66, p67, p68, p69) -- line: 777
    -- upvalues: SoundService (copy), TweenService (copy), Debris (copy), SFXFolder (copy), t3 (copy), t15 (copy)
    if p65.Presenting then
        return
    end

    local v176 = t15[p66]
    local CurrentCamera = workspace.CurrentCamera

    if v176 and CurrentCamera and not ((CurrentCamera.CFrame.Position - t3.Origin).Magnitude > t3.SoundDistance) then
        local v177

        if p69 then
            local v179 = math.clamp(((CurrentCamera.CFrame.Position - p69).Magnitude - 250) / 850, 0, 1)

            v177 = (p67 or 1) * (1 - 0.6 * v179)
        else
            v177 = p67
        end

        local v180 = SoundService:FindFirstChild(v176.Name, true)

        if v180 and v180:IsA("Sound") then
            local clone = v180:Clone()

            clone.PlaybackSpeed = v176.Speed * (p68 or 1)
            clone.Volume *= v176.Gain * (v177 or 1)
            clone.Parent = SFXFolder()
            clone:Play()

            if v176.FadeAt then
                task.delay(v176.FadeAt / clone.PlaybackSpeed, function() -- line: 801
                    -- upvalues: v176 (copy), clone (copy), TweenService (copy), Debris (copy)
                    if clone.Parent then
                        TweenService:Create(clone, TweenInfo.new(v176.FadeTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                            Volume = 0
                        }):Play()
                        Debris:AddItem(clone, v176.FadeTime + 0.1)
                    end
                end)
            end

            clone.Ended:Once(function() -- line: 808
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
            Debris:AddItem(clone, 30)
        end
    end
end

local function largest(p70, p71, p72, p73) -- line: 814
    local n14 = -1
    local child

    for _, child2 in ipairs(p70:GetChildren()) do
        if child2:IsA("BasePart") and child2.Name == p72 and (not p73 or math.sign(p71:PointToObjectSpace(child2.Position).X) == p73) then
            local v182 = child2.Size.X * child2.Size.Y * child2.Size.Z

            if n14 < v182 then
                n14 = v182
                child = child2
            end
        end
    end

    return child
end

function t1.BuildFX(p74, p75) -- line: 830
    -- upvalues: Numbers (copy), Emitter (copy), t13 (copy), v1 (copy), v2 (copy), largest (copy)
    local Model = p75.Model
    local t41 = {
        Trails = {},
        Vapour = {}
    }
    local v183 = p74:TierScale()

    p75.Tier = v183

    local function petalTrail(p76, p77) -- line: 836
        -- upvalues: t41 (copy), v183 (copy), Numbers (copy), Emitter (copy), t13 (copy), v1 (copy)
        if not p76 then
            return
        end

        local Attachment = Instance.new("Attachment")

        Attachment.Name = "WhalePetals"
        Attachment.Parent = p76
        table.insert(t41.Trails, Emitter(Attachment, {
            Name = "Petals",
            Acceleration = Vector3.new(0, -5, 0),
            Drag = 0.6,
            Texture = t13.Petal,
            Color = v1,
            Size = Numbers(0, 3.2, 0.5, 3.8, 1, 2.6),
            Transparency = Numbers(0, 1, 0.08, 0.3, 0.75, 0.45, 1, 1),
            Lifetime = NumberRange.new(5, 7.5),
            Speed = NumberRange.new(3, 9),
            SpreadAngle = Vector2.new(180, 180),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-110, 110),
            Rate = p77 * v183
        }))
    end

    local Origin = p75.Rig.Origin

    petalTrail(largest(Model, Origin, "Fluke"), 16)

    for _, v184 in ipairs({ 1, -1 }) do
        local v185 = largest(Model, Origin, "FlipperTip", v184)

        petalTrail(v185, 9)

        if v185 then
            local Attachment = Instance.new("Attachment")

            Attachment.Name = "WhaleVapour"
            Attachment.Parent = v185
            table.insert(t41.Vapour, Emitter(Attachment, {
                Name = "Vapour",
                LightEmission = 0,
                LightInfluence = 1,
                Texture = t13.Smoke,
                Color = ColorSequence.new(Color3.fromRGB(255, 255, 255)),
                Size = Numbers(0, 6, 1, 18),
                Transparency = Numbers(0, 0.6, 1, 1),
                Lifetime = NumberRange.new(1.2, 2),
                Speed = NumberRange.new(0, 1),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-20, 20),
                Rate = 14 * v183
            }))
        end
    end

    local v186 = largest(Model, Origin, "Spout") or largest(Model, Origin, "SpoutDroplet")

    if v186 then
        local Attachment = Instance.new("Attachment")

        Attachment.Name = "WhaleSpoutTop"
        Attachment.Parent = v186
        Attachment.Position = v186.CFrame:PointToObjectSpace(Origin * p75.Flight.Measure.Spout)
        t41.SpoutAttachment = Attachment
        t41.SpoutMist = Emitter(Attachment, {
            Name = "SpoutMist",
            LightEmission = 0,
            LightInfluence = 1,
            Acceleration = Vector3.new(0, -10, 0),
            Texture = t13.Smoke,
            Color = v2,
            Size = Numbers(0, 5, 1, 14),
            Transparency = Numbers(0, 0.55, 1, 1),
            Lifetime = NumberRange.new(1, 1.6),
            Speed = NumberRange.new(10, 18),
            SpreadAngle = Vector2.new(12, 12),
            Rate = 5 * v183
        })
        t41.GeyserColumn = Emitter(Attachment, {
            Name = "GeyserColumn",
            LightEmission = 0.2,
            LightInfluence = 0.6,
            Acceleration = Vector3.new(0, -70, 0),
            Drag = 0.6,
            Texture = t13.Smoke,
            Color = v2,
            Size = Numbers(0, 6, 0.4, 16, 1, 24),
            Transparency = Numbers(0, 0.2, 0.6, 0.5, 1, 1),
            Lifetime = NumberRange.new(1.1, 1.7),
            Speed = NumberRange.new(55, 90),
            SpreadAngle = Vector2.new(9, 9),
            Rotation = NumberRange.new(0, 360)
        })
        t41.GeyserDrops = Emitter(Attachment, {
            Name = "GeyserDrops",
            Acceleration = Vector3.new(0, -150, 0),
            Texture = t13.Droplet,
            Color = v2,
            Size = Numbers(0, 2.6, 1, 1.4),
            Transparency = Numbers(0, 0.1, 0.8, 0.3, 1, 1),
            Lifetime = NumberRange.new(1, 1.6),
            Speed = NumberRange.new(45, 95),
            SpreadAngle = Vector2.new(24, 24),
            Rotation = NumberRange.new(0, 360)
        })
        t41.GeyserPetals = Emitter(Attachment, {
            Name = "GeyserPetals",
            Acceleration = Vector3.new(0, -12, 0),
            Drag = 1.4,
            Texture = t13.Petal,
            Color = v1,
            Size = Numbers(0, 3, 1, 2.2),
            Transparency = Numbers(0, 0.2, 0.7, 0.4, 1, 1),
            Lifetime = NumberRange.new(2.5, 4),
            Speed = NumberRange.new(25, 50),
            SpreadAngle = Vector2.new(45, 45),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-160, 160)
        })
    end

    local v187 = largest(Model, Origin, "BellyWhite") or largest(Model, Origin, "Body")

    if v187 then
        t41.Rain = Emitter(v187, {
            Name = "PetalRain",
            Acceleration = Vector3.new(0, -3, 0),
            Drag = 0.25,
            Texture = t13.Petal,
            Color = v1,
            EmissionDirection = Enum.NormalId.Bottom,
            Size = Numbers(0, 2.4, 1, 3),
            Transparency = Numbers(0, 1, 0.05, 0.25, 0.8, 0.4, 1, 1),
            Lifetime = NumberRange.new(9, 12),
            Speed = NumberRange.new(10, 18),
            SpreadAngle = Vector2.new(35, 35),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-90, 90)
        })
    end

    return t41
end

function t1.Splash(p78, p79, p80, p81, p82) -- line: 972
    -- upvalues: Debris (copy), Numbers (copy), Emitter (copy), t13 (copy), v1 (copy), v2 (copy), t16 (copy)
    local v188 = t16[p79]

    if not v188 then
        return
    end

    local v189 = p78:TierScale()
    local v190 = v188.Size * (1 + 0.35 * (p81 or 0))
    local v192 = Vector3.new(p80.X, p80.Y + 0.4, p80.Z)
    local v193 = p78:FXFolder()
    local Part = Instance.new("Part")

    Part.Name = "WhaleSplash"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.CFrame = CFrame.new(v192)
    Part.Parent = v193

    local v194 = Emitter(Part, {
        LightEmission = 0.15,
        LightInfluence = 0.7,
        Acceleration = Vector3.new(0, -60, 0),
        Drag = 0.5,
        Texture = t13.Smoke,
        Color = v2,
        Size = Numbers(0, 3 * v190, 0.4, 9 * v190, 1, 13 * v190),
        Transparency = Numbers(0, 0.15, 0.6, 0.45, 1, 1),
        Lifetime = NumberRange.new(1.1, 1.8),
        Speed = NumberRange.new(math.sqrt(v190) * 28, math.sqrt(v190) * 60),
        SpreadAngle = Vector2.new(14, 14),
        Rotation = NumberRange.new(0, 360),
        Shape = Enum.ParticleEmitterShape.Box,
        EmissionDirection = Enum.NormalId.Top
    })
    local v195 = Emitter(Part, {
        Acceleration = Vector3.new(0, -120, 0),
        Texture = t13.Droplet,
        Color = v2,
        Size = Numbers(0, math.sqrt(v190) * 1.5, 1, math.sqrt(v190) * 0.8),
        Transparency = Numbers(0, 0.05, 0.8, 0.3, 1, 1),
        Lifetime = NumberRange.new(0.9, 1.5),
        Speed = NumberRange.new(math.sqrt(v190) * 25, math.sqrt(v190) * 62),
        SpreadAngle = Vector2.new(38, 38),
        Rotation = NumberRange.new(0, 360),
        EmissionDirection = Enum.NormalId.Top
    })
    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local v196 = Emitter(Attachment, {
        LightEmission = 0.6,
        Texture = t13.Ring,
        Color = ColorSequence.new(Color3.fromRGB(245, 252, 255)),
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        SpreadAngle = Vector2.zero,
        Size = Numbers(0, v188.Ring * 0.12, 0.35, v188.Ring * 0.7 * (1 + 0.35 * (p81 or 0)), 1, v188.Ring * (1 + 0.35 * (p81 or 0))),
        Transparency = Numbers(0, 0.2, 0.6, 0.55, 1, 1),
        Lifetime = NumberRange.new(1.1)
    })
    local v197 = Emitter(Part, {
        Acceleration = Vector3.new(0, -14, 0),
        Drag = 1.6,
        Texture = t13.Petal,
        Color = v1,
        Size = Numbers(0, math.sqrt(v190) * 2.2, 1, math.sqrt(v190) * 1.6),
        Transparency = Numbers(0, 0.2, 0.7, 0.45, 1, 1),
        Lifetime = NumberRange.new(2.4, 3.8),
        Speed = NumberRange.new(math.sqrt(v190) * 14, math.sqrt(v190) * 32),
        SpreadAngle = Vector2.new(70, 70),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-140, 140),
        EmissionDirection = Enum.NormalId.Top
    })
    local v198 = Emitter(Part, {
        LightEmission = 0,
        LightInfluence = 1,
        Texture = t13.Smoke,
        Color = ColorSequence.new(Color3.fromRGB(255, 255, 255)),
        Size = Numbers(0, 6 * v190, 1, 18 * v190),
        Transparency = Numbers(0, 0.55, 1, 1),
        Lifetime = NumberRange.new(1.8, 2.8),
        Speed = NumberRange.new(4, 10),
        SpreadAngle = Vector2.new(80, 80),
        Rotation = NumberRange.new(0, 360)
    })

    Part.Size = Vector3.new(3 * v190, 1, 3 * v190)
    v194:Emit((math.max(math.floor(v188.Column * (1 + 0.5 * (p81 or 0)) * v189), 2)))
    v195:Emit((math.max(math.floor(v188.Droplets * (1 + 0.5 * (p81 or 0)) * v189), 3)))
    v196:Emit(1)
    v197:Emit((math.max(math.floor(v188.Petals * v189), 2)))
    v198:Emit((math.max(math.floor(v188.Mist * v189), 1)))
    task.delay(0.16, function() -- line: 1056
        -- upvalues: v196 (copy)
        if v196.Parent then
            v196:Emit(1)
        end
    end)

    if p82 then
        local v209 = Emitter(Part, {
            LockedToPart = true,
            Texture = t13.Star,
            Color = ColorSequence.new(p82),
            Size = Numbers(0, 0, 0.2, 14 * v190, 1, 0),
            Transparency = Numbers(0, 0.1, 1, 1),
            Lifetime = NumberRange.new(0.5),
            Speed = NumberRange.new(0),
            Rotation = NumberRange.new(0, 360)
        })

        task.delay(0.08, function() -- line: 1073
            -- upvalues: v209 (copy)
            if v209.Parent then
                v209:Emit(1)
            end
        end)
    end

    Debris:AddItem(Part, 5)
end

function t1.FXFolder(p83) -- line: 1082
    if p83.Presenting then
        return p83.Presenting
    end

    local WhaleEventFX = workspace:FindFirstChild("WhaleEventFX")

    if not WhaleEventFX then
        WhaleEventFX = Instance.new("Folder")
        WhaleEventFX.Name = "WhaleEventFX"
        WhaleEventFX.Parent = workspace
    end

    return WhaleEventFX
end

function t1.GradeIn(p84) -- line: 1095
    -- upvalues: TweenService (copy), Lighting (copy), t12 (copy)
    if p84.Grade then
        return
    end

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

    ColorCorrectionEffect.Name = t12.Name
    ColorCorrectionEffect.TintColor = Color3.new(1, 1, 1)
    ColorCorrectionEffect.Parent = Lighting
    p84.Grade = ColorCorrectionEffect
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(t12.In, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        TintColor = t12.Tint,
        Saturation = t12.Saturation
    }):Play()
end

function t1.GradeOut(p85) -- line: 1110
    -- upvalues: TweenService (copy), Debris (copy), t12 (copy)
    if p85.Presenting then
        return
    end

    local Grade = p85.Grade

    p85.Grade = nil

    if Grade then
        TweenService:Create(Grade, TweenInfo.new(t12.Out, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Saturation = 0,
            TintColor = Color3.new(1, 1, 1)
        }):Play()
        Debris:AddItem(Grade, t12.Out + 0.1)
    end
end

function t1.SpawnEgg(p86, p87, p88) -- line: 1126
    -- upvalues: PrefabFolder (copy), Numbers (copy), Emitter (copy), t10 (copy), t13 (copy)
    local Eggs = PrefabFolder.Get("Eggs")

    Eggs = Eggs and p88.Model and Eggs:FindFirstChild(p88.Model)

    if not (Eggs and Eggs:IsA("Model")) then
        return nil
    end

    local clone = Eggs:Clone()

    for _, descendant in ipairs(clone:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end

    local _, BoundingBox = clone:GetBoundingBox()
    local v210 = math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z)
    local v211 = t10.Size * (1 + t10.SizeStep * (p88.Index - 1))

    if v210 > 0 then
        clone:ScaleTo(clone:GetScale() * v211 / v210)
    end

    local Pivot = clone:GetPivot()
    local BoundingBox2, BoundingBox3 = clone:GetBoundingBox()
    local v212 = Random.new(p88.Index * 7919)
    local t44 = {
        State = "Fall",
        Drop = p88,
        Model = clone,
        Offset = BoundingBox2:ToObjectSpace(Pivot),
        Upright = Pivot.Rotation,
        Height = BoundingBox3.Y,
        SpinAxis = Vector3.new(v212:NextNumber(-1, 1), v212:NextNumber(-0.4, 0.4), v212:NextNumber(-1, 1)).Unit
    }
    local Launch = p88.Launch
    local Folder = p87.Folder
    local Part = Instance.new("Part")

    Part.Name = "WhaleEggFX"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.CFrame = CFrame.new(Launch)
    Part.Parent = Folder
    t44.Root = Part

    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, t44.Height * 0.35, 0)
    Attachment.Parent = Part

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, -t44.Height * 0.35, 0)
    Attachment2.Parent = Part

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.Texture = t13.BeamWisp
    Trail.TextureMode = Enum.TextureMode.Stretch
    Trail.Color = ColorSequence.new(p88.Color, Color3.fromRGB(255, 220, 240))
    Trail.Transparency = Numbers(0, 0.35, 1, 1)
    Trail.Lifetime = 0.9
    Trail.LightEmission = 1
    Trail.LightInfluence = 0
    Trail.FaceCamera = true
    Trail.Parent = Part
    t44.Trail = Trail
    t44.Sparkle = Emitter(Part, {
        Texture = t13.Sparkle,
        Color = ColorSequence.new(p88.Color:Lerp(Color3.new(1, 1, 1), 0.35), p88.Color),
        Size = Numbers(0, 1.6, 1, 0),
        Transparency = Numbers(0, 0.25, 1, 1),
        Lifetime = NumberRange.new(0.6, 1.1),
        Speed = NumberRange.new(1, 4),
        SpreadAngle = Vector2.new(180, 180),
        Rate = 26 * p87.Tier
    })
    clone.Parent = p87.Folder
    p86:PlaceEgg(t44, p88.Launch, CFrame.new())

    return t44
end

function t1.PlaceEgg(_, p90, p91, p92) -- line: 1197
    p90.Model:PivotTo(CFrame.new(p91) * p92 * p90.Upright * p90.Offset)
    p90.Root.CFrame = CFrame.new(p91)
end

function t1.Pillar(_, p94) -- line: 1202
    -- upvalues: Numbers (copy), Emitter (copy), t13 (copy)
    local Drop = p94.Drop
    local Attachment = Instance.new("Attachment")

    Attachment.Parent = p94.Root

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, 150 * (1 + 0.3 * Drop.Level), 0)
    Attachment2.Parent = p94.Root

    local t45 = {}

    for _, v218 in ipairs({
            {
                t13.BeamCore,
                1, 1.2
            },
            {
                t13.BeamWisp,
                1.9, 0.6
            }
        }) do
        local Beam = Instance.new("Beam")

        Beam.Attachment0 = Attachment
        Beam.Attachment1 = Attachment2
        Beam.Texture = v218[1]
        Beam.TextureMode = Enum.TextureMode.Wrap
        Beam.TextureLength = 40
        Beam.TextureSpeed = v218[3]
        Beam.Width0 = 13 * v218[2] * (1 + 0.4 * Drop.Level)
        Beam.Width1 = 5 * v218[2] * (1 + 0.4 * Drop.Level)
        Beam.Color = ColorSequence.new(Drop.Color:Lerp(Color3.new(1, 1, 1), 0.25), Drop.Color)
        Beam.LightEmission = 1
        Beam.LightInfluence = 0
        Beam.FaceCamera = true
        Beam.Transparency = NumberSequence.new(1)
        Beam.Parent = p94.Root
        table.insert(t45, Beam)
    end

    p94.Beams = t45
    p94.Bubbles = Emitter(p94.Root, {
        Rate = 0,
        Texture = t13.Bubble,
        Color = ColorSequence.new(Color3.fromRGB(230, 248, 255)),
        Size = Numbers(0, 0.8, 1, 1.6),
        Transparency = Numbers(0, 0.3, 1, 1),
        Lifetime = NumberRange.new(0.8, 1.4),
        Speed = NumberRange.new(3, 7),
        SpreadAngle = Vector2.new(40, 40)
    })
end

function t1.SetPillar(_, p96, p97) -- line: 1241
    if p96.Beams then
        for v219, v220 in ipairs(p96.Beams) do
            local v221 = 1 - (1 - (if v219 == 1 then 0.25 else 0.55)) * math.clamp(p97, 0, 1)

            v220.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v221),
                NumberSequenceKeypoint.new(0.75, 1 - (1 - v221) * 0.6),
                NumberSequenceKeypoint.new(1, 1)
            })
        end
    end
end

function t1.StepEgg(p98, p99, p100, p101) -- line: 1256
    -- upvalues: Debris (copy), Smoothstep (copy), t10 (copy)
    local Drop = p100.Drop
    local WaterY = p99.Flight.WaterY
    local v222 = p101 - Drop.Time

    if p100.State == "Fall" then
        if not (Drop.LandTime <= v222) then
            p98:PlaceEgg(p100, Drop.Launch + Drop.Velocity * v222 + Vector3.new(0, -0.5 * t10.Gravity * v222 * v222, 0), CFrame.fromAxisAngle(p100.SpinAxis, t10.Spin * v222))

            return
        end

        p100.State = "Float"
        p100.Sparkle.Rate = 0
        p100.Trail.Enabled = false
        p98:Splash("Egg", Drop.Landing, Drop.Level, Drop.Color)
        p98:Play("Splash", 0.7 + 0.5 * Drop.Level, 1.1 - 0.2 * Drop.Level, Drop.Landing)
        p98:Play("Pop", 0.8 + 0.4 * Drop.Level, 0.9 + 0.08 * (Drop.Index - 1), Drop.Landing)
        p98:Pillar(p100)
        p100.LandRotation = CFrame.fromAxisAngle(p100.SpinAxis, t10.Spin * Drop.LandTime)
    end

    local v225 = p101 - (Drop.Time + Drop.LandTime)
    local v226 = -0.2 * p100.Height

    if p100.State == "Float" then
        local v230 = -6 * math.exp(-v225 * 1.8) * math.cos(v225 * 4.2)
        local v231 = Smoothstep(v225 / 1.2)
        local v235 = CFrame.Angles(0.15707963267948966 * math.sin(v225 * 1.9), 0, 0.10995574287564275 * math.sin(v225 * 1.4 + 1))
        local v236 = p100.LandRotation:Lerp(v235, v231)

        p98:PlaceEgg(p100, Vector3.new(Drop.Landing.X, WaterY + v226 + v230, Drop.Landing.Z), v236)
        p98:SetPillar(p100, (math.min(v225 / 0.5, 1)))

        if v225 >= 5 then
            p100.State = "Sink"
            p100.Bubbles.Rate = 30 * p99.Tier
        end
    elseif p100.State == "Sink" then
        local v239 = v225 - 5
        local v241 = math.clamp(v239 / 2.4, 0, 1)
        local v242 = 34 * v241 * v241
        local v243 = CFrame.Angles(0.4363323129985824 * v241, 0, 0.2181661564992912 * v241)

        p98:PlaceEgg(p100, Vector3.new(Drop.Landing.X, WaterY + v226 - v242, Drop.Landing.Z), v243)
        p98:SetPillar(p100, 1 - v239 / 1.2)
        p100.Root.CFrame = CFrame.new(Drop.Landing.X, WaterY - 1, Drop.Landing.Z)

        if v241 >= 1 then
            p100.State = "Done"
            p100.Model:Destroy()
            p100.Bubbles.Rate = 0
            Debris:AddItem(p100.Root, 2)
            p98:Spot(Drop)
        end
    end
end

function t1.Spot(p102, p103) -- line: 1311
    -- upvalues: WhaleEventConfig (copy), Numbers (copy), Emitter (copy), t13 (copy)
    if not p102.Presenting and p102.RunKey and not p102.Spots[p103.Index] and WhaleEventConfig.IsActive() then
        local v245 = p102:WorldDrop(p103)

        if not v245 then
            return
        end

        local v246 = v245.Landing - Vector3.new(0, 1.5, 0)
        local v247 = p102:FXFolder()
        local Part = Instance.new("Part")

        Part.Name = "WhaleEggSpot"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Transparency = 1
        Part.Size = Vector3.new(1, 1, 1)
        Part.CFrame = CFrame.new(v246)
        Part.Parent = v247
        Part.Size = Vector3.new(6, 1, 6)

        local v248 = p102:TierScale()
        local v249 = Emitter(Part, {
            Texture = t13.Bubble,
            Color = ColorSequence.new(Color3.fromRGB(230, 248, 255)),
            Size = Numbers(0, 0.8, 1, 1.8),
            Transparency = Numbers(0, 0.35, 1, 1),
            Lifetime = NumberRange.new(1.2, 2),
            Speed = NumberRange.new(2, 5),
            SpreadAngle = Vector2.new(15, 15),
            EmissionDirection = Enum.NormalId.Top,
            Rate = 4 * v248
        })
        local v250 = Emitter(Part, {
            Texture = t13.Glint,
            Color = ColorSequence.new(v245.Color:Lerp(Color3.new(1, 1, 1), 0.3)),
            Size = Numbers(0, 0, 0.3, 2.6 + 1.5 * v245.Level, 1, 0),
            Transparency = Numbers(0, 0.2, 1, 1),
            Lifetime = NumberRange.new(1, 1.6),
            Speed = NumberRange.new(1, 3),
            EmissionDirection = Enum.NormalId.Top,
            Rotation = NumberRange.new(0, 360),
            Rate = (1 + v245.Level) * v248
        })

        p102.Spots[v245.Index] = {
            Part = Part,
            Emitters = { v249, v250 }
        }
    end
end

function t1.ClearSpots(p104) -- line: 1347
    -- upvalues: Debris (copy)
    for v251, v252 in pairs(p104.Spots) do
        for _, v253 in ipairs(v252.Emitters) do
            v253.Rate = 0
        end

        Debris:AddItem(v252.Part, 2.5)
        p104.Spots[v251] = nil
    end
end

function t1.Announce(p105, p106) -- line: 1357
    -- upvalues: WhaleEventConfig (copy)
    local v254 = p105.Controllers and p105.Controllers.Hud.MapNotifications
    local v255 = WhaleEventConfig.Entry()

    if v254 and v255 then
        local v256 = Color3.fromHex(v255.Color)

        if p106 then
            local v257 = v254.Banners and v254.Banners.Event

            if v257 then
                v254:Push(v257, p106, v256)
            end
        else
            v254:Event(v255.DisplayName, v256)
        end
    end
end

function t1.Spawn(p107, p108, p109, p110, p111) -- line: 1374
    -- upvalues: bossStuds (copy), t3 (copy), t17 (copy)
    local v258 = p107:Plan()
    local v259 = p107:Prefab()

    if v258 and v259 then
        local clone = v259:Clone()

        clone.Name = "WhaleEvent"
        clone:ScaleTo(v259:GetScale() * t3.Scale)
        bossStuds(clone)

        if p107:TierScale() < 1 then
            for _, descendant in ipairs(clone:GetDescendants()) do
                if descendant:IsA("Texture") then
                    descendant:Destroy()
                end
            end
        end

        local Folder = Instance.new("Folder")

        Folder.Name = "WhaleEventView"
        Folder.Parent = workspace

        local v260 = p107:BuildRig(clone, v258.Measure)
        local t46 = {
            Finished = false,
            Model = clone,
            Folder = Folder,
            Rig = v260,
            Flight = v258,
            StartedAt = p108,
            CFrames = table.create(v260.Count),
            Eggs = {},
            Launched = {},
            Gushed = {},
            Cues = {}
        }

        t46.FX = p107:BuildFX(t46)

        local function cue(p112, p113, p114) -- line: 1413
            -- upvalues: p109 (copy), t46 (copy)
            if not (p109 - 1.5 <= p112) then
                return
            end

            table.insert(t46.Cues, {
                At = p112,
                Fn = p113,
                Exit = p114
            })
        end

        local function v261() -- line: 1418
            -- upvalues: p107 (copy)
            p107:Play("Call", 0.55)
        end

        if p109 - 1.5 <= 0 then
            table.insert(t46.Cues, {
                At = 0,
                Exit = nil,
                Fn = v261
            })
        end

        local v262 = v258.Overhead - 0.4

        local function v263() -- line: 1421
            -- upvalues: p107 (copy)
            p107:Play("Flyover", 1)
        end

        if p109 - 1.5 <= v262 then
            table.insert(t46.Cues, {
                Exit = nil,
                At = v262,
                Fn = v263
            })
        end

        local v264 = v258.Overhead - 1.6

        local function v265() -- line: 1424
            -- upvalues: p107 (copy)
            p107:Play("PassBy", 1.2)
        end

        if p109 - 1.5 <= v264 then
            table.insert(t46.Cues, {
                Exit = nil,
                At = v264,
                Fn = v265
            })
        end

        local v266 = v258.Overhead - 0.6

        local function v267() -- line: 1427
            -- upvalues: p107 (copy)
            p107:Play("Call", 1)
        end

        if p109 - 1.5 <= v266 then
            table.insert(t46.Cues, {
                Exit = nil,
                At = v266,
                Fn = v267
            })
        end

        local v268 = v258.Overhead - 0.2

        local function v269() -- line: 1430
            -- upvalues: t46 (copy), t17 (copy)
            if t46.FX.Rain then
                t46.FX.Rain:Emit((math.max(math.floor(t17.Burst * t46.Tier), 20)))
            end
        end

        if p109 - 1.5 <= v268 then
            table.insert(t46.Cues, {
                Exit = nil,
                At = v268,
                Fn = v269
            })
        end

        local v272 = v258.DiveTime - 4

        local function v273() -- line: 1435
            -- upvalues: p107 (copy)
            p107:Play("Call", 0.8, 1.1)
        end

        if p109 - 1.5 <= v272 then
            table.insert(t46.Cues, {
                Exit = true,
                At = v272,
                Fn = v273
            })
        end

        local DiveTime = v258.DiveTime

        local function v274() -- line: 1438
            -- upvalues: p107 (copy), v258 (copy), t46 (copy)
            local Position = p107:FrameAt(v258, v258.DiveArc).Position
            local v275 = Vector3.new(Position.X, v258.WaterY, Position.Z)

            p107:Splash("Dive", v275, 0)

            if not t46.Stopped then
                p107:Blossoms(v275)
            end

            p107:Play("Dive", 1, nil, v275)
            task.delay(0.03, function() -- line: 1446
                -- upvalues: v275 (copy), p107 (copy)
                p107:Play("Thunk", 1, nil, v275)
            end)

            for _, v276 in ipairs(t46.FX.Trails) do
                v276.Rate = 0
            end

            for _, v277 in ipairs(t46.FX.Vapour) do
                v277.Rate = 0
            end

            if t46.FX.SpoutMist then
                t46.FX.SpoutMist.Rate = 0
            end
        end

        if p109 - 1.5 <= DiveTime then
            table.insert(t46.Cues, {
                Exit = true,
                At = DiveTime,
                Fn = v274
            })
        end

        local FlukeTime = v258.FlukeTime

        local function v278() -- line: 1459
            -- upvalues: p107 (copy), v258 (copy)
            local Position = p107:FrameAt(v258, v258.DiveArc).Position

            p107:Splash("Fluke", Vector3.new(Position.X, v258.WaterY, Position.Z), 0)
            p107:Play("Splash", 1.2, 0.8, (Vector3.new(Position.X, v258.WaterY, Position.Z)))
        end

        if p109 - 1.5 <= FlukeTime then
            table.insert(t46.Cues, {
                Exit = true,
                At = FlukeTime,
                Fn = v278
            })
        end

        table.sort(t46.Cues, function(p115, p116) -- line: 1464
            return p115.At < p116.At
        end)

        for v279, v280 in ipairs(v258.Drops) do
            if v280.Time < p109 then
                t46.Launched[v279] = true
            end

            if v280.Time - 1.45 < p109 then
                t46.Gushed[v279] = true
            end
        end

        if p110 then
            p107.Stay.Attach(p107, t46, p109, p111)
        end

        if p109 < v258.Overhead then
            t46.FX.Gust = p107:BuildGust(t46, v258)
        end

        if t46.Stay then
            p107.Stay.Pose(p107, t46, p109)
        else
            p107:Pose(t46, p109)
        end

        clone.Parent = Folder
        p107.View = t46
        p107:GradeIn()

        if p109 < 3 then
            p107:Announce()
        end
    end
end

function t1.BuildGust(_, p118, p119) -- line: 1497
    -- upvalues: Sea (copy), Numbers (copy), Emitter (copy), t3 (copy), t13 (copy), v1 (copy), t17 (copy)
    local v281 = p119.Origin or t3.Origin
    local v283 = Vector3.new(v281.X, p119.WaterY + t17.Height, v281.Z) - Sea.CAST_AXIS * t17.Behind
    local Folder = p118.Folder
    local Part = Instance.new("Part")

    Part.Name = "WhaleGust"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.CFrame = CFrame.new(v283)
    Part.Parent = Folder
    Part.Size = t17.Size
    Part.CFrame = CFrame.lookAt(v283, v283 + Sea.CAST_AXIS)

    return Emitter(Part, {
        Name = "Gust",
        LockedToPart = false,
        Acceleration = Vector3.new(0, -4, 0),
        Drag = 0.3,
        Texture = t13.Petal,
        Color = v1,
        EmissionDirection = Enum.NormalId.Front,
        Size = Numbers(0, 0, 0.08, 3.2, 0.8, 2.8, 1, 0),
        Transparency = Numbers(0, 1, 0.06, 0.25, 0.75, 0.4, 1, 1),
        Lifetime = NumberRange.new(5, 7),
        Speed = t17.Speed,
        SpreadAngle = Vector2.new(14, 22),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-160, 160)
    })
end

function t1.Blossoms(p120, p121) -- line: 1521
    -- upvalues: Debris (copy), Numbers (copy), Emitter (copy), t13 (copy), v1 (copy), t17 (copy)
    local v284 = p121 + Vector3.new(0, 0.6, 0)
    local v285 = p120:FXFolder()
    local Part = Instance.new("Part")

    Part.Name = "WhaleBlossoms"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.CFrame = CFrame.new(v284)
    Part.Parent = v285
    Part.Size = Vector3.new(t17.FloatSpread, 1, t17.FloatSpread)
    Emitter(Part, {
        LockedToPart = true,
        Texture = t13.Petal,
        Color = v1,
        Size = Numbers(0, 0, 0.06, 4, 0.85, 3.4, 1, 0),
        Transparency = Numbers(0, 1, 0.05, 0.2, 0.8, 0.35, 1, 1),
        Lifetime = t17.FloatLife,
        Speed = NumberRange.new(0),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-14, 14)
    }):Emit((math.max(math.floor(t17.Floating * p120:TierScale()), 12)))
    Debris:AddItem(Part, t17.FloatLife.Max + 0.5)
end

function t1.Launch(p122, p123, p124) -- line: 1539
    p123.Launched[p124.Index] = true

    if p123.Stopped then
        return
    end

    local FX, Tier = p123.FX, p123.Tier
    local v289 = 1 + p124.Level

    if FX.GeyserColumn then
        FX.GeyserColumn:Emit((math.max(math.floor(18 * v289 * Tier), 3)))
        FX.GeyserDrops:Emit((math.max(math.floor(22 * v289 * Tier), 4)))
        FX.GeyserPetals:Emit((math.max(math.floor(12 * v289 * Tier), 2)))
    end

    p122:Play("Spout", 0.8 + 0.4 * p124.Level, 1.05 - 0.15 * p124.Level, p124.Launch)

    local v296 = p122:WorldDrop(p124)
    local v297 = v296 and p122:SpawnEgg(p123, v296)

    if v297 then
        table.insert(p123.Eggs, v297)
    end
end

function t1.Step(p125, p126) -- line: 1560
    -- upvalues: Exact (copy), Debris (copy), Smoothstep (copy), t3 (copy), t11 (copy), t17 (copy)
    local v298 = if p126.Clock then p126.Clock() else Exact() - p126.StartedAt
    local Flight = p126.Flight
    local v299 = Flight.Origin or t3.Origin

    if not p126.Stay or p125.Presenting then
        if not p126.Finished then
            if Flight.EndTime <= v298 then
                p126.Finished = true

                for _, v300 in ipairs(p126.Rig.Parts) do
                    v300.LocalTransparencyModifier = 1
                end

                if p126.FX.Rain then
                    p126.FX.Rain.Rate = 0
                end

                Debris:AddItem(p126.Model, t3.TrailTail)
                p125:GradeOut()
            else
                p125:Pose(p126, v298)

                if p126.FX.Rain then
                    local Position = p125:FrameAt(Flight, p126.Arc).Position
                    local v302 = (Vector3.new(Position.X, 0, Position.Z) - Vector3.new(v299.X, 0, v299.Z)).Magnitude < t11.Radius
                    local Rain = p126.FX.Rain

                    if not (v302 and v298 < Flight.DiveTime) then
                        Rain.Rate = 0
                    else
                        Rain.Rate = t11.Rate * p126.Tier
                    end
                end
            end
        end
    else
        p125.Stay.Step(p125, p126, v298)
    end

    local SpoutMist = p126.FX.SpoutMist

    if SpoutMist and not p126.Stopped and v298 < (Flight.LastLanding or 0) then
        local n15 = 0

        for _, v303 in ipairs(Flight.Drops) do
            local v304 = v303.Time - v298

            if v304 > 0 and v304 < t17.SpoutBuild then
                n15 = math.max(n15, 1 - v304 / t17.SpoutBuild)
            end
        end

        local v306 = (t17.SpoutIdle + (t17.SpoutPeak - t17.SpoutIdle) * n15 * n15) * p126.Tier

        if math.abs(SpoutMist.Rate - v306) > 0.5 then
            SpoutMist.Rate = v306
        end
    end

    local Gust = p126.FX.Gust

    if Gust then
        local v308 = Smoothstep(v298 / t17.RampIn)
        local v309 = 1 - Smoothstep((v298 - (Flight.Overhead - t17.FadeLead)) / t17.FadeTime)

        Gust.Rate = t17.Rate * p126.Tier * v308 * v309

        if v309 <= 0 then
            Gust.Rate = 0
            p126.FX.Gust = nil
        end
    end

    while p126.Cues[1] and p126.Cues[1].At <= v298 do
        table.remove(p126.Cues, 1).Fn()
    end

    for v310, v311 in ipairs(Flight.Drops) do
        if not p126.Gushed[v310] and v311.Time - 1.45 <= v298 then
            p126.Gushed[v310] = true

            if not p126.Stopped then
                p125:Play("Geyser", 0.8 + 0.4 * v311.Level, 1, v311.Launch)
            end
        end

        if not p126.Launched[v310] and v311.Time <= v298 then
            p125:Launch(p126, v311)
        end
    end

    local v312 = false

    for _, v313 in ipairs(p126.Eggs) do
        if v313.State ~= "Done" then
            p125:StepEgg(p126, v313, v298)
            v312 = v312 or v313.State ~= "Done"
        end
    end

    if p126.Finished and not v312 and #p126.Cues == 0 then
        p125:Release(p126)
    end
end

function t1.Release(p127, p128) -- line: 1644
    -- upvalues: Debris (copy), t3 (copy)
    if p127.View == p128 then
        p127.View = nil
    end

    Debris:AddItem(p128.Folder, t3.TrailTail)
end

function t1.Remove(p129, p130, p131) -- line: 1651
    if p129.View == p130 then
        p129.View = nil
    end

    p129.Stay.Dispose(p129, p130)
    p130.Folder:Destroy()

    if not p131 then
        p129:GradeOut()
    end
end

function t1.Present(p132, p133, p134, p135) -- line: 1662
    -- upvalues: bossStuds (copy), t3 (copy)
    local v314 = p135

    p135 = p135 or {}
    v314 = p135

    local v316 = p132:Plan()
    local v317 = p132:Prefab()

    if not (v316 and v317) then
        return nil
    end

    local v318 = table.clone(v316)

    v318.Origin = t3.Origin + p134
    v318.Frames = table.create(v316.Samples)
    v318.Positions = table.create(v316.Samples)

    for i = 1, v316.Samples do
        v318.Frames[i] = v316.Frames[i] + p134
        v318.Positions[i] = v316.Positions[i] + p134
    end

    v318.Drops = {}

    for v319, v320 in ipairs(v316.Drops) do
        local v321 = table.clone(v320)

        v321.Launch += p134
        v321.Landing += p134
        v318.Drops[v319] = v321
    end

    local Folder = Instance.new("Folder")

    Folder.Name = "WhaleEventPresent"
    Folder.Parent = p135.Parent or workspace

    local clone = v317:Clone()

    clone.Name = "WhaleEvent"
    clone:ScaleTo(v317:GetScale() * t3.Scale)
    bossStuds(clone)

    local t56 = {
        Finished = false,
        Model = clone,
        Folder = Folder,
        Flight = v318,
        Clock = p133,
        Eggs = {},
        Launched = {},
        Gushed = {},
        Cues = {}
    }
    local t57 = {
        View = t56,
        Flight = v318,
        Model = clone,
        Folder = Folder
    }

    function t57.Destroy() -- line: 1704
        -- upvalues: Folder (copy)
        Folder:Destroy()
    end

    local function presenting(p136, ...) -- line: 1707
        -- upvalues: p132 (copy), Folder (copy)
        p132.Presenting = Folder

        local ok, result = pcall(p136, ...)

        p132.Presenting = nil

        if not ok then
            warn(string.format("[WhaleEvent] present stopped: %s", (tostring(result))))
            Folder:Destroy()
        end

        return ok
    end

    if not presenting(function() -- line: 1717
        -- upvalues: v314 (ref), p132 (copy), p133 (copy), v318 (copy), clone (copy), t56 (copy)
        t56.Rig = p132:BuildRig(clone, v318.Measure)
        t56.CFrames = table.create(t56.Rig.Count)

        if v314.Shadow then
            for _, v322 in ipairs(t56.Rig.Parts) do
                v322.CastShadow = true
            end
        end

        t56.FX = p132:BuildFX(t56)
        p132:Pose(t56, p133())
    end) then
        return nil
    end

    clone.Parent = Folder

    function t57.Step() -- line: 1732
        -- upvalues: p132 (copy), Folder (copy), t56 (copy), presenting (copy)
        if Folder.Parent then
            presenting(p132.Step, p132, t56)
        end
    end

    return t57
end

function t1.Begin(p137, p138, p139) -- line: 1740
    -- upvalues: Exact (copy), WhaleEventConfig (copy)
    local v323 = p137:Plan()

    if not v323 then
        return
    end

    local RunKey = p137.RunKey
    local v324 = p138 ~= nil and p139 < v323.EndTime
    local v325 = WhaleEventConfig.RunEndsAt()
    local v326 = WhaleEventConfig.Stays(v325)
    local v327 = Exact()

    if v326 then
        v324 = v327 < v325 - (WhaleEventConfig.Entry().Stay.Leave or 0)
    end

    if p137.View then
        p137:Remove(p137.View, v324)
    end

    if v324 then
        if p138 then
            p137:Spawn(p138, p139, v326, v325)
        else
            p137:Spawn(v327 - 3600, 3600, v326, v325)
        end
    end

    for _, v328 in ipairs(v323.Drops) do
        if not (v324 and p139 <= v328.Time) then
            local v329 = if p138 then v328.DoneAt - p139 else 0

            if v329 <= 0 then
                p137:Spot(v328)
            else
                task.delay(v329, function() -- line: 1772
                    -- upvalues: p137 (copy), RunKey (copy), v328 (copy)
                    if p137.RunKey == RunKey then
                        p137:Spot(v328)
                    end
                end)
            end
        end
    end
end

function t1.Check(p140) -- line: 1781
    -- upvalues: Exact (copy), WhaleEventConfig (copy)
    local v330 = WhaleEventConfig.ShownHere()

    if v330 == nil then
        return
    end

    local v331 = Exact()

    if v330 then
        local v332 = WhaleEventConfig.IsActive(v331)
        local v333 = WhaleEventConfig.StartedAt(v331)

        if v332 then
            local v334 = v333 or "restored"

            if p140.RunKey ~= v334 then
                p140:ClearSpots()
                p140.RunKey = v334
                p140:Begin(v333, if v333 then v331 - v333 else 1e999)
            end
        elseif p140.RunKey then
            p140.RunKey = nil
            p140:ClearSpots()

            if p140.View then
                p140.View.Stopped = true
            end
        end

        local v335 = WhaleEventConfig.EggsOpen(v331)

        if v335 and not p140.EggsWereOpen and p140.Primed and v333 and v331 - (v333 + WhaleEventConfig.LeadSeconds()) < 6 and #WhaleEventConfig.WorldEggs(p140:WorldNumber()) > 0 then
            p140:Announce("Pet Eggs are in the Water!")
            p140:Play("Open")
        end

        p140.EggsWereOpen = v335
        p140.Primed = true
        p140.Stay.CheckForced(p140)
    else
        if p140.RunKey then
            p140.RunKey = nil
            p140:ClearSpots()

            if p140.View then
                p140:Remove(p140.View)
            end
        end

        p140.EggsWereOpen = WhaleEventConfig.EggsOpen(v331)
        p140.Primed = true
    end

    p140.Stay.Watchdog(p140)
end

function t1.Init(p141) -- line: 1831
    -- upvalues: RunService (copy)
    p141:PreloadWhenDue("EggDrop", function() -- line: 1832
        -- upvalues: p141 (copy)
        return p141:Prefab()
    end)
    RunService.Heartbeat:Connect(function() -- line: 1836
        -- upvalues: p141 (copy)
        local View = p141.View

        if not View then
            return
        end

        local Step = p141.Step
        local ok, result = pcall(Step, p141, View)

        if not ok then
            warn(string.format("[WhaleEvent] stopped: %s", (tostring(result))))
            p141:Remove(View)
        end
    end)
    task.spawn(function() -- line: 1848
        -- upvalues: p141 (copy)
        while true do
            local Check = p141.Check
            local ok, result = pcall(Check, p141)

            if not ok then
                warn(string.format("[WhaleEvent] check failed: %s", (tostring(result))))
            end

            task.wait(0.5)
        end
    end)
end

return t1
