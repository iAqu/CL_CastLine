-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return function(p1) -- line: 1
    local _require = require
    local ok, result = pcall(_require, p1)

    if ok and result then
        return result
    end

    warn("Failed to require module:", p1.Name, result)
end
