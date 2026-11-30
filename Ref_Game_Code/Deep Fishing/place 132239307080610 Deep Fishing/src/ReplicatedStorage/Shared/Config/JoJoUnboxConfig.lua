-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Counts = { 1, 3, 10 },
    Boxes = {
        ["Elemental Lucky Chest"] = {
            ItemType = "Chest",
            RewardType = "Skin",
            Pool = "Elemental Lucky Chest"
        },
        ["Hero Lucky Chest"] = {
            ItemType = "Chest",
            RewardType = "Skin",
            Pool = "Hero Lucky Chest"
        },
        ["Charm Lucky Chest"] = {
            ItemType = "Chest",
            RewardType = "Skin",
            Pool = "Charm Lucky Chest"
        },
        ["Pirate Lucky Chest"] = {
            ItemType = "Chest",
            RewardType = "Skin",
            Pool = "Pirate Lucky Chest"
        },
        ["Leviathan Bottle"] = {
            ItemType = "Chest",
            RewardType = "Boat",
            Pool = "Leviathan Bottle",
            Reveal = "BottleReveal"
        },
        ["Pharaoh Bottle"] = {
            ItemType = "Chest",
            RewardType = "Boat",
            Pool = "Pharaoh Bottle",
            Reveal = "BottleReveal"
        }
    },
    FireCooldown = 0.5,
    GrantTimeout = 45,
    SweepInterval = 5,
    DoneRetryInterval = 1.5,
    DoneRetries = 20,
    RevealCap = 20,
    AckMemory = 300
}

function t1.Get(p1) -- line: 58
    -- upvalues: t1 (copy)
    return if type(p1) == "string" then t1.Boxes[p1] else nil
end

function t1.IsCount(p2) -- line: 65
    -- upvalues: t1 (copy)
    if type(p2) == "number" then
        return table.find(t1.Counts, p2) ~= nil
    end

    return false
end

return t1
