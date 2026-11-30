-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Fit = {
        PadRatio = 0.22,
        PadMin = 0.45,
        PadMax = 3.2,
        PieceRatio = 0.2,
        PieceMin = 0.45,
        PieceMax = 3,
        CoreRatio = 0.9,
        CoreMin = 1.3,
        CoreMax = 20
    },
    Lod = {
        FullRange = 160,
        LiteRange = 450,
        MaxFull = 12,
        LowMaxFull = 5,
        RankInterval = 0.4
    },
    Auras = {
        Cosmic = {
            {
                Kind = "Orbit",
                Count = 2,
                Arc = 1.55,
                TrailWidth = 1.1,
                Precess = 0.3,
                PrecessSpeed = 0.12,
                Reach = { 0.9, 1.25 },
                Tilt = { 32, 58 },
                Speed = { 0.26, 0.36 },
                Colors = {
                    Color3.fromRGB(190, 120, 255),
                    Color3.fromRGB(110, 215, 255)
                }
            }
        },
        Gold = {
            {
                Kind = "Sweep",
                Time = 0.8,
                Width = 0.13,
                WidthMin = 0.3,
                WidthMax = 2.4,
                Slant = 0.22,
                Height = 1.2,
                Gap = { 1.6, 2.8 }
            }
        },
        Diamond = {
            {
                Kind = "Racer",
                Lap = 0.9,
                Arc = 1.9,
                Reach = 0.55,
                TrailWidth = 0.65,
                Gap = { 1.4, 2.6 }
            }
        },
        Wet = {
            {
                Kind = "Cloud",
                Gap = 0.5,
                Width = 0.8
            }
        },
        Electro = {
            {
                Kind = "Arcs",
                Count = 2,
                Bend = 0.75,
                Width = 0.3,
                Lift = 1.14,
                MinAngle = 55,
                Visible = { 0.05, 0.09 },
                Jumps = { 3, 5 },
                Gap = { 0.2, 0.8 }
            }
        },
        Toxic = {
            {
                Kind = "Wisps",
                Spread = 0.5,
                LengthMin = 0.9,
                LengthMax = 8,
                Sway = 0.55,
                Count = { 2, 3 },
                Length = { 1.1, 1.6 },
                Width = { 0.75, 1 },
                SwaySpeed = { 1.1, 1.7 }
            }
        },
        Bloodlit = {
            {
                Kind = "Beat",
                Dub = 0.26,
                Period = { 1.1, 1.35 }
            }
        },
        Cursed = {
            {
                Kind = "Souls",
                Count = 2,
                Reach = 0.9,
                Over = 0.5,
                Tail = 0.22,
                Width = 0.7,
                Cycle = { 1.5, 1.9 },
                Gap = { 0.5, 1.4 },
                Turns = { 0.45, 0.7 }
            }
        },
        Lava = {
            {
                Kind = "Embers",
                Count = 3,
                Reach = 0.8,
                Over = 0.55,
                Tail = 0.16,
                Width = 0.75,
                Rise = { 1.5, 2.1 },
                Turns = { 0.75, 1.05 }
            }
        },
        Pearl = {
            {
                Kind = "Roll",
                Reach = 0.8,
                Drop = 0.35,
                Lift = 0.45,
                Wobble = 0.12,
                Lag = 0.07,
                Width = 0.55,
                Period = { 5.5, 7 }
            }
        },
        YinYang = {
            {
                Kind = "Orbit",
                Count = 2,
                Arc = 1.9,
                TrailWidth = 1.2,
                Precess = 0.3,
                PrecessSpeed = 0.1,
                Reach = { 1.05, 1.15 },
                Tilt = { 38, 38 },
                Speed = { 0.34, 0.34 },
                Colors = {
                    Color3.fromRGB(14, 14, 20),
                    Color3.fromRGB(255, 250, 236)
                }
            }
        },
        Yang = {
            {
                Kind = "Transit",
                Side = 1,
                Travel = 1,
                Duty = 0.84,
                Reach = 1,
                Lift = 1.2,
                Wobble = 0.2,
                Lag = 0.16,
                Width = 1.05,
                Period = { 2.5, 3.2 }
            }
        },
        Yin = {
            {
                Kind = "Transit",
                Side = -1,
                Travel = -1,
                Duty = 0.84,
                Reach = 1,
                Lift = 1.2,
                Wobble = 0.2,
                Lag = 0.18,
                Width = 0.95,
                Period = { 3.1, 3.9 }
            },
            {
                Kind = "Outline",
                FillTransparency = 1,
                LineTransparency = 0.2,
                Fill = Color3.fromRGB(10, 10, 16),
                Line = Color3.fromRGB(226, 230, 250)
            }
        }
    }
}
