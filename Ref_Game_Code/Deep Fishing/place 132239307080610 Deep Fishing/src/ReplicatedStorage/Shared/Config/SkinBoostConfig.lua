-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local t2 = {
    "Luck",
    "Coins",
    "XP"
}
local t3 = {
    "Mutation",
    "Golden",
    "Treasure"
}
local t4 = {
    "DoubleCatch"
}
local t1 = {}

t1.Order = { "Luck", "Coins", "XP", "Mutation", "Golden", "Treasure", "DoubleCatch" }

local t5 = {
    Luck = "Luck",
    Coins = "Coins",
    XP = "XP",
    Mutation = "Mutation",
    Golden = "Golden Throw",
    Treasure = "Chest Chance",
    DoubleCatch = "Double Catch"
}

t1.Colors = {
    Luck = "#5EEA4A",
    Coins = "#FFD700",
    XP = "#52F9F9",
    Mutation = "#FF4A4A",
    Golden = "#FFA53D",
    Treasure = "#C77DFF",
    DoubleCatch = "#FF66CC"
}
t1.Boosts = {
    ["Divine King Rod"] = {
        Coins = 1.4,
        Golden = 2
    },
    ["Divine Queen Rod"] = {
        Luck = 1.75,
        Mutation = 1.15
    },
    ["Astral Tide Rod"] = {
        Luck = 1.8,
        Treasure = 1.3
    },
    ["Voidreaper Rod"] = {
        Luck = 2,
        Mutation = 1.2
    },
    ["Jack O Lantern Rod"] = {
        Luck = 1.8,
        Treasure = 1.3
    },
    ["Bloodmoon Count Rod"] = {
        Luck = 2,
        Mutation = 1.2
    },
    ["Oni Soulbinder Rod"] = {
        Luck = 2.25,
        DoubleCatch = 0.05
    },
    ["Nightmare Sovereign Rod"] = {
        Luck = 2.25,
        DoubleCatch = 0.05
    },
    ["Mammoth Relic Rod"] = {
        Luck = 1.8,
        Treasure = 1.3
    },
    ["Frostbrand Rod"] = {
        Luck = 2,
        Mutation = 1.2
    },
    ["Rimecleaver Rod"] = {
        Luck = 2.25,
        DoubleCatch = 0.05
    },
    ["Yang Sunflare Rod"] = {
        Luck = 1.8,
        Treasure = 1.3
    },
    ["Yin Moonfang Rod"] = {
        Luck = 2,
        Mutation = 1.2
    },
    ["Yin Yang Equinox Rod"] = {
        Luck = 2.25,
        DoubleCatch = 0.05
    },
    ["Turkey Plume Rod"] = {
        Luck = 1.5
    },
    ["Cornucopia Rod"] = {
        Luck = 1.9,
        Treasure = 1.35
    },
    ["Nitro Rod"] = {
        Luck = 1.1
    },
    ["Star Rod"] = {
        XP = 1.2
    },
    ["Tidal Rod"] = {
        Luck = 1.2
    },
    ["Nebula Rod"] = {
        Luck = 1.2
    },
    ["Drowned Knight Rod"] = {
        Luck = 1.4,
        Treasure = 1.15
    },
    ["Sunken Sovereign Rod"] = {
        Luck = 1.75,
        Golden = 2
    },
    ["Snowflake Sigil Rod"] = {
        Luck = 1.4,
        Treasure = 1.15
    },
    ["Winter Monarch Rod"] = {
        Luck = 1.75,
        Golden = 2
    },
    ["Amethyst Rod"] = {
        Luck = 1.3
    },
    ["Shark Rod"] = {
        Luck = 1.4,
        Treasure = 1.15
    },
    ["Arcane Rod"] = {
        XP = 1.4,
        Golden = 2
    },
    ["Mariner Rod"] = {
        Coins = 1.2,
        Treasure = 1.15
    },
    ["Skyward Rod"] = {
        Luck = 1.4,
        Golden = 2
    },
    ["Verdant Rod"] = {
        XP = 1.4,
        Mutation = 1.08
    },
    ["Siren Rod"] = {
        Luck = 1.4,
        Golden = 2
    },
    ["Sapphire Rod"] = {
        XP = 1.4,
        Treasure = 1.15
    },
    ["Maelstrom Rod"] = {
        Coins = 1.2,
        Mutation = 1.08
    },
    ["Twilight Rod"] = {
        Luck = 1.4,
        Treasure = 1.15
    },
    ["Chrono Rift Rod"] = {
        Luck = 1.2
    },
    ["Eclipse Reaper Rod"] = {
        Luck = 1.2
    },
    ["Infernal Phoenix Rod"] = {
        Luck = 1.2
    },
    ["Kraken Emperor Rod"] = {
        Luck = 1.2
    },
    ["Sakura Moonblade Rod"] = {
        Luck = 1.2
    },
    ["Seraphic Reaper Rod"] = {
        Luck = 1.2
    },
    ["Pumpkin Patch Rod"] = {
        Luck = 1.2
    },
    ["Bat Wing Rod"] = {
        Luck = 1.2
    },
    ["Bandage Wrap Rod"] = {
        Luck = 1.2
    },
    ["Werewolf Rod"] = {
        Luck = 1.2
    },
    ["Frankenstein Rod"] = {
        Luck = 1.2
    },
    ["Demon Rod"] = {
        Luck = 1.2
    },
    ["Rimewing Rod"] = {
        Luck = 1.15
    },
    ["Acorn Harvest Rod"] = {
        Luck = 1.2
    },
    ["Autumn Maple Rod"] = {
        Luck = 1.4
    },
    ["Avalanche Rod"] = {
        Luck = 1.2
    },
    ["Aurora Veil Rod"] = {
        Luck = 1.25
    },
    ["Crew Anchor Rod"] = {
        Luck = 1.3
    },
    ["Paragon Rod"] = {
        Luck = 1.5
    },
    ["Duskwing Rod"] = {
        XP = 1.6
    },
    ["Ironclad Rod"] = {
        Coins = 1.4,
        Treasure = 1.3
    },
    ["Nightclaw Rod"] = {
        XP = 2,
        Mutation = 1.2
    },
    ["Thunderforge Rod"] = {
        Luck = 2.5,
        Golden = 4
    },
    ["Bunny Rod"] = {
        XP = 1.5
    },
    ["Kitty Rod"] = {
        Luck = 1.6
    },
    ["Blossom Rod"] = {
        Coins = 1.4,
        Treasure = 1.3
    },
    ["Sakura Rod"] = {
        XP = 2,
        Mutation = 1.2
    },
    ["Moonveil Rod"] = {
        Luck = 2.5,
        Golden = 4
    },
    ["Ronin Rod"] = {
        XP = 1.5
    },
    ["Treasure Hunter Rod"] = {
        Coins = 1.3
    },
    ["Redflag Rod"] = {
        Luck = 1.75,
        Golden = 2
    },
    ["Abyssal Eye Rod"] = {
        Luck = 2,
        Mutation = 1.2
    },
    ["Cursed Captain Rod"] = {
        Coins = 1.5,
        Treasure = 1.5
    },
    ["Lantern Rod"] = {
        Luck = 1.5
    },
    ["Inferno Rod"] = {
        Coins = 1.3
    },
    ["Glacier Rod"] = {
        XP = 1.75,
        Mutation = 1.15
    },
    ["Storm Rod"] = {
        Luck = 2,
        Golden = 3
    },
    ["Dragon Rod"] = {
        Luck = 2.5,
        Treasure = 1.6
    }
}

local v1 = table.freeze({})
local v2

local function worn(p1) -- line: 190
    -- upvalues: ReplicatedStorage (copy), v2 (ref)
    v2 = v2 or require(ReplicatedStorage.Shared.Content.Item.Skin)

    return (v2:GetWorn(p1))
end

function t1.Get(p2) -- line: 196
    -- upvalues: t1 (copy), v1 (copy)
    return p2 and t1.Boosts[p2] or v1
end

function t1.Multiplier(p3, p4) -- line: 202
    -- upvalues: t1 (copy)
    local v3 = t1.Get(p3)[p4]

    if type(v3) == "number" then
        return v3
    end

    return 1
end

function t1.WornMultiplier(p5, p6) -- line: 209
    -- upvalues: ReplicatedStorage (copy), t1 (copy), v2 (ref)
    local Multiplier = t1.Multiplier

    v2 = v2 or require(ReplicatedStorage.Shared.Content.Item.Skin)

    return Multiplier(v2:GetWorn(p5), p6)
end

function t1.WornGolden(p7) -- line: 214
    -- upvalues: ReplicatedStorage (copy), t1 (copy), v2 (ref)
    local Get = t1.Get

    v2 = v2 or require(ReplicatedStorage.Shared.Content.Item.Skin)

    return Get((v2:GetWorn(p7))).Golden or 0
end

function t1.WornDoubleCatch(p8) -- line: 219
    -- upvalues: ReplicatedStorage (copy), t1 (copy), v2 (ref)
    local Get = t1.Get

    v2 = v2 or require(ReplicatedStorage.Shared.Content.Item.Skin)

    return Get((v2:GetWorn(p8))).DoubleCatch or 0
end

function t1.Label(p9) -- line: 224
    return "x" .. tostring(math.round(p9 * 100) / 100)
end

function t1.LinesOf(p10) -- line: 231
    -- upvalues: t1 (copy), t5 (copy)
    local t6 = {}

    for _, v6 in ipairs(t1.Order) do
        local v7 = p10[v6]

        if type(v7) == "number" then
            local v8 = if v6 == "Golden" then "-" .. v7
                elseif v6 == "Mutation" then string.format("+%d%%", (math.round((v7 - 1) * 100)))
                elseif v6 == "DoubleCatch" then string.format("%d%%", (math.round(v7 * 100)))
                else t1.Label(v7)

            table.insert(t6, {
                Key = v6,
                Name = t5[v6],
                Value = v8,
                Color = t1.Colors[v6]
            })
        end
    end

    return t6
end

function t1.Lines(p11) -- line: 252
    -- upvalues: t1 (copy)
    return t1.LinesOf(t1.Get(p11))
end

local _require = require
local Skin = ReplicatedStorage.Shared.Content.Item.Skin
local ok, result = pcall(_require, Skin)

if ok and type(result) == "table" and type(result.Items) == "table" then
    for v11 in pairs(result.Items) do
        if not t1.Boosts[v11] then
            warn("skin_boost_missing: " .. v11)
        end
    end

    for v12 in pairs(t1.Boosts) do
        if not result.Items[v12] then
            warn("skin_boost_unknown: " .. v12)
        end
    end
end

for v13, v14 in pairs(t1.Boosts) do
    local n1 = 0
    local n2 = 0
    local n3 = 0

    for v15 in pairs(v14) do
        if table.find(t2, v15) then
            n1 += 1
        elseif table.find(t3, v15) or table.find(t4, v15) then
            n2 += 1
        else
            n3 += 1
        end
    end

    if n1 ~= 1 or n2 > 1 or n3 > 0 then
        warn("skin_boost_bad_row: " .. v13)
    end
end

return t1
