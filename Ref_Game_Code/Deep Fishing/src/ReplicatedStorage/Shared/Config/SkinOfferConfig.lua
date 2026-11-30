-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local t1 = {
    Ends = {
        ["Yin Moonfang Rod"] = "2026-11-29 17:00",
        ["Yang Sunflare Rod"] = "2026-11-29 17:00",
        ["Yin Yang Equinox Rod"] = "2026-12-06 17:00",
        ["Turkey Plume Rod"] = "2026-11-29 17:00",
        ["Cornucopia Rod"] = "2026-11-29 17:00"
    },
    EndedText = "ENDED",
    Display = { "Turkey Plume Rod", "Cornucopia Rod", "Yang Sunflare Rod", "Yin Moonfang Rod", "Yin Yang Equinox Rod" },
    Gradients = {
        ["Jack O Lantern Rod"] = ColorSequence.new(Color3.fromRGB(255, 200, 60), Color3.fromRGB(255, 110, 0)),
        ["Bloodmoon Count Rod"] = ColorSequence.new(Color3.fromRGB(255, 80, 80), Color3.fromRGB(150, 0, 30)),
        ["Oni Soulbinder Rod"] = ColorSequence.new(Color3.fromRGB(230, 185, 255), Color3.fromRGB(150, 40, 255)),
        ["Nightmare Sovereign Rod"] = ColorSequence.new(Color3.fromRGB(205, 110, 255), Color3.fromRGB(255, 130, 30)),
        ["Mammoth Relic Rod"] = ColorSequence.new(Color3.fromRGB(255, 210, 150), Color3.fromRGB(215, 120, 45)),
        ["Frostbrand Rod"] = ColorSequence.new(Color3.fromRGB(210, 245, 255), Color3.fromRGB(80, 170, 255)),
        ["Rimecleaver Rod"] = ColorSequence.new(Color3.fromRGB(170, 220, 255), Color3.fromRGB(60, 110, 255)),
        ["Yang Sunflare Rod"] = ColorSequence.new(Color3.fromRGB(255, 235, 150), Color3.fromRGB(255, 130, 30)),
        ["Yin Moonfang Rod"] = ColorSequence.new(Color3.fromRGB(225, 235, 255), Color3.fromRGB(110, 96, 220)),
        ["Yin Yang Equinox Rod"] = ColorSequence.new(Color3.fromRGB(255, 225, 140), Color3.fromRGB(120, 105, 230)),
        ["Turkey Plume Rod"] = ColorSequence.new(Color3.fromRGB(255, 205, 140), Color3.fromRGB(185, 85, 35)),
        ["Cornucopia Rod"] = ColorSequence.new(Color3.fromRGB(255, 235, 130), Color3.fromRGB(225, 135, 25))
    }
}

local function changeover(p1, p2) -- line: 47
    local UnixTimestamp = DateTime.fromUniversalTime(p1, p2, 31, 1, 0, 0).UnixTimestamp

    return UnixTimestamp - (os.date("!*t", UnixTimestamp).wday - 1) * 86400
end

function t1.ToUnix(p3) -- line: 54
    local v1, v2, v3, v4, v5 = string.match(p3, "^(%d+)-(%d+)-(%d+) (%d+):(%d+)$")

    if not v1 then
        return nil
    end

    local v6 = tonumber(v1)
    local UnixTimestamp = DateTime.fromUniversalTime(v6, tonumber(v2), tonumber(v3), tonumber(v4), tonumber(v5), 0).UnixTimestamp
    local v7 = UnixTimestamp - 7200
    local UnixTimestamp2 = DateTime.fromUniversalTime(v6, 3, 31, 1, 0, 0).UnixTimestamp
    local v8 = UnixTimestamp2 - (os.date("!*t", UnixTimestamp2).wday - 1) * 86400 <= v7
    local v9

    if v8 then
        local UnixTimestamp = DateTime.fromUniversalTime(v6, 10, 31, 1, 0, 0).UnixTimestamp

        v9 = v7 < UnixTimestamp - (os.date("!*t", UnixTimestamp).wday - 1) * 86400
    end

    if not v8 or not v9 then
        return UnixTimestamp - 3600
    end

    return v7
end

function t1.EndsAt(p4) -- line: 69
    -- upvalues: t1 (copy)
    local v10 = t1.Ends[p4]

    return if v10 then t1.ToUnix(v10) else nil
end

function t1.Now() -- line: 76
    -- upvalues: Exact (copy)
    local v11 = Exact()

    if v11 < 1E+09 then
        return DateTime.now().UnixTimestampMillis / 1000
    end

    return v11
end

function t1.Format(p5) -- line: 85
    -- upvalues: t1 (copy)
    if p5 <= 0 then
        return t1.EndedText
    end

    local v12 = math.floor(p5)
    local v13 = v12 // 86400
    local v14 = v12 // 3600 % 24
    local v15 = v12 // 60 % 60
    local v16 = v12 % 60

    if v13 > 0 then
        return string.format("%dd %dh %dm", v13, v14, v15)
    end

    if v14 > 0 then
        return string.format("%dh %dm %02ds", v14, v15, v16)
    end

    return string.format("%dm %02ds", v15, v16)
end

return t1
