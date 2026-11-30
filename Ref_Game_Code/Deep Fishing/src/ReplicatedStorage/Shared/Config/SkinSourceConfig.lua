-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    ChestPools = {
        ["Elemental Lucky Chest"] = {
            {
                Skin = "Lantern Rod",
                Weight = 50
            },
            {
                Skin = "Inferno Rod",
                Weight = 30
            },
            {
                Skin = "Glacier Rod",
                Weight = 16
            },
            {
                Skin = "Storm Rod",
                Weight = 3.4
            },
            {
                Skin = "Dragon Rod",
                Weight = 0.6
            }
        },
        ["Hero Lucky Chest"] = {
            {
                Skin = "Paragon Rod",
                Weight = 42
            },
            {
                Skin = "Duskwing Rod",
                Weight = 30
            },
            {
                Skin = "Ironclad Rod",
                Weight = 20
            },
            {
                Skin = "Nightclaw Rod",
                Weight = 6
            },
            {
                Skin = "Thunderforge Rod",
                Weight = 2
            }
        },
        ["Charm Lucky Chest"] = {
            {
                Skin = "Bunny Rod",
                Weight = 50
            },
            {
                Skin = "Kitty Rod",
                Weight = 30
            },
            {
                Skin = "Blossom Rod",
                Weight = 15
            },
            {
                Skin = "Sakura Rod",
                Weight = 4
            },
            {
                Skin = "Moonveil Rod",
                Weight = 1
            }
        },
        ["Pirate Lucky Chest"] = {
            {
                Skin = "Ronin Rod",
                Weight = 55
            },
            {
                Skin = "Treasure Hunter Rod",
                Weight = 28
            },
            {
                Skin = "Redflag Rod",
                Weight = 13
            },
            {
                Skin = "Abyssal Eye Rod",
                Weight = 3.5
            },
            {
                Skin = "Cursed Captain Rod",
                Weight = 0.5
            }
        }
    },
    LimitedStock = { "Divine King Rod", "Divine Queen Rod" }
}

function t1.Percent(p1, p2) -- line: 73
    -- upvalues: t1 (copy)
    local v1 = t1.ChestPools[p1]

    if not v1 then
        return 0
    end

    local n1 = 0
    local n2 = 0

    for _, v2 in ipairs(v1) do
        n1 += v2.Weight

        if v2.Skin == p2 then
            n2 = v2.Weight
        end
    end

    if n1 <= 0 then
        return 0
    end

    return math.round(n2 / n1 * 10000) / 100
end

return t1
