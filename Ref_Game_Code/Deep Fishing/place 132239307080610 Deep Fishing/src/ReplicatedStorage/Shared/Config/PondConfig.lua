-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    EventMutationBonus = 0.25,
    FoodStockPerSlot = 5,
    UpkeepPointsPerFishPerHour = 0.48,
    HungerMax = 100,
    HungerDrainPerHour = 8.33,
    StarvingDeathHours = 24,
    FloorDeathEmpty = 0.5,
    FloorDeathFull = 0.1,
    SimulateStepSeconds = 60,
    GrowthPerHour = 1,
    SellFraction = 0.5,
    MaxPendingHours = 8,
    OfflineHungerHours = 24,
    OfflineIncomeShare = 0.2,
    OfflineIncomeHours = 8,
    HungrySeconds = 3600,
    ClaimRadius = 80,
    AutoFeedBelow = 0.85,
    ReviveItem = "Revive Heart",
    PetBonusShiny = 1.5,
    CapacityLevels = {
        5, 6, 7, 8, 9, 10, 11, 12,
        13, 14, 15, 16, 17, 18, 19, 20
    },
    CapacityPrices = {
        15000, 50000, 2E+05, 2E+06, 1.5E+07, 1E+08, 5E+08, 2.5E+09,
        1E+10, 4E+10, 2E+11, 7.5E+11, 2.5E+12, 7.5E+12, 2.5E+13
    },
    IncomeKnots = {
        {
            Value = 100,
            PerMinute = 5
        },
        {
            Value = 1000,
            PerMinute = 35
        },
        {
            Value = 10000,
            PerMinute = 150
        },
        {
            Value = 1E+05,
            PerMinute = 600
        },
        {
            Value = 1E+06,
            PerMinute = 4000
        }
    },
    UpkeepRarityWeights = {
        Common = 1,
        Uncommon = 1.15,
        Rare = 1.3,
        Epic = 1.5,
        Legendary = 1.7,
        Mythic = 1.85,
        Secret = 2,
        Exotic = 2
    },
    FishDisplay = {
        Medium = {
            MaxSize = 1.5,
            MaxStuds = 24
        },
        Small = {
            MaxSize = 1,
            MaxStuds = 12
        }
    },
    PetBonus = {
        Common = 0.01,
        Uncommon = 0.015,
        Rare = 0.02,
        Epic = 0.03,
        Legendary = 0.04,
        Mythic = 0.06,
        Secret = 0.1,
        Exclusive = 0.06
    },
    PetBonusByPet = {
        Koala = 0.03,
        ["Guinea Pig"] = 0.04,
        Lizard = 0.06,
        Kitsune = 0.12,
        ["Inferno Dragon"] = 0.15,
        ["Golden Capybara"] = 0.03,
        ["Magma Dimetrodon"] = 0.04,
        Ankylosaurus = 0.06,
        Brachiosaurus = 0.12,
        ["T-Rex"] = 0.15,
        ["Skillet Crab"] = 0.04,
        ["Gravy Toad"] = 0.05,
        ["Cranberry Jelly"] = 0.07,
        ["Lava Pie Tortoise"] = 0.14,
        ["Drumstick Dragon"] = 0.18,
        Bat = 0.12,
        Cerberus = 0.14
    }
}

require(script.Parent.BalancePass).Apply("Pond", t1)

return t1
