-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    C01 = {
        Enabled = true,
        GiantQuantile = 0.98,
        PillWidth = 0.34,
        PillGap = 0.04,
        PillHeight = 0.42,
        PillSpacing = 0.06,
        PillInset = 0.12,
        SubLineHeight = 0.26,
        BorderStroke = 0.06,
        TextStroke = 0.09,
        PopTime = 0.45,
        PopStagger = 0.12,
        TwinklePitch = 1.35,
        IndexFormat = "Index %d/%d"
    },
    C02 = {
        Enabled = true,
        TitleY = -1.32,
        TitleWidth = 0.9,
        TitleHeight = 0.95,
        RarityLineY = 0.25,
        RarityLineHeight = 0.42,
        NameLineY = 0.72,
        NameLineHeight = 0.56,
        TitleStroke = 0.09,
        BeatPeriod = 0.9,
        BeatScale = 0.12,
        DubShare = 0.6,
        StampScale = 1.5,
        StampTime = 0.35,
        WinHold = 0.6,
        LossHold = 0.6,
        ShakeTime = 0.35,
        ShakeRate = 60,
        ShakeAmplitude = 0.015,
        LandedText = "LANDED!",
        LostFormat = "IT GOT AWAY… %d%%"
    },
    C03 = {
        Enabled = true,
        RatchetVoices = 3,
        RatchetVolume = 0.5,
        RatchetSlice = 0.18,
        RatchetPitchLow = 0.9,
        RatchetPitchHigh = 1.2,
        CreakVoices = 2,
        CreakVolume = 0.3,
        CreakPitch = 1,
        SnapVolume = 1.2,
        SnapPitch = 1
    },
    C04 = {
        Enabled = true,
        NextText = "NEXT!",
        LineFormat = "GOLDEN THROW · %s LUCK",
        LineY = 0.88,
        LineHeight = 0.22,
        LinePop = 0.35,
        LineDelay = 0.12,
        ShimmerGain = 0.6,
        MoteRate = 10,
        MoteSpeed = 2.5,
        MoteRise = 2,
        MoteSize = 0.35,
        MoteLift = 0.5
    },
    P01 = {
        Enabled = true,
        TipFormat = "Hold your bait and %s to boost your next throw",
        TipDuration = 6,
        JoinDelay = 45,
        AfterCast = true,
        HintSeconds = 10,
        BeamSeconds = 10
    },
    P02 = {
        Enabled = true,
        OpenedFormat = "Now open: <font color=\"#FFC800\">%s</font>",
        Separator = " · "
    },
    P03 = {
        Enabled = true,
        ToastFormat = "Title <font color=\"#FFC800\">%s</font> unlocked! Wear it in Titles",
        ToastDuration = 5,
        CheckEvery = 1
    },
    P04 = {
        Enabled = true,
        ToastFormat = "<font color=\"#FFC800\">%s %s</font> complete, claim it!",
        ToastDuration = 5
    },
    P05 = {
        Enabled = true,
        FoundFormat = "%s found! Take it to <font color=\"#6ECDFF\">%s</font> in %s",
        FoundDuration = 7,
        BeamSeconds = 25
    },
    P06 = {
        Enabled = true,
        Sting = "NewWorldSting",
        Eyebrow = "NEW WORLD",
        SpeciesFormat = "%d/%d species to discover",
        ShowSpecies = false,
        EyebrowY = 0.2,
        EyebrowWidth = 0.36,
        EyebrowHeight = 0.3,
        NameY = 0.6,
        NameHeight = 0.62,
        SpeciesY = 1.3,
        SpeciesWidth = 0.62,
        SpeciesHeight = 0.3,
        PopDelay = 0.18,
        PopScale = 1.35,
        PopTime = 0.4,
        SpeciesDelay = 0.16,
        HoldBonus = 1.2,
        EyebrowColor = Color3.fromRGB(255, 214, 92)
    },
    W01 = {
        Enabled = true
    },
    W02 = {
        Enabled = true,
        PopFrom = 0.35,
        PopTime = 0.45,
        LastSeconds = 60,
        BreathPeriod = 1.4,
        BreathScale = 1.08,
        TickSeconds = 10,
        TickVolume = 0.15,
        TickScale = 1.12,
        TickTime = 0.3
    },
    W12 = {
        Enabled = true,
        HintFormat = "%s. %s"
    },
    W03 = {
        Enabled = true,
        World = "Halloween",
        PerchParent = "HollowGate",
        RigBands = {
            {
                Range = 60,
                Stride = 1
            },
            {
                Range = 140,
                Stride = 3
            },
            {
                Range = 260,
                Stride = 6
            }
        },
        GhostStride = 3,
        EmitterRange = 200,
        ScanEvery = 0.5,
        GhostBob = 0.35,
        GhostBobPeriod = 3.4,
        GhostSway = 5,
        GhostSwayPeriod = 4.6,
        OrbitRadiusMin = 5,
        OrbitRadiusMax = 9,
        OrbitSpeedMin = 0.5,
        OrbitSpeedMax = 0.9,
        BatBob = 0.8,
        BatBobRate = 1.3,
        BatBank = 18,
        FlapRate = 5,
        FlapAngle = 35,
        PerchFlapRate = 0.9,
        BubbleColor = Color3.fromRGB(150, 255, 110),
        BubbleGlow = 0.3,
        BubbleRate = 12,
        SlimeBubbleRate = 5,
        BubbleLifeMin = 0.6,
        BubbleLifeMax = 1.1,
        BubbleSpeedMin = 1.5,
        BubbleSpeedMax = 3,
        BubbleLift = 2,
        BubbleSize = 0.45,
        SteamColor = Color3.fromRGB(170, 255, 150),
        SteamGlow = 0.15,
        SteamRate = 3,
        SteamLifeMin = 3,
        SteamLifeMax = 4.5,
        SteamSpeedMin = 1,
        SteamSpeedMax = 2,
        SteamSizeFrom = 2,
        SteamSizeTo = 6,
        SteamAlpha = 0.7,
        FogMinTier = 0.5,
        FogColor = Color3.fromRGB(170, 185, 175),
        FogLift = 1,
        FogRate = 2.5,
        FogLifeMin = 10,
        FogLifeMax = 14,
        FogSpeedMin = 0.3,
        FogSpeedMax = 0.8,
        FogSizeFrom = 8,
        FogSizeTo = 14,
        FogAlpha = 0.85,
        FlickerCount = 10,
        FlickerRate = 3,
        FlickerAlpha = 0.25,
        FlickerScale = 0.12,
        BrewSound = "HollowBrewBubbles",
        RavenSounds = { "HollowRaven", "HollowRaven2" },
        RavenMin = 12,
        RavenMax = 28,
        RavenPitchMin = 0.92,
        RavenPitchMax = 1.08
    },
    W06 = {
        Enabled = true,
        Seconds = 4,
        Range = 160,
        TurnSpeed = 3
    },
    W07 = {
        Enabled = true,
        Fade = 3,
        Gulls = "PierGullsBed",
        PierAnchor = "Throw",
        GullLift = 6,
        GullVolume = 0.33,
        GullGapMin = 60,
        GullGapMax = 150,
        CallMin = 2.5,
        CallMax = 5,
        CallFade = 0.6,
        Air = {
            ["World 2"] = "DesertBreezeBed",
            ["World 3"] = "ColdWindBed",
            ["World 4"] = "LavaRumbleBed",
            World_5_Jungle = "JungleRainBed"
        },
        GullWorlds = {
            ["World 1"] = true,
            ["World 2"] = true
        }
    },
    W13 = {
        Enabled = true,
        Sting = "BossRiseSting",
        Volume = 0.5,
        Gap = 180,
        DipDb = 9,
        DipIn = 0.25,
        DipHold = 2.5,
        DipOut = 1.6
    },
    W14 = {
        Enabled = false,
        World = "Halloween",
        PrefixFormat = "%s closes in: ",
        EndedFormat = "%s has closed!"
    },
    PE01 = {
        Enabled = true,
        DoubleFrom = "Epic",
        SpinFrom = "Legendary",
        HopTime = 0.38,
        HopShare = 0.18,
        HopMin = 0.6,
        HopMax = 2.2,
        SecondHop = 0.7,
        SpinTime = 0.9,
        SpinLift = 0.8,
        SpinGlints = 10
    },
    PE02 = {
        Enabled = true,
        GrowTime = 0.6
    },
    PE03 = {
        Enabled = true,
        Rate = 2,
        LightEmission = 0.3,
        LifeMin = 0.35,
        LifeMax = 0.6,
        Spin = 120,
        PeakAt = 0.35,
        SizeShare = 0.12,
        SizeMin = 0.35,
        SizeMax = 1.6
    },
    PE04 = {
        Enabled = true,
        PopFormat = "+%s$",
        Stroke = 0.08,
        PopWidth = 6,
        PopHeight = 1.6,
        PopAbove = 2.5,
        PopFrom = 0.4,
        PopTime = 0.4,
        FloatRise = 3,
        FloatTime = 1.6,
        RollTime = 0.8,
        HopStagger = 0.08,
        PopColor = Color3.fromRGB(120, 255, 120),
        StrokeColor = Color3.fromRGB(25, 25, 30),
        Tiers = {
            {
                Upto = 10000,
                Emit = 0.5,
                Pitch = 0.94
            },
            {
                Upto = 1E+07,
                Emit = 0.8,
                Pitch = 1
            },
            {
                Upto = 1E+10,
                Emit = 1,
                Pitch = 1.04
            },
            {
                Emit = 1.15,
                Pitch = 1.08
            }
        }
    },
    S01 = {
        Enabled = true,
        MaxDistance = 250,
        Width = 560,
        Height = 130,
        Offset = 0,
        TitleSize = 46,
        NameSize = 40,
        Stroke = 4.5,
        TitleFormat = "%s CATCH!",
        BossTitle = "BOSS CATCH!",
        RefDistance = 20,
        ScaleMin = 0.3,
        ScaleMax = 1.1,
        PopFrom = 0.3,
        PopTime = 0.3,
        HoldTime = 2.4,
        ExitTime = 0.5,
        Rise = 3,
        BannerFormat = "%s caught %s!",
        BannerTints = {
            Secret = Color3.fromRGB(255, 200, 80),
            Exotic = Color3.fromRGB(170, 90, 255),
            Divine = Color3.fromRGB(255, 230, 100),
            Exclusive = Color3.fromRGB(255, 110, 70)
        }
    },
    S02 = {
        Enabled = true,
        Range = 120,
        HaloGlow = 0.5,
        HaloSpeed = 7,
        HaloDrag = 1.2,
        HaloLife = 1.4,
        HaloGap = 0.22,
        HaloSize = 6,
        PopFormat = "x%d STREAK!",
        PopStroke = 0.08,
        PopWidth = 5,
        PopHeight = 1.3,
        PopAbove = 4.5,
        PopFrom = 0.4,
        PopTime = 0.4,
        FloatRise = 2,
        FloatTime = 1.8,
        Chime = "Bell",
        ChimeVolume = 0.35,
        ChimeStep = 1.122,
        Deflate = "SwishReverse",
        DeflateVolume = 0.35,
        DeflatePitch = 0.75,
        Milestones = { 100, 250, 500, 1000 },
        TierScale = { 1, 1.15, 1.3, 1.5 },
        HaloColor = Color3.fromRGB(255, 170, 60),
        HaloTip = Color3.fromRGB(255, 90, 40),
        PopColor = Color3.fromRGB(255, 190, 70),
        PopStrokeColor = Color3.fromRGB(60, 25, 10)
    },
    S03 = {
        Enabled = true,
        Crown = "👑",
        MemberDistance = 120,
        MemberColor = Color3.fromRGB(255, 214, 92)
    },
    U01 = {
        Enabled = true
    },
    U02 = {
        Enabled = true,
        IdleSeconds = 5,
        Poll = 0.25,
        WaitCap = 120,
        GiftWait = 60
    },
    Calm = {
        Enabled = true
    },
    U07 = {
        Enabled = true
    },
    C05 = {
        Enabled = true,
        Stings = {
            Legendary = "CatchLegendary",
            Mythic = "CatchMythic"
        }
    },
    C07 = {
        Enabled = true,
        From = "Rare",
        SecondFrom = "Legendary",
        GlintGrow = 0.5,
        RingGrow = 0.25,
        SecondDelay = 0.3,
        SecondLife = 0.8,
        SecondScale = 1.8,
        TwinklePitch = 1.25
    },
    C09 = {
        Enabled = true,
        Height = 70,
        Width = 4,
        TopShare = 0.6,
        TextureLength = 5,
        TextureSpeed = 2.2,
        OpenTime = 0.35,
        HoldTime = 4,
        CloseTime = 0.6,
        PillarMax = 3,
        SplashRange = 200,
        LandSplash = 0.3,
        LiftSplash = 0.5,
        Rarities = {
            Secret = true,
            Exotic = true,
            Divine = true,
            Exclusive = true
        }
    },
    C10 = {
        Enabled = true,
        AwaySeconds = 120,
        Duration = 7,
        RunTitle = "Auto run",
        AwayTitle = "While you were away",
        FishFormat = "%s: %d fish",
        BestFormat = "best <font color=\"#%s\">%s</font>",
        CoinsFormat = "<font color=\"#78EB78\">+%s</font>",
        NewFormat = "%d new species",
        Separator = " · "
    },
    C08 = {
        Enabled = true,
        Text = "GIANT",
        LineHeight = 24,
        Color = Color3.fromRGB(176, 110, 255)
    },
    C11 = {
        Enabled = true,
        Format = "%s!",
        Above = 4,
        Width = 9,
        Height = 2.6,
        Stroke = 0.08,
        SlamFrom = 2.2,
        SlamTime = 0.16,
        TiltFrom = -18,
        Tilt = -7,
        Bounce = 1.07,
        BounceTime = 0.12,
        Hold = 0.9,
        Rise = 2.5,
        FadeTime = 0.45,
        Rarities = {
            Mythic = true
        },
        StrokeColor = Color3.fromRGB(30, 16, 50)
    },
    C17 = {
        Enabled = true
    },
    P07 = {
        Enabled = true,
        LeaveDelay = 3.4
    },
    P08 = {
        Enabled = true,
        Exclusive = true,
        Window = 15,
        Title = "SKIN UNLOCKED",
        Button = "WEAR NOW",
        Worn = "WORN ✓",
        Sound = "BubblePop",
        ButtonColor = "Green",
        WornColor = "Gray",
        ButtonWidth = 0.42,
        ButtonHeight = 0.5,
        ButtonStroke = 0.068,
        TextStroke = 0.076,
        Corner = 0.1,
        TextWidth = 0.9,
        TextHeight = 0.8,
        PopFrom = 1.3,
        PopTime = 0.35,
        Hold = 1.5
    },
    P13 = {
        Enabled = true,
        Full = {
            Exclusive = true
        }
    },
    P14 = {
        Enabled = true,
        Chip = "Enchant",
        Title = "Rod Enchants",
        Separator = " · ",
        Tints = {
            Secret = Color3.fromRGB(255, 120, 255),
            Exotic = Color3.fromRGB(188, 96, 246)
        }
    },
    P15 = {
        Enabled = true,
        Layer = "U9TitleHit",
        LayerVolume = 0.5,
        LayerDelay = 0.12,
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        Glow = 0.6,
        Rate = 70,
        LifeMin = 0.35,
        LifeMax = 0.6,
        Size = 0.35,
        Turns = 2.5,
        Radius = 0.7,
        SpiralTime = 0.9,
        Rarities = {
            Secret = true,
            Exotic = true
        },
        Tints = {
            Secret = Color3.fromRGB(255, 120, 255),
            Exotic = Color3.fromRGB(188, 96, 246)
        }
    },
    P20 = {
        Enabled = true,
        Text = "MIDAS!",
        SheenDelay = 0.05,
        SheenTime = 0.6,
        SheenWidth = 0.24,
        SheenAngle = 20,
        SheenPeak = 0.6,
        Color = Color3.fromRGB(46, 34, 12),
        Ink = Color3.fromRGB(255, 200, 40),
        Spike = {
            Enabled = true,
            Text = "PATIENCE!",
            JoltDelay = 0.05,
            JoltOut = 0.07,
            JoltScale = 1.18,
            JoltBack = 0.3,
            Color = Color3.fromRGB(38, 16, 56),
            Ink = Color3.fromRGB(215, 160, 255)
        }
    },
    P11 = {
        Enabled = true,
        StepFormat = "%s <font color=\"#7CFF7C\">→ %s</font>%s",
        LevelFormat = "%s  <font color=\"#B9BCD0\">Lv %d/%d</font>",
        PunchScale = 1.05,
        PunchTime = 0.32,
        FlashFrom = 0.55,
        FlashTime = 0.45,
        FlashColor = Color3.fromRGB(90, 255, 120)
    },
    P09 = {
        Enabled = true,
        HeaderFormat = "Index: %s (%d/%d)",
        EventFormat = "Index: %s · Event fish %d/%d",
        MutationFormat = "Mutations %d/%d",
        CompleteMark = " ★",
        CompleteSound = "Twinkle",
        PopScale = 1.18,
        PopTime = 0.4,
        EventTabs = {
            [6] = true
        }
    },
    P10 = {
        Enabled = true,
        AchievementSound = "AchievementClaim",
        IndexSound = "IndexMilestone",
        TierSound = "SeasonTierClaim",
        TierFormat = "Season Tier <font color='#FFC800'>%d</font> reached! Claim <font color='#FFC800'>%s</font>",
        TierDelay = 1.4
    },
    P12 = {
        Enabled = true,
        Sting = "CraftReady",
        SignSize = 3.5,
        SignAbove = 3.5,
        PulseScale = 1.12,
        PulseTime = 1.2,
        Bob = 0.6,
        BobTime = 1.6
    },
    P16 = {
        Enabled = true,
        Tabs = {
            Inventory = { "Items", "Baits", "Pets" }
        },
        EmptyText = {
            Pets = "No pets yet. Hatch an egg in your Pond to get one!",
            Rods = "No rods yet. Buy one at the Rod Shop!"
        }
    },
    PE06 = {
        Enabled = true,
        EveryFrom = 4,
        EveryTo = 2,
        DegFrom = 4,
        DegTo = 9,
        KnockFrom = 0.9,
        Knock = "U9EggThud",
        KnockVolume = 0.22
    },
    PE07 = {
        Enabled = true,
        Stretch = 0.6,
        TailShare = 0.25,
        BeatEvery = 0.45
    },
    PE08 = {
        Enabled = true,
        SplashSize = 0.45,
        SplashStrength = 0.6,
        RippleSize = 0.9,
        SoundVolume = 0.6,
        FrenzyTime = 1.5,
        FrenzyBoost = 2.2,
        FishSplashPer = 0.35,
        FishSplashMax = 1.2,
        HungrySpeed = 0.55,
        HungryDrop = 0.6
    },
    PE09 = {
        Enabled = true,
        UpgradeFormat = "Pond upgraded! Holds <font color=\"#FFC800\">%d</font> fish",
        ToastDuration = 5,
        BurstSize = 1.1,
        BurstCount = 14,
        PopFrom = 1.3,
        PopTime = 0.4,
        HeartText = "♥ +1",
        HeartStroke = 0.08,
        HeartBurst = 8,
        HeartWidth = 3,
        HeartHeight = 1.3,
        HeartAbove = 1.5,
        HeartRise = 3,
        HeartTime = 1.4,
        HeartRange = 120,
        UpgradeColor = Color3.fromRGB(255, 214, 92),
        HeartColor = Color3.fromRGB(255, 105, 150),
        HeartStrokeColor = Color3.fromRGB(60, 20, 35)
    },
    PE10 = {
        Enabled = true,
        NoticeRange = 8,
        GreetTime = 2.5,
        GreetDelay = 0.35,
        GreetStagger = 0.12
    },
    PE12 = {
        Enabled = true,
        Run = 26,
        Turn = 0.5,
        TurnAfter = 40,
        Lean = 0.25,
        Bob = 0.12,
        BobRate = 3,
        LeaveTime = 7.5,
        ReturnTime = 6,
        SternBack = 13,
        WakeSize = 1.6,
        Horn = "U10GenShipHorn",
        HornVolume = 0.45,
        PopFrom = 0.2,
        PopTime = 0.35,
        PopSparkSize = 0.8,
        PopSparks = 6,
        GlintTexture = "rbxasset://textures/particles/sparkles_main.dds",
        GlintGlow = 0.3,
        GlintRate = 3,
        GlintLifeMin = 0.4,
        GlintLifeMax = 0.7,
        GlintSpeed = 0.6,
        GlintSize = 0.7,
        CheckEvery = 1,
        PopColor = Color3.fromRGB(255, 214, 120)
    },
    PE16 = {
        Enabled = true,
        Range = 200,
        SampleRate = 10,
        SpeedSmooth = 0.5,
        FullSpeed = 70,
        SizeRef = 8.6,
        SizeMin = 0.8,
        SizeMax = 2,
        WakeFrom = 0.08,
        SprayFrom = 0.45,
        WakeSize = 1,
        SpraySize = 0.8,
        SternGap = 1,
        BowInset = 1.5,
        SprayLift = 0.3,
        SprayUp = 0.6,
        Hum = "U9JetSkiEngine",
        HumVolume = 0.3,
        HumFrom = 0.03,
        HumPitchLow = 0.85,
        HumPitchHigh = 1.25,
        Horn = "U10GenShipHorn",
        HornVolume = 0.45,
        SoundLife = 8,
        ArrivalWindow = 3,
        LaunchSize = 0.7,
        LaunchStrength = 0.8
    },
    PE16Bob = {
        Enabled = true,
        Heave = 0.12,
        HeaveRate = 1.6,
        Roll = 1.2,
        RollRate = 1.1,
        RollPhase = 0.7,
        NoseUp = 3,
        NoseSmooth = 3,
        SpeedCalm = 0.5
    },
    PE14 = {
        Enabled = true,
        ButtonText = "See Pets",
        ButtonX = 0.78,
        ButtonY = 0.37,
        ButtonWidth = 0.4,
        ButtonHeight = 0.17,
        TextStroke = 0.1,
        BorderStroke = 0.07,
        ButtonColor = Color3.fromRGB(80, 160, 255),
        StrokeColor = Color3.fromRGB(20, 24, 36)
    },
    PE11 = {
        Enabled = true,
        GoodbyeTime = 0.3,
        Dust = 8,
        DustShare = 0.12,
        DustLifeMin = 0.4,
        DustLifeMax = 0.7,
        DustSpeedMin = 2,
        DustSpeedMax = 5,
        DustColor = Color3.fromRGB(214, 200, 176)
    },
    PE13 = {
        Enabled = true,
        Format = "The Big Mouth is <font color=\"%s\">HUNGRY</font> again!",
        Duration = 5
    },
    PE17 = {
        Enabled = true,
        ShinyWord = "SHINY",
        Format = "%s hatched a %s%s!",
        Color = "rgb(170, 255, 200)",
        Rarities = {
            Secret = true
        }
    },
    U04 = {
        Enabled = true,
        CloseSound = "UIClose",
        PopFrom = 0.85,
        PopTime = 0.28,
        PopIn = {
            PetInspect = true,
            BoatInspect = true,
            PartyRequest = true
        }
    },
    S07 = {
        Enabled = true,
        Format = "New record! <font color=\"#FFC800\">%s</font> %.1f kg",
        Duration = 4
    },
    S05 = {
        Enabled = true,
        BonusFormat = "%s joined! <font color=\"#78EB78\">+%d%%</font> coins fishing together",
        PlainFormat = "%s joined!",
        Duration = 6,
        Color = Color3.fromRGB(255, 214, 92)
    },
    S06 = {
        Enabled = true,
        From = "Mythic",
        Format = "Caught %s %s!",
        Show = 6,
        Tints = {
            Secret = Color3.fromRGB(255, 200, 80),
            Exotic = Color3.fromRGB(170, 90, 255)
        }
    },
    S08 = {
        Enabled = true,
        ShinyFormat = "✨ Shiny %s",
        InviteText = "Invite to Party",
        FriendText = "Add Friend",
        ButtonY = 0.114,
        InviteX = 0.66,
        FriendX = 0.87,
        ButtonWidth = 0.19,
        ButtonHeight = 0.105,
        TextStroke = 0.1,
        BorderStroke = 0.07,
        Corner = 0.3,
        PadX = 0.06,
        PadY = 0.14,
        NameWidth = 0.33,
        Rows = {
            {
                Key = "Skin",
                Name = "Rod Skin",
                Format = "Skin"
            },
            {
                Key = "Pet",
                Name = "Pet",
                Format = "Pet"
            }
        },
        InactiveColor = Color3.fromRGB(120, 120, 120),
        InviteColor = Color3.fromRGB(255, 180, 50),
        FriendColor = Color3.fromRGB(80, 160, 255),
        StrokeColor = Color3.fromRGB(20, 24, 36)
    },
    C13 = {
        Enabled = true,
        From = 2,
        Format = "PERFECT x%d!",
        PitchStep = 0.06,
        PitchMax = 1.3,
        RingMax = 3,
        RingGap = 0.12,
        RingGrow = 40
    },
    C14 = {
        Enabled = true,
        Format = "+%s",
        Stroke = 0.08,
        Width = 1,
        Height = 0.6,
        Below = 0.1,
        TickRate = 8,
        PopScale = 1.15,
        PopTime = 0.25,
        Hold = 2,
        FadeTime = 0.3,
        Gap = 3,
        Color = Color3.fromRGB(120, 255, 120),
        CandyColor = Color3.fromRGB(255, 165, 49)
    },
    C16 = {
        Enabled = true,
        MinGap = 0.08,
        Life = 2,
        Kinds = {
            Bite = "UIClick",
            Golden = "UIClick"
        }
    },
    P17Bar = {
        TrackTransparency = 0.15,
        BorderStroke = 0.08,
        TextStroke = 0.1,
        Corner = 0.5,
        LabelWidth = 0.94,
        LabelHeight = 0.86,
        FillTime = 0.35,
        Rim = 2,
        ShadeMid = 0.88,
        ShadeLow = 0.62,
        GlossTop = 0.1,
        GlossWidth = 0.96,
        GlossHeight = 0.32,
        GlossTransparency = 0.6,
        ShineWidth = 0.4,
        ShineAngle = 20,
        ShinePeak = 0.35,
        ShineTime = 0.7,
        ShineDelay = 0.15,
        Track = Color3.fromRGB(16, 20, 32),
        Stroke = Color3.fromRGB(20, 24, 36)
    },
    P17Rods = {
        Enabled = true,
        MoreFormat = "%s more",
        X = 0.5,
        Y = 0.27,
        Width = 0.8,
        Height = 0.062,
        Color = Color3.fromRGB(94, 234, 74)
    },
    P17Teleport = {
        Enabled = true,
        LevelFormat = "Lv %d/%d",
        CashFormat = "%s / %s",
        X = 0.6,
        Y = 0.677,
        Width = 0.2,
        Height = 0.2,
        LevelColor = Color3.fromRGB(92, 255, 241),
        CashColor = Color3.fromRGB(94, 234, 74)
    },
    P18 = {
        Enabled = true,
        BaitsTab = "Baits",
        TeleportPanel = "Teleport",
        Stand = "NPC_Upgrades",
        BeamSeconds = 20,
        ArriveDistance = 12,
        CheckSeconds = 0.5,
        NoStandText = "Upgrades are sold at the stand in every world",
        NoStandDuration = 4,
        Text = "?",
        StopText = "X",
        X = -0.03,
        Y = 0.36,
        Width = 0.11,
        GoalLeft = 0.126,
        Corner = 0.1,
        LabelSize = 0.75,
        TextStroke = 0.081,
        BorderStroke = 0.073,
        Routes = {
            UseBaits = "Baits",
            BuyUpgrades = "Upgrades",
            UnlockWorld = "Teleport"
        },
        Font = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Bold),
        Top = Color3.fromRGB(109, 255, 93),
        Bottom = Color3.fromRGB(0, 198, 0),
        Tips = {
            Fish10 = "Keep casting. Your {Legendary} is close!",
            Uncommon5 = "{Uncommon} fish swim further out. Cast further to find them.",
            Rare10 = "{Rare} fish swim deeper. Buy {Strength} at the Upgrades stand to cast further.",
            Epic20 = "{Epic} fish swim even deeper. A better {rod} casts further.",
            Legendary25 = "{Legendary} fish need long casts. {Bait} adds luck too.",
            Level10 = "Every catch gives {XP}. Quests give extra XP.",
            Mythic5 = "{Mythic} fish swim deepest. Upgrade {Strength}, your rod and your bait."
        },
        StrokeColor = Color3.fromRGB(20, 20, 20)
    },
    U05 = {
        Enabled = false,
        OpenTime = 0.3,
        Overshoot = 1.045,
        OutShare = 0.6,
        CloseTime = 0.18,
        ShrinkTo = 0,
        Drop = 0.04,
        BlurTime = 0.25,
        BlurSize = 8
    },
    U06 = {
        Enabled = true,
        Press = {
            Time = 0.08,
            Style = "Quad"
        },
        Release = {
            Time = 0.22,
            Style = "Back"
        },
        Hover = {
            Time = 0.15,
            Style = "Quad"
        }
    },
    V02 = {
        Enabled = true,
        PickRadius = 120,
        Vary = 0.06,
        Kinds = {
            ["Bird Flock"] = "Flap",
            ["Hot Air Balloon"] = "Balloon",
            Kite = "Balloon",
            Raft = "Wood",
            Raft_Sail = "Wood",
            Canoe = "Wood",
            Surfboard = "Wood",
            Buoye = "Hollow",
            Iceberg = "Ice",
            ["Frozen Fish"] = "Ice",
            ["Ice Floe"] = "Ice",
            Island = "Sand",
            Flat_Island = "Sand",
            ["Lily Pad"] = "Plop"
        },
        Sounds = {
            Flap = {
                Name = "U10GenWingFlutter",
                Volume = 0.55
            },
            Balloon = {
                Name = "PotionPop",
                Volume = 0.6
            },
            Wood = {
                Name = "U9BootThud",
                Volume = 0.6
            },
            Hollow = {
                Name = "HollowThud",
                Volume = 0.5
            },
            Ice = {
                Name = "U10GenGlassCrack",
                Volume = 0.45
            },
            Sand = {
                Name = "CaveSnowThud",
                Volume = 0.55
            },
            Plop = {
                Name = "U9Plop",
                Volume = 0.55
            }
        }
    },
    W11 = {
        Enabled = true,
        Text = "Night Fishing",
        NightFrom = 0.5,
        LampDepth = 4,
        DayShare = 0.35,
        Step = 0.02,
        CheckEvery = 0.5,
        Tint = Color3.fromRGB(170, 190, 255),
        LampNames = { "lantern", "latern", "lamp", "lighthouse" }
    },
    W09 = {
        Enabled = true,
        Before = 90,
        Near = 1,
        CheckEvery = 0.25,
        Finales = {
            Thunder = {
                Kind = "Strike",
                Count = 3,
                Gap = 0.35
            },
            Blizzard = {
                Kind = "IceSpike",
                Count = 4,
                Gap = 0.18
            },
            Volcano = {
                Kind = "Meteor",
                Count = 3,
                Gap = 0.5
            },
            Cosmic = {
                Kind = "Meteor",
                Count = 5,
                Gap = 0.3
            },
            Rain = {
                Kind = "Cloudburst",
                Count = 2,
                Gap = 0.6
            },
            Cursed = {
                Kind = "Wraith",
                Count = 1,
                Gap = 0
            },
            YinYang = {
                Kind = "KoiDance",
                Count = 3,
                Gap = 1.3
            },
            Toxic = {
                Kind = "Geyser",
                Count = 3,
                Gap = 0.4
            },
            Bloodmoon = {
                Kind = "Eyes",
                Count = 2,
                Gap = 0.8
            }
        }
    },
    S09 = {
        Enabled = true,
        Window = 10,
        HeaderFormat = "%s sent you",
        ButtonText = "Thanks! ♥",
        ToastFormat = "%s says thanks for the %s!",
        Hearts = 9,
        Heart = "♥",
        HeartStroke = 0.08,
        HeartSize = 0.16,
        BurstWidth = 260,
        BurstHeight = 220,
        Above = 3.5,
        Fan = 120,
        Reach = 0.45,
        Tilt = 18,
        Stagger = 0.06,
        BurstTime = 0.9,
        Sound = "BubblePop",
        SoundVolume = 0.35,
        ToastColor = Color3.fromRGB(255, 140, 180),
        HeartColor = Color3.fromRGB(255, 105, 150),
        HeartStrokeColor = Color3.fromRGB(60, 20, 35)
    },
    W10 = {
        Enabled = true,
        BodyMin = 1.5,
        BodyMax = 10,
        Linger = 1.2,
        Kinds = {
            Frozen = "Frost",
            Wet = "Rain",
            Cosmic = "Star",
            Bloodlit = "Moon"
        },
        Frost = {
            Time = 0.75,
            Fill = 0.55,
            FlakeSize = 0.18,
            Rate = 30,
            LandSound = "U10GenGlassCrack",
            LandVolume = 0.5,
            LandPitch = 1.1,
            BurstSize = 0.14,
            BurstSpeed = 3,
            BurstFall = -12,
            BurstCount = 16,
            Color = Color3.fromRGB(150, 220, 255),
            Edge = Color3.fromRGB(235, 250, 255)
        },
        Rain = {
            Time = 0.6,
            Height = 5,
            StreakSize = 0.12,
            Speed = 40,
            Rate = 40,
            LandSound = "FishLeapPlop2",
            LandVolume = 0.5,
            LandPitch = 1,
            BurstSize = 0.1,
            BurstSpeed = 3.5,
            BurstFall = -15,
            BurstCount = 18,
            Color = Color3.fromRGB(150, 200, 255)
        },
        Star = {
            Time = 0.7,
            Height = 6,
            Side = 3,
            HeadSize = 0.35,
            Rate = 40,
            Tail = 0.25,
            StartSound = "Twinkle",
            StartVolume = 0.3,
            StartPitch = 1.2,
            LandSound = "Twinkle",
            LandVolume = 0.45,
            LandPitch = 0.8,
            BurstSize = 0.16,
            BurstSpeed = 3,
            BurstFall = 0,
            BurstCount = 18,
            Color = Color3.fromRGB(180, 140, 255)
        },
        Moon = {
            Time = 0.9,
            Height = 8,
            Width = 0.9,
            Narrow = 0.6,
            Peak = 0.55,
            MoteGlow = 0.6,
            MoteSize = 0.08,
            Rate = 14,
            LandSound = "U9EggThud",
            LandVolume = 0.5,
            LandPitch = 0.7,
            BurstSize = 0.12,
            BurstSpeed = 2.5,
            BurstFall = 2,
            BurstCount = 14,
            Color = Color3.fromRGB(220, 40, 50)
        }
    },
    W10Early = {
        Enabled = true,
        Lead = 26,
        MinLead = 16,
        DiveZone = 14,
        ScreenMargin = -0.06,
        CatchMargin = 1,
        PaceMin = 0.4
    },
    C15 = {
        Enabled = true,
        OneIn = 12,
        MinFlight = 1.2,
        MinQuality = 0.55,
        AfterLaunch = 0.3,
        AfterContact = 0.7,
        BeforeContact = 0.6,
        MinRoom = 0.25,
        LongShare = 0.5,
        BeyondMin = 30,
        BeyondMax = 90,
        Across = 50,
        EdgeMargin = 0.15,
        MaxDistance = 260,
        LaneClear = 35,
        Clearance = 60,
        Tries = 10,
        PodShare = 0.7,
        PodMin = 3,
        PodMax = 5,
        PodGapMin = 0.12,
        PodGapMax = 0.3,
        PodSpacing = 6,
        PodJitter = 3,
        TailSize = 1.6,
        TailGap = 0.45,
        TailStep = 6,
        TailEcho = 0.5,
        CheckEvery = 0.2
    },
    W15 = {
        Enabled = true,
        Delay = 1.5,
        SwimTime = 2.6,
        Slack = 4,
        Reach = 140,
        RoarSpeed = 0.95,
        RoarGain = 1,
        CheckEvery = 0.25
    },
    U2_07 = {
        Enabled = true,
        BusyAction = "Busy",
        BusyText = "Someone is reeling this"
    },
    U2_08 = {
        Enabled = true,
        PassengerText = "The driver reels this",
        TradeText = "Trade %d Doubloons for a Pearl (you have %d)"
    },
    U3_05 = {
        Enabled = true,
        Delay = 5,
        Text = "%d new fish surfaced in the Haunted Hollow! %d left to find.",
        Tint = Color3.fromRGB(255, 140, 40),
        Fish = {
            "Nightwing Batfish",
            "Pumpkin Cat Tuna",
            "Pharaoh Mummyfish",
            "Pumpkin Jaws",
            "Phantom Jelly",
            "Phantomfin Relic",
            "Stitchjaw Angler",
            "Sheet Ghost",
            "Bonecrusher of Blackwater",
            "Bloodmoon Dragonfish",
            "Spectral Bonejaw",
            "Voidbloom Kraken"
        }
    },
    U4_01 = {
        Enabled = true,
        Mutation = "Pearl",
        Window = 5,
        Text = "This fish has a <font color=\"#F6E8F4\">Pearl</font>! Press again to replace it",
        Guards = {
            YinYang = "This fish is <font color=\"#FFD070\">YinYang</font> and no scroll can give it back! Press again to replace it"
        }
    },
    U4_04 = {
        Enabled = true,
        Beads = 22,
        Glints = 8,
        BeadSize = 0.55,
        GlintSize = 0.7,
        Life = 1.6,
        Speed = 4,
        Rise = 3,
        Drag = 2,
        Light = 0.25,
        BeadColor = Color3.fromRGB(250, 240, 250),
        BeadEdge = Color3.fromRGB(205, 182, 228)
    },
    U7_05 = {
        Enabled = true,
        ObjectText = "Star Upgrader: 2 matching pets"
    },
    U9_02 = {
        Enabled = true,
        Tag = " <font color=\"#6FD8FF\">BOAT +%d%%</font>"
    },
    U9_03 = {
        Enabled = true,
        PerWorld = 6,
        Format = "  ·  %s"
    },
    U11_04 = {
        Enabled = true,
        EmptyText = "Rod Trails: a bait trail + Luck for this rod"
    },
    U11_05 = {
        Enabled = true,
        Delay = 6,
        Text = "Roll a Rod Trail in the ice cave for extra Luck!",
        Tint = Color3.fromRGB(120, 210, 255)
    },
    CastFeel = {
        Enabled = true,
        EarlySwing = true,
        SwingMinRate = 0.6,
        SwingWaitRate = 0.12,
        ReplyBlend = 0.4,
        ReplyMax = 0.6,
        Draw = true,
        DrawDeg = 8,
        DrawRamp = 1.1,
        DrawFlick = 0.9,
        ContactHold = true,
        HoldSuper = 0.06,
        HoldDestroy = 0.06,
        HoldBurst = 0.035,
        HoldRejoin = 0.22,
        HoldHopShare = 0.6,
        HoldMaxStuds = 9
    }
}
