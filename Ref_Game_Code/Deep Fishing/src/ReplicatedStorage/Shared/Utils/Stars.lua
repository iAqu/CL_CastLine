-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    GLYPH = "★",
    COLOR = Color3.fromRGB(255, 215, 0)
}

function t1.Text(p1) -- line: 10
    -- upvalues: t1 (copy)
    return string.rep(t1.GLYPH, (math.max(0, p1 or 0)))
end

function t1.Rich(p2) -- line: 15
    -- upvalues: t1 (copy)
    if not p2 or p2 <= 0 then
        return ""
    end

    return string.format("<font color=\"rgb(255,215,0)\">%s</font>", t1.Text(p2))
end

return t1
