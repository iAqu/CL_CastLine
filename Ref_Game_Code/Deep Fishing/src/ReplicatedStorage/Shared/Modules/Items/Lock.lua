-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local t1 = {
    NONE_KEY = "None",
    Rarities = require(ReplicatedStorage.Shared.Config.AutoDeleteConfig).Rarities
}

function t1.Options() -- line: 26
    -- upvalues: t1 (copy)
    local t2 = {
        t1.NONE_KEY
    }

    for _, v1 in ipairs(t1.Rarities) do
        table.insert(t2, v1)
    end

    return t2
end

function t1.IsOption(p1) -- line: 35
    -- upvalues: t1 (copy)
    if type(p1) ~= "string" then
        return false
    end

    if p1 == t1.NONE_KEY then
        return true
    end

    return table.find(t1.Rarities, p1) ~= nil
end

function t1.Rank(p2) -- line: 43
    -- upvalues: t1 (copy)
    if type(p2) == "string" then
        return table.find(t1.Rarities, p2)
    end

    return nil
end

function t1.Cycle(p3, p4) -- line: 52
    -- upvalues: t1 (copy)
    local v2 = t1.Options()

    return v2[((table.find(v2, if type(p3) == "string" then p3 else t1.NONE_KEY) or 1) - 1 + p4) % #v2 + 1]
end

function t1.ShouldAutoLock(p5, p6) -- line: 61
    -- upvalues: t1 (copy)
    local v3 = t1.Rank(p5)

    if v3 then
        local v4 = t1.Rank(p6)

        if v4 then
            return v3 <= v4
        end
    end

    return false
end

function t1.IsLocked(p7) -- line: 76
    if type(p7) == "table" and type(p7.Data) == "table" then
        return p7.Data.Locked == true
    end

    return false
end

return t1
