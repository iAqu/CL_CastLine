-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    MaxEquipped = 1,
    ExtraSlotPass = "+1 Pet Equip"
}

function t1.MaxEquippedFor(p1) -- line: 11
    -- upvalues: t1 (copy)
    local v1 = type(p1) == "table" and p1.Gamepasses
    local v2 = type(v1) == "table" and v1[t1.ExtraSlotPass] == true

    return t1.MaxEquipped + (if v2 then 1 else 0)
end

t1.MaxPondPets = 10
t1.Pond = {
    Center = Vector3.new(-1313, 0, 56),
    Area = "PetArea",
    WalkSpeed = 3.5,
    MinStep = 4,
    MaxStep = 16,
    PauseMin = 2,
    PauseMax = 6,
    Margin = 1,
    Spacing = 1,
    JoinGap = 1.5,
    MaxDetour = 1.3,
    Candidates = 12,
    Forward = 1,
    CrossBonus = 0.6,
    Wobble = 0.8
}
t1.Follow = {
    MaxSize = 12,
    LevelGrow = 0.5,
    SideGap = 1.5,
    BackGap = 1.5,
    SizeShare = 0.6,
    FollowTime = 0.18,
    TurnSpeed = 8,
    WalkAbove = 1.5,
    IdleBelow = 0.6,
    StrideSpeed = 12,
    WalkRateMin = 0.6,
    WalkRateMax = 1.8,
    IdleLookAtOwner = 0.35,
    JumpReach = 12,
    SnapDistance = 60,
    MaxDrop = 4,
    MaxRise = 3,
    FarDistance = 200,
    FarRate = 30,
    SizeByRarity = {
        Common = 3,
        Uncommon = 3,
        Rare = 3.25,
        Epic = 3.5,
        Legendary = 3.75,
        Mythic = 7,
        Secret = 4,
        Exclusive = 3.75
    },
    SizeByPet = {
        ["Inferno Dragon"] = 12,
        ["T-Rex"] = 12,
        Brachiosaurus = 7,
        Ankylosaurus = 5.5,
        ["Magma Dimetrodon"] = 4.5,
        Cerberus = 7,
        Bat = 3.75,
        Elephant = 4.5,
        Giraffe = 4.5,
        Triceratops = 4.5,
        ["Polar Bear"] = 4,
        Gorilla = 4,
        Cobra = 4,
        Lizard = 4.5,
        Chicken = 2.5,
        Cow = 4,
        Simurgh = 5,
        Mammoth = 5.5,
        ["Drumstick Dragon"] = 12,
        ["Lava Pie Tortoise"] = 6,
        ["Cranberry Jelly"] = 4,
        ["Gravy Toad"] = 4,
        ["Pilgrim Bear"] = 4.5,
        ["Corn Scorpion"] = 5.5
    },
    SizeShareByPet = {
        ["T-Rex"] = 1,
        Brachiosaurus = 1,
        Ankylosaurus = 1
    }
}
t1.ShinyChance = 0.05
t1.Eggs = {
    {
        Name = "Default",
        DisplayName = "Beach Egg",
        Model = "Starfish Egg",
        Icon = 86830140078718,
        Rarity = "Common",
        World = 1,
        OneIn = 100,
        GrowTime = 60,
        Odds = {
            Snail = 60,
            Bunny = 25,
            Cat = 10,
            Capybara = 4,
            ["Golden Retriever"] = 1
        }
    },
    {
        Name = "Forest",
        DisplayName = "Forest Egg",
        Model = "Owl Egg",
        Icon = 129119999843021,
        Rarity = "Uncommon",
        World = 1,
        OneIn = 250,
        GrowTime = 180,
        Odds = {
            Chicken = 50,
            Goat = 30,
            Parrot = 13,
            Owl = 5,
            Wolf = 2
        }
    },
    {
        Name = "Safari",
        DisplayName = "Safari Egg",
        Model = "Elephant Egg",
        Icon = 81450932033048,
        Rarity = "Rare",
        World = 2,
        OneIn = 200,
        GrowTime = 300,
        Odds = {
            Pony = 45,
            Llama = 30,
            Zebra = 15,
            Kangaroo = 7,
            Lion = 3
        }
    },
    {
        Name = "Wild",
        DisplayName = "Wild Egg",
        Model = "Frost Egg",
        Icon = 84905951777564,
        Rarity = "Epic",
        World = 3,
        OneIn = 250,
        GrowTime = 600,
        Odds = {
            Bull = 40,
            Horse = 30,
            Giraffe = 18,
            ["Polar Bear"] = 9,
            Gorilla = 3
        }
    },
    {
        Name = "Primal",
        DisplayName = "Primal Egg",
        Model = "Lava Egg",
        Icon = 78807531869827,
        Rarity = "Legendary",
        World = 4,
        OneIn = 300,
        GrowTime = 900,
        Odds = {
            Ostrich = 35,
            Cobra = 30,
            Bear = 20,
            Elephant = 10,
            ["Saber-Toothed Tiger"] = 5
        }
    },
    {
        Name = "Jungle",
        DisplayName = "Jungle Egg",
        Model = "Jungle Egg",
        Icon = 95893627443065,
        Rarity = "Mythic",
        World = 7,
        OneIn = 350,
        GrowTime = 1200,
        Odds = {
            Snake = 35,
            Tiger = 30,
            Dimetrodon = 20,
            Triceratops = 10,
            ["Triple Cobra"] = 5
        }
    },
    {
        Name = "Tail Dragon",
        DisplayName = "Tail Dragon Egg",
        Model = "Tail Dragon Egg",
        Icon = 127898375585145,
        Rarity = "Mythic",
        Robux = true,
        OffSale = true,
        GrowTime = 10,
        Odds = {
            Koala = 50,
            ["Guinea Pig"] = 30,
            Lizard = 15,
            Kitsune = 4.5,
            ["Inferno Dragon"] = 0.5
        }
    },
    {
        Name = "Dino",
        DisplayName = "Dino Egg",
        Model = "Dino Egg",
        Icon = 88107321289864,
        CardIcon = 76256781805053,
        Rarity = "Mythic",
        Robux = true,
        GrowTime = 10,
        HeldSize = 2.6,
        HeldYaw = 180,
        EggSize = 5,
        Odds = {
            ["Golden Capybara"] = 50,
            ["Magma Dimetrodon"] = 30,
            Ankylosaurus = 15,
            Brachiosaurus = 4.5,
            ["T-Rex"] = 0.5
        }
    },
    {
        Name = "Roast Turkey",
        DisplayName = "Roast Turkey Egg",
        Model = "Roast Turkey Egg",
        Icon = 81512003114795,
        Rarity = "Mythic",
        Robux = true,
        Limited = true,
        ShopHolder = "RoastTurkeyEggs",
        GrowTime = 10,
        Odds = {
            ["Skillet Crab"] = 55,
            ["Gravy Toad"] = 30,
            ["Cranberry Jelly"] = 12,
            ["Lava Pie Tortoise"] = 2.7,
            ["Drumstick Dragon"] = 0.3
        }
    },
    {
        Name = "Caramel Apple",
        DisplayName = "Caramel Apple Egg",
        Model = "Caramel Apple Egg",
        Icon = 103533746376127,
        Rarity = "Legendary",
        AnyWorld = true,
        OneIn = 1000,
        GrowTime = 900,
        Odds = {
            ["Apple Pie Dino"] = 48.6,
            ["Autumn Rhino"] = 30,
            ["Feast Mimic"] = 20,
            ["Pilgrim Bear"] = 1,
            ["Corn Scorpion"] = 0.4
        }
    }
}
t1.Hatchery = {
    Slots = 5,
    Anchor = "EggHatchPart",
    EggSize = 4,
    HeldSize = 1.8,
    GrowFrom = 0.35,
    RevealTimeout = 60,
    PromptDistance = 8,
    SkipProduct = "Hatch Now!",
    SkipMinLeft = 30
}
t1.Levels = {
    Base = 60,
    Exponent = 1.5,
    ShinyExtraLevels = 5,
    CastXP = 10,
    OnlineXP = 6,
    OnlineXPFollower = 0,
    OnlineSeconds = 60,
    MergeKeep = 0.5,
    MergeShiny = 3,
    MaxLevel = {
        Common = 10,
        Uncommon = 15,
        Rare = 20,
        Epic = 25,
        Legendary = 30,
        Mythic = 40,
        Secret = 50,
        Exclusive = 30
    },
    MergeXP = {
        Common = 300,
        Uncommon = 600,
        Rare = 1200,
        Epic = 2500,
        Legendary = 5000,
        Mythic = 12000,
        Secret = 25000,
        Exclusive = 5000
    }
}
t1.Stars = {
    Max = 3,
    ExtraLevels = 5
}

function t1.StarsOf(p2) -- line: 320
    -- upvalues: t1 (copy)
    local v3 = type(p2) == "table" and p2.Data

    return (math.clamp(math.floor(type(v3) == "table" and tonumber(v3.Stars) or 0), 0, t1.Stars.Max))
end

t1.Animations = {
    Bear = {
        Idle = "rbxassetid://119112905430765",
        Walk = "rbxassetid://78557171070404"
    },
    Bull = {
        Idle = "rbxassetid://122113142524269",
        Walk = "rbxassetid://88487274550468"
    },
    Bunny = {
        Idle = "rbxassetid://113802762803233",
        Walk = "rbxassetid://70767135389579"
    },
    Capybara = {
        Idle = "rbxassetid://87204139374389",
        Walk = "rbxassetid://84990395465769"
    },
    Cat = {
        Idle = "rbxassetid://87077652580401",
        Walk = "rbxassetid://128800547067035"
    },
    Chicken = {
        Idle = "rbxassetid://89109152395747",
        Walk = "rbxassetid://122373327117115"
    },
    ["Inferno Dragon"] = {
        Idle = "rbxassetid://100270995049400",
        Walk = "rbxassetid://127351710322644"
    },
    Cobra = {
        Idle = "rbxassetid://120246114446826",
        Walk = "rbxassetid://109602500881413"
    },
    Elephant = {
        Idle = "rbxassetid://71941824842953",
        Walk = "rbxassetid://134746143127775"
    },
    Giraffe = {
        Idle = "rbxassetid://125526700683452",
        Walk = "rbxassetid://81531011990102"
    },
    Goat = {
        Idle = "rbxassetid://124605884543253",
        Walk = "rbxassetid://71892455444360"
    },
    ["Golden Retriever"] = {
        Idle = "rbxassetid://102161797680580",
        Walk = "rbxassetid://94129688151149"
    },
    Gorilla = {
        Idle = "rbxassetid://90629492198562",
        Walk = "rbxassetid://115098784501096"
    },
    ["Guinea Pig"] = {
        Idle = "rbxassetid://117834402226440",
        Walk = "rbxassetid://94906443974819"
    },
    Horse = {
        Idle = "rbxassetid://92370484621009",
        Walk = "rbxassetid://124176338940850"
    },
    Kangaroo = {
        Idle = "rbxassetid://71695204097852",
        Walk = "rbxassetid://91212371174012"
    },
    Kitsune = {
        Idle = "rbxassetid://115576355023709",
        Walk = "rbxassetid://70449921432203"
    },
    Koala = {
        Idle = "rbxassetid://95470520647228",
        Walk = "rbxassetid://112303575437535"
    },
    Lion = {
        Idle = "rbxassetid://132483538403530",
        Walk = "rbxassetid://126787517008279"
    },
    Lizard = {
        Idle = "rbxassetid://139437026782140",
        Walk = "rbxassetid://74912548603278"
    },
    Llama = {
        Idle = "rbxassetid://74489322184539",
        Walk = "rbxassetid://123852053325810"
    },
    Ostrich = {
        Idle = "rbxassetid://123492354652397",
        Walk = "rbxassetid://87966384793373"
    },
    Owl = {
        Idle = "rbxassetid://94487323386389",
        Walk = "rbxassetid://71313570548054"
    },
    Parrot = {
        Idle = "rbxassetid://102918092265155",
        Walk = "rbxassetid://122669759081602"
    },
    ["Polar Bear"] = {
        Idle = "rbxassetid://127548642094223",
        Walk = "rbxassetid://97109480403097"
    },
    Pony = {
        Idle = "rbxassetid://134322900745450",
        Walk = "rbxassetid://119407494804309"
    },
    ["Saber-Toothed Tiger"] = {
        Idle = "rbxassetid://115742678090854",
        Walk = "rbxassetid://74095167569588"
    },
    Snail = {
        Idle = "rbxassetid://81421596873337",
        Walk = "rbxassetid://99257272725797"
    },
    Wolf = {
        Idle = "rbxassetid://88732487845308",
        Walk = "rbxassetid://76576240905931"
    },
    Bat = {
        Idle = "rbxassetid://90068677867267",
        Walk = "rbxassetid://102759577377815"
    },
    Cerberus = {
        Idle = "rbxassetid://73162069496910",
        Walk = "rbxassetid://74320712955220"
    },
    Zebra = {
        Idle = "rbxassetid://72442870218220",
        Walk = "rbxassetid://89322866113221"
    },
    Snake = {
        Idle = "rbxassetid://109632395346048",
        Walk = "rbxassetid://118460969722742"
    },
    Tiger = {
        Idle = "rbxassetid://129332037094279",
        Walk = "rbxassetid://118265306569081"
    },
    Dimetrodon = {
        Idle = "rbxassetid://127106468350967",
        Walk = "rbxassetid://103100293470645"
    },
    Triceratops = {
        Idle = "rbxassetid://86798980957514",
        Walk = "rbxassetid://79377683521485"
    },
    ["Triple Cobra"] = {
        Idle = "rbxassetid://83132370919254",
        Walk = "rbxassetid://74385094892448"
    },
    ["Golden Capybara"] = {
        Idle = "rbxassetid://87204139374389",
        Walk = "rbxassetid://84990395465769"
    },
    ["Magma Dimetrodon"] = {
        Idle = "rbxassetid://127106468350967",
        Walk = "rbxassetid://103100293470645"
    },
    Ankylosaurus = {
        Idle = "rbxassetid://73434286491518",
        Walk = "rbxassetid://80043713901267"
    },
    Brachiosaurus = {
        Idle = "rbxassetid://134865745052705",
        Walk = "rbxassetid://89050613637258"
    },
    ["T-Rex"] = {
        Idle = "rbxassetid://110261407632178",
        Walk = "rbxassetid://116880355670807"
    },
    Cow = {
        Idle = "rbxassetid://88062374795896",
        Walk = "rbxassetid://111400926438380"
    },
    Mammoth = {
        Idle = "rbxassetid://138360407328898",
        Walk = "rbxassetid://137949898988946"
    },
    Simurgh = {
        Idle = "rbxassetid://78672333079314",
        Walk = "rbxassetid://91189622476740"
    },
    ["Skillet Crab"] = {
        Idle = "rbxassetid://118279919727364",
        Walk = "rbxassetid://135886459081427"
    },
    ["Gravy Toad"] = {
        Idle = "rbxassetid://129437350916080",
        Walk = "rbxassetid://94113266688413"
    },
    ["Cranberry Jelly"] = {
        Idle = "rbxassetid://109452139890280",
        Walk = "rbxassetid://72641868425254"
    },
    ["Lava Pie Tortoise"] = {
        Idle = "rbxassetid://128212610169782",
        Walk = "rbxassetid://77139683541355"
    },
    ["Drumstick Dragon"] = {
        Idle = "rbxassetid://138743528121593",
        Walk = "rbxassetid://71825522461916"
    },
    ["Apple Pie Dino"] = {
        Idle = "rbxassetid://107244162526430",
        Walk = "rbxassetid://130047394963790"
    },
    ["Autumn Rhino"] = {
        Idle = "rbxassetid://86454086201162",
        Walk = "rbxassetid://100740969211666"
    },
    ["Feast Mimic"] = {
        Idle = "rbxassetid://80574384819247",
        Walk = "rbxassetid://74134556648493"
    },
    ["Pilgrim Bear"] = {
        Idle = "rbxassetid://118372646509578",
        Walk = "rbxassetid://131109380539583"
    },
    ["Corn Scorpion"] = {
        Idle = "rbxassetid://122191351915382",
        Walk = "rbxassetid://107609125559921"
    }
}

function t1.SizeOf(p3, p4) -- line: 390
    -- upvalues: t1 (copy)
    local Follow = t1.Follow

    return math.min(Follow.SizeByPet[p3.Name] or Follow.SizeByRarity[p3.Rarity] or Follow.SizeByRarity.Common, Follow.MaxSize) * t1.LevelScale(p3, p4)
end

function t1.LevelScale(p5, p6) -- line: 397
    -- upvalues: t1 (copy)
    local v7 = t1.MaxLevel(p5, false)

    if not p6 or v7 <= 1 then
        return 1
    end

    return 1 + t1.Follow.LevelGrow * math.clamp((p6 - 1) / (v7 - 1), 0, 1)
end

function t1.MaxLevel(p7, p8, p9) -- line: 405
    -- upvalues: t1 (copy)
    local Levels = t1.Levels

    return (p7 and Levels.MaxLevel[p7.Rarity] or Levels.MaxLevel.Common) + (if p8 then Levels.ShinyExtraLevels else 0) + (p9 or 0) * t1.Stars.ExtraLevels
end

function t1.XPToNext(p10) -- line: 411
    -- upvalues: t1 (copy)
    local Levels = t1.Levels

    return (math.max(1, (math.floor(Levels.Base * p10 ^ Levels.Exponent + 0.5))))
end

function t1.LevelOf(p11) -- line: 417
    local v11 = type(p11) == "table" and p11.Data

    if type(v11) ~= "table" then
        return 1, 0
    end

    return math.max(1, (math.floor(tonumber(v11.Level) or 1))), (math.max(0, tonumber(v11.XP) or 0))
end

function t1.AddXP(p12, p13, p14, p15) -- line: 427
    -- upvalues: t1 (copy)
    if p15 <= p12 then
        return p15, 0, 0
    end

    local v16 = p12
    local v17 = p13 + p14

    while v16 < p15 and t1.XPToNext(v16) <= v17 do
        v17 -= t1.XPToNext(v16)
        v16 += 1
    end

    if p15 <= v16 then
        return p15, 0, p14 - v17
    end

    return v16, v17, p14
end

function t1.TotalXP(p16, p17) -- line: 443
    -- upvalues: t1 (copy)
    local v18 = p16 - 1
    local v19 = p17

    for i = 1, v18 do
        v19 += t1.XPToNext(i)
    end

    return v19
end

function t1.MergeLevel(p18, p19, p20) -- line: 452
    -- upvalues: t1 (copy)
    local v20, v21 = t1.LevelOf(p18)
    local v22, v23 = t1.LevelOf(p19)
    local v24, v25 = t1.AddXP(1, 0, t1.TotalXP(v20, v21) + t1.TotalXP(v22, v23), p20)

    return v24, v25
end

function t1.Progress(p21, p22, p23) -- line: 460
    -- upvalues: t1 (copy)
    if p23 <= p21 then
        return 1
    end

    return math.floor(p22 / t1.XPToNext(p21) * 100) / 100
end

function t1.GetEgg(p24) -- line: 467
    -- upvalues: t1 (copy)
    for _, v27 in ipairs(t1.Eggs) do
        if v27.Name == p24 then
            return v27
        end
    end

    return nil
end

function t1.CurrentExclusiveEgg() -- line: 479
    -- upvalues: t1 (copy)
    local v28

    for _, v29 in ipairs(t1.Eggs) do
        if v29.Robux and not (v29.OffSale or v29.Limited) then
            v28 = v29
        end
    end

    return v28
end

function t1.ItemName(p25) -- line: 490
    return p25.Name .. " Egg"
end

function t1.GrowTime(p26) -- line: 494
    return p26 and p26.GrowTime or 60
end

function t1.EggOfItem(p27) -- line: 498
    -- upvalues: t1 (copy)
    for _, v30 in ipairs(t1.Eggs) do
        if t1.ItemName(v30) == p27 then
            return v30
        end
    end

    return nil
end

function t1.LuckyOdds(p28, p29) -- line: 511
    local t2 = {}

    for v31, v32 in pairs(p28.Odds) do
        table.insert(t2, {
            v31,
            v32
        })
    end

    table.sort(t2, function(p30, p31) -- line: 516
        if p30[2] == p31[2] then
            return p30[1] < p31[1]
        end

        return p30[2] > p31[2]
    end)

    local t4 = {}
    local v34 = math.max(#t2 - 1, 1)

    for v35, v36 in ipairs(t2) do
        t4[v36[1]] = v36[2] * p29 ^ ((v35 - 1) / v34)
    end

    return t4
end

function t1.Roll(p32, p33, p34) -- line: 533
    -- upvalues: t1 (copy)
    p33 = p33 or math.random

    local v38 = if not (p34 and p34 > 1) then p32.Odds else t1.LuckyOdds(p32, p34)
    local n1 = 0

    for _, v39 in pairs(v38) do
        n1 += v39
    end

    local v40 = nil
    local v41 = p33() * n1

    for v42, v43 in pairs(v38) do
        v41 -= v43

        if v41 < 0 then
            v40 = v42
            break
        end

        v40 = v42
    end

    return v40, p33() < math.min((p32.ShinyChance or t1.ShinyChance) * math.max(p34 or 1, 1), 1)
end

return t1
