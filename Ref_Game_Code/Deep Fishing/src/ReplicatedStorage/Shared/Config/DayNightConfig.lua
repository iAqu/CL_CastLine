-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    DaySeconds = 900,
    NightSeconds = 300,
    FadeSeconds = 15,
    DayClockTime = 14,
    NightClockTime = 20.4,
    DawnClockTime = 5,
    DayBrightness = 1.8,
    NightBrightness = 1.3,
    NightFishMultiplier = 1.3,
    DayOutdoorAmbient = Color3.fromRGB(158, 158, 158),
    NightOutdoorAmbient = Color3.fromRGB(101, 109, 164)
}

t1.CycleSeconds = t1.DaySeconds + t1.NightSeconds
t1.ForceAttribute = "DayNightForce"

function t1.Forced() -- line: 58
    -- upvalues: t1 (copy)
    local Attribute = workspace:GetAttribute(t1.ForceAttribute)

    return if Attribute == "Day" or Attribute == "Night" then Attribute else nil
end

function t1.At(p1, p2) -- line: 72
    -- upvalues: t1 (copy)
    local v1 = t1.Forced()

    if v1 == "Day" then
        return "Day", 0, t1.DayClockTime
    end

    if v1 == "Night" or type(p2) == "table" and p2.AlwaysNight then
        return "Night", 1, t1.NightClockTime
    end

    local v2 = p1 % t1.CycleSeconds
    local FadeSeconds, DayClockTime = t1.FadeSeconds, t1.DayClockTime

    if v2 < t1.DaySeconds then
        return "Day", 0, DayClockTime
    end

    local v3 = v2 - t1.DaySeconds

    if v3 < FadeSeconds then
        local v4 = v3 / FadeSeconds

        return "Night", v4, t1.SunsetClock(v4)
    end

    local v5 = t1.NightSeconds - v3

    if v5 < FadeSeconds then
        local v6 = math.max(v5, 0) / FadeSeconds

        return "Night", v6, t1.SunriseClock(v6)
    end

    return "Night", 1, t1.NightClockTime
end

function t1.SunsetClock(p3) -- line: 111
    -- upvalues: t1 (copy)
    local DayClockTime = t1.DayClockTime

    return DayClockTime + (t1.NightClockTime - DayClockTime) * p3
end

function t1.SunriseClock(p4) -- line: 118
    -- upvalues: t1 (copy)
    local DayClockTime, DawnClockTime = t1.DayClockTime, t1.DawnClockTime

    return DawnClockTime + (DayClockTime - DawnClockTime) * (1 - p4)
end

return t1
