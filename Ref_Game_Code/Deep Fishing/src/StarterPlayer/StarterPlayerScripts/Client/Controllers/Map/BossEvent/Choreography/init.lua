-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local BossEventConfig = require(ReplicatedStorage.Shared.Config.BossEventConfig)
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local CrownFX = require(script.Parent:WaitForChild("CrownFX"))
local Season2 = require(script:WaitForChild("Season2"))
local Procedural = require(ReplicatedStorage.Shared.Modules.VFX.Procedural)
local Sequence, Emitter = Procedural.Sequence, Procedural.Emitter
local t1 = {}
local v1 = Color3.new(1, 1, 1)
local _ = {
    Bubbles = 90,
    Foam = 14,
    Spray = 60,
    FullSpeed = 120,
    Band = 40
}
local t2 = {
    ShutDeg = 19,
    WideDeg = 13,
    Rest = 0.12,
    Breath = 0.1,
    Chomp = 0.85,
    Every = 4.6,
    OpenTime = 0.42,
    HoldTime = 0.3,
    ShutTime = 0.15,
    ChaseRate = 3
}

local function ease(p1, p2, p3) -- line: 45
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p1, 0, 1), p2 or Enum.EasingStyle.Sine, p3 or Enum.EasingDirection.InOut)
end

local function ghostPart(p4, p5, p6, p7) -- line: 49
    local Part = Instance.new("Part")

    Part.Name = p4
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = p5
    Part.Position = p6
    Part.Parent = p7

    return Part
end

local function ring(p8, p9, p10) -- line: 64
    local t3 = {}

    for _, v2 in ipairs(p10) do
        local v4 = math.rad(v2[2])

        table.insert(t3, {
            v2[1],
            p8 * math.cos(v4),
            p9 + p8 * math.sin(v4),
            v2[3],
            Glow = v2.Glow,
            Show = v2.Show
        })
    end

    return t3
end

local _ = {
    Width = 270,
    Depth = 95,
    Shore = 175
}

local function eight(p11) -- line: 75
    local t5 = {}

    for _, v5 in ipairs(p11) do
        local v7 = math.rad(v5[2])

        table.insert(t5, {
            v5[1],
            270 * math.sin(v7),
            175 + 95 * math.sin(v7 * 2),
            v5[3],
            Glow = v5.Glow,
            Show = v5.Show
        })
    end

    return t5
end

local function spiral(p12, p13, p14, p15, p16, p17, p18) -- line: 92
    local t7 = {}

    for i = 0, p14 do
        local v11 = i / p14
        local v13 = math.rad(p12 + p13 * i)
        local v14 = p15 + (p16 - p15) * v11

        table.insert(t7, {
            p17 * v11,
            v14 * math.cos(v13),
            v14 * math.sin(v13),
            p18,
            Glow = 1.5,
            Show = 0
        })
    end

    return t7
end

local function join(...) -- line: 103
    local t9 = {}

    for _, v15 in ipairs({ ... }) do
        for _, v16 in ipairs(v15) do
            table.insert(t9, v16)
        end
    end

    return t9
end

local t10 = {}
local t11 = {
    Support = true,
    GradeHold = 0.55,
    BankGain = 0.5,
    BankMaxDeg = 12,
    Exposed = 27,
    FirstLap = "Calm",
    Grade = {
        { 0, 0 },
        { 5.8, 0.7 },
        { 8, 1 },
        { 12, 0.75 },
        { 18.9, 0.55 }
    },
    Wave = {
        Amp = 9,
        Hz = 0.55,
        Waves = 0.55,
        HeadGain = 0.06,
        TailGain = 1,
        Power = 2,
        Heave = 0
    }
}
local v17 = {
    0, 150, -520, -30
}
local t13 = {
    2.2, 75, -365, -30
}
local t14 = {
    3.2, 30, -305, -60
}
local t15 = {
    3.9, 10, -260, -150
}
local t16 = {
    4.5, 0, -215, -200
}
local t17 = {
    5, -5, -180, -190
}
local t18 = {
    5.45, -8, -175, -110
}
local t19 = {
    5.9, -8, -150, 40,
    Glow = 1.9
}
local t20 = {
    6.3, -6, -118, 150
}
local t21 = {
    6.65, -5, -88, 203
}
local t22 = {
    7, -3, -52, 214
}
local t23 = {
    7.35, -2, -18, 185
}
local v18 = {
    7.75, 0, 22, 95
}
local t24 = {
    8.15, 4, 60, -40,
    Glow = 1
}
local t25 = {
    9, 22, 140, -125
}
local t26 = {
    10.4, 40, 230, -14
}
local t27 = {
    11.6, -45, 275, -8
}
local t28 = {
    12.8, -145, 261, -8
}

t11.Entrance = {
    Points = {
        v17,
        t13,
        t14,
        t15,
        t16,
        t17,
        t18,
        t19,
        t20,
        t21,
        t22,
        t23,
        v18,
        t24,
        t25,
        t26,
        t27,
        t28,
        {
            13.5, -200, 225, -120
        },
        {
            14, -238, 175, -180
        },
        {
            14.4, -250, 130, -170
        },
        {
            14.75, -252, 105, -60
        },
        {
            15.1, -251, 80, 60,
            Glow = 1.9
        },
        {
            15.4, -249, 49, 122
        },
        {
            15.7, -247, 19, 152
        },
        {
            16, -245, -13, 150
        },
        {
            16.25, -242, -41, 115
        },
        {
            16.5, -236, -75, 30
        },
        {
            16.9, -228, -107, -70,
            Glow = 1
        },
        { 18, -212, -140, -42 },
        { 18.9, -190.9, -165.9, -8 }
    },
    Cues = {
        {
            0.2,
            "Road",
            Time = 3
        },
        {
            2.4,
            "KrakenRoar"
        },
        {
            4.9,
            "Rise",
            For = 5.85
        },
        {
            5.8,
            "Splash",
            Kind = "Breach",
            At = "Head",
            Mark = "Breach"
        },
        {
            6.3,
            "Jaw",
            Hold = 1.25
        },
        {
            6.5,
            "Roar",
            Speed = 0.8,
            Mark = "Roar"
        },
        {
            7.5,
            "KrakenHit",
            Shove = 70,
            TiltDeg = 24
        },
        {
            8,
            "Splash",
            Kind = "Crash",
            At = "Head",
            Swell = 2,
            Mark = "Slam"
        },
        {
            9,
            "Rumble"
        },
        {
            11.1,
            "Jaw",
            Open = 0.75,
            Hold = 0.5
        },
        {
            14.05,
            "Rise",
            For = 14.95
        },
        {
            14.95,
            "Splash",
            Kind = "Breach",
            At = "Head",
            Mark = "Breach2"
        },
        {
            15.2,
            "Jaw",
            Hold = 1.3
        },
        {
            15.6,
            "Roar",
            Speed = 0.72,
            Gain = 0.85,
            Mark = "Apex"
        },
        {
            17.2,
            "Splash",
            Kind = "Crash",
            At = "Tail",
            Swell = 1,
            Mark = "TailSlam"
        }
    }
}
t11.Return = {
    Points = {
        { 0, 40, -330, -210 },
        { 1.8, -90, -285, -150 },
        { 3.4, -160, -222, -85 },
        { 4.6, -190.9, -165.9, -8 }
    },
    Cues = {}
}

local t12 = {
    Fluke = "Crash"
}

t12.Points = {
    {
        0, 0, 0
    },
    {
        1.6, 95, 0, 22,
        Show = 1
    },
    {
        2.6, 180, 4, 36,
        Glow = 1.8
    },
    {
        3.4, 250, 8, -8
    },
    {
        4.2, 295, 10, -105
    },
    {
        5, 318, 10, -210,
        Glow = 0.5
    },
    {
        5.8, 332, 10, -320
    },
    {
        6.6, 340, 10, -420,
        Glow = 0
    }
}
t12.Cues = {
    {
        0.1,
        "Rise",
        For = 1.2
    },
    {
        2,
        "Jaw",
        Hold = 1.1
    },
    {
        2.2,
        "Roar",
        Speed = 0.76,
        Gain = 0.9
    },
    {
        3,
        "Rumble"
    },
    {
        3.45,
        "Splash",
        Kind = "Dive",
        At = "Head"
    },
    { 3.8, "LetGo" }
}
t11.Leave = t12
t12 = {
    Calm = {
        Weight = 0.45,
        Points = ring(270, 25, {
            { 0, 225, -8 },
            { 3.67, 255, -14 },
            { 7.33, 285, -8 },
            { 11, 315, -3 },
            { 14.67, 345, -8 },
            { 18.33, 375, -14 },
            { 22, 405, -8 },
            { 25.67, 435, -3 },
            { 29.33, 465, -8 },
            { 33, 495, -14 },
            { 36.67, 525, -8 },
            { 40.33, 555, -5 },
            { 42.2, 585, -8 }
        }),
        Cues = {}
    }
}
t12.Breach = {
    Weight = 0.3,
    Points = ring(270, 25, {
        {
            0, 225, -8
        },
        {
            3.67, 255, -8
        },
        {
            7.33, 285, -8
        },
        {
            11, 315, -8
        },
        {
            14.67, 345, -8
        },
        {
            18.33, 375, -8
        },
        {
            22, 405, -50
        },
        {
            23.9, 422, -175
        },
        {
            24.6, 438, 10,
            Glow = 1.8
        },
        {
            25.3, 452, 140
        },
        {
            26, 468, -10
        },
        {
            27, 485, -78,
            Glow = 1
        },
        { 29.6, 510, -36 },
        { 33.3, 540, -8 },
        { 37, 570, -8 },
        { 38.8, 585, -8 }
    }),
    Cues = {
        {
            23.7,
            "Rise",
            For = 24.6
        },
        {
            24.55,
            "Splash",
            Kind = "Dive",
            At = "Head"
        },
        {
            25,
            "Roar",
            Speed = 0.8,
            Gated = true
        },
        {
            26.05,
            "Splash",
            Kind = "Crash",
            At = "Head",
            Swell = 1
        }
    }
}

local t40 = {
    Weight = 0.25,
    Points = ring(270, 25, {
        { 0, 225, -8 },
        { 3.67, 255, -8 },
        { 7.33, 285, -70 },
        { 10.6, 315, -130 },
        { 13.6, 345, -185 },
        { 16.6, 375, -190 },
        { 19.6, 405, -160 },
        { 22.8, 435, -80 },
        { 26.4, 465, -8 },
        { 30, 495, -8 },
        { 33.7, 525, -8 },
        { 37.4, 555, -8 },
        { 39.2, 585, -8 }
    })
}

t40.Cues = {
    {
        23.6,
        "Splash",
        Kind = "Dive",
        At = "Head"
    }
}
t12.Deep = t40
t11.Laps = t12
t10.King = t11
t11 = {
    Support = true,
    GradeHold = 0.55,
    BankGain = 0.9,
    BankMaxDeg = 24,
    Exposed = 24,
    FirstLap = "Glide",
    Grade = {
        { 0, 0 },
        { 5.6, 1 },
        { 11, 0.8 },
        { 16, 0.9 },
        { 17.9, 0.55 }
    },
    Wave = {
        Amp = 11,
        Hz = 0.95,
        Waves = 1.25,
        HeadGain = 0.2,
        TailGain = 1,
        Power = 1,
        Heave = 5
    }
}
t12 = {}
t12.Points = join(spiral(200, -45, 10, 205, 150, 5.6, -50), {
    {
        5.85, 20, 190, -120,
        Glow = 0
    },
    {
        6.1, 150, 225, -140
    },
    {
        6.35, 280, 150, -130
    },
    {
        6.6, 270, 60, -90,
        Glow = 1.7,
        Show = 1
    },
    {
        7, 180, 100, 35
    },
    {
        7.45, 60, 150, 125
    },
    {
        7.9, -60, 150, 60
    },
    {
        8.3, -135, 120, -60,
        Glow = 1.2
    },
    {
        8.75, -230, 20, -100,
        Glow = 1.6,
        Show = 0
    },
    {
        9.2, -215, -120, -100
    },
    {
        9.65, -80, -215, -100
    },
    {
        10.05, 90, -200, -100
    },
    {
        10.45, 215, -90, -100
    },
    {
        10.85, 240, 30, -70,
        Show = 1
    },
    {
        11.3, 190, 125, 80
    },
    {
        11.75, 100, 195, 160
    },
    {
        12.2, 0, 235, 70
    },
    {
        12.55, -70, 250, -55,
        Glow = 1.2
    },
    {
        13.1, -150, 215, -125
    },
    {
        13.7, -175, 120, -175
    },
    {
        14.3, -110, 30, -205
    },
    {
        14.8, -62, 0, -150
    },
    {
        15.1, 0, -62, -80
    },
    {
        15.4, 62, 0, -10
    },
    {
        15.7, 0, 62, 60,
        Glow = 1.4
    },
    {
        16, -58, 0, 130
    },
    {
        16.3, 0, -46, 185,
        Glow = 1.9
    },
    {
        16.8, 25, 50, 172
    },
    {
        17.4, -8, 122, 60,
        Glow = 1.2
    },
    {
        17.9, 0, 175, -10,
        Glow = 1
    }
})
t12.Cues = {
    {
        0,
        "Pearls",
        Time = 5.2
    },
    {
        2.6,
        "KrakenRoar"
    },
    {
        5.6,
        "Mark",
        Mark = "LightsOut"
    },
    {
        5.75,
        "Rise",
        For = 6.72
    },
    {
        6.72,
        "Splash",
        Kind = "Veil",
        At = "Head",
        Mark = "Leap1"
    },
    {
        7,
        "KrakenRoar"
    },
    {
        10.1,
        "Rise",
        For = 10.97
    },
    {
        10.85,
        "Whirl",
        Time = 3.6
    },
    {
        10.85,
        "KrakenDrown",
        Spin = 2.2
    },
    {
        10.97,
        "Splash",
        Kind = "Veil",
        At = "Head",
        Mark = "Leap2"
    },
    {
        14.55,
        "Rise",
        For = 15.45,
        At = "Post"
    },
    {
        15.3,
        "Pearls",
        Time = 2.2
    },
    {
        15.45,
        "Splash",
        Kind = "Breach",
        At = "Post",
        Mark = "Rise"
    },
    {
        16,
        "Crest",
        Mark = "Crest"
    }
}
t11.Entrance = t12
t12 = {}
t12.Points = {
    {
        0, 0, -40, -200,
        Glow = 0,
        Show = 0
    },
    {
        1.4, -70, 50, -130,
        Glow = 1.6
    },
    {
        2.6, -40, 135, -70,
        Show = 1
    },
    {
        3.6, 0, 175, -10,
        Glow = 1
    }
}
t12.Cues = {}
t11.Return = t12
t12 = {
    Fluke = "Veil"
}
t12.Points = {
    {
        0, 0, 0
    },
    {
        1, 75, 0, 14,
        Glow = 1.7,
        Show = 1
    },
    {
        1.8, 130, 25, -20
    },
    {
        2.6, 150, 85, -70
    },
    {
        3.4, 105, 125, -120,
        Glow = 1.4
    },
    {
        4.2, 50, 90, -170
    },
    {
        5, 65, 25, -220
    },
    {
        5.8, 125, 30, -275,
        Glow = 0.6
    },
    {
        6.6, 135, 95, -335
    },
    {
        7.5, 85, 120, -410,
        Glow = 0
    }
}
t12.Cues = {
    {
        0.9,
        "Song"
    },
    {
        1.3,
        "Whirl",
        Time = 4.2,
        At = "Head"
    },
    {
        1.5,
        "Splash",
        Kind = "Veil",
        At = "Head"
    },
    { 3.6, "LetGo" }
}
t11.Leave = t12
t12 = {
    Glide = {
        Weight = 0.45,
        Points = eight({
            { 0, 0, -10 },
            { 1.83, 30, -16 },
            { 3.67, 60, -10 },
            { 5.5, 90, -5 },
            { 7.33, 120, -10 },
            { 9.17, 150, -16 },
            { 11, 180, -10 },
            { 12.83, 210, -5 },
            { 14.67, 240, -10 },
            { 16.5, 270, -16 },
            { 18.33, 300, -10 },
            { 20.17, 330, -5 },
            { 22, 360, -10 }
        }),
        Cues = {}
    }
}
t40 = {
    Weight = 0.3
}
t40.Points = eight({
    {
        0, 0, -10
    },
    {
        1.83, 30, -10
    },
    {
        3.67, 60, -60
    },
    {
        5.2, 90, -110,
        Glow = 0,
        Show = 0
    },
    {
        6.5, 120, -120
    },
    {
        7.8, 150, -120
    },
    {
        9.1, 180, -120
    },
    {
        10.4, 210, -110
    },
    {
        11.9, 240, -60,
        Glow = 1.8,
        Show = 1
    },
    {
        13.7, 270, -10,
        Glow = 1
    },
    { 15.5, 300, -10 },
    { 17.4, 330, -10 },
    { 19.2, 360, -10 }
})
t40.Cues = {
    {
        11.7,
        "Rise",
        For = 12.6
    },
    {
        12.6,
        "Splash",
        Kind = "Veil",
        At = "Head"
    }
}
t12.Vanish = t40
t40 = {
    Weight = 0.25
}
t40.Points = eight({
    {
        0, 0, -10
    },
    {
        1.83, 30, -10
    },
    {
        3.67, 60, -10
    },
    {
        5.5, 90, -10
    },
    {
        7.33, 120, -50
    },
    {
        8.7, 150, -105
    },
    {
        9.4, 166, 10,
        Glow = 1.7
    },
    {
        10, 180, 115
    },
    {
        10.6, 194, 20
    },
    {
        11.3, 210, -60,
        Glow = 1
    },
    { 13, 240, -10 },
    { 14.8, 270, -10 },
    { 16.6, 300, -10 },
    { 18.4, 330, -10 },
    { 20.2, 360, -10 }
})
t40.Cues = {
    {
        8.5,
        "Rise",
        For = 9.38
    },
    {
        9.38,
        "Splash",
        Kind = "Veil",
        At = "Head"
    },
    {
        9.9,
        "Sound",
        Suffix = "Crest",
        Speed = 0.9,
        Gain = 0.4,
        Gated = true
    }
}
t12.Leap = t40
t11.Laps = t12
t10.Queen = t11
t1.Specs = t10

local function monotone(p19, p20) -- line: 386
    local v19 = #p19
    local t46 = {}
    local t47 = {}

    for i = 1, v19 - 1 do
        t46[i] = (p20[i + 1] - p20[i]) / math.max(p19[i + 1] - p19[i], 1E-04)
    end

    t47[1] = t46[1]
    t47[v19] = t46[v19 - 1]

    for i = 2, v19 - 1 do
        t47[i] = if t46[i - 1] * t46[i] <= 0 then 0 else (t46[i - 1] + t46[i]) / 2
    end

    for i = 1, v19 - 1 do
        local v23 = t46[i]

        if v23 == 0 then
            local v24 = i + 1

            t47[i] = 0
            t47[v24] = 0
        else
            local v25 = t47[i] / v23
            local v26 = t47[i + 1] / v23
            local v27 = v25 * v25 + v26 * v26

            if v27 > 9 then
                local v28 = 3 / math.sqrt(v27)

                t47[i] = v28 * v25 * v23
                t47[i + 1] = v28 * v26 * v23
            end
        end
    end

    return function(p21) -- line: 412
        -- upvalues: p19 (copy), p20 (copy), v19 (copy), t47 (copy)
        if p21 <= p19[1] then
            return p20[1]
        end

        if p19[v19] <= p21 then
            return p20[v19]
        end

        local n1 = 1

        while n1 < v19 - 1 and p19[n1 + 1] < p21 do
            n1 += 1
        end

        local v30 = math.max(p19[n1 + 1] - p19[n1], 1E-04)
        local v31 = (p21 - p19[n1]) / v30
        local v32 = v31 * v31
        local v33 = v31 * v31 * v31

        return (v33 * 2 - v32 * 3 + 1) * p20[n1] + (v33 - v32 * 2 + v31) * v30 * t47[n1] + (v33 * -2 + v32 * 3) * p20[n1 + 1] + (v33 - v32) * v30 * t47[n1 + 1]
    end
end

local function catmull(p22, p23, p24, p25, p26) -- line: 433
    local v35 = math.sqrt((math.max((p23 - p22).Magnitude, 0.001))) + 0
    local v37 = v35 + math.sqrt((math.max((p24 - p23).Magnitude, 0.001)))
    local v39 = v37 + math.sqrt((math.max((p25 - p24).Magnitude, 0.001)))
    local v40 = v35 + (v37 - v35) * p26
    local v41 = p22 * ((v35 - v40) / (v35 - 0)) + p23 * ((v40 - 0) / (v35 - 0))
    local v42 = p23 * ((v37 - v40) / (v37 - v35)) + p24 * ((v40 - v35) / (v37 - v35))
    local v43 = p24 * ((v39 - v40) / (v39 - v37)) + p25 * ((v40 - v37) / (v39 - v37))
    local v44 = v41 * ((v37 - v40) / (v37 - 0)) + v42 * ((v40 - 0) / (v37 - 0))
    local v45 = v42 * ((v39 - v40) / (v39 - v35)) + v43 * ((v40 - v35) / (v39 - v35))

    return v44 * ((v37 - v40) / (v37 - v35)) + v45 * ((v40 - v35) / (v37 - v35))
end

local function buildPath(p27, p28, p29, p30) -- line: 447
    -- upvalues: monotone (copy), catmull (copy)
    local Points = p27.Points
    local v46 = #Points
    local t48 = {}
    local t49 = {}
    local t50 = {}
    local t51 = {}
    local n2 = 1
    local n3 = 1

    for v47, v48 in ipairs(Points) do
        t48[v47] = p28(v48[2], v48[3], v48[4])
        t49[v47] = v48[1]
        n2 = v48.Glow or n2
        n3 = v48.Show or n3
        t50[v47] = n2
        t51[v47] = n3
    end

    local v49 = (t48[1] - t48[v46]).Magnitude < 1

    p29 = p29 or (if v49 then t48[v46 - 1] else t48[1] * 2 - t48[2])
    p30 = p30 or (if v49 then t48[2] else t48[v46] * 2 - t48[v46 - 1])

    local t52 = {
        t48[1]
    }
    local t53 = {
        1
    }

    for i = 1, v46 - 1 do
        local v52 = if i == 1 then p29 else t48[i - 1]
        local v53 = if i == v46 - 1 then p30 else t48[i + 2]
        local v56 = math.max(4, (math.ceil((t48[i + 1] - t48[i]).Magnitude / 9)))

        for j = 1, v56 do
            table.insert(t52, (catmull(v52, t48[i], t48[i + 1], v53, j / v56)))
        end

        t53[i + 1] = #t52
    end

    for _ = 1, 14 do
        local v58 = t52[1]

        for i = 2, #t52 - 1 do
            local v59 = t52[i]

            t52[i] = (v58 + v59 * 2 + t52[i + 1]) / 4
            v58 = v59
        end
    end

    local t54 = {
        0
    }
    local n4 = 0

    for i = 2, #t52 do
        n4 += (t52[i] - t52[i - 1]).Magnitude
        t54[i] = n4
    end

    local t55 = {}

    for i = 1, v46 do
        t55[i] = t54[t53[i]]
    end

    return {
        Spec = p27,
        Samples = t52,
        Lengths = t54,
        Length = n4,
        Duration = t49[v46],
        Times = t49,
        Glows = t50,
        Shows = t51,
        Arc = monotone(t49, t55),
        Start = t48[1],
        Direction = (t52[2] - t52[1]).Unit
    }
end

local function trackValue(p31, p32, p33) -- line: 514
    local Times = p31.Times
    local v61 = #Times

    if p33 <= Times[1] then
        return p32[1]
    end

    if Times[v61] <= p33 then
        return p32[v61]
    end

    local n5 = 1

    while n5 < v61 - 1 and Times[n5 + 1] < p33 do
        n5 += 1
    end

    local v64 = (p33 - Times[n5]) / math.max(Times[n5 + 1] - Times[n5], 1E-04)

    return p32[n5] + (p32[n5 + 1] - p32[n5]) * v64
end

local function pointAt(p34, p35) -- line: 530
    local Points, Lengths = p34.Points, p34.Lengths
    local v65 = #Points

    if p35 <= Lengths[1] then
        local Unit = (Points[2] - Points[1]).Unit

        return Points[1] + Unit * (p35 - Lengths[1])
    end

    if Lengths[v65] <= p35 then
        local Unit = (Points[v65] - Points[v65 - 1]).Unit

        return Points[v65] + Unit * (p35 - Lengths[v65])
    end

    local n6 = 1

    while v65 - n6 > 1 do
        local v66 = (n6 + v65) // 2

        if Lengths[v66] <= p35 then
            n6 = v66
        else
            v65 = v66
        end
    end

    local v67 = Lengths[v65] - Lengths[n6]

    return Points[n6]:Lerp(Points[v65], if v67 > 1E-06 then (p35 - Lengths[n6]) / v67 else 0)
end

local function appendPath(p36, p37) -- line: 553
    local Points, Lengths = p36.Points, p36.Lengths
    local v68 = Lengths[#Lengths]

    for i = 2, #p37.Samples do
        table.insert(Points, p37.Samples[i])
        table.insert(Lengths, v68 + p37.Lengths[i])
    end

    return v68
end

local function pruneTrack(p38, p39, p40) -- line: 563
    local Points, Lengths = p38.Points, p38.Lengths
    local v71 = #Points

    if v71 < 1200 then
        return
    end

    local n7 = 0

    while n7 < v71 - 2 and Lengths[n7 + 2] < p39 - p40 do
        n7 += 1
    end

    if not (n7 > 0) then
        return
    end

    table.move(Points, n7 + 1, v71, 1)
    table.move(Lengths, n7 + 1, v71, 1)

    for i = v71 - n7 + 1, v71 do
        Points[i] = nil
        Lengths[i] = nil
    end
end

local function cutTrack(p41, p42) -- line: 583
    -- upvalues: pointAt (copy)
    local v72 = pointAt(p41, p42)
    local Points, Lengths = p41.Points, p41.Lengths

    while #Lengths > 2 and p42 <= Lengths[#Lengths] do
        table.remove(Points)
        table.remove(Lengths)
    end

    if not (p42 <= Lengths[#Lengths]) then
        table.insert(Points, v72)
        table.insert(Lengths, p42)

        return
    end

    local v73 = #Points
    local v74 = #Lengths

    Points[v73] = v72
    Lengths[v74] = p42
end

local function frameAt(p43, p44, p45, p46, p47) -- line: 602
    -- upvalues: pointAt (copy)
    local v75 = pointAt(p43, p44)
    local v76 = pointAt(p43, p44 + 26) - v75
    local v77 = if v76.Magnitude > 0.001 then v76.Unit else p43.Heading
    local v78 = v77 * Vector3.new(1, 0, 1)
    local Magnitude = v78.Magnitude

    if Magnitude < 0.45 then
        local v79 = 1 - Magnitude / 0.45

        v77 = (v77 + p43.Heading * (0.32 * v79 * v79)).Unit
    end

    if p47 and Magnitude > 0.001 then
        local v81 = math.clamp(Magnitude / 0.45, 0, 1)
        local v82 = p43.Heading:Lerp(v78.Unit, v81 * v81)

        if v82.Magnitude > 0.001 then
            p43.Heading = v82.Unit
        end
    end

    local v83 = v75 - pointAt(p43, p44 - 70)
    local Magnitude2 = v83.Magnitude
    local v84 = 0

    if Magnitude2 > 0.001 then
        local v85 = v83 * Vector3.new(1, 0, 1) / Magnitude2

        v84 = math.clamp((v85.Z * v78.X - v85.X * v78.Z) * p45, -p46, p46)
    end

    local v88

    if not (Magnitude < 0.45) then
        v88 = Vector3.new(0, 1, 0)

        return CFrame.lookAt(v75, v75 + v77, v88) * CFrame.Angles(0, 0, v84)
    end

    local v89 = 1 - Magnitude / 0.45
    local v90 = Vector3.new(0, 1, 0) * (1 - v89)
    local Heading = p43.Heading

    if not (v77.Y >= 0) then
        v89 = -v89
    end

    local v91 = v90 - Heading * v89

    v88 = if v91.Magnitude > 0.001 then v91.Unit else Vector3.new(0, 1, 0)

    return CFrame.lookAt(v75, v75 + v77, v88) * CFrame.Angles(0, 0, v84)
end

local function waveAt(p48, p49, p50, p51, p52) -- line: 652
    local v92 = p48.HeadGain + (p48.TailGain - p48.HeadGain) * p49 ^ p48.Power
    local v95 = (p48.TailGain - p48.HeadGain) * p48.Power * p49 ^ math.max(p48.Power - 1, 0) / p50
    local v96 = p51 - 6.283185307179586 * p48.Waves * p49
    local v97 = p48.Amp * p52
    local v98 = v97 * v92 * math.sin(v96)
    local v99 = v97 * (v95 * math.sin(v96) - v92 * math.cos(v96) * 6.283185307179586 * p48.Waves / p50)
    local v100, v101

    if p48.Heave == 0 then
        v100 = 0
        v101 = 0
    else
        local v102 = p48.Heave * p52

        v100 = v102 * v92 * math.cos(v96)
        v101 = v102 * (v95 * math.cos(v96) + v92 * math.sin(v96) * 6.283185307179586 * p48.Waves / p50)
    end

    return CFrame.new(v98, v100, 0) * CFrame.Angles(-math.atan(v101), math.atan(v99), 0)
end

local function jointTurn(p53, p54, p55, p56, p57) -- line: 668
    local Swim = p53.Swim
    local Spec = Swim.Spec

    if p54.Kind == "Jaw" then
        return CFrame.Angles(Swim.JawAngle * p57, 0, 0)
    end

    if p54.Kind == "Fluke" then
        local Fluke = Spec.Fluke

        if not Fluke then
            return CFrame.identity
        end

        local v103 = p56 - 6.283185307179586 * Spec.Wave.Waves

        return CFrame.Angles(math.rad(Fluke.PitchDeg) * math.sin(v103 - Fluke.PitchLag) * p57, math.rad(Fluke.YawDeg) * math.sin(v103 - Fluke.Lag) * p57, 0)
    end

    local Fins = Spec.Fins
    local v109 = Fins and Fins[p54.Order]

    if not v109 then
        return CFrame.identity
    end

    local v110 = 1 + Fins.Vary * math.noise(p53.Phase * 0.13, p54.Order * 3.1, Swim.Seed or 0)
    local v111 = p55 + v109.Phase
    local v113 = math.rad(v109.RestFlapDeg + v109.FlapDeg * v110 * math.sin(v111)) * p57
    local v117 = math.rad(v109.SweepDeg * v110 * math.sin(v111 + v109.SweepLead)) * p57

    return CFrame.Angles(0, v117 * p54.Side, 0) * CFrame.Angles(0, 0, v113 * p54.Side)
end

local function buildSwimRig(p58) -- line: 693
    local t56 = {}
    local t57 = {}
    local n8 = 1e999
    local n9 = (-1e999)

    for v118, v119 in ipairs(p58.Parts) do
        local v120 = p58.Rest[v118]
        local v123 = (math.abs(v120.RightVector.Z) * v119.Size.X + math.abs(v120.UpVector.Z) * v119.Size.Y + math.abs(v120.LookVector.Z) * v119.Size.Z) / 2

        if v119.Transparency < 1 then
            n8 = math.min(n8, v120.Z - v123)
            n9 = math.max(n9, v120.Z + v123)
        end

        if v119.Name == "Head" or string.match(v119.Name, "^Body%d+$") then
            table.insert(t56, {
                Z = v120.Z
            })
        end

        t57[v119.Name] = t57[v119.Name] or v118
    end

    local v126 = #t56 == 0
    local t59 = {}
    local t60 = {}
    local t61 = {}
    local t62 = {}
    local t63 = {}

    for v127, _ in ipairs(p58.Parts) do
        local v128 = p58.Rest[v127]
        local v129

        if v126 then
            table.insert(t56, {
                Z = v128.Z
            })
            v129 = #t56
        else
            local n10 = 1e999
            local v130

            for v131, v132 in ipairs(t56) do
                local v134 = math.abs(v132.Z - v128.Z)

                if v134 < n10 then
                    n10 = v134
                    v130 = v131
                end

                v129 = v130
            end
        end

        t59[v127] = v129
    end

    local t65 = {}

    if not v126 then
        for v135, v136 in ipairs(p58.Parts) do
            local v137, v138 = string.match(v136.Name, "^Fin([LR])(%d+)$")
            local v139 = v137 and t57["Fin" .. v137 .. tonumber(v138) - 1]

            if v139 then
                t59[v135] = t59[v139]
            end
        end

        for v140, v141 in ipairs(p58.Parts) do
            local v142 = t57[string.match(v141.Name, "^(%w+)_") or ""]

            if v142 and v142 ~= v140 then
                t65[v140] = v142
                t59[v140] = t59[v142]
            end
        end
    end

    for v143, v144 in ipairs(p58.Parts) do
        local v145 = p58.Rest[v143]

        t60[v143] = CFrame.new(0, 0, -t56[t59[v143]].Z) * v145
        t61[v143] = (math.abs(v145.RightVector.Y) * v144.Size.X + math.abs(v145.UpVector.Y) * v144.Size.Y + math.abs(v145.LookVector.Y) * v144.Size.Z) / 2
        t63[v143] = v144.Transparency

        local t66 = {}

        for _, child in ipairs(v144:GetChildren()) do
            if child:IsA("Texture") then
                table.insert(t66, {
                    child,
                    child.Transparency
                })
            end
        end

        t62[v143] = t66
    end

    local t68 = {}
    local t69 = {}
    local t70 = {}
    local v148

    for v149, v150 in ipairs(p58.Parts) do
        local Hinge = v150:FindFirstChild("Hinge")
        local v151 = if v150.Name == "Jaw" then "Jaw"
            elseif string.match(v150.Name, "^Fin[LR]%d+$") then "Fin"
            elseif v150.Name == "Fluke" then "Fluke"
            else nil

        if v151 and Hinge and Hinge:IsA("Attachment") then
            local t71 = {
                Kind = v151,
                Hinge = t60[v149] * CFrame.new(Hinge.Position),
                Side = string.sub(v150.Name, 4, 4) == "L" and -1 or 1,
                Order = tonumber(string.match(v150.Name, "%d+$")) or 1,
                T = CFrame.identity,
                RigidT = CFrame.identity
            }

            t70[v150.Name] = t71
            t69[v149] = t71
            table.insert(t68, t71)

            if v151 == "Jaw" then
                v148 = v149
            end
        end
    end

    for v152, v153 in pairs(t65) do
        t69[v152] = t69[v153]
    end

    for v154, v155 in pairs(t70) do
        if v155.Kind == "Fin" and v155.Order > 1 then
            v155.Parent = t70["Fin" .. string.sub(v154, 4, 4) .. v155.Order - 1]
        end
    end

    table.sort(t68, function(p59, p60) -- line: 793
        return p59.Order < p60.Order
    end)

    local n11 = 1

    for v156, v157 in ipairs(t56) do
        v157.Behind = v157.Z - n8

        if v157.Z < t56[n11].Z then
            n11 = v156
        end
    end

    local t72 = {}

    for _, v158 in ipairs(p58.Glow) do
        t72[v158.Part] = true
    end

    return {
        Slices = t56,
        HeadSlice = n11,
        SliceOf = t59,
        Rel = t60,
        Half = t61,
        Textures = t62,
        Base = t63,
        Neon = t72,
        Length = n9 - n8,
        Front = n8,
        Jaw = v148,
        Joints = t68,
        JointOf = t69,
        Shown = {}
    }
end

local function toWorldOf(p61) -- line: 826
    -- upvalues: Sea (copy)
    local v159 = p61.Rig.Root.Position * Vector3.new(1, 0, 1)
    local CAST_RIGHT = Sea.CAST_RIGHT
    local v160 = -Sea.CAST_AXIS
    local WaterY = p61.WaterY

    return function(p62, p63, p64) -- line: 831
        -- upvalues: v159 (copy), CAST_RIGHT (copy), v160 (copy), WaterY (copy)
        return v159 + CAST_RIGHT * p62 + v160 * p63 + Vector3.new(0, 1, 0) * (WaterY + p64)
    end
end

function t1.Support(p65, p66) -- line: 836
    -- upvalues: BossEventConfig (copy)
    local Kraken = p65.Views.Kraken

    if Kraken then
        return Kraken
    end

    local Kraken2 = BossEventConfig.Events.Kraken

    if not Kraken2 then
        return nil
    end

    p65.SilentNext.Kraken = nil
    p65:Spawn("Kraken", Kraken2, true, true)

    local Kraken3 = p65.Views.Kraken

    if Kraken3 then
        Kraken3.Loud = false
        Kraken3.RiseSpeed = 1.5

        if not BossEventConfig.IsActive("Kraken") then
            Kraken3.Show = true
            Kraken3.ShowFor = p66
            p65:SetScale(Kraken3, 0.6)
            Kraken3.Travel = Vector3.new(0, -0.4 * (Kraken3.Rig.Root.Y - Kraken3.Rig.BaseY), 0)
        end
    end

    return Kraken3
end

local function kraken(p67) -- line: 861
    local Kraken = p67.Views.Kraken

    return if Kraken and (Kraken.State == "Idle" or Kraken.State == "Spawning") then Kraken else nil
end

local function splashAt(p68, p69, p70, p71, p72) -- line: 869
    -- upvalues: CrownFX (copy)
    local FX = p69.FX
    local v162 = Vector3.new(p71.X, p69.WaterY, p71.Z)

    FX.SplashPart.Position = v162 + Vector3.new(0, 0.5, 0)
    FX.CurtainPart.Position = v162 + Vector3.new(0, 55, 0)
    p68:Splash(p69, p70)
    CrownFX.Splash(p69, p70, p71)

    for i = 1, p72 or 0 do
        task.delay((i - 1) * 0.18, function() -- line: 877
            -- upvalues: FX (copy), v162 (copy)
            if FX.Swell.Parent then
                FX.Surface.Position = v162 + Vector3.new(0, 0.5, 0)
                FX.Swell:Emit(1)
            end
        end)
    end
end

local t73 = {
    Mark = function() -- Mark | line: 888
    end
}

function t73.Splash(p73, p74, p75, p76) -- line: 890
    -- upvalues: splashAt (copy)
    local v163 = if p76.At == "Tail" then p75.Tail elseif p76.At == "Post" then p74.Rig.Root.Position else p75.Head

    splashAt(p73, p74, p76.Kind, v163, p76.Swell)
end

function t73.Jaw(_, _, p79, p80) -- line: 895
    p79.Bite = {
        Clock = 0,
        Open = p80.Open or 1,
        Hold = p80.Hold or 1
    }
end

function t73.Roar(p81, p82, p83, p84) -- line: 899
    -- upvalues: CrownFX (copy)
    if not p83.Bite then
        p83.Bite = {
            Clock = 0,
            Open = 1,
            Hold = 1.1
        }
    end

    CrownFX.Roar(p82)

    if p84.Gated and not p81:RoarReady() then
        return
    end

    p81:PlayFarRoar(p82, p84.Speed, p84.Gain)
end

function t73.Rumble(p85, p86) -- line: 910
    p85:PlayRumble(p86, 0.7, 1)
end

function t73.Sound(p87, p88, _, p90) -- line: 914
    -- upvalues: CrownFX (copy)
    if p90.Suffix == "Crest" then
        CrownFX.Roar(p88)
    end

    if p90.Gated and not p87:RoarReady() then
        return
    end

    p87:PlayEventSound(p88, p90.Suffix, p90.Speed, p90.Gain)
end

function t73.Rise(_, p92, _, p94) -- line: 924
    -- upvalues: CrownFX (copy), t1 (copy)
    local v164 = if p94.At == "Post" then p92.Rig.Root.Position else t1.HeadAt(p92, p94.For)

    CrownFX.Rise(p92, v164, p94.For - p94[1])
end

function t73.Crest(p95, p96) -- line: 929
    -- upvalues: CrownFX (copy)
    CrownFX.Roar(p96)

    if not p95:PlayEventSound(p96, "Crest") then
        p95:PlayFarRoar(p96, 0.9, 0.6)
    end

    if p96.Loud then
        p95:Pulse(p96)
    end
end

function t73.KrakenRoar(p97) -- line: 939
    local Kraken = p97.Views.Kraken

    if not (Kraken and (Kraken.State == "Idle" or Kraken.State == "Spawning")) then
        Kraken = nil
    end

    if not Kraken or Kraken.State ~= "Idle" or Kraken.Gesture and Kraken.Gesture.Kind == "Submerge" then
        return
    end

    Kraken.ArmCurl = Kraken.ArmCurl or {}
    Kraken.Gesture = {
        Kind = "Roar",
        Clock = 0
    }
    p97:PlayFarRoar(Kraken, 1.05, 0.8)
end

function t73.KrakenHit(p98, _, p100, p101) -- line: 952
    -- upvalues: Sea (copy)
    local Kraken = p98.Views.Kraken

    if not (Kraken and (Kraken.State == "Idle" or Kraken.State == "Spawning")) then
        return
    end

    p98:Sink(Kraken, true)
    Kraken.SinkDriven = true
    p100.Shove = {
        Clock = 0,
        Spin = 0,
        View = Kraken,
        From = Kraken.Travel or Vector3.new(0, 0, 0),
        Offset = -Sea.CAST_AXIS * p101.Shove,
        Tilt = math.rad(p101.TiltDeg)
    }
end

function t73.KrakenDrown(p102, _, p104, p105) -- line: 962
    local Kraken = p102.Views.Kraken

    if not (Kraken and (Kraken.State == "Idle" or Kraken.State == "Spawning")) then
        Kraken = nil
    end

    if Kraken then
        p102:Sink(Kraken, true)
        p104.Shove = {
            Clock = 0,
            Offset = Vector3.new(0, 0, 0),
            Tilt = 0,
            View = Kraken,
            From = Kraken.Travel or Vector3.new(0, 0, 0),
            Spin = p105.Spin
        }
    end
end

function t73.Whirl(_, p107, p108, p109) -- line: 971
    -- upvalues: Sequence (copy), Emitter (copy), v1 (copy)
    local v165 = if p109.At ~= "Head" or not p108.Head then p107.Rig.Root.Position else p108.Head
    local v167 = Vector3.new(v165.X, p107.WaterY + 0.6, v165.Z)
    local Folder = p107.FX.Folder
    local Part = Instance.new("Part")

    Part.Name = "Whirl"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(4, 1, 4)
    Part.Position = v167
    Part.Parent = Folder

    local v168 = Emitter(Part, {
        Texture = "rbxassetid://10176632695",
        LockedToPart = true,
        Rate = 3.2,
        Color = ColorSequence.new(v1:Lerp(p107.Tint, 0.3)),
        EmissionDirection = Enum.NormalId.Top,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Lifetime = NumberRange.new(1.3, 2),
        Speed = NumberRange.new(0.25),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(150, 320),
        Size = Sequence({
            { 0, 430 },
            { 0.7, 120 },
            { 1, 30 }
        }),
        Transparency = Sequence({
            { 0, 1 },
            { 0.2, 0.45 },
            { 0.8, 0.6 },
            { 1, 1 }
        })
    })

    task.delay(p109.Time, function() -- line: 988
        -- upvalues: v168 (copy)
        v168.Rate = 0
    end)
end

function t73.Pearls(_, p111, _, p113) -- line: 993
    -- upvalues: CrownFX (copy), Sequence (copy), Emitter (copy), v1 (copy)
    local RootPosition = p111.Rig.Root.Position
    local v170 = Vector3.new(RootPosition.X, p111.WaterY + 1, RootPosition.Z)
    local Folder = p111.FX.Folder
    local Part = Instance.new("Part")

    Part.Name = "Pearls"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(180, 1, 180)
    Part.Position = v170
    Part.Parent = Folder

    local Crown = p111.Crown
    local v171 = Emitter(Part, {
        LockedToPart = true,
        Acceleration = Vector3.new(0, 6, 0),
        Rate = 22,
        Texture = if Crown then Crown.Style.Shed else "rbxassetid://122774206578249",
        LightEmission = Crown and 0.25 or 1,
        FlipbookLayout = Enum.ParticleFlipbookLayout.None,
        Color = ColorSequence.new(v1:Lerp(p111.Tint, 0.55)),
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(1.6, 2.8),
        Speed = NumberRange.new(8, 22),
        SpreadAngle = Vector2.new(9, 9),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            { 0, 0 },
            { 0.25, 9 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.2 },
            { 0.7, 0.45 },
            { 1, 1 }
        })
    })

    CrownFX.Adopt(p111, v171)
    task.delay(p113.Time, function() -- line: 1014
        -- upvalues: v171 (copy)
        v171.Rate = 0
    end)
end

function t73.LetGo(_, p115) -- line: 1019
    -- upvalues: CrownFX (copy)
    CrownFX.Exit(p115)
end

function t73.Song(p116, p117) -- line: 1023
    -- upvalues: CrownFX (copy)
    CrownFX.Roar(p117)

    if not p116:PlayEventSound(p117, "Crest", 0.9, 0.5) then
        p116:PlayFarRoar(p117, 0.9, 0.5)
    end
end

local function keyed(p118, p119) -- line: 1030
    if p119 <= p118[1][1] then
        return p118[1][2]
    end

    for i = 2, #p118 do
        local v172 = p118[i - 1]
        local v173 = p118[i]

        if p119 <= v173[1] then
            local v176 = (p119 - v172[1]) / math.max(v173[1] - v172[1], 1E-04)

            return v172[2] + (v173[2] - v172[2]) * v176 * v176 * (3 - 2 * v176)
        end
    end

    return p118[#p118][2]
end

local function gradeLevel(p120, p121) -- line: 1044
    -- upvalues: keyed (copy)
    local Spec = p121.Spec
    local v177 = Spec.GradeHold or 0.5

    if p121.Leaving then
        return v177 * (1 - math.clamp(p121.T / math.max(p121.Path.Duration, 0.001), 0, 1))
    end

    if p120.State == "Spawning" and Spec.Grade and p121.Path.Spec == Spec.Entrance then
        return (keyed(Spec.Grade, p121.T))
    end

    return v177
end

function t73.Road(_, p123, _, p125) -- line: 1056
    -- upvalues: CrownFX (copy), Sequence (copy), Emitter (copy), v1 (copy)
    local Crown = p123.Crown
    local Surface = p123.FX.Surface
    local t76 = {
        LockedToPart = false,
        Acceleration = Vector3.new(0, 2, 0),
        Rate = 46
    }

    t76.Texture = if Crown then Crown.Style.Shed else "rbxassetid://122774206578249"
    t76.LightEmission = Crown and 0.4 or 1
    t76.FlipbookLayout = Enum.ParticleFlipbookLayout.None

    local new = ColorSequence.new
    local v180 = if Crown then Crown.Style.Hot else v1
    local v179 = if Crown then Crown.Style.Ember else p123.Tint

    t76.Color = new(v180, v179)
    t76.EmissionDirection = Enum.NormalId.Top
    t76.Lifetime = NumberRange.new(2.4, 3.4)
    t76.Speed = NumberRange.new(2, 7)
    t76.SpreadAngle = Vector2.new(30, 30)
    t76.Rotation = NumberRange.new(0, 360)
    t76.RotSpeed = NumberRange.new(-60, 60)
    t76.Size = Sequence({
        { 0, 0 },
        { 0.15, 9 },
        { 1, 0 }
    })
    t76.Transparency = Sequence({
        { 0, 0.15 },
        { 0.6, 0.4 },
        { 1, 1 }
    })

    local v181 = Emitter(Surface, t76)

    CrownFX.Adopt(p123, v181)
    task.delay(p125.Time, function() -- line: 1076
        -- upvalues: v181 (copy)
        v181.Rate = 0
    end)
end

v18 = Season2.Build
t24 = {
    Ring = ring,
    Join = join,
    Ease = ease,
    GhostPart = ghostPart,
    SplashAt = splashAt,
    Kraken = kraken,
    KrakenHit = t73.KrakenHit,
    Right = Sea.CAST_RIGHT,
    Shore = -Sea.CAST_AXIS
}

function t24.ToWorldOffset(p126, p127) -- line: 1091
    -- upvalues: Sea (copy)
    return Sea.CAST_RIGHT * p126 - Sea.CAST_AXIS * p127
end

v18 = v18(t24)

for v182, v183 in pairs(v18.Specs) do
    t1.Specs[v182] = v183
end

for v184, v185 in pairs(v18.Cues) do
    t73[v184] = v185
end

local function fireCues(p128, p129, p130, p131) -- line: 1102
    -- upvalues: t73 (copy)
    local v186 = p130.Path.Spec.Cues or {}

    while p130.Cue <= #v186 and v186[p130.Cue][1] <= p131 do
        local v187 = v186[p130.Cue]

        p130.Cue += 1

        if v187.Mark then
            p129.Marks[v187.Mark] = true
        end

        local v188 = t73[v187[2]]
        local ok, result = pcall(v188, p128, p129, p130, v187)

        if not ok then
            warn(string.format("[BossEvent] cue %s failed: %s", tostring(v187[2]), (tostring(result))))
        end
    end
end

local function startPath(p132, p133, p134, p135, p136) -- line: 1117
    -- upvalues: buildPath (copy), appendPath (copy)
    local Swim = p132.Swim
    local v190 = Swim.Built[p133]

    if not v190 then
        v190 = buildPath(p133, Swim.ToWorld, p135, p136)
        Swim.Built[p133] = v190
    end

    Swim.Base = appendPath(Swim.Track, v190)
    Swim.Path = v190
    Swim.T = p134
    Swim.Cue = 1

    return v190
end

local function pickLap(p137) -- line: 1131
    local Laps = p137.Spec.Laps

    if p137.Lapped then
        local n12 = 0

        for _, v191 in pairs(Laps) do
            n12 += v191.Weight
        end

        local v192 = p137.Random:NextNumber() * n12, nil
        local v193

        for _, v194 in pairs(Laps) do
            v192 -= v194.Weight

            if v192 < 0 then
                v193 = v194
                break
            end

            v193 = v194
        end

        return v193
    end

    p137.Lapped = true

    return Laps[p137.Spec.FirstLap]
end

local function pose(p138, p139) -- line: 1153
    -- upvalues: v1 (copy), frameAt (copy), waveAt (copy), jointTurn (copy)
    local Swim, Rig = p138.Swim, p138.Rig
    local Spec, Body, Track = Swim.Spec, Swim.Body, Swim.Track
    local v195 = math.rad(Spec.BankMaxDeg)
    local WavePhase = Swim.WavePhase
    local v196 = (p138.WaveScale or 1) * (Swim.WaveGain or 1)

    for _, v197 in ipairs(Body.Joints) do
        local v198 = v197.Hinge * jointTurn(p138, v197, Swim.FinPhase or 0, WavePhase, v196) * v197.Hinge:Inverse()

        v197.T = if v197.Parent then v197.Parent.T * v198 else v198
    end

    for v199, v200 in ipairs(Body.Slices) do
        v200.Frame = frameAt(Track, Swim.S - v200.Behind, Spec.BankGain, v195, v199 == Body.HeadSlice) * waveAt(Spec.Wave, v200.Behind / Body.Length, Body.Length, WavePhase, v196)
    end

    local CFrames, WaterY = p138.CFrames, p138.WaterY
    local Show, Glow = Swim.Show, Swim.Glow
    local v202 = math.clamp(Glow * 2.5, 0, 1)

    for v203, v204 in ipairs(Rig.Parts) do
        local v205 = Body.JointOf[v203]
        local v206 = if v205 then Body.Slices[Body.SliceOf[v203]].Frame * v205.T * Body.Rel[v203] else Body.Slices[Body.SliceOf[v203]].Frame * Body.Rel[v203]

        CFrames[v203] = v206

        local v208 = math.clamp(1 + (v206.Y + Body.Half[v203] - WaterY) / 42, 0, 1) * Show

        if Body.Neon[v204] then
            v208 = math.max(v208, v202)
        end

        local v210 = math.floor(v208 / 0.06 + 0.5)

        if Body.Shown[v203] ~= v210 then
            Body.Shown[v203] = v210

            local v212 = math.min(v210 * 0.06, 1)

            v204.Transparency = 1 + (Body.Base[v203] - 1) * v212

            for _, v213 in ipairs(Body.Textures[v203]) do
                v213[1].Transparency = 1 + (v213[2] - 1) * v212
            end
        end
    end

    local v216 = math.min(Glow, 1) * 0.25 * (math.sin(p138.Phase * 6.283185307179586 / 3.2) * 0.5 + 0.5)

    for _, v217 in ipairs(Rig.Glow) do
        local v218 = v217.Dim:Lerp(v217.Color, (math.min(Glow, 1)))

        v217.Part.Color = v218:Lerp(v1, (math.clamp(v216 + math.max(Glow - 1, 0), 0, 1)))
    end

    if p139 then
        workspace:BulkMoveTo(Rig.Parts, CFrames, Enum.BulkMoveMode.FireCFrameChanged)
    else
        for v221, v222 in ipairs(Rig.Parts) do
            v222.CFrame = CFrames[v221]
        end
    end
end

local function syncRigid(p140) -- line: 1214
    -- upvalues: pointAt (copy)
    local Swim, Rig = p140.Swim, p140.Rig
    local v223 = Swim.Body.Length / 2
    local v224 = pointAt(Swim.Track, Swim.S - v223)
    local v225 = (pointAt(Swim.Track, Swim.S - v223 + 26) - v224) * Vector3.new(1, 0, 1)

    p140.Travel = (v224 - Rig.Root.Position) * Vector3.new(1, 0, 1)

    if v225.Magnitude > 0.001 then
        p140.Yaw = math.atan2(v225.X, v225.Z)
    end

    p140.Pitch = 0
    p140.Roll = 0
    p140.Offset = v224.Y - Rig.Root.Y

    local v226 = math.min(Swim.Glow, 1)

    p140.LastLean = 0
    p140.LastCurl = 0
    p140.LastSway = 0
    p140.LastGlow = v226
    Swim.PhaseGap = Swim.WavePhase - p140.Phase * 6.283185307179586 * Swim.Spec.Wave.Hz
    Swim.FinGap = (Swim.FinPhase or 0) - p140.Phase * 6.283185307179586 * (if Swim.Spec.Fins then Swim.Spec.Fins.Hz else 0)
    Swim.Mid = v224
end

local function water(p141, p142, p143) -- line: 1232
    -- upvalues: CrownFX (copy), pointAt (copy)
    local Swim = p142.Swim
    local Body = Swim.Body
    local WaterY = p142.WaterY
    local v227 = pointAt(Swim.Track, Swim.S - Body.Length * 0.12)
    local v228 = pointAt(Swim.Track, Swim.S - Body.Length * 0.95)
    local v229 = if Swim.Head then (v227 - Swim.Head).Magnitude / math.max(p143, 1E-04) else 0
    local Head, Tail = Swim.Head, Swim.Tail

    Swim.Head = v227
    Swim.Tail = v228
    Swim.Speed = v229

    local v230 = Swim.Show > 0.5

    if Head and v230 then
        if not (Head.Y < WaterY and WaterY <= v227.Y) then
            if WaterY <= Head.Y and v227.Y < WaterY then
                local FX = p142.FX
                local v231 = Vector3.new(v227.X, p142.WaterY, v227.Z)

                FX.SplashPart.Position = v231 + Vector3.new(0, 0.5, 0)
                FX.CurtainPart.Position = v231 + Vector3.new(0, 55, 0)
                p141:Splash(p142, "Plunge")
                CrownFX.Splash(p142, "Plunge", v227)
            end
        else
            local FX = p142.FX
            local v232 = Vector3.new(v227.X, p142.WaterY, v227.Z)

            FX.SplashPart.Position = v232 + Vector3.new(0, 0.5, 0)
            FX.CurtainPart.Position = v232 + Vector3.new(0, 55, 0)
            p141:Splash(p142, "Peek")
            CrownFX.Splash(p142, "Peek", v227)
        end
    end

    if Tail and v230 and Tail.Y < WaterY and WaterY <= v228.Y then
        local FX = p142.FX
        local v233 = Vector3.new(v228.X, p142.WaterY, v228.Z)

        FX.SplashPart.Position = v233 + Vector3.new(0, 0.5, 0)
        FX.CurtainPart.Position = v233 + Vector3.new(0, 55, 0)
        p141:Splash(p142, "Clear")
        CrownFX.Splash(p142, "Clear", v228)
    end

    local v234 = Swim.Leaving and Swim.Spec.Leave

    if v234 and Tail and v230 and not Swim.Fluked and WaterY <= Tail.Y and v228.Y < WaterY then
        Swim.Fluked = true

        local v235 = v234.Fluke or "Plunge"
        local FX = p142.FX
        local v236 = Vector3.new(v228.X, p142.WaterY, v228.Z)

        FX.SplashPart.Position = v236 + Vector3.new(0, 0.5, 0)
        FX.CurtainPart.Position = v236 + Vector3.new(0, 55, 0)
        p141:Splash(p142, v235)
        CrownFX.Splash(p142, v235, v228)
        task.delay(0, function() -- line: 877
            -- upvalues: FX (copy), v236 (copy)
            if FX.Swell.Parent then
                FX.Surface.Position = v236 + Vector3.new(0, 0.5, 0)
                FX.Swell:Emit(1)
            end
        end)
    end

    local Reach = Swim.Reach
    local v240 = math.clamp((v227.Y + Reach - WaterY + 12) / 40, 0, 1) * math.clamp((WaterY - v227.Y + Reach + 12) / 40, 0, 1)
    local v242 = math.clamp(v229 / 120, 0.15, 1) * v240 * (if v230 then 1 else 0.35)
    local FX = p142.FX

    FX.Surface.Position = Vector3.new(v227.X, WaterY + 0.5, v227.Z)
    FX.Bubbles.Rate = 90 * v242
    FX.Foam.Rate = 14 * v242
    FX.Spray.Rate = 60 * v242
    FX.Breath.Rate = 0
    Swim.Lights.Rate = 46 * (1 - Swim.Show) * math.clamp(Swim.Glow, 0, 1)
end

local function bite(p144, p145, p146, p147) -- line: 1271
    -- upvalues: TweenService (copy), ease (copy)
    if p144 < p145 then
        return ease(p144 / p145, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    end

    if p144 < p145 + p146 then
        return 1
    end

    local v245 = (p144 - p145 - p146) / p147
    local Quad = Enum.EasingStyle.Quad
    local In = Enum.EasingDirection.In

    return 1 - TweenService:GetValue(math.clamp(v245, 0, 1), Quad or Enum.EasingStyle.Sine, In or Enum.EasingDirection.InOut)
end

local function stepJaw(p148, p149) -- line: 1280
    -- upvalues: t2 (copy), bite (copy)
    local Swim = p148.Swim

    if Swim.Body.Jaw then
        local v246 = Swim.Spec.Jaw or t2

        Swim.JawClock = Swim.JawClock + p149 * (if p148.State == "Stalking" then v246.ChaseRate else 1)

        local v250 = math.max(v246.Rest + v246.Breath * math.sin(Swim.JawClock * 6.283185307179586 / 3.1), v246.Chomp * bite(Swim.JawClock % v246.Every, v246.OpenTime, v246.HoldTime, v246.ShutTime))
        local Bite = Swim.Bite

        if Bite then
            Bite.Clock += p149

            if Bite.Clock >= v246.OpenTime + Bite.Hold + v246.ShutTime then
                Swim.Bite = nil
            else
                v250 = math.max(v250, (1 + v246.WideDeg / v246.ShutDeg) * Bite.Open * bite(Bite.Clock, v246.OpenTime, Bite.Hold, v246.ShutTime))
            end
        end

        Swim.JawAngle = math.rad(v246.ShutDeg) * (1 - v250)
    end
end

local function stepShove(p150, p151, p152) -- line: 1302
    -- upvalues: TweenService (copy)
    local Shove = p151.Shove

    if not Shove then
        return
    end

    local View = Shove.View

    if p150.Views.Kraken ~= View or View.State ~= "Sinking" then
        p151.Shove = nil

        return
    end

    Shove.Clock += p152

    local v252 = Shove.Clock / 1
    local Quad = Enum.EasingStyle.Quad
    local Out = Enum.EasingDirection.Out
    local Value = TweenService:GetValue(math.clamp(v252, 0, 1), Quad or Enum.EasingStyle.Sine, Out or Enum.EasingDirection.InOut)

    View.Travel = Shove.From + Shove.Offset * Value
    View.Pitch = Shove.Tilt * Value
    View.Yaw = (View.Yaw or 0) + Shove.Spin * p152
end

function t1.Begin(p153, p154, p155, p156, p157) -- line: 1319
    -- upvalues: Sea (copy), CrownFX (copy), Sequence (copy), Emitter (copy), t1 (copy), v1 (copy), buildPath (copy), appendPath (copy), buildSwimRig (copy), pose (copy), syncRigid (copy)
    local Rig = p154.Rig
    local v255 = buildSwimRig(Rig)
    local t77 = {
        T = 0,
        S = 0,
        Cue = 1,
        WavePhase = 0,
        JawClock = 0,
        JawAngle = 0,
        FinPhase = 0,
        Glow = 1,
        Show = 1,
        Spec = p156,
        Body = v255
    }
    local v256 = p154.Rig.Root.Position * Vector3.new(1, 0, 1)
    local CAST_RIGHT = Sea.CAST_RIGHT
    local v257 = -Sea.CAST_AXIS
    local WaterY = p154.WaterY

    t77.ToWorld = function(p158, p159, p160) -- line: 831
        -- upvalues: v256 (copy), CAST_RIGHT (copy), v257 (copy), WaterY (copy)
        return v256 + CAST_RIGHT * p158 + v257 * p159 + Vector3.new(0, 1, 0) * (WaterY + p160)
    end

    t77.Built = {}
    t77.Random = Random.new()
    t77.Seed = math.random(1, 1000) / 10
    t77.Reach = (Rig.TopY - Rig.BaseY) / 2
    p154.Swim = t77
    p154.Tint = Color3.fromHex(p155.Color)
    p154.PulseColor = p154.Tint:Lerp(v1, 0.45)
    p154.SurfaceLift = p156.Exposed - (Rig.TopY - Rig.BaseY)

    local FX = p154.FX

    FX.Surface.Size = Vector3.new(90, 1, 90)
    FX.Foam.LockedToPart = false
    FX.Bubbles.LockedToPart = false
    FX.Swell.Color = ColorSequence.new(v1:Lerp(p154.Tint, 0.2))
    t77.Lights = Emitter(FX.Surface, {
        Texture = "rbxassetid://122774206578249",
        LockedToPart = false,
        FlipbookLayout = Enum.ParticleFlipbookLayout.None,
        Color = ColorSequence.new(v1:Lerp(p154.Tint, 0.45)),
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(0.9, 1.7),
        Speed = NumberRange.new(1, 5),
        SpreadAngle = Vector2.new(25, 25),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            { 0, 0 },
            { 0.2, 11 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.15 },
            { 0.6, 0.4 },
            { 1, 1 }
        })
    })

    local v258 = CrownFX.Build(p154, p155.Choreography)

    if v258 then
        t77.Lights.Texture = v258.Style.Shed
        t77.Lights.LightEmission = 0.4
        t77.Lights.Color = ColorSequence.new(v258.Style.Light, v258.Style.Ember)
    end

    local v259 = p156.Laps[p156.FirstLap]
    local v260 = t77.ToWorld(v259.Points[2][2], v259.Points[2][3], v259.Points[2][4])
    local v261 = if p157 == "Entrance" then p156.Entrance elseif p157 == "Return" then p156.Return else nil
    local v262

    if v261 then
        v262 = buildPath(v261, t77.ToWorld, nil, v260)
        t77.Built[v261] = v262
    else
        t77.Lapped = true
        v262 = buildPath(v259, t77.ToWorld)
        t77.Built[v259] = v262
    end

    local v263 = v255.Length + 70 + 26

    t77.Track = {
        Points = {
            v262.Start - v262.Direction * v263,
            v262.Start
        },
        Lengths = { 0, v263 },
        Heading = (v262.Direction * Vector3.new(1, 0, 1)).Unit
    }

    local Spec = v262.Spec
    local Swim = p154.Swim
    local v264 = Swim.Built[Spec]

    if not v264 then
        v264 = buildPath(Spec, Swim.ToWorld, nil, nil)
        Swim.Built[Spec] = v264
    end

    Swim.Base = appendPath(Swim.Track, v264)
    Swim.Path = v264
    Swim.T = 0
    Swim.Cue = 1
    t77.S = t77.Base
    t77.Glow = v262.Glows[1]
    t77.Show = v262.Shows[1]

    if p157 == "Entrance" and p156.Support then
        t1.Support(p153, p154.Name)
    end

    pose(p154, false)
    syncRigid(p154)
end

function t1.Step(p161, p162, p163) -- line: 1402
    -- upvalues: CrownFX (copy), Season2 (copy), buildPath (copy), trackValue (copy), pointAt (copy), appendPath (copy), pruneTrack (copy), keyed (copy), gradeLevel (copy), fireCues (copy), pickLap (copy), pose (copy), syncRigid (copy), water (copy), stepJaw (copy), stepShove (copy)
    local Swim = p162.Swim
    local v265 = p162.State == "Spawning" and p162.RiseSpeed or 1

    Swim.T += p163 * v265

    local v266 = Swim.Path

    while Swim.T >= v266.Duration do
        local v267 = Swim.T - v266.Duration

        fireCues(p161, p162, Swim, 1e999)

        if Swim.Leaving then
            Swim.Lights.Rate = 0
            p162.FX.Spray.Rate = 0
            p162.FX.Bubbles.Rate = 0
            p162.FX.Foam.Rate = 0
            CrownFX.Exit(p162)
            CrownFX.Stop(p162)
            p161:Finish(p162)

            return
        end

        if p162.State == "Spawning" then
            p162.State = "Idle"
            p162.RiseSpeed = nil
        end

        local v268 = pickLap(Swim)
        local Swim2 = p162.Swim

        v266 = Swim2.Built[v268]

        if not v266 then
            v266 = buildPath(v268, Swim2.ToWorld, nil, nil)
            Swim2.Built[v268] = v266
        end

        Swim2.Base = appendPath(Swim2.Track, v266)
        Swim2.Path = v266
        Swim2.T = v267
        Swim2.Cue = 1
    end

    fireCues(p161, p162, Swim, Swim.T)
    Swim.S = Swim.Base + v266.Arc(Swim.T)
    Swim.Glow = trackValue(v266, v266.Glows, Swim.T)
    Swim.Show = trackValue(v266, v266.Shows, Swim.T)

    local v270 = math.clamp((Swim.Speed or 0) / 120, 0, 1.6) * 0.45 + 0.55

    Swim.WavePhase += p163 * v265 * 6.283185307179586 * Swim.Spec.Wave.Hz * v270

    local Fins = Swim.Spec.Fins

    if Fins then
        Swim.FinPhase += p163 * v265 * 6.283185307179586 * Fins.Hz * v270
    end

    local WaveKeys = Swim.Spec.WaveKeys

    if WaveKeys and p162.State == "Spawning" and Swim.Path.Spec == Swim.Spec.Entrance then
        Swim.WaveGain = keyed(WaveKeys, Swim.T)
    else
        Swim.WaveGain = 1
    end

    pruneTrack(Swim.Track, Swim.S, (math.max(520, Swim.Body.Length + 70 + 26)))
    stepShove(p161, Swim, p163)
    stepJaw(p162, p163)
    CrownFX.Grade(p162, gradeLevel(p162, Swim), p163)

    local v272 = Swim.Body.Length / 2
    local v273 = p162.Model.Parent ~= nil and p161:IsNear(p162, 4000)
    local v274 = v273 and p161:InView(pointAt(Swim.Track, Swim.S - v272), v272 + Swim.Reach)

    if v273 and (v274 or os.clock() - (p162.PosedAt or 0) >= 0.5) then
        p162.PosedAt = os.clock()
        pose(p162, true)
    end

    syncRigid(p162)
    water(p161, p162, p163)
    CrownFX.Step(p162)
    Season2.Step(p162, p163)
end

local function rigidJoint(p164, p165, p166) -- line: 1458
    -- upvalues: jointTurn (copy), rigidJoint (copy)
    if p165.Stamp == p164.Phase and p165.StampK == p166 then
        return p165.RigidT
    end

    local Swim = p164.Swim
    local Spec = Swim.Spec
    local v275 = p164.Phase * 6.283185307179586 * (if Spec.Fins then Spec.Fins.Hz else 0) + (Swim.FinGap or 0)
    local v276 = p164.Phase * 6.283185307179586 * Spec.Wave.Hz + (Swim.PhaseGap or 0)
    local v277 = CFrame.new(p165.Hinge.Position * p166) * p165.Hinge.Rotation
    local v278 = v277 * jointTurn(p164, p165, v275, v276, p164.WaveScale or 1) * v277:Inverse()

    p165.RigidT = if p165.Parent then rigidJoint(p164, p165.Parent, p166) * v278 else v278
    p165.Stamp = p164.Phase
    p165.StampK = p166

    return p165.RigidT
end

function t1.RigidRest(p167, p168, p169) -- line: 1473
    -- upvalues: waveAt (copy), rigidJoint (copy)
    local Swim = p167.Swim
    local Body = Swim.Body
    local v279 = Body.Slices[Body.SliceOf[p168]]
    local v280 = Body.Rel[p168]
    local v281 = p167.Phase * 6.283185307179586 * Swim.Spec.Wave.Hz + (Swim.PhaseGap or 0)
    local v282 = waveAt(Swim.Spec.Wave, v279.Behind / Body.Length, Body.Length, v281, p167.WaveScale or 1)
    local v283 = CFrame.new(0, 0, v279.Z * p169) * CFrame.new(v282.Position * p169) * v282.Rotation
    local v284 = Body.JointOf[p168]

    if v284 then
        v283 *= rigidJoint(p167, v284, p169)
    end

    return v283 * CFrame.new(v280.Position * p169) * v280.Rotation
end

function t1.Rigid(p170, p171) -- line: 1488
    -- upvalues: CrownFX (copy), Season2 (copy), stepJaw (copy)
    p170.Swim.Lights.Rate = 0
    stepJaw(p170, p171)
    CrownFX.Step(p170)
    Season2.Step(p170, p171)
end

function t1.Exit(_, p173) -- line: 1495
    -- upvalues: CrownFX (copy)
    CrownFX.Exit(p173)
end

function t1.Dispose(p174) -- line: 1499
    -- upvalues: CrownFX (copy), Season2 (copy)
    CrownFX.Dispose(p174)
    Season2.Dispose(p174)
end

function t1.Leave(_, p176) -- line: 1504
    -- upvalues: Sea (copy), buildPath (copy), pointAt (copy), appendPath (copy), cutTrack (copy)
    local Swim = p176.Swim
    local v285 = Swim and Swim.Spec.Leave
    local Track, v286, v287, v288

    if not v285 or Swim.Leaving then
        return false
    else
        Track = Swim.Track
        v286 = pointAt(Track, Swim.S)
        v287 = pointAt(Track, Swim.S - 26)

        local v290 = (v286 - v287) * Vector3.new(1, 0, 1)

        v288 = if v290.Magnitude > 0.001 then v290.Unit else Track.Heading
    end

    local v291 = p176.Rig.Root.Position * Vector3.new(1, 0, 1)
    local CAST_RIGHT = Sea.CAST_RIGHT
    local v292 = -Sea.CAST_AXIS
    local v293 = (v286 - v291):Dot(CAST_RIGHT)
    local v294 = (v286 - v291):Dot(v292)
    local v297 = math.atan2(v288:Dot(CAST_RIGHT), (v288:Dot(v292)))
    local v298 = if math.abs(v297) >= 2.214297435588181 then 0 else (if v297 >= 0 then 2.214297435588181 else -2.214297435588181) - v297
    local n13 = 0

    for _, v299 in ipairs(v285.Points) do
        n13 = math.max(n13, v299[2])
    end

    local t78 = {}

    for v301, v302 in ipairs(v285.Points) do
        local v303 = v302[2]
        local v304 = v302[3]
        local v306 = v298 * math.clamp(v303 / math.max(n13, 1), 0, 1)
        local v307 = v297 + v306 / 2
        local v308 = v297 + v306

        table.insert(t78, {
            v302[1],
            v293 + math.sin(v307) * v303 - math.cos(v308) * v304,
            v294 + math.cos(v307) * v303 + math.sin(v308) * v304,
            if v301 == 1 then v286.Y - p176.WaterY else v302[4],
            Glow = if v301 == 1 then Swim.Glow else v302.Glow,
            Show = if v301 == 1 then Swim.Show else v302.Show
        })
    end

    cutTrack(Track, Swim.S)

    local t80 = {
        Points = t78,
        Cues = v285.Cues
    }
    local Swim2 = p176.Swim
    local v313 = Swim2.Built[t80]

    if not v313 then
        v313 = buildPath(t80, Swim2.ToWorld, v287, nil)
        Swim2.Built[t80] = v313
    end

    Swim2.Base = appendPath(Swim2.Track, v313)
    Swim2.Path = v313
    Swim2.T = 0
    Swim2.Cue = 1
    Swim.S = Swim.Base
    Swim.Leaving = true
    Swim.Shove = nil
    p176.State = "Sinking"
    p176.Gesture = nil
    p176.RiseSpeed = nil
    p176.Stalk = nil

    return true
end

function t1.HeadAt(p177, p178) -- line: 1558
    -- upvalues: pointAt (copy)
    local Swim = p177.Swim

    return pointAt(Swim.Track, Swim.Base + Swim.Path.Arc(p178) - Swim.Body.Length * 0.12)
end

return t1
