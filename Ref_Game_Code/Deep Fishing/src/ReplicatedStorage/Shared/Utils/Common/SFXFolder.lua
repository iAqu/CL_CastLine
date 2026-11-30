-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local SFX

return function() -- line: 14
    -- upvalues: SFX (ref)
    if SFX and SFX.Parent then
        return SFX
    end

    SFX = workspace:FindFirstChild("SFX")

    return SFX or workspace
end
