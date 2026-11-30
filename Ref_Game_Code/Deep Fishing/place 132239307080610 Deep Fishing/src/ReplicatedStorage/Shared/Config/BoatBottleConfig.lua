-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Bottle = "Leviathan Bottle",
    Pools = {
        ["Leviathan Bottle"] = {
            {
                Name = "Giant Rubber Duck",
                Weight = 50
            },
            {
                Name = "Swan Pedalo",
                Weight = 30
            },
            {
                Name = "Shark Hydrofoil",
                Weight = 16
            },
            {
                Name = "Kraken Warship",
                Weight = 3.4
            },
            {
                Name = "Golden Leviathan Flagship",
                Weight = 0.6
            }
        },
        ["Pharaoh Bottle"] = {
            {
                Name = "Papyrus Reed Raft",
                Weight = 45
            },
            {
                Name = "Scarab Skiff",
                Weight = 30
            },
            {
                Name = "Anubis Barge",
                Weight = 18
            },
            {
                Name = "Sphinx Sun Barge",
                Weight = 5
            },
            {
                Name = "Pharaoh Pyramid Ship",
                Weight = 2
            }
        }
    }
}

function t1.Pool(p1) -- line: 35
    -- upvalues: t1 (copy)
    return if type(p1) == "string" then t1.Pools[p1] else nil
end

function t1.Percent(p2, p3) -- line: 43
    -- upvalues: t1 (copy)
    local v1 = t1.Pools[p2]

    if v1 then
        local n1 = 0
        local n2 = 0

        for _, v2 in ipairs(v1) do
            n1 += v2.Weight

            if v2.Name == p3 then
                n2 += v2.Weight
            end
        end

        if n1 > 0 then
            return n2 / n1 * 100
        end
    end

    return 0
end

function t1.FormatPercent(p4) -- line: 59
    if p4 >= 10 then
        return string.format("%d%%", (math.round(p4)))
    end

    return string.format("%.1f", p4):gsub("%.0$", "") .. "%"
end

function t1.Tier(p5, p6) -- line: 67
    -- upvalues: t1 (copy)
    for v3, v4 in ipairs(t1.Pools[p5] or {}) do
        if v4.Name == p6 then
            return v3
        end
    end

    return 1
end

return t1
