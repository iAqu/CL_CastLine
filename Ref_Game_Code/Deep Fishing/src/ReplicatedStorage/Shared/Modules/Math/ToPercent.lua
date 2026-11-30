-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Round = require(script.Parent.Round)

return function(p1, p2) -- line: 3
    -- upvalues: Round (copy)
    local v1 = p1 * 100

    if v1 == 1 then
        return tostring(100) .. (if p2 then "%" else "")
    end

    if v1 < 1 then
        v1 += 1
    end

    return tostring(Round(v1, 0)) .. (if p2 then "%" else "")
end
