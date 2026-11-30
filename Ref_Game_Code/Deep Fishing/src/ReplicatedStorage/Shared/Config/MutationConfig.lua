-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    RollEverySeconds = 1800,
    ScheduleEpoch = 1790812800,
    CursedLive = false
}

local function limitedLive(p1, p2) -- line: 26
    local v1 = script.Parent:FindFirstChild((rawget(p1, "LiveDuring")))

    if v1 then
        local v2 = rawget(p1, "LiveCheck") or "IsActive"

        local function v3() -- line: 33
            -- upvalues: p2 (copy), v1 (copy), v2 (copy)
            return require(v1)[v2](p2)
        end

        local ok, result = pcall(v3)

        if ok then
            return result == true
        end

        warn(string.format("[MutationConfig] %s IsActive failed: %s", v1.Name, (tostring(result))))
    end

    return false
end

local t2 = {
    __index = function(p3, p4) -- __index | line: 44
        -- upvalues: limitedLive (copy)
        if p4 ~= "EventChance" then
            return nil
        end

        if limitedLive(p3, nil) then
            return (rawget(p3, "LiveChance"))
        end

        return 0
    end
}

t1.Mutations = {
    Wet = {
        Prefix = "Wet",
        Event = "Rain",
        Odds = 10,
        EventChance = 20,
        DurationSeconds = 600,
        PitySeconds = 10800,
        Priority = 4,
        SellMultiplier = 2.5,
        XPMultiplier = 2,
        SurfaceColor = Color3.fromRGB(120, 200, 255),
        PrimaryColor = Color3.fromRGB(0, 150, 235),
        SecondaryColor = Color3.fromRGB(12, 80, 150)
    },
    Frozen = {
        Prefix = "Frozen",
        Event = "Blizzard",
        Odds = 5,
        EventChance = 15,
        DurationSeconds = 600,
        PitySeconds = 14400,
        Priority = 5,
        SellMultiplier = 3.5,
        XPMultiplier = 3,
        SurfaceColor = Color3.fromRGB(150, 220, 255),
        PrimaryColor = Color3.fromRGB(128, 205, 240),
        SecondaryColor = Color3.fromRGB(68, 138, 190)
    },
    Toxic = {
        Prefix = "Toxic",
        Event = "Toxic",
        Odds = 5.5,
        EventChance = 12,
        DurationSeconds = 600,
        PitySeconds = 18000,
        Priority = 5.5,
        SellMultiplier = 4,
        XPMultiplier = 3.5,
        SurfaceColor = Color3.fromRGB(190, 255, 110),
        PrimaryColor = Color3.fromRGB(150, 255, 50),
        SecondaryColor = Color3.fromRGB(70, 160, 20)
    },
    Electro = {
        Prefix = "Electro",
        Event = "Thunder",
        Odds = 6,
        EventChance = 10,
        DurationSeconds = 600,
        PitySeconds = 21600,
        Priority = 6,
        SellMultiplier = 5,
        XPMultiplier = 4,
        SurfaceColor = Color3.fromRGB(255, 240, 140),
        PrimaryColor = Color3.fromRGB(250, 220, 60),
        SecondaryColor = Color3.fromRGB(150, 110, 25)
    },
    Bloodlit = {
        Prefix = "Bloodlit",
        Event = "Bloodmoon",
        Odds = 3,
        EventChance = 3,
        DurationSeconds = 600,
        PitySeconds = 64800,
        Priority = 10,
        SellMultiplier = 12,
        XPMultiplier = 8,
        SurfaceColor = Color3.fromRGB(214, 60, 60),
        PrimaryColor = Color3.fromRGB(168, 26, 26),
        SecondaryColor = Color3.fromRGB(92, 14, 18)
    },
    Lava = {
        Prefix = "Lava",
        Event = "Volcano",
        Odds = 4,
        EventChance = 5,
        DurationSeconds = 600,
        PitySeconds = 43200,
        Priority = 10,
        SellMultiplier = 12,
        XPMultiplier = 8,
        SurfaceColor = Color3.fromRGB(255, 140, 50),
        PrimaryColor = Color3.fromRGB(255, 96, 20),
        SecondaryColor = Color3.fromRGB(64, 30, 26)
    },
    Cosmic = {
        Prefix = "Cosmic",
        Event = "Cosmic",
        Odds = 3,
        EventChance = 2,
        DurationSeconds = 600,
        PitySeconds = 86400,
        Priority = 12,
        SellMultiplier = 15,
        XPMultiplier = 10,
        SurfaceColor = Color3.fromRGB(180, 140, 255),
        PrimaryColor = Color3.fromRGB(140, 70, 240),
        SecondaryColor = Color3.fromRGB(58, 24, 110)
    },
    Cursed = {
        Prefix = "Cursed",
        Event = "Cursed",
        Odds = 5,
        DurationSeconds = 600,
        PitySeconds = 21600,
        Priority = 11,
        SellMultiplier = 6.5,
        XPMultiplier = 5,
        SurfaceColor = Color3.fromRGB(255, 100, 205),
        PrimaryColor = Color3.fromRGB(225, 40, 160),
        SecondaryColor = Color3.fromRGB(82, 16, 66),
        EventChance = t1.CursedLive and 10 or 0
    },
    Roasted = setmetatable({
        Prefix = "Roasted",
        Event = "Autumn",
        Odds = 5,
        LiveDuring = "ThanksgivingConfig",
        LiveCheck = "RoastedActive",
        LiveChance = 10,
        DurationSeconds = 600,
        PitySeconds = 21600,
        Priority = 6.5,
        SellMultiplier = 6.5,
        XPMultiplier = 5,
        SurfaceColor = Color3.fromRGB(205, 140, 95),
        PrimaryColor = Color3.fromRGB(150, 88, 48),
        SecondaryColor = Color3.fromRGB(72, 40, 22)
    }, t2),
    Yang = {
        Prefix = "Yang",
        Event = "YinYang",
        EventName = "Yin Yang",
        Odds = 8,
        EventChance = 5,
        DurationSeconds = 600,
        PitySeconds = 36000,
        Priority = 11.5,
        SellMultiplier = 7,
        XPMultiplier = 5.5,
        SurfaceColor = Color3.fromRGB(255, 226, 150),
        SkinColor = Color3.fromRGB(255, 250, 234),
        PrimaryColor = Color3.fromRGB(255, 250, 234),
        SecondaryColor = Color3.fromRGB(240, 178, 62)
    },
    Yin = {
        Prefix = "Yin",
        Event = "YinYang",
        EventName = "Yin Yang",
        FollowsEvent = "Yang",
        Odds = 1.5,
        DurationSeconds = 600,
        Priority = 11.5,
        SellMultiplier = 13,
        XPMultiplier = 9,
        SurfaceColor = Color3.fromRGB(196, 200, 222),
        SkinColor = Color3.fromRGB(30, 30, 40),
        PrimaryColor = Color3.fromRGB(20, 20, 28),
        SecondaryColor = Color3.fromRGB(208, 210, 226)
    },
    Pearl = {
        Prefix = "Pearl",
        Permanent = true,
        ItemOnly = true,
        Odds = 0,
        Priority = 7.5,
        SellMultiplier = 6,
        XPMultiplier = 1,
        SurfaceColor = Color3.fromRGB(255, 240, 250),
        PrimaryColor = Color3.fromRGB(246, 232, 244),
        SecondaryColor = Color3.fromRGB(196, 170, 220)
    },
    YinYang = {
        Split = true,
        Prefix = "YinYang",
        Permanent = true,
        ItemOnly = true,
        Odds = 0,
        Priority = 13,
        SellMultiplier = 25,
        XPMultiplier = 1,
        SurfaceColor = Color3.fromRGB(240, 236, 226),
        SkinColor = Color3.fromRGB(246, 242, 230),
        PrimaryColor = Color3.fromRGB(246, 242, 230),
        SecondaryColor = Color3.fromRGB(16, 16, 22)
    },
    Gold = {
        Prefix = "Gold",
        Permanent = true,
        Odds = 4,
        Priority = 7,
        SellMultiplier = 2,
        XPMultiplier = 1.6,
        SurfaceColor = Color3.fromRGB(255, 190, 60),
        PrimaryColor = Color3.fromRGB(255, 200, 40),
        SecondaryColor = Color3.fromRGB(160, 110, 10)
    },
    Diamond = {
        Prefix = "Diamond",
        Permanent = true,
        Odds = 0.25,
        Priority = 8,
        SellMultiplier = 8,
        XPMultiplier = 7,
        SurfaceColor = Color3.fromRGB(170, 240, 255),
        PrimaryColor = Color3.fromRGB(150, 235, 255),
        SecondaryColor = Color3.fromRGB(80, 160, 205)
    }
}

local function scheduledStartRates() -- line: 378
    -- upvalues: t1 (copy)
    local RollEverySeconds = t1.RollEverySeconds
    local t6 = {}
    local n1 = 1
    local n2 = 0

    for v4, v5 in pairs(t1.Mutations) do
        local v6 = v5.EventChance or 0

        if v6 > 0 then
            t6[v4] = {
                Chance = v6 / 100,
                PityTicks = if v5.PitySeconds then math.ceil(v5.PitySeconds / RollEverySeconds) else 1e999
            }
            n1 *= 1 - v6 / 100
            n2 += v6
        end
    end

    local t8 = {}
    local t9 = {}

    for v8 in pairs(t6) do
        t9[v8] = 0
    end

    for _ = 1, 30 do
        local n3 = 1

        for _, v9 in pairs(t9) do
            n3 *= 1 - v9
        end

        local v10 = n1 * n3

        for v11, v12 in pairs(t6) do
            local v13 = v12.Chance + v10 * v12.Chance * 100 / n2
            local v14 = (1 - v13) ^ v12.PityTicks

            t8[v11] = v13 / (1 - v14)
            t9[v11] = t8[v11] * v14
        end
    end

    return t8
end

function t1.SeenRate(p5) -- line: 417
    -- upvalues: t1 (copy), scheduledStartRates (copy)
    local v15 = t1.Mutations[p5]

    if not v15 then
        return 0
    end

    if v15.Permanent then
        return (v15.Odds or 0) / 100
    end

    local v16 = scheduledStartRates()[v15.FollowsEvent or p5]

    if not v16 then
        return 0
    end

    local v17 = v16 * (v15.DurationSeconds or 0) / t1.RollEverySeconds

    return (v15.Odds or 0) / 100 * v17
end

function t1.Get(p6) -- line: 435
    -- upvalues: t1 (copy)
    return t1.Mutations[p6]
end

function t1.ChanceAt(p7, p8) -- line: 439
    -- upvalues: t1 (copy), limitedLive (copy)
    local v18 = t1.Mutations[p7]

    if v18 then
        if not rawget(v18, "LiveDuring") then
            return v18.EventChance or 0
        end

        if limitedLive(v18, p8) then
            return (rawget(v18, "LiveChance"))
        end
    end

    return 0
end

require(script.Parent.BalancePass).Apply("Mutations", t1.Mutations)

return t1
