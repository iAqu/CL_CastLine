-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Enabled = true,
    CastQuality = 1.5,
    MutationOddsMulti = 1,
    NudgeCooldown = 86400,
    GuideOver = 3,
    World = "World 1",
    Net = {
        MaxLevel = 10,
        MaxFish = {
            60, 72, 86, 102, 120, 140, 160, 175,
            190, 200
        },
        SecondsPerFish = {
            600, 510, 430, 360, 300, 255, 215, 180,
            150, 120
        },
        Prices = {
            10000, 250000, 1.5E+08, 4E+08, 2.5E+09, 7.5E+09, 2.5E+10, 8E+10,
            2.5E+11
        }
    }
}

function t1.LevelFor(p1) -- line: 62
    -- upvalues: t1 (copy)
    return (math.clamp(math.floor(tonumber(p1 and p1.OfflineNetLevel) or 1), 1, t1.Net.MaxLevel))
end

function t1.MaxFishFor(p2) -- line: 67
    -- upvalues: t1 (copy)
    return t1.Net.MaxFish[math.clamp(p2, 1, t1.Net.MaxLevel)]
end

function t1.SecondsPerFishFor(p3) -- line: 71
    -- upvalues: t1 (copy)
    return t1.Net.SecondsPerFish[math.clamp(p3, 1, t1.Net.MaxLevel)]
end

function t1.PriceFor(p4) -- line: 78
    -- upvalues: t1 (copy)
    return if not (t1.Net.MaxLevel <= p4) then t1.Net.Prices[math.clamp(p4, 1, #t1.Net.Prices)] else nil
end

function t1.FishFor(p5, p6) -- line: 85
    -- upvalues: t1 (copy)
    if p5 <= 0 then
        return 0
    end

    return (math.floor(p5 / t1.SecondsPerFishFor(p6)))
end

return t1
