-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local t1 = {
    PausedWorlds = {
        Pond = true,
        IceFishing = true
    },
    Potions = {
        Luck = {
            DisplayName = "Luck Potion",
            Duration = 600,
            Button = "Potion_Luck",
            Item = "Luck Potion",
            Luck = 0.5
        },
        Beginner = {
            DisplayName = "Beginner's Luck",
            Duration = 900,
            Button = "Potion_Beginner",
            Luck = 1.5
        },
        StayLuck = {
            DisplayName = "Lucky Gift",
            Duration = 300,
            Button = "Potion_StayLuck",
            Luck = 1
        },
        Coins = {
            DisplayName = "Coins Potion",
            Duration = 600,
            Button = "Potion_Coins",
            Item = "Coins Potion",
            Coins = 0.5
        },
        XP = {
            DisplayName = "XP Potion",
            Duration = 600,
            Button = "Potion_XP",
            Item = "XP Potion",
            XP = 0.5
        },
        Mutation = {
            DisplayName = "Mutation Potion",
            Duration = 600,
            Button = "Potion_Mutation",
            Item = "Mutation Potion",
            Mutation = 0.5
        },
        Capacity = {
            DisplayName = "Capacity Potion",
            Duration = 600,
            Button = "Potion_Capacity",
            Item = "Capacity Potion",
            Capacity = 5
        },
        GhostLight = {
            DisplayName = "Ghost Light",
            Duration = 900,
            Button = "Potion_JackOLure",
            Item = "Ghost Light Potion",
            Rarity = {
                Secret = 2,
                Exotic = 2
            }
        },
        CathedralLight = {
            DisplayName = "Cathedral Light",
            Duration = 1200,
            Button = "Potion_Wraithwhale",
            Rarity = {
                Secret = 3,
                Exotic = 3
            }
        },
        UltraLuck = {
            DisplayName = "Ultra Luck Potion",
            Duration = 600,
            Button = "Potion_UltraLuck",
            Item = "Ultra Luck Potion",
            Luck = 1
        },
        UltraCoins = {
            DisplayName = "Ultra Coins Potion",
            Duration = 600,
            Button = "Potion_UltraCoins",
            Item = "Ultra Coins Potion",
            Coins = 1
        },
        UltraXP = {
            DisplayName = "Ultra XP Potion",
            Duration = 600,
            Button = "Potion_UltraXP",
            Item = "Ultra XP Potion",
            XP = 1
        },
        UltraMutation = {
            DisplayName = "Ultra Mutation Potion",
            Duration = 600,
            Button = "Potion_UltraMutation",
            Item = "Ultra Mutation Potion",
            Mutation = 1
        },
        UltraCapacity = {
            DisplayName = "Ultra Capacity Potion",
            Duration = 600,
            Button = "Potion_UltraCapacity",
            Item = "Ultra Capacity Potion",
            Capacity = 10
        }
    }
}

function t1.Get(p1) -- line: 169
    -- upvalues: t1 (copy)
    return t1.Potions[p1]
end

function t1.IsPaused(p2) -- line: 173
    local v1 = p2 and p2.PotionsPausedAt

    if type(v1) == "number" then
        return v1 > 0
    end

    return false
end

function t1.Clock(p3, p4) -- line: 179
    -- upvalues: Exact (copy), t1 (copy)
    if t1.IsPaused(p3) then
        return p3.PotionsPausedAt
    end

    return p4 or Exact()
end

function t1.Remaining(p5, p6, p7) -- line: 188
    -- upvalues: t1 (copy)
    local v2 = p5 and p5.Potions

    if type(v2) ~= "table" then
        return 0
    end

    local v3 = v2[p6]

    if type(v3) ~= "number" then
        return 0
    end

    return (math.max(v3 - t1.Clock(p5, p7), 0))
end

function t1.IsActive(p8, p9, p10) -- line: 200
    -- upvalues: t1 (copy)
    return t1.Remaining(p8, p9, p10) > 0
end

function t1.Bonus(p11, p12, p13) -- line: 207
    -- upvalues: Exact (copy), t1 (copy)
    if t1.IsPaused(p11) then
        return 0
    end

    p13 = p13 or Exact()

    local n1 = 0

    for v6, v7 in pairs(t1.Potions) do
        local v8 = v7[p12]

        if type(v8) == "number" and t1.Remaining(p11, v6, p13) > 0 then
            n1 += v8
        end
    end

    return n1
end

function t1.LuckBonus(p14, p15) -- line: 222
    -- upvalues: t1 (copy)
    return t1.Bonus(p14, "Luck", p15)
end

function t1.CoinsBonus(p16, p17) -- line: 226
    -- upvalues: t1 (copy)
    return t1.Bonus(p16, "Coins", p17)
end

function t1.RarityBoosts(p18, p19) -- line: 232
    -- upvalues: Exact (copy), t1 (copy)
    local t2 = {}

    if not t1.IsPaused(p18) then
        local v9 = p19 or Exact()

        for v10, v11 in pairs(t1.Potions) do
            local Rarity = v11.Rarity

            if type(Rarity) == "table" and t1.Remaining(p18, v10, v9) > 0 then
                for v12, v13 in pairs(Rarity) do
                    if type(v13) == "number" then
                        t2[v12] = math.max(t2[v12] or 1, v13)
                    end
                end
            end
        end
    end

    return t2
end

function t1.KeyForItem(p20) -- line: 252
    -- upvalues: t1 (copy)
    for v15, v16 in pairs(t1.Potions) do
        if v16.Item == p20 then
            return v15
        end
    end

    return nil
end

function t1.Extend(p21, p22, p23, p24) -- line: 263
    -- upvalues: t1 (copy)
    local v17 = t1.Get(p22)

    if not v17 then
        return nil
    end

    if type(p21.Potions) ~= "table" then
        p21.Potions = {}
    end

    local v18 = t1.Clock(p21, p24)
    local v20 = math.max(p21.Potions[p22] or 0, v18)

    p21.Potions[p22] = v20 + (p23 or v17.Duration)

    return p21.Potions[p22]
end

function t1.Pause(p25, p26) -- line: 279
    -- upvalues: Exact (copy), t1 (copy)
    if t1.IsPaused(p25) then
        return false
    end

    p25.PotionsPausedAt = p26 or Exact()

    return true
end

function t1.Resume(p27, p28) -- line: 289
    -- upvalues: Exact (copy), t1 (copy)
    if not t1.IsPaused(p27) then
        return false
    end

    local PotionsPausedAt = p27.PotionsPausedAt
    local v22 = math.max((p28 or Exact()) - PotionsPausedAt, 0)

    if type(p27.Potions) == "table" then
        for v23, v24 in pairs(p27.Potions) do
            if type(v24) == "number" and PotionsPausedAt < v24 then
                p27.Potions[v23] = v24 + v22
            end
        end
    end

    p27.PotionsPausedAt = 0

    return true
end

function t1.Sync(p29, p30) -- line: 308
    -- upvalues: t1 (copy)
    if t1.PausedWorlds[p29.World] then
        return t1.Pause(p29, p30)
    end

    return t1.Resume(p29, p30)
end

return t1
