-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local IndexRewardsConfig = require(script.Parent.IndexRewardsConfig)
local HarpoonConfig = require(script.Parent.HarpoonConfig)
local AchievementConfig = require(script.Parent.AchievementConfig)
local t1 = {
    RANK_PREFIX_UPTO = 3
}

local function stats(p1) -- line: 13
    return p1 and p1.Stats or {}
end

local function stat(p2, p3) -- line: 17
    return function(p4) -- line: 18
        -- upvalues: p2 (copy), p3 (copy)
        return ((p4 and p4.Stats or {})[p2] or 0) >= p3
    end
end

local function record(p5, p6, p7) -- line: 23
    return function(p8) -- line: 24
        -- upvalues: p5 (copy), p6 (copy), p7 (copy)
        local v1 = (p8 and p8.Stats or {})[p5]

        if type(v1) == "table" then
            return (v1[p6] or 0) >= p7
        end

        return false
    end
end

local function caughtRarity(p9, p10) -- line: 30
    return function(p11) -- line: 31
        -- upvalues: p9 (copy), p10 (copy)
        return (((p11 and p11.Stats or {}).Rarities or {})[p9] or 0) >= (p10 or 1)
    end
end

local function mutation(p12, p13) -- line: 36
    return function(p14) -- line: 37
        -- upvalues: p12 (copy), p13 (copy)
        return (((p14 and p14.Stats or {}).Mutations or {})[p12] or 0) >= p13
    end
end

local function joinedBefore(p15) -- line: 42
    return function(p16) -- line: 43
        -- upvalues: p15 (copy)
        local v2 = (p16 and p16.Stats or {}).FirstJoin or 0

        if v2 > 0 then
            return v2 < p15
        end

        return false
    end
end

local function board(p17, p18) -- line: 49
    -- upvalues: t1 (copy)
    return function(p19) -- line: 50
        -- upvalues: p17 (copy), p18 (copy), t1 (copy)
        local v3 = t1.Rank(p17, p19)

        return v3 ~= nil and v3 <= p18
    end
end

local function discovered(p20) -- line: 56
    -- upvalues: IndexRewardsConfig (copy)
    return function(p21) -- line: 57
        -- upvalues: p20 (copy), IndexRewardsConfig (copy)
        return IndexRewardsConfig.Discovered(p21) >= p20
    end
end

local v4

local function ownsRarity(p22) -- line: 69
    -- upvalues: ReplicatedStorage (copy), v4 (ref)
    return function(p23) -- line: 70
        -- upvalues: p22 (copy), ReplicatedStorage (copy), v4 (ref)
        if type(p23) ~= "table" then
            return false
        end

        v4 = v4 or require(ReplicatedStorage.Shared.Content.Item.Fish).Items

        local function isRarity(p24) -- line: 77
            -- upvalues: p22 (copy), v4 (ref)
            local v5 = type(p24) == "string" and v4[p24]

            if v5 == nil or v5 == false then
                return false
            end

            return v5.Rarity == p22
        end

        for v6 in pairs(p23.Index and p23.Index.Fish or {}) do
            local v7 = type(v6) == "string" and v4[v6]

            if v7 ~= nil and v7 ~= false and v7.Rarity == p22 then
                return true
            end
        end

        for _, v8 in pairs(p23.Inventory or {}) do
            if type(v8) == "table" and v8.Type == "Fish" then
                local Name = v8.Name
                local v9 = type(Name) == "string" and v4[Name]

                if v9 ~= nil and v9 ~= false and v9.Rarity == p22 then
                    return true
                end
            end
        end

        for _, v10 in pairs(p23.Pond and p23.Pond.Fish or {}) do
            if type(v10) == "table" then
                local Name = v10.Name
                local v11 = type(Name) == "string" and v4[Name]

                if v11 ~= nil and v11 ~= false and v11.Rarity == p22 then
                    return true
                end
            end
        end

        for _, v12 in pairs(p23.Vault and p23.Vault.Fish or {}) do
            if type(v12) == "table" then
                local Name = v12.Name
                local v13 = type(Name) == "string" and v4[Name]

                if v13 ~= nil and v13 ~= false and v13.Rarity == p22 then
                    return true
                end
            end
        end

        return false
    end
end

local function crackedSecretCode(p25) -- line: 107
    return p25 ~= nil and p25.SecretCodeRedeemed == true
end

local function claimedHollowLegend(p26) -- line: 113
    local v14 = p26 ~= nil and p26.HollowRewards

    if type(v14) == "table" then
        return v14["11"] == true
    end

    return false
end

local function claimedIceLegend(p27) -- line: 118
    local v15 = p27 ~= nil and p27.IceRewards

    if type(v15) == "table" then
        return v15["11"] == true
    end

    return false
end

local function soulDiver(p28) -- line: 125
    -- upvalues: HarpoonConfig (copy)
    local v16 = p28 and p28.Index and p28.Index.Fish

    if type(v16) ~= "table" then
        return false
    end

    local n1 = 0

    for v17 in pairs(HarpoonConfig.Fish) do
        if type(v16[v17]) == "table" then
            n1 += 1
        end
    end

    return n1 >= 15
end

local t2 = { "Frostshell Ammonite", "Woolly Pufferfish", "Tundra Trilobite", "Mammoth Grouper", "Sabertooth Barracuda", "Frozen Sawjaw", "Glacier Tyrant", "The Aurora Elder" }

local function caughtAllThawed(p29) -- line: 152
    -- upvalues: t2 (copy)
    local v19 = p29 and p29.Index and p29.Index.Fish

    if type(v19) ~= "table" then
        return false
    end

    for _, v20 in ipairs(t2) do
        local v21 = v19[v20]

        if type(v21) ~= "table" or (v21.Count or 0) < 1 then
            return false
        end
    end

    return true
end

local function mutated(p30) -- line: 166
    return function(p31) -- line: 167
        -- upvalues: p30 (copy)
        local n2 = 0

        for _, v22 in pairs((p31 and p31.Stats or {}).Mutations or {}) do
            n2 += v22
        end

        return p30 <= n2
    end
end

local function holdsGroupRank(p32) -- line: 177
    return function(p33) -- line: 178
        -- upvalues: p32 (copy)
        return p33 ~= nil and p33.GroupRank == p32
    end
end

local function ownsGamepass(p34) -- line: 183
    return function(p35) -- line: 184
        -- upvalues: p34 (copy)
        local v23 = p35 and p35.Gamepasses

        if type(v23) == "table" then
            return v23[p34] == true
        end

        return false
    end
end

local v24 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(213, 174, 56)),
    ColorSequenceKeypoint.new(0.24, Color3.fromRGB(213, 174, 56)),
    ColorSequenceKeypoint.new(0.38, Color3.fromRGB(199, 152, 12)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 236, 129)),
    ColorSequenceKeypoint.new(0.62, Color3.fromRGB(199, 152, 12)),
    ColorSequenceKeypoint.new(0.76, Color3.fromRGB(213, 174, 56)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(213, 174, 56))
})
local v25 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.25, Color3.fromRGB(137, 207, 240)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.75, Color3.fromRGB(137, 207, 240)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
})
local v26 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 255, 150)),
    ColorSequenceKeypoint.new(0.35, Color3.fromRGB(170, 255, 210)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.65, Color3.fromRGB(170, 255, 210)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(60, 255, 150))
})
local v27 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 130, 30)),
    ColorSequenceKeypoint.new(0.35, Color3.fromRGB(255, 190, 110)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(190, 110, 255)),
    ColorSequenceKeypoint.new(0.65, Color3.fromRGB(255, 190, 110)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 130, 30))
})
local v28 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 220, 170)),
    ColorSequenceKeypoint.new(0.35, Color3.fromRGB(170, 255, 220)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 170, 70)),
    ColorSequenceKeypoint.new(0.65, Color3.fromRGB(170, 255, 220)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(80, 220, 170))
})
local v29 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(120, 200, 255)),
    ColorSequenceKeypoint.new(0.35, Color3.fromRGB(200, 240, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.65, Color3.fromRGB(200, 240, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 200, 255))
})
local v30 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(190, 90, 255)),
    ColorSequenceKeypoint.new(0.35, Color3.fromRGB(225, 180, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.65, Color3.fromRGB(225, 180, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 90, 255))
})
local t3 = {
    Name = "Owner",
    Requirement = "Group Rank: Owner",
    GroupRank = 255,
    Color = Color3.fromRGB(255, 59, 48),
    ChatColor = Color3.fromRGB(255, 138, 138)
}
local t4 = {
    Name = "Co-Owner",
    Label = "Owner",
    Requirement = "Group Rank: Owner",
    GroupRank = 254,
    Color = Color3.fromRGB(52, 220, 110),
    ChatColor = Color3.fromRGB(160, 255, 185)
}
local t5 = {
    Name = "Developer",
    Requirement = "Group Rank: Developer",
    GroupRank = 190,
    Color = Color3.fromRGB(165, 94, 234),
    ChatColor = Color3.fromRGB(207, 168, 255)
}
local t6 = {
    Name = "Admin",
    Requirement = "Group Rank: Admin",
    GroupRank = 135,
    Color = Color3.fromRGB(255, 94, 200),
    ChatColor = Color3.fromRGB(255, 166, 222)
}
local t7 = {
    Name = "Influencer",
    Requirement = "Group Rank: Influencer",
    GroupRank = 125,
    Color = Color3.fromRGB(200, 30, 30),
    ChatColor = Color3.fromRGB(215, 65, 65)
}
local t8 = {
    Name = "Friend",
    Requirement = "Group Rank: Friend",
    GroupRank = 110,
    Color = Color3.fromRGB(255, 214, 10),
    ChatColor = Color3.fromRGB(255, 230, 128)
}
local t9 = {
    Name = "Tester",
    Requirement = "Group Rank: Tester",
    GroupRank = 10,
    Color = Color3.fromRGB(50, 215, 75),
    ChatColor = Color3.fromRGB(95, 225, 120)
}
local t10 = {
    Name = "VIP",
    Requirement = "Own the VIP Gamepass",
    Gamepass = "VIP",
    Color = Color3.fromRGB(255, 200, 0),
    Visual = {
        Speed = 0.35,
        Rotation = -75,
        Color = v24
    }
}
local t11 = {
    Name = "Fisher",
    Requirement = "Catch 1,000 Fish",
    Color = Color3.fromRGB(120, 200, 255)
}
local v31 = "FishCaught"
local n3 = 1000

t11.Unlocked = function(p36) -- line: 18
    -- upvalues: v31 (copy), n3 (copy)
    return ((p36 and p36.Stats or {})[v31] or 0) >= n3
end

local t12 = {
    Name = "Pro Fisher",
    Requirement = "Catch 10,000 Fish",
    Color = Color3.fromRGB(50, 120, 255)
}
local v32 = "FishCaught"
local n4 = 10000

t12.Unlocked = function(p37) -- line: 18
    -- upvalues: v32 (copy), n4 (copy)
    return ((p37 and p37.Stats or {})[v32] or 0) >= n4
end

local t13 = {
    Name = "Master Fisher",
    Requirement = "Catch 100,000 Fish",
    Color = Color3.fromRGB(255, 200, 40),
    Visual = {
        Speed = 0.35,
        Rotation = -75,
        Color = v24
    }
}
local v33 = "FishCaught"
local n5 = 1E+05

t13.Unlocked = function(p38) -- line: 18
    -- upvalues: v33 (copy), n5 (copy)
    return ((p38 and p38.Stats or {})[v33] or 0) >= n5
end

local t14 = {
    Name = "Discoverer",
    Requirement = "Discover 25 Species",
    Color = Color3.fromRGB(255, 120, 200)
}
local n6 = 25

t14.Unlocked = function(p39) -- line: 57
    -- upvalues: IndexRewardsConfig (copy), n6 (copy)
    return IndexRewardsConfig.Discovered(p39) >= n6
end

local t15 = {
    Name = "Pioneer",
    Requirement = "Discover 50 Species",
    Color = Color3.fromRGB(0, 200, 180)
}
local n7 = 50

t15.Unlocked = function(p40) -- line: 57
    -- upvalues: IndexRewardsConfig (copy), n7 (copy)
    return IndexRewardsConfig.Discovered(p40) >= n7
end

local t16 = {
    Name = "Caster",
    Requirement = "Throw 2,500 Studs",
    Color = Color3.fromRGB(255, 150, 60)
}
local v34 = "LongestThrow"
local n8 = 2500

t16.Unlocked = function(p41) -- line: 18
    -- upvalues: v34 (copy), n8 (copy)
    return ((p41 and p41.Stats or {})[v34] or 0) >= n8
end

local t17 = {
    Name = "Flying",
    Requirement = "Throw 4,500 Studs",
    Color = Color3.fromRGB(255, 230, 90)
}
local v35 = "LongestThrow"
local n9 = 4500

t17.Unlocked = function(p42) -- line: 18
    -- upvalues: v35 (copy), n9 (copy)
    return ((p42 and p42.Stats or {})[v35] or 0) >= n9
end

local t18 = {
    Name = "Skybound",
    Requirement = "Throw 5,800 Studs",
    Color = Color3.fromRGB(137, 207, 240),
    Visual = {
        Speed = 0.4,
        Rotation = 0,
        Color = v25
    }
}
local v36 = "LongestThrow"
local n10 = 5800

t18.Unlocked = function(p43) -- line: 18
    -- upvalues: v36 (copy), n10 (copy)
    return ((p43 and p43.Stats or {})[v36] or 0) >= n10
end

local t19 = {
    Name = "Heavy",
    Requirement = "Catch a 1,000 Kg Fish",
    Color = Color3.fromRGB(170, 120, 70)
}
local v37 = "HeaviestFish"
local v38 = "Kg"
local n11 = 1000

t19.Unlocked = function(p44) -- line: 24
    -- upvalues: v37 (copy), v38 (copy), n11 (copy)
    local v39 = (p44 and p44.Stats or {})[v37]

    if type(v39) == "table" then
        return (v39[v38] or 0) >= n11
    end

    return false
end

local t20 = {
    Name = "Colossal",
    Requirement = "Catch a 5,000 Kg Fish",
    Color = Color3.fromRGB(190, 90, 255),
    Visual = {
        Speed = 0.4,
        Rotation = 0,
        Color = v30
    }
}
local v40 = "HeaviestFish"
local v41 = "Kg"
local n12 = 5000

t20.Unlocked = function(p45) -- line: 24
    -- upvalues: v40 (copy), v41 (copy), n12 (copy)
    local v42 = (p45 and p45.Stats or {})[v40]

    if type(v42) == "table" then
        return (v42[v41] or 0) >= n12
    end

    return false
end

local t21 = {
    Name = "Mythic Hunter",
    Requirement = "Catch a Mythic Fish",
    Color = Color3.fromRGB(255, 85, 85),
    Visual = {
        Rarity = "Mythic"
    }
}
local v43 = "Mythic"
local v44

t21.Unlocked = function(p46) -- line: 31
    -- upvalues: v43 (copy), v44 (copy)
    return (((p46 and p46.Stats or {}).Rarities or {})[v43] or 0) >= (v44 or 1)
end

local t22 = {
    Name = "Secret",
    Requirement = "Catch a Secret Fish",
    Color = Color3.fromRGB(230, 230, 230),
    Visual = {
        Rarity = "Secret"
    }
}
local v45 = "Secret"
local v46

t22.Unlocked = function(p47) -- line: 31
    -- upvalues: v45 (copy), v46 (copy)
    return (((p47 and p47.Stats or {}).Rarities or {})[v45] or 0) >= (v46 or 1)
end

local t23 = {
    Name = "Exotic",
    Requirement = "Catch an Exotic Fish",
    Color = Color3.fromRGB(160, 70, 240),
    Visual = {
        Rarity = "Exotic"
    }
}
local v47 = "Exotic"
local v48

t23.Unlocked = function(p48) -- line: 31
    -- upvalues: v47 (copy), v48 (copy)
    return (((p48 and p48.Stats or {}).Rarities or {})[v47] or 0) >= (v48 or 1)
end

local t24 = {
    Name = "Mutated",
    Requirement = "Catch 500 Mutated Fish",
    Color = Color3.fromRGB(150, 255, 80)
}
local n13 = 500

t24.Unlocked = function(p49) -- line: 167
    -- upvalues: n13 (copy)
    local n14 = 0

    for _, v49 in pairs((p49 and p49.Stats or {}).Mutations or {}) do
        n14 += v49
    end

    return n13 <= n14
end

local t25 = {
    Name = "Perfectionist",
    Requirement = "Land 100 Perfect Casts",
    Color = Color3.fromRGB(180, 255, 240)
}
local v50 = "PerfectCasts"
local n15 = 100

t25.Unlocked = function(p50) -- line: 18
    -- upvalues: v50 (copy), n15 (copy)
    return ((p50 and p50.Stats or {})[v50] or 0) >= n15
end

local t26 = {
    Name = "Veteran",
    Requirement = "Play for 10 Hours",
    Color = Color3.fromRGB(160, 160, 190)
}
local v51 = "SecondsPlayed"
local n16 = 36000

t26.Unlocked = function(p51) -- line: 18
    -- upvalues: v51 (copy), n16 (copy)
    return ((p51 and p51.Stats or {})[v51] or 0) >= n16
end

local t27 = {
    Name = "Wealthy",
    Requirement = "Spend 1,000 Robux",
    Color = Color3.fromRGB(60, 210, 90)
}
local v52 = "RobuxSpent"
local n17 = 1000

t27.Unlocked = function(p52) -- line: 18
    -- upvalues: v52 (copy), n17 (copy)
    return ((p52 and p52.Stats or {})[v52] or 0) >= n17
end

local t28 = {
    Name = "Fiery",
    Requirement = "Reach a 100 Fish Streak",
    Color = Color3.fromRGB(255, 60, 60)
}
local v53 = "BestStreak"
local n18 = 100

t28.Unlocked = function(p53) -- line: 18
    -- upvalues: v53 (copy), n18 (copy)
    return ((p53 and p53.Stats or {})[v53] or 0) >= n18
end

local t29 = {
    Name = "Burning",
    Requirement = "Reach a 250 Fish Streak",
    Color = Color3.fromRGB(255, 110, 30),
    Visual = {
        Ramp = "Lava",
        Speed = 0.7,
        Rotation = 0
    }
}
local v54 = "BestStreak"
local n19 = 250

t29.Unlocked = function(p54) -- line: 18
    -- upvalues: v54 (copy), n19 (copy)
    return ((p54 and p54.Stats or {})[v54] or 0) >= n19
end

local t30 = {
    Name = "Completionist",
    Requirement = "Complete the Index",
    Color = Color3.fromRGB(255, 215, 0),
    Visual = {
        Speed = 0.35,
        Rotation = -75,
        Color = v24
    }
}
local Total = IndexRewardsConfig.Total

t30.Unlocked = function(p55) -- line: 57
    -- upvalues: IndexRewardsConfig (copy), Total (copy)
    return IndexRewardsConfig.Discovered(p55) >= Total
end

local t31 = {
    Name = "Secret Hoarder",
    Requirement = "Catch 100 Secret Fish",
    Color = Color3.fromRGB(200, 200, 210)
}
local v55 = "Secret"
local n20 = 100

t31.Unlocked = function(p56) -- line: 31
    -- upvalues: v55 (copy), n20 (copy)
    return (((p56 and p56.Stats or {}).Rarities or {})[v55] or 0) >= (n20 or 1)
end

local t32 = {
    Name = "Secret Legend",
    Requirement = "Catch 1,000 Secret Fish",
    Color = Color3.fromRGB(240, 240, 255),
    Visual = {
        Rarity = "Secret"
    }
}
local v56 = "Secret"
local n21 = 1000

t32.Unlocked = function(p57) -- line: 31
    -- upvalues: v56 (copy), n21 (copy)
    return (((p57 and p57.Stats or {}).Rarities or {})[v56] or 0) >= (n21 or 1)
end

local t33 = {
    Name = "Mythic Slayer",
    Requirement = "Catch 100 Mythic Fish",
    Color = Color3.fromRGB(255, 60, 60),
    Visual = {
        Rarity = "Mythic"
    }
}
local v57 = "Mythic"
local n22 = 100

t33.Unlocked = function(p58) -- line: 31
    -- upvalues: v57 (copy), n22 (copy)
    return (((p58 and p58.Stats or {}).Rarities or {})[v57] or 0) >= (n22 or 1)
end

local t34 = {
    Name = "Exclusive",
    Requirement = "Own an Exclusive Fish",
    Color = Color3.fromRGB(255, 120, 255)
}
local v58 = "Exclusive"

t34.Unlocked = function(p59) -- line: 70
    -- upvalues: ReplicatedStorage (copy), v4 (ref), v58 (copy)
    if type(p59) ~= "table" then
        return false
    end

    v4 = v4 or require(ReplicatedStorage.Shared.Content.Item.Fish).Items

    local function isRarity(p60) -- line: 77
        -- upvalues: v4 (ref), v58 (copy)
        local v59 = type(p60) == "string" and v4[p60]

        if v59 == nil or v59 == false then
            return false
        end

        return v59.Rarity == v58
    end

    for v60 in pairs(p59.Index and p59.Index.Fish or {}) do
        local v61 = type(v60) == "string" and v4[v60]

        if v61 ~= nil and v61 ~= false and v61.Rarity == v58 then
            return true
        end
    end

    for _, v62 in pairs(p59.Inventory or {}) do
        if type(v62) == "table" and v62.Type == "Fish" then
            local Name = v62.Name
            local v63 = type(Name) == "string" and v4[Name]

            if v63 ~= nil and v63 ~= false and v63.Rarity == v58 then
                return true
            end
        end
    end

    for _, v64 in pairs(p59.Pond and p59.Pond.Fish or {}) do
        if type(v64) == "table" then
            local Name = v64.Name
            local v65 = type(Name) == "string" and v4[Name]

            if v65 ~= nil and v65 ~= false and v65.Rarity == v58 then
                return true
            end
        end
    end

    for _, v66 in pairs(p59.Vault and p59.Vault.Fish or {}) do
        if type(v66) == "table" then
            local Name = v66.Name
            local v67 = type(Name) == "string" and v4[Name]

            if v67 ~= nil and v67 ~= false and v67.Rarity == v58 then
                return true
            end
        end
    end

    return false
end

local t35 = {
    Name = "Goldfin",
    Requirement = "Top 100 on the Coins Leaderboard",
    Board = "MostCoins",
    Color = Color3.fromRGB(255, 200, 40),
    Visual = {
        Speed = 0.35,
        Rotation = -75,
        Color = v24
    }
}
local v68 = "MostCoins"
local n23 = 100

t35.Unlocked = function(p61) -- line: 50
    -- upvalues: t1 (copy), v68 (copy), n23 (copy)
    local v69 = t1.Rank(v68, p61)

    return v69 ~= nil and v69 <= n23
end

local t36 = {
    Name = "Angler",
    Requirement = "Top 100 on the Fish Leaderboard",
    Board = "FishCaught",
    Color = Color3.fromRGB(80, 180, 255)
}
local v70 = "FishCaught"
local n24 = 100

t36.Unlocked = function(p62) -- line: 50
    -- upvalues: t1 (copy), v70 (copy), n24 (copy)
    local v71 = t1.Rank(v70, p62)

    return v71 ~= nil and v71 <= n24
end

local t37 = {
    Name = "Ascended",
    Requirement = "Top 100 on the Level Leaderboard",
    Board = "HighestLevel",
    Color = Color3.fromRGB(200, 150, 255)
}
local v72 = "HighestLevel"
local n25 = 100

t37.Unlocked = function(p63) -- line: 50
    -- upvalues: t1 (copy), v72 (copy), n25 (copy)
    local v73 = t1.Rank(v72, p63)

    return v73 ~= nil and v73 <= n25
end

local t38 = {
    Name = "Old Salt",
    Requirement = "Top 100 on the Playtime Leaderboard",
    Board = "MostPlaytime",
    Color = Color3.fromRGB(120, 190, 190)
}
local v74 = "MostPlaytime"
local n26 = 100

t38.Unlocked = function(p64) -- line: 50
    -- upvalues: t1 (copy), v74 (copy), n26 (copy)
    local v75 = t1.Rank(v74, p64)

    return v75 ~= nil and v75 <= n26
end

local t39 = {
    Name = "Pond Tycoon",
    Requirement = "Top 100 on the Best Pond Leaderboard",
    Board = "BestPond",
    Color = Color3.fromRGB(70, 200, 170)
}
local v76 = "BestPond"
local n27 = 100

t39.Unlocked = function(p65) -- line: 50
    -- upvalues: t1 (copy), v76 (copy), n27 (copy)
    local v77 = t1.Rank(v76, p65)

    return v77 ~= nil and v77 <= n27
end

local t40 = {
    Name = "Deep Diver",
    Requirement = "Reach a Depth of 200",
    Color = Color3.fromRGB(30, 90, 200)
}
local v78 = "DeepestDepth"
local n28 = 200

t40.Unlocked = function(p66) -- line: 18
    -- upvalues: v78 (copy), n28 (copy)
    return ((p66 and p66.Stats or {})[v78] or 0) >= n28
end

local t41 = {
    Name = "Hauler",
    Requirement = "Catch 10 Fish in One Cast",
    Color = Color3.fromRGB(200, 140, 80)
}
local v79 = "BestHaul"
local n29 = 10

t41.Unlocked = function(p67) -- line: 18
    -- upvalues: v79 (copy), n29 (copy)
    return ((p67 and p67.Stats or {})[v79] or 0) >= n29
end

local t42 = {
    Name = "Millionaire",
    Requirement = "Hold 1,000,000 Coins",
    Color = Color3.fromRGB(90, 220, 120)
}
local v80 = "PeakCash"
local n30 = 1E+06

t42.Unlocked = function(p68) -- line: 18
    -- upvalues: v80 (copy), n30 (copy)
    return ((p68 and p68.Stats or {})[v80] or 0) >= n30
end

local t43 = {
    Name = "Billionaire",
    Requirement = "Hold 1,000,000,000 Coins",
    Color = Color3.fromRGB(40, 255, 140),
    Visual = {
        Speed = 0.35,
        Rotation = -75,
        Color = v24
    }
}
local v81 = "PeakCash"
local n31 = 1E+09

t43.Unlocked = function(p69) -- line: 18
    -- upvalues: v81 (copy), n31 (copy)
    return ((p69 and p69.Stats or {})[v81] or 0) >= n31
end

local t44 = {
    Name = "Big Spender",
    Requirement = "Spend 100,000,000 Coins",
    Color = Color3.fromRGB(255, 170, 90)
}
local v82 = "CoinsSpent"
local n32 = 1E+08

t44.Unlocked = function(p70) -- line: 18
    -- upvalues: v82 (copy), n32 (copy)
    return ((p70 and p70.Stats or {})[v82] or 0) >= n32
end

local t45 = {
    Name = "Sharpshooter",
    Requirement = "Land 1,000 Perfect Casts",
    Color = Color3.fromRGB(120, 255, 220)
}
local v83 = "PerfectCasts"
local n33 = 1000

t45.Unlocked = function(p71) -- line: 18
    -- upvalues: v83 (copy), n33 (copy)
    return ((p71 and p71.Stats or {})[v83] or 0) >= n33
end

local t46 = {
    Name = "Golden",
    Requirement = "Catch 100 Gold Fish",
    Color = Color3.fromRGB(255, 190, 60)
}
local v84 = "Gold"
local n34 = 100

t46.Unlocked = function(p72) -- line: 37
    -- upvalues: v84 (copy), n34 (copy)
    return (((p72 and p72.Stats or {}).Mutations or {})[v84] or 0) >= n34
end

local t47 = {
    Name = "Diamond Hands",
    Requirement = "Catch 50 Diamond Fish",
    Color = Color3.fromRGB(170, 240, 255)
}
local v85 = "Diamond"
local n35 = 50

t47.Unlocked = function(p73) -- line: 37
    -- upvalues: v85 (copy), n35 (copy)
    return (((p73 and p73.Stats or {}).Mutations or {})[v85] or 0) >= n35
end

local t48 = {
    Name = "Bloodthirsty",
    Requirement = "Catch 25 Bloodlit Fish",
    Color = Color3.fromRGB(214, 60, 60)
}
local v86 = "Bloodlit"
local n36 = 25

t48.Unlocked = function(p74) -- line: 37
    -- upvalues: v86 (copy), n36 (copy)
    return (((p74 and p74.Stats or {}).Mutations or {})[v86] or 0) >= n36
end

local t49 = {
    Name = "High Roller",
    Requirement = "Spin the Dealer 100 Times",
    Color = Color3.fromRGB(230, 90, 200)
}
local v87 = "RerollSpins"
local n37 = 100

t49.Unlocked = function(p75) -- line: 18
    -- upvalues: v87 (copy), n37 (copy)
    return ((p75 and p75.Stats or {})[v87] or 0) >= n37
end

local t50 = {
    Name = "Rekin Tamer",
    Requirement = "Summon a Rekin",
    Color = Color3.fromRGB(140, 70, 240)
}
local v88 = "Rekins"
local n38 = 1

t50.Unlocked = function(p76) -- line: 18
    -- upvalues: v88 (copy), n38 (copy)
    return ((p76 and p76.Stats or {})[v88] or 0) >= n38
end

local t51 = {
    Name = "Regular",
    Requirement = "Join 100 Times",
    Color = Color3.fromRGB(180, 200, 220)
}
local v89 = "Sessions"
local n39 = 100

t51.Unlocked = function(p77) -- line: 18
    -- upvalues: v89 (copy), n39 (copy)
    return ((p77 and p77.Stats or {})[v89] or 0) >= n39
end

local t52 = {
    Name = "Old Timer",
    Requirement = "Played Before September 2026",
    Color = Color3.fromRGB(200, 180, 140)
}
local n40 = 1788220800

t52.Unlocked = function(p78) -- line: 43
    -- upvalues: n40 (copy)
    local v90 = (p78 and p78.Stats or {}).FirstJoin or 0

    if v90 > 0 then
        return v90 < n40
    end

    return false
end

t1.Order = {
    t3,
    t4,
    t5,
    t6,
    t7,
    t8,
    t9,
    t10,
    t11,
    t12,
    t13,
    t14,
    t15,
    t16,
    t17,
    t18,
    t19,
    t20,
    t21,
    t22,
    t23,
    t24,
    t25,
    t26,
    t27,
    t28,
    t29,
    t30,
    t31,
    t32,
    t33,
    t34,
    t35,
    t36,
    t37,
    t38,
    t39,
    t40,
    t41,
    t42,
    t43,
    t44,
    t45,
    t46,
    t47,
    t48,
    t49,
    t50,
    t51,
    t52,
    {
        Name = "Codebreaker",
        Requirement = "Crack the Secret Code",
        Color = Color3.fromRGB(60, 255, 150),
        Visual = {
            Speed = 0.4,
            Rotation = 0,
            Color = v26
        },
        Unlocked = crackedSecretCode
    },
    {
        Name = "Hollow Legend",
        Requirement = "Reach Hollow Rewards Tier 11 (Halloween 2026)",
        Color = Color3.fromRGB(255, 130, 30),
        Visual = {
            Speed = 0.4,
            Rotation = 0,
            Color = v27
        },
        Unlocked = claimedHollowLegend
    },
    {
        Name = "Soul Diver",
        Requirement = "Harpoon 15 Drowned Graveyard fish (Halloween 2026)",
        Color = Color3.fromRGB(120, 255, 200),
        Visual = {
            Speed = 0.4,
            Rotation = 0,
            Color = v28
        },
        Unlocked = soulDiver
    },
    {
        Name = "Thawbreaker",
        Requirement = "Catch all 8 Thawed fish (Season 2)",
        Color = Color3.fromRGB(150, 220, 255),
        Visual = {
            Speed = 0.4,
            Rotation = 0,
            Color = v29
        },
        Unlocked = caughtAllThawed
    },
    {
        Name = "Ice Legend",
        Requirement = "Reach Ice Rewards Tier 11",
        Color = Color3.fromRGB(110, 200, 255),
        Visual = {
            Speed = 0.5,
            Rotation = -75,
            Color = v29
        },
        Unlocked = claimedIceLegend
    },
    {
        Name = "Trophy Hunter",
        Requirement = "Complete Every Achievement",
        Color = Color3.fromRGB(255, 185, 60),
        Visual = {
            Speed = 0.35,
            Rotation = -75,
            Color = v24
        },
        Unlocked = AchievementConfig.AllComplete
    }
}
t1.Items = {}

for v91, v92 in ipairs(t1.Order) do
    v92.LayoutOrder = v91

    if v92.GroupRank then
        v92.Role = true
        v92.Hidden = true

        local GroupRank = v92.GroupRank

        v92.Unlocked = function(p79) -- line: 178
            -- upvalues: GroupRank (copy)
            return p79 ~= nil and p79.GroupRank == GroupRank
        end
    elseif v92.Gamepass then
        local Gamepass = v92.Gamepass

        v92.Unlocked = function(p80) -- line: 184
            -- upvalues: Gamepass (copy)
            local v93 = p80 and p80.Gamepasses

            if type(v93) == "table" then
                return v93[Gamepass] == true
            end

            return false
        end
    end

    t1.Items[v92.Name] = v92
end

function t1.Get(p81) -- line: 332
    -- upvalues: t1 (copy)
    return if type(p81) == "string" then t1.Items[p81] else nil
end

function t1.IsUnlocked(p82, p83) -- line: 341
    -- upvalues: t1 (copy)
    local v94 = t1.Get(p82)

    return v94 ~= nil and not v94.Role and v94.Unlocked(p83) == true
end

function t1.RoleFor(p84) -- line: 346
    -- upvalues: t1 (copy)
    for _, v95 in ipairs(t1.Order) do
        if v95.Role and v95.Unlocked(p84) then
            return v95
        end
    end

    return nil
end

function t1.Rank(p85, p86) -- line: 355
    if type(p85) ~= "string" then
        return nil
    end

    local v96 = p86 and p86.Leaderboard
    local v97 = type(v96) == "table" and v96.Ranks
    local v98 = type(v97) == "table" and v97[p85]

    return if type(v98) == "number" and not (v98 < 1) then v98 else nil
end

function t1.Display(p87, p88) -- line: 368
    -- upvalues: t1 (copy)
    local v99 = p87.Label or p87.Name

    if p87.Board and type(p88) == "number" and p88 >= 1 and p88 <= t1.RANK_PREFIX_UPTO then
        return string.format("#%d %s", p88, v99)
    end

    return v99
end

local function toHex(p89) -- line: 376
    return string.format("#%02X%02X%02X", math.floor(p89.R * 255 + 0.5), math.floor(p89.G * 255 + 0.5), (math.floor(p89.B * 255 + 0.5)))
end

function t1.Hex(p90) -- line: 384
    -- upvalues: toHex (copy)
    return toHex(p90.Color)
end

function t1.ChatHex(p91) -- line: 388
    -- upvalues: toHex (copy)
    if p91.ChatColor then
        return toHex(p91.ChatColor)
    end

    return nil
end

return t1
