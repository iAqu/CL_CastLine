-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local WorldsConfig = require(script.Parent.WorldsConfig)
local t1 = {
    Order = { "Capacity", "Strength", "Weight", "Bounce" },
    Worlds = {
        ["World 1"] = {
            Capacity = {
                Base = 3,
                Step = 1,
                Core = 14,
                TierLevels = 2,
                Prices = {
                    2900, 4000, 11000, 30000, 35000, 45000, 75000, 1E+05,
                    120000, 270000, 280000, 4E+05, 8E+05, 9E+05, 1E+06, 1200000,
                    1400000, 2500000, 7500000, 1.9E+07, 5E+07, 1.2E+08
                }
            },
            Strength = {
                Step = 1,
                Core = 26,
                TierLevels = 2,
                Prices = {
                    100, 500, 3000, 5000, 17000, 22000, 35000, 50000,
                    60000, 120000, 130000, 140000, 220000, 230000, 240000, 250000,
                    260000, 270000, 280000, 290000, 3E+05, 350000, 4E+05, 450000,
                    5E+05, 1500000, 1600000, 1800000, 1900000, 2E+06, 2100000, 2300000,
                    2400000, 3500000, 7E+06, 1.2E+07, 2.2E+07, 3.5E+07, 5E+07, 7.5E+07,
                    8E+07, 9E+07
                }
            },
            Weight = {
                Step = 3,
                Core = 6,
                Prices = {
                    17000, 150000, 450000, 5E+05, 8E+05, 9E+05, 2900000, 3500000,
                    1.4E+07, 8E+07, 1.9E+08
                }
            },
            Bounce = {
                Step = 5,
                Core = 4,
                Prices = { 29000, 240000, 6E+05, 1200000, 2900000, 5E+06, 8E+06 }
            }
        },
        ["World 2"] = {
            Capacity = {
                Base = 10,
                Step = 4,
                Core = 4,
                Prices = { 1.1E+07, 1.5E+07, 6E+07, 1.2E+08, 1.4E+08, 2.1E+08 }
            },
            Strength = {
                Step = 2,
                Core = 13,
                Prices = {
                    5E+05, 1E+06, 9E+07, 1E+08, 1.1E+08, 1.2E+08, 2E+08, 3E+08,
                    3.5E+08, 4E+08, 4.5E+08, 5E+08, 6E+08, 7E+08, 8E+08, 9E+08,
                    1E+09, 1.1E+09, 1.2E+09, 1.3E+09, 1.4E+09
                }
            },
            Weight = {
                Step = 3,
                Core = 6,
                Prices = {
                    1E+06, 6E+07, 1E+08, 3E+08, 3.5E+08, 4E+08, 4.5E+08, 5E+08,
                    6E+08, 7E+08, 8E+08
                }
            },
            Bounce = {
                Step = 5,
                Core = 4,
                Prices = { 2.5E+07, 6E+07, 2.9E+08, 3E+08, 3.5E+08, 4E+08, 4.5E+08 }
            }
        },
        ["World 3"] = {
            Capacity = {
                Base = 16,
                Step = 4,
                Core = 4,
                Prices = { 5E+08, 1.8E+09, 4E+09, 6E+09, 8E+09, 4.5E+10 }
            },
            Strength = {
                Step = 2,
                Core = 13,
                Prices = {
                    2E+07, 4E+07, 8E+07, 1.1E+10, 1.4E+10, 1.5E+10, 1.7E+10, 1.9E+10,
                    2.1E+10, 2.2E+10, 2.3E+10, 2.4E+10, 2.5E+10, 2.6E+10, 2.7E+10, 2.8E+10,
                    2.9E+10, 3E+10, 3.5E+10, 4E+10, 4.5E+10
                }
            },
            Weight = {
                Step = 3,
                Core = 6,
                Prices = {
                    4E+07, 8E+07, 1.3E+10, 1.7E+10, 2E+10, 2.1E+10, 2.2E+10, 2.3E+10,
                    2.4E+10, 2.5E+10, 2.6E+10
                }
            },
            Bounce = {
                Step = 5,
                Core = 4,
                Prices = { 3E+09, 9E+09, 1.5E+10, 1.6E+10, 1.7E+10, 1.8E+10, 1.9E+10 }
            }
        },
        ["World 4"] = {
            Capacity = {
                Base = 15,
                Step = 4,
                Core = 5,
                Prices = { 2.4E+10, 6E+10, 1.8E+11, 3.5E+11, 9E+11 }
            },
            Strength = {
                Step = 2,
                Core = 13,
                Prices = {
                    5E+08, 1E+09, 2.6E+11, 4E+11, 8E+11, 1.6E+12, 1.7E+12, 1.9E+12,
                    2.3E+12, 2.7E+12, 2.8E+12, 3.5E+12, 4.5E+12
                }
            },
            Weight = {
                Step = 3,
                Core = 6,
                Prices = { 1E+09, 4.5E+11, 1.2E+12, 1.6E+12, 2.3E+12, 2.6E+12 }
            },
            Bounce = {
                Step = 5,
                Core = 4,
                Prices = { 8E+10, 8E+11, 1.5E+12, 1.6E+12 }
            }
        },
        ["World 5"] = {
            Capacity = {
                Base = 15,
                Step = 4,
                Core = 5,
                Prices = { 6E+12, 7E+12, 1E+13, 2.4E+13, 5.4E+13 }
            },
            Strength = {
                Step = 2,
                Core = 13,
                Prices = {
                    3E+12, 4E+12, 1.2E+13, 1.8E+13, 2.1E+13, 2.7E+13, 3E+13, 3.6E+13,
                    5.4E+13, 7.2E+13, 1.2E+14, 1.8E+14, 2.7E+14
                }
            },
            Weight = {
                Step = 3,
                Core = 6,
                Prices = {
                    5E+12, 1.8E+13, 2.4E+13, 3E+13, 7.2E+13, 1.5E+14, 4E+14, 1E+15,
                    3E+15, 8E+15, 2E+16
                }
            },
            Bounce = {
                Step = 5,
                Core = 4,
                Prices = { 9E+12, 2.4E+13, 2.7E+13, 9E+13 }
            }
        },
        Halloween = {
            Capacity = {
                Base = 5,
                Step = 4,
                Core = 3,
                Prices = { 6000, 1E+05, 750000 }
            },
            Strength = {
                Step = 2,
                Core = 4,
                Prices = { 4000, 35000, 4E+05, 4E+06 }
            },
            Weight = {
                Step = 3,
                Core = 3,
                Prices = { 12000, 2E+05, 2500000 }
            },
            Bounce = {
                Step = 5,
                Core = 2,
                Prices = { 60000, 1500000 }
            }
        }
    }
}

require(script.Parent.BalancePass).Apply("Upgrades", t1.Worlds)

for _, v1 in pairs(t1.Worlds) do
    for _, v2 in pairs(v1) do
        v2.Step = v2.Step or 1
        v2.MaxLevel = #v2.Prices * v2.Step
    end
end

for _, v3 in ipairs(t1.Order) do
    t1[v3] = t1.Worlds["World 1"][v3]
end

function t1.KeyFor(p1) -- line: 292
    -- upvalues: WorldsConfig (copy), t1 (copy)
    if type(p1) == "number" then
        for v4, v5 in pairs(WorldsConfig.Worlds) do
            if v5.WorldNumber == p1 then
                local v6 = if t1.Worlds[v4] then v4 else v5.EconomyOf

                if v6 and t1.Worlds[v6] then
                    return v6
                end
            end
        end

        return "World 1"
    end

    if type(p1) ~= "string" then
        return "World 1"
    end

    local v7 = WorldsConfig.KeyFromUIName(p1) or p1

    if t1.Worlds[v7] then
        return v7
    end

    local v8 = WorldsConfig.Worlds[v7]

    if v8 and v8.EconomyOf and t1.Worlds[v8.EconomyOf] then
        return v8.EconomyOf
    end

    local v9 = WorldsConfig.ParentOf(v7)

    if not (v9 and t1.Worlds[v9]) then
        return "World 1"
    end

    return v9
end

function t1.KeyForData(p2) -- line: 325
    -- upvalues: WorldsConfig (copy), t1 (copy)
    local v10 = p2 and WorldsConfig.KeyFromUIName(p2.World or "")
    local v11

    if v10 then
        if t1.Worlds[v10] then
            return v10
        end

        v11 = WorldsConfig.Worlds[v10] and WorldsConfig.Worlds[v10].EconomyOf
    else
        v11 = v10
    end

    if v11 and t1.Worlds[v11] then
        return v11
    end

    local v12 = v10 and WorldsConfig.ParentOf(v10)

    if v12 and t1.Worlds[v12] then
        return v12
    end

    return t1.KeyFor(WorldsConfig.BestFishingWorld(p2).WorldNumber)
end

function t1.Track(p3, p4) -- line: 341
    -- upvalues: t1 (copy)
    return t1.Worlds[t1.KeyFor(p4)][p3]
end

function t1.MaxLevelFor(p5, p6) -- line: 345
    -- upvalues: t1 (copy)
    local v13 = t1.Track(p5, p6)

    return v13 and v13.MaxLevel or 0
end

function t1.StepFor(p7, p8) -- line: 351
    -- upvalues: t1 (copy)
    local v14 = t1.Track(p7, p8)

    return v14 and v14.Step or 1
end

function t1.NextLevel(p9, p10, p11) -- line: 357
    -- upvalues: t1 (copy)
    return (math.min(p10 + t1.StepFor(p9, p11), t1.MaxLevelFor(p9, p11)))
end

function t1.TierNextLevel(p12, p13, p14) -- line: 364
    -- upvalues: t1 (copy)
    local v16 = t1.Track(p12, p14)
    local v17, v18

    if v16 then
        local TierLevels = v16.TierLevels

        if TierLevels then
            v17 = TierLevels
            v18 = true
        else
            local Step = v16.Step

            if Step then
                v17 = Step
                v18 = true
            else
                v18 = false
            end
        end
    else
        v18 = false
    end

    if not v18 then
        v17 = 1
    end

    return (math.min(p13 + v17, t1.MaxLevelFor(p12, p14)))
end

function t1.LevelsFor(p15, p16, p17) -- line: 372
    -- upvalues: t1 (copy)
    local v20 = t1.KeyFor(p16)

    if type(p15) ~= "table" then
        return {}
    end

    if v20 == "World 1" then
        if p17 and type(p15.Upgrades) ~= "table" then
            p15.Upgrades = {}
        end

        return p15.Upgrades or {}
    end

    local WorldUpgrades = p15.WorldUpgrades

    if type(WorldUpgrades) ~= "table" then
        if not p17 then
            return {}
        end

        WorldUpgrades = {}
        p15.WorldUpgrades = WorldUpgrades
    end

    local v21 = WorldUpgrades[v20]

    if type(v21) ~= "table" then
        if not p17 then
            return {}
        end

        v21 = {
            Capacity = 0,
            Strength = 0,
            Weight = 0,
            Bounce = 0
        }
        WorldUpgrades[v20] = v21
    end

    return v21
end

function t1.LevelOf(p18, p19, p20) -- line: 402
    -- upvalues: t1 (copy)
    return t1.LevelsFor(p18, p20)[p19] or 0
end

function t1.IsMastered(p21, p22) -- line: 408
    -- upvalues: t1 (copy)
    local v22 = t1.KeyFor(p22)
    local v23 = v22 and t1.Worlds[v22]

    if not v23 then
        return false
    end

    local v24 = t1.LevelsFor(p21, v22)

    for v25, v26 in pairs(v23) do
        if (v24[v25] or 0) < v26.MaxLevel then
            return false
        end
    end

    return true
end

t1.MIGRATE_SHARE = 0.9

local t2 = {
    ["World 2"] = 0.9,
    ["World 3"] = 0.9
}

function t1.Migrate(p23) -- line: 434
    -- upvalues: WorldsConfig (copy), t1 (copy), t2 (copy)
    local v27

    if type(p23) ~= "table" or p23.UpgradesPerWorld == true then
        return {}
    else
        p23.UpgradesPerWorld = true

        if type(p23.Upgrades) == "table" then
            v27 = p23.Upgrades
        else
            v27 = {}
        end
    end

    local v29 = if type(p23.UnlockedWorlds) == "table" then p23.UnlockedWorlds else {}
    local v30 = WorldsConfig.KeyFromUIName(p23.World or "")
    local MIGRATE_SHARE = t1.MIGRATE_SHARE
    local t3 = {}

    for v31, v32 in pairs(t1.Worlds) do
        if v31 ~= "World 1" and WorldsConfig.Worlds[v31] and (v29[v31] or v31 == v30) then
            local v33 = t1.LevelsFor(p23, v31, true)

            for v34, v35 in pairs(v32) do
                local v36 = if v35.Core then v35.Core * v35.Step else v35.MaxLevel
                local v39 = math.clamp(math.floor(if v34 == "Capacity" then (3 + (v27.Capacity or 0) - (v35.Base or 3)) * MIGRATE_SHARE else (v27[v34] or 0) * (t2[v31] or 1) * MIGRATE_SHARE), 0, v36)
                local v40 = v39 - v39 % v35.Step

                v33[v34] = math.max(v33[v34] or 0, v40)
            end

            table.insert(t3, v31)
        end
    end

    return t3
end

local t4 = {
    Capacity = { 2, 4, 7, 11, 17, 17, 22, 27 },
    Strength = { 2, 4, 7, 11, 17, 30, 35, 45 },
    Weight = { 2, 4, 7, 11, 17, 20, 25, 35 },
    Bounce = { 2, 4, 7, 11, 17, 20, 25, 35 }
}

function t1.RobuxTierForLevel(p24, p25) -- line: 474
    -- upvalues: t4 (copy)
    local v42 = t4[p25] or t4.Strength

    for v43, v44 in ipairs(v42) do
        if p24 <= v44 then
            return v43
        end
    end

    return #v42
end

function t1.CapacityValue(p26, _, p28) -- line: 485
    -- upvalues: t1 (copy)
    local v45 = t1.Track("Capacity", p28)

    return (v45 and v45.Base or 3) + p26
end

function t1.StrengthMultiplier(p29, p30) -- line: 493
    local v46 = p29 * (p30 or 1)

    return 1.16 ^ math.min(v46, 6) * 1.0818 ^ math.clamp(v46 - 6, 0, 19) * 1.019 ^ math.max(v46 - 25, 0)
end

function t1.WeightMultiplier(p31, p32) -- line: 500
    local v51 = p31 * (p32 or 1)

    return 1.07 ^ math.min(v51, 4) * 1.0468 ^ math.clamp(v51 - 4, 0, 12) * 1.025 ^ math.max(v51 - 16, 0)
end

function t1.BounceChance(p33, p34) -- line: 507
    if p33 <= 0 then
        return 0
    end

    return (math.clamp(((p33 - 1) * 0.0325 + 0.55) * (p34 or 1), 0, 1))
end

function t1.DestroyChance(p35, p36) -- line: 514
    return (math.min(math.max(p35 * (p36 or 1) - 15, 0) * 0.02 + 0.25, 0.65))
end

function t1.BackwardChance(p37, p38) -- line: 518
    local v59 = p37 * (p38 or 1)

    return math.max(0.15 - math.max(v59 - 15, 0) * 0.01, 0.1) - math.min(math.max(v59 - 20, 0), 15) * 0.005
end

function t1.BounceGain(p39, p40) -- line: 524
    if p39 <= 0 then
        return 0
    end

    return (math.min(p39 * 0.03 + 0.05, 0.5) + math.min(math.max(p39 - 20, 0), 10) * 0.01) * (p40 or 1)
end

function t1.GetPrice(p41, p42, p43) -- line: 532
    -- upvalues: t1 (copy)
    local v69 = t1.Track(p41, p43)

    if not v69 then
        return 0
    end

    return v69.Prices[math.clamp(p42 // v69.Step + 1, 1, #v69.Prices)]
end

local t5 = {
    Strength = {
        50, 100, 150, 200, 250, 300, 350, 400,
        450, 500, 600, 700, 800, 900, 1000, 1100,
        1200, 1300, 1400, 1500, 1650, 1800, 1950, 2100,
        2250, 2300, 2350, 2400, 2450, 2500, 2550, 2600,
        2650, 2700, 2750, 2800, 2850, 2900, 2950, 3000,
        3050, 3100, 3150, 3200, 3250
    },
    Weight = {
        50, 100, 150, 200, 250, 300, 350, 400,
        450, 500, 550, 600, 650, 700, 750, 800,
        850, 900, 950, 1000, 1030, 1060, 1090, 1120,
        1150, 1180, 1210, 1240, 1270, 1300, 1330, 1360,
        1390, 1420, 1450
    },
    Bounce = {
        30, 60, 90, 120, 150, 180, 210, 240,
        270, 300, 330, 360, 390, 420, 450, 480,
        510, 540, 570, 600, 630, 660, 690, 720,
        750, 780, 810, 840, 870, 900, 930, 960,
        990, 1020, 1050
    }
}

local function displayAmount(p44, p45, p46) -- line: 565
    -- upvalues: t5 (copy)
    local v72 = t5[p44]
    local v73 = p45 * (p46 or 1)

    if v73 <= 0 then
        return 0
    end

    if #v72 <= v73 then
        return v72[#v72]
    end

    local v74 = math.floor(v73)
    local v75 = if v74 <= 0 then 0 else v72[v74]

    return v75 + (v72[v74 + 1] - v75) * (v73 - v74)
end

function t1.GetAmountText(p47, p48, p49, p50) -- line: 579
    -- upvalues: t1 (copy), t5 (copy)
    if p47 == "Capacity" then
        return string.format("%d Fish", t1.CapacityValue(p48, p49, p50))
    end

    if p47 == "Strength" then
        local format = string.format
        local v76 = t5[p47]
        local v77 = p48 * (p49 or 1)
        local v78

        if v77 <= 0 then
            v78 = 0
        elseif #v76 <= v77 then
            v78 = v76[#v76]
        else
            local v79 = math.floor(v77)
            local v80 = if v79 <= 0 then 0 else v76[v79]

            v78 = v80 + (v76[v79 + 1] - v80) * (v77 - v79)
        end

        return format("%d%% Stronger", (math.round(v78)))
    end

    if p47 == "Weight" then
        local format = string.format
        local v81 = t5[p47]
        local v82 = p48 * (p49 or 1)
        local v83

        if v82 <= 0 then
            v83 = 0
        elseif #v81 <= v82 then
            v83 = v81[#v81]
        else
            local v84 = math.floor(v82)
            local v85 = if v84 <= 0 then 0 else v81[v84]

            v83 = v85 + (v81[v84 + 1] - v85) * (v82 - v84)
        end

        return format("%d%% Deeper", (math.round(v83)))
    end

    if p47 ~= "Bounce" then
        return string.format("%d%% Better", p48 * 20)
    end

    local format = string.format
    local v86 = t5[p47]
    local v87 = p48 * (p49 or 1)
    local v88

    if v87 <= 0 then
        v88 = 0
    elseif #v86 <= v87 then
        v88 = v86[#v86]
    else
        local v89 = math.floor(v87)
        local v90 = if v89 <= 0 then 0 else v86[v89]

        v88 = v90 + (v86[v89 + 1] - v90) * (v87 - v89)
    end

    return format("%d%% Further", (math.round(v88)))
end

return t1
