-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Tiers = {
        High = {
            Quality = 1,
            From = 0.8,
            TileTarget = 140
        },
        Medium = {
            Quality = 0.6,
            From = 0.5,
            TileTarget = 200
        },
        Low = {
            Quality = 0.35,
            From = 0,
            TileTarget = 280
        }
    },
    MinQuality = 0.25,
    DebugLog = false,
    LightExponent = 0.5,
    IdentityLive = 20,
    IdentityFloor = 0.3,
    StackBelow = 0.8,
    StackExponent = 0.35,
    TileStackGrowth = 0.15,
    TileTargetMax = 320,
    RainingPart = "RainingParticles",
    RainStackExponent = 0.6,
    RainStackFloor = 0.3,
    Stack = {
        Secondary = 0.6,
        MomentStretch = 2.2
    },
    LiveBudget = {
        High = 6000,
        Medium = 3600,
        Low = 2000
    },
    NearBudget = {
        High = 2400,
        Medium = 1500,
        Low = 800
    },
    IslandDecks = true,
    DeckSpan = 200,
    DeckLiveMin = 40,
    MaxLivePerModel = 8000,
    ManualQualityLow = 3,
    ManualQualityMedium = 6,
    SampleDelay = 8,
    SampleSeconds = 3,
    FpsLow = 24,
    FpsMedium = 40,
    WindowSeconds = 2,
    TargetFps = 50,
    BaselineShare = 0.85,
    Headroom = 1.1,
    BadWindows = 2,
    GoodWindows = 5,
    StepDown = 0.15,
    StepUp = 0.1,
    HitchSeconds = 0.25,
    StartGrace = 3,
    SettleSeconds = 4,
    RaiseRegret = 20,
    RaiseHold = 180
}
