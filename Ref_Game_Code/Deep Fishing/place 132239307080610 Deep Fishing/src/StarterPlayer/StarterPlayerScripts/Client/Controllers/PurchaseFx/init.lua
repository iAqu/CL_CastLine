-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local MarketplaceService = game:GetService("MarketplaceService")
local LocalPlayer = game:GetService("Players").LocalPlayer
local t1 = {}

local function itemOfProduct(p1) -- line: 30
    return if not string.match(p1, "^%a+ Chest x%d+$") then string.match(p1, "^x%d+%s+(.+)$") or string.match(p1, "^(.-) x%d+$") else nil
end

function t1.Init(p2) -- line: 38
    -- upvalues: MarketplaceService (copy), LocalPlayer (copy)
    p2.Coins = setmetatable(require(script.Coins), {
        __index = p2
    })
    p2.Pass = setmetatable(require(script.Pass), {
        __index = p2
    })
    p2.Delivery = setmetatable(require(script.Delivery), {
        __index = p2
    })
    p2.Egg = setmetatable(require(script.Egg), {
        __index = p2
    })
    p2.Daily = setmetatable(require(script.Daily), {
        __index = p2
    })
    p2.Expected = {}
    p2.Gains = {}

    local v1 = p2.PlayerData:Get() or {}

    p2.LastCash = tonumber(v1.Cash) or 0
    p2.Items = p2:CountItems(v1)
    p2.Passes = p2:OwnedPasses(v1)
    p2.PlayerData:OnUpdate("Cash", function(p3) -- line: 53
        -- upvalues: p2 (copy)
        local v2 = tonumber(p3)

        if not v2 then
            return
        end

        local v3 = v2 - p2.LastCash

        p2.LastCash = v2

        local v4 = p2:CoinPackAmount(1)

        if v3 > 0 and (not v4 or v4 * 0.9 <= v3) then
            p2:Gained("Coins", {
                Amount = v3
            })
        end
    end)
    p2.PlayerData:OnUpdate("Inventory", function() -- line: 67
        -- upvalues: p2 (copy)
        local v5 = p2:CountItems(p2.PlayerData:Get())

        for v6, v7 in pairs(v5) do
            local v8 = v7 - (p2.Items[v6] or 0)

            if v8 > 0 then
                p2:Gained("Item:" .. v6, {
                    Amount = v8
                })
            end
        end

        p2.Items = v5
    end)
    p2.PlayerData:OnUpdate("Gamepasses", function() -- line: 77
        -- upvalues: p2 (copy)
        local v9 = p2:OwnedPasses(p2.PlayerData:Get())

        for v10 in pairs(v9) do
            if not p2.Passes[v10] then
                p2:Gained("Pass:" .. v10, {})
            end
        end

        p2.Passes = v9
    end)
    MarketplaceService.PromptProductPurchaseFinished:Connect(function(p4, p5, p6) -- line: 87
        -- upvalues: p2 (copy), LocalPlayer (copy)
        if p6 and p4 == LocalPlayer.UserId then
            p2:ProductBought(p5)
        end
    end)
    MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(p7, p8, p9) -- line: 92
        -- upvalues: p2 (copy), LocalPlayer (copy)
        if p9 and p7 == LocalPlayer then
            local v11 = p2.Services.Monetization:Get(p8)

            if v11 and v11.Type == "Gamepass" then
                p2:Bought("Pass:" .. v11.Name, {
                    Name = v11.Name
                })
            end
        end
    end)
end

function t1.CountItems(_, p11) -- line: 103
    local t7 = {}
    local v12 = type(p11) == "table"
    local v13 = if v12 then type(p11.Inventory) == "table" else nil
    local v14 = if not v12 or not v13 then {} else p11.Inventory

    for _, v15 in pairs(v14) do
        if type(v15) == "table" and v15.Type ~= "Fish" and type(v15.Name) == "string" then
            local v16 = v15.Data and tonumber(v15.Data.Amount) or 1

            t7[v15.Name] = (t7[v15.Name] or 0) + v16
        end
    end

    return t7
end

function t1.OwnedPasses(_, p13) -- line: 115
    local t8 = {}
    local v17 = type(p13) == "table"
    local v18 = if v17 then type(p13.Gamepasses) == "table" else nil
    local v19 = if not v17 or not v18 then {} else p13.Gamepasses

    for v20, v21 in pairs(v19) do
        if v21 then
            t8[v20] = true
        end
    end

    return t8
end

function t1.CoinPackAmount(p14, p15) -- line: 127
    local function v22() -- line: 128
        -- upvalues: p14 (copy), p15 (copy)
        return p14.Services.Monetization.MonetizationConfig.CoinPackAmount(p14, p14.PlayerData:Get(), p15)
    end

    local ok, result = pcall(v22)

    if ok then
        return result
    end

    if not p14.CoinPackWarned then
        p14.CoinPackWarned = true
        warn(string.format("[PurchaseFx] CoinPackAmount failed, coin packs play nothing: %s", (tostring(result))))
    end

    return nil
end

function t1.ProductBought(p16, p17) -- line: 138
    local v23 = p16.Services.Monetization:Get(p17)
    local v24 = if v23 then type(v23.Name) == "string" else nil

    if v23 and v24 then
        local v25 = tonumber(string.match(v23.Name, "^Coins (%d+)$"))

        if v25 then
            local v26 = p16:CoinPackAmount(v25)

            if v26 then
                p16:Bought("Coins", {
                    Amount = v26,
                    Level = (math.clamp(v25, 1, 5) - 1) / 4
                })
            end
        else
            local Name = v23.Name
            local v27 = if string.match(Name, "^%a+ Chest x%d+$") then nil else string.match(Name, "^x%d+%s+(.+)$") or string.match(Name, "^(.-) x%d+$")

            if v27 and p16.Content.Item:FindInfo(v27) then
                p16:Bought("Item:" .. v27, {
                    Name = v27,
                    Count = tonumber(string.match(v23.Name, " x(%d+)$"))
                })
            end
        end
    end
end

function t1.Gifted(p18, p19) -- line: 160
    local v29 = p18.Services.Monetization:Get(p19)
    local v30 = if v29 then type(v29.Name) == "string" else nil

    if v29 and v30 then
        if v29.Type == "Gamepass" then
            p18:Bought("Pass:" .. v29.Name, {
                Name = v29.Name
            })
        else
            local Reveals = p18.Controllers.Reveals

            Reveals.ChestHype:ExpectProduct(v29.Name)

            if p18.Content.Item.Skin.Items[v29.Name] then
                Reveals.SkinHype:Expect(v29.Name)
            end

            p18:ProductBought(v29.Name)
        end
    end
end

local function matches(p20, p21, p22) -- line: 177
    if p20 == "Coins" then
        return p22.Amount >= p21.Amount * 0.9
    end

    return true
end

local function pending(p23, p24, p25) -- line: 185
    local v31 = p23[p24] or {}

    p23[p24] = v31

    local elapsed = os.clock()

    for i = #v31, 1, -1 do
        if p25 < elapsed - v31[i].At then
            table.remove(v31, i)
        end
    end

    return v31
end

local function push(p26, p27) -- line: 197
    table.insert(p26, p27)

    if #p26 > 4 then
        table.remove(p26, 1)
    end
end

local function pick(p28, p29, p30, p31) -- line: 206
    local n1 = 1e999
    local v32

    for v33, v34 in ipairs(p29) do
        if p30(v34) then
            if p28 ~= "Coins" then
                return v33
            end

            if p31(v34) < n1 then
                v32 = v33
                n1 = p31(v34)
            end
        end
    end

    return v32
end

function t1.Bought(p32, p33, p34) -- line: 223
    -- upvalues: pending (copy), pick (copy)
    p34.At = os.clock()

    local v35 = pending(p32.Gains, p33, 15)
    local v36 = pick(p33, v35, function(p35) -- line: 226
        -- upvalues: p33 (copy), p34 (copy)
        if p33 == "Coins" then
            return p35.Amount >= p34.Amount * 0.9
        end

        return true
    end, function(p36) -- line: 228
        return p36.Amount
    end)

    if v36 then
        p32:Celebrate(p33, p34, table.remove(v35, v36))
    else
        local v37 = pending(p32.Expected, p33, 60)

        table.insert(v37, p34)

        if #v37 > 4 then
            table.remove(v37, 1)
        end
    end
end

function t1.Gained(p37, p38, p39) -- line: 240
    -- upvalues: pending (copy), pick (copy)
    p39.At = os.clock()

    local v38 = pending(p37.Expected, p38, 60)
    local v39 = pick(p38, v38, function(p40) -- line: 243
        -- upvalues: p38 (copy), p39 (copy)
        if p38 == "Coins" then
            return p39.Amount >= p40.Amount * 0.9
        end

        return true
    end, function(p41) -- line: 245
        return -p41.Amount
    end)

    if v39 then
        p37:Celebrate(p38, table.remove(v38, v39), p39)
    else
        local v40 = pending(p37.Gains, p38, 15)

        table.insert(v40, p39)

        if #v40 > 4 then
            table.remove(v40, 1)
        end
    end
end

function t1.Celebrate(p42, p43, p44, p45) -- line: 255
    if p43 == "Coins" then
        p42.Coins:Play(p44.Amount, p44.Level)
    elseif string.sub(p43, 1, 5) == "Pass:" then
        p42.Pass:Play(p44.Name)
    elseif string.sub(p43, 1, 5) == "Item:" then
        local v41 = p42.Config.BlackFridayConfig.BonusItems[p44.Name] == true and p44.Count ~= nil and (p45.Amount or 1) > p44.Count

        p42.Delivery:Play(p44.Name, p45.Amount or 1, nil, v41)
    end
end

return t1
