-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local t1 = {
    Total = 248,
    Milestones = {
        {
            Goal = 10,
            Boost = 0.1
        },
        {
            Goal = 25,
            Boost = 0.1
        },
        {
            Goal = 50,
            Boost = 0.1
        },
        {
            Goal = 75,
            Boost = 0.1
        },
        {
            Goal = 100,
            Boost = 0.1
        }
    }
}
local v1

local function countsTowardGoal(p1) -- line: 66
    -- upvalues: ReplicatedStorage (copy), v1 (ref)
    v1 = v1 or require(ReplicatedStorage.Shared.Content.Item.Fish).Items

    local v2 = v1[p1]
    local v3 = v2 and v2.LayoutOrder or 0

    if v2 == nil or v3 <= 1490 then
        return true
    end

    if v3 >= 2200 and v3 <= 2599 then
        return not v2.NoRoll
    end

    return false
end

function t1.Discovered(p2) -- line: 76
    -- upvalues: ReplicatedStorage (copy), v1 (ref)
    local v4 = p2 and p2.Index and p2.Index.Fish

    if type(v4) ~= "table" then
        return 0
    end

    local n1 = 0

    for v5, v6 in pairs(v4) do
        if type(v6) == "table" then
            v1 = v1 or require(ReplicatedStorage.Shared.Content.Item.Fish).Items

            local v7 = v1[v5]
            local v8 = v7 and v7.LayoutOrder or 0

            if v7 == nil or v8 <= 1490 or v8 >= 2200 and v8 <= 2599 and not v7.NoRoll then
                n1 += 1
            end
        end
    end

    return n1
end

function t1.Boost(p3) -- line: 94
    -- upvalues: t1 (copy)
    local v9 = t1.Discovered(p3)
    local n2 = 0

    for _, v10 in ipairs(t1.Milestones) do
        if v10.Goal <= v9 then
            n2 += v10.Boost
        end
    end

    return n2
end

function t1.ReachedBetween(p4, p5) -- line: 108
    -- upvalues: t1 (copy)
    for _, v11 in ipairs(t1.Milestones) do
        if p4 < v11.Goal and v11.Goal <= p5 then
            return v11
        end
    end

    return nil
end

t1.Sets = {
    Halloween = {
        First = 1500,
        Last = 1990,
        Tab = 6,
        Label = "Haunted Hollow",
        RewardText = "Bat Wing Skin",
        Reward = {
            Type = "Skin",
            Name = "Bat Wing Rod",
            Amount = 1
        }
    }
}

local t2 = {}

function t1.SetMembers(p6) -- line: 130
    -- upvalues: ReplicatedStorage (copy), t1 (copy), v1 (ref), t2 (copy)
    local v12 = t2[p6]

    if v12 then
        return v12
    end

    local v13 = t1.Sets[p6]

    v1 = v1 or require(ReplicatedStorage.Shared.Content.Item.Fish).Items

    local t3 = {}

    for v14, v15 in pairs(v1) do
        local v16 = v15.LayoutOrder or 0

        if v13 and v13.First <= v16 and v16 <= v13.Last and not v15.NoRoll then
            table.insert(t3, v14)
        end
    end

    table.sort(t3)
    t2[p6] = t3

    return t3
end

function t1.SetProgress(p7, p8) -- line: 152
    -- upvalues: t1 (copy)
    local v17 = p7 and p7.Index and p7.Index.Fish
    local v18 = t1.SetMembers(p8)
    local n3 = 0

    for _, v19 in ipairs(v18) do
        if type(v17) == "table" and type(v17[v19]) == "table" then
            n3 += 1
        end
    end

    return n3, #v18
end

function t1.SetForTab(p9) -- line: 165
    -- upvalues: t1 (copy)
    for v21, v22 in pairs(t1.Sets) do
        if v22.Tab == p9 then
            return v21, v22
        end
    end

    return nil, nil
end

function t1.Next(p10) -- line: 174
    -- upvalues: t1 (copy)
    local v23 = t1.Discovered(p10)

    for _, v24 in ipairs(t1.Milestones) do
        if v23 < v24.Goal then
            return v24, v23
        end
    end

    return nil, v23
end

return t1
