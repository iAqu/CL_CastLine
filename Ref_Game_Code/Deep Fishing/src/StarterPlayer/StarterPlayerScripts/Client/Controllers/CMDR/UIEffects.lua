-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}
local t2 = {
    BoatBottle = true,
    Egg = true,
    Scroll = true
}
local t3 = {
    "Chest",
    "Egg",
    "Scroll"
}

local function pick(p1, p2) -- line: 25
    local v1 = string.lower(p2)
    local n1 = 1e999
    local v2

    for _, v3 in ipairs(p1) do
        local v4 = string.lower(v3)
        local v5 = string.gsub(v4, " rod$", "")
        local v6 = if v4 == v1 or v5 == v1 then 1
            elseif string.sub(v4, 1, #v1) == v1 then 2
            elseif string.find(v4, v1, 1, true) then 3
            else nil

        if v6 and (v6 < n1 or v6 == n1 and #v3 < #v2) then
            n1 = v6
            v2 = v3
        end
    end

    return v2
end

local function namesOf(p3) -- line: 42
    local t4 = {}

    for v8 in pairs(p3) do
        table.insert(t4, v8)
    end

    table.sort(t4)

    return t4
end

local t5 = {}

function t5.RodPurchase(p4, p5) -- line: 55
    -- upvalues: pick (copy), namesOf (copy)
    local Rod = p4.Content.Item.Rod
    local v9 = if p5 then pick(namesOf(Rod.Items), p5) else (p4.PlayerData:Get() or {}).RodEquipped

    if v9 then
        local v10 = p4.UI and p4.UI:Get("Rods")

        if not (v10 and v10.Hype) then
            return "Rod shop not loaded yet"
        end

        v10.Hype:Play(Rod:Get(v9, true))

        return nil
    end

    if p5 then
        return (string.format("No rod matches \"%s\"", p5))
    end

    return "No rod equipped"
end

function t5.SkinPurchase(p6, p7, p8) -- line: 69
    -- upvalues: pick (copy), namesOf (copy)
    local v11 = if p7 then pick(namesOf(p6.Content.Item.Skin.Items), p7) else "Voidreaper Rod"

    if not v11 then
        return string.format("No skin matches \"%s\"", (tostring(p7)))
    end

    local SkinHype = p6.Controllers.Reveals.SkinHype
    local v12 = if p8 == nil then math.random(1, SkinHype:StockMax(v11) or 1000) elseif not (p8 <= 0) then math.floor(p8) else nil

    SkinHype:Play(v11, v12)

    return nil
end

function t5.ChestPurchase(p9, p10, p11) -- line: 83
    -- upvalues: pick (copy)
    local t6 = {}

    for v13, v14 in pairs(p9.Content.Item.Chest.Items) do
        if type(v14) == "table" and v14.Kind == "SkinChest" then
            table.insert(t6, v13)
        end
    end

    table.sort(t6)

    local v15 = if p10 then pick(t6, p10) else "Hero Lucky Chest"

    if not v15 then
        return string.format("No skin chest matches \"%s\" (%s)", p10, table.concat(t6, ", "))
    end

    local v16 = if not (p11 and p11 >= 1) then 1 else math.floor(p11)

    p9.Controllers.Reveals.ChestHype:Play(v15, v16)

    return nil
end

function t5.CoinPurchase(p12, p13) -- line: 101
    local PurchaseFx = p12.Controllers.PurchaseFx
    local v17 = if p13 then tonumber(p13) else 3

    if not v17 or not (v17 >= 1) or not (v17 <= 5) or v17 % 1 ~= 0 then
        return string.format("CoinPurchase takes a pack number, 1 to %d", 5)
    end

    local v18 = PurchaseFx:CoinPackAmount(v17)

    if not v18 then
        return "Can't find what that pack pays"
    end

    PurchaseFx.Coins:Play(v18, (v17 - 1) / 4)

    return nil
end

function t5.PassPurchase(p14, p15) -- line: 115
    -- upvalues: pick (copy)
    local PurchaseFx = p14.Controllers.PurchaseFx
    local v19 = PurchaseFx.Pass:Names()
    local v20 = if p15 then pick(v19, p15) else "VIP"

    if not v20 then
        return string.format("No gamepass matches \"%s\" (%s)", p15, table.concat(v19, ", "))
    end

    PurchaseFx.Pass:Play(v20)

    return nil
end

function t5.ItemDelivery(p16, p17, p18) -- line: 127
    -- upvalues: t2 (copy), t3 (copy), pick (copy)
    local t7 = {}

    for _, v21 in ipairs(t3) do
        local v22 = p16.Content.Item[v21]

        for v23, v24 in pairs(v22 and v22.Items or {}) do
            if type(v24) == "table" and t2[v24.Kind] and (v24.Kind ~= "Egg" or not v24.World) then
                table.insert(t7, v23)
            end
        end
    end

    table.sort(t7)

    local v25 = if p17 then pick(t7, p17) else "Leviathan Bottle"

    if not v25 then
        return string.format("No bag item matches \"%s\" (%s)", p17, table.concat(t7, ", "))
    end

    local v26 = if not (p18 and p18 >= 1) then 3 else math.floor(p18)

    p16.Controllers.PurchaseFx.Delivery:Play(v25, v26)

    return nil
end

function t5.DailyClaim(p19, p20) -- line: 149
    local v27 = if p20 then tonumber(p20) else 2

    if not v27 or not (v27 >= 1) or v27 % 1 ~= 0 then
        return "DailyClaim takes a day number, 1 or more"
    end

    local v28 = p19.UI and p19.UI:Get("DailyRewards")

    if v28 and v28.Burst then
        v28:Burst(v27, nil)

        return nil
    end

    return "Daily rewards panel not loaded yet"
end

local function playLuck(p21, p22, p23, p24) -- line: 162
    local LuckEffect = p21.Controllers.Reveals.LuckEffect
    local v29 = LuckEffect:TiersOf(p22)
    local v30 = if p23 then tonumber((string.gsub(p23, "^[xX]", ""))) else p24

    if not (v30 and table.find(v29, v30)) then
        local t8 = {}

        for _, v32 in ipairs(v29) do
            table.insert(t8, "x" .. tostring(v32))
        end

        return string.format("%s has reveals for %s", p22, table.concat(t8, ", "))
    end

    LuckEffect:Play(p22, v30, 1)

    return nil
end

function t5.ServerLuck(p25, p26) -- line: 178
    -- upvalues: playLuck (copy)
    return playLuck(p25, "ServerLuck", p26, 8)
end

function t5.MutationLuck(p27, p28) -- line: 182
    -- upvalues: playLuck (copy)
    return playLuck(p27, "MutationLuck", p28, 2)
end

function t5.BossLuck(p29, p30) -- line: 186
    -- upvalues: playLuck (copy)
    return playLuck(p29, "BossLuck", p30, 2)
end

function t5.ItemLuck(p31, p32) -- line: 190
    -- upvalues: playLuck (copy)
    return playLuck(p31, "ItemLuck", p32, 2)
end

function t5.HatchLuck(p33, p34) -- line: 194
    -- upvalues: playLuck (copy)
    return playLuck(p33, "HatchLuck", p34, 2)
end

function t5.DoubleCatch(p35, p36) -- line: 199
    local v34 = if p36 then tonumber(p36) else 10

    if not v34 or v34 < 1 then
        return "DoubleCatch takes a number of casts, e.g. 10"
    end

    p35.Controllers.Reveals.LuckEffect:Play("DoubleCatch", math.floor(v34), 0)

    return nil
end

function t5.ItemRush(p37, p38) -- line: 209
    local v35 = if p38 then tonumber(p38) else 20

    if not v35 or v35 < 1 then
        return "ItemRush takes a number of throws, e.g. 20"
    end

    p37.Controllers.Reveals.LuckEffect:Play("ItemRush", math.floor(v35), 0)

    return nil
end

function t5.CoinsBoost(p39, p40) -- line: 219
    local v36 = if p40 then tonumber((string.gsub(p40, "[%%+]", ""))) else 50

    if not v36 or v36 <= 0 then
        return "CoinsBoost takes a percent, e.g. 50"
    end

    p39.Controllers.Reveals.LuckEffect:Play("CoinsBoost", math.floor(v36), 0)

    return nil
end

function t1.Run(p41, p42) -- line: 228
    -- upvalues: t5 (copy)
    local v38 = t5[p42.Effect]

    if not v38 then
        return
    end

    local Option, Number = p42.Option, p42.Number
    local ok, result = pcall(v38, p41, Option, Number)

    if ok and not result then
        return
    end

    if not ok then
        warn(string.format("[CMDR] UIEffects %s: %s", tostring(p42.Effect), (tostring(result))))
    end

    p41.Utils.Messaging.Notification({
        Style = "Error",
        Duration = 4,
        Sound = "Error",
        Text = if ok then tostring(result) else "That effect failed to play"
    })
end

return t1
