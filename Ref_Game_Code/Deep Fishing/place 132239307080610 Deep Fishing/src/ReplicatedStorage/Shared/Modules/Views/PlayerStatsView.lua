-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local IndexRewardsConfig = require(ReplicatedStorage.Shared.Config.IndexRewardsConfig)
local WorldsConfig = require(ReplicatedStorage.Shared.Config.WorldsConfig)
local PetBoostConfig = require(ReplicatedStorage.Shared.Config.PetBoostConfig)
local v1
local t1 = {
    ROWS = {
        {
            Key = "Level",
            Name = "Level"
        },
        {
            Key = "SecondsPlayed",
            Name = "Time Played",
            Format = "Time"
        },
        {
            Key = "FishCaught",
            Name = "Fish Caught"
        },
        {
            Key = "Discovered",
            Name = "Species Discovered",
            Format = "Index"
        },
        {
            Key = "Casts",
            Name = "Casts"
        },
        {
            Key = "PerfectCasts",
            Name = "Perfect Casts"
        },
        {
            Key = "DeepestDepth",
            Name = "Deepest Depth",
            Format = "Depth"
        },
        {
            Key = "HeaviestFish",
            Name = "Heaviest Fish",
            Format = "Heaviest"
        },
        {
            Key = "RarestFish",
            Name = "Rarest Fish",
            Format = "Rarest"
        },
        {
            Key = "SecretsCaught",
            Name = "Secrets Caught"
        },
        {
            Key = "ExoticsCaught",
            Name = "Exotics Caught"
        },
        {
            Key = "BestHaul",
            Name = "Best Haul",
            Format = "Haul"
        },
        {
            Key = "BestStreak",
            Name = "Best Streak"
        },
        {
            Key = "MutatedFish",
            Name = "Mutated Fish"
        },
        {
            Key = "CoinsEarned",
            Name = "Coins Earned",
            Format = "Money"
        },
        {
            Key = "BiggestSale",
            Name = "Biggest Sale",
            Format = "Money"
        },
        {
            Key = "Sessions",
            Name = "Sessions"
        }
    }
}
local v2 = WorldsConfig.ThrowWorlds()
local n1 = 1

for v3, v4 in ipairs(t1.ROWS) do
    if v4.Key == "PerfectCasts" then
        n1 = v3 + 1
    end
end

for v5, v6 in ipairs(v2) do
    local v7 = WorldsConfig.Worlds[v6]

    table.insert(t1.ROWS, n1 + v5 - 1, {
        Format = "Studs",
        Key = "LongestThrow_" .. v6,
        Name = string.format("Longest Throw (%s)", v7.DisplayName or v7.UIName or v6)
    })
end

function t1.Build(p1) -- line: 49
    -- upvalues: ReplicatedStorage (copy), IndexRewardsConfig (copy), PetBoostConfig (copy), v1 (ref), v2 (copy)
    if type(p1) ~= "table" then
        return {}
    end

    local Stats2 = type(p1.Stats) == "table" and p1.Stats or {}
    local n2 = 0

    for _, v9 in pairs(Stats2.Mutations or {}) do
        n2 += v9
    end

    local HeaviestFish2 = type(Stats2.HeaviestFish) == "table" and Stats2.HeaviestFish or {}
    local RarestFish2 = type(Stats2.RarestFish) == "table" and Stats2.RarestFish or {}
    local Rarities2 = type(Stats2.Rarities) == "table" and Stats2.Rarities or {}

    v1 = v1 or require(ReplicatedStorage.Shared.Content.Item.Skin)

    local Worn = v1:GetWorn(p1)
    local v10, v11 = PetBoostConfig.Equipped(p1)
    local t3 = {
        Skin = Worn or "",
        Pet = {
            Name = v10 or "",
            Shiny = v11 == true
        },
        Title = p1.TitleEquipped or "",
        Level = p1.Level or 1,
        SecondsPlayed = Stats2.SecondsPlayed or 0,
        FishCaught = Stats2.FishCaught or 0,
        Discovered = IndexRewardsConfig.Discovered(p1),
        IndexTotal = IndexRewardsConfig.Total,
        Casts = Stats2.Casts or 0,
        PerfectCasts = Stats2.PerfectCasts or 0,
        LongestThrow = Stats2.LongestThrow or 0,
        DeepestDepth = Stats2.DeepestDepth or 0,
        HeaviestFish = {
            Name = HeaviestFish2.Name or "",
            Kg = HeaviestFish2.Kg or 0
        },
        RarestFish = {
            Name = RarestFish2.Name or "",
            Rarity = RarestFish2.Rarity or ""
        },
        SecretsCaught = Rarities2.Secret or 0,
        ExoticsCaught = Rarities2.Exotic or 0,
        BestHaul = Stats2.BestHaul or 0,
        BestStreak = Stats2.BestStreak or 0,
        MutatedFish = n2,
        CoinsEarned = Stats2.CoinsEarned or 0,
        BiggestSale = Stats2.BiggestSale or 0,
        Sessions = Stats2.Sessions or 0
    }
    local LongestThrowByWorld2 = type(Stats2.LongestThrowByWorld) == "table" and Stats2.LongestThrowByWorld or {}

    for _, v12 in ipairs(v2) do
        t3["LongestThrow_" .. v12] = tonumber(LongestThrowByWorld2[v12]) or 0
    end

    return t3
end

return t1
