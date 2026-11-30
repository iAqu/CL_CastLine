-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    StarGroupId = 4199740,
    GroupRanks = { 125 },
    WeeklyDrop = {
        {
            Type = "Summon",
            Name = "Glacier Heart",
            Amount = 5
        },
        {
            Type = "Chest",
            Name = "Mythical Lucky Chest",
            Amount = 10
        },
        {
            Type = "Potion",
            Name = "Luck",
            Duration = 3600
        }
    },
    ServerLuck = 8,
    Skin = "Star Rod",
    Week = function(p1) -- Week | line: 23
        return (math.floor((p1 - 345600) / 604800))
    end
}

function t1.ResetsIn(p2) -- line: 27
    -- upvalues: t1 (copy)
    return (t1.Week(p2) + 1) * 604800 + 345600 - p2
end

return t1
