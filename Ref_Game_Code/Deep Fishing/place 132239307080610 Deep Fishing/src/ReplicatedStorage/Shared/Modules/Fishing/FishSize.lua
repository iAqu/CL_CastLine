-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    DefaultRange = {
        Min = 0.55,
        Mode = 1,
        Max = 1.85
    },
    PeakOrder = 1,
    BridgeFrom = 1.8,
    NaturalMax = 2,
    AnchorOdds = 2000,
    TailFactor = 20,
    Cap = 5,
    CapValue = 64
}

require(game:GetService("ReplicatedStorage").Shared.Config.BalancePass).Apply("FishSize", t1)

local v1 = Random.new()

function t1.SampleUnit(p1, p2) -- line: 19
    if p2 <= 0 then
        return p1:NextNumber(-1, 1)
    end

    if p2 == 1 then
        local v2 = p1:NextNumber(-1, 1)
        local v3 = p1:NextNumber(-1, 1)
        local v4 = p1:NextNumber(-1, 1)

        return v2 + v3 + v4 - math.min(v2, v3, v4) - math.max(v2, v3, v4)
    end

    local v5 = p2 * 2 + 1
    local v6 = table.create(v5)

    for i = 1, v5 do
        v6[i] = p1:NextNumber(-1, 1)
    end

    table.sort(v6)

    return v6[p2 + 1]
end

local SampleUnit2 = t1.SampleUnit

function t1.FromUnit(p3, p4) -- line: 41
    -- upvalues: t1 (copy)
    p4 = p4 or t1.DefaultRange

    if p3 < 0 then
        return p4.Mode + p3 * (p4.Mode - p4.Min)
    end

    return p4.Mode + p3 * (p4.Max - p4.Mode)
end

local function chanceAbove(p5) -- line: 50
    local v8 = (p5 + 1) / 2

    return (math.max(1 - (v8 * 3 * v8 - v8 * 2 * v8 * v8), 0))
end

local v10 = ((t1.BridgeFrom - 1) / (t1.DefaultRange.Max - 1) + 1) / 2
local v12 = math.max(1 - (v10 * 3 * v10 - v10 * 2 * v10 * v10), 0)
local v13 = 1 / t1.AnchorOdds
local v15 = math.log(v12 / v13)
local v16 = math.log(t1.TailFactor)
local v17 = t1.NaturalMax ^ 3
local v21 = math.log(t1.CapValue / v17) / math.log(t1.Cap / t1.NaturalMax)

function t1.FromCurve(p6) -- line: 64
    -- upvalues: t1 (copy), v12 (copy), v13 (copy), v15 (copy), v16 (copy)
    local v22 = t1.FromUnit(p6)

    if v22 <= t1.BridgeFrom then
        return v22
    end

    local v23 = (p6 + 1) / 2
    local v25 = math.max(1 - (v23 * 3 * v23 - v23 * 2 * v23 * v23), 0)

    if v13 <= v25 then
        return t1.BridgeFrom + (t1.NaturalMax - t1.BridgeFrom) * math.log(v12 / v25) / v15
    end

    return (math.min(t1.Cap, t1.NaturalMax + math.log(v13 / v25) / v16))
end

function t1.Roll(p7, p8) -- line: 77
    -- upvalues: t1 (copy), v1 (copy), SampleUnit2 (copy)
    local v30 = SampleUnit2(p8 or v1, t1.PeakOrder)
    local v31 = p7 and p7.SizeRange

    if v31 then
        return t1.FromUnit(v30, v31)
    end

    return t1.FromCurve(v30)
end

function t1.FromQuantile(p9, p10) -- line: 86
    -- upvalues: t1 (copy)
    local v34 = math.sin(math.asin(math.clamp(p9, 0, 1) * 2 - 1) / 3) * 2

    if p10 then
        return t1.FromUnit(v34, p10)
    end

    return t1.FromCurve(v34)
end

function t1.ValueFactor(p11, p12) -- line: 96
    -- upvalues: t1 (copy), v17 (copy), v21 (copy)
    if p12 or p11 <= t1.NaturalMax then
        return p11 ^ 3
    end

    return v17 * (math.min(p11, t1.Cap) / t1.NaturalMax) ^ v21
end

function t1.MaxNatural(p13) -- line: 103
    -- upvalues: t1 (copy)
    if p13 then
        return p13.Max
    end

    return t1.NaturalMax
end

return t1
