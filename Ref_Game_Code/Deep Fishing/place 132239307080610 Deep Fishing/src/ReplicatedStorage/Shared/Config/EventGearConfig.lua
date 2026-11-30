-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local WorldsConfig = require(script.Parent.WorldsConfig)
local t1 = {
    Home = "Home",
    Worlds = {
        Halloween = {
            StarterRod = "Gravedigger Rod",
            Rods = {
                "Gravedigger Rod",
                "Candle Rod",
                "Bone Rod",
                "Mummy Rod",
                "Spiderweb Rod",
                "Bat Wing Rod",
                "Witch Broom Rod",
                "Vampire Rod",
                "Ghost Lantern Rod",
                "Jack-o'-Lantern Rod",
                "Reaper Scythe Rod",
                "Headless Horseman Rod",
                "Werewolf Rod",
                "Frankenstein Rod",
                "Demon Rod"
            },
            Baits = { "Candy Corn Bait", "Eyeball Bait", "Pumpkin Bait", "Skull Bait", "Ghost Bait", "Cauldron Bait", "Soul Bait" }
        }
    }
}
local t2 = {}

for v1, v2 in pairs(t1.Worlds) do
    for _, v3 in ipairs({
            v2.Rods,
            v2.Baits
        }) do
        for _, v4 in ipairs(v3) do
            t2[v4] = v1
        end
    end
end

function t1.SetOf(p1) -- line: 26
    -- upvalues: t2 (copy)
    return if p1 then t2[p1] else nil
end

function t1.WorldSet(p2) -- line: 30
    -- upvalues: t1 (copy)
    return if p2 and t1.Worlds[p2] then p2 else nil
end

function t1.SetHere(p3) -- line: 34
    -- upvalues: WorldsConfig (copy), t1 (copy)
    local v5 = p3 and WorldsConfig.KeyFromUIName(p3.World or "")

    return t1.WorldSet(v5)
end

function t1.Cursed(p4, p5) -- line: 39
    -- upvalues: t1 (copy)
    return t1.SetOf(p4) ~= t1.WorldSet(p5)
end

function t1.CursedHere(p6, p7) -- line: 43
    -- upvalues: t1 (copy)
    return t1.SetOf(p7) ~= t1.SetHere(p6)
end

function t1.EquipBlockedHere(p8, p9) -- line: 47
    -- upvalues: t1 (copy)
    return t1.SetHere(p8) ~= nil and (t1.CursedHere(p8, p9))
end

t1.EquipBlockedText = "Normal rods are cursed here! Use a <font color=\"#FFC800\">Halloween rod</font>"

function t1.CurrencyOf(p10) -- line: 53
    -- upvalues: WorldsConfig (copy)
    local v6 = p10 and WorldsConfig.Worlds[p10]

    return v6 and v6.Currency or "Cash"
end

function t1.BestOwned(p11, p12) -- line: 58
    -- upvalues: t1 (copy)
    local Rods = p11 and p11.Rods or {}

    if p12 then
        local Rods2 = t1.Worlds[p12].Rods

        for i = #Rods2, 1, -1 do
            if Rods[Rods2[i]] then
                return Rods2[i]
            end
        end
    elseif Rods["Wooden Rod"] then
        return "Wooden Rod"
    end

    return nil
end

local function remembered(p13, p14) -- line: 72
    -- upvalues: t1 (copy)
    local v7 = type(p13.GearRods) == "table" and p13.GearRods[p14 or t1.Home]

    return if type(v7) == "string" and (p13.Rods or {})[v7] and t1.SetOf(v7) == p14 then v7 else nil
end

function t1.RodFor(p15, p16) -- line: 80
    -- upvalues: t1 (copy), remembered (copy)
    local v8 = p15.RodEquipped or "Wooden Rod"
    local v9 = t1.WorldSet(p16)

    if t1.SetOf(v8) == v9 then
        return v8
    end

    return remembered(p15, v9) or t1.BestOwned(p15, v9) or v8
end

function t1.SwapRod(p17, p18) -- line: 89
    -- upvalues: t1 (copy), remembered (copy)
    local v10 = t1.WorldSet(p18)
    local v11 = p17.RodEquipped or "Wooden Rod"
    local v12 = t1.SetOf(v11)

    if v12 == v10 then
        return false
    end

    if type(p17.GearRods) ~= "table" then
        p17.GearRods = {}
    end

    p17.GearRods[v12 or t1.Home] = v11

    local v13 = remembered(p17, v10) or t1.BestOwned(p17, v10)

    if not v13 or v13 == v11 then
        return false
    end

    p17.RodEquipped = v13

    return true
end

return t1
