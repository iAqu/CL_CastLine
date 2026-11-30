-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local t1 = {
    CycleSeconds = 21600,
    StudioCycleSeconds = nil,
    StudioVoyageSeconds = 30,
    ActionCooldown = 0.25,
    SyncCooldown = 1,
    SlotWeights = {
        Fish = 6,
        Bait = 2,
        Food = 2
    },
    XPShare = 0.5,
    MinXP = 100,
    EggReward = {
        Amount = 1
    },
    Mutations = {
        Gold = {
            Weight = 10
        },
        Wet = {
            Weight = 8
        },
        Frozen = {
            Weight = 4
        },
        Toxic = {
            Weight = 3
        },
        Electro = {
            Weight = 3
        },
        Cursed = {
            Weight = 1,
            Rare = true
        },
        Roasted = {
            Weight = 1,
            Rare = true
        },
        Yang = {
            Weight = 0.8,
            Rare = true
        },
        Diamond = {
            Weight = 0.6,
            Rare = true
        },
        Lava = {
            Weight = 0.3,
            Rare = true
        },
        Yin = {
            Weight = 0.15,
            Rare = true
        },
        Cosmic = {
            Weight = 0.1,
            Rare = true
        }
    },
    MaxRareMutations = 1
}
local t2 = {
    "Gold"
}
local t3 = {
    "Gold",
    "Wet"
}
local t4 = {
    "Gold",
    "Wet",
    "Frozen"
}
local t5 = {
    "Gold",
    "Wet",
    "Frozen",
    "Toxic",
    "Electro"
}
local t6 = {
    "Gold",
    "Wet",
    "Frozen",
    "Toxic",
    "Electro",
    "Diamond"
}
local t7 = {
    "Gold",
    "Wet",
    "Frozen",
    "Toxic",
    "Electro",
    "Diamond",
    "Lava"
}
local t8 = {
    "Gold",
    "Wet",
    "Frozen",
    "Toxic",
    "Electro",
    "Cursed",
    "Roasted",
    "Yang",
    "Diamond",
    "Lava",
    "Yin",
    "Cosmic"
}

t1.Tiers = {
    {
        MinLevel = 1,
        Slots = 4,
        Voyage = 600,
        Fish = {
            Common = { 3, 2, 4 },
            Uncommon = { 1, 1, 2 }
        },
        Bait = { 1, 2 },
        Food = { 1, 2 },
        BaitNeed = { 2, 3 },
        FoodNeed = { 2, 3 },
        Mutated = { 0, 0 },
        Extras = {
            {
                Chance = 1,
                Type = "Potion",
                Name = "Luck Potion",
                Amount = 1
            },
            {
                Chance = 1,
                Type = "Potion",
                Name = "XP Potion",
                Amount = 1
            },
            {
                Chance = 1,
                Type = "Bait",
                Name = "Meadow Bait",
                Amount = 5,
                Swap = {
                    Chance = 0.1,
                    Type = "Chest",
                    Name = "Mythical Lucky Chest",
                    Amount = 1
                }
            },
            {
                Chance = 1,
                Type = "Food",
                Name = "Shrimp Cluster",
                Amount = 3
            }
        }
    },
    {
        MinLevel = 10,
        Slots = 6,
        Voyage = 900,
        Fish = {
            Common = { 2, 3, 5 },
            Uncommon = { 2, 2, 4 },
            Rare = { 1, 1, 2 }
        },
        Bait = { 1, 4 },
        Food = { 1, 4 },
        BaitNeed = { 2, 5 },
        FoodNeed = { 2, 5 },
        Mutated = { 0, 0 },
        Extras = {
            {
                Chance = 1,
                Type = "Potion",
                Name = "Luck Potion",
                Amount = 2
            },
            {
                Chance = 1,
                Type = "Potion",
                Name = "XP Potion",
                Amount = 1
            },
            {
                Chance = 1,
                Type = "Bait",
                Name = "Frost Bait",
                Amount = 5,
                Swap = {
                    Chance = 0.2,
                    Type = "Chest",
                    Name = "Mythical Lucky Chest",
                    Amount = 1
                }
            },
            {
                Chance = 1,
                Type = "Food",
                Name = "River Worm",
                Amount = 3
            }
        }
    },
    {
        MinLevel = 25,
        Slots = 8,
        Voyage = 1200,
        Fish = {
            Common = { 1, 3, 6 },
            Uncommon = { 2, 3, 5 },
            Rare = { 2, 2, 3 },
            Epic = { 1, 1, 2 }
        },
        Bait = { 1, 7 },
        Food = { 1, 6 },
        BaitNeed = { 3, 6 },
        FoodNeed = { 3, 6 },
        Mutated = { 1, 1 },
        MutatedFish = {
            Common = 3,
            Uncommon = 1
        },
        MutatedNeed = { 1, 1 },
        Mutations = t2,
        Extras = {
            {
                Chance = 1,
                Type = "Potion",
                Name = "Luck Potion",
                Amount = 3
            },
            {
                Chance = 1,
                Type = "Potion",
                Name = "Mutation Potion",
                Amount = 1
            },
            {
                Chance = 1,
                Type = "Bait",
                Name = "Bumble Bait",
                Amount = 5
            },
            {
                Chance = 1,
                Type = "Chest",
                Name = "Mythical Lucky Chest",
                Amount = 1
            }
        }
    },
    {
        MinLevel = 50,
        Slots = 9,
        Voyage = 1500,
        Fish = {
            Uncommon = { 1, 3, 6 },
            Rare = { 2, 3, 5 },
            Epic = { 2, 2, 3 },
            Legendary = { 1, 1, 2 }
        },
        Bait = { 1, 10 },
        Food = { 1, 9 },
        BaitNeed = { 4, 8 },
        FoodNeed = { 4, 8 },
        Mutated = { 2, 2 },
        MutatedFish = {
            Common = 2,
            Uncommon = 2,
            Rare = 1
        },
        MutatedNeed = { 1, 1 },
        Mutations = t3,
        Extras = {
            {
                Chance = 1,
                Type = "Potion",
                Name = "Luck Potion",
                Amount = 3
            },
            {
                Chance = 1,
                Type = "Scroll",
                Amount = 1,
                Options = {
                    ["Mutation Scroll"] = 1
                }
            },
            {
                Chance = 1,
                Type = "Food",
                Name = "Sunfin Minnow",
                Amount = 3
            },
            {
                Chance = 1,
                Type = "Chest",
                Name = "Mythical Lucky Chest",
                Amount = 2
            }
        }
    },
    {
        MinLevel = 100,
        Slots = 9,
        Voyage = 1800,
        Fish = {
            Rare = { 2, 4, 6 },
            Epic = { 2, 3, 5 },
            Legendary = { 2, 2, 3 }
        },
        Bait = { 6, 11 },
        Food = { 5, 10 },
        BaitNeed = { 5, 9 },
        FoodNeed = { 5, 9 },
        Mutated = { 2, 2 },
        MutatedFish = {
            Uncommon = 1,
            Rare = 2,
            Epic = 1
        },
        MutatedNeed = { 1, 1 },
        Mutations = t4,
        Extras = {
            {
                Chance = 1,
                Type = "Potion",
                Name = "Ultra Luck Potion",
                Amount = 1
            },
            {
                Chance = 1,
                Type = "Scroll",
                Amount = 1,
                Options = {
                    ["Enchant Stone"] = 1,
                    ["Mutation Scroll"] = 1
                }
            },
            {
                Chance = 1,
                Type = "Bait",
                Name = "Voltage Bait",
                Amount = 3
            },
            {
                Chance = 1,
                Type = "Chest",
                Name = "Mythical Lucky Chest",
                Amount = 2
            }
        }
    },
    {
        MinLevel = 150,
        Slots = 9,
        Voyage = 2100,
        Fish = {
            Rare = { 1, 4, 7 },
            Epic = { 2, 3, 6 },
            Legendary = { 3, 2, 4 },
            Mythic = { 0.5, 1, 1 }
        },
        Bait = { 7, 12 },
        Food = { 6, 11 },
        BaitNeed = { 6, 10 },
        FoodNeed = { 6, 10 },
        Mutated = { 2, 3 },
        MutatedFish = {
            Rare = 2,
            Epic = 2,
            Legendary = 1
        },
        MutatedNeed = { 1, 1 },
        Mutations = t5,
        Extras = {
            {
                Chance = 1,
                Type = "Potion",
                Name = "Ultra Luck Potion",
                Amount = 1
            },
            {
                Chance = 1,
                Type = "Scroll",
                Amount = 2,
                Options = {
                    ["Enchant Stone"] = 1,
                    ["Mutation Scroll"] = 1,
                    ["Revive Heart"] = 1
                }
            },
            {
                Chance = 1,
                Type = "Food",
                Name = "Starfish",
                Amount = 3
            },
            {
                Chance = 1,
                Type = "Chest",
                Amount = 2,
                Options = {
                    ["Godly Lucky Chest"] = 1,
                    ["Mythical Lucky Chest"] = 3
                }
            }
        }
    },
    {
        MinLevel = 200,
        Slots = 9,
        Voyage = 2400,
        Fish = {
            Epic = { 2, 4, 7 },
            Legendary = { 3, 3, 5 },
            Mythic = { 1, 1, 2 }
        },
        Bait = { 8, 13 },
        Food = { 7, 12 },
        BaitNeed = { 6, 12 },
        FoodNeed = { 6, 12 },
        Mutated = { 3, 3 },
        MutatedFish = {
            Rare = 1,
            Epic = 2,
            Legendary = 2
        },
        MutatedNeed = { 1, 1 },
        Mutations = t6,
        Extras = {
            {
                Chance = 1,
                Type = "Potion",
                Name = "Ultra Luck Potion",
                Amount = 2
            },
            {
                Chance = 1,
                Type = "Scroll",
                Amount = 2,
                Options = {
                    ["Enchant Stone"] = 1,
                    ["Mutation Scroll"] = 1,
                    ["Revive Heart"] = 1
                }
            },
            {
                Chance = 1,
                Type = "Bait",
                Name = "Bloodmoon Bait",
                Amount = 3
            },
            {
                Chance = 1,
                Type = "Chest",
                Amount = 2,
                Options = {
                    ["Godly Lucky Chest"] = 2,
                    ["Mythical Lucky Chest"] = 3
                }
            }
        }
    },
    {
        MinLevel = 300,
        Slots = 9,
        Voyage = 2700,
        Fish = {
            Epic = { 1, 5, 8 },
            Legendary = { 3, 3, 6 },
            Mythic = { 1, 2, 3 }
        },
        Bait = { 9, 14 },
        Food = { 8, 13 },
        BaitNeed = { 8, 14 },
        FoodNeed = { 8, 14 },
        Mutated = { 3, 3 },
        MutatedFish = {
            Epic = 2,
            Legendary = 2,
            Mythic = 0.5
        },
        MutatedNeed = { 1, 2 },
        Mutations = t7,
        Extras = {
            {
                Chance = 1,
                Type = "Potion",
                Name = "Ultra Luck Potion",
                Amount = 2
            },
            {
                Chance = 1,
                Type = "Scroll",
                Amount = 3,
                Options = {
                    ["Enchant Stone"] = 1,
                    ["Mutation Scroll"] = 1,
                    ["Revive Heart"] = 1
                }
            },
            {
                Chance = 1,
                Type = "Food",
                Name = "Sea Urchin",
                Amount = 3
            },
            {
                Chance = 1,
                Type = "Chest",
                Amount = 3,
                Options = {
                    ["Godly Lucky Chest"] = 1,
                    ["Mythical Lucky Chest"] = 1
                }
            }
        }
    },
    {
        MinLevel = 350,
        Slots = 9,
        Voyage = 3000,
        Fish = {
            Epic = { 1, 6, 10 },
            Legendary = { 2, 4, 7 },
            Mythic = { 2, 2, 3 }
        },
        Bait = { 10, 15 },
        Food = { 9, 13 },
        BaitNeed = { 10, 16 },
        FoodNeed = { 10, 16 },
        Mutated = { 3, 4 },
        MutatedFish = {
            Epic = 1,
            Legendary = 2,
            Mythic = 1
        },
        MutatedNeed = { 1, 2 },
        Mutations = t8,
        Extras = {
            {
                Chance = 1,
                Type = "Potion",
                Name = "Ultra Luck Potion",
                Amount = 3
            },
            {
                Chance = 1,
                Type = "Scroll",
                Amount = 3,
                Options = {
                    ["Enchant Stone"] = 1,
                    ["Mutation Scroll"] = 1,
                    ["Revive Heart"] = 1,
                    ["Ultra Enchant Stone"] = 0.5,
                    ["Ultra Mutation Scroll"] = 0.5
                },
                Amounts = {
                    ["Ultra Enchant Stone"] = 1,
                    ["Ultra Mutation Scroll"] = 1
                }
            },
            {
                Chance = 1,
                Type = "Chest",
                Amount = 3,
                Options = {
                    ["Godly Lucky Chest"] = 0.54,
                    ["Mythical Lucky Chest"] = 0.36,
                    ["Secret Lucky Chest"] = 0.1
                },
                Amounts = {
                    ["Secret Lucky Chest"] = 1
                }
            }
        }
    },
    {
        MinLevel = 400,
        Slots = 9,
        Voyage = 3600,
        Fish = {
            Epic = { 1, 8, 12 },
            Legendary = { 2, 5, 8 },
            Mythic = { 2, 2, 4 }
        },
        Bait = { 11, 16 },
        Food = { 10, 13 },
        BaitNeed = { 12, 20 },
        FoodNeed = { 12, 20 },
        Mutated = { 4, 4 },
        MutatedFish = {
            Epic = 1,
            Legendary = 2,
            Mythic = 1
        },
        MutatedNeed = { 1, 2 },
        Mutations = t8,
        Extras = {
            {
                Chance = 1,
                Type = "Potion",
                Name = "Ultra Luck Potion",
                Amount = 3
            },
            {
                Chance = 1,
                Type = "Scroll",
                Amount = 3,
                Options = {
                    ["Enchant Stone"] = 1,
                    ["Mutation Scroll"] = 1,
                    ["Revive Heart"] = 1,
                    ["Ultra Enchant Stone"] = 0.5,
                    ["Ultra Mutation Scroll"] = 0.5
                },
                Amounts = {
                    ["Ultra Enchant Stone"] = 1,
                    ["Ultra Mutation Scroll"] = 1
                }
            },
            {
                Chance = 1,
                Type = "Chest",
                Amount = 3,
                Options = {
                    ["Godly Lucky Chest"] = 3,
                    ["Secret Lucky Chest"] = 1
                },
                Amounts = {
                    ["Secret Lucky Chest"] = 1
                }
            }
        }
    }
}

local function cycleLength() -- line: 234
    -- upvalues: RunService (copy), t1 (copy)
    if RunService:IsStudio() and t1.StudioCycleSeconds then
        return t1.StudioCycleSeconds
    end

    return t1.CycleSeconds
end

local function worldOf(p1) -- line: 241
    local v1 = p1.LayoutOrder or 0

    if v1 <= 359 then
        return 1
    end

    if v1 <= 699 then
        return 2
    end

    if v1 <= 1000 then
        return 3
    end

    if v1 <= 1490 then
        return 4
    end

    if v1 <= 1990 then
        return 6
    end

    if v1 >= 2200 and v1 <= 2599 then
        return 7
    end

    if not (v1 >= 3000 and v1 <= 4999) then
        return 5
    end

    return 8
end

local function weighted(p2, p3) -- line: 253
    local t9 = {}
    local n1 = 0

    for v2, v3 in pairs(p3) do
        table.insert(t9, v2)
        n1 += v3
    end

    table.sort(t9)

    local v4 = p2:NextNumber() * n1

    for _, v5 in ipairs(t9) do
        v4 -= p3[v5]

        if v4 <= 0 then
            return v5
        end
    end

    return t9[#t9]
end

local function stackAmount(p4) -- line: 271
    if type(p4.Data) ~= "table" then
        return 1
    end

    return tonumber(p4.Data.Amount) or 1
end

function t1.Cycle(p5) -- line: 275
    -- upvalues: RunService (copy), t1 (copy)
    return (math.floor(p5 / (if not (RunService:IsStudio() and t1.StudioCycleSeconds) then t1.CycleSeconds else t1.StudioCycleSeconds)))
end

function t1.CycleEndsAt(p6) -- line: 279
    -- upvalues: RunService (copy), t1 (copy)
    return (t1.Cycle(p6) + 1) * (if not (RunService:IsStudio() and t1.StudioCycleSeconds) then t1.CycleSeconds else t1.StudioCycleSeconds)
end

function t1.TierFor(p7) -- line: 283
    -- upvalues: t1 (copy)
    local n2 = 1

    for v7, v8 in ipairs(t1.Tiers) do
        if (p7 or 1) >= v8.MinLevel then
            n2 = v7
        end
    end

    return n2
end

function t1.VoyageSeconds(p8) -- line: 293
    -- upvalues: RunService (copy), t1 (copy)
    if RunService:IsStudio() then
        return t1.StudioVoyageSeconds
    end

    return t1.Tiers[p8].Voyage
end

function t1.XPReward(p9, p10) -- line: 300
    -- upvalues: t1 (copy)
    local v11 = math.max(1, (math.floor(p10 or 1)))
    local LevelConfig = p9.Config.LevelConfig
    local v12 = LevelConfig.TotalXPForLevel(v11 + 1) - LevelConfig.TotalXPForLevel(v11)

    return (math.max(t1.MinXP, (math.floor(v12 * t1.XPShare))))
end

function t1.PickEgg(p11, p12, p13) -- line: 307
    -- upvalues: t1 (copy), weighted (copy)
    if (t1.EggReward.Amount or 0) <= 0 then
        return nil
    end

    local RarityWeights = p11.Config.MerchantConfig.RarityWeights
    local t10 = {}

    for v15, v16 in pairs(p11.Content.Item.Egg.Items) do
        local v17 = RarityWeights[v16.Rarity] or 0

        if type(v16.World) == "number" and v16.World <= p12 and v16.World >= p12 - 1 and v17 > 0 then
            t10[v15] = v17
        end
    end

    return if next(t10) then weighted(p13, t10) else nil
end

function t1.Roll(p14, p15, p16, p17) -- line: 322
    -- upvalues: t1 (copy), weighted (copy)
    p17 = p17 or Random.new()

    local v19 = t1.TierFor(p15.Level)
    local v20 = t1.Tiers[v19]
    local v21 = if type(p15.UnlockedWorlds) == "table" then p15.UnlockedWorlds else {}
    local v22 = v20.MutatedFish or {}
    local v23 = if v21["World " .. 2] then 2 else 1

    if v21["World " .. 3] then
        v23 = 3
    end

    if v21["World " .. 4] then
        v23 = 4
    end

    if v21["World 5"] then
        v23 = 7
    end

    local t11 = {}

    for v24, v25 in pairs(p14.Content.Item.Fish.Items) do
        local v26 = v25.LayoutOrder or 0
        local v27 = if v26 <= 359 then 1
            elseif v26 <= 699 then 2
            elseif v26 <= 1000 then 3
            elseif v26 <= 1490 then 4
            elseif v26 <= 1990 then 6
            elseif v26 >= 2200 and v26 <= 2599 then 7
            elseif v26 >= 3000 and v26 <= 4999 then 8
            else 5

        if not v25.NoRoll and not v25.Night and not (v23 < v27) and v27 ~= 5 and v27 ~= 6 and (v20.Fish[v25.Rarity] or v22[v25.Rarity]) then
            t11[v27] = t11[v27] or {}
            t11[v27][v25.Rarity] = t11[v27][v25.Rarity] or {}
            table.insert(t11[v27][v25.Rarity], v24)
        end
    end

    local t12 = {}

    for i = v23, 1, -1 do
        for v29, v30 in pairs(t11[i] or {}) do
            t12[v29] = t12[v29] or v30
        end
    end

    local function weightsFor(p18, p19) -- line: 354
        -- upvalues: t12 (copy)
        local t13 = {}

        for v31, v32 in pairs(p18) do
            if t12[v31] then
                t13[v31] = p19(v32)
            end
        end

        return t13
    end

    for _, v33 in pairs(t12) do
        table.sort(v33)
    end

    local v34 = weightsFor(v20.Fish, function(p20) -- line: 366
        return p20[1]
    end)

    local function stackPool(p21, p22) -- line: 370
        local t14 = {}

        for v35, v36 in pairs(p21) do
            local v37 = v36.LayoutOrder or 1e999

            if p22[1] <= v37 and v37 <= p22[2] then
                table.insert(t14, v35)
            end
        end

        table.sort(t14)

        return t14
    end

    local t15 = {
        Bait = stackPool(p14.Content.Item.Bait.Items, v20.Bait),
        Food = stackPool(p14.Content.Item.Food.Items, v20.Food)
    }
    local t16 = {
        Bait = v20.BaitNeed,
        Food = v20.FoodNeed
    }
    local t17 = {}
    local t18 = {}
    local v38 = p17:NextInteger(v20.Mutated[1], v20.Mutated[2])
    local v39 = v20.Slots - v38
    local n3 = 0

    while #t17 < v39 and n3 < 200 do
        n3 += 1

        local v40 = weighted(p17, t1.SlotWeights)

        if v40 == "Fish" then
            if next(v34) then
                local v41 = weighted(p17, v34)
                local v42 = t12[v41]
                local v43 = v20.Fish[v41]
                local t19 = {
                    Type = "Fish",
                    Given = 0,
                    Name = v42[p17:NextInteger(1, #v42)],
                    Rarity = v41,
                    Need = p17:NextInteger(v43[2], v43[3])
                }
                local v44 = t19.Type .. "/" .. t19.Name

                if not t18[v44] then
                    t18[v44] = true
                    table.insert(t17, t19)
                end
            end
        else
            local v45 = t15[v40]

            if #v45 ~= 0 then
                local v46 = t16[v40]
                local t20 = {
                    Given = 0,
                    Type = v40,
                    Name = v45[p17:NextInteger(1, #v45)],
                    Need = p17:NextInteger(v46[1], v46[2])
                }
                local v47 = t20.Type .. "/" .. t20.Name

                if not t18[v47] then
                    t18[v47] = true
                    table.insert(t17, t20)
                end
            end
        end
    end

    local t21 = {}

    for _, v48 in ipairs(v20.Mutations or {}) do
        local v49 = t1.Mutations[v48]

        if v49 and p14.Config.MutationConfig.SeenRate(v48) > 0 then
            t21[v48] = v49.Weight
        end
    end

    local v50 = weightsFor(v22, function(p23) -- line: 426
        return p23
    end)
    local n4 = 0
    local n5 = 0

    while #t17 < v20.Slots and next(t21) and next(v50) and n5 < 200 do
        n5 += 1

        local v51 = weighted(p17, t21)
        local v52 = n4

        if t1.Mutations[v51].Rare then
            if not (t1.MaxRareMutations <= n4) then
                local v53 = weighted(p17, v50)
                local v54 = t12[v53]
                local v55 = v54[p17:NextInteger(1, #v54)]
                local v56 = "Fish/" .. v51 .. "/" .. v55

                if not t18[v56] and not p14.Content.Item.Fish.Items[v55].Unmutatable then
                    t18[v56] = true
                    v52 = n4 + 1
                    table.insert(t17, {
                        Type = "Fish",
                        Given = 0,
                        Name = v55,
                        Rarity = v53,
                        Mutation = v51,
                        Need = 1
                    })
                end
            end
        else
            local v57 = weighted(p17, v50)
            local v58 = t12[v57]
            local v59 = v58[p17:NextInteger(1, #v58)]
            local v60 = "Fish/" .. v51 .. "/" .. v59

            if not t18[v60] and not p14.Content.Item.Fish.Items[v59].Unmutatable then
                t18[v60] = true
                table.insert(t17, {
                    Type = "Fish",
                    Given = 0,
                    Name = v59,
                    Rarity = v57,
                    Mutation = v51,
                    Need = p17:NextInteger(v20.MutatedNeed[1], v20.MutatedNeed[2])
                })
            end
        end

        n4 = v52
    end

    local t24 = {
        {
            Type = "XP",
            Name = "XP",
            Amount = t1.XPReward(p14, p15.Level)
        }
    }

    for _, v61 in ipairs(v20.Extras) do
        if p17:NextNumber() < v61.Chance then
            local v62 = if v61.Swap and p17:NextNumber() < v61.Swap.Chance then v61.Swap else v61
            local v63 = if v62.Options then weighted(p17, v62.Options) else v62.Name

            table.insert(t24, {
                Type = v62.Type,
                Name = v63,
                Amount = if v62.Amounts and v62.Amounts[v63] then v62.Amounts[v63] else v62.Amount
            })
        end
    end

    local v64 = t1.PickEgg(p14, v23, p17)

    if v64 then
        table.insert(t24, {
            Type = "Egg",
            Name = v64,
            Amount = t1.EggReward.Amount
        })
    end

    return {
        Sent = false,
        Cycle = p16,
        Tier = v19,
        Slots = t17,
        Rewards = t24
    }
end

function t1.Ensure(p24, p25, p26) -- line: 471
    -- upvalues: t1 (copy)
    local Cargo = p25.Cargo
    local v65

    if type(Cargo) == "table" then
        v65 = false
    else
        Cargo = {}
        v65 = true
        p25.Cargo = Cargo
    end

    local v66 = t1.Cycle(p26)

    if type(Cargo.Order) == "table" and Cargo.Order.Cycle == v66 then
        return Cargo, false, v65
    end

    Cargo.Order = t1.Roll(p24, p25, v66)

    return Cargo, true, v65
end

function t1.Full(p27) -- line: 487
    for _, v67 in ipairs(p27.Slots) do
        if v67.Given < v67.Need then
            return false
        end
    end

    return true
end

function t1.Loaded(p28) -- line: 496
    local n6 = 0

    for _, v68 in ipairs(p28.Slots) do
        if v68.Given >= v68.Need then
            n6 += 1
        end
    end

    return n6, #p28.Slots
end

function t1.OrderState(p29, p30) -- line: 506
    -- upvalues: t1 (copy)
    local v69 = type(p29) == "table" and p29.Order

    if type(v69) ~= "table" or v69.Cycle ~= t1.Cycle(p30) then
        return "Stale"
    end

    if v69.Sent then
        return "Sent"
    end

    return "Open"
end

function t1.ShipState(p31, p32) -- line: 514
    -- upvalues: t1 (copy)
    local v70 = type(p31) == "table" and p31.Voyage

    if type(v70) == "table" then
        if v70.ReturnAt <= p32 then
            return "Returned"
        end

        return "Sailing"
    end

    if t1.OrderState(p31, p32) == "Sent" then
        return "Done"
    end

    return "Loading"
end

function t1.Matches(p33, p34, p35) -- line: 522
    if type(p35) ~= "table" or p35.Type ~= p34.Type or p35.Name ~= p34.Name then
        return false
    end

    if p34.Type ~= "Fish" then
        return true
    end

    return p33.Modules.Items.ItemDataToText.GetMutation(p35) == p34.Mutation
end

local function usableFish(p36, p37, p38, p39) -- line: 532
    if type(p39) ~= "table" or p39.Type ~= "Fish" then
        return false
    end

    if type(p39.Name) == "string" then
        if p36.Modules.Items.Lock.IsLocked(p39) or p36.Services.Backpack:RelicKey(p39) then
            return false
        end

        return not p36.Services.Backpack:HasHideTag(p37, p39, p38.Inventory)
    end

    return false
end

t1.UsableFish = usableFish

function t1.Usable(p40, p41, p42, p43, _, p45) -- line: 547
    -- upvalues: t1 (copy), usableFish (copy)
    if not t1.Matches(p40, p43, p45) then
        return false
    end

    if p43.Type == "Fish" then
        return (usableFish(p40, p41, p42, p45))
    end

    return not p40.Modules.Items.Lock.IsLocked(p45)
end

function t1.Have(p46, p47, p48, p49) -- line: 557
    -- upvalues: t1 (copy)
    local n7 = 0

    for v71, v72 in pairs(p48.Inventory or {}) do
        if t1.Usable(p46, p47, p48, p49, v71, v72) then
            local v73 = p49.Type ~= "Fish" and type(v72.Data) == "table" and tonumber(v72.Data.Amount) or 1

            n7 += v73
        end
    end

    return n7
end

function t1.Locked(p50, p51, p52, p53) -- line: 567
    -- upvalues: t1 (copy)
    local n8 = 0

    for _, v74 in pairs(p52.Inventory or {}) do
        if p50.Modules.Items.Lock.IsLocked(v74) and t1.Matches(p50, p53, v74) then
            if p53.Type == "Fish" then
                if not (p50.Services.Backpack:RelicKey(v74) or p50.Services.Backpack:HasHideTag(p51, v74, p52.Inventory)) then
                    n8 += 1
                end
            else
                n8 += type(v74.Data) == "table" and tonumber(v74.Data.Amount) or 1
            end
        end
    end

    return n8
end

function t1.PickOne(p54, p55, p56, p57) -- line: 585
    -- upvalues: t1 (copy)
    local v76 = if type(p56.EquippedFish) == "table" then p56.EquippedFish else {}
    local n9 = 1e999
    local n10 = 1e999
    local v77

    for v78, v79 in pairs(p56.Inventory or {}) do
        if t1.Usable(p54, p55, p56, p57, v78, v79) then
            local v80 = if v76[v78] == nil then 0 else 1
            local v81 = p57.Type == "Fish" and p54.Services.Item:GetSellValue(p55, v79) or 0

            if v80 < n9 or v80 == n9 and (v81 < n10 or v81 == n10 and v78 < v77) then
                n10 = v81
                v77 = v78
                n9 = v80
            end
        end
    end

    return v77
end

function t1.StackAmount(p58) -- line: 601
    if type(p58.Data) ~= "table" then
        return 1
    end

    return tonumber(p58.Data.Amount) or 1
end

return t1
