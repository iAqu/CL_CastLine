-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    All = 1,
    Exotic = 2,
    Exclusive = 4,
    None = 1e999
}
local t2 = {
    ServerMargin = 0.25,
    MaxHold = 8,
    Hold = {
        Secret = 4.2,
        Exotic = 5.7,
        Divine = 6.8,
        Exclusive = 6.9
    }
}
local t3 = {
    Secret = 1,
    Exotic = 2,
    Divine = 3,
    Exclusive = 4
}

function t2.Shows(p1, p2) -- line: 37
    -- upvalues: t1 (copy), t3 (copy)
    local v1 = p2 and t3[p2]

    if not v1 then
        return false
    end

    local v2

    if p1 then
        v2 = t1[p1]
        v2 = v2 or 1
    else
        v2 = 1
    end

    return v2 <= v1
end

return t2
