-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Key = "Sand Key",
    World = "World 2",
    Keeper = "NPC_TempleKeeper",
    TalkRadius = 25,
    GateSlide = 6.6,
    SubWorld = "World_2_Maze",
    Slots = { "Plesiosaur", "Megalodon", "Duneworm Colossus", "Duskfang Scorpion" },
    LegacySlots = { "Blue Whale", "Frost Serpent", "Tuskbreaker Narwhal", "Glacierback Ankylos" }
}

function t1.Filled(p1, p2) -- line: 36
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

t1.Rod = "Chrono Rod"
t1.SlotRadius = 16
t1.PedestalRadius = 18

return t1
