-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local AutoDeleteConfig = require(script.Parent.AutoDeleteConfig)

return {
    StarterPackTimer = 0,
    ProPackOffer = 0,
    FavoritePrompted = false,
    PlaytimeGiftStage = 0,
    PlaytimeGiftReadyAt = 0,
    ProPackTimer = -1,
    IsInGroup = false,
    IsGroupRewardClaimed = false,
    IsEarlyLeaveRewardClaimed = false,
    IsEarlyLeaveRewardSeen = false,
    NextDayRewardAt = 0,
    IsNextDayRewardClaimed = false,
    LikeGoalRewarded = 0,
    OPBoost = false,
    OfflineSeconds = 0,
    LastLeave = 0,
    ComebackStage = 0,
    ComebackAwayDays = 0,
    ComebackStartedAt = 0,
    ComebackClaimDay = 0,
    IsCreator = false,
    CreatorDropWeek = 0,
    CreatorLuckWeek = 0,
    IsCreatorSkinClaimed = false,
    Cash = 0,
    CandyCorn = 0,
    CandyConverted = false,
    CandyBought = 0,
    CandyEarned = 0,
    IceShards = 0,
    IceShardsEarned = 0,
    HollowRewards = {},
    IceRewards = {},
    Harpoon = {
        Level = 1,
        Catches = 0,
        Met = false,
        Seen = {}
    },
    IceFishing = {
        Stage = "Frost",
        Line = false,
        Lost = false,
        Luck = 0,
        AutoUnlocked = false,
        AutoStop = 5,
        Aim = 0,
        Guide = false,
        Unlocked = {
            Frost = true
        },
        Best = {},
        Pity = {}
    },
    HalloweenStory = false,
    IndexSets = {},
    BossScenes = {},
    XP = 0,
    Level = 1,
    MutationRerolls = 0,
    OfflineReward = 0,
    OfflineNetLevel = 1,
    OfflineNudgeAt = 0,
    Tutorial = -1,
    TutorialGift = 0,
    RodEquipped = "Wooden Rod",
    SkinEquipped = "",
    SkinSerialEquipped = 0,
    SkinDisplayed = "",
    SkinDisplaySerial = 0,
    TitleEquipped = "",
    TitleAutoEquipped = false,
    Achievements = {
        Claimed = {},
        Counters = {
            Angler = 0,
            Perfectionist = 0,
            LongShot = 0,
            Discovery = 0,
            MutationManiac = 0
        }
    },
    GroupRank = 0,
    Skins = {},
    Rods = {
        ["Wooden Rod"] = {}
    },
    GearRods = {},
    Boats = {},
    ActiveBaits = {},
    Upgrades = {
        Capacity = 0,
        Strength = 0,
        Weight = 0,
        Bounce = 0
    },
    WorldUpgrades = {},
    BadLuck = {},
    Gamepasses = {},
    Inventory = {},
    EquippedFish = {},
    EquippedPets = {},
    PondPets = {},
    PondLikes = 0,
    PondLikesGiven = {},
    PlacedEggs = {},
    PetCatch = false,
    PetCatch2 = false,
    HotbarItems = {},
    HotbarOrder = {},
    Settings = {
        Music = true,
        SFX = true,
        PartyInvites = "Everyone",
        PondVisitors = "Everyone",
        AutoFeed = false,
        GlobalRecords = true,
        RareCutscene = "All",
        FishMagnet = true,
        TeleportCutscene = true,
        HidePets = false,
        HideOwnPets = false,
        DoubleSpeed = false,
        HideOtherCatches = false,
        OthersVFX = true,
        WeatherEffects = "Auto",
        BaitMode = "Auto",
        PondFishSize = "Default",
        QuestsOpen = true,
        QuestsSeenDay = 0,
        TradeRequests = "Everyone"
    },
    PendingCrates = {},
    PendingUnbox = {},
    AutoDelete = AutoDeleteConfig.Defaults(),
    AutoSell = AutoDeleteConfig.Defaults(),
    AutoLock = "None",
    Potions = {},
    PotionsPausedAt = 0,
    CatchStreak = {
        Count = 0,
        Remaining = 0,
        Lost = 0
    },
    RelicCharges = {},
    Referral = {
        LinkedWithUserId = 0,
        IsClaimed = false
    },
    Codes = {},
    SecretCode = "",
    SecretCodeRedeemed = false,
    AdRewards = {},
    DailyClaimable = {
        Day = 0,
        Reward = "",
        Free = false,
        AdWatched = false,
        AdClaimed = false
    },
    GiftIntents = {},
    ClaimedGifts = {},
    GiftInbox = {},
    TradeReceipts = {},
    TradeBan = false,
    Crew = {
        Id = "",
        LeftAt = 0,
        Prompted = false,
        Week = 0,
        Points = 0,
        Day = 0,
        Today = {},
        Chests = {},
        Invites = {},
        Sent = {},
        LevelRewards = {}
    },
    Quests = {},
    Season = {},
    Index = {
        Fish = {},
        Items = {}
    },
    Daily = {
        Timestamp = 0,
        TotalDays = 0,
        CurrentDay = 1,
        LastLost = 0,
        Streak = 0
    },
    PondSeen = false,
    ScrollSeen = false,
    FoundKeys = {},
    SunkenToken = {
        Serial = 0,
        FoundAt = 0,
        Seen = false,
        ActivatedAt = 0,
        Reminded = 0,
        Claims = {}
    },
    ChestPity = {},
    ShopPity = {},
    CraftJobs = {},
    CraftJob = false,
    Maze = {
        KeyInserted = false,
        RodUnlocked = false,
        Slots = {}
    },
    Cave = {
        KeyInserted = false,
        RodUnlocked = false,
        Slots = {}
    },
    Volcano = {
        KeyInserted = false,
        RodUnlocked = false,
        Slots = {}
    },
    Jungle = {
        KeyInserted = false,
        RodUnlocked = false,
        Slots = {},
        Buttons = {},
        Keys = {}
    },
    Roots = {
        Unlocked = false,
        Steps = {},
        Progress = {}
    },
    Thanksgiving = {
        Claimed = false,
        Recipe = 1,
        FeastClaimed = false,
        Given = {},
        Cooked = {}
    },
    HorsemanQuest = {
        Started = false,
        Claimed = false,
        Casts = 0,
        Pieces = {},
        Given = {}
    },
    AutoSpinSeen = false,
    FightSeen = false,
    RerollStops = {},
    RerollMisses = 0,
    Abilities = {
        Equipped = "",
        Since = 0,
        Rolls = 0,
        Pity = 0,
        Owned = {}
    },
    PondGuide = -1,
    Alerts = {},
    Pond = {
        Stock = 0,
        LastTick = 0,
        PendingIncome = 0,
        OfflineCash = 0,
        Level = 1,
        Fish = {},
        Fed = {}
    },
    Vault = {
        Level = 1,
        Fish = {}
    },
    BigMouth = {
        Luck = 0,
        Feeds = 0,
        Progress = 0,
        Goal = 0,
        ReadyAt = 0,
        MilestoneClaimed = false
    },
    World = "World 1",
    UnlockedWorlds = {
        ["World 1"] = true
    },
    Badges = {},
    Leaderboard = {
        LastSave = 0,
        Data = {},
        Ranks = {}
    },
    Experiments = {},
    Funnels = {
        Rod = 0,
        Bait = 0,
        Upgrade = 0,
        Quest = 0,
        Pond = 0
    },
    PurchaseLog = {},
    ThrowCharges = {},
    Stats = {
        FirstJoin = 0,
        Sessions = 0,
        Casts = 0,
        PerfectCasts = 0,
        FishSeen = 0,
        FishCaught = 0,
        BestHaul = 0,
        BestDistance = 0,
        LongestThrow = 0,
        ThrowRecordsSeeded = false,
        DeepestDepth = 0,
        CoinsEarned = 0,
        CoinsSpent = 0,
        PeakCash = 0,
        BiggestSale = 0,
        Sales = 0,
        FishSales = 0,
        CoinsEarnedFromSales = 0,
        RobuxSpent = 0,
        SecondsPlayed = 0,
        BestStreak = 0,
        Bounces = 0,
        KgCaught = 0,
        NightCatches = 0,
        RerollSpins = 0,
        Rekins = 0,
        LongestThrowByWorld = {},
        RankedThrowByWorld = {},
        HeaviestFish = {
            Name = "",
            Kg = 0
        },
        RarestFish = {
            Name = "",
            Rarity = "",
            Rank = 0
        },
        Mutations = {},
        Rarities = {}
    }
}
