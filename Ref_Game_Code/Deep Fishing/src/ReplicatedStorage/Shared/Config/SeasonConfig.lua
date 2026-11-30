-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Id = 2,
    Name = "Frozen Deep",
    EndsAt = DateTime.fromUniversalTime(2026, 11, 29, 16).UnixTimestamp,
    XPPerTier = 2500,
    CatchXP = 10,
    DailyGiftXP = 250,
    SeasonFishXP = 250,
    DAILY_QUESTS = 3,
    TideMultiplier = 2,
    TidePeriod = 3600,
    TideLength = 300,
    SeasonFishChance = 0.008333333333333333,
    SeasonFish = { "Frostshell Ammonite", "Woolly Pufferfish", "Tundra Trilobite", "Mammoth Grouper", "Sabertooth Barracuda", "Frozen Sawjaw", "Glacier Tyrant", "The Aurora Elder" },
    PremiumProduct = "Golden Line",
    FishXPBoost = 0.1,
    SkipProduct = "Season Tier Skip",
    Skip10Product = "Season Tier Skip 10",
    ResetProduct = "Season Reset",
    Zones = {
        {
            Name = "Ice Shelf",
            From = 1,
            Top = Color3.fromRGB(206, 238, 250),
            Bottom = Color3.fromRGB(60, 140, 196),
            Accent = Color3.fromRGB(215, 246, 255)
        },
        {
            Name = "Glacier Deep",
            From = 7,
            Top = Color3.fromRGB(44, 112, 170),
            Bottom = Color3.fromRGB(22, 62, 120),
            Accent = Color3.fromRGB(170, 228, 255)
        },
        {
            Name = "Deep Freeze",
            From = 16,
            Top = Color3.fromRGB(16, 40, 90),
            Bottom = Color3.fromRGB(8, 20, 52),
            Accent = Color3.fromRGB(140, 210, 255)
        },
        {
            Name = "Frozen Abyss",
            From = 25,
            Top = Color3.fromRGB(8, 14, 38),
            Bottom = Color3.fromRGB(3, 4, 14),
            Accent = Color3.fromRGB(150, 255, 215)
        }
    },
    Theme = {
        TideName = "Frost Hour",
        SummonName = "Glacier Heart",
        GlassDarken = 0.8,
        VignetteShallow = 0.85,
        VignetteDeep = 0.1,
        SnowImage = "rbxassetid://42427179",
        SnowShallow = 0.3,
        SnowDeep = 0.55,
        SnowSpin = 25,
        FrostDeep = 0.6,
        IceIntro = true,
        Above = Color3.fromRGB(232, 247, 255),
        GlassTint = Color3.fromRGB(8, 26, 52),
        VignetteAbyss = Color3.fromRGB(0, 36, 52),
        SnowSize = { 8, 16 },
        Sparks = {
            Color3.fromRGB(90, 255, 190),
            Color3.fromRGB(90, 245, 255),
            Color3.fromRGB(170, 120, 255)
        },
        AbyssSpark = Color3.fromRGB(120, 255, 200),
        Eyes = Color3.fromRGB(111, 243, 255)
    },
    Quests = {
        Catches25 = {
            Type = "Catches",
            Goal = 25,
            XP = 150,
            Text = "Make 25 catches"
        },
        Catches60 = {
            Type = "Catches",
            Goal = 60,
            XP = 200,
            Text = "Make 60 catches"
        },
        Fish300 = {
            Type = "CatchFish",
            Goal = 300,
            XP = 150,
            Text = "Catch 300 fish"
        },
        Fish750 = {
            Type = "CatchFish",
            Goal = 750,
            XP = 200,
            Text = "Catch 750 fish"
        },
        Sell500 = {
            Type = "SellFish",
            Goal = 500,
            XP = 150,
            Text = "Sell 500 fish"
        },
        Perfect10 = {
            Type = "PerfectCasts",
            Goal = 10,
            XP = 150,
            Text = "Land 10 Perfect Casts"
        },
        Mutated25 = {
            Type = "CatchMutated",
            Goal = 25,
            XP = 200,
            Text = "Catch 25 mutated fish"
        }
    }
}

local function potion(p1, p2) -- line: 95
    return {
        Type = "Potion",
        Name = p1,
        Amount = p2
    }
end

local function coinCasts(p3) -- line: 100
    return {
        Type = "Currency",
        Name = "Coins",
        Casts = p3
    }
end

local function summon(p4) -- line: 104
    return {
        Type = "Summon",
        Name = "Glacier Heart",
        Amount = p4
    }
end

local function cage(p5) -- line: 108
    return {
        Type = "Cage",
        Name = "Rusty Deep Cage",
        Amount = p5
    }
end

local function boat(p6) -- line: 112
    return {
        Type = "Boat",
        Amount = 1,
        Name = p6
    }
end

local function featured(p7) -- line: 118
    p7.Featured = true

    return p7
end

local function chest(p8, p9) -- line: 123
    return {
        Type = "Chest",
        Name = p8,
        Amount = p9
    }
end

local function scroll(p10, p11) -- line: 127
    return {
        Type = "Scroll",
        Name = p10,
        Amount = p11
    }
end

local function skin(p12) -- line: 131
    return {
        Type = "Skin",
        Amount = 1,
        Name = p12
    }
end

t1.Tiers = {
    {
        Free = {
            Type = "Potion",
            Name = "Luck",
            Amount = 1
        },
        Premium = {
            Type = "Summon",
            Name = "Glacier Heart",
            Amount = 1
        }
    },
    {
        Free = {
            Type = "Currency",
            Name = "Coins",
            Casts = 20
        },
        Premium = {
            Type = "Currency",
            Name = "Coins",
            Casts = 60
        }
    },
    {
        Free = {
            Type = "Potion",
            Name = "XP",
            Amount = 1
        },
        Premium = {
            Type = "Potion",
            Name = "XP",
            Amount = 3
        }
    },
    {
        Free = {
            Type = "Chest",
            Name = "Mythical Lucky Chest",
            Amount = 1
        },
        Premium = {
            Type = "Chest",
            Name = "Mythical Lucky Chest",
            Amount = 3
        }
    },
    {
        Free = {
            Type = "Scroll",
            Name = "Mutation Scroll",
            Amount = 1
        },
        Premium = {
            Type = "Scroll",
            Name = "Mutation Scroll",
            Amount = 3
        }
    },
    {
        Free = {
            Type = "Potion",
            Name = "Coins",
            Amount = 1
        },
        Premium = {
            Type = "Potion",
            Name = "Coins",
            Amount = 3
        }
    },
    {
        Free = {
            Type = "Potion",
            Name = "Capacity",
            Amount = 1
        },
        Premium = {
            Type = "Potion",
            Name = "Capacity",
            Amount = 3
        }
    },
    {
        Free = {
            Type = "Chest",
            Name = "Godly Lucky Chest",
            Amount = 1
        },
        Premium = {
            Type = "Chest",
            Name = "Godly Lucky Chest",
            Amount = 3
        }
    },
    {
        Free = {
            Type = "Currency",
            Name = "Coins",
            Casts = 40
        },
        Premium = {
            Type = "Currency",
            Name = "Coins",
            Casts = 120
        }
    },
    {
        Free = {
            Type = "Summon",
            Name = "Glacier Heart",
            Amount = 1,
            Featured = true
        },
        Premium = {
            Type = "Summon",
            Name = "Glacier Heart",
            Amount = 3,
            Featured = true
        }
    },
    {
        Free = {
            Type = "Potion",
            Name = "Mutation",
            Amount = 1
        },
        Premium = {
            Type = "Potion",
            Name = "Mutation",
            Amount = 3
        }
    },
    {
        Free = {
            Type = "Potion",
            Name = "Luck",
            Amount = 2
        },
        Premium = {
            Type = "Potion",
            Name = "Luck",
            Amount = 6
        }
    },
    {
        Free = {
            Type = "Cage",
            Name = "Rusty Deep Cage",
            Amount = 2
        },
        Premium = {
            Type = "Cage",
            Name = "Rusty Deep Cage",
            Amount = 6
        }
    },
    {
        Free = {
            Type = "Potion",
            Name = "XP",
            Amount = 2
        },
        Premium = {
            Type = "Potion",
            Name = "XP",
            Amount = 6
        }
    },
    {
        Free = {
            Type = "Scroll",
            Name = "Enchant Stone",
            Amount = 1
        },
        Premium = {
            Type = "Boat",
            Name = "Frostbreaker",
            Amount = 1,
            Featured = true
        }
    },
    {
        Free = {
            Type = "Currency",
            Name = "Coins",
            Casts = 60
        },
        Premium = {
            Type = "Currency",
            Name = "Coins",
            Casts = 180
        }
    },
    {
        Free = {
            Type = "Chest",
            Name = "Godly Lucky Chest",
            Amount = 2
        },
        Premium = {
            Type = "Chest",
            Name = "Godly Lucky Chest",
            Amount = 5
        }
    },
    {
        Free = {
            Type = "Potion",
            Name = "Coins",
            Amount = 2
        },
        Premium = {
            Type = "Potion",
            Name = "Coins",
            Amount = 6
        }
    },
    {
        Free = {
            Type = "Scroll",
            Name = "Ultra Mutation Scroll",
            Amount = 1
        },
        Premium = {
            Type = "Scroll",
            Name = "Ultra Mutation Scroll",
            Amount = 2
        }
    },
    {
        Free = {
            Type = "Potion",
            Name = "Capacity",
            Amount = 2
        },
        Premium = {
            Type = "Potion",
            Name = "Capacity",
            Amount = 6
        }
    },
    {
        Free = {
            Type = "Scroll",
            Name = "Ultra Enchant Stone",
            Amount = 1
        },
        Premium = {
            Type = "Scroll",
            Name = "Ultra Enchant Stone",
            Amount = 2
        }
    },
    {
        Free = {
            Type = "Summon",
            Name = "Glacier Heart",
            Amount = 1
        },
        Premium = {
            Type = "Summon",
            Name = "Glacier Heart",
            Amount = 2
        }
    },
    {
        Free = {
            Type = "Potion",
            Name = "Mutation",
            Amount = 2
        },
        Premium = {
            Type = "Potion",
            Name = "Mutation",
            Amount = 6
        }
    },
    {
        Free = {
            Type = "Chest",
            Name = "Secret Lucky Chest",
            Amount = 1
        },
        Premium = {
            Type = "Chest",
            Name = "Secret Lucky Chest",
            Amount = 3
        }
    },
    {
        Free = {
            Type = "Potion",
            Name = "Luck",
            Amount = 3
        },
        Premium = {
            Type = "Potion",
            Name = "Luck",
            Amount = 9
        }
    },
    {
        Free = {
            Type = "Currency",
            Name = "Coins",
            Casts = 100
        },
        Premium = {
            Type = "Currency",
            Name = "Coins",
            Casts = 300
        }
    },
    {
        Free = {
            Type = "Chest",
            Name = "Secret Lucky Chest",
            Amount = 2
        },
        Premium = {
            Type = "Chest",
            Name = "Secret Lucky Chest",
            Amount = 5
        }
    },
    {
        Free = {
            Type = "Scroll",
            Name = "Ultra Mutation Scroll",
            Amount = 1
        },
        Premium = {
            Type = "Scroll",
            Name = "Ultra Mutation Scroll",
            Amount = 3
        }
    },
    {
        Free = {
            Type = "Summon",
            Name = "Glacier Heart",
            Amount = 1
        },
        Premium = {
            Type = "Summon",
            Name = "Glacier Heart",
            Amount = 3
        }
    },
    {
        Free = {
            Type = "Skin",
            Name = "Snowflake Sigil Rod",
            Amount = 1,
            Featured = true
        },
        Premium = {
            Type = "Skin",
            Name = "Winter Monarch Rod",
            Amount = 1,
            Featured = true
        }
    }
}
t1.MaxTier = #t1.Tiers

local BalancePass = require(script.Parent.BalancePass)
local SeasonTierXP = if BalancePass.Enabled then BalancePass.Values.SeasonTierXP else nil

t1.TierCosts = {}

local t37 = {
    [0] = 0
}

for i = 1, t1.MaxTier do
    local v1 = false

    if type(SeasonTierXP) == "table" and type(SeasonTierXP[i]) == "number" then
        v1 = SeasonTierXP[i] > 0
    end

    local v3 = if v1 then SeasonTierXP[i] else t1.XPPerTier

    t1.TierCosts[i] = v3
    t37[i] = t37[i - 1] + v3
end

t1.MaxXP = t37[t1.MaxTier]

function t1.DayNumber(p13) -- line: 185
    return (math.floor(p13 / 86400))
end

function t1.SecondsUntilNextDay(p14) -- line: 189
    return 86400 - p14 % 86400
end

function t1.IsActive(p15) -- line: 193
    -- upvalues: t1 (copy)
    return p15 < t1.EndsAt
end

function t1.IsHighTide(p16) -- line: 197
    -- upvalues: t1 (copy)
    return p16 % t1.TidePeriod >= t1.TidePeriod - t1.TideLength
end

function t1.TideSeconds(p17) -- line: 202
    -- upvalues: t1 (copy)
    local v5 = p17 % t1.TidePeriod
    local v6 = t1.TidePeriod - t1.TideLength

    if v6 <= v5 then
        return t1.TidePeriod - v5
    end

    return v6 - v5
end

function t1.XPForTier(p18) -- line: 212
    -- upvalues: t1 (copy), t37 (copy)
    return t37[math.clamp(math.floor(p18), 0, t1.MaxTier)]
end

function t1.TierCost(p19) -- line: 217
    -- upvalues: t1 (copy)
    return t1.TierCosts[math.clamp(math.floor(p19), 1, t1.MaxTier)]
end

function t1.TierFromXP(p20) -- line: 221
    -- upvalues: t1 (copy), t37 (copy)
    local n1 = 0

    while n1 < t1.MaxTier and t37[n1 + 1] <= p20 do
        n1 += 1
    end

    return n1
end

function t1.XPClaimable(p21, p22) -- line: 231
    -- upvalues: t1 (copy)
    return t1.IsActive(p22) and (p21 or 0) < t1.MaxXP
end

function t1.ZoneFor(p23) -- line: 235
    -- upvalues: t1 (copy)
    local v9 = t1.Zones[1]

    for _, v10 in ipairs(t1.Zones) do
        if v10.From <= p23 then
            v9 = v10
        end
    end

    return v9
end

function t1.FishFound(p24) -- line: 246
    -- upvalues: t1 (copy)
    local v11

    if type(p24) ~= "table" then
        v11 = 0

        return v11
    end

    v11 = 0

    for _, v12 in ipairs(t1.SeasonFish) do
        if p24[v12] then
            v11 += 1
        end
    end

    return v11
end

function t1.FishMultiplier(p25) -- line: 258
    -- upvalues: t1 (copy)
    return 1 + t1.FishXPBoost * t1.FishFound(p25)
end

return t1
