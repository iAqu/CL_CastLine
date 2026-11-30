-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

return {
    Phase = "Day",
    NightAlpha = 0,
    ForceNight = false,
    ForceAlpha = 0,
    NightRequests = {},
    NightClocks = {},
    NightClock = nil,
    ForceDay = false,
    Dirty = false,
    DayRequests = {},
    SetForcedNight = function(p1, p2, p3, p4, p5) -- SetForcedNight | line: 63
        p4 = p4 or "Default"

        local NightRequests = p1.NightRequests

        if p2 == true then
            NightRequests[p4] = true
        else
            NightRequests[p4] = nil
        end

        local NightClocks = p1.NightClocks

        if p2 == true then
            NightClocks[p4] = p5
        else
            NightClocks[p4] = nil
        end

        p1.ForceNight = next(p1.NightRequests) ~= nil

        local v2

        for v3 in pairs(p1.NightClocks) do
            if v2 == nil or v3 < v2 then
                v2 = v3
            end
        end

        p1.NightClock = v2 and p1.NightClocks[v2] or nil

        if p3 then
            p1.ForceAlpha = p1.ForceNight and 1 or 0
        end

        p1.Dirty = true
    end,
    SetForcedDay = function(p6, p7, p8) -- SetForcedDay | line: 87
        p8 = p8 or "Default"

        local DayRequests = p6.DayRequests

        if p7 == true then
            DayRequests[p8] = true
        else
            DayRequests[p8] = nil
        end

        p6.ForceDay = next(p6.DayRequests) ~= nil
        p6.Dirty = true
    end,
    SceneSky = nil,
    SetSceneSky = function(p9, p10) -- SetSceneSky | line: 99
        p9.SceneSky = p10
        p9.Dirty = true
    end,
    Apply = function(p11, p12) -- Apply | line: 104
        -- upvalues: Exact (copy), Lighting (copy)
        local DayNightConfig = p11.Config.DayNightConfig
        local v5 = p11.Config.WorldsConfig.ForPlayerData(p11.PlayerData:Get())
        local v6 = v5 ~= nil and v5.AlwaysNight == true

        if game.Players.LocalPlayer:GetAttribute("AlwaysNight") ~= (v6 or nil) then
            game.Players.LocalPlayer:SetAttribute("AlwaysNight", v6 or nil)
        end

        local v7, v8, v9 = DayNightConfig.At(Exact(), v5)
        local v10 = if p11.ForceNight then 1 else 0

        if p12 and p11.ForceAlpha ~= v10 then
            local v12 = p12 / 8
            local v11 = if p11.ForceAlpha < v10 then math.min(p11.ForceAlpha + v12, 1) else math.max(p11.ForceAlpha - v12, 0)

            p11.ForceAlpha = v11
        end

        local v15, v16

        if p11.ForceAlpha > 0 then
            v16 = v8 + (1 - v8) * p11.ForceAlpha

            local v18 = if p11.ForceNight then DayNightConfig.SunsetClock(v16) else DayNightConfig.SunriseClock(v16)

            v15 = if p11.NightClock then v9 + (p11.NightClock - v9) * p11.ForceAlpha else v18
        else
            v15 = v9
            v16 = v8
        end

        if p11.ForceDay then
            v16 = 0
            v15 = DayNightConfig.DayClockTime
        end

        local SceneSky = p11.SceneSky

        if SceneSky and SceneSky.ClockTime then
            v15 = SceneSky.ClockTime
        end

        if v16 > 0 then
            v7 = "Night"
        end

        Lighting.ClockTime = v15
        Lighting.Brightness = if not (SceneSky and SceneSky.Brightness) then DayNightConfig.DayBrightness + (DayNightConfig.NightBrightness - DayNightConfig.DayBrightness) * v16 else SceneSky.Brightness
        Lighting.OutdoorAmbient = if SceneSky and SceneSky.OutdoorAmbient then SceneSky.OutdoorAmbient else DayNightConfig.DayOutdoorAmbient:Lerp(v5 and v5.NightOutdoorAmbient or DayNightConfig.NightOutdoorAmbient, v16)
        p11.Phase = v7
        p11.NightAlpha = v16
    end,
    RefreshTutorialDay = function(p13) -- RefreshTutorialDay | line: 174
        local v21 = p13.PlayerData:Get()

        p13:SetForcedDay(v21 ~= nil and (v21.Tutorial or 0) < 100, "Tutorial")
    end,
    Init = function(p14) -- Init | line: 179
        -- upvalues: RunService (copy)
        p14:Apply()
        p14:RefreshTutorialDay()
        p14.PlayerData:OnUpdate("Tutorial", function() -- line: 183
            -- upvalues: p14 (copy)
            p14:RefreshTutorialDay()
        end)
        p14.PlayerData:OnUpdate("World", function() -- line: 186
            -- upvalues: p14 (copy)
            p14.Dirty = true
        end)

        local n1 = 0

        RunService.Heartbeat:Connect(function(p15) -- line: 192
            -- upvalues: p14 (copy), n1 (ref)
            n1 += p15

            local v22 = if p14.ForceNight then 1 else 0

            if p14.ForceAlpha ~= v22 or p14.NightAlpha > 0 and p14.NightAlpha < 1 or p14.Dirty or not (n1 < 0.1) then
                p14.Dirty = false
                p14:Apply(n1)
                n1 = 0
            end
        end)
    end
}
