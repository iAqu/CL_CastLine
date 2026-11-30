-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    XPPerRarity = {
        Common = 6,
        Uncommon = 18,
        Rare = 52,
        Epic = 150,
        Legendary = 430,
        Mythic = 4800,
        Secret = 390000,
        Exotic = 870000,
        Divine = 2E+06
    }
}

function t1.XPForRarity(p1) -- line: 53
    -- upvalues: t1 (copy)
    return t1.XPPerRarity[p1] or t1.XPPerRarity.Common
end

require(script.Parent.BalancePass).Apply("XPPerRarity", t1.XPPerRarity)
t1.LuckPerLevel = 0.8

function t1.LuckForLevel(p2) -- line: 67
    -- upvalues: t1 (copy)
    return math.max((p2 or 1) - 1, 0) * t1.LuckPerLevel
end

local t2 = { 0 }

function t1.TotalXPForLevel(p3) -- line: 85
    -- upvalues: t2 (copy)
    if p3 <= 1 then
        return 0
    end

    for i = #t2, p3 - 1 do
        t2[i + 1] = t2[i] + i ^ 2 * 200
    end

    return (math.floor(t2[p3]))
end

function t1.LevelFromXP(p4) -- line: 95
    -- upvalues: t1 (copy)
    local n1 = 1

    while t1.TotalXPForLevel(n1 + 1) <= p4 do
        n1 += 1
    end

    return n1
end

return t1
