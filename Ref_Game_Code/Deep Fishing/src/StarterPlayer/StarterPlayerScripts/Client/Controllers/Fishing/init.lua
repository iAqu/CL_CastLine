-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local t1 = {
    SubModules = script:GetChildren()
}
local t2 = {
    "TouchGui",
    "TouchControlFrame",
    "DynamicThumbstickFrame"
}

local function pointInside(p1, p2) -- line: 18
    if not p1 then
        return false
    end

    local AbsolutePosition, AbsoluteSize = p1.AbsolutePosition, p1.AbsoluteSize

    if p2.X >= AbsolutePosition.X and p2.X <= AbsolutePosition.X + AbsoluteSize.X and p2.Y >= AbsolutePosition.Y then
        return p2.Y <= AbsolutePosition.Y + AbsoluteSize.Y
    end

    return false
end

local ButtonR2 = Enum.KeyCode.ButtonR2

local function classifyThrow(p3) -- line: 38
    if p3 >= 9 and p3 < 12 then
        return "Perfect"
    end

    if not (p3 >= 3 and p3 < 19) then
        return "Bad"
    end

    return "Good"
end

local function isThrowInput(p4) -- line: 48
    -- upvalues: ButtonR2 (copy)
    if p4.UserInputType == Enum.UserInputType.MouseButton1 or p4.UserInputType == Enum.UserInputType.Touch then
        return true
    end

    return p4.KeyCode == ButtonR2
end

function t1.HUD(p5) -- line: 54
    return p5.UI:Get("Fishing")
end

function t1.Footer(p6) -- line: 58
    local v1 = p6.UI and p6.UI.Manager

    return v1 and v1.Elements and v1.Elements.Footer
end

function t1.RefreshFooter(p7) -- line: 63
    local v2 = p7:Footer()

    if v2 and v2.SetHold then
        v2:SetHold("Fishing", not (if p7.CanThrow then p7:IsRodHeld() else p7.OnBoat and p7:IsRodHeld()))
    end
end

function t1.IsCasting(p8) -- line: 70
    local ThrowCinematic = p8.Controllers.ThrowCinematic

    if p8.Charging == true or ThrowCinematic.Active == true then
        return true
    end

    return rawget(ThrowCinematic, "OutroToken") ~= nil
end

function t1.SyncCastPrompts(p9) -- line: 77
    local v3 = p9:IsCasting()

    if v3 ~= p9.CastPromptsHidden then
        p9.CastPromptsHidden = v3

        if v3 then
            p9.Modules.Interaction.Proximity.Hide()
        else
            p9.Modules.Interaction.Proximity.Show()
        end
    end
end

function t1.IsRodHeld(p10) -- line: 90
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local Tool = Character and Character:FindFirstChildOfClass("Tool")

    if not Tool then
        return false, "no_rod"
    end

    local v4 = p10.PlayerData:Get()
    local v5 = v4 and v4.RodEquipped

    if not v5 then
        return false, "no_rod_equipped"
    end

    if Tool.Name == v5 then
        return true
    end

    return false, "rod_mismatch"
end

function t1.StartHook(p11) -- line: 107
    -- upvalues: RunService (copy)
    if p11.Charging then
        return
    end

    if p11.Controllers.ThrowCinematic:GetBagRoom() <= 0 then
        p11.Modules.Fishing.ThrowCodes.Report("client", "bag_full")
        p11:WarnBagFull()
    else
        p11.Charging = true
        p11.Controllers.ThrowCinematic:BeginCharge()
        p11.ThrowTier = nil
        p11.HookT = 0
        p11.HookDir = 1

        local v6 = p11:HUD()

        v6:ShowHook()
        p11.GoldenCharge = p11.Config.PolishConfig.C04.Enabled and p11.Config.GoldenThrowConfig.NextIsGolden(p11.PlayerData:Get())
        p11.PatienceCharge = p11.Config.GoldenThrowConfig.NextIsSpike(p11.PlayerData:Get())
        p11.AbilityCharge = if p11.Config.AbilityConfig.NextTriggers(p11.PlayerData:Get()) then p11.Config.AbilityConfig.Equipped(p11.PlayerData:Get()) else nil
        v6:SetHookGolden(p11.GoldenCharge)

        if p11.GoldenCharge then
            p11.Controllers.ThrowCinematic.Sub.ChargeFX:Gild()
        end

        if p11.AbilityCharge then
            p11.Controllers.ThrowCinematic.Sub.ChargeFX:Empower(p11.AbilityCharge)
        end

        local HookSteps = v6:GetHookSteps()

        local function tierAt(p12) -- line: 139
            -- upvalues: HookSteps (copy)
            if HookSteps < 2 then
                return nil
            end

            local v8 = 1 + p12 * (HookSteps - 1)

            if v8 >= 9 and v8 < 12 then
                return "Perfect"
            end

            if not (v8 >= 3 and v8 < 19) then
                return "Bad"
            end

            return "Good"
        end

        local HookT, HookT2 = p11.HookT, p11.HookT
        local v9

        if not (HookSteps < 2) then
            local v10 = 1 + HookT2 * (HookSteps - 1)

            v9 = if v10 >= 9 and v10 < 12 then "Perfect" elseif not (v10 >= 3 and v10 < 19) then "Bad" else "Good"
        end

        v6:RenderHook(HookT, v9)

        local v11
        local HookT3 = p11.HookT
        local v12

        if HookSteps < 2 then
            v12 = nil
        else
            local v13 = 1 + HookT3 * (HookSteps - 1)

            v12 = if v13 >= 9 and v13 < 12 then "Perfect" elseif not (v13 >= 3 and v13 < 19) then "Bad" else "Good"
        end

        p11.HookConnection = RunService.RenderStepped:Connect(function(p13) -- line: 150
            -- upvalues: p11 (copy), v6 (copy), HookSteps (copy), v11 (ref), v12 (ref)
            p11.HookT += p11.HookDir * (p13 / 0.75)

            if p11.HookT >= 1 then
                p11.HookT = math.max(2 - p11.HookT, 0)
                p11.HookDir = -1
            elseif p11.HookT <= 0 then
                p11.HookT = math.min(-p11.HookT, 1)
                p11.HookDir = 1
            end

            local HookT = p11.HookT
            local v16

            if not (HookSteps < 2) then
                local v17 = 1 + HookT * (HookSteps - 1)

                v16 = if v17 >= 9 and v17 < 12 then "Perfect" elseif not (v17 >= 3 and v17 < 19) then "Bad" else "Good"
            end

            v6:RenderHook(p11.HookT, v16)

            if v16 == "Perfect" and v12 ~= "Perfect" then
                p11.Controllers.ThrowCinematic:ChargeBeat()
            end

            v12 = v16
            p11.Controllers.ThrowCinematic:UpdateCharge(p13, v16)

            if not (HookSteps >= 2) then
                return
            end

            local v19 = math.floor(1 + p11.HookT * (HookSteps - 1) + 0.5)

            if v19 ~= v11 then
                v11 = v19

                if v19 % 3 == 0 then
                    p11.Modules.Sound.Play("Tick")
                end
            end
        end)
    end
end

function t1.PerfectChain(p14, p15) -- line: 180
    local AutoFishing = rawget(p14, "AutoFishing")

    if AutoFishing and (AutoFishing.DrivingThrow or AutoFishing.On) then
        return 0
    end

    if p15 == "Perfect" then
        p14.PerfectRun = (rawget(p14, "PerfectRun") or 0) + 1
    else
        p14.PerfectRun = 0
    end

    local C13 = p14.Config.PolishConfig.C13

    if not (C13.Enabled and p14.PerfectRun >= C13.From) then
        return 0
    end

    return p14.PerfectRun
end

function t1.ScoreThrow(p16) -- line: 190
    local HookSteps = p16:HUD():GetHookSteps()

    if HookSteps < 2 then
        p16.Modules.Fishing.ThrowCodes.Report("client", "no_hook_steps")
    else
        local v20 = 1 + p16.HookPower * (HookSteps - 1)
        local v21 = if v20 >= 9 and v20 < 12 then "Perfect" elseif not (v20 >= 3 and v20 < 19) then "Bad" else "Good"

        p16.ThrowTier = v21

        local v22 = p16:PerfectChain(v21)

        if v21 == "Perfect" then
            local C13 = p16.Config.PolishConfig.C13
            local v24 = math.min(1 + C13.PitchStep * (v22 - 1), C13.PitchMax)

            p16.Modules.Sound.Play(if v22 > 0 then {
                Name = "BrightPrice",
                PlaybackSpeed = v24
            } else "BrightPrice")
        end

        p16:HUD():ShowThrowResult(v21, p16.GoldenCharge, p16.PatienceCharge, v22, p16.AbilityCharge)
    end
end

function t1.TierAt(p17, p18) -- line: 211
    local HookSteps = p17:HUD():GetHookSteps()

    if HookSteps < 2 then
        return nil
    end

    local v25 = 1 + p18 * (HookSteps - 1)

    if v25 >= 9 and v25 < 12 then
        return "Perfect"
    end

    if not (v25 >= 3 and v25 < 19) then
        return "Bad"
    end

    return "Good"
end

function t1.StopHook(p19) -- line: 219
    if p19.Charging then
        p19.Charging = false

        if p19.HookConnection then
            p19.HookConnection:Disconnect()
            p19.HookConnection = nil
        end

        local v26 = (1 + math.random() * 8) * 1E-07

        if p19.HookT + v26 < 1 then
            p19.HookPower = p19.HookT + v26
        else
            p19.HookPower = p19.HookT - v26
        end

        p19:ScoreThrow()
        p19:HUD():HideHook()

        if p19:InReleaseArea() then
            p19.Controllers.ThrowCinematic:ReleaseCharge(p19.HookPower)
        else
            p19.Controllers.ThrowCinematic:EndImmediate()
            p19:WarnWrongSpot()
        end
    end
end

function t1.InReleaseArea(p20) -- line: 245
    -- upvalues: Players (copy)
    local HumanoidRootPart, v27

    if p20.CanThrow then
        v27 = true
    elseif p20.Controllers.Boat:CastModel() ~= nil then
        v27 = true
    else
        local Character = Players.LocalPlayer.Character

        HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        v27 = false
    end

    if v27 then
        return true
    end

    local ThrowArea = p20.Modules.Fishing.ThrowArea

    return HumanoidRootPart ~= nil and (ThrowArea.IsInside(p20.Modules.World.WorldFolder.Interactable("Throw"), HumanoidRootPart.Position, ThrowArea.RELEASE_MARGIN))
end

function t1.IsLocallyInside(p21) -- line: 256
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart then
        return p21.Modules.Fishing.ThrowArea.IsInside(p21.Modules.World.WorldFolder.Interactable("Throw"), HumanoidRootPart.Position)
    end

    return false
end

function t1.InArea(p22) -- line: 265
    return p22.CanThrow or p22:IsLocallyInside() or p22.Controllers.Boat:CastModel() ~= nil
end

function t1.CanStartThrow(p23) -- line: 269
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character and Character:GetAttribute("Swimming") then
        return false, "swimming"
    end

    if not p23:InArea() then
        return false, "not_in_area"
    end

    local Boat = p23.Controllers.Boat
    local v28 = Boat:CastModel()

    if v28 and not Boat:IsStopped(v28) then
        return false, "boat_moving"
    end

    local v29, v30 = p23:IsRodHeld()

    if not v29 then
        return false, v30
    end

    if p23:RodWrongHere() then
        return false, "wrong_rod"
    end

    if p23.Controllers.ThrowCinematic.Active then
        return false, "already_active"
    end

    if p23.Controllers.Cutscene:IsBusy() then
        return false, "cutscene"
    end

    if p23.Controllers.Trade.State ~= nil then
        return false, "trading"
    end

    if p23.Modules.Interaction.Dialog.AnyActive() then
        return false, "ui_open"
    end

    return true
end

function t1.RodWrongHere(p24) -- line: 304
    local v31 = p24.PlayerData:Get()

    if v31 then
        return p24.Config.EventGearConfig.CursedHere(v31, v31.RodEquipped or "Wooden Rod")
    end

    return false
end

function t1.ShouldWarnWrongRod(p25) -- line: 312
    return p25:InArea() and p25:IsRodHeld() and p25:RodWrongHere()
end

function t1.WarnWrongRod(p26) -- line: 316
    local elapsed = os.clock()

    if elapsed - (p26.LastWrongRodWarn or (-1e999)) < 3 then
        return
    end

    p26.LastWrongRodWarn = elapsed

    local v32 = p26.Config.EventGearConfig.SetHere(p26.PlayerData:Get()) ~= nil

    p26.Utils.Messaging.Notification({
        Style = "Error",
        Duration = 3,
        Text = v32 and "Only <font color=\"#FFC800\">Halloween rods</font> work here" or "Can't use a Halloween rod here"
    })
end

function t1.BlockedByTrade(p27) -- line: 331
    local _, v33 = p27:CanStartThrow()

    return v33 == "trading"
end

function t1.WarnTrading(p28) -- line: 336
    local elapsed = os.clock()

    if not (elapsed - (p28.LastTradingWarn or (-1e999)) < 3) then
        p28.LastTradingWarn = elapsed
        p28.Utils.Messaging.Notification({
            Text = "Finish your trade first!",
            Style = "Error",
            Duration = 3
        })
    end
end

function t1.ShouldWarnWrongSpot(p29) -- line: 350
    if p29:InArea() or p29.Controllers.ThrowCinematic.Active then
        return false
    end

    return (p29:IsRodHeld())
end

function t1.WarnWrongSpot(p30) -- line: 361
    local elapsed = os.clock()

    if not (elapsed - p30.LastWrongSpotWarn < 3) then
        p30.LastWrongSpotWarn = elapsed
        p30.Utils.Messaging.Notification({
            Text = "Go to the <font color=\"#FFC800\">pier</font> to fish",
            Style = "Error",
            Duration = 3
        })
    end
end

function t1.WarnBagFull(p31) -- line: 375
    local AutoFishing = rawget(p31, "AutoFishing")

    if AutoFishing then
        AutoFishing:BagFullCast()
    end

    local elapsed = os.clock()

    if not (elapsed - (p31.LastBagFullWarn or (-1e999)) < 3) then
        p31.LastBagFullWarn = elapsed
        p31.Utils.Messaging.Notification({
            Text = "Backpack full! Sell some fish",
            Style = "Error",
            Duration = 4
        })
    end
end

function t1.WarnBagLow(p32) -- line: 393
    local elapsed = os.clock()

    if not (elapsed - (p32.LastBagLowWarn or (-1e999)) < 120) then
        p32.LastBagLowWarn = elapsed
        p32.Utils.Messaging.Notification({
            Text = "Backpack almost full!",
            Style = "Warning",
            Duration = 4
        })
    end
end

function t1.UIOwnsScreen(p33) -- line: 407
    local Manager = p33.UI.Manager

    if Manager and #Manager.Opened.Frames > 0 then
        return true
    end

    local Backpack = p33.Controllers.Backpack

    return Backpack ~= nil and Backpack.IsOpen == true
end

function t1.ThumbstickFrame(_) -- line: 416
    -- upvalues: Players (copy), t2 (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")

    for _, v34 in ipairs(t2) do
        PlayerGui = PlayerGui and PlayerGui:FindFirstChild(v34)
    end

    return if PlayerGui and PlayerGui:IsA("GuiObject") then PlayerGui else nil
end

function t1.CastBlockFrame(p35) -- line: 424
    local Left = p35.UI:Get("Left")

    Left = Left and Left.Frame and Left.Frame:FindFirstChild("CastBlock")

    return if Left and Left:IsA("GuiObject") then Left else nil
end

function t1.TouchBlocked(p36, p37) -- line: 430
    local v35 = p36:ThumbstickFrame()
    local v36 = false

    if v35 then
        local AbsolutePosition, AbsoluteSize = v35.AbsolutePosition, v35.AbsoluteSize

        if p37.X >= AbsolutePosition.X and p37.X <= AbsolutePosition.X + AbsoluteSize.X and p37.Y >= AbsolutePosition.Y then
            v36 = p37.Y <= AbsolutePosition.Y + AbsoluteSize.Y
        end
    end

    if not v36 then
        local v37 = p36:CastBlockFrame()

        if not v37 then
            return false
        end

        local AbsolutePosition, AbsoluteSize = v37.AbsolutePosition, v37.AbsoluteSize

        v36 = p37.X >= AbsolutePosition.X and p37.X <= AbsolutePosition.X + AbsoluteSize.X and p37.Y >= AbsolutePosition.Y and p37.Y <= AbsolutePosition.Y + AbsoluteSize.Y
    end

    return v36
end

function t1.HandleThrowPress(p38) -- line: 434
    local v38, v39 = p38:CanStartThrow()

    if v38 then
        p38:StartHook()
    else
        if v39 then
            p38.Modules.Fishing.ThrowCodes.Report("client", v39)
        end

        if v39 == "wrong_rod" then
            p38:WarnWrongRod()
        elseif v39 == "trading" then
            p38:WarnTrading()
        elseif p38:ShouldWarnWrongSpot() then
            p38:WarnWrongSpot()
        end
    end
end

function t1.BeginTouchCandidate(p39, p40) -- line: 456
    local t4 = {
        Input = p40,
        Start = Vector2.new(p40.Position.X, p40.Position.Y),
        WarnOnly = not p39:CanStartThrow()
    }

    p39.TouchCandidate = t4

    if not t4.WarnOnly then
        task.delay(0.1, function() -- line: 468
            -- upvalues: p39 (copy), t4 (copy)
            if p39.TouchCandidate == t4 then
                p39.TouchCandidate = nil
                p39:HandleThrowPress()
            end
        end)
    end
end

function t1.Init(p41) -- line: 477
    -- upvalues: Players (copy), UserInputService (copy), RunService (copy), ButtonR2 (copy)
    p41:InitSubModules()
    p41.CanThrow = false
    p41.Charging = false
    p41.HookT = 0
    p41.TouchCandidate = nil
    p41.LastWrongSpotWarn = (-1e999)
    p41.CastPromptsHidden = false
    RunService.Heartbeat:Connect(function() -- line: 486
        -- upvalues: p41 (copy)
        p41:SyncCastPrompts()
    end)
    p41.OnBoat = false
    task.spawn(function() -- line: 491
        -- upvalues: p41 (copy)
        while true do
            local function v40() -- line: 493
                -- upvalues: p41 (copy)
                return p41.Controllers.Boat:CastModel()
            end

            local ok, result = pcall(v40)
            local v41 = ok and result ~= nil

            if v41 ~= p41.OnBoat then
                p41.OnBoat = v41
                p41:RefreshFooter()
            end

            task.wait(0.25)
        end
    end)
    p41.Events.Client("Fishing"):Connect(function(p42, ...) -- line: 505
        -- upvalues: p41 (copy)
        if p42 == "Entered" then
            p41.CanThrow = true
            p41:HUD():UpdateGuide()
        elseif p42 == "Left" then
            p41.CanThrow = false
            p41.TouchCandidate = nil
            p41:HUD():HideGuide()
        end

        p41:RefreshFooter()
    end)

    local function bindCharacter(p43) -- line: 520
        -- upvalues: p41 (copy)
        if not p43 then
            return
        end

        local function onTool(p44) -- line: 524
            -- upvalues: p41 (copy)
            if p44:IsA("Tool") then
                task.defer(function() -- line: 526
                    -- upvalues: p41 (copy)
                    p41:RefreshFooter()
                end)
            end
        end

        p43.ChildAdded:Connect(onTool)
        p43.ChildRemoved:Connect(onTool)
    end

    local Character = Players.LocalPlayer.Character

    if Character then
        local function onTool(p45) -- line: 524
            -- upvalues: p41 (copy)
            if p45:IsA("Tool") then
                task.defer(function() -- line: 526
                    -- upvalues: p41 (copy)
                    p41:RefreshFooter()
                end)
            end
        end

        Character.ChildAdded:Connect(onTool)
        Character.ChildRemoved:Connect(onTool)
    end

    Players.LocalPlayer.CharacterAdded:Connect(function(p46) -- line: 535
        -- upvalues: p41 (copy)
        if p46 then
            local function onTool(p47) -- line: 524
                -- upvalues: p41 (copy)
                if p47:IsA("Tool") then
                    task.defer(function() -- line: 526
                        -- upvalues: p41 (copy)
                        p41:RefreshFooter()
                    end)
                end
            end

            p46.ChildAdded:Connect(onTool)
            p46.ChildRemoved:Connect(onTool)
        end

        p41:RefreshFooter()
    end)
    p41.PlayerData:OnUpdate("RodEquipped", function() -- line: 540
        -- upvalues: p41 (copy)
        p41:RefreshFooter()
    end)
    p41:RefreshFooter()
    UserInputService.InputBegan:Connect(function(p48, p49) -- line: 546
        -- upvalues: p41 (copy), ButtonR2 (copy)
        if p49 or p48.UserInputType ~= Enum.UserInputType.MouseButton1 and p48.UserInputType ~= Enum.UserInputType.Touch and p48.KeyCode ~= ButtonR2 then
            return
        end

        if p48.UserInputType == Enum.UserInputType.Touch then
            if not p41:TouchBlocked(Vector2.new(p48.Position.X, p48.Position.Y)) and (p41:CanStartThrow() or p41:ShouldWarnWrongSpot() or p41:ShouldWarnWrongRod() or p41:BlockedByTrade()) then
                p41:BeginTouchCandidate(p48)
            end
        elseif p48.KeyCode ~= ButtonR2 or not p41:UIOwnsScreen() then
            local Proximity = p41.Modules.Interaction.Proximity

            if p48.UserInputType == Enum.UserInputType.MouseButton1 and Proximity and Proximity.PointerOverPrompt and Proximity.PointerOverPrompt() then
                return
            end

            p41:HandleThrowPress()
        else
            p41.Modules.Fishing.ThrowCodes.Report("client", "ui_open")
        end
    end)
    UserInputService.InputChanged:Connect(function(p50) -- line: 574
        -- upvalues: p41 (copy)
        local TouchCandidate = p41.TouchCandidate

        if TouchCandidate and p50 == TouchCandidate.Input and (Vector2.new(p50.Position.X, p50.Position.Y) - TouchCandidate.Start).Magnitude > 16 then
            p41.TouchCandidate = nil
        end
    end)
    UserInputService.InputEnded:Connect(function(p51) -- line: 585
        -- upvalues: p41 (copy), ButtonR2 (copy)
        if p51.UserInputType ~= Enum.UserInputType.MouseButton1 and p51.UserInputType ~= Enum.UserInputType.Touch and p51.KeyCode ~= ButtonR2 then
            return
        end

        if p41.TouchCandidate and p51 == p41.TouchCandidate.Input then
            local TouchCandidate = p41.TouchCandidate

            p41.TouchCandidate = nil

            if TouchCandidate.WarnOnly and p41:ShouldWarnWrongRod() then
                p41:WarnWrongRod()
            elseif TouchCandidate.WarnOnly and p41:ShouldWarnWrongSpot() then
                p41:WarnWrongSpot()
            elseif TouchCandidate.WarnOnly and p41:BlockedByTrade() then
                p41:WarnTrading()
            end
        end

        p41:StopHook()
    end)
end

return t1
