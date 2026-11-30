-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Cooldown = 72000,
    NormalDays = 7,
    WeekDays = 7,
    CycleWeeks = 3,
    LuckDuration = 600
}

local function luck(p1) -- line: 9
    return {
        Type = "Potion",
        Name = "Luck",
        Amount = p1
    }
end

local function item(p2, p3, p4) -- line: 13
    return {
        Type = p2,
        Name = p3,
        Amount = p4
    }
end

local function coins(p5) -- line: 17
    return {
        Type = "Currency",
        Name = "Coins",
        Amount = p5
    }
end

local function coinCasts(p6) -- line: 24
    return {
        Type = "Currency",
        Name = "Coins",
        Casts = p6
    }
end

t1.Normal = {
    {
        Type = "Currency",
        Name = "Coins",
        Amount = 1000
    },
    {
        Type = "Chest",
        Name = "Mythical Lucky Chest",
        Amount = 1
    },
    {
        Type = "Scroll",
        Name = "Mutation Scroll",
        Amount = 1
    },
    {
        Type = "Potion",
        Name = "Luck",
        Amount = 3
    },
    {
        Type = "Scroll",
        Name = "Enchant Stone",
        Amount = 1
    },
    {
        Type = "Chest",
        Name = "Godly Lucky Chest",
        Amount = 1
    },
    {
        Type = "Skin",
        Name = "Nebula Rod",
        Amount = 1
    }
}
t1.Extended = {
    {
        {
            Type = "Currency",
            Name = "Coins",
            Casts = 20
        },
        {
            Type = "Chest",
            Name = "Godly Lucky Chest",
            Amount = 1
        },
        {
            Type = "Scroll",
            Name = "Mutation Scroll",
            Amount = 2
        },
        {
            Type = "Potion",
            Name = "Luck",
            Amount = 3
        },
        {
            Type = "Scroll",
            Name = "Enchant Stone",
            Amount = 2
        },
        {
            Type = "Cage",
            Name = "Rusty Deep Cage",
            Amount = 2
        },
        {
            {
                Type = "Chest",
                Name = "Secret Lucky Chest",
                Amount = 1
            },
            {
                Type = "Scroll",
                Name = "Ultra Mutation Scroll",
                Amount = 1
            }
        }
    },
    {
        {
            Type = "Currency",
            Name = "Coins",
            Casts = 40
        },
        {
            Type = "Chest",
            Name = "Godly Lucky Chest",
            Amount = 2
        },
        {
            Type = "Scroll",
            Name = "Mutation Scroll",
            Amount = 3
        },
        {
            Type = "Potion",
            Name = "Luck",
            Amount = 6
        },
        {
            Type = "Scroll",
            Name = "Enchant Stone",
            Amount = 3
        },
        {
            Type = "Chest",
            Name = "Secret Lucky Chest",
            Amount = 1
        },
        {
            {
                Type = "Chest",
                Name = "Secret Lucky Chest",
                Amount = 2
            },
            {
                Type = "Scroll",
                Name = "Ultra Enchant Stone",
                Amount = 1
            }
        }
    },
    {
        {
            Type = "Currency",
            Name = "Coins",
            Casts = 60
        },
        {
            Type = "Chest",
            Name = "Secret Lucky Chest",
            Amount = 1
        },
        {
            Type = "Scroll",
            Name = "Ultra Mutation Scroll",
            Amount = 1
        },
        {
            Type = "Potion",
            Name = "Luck",
            Amount = 9
        },
        {
            Type = "Scroll",
            Name = "Enchant Stone",
            Amount = 3
        },
        {
            Type = "Chest",
            Name = "Secret Lucky Chest",
            Amount = 2
        },
        {
            {
                Type = "Summon",
                Name = "Glacier Heart",
                Amount = 1
            },
            {
                Type = "Scroll",
                Name = "Ultra Enchant Stone",
                Amount = 1
            }
        }
    }
}

function t1.Week(p7) -- line: 70
    -- upvalues: t1 (copy)
    return (p7 - 1) // t1.WeekDays + 1
end

function t1.Slot(p8) -- line: 74
    -- upvalues: t1 (copy)
    return (p8 - 1) % t1.WeekDays + 1
end

function t1.Multiplier(p9) -- line: 78
    -- upvalues: t1 (copy)
    if p9 < 2 then
        return 1
    end

    return (math.min(3, 1 + (p9 - 2) // t1.CycleWeeks))
end

function t1.CycleStart(p10) -- line: 85
    -- upvalues: t1 (copy)
    local CycleWeeks = t1.CycleWeeks

    return 2 + (math.max(p10, 2) - 2) // CycleWeeks * CycleWeeks
end

local function scaled(p11, p12) -- line: 90
    -- upvalues: t1 (copy)
    local t2 = {
        Type = p11.Type,
        Name = p11.Name
    }

    if p11.Casts then
        t2.Casts = p11.Casts * p12
    else
        t2.Amount = p11.Amount * p12
    end

    if t2.Type == "Potion" then
        t2.Duration = t1.LuckDuration
    end

    return t2
end

function t1.Rewards(p13) -- line: 103
    -- upvalues: t1 (copy), scaled (copy)
    local v2 = t1.Week(p13)
    local v3 = t1.Slot(p13)
    local v4, v5

    if v2 == 1 then
        v4 = t1.Normal[v3]
        v5 = 1
    else
        v4 = t1.Extended[(v2 - 2) % t1.CycleWeeks + 1][v3]
        v5 = t1.Multiplier(v2)
    end

    local t3 = {}
    local _ipairs = ipairs

    if v4.Type then
        v4 = { v4 }
    end

    for _, v6 in _ipairs(v4) do
        table.insert(t3, (scaled(v6, v5)))
    end

    return t3
end

function t1.Reward(p14) -- line: 121
    -- upvalues: t1 (copy)
    return t1.Rewards(p14)[1]
end

function t1.IsBig(p15) -- line: 125
    -- upvalues: t1 (copy)
    if t1.NormalDays < p15 then
        return t1.Slot(p15) == t1.WeekDays
    end

    return false
end

function t1.Migrate(p16, p17) -- line: 129
    -- upvalues: t1 (copy)
    local v8 = if p16 > 0 then math.max(1, p17 // 86400 - p16 // 86400) else 1

    return {
        LastClaim = 0,
        Claimed = (v8 - 1) // t1.WeekDays * t1.WeekDays,
        Unlocked = v8
    }
end

function t1.Panel(p18) -- line: 141
    -- upvalues: t1 (copy)
    if p18 and p18.Claimed >= t1.NormalDays then
        return "DailyRewardsExtended"
    end

    return "DailyRewards"
end

function t1.SecondsLeft(p19, p20) -- line: 148
    -- upvalues: t1 (copy)
    if not p19 or p19.Claimed < p19.Unlocked then
        return 0
    end

    return (math.max(0, p19.LastClaim + t1.Cooldown - p20))
end

function t1.CanClaim(p21, p22) -- line: 155
    -- upvalues: t1 (copy)
    return t1.SecondsLeft(p21, p22) <= 0
end

function t1.State(p23, p24, p25) -- line: 159
    -- upvalues: t1 (copy)
    local v11 = if p23 then p23.Claimed else 0

    if p24 <= v11 then
        return "Claimed"
    end

    if p23 and p24 <= p23.Unlocked then
        return "Claimable"
    end

    if p24 ~= v11 + 1 then
        return "Locked"
    end

    if t1.CanClaim(p23, p25) then
        return "Claimable"
    end

    return "Next"
end

return t1
