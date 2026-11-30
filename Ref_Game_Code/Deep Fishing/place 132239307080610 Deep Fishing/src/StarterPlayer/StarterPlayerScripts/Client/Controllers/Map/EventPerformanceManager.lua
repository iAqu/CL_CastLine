-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local t1 = {
    "Low",
    "Medium",
    "High"
}
local t2 = {
    Low = 1,
    Medium = 2,
    High = 3
}
local t3 = {
    Quality = 1,
    Ceiling = 1,
    Override = nil,
    SampledStep = 0,
    Baseline = nil,
    Roots = {},
    RootCount = 0,
    EventRoots = {},
    EventCount = 0,
    RootEvents = {},
    Primary = false,
    Squeeze = 1,
    PlannedLive = 0,
    Focused = true,
    GraceUntil = 0,
    LastChange = 0,
    LastRaise = nil,
    SoftCeiling = nil,
    SoftCeilingUntil = 0,
    BadWindows = 0,
    GoodWindows = 0,
    Windows = 0,
    Sampling = false,
    JoinSampled = false,
    IsMobile = false
}

local function touchOnly() -- line: 64
    -- upvalues: UserInputService (copy), GuiService (copy)
    return not GuiService:IsTenFootInterface() and UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and not UserInputService.MouseEnabled
end

local function averageLifetime(p1) -- line: 71
    return (math.max((p1.Lifetime.Min + p1.Lifetime.Max) / 2, 0.05))
end

local function sequenceAverage(p2) -- line: 75
    local Keypoints = p2.Keypoints
    local v2 = #Keypoints - 1
    local n1 = 0

    for i = 1, v2 do
        n1 += (Keypoints[i].Value + Keypoints[i + 1].Value) / 2 * (Keypoints[i + 1].Time - Keypoints[i].Time)
    end

    return n1
end

function t3.TierName(p3) -- line: 84
    -- upvalues: t1 (copy)
    local Tiers = p3.Config.EventPerformanceConfig.Tiers

    for i = #t1, 1, -1 do
        local v3 = t1[i]

        if p3.Quality >= Tiers[v3].From then
            return v3
        end
    end

    return "Low"
end

function t3.TileTarget(p4) -- line: 97
    local EventPerformanceConfig = p4.Config.EventPerformanceConfig
    local TileTarget = EventPerformanceConfig.Tiers[p4:TierName()].TileTarget

    return (math.min(TileTarget * (1 + EventPerformanceConfig.TileStackGrowth * p4.EventCount), (math.max(EventPerformanceConfig.TileTargetMax, TileTarget))))
end

function t3.StackShare(p5) -- line: 105
    local EventPerformanceConfig = p5.Config.EventPerformanceConfig

    if p5.Quality >= EventPerformanceConfig.StackBelow or p5.EventCount <= 1 then
        return 1
    end

    return p5.EventCount ^ (-EventPerformanceConfig.StackExponent)
end

function t3.RainShare(p6) -- line: 115
    local EventPerformanceConfig = p6.Config.EventPerformanceConfig

    if p6.EventCount <= 1 then
        return 1
    end

    return (math.max(p6.EventCount ^ (-EventPerformanceConfig.RainStackExponent), EventPerformanceConfig.RainStackFloor))
end

function t3.Measure(p7, p8, p9) -- line: 126
    -- upvalues: sequenceAverage (copy)
    local EventPerformanceConfig = p7.Config.EventPerformanceConfig
    local t4 = {}
    local n2 = 0
    local n3 = 0

    for _, descendant in ipairs(p8:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v7 = descendant:FindFirstAncestor(EventPerformanceConfig.RainingPart)
            local v8 = p9 and p9[descendant] or 1
            local v10 = descendant.Rate * math.max((descendant.Lifetime.Min + descendant.Lifetime.Max) / 2, 0.05)
            local v11 = sequenceAverage(descendant.Size)
            local v13 = math.max(1 - sequenceAverage(descendant.Transparency), 0.05)
            local v15 = v10 * math.max(v11 * v11, 1) * v13

            table.insert(t4, {
                Emitter = descendant,
                Rate = descendant.Rate,
                Live = v10,
                GroupLive = v10 * v8,
                GroupCost = v15 * v8,
                Rain = v7 ~= nil and v7:IsDescendantOf(p8)
            })
            n2 += v15
            n3 += 1 / v8
        end
    end

    local v16 = n2 / math.max(n3, 1)

    for _, v17 in ipairs(t4) do
        if v16 <= v17.GroupCost then
            v17.Exponent = 1
        elseif v17.GroupLive < EventPerformanceConfig.IdentityLive then
            v17.Exponent = 0
        else
            v17.Exponent = EventPerformanceConfig.LightExponent
        end
    end

    return t4
end

function t3.IntensityOf(p10, p11) -- line: 172
    local v18 = p10.RootEvents[p11]
    local MutationEvent = p10.MutationEvent

    if v18 and MutationEvent and MutationEvent.Intensity then
        return MutationEvent:Intensity(v18)
    end

    return 1
end

function t3.Plan(p12, p13, p14) -- line: 183
    local EventPerformanceConfig = p12.Config.EventPerformanceConfig
    local Quality = p12.Quality
    local v19 = Quality * p12:StackShare()
    local v20 = p12:RainShare()
    local n4 = 0

    for _, v21 in ipairs(p13) do
        if v21.Exponent == 0 then
            v21.Scale = 1
        else
            v21.Scale = math.max(v19 ^ v21.Exponent, EventPerformanceConfig.IdentityFloor) * p14 * (if v21.Rain then v20 else 1)
        end

        if v21.Emitter.Enabled then
            n4 += v21.Live * v21.Scale
        end
    end

    local v23 = if Quality < 1 then math.min(EventPerformanceConfig.MaxLivePerModel * Quality / math.max(n4, 1), 1) else 1

    p13.Cap = v23

    return n4 * v23
end

function t3.WriteAll(p15) -- line: 214
    local EventPerformanceConfig = p15.Config.EventPerformanceConfig
    local n5 = 0

    for v25, v26 in pairs(p15.Roots) do
        n5 += p15:Plan(v26, p15:IntensityOf(v25))
    end

    local v27 = EventPerformanceConfig.LiveBudget[p15:TierName()] or 1e999
    local v28 = if v27 < n5 then v27 / n5 else 1

    p15.Squeeze = v28
    p15.PlannedLive = math.min(n5, v27)

    for _, v29 in pairs(p15.Roots) do
        local v30 = v29.Cap * v28

        for _, v31 in ipairs(v29) do
            local v32 = v31.Rate * v31.Scale * (if v31.Exponent == 0 then 1 else v30)

            if v32 ~= v31.Written and v31.Emitter.Parent then
                v31.Written = v32
                v31.Emitter.Rate = v32
            end
        end
    end
end

function t3.SetEventCount(p16, p17) -- line: 239
    local v33 = p16:StackShare()
    local v34 = p16:RainShare()

    p16.EventCount = p17

    if p16:StackShare() ~= v33 or p16:RainShare() ~= v34 then
        p16:WriteAll()
    end
end

function t3.SetPrimary(p18, p19) -- line: 249
    p19 = p19 or false

    if p19 ~= p18.Primary then
        p18.Primary = p19
        p18:WriteAll()
    end
end

function t3.Apply(p20, p21, p22, p23, p24) -- line: 262
    if not p20.Roots[p21] then
        local v36 = p20:Measure(p21, p22)

        p20.Roots[p21] = v36
        p20.RootEvents[p21] = p24
        p20.RootCount += 1
        p21.Destroying:Once(function() -- line: 269
            -- upvalues: p20 (copy), p21 (copy)
            p20:Release(p21)
        end)
        p20.GraceUntil = os.clock() + p20.Config.EventPerformanceConfig.StartGrace
        p20:StartGovernor()

        if p23 and not p20.EventRoots[p21] then
            p20.EventRoots[p21] = true
            p20:SetEventCount(p20.EventCount + 1)
        end
    end

    p20:WriteAll()
end

function t3.Release(p25, p26) -- line: 285
    local v37 = p25.Roots[p26]

    if not v37 then
        return
    end

    for _, v38 in ipairs(v37) do
        if v38.Emitter.Parent then
            v38.Emitter.Rate = v38.Rate
        end
    end

    p25.Roots[p26] = nil
    p25.RootEvents[p26] = nil
    p25.RootCount -= 1

    if p25.EventRoots[p26] then
        p25.EventRoots[p26] = nil
        p25:SetEventCount(p25.EventCount - 1)
    end

    if not (p25.RootCount > 0) then
        p25:StopGovernor()
        task.spawn(function() -- line: 311
            -- upvalues: p25 (copy)
            p25:SampleFrameRate(false)
        end)
    end
end

function t3.SetQuality(p27, p28) -- line: 316
    local EventPerformanceConfig = p27.Config.EventPerformanceConfig
    local v41 = math.round(math.clamp(p28, EventPerformanceConfig.MinQuality, (math.max(p27.Ceiling, EventPerformanceConfig.MinQuality))) * 100) / 100

    if v41 == p27.Quality then
        return
    end

    p27.Quality = v41
    p27.LastChange = os.clock()
    p27:Publish()
    p27:WriteAll()
end

function t3.Publish(p29) -- line: 330
    -- upvalues: Players (copy)
    local LocalPlayer = Players.LocalPlayer

    LocalPlayer:SetAttribute("EventPerformanceTier", p29:TierName())
    LocalPlayer:SetAttribute("EventPerformanceQuality", math.round(p29.Quality * 100) / 100)
end

function t3.LogStep(p30, p31, p32) -- line: 338
    if p30.Config.EventPerformanceConfig.DebugLog then
        print(string.format("[EventPerformance] quality %.2f (%s) fps %.0f target %.0f baseline %s events %d primary %s", p30.Quality, p30:TierName(), p31, p32, if p30.Baseline then tostring((math.round(p30.Baseline))) else "none", p30.EventCount, if p30.Primary then tostring(p30.Primary) else "none"))
    end
end

function t3.Judge(p33, p34) -- line: 348
    local EventPerformanceConfig = p33.Config.EventPerformanceConfig
    local elapsed = os.clock()

    if p33.Override or elapsed < p33.GraceUntil or elapsed - p33.LastChange < EventPerformanceConfig.SettleSeconds then
        p33.BadWindows = 0
        p33.GoodWindows = 0

        return
    end

    local TargetFps = EventPerformanceConfig.TargetFps

    if p33.Baseline then
        TargetFps = math.min(TargetFps, p33.Baseline * EventPerformanceConfig.BaselineShare)
    end

    p33.Windows += 1

    if p33.Windows % 5 == 0 then
        p33:LogStep(p34, TargetFps)
    end

    if p34 < TargetFps then
        p33.GoodWindows = 0
        p33.BadWindows += 1

        if not (p33.BadWindows < EventPerformanceConfig.BadWindows) then
            p33.BadWindows = 0
            p33:SetQuality(p33.Quality - EventPerformanceConfig.StepDown)
            p33:LogStep(p34, TargetFps)

            if p33.LastRaise and elapsed - p33.LastRaise < EventPerformanceConfig.RaiseRegret then
                p33.SoftCeiling = p33.Quality
                p33.SoftCeilingUntil = elapsed + EventPerformanceConfig.RaiseHold
            end
        end
    else
        p33.BadWindows = 0

        if p34 < TargetFps * EventPerformanceConfig.Headroom then
            p33.GoodWindows = 0
        else
            p33.GoodWindows += 1

            if not (p33.GoodWindows < EventPerformanceConfig.GoodWindows) then
                p33.GoodWindows = 0

                local Ceiling = p33.Ceiling

                if p33.SoftCeiling and elapsed < p33.SoftCeilingUntil then
                    Ceiling = math.min(Ceiling, p33.SoftCeiling)
                end

                if p33.Quality < Ceiling then
                    p33:SetQuality((math.min(p33.Quality + EventPerformanceConfig.StepUp, Ceiling)))
                    p33.LastRaise = elapsed
                    p33:LogStep(p34, TargetFps)
                end
            end
        end
    end
end

function t3.StartGovernor(p35) -- line: 407
    -- upvalues: RunService (copy)
    if p35.GovernorConnection then
        return
    end

    local EventPerformanceConfig = p35.Config.EventPerformanceConfig
    local n6 = 0
    local n7 = 0

    p35.BadWindows = 0
    p35.GoodWindows = 0
    p35.GovernorConnection = RunService.Heartbeat:Connect(function(p36) -- line: 416
        -- upvalues: p35 (copy), EventPerformanceConfig (copy), n6 (ref), n7 (ref)
        if not p35.Focused then
            n6 = 0
            n7 = 0

            return
        end

        if not (EventPerformanceConfig.HitchSeconds < p36) then
            n6 += 1
            n7 += p36

            if not (n7 < EventPerformanceConfig.WindowSeconds) then
                local v51 = n6 / n7

                n6 = 0
                n7 = 0
                p35:Judge(v51)
            end
        end
    end)
end

function t3.StopGovernor(p37) -- line: 438
    if p37.GovernorConnection then
        p37.GovernorConnection:Disconnect()
        p37.GovernorConnection = nil
    end
end

local function manualQualityTier(p38) -- line: 446
    local function v53() -- line: 447
        return UserSettings():GetService("UserGameSettings").SavedQualityLevel
    end

    local ok, result = pcall(v53)

    if not ok or result == Enum.SavedQualitySetting.Automatic then
        return nil
    end

    local Value = result.Value

    if Value <= p38.ManualQualityLow then
        return "Low"
    end

    if Value <= p38.ManualQualityMedium then
        return "Medium"
    end

    return "High"
end

local function deviceBaseTier() -- line: 464
    -- upvalues: UserInputService (copy), GuiService (copy)
    if not GuiService:IsTenFootInterface() and UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and not UserInputService.MouseEnabled then
        return "Medium"
    end

    return "High"
end

function t3.Recompute(p39) -- line: 478
    -- upvalues: UserInputService (copy), GuiService (copy), t1 (copy), t2 (copy), manualQualityTier (copy)
    local Tiers = p39.Config.EventPerformanceConfig.Tiers

    p39.SoftCeiling = nil

    if p39.Override then
        p39.Ceiling = 1
        p39:SetQuality(Tiers[p39.Override].Quality)
    else
        local v54 = manualQualityTier(p39.Config.EventPerformanceConfig)
        local v58 = t1[math.clamp(t2[v54 or (if GuiService:IsTenFootInterface() then "High" elseif UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and not UserInputService.MouseEnabled then "Medium" else "High")] + p39.SampledStep, 1, #t1)]

        if v54 then
            p39.Ceiling = Tiers[v54].Quality
        else
            p39.Ceiling = 1
        end

        p39:SetQuality(Tiers[v58].Quality)
    end
end

function t3.SampleFrameRate(p40, p41) -- line: 499
    -- upvalues: RunService (copy)
    local EventPerformanceConfig = p40.Config.EventPerformanceConfig

    task.wait(if p41 then EventPerformanceConfig.SampleDelay else EventPerformanceConfig.SettleSeconds)

    if p40.RootCount > 0 or p40.Sampling then
        return
    end

    p40.Sampling = true

    local n8 = 0
    local n9 = 0
    local connection = RunService.Heartbeat:Connect(function(p42) -- line: 508
        -- upvalues: EventPerformanceConfig (copy), n8 (ref), n9 (ref)
        if p42 <= EventPerformanceConfig.HitchSeconds then
            n8 += 1
            n9 += p42
        end
    end)

    task.wait(EventPerformanceConfig.SampleSeconds)
    connection:Disconnect()
    p40.Sampling = false

    if EventPerformanceConfig.SampleSeconds / 2 > n9 or p40.RootCount > 0 or not p40.Focused then
        return
    end

    local v59 = n8 / n9

    p40.Baseline = v59

    if not p40.JoinSampled then
        p40.JoinSampled = true

        if v59 < EventPerformanceConfig.FpsLow then
            p40.SampledStep = -2
        elseif v59 < EventPerformanceConfig.FpsMedium then
            p40.SampledStep = -1
        else
            p40.SampledStep = 0
        end

        p40:Recompute()
    end
end

function t3.Init(p43) -- line: 542
    -- upvalues: UserInputService (copy), GuiService (copy), Players (copy), t2 (copy)
    local LocalPlayer = Players.LocalPlayer

    local function readOverride() -- line: 545
        -- upvalues: p43 (copy), LocalPlayer (copy), t2 (copy)
        local EventQualityTier = LocalPlayer:GetAttribute("EventQualityTier")

        p43.Override = if t2[EventQualityTier] == nil then nil else EventQualityTier
        p43:Recompute()
    end

    LocalPlayer:GetAttributeChangedSignal("EventQualityTier"):Connect(readOverride)

    local function readMobile() -- line: 553
        -- upvalues: p43 (copy), LocalPlayer (copy), UserInputService (copy), GuiService (copy)
        local EventForceMobile = LocalPlayer:GetAttribute("EventForceMobile")

        p43.IsMobile = if type(EventForceMobile) ~= "boolean" then not GuiService:IsTenFootInterface() and UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and not UserInputService.MouseEnabled else EventForceMobile
    end

    LocalPlayer:GetAttributeChangedSignal("EventForceMobile"):Connect(readMobile)

    local EventForceMobile = LocalPlayer:GetAttribute("EventForceMobile")

    p43.IsMobile = if type(EventForceMobile) ~= "boolean" then not GuiService:IsTenFootInterface() and UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and not UserInputService.MouseEnabled else EventForceMobile

    local function v60() -- line: 560
        return UserSettings():GetService("UserGameSettings")
    end

    local ok, result = pcall(v60)

    if ok and result then
        result:GetPropertyChangedSignal("SavedQualityLevel"):Connect(function() -- line: 564
            -- upvalues: p43 (copy)
            p43:Recompute()
        end)
    end

    UserInputService.WindowFocused:Connect(function() -- line: 569
        -- upvalues: p43 (copy)
        p43.Focused = true
    end)
    UserInputService.WindowFocusReleased:Connect(function() -- line: 572
        -- upvalues: p43 (copy)
        p43.Focused = false
    end)

    local EventQualityTier = LocalPlayer:GetAttribute("EventQualityTier")

    p43.Override = if t2[EventQualityTier] == nil then nil else EventQualityTier
    p43:Recompute()
    p43:Publish()
    task.spawn(function() -- line: 579
        -- upvalues: p43 (copy)
        p43:SampleFrameRate(true)
    end)
end

return t3
