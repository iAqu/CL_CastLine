-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PetConfig = require(script.Parent.PetConfig)
local SkinBoostConfig = require(script.Parent.SkinBoostConfig)
local t1 = {
    ShinyBonus = 1.5,
    LevelBonus = 1,
    StarBonus = {
        [0] = 1,
        [1] = 1.5,
        [2] = 2,
        [3] = 3
    },
    Boosts = {
        Snail = {
            XP = 1.05
        },
        Bunny = {
            Luck = 1.08
        },
        Cat = {
            Coins = 1.03
        },
        Capybara = {
            Treasure = 1.15
        },
        ["Golden Retriever"] = {
            Golden = 2
        },
        Chicken = {
            Coins = 1.02
        },
        Goat = {
            XP = 1.1
        },
        Parrot = {
            Treasure = 1.15
        },
        Owl = {
            Luck = 1.2
        },
        Wolf = {
            Mutation = 1.4
        },
        Pony = {
            Luck = 1.1
        },
        Llama = {
            XP = 1.15
        },
        Zebra = {
            Mutation = 1.25
        },
        Kangaroo = {
            Treasure = 1.25
        },
        Lion = {
            Coins = 1.1
        },
        Bull = {
            Coins = 1.05
        },
        Horse = {
            XP = 1.2
        },
        Giraffe = {
            Golden = 2
        },
        ["Polar Bear"] = {
            Mutation = 1.45
        },
        Gorilla = {
            Luck = 1.4
        },
        Ostrich = {
            Treasure = 1.2
        },
        Cobra = {
            Mutation = 1.4
        },
        Bear = {
            Golden = 3
        },
        Elephant = {
            XP = 1.4
        },
        ["Saber-Toothed Tiger"] = {
            Luck = 1.5
        },
        Snake = {
            XP = 1.25
        },
        Tiger = {
            Mutation = 1.5
        },
        Dimetrodon = {
            Treasure = 1.3
        },
        Triceratops = {
            Coins = 1.12
        },
        ["Triple Cobra"] = {
            Luck = 1.6
        },
        Koala = {
            Coins = 1.08
        },
        ["Guinea Pig"] = {
            XP = 1.25
        },
        Lizard = {
            Mutation = 1.5
        },
        Kitsune = {
            Luck = 1.6
        },
        ["Inferno Dragon"] = {
            Luck = 2.2,
            DoubleCatch = 0.04
        },
        ["Golden Capybara"] = {
            Coins = 1.08
        },
        ["Magma Dimetrodon"] = {
            XP = 1.25
        },
        Ankylosaurus = {
            Mutation = 1.5
        },
        Brachiosaurus = {
            Luck = 1.6
        },
        ["T-Rex"] = {
            Luck = 2.2,
            DoubleCatch = 0.04
        },
        Bat = {
            Luck = 1.4
        },
        Cerberus = {
            Luck = 1.5,
            DoubleCatch = 0.02
        },
        Cow = {
            Luck = 1.35
        },
        Simurgh = {
            Luck = 1.45
        },
        Mammoth = {
            Luck = 1.8,
            DoubleCatch = 0.03
        },
        ["Skillet Crab"] = {
            Coins = 1.1
        },
        ["Gravy Toad"] = {
            XP = 1.3
        },
        ["Cranberry Jelly"] = {
            Mutation = 1.6
        },
        ["Lava Pie Tortoise"] = {
            Luck = 1.8
        },
        ["Drumstick Dragon"] = {
            Luck = 2.5,
            DoubleCatch = 0.05
        },
        ["Apple Pie Dino"] = {
            XP = 1.3
        },
        ["Autumn Rhino"] = {
            Mutation = 1.55
        },
        ["Feast Mimic"] = {
            Treasure = 1.35
        },
        ["Pilgrim Bear"] = {
            Coins = 1.12
        },
        ["Corn Scorpion"] = {
            Luck = 1.6
        }
    },
    Fishing = {
        ["Golden Retriever"] = {
            PerMinute = 5
        },
        Wolf = {
            PerMinute = 6
        },
        Lion = {
            PerMinute = 8
        },
        Gorilla = {
            PerMinute = 10
        },
        Elephant = {
            PerMinute = 12
        },
        ["Saber-Toothed Tiger"] = {
            PerMinute = 14
        },
        ["Triple Cobra"] = {
            PerMinute = 15
        },
        Kitsune = {
            PerMinute = 16
        },
        ["Inferno Dragon"] = {
            PerMinute = 20
        },
        Brachiosaurus = {
            PerMinute = 16
        },
        ["T-Rex"] = {
            PerMinute = 20
        },
        ["Lava Pie Tortoise"] = {
            PerMinute = 18
        },
        ["Drumstick Dragon"] = {
            PerMinute = 24
        },
        ["Corn Scorpion"] = {
            PerMinute = 16
        },
        Bat = {
            PerMinute = 16
        },
        Cerberus = {
            PerMinute = 16
        },
        Simurgh = {
            PerMinute = 12
        },
        Mammoth = {
            PerMinute = 16
        }
    }
}
local v1 = table.freeze({})
local t2 = {}
local v2, v3

local function rarityOf(p1) -- line: 143
    -- upvalues: ReplicatedStorage (copy), v2 (ref)
    v2 = v2 or require(ReplicatedStorage.Shared.Content.Item.Pet)

    local v4 = v2.Items[p1]

    return v4 and v4.Rarity
end

function t1.LevelFactor(p2, p3) -- line: 150
    -- upvalues: ReplicatedStorage (copy), PetConfig (copy), t1 (copy), v2 (ref)
    local MaxLevel = PetConfig.MaxLevel

    v2 = v2 or require(ReplicatedStorage.Shared.Content.Item.Pet)

    local v5 = v2.Items[p2]
    local v6 = MaxLevel({
        Rarity = v5 and v5.Rarity
    }, false)

    if v6 <= 1 then
        return 1
    end

    return 1 + t1.LevelBonus * (math.max(p3 or 1, 1) - 1) / (v6 - 1)
end

function t1.Get(p4, p5, p6, p7) -- line: 159
    -- upvalues: ReplicatedStorage (copy), t1 (copy), v1 (copy), t2 (copy), v3 (ref)
    local v8, v9, v10, v11

    if p4 then
        v10 = t1.Boosts[p4]

        if v10 then
            v8 = t1.LevelFactor(p4, p6)
            v9 = if p5 then t1.ShinyBonus else 1
            v11 = false
        else
            v11 = true
        end
    else
        v10 = p4
        v11 = true
    end

    if v11 then
        return v1
    end

    local v12 = v8 * v9 * (t1.StarBonus[p7 or 0] or 1)

    if v12 == 1 then
        return v10
    end

    local v14 = string.format("%s|%s|%d|%d", p4, tostring(p5 == true), p6 or 1, p7 or 0)
    local v15 = t2[v14]

    if v15 then
        return v15
    end

    local t4 = {}

    for v16, v17 in pairs(v10) do
        if v16 == "Golden" then
            v3 = v3 or require(ReplicatedStorage.Shared.Config.GoldenThrowConfig)
            t4[v16] = math.min(math.floor(v17 * v12), v3.Every - v3.MinEvery)
        elseif v16 == "DoubleCatch" then
            t4[v16] = v17 * v12
        else
            t4[v16] = 1 + (v17 - 1) * v12
        end
    end

    t2[v14] = table.freeze(t4)

    return t2[v14]
end

function t1.EquippedList(p8) -- line: 192
    -- upvalues: PetConfig (copy)
    local v21 = type(p8) == "table" and p8.EquippedPets
    local v22 = type(p8) == "table" and p8.Inventory

    if type(v21) ~= "table" or type(v22) ~= "table" then
        return {}
    end

    local t5 = {}

    for v23, v24 in pairs(v21) do
        local v25 = v22[v23]

        if type(v24) == "number" and type(v25) == "table" and v25.Type == "Pet" then
            table.insert(t5, {
                Order = v24,
                Item = v25
            })
        end
    end

    table.sort(t5, function(p9, p10) -- line: 205
        return p9.Order > p10.Order
    end)

    local t7 = {}

    for i = 1, math.min(#t5, PetConfig.MaxEquippedFor(p8)) do
        local Item = t5[i].Item

        t7[i] = {
            Name = Item.Name,
            Shiny = type(Item.Data) == "table" and Item.Data.Shiny == true,
            Level = PetConfig.LevelOf(Item),
            Stars = PetConfig.StarsOf(Item)
        }
    end

    return t7
end

function t1.Equipped(p11) -- line: 222
    -- upvalues: t1 (copy)
    local v27 = t1.EquippedList(p11)[1]

    if v27 then
        return v27.Name, v27.Shiny, v27.Level, v27.Stars
    end

    return nil, false, 1, 0
end

function t1.EquippedBoost(p12) -- line: 232
    -- upvalues: t1 (copy), v1 (copy)
    local v28 = t1.EquippedList(p12)

    if #v28 <= 1 then
        local v29 = v28[1]

        if v29 then
            return (t1.Get(v29.Name, v29.Shiny, v29.Level, v29.Stars))
        end

        return v1
    end

    local t9 = {}

    for _, v30 in ipairs(v28) do
        for v31, v32 in pairs((t1.Get(v30.Name, v30.Shiny, v30.Level, v30.Stars))) do
            if v31 == "Golden" or v31 == "DoubleCatch" then
                t9[v31] = (t9[v31] or 0) + v32
            else
                t9[v31] = (t9[v31] or 1) * v32
            end
        end
    end

    return t9
end

function t1.EquippedMultiplier(p13, p14) -- line: 253
    -- upvalues: t1 (copy)
    local v33 = t1.EquippedBoost(p13)[p14]

    if type(v33) == "number" then
        return v33
    end

    return 1
end

function t1.EquippedGolden(p15) -- line: 259
    -- upvalues: t1 (copy)
    return t1.EquippedBoost(p15).Golden or 0
end

function t1.EquippedDoubleCatch(p16) -- line: 264
    -- upvalues: t1 (copy)
    return t1.EquippedBoost(p16).DoubleCatch or 0
end

function t1.Lines(p17, p18, p19, p20) -- line: 269
    -- upvalues: SkinBoostConfig (copy), t1 (copy)
    return SkinBoostConfig.LinesOf(t1.Get(p17, p18, p19, p20))
end

function t1.PerkText(p21, p22, p23, p24, p25, p26) -- line: 275
    -- upvalues: t1 (copy)
    local t10 = {}

    for _, v34 in ipairs(t1.Lines(p21, p22, p23, p26)) do
        local v35 = if p24 then string.format("<font color=\"%s\">%s</font>", v34.Color, v34.Value) else v34.Value

        table.insert(t10, v34.Name .. ": " .. v35)
    end

    return table.concat(t10, p25 or "\n")
end

function t1.FishingText(p27) -- line: 285
    -- upvalues: t1 (copy)
    local v37 = p27 and t1.Fishing[p27]

    if v37 then
        return string.format("🐟 Catches %g fish/min", v37.PerMinute)
    end

    return nil
end

local _require = require
local Pet = ReplicatedStorage.Shared.Content.Item.Pet
local ok, result = pcall(_require, Pet)

if ok and type(result) == "table" and type(result.Items) == "table" then
    for v38 in pairs(result.Items) do
        if not t1.Boosts[v38] then
            warn("pet_boost_missing: " .. v38)
        end
    end

    for v39 in pairs(t1.Boosts) do
        if not result.Items[v39] then
            warn("pet_boost_unknown: " .. v39)
        end
    end

    for v40 in pairs(t1.Fishing) do
        if not result.Items[v40] then
            warn("pet_fishing_unknown: " .. v40)
        end
    end
end

return t1
