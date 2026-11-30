-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local PetConfig = require(script.Parent.PetConfig)
local t1 = {
    OfferAtLevel = 3,
    Duration = 3600,
    IdleBeforePrompt = 5,
    IdleBeforeOffer = 10,
    Product = "Starter Pack"
}

function t1.Rows() -- line: 15
    -- upvalues: PetConfig (copy)
    local t2 = {}
    local v1 = PetConfig.CurrentExclusiveEgg()

    if v1 then
        table.insert(t2, {
            Type = "Egg",
            Amount = 1,
            Name = PetConfig.ItemName(v1)
        })
    end

    table.insert(t2, {
        Type = "Summon",
        Name = "Glacier Heart",
        Amount = 1
    })
    table.insert(t2, {
        Type = "Potion",
        Name = "Luck",
        Amount = 2
    })
    table.insert(t2, {
        Type = "ThrowCharge",
        Name = "More Fish",
        Amount = 5
    })

    return t2
end

function t1.IsOver(p1) -- line: 27
    return p1 ~= nil and p1.StarterPackTimer == -1
end

function t1.IsActive(p2) -- line: 31
    return p2 ~= nil and (p2.StarterPackTimer or 0) > 0
end

function t1.Remaining(p3, p4) -- line: 35
    -- upvalues: t1 (copy)
    if not t1.IsActive(p3) then
        return 0
    end

    local v2, v3

    if p4 then
        v2 = p4
        v3 = true
    elseif p3.Stats then
        local SecondsPlayed = p3.Stats.SecondsPlayed

        if SecondsPlayed then
            v2 = SecondsPlayed
            v3 = true
        else
            v3 = false
        end
    else
        v3 = false
    end

    if not v3 then
        v2 = 0
    end

    return (math.max(p3.StarterPackTimer - v2, 0))
end

function t1.Format(p5) -- line: 43
    local v6 = math.max(math.floor(p5), 0)
    local v8 = math.floor(v6 / 3600)
    local v10 = math.floor(v6 % 3600 / 60)
    local v11 = v6 % 60

    if v8 > 0 then
        return string.format("%dh %dm %ds", v8, v10, v11)
    end

    return string.format("%dm %ds", v10, v11)
end

return t1
