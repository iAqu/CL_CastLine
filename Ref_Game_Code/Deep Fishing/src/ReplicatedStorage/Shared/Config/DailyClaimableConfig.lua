-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    ProductName = "Daily Reward Ad",
    DaySeconds = 86400,
    Pool = {
        {
            Type = "Potion",
            Name = "Luck",
            Amount = 1,
            Duration = 1800,
            Rarity = "Common",
            Weight = 50
        },
        {
            Type = "Cage",
            Name = "Rusty Deep Cage",
            Amount = 1,
            Weight = 25
        },
        {
            Type = "Scroll",
            Name = "Mutation Scroll",
            Amount = 1,
            Weight = 9
        },
        {
            Type = "Scroll",
            Name = "Enchant Stone",
            Amount = 1,
            Weight = 8
        },
        {
            Type = "Scroll",
            Name = "Revive Heart",
            Amount = 1,
            Weight = 5
        },
        {
            Type = "Chest",
            Name = "Mythical Lucky Chest",
            Amount = 1,
            Weight = 2
        },
        {
            Type = "Chest",
            Name = "Godly Lucky Chest",
            Amount = 1,
            Weight = 1
        }
    }
}

function t1.Day(p1) -- line: 16
    -- upvalues: t1 (copy)
    return (math.floor(p1 / t1.DaySeconds))
end

function t1.SecondsLeft(p2) -- line: 20
    -- upvalues: t1 (copy)
    return (math.ceil(t1.DaySeconds - p2 % t1.DaySeconds))
end

function t1.Find(p3) -- line: 24
    -- upvalues: t1 (copy)
    for _, v3 in ipairs(t1.Pool) do
        if v3.Name == p3 then
            return v3
        end
    end

    return nil
end

function t1.Roll(p4) -- line: 33
    -- upvalues: t1 (copy)
    local n1 = 0

    for _, v4 in ipairs(t1.Pool) do
        if v4.Name ~= p4 then
            n1 += v4.Weight
        end
    end

    local v5 = Random.new():NextNumber() * n1
    local Name = t1.Pool[1].Name

    for _, v6 in ipairs(t1.Pool) do
        if v6.Name ~= p4 then
            Name = v6.Name
            v5 -= v6.Weight

            if v5 <= 0 then
                return v6.Name
            end
        end
    end

    return Name
end

function t1.Ensure(p5, p6) -- line: 55
    -- upvalues: t1 (copy)
    local v7 = t1.Day(p6)
    local DailyClaimable = p5.DailyClaimable

    if type(DailyClaimable) ~= "table" then
        DailyClaimable = {
            Day = 0,
            Reward = "",
            Free = false,
            AdWatched = false,
            AdClaimed = false
        }
        p5.DailyClaimable = DailyClaimable
    end

    local v8 = DailyClaimable.Day == v7

    if v8 and t1.Find(DailyClaimable.Reward) then
        return DailyClaimable, false
    end

    DailyClaimable.Reward = t1.Roll(DailyClaimable.Reward)

    if not v8 then
        DailyClaimable.Day = v7
        DailyClaimable.Free = false
        DailyClaimable.AdWatched = false
        DailyClaimable.AdClaimed = false
    end

    return DailyClaimable, true
end

function t1.State(p7, p8) -- line: 78
    -- upvalues: t1 (copy)
    if type(p7) ~= "table" or p7.Day ~= t1.Day(p8) or not t1.Find(p7.Reward) then
        return "Stale"
    end

    if not p7.Free then
        return "Free"
    end

    if p7.AdClaimed then
        return "Done"
    end

    if p7.AdWatched then
        return "Again"
    end

    return "Ad"
end

return t1
