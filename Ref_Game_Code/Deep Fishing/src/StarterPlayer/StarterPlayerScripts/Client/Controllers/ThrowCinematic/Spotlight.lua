-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    JACKPOT = 3,
    NEW = 2,
    RARE = 1,
    FILL = 0
}
local v1 = Color3.fromRGB(95, 255, 140)
local t2 = {
    Key = "KEY!",
    Fragment = "FRAGMENT!",
    Egg = "EGG!"
}

t1.PriceCache = {}
t1.KindCache = {}

local function rarityBadge(p1, p2, p3) -- line: 62
    return {
        Tier = p1,
        Text = string.upper(p2) .. (p3 and "!" or ""),
        Rarity = p2,
        Loud = p3 == true
    }
end

local function newBadge() -- line: 71
    -- upvalues: t1 (copy), v1 (copy)
    return {
        Text = "NEW!",
        Tier = t1.NEW,
        Color = v1
    }
end

local function judgeFind(p4, p5) -- line: 75
    -- upvalues: t1 (copy), v1 (copy), t2 (copy)
    local findRarity = p4.findRarity

    if findRarity then
        local v2 = t2[p5.Kind(p4.name) or ""]

        if v2 then
            return {
                Loud = true,
                Tier = t1.JACKPOT,
                Text = v2,
                Rarity = findRarity
            }
        end

        local v3 = p5.Rank(findRarity) or 0

        if v3 >= 7 then
            return {
                Loud = true,
                Tier = t1.JACKPOT,
                Text = string.upper(findRarity) .. "!",
                Rarity = findRarity
            }
        end

        local v4 = p5.Index and p5.Index.Items
        local v5 = not (v4 and v4[p4.name])

        if v3 >= 6 then
            local t4 = if v5 then {
                Text = "NEW!",
                Tier = t1.NEW,
                Color = v1
            } else {
                Loud = false,
                Tier = t1.RARE,
                Text = string.upper(findRarity) .. "",
                Rarity = findRarity
            }

            t4.Tier = t1.JACKPOT

            return t4
        end

        if v5 then
            return {
                Text = "NEW!",
                Tier = t1.NEW,
                Color = v1
            }
        end
    end

    return nil
end

local function judgeFish(p6, p7, p8, p9) -- line: 101
    -- upvalues: t1 (copy), v1 (copy)
    local rarity = p6.rarity

    if not rarity then
        return nil
    end

    local v6 = p7.Rank(rarity) or 0

    if v6 >= 7 then
        return {
            Loud = true,
            Tier = t1.JACKPOT,
            Text = string.upper(rarity) .. "!",
            Rarity = rarity
        }
    end

    local v7 = p7.Index and p7.Index.Fish

    if not (not (p8 <= 2) or v7 and v7[p6.name]) then
        return {
            Text = "NEW!",
            Tier = t1.NEW,
            Color = v1
        }
    end

    local Stats = p7.Stats
    local v8 = Stats and Stats.Rarities
    local v9 = v8 and v8[rarity] or 0
    local v10 = p7.Ceiling <= v6 and (p9[rarity] or 0) <= 2

    if v6 >= 3 and (v9 < 25 or v10) then
        return {
            Loud = false,
            Tier = t1.RARE,
            Text = string.upper(rarity) .. "",
            Rarity = rarity
        }
    end

    local mutation = p6.mutation
    local v11 = mutation

    if mutation then
        v11 = p7.MutationInfo(mutation)

        local v12 = Stats and Stats.Mutations

        if (v12 and v12[mutation] or 0) < 10 then
            return {
                Tier = t1.RARE,
                Text = string.upper(mutation),
                Color = v11 and v11.SurfaceColor
            }
        end
    end

    if v6 < 2 then
        return nil
    end

    local v13 = if v6 >= 6 or mutation ~= nil and v6 >= 3 then 3 else 2

    if not mutation then
        return {
            Quiet = true,
            Tier = t1.FILL,
            Text = string.upper(rarity),
            Rarity = rarity,
            FillTo = v13
        }
    end

    return {
        Quiet = true,
        Tier = t1.FILL,
        Text = string.upper(mutation),
        Color = v11 and v11.SurfaceColor,
        FillTo = v13
    }
end

function t1.Mark(p10, p11) -- line: 153
    -- upvalues: judgeFind (copy), judgeFish (copy)
    local v14 = p11.Index and p11.Index.Fish
    local t7 = {}
    local n1 = 0

    for _, v15 in ipairs(p10) do
        if not (v15.special or v15.boss) then
            if v15.value == nil then
                local v16 = v15.mutation and p11.MutationInfo(v15.mutation)

                v15.value = p11.Price(v15.name) * (v16 and v16.SellMultiplier or 1)
            end

            if not (v14 and v14[v15.name]) then
                n1 += 1
            end

            if v15.rarity then
                t7[v15.rarity] = (t7[v15.rarity] or 0) + 1
            end
        end
    end

    for _, v17 in ipairs(p10) do
        if v17.boss then
            v17.spotlight = nil
        elseif v17.special then
            v17.spotlight = judgeFind(v17, p11)
        else
            v17.spotlight = judgeFish(v17, p11, n1, t7)
        end
    end
end

function t1.PriceOf(p12, p13) -- line: 183
    local v18 = p12.PriceCache[p13]

    if v18 ~= nil then
        return v18
    end

    local v19 = p12.Content.Item.Fish:Get(p13, true)
    local v20 = v19 and tonumber(v19.SellPrice) or 0

    p12.PriceCache[p13] = v20

    return v20
end

function t1.KindOf(p14, p15) -- line: 193
    local v21 = p14.KindCache[p15]

    if v21 == nil then
        local v22 = p14.Content.FishingObjects:Get(p15, true)

        v21 = v22 and v22.Kind or false
        p14.KindCache[p15] = v21
    end

    return v21 or nil
end

function t1.Evaluate(p16, p17, p18) -- line: 205
    -- upvalues: t1 (copy)
    local v24 = p16.PlayerData:Get()

    t1.Mark(p17, {
        Index = v24 and v24.Index,
        Stats = v24 and v24.Stats,
        Ceiling = p16.Cinematic.Sub.Effects:DepthCeiling(p18),
        Rank = p16.Config.RarityConfig.GetOrder,
        MutationInfo = p16.Config.MutationConfig.Get,
        Price = function(p19) -- Price | line: 213
            -- upvalues: p16 (copy)
            return p16:PriceOf(p19)
        end,
        Kind = function(p20) -- Kind | line: 216
            -- upvalues: p16 (copy)
            return p16:KindOf(p20)
        end
    })
end

return t1
