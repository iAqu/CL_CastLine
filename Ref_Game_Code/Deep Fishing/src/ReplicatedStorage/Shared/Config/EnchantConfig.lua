-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local RarityConfig = require(script.Parent.RarityConfig)
local t1 = {
    SLOT_NORMAL = 1,
    SLOT_ULTRA = 2,
    Effects = {
        Luck = "add",
        Distance = "add",
        Depth = "add",
        Bounces = "add",
        HookSlots = "add",
        SellValue = "add",
        XP = "add",
        Mutation = "add",
        FishSize = "add",
        FindChance = "add",
        ScrollChance = "add",
        BaitSave = "add",
        Midas = "add",
        GoldenCut = "add",
        MidasMulti = "max",
        GoldenMulti = "max",
        QualityFloor = "max",
        SpikeMulti = "max",
        GoldenEvery = "min",
        SpikeEvery = "min",
        AutoFinds = "max",
        AutoBoost = "max"
    },
    Conditions = {
        Night = true,
        Weather = true,
        World3 = true
    },
    Items = {
        Lucky = {
            Slot = 1,
            Weight = 12,
            Rarity = "Common",
            Effects = {
                Luck = 0.4
            }
        },
        Longcast = {
            Slot = 1,
            Weight = 12,
            Rarity = "Common",
            Effects = {
                Distance = 0.25
            }
        },
        Fishmonger = {
            Slot = 1,
            Weight = 10,
            Rarity = "Uncommon",
            Effects = {
                SellValue = 0.3
            }
        },
        Scholar = {
            Slot = 1,
            Weight = 10,
            Rarity = "Uncommon",
            Effects = {
                XP = 0.6
            }
        },
        Thrifty = {
            Slot = 1,
            Weight = 9,
            Rarity = "Rare",
            Effects = {
                BaitSave = 0.3
            }
        },
        Plunging = {
            Slot = 1,
            Weight = 9,
            Rarity = "Rare",
            Effects = {
                Depth = 12
            }
        },
        Skipper = {
            Slot = 1,
            Weight = 8,
            Rarity = "Epic",
            Effects = {
                Bounces = 2
            }
        },
        Trawler = {
            Slot = 1,
            Weight = 8,
            Rarity = "Epic",
            Effects = {
                HookSlots = 4
            }
        },
        Mutagen = {
            Slot = 1,
            Weight = 7,
            Rarity = "Legendary",
            Effects = {
                Mutation = 0.2
            }
        },
        Stargazer = {
            Slot = 1,
            Weight = 5,
            Rarity = "Mythic",
            Condition = "Night",
            Effects = {
                Luck = 0.8
            }
        },
        Whopper = {
            Slot = 1,
            Weight = 5,
            Rarity = "Mythic",
            Effects = {
                FishSize = 0.08
            }
        },
        Archivist = {
            Slot = 1,
            Weight = 5,
            Rarity = "Mythic",
            Effects = {
                ScrollChance = 1
            }
        },
        Stormcaller = {
            Slot = 1,
            Weight = 5,
            Rarity = "Mythic",
            Condition = "Weather",
            Effects = {
                Luck = 0.8
            }
        },
        Magpie = {
            Slot = 1,
            Weight = 5,
            Rarity = "Mythic",
            Effects = {
                AutoFinds = 1
            }
        },
        Cursed = {
            Slot = 1,
            Weight = 5,
            Rarity = "Secret",
            Effects = {
                Luck = -0.5,
                Mutation = 0.5
            }
        },
        ["Golden Tide"] = {
            Slot = 1,
            Weight = 3,
            Rarity = "Secret",
            Effects = {
                GoldenCut = 3
            }
        },
        Scavenger = {
            Slot = 1,
            Weight = 5,
            Rarity = "Mythic",
            Locked = true,
            Effects = {
                FindChance = 1
            }
        },
        ["Steady Hand"] = {
            Slot = 1,
            Weight = 4,
            Rarity = "Mythic",
            Locked = true,
            Effects = {
                QualityFloor = 1.5
            }
        },
        Abyssal = {
            Slot = 2,
            Weight = 25,
            Rarity = "Epic",
            Effects = {
                Depth = 30,
                Luck = -0.25
            }
        },
        Leviathan = {
            Slot = 2,
            Weight = 22,
            Rarity = "Legendary",
            Effects = {
                FishSize = 0.2
            }
        },
        Midas = {
            Slot = 2,
            Weight = 20,
            Rarity = "Mythic",
            Effects = {
                Midas = 0.1,
                MidasMulti = 4
            }
        },
        Deepnet = {
            Slot = 2,
            Weight = 19,
            Rarity = "Secret",
            Effects = {
                HookSlots = 10
            }
        },
        Tribute = {
            Slot = 2,
            Weight = 14,
            Rarity = "Exotic",
            Effects = {
                SellValue = -0.4,
                Luck = 0.9
            }
        },
        Eclipse = {
            Slot = 2,
            Weight = 13,
            Rarity = "Exotic",
            Condition = "Weather",
            Effects = {
                Luck = 0.8,
                Mutation = 0.4
            }
        },
        Autopilot = {
            Slot = 2,
            Weight = 10,
            Rarity = "Exotic",
            Effects = {
                AutoBoost = 0.6
            }
        },
        Patience = {
            Slot = 2,
            Weight = 7,
            Rarity = "Exotic",
            Effects = {
                SpikeEvery = 30,
                SpikeMulti = 4
            }
        },
        Prismatic = {
            Slot = 2,
            Weight = 12,
            Rarity = "Exotic",
            Locked = true,
            Effects = {
                GoldenEvery = 4,
                GoldenMulti = 3
            }
        }
    }
}

function t1.Get(p1) -- line: 147
    -- upvalues: t1 (copy)
    return if p1 then t1.Items[p1] else nil
end

local function signed(p2) -- line: 157
    return string.format("%s%d", if p2 < 0 then "-" else "+", (math.floor(math.abs(p2) * 100 + 0.5)))
end

local function flat(p3) -- line: 161
    return string.format("%s%s", if p3 < 0 then "-" else "+", (tostring((math.abs(p3)))))
end

local t2 = {
    "Depth",
    "Distance",
    "HookSlots",
    "Bounces",
    "FishSize",
    "Luck",
    "Mutation",
    "SellValue",
    "XP",
    "FindChance",
    "ScrollChance",
    "BaitSave",
    "QualityFloor",
    "GoldenCut",
    "PondIncome",
    "FightRelief",
    "Duplicate",
    "AutoFinds",
    "AutoBoost"
}
local t3 = {
    Luck = function(p4) -- Luck | line: 175
        return string.format("%s%d", if p4 < 0 then "-" else "+", (math.floor(math.abs(p4) * 100 + 0.5))) .. "% luck"
    end,
    Distance = function(p5) -- Distance | line: 176
        return string.format("%s%d", if p5 < 0 then "-" else "+", (math.floor(math.abs(p5) * 100 + 0.5))) .. "% cast distance"
    end,
    SellValue = function(p6) -- SellValue | line: 177
        return string.format("%s%d", if p6 < 0 then "-" else "+", (math.floor(math.abs(p6) * 100 + 0.5))) .. "% sell value"
    end,
    Mutation = function(p7) -- Mutation | line: 178
        return string.format("%s%d", if p7 < 0 then "-" else "+", (math.floor(math.abs(p7) * 100 + 0.5))) .. "% mutation chance"
    end,
    FishSize = function(p8) -- FishSize | line: 179
        return string.format("%s%d", if p8 < 0 then "-" else "+", (math.floor(math.abs(p8) * 100 + 0.5))) .. "% fish size"
    end,
    PondIncome = function(p9) -- PondIncome | line: 180
        return string.format("%s%d", if p9 < 0 then "-" else "+", (math.floor(math.abs(p9) * 100 + 0.5))) .. "% pond income"
    end,
    FightRelief = function(p10) -- FightRelief | line: 181
        return string.format("%s%d", if p10 < 0 then "-" else "+", (math.floor(math.abs(p10) * 100 + 0.5))) .. "% fewer fight clicks"
    end,
    XP = function(p11) -- XP | line: 182
        return string.format("x%s XP from catches", (tostring(1 + p11)))
    end,
    Depth = function(p12) -- Depth | line: 183
        return string.format("%s%s", if p12 < 0 then "-" else "+", (tostring((math.abs(p12))))) .. " depth"
    end,
    Bounces = function(p13) -- Bounces | line: 184
        return string.format("%s%s", if p13 < 0 then "-" else "+", (tostring((math.abs(p13))))) .. " guaranteed bounces"
    end,
    HookSlots = function(p14) -- HookSlots | line: 185
        return string.format("%s%s", if p14 < 0 then "-" else "+", (tostring((math.abs(p14))))) .. " hook slots"
    end,
    FindChance = function(p15) -- FindChance | line: 186
        return string.format("x%s junk & chest chance", (tostring(1 + p15)))
    end,
    ScrollChance = function(p16) -- ScrollChance | line: 187
        return string.format("x%s scroll & stone find chance", (tostring(1 + p16)))
    end,
    BaitSave = function(p17) -- BaitSave | line: 188
        return string.format("%d%% chance to keep your bait", (math.floor(p17 * 100 + 0.5)))
    end,
    Duplicate = function(p18) -- Duplicate | line: 189
        return string.format("%d%% chance to duplicate a catch", (math.floor(p18 * 100 + 0.5)))
    end,
    QualityFloor = function() -- QualityFloor | line: 190
        return "A bad hook counts as good"
    end,
    GoldenCut = function(p19) -- GoldenCut | line: 191
        return string.format("Golden throw -%s", (tostring(p19)))
    end,
    AutoFinds = function() -- AutoFinds | line: 192
        return "Auto fishing grabs every item, rarest first"
    end,
    AutoBoost = function(p20) -- AutoBoost | line: 193
        return string.format("Auto fishing: %d%% Perfect throws (never Bad), aims for the best fish, casts faster", (math.floor(p20 * 100 + 0.5)))
    end
}
local t4 = {
    Night = "at night",
    Weather = "during weather",
    World3 = "in the snow world"
}

t1.MidasRarityScale = {
    Secret = 0.25,
    Exotic = 0.25
}

function t1.MidasChance(p21, p22) -- line: 212
    -- upvalues: t1 (copy)
    return p21 * (t1.MidasRarityScale[p22 or ""] or 1)
end

function t1.Describe(p23) -- line: 216
    -- upvalues: t1 (copy), t2 (copy), t3 (copy), t4 (copy)
    local v31 = t1.Get(p23)

    if not v31 then
        return ""
    end

    local v32 = v31.Effects or {}
    local t5 = {}
    local t6 = {}

    if v32.Midas then
        table.insert(t5, string.format("%d%% of catches turn Midas (x%s sell value)", math.floor(v32.Midas * 100 + 0.5), (tostring(v32.MidasMulti or 1))))
        t6.Midas = true
        t6.MidasMulti = true
    end

    if v32.GoldenEvery then
        local v37 = string.format("Golden throw every %s casts", (tostring(v32.GoldenEvery)))

        if v32.GoldenMulti then
            v37 ..= string.format(", x%s luck", (tostring(v32.GoldenMulti)))
        end

        table.insert(t5, v37)
        t6.GoldenEvery = true
        t6.GoldenMulti = true
    end

    if v32.SpikeEvery then
        table.insert(t5, string.format("Every %s casts rolls at x%s luck", tostring(v32.SpikeEvery), (tostring(v32.SpikeMulti or 1))))
        t6.SpikeEvery = true
        t6.SpikeMulti = true
    end

    for _, v41 in ipairs(t2) do
        local v42 = v32[v41]

        if v42 ~= nil and not t6[v41] and t3[v41] then
            table.insert(t5, t3[v41](v42))
        end
    end

    local v44 = table.concat(t5, ", ")
    local v45 = v31.Condition and t4[v31.Condition]

    if v45 then
        v44 ..= " (" .. v45 .. ")"
    end

    return v44
end

function t1.Pool(p24) -- line: 263
    -- upvalues: RarityConfig (copy), t1 (copy)
    local t7 = {}
    local n1 = 0

    for v46, v47 in pairs(t1.Items) do
        if v47.Slot == p24 and not v47.Locked then
            table.insert(t7, {
                Name = v46,
                Info = v47,
                Weight = v47.Weight
            })
            n1 += v47.Weight
        end
    end

    table.sort(t7, function(p25, p26) -- line: 276
        -- upvalues: RarityConfig (copy)
        if p25.Weight ~= p26.Weight then
            return p25.Weight > p26.Weight
        end

        local v48 = RarityConfig.GetOrder(p25.Info.Rarity) or 0
        local v49 = RarityConfig.GetOrder(p26.Info.Rarity) or 0

        if v48 == v49 then
            return p25.Name < p26.Name
        end

        return v48 < v49
    end)

    return t7, n1
end

function t1.Chance(p27) -- line: 292
    -- upvalues: t1 (copy)
    local v50 = t1.Get(p27)

    if not v50 or v50.Locked then
        return 0
    end

    local _, v51 = t1.Pool(v50.Slot)

    if v51 <= 0 then
        return 0
    end

    return v50.Weight / v51 * 100
end

function t1.Roll(p28, p29) -- line: 304
    -- upvalues: t1 (copy)
    local v52, v53 = t1.Pool(p28)

    if v53 <= 0 then
        return nil
    end

    local v54 = if p29 then p29:NextNumber() * v53 else math.random() * v53

    for _, v55 in ipairs(v52) do
        v54 -= v55.Weight

        if v54 <= 0 then
            return v55.Name
        end
    end

    return v52[#v52] and v52[#v52].Name
end

local t9 = {}

for v56, v57 in pairs(t1.Items) do
    assert(v57.Slot == 1 or v57.Slot == 2, (("EnchantConfig: %* has no valid Slot"):format(v56)))
    assert(type(v57.Weight) == "number" and v57.Weight > 0, (("EnchantConfig: %* needs a Weight"):format(v56)))
    assert(v57.Condition == nil or t1.Conditions[v57.Condition], (("EnchantConfig: %* has unknown Condition %*"):format(v56, (tostring(v57.Condition)))))
    assert(RarityConfig.Get(v57.Rarity), (("EnchantConfig: %* has unknown Rarity %*"):format(v56, (tostring(v57.Rarity)))))

    for v66 in pairs(v57.Effects or {}) do
        assert(t1.Effects[v66], (("EnchantConfig: %* uses unknown effect key %*"):format(v56, v66)))
    end

    t9[v57.Slot] = (t9[v57.Slot] or 0) + 1
end

if RunService:IsStudio() then
    local _, v69 = t1.Pool(1)
    local _, v70 = t1.Pool(2)

    assert(v69 > 0 and v70 > 0, "EnchantConfig: a pool is empty -- every entry in it is Locked")
end

return t1
