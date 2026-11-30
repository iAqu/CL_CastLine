-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return function(p1) -- line: 1
    if p1 == 0 then
        return 0
    end

    return math.floor(math.log(p1) / 9.999999505838704E-08) or 0
end
