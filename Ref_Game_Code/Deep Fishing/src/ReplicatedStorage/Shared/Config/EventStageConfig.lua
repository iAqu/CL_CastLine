-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    SkyOrigin = Vector3.new(-1249, 15.546875, 88),
    RiseTime = 4,
    SinkTime = 3.5,
    SkyRiseTime = 7,
    SkyDepth = 320,
    Detail = {
        StackExponent = 0.3,
        ViewRange = 2600,
        GlowAnimate = 0.5,
        FineBelow = 0.5,
        MotionRangeLow = 0.5,
        MobileMotion = false,
        BeamRange = {
            High = 2400,
            Medium = 1900,
            Low = 1400
        },
        ScaleStep = {
            High = 0.1,
            Medium = 0.18,
            Low = 0.3
        }
    },
    MotionRange = 1800,
    MotionHz = 30,
    DetailHz = 15,
    GlowRange = 1400,
    Lane = {
        Origin = Vector3.new(-1249, 15.546875, 88),
        Axis = Vector3.new(0, 0, -1),
        Behind = 800,
        Ahead = 1100,
        StillSpeed = 60,
        Fit = {
            Floor = 40,
            Margin = 30,
            SideShare = 0.54,
            Lanes = {
                Lane = true,
                Drizzle = true
            }
        }
    },
    Near = {
        QualityExponent = 0.7,
        StackExponent = 0.5,
        IslandInner = 40,
        IslandOuter = 220,
        IslandFloor = 0.6,
        Lead = 0.45,
        CutSpeed = 3000,
        AirGap = 20,
        AirLift = 18,
        AirSize = Vector3.new(150, 60, 150),
        CloseGap = 4,
        CloseLift = 6,
        CloseSize = Vector3.new(56, 44, 56),
        SurfaceReach = 260,
        SurfaceSize = Vector3.new(200, 0.2, 200),
        SizeReference = 55,
        SizeMax = 2.5,
        UnderOffset = 25,
        UnderSize = Vector3.new(110, 70, 110),
        PathLength = 560,
        PathWidth = 18
    },
    Events = {
        Rain = {
            Motion = {
                Squalls = {
                    Kind = "Track",
                    Span = 900,
                    Speed = 6
                },
                Clouds = {
                    Kind = "Static"
                },
                Ducks = {
                    Kind = "Sail",
                    Radius = 34,
                    Speed = 4.5,
                    Roll = 2,
                    Amp = 0.25,
                    Period = { 3, 4 }
                }
            },
            Lanes = {
                Lane = {
                    Spacing = 200,
                    Start = 180,
                    Jitter = 40,
                    Seed = 11,
                    Lateral = {
                        { -165, -210 },
                        { 465, 520 }
                    },
                    Motion = {
                        Kind = "Bob",
                        Amp = 0.5,
                        Tilt = 2,
                        Yaw = 3,
                        Period = { 5, 8 }
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 0.9
                    }
                },
                Drizzle = {
                    Spacing = 290,
                    Start = 320,
                    Jitter = 50,
                    Seed = 12,
                    Lateral = {
                        { -230, -330 },
                        { 540, 620 }
                    },
                    Motion = {
                        Kind = "Static"
                    },
                    Grow = {
                        Style = "Scale",
                        Time = 1.3,
                        PivotY = 58
                    }
                },
                Far = {
                    Spacing = 560,
                    Start = 2900,
                    Jitter = 90,
                    Seed = 13,
                    Behind = 1400,
                    Ahead = 1700,
                    Lateral = { { -520, -820 } },
                    Motion = {
                        Kind = "Static"
                    },
                    Grow = {
                        Style = "Scale",
                        Time = 1.8,
                        PivotY = 150
                    }
                }
            },
            Moments = {
                {
                    Kind = "Cloudburst",
                    Near = 1,
                    Every = { 7, 12 }
                }
            }
        },
        Thunder = {
            Spiral = 1.4,
            Motion = {
                Spires = {
                    Kind = "Static"
                },
                Spouts = {
                    Kind = "Wander",
                    Radius = 45,
                    Period = { 55, 75 }
                },
                Clouds = {
                    Kind = "Static"
                },
                Lighthouse = {
                    Kind = "Static"
                },
                Boats = {
                    Kind = "Bob",
                    Amp = 2.2,
                    Tilt = 11,
                    Yaw = 0,
                    Period = { 3.2, 4.4 }
                }
            },
            Spins = {
                Sweep = 0.9
            },
            Sky = {
                Celestial = true
            },
            Lanes = {
                Lane = {
                    Spacing = 150,
                    Start = 225,
                    Jitter = 25,
                    Seed = 21,
                    Lateral = {
                        { -225, -265 },
                        { 535, 580 }
                    },
                    Motion = {
                        Kind = "Bob",
                        Amp = 0.6,
                        Tilt = 5,
                        Yaw = 0,
                        Period = { 3, 5 }
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 0.8
                    }
                },
                Far = {
                    Spacing = 520,
                    Start = 2900,
                    Jitter = 80,
                    Seed = 23,
                    Behind = 1400,
                    Ahead = 1700,
                    Lateral = { { -500, -800 } },
                    Motion = {
                        Kind = "Static"
                    },
                    Grow = {
                        Style = "Scale",
                        Time = 1.6,
                        PivotY = 190
                    }
                }
            },
            Moments = {
                {
                    Kind = "Strike",
                    Near = 0.6,
                    Rods = 0.35,
                    Every = { 4, 8 },
                    Zone = {
                        Min = Vector3.new(-2250, 0, -1500),
                        Max = Vector3.new(-1850, 0, 450)
                    }
                },
                {
                    Kind = "Flicker",
                    Bolt = 0.35,
                    Every = { 0.8, 2.4 }
                },
                {
                    Kind = "Arc",
                    Every = { 1.2, 3 }
                }
            }
        },
        Blizzard = {
            Motion = {
                Bergs = {
                    Kind = "Bob",
                    Amp = 0.8,
                    Tilt = 0.5,
                    Yaw = 0.15,
                    Period = { 10, 14 }
                },
                Floes = {
                    Kind = "Bob",
                    Amp = 0.35,
                    Tilt = 2.2,
                    Yaw = 1.5,
                    Period = { 3.5, 6 }
                },
                Shelf = {
                    Kind = "Static"
                },
                Penguins = {
                    Kind = "Hop",
                    Amp = 1.6,
                    Time = 0.34,
                    Waddle = 7,
                    Turn = 50,
                    Period = { 2.2, 4.5 }
                },
                Glaciers = {
                    Kind = "Static"
                },
                Bear = {
                    Kind = "Hop",
                    Amp = 0.7,
                    Time = 0.3,
                    Waddle = 2,
                    Turn = 12,
                    Period = { 3, 5 }
                }
            },
            Sky = {
                Celestial = true
            },
            Rays = {
                Amp = 45,
                Speed = 0.35,
                Wave = 0.0045
            },
            Fine = { "NightRay2_", "NightRay4_" },
            Lanes = {
                Lane = {
                    Spacing = 150,
                    Start = 150,
                    Jitter = 35,
                    Seed = 31,
                    Lateral = {
                        { -95, -150 },
                        { 395, 450 }
                    },
                    Motion = {
                        Kind = "Bob",
                        Amp = 0.35,
                        Tilt = 2,
                        Yaw = 1.2,
                        Period = { 3.5, 6 }
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 0.9
                    }
                },
                Far = {
                    Spacing = 480,
                    Start = 2900,
                    Jitter = 70,
                    Seed = 33,
                    Behind = 1400,
                    Ahead = 1600,
                    Lateral = { { -460, -560 } },
                    Motion = {
                        Kind = "Static"
                    },
                    Grow = {
                        Style = "Scale",
                        Time = 1.5,
                        Ease = "Back",
                        Burst = Color3.fromRGB(200, 236, 255)
                    }
                }
            },
            Moments = {
                {
                    Kind = "IceSpike",
                    Near = 1,
                    Every = { 6, 11 }
                }
            }
        },
        Bloodmoon = {
            PathToward = Vector3.new(-0.559, 0.542, -0.628),
            Spiral = -0.45,
            Lift = {
                Tentacles = "Assets.Tentacles"
            },
            Motion = {
                Tentacles = {
                    Kind = "Sway",
                    Angle = 5,
                    Period = { 5, 8 }
                },
                Giants = {
                    Kind = "Sway",
                    Angle = 3,
                    Period = { 7, 10 }
                },
                Whirls = {
                    Kind = "Static"
                },
                Ships = {
                    Kind = "Sail",
                    Radius = 120,
                    Speed = 5,
                    Roll = 3,
                    Amp = 0.6,
                    Period = { 6, 9 }
                },
                Fins = {
                    Kind = "Sail",
                    Radius = 42,
                    Speed = 15,
                    Roll = 4,
                    Amp = 0.3,
                    Period = { 2, 3 }
                }
            },
            Lanes = {
                Lane = {
                    Spacing = 110,
                    Start = 120,
                    Jitter = 30,
                    Seed = 41,
                    Lateral = {
                        { -55, -80 },
                        { 360, 380 }
                    },
                    Motion = {
                        Kind = "Bob",
                        Amp = 0.4,
                        Tilt = 5,
                        Yaw = 4,
                        Period = { 4, 7 }
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 0.8
                    }
                },
                Far = {
                    Spacing = 500,
                    Start = 2900,
                    Jitter = 80,
                    Seed = 43,
                    Behind = 1400,
                    Ahead = 1600,
                    Lateral = { { -740, -840 } },
                    Motion = {
                        Kind = "Sway",
                        Angle = 6,
                        Period = { 5, 8 }
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 1.7,
                        Burst = Color3.fromRGB(170, 30, 44)
                    }
                }
            },
            Moments = {
                {
                    Kind = "Eyes",
                    Near = 1,
                    Every = { 9, 15 }
                }
            }
        },
        Toxic = {
            Motion = {
                Rigs = {
                    Kind = "Static"
                },
                Giants = {
                    Kind = "Static"
                },
                Towers = {
                    Kind = "Static"
                },
                Clouds = {
                    Kind = "Static"
                }
            },
            Lanes = {
                Lane = {
                    Spacing = 150,
                    Start = 190,
                    Jitter = 25,
                    Seed = 51,
                    Lateral = {
                        { -280, -320 },
                        { 595, 640 }
                    },
                    Motion = {
                        Kind = "Bob",
                        Amp = 0.5,
                        Tilt = 4,
                        Yaw = 0.5,
                        Period = { 3.5, 5.5 }
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 0.8
                    }
                },
                Far = {
                    Spacing = 500,
                    Start = 2900,
                    Jitter = 70,
                    Seed = 53,
                    Behind = 1400,
                    Ahead = 1600,
                    Lateral = { { -600, -700 } },
                    Motion = {
                        Kind = "Sway",
                        Angle = 2.5,
                        Period = { 4, 6 }
                    },
                    Grow = {
                        Style = "Scale",
                        Time = 1.4,
                        Ease = "Back",
                        Burst = Color3.fromRGB(150, 255, 70)
                    }
                }
            },
            Moments = {
                {
                    Kind = "Geyser",
                    Near = 0.45,
                    Every = { 4.5, 8 }
                },
                {
                    Kind = "Flicker",
                    Bolt = 0.2,
                    Every = { 1.4, 3.6 },
                    Color = Color3.fromRGB(170, 255, 90)
                },
                {
                    Kind = "Leap",
                    Near = 1,
                    Prop = "Leaper",
                    Every = { 5, 9 },
                    Tint = Color3.fromRGB(150, 255, 70)
                }
            }
        },
        Volcano = {
            PathToward = Vector3.new(0.29, 0.12, -0.95),
            Motion = {
                Volcanoes = {
                    Kind = "Static"
                },
                Clouds = {
                    Kind = "Wander",
                    Radius = 30,
                    Period = { 70, 100 }
                },
                Pillars = {
                    Kind = "Static"
                },
                Islets = {
                    Kind = "Static"
                },
                Golem = {
                    Kind = "Hop",
                    Amp = 0.5,
                    Time = 0.35,
                    Waddle = 2,
                    Turn = 10,
                    Period = { 4, 6 }
                }
            },
            Lanes = {
                Lane = {
                    Spacing = 150,
                    Start = 200,
                    Jitter = 30,
                    Seed = 71,
                    Lateral = {
                        { -410, -450 },
                        { 725, 770 }
                    },
                    Motion = {
                        Kind = "Bob",
                        Amp = 0.4,
                        Tilt = 3,
                        Yaw = 1,
                        Period = { 4, 6.5 }
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 0.9,
                        Burst = Color3.fromRGB(255, 120, 40)
                    }
                },
                Far = {
                    Spacing = 480,
                    Start = 2900,
                    Jitter = 80,
                    Seed = 73,
                    Behind = 1400,
                    Ahead = 1700,
                    Lateral = { { -1020, -1120 } },
                    Motion = {
                        Kind = "Static"
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 1.8,
                        Burst = Color3.fromRGB(255, 110, 30)
                    }
                }
            },
            Moments = {
                {
                    Kind = "Meteor",
                    Near = 0.7,
                    Every = { 3, 6 },
                    Color = Color3.fromRGB(255, 110, 30),
                    Zone = {
                        Min = Vector3.new(-1700, 0, -900),
                        Max = Vector3.new(-850, 0, -300)
                    }
                },
                {
                    Kind = "Geyser",
                    Near = 0.5,
                    Every = { 4, 7 },
                    Color = Color3.fromRGB(255, 100, 25),
                    Mist = Color3.fromRGB(120, 108, 104)
                }
            }
        },
        Cosmic = {
            Motion = {
                Crystals = {
                    Kind = "Bob",
                    Amp = 3,
                    Tilt = 3,
                    Yaw = 9,
                    Period = { 6, 9 }
                },
                Isles = {
                    Kind = "Bob",
                    Amp = 5,
                    Tilt = 2,
                    Yaw = 2,
                    Period = { 8, 12 }
                },
                Astronaut = {
                    Kind = "Bob",
                    Amp = 2.5,
                    Tilt = 3,
                    Yaw = 1.5,
                    Period = { 6, 8 }
                }
            },
            Sky = {
                Celestial = true
            },
            SkySpin = {
                GalaxyPivot = 0.07,
                Disk1 = 0.5,
                Disk2 = 0.34,
                Disk3 = 0.22
            },
            Fine = { "Disk3_", "LensInnerArc", "StarGalaxy" },
            Flap = {
                Flap = 12,
                FlapSpeed = 1.7
            },
            Lanes = {
                Lane = {
                    Spacing = 170,
                    Start = 260,
                    Jitter = 30,
                    Seed = 61,
                    Lateral = {
                        { -335, -390 },
                        { 655, 710 }
                    },
                    Motion = {
                        Kind = "Bob",
                        Amp = 3,
                        Tilt = 4,
                        Yaw = 6,
                        Period = { 6, 9 }
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 1
                    }
                },
                Far = {
                    Spacing = 520,
                    Start = 2900,
                    Jitter = 80,
                    Seed = 63,
                    Behind = 1400,
                    Ahead = 1700,
                    Lateral = { { -880, -980 } },
                    Motion = {
                        Kind = "Bob",
                        Amp = 5,
                        Tilt = 3,
                        Yaw = 4,
                        Period = { 7, 10 }
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 2
                    }
                }
            },
            Moments = {
                {
                    Kind = "Meteor",
                    Near = 0.5,
                    Every = { 5, 10 },
                    Zone = {
                        Min = Vector3.new(-2200, 0, -1500),
                        Max = Vector3.new(-1850, 0, -200)
                    }
                },
                {
                    Kind = "Abduction",
                    Near = 1,
                    Every = { 14, 22 }
                }
            }
        },
        Cursed = {
            PathToward = Vector3.new(-0.877, 0.253, -0.409),
            Motion = {
                Skulls = {
                    Kind = "Static"
                },
                Wrecks = {
                    Kind = "Sway",
                    Angle = 1.2,
                    Period = { 7, 10 }
                },
                Graves = {
                    Kind = "Static"
                },
                Ghosts = {
                    Kind = "Bob",
                    Amp = 1.1,
                    Tilt = 4,
                    Yaw = 8,
                    Period = { 3, 4.5 }
                },
                Ferry = {
                    Kind = "Sail",
                    Radius = 26,
                    Speed = 3,
                    Roll = 2,
                    Amp = 0.3,
                    Period = { 3, 5 }
                },
                Spires = {
                    Kind = "Static"
                }
            },
            Sky = {
                Celestial = true
            },
            SkySpin = {
                HaloRing = 0.05
            },
            Fine = { "RingDim" },
            Lanes = {
                Lane = {
                    Spacing = 160,
                    Start = 170,
                    Jitter = 30,
                    Seed = 81,
                    Lateral = {
                        { -470, -510 },
                        { 800, 840 }
                    },
                    Motion = {
                        Kind = "Bob",
                        Amp = 0.5,
                        Tilt = 4,
                        Yaw = 2,
                        Period = { 4, 6.5 }
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 0.9,
                        Burst = Color3.fromRGB(80, 255, 196)
                    }
                },
                Far = {
                    Spacing = 520,
                    Start = 2900,
                    Jitter = 80,
                    Seed = 83,
                    Behind = 1400,
                    Ahead = 1700,
                    Lateral = { { -848, -872 } },
                    Motion = {
                        Kind = "Static"
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 1.9,
                        Burst = Color3.fromRGB(80, 255, 196)
                    }
                }
            },
            Moments = {
                {
                    Kind = "Wraith",
                    Near = 1,
                    Every = { 9, 15 }
                },
                {
                    Kind = "Hand",
                    Near = 1,
                    Every = { 11, 18 }
                },
                {
                    Kind = "Leap",
                    Near = 1,
                    Prop = "BoneFish",
                    Every = { 6, 11 },
                    Tint = Color3.fromRGB(80, 255, 196)
                }
            }
        },
        YinYang = {
            SkyRiseTime = 2.4,
            SkySinkTime = 9,
            PathToward = Vector3.new(-0.393, 0.263, -0.881),
            Motion = {
                GatesYin = {
                    Kind = "Static"
                },
                GatesYang = {
                    Kind = "Static"
                },
                Pool = {
                    Kind = "Static"
                },
                Koi = {
                    Kind = "Chase",
                    Center = Vector3.new(-885, 15.546875, -70),
                    Radius = 125,
                    Speed = 17,
                    Amp = 1.4,
                    Roll = 3,
                    Period = { 4, 5 },
                    Phases = {
                        KoiYin = 0,
                        KoiYang = 3.141592653589793
                    }
                }
            },
            Sky = {
                Celestial = true
            },
            Spins = {
                SweepFlat = -0.14
            },
            Fine = { "EnsoBack", "Shaft" },
            Lanes = {
                Lane = {
                    Spacing = 165,
                    Start = 190,
                    Jitter = 30,
                    Seed = 91,
                    Lateral = {
                        { -520, -560 },
                        { 850, 890 }
                    },
                    Motion = {
                        Kind = "Bob",
                        Amp = 0.5,
                        Tilt = 2.5,
                        Yaw = 1.5,
                        Period = { 4, 6.5 }
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 0.9,
                        Burst = Color3.fromRGB(255, 232, 180)
                    }
                },
                Far = {
                    Spacing = 520,
                    Start = 2900,
                    Jitter = 80,
                    Seed = 93,
                    Behind = 1400,
                    Ahead = 1700,
                    Lateral = { { -990, -1012 } },
                    Motion = {
                        Kind = "Static"
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 1.9,
                        Burst = Color3.fromRGB(255, 232, 180)
                    }
                }
            },
            Moments = {
                {
                    Kind = "KoiDance",
                    Near = 1,
                    Every = { 11, 18 }
                },
                {
                    Kind = "Geyser",
                    Near = 0.7,
                    Every = { 8, 14 },
                    Color = Color3.fromRGB(26, 26, 34),
                    Mist = Color3.fromRGB(70, 70, 86)
                }
            }
        },
        Autumn = {
            PathToward = Vector3.new(0.921, 0.196, -0.335),
            Motion = {
                Harvest = {
                    Kind = "Static"
                },
                Maples = {
                    Kind = "Static"
                },
                GiantMaples = {
                    Kind = "Static"
                },
                Horn = {
                    Kind = "Static"
                },
                Gourds = {
                    Kind = "Bob",
                    Amp = 0.8,
                    Tilt = 5,
                    Yaw = 10,
                    Period = { 3.5, 5 }
                },
                Raft = {
                    Kind = "Sail",
                    Radius = 26,
                    Speed = 3,
                    Roll = 2,
                    Amp = 0.3,
                    Period = { 3, 5 }
                }
            },
            Sky = {
                Celestial = true
            },
            Lanes = {
                Lane = {
                    Spacing = 160,
                    Start = 180,
                    Jitter = 30,
                    Seed = 71,
                    Lateral = {
                        { -600, -640 },
                        { 920, 960 }
                    },
                    Motion = {
                        Kind = "Bob",
                        Amp = 0.5,
                        Tilt = 3,
                        Yaw = 2,
                        Period = { 4, 6.5 }
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 0.9,
                        Burst = Color3.fromRGB(255, 190, 110)
                    }
                },
                Far = {
                    Spacing = 520,
                    Start = 2900,
                    Jitter = 80,
                    Seed = 73,
                    Behind = 1400,
                    Ahead = 1700,
                    Lateral = { { -1140, -1180 } },
                    Motion = {
                        Kind = "Static"
                    },
                    Grow = {
                        Style = "Rise",
                        Time = 1.9,
                        Burst = Color3.fromRGB(255, 190, 110)
                    }
                }
            },
            Moments = {
                {
                    Kind = "Leap",
                    Near = 1,
                    Prop = "Carp",
                    Every = { 6, 11 },
                    Tint = Color3.fromRGB(255, 190, 110)
                }
            }
        }
    }
}
