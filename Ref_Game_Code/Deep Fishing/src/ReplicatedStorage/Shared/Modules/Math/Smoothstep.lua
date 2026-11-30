-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return function(p1) -- line: 1
    local v1 = math.clamp(p1, 0, 1)

    return v1 * v1 * (3 - v1 * 2)
end
