-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local HttpService = game:GetService("HttpService")

return function(p1) -- line: 4
    -- upvalues: HttpService (copy)
    local v1 = HttpService:GenerateGUID(false)

    if not p1 then
        v1 = table.concat(v1:split("-"), "", 1, 2)
    end

    return v1
end
