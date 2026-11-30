-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local v1 = RunService:IsClient()
local t1 = {
    Instance = script,
    ActiveEvents = {},
    Started = {},
    AtmosphereInstance = false,
    AtmosphereConnection = false,
    AtmosphereState = false,
    Beds = false,
    Primed = false,
    SkySuppressed = false,
    SkyUnderwater = false,
    WorldSky = false,
    WorldAtmosphere = false,
    AtmosphereHeld = false,
    AmbienceHeld = false,
    Deferred = nil,
    Light = {}
}

function t1.CutsceneActive(p1) -- line: 42
    -- upvalues: t1 (copy)
    if t1.SkySuppressed then
        return true
    end

    local Controllers = p1.Controllers
    local v2 = Controllers and rawget(Controllers, "Cutscene")

    if v2 and rawget(v2, "Sub") and v2:IsBusy() then
        return true
    end

    local v3 = Controllers and rawget(Controllers, "ThrowCinematic")
    local v4 = v3 and rawget(v3, "Sub")
    local v5 = v4 and rawget(v4, "RareShowcase")

    if v5 ~= nil and rawget(v5, "Active") == true then
        return true
    end

    local v6 = v4 and rawget(v4, "CatchMinigame")

    return v6 ~= nil and (v6:IsActive())
end

function t1.PrimaryEvent(p2) -- line: 61
    -- upvalues: t1 (copy)
    local n1 = (-1e999)
    local v7

    for v8, v9 in pairs(t1.ActiveEvents) do
        local v10 = v9 and p2.Config.MutationConfig.Mutations[v8]
        local v11 = v10 and (v10.Event or v8)

        if v11 and t1.Started[v11] then
            local v12 = v10.Priority or 0

            if n1 < v12 or v12 == n1 and v7 ~= nil and v11 < v7 then
                n1 = v12
                v7 = v11
            end
        end
    end

    return v7
end

function t1.IsPrimary(p3, p4) -- line: 77
    return p3:PrimaryEvent() == p4
end

function t1.Intensity(p5, p6) -- line: 81
    if p5:PrimaryEvent() == p6 then
        return 1
    end

    return p5.Config.EventPerformanceConfig.Stack.Secondary
end

function t1.RefreshLighting(p7, p8) -- line: 88
    -- upvalues: t1 (copy)
    local v13 = p7:PrimaryEvent()
    local v14 = v13 and rawget(t1, v13)
    local v15 = v14 and rawget(v14, "Lighting")
    local LightingDirector = p7.Controllers.Map.LightingDirector

    if v15 then
        LightingDirector:Set("Weather", LightingDirector.Priority.Weather, v15, p8)
    else
        LightingDirector:Clear("Weather", p8)
    end

    p7:RefreshSky()
    p7:RefreshNight()
    p7:WatchAtmosphere()

    local EventPerformanceManager = p7.EventPerformanceManager

    if EventPerformanceManager and EventPerformanceManager.SetPrimary then
        EventPerformanceManager:SetPrimary(v13)
    end
end

function t1.RefreshNight(p9) -- line: 109
    -- upvalues: t1 (copy)
    local v16 = p9:PrimaryEvent()

    for _, child in ipairs(script:GetChildren()) do
        local v17 = rawget(t1, child.Name)

        if v17 and t1.Started[child.Name] and rawget(v17, "NightClock") and rawget(v17, "SetNight") then
            v17:SetNight(child.Name == v16)
        end
    end
end

local t2 = {
    "Density",
    "Offset",
    "Glare",
    "Haze"
}
local t3 = {
    "Color",
    "Decay"
}

function t1.AtmosphereTarget(p10) -- line: 124
    -- upvalues: t1 (copy)
    if p10:CutsceneActive() then
        return nil
    end

    local v18 = p10:PrimaryEvent()

    v18 = v18 and rawget(t1, v18)

    return v18 and rawget(v18, "Atmosphere") or t1.WorldAtmosphere or nil
end

function t1.SetWorldAtmosphere(p11, p12) -- line: 133
    -- upvalues: t1 (copy)
    t1.WorldAtmosphere = p12 or false
    p11:WatchAtmosphere()
end

function t1.SwimUnderwater(p13) -- line: 138
    local Controllers = p13.Controllers
    local v19 = Controllers and rawget(Controllers, "Character")
    local v20 = v19 and rawget(v19, "Swimming")

    return v20 ~= nil and rawget(v20, "Underwater") == true
end

function t1.Submerged(p14) -- line: 145
    local Controllers = p14.Controllers
    local v21 = Controllers and rawget(Controllers, "ThrowCinematic")
    local v22 = v21 and rawget(v21, "Sub")
    local v23 = v22 and rawget(v22, "Effects")

    if v23 == nil or rawget(v23, "Submerged") ~= true then
        return (p14:SwimUnderwater())
    end

    return true
end

function t1.StepAmbience(p15, p16) -- line: 156
    -- upvalues: SoundService (copy), t1 (copy)
    local Mutations = SoundService:FindFirstChild("Mutations")

    if not Mutations then
        return false
    end

    local Beds = t1.Beds

    if not Beds then
        Beds = {}
        t1.Beds = Beds
    end

    local Started = t1.Started
    local v24 = p15:PrimaryEvent()
    local v25 = if t1.AmbienceHeld then 0 elseif p15:CutsceneActive() then 0.35 else 1
    local v27 = 1 - math.exp(-p16 / 1.2)
    local v28 = false

    for _, child in ipairs(Mutations:GetChildren()) do
        local v29 = child:IsA("Sound") and string.match(child.Name, "^(.-)Bed$")

        if v29 then
            local v30 = Beds[child]

            if not v30 then
                v30 = {
                    Level = 0,
                    Base = child.Volume
                }
                Beds[child] = v30
                child.Volume = 0
            end

            local v31 = if Started[v29] and v29 == v24 then v25 else 0

            v30.Level += (v31 - v30.Level) * v27

            if v30.Level > 0.01 then
                child.Volume = v30.Base * v30.Level

                if not child.IsPlaying then
                    child:Play()
                end

                v28 = true
            elseif child.IsPlaying then
                child:Stop()
            end
        end
    end

    return v28
end

function t1.StepAtmosphere(p17, p18) -- line: 197
    -- upvalues: Lighting (copy), t1 (copy), t2 (copy), t3 (copy)
    local v32 = p17:StepAmbience(p18)
    local v33 = p17:AtmosphereTarget()
    local AtmosphereState = t1.AtmosphereState
    local v35 = 1 - math.exp(-p18 / 1.1)

    for _, v36 in ipairs(t2) do
        local v37 = v33 and v33[v36] or 0

        AtmosphereState[v36] += (v37 - AtmosphereState[v36]) * v35
    end

    if v33 then
        for _, v38 in ipairs(t3) do
            AtmosphereState[v38] = AtmosphereState[v38]:Lerp(v33[v38] or AtmosphereState[v38], v35)
        end
    end

    local AtmosphereInstance = t1.AtmosphereInstance
    local v39 = true

    if v33 then
    elseif AtmosphereState.Density < 0.003 and AtmosphereState.Haze < 0.01 then
        if AtmosphereInstance then
            AtmosphereInstance:Destroy()
            t1.AtmosphereInstance = false
        end

        v39 = false
    end

    if not v39 then
        local AtmosphereConnection = t1.AtmosphereConnection

        if AtmosphereConnection and not v32 then
            AtmosphereConnection:Disconnect()
            t1.AtmosphereConnection = false
        end
    else
        if not AtmosphereInstance then
            AtmosphereInstance = Instance.new("Atmosphere")
            AtmosphereInstance.Name = "EventAtmosphere"
            t1.AtmosphereInstance = AtmosphereInstance
            AtmosphereInstance.Destroying:Once(function() -- line: 230
                -- upvalues: AtmosphereInstance (ref), t1 (copy)
                if t1.AtmosphereInstance == AtmosphereInstance then
                    t1.AtmosphereInstance = false
                end
            end)
        end

        for _, v40 in ipairs(t2) do
            local v41 = AtmosphereState[v40]
            local AtmosphereInstance2 = AtmosphereInstance

            AtmosphereInstance2[v40] = v41
        end

        for _, v42 in ipairs(t3) do
            local v43 = AtmosphereState[v42]
            local AtmosphereInstance2 = AtmosphereInstance

            AtmosphereInstance2[v42] = v43
        end

        local Lighting2 = if p17:Submerged() or t1.AtmosphereHeld then nil else Lighting

        if AtmosphereInstance.Parent ~= Lighting2 then
            AtmosphereInstance.Parent = Lighting2
        end
    end
end

function t1.WatchAtmosphere(p19) -- line: 248
    -- upvalues: RunService (copy), v1 (copy), t1 (copy)
    if not v1 or t1.AtmosphereConnection then
        return
    elseif not t1.AtmosphereState then
        t1.AtmosphereState = {
            Density = 0,
            Offset = 0,
            Glare = 0,
            Haze = 0,
            Color = Color3.fromRGB(199, 199, 199),
            Decay = Color3.fromRGB(106, 112, 125)
        }
    end

    t1.AtmosphereConnection = RunService.Heartbeat:Connect(function(p20) -- line: 262
        -- upvalues: p19 (copy)
        p19:StepAtmosphere(p20)
    end)
end

function t1.HoldBaseSky(p21, p22) -- line: 267
    -- upvalues: t1 (copy)
    local clone = p22:Clone()

    t1.BaseSkyInstance = p22
    p22.Destroying:Once(function() -- line: 270
        -- upvalues: p21 (copy), p22 (copy), clone (copy), t1 (copy)
        if rawget(t1, "BaseSkyInstance") == p22 then
            p21:HoldBaseSky(clone)
            task.defer(p21.RefreshSky, p21)
        end
    end)
end

function t1.BaseSky(p23) -- line: 279
    -- upvalues: Lighting (copy), t1 (copy)
    if rawget(t1, "BaseSkyCaptured") then
        return t1.WorldSky or rawget(t1, "BaseSkyInstance")
    end

    t1.BaseSkyCaptured = true

    local Sky = Lighting:FindFirstChildOfClass("Sky")

    if Sky then
        p23:HoldBaseSky(Sky)
    end

    return t1.WorldSky or rawget(t1, "BaseSkyInstance")
end

function t1.SetWorldSky(p24, p25) -- line: 290
    -- upvalues: t1 (copy)
    p24:BaseSky()
    t1.WorldSky = p25 or false
    p24:RefreshSky()
end

function t1.TakeSky(_, p27) -- line: 296
    local Sky = p27:FindFirstChildOfClass("Sky")

    if not Sky then
        return nil
    end

    Sky.Parent = nil

    return Sky
end

function t1.RefreshSky(p28) -- line: 305
    -- upvalues: Lighting (copy), t1 (copy)
    p28:BaseSky()

    if p28:SwimUnderwater() then
        return
    end

    local v45 = p28:PrimaryEvent()

    v45 = v45 and rawget(t1, v45)

    local v46 = v45 and rawget(v45, "Sky")

    if t1.SkySuppressed or t1.SkyUnderwater or not v46 then
        v46 = p28:BaseSky()
    end

    local Sky = Lighting:FindFirstChildOfClass("Sky")

    if Sky == v46 then
        return
    end

    if Sky then
        Sky.Parent = nil
    end

    if v46 then
        v46.Parent = Lighting
    end

    p28.Controllers.Map.LightingDirector:Rebase("Sky")
end

function t1.TweenModel(p29, p30, p31, p32, p33, p34) -- line: 332
    -- upvalues: TweenService (copy)
    local CFrameValue = Instance.new("CFrameValue")

    CFrameValue.Value = p30:GetPivot()
    CFrameValue.Parent = p30
    p29:AddInstance(CFrameValue)
    p29:Connect(CFrameValue.Changed, function(p35) -- line: 339
        -- upvalues: p30 (copy)
        if p30 and p30.Parent then
            p30:PivotTo(p35)
        end
    end)
    TweenService:Create(CFrameValue, TweenInfo.new(p32, p33, p34), {
        Value = p31
    }):Play()
end

function t1.SplitWideEmitters(_, p37, p38) -- line: 353
    local t4 = {}

    for _, child in ipairs(p37:GetChildren()) do
        if child:IsA("BasePart") then
            local t5 = {}

            for _, child in ipairs(child:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    table.insert(t5, child)
                end
            end

            if #t5 ~= 0 then
                local Size = child.Size
                local v49 = math.max(math.round(Size.X / p38), 1)
                local v52 = math.max(math.round(Size.Z / p38), 1)

                if not (math.max(Size.X, Size.Z) < 200) then
                    if v49 * v52 <= 1 then
                        if Size.X >= Size.Z then
                            v49 = 2
                        else
                            v52 = 2
                        end
                    end

                    local v53 = v49 * v52
                    local v56 = Vector3.new(Size.X / v49, Size.Y, Size.Z / v52)

                    for i = 1, v49 do
                        for j = 1, v52 do
                            local Part = Instance.new("Part")

                            Part.Name = child.Name .. "Tile"
                            Part.Anchored = true
                            Part.CanCollide = false
                            Part.CanQuery = false
                            Part.CanTouch = false
                            Part.CastShadow = false
                            Part.Transparency = 1
                            Part.Size = v56
                            Part.CFrame = child.CFrame * CFrame.new(-Size.X / 2 + (i - 0.5) * v56.X, 0, -Size.Z / 2 + (j - 0.5) * v56.Z)

                            for _, v57 in ipairs(t5) do
                                local clone = v57:Clone()

                                clone.Rate = v57.Rate / v53
                                clone.Parent = Part
                                t4[clone] = v53
                            end

                            Part.Parent = child
                        end
                    end

                    for _, v58 in ipairs(t5) do
                        v58:Destroy()
                    end
                end
            end
        end
    end

    return t4
end

local function stripDecks(p39, p40) -- line: 423
    for _, descendant in ipairs(p39:GetDescendants()) do
        if descendant:IsA("BasePart") and not (math.max(descendant.Size.X, descendant.Size.Z) < p40.DeckSpan) then
            local t6 = {}
            local n2 = 0

            for _, child in ipairs(descendant:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    n2 += child.Rate * (child.Lifetime.Min + child.Lifetime.Max) / 2
                    table.insert(t6, child)
                end
            end

            if p40.DeckLiveMin <= n2 then
                for _, v59 in ipairs(t6) do
                    v59:Destroy()
                end
            end
        end
    end
end

local self = setmetatable({}, {
    __mode = "k"
})

function t1.SetModelParticles(p41, p42, p43) -- line: 445
    -- upvalues: stripDecks (copy), self (copy)
    local EventPerformanceManager = p41.EventPerformanceManager
    local v61 = EventPerformanceManager ~= nil and EventPerformanceManager:TierName() ~= "High"
    local v62 = EventPerformanceManager ~= nil and EventPerformanceManager:TierName() == "Low"
    local v63

    if p43 then
        local v64 = self[p42]

        if v64 then
            v63 = v64
        else
            local EventPerformanceConfig = p41.Config.EventPerformanceConfig

            if not EventPerformanceConfig.IslandDecks then
                stripDecks(p42, EventPerformanceConfig)
            end

            v63 = p41:SplitWideEmitters(p42, if EventPerformanceManager then EventPerformanceManager:TileTarget() else 140)
            self[p42] = v63
        end
    end

    for _, descendant in ipairs(p42:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = p43
        elseif p43 and v61 and descendant:IsA("BasePart") then
            descendant.CastShadow = false

            if v62 and descendant.Transparency > 0 and descendant.Transparency <= 0.3 then
                descendant.Transparency = 0
            end
        end
    end

    if EventPerformanceManager then
        if p43 then
            local v65 = string.match(p42.Name, "^(.-)Model_Client$")

            if not v65 then
                warn(string.format("[MutationEvent] event model %s is not named <Event>Model_Client: no stack intensity", p42.Name))
            end

            EventPerformanceManager:Apply(p42, v63, true, v65)
        else
            EventPerformanceManager:Release(p42)
        end
    end
end

function t1.TakeBody(p44, p45, p46) -- line: 490
    local v66 = p45:FindFirstChild(p46)

    if not v66 then
        return
    end

    v66.Parent = nil
    p44:AddInstance(v66)

    for _, child in ipairs(v66:GetChildren()) do
        local t9 = {}

        for _, child in ipairs(child:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                table.insert(t9, child)
            end
        end

        if #t9 > 0 then
            p44.BodyEmitters[child.Name] = t9
        end
    end
end

function t1.AttachBodies(p47) -- line: 513
    -- upvalues: Players (copy)
    for _, player in ipairs(Players:GetPlayers()) do
        p47:WatchPlayer(player)
    end

    p47:Connect(Players.PlayerAdded, function(p48) -- line: 518
        -- upvalues: p47 (copy)
        p47:WatchPlayer(p48)
    end)
    p47:Connect(Players.PlayerRemoving, function(p49) -- line: 522
        -- upvalues: p47 (copy)
        local Character = p49.Character

        if Character then
            p47:DropBody(Character)
        end
    end)
end

function t1.WatchPlayer(p50, p51) -- line: 530
    -- upvalues: Players (copy)
    local EventPerformanceManager = p50.EventPerformanceManager

    if EventPerformanceManager and EventPerformanceManager:TierName() == "Low" and p51 ~= Players.LocalPlayer then
        return
    end

    p50:Connect(p51.CharacterAdded, function(p52) -- line: 536
        -- upvalues: p50 (copy)
        p50:AttachBody(p52)
    end)
    p50:Connect(p51.CharacterRemoving, function(p53) -- line: 540
        -- upvalues: p50 (copy)
        p50:DropBody(p53)
    end)

    if p51.Character then
        p50:AttachBody(p51.Character)
    end
end

function t1.AttachBody(p54, p55) -- line: 549
    local BodyEmitters = p54.BodyEmitters

    p54:Task(task.spawn(function() -- line: 552
        -- upvalues: p54 (copy), p55 (copy), BodyEmitters (copy)
        local v67 = p54.Utils.Common.WaitFor.Child(p55, "Humanoid", 10)

        if v67 and v67:IsA("Humanoid") and v67.RigType == Enum.HumanoidRigType.R15 then
            for v68, v69 in pairs(BodyEmitters) do
                local v70 = p54.Utils.Common.WaitFor.Child(p55, v68, 10)

                if p54.BodyEmitters ~= BodyEmitters or not p55.Parent then
                    return
                end

                if v70 and v70:IsA("BasePart") then
                    local v71 = p54.BodyClones[p55]

                    if not v71 then
                        v71 = {}
                        p54.BodyClones[p55] = v71
                    end

                    for _, v72 in ipairs(v69) do
                        local clone = v72:Clone()

                        clone.Parent = v70
                        table.insert(v71, clone)
                    end
                end
            end
        end
    end))
end

function t1.DropBody(p56, p57) -- line: 584
    local v73 = p56.BodyClones[p57]

    if v73 then
        p56.BodyClones[p57] = nil

        for _, v74 in ipairs(v73) do
            v74:Destroy()
        end
    end
end

function t1.SetBodyParticles(p58, p59) -- line: 595
    for _, v75 in pairs(p58.BodyClones) do
        for _, v76 in ipairs(v75) do
            if v76.Parent then
                v76.Enabled = p59
            end
        end
    end
end

function t1.Get(p60, p61) -- line: 605
    return p60.Config.MutationConfig.Mutations[p61]
end

function t1.PlayStartSound(_, p63) -- line: 609
    -- upvalues: SoundService (copy)
    local Mutations = SoundService:FindFirstChild("Mutations")
    local v77 = Mutations and Mutations:FindFirstChild(p63.Data.Event or p63.Name)

    if v77 and v77:IsA("Sound") then
        v77:Play()
    end
end

function t1.NotifyStarted(p64, p65) -- line: 617
    local v78 = p64.Controllers and p64.Controllers.Hud.MapNotifications

    if v78 then
        v78:Event(p65.Data.EventName or p65.Data.Event or p65.Name, p65.Data.SurfaceColor)
    end
end

function t1.BeginStage(p66, p67, p68) -- line: 626
    local EventStage = p66.EventStage

    if not EventStage then
        return
    end

    local Begin = EventStage.Begin
    local ok, result = pcall(Begin, EventStage, p67, p68)

    if not ok then
        warn(string.format("[MutationEvent] %s stage failed to start: %s", p67, (tostring(result))))
    end
end

function t1.FinishStage(p69, p70) -- line: 638
    local EventStage = p69.EventStage

    if not EventStage then
        return
    end

    local Finish = EventStage.Finish
    local ok, result = pcall(Finish, EventStage, p70)

    if not ok then
        warn(string.format("[MutationEvent] %s stage failed to finish: %s", p70, (tostring(result))))
    end
end

function t1.WantsLight(p71) -- line: 650
    local v79 = p71.PlayerData:Get()

    if not v79 then
        return false
    end

    local v80 = v79.Settings and v79.Settings.WeatherEffects

    if v80 == "Light" then
        return true
    end

    local v81 = v79.Stats and tonumber(v79.Stats.SecondsPlayed) or 0
    local Moments = rawget(p71.Controllers, "Moments")

    if Moments then
        v81 = math.max(v81, Moments:TotalPlayed())
    end

    if v81 < p71.Config.MomentsConfig.SOFT_WEATHER_MINUTES * 60 then
        return true
    end

    if v80 == "Full" then
        return false
    end

    local EventPerformanceManager = p71.EventPerformanceManager

    return EventPerformanceManager ~= nil and EventPerformanceManager:TierName() == "Low"
end

function t1.Upgrade(p72) -- line: 674
    -- upvalues: t1 (copy)
    local t10 = {}

    for v82 in pairs(t1.Light) do
        local v83 = t1.Started[v82] and rawget(t1, v82)

        if v83 then
            table.insert(t10, {
                Event = v82,
                Sub = v83
            })
        end
    end

    table.clear(t1.Light)

    if #t10 == 0 then
        return
    end

    local function startAll() -- line: 686
        -- upvalues: t10 (copy), t1 (copy)
        for _, v84 in ipairs(t10) do
            if t1.Started[v84.Event] then
                local Start = v84.Sub.Start
                local Sub = v84.Sub
                local ok, result = pcall(Start, Sub)

                if not ok then
                    warn(string.format("[MutationEvent] %s failed to start: %s", v84.Event, (tostring(result))))
                end
            end
        end
    end

    local v85 = p72.Controllers and p72.Controllers.Map.EventFlash

    if v85 then
        v85:Play(startAll, nil, t10[1].Event)
    else
        startAll()
    end
end

function t1.Downgrade(p73) -- line: 705
    -- upvalues: t1 (copy)
    local v86 = false

    for v87 in pairs(t1.Started) do
        local v88 = rawget(t1, v87)

        if v88 and not t1.Light[v87] then
            t1.Light[v87] = true
            v86 = true
            v88:End()
        end
    end

    if v86 then
        task.delay(8, function() -- line: 718
            -- upvalues: p73 (copy), t1 (copy)
            if next(t1.Light) then
                p73:RefreshLighting(3)
            end
        end)
    end
end

function t1.RefreshMode(p74, p75) -- line: 725
    -- upvalues: t1 (copy)
    if p74:WantsLight() then
        if not p75 then
            p74:Downgrade()
        end
    elseif next(t1.Light) and not p74:CutsceneActive() then
        p74:Upgrade()
    end
end

function t1.Begin(p76, p77) -- line: 737
    -- upvalues: t1 (copy)
    local v89 = p76:WantsLight()

    local function startOne(p78) -- line: 740
        -- upvalues: p76 (copy), v89 (copy), t1 (copy)
        if not p78.Sub or not p78.Sub.Start or p76.ActiveEvents[p78.Name] ~= true then
            return
        end

        local v90 = p78.Data.Event or p78.Name

        t1.Started[v90] = true

        if v89 then
            t1.Light[v90] = true
            p76:RefreshLighting(3)
        else
            t1.Light[v90] = nil

            local function v91() -- line: 752
                -- upvalues: p78 (copy)
                p78.Sub:Start()
            end

            local ok, result = pcall(v91)

            if not ok then
                t1.Started[v90] = nil
                warn(string.format("[MutationEvent] %s failed to start: %s", p78.Name, (tostring(result))))

                if rawget(p78.Sub, "StopOverture") then
                    p78.Sub:StopOverture()
                    p78.Sub:RestoreMusic(1)
                end
            end
        end
    end

    local function startAll() -- line: 765
        -- upvalues: p77 (copy), startOne (copy)
        for v92, v93 in ipairs(p77) do
            if v92 == 1 then
                startOne(v93)
            else
                task.delay((v92 - 1) * 0.06, startOne, v93)
            end
        end
    end

    if not p76.Primed then
        startAll()

        return
    end

    if p76:CutsceneActive() then
        local Deferred = t1.Deferred

        if Deferred then
            for _, v94 in ipairs(p77) do
                table.insert(Deferred, v94)
            end
        else
            local v95 = table.clone(p77)

            t1.Deferred = v95
            task.spawn(function() -- line: 790
                -- upvalues: p76 (copy), v95 (copy), t1 (copy)
                repeat
                    task.wait(0.25)
                until not p76:CutsceneActive()

                t1.Deferred = nil

                local t12 = {}

                for _, v96 in ipairs(v95) do
                    if p76.ActiveEvents[v96.Name] == true then
                        table.insert(t12, v96)
                    end
                end

                if #t12 > 0 then
                    p76:Begin(t12)
                end
            end)
        end
    else
        local function announceAll() -- line: 808
            -- upvalues: p76 (copy), p77 (copy)
            for _, v97 in ipairs(p77) do
                p76:NotifyStarted(v97)
            end
        end

        local Controllers = p76.Controllers

        Controllers = Controllers and rawget(p76.Controllers, "ThrowCinematic")

        if Controllers and Controllers.Active == true then
            for _, v98 in ipairs(p77) do
                p76:PlayStartSound(v98)
            end

            startAll()

            local spawn = task.spawn
            local Controllers2 = Controllers

            spawn(function() -- line: 820
                -- upvalues: p76 (copy), p77 (copy), Controllers2 (copy)
                local v99 = os.clock() + 120

                repeat
                    task.wait(0.25)
                until Controllers2.Active ~= true or v99 <= os.clock()

                for _, v100 in ipairs(p77) do
                    if p76.ActiveEvents[v100.Name] == true then
                        p76:NotifyStarted(v100)
                    end
                end
            end)
        else
            local v101 = p76.Controllers and p76.Controllers.Map.EventFlash
            local v102 = p77[1]

            local function fire() -- line: 837
                -- upvalues: p76 (copy), p77 (copy), v89 (copy), startAll (copy), announceAll (copy), v102 (copy), v101 (copy)
                for _, v103 in ipairs(p77) do
                    p76:PlayStartSound(v103)
                end

                local v104, startAll2, announceAll2, v105, v106

                if v89 then
                    v106 = true
                elseif v101 then
                    v104 = v101
                    startAll2 = startAll
                    announceAll2 = announceAll
                    v105 = v102 and (v102.Data.Event or v102.Name)
                    v106 = false
                else
                    v106 = true
                end

                if not v106 then
                    v104:Play(startAll2, announceAll2, v105)
                else
                    startAll()

                    for _, v107 in ipairs(p77) do
                        p76:NotifyStarted(v107)
                    end
                end
            end

            local v108 = not v89

            if v108 then
                if v101 then
                    if v102 then
                        v108 = v102.Sub
                        v108 = v108 and rawget(v102.Sub, "Overture")
                    else
                        v108 = v102
                    end
                else
                    v108 = v101
                end
            end

            local result

            if v108 then
                local Sub = v102.Sub
                local ok

                ok, result = pcall(v108, Sub)

                if not ok then
                    warn(string.format("[MutationEvent] %s overture failed: %s", v102.Name, (tostring(result))))
                    result = nil
                end
            end

            if result then
                local t13 = {}

                v102.Sub.LeadIn = t13

                local delay = task.delay
                local Controllers2 = Controllers

                delay(result, function() -- line: 862
                    -- upvalues: p76 (copy), p77 (copy), v102 (copy), fire (copy), t13 (copy), Controllers2 (copy)
                    if v102.Sub.LeadIn ~= t13 then
                        return
                    end

                    local t14 = {}

                    for _, v109 in ipairs(p77) do
                        if p76.ActiveEvents[v109.Name] == true then
                            table.insert(t14, v109)
                        end
                    end

                    local v110 = p76:CutsceneActive() or Controllers2 and Controllers2.Active == true

                    if #t14 ~= 0 and not v110 then
                        fire()

                        return
                    end

                    v102.Sub:StopOverture()
                    v102.Sub:RestoreMusic(1)

                    if #t14 > 0 then
                        p76:Begin(t14)
                    end
                end)
            else
                fire()
            end
        end
    end
end

function t1.Check(p79) -- line: 889
    -- upvalues: ReplicatedStorage (copy), t1 (copy)
    local Mutation = ReplicatedStorage.Shared.Modules.Items.Mutation
    local SortedMutations = rawget(t1, "SortedMutations")

    if not SortedMutations then
        SortedMutations = {}

        for v111, v112 in pairs(p79.Config.MutationConfig.Mutations) do
            table.insert(SortedMutations, {
                Name = v111,
                Data = v112
            })
        end

        table.sort(SortedMutations, function(p80, p81) -- line: 899
            return (p80.Data.Priority or 0) > (p81.Data.Priority or 0)
        end)
        t1.SortedMutations = SortedMutations
    end

    local t16 = {}

    for _, v113 in ipairs(SortedMutations) do
        local Name, Data = v113.Name, v113.Data

        if not Data.FollowsEvent then
            local Attribute = Mutation:GetAttribute(Name)
            local v114 = Attribute ~= nil and Attribute > 0
            local v115 = p79.ActiveEvents[Name] == true
            local v117 = rawget(p79, Data.Event or Name)

            if v114 then
                if not v115 then
                    p79.ActiveEvents[Name] = true
                    table.insert(t16, {
                        Name = Name,
                        Data = Data,
                        Sub = v117,
                        Seconds = Attribute
                    })
                end
            elseif v115 then
                p79.ActiveEvents[Name] = false

                local v118 = Data.Event or Name

                t1.Started[v118] = nil

                if t1.Light[v118] then
                    t1.Light[v118] = nil

                    if v117 and rawget(v117, "SetNight") then
                        v117:SetNight(false)
                    end

                    p79:RefreshLighting(3)
                elseif v117 and v117.End then
                    v117:End()
                end
            end
        end
    end

    if #t16 > 0 then
        p79:Begin(t16)
    end

    p79.Primed = true
end

function t1.Init(p82) -- line: 947
    -- upvalues: ReplicatedStorage (copy)
    p82:BaseSky()

    local t18 = {}

    for _, child in pairs(script:GetChildren()) do
        if child.Name ~= "Template" then
            local Name = child.Name
            local v119 = require(child)

            v119.Instances = {}
            v119.Connections = {}
            v119.Threads = {}
            v119.BodyEmitters = {}
            v119.BodyClones = {}

            function v119.Clean(p83) -- line: 964
                -- upvalues: Name (copy)
                local EventStage = p83.EventStage

                if EventStage then
                    EventStage:Drop(Name)
                end

                for _, v120 in pairs(p83.Instances) do
                    v120:Destroy()
                end

                table.clear(p83.Instances)

                for _, v121 in pairs(p83.Connections) do
                    v121:Disconnect()
                end

                table.clear(p83.Connections)

                for _, v122 in pairs(p83.Threads) do
                    local cancel = task.cancel

                    pcall(cancel, v122)
                end

                table.clear(p83.Threads)

                for _, v123 in pairs(p83.BodyClones) do
                    for _, v124 in ipairs(v123) do
                        v124:Destroy()
                    end
                end

                p83.BodyEmitters = {}
                p83.BodyClones = {}
            end

            function v119.AddInstance(p84, p85) -- line: 994
                table.insert(p84.Instances, p85)
            end

            function v119.Task(p86, p87) -- line: 998
                table.insert(p86.Threads, p87)
            end

            function v119.Connect(p88, p89, p90) -- line: 1002
                local connection = p89:Connect(p90)

                table.insert(p88.Connections, connection)
            end

            p82[Name] = v119
            setmetatable(v119, {
                __index = p82
            })
            table.insert(t18, Name)
        end
    end

    for _, v125 in pairs(t18) do
        local v126 = p82[v125]

        if rawget(v126, "Init") then
            v126:Init()
        end
    end

    local Mutation = ReplicatedStorage.Shared.Modules.Items.Mutation
    local v127 = false

    for v128 in pairs(p82.Config.MutationConfig.Mutations) do
        Mutation:GetAttributeChangedSignal(v128):Connect(function() -- line: 1024
            -- upvalues: p82 (copy), v127 (ref)
            if not v127 then
                v127 = true
                task.defer(function() -- line: 1029
                    -- upvalues: p82 (copy), v127 (ref)
                    v127 = false
                    p82:Check()
                end)
            end
        end)
    end

    p82.PlayerData:OnUpdate("Settings", function() -- line: 1036
        -- upvalues: p82 (copy)
        p82:RefreshMode(false)
    end)
    task.spawn(function() -- line: 1040
        -- upvalues: p82 (copy)
        while true do
            p82:Check()
            p82:RefreshMode(true)
            task.wait(5)
        end
    end)
    p82:Check()
end

return t1
