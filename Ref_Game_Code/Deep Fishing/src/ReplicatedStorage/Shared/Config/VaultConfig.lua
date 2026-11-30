-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    CapacityLevels = { 500 }
}

function t1.CapacityOf(p1) -- line: 5
    -- upvalues: t1 (copy)
    local CapacityLevels = t1.CapacityLevels

    return CapacityLevels[math.clamp(math.floor(type(p1) == "table" and tonumber(p1.Level) or 1), 1, #CapacityLevels)]
end

function t1.Count(p2) -- line: 11
    local n1 = 0

    for _, v4 in pairs(type(p2) == "table" and p2.Fish or {}) do
        if type(v4) == "table" then
            n1 += 1
        end
    end

    return n1
end

return t1
