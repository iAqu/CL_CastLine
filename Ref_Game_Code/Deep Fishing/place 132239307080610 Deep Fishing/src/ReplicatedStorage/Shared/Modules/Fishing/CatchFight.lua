-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RarityConfig = require(ReplicatedStorage.Shared.Config.RarityConfig)
local t1 = {}

local function logSpan(p1, p2, p3) -- line: 64
    if type(p1) ~= "number" or p1 <= 0 then
        return 0
    end

    return (math.clamp(math.log(p1 / p2) / math.log(p3 / p2), 0, 1))
end

t1.Boss = {
    Rarity = "Exotic",
    RollOdds = 750000,
    SellPrice = 2E+10
}

local function priced(p4) -- line: 78
    -- upvalues: t1 (copy)
    if type(p4) ~= "table" or p4.Fight ~= "Boss" then
        return p4
    end

    return t1.Boss
end

function t1.IsFightRarity(p5) -- line: 85
    -- upvalues: RarityConfig (copy)
    if type(p5) ~= "string" then
        return false
    end

    local v5 = RarityConfig.Get(p5)

    if v5 and not v5.OffLadder then
        return v5.Order >= 7
    end

    return false
end

function t1.Difficulty(p6) -- line: 97
    -- upvalues: t1 (copy)
    local v7 = if type(p6) ~= "table" or p6.Fight ~= "Boss" then p6 else t1.Boss

    if type(v7) ~= "table" then
        return 0
    end

    local RollOdds = v7.RollOdds
    local v8 = if type(RollOdds) ~= "number" or RollOdds <= 0 then 0 else math.clamp(math.log(RollOdds / 12500) / 4.0943445622221, 0, 1)
    local SellPrice = v7.SellPrice
    local v11 = if type(SellPrice) ~= "number" or SellPrice <= 0 then 0 else math.clamp(math.log(SellPrice / 1750000) / 9.343871764600705, 0, 1)

    return v8 * 0.7 + v11 * 0.30000000000000004
end

function t1.TargetClicks(p7) -- line: 108
    -- upvalues: RarityConfig (copy), t1 (copy)
    local v14 = if type(p7) ~= "table" or p7.Fight ~= "Boss" then p7 else t1.Boss
    local v15 = 16 + 29 * t1.Difficulty(v14)
    local v16 = type(v14) == "table" and RarityConfig.Get(v14.Rarity)

    if v16 and not v16.OffLadder and v16.Order >= 8 then
        v15 = math.max(v15, 40)
    end

    return v15
end

function t1.Required(p8) -- line: 124
    -- upvalues: t1 (copy)
    local v17 = if type(p8) ~= "table" or p8.Fight ~= "Boss" then p8 else t1.Boss

    if type(v17) ~= "table" or not t1.IsFightRarity(v17.Rarity) then
        return nil
    end

    local v18 = 2.5 + 1 * t1.Difficulty(v17)

    return (math.max(math.round(t1.TargetClicks(v17) * (7 - v18) / 7), 3))
end

function t1.BypassesBagRoom(p9) -- line: 139
    -- upvalues: t1 (copy)
    return t1.Required(p9) ~= nil
end

function t1.Gain(p10) -- line: 144
    -- upvalues: t1 (copy)
    local v21 = t1.Required(p10)

    if v21 then
        return 0.9 / v21
    end

    return 0
end

function t1.Decay(p11) -- line: 156
    -- upvalues: t1 (copy)
    return (2.5 + 1 * t1.Difficulty(p11)) * t1.Gain(p11)
end

t1.ReferenceRate = 7
t1.StartFill = 0.1
t1.MaxClickRate = 12

return t1
