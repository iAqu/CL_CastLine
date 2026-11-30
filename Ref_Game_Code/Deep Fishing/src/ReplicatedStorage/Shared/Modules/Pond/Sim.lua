-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local FishSize = require(ReplicatedStorage.Shared.Modules.Fishing.FishSize)
local Item = require(ReplicatedStorage.Shared.Content.Item)
local ItemDataToText = require(ReplicatedStorage.Shared.Modules.Items.ItemDataToText)
local MutationConfig = require(ReplicatedStorage.Shared.Config.MutationConfig)
local MoneyLib = require(ReplicatedStorage.Shared.Vendors.MoneyLib)
local PondConfig = require(ReplicatedStorage.Shared.Config.PondConfig)
local Time = require(ReplicatedStorage.Shared.Modules.Time)
local Mutation = ReplicatedStorage.Shared.Modules.Items.Mutation
local t1 = {}

function t1.FishValue(_, p2) -- line: 16
    -- upvalues: FishSize (copy), Item (copy), ItemDataToText (copy), MutationConfig (copy)
    local v1 = Item.Fish:Get(p2.Name, true)

    if not (v1 and v1.SellPrice) then
        return 0
    end

    local SellPrice = v1.SellPrice

    if p2.Data then
        SellPrice *= FishSize.ValueFactor(p2.Data.Size or 1, v1.SizeRange)
    end

    local v2 = ItemDataToText.GetMutation(p2)
    local v3 = if v2 then MutationConfig.Get(v2) else nil

    if v3 and v3.SellMultiplier then
        SellPrice *= v3.SellMultiplier
    end

    return SellPrice
end

function t1.RatePerMinute(_, p4) -- line: 38
    -- upvalues: PondConfig (copy)
    if p4 <= 0 then
        return 0
    end

    local IncomeKnots = PondConfig.IncomeKnots
    local v4 = IncomeKnots[1]

    if p4 <= v4.Value then
        return v4.PerMinute * p4 / v4.Value
    end

    for i = 2, #IncomeKnots do
        local v5 = IncomeKnots[i]

        if p4 <= v5.Value then
            local v6 = IncomeKnots[i - 1]
            local v10 = math.log(p4 / v6.Value) / math.log(v5.Value / v6.Value)

            return v6.PerMinute * (v5.PerMinute / v6.PerMinute) ^ v10
        end
    end

    local v11 = IncomeKnots[#IncomeKnots]

    return v11.PerMinute * p4 / v11.Value
end

function t1.EventSince(_, p6) -- line: 63
    -- upvalues: ItemDataToText (copy), MutationConfig (copy), Time (copy), Mutation (copy)
    local v12 = ItemDataToText.GetMutation(p6)

    if not v12 then
        return nil
    end

    local Attribute = Mutation:GetAttribute(v12 .. "At")

    if type(Attribute) ~= "number" or Attribute <= 0 then
        return nil
    end

    local v13 = Attribute - Time.Now()

    if v13 <= 0 then
        return nil
    end

    local v14 = MutationConfig.Get(v12)
    local DurationSeconds = v14 and v14.DurationSeconds or 0

    if DurationSeconds <= v13 then
        return 1e999
    end

    return (math.max(DurationSeconds - v13, 1))
end

function t1.EventFactor(p7, p8) -- line: 84
    -- upvalues: PondConfig (copy)
    if p7:EventSince(p8) then
        return 1 + (PondConfig.EventMutationBonus or 0)
    end

    return 1
end

function t1.PetBonusOf(_, p10, p11) -- line: 92
    -- upvalues: Item (copy), PondConfig (copy)
    if type(p10) ~= "string" then
        return 0
    end

    local v16 = PondConfig.PetBonusByPet and PondConfig.PetBonusByPet[p10]

    if not v16 then
        local v17 = Item.Pet.Items[p10]

        v16 = v17 and PondConfig.PetBonus and PondConfig.PetBonus[v17.Rarity] or 0
    end

    if p11 then
        v16 *= PondConfig.PetBonusShiny or 1
    end

    return v16
end

function t1.PetBonusFrom(p12, p13, p14) -- line: 108
    -- upvalues: Item (copy)
    if type(p13) ~= "table" or type(p14) ~= "table" then
        return 0
    end

    local n1 = 0

    for v18, v19 in pairs(p13) do
        local v20 = p14[v18]

        if type(v19) == "number" and type(v20) == "table" and v20.Type == "Pet" then
            n1 += p12:PetBonusOf(v20.Name, Item.Pet:IsShiny(v20))
        end
    end

    return n1
end

function t1.FormatPercent(p15) -- line: 123
    return string.format("%g%%", math.floor(p15 * 10000 + 0.5) / 100)
end

function t1.BaseRate(p16, p17) -- line: 129
    local n2 = 0

    for _, v22 in pairs(p17.Fish or {}) do
        if type(v22) == "table" and v22.Dead ~= true and not p16:IsStarving(v22) then
            n2 += p16:RatePerMinute(p16:FishValue(v22)) * p16:EventFactor(v22)
        end
    end

    return n2 / 60
end

function t1.HungerOf(_, p19) -- line: 145
    -- upvalues: PondConfig (copy)
    local v23 = type(p19) == "table" and p19.Data
    local v24 = v23 and v23.Hunger

    if type(v24) ~= "number" then
        return PondConfig.HungerMax
    end

    return (math.clamp(v24, 0, PondConfig.HungerMax))
end

function t1.IsStarving(p20, p21) -- line: 155
    if p21.Dead == true then
        return false
    end

    return p20:HungerOf(p21) <= 0
end

function t1.UpkeepOf(_, p23) -- line: 162
    -- upvalues: Item (copy), PondConfig (copy)
    local v25 = Item.Fish:Get(p23.Name, true)
    local v26 = v25 and PondConfig.UpkeepRarityWeights[v25.Rarity] or 1

    return PondConfig.UpkeepPointsPerFishPerHour * v26
end

function t1.MaxStock(p24, p25) -- line: 170
    -- upvalues: PondConfig (copy)
    return PondConfig.FoodStockPerSlot * p24:CapacityOf(p25)
end

function t1.Quality(_, p27) -- line: 176
    -- upvalues: Item (copy)
    local n3 = 0
    local n4 = 0

    for v27, v28 in pairs(p27.Fed or {}) do
        local v29 = Item.Food:Get(v27, true)

        n3 += v28 * (v29 and v29.Multiplier or 0)
        n4 += v28
    end

    if n4 <= 0 then
        return 0
    end

    return n3 / n4
end

function t1.Multiplier(p28, p29) -- line: 195
    -- upvalues: Item (copy)
    local v30 = p28:MaxStock(p29)

    if v30 <= 0 then
        return 0
    end

    local n5 = 0

    for v31, v32 in pairs(p29.Fed or {}) do
        local v33 = Item.Food:Get(v31, true)

        n5 += v32 * (v33 and v33.Multiplier or 0)
    end

    return n5 / v30
end

function t1.CapacityOf(_, p31) -- line: 210
    -- upvalues: PondConfig (copy)
    local CapacityLevels = PondConfig.CapacityLevels

    return CapacityLevels[math.clamp(type(p31) == "table" and p31.Level or 1, 1, #CapacityLevels)]
end

function t1.GrowthFactor(_, p33, p34) -- line: 219
    -- upvalues: PondConfig (copy)
    local v35 = math.clamp(p33, 0, PondConfig.HungerMax) / PondConfig.HungerMax

    return 1 + PondConfig.GrowthPerHour / 100 * v35 * p34
end

function t1.MaxSize(_, p36) -- line: 226
    -- upvalues: FishSize (copy), Item (copy)
    local v36 = if type(p36) == "string" then Item.Fish:Get(p36, true) else nil

    return FishSize.MaxNatural(v36 and v36.SizeRange)
end

function t1.FloorDeathPerHour(p37, p38, p39) -- line: 235
    -- upvalues: PondConfig (copy)
    local v37 = p37:MaxStock(p38)
    local v38 = if v37 > 0 then math.clamp(p39 / v37, 0, 1) else 0

    return PondConfig.FloorDeathEmpty + (PondConfig.FloorDeathFull - PondConfig.FloorDeathEmpty) * v38
end

function t1.Simulate(p40, p41, p42, p43, p44) -- line: 252
    -- upvalues: PondConfig (copy)
    local v40 = p40:MaxStock(p41)
    local HungerMax = PondConfig.HungerMax
    local v41 = p40:Quality(p41)
    local v42 = PondConfig.StarvingDeathHours * 3600
    local v43 = 1 + (PondConfig.EventMutationBonus or 0)
    local v45 = math.max(0, tonumber(p41.PetBonus) or 0) + 1
    local t2 = {}

    for v46, v47 in pairs(p41.Fish or {}) do
        if type(v47) == "table" then
            local v48 = type(v47.Data) == "table" and v47.Data or nil

            table.insert(t2, {
                StarvedToDeath = false,
                GUID = v46,
                Dead = v47.Dead == true,
                Hunger = p40:HungerOf(v47),
                StarvingFor = v48 and v48.StarvingFor or 0,
                Size = v48 and v48.Size or 1,
                MaxSize = p40:MaxSize(v47.Name),
                Upkeep = p40:UpkeepOf(v47),
                PerSecond = p40:RatePerMinute(p40:FishValue(v47)) / 60,
                EventSince = p40:EventSince(v47)
            })
        end
    end

    local v50 = math.max(0, p41.Stock or 0)
    local v51 = p41.PendingIncome or 0
    local v52 = math.max(0, p42)
    local v53 = p43 or v52
    local v54 = if p44 then p44.Seconds else 0

    while v52 > 0 do
        local v55 = math.min(PondConfig.SimulateStepSeconds, v52)

        v52 -= v55

        local v56 = math.min(v55, v53)

        v53 -= v56

        local v57 = v56 / 3600
        local n6 = 0

        for _, v58 in ipairs(t2) do
            if not v58.Dead then
                n6 += v58.Upkeep * v57
            end
        end

        local v59 = if n6 > 0 then math.min(1, v50 / n6) else 0

        v50 = math.max(0, v50 - n6 * v59)

        local v62 = if v40 > 0 then v41 * (v50 / v40) / 100 else 0
        local n7 = 0

        for _, v63 in ipairs(t2) do
            if not v63.Dead then
                if v57 > 0 then
                    if v59 > 0 then
                        v63.Hunger = math.min(HungerMax, v63.Hunger + HungerMax * v59)
                    else
                        v63.Hunger = math.max(0, v63.Hunger - PondConfig.HungerDrainPerHour * v57)
                    end

                    if v63.Hunger <= 0 then
                        v63.StarvingFor += v56

                        if v42 <= v63.StarvingFor then
                            v63.Dead = true
                            v63.StarvedToDeath = true
                        elseif v63.Hunger > 0 then
                            local v66 = if v63.EventSince and v52 < v63.EventSince then v43 else 1

                            n7 += v63.PerSecond * (1 + v62) * v66 * v45 * v55

                            local v68 = math.min(v63.Size * p40:GrowthFactor(v63.Hunger, v55 / 3600), v63.MaxSize)

                            if v63.Size < v68 then
                                v63.Size = v68
                            end
                        end
                    else
                        v63.StarvingFor = 0

                        if v63.Hunger > 0 then
                            local v69 = if v63.EventSince and v52 < v63.EventSince then v43 else 1

                            n7 += v63.PerSecond * (1 + v62) * v69 * v45 * v55

                            local v71 = math.min(v63.Size * p40:GrowthFactor(v63.Hunger, v55 / 3600), v63.MaxSize)

                            if v63.Size < v71 then
                                v63.Size = v71
                            end
                        end
                    end
                elseif v63.Hunger > 0 then
                    local v72 = if v63.EventSince and v52 < v63.EventSince then v43 else 1

                    n7 += v63.PerSecond * (1 + v62) * v72 * v45 * v55

                    local v74 = math.min(v63.Size * p40:GrowthFactor(v63.Hunger, v55 / 3600), v63.MaxSize)

                    if v63.Size < v74 then
                        v63.Size = v74
                    end
                end
            end
        end

        if p44 then
            local v75 = math.clamp(v54, 0, v55)

            v54 -= v75
            n7 *= p44.Share * v75 / v55
        end

        local n8 = 0

        for _, v76 in ipairs(t2) do
            if not v76.Dead and v76.Hunger > 0 then
                n8 += v76.PerSecond
            end
        end

        local v77 = n8 * 3600 * (PondConfig.MaxPendingHours or 1e999)
        local v78 = v51 + n7

        v51 = if v77 < v78 then math.max(v77, v51) else v78
    end

    local n9 = 0

    for _, v79 in ipairs(t2) do
        if not v79.Dead and v79.Hunger > 0 then
            n9 += v79.PerSecond * (if v79.EventSince then v43 else 1)
        end
    end

    local t4 = {}
    local v80 = p41.Stock or 0

    if v80 > 0 then
        local v81 = v50 / v80

        for v82, v83 in pairs(p41.Fed or {}) do
            t4[v82] = v83 * v81
        end
    end

    return {
        Stock = v50,
        PendingIncome = v51,
        BaseRate = n9,
        Boost = if v40 > 0 then v41 * (v50 / v40) / 100 else 0,
        PetBonus = v45 - 1,
        Fed = t4,
        Fish = t2
    }
end

function t1.Project(p45, p46, p47) -- line: 405
    local v84 = p46.LastTick or 0

    if v84 <= 0 then
        return p46.PendingIncome or 0, p46.Stock or 0
    end

    local v86 = p45:Simulate(p46, (math.max(0, p47 - v84)))

    return v86.PendingIncome, v86.Stock
end

function t1.Rate(p48, p49, p50) -- line: 414
    local v87 = p49.LastTick or 0

    if v87 <= 0 then
        return p48:BaseRate(p49)
    end

    local v89 = p48:Simulate(p49, (math.max(0, p50 - v87)))

    return v89.BaseRate * (1 + v89.Boost) * (1 + v89.PetBonus)
end

function t1.FormatMoney(p51) -- line: 423
    -- upvalues: MoneyLib (copy)
    if p51 >= 10000 then
        return MoneyLib.DealWithPoints(p51)
    end

    return (tostring((math.floor(p51))))
end

function t1.FormatRate(p52) -- line: 432
    -- upvalues: t1 (copy)
    if p52 >= 10000 then
        return t1.FormatMoney(p52)
    end

    if p52 >= 100 then
        return (tostring((math.floor(p52))))
    end

    if p52 >= 10 then
        return string.format("%.1f", p52)
    end

    if p52 >= 1 then
        return string.format("%.2f", p52)
    end

    return string.format("%.3f", p52)
end

function t1.ReviveStack(_, p54) -- line: 449
    -- upvalues: PondConfig (copy)
    if type(p54) ~= "table" then
        return nil, nil
    end

    for v92, v93 in pairs(p54) do
        if type(v93) == "table" and v93.Type == "Scroll" and v93.Name == PondConfig.ReviveItem then
            return v92, v93
        end
    end

    return nil, nil
end

function t1.ReviveHearts(p55, p56) -- line: 461
    local _, v94 = p55:ReviveStack(p56)

    if not v94 then
        return 0
    end

    return (math.max(math.floor(tonumber(v94.Data and v94.Data.Amount) or 1), 0))
end

return t1
