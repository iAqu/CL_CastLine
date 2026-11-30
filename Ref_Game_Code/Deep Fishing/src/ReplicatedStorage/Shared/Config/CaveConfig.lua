-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Key = "Frozen Key",
    World = "World 3",
    Keeper = "NPC_CaveKeeper",
    TalkRadius = 25,
    GateSlide = 6.6,
    SubWorld = "World_3_Cave",
    Slots = { "Blue Whale", "Frost Serpent", "Tuskbreaker Narwhal", "Glacierback Ankylos" },
    LegacySlots = { "Plesiosaur", "Megalodon", "Duneworm Colossus", "Duskfang Scorpion" }
}

function t1.Filled(p1, p2) -- line: 24
    -- upvalues: t1 (copy)
    local v1 = p1 and p1["Slot" .. p2]

    if v1 == nil then
        return false
    end

    if v1 == t1.Slots[p2] then
        return true
    end

    return v1 == t1.LegacySlots[p2]
end

t1.Rod = "Frostbite Rod"
t1.SlotRadius = 16
t1.PedestalRadius = 18
t1.Hazards = {
    PlatformBreak = 2,
    PlatformRespawn = 4,
    IcicleCycle = 3.4,
    IcicleStagger = 0.45,
    IcicleShake = 0.55,
    IcicleFall = 0.35,
    IcicleGone = 0.6,
    IcicleRegrow = 0.4,
    IcicleDamage = 25,
    IcicleRadius = 3.5,
    BridgeDelay = 0.35,
    SnowballInterval = 1.7,
    SnowballDoubleChance = 0.5,
    SnowballDrop = 0.7,
    SnowballSpeed = 26,
    SnowballSize = 6.6,
    SnowballDamage = 35,
    SnowballKnock = 45
}

return t1
