-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    CooldownSeconds = 43200,
    SkipProduct = "Skip Big Mouth Timer",
    FeedTarget = 6,
    Snap = function(p1) -- Snap | line: 75
        if p1 <= 0 then
            return 0
        end

        local v2 = 10 ^ math.floor((math.log10(p1))) / 2

        return (math.max(math.round(p1 / v2) * v2, 1))
    end,
    TypicalCatchKg = function(p2, p3, p4) -- TypicalCatchKg | line: 86
        if p4 <= 0 then
            return 1
        end

        local t2 = {}

        for v5, v6 in pairs(p3) do
            local v7 = p2.Items[v5]

            if v7 then
                table.insert(t2, {
                    kg = v7.Weight or 1,
                    p = v6 / p4
                })
            end
        end

        if #t2 == 0 then
            return 1
        end

        table.sort(t2, function(p5, p6) -- line: 101
            return p5.kg < p6.kg
        end)

        local n1 = 0
        local n2 = 0

        for _, v8 in ipairs(t2) do
            local v10 = math.min(v8.p, 0.95 - n1)

            if v10 <= 0 then
                break
            end

            n2 += v10 * v8.kg
            n1 += v10
        end

        if n1 <= 0 then
            return 1
        end

        return n2 / n1 * 1.5348
    end
}

function t1.GoalFor(p7, p8, p9) -- line: 121
    -- upvalues: t1 (copy)
    return t1.Snap(t1.FeedTarget * t1.TypicalCatchKg(p7, p8, p9))
end

t1.LuckFirstBonus = 0.1
t1.LuckFirstCount = 5
t1.LuckLaterBonus = 0.05
t1.LuckCap = 2

function t1.State(p10) -- line: 144
    local v11 = p10 and p10.BigMouth

    return if type(v11) == "table" then v11 else nil
end

function t1.LuckFor(p11) -- line: 153
    -- upvalues: t1 (copy)
    local v12 = t1.State(p11)

    return (math.clamp(v12 and tonumber(v12.Luck) or 0, 0, t1.LuckCap))
end

function t1.LuckStepFor(p12, p13) -- line: 162
    -- upvalues: t1 (copy)
    if t1.LuckCap <= p13 then
        return 0
    end

    return (math.min(if p12 < t1.LuckFirstCount then t1.LuckFirstBonus else t1.LuckLaterBonus, t1.LuckCap - p13))
end

function t1.IsMaxed(p14) -- line: 172
    -- upvalues: t1 (copy)
    return t1.LuckFor(p14) >= t1.LuckCap
end

t1.MilestoneReward = {
    Type = "Fish",
    Name = "Big Mouth",
    Amount = 1,
    Label = "the BIG MOUTH FISH"
}

function t1.EarnsMilestone(p15, p16) -- line: 197
    -- upvalues: t1 (copy)
    if type(p15) ~= "table" then
        return false
    end

    if t1.LuckCap <= p16 then
        return p15.MilestoneClaimed ~= true
    end

    return false
end

function t1.Percent(p17) -- line: 204
    return string.format("%d%%", (math.round(p17 * 100)))
end

t1.Rewards = {
    {
        Weight = 358,
        Type = "Potion",
        Name = "Luck",
        Amount = 1,
        Label = "Luck Potion"
    },
    {
        Weight = 240,
        Type = "Bait",
        Name = "Void Bait",
        Amount = 2,
        Label = "x2 Void Bait"
    },
    {
        Weight = 210,
        Type = "Chest",
        Name = "Mythical Lucky Chest",
        Amount = 1,
        Label = "Mythical Lucky Chest"
    },
    {
        Weight = 120,
        Type = "Scroll",
        Name = "Mutation Scroll",
        Amount = 1,
        Label = "Mutation Scroll"
    },
    {
        Weight = 60,
        Type = "Chest",
        Name = "Godly Lucky Chest",
        Amount = 1,
        Label = "Godly Lucky Chest",
        Rare = true
    },
    {
        Weight = 10,
        Type = "Chest",
        Name = "Secret Lucky Chest",
        Amount = 1,
        Label = "Secret Lucky Chest",
        Rare = true
    },
    {
        Weight = 2,
        Type = "Fish",
        Name = "Big Mouth",
        Amount = 1,
        Label = "the BIG MOUTH FISH",
        Rare = true,
        Jackpot = true
    }
}

function t1.RewardTotalWeight() -- line: 252
    -- upvalues: t1 (copy)
    local n3 = 0

    for _, v17 in ipairs(t1.Rewards) do
        n3 += v17.Weight
    end

    return n3
end

function t1.RollReward(p18) -- line: 260
    -- upvalues: t1 (copy)
    local v18 = t1.RewardTotalWeight()
    local v19 = if p18 then p18:NextNumber() * v18 else math.random() * v18

    for _, v20 in ipairs(t1.Rewards) do
        v19 -= v20.Weight

        if v19 <= 0 then
            return v20
        end
    end

    return t1.Rewards[1]
end

t1.GrowthMax = 0.35

function t1.GrowthScale(p19) -- line: 286
    -- upvalues: t1 (copy)
    local v22 = math.clamp(p19 / t1.LuckCap, 0, 1)

    return 1 + t1.GrowthMax * v22
end

t1.FullTint = 0.62

function t1.FullnessAt(p20) -- line: 306
    -- upvalues: t1 (copy)
    if p20 <= 0 then
        return 0
    end

    return (math.clamp(p20 / t1.CooldownSeconds, 0, 1))
end

function t1.TintFor(p21) -- line: 313
    -- upvalues: t1 (copy)
    return 1 - (1 - t1.FullTint) * math.clamp(p21, 0, 1)
end

return t1
