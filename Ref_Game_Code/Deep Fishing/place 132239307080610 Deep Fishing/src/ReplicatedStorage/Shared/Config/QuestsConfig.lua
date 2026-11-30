-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    VERSION = 2,
    DAILY_QUESTS = 5,
    Line = {
        {
            Id = "Fish10",
            Type = "LegendaryPromise",
            Coins = 220,
            XP = 50,
            Goal = require(script.Parent.LuckFloorConfig).LEGENDARY_BY_CAST
        },
        {
            Id = "Uncommon5",
            Type = "CatchRarity",
            Rarity = "Uncommon",
            Goal = 5,
            Coins = 220,
            XP = 75
        },
        {
            Id = "Upgrades4",
            Type = "BuyUpgrades",
            Goal = 2,
            Coins = 1800,
            XP = 100
        },
        {
            Id = "Rare10",
            Type = "CatchRarity",
            Rarity = "Rare",
            Goal = 5,
            Coins = 260,
            XP = 150,
            Items = {
                {
                    Type = "Bait",
                    Name = "Classic Bait",
                    Amount = 5
                }
            }
        },
        {
            Id = "Baits5",
            Type = "UseBaits",
            Goal = 3,
            Coins = 140,
            XP = 200
        },
        {
            Id = "Epic20",
            Type = "CatchRarity",
            Rarity = "Epic",
            Goal = 8,
            Coins = 3500,
            XP = 300
        },
        {
            Id = "Heavy5",
            Type = "CatchWeight",
            MinKg = 5,
            Goal = 5,
            Coins = 1900,
            XP = 300
        },
        {
            Id = "Level10",
            Type = "ReachLevel",
            Goal = 8,
            Coins = 50000,
            XP = 500
        },
        {
            Id = "Legendary25",
            Type = "CatchRarity",
            Rarity = "Legendary",
            Goal = 10,
            Coins = 45000,
            XP = 750
        },
        {
            Id = "Gold3",
            Type = "CatchMutation",
            Mutation = "Gold",
            Goal = 3,
            Coins = 19000,
            XP = 800
        },
        {
            Id = "Baits20",
            Type = "UseBaits",
            Goal = 10,
            Coins = 10000,
            XP = 1000
        },
        {
            Id = "Heavy100",
            Type = "CatchWeight",
            MinKg = 100,
            Goal = 3,
            Coins = 11000,
            XP = 700
        },
        {
            Id = "Mythic5",
            Type = "CatchRarity",
            Rarity = "Mythic",
            Goal = 3,
            Coins = 1E+05,
            XP = 1500
        },
        {
            Id = "Diamond1",
            Type = "CatchMutation",
            Mutation = "Diamond",
            Goal = 1,
            Coins = 210000,
            XP = 2500
        },
        {
            Id = "Dunehaven",
            Type = "UnlockWorld",
            World = "World 2",
            Goal = 1,
            Coins = 1E+06,
            XP = 10000
        }
    },
    WINDOW_FROM = "Baits5",
    CalmSpine = { "Fish10", "Uncommon5", "Rare10", "Epic20", "Legendary25", "Level10", "Mythic5", "Dunehaven" },
    LESSON_SWAP = 300,
    Lessons = {
        {
            Id = "LearnUpgrades",
            Type = "BuyUpgrades",
            Goal = 3,
            Coins = 1800,
            XP = 100,
            Guide = "Upgrades",
            Requires = {}
        },
        {
            Id = "LearnOffline",
            Type = "UnlockOffline",
            Goal = 1,
            Coins = 1250,
            XP = 250,
            Guide = "Offline",
            Requires = {
                Level = 4
            }
        },
        {
            Id = "LearnPond",
            Type = "PondFish",
            Goal = 1,
            Coins = 1250,
            XP = 250,
            Route = "Teleport",
            Requires = {
                Level = 5,
                Cash = 25000
            }
        },
        {
            Id = "LearnBigMouth",
            Type = "FeedBigMouth",
            Goal = 1,
            Coins = 250,
            XP = 300,
            Guide = "BigMouth",
            Requires = {
                Level = 7
            },
            Items = {
                {
                    Type = "Scroll",
                    Name = "Mutation Scroll",
                    Amount = 1
                }
            }
        },
        {
            Id = "LearnMutation",
            Type = "RerollMutation",
            Goal = 1,
            Coins = 100,
            XP = 150,
            Guide = "MutationScroll",
            Requires = {
                Level = 7,
                Scroll = true
            }
        }
    },
    Conditional = {
        {
            Id = "Pond",
            Type = "UnlockWorld",
            World = "Pond",
            Goal = 1,
            Coins = 1250,
            XP = 250,
            Requires = {
                Level = 5,
                Cash = 25000
            }
        }
    },
    TierFor = function(p1) -- TierFor | line: 55
        local v1 = p1.UnlockedWorlds or {}
        local v2 = p1.Level or 1

        if v1["World 5"] then
            if v2 >= 160 then
                return 9
            end

            return 8
        end

        if v1["World 4"] then
            if v2 >= 100 then
                return 7
            end

            return 6
        end

        if v1["World 3"] then
            if v2 >= 70 then
                return 5
            end

            return 4
        end

        if not v1["World 2"] then
            return 1
        end

        if v2 >= 35 then
            return 3
        end

        return 2
    end,
    Pool = {
        P1_Fish150 = {
            Tier = 1,
            Pace = "Quick",
            Type = "CatchFish",
            Goal = 150,
            Coins = 3000,
            XP = 300
        },
        P1_Rare40 = {
            Tier = 1,
            Pace = "Long",
            Type = "CatchRarity",
            Rarity = "Rare",
            Goal = 40,
            Coins = 4000,
            XP = 400
        },
        P1_Sell75 = {
            Tier = 1,
            Pace = "Quick",
            Type = "SellFish",
            Goal = 75,
            Coins = 5000,
            XP = 400
        },
        P1_Perfect5 = {
            Tier = 1,
            Pace = "Quick",
            Type = "PerfectCasts",
            Goal = 5,
            Coins = 4000,
            XP = 350
        },
        P1_Golden3 = {
            Tier = 1,
            Pace = "Long",
            Type = "GoldenThrows",
            Goal = 3,
            Coins = 6000,
            XP = 500
        },
        P1_Heavy5x3 = {
            Tier = 1,
            Pace = "Quick",
            Type = "CatchWeight",
            MinKg = 5,
            Goal = 3,
            Coins = 2000,
            XP = 250
        },
        P2_Sell = {
            Tier = 2,
            Pace = "Quick",
            Type = "SellFish",
            Goal = 600,
            Coins = 1.5E+07,
            XP = 1500
        },
        P2_Earn = {
            Tier = 2,
            Pace = "Quick",
            Type = "EarnFromSelling",
            Goal = 1E+08,
            Coins = 1.5E+07,
            XP = 1500
        },
        P2_Legendary = {
            Tier = 2,
            Pace = "Long",
            Type = "CatchRarity",
            Rarity = "Legendary",
            Goal = 100,
            Coins = 3E+07,
            XP = 2000
        },
        P2_Mutated = {
            Tier = 2,
            Pace = "Quick",
            Type = "CatchMutated",
            Goal = 60,
            Coins = 1.5E+07,
            XP = 1500
        },
        P2_Diamond = {
            Tier = 2,
            Pace = "Long",
            Type = "CatchMutation",
            Mutation = "Diamond",
            Goal = 3,
            Coins = 3E+07,
            XP = 2000
        },
        P2_Golden = {
            Tier = 2,
            Pace = "Long",
            Type = "GoldenThrows",
            Goal = 5,
            Coins = 3E+07,
            XP = 2000
        },
        P2_Perfect = {
            Tier = 2,
            Pace = "Quick",
            Type = "PerfectCasts",
            Goal = 10,
            Coins = 1.5E+07,
            XP = 1500
        },
        P3_Sell = {
            Tier = 3,
            Pace = "Quick",
            Type = "SellFish",
            Goal = 1000,
            Coins = 7.5E+07,
            XP = 10000
        },
        P3_Earn = {
            Tier = 3,
            Pace = "Quick",
            Type = "EarnFromSelling",
            Goal = 5E+08,
            Coins = 7.5E+07,
            XP = 10000
        },
        P3_Mythic = {
            Tier = 3,
            Pace = "Quick",
            Type = "CatchRarity",
            Rarity = "Mythic",
            Goal = 50,
            Coins = 7.5E+07,
            XP = 10000
        },
        P3_Mutated = {
            Tier = 3,
            Pace = "Quick",
            Type = "CatchMutated",
            Goal = 75,
            Coins = 7.5E+07,
            XP = 10000
        },
        P3_Golden = {
            Tier = 3,
            Pace = "Long",
            Type = "GoldenThrows",
            Goal = 5,
            Coins = 1.5E+08,
            XP = 15000
        },
        P3_Heavy = {
            Tier = 3,
            Pace = "Quick",
            Type = "CatchWeight",
            MinKg = 500,
            Goal = 15,
            Coins = 7.5E+07,
            XP = 10000
        },
        P3_Secret = {
            Tier = 3,
            Pace = "Long",
            Type = "CatchRarity",
            Rarity = "Secret",
            Goal = 1,
            Coins = 4E+08,
            XP = 50000
        },
        P4_Sell = {
            Tier = 4,
            Pace = "Quick",
            Type = "SellFish",
            Goal = 1000,
            Coins = 5E+08,
            XP = 30000
        },
        P4_Earn = {
            Tier = 4,
            Pace = "Quick",
            Type = "EarnFromSelling",
            Goal = 3E+09,
            Coins = 5E+08,
            XP = 30000
        },
        P4_Legendary = {
            Tier = 4,
            Pace = "Quick",
            Type = "CatchRarity",
            Rarity = "Legendary",
            Goal = 400,
            Coins = 5E+08,
            XP = 30000
        },
        P4_Mythic = {
            Tier = 4,
            Pace = "Long",
            Type = "CatchRarity",
            Rarity = "Mythic",
            Goal = 15,
            Coins = 1E+09,
            XP = 40000
        },
        P4_Mutated = {
            Tier = 4,
            Pace = "Quick",
            Type = "CatchMutated",
            Goal = 75,
            Coins = 5E+08,
            XP = 30000
        },
        P4_Diamond = {
            Tier = 4,
            Pace = "Long",
            Type = "CatchMutation",
            Mutation = "Diamond",
            Goal = 4,
            Coins = 1E+09,
            XP = 40000
        },
        P4_Heavy = {
            Tier = 4,
            Pace = "Quick",
            Type = "CatchWeight",
            MinKg = 1000,
            Goal = 100,
            Coins = 5E+08,
            XP = 30000
        },
        P5_Sell = {
            Tier = 5,
            Pace = "Quick",
            Type = "SellFish",
            Goal = 1000,
            Coins = 2E+09,
            XP = 60000
        },
        P5_Earn = {
            Tier = 5,
            Pace = "Quick",
            Type = "EarnFromSelling",
            Goal = 1E+10,
            Coins = 2E+09,
            XP = 60000
        },
        P5_Mythic = {
            Tier = 5,
            Pace = "Quick",
            Type = "CatchRarity",
            Rarity = "Mythic",
            Goal = 60,
            Coins = 2E+09,
            XP = 60000
        },
        P5_Mutated = {
            Tier = 5,
            Pace = "Quick",
            Type = "CatchMutated",
            Goal = 75,
            Coins = 2E+09,
            XP = 60000
        },
        P5_Golden = {
            Tier = 5,
            Pace = "Long",
            Type = "GoldenThrows",
            Goal = 5,
            Coins = 4E+09,
            XP = 80000
        },
        P5_Heavy = {
            Tier = 5,
            Pace = "Quick",
            Type = "CatchWeight",
            MinKg = 2500,
            Goal = 200,
            Coins = 2E+09,
            XP = 60000
        },
        P5_Secret = {
            Tier = 5,
            Pace = "Long",
            Type = "CatchRarity",
            Rarity = "Secret",
            Goal = 1,
            Coins = 1E+10,
            XP = 4E+05
        },
        P6_Sell = {
            Tier = 6,
            Pace = "Quick",
            Type = "SellFish",
            Goal = 1000,
            Coins = 1.5E+10,
            XP = 1E+05
        },
        P6_Earn = {
            Tier = 6,
            Pace = "Quick",
            Type = "EarnFromSelling",
            Goal = 1E+11,
            Coins = 1.5E+10,
            XP = 1E+05
        },
        P6_Legendary = {
            Tier = 6,
            Pace = "Long",
            Type = "CatchRarity",
            Rarity = "Legendary",
            Goal = 300,
            Coins = 3E+10,
            XP = 150000
        },
        P6_Mutated = {
            Tier = 6,
            Pace = "Quick",
            Type = "CatchMutated",
            Goal = 75,
            Coins = 1.5E+10,
            XP = 1E+05
        },
        P6_Gold = {
            Tier = 6,
            Pace = "Quick",
            Type = "CatchMutation",
            Mutation = "Gold",
            Goal = 50,
            Coins = 1.5E+10,
            XP = 1E+05
        },
        P6_Diamond = {
            Tier = 6,
            Pace = "Long",
            Type = "CatchMutation",
            Mutation = "Diamond",
            Goal = 4,
            Coins = 3E+10,
            XP = 150000
        },
        P6_Golden = {
            Tier = 6,
            Pace = "Long",
            Type = "GoldenThrows",
            Goal = 5,
            Coins = 3E+10,
            XP = 150000
        },
        P7_Sell = {
            Tier = 7,
            Pace = "Quick",
            Type = "SellFish",
            Goal = 1000,
            Coins = 7.5E+10,
            XP = 150000
        },
        P7_Earn = {
            Tier = 7,
            Pace = "Quick",
            Type = "EarnFromSelling",
            Goal = 4E+11,
            Coins = 7.5E+10,
            XP = 150000
        },
        P7_Mythic = {
            Tier = 7,
            Pace = "Quick",
            Type = "CatchRarity",
            Rarity = "Mythic",
            Goal = 75,
            Coins = 7.5E+10,
            XP = 150000
        },
        P7_Mutated = {
            Tier = 7,
            Pace = "Quick",
            Type = "CatchMutated",
            Goal = 75,
            Coins = 7.5E+10,
            XP = 150000
        },
        P7_Diamond = {
            Tier = 7,
            Pace = "Long",
            Type = "CatchMutation",
            Mutation = "Diamond",
            Goal = 4,
            Coins = 1.5E+11,
            XP = 2E+05
        },
        P7_Golden = {
            Tier = 7,
            Pace = "Long",
            Type = "GoldenThrows",
            Goal = 5,
            Coins = 1.5E+11,
            XP = 2E+05
        },
        P7_Secret = {
            Tier = 7,
            Pace = "Long",
            Type = "CatchRarity",
            Rarity = "Secret",
            Goal = 2,
            Coins = 4E+11,
            XP = 7E+05
        },
        P8_Sell = {
            Tier = 8,
            Pace = "Quick",
            Type = "SellFish",
            Goal = 1000,
            Coins = 4E+11,
            XP = 3E+05
        },
        P8_Earn = {
            Tier = 8,
            Pace = "Quick",
            Type = "EarnFromSelling",
            Goal = 2E+12,
            Coins = 4E+11,
            XP = 3E+05
        },
        P8_Legendary = {
            Tier = 8,
            Pace = "Long",
            Type = "CatchRarity",
            Rarity = "Legendary",
            Goal = 300,
            Coins = 8E+11,
            XP = 4E+05
        },
        P8_Mutated = {
            Tier = 8,
            Pace = "Quick",
            Type = "CatchMutated",
            Goal = 75,
            Coins = 4E+11,
            XP = 3E+05
        },
        P8_Gold = {
            Tier = 8,
            Pace = "Quick",
            Type = "CatchMutation",
            Mutation = "Gold",
            Goal = 50,
            Coins = 4E+11,
            XP = 3E+05
        },
        P8_Diamond = {
            Tier = 8,
            Pace = "Long",
            Type = "CatchMutation",
            Mutation = "Diamond",
            Goal = 4,
            Coins = 8E+11,
            XP = 4E+05
        },
        P8_Golden = {
            Tier = 8,
            Pace = "Long",
            Type = "GoldenThrows",
            Goal = 5,
            Coins = 8E+11,
            XP = 4E+05
        },
        P9_Sell = {
            Tier = 9,
            Pace = "Quick",
            Type = "SellFish",
            Goal = 1000,
            Coins = 3.5E+12,
            XP = 5E+05
        },
        P9_Earn = {
            Tier = 9,
            Pace = "Quick",
            Type = "EarnFromSelling",
            Goal = 2E+13,
            Coins = 3.5E+12,
            XP = 5E+05
        },
        P9_Mythic = {
            Tier = 9,
            Pace = "Quick",
            Type = "CatchRarity",
            Rarity = "Mythic",
            Goal = 100,
            Coins = 3.5E+12,
            XP = 5E+05
        },
        P9_Mutated = {
            Tier = 9,
            Pace = "Quick",
            Type = "CatchMutated",
            Goal = 75,
            Coins = 3.5E+12,
            XP = 5E+05
        },
        P9_Diamond = {
            Tier = 9,
            Pace = "Long",
            Type = "CatchMutation",
            Mutation = "Diamond",
            Goal = 4,
            Coins = 7E+12,
            XP = 7E+05
        },
        P9_Golden = {
            Tier = 9,
            Pace = "Long",
            Type = "GoldenThrows",
            Goal = 5,
            Coins = 7E+12,
            XP = 7E+05
        },
        P9_Secret = {
            Tier = 9,
            Pace = "Long",
            Type = "CatchRarity",
            Rarity = "Secret",
            Goal = 2,
            Coins = 2E+13,
            XP = 1200000
        }
    },
    ItemRewards = {
        [3] = {
            Chance = 0.25,
            Items = {
                {
                    Type = "Potion",
                    Name = "Luck"
                },
                {
                    Type = "Bait",
                    Name = "Voltage Bait",
                    Amount = 5
                }
            }
        },
        [4] = {
            Chance = 0.35,
            Items = {
                {
                    Type = "Potion",
                    Name = "Luck",
                    Amount = 2
                },
                {
                    Type = "Bait",
                    Name = "Celestial Bait",
                    Amount = 5
                }
            }
        }
    },
    DayNumber = function(p2) -- DayNumber | line: 159
        return (math.floor(p2 / 86400))
    end,
    SecondsUntilNextDay = function(p3) -- SecondsUntilNextDay | line: 163
        return 86400 - p3 % 86400
    end
}

require(script.Parent.BalancePass).Apply("Quests", t1)

local t2 = {}

for v4, v5 in ipairs(t1.Line) do
    t2[v5.Id] = v4
end

local t3 = {}

for v6, v7 in ipairs(t1.Conditional) do
    t3[v7.Id] = v6
end

local t4 = {}

for v8, v9 in ipairs(t1.Lessons) do
    t4[v9.Id] = v8
end

function t1.IsLesson(p4) -- line: 184
    -- upvalues: t4 (copy)
    return t4[p4] ~= nil
end

function t1.PromiseOpen(p5) -- line: 188
    -- upvalues: t1 (copy)
    local v10 = t1.Line[1]

    if v10.Type ~= "LegendaryPromise" then
        return false
    end

    local v11 = p5 and p5.Quests
    local v12 = type(v11) == "table" and v11.Line
    local v13 = type(v12) == "table" and v12[v10.Id]

    return not (type(v13) == "table" and v13.Done == true)
end

function t1.LineQuest(p6) -- line: 199
    -- upvalues: t1 (copy), t2 (copy), t3 (copy), t4 (copy)
    local v14 = t2[p6]

    if v14 then
        return t1.Line[v14], v14
    end

    local v15 = t4[p6]

    if v15 then
        return t1.Lessons[v15], nil
    end

    local v16 = t3[p6]

    return v16 and t1.Conditional[v16], nil
end

function t1.ActiveLineIds(p7, p8) -- line: 212
    -- upvalues: t1 (copy), t2 (copy)
    if p8 then
        local t5 = {}

        for _, v17 in ipairs(t1.CalmSpine) do
            local v18 = p7 and p7[v17]

            if not v18 then
                table.insert(t5, v17)
                break
            end

            if not v18.Done then
                table.insert(t5, v17)
                break
            end
        end

        for _, v19 in ipairs(t1.Lessons) do
            local v20 = p7 and p7[v19.Id]

            if v20 and not v20.Done and not v20.Parked then
                table.insert(t5, v19.Id)
            end
        end

        return t5
    end

    local t6 = {}
    local Line = t1.Line
    local n1 = 0

    for _, v21 in ipairs(t1.Conditional) do
        local v22 = p7 and p7[v21.Id]

        if v22 and not v22.Done then
            n1 += 1
        end
    end

    local v23 = table.find(Line, t1.Line[t2[t1.WINDOW_FROM]]) or 1e999
    local n2 = 1
    local v24 = false

    for v25, v26 in ipairs(Line) do
        local v27 = p7 and p7[v26.Id]

        if not (v27 and v27.Done) then
            if #t6 == 0 and v23 <= v25 then
                n2 = math.max(1, 2 - n1)
            end

            if v24 then
                if v26.Type ~= "UseBaits" then
                    table.insert(t6, v26.Id)

                    if n2 <= #t6 then
                        break
                    end
                end
            else
                v24 = v26.Type == "UseBaits"
                table.insert(t6, v26.Id)

                if n2 <= #t6 then
                    break
                end
            end
        end
    end

    for _, v29 in ipairs(t1.Conditional) do
        local v30 = p7 and p7[v29.Id]

        if v30 and not v30.Done then
            table.insert(t6, v29.Id)
        end
    end

    return t6
end

return t1
