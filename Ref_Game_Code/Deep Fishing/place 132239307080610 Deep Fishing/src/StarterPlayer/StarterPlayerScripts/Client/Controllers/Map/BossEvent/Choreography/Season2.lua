-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Debris = game:GetService("Debris")
local Lighting = game:GetService("Lighting")
local Procedural = require(ReplicatedStorage.Shared.Modules.VFX.Procedural)
local CrownFX = require(script.Parent.Parent:WaitForChild("CrownFX"))
local Sequence, Emitter = Procedural.Sequence, Procedural.Emitter
local t1 = {}
local v1 = Color3.new(1, 1, 1)
local v2 = Color3.fromRGB(190, 228, 248)
local v3 = Color3.fromRGB(226, 242, 252)
local v4 = Color3.fromRGB(110, 226, 255)
local t2 = {
    Color3.fromRGB(90, 255, 176),
    Color3.fromRGB(80, 214, 255),
    Color3.fromRGB(168, 120, 255)
}
local t3 = {
    High = 1,
    Medium = 0.6,
    Low = 0.35
}
local _ = {
    Cruise = -8,
    Ring = 270,
    Shore = 25,
    Roar = 0.72
}
local t4 = {
    X = -160,
    Z = -70,
    Sunk = 150,
    Pieces = 13,
    Width = 120,
    Depth = 110,
    Height = 128,
    Cracks = 14,
    Gravity = 150,
    Floe = 14,
    FloeFade = 5,
    Core = 0.55,
    Chunk = 0.35,
    Low = 3,
    Back = 0.2,
    Wedges = 0.4,
    Caps = 0.9,
    CapThick = 7,
    Spires = 6,
    SpireLean = 16,
    SpireHeight = { 28, 58 }
}
local t5 = {
    X = -80,
    Z = -30,
    Radius = 230,
    Transparency = 0.55,
    Plates = 34,
    PlateThick = 1.4,
    PlateRise = 0.35,
    PlateSnow = 0.35,
    PlateFade = 3.5,
    PlateSize = { 10, 28 }
}
local _ = {
    Fill = 0.45,
    Outline = 0.55,
    Slow = 0.03,
    Sink = 0.5
}
local _ = {
    Every = 0.45,
    Life = 9,
    Fade = 3,
    Max = 18,
    Band = 26,
    MinSpeed = 25
}
local t6 = {
    Min = 6,
    Max = 10,
    Count = 4
}
local t7 = {
    Cruise = -8,
    Width = 300,
    Depth = 120,
    Shore = 160
}
local t8 = {
    Height = 560,
    Ribbons = 5,
    Span = 820,
    Rate = 1.2,
    Faint = 0.35,
    Motes = 26,
    DayTexture = "rbxassetid://79030998505257",
    DayWidth = 0.75,
    DayAlpha = 0.65,
    DuskDim = 0.06,
    DuskContrast = 0.06,
    FlareHold = 4,
    FlarePeak = 0.8,
    FlareIn = 0.5,
    FlareOut = 0.25,
    DayColors = {
        Color3.fromRGB(40, 230, 140),
        Color3.fromRGB(30, 190, 215),
        Color3.fromRGB(140, 90, 255)
    },
    DayFrom = { 5.5, 7 },
    DayTo = { 17.5, 19 },
    DuskTint = Color3.fromRGB(196, 210, 255),
    FlareEvery = { 36, 48 }
}
local v5

local function tier() -- line: 62
    -- upvalues: Players (copy), t3 (copy)
    local LocalPlayer = Players.LocalPlayer

    return LocalPlayer and t3[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1
end

local function count(p1) -- line: 67
    -- upvalues: Players (copy), t3 (copy)
    local LocalPlayer = Players.LocalPlayer

    return (math.max(1, (math.floor(p1 * (LocalPlayer and t3[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) + 0.5))))
end

local function state(p2) -- line: 71
    local Season2 = p2.Season2

    if not Season2 then
        Season2 = {
            NextFloe = 0,
            NextPuff = 6,
            Floes = {}
        }
        p2.Season2 = Season2
    end

    return Season2
end

local function block(p3, p4, p5, p6, p7, p8, p9) -- line: 80
    local Part = Instance.new("Part")

    Part.Name = p3
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Size = p4
    Part.CFrame = p5
    Part.Color = p6
    Part.Material = p7
    Part.Transparency = p8
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.Parent = p9

    return Part
end

local function post(p10) -- line: 99
    return p10.Rig.Root.Position * Vector3.new(1, 0, 1)
end

local function eightOf(p11) -- line: 103
    local t9 = {}

    for _, v8 in ipairs(p11) do
        local v10 = math.rad(v8[2])

        table.insert(t9, {
            v8[1],
            300 * math.sin(v10),
            160 + 120 * math.sin(v10 * 2),
            v8[3],
            Glow = v8.Glow,
            Show = v8.Show
        })
    end

    return t9
end

local function helix(p12, p13, p14, p15, p16, p17, p18, p19, p20) -- line: 119
    local t11 = {}

    for i = 0, p14 do
        local v14 = i / p14
        local v16 = math.rad(p12 + (p13 - p12) * v14)
        local v17 = p15 + (p16 - p15) * v14
        local v18 = v14 * v14 * (3 - v14 * 2)

        table.insert(t11, {
            p19 * v14,
            p20.X + v17 * math.cos(v16),
            p20.Y + v17 * math.sin(v16),
            p17 + (p18 - p17) * (v14 * 0.35 + v18 * 0.65),
            Glow = 1.5
        })
    end

    return t11
end

local function buildSpecs() -- line: 137
    -- upvalues: v5 (ref), eightOf (copy), helix (copy)
    local Ring, Join = v5.Ring, v5.Join
    local t13 = {}

    t13.Tyrant = {
        Support = true,
        GradeHold = 0.55,
        BankGain = 0.45,
        BankMaxDeg = 11,
        Exposed = 27,
        Floes = true,
        Puff = true,
        FirstLap = "Calm",
        Grade = {
            { 0, 0 },
            { 3.5, 0.6 },
            { 7.6, 0.85 },
            { 9.8, 1 },
            { 14, 0.75 },
            { 19.5, 0.55 }
        },
        Wave = {
            Amp = 10,
            Hz = 0.45,
            Waves = 0.6,
            HeadGain = 0.05,
            TailGain = 1,
            Power = 2,
            Heave = 2
        },
        WaveKeys = {
            { 0, 0.15 },
            { 7.4, 0.08 },
            { 7.9, 1 }
        },
        Jaw = {
            ShutDeg = 24,
            WideDeg = 8,
            Rest = 0.18,
            Breath = 0.1,
            Chomp = 0.8,
            Every = 5.4,
            OpenTime = 0.5,
            HoldTime = 0.35,
            ShutTime = 0.18,
            ChaseRate = 3
        },
        Fins = {
            Hz = 0.42,
            Vary = 0.4,
            {
                FlapDeg = 7,
                SweepDeg = 15,
                RestFlapDeg = -4,
                Phase = 0,
                SweepLead = 1.2
            },
            {
                FlapDeg = 6,
                SweepDeg = 13,
                RestFlapDeg = -3,
                Phase = 2,
                SweepLead = 1.2
            }
        },
        Fluke = {
            YawDeg = 9,
            Lag = 1.1,
            PitchDeg = 3,
            PitchLag = 0.5
        },
        Entrance = {
            Points = {
                {
                    0, -260, -170, -170
                },
                {
                    2.4, -205, -112, -110
                },
                {
                    4.6, -176, -86, 20
                },
                {
                    6.6, -162, -72, 82,
                    Glow = 0.35
                },
                {
                    7.4, -160, -70, 88,
                    Glow = 1.9
                },
                {
                    7.9, -148, -62, 150
                },
                {
                    8.3, -128, -52, 200
                },
                {
                    8.7, -100, -40, 215
                },
                {
                    9.1, -66, -26, 190
                },
                {
                    9.45, -35, -12, 130
                },
                {
                    9.8, -6, 2, 40,
                    Glow = 1
                },
                {
                    10.3, 25, 30, -70
                },
                {
                    11.2, 70, 110, -120
                },
                {
                    12.2, 60, 205, -40
                },
                {
                    13, 5, 262, -8
                },
                {
                    13.9, -95, 275, -8
                },
                {
                    14.6, -170, 245, -95
                },
                {
                    15, -210, 195, -165
                },
                {
                    15.35, -228, 145, -150
                },
                {
                    15.7, -236, 112, -50
                },
                {
                    16.05, -240, 85, 60,
                    Glow = 1.9
                },
                {
                    16.35, -239, 55, 122
                },
                {
                    16.65, -236, 25, 150
                },
                {
                    16.95, -233, -8, 138
                },
                {
                    17.2, -229, -36, 100
                },
                {
                    17.45, -224, -66, 20
                },
                {
                    17.85, -217, -98, -72,
                    Glow = 1
                },
                { 18.7, -205, -133, -42 },
                { 19.5, -190.9, -165.9, -8 }
            },
            Cues = {
                {
                    0.2,
                    "Rumble"
                },
                {
                    0.4,
                    "Frost",
                    Time = 3.5
                },
                {
                    2.2,
                    "KrakenRoar"
                },
                {
                    3.6,
                    "Berg",
                    Rise = 3
                },
                {
                    4.4,
                    "Freeze",
                    Time = 1.6
                },
                {
                    5.8,
                    "Rumble"
                },
                {
                    6.4,
                    "Crack",
                    Time = 1.2
                },
                {
                    7.55,
                    "Shatter",
                    Mark = "Shatter"
                },
                {
                    7.6,
                    "Splash",
                    Kind = "Breach",
                    At = "Head",
                    Mark = "Breach"
                },
                {
                    7.8,
                    "Jaw",
                    Hold = 1.1
                },
                {
                    8.5,
                    "Roar",
                    Speed = 0.72,
                    Mark = "Roar"
                },
                {
                    9.6,
                    "KrakenShatter",
                    Shove = 60,
                    TiltDeg = 22
                },
                {
                    9.85,
                    "Splash",
                    Kind = "Crash",
                    At = "Head",
                    Swell = 2,
                    Mark = "Slam"
                },
                {
                    10.4,
                    "Thaw"
                },
                {
                    10.6,
                    "Rumble"
                },
                {
                    13,
                    "Jaw",
                    Open = 0.75,
                    Hold = 0.5
                },
                {
                    15.15,
                    "Rise",
                    For = 16.05
                },
                {
                    16.05,
                    "Splash",
                    Kind = "Breach",
                    At = "Head",
                    Mark = "Breach2"
                },
                {
                    16.25,
                    "Jaw",
                    Hold = 1.2
                },
                {
                    16.6,
                    "Roar",
                    Speed = 0.68,
                    Gain = 0.85,
                    Mark = "Apex"
                },
                {
                    17.95,
                    "Splash",
                    Kind = "Crash",
                    At = "Tail",
                    Swell = 1,
                    Mark = "TailSlam"
                }
            }
        },
        Return = {
            Points = {
                { 0, 40, -330, -210 },
                { 2, -90, -285, -150 },
                { 3.7, -160, -222, -85 },
                { 5, -190.9, -165.9, -8 }
            },
            Cues = {}
        },
        Leave = {
            Fluke = "Crash",
            Points = {
                {
                    0, 0, 0
                },
                {
                    1.8, 95, 0, 24,
                    Show = 1
                },
                {
                    2.9, 180, 4, 40,
                    Glow = 1.8
                },
                {
                    3.7, 250, 8, -8
                },
                {
                    4.5, 295, 10, -105
                },
                {
                    5.3, 318, 10, -210,
                    Glow = 0.5
                },
                {
                    6.1, 332, 10, -320
                },
                {
                    6.9, 340, 10, -420,
                    Glow = 0
                }
            },
            Cues = {
                {
                    0.1,
                    "Rise",
                    For = 1.3
                },
                {
                    2.2,
                    "Jaw",
                    Hold = 1.1
                },
                {
                    2.4,
                    "Roar",
                    Speed = 0.7,
                    Gain = 0.9
                },
                {
                    3.2,
                    "Rumble"
                },
                {
                    3.7,
                    "Splash",
                    Kind = "Dive",
                    At = "Head"
                },
                { 4.1, "LetGo" }
            }
        },
        Laps = {
            Calm = {
                Weight = 0.4,
                Points = Ring(270, 25, {
                    { 0, 225, -8 },
                    { 4.05, 255, -14 },
                    { 8.1, 285, -8 },
                    { 12.1, 315, -3 },
                    { 16.15, 345, -8 },
                    { 20.2, 375, -14 },
                    { 24.2, 405, -8 },
                    { 28.25, 435, -3 },
                    { 32.3, 465, -8 },
                    { 36.3, 495, -14 },
                    { 40.35, 525, -8 },
                    { 44.4, 555, -5 },
                    { 46.4, 585, -8 }
                }),
                Cues = {}
            },
            Breach = {
                Weight = 0.25,
                Points = Ring(270, 25, {
                    {
                        0, 225, -8
                    },
                    {
                        4.05, 255, -8
                    },
                    {
                        8.1, 285, -8
                    },
                    {
                        12.1, 315, -8
                    },
                    {
                        16.15, 345, -8
                    },
                    {
                        20.2, 375, -8
                    },
                    {
                        24.2, 405, -50
                    },
                    {
                        26.3, 422, -175
                    },
                    {
                        27.1, 438, 10,
                        Glow = 1.8
                    },
                    {
                        27.9, 452, 140
                    },
                    {
                        28.7, 468, -10
                    },
                    {
                        29.8, 485, -78,
                        Glow = 1
                    },
                    { 32.6, 510, -36 },
                    { 36.7, 540, -8 },
                    { 40.7, 570, -8 },
                    { 42.7, 585, -8 }
                }),
                Cues = {
                    {
                        26.1,
                        "Rise",
                        For = 27.1
                    },
                    {
                        27.05,
                        "Splash",
                        Kind = "Dive",
                        At = "Head"
                    },
                    {
                        27.5,
                        "Roar",
                        Speed = 0.72,
                        Gated = true
                    },
                    {
                        28.75,
                        "Splash",
                        Kind = "Crash",
                        At = "Head",
                        Swell = 1
                    }
                }
            },
            Deep = {
                Weight = 0.2,
                Points = Ring(270, 25, {
                    { 0, 225, -8 },
                    { 4.05, 255, -8 },
                    { 8.1, 285, -70 },
                    { 11.7, 315, -130 },
                    { 15, 345, -185 },
                    { 18.3, 375, -190 },
                    { 21.6, 405, -160 },
                    { 25.1, 435, -80 },
                    { 29, 465, -8 },
                    { 33, 495, -8 },
                    { 37, 525, -8 },
                    { 41.1, 555, -8 },
                    { 43.1, 585, -8 }
                }),
                Cues = {
                    {
                        26,
                        "Splash",
                        Kind = "Dive",
                        At = "Head"
                    }
                }
            },
            Snarl = {
                Weight = 0.15,
                Points = Ring(270, 25, {
                    {
                        0, 225, -8
                    },
                    {
                        4.05, 255, -8
                    },
                    {
                        8.1, 285, -8
                    },
                    {
                        12.1, 315, -8
                    },
                    {
                        16.15, 345, -8
                    },
                    {
                        20.2, 375, 6
                    },
                    {
                        25.2, 395, 30,
                        Glow = 1.6
                    },
                    {
                        30.2, 412, 10,
                        Glow = 1
                    },
                    { 34.2, 440, -8 },
                    { 38.2, 470, -8 },
                    { 42.2, 500, -8 },
                    { 46.2, 530, -8 },
                    { 50.2, 560, -8 },
                    { 52.6, 585, -8 }
                }),
                Cues = {
                    {
                        24.2,
                        "Jaw",
                        Hold = 1.6
                    },
                    {
                        24.6,
                        "Roar",
                        Speed = 0.66,
                        Gain = 0.7,
                        Gated = true
                    }
                }
            }
        }
    }

    local v19 = helix(-380, 20, 16, 260, 150, 480, 80, 9.4, Vector2.new(0, 40))

    v19[1].Glow = 1.6
    t13.Elder = {
        Support = false,
        GradeHold = 0.45,
        BankGain = 0.85,
        BankMaxDeg = 22,
        Exposed = 22,
        FirstLap = "Glide",
        Grade = {
            { 0, 0 },
            { 2.5, 1 },
            { 9.4, 1 },
            { 14, 0.7 },
            { 18.4, 0.45 }
        },
        Wave = {
            Amp = 5,
            Hz = 0.3,
            Waves = 0.7,
            HeadGain = 0.04,
            TailGain = 1,
            Power = 1.7,
            Heave = 9
        },
        Fins = {
            Hz = 0.26,
            Vary = 0.5,
            {
                FlapDeg = 13,
                SweepDeg = 5,
                RestFlapDeg = 2,
                Phase = 0,
                SweepLead = 1.4
            },
            {
                FlapDeg = 11,
                SweepDeg = 3,
                RestFlapDeg = -3,
                Phase = -0.9,
                SweepLead = 1.4
            }
        },
        Fluke = {
            YawDeg = 5,
            Lag = 1.3,
            PitchDeg = 5,
            PitchLag = 0.6
        },
        Entrance = {
            Points = Join(v19, {
                {
                    10.4, 60, 210, 8,
                    Glow = 1.2
                },
                {
                    11.3, -60, 262, 6
                },
                {
                    12, -170, 240, 6
                },
                {
                    12.6, -230, 170, -60
                },
                {
                    13.1, -245, 110, -130
                },
                {
                    13.6, -238, 60, -40
                },
                {
                    14, -226, 25, 70,
                    Glow = 1.8
                },
                {
                    14.4, -210, -5, 140
                },
                {
                    14.8, -190, -30, 150
                },
                {
                    15.2, -168, -50, 95
                },
                {
                    15.6, -145, -60, 10,
                    Glow = 1.2
                },
                {
                    16.4, -100, -40, -30
                },
                {
                    17.4, -40, 30, -12,
                    Glow = 1
                },
                { 18.4, 0, 160, -8 }
            }),
            Cues = {
                {
                    0,
                    "Aurora",
                    Time = 2.6
                },
                {
                    0.4,
                    "Rumble"
                },
                {
                    1.6,
                    "Song"
                },
                {
                    7.8,
                    "Song"
                },
                {
                    9.6,
                    "Trail",
                    Time = 2.6
                },
                {
                    12.4,
                    "Splash",
                    Kind = "Dive",
                    At = "Head"
                },
                {
                    13.2,
                    "Rise",
                    For = 14
                },
                {
                    14,
                    "Splash",
                    Kind = "Veil",
                    At = "Head",
                    Mark = "Breach"
                },
                {
                    14.5,
                    "Crest",
                    Mark = "Crest"
                },
                {
                    15.6,
                    "Shimmer",
                    Mark = "Land"
                },
                {
                    15.62,
                    "Splash",
                    Kind = "Crash",
                    At = "Head",
                    Swell = 2
                },
                { 17, "AuroraFaint" }
            }
        },
        Return = {
            Points = {
                {
                    0, 0, -40, -200,
                    Glow = 0,
                    Show = 0
                },
                {
                    1.6, -60, 50, -120,
                    Glow = 1.4
                },
                {
                    2.8, -30, 120, -60,
                    Show = 1
                },
                {
                    3.8, 0, 160, -8,
                    Glow = 1
                }
            },
            Cues = {}
        },
        Leave = {
            Fluke = "Veil",
            Points = {
                {
                    0, 0, 0
                },
                {
                    1.4, 110, 0, 30,
                    Glow = 1.6,
                    Show = 1
                },
                {
                    2.8, 220, 30, 140
                },
                {
                    4.2, 300, 80, 280,
                    Show = 0.7
                },
                {
                    5.6, 350, 140, 420,
                    Show = 0.2,
                    Glow = 1
                },
                {
                    7, 380, 200, 560,
                    Show = 0,
                    Glow = 0
                }
            },
            Cues = {
                {
                    0.2,
                    "AuroraUp"
                },
                {
                    0.5,
                    "Splash",
                    Kind = "Veil",
                    At = "Head"
                },
                { 1, "Song" },
                { 4.4, "AuroraOut" },
                { 5.8, "LetGo" }
            }
        },
        Laps = {
            Glide = {
                Weight = 0.45,
                Points = eightOf({
                    { 0, 0, -8 },
                    { 2, 30, -14 },
                    { 4, 60, -8 },
                    { 6, 90, -4 },
                    { 8, 120, -8 },
                    { 10, 150, -14 },
                    { 12, 180, -8 },
                    { 14, 210, -4 },
                    { 16, 240, -8 },
                    { 18, 270, -14 },
                    { 20, 300, -8 },
                    { 22, 330, -4 },
                    { 24, 360, -8 }
                }),
                Cues = {}
            },
            Soar = {
                Weight = 0.3,
                Points = eightOf({
                    {
                        0, 0, -8
                    },
                    {
                        2, 30, -8
                    },
                    {
                        4, 60, -8
                    },
                    {
                        6, 90, -8
                    },
                    {
                        8, 120, -8
                    },
                    {
                        9.6, 150, 40,
                        Glow = 1.4
                    },
                    {
                        11.2, 180, 150
                    },
                    {
                        12.8, 210, 210,
                        Glow = 1.6
                    },
                    {
                        14.4, 240, 150
                    },
                    {
                        16, 270, 40,
                        Glow = 1.2
                    },
                    {
                        17.8, 300, -8,
                        Glow = 1
                    },
                    { 19.8, 330, -8 },
                    { 21.8, 360, -8 }
                }),
                Cues = {
                    {
                        9.2,
                        "Splash",
                        Kind = "Veil",
                        At = "Head"
                    },
                    {
                        12.4,
                        "Sound",
                        Suffix = "Crest",
                        Speed = 0.9,
                        Gain = 0.4,
                        Gated = true
                    },
                    {
                        16.6,
                        "Splash",
                        Kind = "Veil",
                        At = "Head"
                    }
                }
            },
            Sound = {
                Weight = 0.25,
                Points = eightOf({
                    {
                        0, 0, -8
                    },
                    {
                        2, 30, -8
                    },
                    {
                        4, 60, -60
                    },
                    {
                        5.6, 90, -120,
                        Glow = 1.6,
                        Show = 0
                    },
                    {
                        7.2, 120, -140
                    },
                    {
                        8.8, 150, -140
                    },
                    {
                        10.4, 180, -140
                    },
                    {
                        12, 210, -120
                    },
                    {
                        13.8, 240, -60,
                        Glow = 1.8,
                        Show = 1
                    },
                    {
                        15.8, 270, -8,
                        Glow = 1
                    },
                    { 17.8, 300, -8 },
                    { 19.8, 330, -8 },
                    { 21.8, 360, -8 }
                }),
                Cues = {
                    {
                        13.4,
                        "Rise",
                        For = 14.6
                    },
                    {
                        14.6,
                        "Splash",
                        Kind = "Veil",
                        At = "Head"
                    }
                }
            }
        }
    }

    return t13
end

local t178 = {}

function t178.Frost(p21, p22, _, p24) -- line: 424
    -- upvalues: Players (copy), Sequence (copy), Emitter (copy), v1 (copy), v2 (copy), v3 (copy), t3 (copy), t5 (copy), t6 (copy), v5 (ref)
    local Season2 = p22.Season2

    if not Season2 then
        Season2 = {
            NextFloe = 0,
            Floes = {},
            NextPuff = t6.Min
        }
        p22.Season2 = Season2
    end

    local v20 = p22.Rig.Root.Position * Vector3.new(1, 0, 1) + v5.ToWorldOffset(t5.X, t5.Z)
    local v21 = CFrame.new(v20.X, p22.WaterY + 0.35, v20.Z) * CFrame.Angles(0, 0, 1.5707963267948966)
    local Ice = Enum.Material.Ice
    local Transparency = t5.Transparency
    local Folder = p22.FX.Folder
    local Part = Instance.new("Part")

    Part.Name = "Frost"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Size = Vector3.new(0.6, 1, 1)
    Part.CFrame = v21
    Part.Color = v3
    Part.Material = Ice
    Part.Transparency = Transparency
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.Parent = Folder
    Part.Shape = Enum.PartType.Cylinder
    Part.Size = Vector3.new(0.6, 1, 1)
    Season2.Frost = {
        Clock = 0,
        Fade = nil,
        Part = Part,
        Time = p24.Time
    }

    local v22 = Random.new(7)
    local t179 = {}

    for _ = 1, t5.Plates do
        local v23 = v22:NextNumber(0, 6.283185307179586)
        local v25 = t5.Radius * math.sqrt((v22:NextNumber(0.02, 0.95)))
        local v26 = v22:NextNumber(t5.PlateSize[1], t5.PlateSize[2])
        local v28 = Vector3.new(v26, t5.PlateThick, v26 * v22:NextNumber(0.5, 1.1))
        local v34 = CFrame.new(v20.X + math.cos(v23) * v25, p22.WaterY + t5.PlateThick * 0.35, v20.Z + math.sin(v23) * v25) * CFrame.Angles(math.rad((v22:NextNumber(-4, 4))), v22:NextNumber(0, 6.283185307179586), (math.rad((v22:NextNumber(-4, 4)))))
        local v35 = v22:NextNumber() < t5.PlateSnow
        local v37 = if v35 then v1 else v3:Lerp(v2, v22:NextNumber(0, 0.6))
        local v36 = if v35 then Enum.Material.Snow else Enum.Material.Ice
        local v38 = v34 - Vector3.new(0, 1, 0) * t5.PlateThick * 2
        local Folder = p22.FX.Folder
        local Part = Instance.new("Part")

        Part.Name = "FrostPlate"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Size = v28
        Part.CFrame = v38
        Part.Color = v37
        Part.Material = v36
        Part.Transparency = 1
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        Part.Parent = Folder
        table.insert(t179, {
            Part = Part,
            Rest = v34,
            Distance = v25,
            Transparency = if v35 then 0 else v22:NextNumber(0.1, 0.3)
        })
    end

    Season2.Frost.Plates = t179

    local v40 = v5.GhostPart("FrostRing", Vector3.new(4, 1, 4), Vector3.new(v20.X, p22.WaterY + 0.6, v20.Z), p22.FX.Folder)
    local v41 = Emitter(v40, {
        Texture = "rbxassetid://10176632695",
        LockedToPart = true,
        Color = ColorSequence.new(v1:Lerp(v2, 0.4)),
        EmissionDirection = Enum.NormalId.Top,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Lifetime = NumberRange.new(p24.Time * 0.8, p24.Time),
        Speed = NumberRange.new(0.25),
        Size = Sequence({
            { 0, 20 },
            {
                1,
                t5.Radius * 2.4
            }
        }),
        Transparency = Sequence({
            { 0, 0.3 },
            { 0.6, 0.55 },
            { 1, 1 }
        })
    })

    v41:Emit(1)
    task.delay(0.5, function() -- line: 460
        -- upvalues: v41 (copy)
        if v41.Parent then
            v41:Emit(1)
        end
    end)

    local v42 = Emitter(v40, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.2,
        LockedToPart = false,
        Color = ColorSequence.new(v3),
        Shape = Enum.ParticleEmitterShape.Disc,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(3, 4.5),
        Speed = NumberRange.new(2, 6),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-8, 8),
        Size = Sequence({
            { 0, 30 },
            { 1, 70 }
        }),
        Transparency = Sequence({
            { 0, 1 },
            { 0.3, 0.7 },
            { 1, 1 }
        })
    })

    v40.Size = Vector3.new(t5.Radius * 1.6, 1, t5.Radius * 1.6)

    local LocalPlayer = Players.LocalPlayer

    v42.Rate = (LocalPlayer and t3[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 6
    task.delay(p24.Time + 1.5, function() -- line: 482
        -- upvalues: v42 (copy)
        v42.Rate = 0
    end)
    p21:PlayEventSound(p22, "Crack", 0.55, 0.6)
end

local function buildBerg(p25) -- line: 488
    -- upvalues: Sequence (copy), Emitter (copy), v1 (copy), v2 (copy), v4 (copy), t4 (copy), v5 (ref)
    local v45 = Random.new(11)
    local Model = Instance.new("Model")

    Model.Name = "Berg"

    local v46 = p25.Rig.Root.Position * Vector3.new(1, 0, 1) + v5.ToWorldOffset(t4.X, t4.Z) + Vector3.new(0, 1, 0) * p25.WaterY
    local t181 = {}
    local t182 = {}
    local t183 = {}

    local function place(p26, p27, p28, p29, p30, p31) -- line: 496
        -- upvalues: Model (copy), v46 (copy), t181 (copy)
        local v47 = CFrame.new(v46) * p27
        local Part = Instance.new("Part")

        Part.Name = "Ice"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Size = p26
        Part.CFrame = v47
        Part.Color = p28
        Part.Material = p29
        Part.Transparency = p30
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        Part.Parent = Model

        if p31 then
            Part.Shape = p31
        end

        local t184 = {
            Part = Part,
            Rest = p27,
            Size = p26,
            Transparency = p30
        }

        table.insert(t181, t184)

        return t184
    end

    local function add(p32, p33, p34, p35, p36, p37) -- line: 505
        -- upvalues: t182 (copy), place (copy), v1 (copy), v2 (copy)
        local v48 = place(p32, CFrame.new(p33) * p34, v2:Lerp(v1, p35), Enum.Material.Ice, p36, p37)

        table.insert(t182, v48)

        return v48
    end

    local v52 = Vector3.new(t4.Width * 0.62, t4.Height + t4.Sunk * 0.4, t4.Depth * 0.6)
    local v54 = Vector3.new(0, (t4.Height - t4.Sunk * 0.4) / 2 - 10, 0)
    local v55 = CFrame.Angles(0, 0.20943951023931956, 0)
    local Core = t4.Core

    table.insert(t182, (place(v52, CFrame.new(v54) * v55, v2:Lerp(v1, 0.15), Enum.Material.Ice, Core, nil)))

    local Low = t4.Low

    for i = 1, t4.Pieces - 1 do
        local v57 = i <= t4.Pieces - 1 - Low
        local v58 = if v57 then 3.141592653589793 + i / (t4.Pieces - 1 - Low) * 3.141592653589793 + v45:NextNumber(-0.2, 0.2) else (i - (t4.Pieces - 1 - Low)) / (Low + 1) * 3.141592653589793 + v45:NextNumber(-0.3, 0.3)
        local v59 = v45:NextNumber(0.28, 0.42)
        local v60 = t4.Height * (if v57 then v45:NextNumber(0.55, 1) else v45:NextNumber(0.18, 0.32))
        local v63 = Vector3.new(v45:NextNumber(30, 52), v60 + 40, v45:NextNumber(28, 48))
        local v67 = Vector3.new(math.cos(v58) * t4.Width * v59, v60 / 2 - 20, math.sin(v58) * t4.Depth * v59)
        local v72 = CFrame.Angles(math.rad((v45:NextNumber(-12, 12))), v58 + v45:NextNumber(-0.4, 0.4), (math.rad((v45:NextNumber(-14, 14)))))
        local v73 = v57 and v45:NextNumber() < t4.Wedges
        local v74 = if not v73 then nil elseif v45:NextNumber() < 0.5 then Enum.PartType.Wedge else Enum.PartType.CornerWedge
        local v75 = v45:NextNumber(0, 0.45)
        local v76 = if v57 then t4.Back else t4.Chunk
        local v77 = place(v63, CFrame.new(v67) * v72, v2:Lerp(v1, v75), Enum.Material.Ice, v76, v74)

        table.insert(t182, v77)

        if v57 and not v73 then
            table.insert(t183, v77)
        end
    end

    for _, v78 in ipairs(t183) do
        if v45:NextNumber() < t4.Caps then
            place(Vector3.new(v78.Size.X * v45:NextNumber(1.02, 1.12), t4.CapThick, v78.Size.Z * v45:NextNumber(1.02, 1.12)), v78.Rest * CFrame.new(0, v78.Size.Y / 2 + t4.CapThick / 2 - 1, 0), v1, Enum.Material.Snow, 0)
        end
    end

    for i = 1, t4.Spires do
        local v81 = #t183
        local v82 = t183[(i - 1) % math.max(v81, 1) + 1]

        if not v82 then
            break
        end

        local v83 = v45:NextNumber(t4.SpireHeight[1], t4.SpireHeight[2])
        local v84 = v45:NextNumber(8, 15)
        local v88 = Vector3.new(v82.Size.X * v45:NextNumber(-0.3, 0.3), v82.Size.Y / 2 + v83 / 2 - 4, v82.Size.Z * v45:NextNumber(-0.3, 0.3))
        local v93 = CFrame.Angles(math.rad((v45:NextNumber(-t4.SpireLean, t4.SpireLean))), v45:NextNumber(0, 6.283185307179586), (math.rad((v45:NextNumber(-t4.SpireLean, t4.SpireLean)))))

        place(Vector3.new(v84, v83, v84 * v45:NextNumber(0.7, 1.1)), v82.Rest * CFrame.new(v88) * v93, v2:Lerp(v1, v45:NextNumber(0.3, 0.7)), Enum.Material.Ice, t4.Back, Enum.PartType.CornerWedge)
    end

    local t185 = {}

    for i = 1, t4.Cracks do
        local v95 = t182[i % #t182 + 1]
        local v96 = v45:NextNumber(-0.4, 0.4)
        local v97 = v45:NextNumber(14, 34)
        local v100 = CFrame.new(v95.Size.X * 0.5 + 0.4, v95.Size.Y * v45:NextNumber(-0.1, 0.4), v95.Size.Z * v96) * CFrame.Angles(math.rad((v45:NextNumber(-60, 60))), 0, 0)
        local v101 = Vector3.new(0.5, v97, 1.1)
        local v102 = v95.Part.CFrame * v100
        local Neon = Enum.Material.Neon
        local Part = Instance.new("Part")

        Part.Name = "Crack"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Size = v101
        Part.CFrame = v102
        Part.Color = v4
        Part.Material = Neon
        Part.Transparency = 1
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        Part.Parent = Model
        table.insert(t185, {
            Part = Part,
            Host = v95,
            Local = v100,
            At = (i - 1) / t4.Cracks
        })
    end

    local v103 = CFrame.new(v46)
    local SmoothPlastic = Enum.Material.SmoothPlastic
    local Part = Instance.new("Part")

    Part.Name = "Splash"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Size = Vector3.new(30, 1, 30)
    Part.CFrame = v103
    Part.Color = v1
    Part.Material = SmoothPlastic
    Part.Transparency = 1
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.Parent = Model

    local v104 = Emitter(Part, {
        Texture = "rbxassetid://10439119562",
        LockedToPart = false,
        Acceleration = Vector3.new(0, -110, 0),
        Color = ColorSequence.new(v1),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(40, 80),
        SpreadAngle = Vector2.new(35, 35),
        Size = Sequence({
            { 0, 7 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.2 },
            { 1, 1 }
        })
    })
    local v105 = Emitter(Part, {
        Texture = "rbxassetid://10176632695",
        LockedToPart = true,
        Color = ColorSequence.new(v1),
        EmissionDirection = Enum.NormalId.Top,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Lifetime = NumberRange.new(1.2),
        Speed = NumberRange.new(0.25),
        Size = Sequence({
            { 0, 20 },
            { 1, 150 }
        }),
        Transparency = Sequence({
            { 0, 0.4 },
            { 1, 1 }
        })
    })

    Model.Parent = p25.FX.Folder

    return {
        Clock = 0,
        Model = Model,
        Pieces = t181,
        Cracks = t185,
        Base = v46,
        Lift = -t4.Sunk,
        Splash = Part,
        Drops = v104,
        Ring = v105
    }
end

local function placeBerg(p38) -- line: 584
    local t187 = {}
    local t188 = {}
    local v106 = CFrame.new(p38.Base + Vector3.new(0, 1, 0) * p38.Lift)

    for _, v107 in ipairs(p38.Pieces) do
        if not v107.Flying then
            table.insert(t187, v107.Part)
            table.insert(t188, v106 * v107.Rest)
        end
    end

    for _, v109 in ipairs(p38.Cracks) do
        if not v109.Host.Flying then
            table.insert(t187, v109.Part)
            table.insert(t188, v106 * v109.Host.Rest * v109.Local)
        end
    end

    workspace:BulkMoveTo(t187, t188, Enum.BulkMoveMode.FireCFrameChanged)
end

function t178.Berg(p39, p40, _, p42) -- line: 602
    -- upvalues: t6 (copy), v5 (ref), buildBerg (copy), placeBerg (copy)
    local Season2 = p40.Season2

    if not Season2 then
        Season2 = {
            NextFloe = 0,
            Floes = {},
            NextPuff = t6.Min
        }
        p40.Season2 = Season2
    end

    if Season2.Berg then
        Season2.Berg.Model:Destroy()
    end

    Season2.Berg = buildBerg(p40)
    Season2.Berg.Rise = p42.Rise
    placeBerg(Season2.Berg)
    v5.SplashAt(p39, p40, "Dome", Season2.Berg.Base)
    p39:PlayEventSound(p40, "Crack", 0.42, 0.8)
    p39:PlayRumble(p40, 0.6, 1)
end

function t178.Crack(p43, p44, _, p46) -- line: 615
    -- upvalues: t6 (copy)
    local Season2 = p44.Season2

    if not Season2 then
        Season2 = {
            NextFloe = 0,
            Floes = {},
            NextPuff = t6.Min
        }
        p44.Season2 = Season2
    end

    local Berg = Season2.Berg

    if not Berg then
        return
    end

    Berg.CrackClock = 0
    Berg.CrackTime = p46.Time
    p43:PlayEventSound(p44, "Crack", 0.7, 0.9)
    task.delay(p46.Time * 0.55, function() -- line: 624
        -- upvalues: p43 (copy), p44 (copy)
        if p44.FX.Folder.Parent then
            p43:PlayEventSound(p44, "Crack", 0.9, 0.7)
        end
    end)
end

function t178.Shatter(p47, p48, _, _) -- line: 631
    -- upvalues: Players (copy), Debris (copy), Sequence (copy), Emitter (copy), v1 (copy), v2 (copy), v3 (copy), t3 (copy), t4 (copy), t6 (copy), v5 (ref)
    local Season2 = p48.Season2

    if not Season2 then
        Season2 = {
            NextFloe = 0,
            Floes = {},
            NextPuff = t6.Min
        }
        p48.Season2 = Season2
    end

    local Berg = Season2.Berg

    if not Berg then
        return
    end

    local v111 = Random.new()
    local v112 = Berg.Base + Vector3.new(0, 1, 0) * (Berg.Lift + t4.Height * 0.4)

    for _, v113 in ipairs(Berg.Pieces) do
        local v114 = (v113.Part.Position - v112) * Vector3.new(1, 0, 1)
        local v115 = if v114.Magnitude > 0.001 then v114.Unit else Vector3.new(1, 0, 0)

        v113.Flying = true
        v113.Velocity = v115 * v111:NextNumber(45, 95) + Vector3.new(0, 1, 0) * v111:NextNumber(55, 115)
        v113.Spin = Vector3.new(v111:NextNumber(-1.6, 1.6), v111:NextNumber(-1, 1), v111:NextNumber(-1.6, 1.6))
        v113.Drift = v115 * v111:NextNumber(3, 7)
        v113.Age = 0
    end

    for _, v118 in ipairs(Berg.Cracks) do
        v118.Part:Destroy()
    end

    Berg.Cracks = {}
    Berg.Shattered = true

    local v122 = v5.GhostPart("Shards", Vector3.new(t4.Width * 0.6, t4.Height * 0.6, t4.Depth * 0.6), v112, p48.FX.Folder)
    local v123 = Emitter(v122, {
        Texture = "rbxassetid://10439119562",
        LockedToPart = false,
        Acceleration = Vector3.new(0, -120, 0),
        Drag = 0.6,
        Color = ColorSequence.new(v1, v2),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Lifetime = NumberRange.new(0.8, 1.4),
        Speed = NumberRange.new(90, 170),
        SpreadAngle = Vector2.new(180, 180),
        Size = Sequence({
            { 0, 10 },
            { 1, 2 }
        }),
        Transparency = Sequence({
            { 0, 0.05 },
            { 0.8, 0.4 },
            { 1, 1 }
        })
    })
    local LocalPlayer = Players.LocalPlayer

    v123:Emit((math.max(1, (math.floor((LocalPlayer and t3[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 70 + 0.5)))))

    local v126 = Emitter(v122, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.3,
        LockedToPart = false,
        Drag = 1.4,
        Color = ColorSequence.new(v3),
        Lifetime = NumberRange.new(2.2, 3.4),
        Speed = NumberRange.new(20, 50),
        SpreadAngle = Vector2.new(180, 180),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-20, 20),
        Size = Sequence({
            { 0, 30 },
            { 1, 90 }
        }),
        Transparency = Sequence({
            { 0, 0.35 },
            { 0.5, 0.6 },
            { 1, 1 }
        })
    })
    local LocalPlayer2 = Players.LocalPlayer

    v126:Emit((math.max(1, (math.floor((LocalPlayer2 and t3[LocalPlayer2:GetAttribute("EventPerformanceTier")] or 1) * 16 + 0.5)))))

    local v129 = Emitter(v122, {
        Texture = "rbxassetid://42427179",
        LockedToPart = false,
        Acceleration = Vector3.new(0, -14, 0),
        Drag = 1.2,
        Color = ColorSequence.new(v1),
        Lifetime = NumberRange.new(2.5, 4),
        Speed = NumberRange.new(30, 80),
        SpreadAngle = Vector2.new(180, 180),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-90, 90),
        Size = Sequence({
            { 0, 3 },
            { 1, 1.5 }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 0.8, 0.3 },
            { 1, 1 }
        })
    })
    local LocalPlayer3 = Players.LocalPlayer

    v129:Emit((math.max(1, (math.floor((LocalPlayer3 and t3[LocalPlayer3:GetAttribute("EventPerformanceTier")] or 1) * 60 + 0.5)))))
    Debris:AddItem(v122, 5)

    if Season2.Frost then
        Season2.Frost.Fade = 0
    end

    p47:PlayEventSound(p48, "Shatter", 1, 1)
    p47:PlayEventSound(p48, "Breach", 0.8, 1)
end

function t178.Freeze(p51, p52, _, p54) -- line: 708
    -- upvalues: Players (copy), Sequence (copy), Emitter (copy), v1 (copy), v2 (copy), t3 (copy), t6 (copy), v5 (ref)
    local v132 = v5.Kraken(p51)

    if not v132 then
        return
    end

    local Season2 = p52.Season2

    if not Season2 then
        Season2 = {
            NextFloe = 0,
            Floes = {},
            NextPuff = t6.Min
        }
        p52.Season2 = Season2
    end

    local Highlight = Instance.new("Highlight")

    Highlight.Name = "Frozen"
    Highlight.FillColor = v2
    Highlight.OutlineColor = v1
    Highlight.FillTransparency = 1
    Highlight.OutlineTransparency = 1
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.Adornee = v132.Model
    Highlight.Parent = p52.FX.Folder
    v132.Frozen = true
    Season2.Freeze = {
        Clock = 0,
        View = v132,
        Highlight = Highlight,
        Time = p54.Time
    }

    local v133 = v132.Rig.Root.Position + Vector3.new(0, 1, 0) * (v132.Rig.TopY - v132.Rig.Root.Y) * (v132.Scale or 1)
    local v136 = Emitter(v5.GhostPart("Rime", Vector3.new(160, 40, 160), Vector3.new(v133.X, p52.WaterY + 40, v133.Z), p52.FX.Folder), {
        Texture = "rbxassetid://42427179",
        LockedToPart = false,
        Acceleration = Vector3.new(0, -4, 0),
        Color = ColorSequence.new(v1),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Lifetime = NumberRange.new(1.4, 2.2),
        Speed = NumberRange.new(2, 6),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-60, 60),
        Size = Sequence({
            { 0, 0 },
            { 0.3, 2.6 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.2 },
            { 1, 1 }
        })
    })
    local LocalPlayer = Players.LocalPlayer

    v136.Rate = (LocalPlayer and t3[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 40
    task.delay(p54.Time + 0.4, function() -- line: 742
        -- upvalues: v136 (copy)
        v136.Rate = 0
    end)
    p51:PlayEventSound(p52, "Crack", 1.1, 0.5)
end

local function thawKraken(p55) -- line: 748
    -- upvalues: v1 (copy)
    local Freeze = p55.Freeze

    if not Freeze then
        return
    end

    p55.Freeze = nil

    local View = Freeze.View

    View.Frozen = nil
    View.TimeScale = nil

    local Highlight = Freeze.Highlight

    Highlight.FillColor = v1
    Highlight.FillTransparency = 0.1
    p55.Melt = {
        Clock = 0,
        Highlight = Highlight
    }
end

function t178.KrakenShatter(p56, p57, p58, p59) -- line: 763
    -- upvalues: Players (copy), Debris (copy), Sequence (copy), Emitter (copy), v1 (copy), v2 (copy), t3 (copy), t6 (copy), v5 (ref)
    local Season2 = p57.Season2

    if not Season2 then
        Season2 = {
            NextFloe = 0,
            Floes = {},
            NextPuff = t6.Min
        }
        p57.Season2 = Season2
    end

    local v137 = v5.Kraken(p56)
    local Freeze = Season2.Freeze

    if Freeze then
        Season2.Freeze = nil

        local View = Freeze.View

        View.Frozen = nil
        View.TimeScale = nil

        local Highlight = Freeze.Highlight

        Highlight.FillColor = v1
        Highlight.FillTransparency = 0.1
        Season2.Melt = {
            Clock = 0,
            Highlight = Highlight
        }
    end

    if not v137 then
        return
    end

    local v138 = v137.Rig.Root.Position + Vector3.new(0, 1, 0) * (v137.Rig.TopY - v137.Rig.Root.Y) * (v137.Scale or 1)
    local v139 = v5.GhostPart("KrakenShards", Vector3.new(120, 60, 120), v138, p57.FX.Folder)
    local v140 = Emitter(v139, {
        Texture = "rbxassetid://10439119562",
        LockedToPart = false,
        Acceleration = Vector3.new(0, -110, 0),
        Drag = 0.5,
        Color = ColorSequence.new(v1, v2),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Lifetime = NumberRange.new(0.7, 1.2),
        Speed = NumberRange.new(70, 140),
        SpreadAngle = Vector2.new(180, 180),
        Size = Sequence({
            { 0, 8 },
            { 1, 1.5 }
        }),
        Transparency = Sequence({
            { 0, 0.05 },
            { 1, 1 }
        })
    })
    local LocalPlayer = Players.LocalPlayer

    v140:Emit((math.max(1, (math.floor((LocalPlayer and t3[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 60 + 0.5)))))
    Debris:AddItem(v139, 3)
    v5.KrakenHit(p56, p57, p58, p59)
    p56:PlayEventSound(p57, "Shatter", 0.8, 0.9)

    if v137.Show then
        task.delay(0.5, function() -- line: 792
            -- upvalues: p56 (copy), v137 (copy)
            if p56.Views[v137.Name] == v137 and v137.State ~= "Sinking" then
                v137.Show = nil
                p56:Sink(v137, true)
            end
        end)
    end
end

function t178.Thaw(_, p61) -- line: 801
    -- upvalues: t6 (copy)
    local Season2 = p61.Season2

    if not Season2 then
        Season2 = {
            NextFloe = 0,
            Floes = {},
            NextPuff = t6.Min
        }
        p61.Season2 = Season2
    end

    if Season2.Frost and not Season2.Frost.Fade then
        Season2.Frost.Fade = 0
    end
end

local function skyHost(p62, p63, p64, p65) -- line: 808
    -- upvalues: v5 (ref)
    local v143 = p62.Rig.Root.Position * Vector3.new(1, 0, 1) + v5.ToWorldOffset(0, 80)

    return v5.GhostPart(p63, p64, Vector3.new(v143.X, p62.WaterY + p65, v143.Z), p62.FX.Folder)
end

function t178.Aurora(p66, p67, _, p69) -- line: 813
    -- upvalues: Lighting (copy), CrownFX (copy), Sequence (copy), Emitter (copy), t2 (copy), t6 (copy), t7 (copy), t8 (copy), v5 (ref)
    local Season2 = p67.Season2

    if not Season2 then
        Season2 = {
            NextFloe = 0,
            Floes = {},
            NextPuff = t6.Min
        }
        p67.Season2 = Season2
    end

    if Season2.Aurora then
        return
    end

    local v145 = Random.new(23)
    local Height = t8.Height
    local v146 = p67.Rig.Root.Position * Vector3.new(1, 0, 1) + v5.ToWorldOffset(0, t7.Shore * 0.5)
    local v148 = v5.GhostPart("Aurora", Vector3.new(4, 4, 4), Vector3.new(v146.X, p67.WaterY + Height, v146.Z), p67.FX.Folder)
    local t189 = {}
    local Right, Shore = v5.Right, v5.Shore

    for i = 1, t8.Ribbons do
        local v149 = (i - (t8.Ribbons + 1) / 2) / t8.Ribbons
        local Attachment = Instance.new("Attachment")
        local Attachment2 = Instance.new("Attachment")
        local v150 = v145:NextNumber(-0.25, 0.25)

        Attachment.Parent = v148
        Attachment2.Parent = v148
        Attachment.WorldPosition = v148.Position + Right * (-t8.Span / 2) + Shore * (v149 * 520 + v150 * 200) + Vector3.new(0, 1, 0) * v145:NextNumber(-60, 80)
        Attachment2.WorldPosition = v148.Position + Right * (t8.Span / 2) + Shore * (v149 * 520 - v150 * 200) + Vector3.new(0, 1, 0) * v145:NextNumber(-60, 80)

        local Beam = Instance.new("Beam")

        Beam.Attachment0 = Attachment
        Beam.Attachment1 = Attachment2
        Beam.Texture = "rbxassetid://10171855090"
        Beam.TextureMode = Enum.TextureMode.Stretch
        Beam.TextureSpeed = v145:NextNumber(0.05, 0.12)
        Beam.LightEmission = 1
        Beam.LightInfluence = 0
        Beam.FaceCamera = true
        Beam.Segments = 24
        Beam.Width0 = v145:NextNumber(150, 240)
        Beam.Width1 = v145:NextNumber(150, 240)

        local v151 = t2[i % #t2 + 1]
        local v152 = t2[(i + 1) % #t2 + 1]

        Beam.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, v151),
            ColorSequenceKeypoint.new(0.5, v152),
            ColorSequenceKeypoint.new(1, v151)
        })
        Beam.Transparency = NumberSequence.new(1)
        Beam.Parent = v148

        local clone = Beam:Clone()

        clone.Name = "AuroraDay"
        clone.Texture = t8.DayTexture
        clone.LightEmission = 0
        clone.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, t8.DayColors[i % #t8.DayColors + 1]),
            ColorSequenceKeypoint.new(0.5, t8.DayColors[(i + 1) % #t8.DayColors + 1]),
            ColorSequenceKeypoint.new(1, t8.DayColors[i % #t8.DayColors + 1])
        })
        clone.Width0 = Beam.Width0 * t8.DayWidth
        clone.Width1 = Beam.Width1 * t8.DayWidth
        clone.Parent = v148
        table.insert(t189, {
            Beam = Beam,
            Day = clone,
            Phase = v145:NextNumber(0, 6.283185307179586),
            Curve = v145:NextNumber(90, 200),
            Rate = v145:NextNumber(0.18, 0.32)
        })
    end

    local v153 = t8.Height - 120
    local v154 = p67.Rig.Root.Position * Vector3.new(1, 0, 1) + v5.ToWorldOffset(0, t7.Shore * 0.5)
    local v156 = Emitter(v5.GhostPart("AuroraMotes", Vector3.new(700, 1, 700), Vector3.new(v154.X, p67.WaterY + v153, v154.Z), p67.FX.Folder), {
        Texture = "rbxassetid://122774206578249",
        LockedToPart = false,
        FlipbookLayout = Enum.ParticleFlipbookLayout.None,
        Color = ColorSequence.new(t2[1], t2[3]),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Bottom,
        Lifetime = NumberRange.new(6, 9),
        Speed = NumberRange.new(6, 14),
        SpreadAngle = Vector2.new(20, 20),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            { 0, 0 },
            { 0.2, 5 },
            { 0.8, 3 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.3 },
            { 0.7, 0.5 },
            { 1, 1 }
        })
    })

    CrownFX.Adopt(p67, v156)

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

    ColorCorrectionEffect.Name = "AuroraDusk"
    ColorCorrectionEffect.Parent = Lighting
    Season2.Aurora = {
        Alpha = 0,
        Target = 1,
        Shown = -1,
        Clock = 0,
        Grade = true,
        Day = -1,
        Ribbons = t189,
        Rate = 1 / math.max(p69.Time or 2.6, 0.1),
        Motes = v156,
        Lighting = Lighting,
        Dusk = ColorCorrectionEffect
    }
    p66:PlayEventSound(p67, "Far", 0.8, 0.5)
end

local function aurora(p70, p71, p72) -- line: 890
    -- upvalues: t6 (copy)
    local Season2 = p70.Season2

    if not Season2 then
        Season2 = {
            NextFloe = 0,
            Floes = {},
            NextPuff = t6.Min
        }
        p70.Season2 = Season2
    end

    if Season2.Aurora then
        Season2.Aurora.Target = p71
        Season2.Aurora.Rate = p72
        Season2.Aurora.Grade = p71 >= 1
        Season2.Aurora.Flare = nil
    end
end

function t178.AuroraFaint(_, p74) -- line: 900
    -- upvalues: t6 (copy), t8 (copy)
    local Faint = t8.Faint
    local Season2 = p74.Season2

    if not Season2 then
        Season2 = {
            NextFloe = 0,
            Floes = {},
            NextPuff = t6.Min
        }
        p74.Season2 = Season2
    end

    if Season2.Aurora then
        Season2.Aurora.Target = Faint
        Season2.Aurora.Rate = 0.25
        Season2.Aurora.Grade = Faint >= 1
        Season2.Aurora.Flare = nil
    end
end

function t178.AuroraUp(p75, p76) -- line: 904
    -- upvalues: t6 (copy), t178 (copy)
    local Season2 = p76.Season2

    if not Season2 then
        Season2 = {
            NextFloe = 0,
            Floes = {},
            NextPuff = t6.Min
        }
        p76.Season2 = Season2
    end

    if not Season2.Aurora then
        t178.Aurora(p75, p76, p76.Swim, {
            Time = 2
        })
    end

    local Season2_2 = p76.Season2

    if not Season2_2 then
        Season2_2 = {
            NextFloe = 0,
            Floes = {},
            NextPuff = t6.Min
        }
        p76.Season2 = Season2_2
    end

    if Season2_2.Aurora then
        Season2_2.Aurora.Target = 1
        Season2_2.Aurora.Rate = 0.6
        Season2_2.Aurora.Grade = true
        Season2_2.Aurora.Flare = nil
    end
end

function t178.AuroraOut(_, p78) -- line: 911
    -- upvalues: t6 (copy)
    local Season2 = p78.Season2

    if not Season2 then
        Season2 = {
            NextFloe = 0,
            Floes = {},
            NextPuff = t6.Min
        }
        p78.Season2 = Season2
    end

    if Season2.Aurora then
        Season2.Aurora.Target = 0
        Season2.Aurora.Rate = 0.3
        Season2.Aurora.Grade = false
        Season2.Aurora.Flare = nil
    end
end

function t178.Trail(_, p80, _, p82) -- line: 915
    -- upvalues: Players (copy), CrownFX (copy), Sequence (copy), Emitter (copy), v1 (copy), t2 (copy), t3 (copy)
    local v158 = Emitter(p80.FX.Surface, {
        Texture = "rbxassetid://122774206578249",
        LightEmission = 1,
        LockedToPart = false,
        Acceleration = Vector3.new(0, 1.5, 0),
        FlipbookLayout = Enum.ParticleFlipbookLayout.None,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, v1),
            ColorSequenceKeypoint.new(0.4, t2[1]),
            ColorSequenceKeypoint.new(1, t2[3])
        }),
        EmissionDirection = Enum.NormalId.Top,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Lifetime = NumberRange.new(2.4, 3.6),
        Speed = NumberRange.new(1, 4),
        SpreadAngle = Vector2.new(30, 30),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            { 0, 0 },
            { 0.15, 7 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 0.6, 0.4 },
            { 1, 1 }
        })
    })
    local LocalPlayer = Players.LocalPlayer

    v158.Rate = (LocalPlayer and t3[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 44
    CrownFX.Adopt(p80, v158)
    task.delay(p82.Time, function() -- line: 939
        -- upvalues: v158 (copy)
        v158.Rate = 0
    end)
end

function t178.Shimmer(p83, p84, p85) -- line: 944
    -- upvalues: Players (copy), Debris (copy), Sequence (copy), Emitter (copy), t2 (copy), t3 (copy), v5 (ref)
    local v159 = p85.Head or p84.Rig.Root.Position
    local v161 = v5.GhostPart("Shimmer", Vector3.new(80, 1, 80), Vector3.new(v159.X, p84.WaterY + 0.6, v159.Z), p84.FX.Folder)
    local v162 = Emitter(v161, {
        Texture = "rbxassetid://10176632695",
        LightEmission = 1,
        LockedToPart = true,
        Color = ColorSequence.new(t2[1], t2[3]),
        EmissionDirection = Enum.NormalId.Top,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Lifetime = NumberRange.new(1.8, 2.2),
        Speed = NumberRange.new(0.25),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            { 0, 30 },
            { 1, 440 }
        }),
        Transparency = Sequence({
            { 0, 0.25 },
            { 0.6, 0.6 },
            { 1, 1 }
        })
    })

    for _, v163 in ipairs({ 0, 0.22, 0.5 }) do
        task.delay(v163, function() -- line: 961
            -- upvalues: v162 (copy)
            if v162.Parent then
                v162:Emit(1)
            end
        end)
    end

    local v164 = Emitter(v161, {
        Texture = "rbxassetid://122774206578249",
        LockedToPart = false,
        Acceleration = Vector3.new(0, -2, 0),
        Drag = 0.6,
        FlipbookLayout = Enum.ParticleFlipbookLayout.None,
        Color = ColorSequence.new(t2[2], t2[1]),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(2, 3.2),
        Speed = NumberRange.new(10, 30),
        SpreadAngle = Vector2.new(25, 25),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            { 0, 0 },
            { 0.2, 6 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.15 },
            { 0.7, 0.4 },
            { 1, 1 }
        })
    })
    local LocalPlayer = Players.LocalPlayer

    v164:Emit((math.max(1, (math.floor((LocalPlayer and t3[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 46 + 0.5)))))
    Debris:AddItem(v161, 4)

    if p84.Loud then
        p83:Pulse(p84)
    end
end

local function stepFrost(p86, _, p88) -- line: 991
    -- upvalues: t5 (copy), v5 (ref)
    local Frost = p86.Frost

    if not Frost then
        return
    end

    Frost.Clock += p88

    local v167 = v5.Ease(Frost.Clock / Frost.Time, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local v169 = math.max(t5.Radius * 2 * v167, 1)
    local Part = Frost.Part

    if math.abs(Part.Size.Y - v169) > 0.5 then
        Part.Size = Vector3.new(0.6, v169, v169)
    end

    local v171 = t5.Radius * v167
    local v172 = if Frost.Fade then math.floor(math.clamp((Frost.Fade + p88) / t5.PlateFade, 0, 1) * 30 + 0.5) / 30 else 0

    for _, v175 in ipairs(Frost.Plates or {}) do
        if not v175.Clock and v175.Distance <= v171 then
            v175.Clock = 0
        end

        if v175.Clock and v175.Part.Parent and (v175.Clock < t5.PlateRise or v172 ~= (v175.Sunk or 0)) then
            v175.Sunk = v172
            v175.Clock += p88

            local v177 = math.clamp(v175.Clock / t5.PlateRise, 0, 1)
            local v178 = v5
            local v179 = (v178.Ease(v177, Enum.EasingStyle.Back, Enum.EasingDirection.Out) - 1 - v172) * t5.PlateThick * 2

            v175.Part.CFrame = v175.Rest + Vector3.new(0, 1, 0) * v179
            v175.Part.Transparency = v175.Transparency + (1 - v175.Transparency) * math.max(1 - math.min(v177 * 2, 1), v172)
        end
    end

    local _ipairs, v183

    if Frost.Fade then
        Frost.Fade += p88

        local v185 = math.clamp(Frost.Fade / t5.PlateFade, 0, 1)

        Part.Transparency = t5.Transparency + (1 - t5.Transparency) * v185

        if v185 >= 1 then
            Part:Destroy()
            _ipairs = ipairs
            v183 = Frost.Plates or {}

            for _, v186 in _ipairs(v183) do
                v186.Part:Destroy()
            end

            p86.Frost = nil
        end
    end
end

local function stepBerg(p89, p90, p91) -- line: 1032
    -- upvalues: Players (copy), t3 (copy), t4 (copy), v5 (ref), placeBerg (copy)
    local Berg = p89.Berg

    if Berg then
        Berg.Clock += p91

        if Berg.Shattered then
            local WaterY = p90.WaterY
            local t192 = {}
            local t193 = {}
            local n1 = 0

            for _, v187 in ipairs(Berg.Pieces) do
                local Part = v187.Part

                if Part.Parent then
                    n1 += 1
                    v187.Age += p91

                    local _CFrame = Part.CFrame

                    if v187.Landed then
                        local v189 = math.sin((v187.Age + v187.Size.X) * 1.3) * 0.08
                        local v190 = (_CFrame + v187.Drift * p91) * CFrame.Angles(v189 * p91, 0, v189 * p91)
                        local v193 = v190 + Vector3.new(0, 1, 0) * ((WaterY - v187.Size.Y * 0.25 - v190.Y) * math.min(p91 * 2, 1))
                        local v195 = math.clamp((v187.Age - v187.LandedAt - t4.Floe) / t4.FloeFade, 0, 1)

                        if v195 > 0 then
                            Part.Transparency = v187.Transparency + (1 - v187.Transparency) * v195

                            if v195 >= 1 then
                                Part:Destroy()
                            else
                                table.insert(t192, Part)
                                table.insert(t193, v193)
                            end
                        else
                            table.insert(t192, Part)
                            table.insert(t193, v193)
                        end
                    else
                        v187.Velocity -= Vector3.new(0, 1, 0) * t4.Gravity * p91

                        local v196 = (_CFrame + v187.Velocity * p91) * CFrame.Angles(v187.Spin.X * p91, v187.Spin.Y * p91, v187.Spin.Z * p91)

                        if v196.Y <= WaterY - v187.Size.Y * 0.2 and v187.Velocity.Y < 0 then
                            v187.Landed = true
                            v187.LandedAt = v187.Age
                            Berg.Splash.Position = Vector3.new(v196.X, WaterY + 0.5, v196.Z)

                            local Drops = Berg.Drops
                            local LocalPlayer = Players.LocalPlayer

                            Drops:Emit((math.max(1, (math.floor((LocalPlayer and t3[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 14 + 0.5)))))
                            Berg.Ring:Emit(1)
                        end

                        table.insert(t192, Part)
                        table.insert(t193, v196)
                    end
                end
            end

            if #t192 > 0 then
                workspace:BulkMoveTo(t192, t193, Enum.BulkMoveMode.FireCFrameChanged)
            end

            if n1 == 0 then
                Berg.Model:Destroy()
                p89.Berg = nil
            end
        else
            local v201 = v5.Ease(Berg.Clock / math.max(Berg.Rise or 1, 0.1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

            Berg.Lift = -t4.Sunk * (1 - v201)

            if Berg.CrackClock then
                Berg.CrackClock += p91

                local v202 = Berg.CrackClock / Berg.CrackTime

                for _, v203 in ipairs(Berg.Cracks) do
                    if not v203.Lit and v203.At <= v202 then
                        v203.Lit = true
                        v203.Part.Transparency = 0
                    end
                end
            end

            placeBerg(Berg)
        end
    end
end

local function stepFreeze(p92, p93) -- line: 1102
    -- upvalues: v5 (ref)
    local Freeze = p92.Freeze

    if Freeze then
        Freeze.Clock += p93

        local v204 = v5.Ease(Freeze.Clock / Freeze.Time, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

        Freeze.Highlight.FillTransparency = 1 - 0.55 * v204
        Freeze.Highlight.OutlineTransparency = 1 - 0.44999999999999996 * v204

        local View = Freeze.View

        if View.Model.Parent then
            View.TimeScale = 1 - 0.97 * v204
        end
    end

    local Melt = p92.Melt

    if not Melt then
        return
    end

    Melt.Clock += p93

    local v206 = math.clamp(Melt.Clock / 1.4, 0, 1)

    Melt.Highlight.FillTransparency = v206 * 0.9 + 0.1
    Melt.Highlight.OutlineTransparency = v206 * 0.6 + 0.4

    if v206 >= 1 then
        Melt.Highlight:Destroy()
        p92.Melt = nil
    end
end

local function stepAurora(p94, p95) -- line: 1127
    -- upvalues: Players (copy), v1 (copy), t3 (copy), t8 (copy)
    local Aurora = p94.Aurora

    if not Aurora then
        return
    end

    Aurora.Clock += p95

    if Aurora.Flare then
        Aurora.Flare -= p95

        if Aurora.Flare <= 0 then
            Aurora.Flare = nil
            Aurora.Target = t8.Faint
            Aurora.Rate = t8.FlareOut
        end
    elseif Aurora.Target == t8.Faint and math.abs(Aurora.Alpha - t8.Faint) < 0.01 then
        local v207 = Aurora.NextFlare or t8.FlareEvery[1]

        Aurora.NextFlare = v207 - p95

        if Aurora.NextFlare <= 0 then
            Aurora.NextFlare = Random.new():NextNumber(t8.FlareEvery[1], t8.FlareEvery[2])
            Aurora.Flare = t8.FlareHold
            Aurora.Target = t8.FlarePeak
            Aurora.Rate = t8.FlareIn
        end
    end

    Aurora.Alpha = Aurora.Alpha + math.clamp(Aurora.Target - Aurora.Alpha, -Aurora.Rate * p95, Aurora.Rate * p95)

    local ClockTime = Aurora.Lighting and Aurora.Lighting.ClockTime or 12
    local v216 = math.floor(math.clamp((ClockTime - t8.DayFrom[1]) / (t8.DayFrom[2] - t8.DayFrom[1]), 0, 1) * math.clamp((t8.DayTo[2] - ClockTime) / (t8.DayTo[2] - t8.DayTo[1]), 0, 1) * 20 + 0.5) / 20
    local v218 = math.floor(Aurora.Alpha * 30 + 0.5) / 30

    if v218 ~= Aurora.Shown or v216 ~= Aurora.Day then
        Aurora.Shown = v218
        Aurora.Day = v216

        local v219 = 1 - v218 * 0.62
        local v220 = 1 - t8.DayAlpha * v218 * v216

        for _, v221 in ipairs(Aurora.Ribbons) do
            v221.Beam.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.25, v219),
                NumberSequenceKeypoint.new(0.75, v219),
                NumberSequenceKeypoint.new(1, 1)
            })

            if v221.Day then
                v221.Day.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.25, v220),
                    NumberSequenceKeypoint.new(0.75, v220),
                    NumberSequenceKeypoint.new(1, 1)
                })
            end
        end

        local Motes = Aurora.Motes
        local v222 = t8.Motes * v218
        local LocalPlayer = Players.LocalPlayer

        Motes.Rate = v222 * (LocalPlayer and t3[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1)

        local Dusk = Aurora.Dusk

        if Dusk and Dusk.Parent then
            local v223 = if Aurora.Grade then math.clamp((v218 - t8.Faint) / (1 - t8.Faint), 0, 1) * v216 else 0

            Dusk.TintColor = v1:Lerp(t8.DuskTint, v223)
            Dusk.Brightness = -t8.DuskDim * v223
            Dusk.Contrast = t8.DuskContrast * v223
        end
    end

    if Aurora.Alpha > 0.01 then
        for _, v225 in ipairs(Aurora.Ribbons) do
            local v227 = math.sin(Aurora.Clock * v225.Rate + v225.Phase)

            v225.Beam.CurveSize0 = v225.Curve * v227
            v225.Beam.CurveSize1 = -v225.Curve * math.cos(Aurora.Clock * v225.Rate * 0.8 + v225.Phase)

            if v225.Day then
                v225.Day.CurveSize0 = v225.Beam.CurveSize0
                v225.Day.CurveSize1 = v225.Beam.CurveSize1
            end
        end
    end
end

local function stepWake(p96, p97, p98) -- line: 1197
    -- upvalues: Players (copy), v3 (copy), t3 (copy)
    local Swim = p97.Swim

    if not (Swim and Swim.Head and Swim.Spec.Floes) then
        return
    end

    local WaterY = p97.WaterY
    local v230 = p97.Model.Parent ~= nil and (p97.State == "Idle" or p97.State == "Spawning" or p97.State == "Stalking")

    p96.NextFloe -= p98

    if v230 then
        local LocalPlayer = Players.LocalPlayer

        if (LocalPlayer and t3[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) > 0.5 and p96.NextFloe <= 0 and math.abs(Swim.Head.Y - WaterY) < 26 and (Swim.Speed or 0) > 25 and #p96.Floes < 18 then
            local LocalPlayer = Players.LocalPlayer
            local v231 = LocalPlayer and t3[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1

            p96.NextFloe = 0.45 / v231

            local v233 = Random.new()
            local v234 = (Swim.Head - (Swim.Tail or Swim.Head)) * Vector3.new(1, 0, 1)
            local v235 = if v234.Magnitude > 0.001 then v234.Unit:Cross((Vector3.new(0, 1, 0))) else Vector3.new(1, 0, 0)
            local v236 = Swim.Head * Vector3.new(1, 0, 1) + Vector3.new(0, 1, 0) * (WaterY + 0.4) + v235 * v233:NextNumber(-45, 45)
            local v238 = Vector3.new(v233:NextNumber(6, 16), 1.4, v233:NextNumber(5, 12))
            local v239 = CFrame.new(v236) * CFrame.Angles(0, v233:NextNumber(0, 6.283185307179586), 0)
            local Ice = Enum.Material.Ice
            local Folder = p97.FX.Folder
            local Part = Instance.new("Part")

            Part.Name = "Floe"
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.CastShadow = false
            Part.Size = v238
            Part.CFrame = v239
            Part.Color = v3
            Part.Material = Ice
            Part.Transparency = 1
            Part.TopSurface = Enum.SurfaceType.Smooth
            Part.BottomSurface = Enum.SurfaceType.Smooth
            Part.Parent = Folder
            table.insert(p96.Floes, {
                Age = 0,
                Part = Part,
                Drift = v235 * v233:NextNumber(-3, 3)
            })
        end
    end

    for i = #p96.Floes, 1, -1 do
        local v240 = p96.Floes[i]

        v240.Age += p98

        local v241 = true

        if v240.Age / 9 >= 1 then
        elseif v240.Part.Parent then
            local v247 = 1 - math.floor(math.min(math.clamp(v240.Age / 0.4, 0, 1), (math.clamp((9 - v240.Age) / 3, 0, 1))) * 20 + 0.5) / 20 * 0.75

            if math.abs(v240.Part.Transparency - v247) > 0.01 then
                v240.Part.Transparency = v247
            end

            v241 = false
        end

        if v241 then
            v240.Part:Destroy()
            table.remove(p96.Floes, i)
        else
            v240.Part.CFrame += v240.Drift * p98
        end
    end
end

local function stepPuff(p99, p100, p101) -- line: 1235
    local Crown = p100.Crown

    if Crown and Crown.Breath and p100.Swim and p100.Swim.Spec.Puff and p100.State == "Idle" then
        p99.NextPuff -= p101

        if not (p99.NextPuff > 0) then
            p99.NextPuff = Random.new():NextNumber(6, 10)

            if Crown.Gem.Position.Y > p100.WaterY + 4 then
                Crown.Breath:Emit(4)
            end
        end
    end
end

function t1.Step(p102, p103) -- line: 1250
    -- upvalues: t6 (copy), stepFrost (copy), stepBerg (copy), stepFreeze (copy), stepAurora (copy), stepWake (copy), stepPuff (copy)
    local Season2 = p102.Season2

    if not Season2 then
        if not (p102.Swim and p102.Swim.Spec.Floes) then
            return
        end

        Season2 = p102.Season2

        if not Season2 then
            Season2 = {
                NextFloe = 0,
                Floes = {},
                NextPuff = t6.Min
            }
            p102.Season2 = Season2
        end
    end

    stepFrost(Season2, p102, p103)
    stepBerg(Season2, p102, p103)
    stepFreeze(Season2, p103)
    stepAurora(Season2, p103)
    stepWake(Season2, p102, p103)
    stepPuff(Season2, p102, p103)
end

function t1.Dispose(p104) -- line: 1266
    -- upvalues: stepAurora (copy)
    local Season2 = p104.Season2

    if not Season2 then
        return
    end

    p104.Season2 = nil

    if Season2.Freeze then
        local View = Season2.Freeze.View

        View.Frozen = nil
        View.TimeScale = nil
        Season2.Freeze.Highlight:Destroy()
    end

    if Season2.Melt then
        Season2.Melt.Highlight:Destroy()
    end

    if Season2.Berg then
        Season2.Berg.Model:Destroy()
    end

    for _, v249 in ipairs(Season2.Floes) do
        v249.Part:Destroy()
    end

    local Aurora = Season2.Aurora

    if not Aurora then
        return
    end

    Aurora.Flare = nil
    Aurora.NextFlare = 1e999

    if Aurora.Alpha > 0.01 then
        Aurora.Target = 0
        Aurora.Rate = math.max(Aurora.Alpha / 1.2, 0.2)
        task.spawn(function() -- line: 1295
            -- upvalues: Aurora (copy), stepAurora (copy)
            local elapsed = os.clock()

            while Aurora.Alpha > 0 and (Aurora.Motes.Parent or Aurora.Dusk and Aurora.Dusk.Parent) do
                task.wait()

                local elapsed2 = os.clock()

                stepAurora({
                    Aurora = Aurora
                }, elapsed2 - elapsed)
                elapsed = elapsed2
            end

            if Aurora.Dusk then
                Aurora.Dusk:Destroy()
                Aurora.Dusk = nil
            end
        end)
    elseif Aurora.Dusk then
        Aurora.Dusk:Destroy()
        Aurora.Dusk = nil
    end
end

function t1.Build(p105) -- line: 1314
    -- upvalues: v5 (ref), buildSpecs (copy), t178 (copy)
    v5 = p105

    return {
        Specs = buildSpecs(),
        Cues = t178
    }
end

return t1
