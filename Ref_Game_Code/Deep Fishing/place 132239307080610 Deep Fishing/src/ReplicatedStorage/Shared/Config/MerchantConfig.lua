-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local t1 = {
    World = "World 1",
    Island = "Merchant Island",
    IntervalSeconds = 5400,
    StaySeconds = 600,
    UseStudioSettings = false,
    StudioIntervalSeconds = 120,
    StudioStaySeconds = 60,
    HeadsUpSeconds = 120,
    LastCallSeconds = 60,
    Worlds = { "World 1" },
    DefaultForceMinutes = 10,
    AlwaysOpen = {
        Halloween = {
            RestockSeconds = 3600,
            Model = "Merchant",
            Title = "Halloween Merchant",
            Theme = "Purple"
        },
        IceFishing = {
            RestockSeconds = 3600,
            Model = "Merchant",
            Title = "Ice Merchant",
            Theme = "Ice"
        }
    },
    Text = {
        PresentTitle = "Merchant is here...",
        AwayTitle = "Merchant is traveling...",
        Staying = "Staying for %s",
        Arrives = "Arrives in %s",
        HeadsUp = "<font color=\"#FFC800\">Traveling Merchant</font> reaches Fernshore in <font color=\"#78EB78\">2 min</font>",
        Arrived = "<font color=\"#FFC800\">Traveling Merchant</font> is in Fernshore!",
        LastCall = "<font color=\"#FFC800\">Traveling Merchant</font> leaves in <font color=\"#FFA040\">1 min</font>"
    },
    RarityOrder = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Secret", "Exotic" },
    RarityWeights = {
        Common = 40,
        Uncommon = 25,
        Rare = 15,
        Epic = 10,
        Legendary = 6,
        Mythic = 3,
        Secret = 1,
        Exotic = 0.5
    },
    Stock = {
        Common = { 4, 6 },
        Uncommon = { 3, 5 },
        Rare = { 2, 4 },
        Epic = { 1, 3 },
        Legendary = { 1, 2 }
    },
    BaitStack = { 5, 20 },
    FoodStack = { 3, 10 },
    PotionStock = { 1, 2 },
    EggStock = { 1, 2 },
    ShopShare = 0.8,
    FishShare = 0.9,
    FishChance = 0.3333333333333333,
    FishRarities = {
        Rare = true,
        Epic = true,
        Legendary = true,
        Mythic = true
    },
    SpecialChance = 0.15,
    FragmentChance = 0.04,
    CageCasts = 1.5,
    StarterBait = {
        Level = 5,
        Rarity = "Rare"
    },
    Tiers = {
        {
            Bait = "Epic",
            Food = "Rare",
            Chests = {}
        },
        {
            Bait = "Legendary",
            Food = "Epic",
            Chests = { "Mythical Lucky Chest" }
        },
        {
            Bait = "Mythic",
            Food = "Mythic",
            Chests = { "Mythical Lucky Chest", "Godly Lucky Chest" }
        },
        {
            Bait = "Exotic",
            Food = "Secret",
            Chests = { "Godly Lucky Chest", "Secret Lucky Chest" }
        }
    },
    Casts = {
        Potion = {
            ["Luck Potion"] = 15,
            ["XP Potion"] = 15,
            ["Coins Potion"] = 15,
            ["Mutation Potion"] = 25,
            ["Capacity Potion"] = 25
        },
        Egg = {
            ["Default Egg"] = 60,
            ["Forest Egg"] = 150,
            ["Safari Egg"] = 120,
            ["Wild Egg"] = 150,
            ["Primal Egg"] = 180,
            ["Jungle Egg"] = 210
        },
        Chest = {
            ["Mythical Lucky Chest"] = 5,
            ["Godly Lucky Chest"] = 15,
            ["Secret Lucky Chest"] = 90
        },
        Scroll = {
            ["Mutation Scroll"] = 60,
            ["Enchant Stone"] = 60,
            ["Revive Heart"] = 75,
            ["Ultra Mutation Scroll"] = 400,
            ["Ultra Enchant Stone"] = 400
        },
        Key = {
            ["Sand Fragment"] = 50,
            ["Frozen Fragment"] = 80,
            ["Lava Fragment"] = 120
        }
    },
    EventStock = {
        Halloween = {
            BaitShare = 0.9,
            Rare = {
                Chance = 0.15,
                Type = "Potion",
                Name = "Ghost Light Potion",
                Price = 750000
            },
            Decor = {
                Chance = 0.1,
                Price = 1E+06,
                Names = { "Jack-o'-Lantern", "Tombstone", "Witch's Cauldron", "Scarecrow" },
                Stock = { 1, 1 }
            },
            BaitStock = {
                Common = { 5, 10 },
                Rare = { 3, 8 },
                Epic = { 2, 6 },
                Legendary = { 1, 5 },
                Mythic = { 1, 3 },
                Secret = { 1, 2 },
                Exotic = { 1, 2 }
            },
            PotionPrices = {
                ["Luck Potion"] = 150000,
                ["XP Potion"] = 1E+05,
                ["Coins Potion"] = 250000,
                ["Mutation Potion"] = 150000,
                ["Capacity Potion"] = 250000
            },
            Jackpots = {
                {
                    Type = "Skin",
                    Name = "Pumpkin Patch Rod",
                    Chance = 0.02,
                    Price = 3E+06,
                    Color = Color3.fromRGB(255, 145, 40)
                },
                {
                    Type = "Pet",
                    Name = "Bat",
                    ShinyOnly = true,
                    Chance = 0.01,
                    Price = 5E+06,
                    Color = Color3.fromRGB(175, 95, 255)
                },
                {
                    Type = "Skin",
                    Name = "Bandage Wrap Rod",
                    Chance = 0.005,
                    Price = 7500000,
                    Color = Color3.fromRGB(235, 222, 180)
                },
                {
                    Type = "Pet",
                    Name = "Cerberus",
                    ShinyOnly = true,
                    Chance = 0.001,
                    Price = 1.5E+07,
                    Color = Color3.fromRGB(255, 60, 55)
                }
            }
        },
        IceFishing = {
            Currency = "IceShards",
            Potions = 6,
            PotionStock = { 1, 2 },
            PotionPrices = {
                ["Luck Potion"] = 100,
                ["XP Potion"] = 75,
                ["Coins Potion"] = 150,
                ["Mutation Potion"] = 100,
                ["Capacity Potion"] = 150,
                ["Ultra Luck Potion"] = 300,
                ["Ultra Coins Potion"] = 450,
                ["Ultra Mutation Potion"] = 300
            },
            PotionScale = { 1, 1, 1, 1.5, 2, 2.5, 3, 4 },
            Rare = {
                Chance = 0.3,
                Type = "Treasure",
                Name = "Pearl",
                Price = 2500
            },
            Skins = {},
            Jackpots = {
                {
                    Type = "Skin",
                    Name = "Rimewing Rod",
                    Chance = 0.02,
                    Price = 5000
                },
                {
                    Type = "Pet",
                    Name = "Cow",
                    Chance = 0.02,
                    Price = 10000
                },
                {
                    Type = "Skin",
                    Name = "Avalanche Rod",
                    Chance = 0.01,
                    Price = 15000
                },
                {
                    Type = "Pet",
                    Name = "Simurgh",
                    Chance = 0.01,
                    Price = 35000
                },
                {
                    Type = "Skin",
                    Name = "Aurora Veil Rod",
                    Chance = 0.005,
                    Price = 30000
                },
                {
                    Type = "Pet",
                    Name = "Mammoth",
                    Chance = 0.005,
                    Price = 75000,
                    Color = Color3.fromRGB(235, 245, 255)
                }
            },
            Decor = {
                Chance = 0.1,
                Price = 25000,
                Names = { "Snowman", "Ice Hut", "Snowflake Totem", "Ice Crystal" },
                Stock = { 1, 1 }
            },
            Specials = {
                {
                    Type = "Shard",
                    Chance = 0.06,
                    Price = 10,
                    Names = { "Luck Shard", "Coins Shard", "XP Shard", "Mutation Shard", "Capacity Shard" },
                    Stock = { 10, 25 }
                },
                {
                    Type = "Chest",
                    Name = "Mythical Lucky Chest",
                    Chance = 0.03,
                    Price = 500
                },
                {
                    Type = "Chest",
                    Name = "Godly Lucky Chest",
                    Chance = 0.015,
                    Price = 1500
                },
                {
                    Type = "Chest",
                    Name = "Secret Lucky Chest",
                    Chance = 0.005,
                    Price = 5000
                },
                {
                    Type = "Scroll",
                    Name = "Mutation Scroll",
                    Chance = 0.04,
                    Price = 2500
                },
                {
                    Type = "Scroll",
                    Name = "Enchant Stone",
                    Chance = 0.04,
                    Price = 2500
                },
                {
                    Type = "Scroll",
                    Name = "Revive Heart",
                    Chance = 0.04,
                    Price = 3000
                },
                {
                    Type = "Scroll",
                    Name = "Ultra Mutation Scroll",
                    Chance = 0.01,
                    Price = 15000
                },
                {
                    Type = "Scroll",
                    Name = "Ultra Enchant Stone",
                    Chance = 0.01,
                    Price = 15000
                },
                {
                    Type = "Summon",
                    Name = "Glacier Heart",
                    Chance = 0.005,
                    Price = 20000
                }
            }
        }
    },
    Unlocks = {
        Potion = {
            ["Luck Potion"] = 1,
            ["XP Potion"] = 1,
            ["Coins Potion"] = 1,
            ["Mutation Potion"] = 2,
            ["Capacity Potion"] = 2
        },
        Cage = {
            ["Fish Trap"] = 1,
            ["Fish Cage"] = 2,
            ["Rusty Deep Cage"] = 3
        },
        Scroll = {
            ["Mutation Scroll"] = 1,
            ["Enchant Stone"] = 2,
            ["Revive Heart"] = 2,
            ["Ultra Mutation Scroll"] = 3,
            ["Ultra Enchant Stone"] = 4
        }
    }
}

local function lengths() -- line: 125
    -- upvalues: RunService (copy), t1 (copy)
    if RunService:IsStudio() and t1.UseStudioSettings then
        return t1.StudioIntervalSeconds, (math.min(t1.StudioStaySeconds, t1.StudioIntervalSeconds))
    end

    return t1.IntervalSeconds, t1.StaySeconds
end

function t1.NoticeSeconds() -- line: 132
    -- upvalues: RunService (copy), t1 (copy)
    local v1, v2

    if not (RunService:IsStudio() and t1.UseStudioSettings) then
        v1 = t1.IntervalSeconds
        v2 = t1.StaySeconds
    else
        v1 = t1.StudioIntervalSeconds
        v2 = math.min(t1.StudioStaySeconds, t1.StudioIntervalSeconds)
    end

    return math.min(t1.HeadsUpSeconds, (v1 - v2) / 2), (math.min(t1.LastCallSeconds, v2 / 2))
end

local function forceKey(p1) -- line: 137
    return (string.gsub(p1, "%W", ""))
end

function t1.Force(p2, p3, p4) -- line: 141
    workspace:SetAttribute("MerchantStart_" .. string.gsub(p2, "%W", ""), p3)
    workspace:SetAttribute("MerchantEnd_" .. string.gsub(p2, "%W", ""), p4)
end

function t1.ClearForce(p5) -- line: 146
    workspace:SetAttribute("MerchantStart_" .. string.gsub(p5, "%W", ""), nil)
    workspace:SetAttribute("MerchantEnd_" .. string.gsub(p5, "%W", ""), nil)
end

function t1.Forced(p6, p7) -- line: 151
    local Attribute = workspace:GetAttribute("MerchantStart_" .. string.gsub(p6, "%W", ""))
    local Attribute2 = workspace:GetAttribute("MerchantEnd_" .. string.gsub(p6, "%W", ""))

    if type(Attribute) == "number" and type(Attribute2) == "number" and Attribute <= p7 and p7 < Attribute2 then
        return Attribute, Attribute2
    end

    return nil, nil
end

function t1.ShopFor(p8) -- line: 160
    -- upvalues: t1 (copy)
    if p8 and t1.AlwaysOpen[p8] then
        return p8
    end

    return t1.World
end

function t1.Window(p9, p10) -- line: 164
    -- upvalues: RunService (copy), t1 (copy)
    local v6 = p10 and t1.AlwaysOpen[p10]

    if v6 then
        local v8 = math.floor(p9 / v6.RestockSeconds)
        local v9 = (v8 + 1) * v6.RestockSeconds

        return {
            Present = true,
            AlwaysOpen = true,
            Visit = v8,
            LeavesAt = v9,
            NextArrival = v9
        }
    end

    local v10, v11

    if not (RunService:IsStudio() and t1.UseStudioSettings) then
        v10 = t1.IntervalSeconds
        v11 = t1.StaySeconds
    else
        v10 = t1.StudioIntervalSeconds
        v11 = math.min(t1.StudioStaySeconds, t1.StudioIntervalSeconds)
    end

    local v13 = math.floor(p9 / v10)
    local v14 = v13 * v10
    local v15, v16 = t1.Forced(t1.World, p9)

    if not v15 or not v16 then
        return {
            Visit = v13,
            Present = p9 < v14 + v11,
            LeavesAt = v14 + v11,
            NextArrival = v14 + v10
        }
    end

    return {
        Present = true,
        Forced = true,
        Visit = -math.floor(v15),
        LeavesAt = v16,
        NextArrival = v14 + v10
    }
end

function t1.Duration(p11) -- line: 198
    local v18 = math.max(math.floor(p11), 0)

    if v18 < 60 then
        return string.format("%ds", v18)
    end

    local v19 = v18 // 3600
    local v20 = v18 // 60 % 60

    if v19 > 0 then
        return string.format("%dh %dmin", v19, v20)
    end

    return string.format("%dmin", v20)
end

function t1.Status(p12) -- line: 211
    -- upvalues: t1 (copy)
    local v21 = t1.Window(p12)

    if v21.Present then
        return t1.Text.PresentTitle, string.format(t1.Text.Staying, t1.Duration(v21.LeavesAt - p12))
    end

    return t1.Text.AwayTitle, string.format(t1.Text.Arrives, t1.Duration(v21.NextArrival - p12))
end

local function rank(p13) -- line: 219
    -- upvalues: t1 (copy)
    return table.find(t1.RarityOrder, p13) or 0
end

local function between(p14, p15) -- line: 223
    return p14:NextInteger(p15[1], p15[2])
end

function t1.RoundPrice(p16) -- line: 227
    if p16 < 20 then
        return (math.max(1, (math.floor(p16 + 0.5))))
    end

    local v25 = 10 ^ math.floor((math.log10(p16)))
    local v26 = if p16 < 100 then 5 elseif p16 < v25 * 3 then v25 / 4 else v25 / 2

    return math.floor(p16 / v26 + 0.5) * v26
end

local function stockFor(p17, p18) -- line: 236
    -- upvalues: t1 (copy)
    local v28 = t1.Stock[p18 or ""]

    if v28 then
        return (p17:NextInteger(v28[1], v28[2]))
    end

    return 1
end

local function entries(p19, p20, p21) -- line: 241
    local t2 = {}

    for v29, v30 in pairs(p19) do
        if p21(v29, v30) then
            table.insert(t2, {
                Name = v29,
                Rarity = v30.Rarity,
                Kind = p20,
                Info = v30
            })
        end
    end

    table.sort(t2, function(p22, p23) -- line: 248
        return p22.Name < p23.Name
    end)

    return t2
end

local function pick(p24, p25) -- line: 254
    -- upvalues: t1 (copy)
    local n1 = 0

    for _, v31 in ipairs(p25) do
        n1 += t1.RarityWeights[v31.Rarity] or 0
    end

    local v32 = p24:NextNumber() * n1

    for _, v33 in ipairs(p25) do
        v32 -= t1.RarityWeights[v33.Rarity] or 0

        if v32 <= 0 then
            return v33
        end
    end

    return p25[#p25]
end

local function keyOwned(p26, p27) -- line: 269
    if not p27 or type(p26.FoundKeys) == "table" and p26.FoundKeys[p27] then
        return true
    end

    for _, v34 in pairs(p26.Inventory or {}) do
        if type(v34) == "table" and v34.Type == "Key" and v34.Name == p27 then
            return true
        end
    end

    return false
end

local function fragmentCount(p28, p29) -- line: 284
    local n2 = 0

    for _, v35 in pairs(p28.Inventory or {}) do
        if type(v35) == "table" and v35.Type == "Key" and v35.Name == p29 then
            n2 += type(v35.Data) == "table" and tonumber(v35.Data.Amount) or 1
        end
    end

    return n2
end

local function bestCoinsPerCast(p30, p31) -- line: 294
    local ExpectedCoinsPerCast = p30.Services.Monetization.MonetizationConfig.ExpectedCoinsPerCast
    local v37 = table.clone(p31)
    local v38 = ExpectedCoinsPerCast(p30, v37)
    local RodEquipped = v37.RodEquipped
    local _pairs = pairs
    local v39 = if type(p31.Rods) == "table" then p31.Rods else {}

    for v40 in _pairs(v39) do
        if not p30.Config.EventGearConfig.SetOf(v40) then
            v37.RodEquipped = v40

            local v41 = ExpectedCoinsPerCast(p30, v37)

            if v38 < v41 then
                RodEquipped = v40
                v38 = v41
            end
        end
    end

    v37.RodEquipped = RodEquipped

    local _pairs2 = pairs
    local v42 = if type(p31.Skins) == "table" then p31.Skins else {}

    for v43, v44 in _pairs2(v42) do
        if p30.Content.Item.Skin:CountOf(v44) > 0 then
            v37.SkinEquipped = v43
            v38 = math.max(v38, ExpectedCoinsPerCast(p30, v37))
        end
    end

    return v38
end

function t1.TierFor(p32, p33) -- line: 319
    -- upvalues: t1 (copy)
    local n3 = 1

    for i = 2, #t1.Tiers do
        local v46 = p32.Config.WorldsConfig.Worlds["World " .. i]

        if v46 and (p33 or 1) >= (v46.RequiredLevel or 1e999) then
            n3 = i
        end
    end

    return n3
end

local function fishOffer(p34, p35, p36, p37) -- line: 330
    -- upvalues: t1 (copy), entries (copy), pick (copy)
    local v47 = entries(p34.Content.Item.Fish.Items, "Fish", function(_, p39) -- line: 331
        -- upvalues: p37 (copy), t1 (copy)
        if p39.World == p37 and t1.FishRarities[p39.Rarity] == true then
            return not p39.NoRoll and (p39.SellPrice or 0) > 0
        end

        return false
    end)

    if #v47 == 0 then
        return nil
    end

    local v48 = pick(p36, v47)
    local v49 = p34.Modules.Fishing.FishSize.Roll(v48.Info, p36)

    return v48, math.max(1, (math.floor((p34.Services.Item:GetSellValue(p35, {
        Type = "Fish",
        Name = v48.Name,
        Data = {
            Size = v49
        }
    }) or 0) * t1.FishShare + 0.5))), v49
end

function t1.Jackpots(p40, p41) -- line: 343
    -- upvalues: t1 (copy)
    local v52 = p41 and t1.EventStock[p41]
    local t4 = {}

    for _, v53 in ipairs(v52 and v52.Jackpots or {}) do
        local Category = p40.Content.Item:GetCategory(v53.Type)
        local v54 = Category and Category.Items[v53.Name]

        if v54 then
            table.insert(t4, {
                Row = v53,
                Info = v54
            })
        end
    end

    return t4
end

local function rollEvent(p42, p43, p44, p45, p46, p47, p48, p49) -- line: 356
    -- upvalues: t1 (copy), between (copy), entries (copy), pick (copy), fishOffer (copy)
    local Item = p42.Content.Item
    local v55 = t1.TierFor(p42, p44.Level)
    local v56 = p42.Config.CandyConfig.PerCast(p42, p44)
    local t6 = {}
    local t7 = {}

    local function add(p50, p51, p52, p53) -- line: 362
        -- upvalues: p48 (copy), t6 (copy), t7 (copy), t1 (copy)
        t7[p50.Name] = true

        local t8 = {
            Type = p50.Kind,
            Name = p50.Name,
            Rarity = p50.Rarity,
            Price = t1.RoundPrice(p51),
            Stock = p52,
            Currency = p48.Currency
        }

        for v57, v58 in pairs(p53 or {}) do
            t8[v57] = v58
        end

        table.insert(t6, t8)
    end

    local function fresh(p54) -- line: 374
        -- upvalues: t7 (copy)
        local t9 = {}

        for _, v59 in ipairs(p54) do
            if not t7[v59.Name] then
                table.insert(t9, v59)
            end
        end

        if #t9 > 0 then
            return t9
        end

        return p54
    end

    local v60 = p42.Config.EventGearConfig.Worlds[p47]
    local t10 = {}

    for _, v61 in ipairs(v60 and v60.Baits or {}) do
        t10[v61] = true
    end

    local v62 = entries(Item.Bait.Items, "Bait", function(p55, p56) -- line: 389
        -- upvalues: t10 (copy)
        if t10[p55] == true then
            return (p56.Price or 0) > 0
        end

        return false
    end)

    local function bait() -- line: 392
        -- upvalues: p46 (copy), p49 (copy), add (copy), fresh (copy), v62 (copy), t1 (copy), between (copy), pick (copy)
        if not (#v62 > 0) then
            return
        end

        local v63 = pick(p46, (fresh(v62)))
        local v64 = (p49.BaitStock or {})[v63.Rarity] or t1.BaitStack

        add(v63, v63.Info.Price * (p49.BaitShare or t1.ShopShare), between(p46, v64))
    end

    local v65 = entries(Item.Potion.Items, "Potion", function(p57) -- line: 400
        -- upvalues: v55 (copy), t1 (copy)
        local v66 = t1.Unlocks.Potion[p57]

        return v66 ~= nil and v66 <= v55
    end)

    local function potion() -- line: 404
        -- upvalues: p46 (copy), p49 (copy), v56 (copy), add (copy), fresh (copy), v65 (copy), t1 (copy), between (copy), pick (copy)
        local v67 = pick(p46, (fresh(v65)))

        add(v67, p49.PotionPrices and p49.PotionPrices[v67.Name] or t1.Casts.Potion[v67.Name] * v56, between(p46, t1.PotionStock))
    end

    local Decor = p49.Decor
    local v69 = Decor and Decor.Names[p46:NextInteger(1, #Decor.Names)]
    local v70 = v69 and Item.Decoration.Items[v69]

    if v70 and p46:NextNumber() < Decor.Chance then
        add({
            Kind = "Decoration",
            Name = v69,
            Rarity = v70.Rarity or "Epic"
        }, Decor.Price or Decor.Casts * v56, between(p46, Decor.Stock))
    else
        bait()
    end

    local v72, v73, v74 = fishOffer(p42, p43, p46, p48.WorldNumber)

    if v72 then
        add(v72, v73, 1, {
            Size = v74
        })
    else
        bait()
    end

    potion()
    potion()

    local v75 = p46:NextNumber()
    local v76 = false

    for _, v77 in ipairs(t1.Jackpots(p42, p47)) do
        v75 -= v77.Row.Chance

        if v75 < 0 then
            local v78 = v77.Row.Type == "Pet" and (v77.Row.ShinyOnly == true or p46:NextNumber() < p42.Config.PetConfig.ShinyChance)
            local t12 = {
                Name = v77.Row.Name,
                Kind = v77.Row.Type,
                Rarity = v77.Info.Rarity
            }
            local v79 = v77.Row.Price or v77.Row.Casts * v56

            v76 = true
            add(t12, v79, 1, if v78 then {
                Shiny = true
            } else nil)
            break
        end
    end

    if not v76 then
        bait()
    end

    local Rare = p49.Rare
    local v80 = Rare and Item[Rare.Type] and Item[Rare.Type].Items[Rare.Name]

    if not v80 or not (p46:NextNumber() < Rare.Chance) then
        bait()

        return {
            Visit = p45,
            Tier = v55,
            Offers = t6
        }
    end

    add({
        Name = Rare.Name,
        Kind = Rare.Type,
        Rarity = v80.Rarity
    }, Rare.Price or Rare.Casts * v56, 1)

    return {
        Visit = p45,
        Tier = v55,
        Offers = t6
    }
end

local function ownsPet(p58, p59, p60) -- line: 455
    local _pairs = pairs
    local Inventory = p58.Inventory

    for _, v82 in _pairs(type(Inventory) == "table" and p58.Inventory or {}) do
        if type(v82) == "table" and v82.Type == "Pet" and v82.Name == p59 and (type(v82.Data) == "table" and v82.Data.Shiny == true) == p60 then
            return true
        end
    end

    return false
end

local function potionScale(p61, p62, p63) -- line: 465
    local PotionScale = p63.PotionScale
    local v83 = type(p62.IceFishing) == "table" and p62.IceFishing.Unlocked

    if type(PotionScale) ~= "table" or type(v83) ~= "table" then
        return 1
    end

    local IceFishingConfig = p61.Config.IceFishingConfig
    local n4 = 1

    for v84, v85 in ipairs(IceFishingConfig.Stages) do
        if v84 <= IceFishingConfig.ReleasedStages and v83[v85.Key] then
            n4 = v84
        end
    end

    return PotionScale[math.min(n4, #PotionScale)] or 1
end

local function rollShards(p64, p65, p66, p67, p68) -- line: 481
    -- upvalues: t1 (copy), ownsPet (copy), potionScale (copy)
    local Item = p64.Content.Item
    local t14 = {}

    local function add(p69, p70, p71, p72, p73, p74, p75) -- line: 485
        -- upvalues: p68 (copy), t14 (copy)
        table.insert(t14, {
            Type = p69,
            Name = p70,
            Rarity = p71,
            Price = p72,
            Stock = p73,
            Currency = p68.Currency,
            Instant = if p74 then true else nil,
            Shiny = if p75 then true else nil
        })
    end

    for _, v87 in ipairs(p68.Skins or {}) do
        local v88 = Item.Skin.Items[v87.Name]

        if v88 and Item.Skin:RoomFor(p65, v87.Name) > 0 then
            table.insert(t14, {
                Type = "Skin",
                Stock = 1,
                Instant = nil,
                Shiny = nil,
                Name = v87.Name,
                Rarity = v88.Rarity,
                Price = v87.Price,
                Currency = p68.Currency
            })
        end
    end

    local v89 = p67:NextNumber()

    for _, v90 in ipairs(p68.Jackpots or {}) do
        local Category = Item:GetCategory(v90.Type)
        local v91 = Category and Category.Items[v90.Name]

        if v91 then
            v89 -= v90.Chance

            if v89 < 0 then
                local v92 = v90.Type == "Pet" and p67:NextNumber() < p64.Config.PetConfig.ShinyChance

                if not (if v90.Type == "Pet" then ownsPet(p65, v90.Name, v92) else Item.Skin:CountOf(type(p65.Skins) == "table" and p65.Skins[v90.Name] or nil) > 0) and #t14 < 6 then
                    table.insert(t14, {
                        Stock = 1,
                        Instant = nil,
                        Type = v90.Type,
                        Name = v90.Name,
                        Rarity = v91.Rarity,
                        Price = v90.Price,
                        Currency = p68.Currency,
                        Shiny = if v92 then true else nil
                    })
                end

                break
            end
        end
    end

    local Decor = p68.Decor
    local v94 = Decor and Decor.Names[p67:NextInteger(1, #Decor.Names)]
    local v95 = v94 and Item.Decoration.Items[v94]

    if v95 and p67:NextNumber() < Decor.Chance and #t14 < 6 then
        local v96 = v95.Rarity or "Epic"
        local Price, Stock = Decor.Price, Decor.Stock
        local v97, v98, v99 = p67:NextInteger(Stock[1], Stock[2])

        table.insert(t14, {
            Type = "Decoration",
            Name = v94,
            Rarity = v96,
            Price = Price,
            Stock = v97,
            Currency = p68.Currency,
            Instant = if v98 then true else nil,
            Shiny = if v99 then true else nil
        })
    end

    local v100 = t1.TierFor(p64, p65.Level)
    local v101 = p67:NextNumber()

    for _, v102 in ipairs(p68.Specials or {}) do
        local Category = Item:GetCategory(v102.Type)

        if Category then
            v101 -= v102.Chance

            if v101 < 0 then
                local v103 = v102.Name or v102.Names[p67:NextInteger(1, #v102.Names)]
                local v104 = Category.Items[v103]
                local v105 = if v102.Type == "Scroll" then t1.Unlocks.Scroll[v103] else nil

                if v104 and (v105 or 0) <= v100 and #t14 < 6 then
                    local Type = v102.Type
                    local Rarity = v104.Rarity
                    local Price = v102.Price
                    local v106 = 1

                    if v102.Stock then
                        local Stock = v102.Stock

                        v106 = p67:NextInteger(Stock[1], Stock[2])
                    end

                    table.insert(t14, {
                        Instant = nil,
                        Shiny = nil,
                        Type = Type,
                        Name = v103,
                        Rarity = Rarity,
                        Price = Price,
                        Stock = v106,
                        Currency = p68.Currency
                    })
                end

                break
            end
        end
    end

    local Rare = p68.Rare
    local v107 = Rare and Item[Rare.Type] and Item[Rare.Type].Items[Rare.Name]
    local v108 = v107 ~= nil and p67:NextNumber() < Rare.Chance
    local t20 = {}

    for v109 in pairs(p68.PotionPrices) do
        if Item.Potion.Items[v109] then
            table.insert(t20, v109)
        end
    end

    table.sort(t20)

    local v110 = 6 - #t14 - (if v108 then 1 else 0)
    local v111 = potionScale(p64, p65, p68)

    for _ = 1, math.min(p68.Potions, #t20, v110) do
        local v113 = table.remove(t20, p67:NextInteger(1, #t20))
        local v114 = p68.PotionPrices[v113]

        if v111 ~= 1 then
            v114 = math.round(v114 * v111 / 50) * 50
        end

        local Rarity = Item.Potion.Items[v113].Rarity
        local PotionStock = p68.PotionStock
        local v116, v117, v118 = p67:NextInteger(PotionStock[1], PotionStock[2])

        table.insert(t14, {
            Type = "Potion",
            Name = v113,
            Rarity = Rarity,
            Price = v114,
            Stock = v116,
            Currency = p68.Currency,
            Instant = if v117 then true else nil,
            Shiny = if v118 then true else nil
        })
    end

    if v108 then
        table.insert(t14, {
            Stock = 1,
            Instant = nil,
            Shiny = nil,
            Type = Rare.Type,
            Name = Rare.Name,
            Rarity = v107.Rarity,
            Price = Rare.Price,
            Currency = p68.Currency
        })
    end

    return {
        Visit = p66,
        Tier = v100,
        Offers = t14
    }
end

function t1.Roll(p76, p77, p78, p79, p80, p81) -- line: 570
    -- upvalues: t1 (copy), between (copy), entries (copy), pick (copy), keyOwned (copy), fragmentCount (copy), bestCoinsPerCast (copy), fishOffer (copy), rollEvent (copy), rollShards (copy)
    local v119 = p80 or Random.new()
    local v120 = p81 and t1.AlwaysOpen[p81] and p76.Config.WorldsConfig.Get(p81)
    local v121 = p81 and t1.EventStock[p81]

    if v120 and v121 then
        if v121.Currency ~= nil and v121.Currency == p76.Config.IceFishingConfig.Currency then
            return (rollShards(p76, p78, p79, v119, v121))
        end

        if v120.Currency == p76.Config.CandyConfig.Currency then
            return (rollEvent(p76, p77, p78, p79, v119, p81, v120, v121))
        end
    end

    local Item = p76.Content.Item
    local v122 = t1.TierFor(p76, p78.Level)
    local v123 = t1.Tiers[v122]
    local v124 = if type(p78.UnlockedWorlds) == "table" then p78.UnlockedWorlds else {}
    local v125 = p76.Config.WorldsConfig.BestFishingWorld(p78)
    local v126 = v125.WorldNumber or 1
    local v127 = if v120 then v120.WorldNumber else v126
    local v128 = bestCoinsPerCast(p76, p78)
    local UpgradesConfig = p76.Config.UpgradesConfig
    local v130 = math.max(UpgradesConfig.CapacityValue(UpgradesConfig.LevelOf(p78, "Capacity", v126), v125.UpgradeEffect or 1, v126), 1)
    local v131 = v124.Pond == true
    local t23 = {}
    local t24 = {}

    local function coins(p82) -- line: 594
        -- upvalues: v128 (copy)
        return (math.max(1, (math.floor(p82 * v128 + 0.5))))
    end

    local function shopPrice(p83) -- line: 598
        -- upvalues: t1 (copy)
        return (math.max(1, (math.floor((p83.Price or 0) * t1.ShopShare + 0.5))))
    end

    local function add(p84, p85, p86, p87) -- line: 602
        -- upvalues: t23 (copy), t24 (copy)
        t24[p84.Name] = true

        local t25 = {
            Type = p84.Kind,
            Name = p84.Name,
            Rarity = p84.Rarity,
            Price = p85,
            Stock = p86
        }

        for v136, v137 in pairs(p87 or {}) do
            t25[v136] = v137
        end

        table.insert(t23, t25)
    end

    local function fresh(p88) -- line: 611
        -- upvalues: t24 (copy)
        local t26 = {}

        for _, v138 in ipairs(p88) do
            if not t24[v138.Name] then
                table.insert(t26, v138)
            end
        end

        if #t26 > 0 then
            return t26
        end

        return p88
    end

    local function window(p89, p90, p91) -- line: 621
        -- upvalues: p76 (copy), t1 (copy), entries (copy)
        local v139 = table.find(t1.RarityOrder, p91) or 0

        return (entries(p89, p90, function(p92, p93) -- line: 623
            -- upvalues: v139 (copy), p76 (copy), t1 (copy)
            local Rarity = p93.Rarity
            local v140 = table.find(t1.RarityOrder, Rarity) or 0

            if (p93.Price or 0) > 0 and v140 <= v139 and v139 - 2 <= v140 then
                return not p76.Config.EventGearConfig.SetOf(p92)
            end

            return false
        end))
    end

    local v141 = if (p78.Level or 1) < t1.StarterBait.Level then t1.StarterBait.Rarity else v123.Bait
    local Items = Item.Bait.Items
    local v142 = table.find(t1.RarityOrder, v141) or 0
    local v143 = entries(Items, "Bait", function(p94, p95) -- line: 623
        -- upvalues: p76 (copy), v142 (copy), t1 (copy)
        local Rarity = p95.Rarity
        local v144 = table.find(t1.RarityOrder, Rarity) or 0

        if (p95.Price or 0) > 0 and v144 <= v142 and v142 - 2 <= v144 then
            return not p76.Config.EventGearConfig.SetOf(p94)
        end

        return false
    end)
    local Items2 = Item.Food.Items
    local Food = v123.Food
    local v145 = table.find(t1.RarityOrder, Food) or 0
    local v146 = entries(Items2, "Food", function(p96, p97) -- line: 623
        -- upvalues: p76 (copy), v145 (copy), t1 (copy)
        local Rarity = p97.Rarity
        local v147 = table.find(t1.RarityOrder, Rarity) or 0

        if (p97.Price or 0) > 0 and v147 <= v145 and v145 - 2 <= v147 then
            return not p76.Config.EventGearConfig.SetOf(p96)
        end

        return false
    end)

    local function supply(p98) -- line: 633
        -- upvalues: add (copy), fresh (copy), v143 (copy), v146 (copy), v119 (copy), t1 (copy), between (copy), pick (copy)
        if p98 == "Food" then
            local v148 = pick(v119, (fresh(v146)))

            add(v148, math.max(1, (math.floor((v148.Info.Price or 0) * t1.ShopShare + 0.5))), between(v119, t1.FoodStack))
        else
            local v151 = pick(v119, (fresh(v143)))

            add(v151, math.max(1, (math.floor((v151.Info.Price or 0) * t1.ShopShare + 0.5))), between(v119, t1.BaitStack))
        end
    end

    local v154 = entries(Item.Potion.Items, "Potion", function(p99) -- line: 643
        -- upvalues: v122 (copy), t1 (copy)
        local v155 = t1.Unlocks.Potion[p99]

        return v155 ~= nil and v155 <= v122
    end)

    local function potion() -- line: 648
        -- upvalues: v128 (copy), add (copy), fresh (copy), v154 (copy), v119 (copy), t1 (copy), between (copy), pick (copy)
        local v156 = pick(v119, (fresh(v154)))

        add(v156, math.max(1, (math.floor(t1.Casts.Potion[v156.Name] * v128 + 0.5))), between(v119, t1.PotionStock))
    end

    local v159 = pick(v119, (fresh(v143)))

    add(v159, math.max(1, (math.floor((v159.Info.Price or 0) * t1.ShopShare + 0.5))), between(v119, t1.BaitStack))

    local v162, v163, v164

    if v119:NextNumber() < t1.FishChance then
        v162, v163, v164 = fishOffer(p76, p77, v119, v127)
    else
        v163 = 0
    end

    if v162 then
        add(v162, v163, 1, {
            Size = v164
        })
    else
        supply(v131 and "Food" or "Bait")
    end

    local v165 = pick(v119, (fresh(v154)))

    add(v165, math.max(1, (math.floor(t1.Casts.Potion[v165.Name] * v128 + 0.5))), between(v119, t1.PotionStock))

    local function worldUnlocked(p100) -- line: 667
        -- upvalues: p76 (copy), v124 (copy)
        for v168, v169 in pairs(p76.Config.WorldsConfig.Worlds) do
            if v169.WorldNumber == p100 and not v169.Event and v124[v168] == true then
                return true
            end
        end

        return false
    end

    local v170 = entries(Item.Egg.Items, "Egg", function(p101, p102) -- line: 675
        -- upvalues: v122 (copy), v126 (copy), worldUnlocked (copy), t1 (copy)
        if t1.Casts.Egg[p101] ~= nil and type(p102.World) == "number" and not (p102.World < v126 - 1) then
            local v171 = p102.World <= v122 or p102.World > #t1.Tiers and worldUnlocked(p102.World)

            return v171
        end

        return false
    end)
    local _ipairs = ipairs
    local Items5 = Item.Cage.Items

    for _, v173 in _ipairs((entries(Items5, "Cage", function(p103) -- line: 681
            -- upvalues: v122 (copy), t1 (copy)
            local v172 = t1.Unlocks.Cage[p103]

            return v172 ~= nil and v172 <= v122
        end))) do
        table.insert(v170, v173)
    end

    local v174 = pick(v119, v170)

    if v174.Kind == "Egg" then
        add(v174, math.max(1, (math.floor(t1.Casts.Egg[v174.Name] * v128 + 0.5))), between(v119, t1.EggStock))
    else
        local v177 = v174.Info.FishCount or { 1, 1 }
        local v180 = math.max(1, (math.floor((v177[1] + v177[2]) / 2 / v130 * t1.CageCasts * v128 + 0.5)))
        local Rarity = v174.Rarity
        local v181 = t1.Stock[Rarity or ""]

        add(v174, v180, if v181 then v119:NextInteger(v181[1], v181[2]) else 1)
    end

    if #v123.Chests == 0 then
        local v183 = pick(v119, (fresh(v154)))

        add(v183, math.max(1, (math.floor(t1.Casts.Potion[v183.Name] * v128 + 0.5))), between(v119, t1.PotionStock))
    else
        local v186 = pick(v119, (entries(Item.Chest.Items, "Chest", function(p104) -- line: 699
            -- upvalues: v123 (copy)
            return table.find(v123.Chests, p104) ~= nil
        end)))

        add(v186, math.max(1, (math.floor(t1.Casts.Chest[v186.Name] * v128 + 0.5))), 1)
    end

    local v189 = entries(Item.Key.Items, "Key", function(p105, p106) -- line: 705
        -- upvalues: p78 (copy), v124 (copy), t1 (copy), keyOwned (copy), fragmentCount (copy)
        if p106.Kind == "Fragment" and t1.Casts.Key[p105] ~= nil and v124["World " .. tostring(p106.World)] == true then
            return not keyOwned(p78, p106.MergesInto) and fragmentCount(p78, p105) < (p106.Needed or 10)
        end

        return false
    end)

    if #v189 > 0 and v119:NextNumber() < t1.FragmentChance then
        local v190 = v189[v119:NextInteger(1, #v189)]

        add(v190, math.max(1, (math.floor(t1.Casts.Key[v190.Name] * v128 + 0.5))), 1)
    elseif v119:NextNumber() < t1.SpecialChance then
        local v193 = pick(v119, (entries(Item.Scroll.Items, "Scroll", function(p107) -- line: 713
            -- upvalues: v122 (copy), t1 (copy)
            local v194 = t1.Unlocks.Scroll[p107]

            return v194 ~= nil and v194 <= v122
        end)))

        add(v193, math.max(1, (math.floor(t1.Casts.Scroll[v193.Name] * v128 + 0.5))), 1)
    else
        supply(v131 and v119:NextNumber() < 0.5 and "Food" or "Bait")
    end

    return {
        Visit = p79,
        Tier = v122,
        Offers = t23
    }
end

function t1.Ensure(p108, p109, p110, p111, p112) -- line: 725
    -- upvalues: t1 (copy)
    local v197 = p112 or t1.World
    local Merchants = p110.Merchants
    local v198

    if type(Merchants) == "table" then
        v198 = false
    else
        Merchants = {}
        v198 = true
        p110.Merchants = Merchants
    end

    local v199 = Merchants[v197]

    if type(v199) == "table" and v199.Visit == p111 then
        return v199, false, v198
    end

    local v200 = t1.Roll(p108, p109, p110, p111, nil, p112)

    Merchants[v197] = v200

    return v200, true, v198
end

return t1
