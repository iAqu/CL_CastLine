-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Config = script.Parent.Parent.Parent.Config
local EnchantConfig = require(Config.EnchantConfig)
local DayNightConfig = require(Config.DayNightConfig)
local WorldsConfig = require(Config.WorldsConfig)
local EventGearConfig = require(Config.EventGearConfig)
local t1 = {
    Config = EnchantConfig,
    Read = function(p1) -- Read | line: 33
        if type(p1) == "table" then
            return p1.Slot1, p1.Slot2
        end

        return nil, nil
    end
}

function t1.Names(p2, p3) -- line: 40
    -- upvalues: t1 (copy)
    if type(p2) ~= "table" then
        return nil, nil
    end

    p3 = p3 or p2.RodEquipped or "Wooden Rod"

    return t1.Read((p2.Rods or {})[p3])
end

function t1.Has(p4, p5, p6) -- line: 48
    -- upvalues: t1 (copy)
    local v2, v3 = t1.Names(p4, p6)

    if v2 == p5 then
        return true
    end

    return v3 == p5
end

function t1.Slot2Open(p7, p8) -- line: 53
    -- upvalues: t1 (copy)
    local _, v4 = t1.Names(p7, p8)

    return v4 ~= nil
end

local function weatherActive() -- line: 62
    local ActiveEvents = _G.ActiveEvents

    if type(ActiveEvents) == "table" then
        for _, v5 in pairs(ActiveEvents) do
            if v5 then
                return true
            end
        end
    end

    return false
end

local function isNight(p9) -- line: 78
    -- upvalues: Exact (copy), DayNightConfig (copy), WorldsConfig (copy)
    return DayNightConfig.At(Exact(), WorldsConfig.ForPlayerData(p9)) == "Night"
end

function t1.ConditionMet(p10, p11) -- line: 83
    -- upvalues: Exact (copy), DayNightConfig (copy), WorldsConfig (copy)
    if not p10 then
        return true
    end

    if p10 == "Night" then
        return DayNightConfig.At(Exact(), WorldsConfig.ForPlayerData(p11)) == "Night"
    end

    if p10 == "Weather" then
        local ActiveEvents = _G.ActiveEvents

        if type(ActiveEvents) == "table" then
            for _, v6 in pairs(ActiveEvents) do
                if v6 then
                    return true
                end
            end
        end

        return false
    end

    if p10 ~= "World3" then
        return false
    end

    local v7 = WorldsConfig.ForPlayerData(p11)

    return (v7 and v7.WorldNumber) == 3
end

function t1.Active(p12, p13) -- line: 104
    -- upvalues: EnchantConfig (copy), EventGearConfig (copy), t1 (copy)
    local t2 = {}

    if p13 == nil and type(p12) == "table" and EventGearConfig.CursedHere(p12, p12.RodEquipped or "Wooden Rod") then
        return t2
    end

    local v8, v9 = t1.Names(p12, p13)

    local function consider(p14) -- line: 114
        -- upvalues: p12 (copy), t2 (copy), EnchantConfig (copy), t1 (copy)
        local v10 = EnchantConfig.Get(p14)

        if v10 and not v10.Locked and t1.ConditionMet(v10.Condition, p12) then
            table.insert(t2, v10)
        end
    end

    local v11 = EnchantConfig.Get(v8)

    if v11 and not v11.Locked and t1.ConditionMet(v11.Condition, p12) then
        table.insert(t2, v11)
    end

    local v12 = EnchantConfig.Get(v9)

    if v12 and not v12.Locked and t1.ConditionMet(v12.Condition, p12) then
        table.insert(t2, v12)
    end

    return t2
end

function t1.Add(p15, p16, p17) -- line: 129
    -- upvalues: t1 (copy)
    local n1 = 0

    for _, v13 in ipairs(t1.Active(p15, p17)) do
        n1 += v13.Effects and v13.Effects[p16] or 0
    end

    return n1
end

function t1.Best(p18, p19, p20) -- line: 140
    -- upvalues: EnchantConfig (copy), t1 (copy)
    local v14 = EnchantConfig.Effects[p19]

    if v14 ~= "max" and v14 ~= "min" then
        return nil
    end

    local v15

    for _, v16 in ipairs(t1.Active(p18, p20)) do
        local v17 = v16.Effects and v16.Effects[p19]

        if v17 then
            v15 = if v15 == nil then v17 elseif v14 == "max" then math.max(v15, v17) else math.min(v15, v17)
        end
    end

    return v15
end

function t1.Chance(p21, p22, p23, p24) -- line: 163
    -- upvalues: t1 (copy)
    local v18 = t1.Add(p21, p22, p23)

    if v18 <= 0 then
        return false
    end

    return (if p24 then p24:NextNumber() else math.random()) < v18
end

function t1.Entry(p25, p26) -- line: 177
    if type(p25) ~= "table" then
        return nil
    end

    local v19 = p25[p26]

    if v19 == nil then
        return nil
    end

    if type(v19) ~= "table" then
        v19 = {}
        p25[p26] = v19
    end

    return v19
end

function t1.Set(p27, p28, p29, p30) -- line: 192
    -- upvalues: EnchantConfig (copy), t1 (copy)
    local v20 = t1.Entry(p27, p28)

    if not v20 then
        return false
    end

    local v21 = if p29 == 2 then "Slot2" else "Slot1"

    if p30 ~= nil then
        local v22 = EnchantConfig.Get(p30)

        if not v22 or v22.Slot ~= p29 then
            return false
        end

        v20[v21] = p30
    else
        v20[v21] = "__nil"
    end

    return true
end

function t1.Own(p31, p32) -- line: 212
    if type(p31) ~= "table" or p31[p32] ~= nil then
        return false
    end

    p31[p32] = {}

    return true
end

return t1
