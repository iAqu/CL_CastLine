-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PetConfig = require(ReplicatedStorage.Shared.Config.PetConfig)
local t1 = {
    Types = { "Scroll", "Cage", "Chest", "Key", "Egg", "Shard", "SunkenToken" },
    Hidden = {
        ["Admin Lucky Chest"] = true
    },
    HiddenRarities = {
        Exclusive = true
    }
}

function t1.Tracks(p1) -- line: 23
    -- upvalues: t1 (copy)
    return p1 ~= nil and table.find(t1.Types, p1) ~= nil
end

local function isRobuxEgg(p2) -- line: 28
    -- upvalues: PetConfig (copy)
    local v1 = p2.Egg and PetConfig.GetEgg(p2.Egg)

    return v1 ~= nil and v1.Robux == true
end

function t1.Lists(p3) -- line: 33
    -- upvalues: PetConfig (copy), t1 (copy)
    if p3.IndexAlways then
        return true
    end

    local v2 = not t1.Hidden[p3.Name]
    local v3, v4

    if v2 then
        local v5 = not t1.HiddenRarities[p3.Rarity or ""]

        if v5 then
            v3 = p3.Egg and PetConfig.GetEgg(p3.Egg)
            v4 = not (v3 ~= nil and v3.Robux == true)
        else
            v4 = v5
        end
    else
        v4 = v2
    end

    return v4
end

return t1
