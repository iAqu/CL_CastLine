-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ContentProvider = game:GetService("ContentProvider")
local ContextActionService = game:GetService("ContextActionService")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local IceFishingConfig = require(ReplicatedStorage.Shared.Config.IceFishingConfig)
local HideOthers = require(script.HideOthers)
local Hud = require(script.Hud)
local Scene = require(script.Scene)
local StageCard = require(script.StageCard)
local Tension = require(script.Tension)
local Theme = require(script.Theme)
local t1 = {
    require(script.Merchant),
    require(script.Rewards)
}
local t2 = {}
local t3 = {
    [8] = "U10GenShinySting",
    [9] = "U10GenShinySting",
    [10] = "DivineHarp"
}
local t4 = {
    [6] = 0.3,
    [7] = 0.6
}
local v1 = Color3.fromRGB(255, 160, 150)
local v2 = Color3.fromRGB(125, 255, 143)
local t5 = {
    Waiting = true,
    Watch = true,
    Rising = true,
    Reeling = true
}
local t6 = {
    0, 2, 4, 5, 7, 9, 11, 12,
    14, 16
}
local v3 = Color3.new(1, 1, 1)
local v4 = Color3.fromRGB(255, 120, 110)
local v5 = Color3.fromRGB(255, 221, 87)
local t7 = {
    "CatchCommon",
    "CatchCommon",
    "CatchCommon",
    "CatchRare",
    "CatchRare",
    "CatchRare",
    "CatchVeryRare",
    "CatchVeryRare",
    "CatchLegendary",
    "CatchMythic"
}

local function power(p1) -- line: 175
    return 0.6 + p1 * 0.07
end

local function lerp(p2, p3, p4) -- line: 179
    return p2 + (p3 - p2) * p4
end

local function safely(p5, p6) -- line: 183
    local ok, result = pcall(p6)

    if not ok then
        warn(string.format("ice_fishing_%s_failed: %s", p5, (tostring(result))))
    end
end

local function percent(p7) -- line: 190
    return (math.floor(p7 * 100 + 0.5))
end

function t2.CatchPercent(p8, p9, p10, p11) -- line: 194
    -- upvalues: IceFishingConfig (copy)
    return (math.floor(IceFishingConfig.CatchChance(p8.SwingLevel or 1, p8.StageIndex or 1, p9, p10 or p8.Data.Perks.Luck, p11 or p8.SwingMisses) * 100 + 0.5))
end

local function ringTag(p12, p13) -- line: 198
    if p12 * 2 - 1 <= p13 then
        return "Ring x2"
    end

    return "Ring bonus"
end

function t2.BoostChance(p14) -- line: 202
    local DropOdds = p14.DropOdds

    if DropOdds then
        task.delay(0.3, function() -- line: 207
            -- upvalues: p14 (copy), DropOdds (copy)
            if p14.Mode ~= "Watch" or not p14.RingHit or p14.DropOdds ~= DropOdds then
                return
            end

            local Hud = p14.Hud
            local Outside, Ring, Outside2 = DropOdds.Outside, DropOdds.Ring, DropOdds.Outside

            Hud:BoostChance(Outside, Ring, DropOdds.Ring >= Outside2 * 2 - 1 and "Ring x2" or "Ring bonus")
        end)
    end
end

function t2.BonusPercents(p15) -- line: 214
    local v8 = p15:CatchPercent(false, 0, 0)
    local v9 = p15:CatchPercent(false, nil, 0)

    return v9 - v8, p15:CatchPercent(false) - v9
end

function t2.Remote(p16) -- line: 220
    return p16.Events.Client("IceFishing")
end

function t2.Send(p17, ...) -- line: 224
    p17:Remote():Fire(true, ...)
end

function t2.PlaySound(p18, p19) -- line: 228
    return p18.Modules.Sound.Play(p19)
end

function t2.Pulse(p20, p21) -- line: 232
    local Haptics = rawget(p20.Controllers.Input, "Haptics")

    if Haptics then
        Haptics:Pulse(p21)
    end
end

function t2.RarityColor(p22, p23) -- line: 239
    -- upvalues: v3 (copy)
    local v10 = p22.Content.Item.Fish:Get(p23, true)
    local v11 = v10 and v10.Rarity

    if not v11 then
        return v3
    end

    return p22.Config.PolishConfig.P14.Tints[v11] or p22.Content.Colors:RarityToColor3(v11)
end

function t2.WireShards(p24) -- line: 248
    -- upvalues: IceFishingConfig (copy)
    local v12 = p24.PlayerData:Get() or {}

    p24.Hud:SetWallet(tonumber(v12[IceFishingConfig.Currency]) or 0)

    if p24.ShardsWired then
        return
    end

    p24.ShardsWired = true
    p24.PlayerData:OnUpdate(IceFishingConfig.Currency, function(p25) -- line: 255
        -- upvalues: p24 (copy)
        local v14 = tonumber(p25)

        if v14 then
            p24.Hud:SetWallet(v14)
        end
    end)
end

function t2.PreloadStageArt(_) -- line: 263
    -- upvalues: ContentProvider (copy), IceFishingConfig (copy)
    local t8 = {}

    for i = 1, IceFishingConfig.ReleasedStages do
        local ImageLabel = Instance.new("ImageLabel")

        ImageLabel.Image = string.format("rbxassetid://%d", IceFishingConfig.Stages[i].Art)
        table.insert(t8, ImageLabel)
    end

    local function v15() -- line: 270
        -- upvalues: t8 (copy), ContentProvider (copy)
        ContentProvider:PreloadAsync(t8)
    end

    local ok, result = pcall(v15)

    if not ok then
        warn(string.format("ice_stage_preload_failed: %s", (tostring(result))))
    end

    for _, v16 in ipairs(t8) do
        v16:Destroy()
    end
end

function t2.EnsureHud(p27) -- line: 281
    -- upvalues: Players (copy), Hud (copy), StageCard (copy)
    if p27.Hud then
        return
    end

    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    local IceFishing = PlayerGui:WaitForChild("IceFishing")
    local IceStageCard = PlayerGui:WaitForChild("IceStageCard")

    p27.Hud = Hud.new(IceFishing, p27.Content.Item.Fish, p27.Vendors.MoneyLib.DealWithPoints, function(p28) -- line: 288
        -- upvalues: p27 (copy)
        return p27:RarityColor(p28)
    end, function(p29) -- line: 290
        -- upvalues: p27 (copy)
        return p27:PlaySound(p29)
    end)
    p27.StageCard = StageCard.new(IceStageCard, function(p30) -- line: 293
        -- upvalues: p27 (copy)
        return p27:PlaySound(p30)
    end)
    p27.Hud:Bind({
        Fish = function() -- Fish | line: 297
            -- upvalues: p27 (copy)
            p27:PressFish()
        end,
        Leave = function() -- Leave | line: 300
            -- upvalues: p27 (copy)
            p27:PressLeave()
        end,
        Claim = function() -- Claim | line: 303
            -- upvalues: p27 (copy)
            p27:PressClaim()
        end,
        Bait = function() -- Bait | line: 306
            -- upvalues: p27 (copy)
            p27:PressBait()
        end,
        Buy = function() -- Buy | line: 309
            -- upvalues: p27 (copy)
            p27:PressBuy()
        end,
        Close = function() -- Close | line: 312
            -- upvalues: p27 (copy)
            p27:CloseOffer()
        end,
        Prev = function() -- Prev | line: 315
            -- upvalues: p27 (copy)
            p27:StepStage(-1)
        end,
        Next = function() -- Next | line: 318
            -- upvalues: p27 (copy)
            p27:StepStage(1)
        end,
        Tap = function() -- Tap | line: 321
            -- upvalues: p27 (copy)
            p27:Tap()
        end,
        AutoToggle = function() -- AutoToggle | line: 324
            -- upvalues: p27 (copy)
            p27:PressAuto()
        end,
        AutoLess = function() -- AutoLess | line: 327
            -- upvalues: p27 (copy)
            p27:StepAutoStop(-1)
        end,
        AutoMore = function() -- AutoMore | line: 330
            -- upvalues: p27 (copy)
            p27:StepAutoStop(1)
        end,
        BuyLuck = function() -- BuyLuck | line: 333
            -- upvalues: p27 (copy)
            p27:PressUpgrade("Luck")
        end,
        BuyAim = function() -- BuyAim | line: 336
            -- upvalues: p27 (copy)
            p27:PressUpgrade("Aim")
        end
    })
    task.spawn(function() -- line: 340
        -- upvalues: p27 (copy)
        p27:PreloadStageArt()
    end)
end

function t2.ConnectRemote(p31) -- line: 345
    -- upvalues: t2 (copy)
    if p31.Connected then
        return
    end

    p31.Connected = true
    p31:Remote():Connect(function(p32, ...) -- line: 350
        -- upvalues: p31 (copy), t2 (copy)
        if not p31.Active or type(p32) ~= "string" then
            return
        end

        local v18 = t2["On" .. p32]

        if v18 then
            local ok, result = pcall(v18, p31, ...)

            if not ok then
                p31:Recover(p32, result)
            end
        end
    end)
end

function t2.AddPrompt(p33, p34, p35, p36, p37) -- line: 364
    local ProximityPrompt = Instance.new("ProximityPrompt")

    ProximityPrompt.Name = p35
    ProximityPrompt.ActionText = p36
    ProximityPrompt.ObjectText = "Ice Fishing"
    ProximityPrompt.Style = Enum.ProximityPromptStyle.Custom
    ProximityPrompt.RequiresLineOfSight = false
    ProximityPrompt.MaxActivationDistance = 14
    ProximityPrompt.HoldDuration = 0
    ProximityPrompt.Parent = p34
    ProximityPrompt.Triggered:Connect(p37)
    table.insert(p33.Prompts, ProximityPrompt)
end

function t2.MakePrompts(p38, p39) -- line: 378
    p38.Prompts = {}

    for _, child in ipairs(p39.Map.Camp:GetChildren()) do
        if string.match(child.Name, "^FishingSpot_") and child:IsA("Model") and child.PrimaryPart then
            p38:AddPrompt(child.PrimaryPart, "IceFishPrompt", "Fish", function() -- line: 382
                -- upvalues: p38 (copy)
                p38:Enter()
            end)
        end
    end

    local StageBooth = p39.Map:FindFirstChild("StageBooth")

    if StageBooth then
        p38:AddPrompt(StageBooth.PrimaryPart, "IceStagePrompt", "Stages", function() -- line: 389
            -- upvalues: p38 (copy)
            p38:OpenStageBooth()
        end)
    end
end

function t2.EachExtra(p40, p41, ...) -- line: 395
    -- upvalues: t1 (copy)
    for _, v19 in ipairs(t1) do
        if not getmetatable(v19) then
            setmetatable(v19, {
                __index = p40
            })
        end

        local v20 = v19[p41]
        local ok, result = pcall(v20, v19, ...)

        if not ok then
            warn(string.format("ice_fishing_extra_%s_failed: %s", string.lower(p41), (tostring(result))))
        end
    end
end

function t2.StagePanel(p42) -- line: 407
    local UI = p42.Controllers.ThrowCinematic.UI

    return UI and UI:Get("IceStages")
end

function t2.OpenStageBooth(p43) -- line: 412
    -- upvalues: Theme (copy)
    if p43.Mode == "Walking" then
        local v21 = p43:StagePanel()

        if v21 then
            v21:Open({
                Data = function() -- Data | line: 421
                    -- upvalues: p43 (copy)
                    return p43.Data
                end,
                Accent = Theme.Accent,
                Pick = function(p44) -- Pick | line: 425
                    -- upvalues: p43 (copy)
                    p43:Send("SetStage", p44)
                end
            })
        end
    end
end

function t2.SetPrompts(p45, p46) -- line: 431
    for _, v22 in ipairs(p45.Prompts or {}) do
        v22.Enabled = p46
    end
end

function t2.ConnectZone(p47, p48) -- line: 437
    -- upvalues: Players (copy)
    local TouchPart = p48:FindFirstChild("TouchPart")

    if not (TouchPart and TouchPart:IsA("BasePart")) then
        warn(string.format("ice_fishing_zone_missing: %s.%s", p48.Name, "TouchPart"))
    else
        p47.Zone = TouchPart
        p47.ZoneArmed = true
        p47.ZoneConnection = TouchPart.Touched:Connect(function(p49) -- line: 445
            -- upvalues: p47 (copy), Players (copy)
            local Character = Players.LocalPlayer.Character

            if p47.ZoneArmed and p47.Mode == "Walking" and Character and p49:IsDescendantOf(Character) then
                local Humanoid = Character:FindFirstChildOfClass("Humanoid")

                if Humanoid and Humanoid.Health > 0 then
                    p47:Enter()
                end
            end
        end)
    end
end

function t2.OutsideZone(p50) -- line: 457
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return false
    end

    local v23 = p50.Zone.CFrame:PointToObjectSpace(HumanoidRootPart.Position)

    return math.sqrt(v23.Y ^ 2 + v23.Z ^ 2) > math.max(p50.Zone.Size.Y, p50.Zone.Size.Z) / 2 + 6
end

function t2.WatchZone(p51) -- line: 467
    if p51.Zone then
        p51.ZoneArmed = false
        p51.ZoneToken = (p51.ZoneToken or 0) + 1

        local ZoneToken = p51.ZoneToken

        task.spawn(function() -- line: 474
            -- upvalues: p51 (copy), ZoneToken (copy)
            while true do
                task.wait(0.25)

                if ZoneToken == p51.ZoneToken then
                    if p51:OutsideZone() then
                        p51.ZoneArmed = true

                        return
                    end

                    continue
                end

                break
            end
        end)
    end
end

function t2.Start(p52, p53) -- line: 488
    -- upvalues: Players (copy), IceFishingConfig (copy), HideOthers (copy), Scene (copy), Tension (copy), Theme (copy)
    p52:Stop()
    p52.World = p53
    p52.Mode = "Walking"
    p52.Level = nil
    p52.Hider = p52.Hider or HideOthers.new(p52.Controllers.Islands)
    p52.Data = {
        Stage = IceFishingConfig.Stages[1].Key,
        Unlocked = {
            [IceFishingConfig.Stages[1].Key] = true
        },
        Best = {},
        Perks = {
            Luck = 0,
            AutoUnlocked = false,
            Aim = 0,
            AutoStop = IceFishingConfig.Upgrades.Auto.StopDefault
        }
    }
    p52.AutoOn = false
    p52:EnsureHud()
    p52.Scene = Scene.new(p52.Content.Item.Fish, p53, function(p54) -- line: 497
        -- upvalues: p52 (copy)
        return p52:PlaySound(p54)
    end)

    p52.Scene.OnInside = function(p55) -- line: 500
        -- upvalues: p52 (copy)
        p52.Hud:SetCall(p55)
    end

    p52.Scene.OnPass = function() -- line: 503
        -- upvalues: p52 (copy)
        p52:PlayTick()
    end

    p52.Scene.OnHook = function() -- line: 506
        -- upvalues: p52 (copy)
        p52:PunchCamera(11)
    end

    p52.Tension = Tension.new(p52.Hud.Gui, function(p56) -- line: 509
        -- upvalues: p52 (copy)
        return p52:PlaySound(p56)
    end)
    p52.Theme = Theme.new(p53, p52.Scene.Hole:ThemeParts())
    p52.Active = true
    p52:MakePrompts(p53)
    p52:EachExtra("Start", p53)
    p52:ConnectZone(p53)
    p52:ConnectRemote()
    p52:ApplyStage(true)
    p52.CharacterConnection = Players.LocalPlayer.CharacterAdded:Connect(function() -- line: 519
        -- upvalues: p52 (copy)
        if p52.Mode ~= "Walking" then
            p52:Exit()
        end
    end)
    p52:Send("Sync")
    p52:ResumeAuto()
end

function t2.Stop(p57) -- line: 528
    if p57.Active then
        if p57.Mode ~= "Walking" then
            p57:Exit()
        end

        local v26 = p57:StagePanel()

        if v26 and v26:IsOpened() then
            v26:Close()
        end

        p57.Active = false
        p57:EachExtra("Stop")

        if p57.CharacterConnection then
            p57.CharacterConnection:Disconnect()
            p57.CharacterConnection = nil
        end

        if p57.ZoneConnection then
            p57.ZoneConnection:Disconnect()
            p57.ZoneConnection = nil
        end

        p57.ZoneToken = (p57.ZoneToken or 0) + 1
        p57.Zone = nil

        for _, v27 in ipairs(p57.Prompts or {}) do
            v27:Destroy()
        end

        p57.Prompts = nil
        p57.Theme:Restore()
        p57.Theme = nil
        p57.Scene:Destroy()
        p57.Scene = nil
        p57.Tension:Destroy()
        p57.Tension = nil
        p57.World = nil
    end
end

function t2.CameraTarget(p58, p59) -- line: 564
    local v28 = p58.Lean or 0
    local v29 = p58.Crane or 0
    local v31 = p58.World.Map.Center.Position + Vector3.new(0, 5 + p59 * 6 - v28 * 3 - v29 * 9, 0)
    local v33 = math.rad(24 + v29 * 24)
    local v38 = CFrame.Angles(0, math.rad(p58.Orbit or 0), 0):VectorToWorldSpace((Vector3.new(0, math.sin(v33), -math.cos(v33))))

    return CFrame.lookAt(v31 + v38 * (66 + p59 * 26) * (1 - v28 * 0.2) * (1 - v29 * 0.16), v31)
end

function t2.RumbleTo(p60, p61, p62) -- line: 573
    p60.RumbleGoal = p61
    p60.RumbleSpeed = p62 or 2
end

function t2.RumbleOffset(p63) -- line: 578
    local Rumble = p63.Rumble

    if Rumble < 0.002 then
        return CFrame.identity
    end

    local v39 = os.clock() * 3.4

    return CFrame.new(math.noise(v39, 1.7) * 0.75 * Rumble, math.noise(v39, 9.3) * 0.75 * Rumble, 0) * CFrame.Angles(0, 0, (math.rad(math.noise(v39, 5.1) * 0.55 * Rumble)))
end

function t2.OrbitTo(p64, p65, p66) -- line: 587
    p64.OrbitGoal = p65
    p64.OrbitSpeed = p66 or 2.2
end

function t2.CraneTo(p67, p68, p69) -- line: 592
    p67.CraneGoal = p68
    p67.CraneSpeed = p69 or 1.5
end

function t2.LeanTo(p70, p71, p72) -- line: 597
    p70.LeanGoal = p71
    p70.LeanSpeed = p72 or 1.6
end

function t2.PunchCamera(p73, p74) -- line: 602
    p73.PunchVelocity = (p73.PunchVelocity or 0) + p74
end

function t2.StepCameraFeel(p75, p76) -- line: 606
    p75.Lean = p75.Lean + (p75.LeanGoal - p75.Lean) * (1 - math.exp(-p75.LeanSpeed * p76))
    p75.Crane = p75.Crane + (p75.CraneGoal - p75.Crane) * (1 - math.exp(-p75.CraneSpeed * p76))
    p75.Orbit = p75.Orbit + (p75.OrbitGoal - p75.Orbit) * (1 - math.exp(-p75.OrbitSpeed * p76))
    p75.Rumble = p75.Rumble + (p75.RumbleGoal - p75.Rumble) * (1 - math.exp(-p75.RumbleSpeed * p76))

    local v50 = math.min(p76, 0.03333333333333333)

    p75.PunchVelocity += (-90 * p75.Punch - 14 * p75.PunchVelocity) * v50
    p75.Punch += p75.PunchVelocity * v50
end

function t2.RefreshCamera(p77) -- line: 616
    -- upvalues: Scene (copy)
    p77.CameraGrowGoal = Scene.Growth(p77.Level)
end

function t2.CameraIn(p78) -- line: 620
    -- upvalues: RunService (copy), TweenService (copy), Scene (copy)
    local CurrentCamera = workspace.CurrentCamera
    local CFrame, FieldOfView = CurrentCamera.CFrame, CurrentCamera.FieldOfView
    local elapsed = os.clock()
    local v51 = Scene.Growth(p78.Level)
    local v52 = v51

    p78.SavedFov = FieldOfView
    p78.CameraGrowGoal = v51
    p78.Lean = 0
    p78.Punch = 0
    p78.PunchVelocity = 0
    p78.Crane = 0
    p78.Orbit = 0
    p78.Rumble = 0
    p78:CraneTo(0)
    p78:OrbitTo(0)
    p78:RumbleTo(0)
    p78:LeanTo(0)
    RunService:BindToRenderStep("IceFishingCamera", Enum.RenderPriority.Camera.Value + 1, function(p79) -- line: 638
        -- upvalues: p78 (copy), CurrentCamera (copy), CFrame (copy), FieldOfView (copy), elapsed (copy), v52 (ref), TweenService (copy)
        local Value = TweenService:GetValue(math.min((os.clock() - elapsed) / 0.7, 1), Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

        v52 += (p78.CameraGrowGoal - v52) * (1 - math.exp(-2.5 * p79))
        p78:StepCameraFeel(p79)

        if CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
            CurrentCamera.CameraType = Enum.CameraType.Scriptable
        end

        CurrentCamera.CFrame = CFrame:Lerp(p78:CameraTarget(v52), Value) * p78:RumbleOffset()
        CurrentCamera.FieldOfView = FieldOfView + (40 - p78.Lean * 3 + p78.Punch - FieldOfView) * Value
    end)
end

function t2.CameraOut(p80) -- line: 650
    -- upvalues: Players (copy), RunService (copy)
    RunService:UnbindFromRenderStep("IceFishingCamera")

    local CurrentCamera = workspace.CurrentCamera

    CurrentCamera.FieldOfView = p80.SavedFov or CurrentCamera.FieldOfView
    CurrentCamera.CameraType = Enum.CameraType.Custom

    local Character = Players.LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        CurrentCamera.CameraSubject = Humanoid
    end
end

function t2.SetMode(p81, p82) -- line: 662
    p81.Mode = p82
    p81.ModeAt = os.clock()
    p81.Scene:SetIdle(p82 == "Idle")
    p81.Hud:SetMode(p82)
    p81:RefreshProgress()
    p81:RefreshCamera()
    p81:AutoTick()
    p81:StepGuide(p82)
end

function t2.StartGuide(p83) -- line: 673
    if p83.Guiding then
        return
    end

    p83.Guiding = true
    p83.GuideCaught = false
    p83.Hud:HoldSides(true)
    p83:StepGuide(p83.Mode)
end

function t2.EndGuide(p84) -- line: 683
    if p84.Guiding then
        p84.Guiding = false
        p84.GuideCaught = false
        p84.GuideToken = (p84.GuideToken or 0) + 1
        p84:ShowGuide(nil)
        p84.Hud:HoldSides(false)

        if p84.Mode == "Idle" then
            p84.Hud:SetMode("Idle")
        end
    end
end

function t2.FinishGuide(p85) -- line: 697
    if p85.Data and p85.Data.Perks then
        p85.Data.Perks.Guide = true
    end

    p85:EndGuide()
end

function t2.ShowGuide(p86, p87) -- line: 704
    p86.GuideStep = p87
end

function t2.StepGuide(p88, p89) -- line: 708
    if p88.Guiding then
        p88.GuideToken = (p88.GuideToken or 0) + 1

        if p89 == "Idle" then
            if p88.GuideCaught then
                p88:EndGuide()
            else
                p88:ShowGuide("Fish")
            end
        elseif p89 == "Decide" and p88.GuideCaught then
            local GuideToken = p88.GuideToken

            p88:ShowGuide("Odds")
            task.delay(4, function() -- line: 722
                -- upvalues: p88 (copy), GuideToken (copy)
                if GuideToken == p88.GuideToken and p88.Guiding and p88.Mode == "Decide" then
                    p88:ShowGuide("Claim")
                end
            end)
        elseif p89 == "Decide" then
            p88:ShowGuide("Bait")
        elseif p89 == "Swing" then
            p88:ShowGuide("Ring")
        elseif p89 ~= "Watch" then
            p88:ShowGuide(nil)
        end
    end
end

function t2.RefreshProgress(p90) -- line: 736
    if p90.StageNow then
        local v58 = p90.Data.Best[p90.StageNow.Key] or 0

        p90.Hud:RenderProgress(p90.StageIndex, v58, p90.Level, p90.Data.Unlocked)
    end
end

function t2.RenderUpgrades(p91) -- line: 744
    local Perks = p91.Data.Perks

    p91.Hud:RenderAuto(Perks.AutoUnlocked, p91.AutoOn, Perks.AutoStop)
    p91.Hud:RenderLuck(Perks.Luck)
    p91.Hud:RenderAim(Perks.AutoUnlocked, Perks.Aim or 0)
end

function t2.ApplyStage(p92, p93) -- line: 751
    -- upvalues: IceFishingConfig (copy), Theme (copy)
    local v59, v60 = IceFishingConfig.StageOf(p92.Data.Stage)

    if not v59 then
        v59 = IceFishingConfig.Stages[1]
        v60 = 1
    end

    local v61 = p92.StageNow ~= v59

    p92.StageNow = v59
    p92.StageIndex = v60
    p92.Scene:SetDecor(v60, v59.Key)

    if v61 or p93 then
        p92.Theme:Apply(v59.Key, p93)
        p92.Scene:SetSchool({ table.unpack(v59.Fish, 1, 3) })
    end

    p92.Scene:SetAccent(Theme.Accent(v59.Key))
    p92.Hud:BuildSlots(v59)
    p92.Hud:RenderStage(v59, v60, p92.Data.Unlocked)
    p92:RefreshProgress()

    local v62 = p92:StagePanel()

    if v62 then
        v62:Paint()
    end
end

function t2.HoldBlur(p94) -- line: 774
    -- upvalues: Lighting (copy)
    local Blur = Lighting:FindFirstChild("Blur")

    if not Blur then
        return
    end

    Blur.Enabled = false
    p94.BlurConnection = Blur:GetPropertyChangedSignal("Enabled"):Connect(function() -- line: 780
        -- upvalues: Blur (copy)
        if Blur.Enabled then
            Blur.Enabled = false
        end
    end)
end

function t2.ReleaseBlur(p95) -- line: 787
    -- upvalues: Lighting (copy)
    if p95.BlurConnection then
        p95.BlurConnection:Disconnect()
        p95.BlurConnection = nil
    end

    local Blur = Lighting:FindFirstChild("Blur")
    local UI = p95.Controllers.ThrowCinematic.UI

    UI = UI and UI.Manager and UI.Manager.Opened

    if Blur and UI and #UI.Frames > 0 then
        Blur.Enabled = true
    end
end

function t2.Enter(p96) -- line: 800
    if p96.Mode == "Walking" then
        local EnterSteps = p96.EnterSteps
        local ok, result = pcall(EnterSteps, p96)

        if not ok then
            warn(string.format("ice_fishing_enter_failed: %s", (tostring(result))))
            p96:Exit()
        end
    end
end

function t2.EnterSteps(p97) -- line: 811
    -- upvalues: Players (copy), HideAll (copy)
    p97.Controllers.ThrowCinematic:CloseInterfaces()
    p97:HoldBlur()
    p97:SetPrompts(false)

    local Character = Players.LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid:UnequipTools()
    end

    p97.Controllers.Character:Freeze()
    p97.Controllers.Character:LookAt(p97.World.Map.Center)
    HideAll.Push("IceFishing", {
        p97.Hud.Gui,
        p97.StageCard.Gui
    })

    local function v63() -- line: 823
        -- upvalues: p97 (copy)
        p97.Hider:Hide()
    end

    local ok, result = pcall(v63)

    if not ok then
        warn(string.format("ice_fishing_%s_failed: %s", "hide_others", (tostring(result))))
    end

    p97:WireShards()
    p97.Missed = false
    p97.Scene:SetWalking(false)
    p97.Hud:SetFishLabel("Fish")
    p97:RenderUpgrades()
    p97.Hud:Open()
    p97:CameraIn()
    p97:BindFish()
    p97.Tension:StartBed()
    p97:PlaySound({
        Name = "WindWoosh",
        VolumeScale = 0.35
    })
    p97:SetMode("Waiting")
    p97:WatchStuck()
    p97:ExpectReply()
    p97:Send("Sync")
end

function t2.Exit(p98) -- line: 842
    -- upvalues: HideAll (copy)
    local function v64() -- line: 843
        -- upvalues: p98 (copy)
        p98.Scene:Cancel()
        p98.Scene:ResetRun()
        p98.Scene:Calm(true)
        p98.Scene:SetWalking(true)
    end

    local ok, result = pcall(v64)

    if not ok then
        warn(string.format("ice_fishing_%s_failed: %s", "exit_scene", (tostring(result))))
    end

    p98.StuckToken = (p98.StuckToken or 0) + 1
    p98:UnbindDrop()
    p98:UnbindFish()
    p98.OfferToken = (p98.OfferToken or 0) + 1
    p98.ReplyToken = (p98.ReplyToken or 0) + 1
    p98.AutoToken = (p98.AutoToken or 0) + 1
    p98.AutoOn = false
    p98.Level = nil
    p98.DropResult = nil
    p98.Mode = "Walking"

    local function v65() -- line: 859
        -- upvalues: p98 (copy), HideAll (copy)
        p98.Tension:Reset(0)
        p98.Tension:StopBed()
        p98.Guiding = false
        p98.GuideCaught = false
        p98.GuideToken = (p98.GuideToken or 0) + 1
        p98:ShowGuide(nil)
        p98.Hud:Close()
        p98.Hud:HoldSides(false)
        HideAll.Pop("IceFishing")
    end

    local ok2, result2 = pcall(v65)

    if not ok2 then
        warn(string.format("ice_fishing_%s_failed: %s", "exit_hud", (tostring(result2))))
    end

    local function v66() -- line: 870
        -- upvalues: p98 (copy)
        p98.Hider:Show()
    end

    local ok3, result3 = pcall(v66)

    if not ok3 then
        warn(string.format("ice_fishing_%s_failed: %s", "show_others", (tostring(result3))))
    end

    local function v67() -- line: 873
        -- upvalues: p98 (copy)
        p98.Controllers.Character:Unfreeze()
    end

    local ok4, result4 = pcall(v67)

    if not ok4 then
        warn(string.format("ice_fishing_%s_failed: %s", "unfreeze", (tostring(result4))))
    end

    local function v68() -- line: 876
        -- upvalues: p98 (copy)
        p98:CameraOut()
    end

    local ok5, result5 = pcall(v68)

    if not ok5 then
        warn(string.format("ice_fishing_%s_failed: %s", "camera_out", (tostring(result5))))
    end

    p98:SetPrompts(true)
    p98:ReleaseBlur()
    p98:WatchZone()
end

function t2.Guard(p99, p100, p101) -- line: 884
    local ok, result = pcall(p101)

    if not ok then
        p99:Recover(p100, result)
    end
end

function t2.Recover(p102, p103, p104) -- line: 891
    warn(string.format("ice_fishing_recover: %s in mode %s (%s)", tostring(p103), tostring(p102.Mode), (tostring(p104))))

    if p102.Mode == "Walking" then
        return
    end

    local elapsed = os.clock()
    local v70 = p102.RecoverAt ~= nil and elapsed - p102.RecoverAt < 60

    p102.RecoverAt = elapsed

    if v70 then
        p102:Exit()
    else
        p102.DropResult = nil

        local function v71() -- line: 904
            -- upvalues: p102 (copy)
            p102.Scene:Cancel()
            p102:BackToIdle()
            p102:SetMode("Waiting")
            p102:ExpectReply()
            p102:Send("Sync")
        end

        local ok, result = pcall(v71)

        if not ok then
            warn(string.format("ice_fishing_recover_failed: %s", (tostring(result))))
            p102:Exit()
        end
    end
end

function t2.WatchStuck(p105) -- line: 917
    -- upvalues: t5 (copy)
    p105.StuckToken = (p105.StuckToken or 0) + 1

    local StuckToken = p105.StuckToken

    task.spawn(function() -- line: 920
        -- upvalues: p105 (copy), StuckToken (copy), t5 (copy)
        while true do
            task.wait(1)

            if StuckToken == p105.StuckToken then
                if t5[p105.Mode] and os.clock() - (p105.ModeAt or 0) >= 20 then
                    p105:Recover("stuck", p105.Mode)
                end

                continue
            end

            break
        end
    end)
end

function t2.ExpectReply(p106) -- line: 933
    p106.ReplyToken = (p106.ReplyToken or 0) + 1

    local ReplyToken = p106.ReplyToken

    task.delay(4, function() -- line: 936
        -- upvalues: p106 (copy), ReplyToken (copy)
        if ReplyToken == p106.ReplyToken and p106.Mode == "Waiting" then
            p106:Send("Sync")
        end
    end)
end

function t2.RiseFish(p107, p108, p109) -- line: 943
    local function v72() -- line: 944
        -- upvalues: p107 (copy), p108 (copy), p109 (copy)
        if p109 then
            return p107.Scene:Breach(p108, p109, 0.6 + p108.Level * 0.07)
        end

        return p107.Scene:Rise(p108)
    end

    local ok, result = pcall(v72)

    if ok then
        return result
    end

    warn(string.format("ice_fishing_rise_failed: %s (%s)", tostring(p108.Name), (tostring(result))))

    return p107.Mode ~= "Walking"
end

function t2.ShowDecision(p110, p111, p112) -- line: 957
    p110.RunView = p111
    p110.Hud:Letterbox(false)
    p110:OrbitTo(0, 4)
    p110.Hud:SetRun(p111, p110:RarityColor(p111.Name), p110.StageNow.Fish[p111.Level + 1], p112)
    p110:SetMode("Decide")
end

function t2.BackToIdle(p113) -- line: 965
    p113.Level = nil
    p113.RunView = nil
    p113.Tension:Reset(0.6)
    p113:LeanTo(0)
    p113:CraneTo(0, 1.5)
    p113:OrbitTo(0, 4)
    p113:RumbleTo(0, 9)
    p113.Hud:Letterbox(false)
    p113.Scene:ResetRun()
    p113.Scene:Calm()
    p113.IdleAt = os.clock()
    p113.Hud:HoldWallet(false)
    p113.Hud:SetFishLabel(p113.Missed and "Fish Again" or "Fish")
    p113:SetMode("Idle")
end

function t2.PressFish(p114) -- line: 982
    if p114.Mode == "Idle" then
        p114.Missed = false
        p114.Streak = 0
        p114:SetMode("Waiting")
        p114:ExpectReply()
        p114.Scene:Cast()
        p114:Send("Start")
    end
end

function t2.BindFish(p115) -- line: 994
    -- upvalues: ContextActionService (copy)
    ContextActionService:BindActionAtPriority("IceFishingFish", function(_, p117) -- line: 995
        -- upvalues: p115 (copy)
        if p115.Mode == "Idle" and not p115.AutoOn then
            if p117 == Enum.UserInputState.Begin and os.clock() - (p115.IdleAt or 0) >= 0.3 then
                p115:PressFish()
            end

            return Enum.ContextActionResult.Sink
        end

        return Enum.ContextActionResult.Pass
    end, false, 2999, Enum.KeyCode.Space, Enum.KeyCode.ButtonA)
end

function t2.UnbindFish(_) -- line: 1006
    -- upvalues: ContextActionService (copy)
    ContextActionService:UnbindAction("IceFishingFish")
end

function t2.PressLeave(p119) -- line: 1010
    if p119.Mode == "Idle" then
        p119:Exit()
    end
end

function t2.PressClaim(p120) -- line: 1016
    if p120.Mode == "Decide" then
        if p120.RunView and p120.RunView.Level >= 2 then
            p120:FinishGuide()
        end

        p120:SetMode("Waiting")
        p120:ExpectReply()
        p120:Send("Claim")
    end
end

function t2.PressBait(p121) -- line: 1028
    if p121.Mode == "Decide" then
        if p121.GuideCaught then
            p121:EndGuide()
        end

        p121:SetMode("Waiting")
        p121:ExpectReply()
        p121:Send("Bait", p121.AutoOn)
    end
end

function t2.StepStage(p122, p123) -- line: 1040
    -- upvalues: IceFishingConfig (copy)
    if p122.AutoOn then
        p122.Hud:Toast("Turn off Auto first")
    elseif p122.Mode == "Idle" then
        local v73 = p122.StageIndex + p123
        local v74 = IceFishingConfig.Stages[v73]

        if v74 and not (IceFishingConfig.ReleasedStages < v73) then
            if p122.Data.Unlocked[v74.Key] then
                p122:Send("SetStage", v74.Key)
            else
                p122.Hud:Toast(string.format("Reach Level %d in %s", IceFishingConfig.UnlockLevel, IceFishingConfig.Stages[v73 - 1].Title))
                p122:PlaySound("Error")
            end
        end
    else
        p122.Hud:Toast("Finish this run first")
    end
end

function t2.AutoTick(p124) -- line: 1062
    p124.AutoToken = (p124.AutoToken or 0) + 1

    local AutoToken, Mode = p124.AutoToken, p124.Mode

    if p124.AutoOn and (Mode == "Idle" or Mode == "Decide") then
        task.delay(Mode == "Idle" and 0.6 or 0.8, function() -- line: 1069
            -- upvalues: p124 (copy), AutoToken (copy), Mode (copy)
            if AutoToken == p124.AutoToken and p124.AutoOn and p124.Mode == Mode then
                p124:Guard("auto", function() -- line: 1071
                    -- upvalues: p124 (copy)
                    p124:AutoAct()
                end)
            end
        end)
    end
end

function t2.AutoAct(p125) -- line: 1078
    -- upvalues: IceFishingConfig (copy)
    if p125.Mode == "Idle" then
        p125:PressFish()
    else
        local RunView = p125.RunView

        if RunView then
            if RunView.Level >= p125.Data.Perks.AutoStop or RunView.Level >= IceFishingConfig.MaxLevel then
                p125.AutoClaims = (p125.AutoClaims or 0) + 1

                if p125.AutoClaims > 3 then
                    p125:SetAuto(false)
                    p125.Hud:Toast("Auto stopped, claim this fish by hand")
                else
                    p125:PressClaim()
                end
            else
                p125:PressBait()
            end
        end
    end
end

function t2.AutoDrop(p126, p127, p128) -- line: 1100
    -- upvalues: IceFishingConfig (copy)
    local SwingAt = p126.SwingAt

    task.delay(IceFishingConfig.SwingTime(p127) * (p128 and 0.5 or 0.75), function() -- line: 1102
        -- upvalues: p126 (copy), SwingAt (copy)
        if p126.Mode == "Swing" and p126.SwingAt == SwingAt then
            p126:Tap()
        end
    end)
end

function t2.SetAuto(p129, p130) -- line: 1109
    p129.AutoOn = p130
    p129.AutoClaims = 0
    p129.Hud:SetAutoRun(p130)
    p129.Hud:SetMode(p129.Mode)
    p129:RenderUpgrades()
    p129:AutoTick()
end

function t2.ResumeAuto(p131) -- line: 1118
    -- upvalues: Players (copy)
    if p131.ResumeChecked then
        return
    end

    p131.ResumeChecked = true

    local v75 = p131.Utils.Common.Resume(p131.PlayerData:Get())

    if v75 and v75.IceAuto == true then
        task.spawn(function() -- line: 1127
            -- upvalues: p131 (copy), Players (copy)
            task.wait(5)

            for _ = 1, 10 do
                if not p131.Active or p131.Mode ~= "Walking" then
                    return
                end

                local Character = Players.LocalPlayer.Character
                local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

                if p131.Data.Perks.AutoUnlocked and Humanoid and Humanoid.Health > 0 then
                    p131:Enter()

                    if p131.Mode ~= "Walking" then
                        p131:SetAuto(true)
                    end

                    return
                end

                task.wait(1)
            end
        end)
    end
end

function t2.PressAuto(p132) -- line: 1147
    if p132.Data.Perks.AutoUnlocked then
        p132:SetAuto(not p132.AutoOn)
    else
        p132:PressUpgrade("Auto")
    end
end

function t2.StepAutoStop(p133, p134) -- line: 1155
    -- upvalues: IceFishingConfig (copy)
    local Perks = p133.Data.Perks
    local v77 = math.clamp(Perks.AutoStop + p134, IceFishingConfig.Upgrades.Auto.StopMin, IceFishingConfig.MaxLevel)

    if v77 == Perks.AutoStop then
        return
    end

    Perks.AutoStop = v77
    p133:RenderUpgrades()
    p133.AutoStopToken = (p133.AutoStopToken or 0) + 1
    p133.AutoStopPending = true

    local AutoStopToken = p133.AutoStopToken

    task.delay(0.3, function() -- line: 1166
        -- upvalues: p133 (copy), v77 (copy), AutoStopToken (copy)
        if AutoStopToken == p133.AutoStopToken then
            p133.AutoStopPending = false
            p133:Send("AutoStop", v77)
        end
    end)
end

function t2.KeepPendingStop(p135, p136) -- line: 1174
    if p135.AutoStopPending then
        p136.AutoStop = p135.Data.Perks.AutoStop
    end

    return p136
end

function t2.PressUpgrade(p137, p138) -- line: 1181
    local elapsed = os.clock()

    if not (elapsed - (p137.BuyAt or 0) < 0.4) then
        p137.BuyAt = elapsed
        p137:Send("Buy", p138)
    end
end

function t2.BindDrop(p139) -- line: 1190
    -- upvalues: ContextActionService (copy)
    ContextActionService:BindActionAtPriority("IceFishingDrop", function(_, p141) -- line: 1191
        -- upvalues: p139 (copy)
        if p141 == Enum.UserInputState.Begin then
            p139:Tap()
        end

        return Enum.ContextActionResult.Sink
    end, false, 3000, Enum.KeyCode.Space, Enum.KeyCode.ButtonA, Enum.KeyCode.ButtonR2)
end

function t2.UnbindDrop(_) -- line: 1199
    -- upvalues: ContextActionService (copy)
    ContextActionService:UnbindAction("IceFishingDrop")
end

function t2.Tap(p143) -- line: 1203
    -- upvalues: IceFishingConfig (copy)
    if p143.Mode == "Swing" then
        local v78 = os.clock() - p143.SwingAt

        if not (v78 < IceFishingConfig.Drop.SwingIn) then
            p143:Send("Tap", v78)
            p143:StartDrop()
        end
    end
end

function t2.PlayTick(p144) -- line: 1215
    -- upvalues: Tension (copy)
    p144:PlaySound({
        Name = "Tick",
        VolumeScale = 0.55,
        PlaybackSpeed = 0.9 + 0.6 * Tension.Heat(p144.SwingLevel or 1)
    })
end

function t2.LandRatio(p145, p146) -- line: 1220
    -- upvalues: IceFishingConfig (copy)
    return math.abs(p145.Scene.LandOffset or 0) * 100 / IceFishingConfig.RingSize(p146, p145.StageIndex)
end

function t2.PaceFor(p147, p148, p149) -- line: 1224
    -- upvalues: Tension (copy), t4 (copy)
    local v80 = Tension.Heat(p148)

    local function onSniff() -- line: 1226
        -- upvalues: p147 (copy), v80 (copy)
        p147.Tension:Silence()
        p147:LeanTo(1)
        p147:RumbleTo(v80 * 0.45)
    end

    local v81 = if p148 >= 6 then t4[p148] or 1 else nil
    local v82 = p147:RarityColor(p147.StageNow.Fish[p148 + 1])

    if not p149 then
        return {
            Circle = 0.35,
            Approach = 0.3,
            Sniffs = 1,
            Sniff = 0.22,
            OnSniff = onSniff,
            Eye = v81,
            EyeColor = v82
        }
    end

    return {
        Sniff = 0.35,
        Circle = 0.95 + 0.8500000000000001 * v80,
        Approach = 0.4 + 0.19999999999999996 * v80,
        Sniffs = math.floor(1 + 2 * v80 + 0.5),
        OnSniff = onSniff,
        Creep = if v80 >= 0.3 then v80 else nil,
        Glow = v82,
        GlowStrength = 0.22 + 0.63 * v80,
        Eye = v81,
        EyeColor = v82
    }
end

function t2.StartDrop(p150) -- line: 1250
    -- upvalues: Scene (copy), Tension (copy)
    p150:UnbindDrop()
    p150:SetMode("Watch")

    local SwingLevel = p150.SwingLevel
    local v84 = Tension.Heat(SwingLevel)

    p150.DropOdds = {
        Outside = p150:CatchPercent(false),
        Ring = p150:CatchPercent(true)
    }
    p150.Hud:ShowChance(p150.DropOdds.Outside)

    if p150.RingHit then
        p150:BoostChance()
    end

    p150.Tension:Rush()
    p150:PunchCamera(9)
    p150:LeanTo(0.4 + 0.35 * v84)
    p150:CraneTo(1)
    task.spawn(p150.Guard, p150, "drop", function() -- line: 1264
        -- upvalues: p150 (copy), SwingLevel (copy), v84 (copy), Scene (copy)
        local Scene2 = p150.Scene

        if Scene2:Drop(0.6 + SwingLevel * 0.07, v84) then
            local v85 = os.clock() + 6

            while not p150.DropResult do
                if v85 < os.clock() then
                    p150:Recover("no_result", SwingLevel)
                elseif Scene2:Wait(0.05) then
                    continue
                end

                return
            end

            local DropResult = p150.DropResult

            p150.DropResult = nil

            local v86 = p150:LandRatio(SwingLevel)
            local Landed = DropResult.Landed or p150.RingHit or v86 <= 1.35

            if Scene2:Hunt(p150.StageNow.Fish[SwingLevel + 1], SwingLevel + 1, p150:PaceFor(SwingLevel, Landed)) then
                p150.Hud:HideChance()

                if DropResult.Landed then
                    p150:PlayHit(DropResult.View, DropResult.Unlocked, v86 <= Scene.PerfectRatio)
                else
                    p150:PlayMiss(DropResult.View, Landed)
                end
            end
        elseif p150.Mode == "Watch" then
            p150:Recover("drop_failed", SwingLevel)
        end
    end)
end

function t2.PlayHit(p151, p152, p153, p154) -- line: 1298
    -- upvalues: Tension (copy)
    local Scene = p151.Scene
    local v87 = Tension.Heat(p152.Level - 1)
    local v88 = p151.RunView and p151.RunView.Shards

    if not Scene:Eat(0.6 + p152.Level * 0.07) then
        return
    end

    p151:PunchCamera(22)
    p151:LeanTo(1.15, 7)
    p151:CraneTo(0, 6)

    if p152.Level >= 5 then
        p151:Pulse("Bite")
    end

    p151.Streak = if p154 then (p151.Streak or 0) + 1 else 0

    if p154 then
        p151:PlaySound("ThrowPerfect")
        Scene:PerfectBurst()
    end

    local v90 = 0.3 + 0.25000000000000006 * v87

    Scene:Suck(v90)
    Scene:Dive(v90)

    if not Scene:Wait(v90) then
        return
    end

    Scene:HideShadow()

    local Key = p151.StageNow.Key
    local v91 = p152.Level > (p151.Data.Best[Key] or 0)

    p151.Level = p152.Level
    p151.Data.Best[Key] = math.max(p151.Data.Best[Key] or 0, p152.Level)
    p151:RefreshCamera()

    if p151:RiseFish(p152, function() -- line: 1328
        -- upvalues: p151 (copy), p152 (copy), p153 (copy), p154 (copy), v91 (copy)
        p151:Celebrate(p152, p153, p154, v91)
    end) then
        p151:ShowDecision(p152, v88)
    end
end

function t2.Celebrate(p155, p156, p157, _, p159) -- line: 1336
    -- upvalues: IceFishingConfig (copy), Tension (copy), t6 (copy), v3 (copy), v5 (copy), t7 (copy)
    local v93 = Tension.Heat(p156.Level - 1)
    local v94 = p156.Level >= IceFishingConfig.MaxLevel

    p155.Tension:Hit(v93, v94)
    p155:PunchCamera(40 + 50 * v93)
    p155:LeanTo(0, 7)
    p155:RumbleTo(0, 9)
    p155:Reveal(p156, v94)

    if p157 then
        p155.Data.Unlocked[p157] = true
    end

    p155:RefreshProgress()
    p155.Hud:SlotPop(p156.Level, (math.floor(6 + 10 * v93 + 0.5)))
    p155:PlaySound({
        Name = "BrightPop",
        PlaybackSpeed = 2 ^ (t6[p156.Level] / 12)
    })
    p155:PlaySound(t7[p156.Level])

    local t13 = {}
    local DropOdds = p155.DropOdds

    if DropOdds and p155.RingHit then
        local Outside = DropOdds.Outside

        table.insert(t13, (if DropOdds.Ring >= Outside * 2 - 1 then "Ring x2" else "Ring bonus") .. "!")
    elseif DropOdds then
        table.insert(t13, string.format("Lucky! %d%% chance", DropOdds.Outside))
    end

    if p159 and p156.Level > 1 then
        table.insert(t13, "New best!")
    end

    local t14 = {
        Tag = table.concat(t13, "   "),
        Sub = p156.Name,
        SubColor = p155:RarityColor(p156.Name):Lerp(v3, 0.35),
        Scale = 0.85 + 0.35 * v93
    }
    local v97 = string.format("Level %d!", p156.Level)

    if p157 then
        local v98 = IceFishingConfig.StageOf(p157)

        p155.Hud:RenderStage(p155.StageNow, p155.StageIndex, p155.Data.Unlocked)
        t14.Tag = string.format("%s unlocked!", v98 and v98.Title or p157)
        t14.Hold = 2.4
        p155:PlaySound("NewWorldSting")
    elseif p159 and p156.Level > 1 then
        p155:PlaySound("AchievementClaim")
    end

    if v94 then
        t14.Tag = "Top of the ladder!"
        t14.Color = v5
        t14.Hold = 2.4
        p155:PlaySound("PetLevelMax")
    end

    p155.Hud:Banner(v97, t14)
end

function t2.Reveal(p160, p161, p162) -- line: 1386
    -- upvalues: IceFishingConfig (copy), Scene (copy), t3 (copy), v5 (copy)
    local v99 = if p162 then v5 else p160:RarityColor(p161.Name)

    if p161.Level >= 4 then
        p160.Scene:Glint(v99, 8 + 38 * ((p161.Level - 4) / (IceFishingConfig.MaxLevel - 4)))
    end

    local v100 = Scene.SlowOf(p161.Level)

    if v100 <= 0 then
        return
    end

    p160:OrbitTo((math.random(0, 1) == 0 and -1 or 1) * (7 + 10 * v100))

    if p161.Level >= 7 then
        p160.Scene:Pillar(v99, 9 + 13 * v100, 0.3 + 0.25000000000000006 * v100)
    end

    if p161.Level >= 8 then
        p160.Hud:Letterbox(true)
        p160.Hud:SweepStripe(v99)
    end

    if p161.Level >= 9 then
        p160.Hud:LadderRun(p161.Level)
    end

    if p162 then
        p160.Scene:Finale(v5)
        p160:Pulse("Golden")
    end

    local v102 = t3[p161.Level]

    if v102 then
        task.delay(0.22, function() -- line: 1412
            -- upvalues: p160 (copy), v102 (copy)
            p160:PlaySound(v102)
        end)
    end
end

function t2.PlayMiss(p163, p164, p165) -- line: 1418
    -- upvalues: IceFishingConfig (copy), Tension (copy), v1 (copy), v3 (copy), v4 (copy)
    local Scene = p163.Scene

    p163.Missed = true
    p163.Streak = 0
    p163.Tension:Miss(Tension.Heat(p164.Level))
    p163:RumbleTo(0, 9)
    p163:LeanTo(0.15, 7)
    p163:CraneTo(0)
    p163:PlaySound("SwishReverse")

    local v103 = if p163.RingHit then "Unlucky!" elseif p165 then "So close!" else "Got away!"
    local DropOdds = p163.DropOdds
    local v104 = p164.Bandaged == true

    if v104 then
        Scene:HurtHero()
    end

    local Hud = p163.Hud
    local t15 = {}

    t15.Tag = if DropOdds then string.format("Had %d%% chance", if p163.RingHit then DropOdds.Ring else DropOdds.Outside) else nil
    t15.Color = v4

    if v104 then
        t15.Sub = string.format("You kept a Hurt %s", p164.Name)
        t15.SubColor = v1
        t15.Hold = 2
    else
        t15.Sub = string.format("Lost %s", p164.Name)
        t15.SubColor = v3
        t15.Hold = nil
    end

    Hud:Banner(v103, t15)
    p163.Hud:Drain(p164.Level)

    if not Scene:TurnAway(v104) then
        return
    end

    Scene:HideShadow()

    local v105 = IceFishingConfig.SecondChance[p164.Level]

    if v105 and v105.Id ~= 0 and not p163.AutoOn then
        p163:OpenOffer(p164, v105)
    else
        p163:BackToIdle()
    end
end

function t2.OpenOffer(p166, p167, p168) -- line: 1453
    p166.OfferEntry = p168
    p166.Level = nil
    p166.Tension:Reset(0.6)
    p166:LeanTo(0)
    p166:CraneTo(0)
    p166.Scene:ResetRun()
    p166.Hud:SetOffer(p167, p168.Price, p166:RarityColor(p167.Name))
    p166:SetMode("Offer")
    p166:ArmOfferTimer()
    task.spawn(function() -- line: 1463
        -- upvalues: p166 (copy), p168 (copy)
        local function v106() -- line: 1464
            -- upvalues: p166 (copy), p168 (copy)
            return p166.Services.Monetization.Prices.Get({
                Name = p168.Product
            })
        end

        local ok, result = pcall(v106)

        if ok and type(result) == "number" and result > 0 and p166.OfferEntry == p168 then
            p166.Hud:SetOfferPrice(result)
        end
    end)
end

function t2.ArmOfferTimer(p169) -- line: 1473
    p169.OfferToken = (p169.OfferToken or 0) + 1

    local OfferToken = p169.OfferToken

    p169.Hud:RunOfferTimer(8)
    task.delay(8, function() -- line: 1477
        -- upvalues: p169 (copy), OfferToken (copy)
        if OfferToken == p169.OfferToken and p169.Mode == "Offer" then
            p169:CloseOffer()
        end
    end)
end

function t2.PressBuy(p170) -- line: 1484
    if p170.Mode == "Offer" and p170.OfferEntry then
        p170:ArmOfferTimer()
        p170.Services.Monetization:Prompt({
            Name = p170.OfferEntry.Product
        })
    end
end

function t2.CloseOffer(p171) -- line: 1492
    if p171.Mode == "Offer" then
        p171.OfferToken = (p171.OfferToken or 0) + 1
        p171.OfferEntry = nil
        p171.Hud:SetFishLabel("Fish Again")
        p171:SetMode("Idle")
    end
end

function t2.SyncStage(p172) -- line: 1502
    if not p172.StageCard:WillCover() then
        p172:ApplyStage()
    end
end

function t2.OnState(p173, p174) -- line: 1509
    p173.Data = {
        Stage = p174.Stage,
        Unlocked = p174.Unlocked,
        Best = p174.Best,
        Perks = p173:KeepPendingStop(p174.Perks)
    }
    p173:SyncStage()
    p173:RenderUpgrades()

    if not p174.Perks or p174.Perks.Guide ~= false then
        if not p173.GuideCaught then
            p173:EndGuide()
        end
    else
        p173:StartGuide()
    end

    if p173.Mode == "Waiting" then
        p173.ReplyToken = (p173.ReplyToken or 0) + 1

        if p174.Line then
            p173.Level = p174.Line.Level

            local function v107() -- line: 1524
                -- upvalues: p173 (copy), p174 (copy)
                p173.Scene:ShowHero(p174.Line)
            end

            local ok, result = pcall(v107)

            if not ok then
                warn(string.format("ice_fishing_hero_failed: %s (%s)", tostring(p174.Line.Name), (tostring(result))))
            end

            p173:ShowDecision(p174.Line)
        else
            p173:BackToIdle()
        end
    end
end

function t2.ShowStageCard(p175, p176, p177) -- line: 1536
    -- upvalues: IceFishingConfig (copy), Theme (copy)
    p175.StageCard:Play({
        Title = p176.Title,
        Count = string.format("%d/%d", p177, IceFishingConfig.ReleasedStages),
        Color = Theme.Accent(p176.Key),
        Art = p176.Art
    }, function() -- line: 1542
        -- upvalues: p175 (copy)
        if p175.Active then
            p175:ApplyStage(true)
        end
    end)
end

function t2.OnStage(p178, p179) -- line: 1549
    -- upvalues: IceFishingConfig (copy)
    local v108 = IceFishingConfig.StageOf(p178.Data.Stage)

    p178.Data.Stage = p179

    local v109, v110 = IceFishingConfig.StageOf(p179)

    if not v109 or v109 == v108 then
        p178:SyncStage()
    else
        p178:ShowStageCard(v109, v110)
    end
end

function t2.OnStageBusy(p180) -- line: 1560
    p180.Utils.Messaging.Notification({
        Text = "Finish your catch first",
        Duration = 3
    })
end

function t2.OnCaught(p181, p182) -- line: 1567
    p181.ReplyToken = (p181.ReplyToken or 0) + 1

    if p181.Mode == "Walking" then
        return
    end

    p181.Level = p182.Level

    local Key = p181.StageNow.Key

    p181.Data.Best[Key] = math.max(p181.Data.Best[Key] or 0, p182.Level)
    p181:SetMode("Rising")
    task.spawn(p181.Guard, p181, "rise", function() -- line: 1576
        -- upvalues: p181 (copy), p182 (copy)
        if p181:RiseFish(p182) then
            p181:ShowDecision(p182)
        end
    end)
end

function t2.OnClaimed(p183, p184) -- line: 1583
    -- upvalues: Tension (copy), t7 (copy)
    p183.ReplyToken = (p183.ReplyToken or 0) + 1
    p183.AutoClaims = 0

    if p183.Mode == "Walking" then
        return
    end

    local v112 = Tension.Heat(p184.Level)

    p183.Hud:Banner(p184.Name, {
        Hold = 2,
        Tag = if p183.AutoOn then nil else "Added to your bag! Sell it at the red booth",
        Color = p183:RarityColor(p184.Name),
        Scale = 0.85 + 0.35 * v112
    })
    p183:PlaySound(t7[p184.Level])

    if p184.Level >= 2 then
        p183.Scene:Glint(p183:RarityColor(p184.Name), 6 + 24 * v112)
    end

    p183.Scene:Payoff(p184.Level)

    if p183.Mode == "Waiting" then
        p183:SetMode("Reeling")
        task.spawn(p183.Guard, p183, "reel", function() -- line: 1605
            -- upvalues: p183 (copy)
            if p183.Scene:Reel() and p183.Scene:Wait(0.8) then
                p183:BackToIdle()
            end
        end)
    end
end

function t2.OnBought(p185, p186) -- line: 1612
    -- upvalues: v5 (copy), t7 (copy)
    if p185.Mode == "Walking" then
        return
    end

    p185.Hud:Banner(p186.Name, {
        Hold = 2,
        Tag = string.format("%s back in your bag", p186.Name),
        Color = v5
    })
    p185:PlaySound(t7[p186.Level])
    p185:CloseOffer()
end

function t2.OnSwing(p187, p188, p189, p190, p191, p192) -- line: 1625
    -- upvalues: Tension (copy)
    p187.ReplyToken = (p187.ReplyToken or 0) + 1

    if p187.Mode == "Walking" then
        return
    end

    p187.SwingLevel = p188

    if type(p191) == "number" then
        p187.SwingMisses = p191
    else
        p187.SwingMisses = 0
    end

    p187.SwingDir = p189
    p187.SwingAt = os.clock()
    p187.DropResult = nil
    p187.RingHit = false
    p187.Hud:SetSwingAuto(p190 == true)
    p187:SetMode("Swing")
    p187.Scene:BeginSwing(p188, p187.StageIndex, p189)
    p187.Hud:SetSwing(p187.RunView, p187:CatchPercent(false), p187:CatchPercent(true), p187:BonusPercents())
    p187.Tension:Build(p188)
    p187.Scene:SetMenace(p188, Tension.Heat(p188))
    p187:RumbleTo(Tension.Heat(p188))
    p187:LeanTo(0.25 + 0.35 * Tension.Heat(p188))

    if p190 == true then
        p187:AutoDrop(p188, p192 == true)
    else
        p187:BindDrop()
    end
end

function t2.OnDropped(p193, p194, p195) -- line: 1651
    -- upvalues: IceFishingConfig (copy)
    if p193.Mode ~= "Swing" and p193.Mode ~= "Watch" or type(p194) ~= "number" or not p193.SwingLevel then
        return
    end

    if p195 == true and not p193.RingHit then
        p193.RingHit = true

        if p193.Mode == "Watch" then
            p193:BoostChance()
        end
    end

    if p193.Mode == "Swing" then
        p193:StartDrop()
    end

    p193.Scene.LandOffset = IceFishingConfig.SwingOffset(p194, p193.SwingLevel, p193.SwingDir)
end

function t2.OnResult(p196, p197, p198, p199) -- line: 1667
    if p196.Mode == "Watch" then
        if p196.Guiding and p197 then
            p196.GuideCaught = true
            p196.Data.Perks.Guide = true
        end

        p196.DropResult = {
            Landed = p197,
            View = p198,
            Unlocked = p199
        }
    end
end

function t2.OnRefused(p200) -- line: 1678
    if p200.Mode == "Watch" or p200.Mode == "Swing" then
        p200:Recover("refused", p200.SwingLevel)
    end
end

function t2.OnBagFull(p201) -- line: 1685
    -- upvalues: v4 (copy)
    p201.ReplyToken = (p201.ReplyToken or 0) + 1

    if p201.Mode == "Walking" then
        return
    end

    p201.Hud:Toast(p201.AutoOn and "Your bag is full, Auto stopped" or "Your bag is full", v4)
    p201:PlaySound("Error")

    if p201.AutoOn then
        p201:SetAuto(false)
    end

    p201:BackToIdle()
end

function t2.OnUpgraded(p202, p203, p204) -- line: 1698
    -- upvalues: IceFishingConfig (copy), v2 (copy)
    p202.Data.Perks = p202:KeepPendingStop(p204)
    p202:RenderUpgrades()
    p202.Hud:PopUpgrade(p203)

    local v113 = "Auto unlocked!"

    if p203 == "Luck" then
        v113 = string.format("Luck Level %d!", p204.Luck)
    elseif p203 == "Aim" then
        v113 = string.format("Auto Aim %d%%!", (math.round(IceFishingConfig.AimShare(p204.Aim) * 100)))
    end

    p202.Hud:Toast(v113, v2)
    p202:PlaySound("AchievementClaim")
end

function t2.OnUpgradeFailed(p205, p206) -- line: 1709
    -- upvalues: v4 (copy)
    p205.Hud:Toast(tostring(p206), v4)
    p205:PlaySound("Error")
end

return t2
