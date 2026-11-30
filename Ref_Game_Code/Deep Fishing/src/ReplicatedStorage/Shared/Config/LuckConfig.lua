-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Gamepasses = {
        Lucky = 0.5,
        ["Super Lucky"] = 1,
        ["Ultra Lucky"] = 2.5,
        ["Mega Lucky"] = 5,
        VIP = 0.25
    },
    PassRarity = {
        ["Mega Lucky"] = {
            Exotic = 1.25,
            Divine = 1.25
        }
    }
}

function t1.RarityBoostsFor(p1) -- line: 63
    -- upvalues: t1 (copy)
    local t2 = {}

    if type(p1) == "table" then
        for v1, v2 in pairs(t1.PassRarity) do
            if p1[v1] then
                for v3, v4 in pairs(v2) do
                    t2[v3] = (t2[v3] or 1) * v4
                end
            end
        end
    end

    return t2
end

function t1.Percent(p2) -- line: 80
    -- upvalues: t1 (copy)
    return string.format("+%d%%", (math.round((t1.Gamepasses[p2] or 0) * 100)))
end

function t1.MultiplierFor(p3) -- line: 86
    -- upvalues: t1 (copy)
    local v6

    if type(p3) ~= "table" then
        v6 = 1

        return v6
    end

    v6 = 1

    for v7, v8 in pairs(t1.Gamepasses) do
        if p3[v7] then
            v6 += v8
        end
    end

    return v6
end

return t1
