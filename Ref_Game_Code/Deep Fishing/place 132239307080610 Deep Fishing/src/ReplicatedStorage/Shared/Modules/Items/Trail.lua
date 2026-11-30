-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ParentParent = script.Parent.Parent.Parent
local TrailConfig = require(ParentParent.Config.TrailConfig)
local EventGearConfig = require(ParentParent.Config.EventGearConfig)
local Enchant = require(script.Parent.Enchant)
local Items = require(ParentParent.Content.Item.Rod).Items
local t1 = {
    Config = TrailConfig
}

function t1.Get(p1, p2) -- line: 16
    -- upvalues: TrailConfig (copy)
    if type(p1) ~= "table" then
        return nil
    end

    local v1 = (p1.Rods or {})[p2 or p1.RodEquipped or "Wooden Rod"]

    if type(v1) ~= "table" then
        return nil
    end

    local Trail = v1.Trail

    return if type(Trail) == "string" and TrailConfig.Trails[Trail] then Trail else nil
end

function t1.Equipped(p3) -- line: 28
    -- upvalues: t1 (copy)
    return t1.Get(p3, nil)
end

function t1.Luck(p4) -- line: 33
    -- upvalues: TrailConfig (copy), t1 (copy)
    local v2 = TrailConfig.Get(t1.Equipped(p4))

    if v2 then
        return v2.Luck
    end

    return 1
end

function t1.PriceFor(p5) -- line: 39
    -- upvalues: TrailConfig (copy), EventGearConfig (copy), Items (copy)
    if not p5 then
        return nil
    end

    local v3 = Items[p5]

    return if type(v3) == "table" and type(v3.Price) == "number" and not (v3.Price <= 0) then if not EventGearConfig.SetOf(p5) then math.floor(v3.Price * TrailConfig.PRICE_SHARE + 0.5) else nil else nil
end

function t1.Set(p6, p7, p8) -- line: 54
    -- upvalues: TrailConfig (copy), Enchant (copy)
    assert(TrailConfig.Trails[p8], "Trail.Set: unknown trail " .. tostring(p8))

    local v7 = Enchant.Entry(p6, p7)

    if not v7 then
        return nil
    end

    v7.Trail = p8

    return v7
end

return t1
