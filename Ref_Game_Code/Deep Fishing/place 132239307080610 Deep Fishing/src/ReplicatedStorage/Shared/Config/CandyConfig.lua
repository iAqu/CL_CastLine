-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local WorldsConfig = require(script.Parent.WorldsConfig)
local MoneyLib = require(ReplicatedStorage.Shared.Vendors.MoneyLib)
local t1 = {
    Currency = "CandyCorn",
    EndsAt = 1793491200,
    CandyPerCast = 3500,
    CountdownSeconds = 604800,
    HTMLColor = "#FFA531",
    Icon = "rbxassetid://134589522364906"
}
local t2
local self = setmetatable({}, {
    __mode = "k"
})

local function candyWorldKey() -- line: 29
    -- upvalues: WorldsConfig (copy), t1 (copy)
    for v2, v3 in pairs(WorldsConfig.Worlds) do
        if v3.Currency == t1.Currency then
            return v2
        end
    end

    return nil
end

local function candyWorldNumbers() -- line: 38
    -- upvalues: WorldsConfig (copy), t1 (copy), t2 (ref)
    if t2 then
        return t2
    end

    t2 = {}

    for _, v4 in pairs(WorldsConfig.Worlds) do
        if v4.Currency == t1.Currency and v4.WorldNumber then
            local t5 = t2

            t5[v4.WorldNumber] = true
        end
    end

    return t2
end

function t1.Live(p1) -- line: 50
    -- upvalues: Exact (copy), t1 (copy)
    return (p1 or Exact()) < t1.EndsAt
end

function t1.IsCandyFish(p2, p3) -- line: 55
    -- upvalues: candyWorldNumbers (copy)
    local v5 = p2.Content.Item.Fish.Items[p3]

    return v5 ~= nil and candyWorldNumbers()[v5.World] == true
end

function t1.CurrencyOf(p4, p5) -- line: 60
    -- upvalues: t1 (copy)
    if t1.IsCandyFish(p4, p5) and t1.Live() then
        return t1.Currency
    end

    return "Cash"
end

function t1.CurrencyHere(p6) -- line: 64
    -- upvalues: WorldsConfig (copy), t1 (copy)
    local v6 = WorldsConfig.ForPlayerData(p6)

    if v6 and v6.Currency == t1.Currency and t1.Live() then
        return t1.Currency
    end

    return "Cash"
end

function t1.SellsHere(p7, p8, p9) -- line: 72
    -- upvalues: t1 (copy)
    if t1.Live() then
        return t1.IsCandyFish(p7, p9) == (t1.CurrencyHere(p8) == t1.Currency)
    end

    return true
end

function t1.WrongSellerText(p10, p11) -- line: 80
    -- upvalues: t1 (copy)
    if t1.IsCandyFish(p10, p11) then
        return "Sell Halloween fish in Haunted Hollow!"
    end

    return "This seller only buys Halloween fish!"
end

function t1.PerCast(p12, p13) -- line: 89
    -- upvalues: WorldsConfig (copy), t1 (copy)
    local v7

    if p13 then
        local v8 = false

        for v9, v10 in pairs(WorldsConfig.Worlds) do
            if v10.Currency == t1.Currency then
                v7 = v9
                v8 = true
                break
            end
        end

        if not v8 then
            v7 = nil
        end
    else
        v7 = p13
    end

    if v7 then
        local EventGearConfig = p12.Config.EventGearConfig
        local v11 = EventGearConfig.WorldSet(v7)
        local v12 = table.clone(p13)

        v12.World = WorldsConfig.Worlds[v7].UIName

        local v13 = EventGearConfig.BestOwned(p13, v11)
        local v14, v15

        if v13 then
            v14 = v13
            v15 = true
        elseif type(p13.GearRods) == "table" then
            local v16 = p13.GearRods[v11]

            if v16 then
                v14 = v16
                v15 = true
            else
                v15 = false
            end
        else
            v15 = false
        end

        if not v15 then
            local StarterRod = if v11 then EventGearConfig.Worlds[v11].StarterRod else nil

            v14 = if not v11 or not StarterRod then p13.RodEquipped else StarterRod
        end

        v12.RodEquipped = v14

        local CandyPrice = p12.Services.Monetization.MonetizationConfig.ExpectedCoinsPerCast(p12, v12, WorldsConfig.Worlds[v7], "CandyPrice")

        if CandyPrice > 0 then
            return CandyPrice
        end
    end

    return t1.CandyPerCast
end

function t1.ConvertRate(p14, p15) -- line: 108
    -- upvalues: t1 (copy), self (copy)
    if not p15 then
        return 0
    end

    local elapsed = os.clock()
    local v17 = self[p15]

    if v17 and elapsed - v17.At < 10 then
        return v17.Rate
    end

    local v18 = p14.Services.Monetization.MonetizationConfig.ExpectedCoinsPerCast(p14, p15) / t1.PerCast(p14, p15)

    self[p15] = {
        At = elapsed,
        Rate = v18
    }

    return v18
end

function t1.Payout(p16, _, p18, p19) -- line: 122
    -- upvalues: t1 (copy)
    p19 = p19 or 0

    if not (t1.IsCandyFish(p16, p18) and t1.Live()) then
        return "Cash", p19
    end

    return t1.Currency, p19
end

function t1.Format(p20, p21) -- line: 130
    -- upvalues: MoneyLib (copy), t1 (copy)
    if p20 == t1.Currency then
        return MoneyLib.DealWithPoints(p21)
    end

    return MoneyLib.HandleMoney(p21)
end

function t1.IconOf(p22) -- line: 137
    -- upvalues: t1 (copy)
    return if p22 == t1.Currency then t1.Icon else nil
end

return t1
