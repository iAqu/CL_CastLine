-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

local function coinLevel(p1, p2) -- line: 10
    local n1 = 1

    for i = 1, 5 do
        local v1 = p1:CoinPackAmount(i)

        if v1 and v1 <= p2 then
            n1 = i
        end
    end

    return (n1 - 1) / 4
end

local t2 = {}

function t2.Coins(p3, p4) -- line: 23
    -- upvalues: coinLevel (copy)
    local v2 = tonumber(p4.Amount)

    if v2 and not (v2 <= 0) then
        local PurchaseFx = p3.Controllers.PurchaseFx

        PurchaseFx.Coins:Play(v2, (coinLevel(PurchaseFx, v2)))
    end
end

function t2.Item(p5, p6) -- line: 32
    local v5 = math.max(math.floor(tonumber(p6.Amount) or 1), 1)

    p5.Controllers.PurchaseFx.Delivery:Play(p6.Item, v5, p6.Label)
end

function t2.Rod(p7, p8) -- line: 37
    local v6 = p7.UI and p7.UI:Get("Rods")
    local v7 = p7.Content.Item.Rod:Get(p8.Item, true)

    if v6 and v6.Hype and v7 then
        v6.Hype:Play(v7)
    end
end

function t2.Skin(p9, p10) -- line: 45
    p9.Controllers.Reveals.SkinHype:Play(p10.Item, (tonumber(p10.Serial)))
end

function t2.Pass(p11, p12) -- line: 49
    local Pass = p11.Controllers.PurchaseFx.Pass

    if table.find(Pass:Names(), p12.Item) then
        Pass:Play(p12.Item)
    end
end

function t2.Product(p13, p14) -- line: 56
    p13.Controllers.PurchaseFx:Gifted(p14.Item)
end

function t1.Run(p15, p16) -- line: 60
    -- upvalues: t2 (copy)
    local v8 = t2[p16.Kind]

    if not v8 then
        return
    end

    local function v9() -- line: 65
        -- upvalues: p15 (copy), p16 (copy), v8 (copy)
        v8(p15, p16)
    end

    local ok, result = pcall(v9)

    if ok then
        return
    end

    warn(string.format("[CMDR] GiveFx %s %s: %s", tostring(p16.Kind), tostring(p16.Item), (tostring(result))))
end

return t1
