-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return function(p1, p2) -- line: 1
    local v1 = 10 ^ (p2 or 0)

    return math.floor(p1 * v1 + 0.5) / v1
end
