-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Default = "rbxassetid://91768837999219",
    Skins = {}
}

function t1.For(p1) -- line: 18
    -- upvalues: t1 (copy)
    return p1 and t1.Skins[p1] or t1.Default
end

return t1
