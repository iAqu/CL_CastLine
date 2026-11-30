-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local FishSize = require(ReplicatedStorage.Shared.Modules.Fishing.FishSize)
local MutationConfig = require(ReplicatedStorage.Shared.Config.MutationConfig)
local v1 = Random.new()

local function limitedRow(p1, p2, p3) -- line: 11
    -- upvalues: MutationConfig (copy)
    return (setmetatable({}, {
        __index = function(_, p5) -- __index | line: 13
            -- upvalues: p1 (copy), p2 (copy), p3 (copy), MutationConfig (copy)
            if p5 ~= "RollChance" then
                return nil
            end

            if MutationConfig.ChanceAt(p1) > 0 then
                return p2
            end

            return p3 or 0
        end
    }))
end

local t3 = {
    Products = {
        [3] = "x3 Mutation Scroll",
        [10] = "x10 Mutation Scroll",
        [25] = "x25 Mutation Scroll",
        [100] = "x100 Mutation Scroll"
    },
    UltraProducts = {
        [1] = "x1 Ultra Mutation Scroll",
        [3] = "x3 Ultra Mutation Scroll",
        [10] = "x10 Ultra Mutation Scroll",
        [50] = "x50 Ultra Mutation Scroll"
    }
}

function t3.LadderFor(p6) -- line: 63
    -- upvalues: t3 (copy)
    if p6 then
        return t3.UltraProducts
    end

    return t3.Products
end

function t3.SmallestCount(p7) -- line: 67
    -- upvalues: t3 (copy)
    local v2

    for v3 in pairs(t3.LadderFor(p7)) do
        if not v2 or v3 < v2 then
            v2 = v3
        end
    end

    return v2
end

function t3.SmallestProduct(p8) -- line: 77
    -- upvalues: t3 (copy)
    local v4 = t3.SmallestCount(p8)

    return if v4 then t3.LadderFor(p8)[v4] else nil
end

t3.WhaleRobux = 5000

function t3.OfferedCounts(p9, p10) -- line: 98
    -- upvalues: t3 (copy)
    local t4 = {}

    for v5 in pairs(p9) do
        table.insert(t4, v5)
    end

    table.sort(t4)

    if #t4 <= 3 then
        return t4
    end

    local v6 = if t3.WhaleRobux < p10 then #t4 - 3 + 1 else 1
    local t5 = {}

    for i = v6, v6 + 3 - 1 do
        table.insert(t5, t4[i])
    end

    return t5
end

t3.ScrollItem = "Mutation Scroll"
t3.UltraScrollItem = "Ultra Mutation Scroll"

local function stackNamed(p11, p12) -- line: 128
    if type(p11) ~= "table" then
        return nil, nil
    end

    for v8, v9 in pairs(p11) do
        if type(v9) == "table" and v9.Type == "Scroll" and v9.Name == p12 then
            return v8, v9
        end
    end

    return nil, nil
end

local function amountOf(p13) -- line: 140
    if p13 then
        return (math.max(math.floor(tonumber(p13.Data and p13.Data.Amount) or 1), 0))
    end

    return 0
end

function t3.ScrollStack(p14) -- line: 147
    -- upvalues: t3 (copy), stackNamed (copy)
    return stackNamed(p14, t3.ScrollItem)
end

function t3.ScrollCount(p15) -- line: 152
    -- upvalues: t3 (copy)
    local _, v13 = t3.ScrollStack(p15)

    if not v13 then
        return 0
    end

    return (math.max(math.floor(tonumber(v13.Data and v13.Data.Amount) or 1), 0))
end

function t3.UltraScrollStack(p16) -- line: 157
    -- upvalues: t3 (copy), stackNamed (copy)
    return stackNamed(p16, t3.UltraScrollItem)
end

function t3.UltraScrollCount(p17) -- line: 161
    -- upvalues: t3 (copy)
    local _, v17 = t3.UltraScrollStack(p17)

    if not v17 then
        return 0
    end

    return (math.max(math.floor(tonumber(v17.Data and v17.Data.Amount) or 1), 0))
end

function t3.StackFor(p18, p19) -- line: 169
    -- upvalues: t3 (copy)
    if p19 then
        return t3.UltraScrollStack(p18)
    end

    return t3.ScrollStack(p18)
end

function t3.CountFor(p20, p21) -- line: 176
    -- upvalues: t3 (copy)
    if p21 then
        return t3.UltraScrollCount(p20)
    end

    return t3.ScrollCount(p20)
end

t3.RevealOnEmerge = false
t3.MutationRolls = {
    Gold = {
        RollChance = 0.14
    },
    Wet = {
        RollChance = 0.105
    },
    Frozen = {
        RollChance = 0.065
    },
    Toxic = {
        RollChance = 0.055
    },
    Electro = {
        RollChance = 0.04
    },
    Cursed = {
        RollChance = MutationConfig.CursedLive and 0.03 or 0
    },
    Roasted = limitedRow("Roasted", 0.03),
    Yang = {
        RollChance = 0.03
    },
    Diamond = {
        RollChance = 0.025
    },
    Lava = {
        RollChance = 0.015
    },
    Yin = {
        RollChance = 0.0075
    },
    Bloodlit = {
        RollChance = 0.015
    },
    Cosmic = {
        RollChance = 0.005
    }
}
t3.Pity = {
    Spins = 3
}

function t3.PityDue(p22) -- line: 293
    -- upvalues: t3 (copy)
    local Spins = t3.Pity.Spins

    if Spins > 1 then
        return (tonumber(p22) or 0) >= Spins - 1
    end

    return false
end

function t3.ForceMutation(p23) -- line: 301
    -- upvalues: v1 (copy), t3 (copy)
    local v21 = t3.RollOrder()
    local n1 = 0

    for _, v22 in ipairs(v21) do
        n1 += t3.MutationRolls[v22].RollChance
    end

    if n1 <= 0 then
        return nil
    end

    local v23 = (p23 or v1):NextNumber() * n1
    local n2 = 0

    for _, v24 in ipairs(v21) do
        n2 += t3.MutationRolls[v24].RollChance

        if v23 < n2 then
            return v24
        end
    end

    return v21[#v21]
end

t3.Rekin = {
    Name = "Rekin",
    Chance = 0.001
}

function t3.RekinChance() -- line: 342
    -- upvalues: t3 (copy)
    return t3.Rekin.Chance
end

function t3.RollRekin(p24) -- line: 348
    -- upvalues: v1 (copy), t3 (copy)
    return (p24 or v1):NextNumber() < t3.Rekin.Chance
end

function t3.NoneChance() -- line: 360
    -- upvalues: t3 (copy)
    local n3 = 0

    for _, v25 in ipairs(t3.RollOrder()) do
        n3 += t3.MutationRolls[v25].RollChance
    end

    if n3 > 1 then
        warn(string.format("mutation_reroll_chances_over_one: %.3f -- no room left for a clean result", n3))

        return 0
    end

    return 1 - n3
end

t3.Size = {
    MaxGain = 0.1,
    MaxLoss = 0.1,
    PeakOrder = 1,
    MinStep = 0.005,
    Taper = true
}
t3.UltraSize = {
    MaxGain = 0.03228011545636722,
    MaxLoss = 0,
    PeakOrder = 1,
    MinStep = 0.005,
    Taper = true,
    GainOnly = true
}

function t3.RollsSize(p25, p26) -- line: 450
    if p26 == true then
        return true
    end

    return p25 == nil
end

function t3.SizeBand(p27) -- line: 455
    -- upvalues: t3 (copy)
    if p27 then
        return t3.UltraSize
    end

    return t3.Size
end

local t8

function t3.RollOrder() -- line: 463
    -- upvalues: MutationConfig (copy), t3 (copy), t8 (ref)
    if t8 then
        return t8
    end

    local t9 = {}

    for v26, v27 in pairs(t3.MutationRolls) do
        if (v27.RollChance or 0) > 0 and MutationConfig.Get(v26) then
            table.insert(t9, v26)
        end
    end

    table.sort(t9)
    t8 = t9

    return t9
end

function t3.Chances() -- line: 481
    -- upvalues: MutationConfig (copy), t3 (copy)
    local t10 = {}

    for _, v28 in ipairs(t3.RollOrder()) do
        local v29 = MutationConfig.Get(v28)

        table.insert(t10, {
            Name = v28,
            Chance = t3.MutationRolls[v28].RollChance,
            SellMultiplier = v29 and v29.SellMultiplier or 1
        })
    end

    table.sort(t10, function(p28, p29) -- line: 491
        return p28.Chance > p29.Chance
    end)

    return t10
end

function t3.IsRollable(p30) -- line: 499
    -- upvalues: t3 (copy)
    if type(p30) == "string" then
        return t3.MutationRolls[p30] ~= nil
    end

    return false
end

local CursedLive = MutationConfig.CursedLive

t3.UltraMutationRolls = {
    Gold = limitedRow("Roasted", 0.14, 0.17),
    Wet = limitedRow("Roasted", 0.12, 0.145),
    Frozen = limitedRow("Roasted", 0.1, 0.115),
    Toxic = limitedRow("Roasted", 0.095, 0.105),
    Electro = limitedRow("Roasted", 0.09, 0.1),
    Cursed = {
        RollChance = CursedLive and 0.09 or 0
    },
    Roasted = limitedRow("Roasted", 0.09),
    Yang = {
        RollChance = 0.09
    },
    Diamond = {
        RollChance = 0.09
    },
    Lava = {
        RollChance = 0.05
    },
    Yin = {
        RollChance = 0.045
    },
    Bloodlit = {
        RollChance = 0.05
    },
    Cosmic = {
        RollChance = 0.04
    }
}

local function ultraWeight(p31) -- line: 551
    -- upvalues: t3 (copy)
    local v30 = t3.UltraMutationRolls[p31]

    if v30 and v30.RollChance then
        return v30.RollChance
    end

    local v31 = t3.MutationRolls[p31]

    return v31 and v31.RollChance or 0
end

local function ultraTotal() -- line: 560
    -- upvalues: t3 (copy)
    local n4 = 0

    for _, v32 in ipairs(t3.RollOrder()) do
        local v33 = t3.UltraMutationRolls[v32]
        local v34

        if v33 and v33.RollChance then
            v34 = v33.RollChance
        else
            local v35 = t3.MutationRolls[v32]

            v34 = v35 and v35.RollChance or 0
        end

        n4 += v34
    end

    return n4
end

function t3.UltraRollChance(p32) -- line: 570
    -- upvalues: t3 (copy)
    local n5 = 0

    for _, v36 in ipairs(t3.RollOrder()) do
        local v37 = t3.UltraMutationRolls[v36]
        local v38

        if v37 and v37.RollChance then
            v38 = v37.RollChance
        else
            local v39 = t3.MutationRolls[v36]

            v38 = v39 and v39.RollChance or 0
        end

        n5 += v38
    end

    if n5 <= 0 then
        return 0
    end

    local v40 = t3.UltraMutationRolls[p32]
    local RollChance

    if v40 and v40.RollChance then
        RollChance = v40.RollChance

        return RollChance / n5
    end

    local v41 = t3.MutationRolls[p32]

    if v41 then
        RollChance = v41.RollChance
    end

    if not v41 or not RollChance then
        RollChance = 0
    end

    return RollChance / n5
end

function t3.UltraNoneChance() -- line: 581
    return 0
end

function t3.RollUltraMutation(p33) -- line: 589
    -- upvalues: v1 (copy), t3 (copy)
    local v42 = t3.RollOrder()
    local n6 = 0

    for _, v43 in ipairs(t3.RollOrder()) do
        local v44 = t3.UltraMutationRolls[v43]
        local v45

        if v44 and v44.RollChance then
            v45 = v44.RollChance
        else
            local v46 = t3.MutationRolls[v43]

            v45 = v46 and v46.RollChance or 0
        end

        n6 += v45
    end

    if not (n6 <= 0) then
        local v47 = (p33 or v1):NextNumber() * n6
        local n7 = 0

        for _, v48 in ipairs(v42) do
            local v49 = t3.UltraMutationRolls[v48]
            local v50

            if v49 and v49.RollChance then
                v50 = v49.RollChance
            else
                local v51 = t3.MutationRolls[v48]

                v50 = v51 and v51.RollChance or 0
            end

            n7 += v50

            if v47 < n7 then
                return v48
            end
        end
    end

    return v42[#v42]
end

function t3.ChangeChance(p34) -- line: 609
    -- upvalues: t3 (copy)
    if not p34 then
        return 1 - t3.NoneChance()
    end

    local v52 = t3.MutationRolls[p34]

    return 1 - (v52 and v52.RollChance or 0)
end

function t3.RollMutation(_, p36) -- line: 620
    -- upvalues: v1 (copy), t3 (copy)
    local v53 = (p36 or v1):NextNumber()
    local n8 = 0

    for _, v54 in ipairs(t3.RollOrder()) do
        n8 += t3.MutationRolls[v54].RollChance

        if v53 < n8 then
            return v54
        end
    end

    return nil
end

function t3.RollSize(p37, p38, p39, p40) -- line: 635
    -- upvalues: FishSize (copy), v1 (copy), t3 (copy)
    if not (p37 > 0) then
        return p37
    end

    p40 = p40 or t3.Size

    local v56 = FishSize.SampleUnit(p39 or v1, p40.PeakOrder)

    if p40.GainOnly then
        v56 = math.abs(v56)
    end

    local v57 = v56 >= 0
    local v58 = if v57 then p40.MaxGain else p40.MaxLoss

    if p40.Taper then
        local v59 = p38 or FishSize.DefaultRange

        v58 = math.min(v58, math.max(if v57 then v59.Max - p37 else p37 - v59.Min, 0) / p37)
    end

    local v62 = v56 * v58

    if math.abs(v62) < p40.MinStep then
        v62 = math.min(p40.MinStep, v58)

        if not v57 then
            v62 = -v62
        end
    end

    return p37 * (1 + v62)
end

t3.Timing = {
    React = 0.3,
    Descend = 0.7,
    Charge = 1.5,
    Peak = 0.45,
    Emerge = 0.6,
    Hold = 0.3,
    Reveal = 1.5,
    Rekin = 2,
    Settle = 0.4
}

function t3.RevealAt() -- line: 688
    -- upvalues: t3 (copy)
    local Timing = t3.Timing

    return Timing.React + Timing.Descend + Timing.Charge + Timing.Peak + Timing.Emerge + Timing.Hold
end

function t3.Total() -- line: 693
    -- upvalues: t3 (copy)
    local Timing = t3.Timing

    return t3.RevealAt() + Timing.Reveal + Timing.Settle
end

return t3
