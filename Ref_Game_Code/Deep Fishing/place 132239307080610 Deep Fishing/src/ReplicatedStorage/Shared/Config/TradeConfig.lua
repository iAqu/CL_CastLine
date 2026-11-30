-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    MinLevel = 25,
    MinAccountAgeDays = 7,
    MaxSlots = 32,
    MaxAmount = 1000,
    RequestSeconds = 15,
    RequestCooldown = 3,
    DeclineCooldown = 30,
    CancelCooldown = 5,
    ReReadyDelay = 3,
    CountdownSeconds = 5,
    JoinGrace = 5,
    WarnRatio = 5,
    ReceiptsKept = 20,
    RequestOptions = { "Everyone", "Friends", "Noone" },
    Tradeable = {
        Fish = true,
        Pet = true,
        Egg = true,
        Potion = true,
        Cage = true,
        Boat = true,
        Skin = true,
        Token = true,
        Scroll = {
            ["Enchant Stone"] = true,
            ["Ultra Enchant Stone"] = true,
            ["Mutation Scroll"] = true,
            ["Ultra Mutation Scroll"] = true,
            ["Revive Heart"] = true
        },
        Chest = {
            ["Mythical Lucky Chest"] = true,
            ["Godly Lucky Chest"] = true,
            ["Secret Lucky Chest"] = true,
            ["Admin Lucky Chest"] = true,
            ["Elemental Lucky Chest"] = true,
            ["Hero Lucky Chest"] = true,
            ["Charm Lucky Chest"] = true,
            ["Pirate Lucky Chest"] = true,
            ["Leviathan Bottle"] = true,
            ["Pharaoh Bottle"] = true
        }
    },
    Untradeable = {
        Skin = {
            ["Bat Wing Rod"] = true,
            ["Rimewing Rod"] = true,
            ["Avalanche Rod"] = true,
            ["Aurora Veil Rod"] = true,
            ["Acorn Harvest Rod"] = true,
            ["Autumn Maple Rod"] = true,
            ["Crew Anchor Rod"] = true
        },
        Chest = {
            ["Crew Lucky Chest"] = true
        },
        Pet = {
            Cow = true,
            Simurgh = true,
            Mammoth = true
        }
    }
}

t1.Untradeable.Fish = {}

for _, v1 in ipairs(require(script.Parent.IceFishingConfig).Stages) do
    for _, v2 in ipairs(v1.Fish) do
        t1.Untradeable.Fish[v2] = true
    end
end

function t1.PlacesFor(p1) -- line: 77
    for _, v3 in pairs(require(script.Parent).PlaceIds) do
        if v3.Place == p1 or v3.TradingHub == p1 then
            return v3
        end
    end

    return nil
end

function t1.IsTradeable(p2, p3) -- line: 86
    -- upvalues: t1 (copy)
    local v4 = type(p2) == "string" and t1.Untradeable[p2]

    if v4 and type(p3) == "string" and v4[p3] then
        return false
    end

    local v5 = type(p2) == "string" and t1.Tradeable[p2]

    if v5 == true then
        return true
    end

    if type(v5) == "table" and type(p3) == "string" then
        return v5[p3] == true
    end

    return false
end

return t1
