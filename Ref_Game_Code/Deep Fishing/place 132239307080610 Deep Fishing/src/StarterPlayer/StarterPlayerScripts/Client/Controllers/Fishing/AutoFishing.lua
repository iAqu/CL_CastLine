-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local TextChatService = game:GetService("TextChatService")
local UserInputService = game:GetService("UserInputService")
local WaitFor = require(game.ReplicatedStorage.Shared.Utils.Common.WaitFor)
local Sea = require(game.ReplicatedStorage.Shared.Modules.World.Sea)

return {
    Footer = function(p1) -- Footer | line: 47
        local v1 = p1.UI and p1.UI.Manager

        return v1 and v1.Elements and v1.Elements.Footer
    end,
    Toggle = function(p2) -- Toggle | line: 52
        if not p2.On then
            local v2 = p2.PlayerData:Get()
            local v3 = v2 and tonumber(v2.Level) or 0
            local v4 = v2 and v2.Experiments
            local v5 = type(v4) == "table" and tonumber(v4.AutoFishLevel) or 5

            if v3 < v5 then
                p2.Utils.Messaging.Notification({
                    Style = "Error",
                    Duration = 4,
                    Text = string.format("Auto fishing unlocks at <font color=\"#FFC800\">Level %d</font>", v5)
                })

                return
            end
        end

        p2:SetOn(not p2.On)

        if p2.On and not p2.Controllers.Fishing:CanStartThrow() then
            p2.Utils.Messaging.Notification({
                Text = "Auto fishing <font color=\"#FFC800\">waiting</font>. Go to the water with your rod",
                Duration = 5
            })
        end
    end,
    ConnectSteer = function(p3) -- ConnectSteer | line: 76
        -- upvalues: RunService (copy)
        if not p3.SteerConnection then
            p3.SteerConnection = RunService.Heartbeat:Connect(function(p4) -- line: 81
                -- upvalues: p3 (copy)
                p3:Steer(p4)

                if not p3.On and not p3.DrivingThrow then
                    p3.SteerConnection:Disconnect()
                    p3.SteerConnection = nil
                end
            end)
        end
    end,
    SetOn = function(p5, p6) -- SetOn | line: 91
        local v6 = p6 == true

        if p5.On == v6 then
            return
        end

        p5.On = v6

        if v6 then
            p5:ConnectSteer()
        end

        p5.Modules.Sound.Play("UIClick")

        local v7 = p5:Footer()

        if v7 and v7.SetAutoFishing then
            v7:SetAutoFishing(v6)
        end

        p5:RefreshButtons()

        local Left = p5.UI:Get("Left")

        if Left and Left.SetAutoEarningsActive then
            Left:SetAutoEarningsActive(v6)
        end

        p5.FullWarned = false

        if v6 then
            p5:HideChat()
            p5:StartTally()
            p5:StartLoop()
        else
            p5:Summarize(p5.Config.PolishConfig.C10.RunTitle)
            p5.Tally = nil
            p5.LoopToken = nil
            p5.Target = nil

            local ThrowCinematic = p5.Controllers.ThrowCinematic

            if p5.DrivingThrow and ThrowCinematic.Active and not ThrowCinematic.ReelRequested then
                ThrowCinematic.AimLocked = false
            end
        end
    end,
    HideChat = function(_) -- HideChat | line: 130
        -- upvalues: StarterGui (copy), TextChatService (copy)
        local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

        if not (ChatInputBarConfiguration and ChatInputBarConfiguration.IsFocused) then
            local function v8() -- line: 136
                -- upvalues: StarterGui (copy)
                StarterGui:SetCore("ChatActive", false)
            end

            pcall(v8)
        end
    end,
    OwnsAutoSell = function(p8) -- OwnsAutoSell | line: 141
        local v9 = p8.PlayerData:Get()
        local v10 = v9 and v9.Gamepasses

        return (v10 and v10["Auto Sell"]) == true
    end,
    Boost = function(p9) -- Boost | line: 147
        return p9.Modules.Items.Enchant.Best(p9.PlayerData:Get(), "AutoBoost")
    end,
    Finds = function(p10) -- Finds | line: 151
        return p10.Modules.Items.Enchant.Best(p10.PlayerData:Get(), "AutoFinds") ~= nil
    end,
    RefreshButtons = function(p11) -- RefreshButtons | line: 155
        local v11 = p11.On == true or p11.BagFull == true
        local v12 = p11:OwnsAutoSell()

        for v13, v14 in pairs(p11.FilterButtons or {}) do
            if v11 then
                v14.Visible = not (v13 == "AutoDelete" and v12)
            else
                v14.Visible = v11
            end
        end
    end,
    BagFullCast = function(p12) -- BagFullCast | line: 163
        if not p12.BagFull then
            p12.BagFull = true
            p12:RefreshButtons()
        end
    end,
    OpenFilterPanel = function(p13, p14) -- OpenFilterPanel | line: 171
        if p14 ~= "AutoSell" or p13:OwnsAutoSell() then
            p13.UI:Open("AutoSell")
        else
            p13.Services.Monetization:Prompt({
                Name = "Auto Sell"
            })
        end
    end,
    WarnFull = function(p15) -- WarnFull | line: 179
        if not p15.FullWarned then
            p15.FullWarned = true
            p15.Utils.Messaging.Notification({
                Text = "Backpack full, auto paused. Use <font color=\"#FFC800\">Auto Sell / Auto Delete</font>",
                Style = "Error",
                Duration = 5
            })
        end
    end,
    StartLoop = function(p16) -- StartLoop | line: 191
        local t2 = {}

        p16.LoopToken = t2
        task.spawn(function() -- line: 194
            -- upvalues: p16 (copy), t2 (copy)
            local v15 = os.clock() + 0.3
            local v16 = false
            local v17 = false
            local v18

            while true do
                if p16.On and p16.LoopToken == t2 then
                    local Fishing, ThrowCinematic = p16.Controllers.Fishing, p16.Controllers.ThrowCinematic
                    local v19, v20

                    if Fishing:InArea() then
                        v19 = true
                    elseif v17 then
                        if v18 then
                            if os.clock() - v18 >= 1.5 then
                                break
                            else
                                v20 = v18
                                v19 = v17
                            end
                        else
                            v19 = v17
                            v20 = os.clock()
                        end
                    else
                        v20 = v18
                        v19 = v17
                    end

                    if ThrowCinematic.Active or Fishing.Charging then
                        v16 = true
                    else
                        local v21, v22

                        if v16 then
                            local v23, v24

                            if p16:Boost() then
                                v23 = 1.3
                                v24 = 1.6
                            else
                                v23 = 1.5
                                v24 = 2.5
                            end

                            v21 = os.clock() + v23 + math.random() * (v24 - v23)
                            v22 = false
                        else
                            v22 = v16
                            v21 = v15
                        end

                        v15 = v21
                        v16 = v22

                        if not (v21 <= os.clock()) or not Fishing:CanStartThrow() or Fishing:UIOwnsScreen() then
                        elseif ThrowCinematic:GetBaitCapacity() > 0 then
                            p16.FullWarned = false
                            v16 = true
                            p16:DriveCast(Fishing)
                        else
                            p16:WarnFull()
                        end
                    end

                    task.wait(0.2)
                    v17 = v19
                    v18 = v20
                    continue
                end

                return
            end

            p16:SetOn(false)
            p16.Utils.Messaging.Notification({
                Text = "Auto fishing off. You left the water",
                Style = "Warning",
                Duration = 4
            })
        end)
    end,
    DriveCast = function(p17, p18) -- DriveCast | line: 244
        local v25 = p17:Boost()

        p17.DrivingThrow = true
        p18:StartHook()

        if not p18.Charging then
            p17.DrivingThrow = false

            return
        end

        local v27 = if v25 then 0.75 else 0.9
        local v26 = if v25 then 1.1 else 2

        task.wait(v27 + math.random() * (v26 - v27))

        if p18.Charging then
            if v25 then
                p18.HookT = p17:BoostedHookT(p18, v25)
            else
                p18.HookT = math.random()
            end

            p18:StopHook()
        end
    end,
    BoostedHookT = function(_, p20, p21) -- BoostedHookT | line: 264
        local v28 = if math.random() < p21 then "Perfect" else "Good"
        local n1 = 0.5

        for _ = 1, 50 do
            local v29 = math.random()
            local v30 = p20:TierAt(v29)

            if v30 == v28 then
                return v29
            end

            if v30 == "Good" then
                n1 = v29
            end
        end

        return n1
    end,
    EquipRod = function(p22) -- EquipRod | line: 279
        -- upvalues: Players (copy)
        local LocalPlayer = Players.LocalPlayer
        local Character = LocalPlayer.Character

        if not (Character and Character:FindFirstChildOfClass("Tool")) then
            local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
            local v31 = p22.PlayerData:Get()
            local RodEquipped = v31 and v31.RodEquipped or "Wooden Rod"
            local Backpack = LocalPlayer:FindFirstChild("Backpack")
            local v32 = Backpack and Backpack:FindFirstChild(RodEquipped)

            if not (Humanoid and v32 and v32:IsA("Tool")) then
                return false
            end

            Humanoid:EquipTool(v32)
        end

        return true
    end,
    TargetValid = function(_, p24, p25) -- TargetValid | line: 297
        if p24 and not p24.caught and not p24.escaped and p24.model.Parent then
            local PrimaryPart = p24.model.PrimaryPart

            return PrimaryPart ~= nil and p25 <= PrimaryPart.Position.Y + PrimaryPart.Size.Y * 0.5
        end

        return false
    end,
    PickTarget = function(p26, p27, p28, p29) -- PickTarget | line: 305
        local t3 = {}

        for _, v34 in ipairs(p27) do
            if p26:TargetValid(v34, p28) then
                table.insert(t3, v34)
            end
        end

        if #t3 == 0 then
            return nil
        end

        if p29 then
            local v35 = t3[1]

            for _, v36 in ipairs(t3) do
                if v36.model.PrimaryPart.Position.Y < v35.model.PrimaryPart.Position.Y then
                    v35 = v36
                end
            end

            return v35
        end

        local ThrowBoost = p26.ThrowBoost
        local v37, t4

        if ThrowBoost then
            t4 = {}

            local n2 = (-1e999)

            for _, v38 in ipairs(t3) do
                if not v38.special then
                    local v39 = v38.markerScore or 0

                    if n2 < v39 then
                        n2 = v39
                        t4 = { v38 }
                    elseif v39 == n2 then
                        table.insert(t4, v38)
                    end
                end
            end

            v37 = #t4 > 0
        end

        if not ThrowBoost or not v37 then
            return t3[math.random(#t3)]
        end

        return t4[math.random(#t4)]
    end,
    PickToken = function(p30, p31, p32) -- PickToken | line: 343
        local ItemName = p30.Config.SunkenTokenConfig.ItemName

        for _, v40 in ipairs(p31) do
            if v40.special and v40.name == ItemName and p30:TargetValid(v40, p32) then
                return v40
            end
        end

        return nil
    end,
    FindRank = function(p33, p34) -- FindRank | line: 353
        if p34.findRarity then
            return p33.Config.RarityConfig.GetOrder(p34.findRarity) or 0
        end

        return -1
    end,
    PickFind = function(p35, p36, p37) -- PickFind | line: 360
        local n3 = 1e999
        local v41

        for _, v42 in ipairs(p36) do
            if v42.special and p35:TargetValid(v42, p37) then
                local Y = v42.model.PrimaryPart.Position.Y

                if Y < n3 then
                    n3 = Y
                    v41 = v42
                end
            end
        end

        if not v41 then
            return nil
        end

        local v43 = v41
        local v44 = p35:FindRank(v41)

        for _, v45 in ipairs(p36) do
            if v45 ~= v41 and v45.special and p35:TargetValid(v45, p37) and v45.model.PrimaryPart.Position.Y - n3 < 5 then
                local v46 = p35:FindRank(v45)

                if v44 < v46 then
                    v44 = v46
                    v43 = v45
                end
            end
        end

        return v43
    end,
    Steer = function(p38, p39) -- Steer | line: 387
        -- upvalues: UserInputService (copy), Sea (copy)
        local ThrowCinematic, Fishing = p38.Controllers.ThrowCinematic, p38.Controllers.Fishing

        if p38.DrivingThrow and not ThrowCinematic.Active and not Fishing.Charging then
            p38.DrivingThrow = false
            p38.Target = nil
        end

        if not (p38.On and p38.DrivingThrow and ThrowCinematic.Active) then
            return
        end

        if ThrowCinematic.ThrowId ~= p38.SteerThrowId then
            p38.SteerThrowId = ThrowCinematic.ThrowId
            p38.Target = nil
            p38.TargetLast = false
            p38.SteerPointerLast = nil
            p38.LastManualAim = nil
            ThrowCinematic.AimLocked = true
            p38.ThrowFinds = p38:Finds()
            p38.ThrowBoost = p38:Boost() or false
            ThrowCinematic.FindsPastCapacity = p38.ThrowFinds
        end

        if not ThrowCinematic.Catchable or ThrowCinematic.CatchWindowOver or ThrowCinematic.Sub and ThrowCinematic.Sub.CatchMinigame and ThrowCinematic.Sub.CatchMinigame:IsActive() then
            return
        end

        local MouseLocation = UserInputService:GetMouseLocation()

        if p38.SteerPointerLast and (MouseLocation - p38.SteerPointerLast).Magnitude > 2 then
            p38.LastManualAim = os.clock()
        end

        p38.SteerPointerLast = MouseLocation

        if math.abs(ThrowCinematic.AimStickX or 0) > 0.15 then
            p38.LastManualAim = os.clock()
        end

        if ThrowCinematic:AimKeyAxis() ~= 0 then
            p38.LastManualAim = os.clock()
        end

        if p38.LastManualAim and os.clock() - p38.LastManualAim < 1.5 then
            if not ThrowCinematic.ReelRequested then
                ThrowCinematic.AimLocked = false
            end

            p38.Target = nil
        else
            ThrowCinematic.AimLocked = true

            local v48 = ThrowCinematic.Sub and ThrowCinematic.Sub.FishSchool
            local v49 = v48 and v48.Fish
            local HangPoint, ActiveLanding = ThrowCinematic.HangPoint, ThrowCinematic.ActiveLanding

            if v49 and HangPoint and ActiveLanding then
                local v50 = rawget(v48, "FrozenAt") ~= nil
                local v51, v52

                if p38.ThrowBoost or p38.ThrowFinds then
                    local v53 = p38:PickToken(v49, HangPoint.Y)

                    if v53 then
                        v51 = v53
                        v52 = true
                    else
                        v52 = false
                    end
                else
                    v52 = false
                end

                if not v52 then
                    local ThrowFinds = p38.ThrowFinds
                    local v54 = if ThrowFinds then p38:PickFind(v49, HangPoint.Y) else nil

                    v51 = if ThrowFinds and v54 then v54 elseif v50 or not p38:TargetValid(p38.Target, HangPoint.Y) then p38:PickTarget(v49, HangPoint.Y, v50) else p38.Target
                end

                if v51 ~= p38.Target then
                    p38.Target = v51
                    p38.TargetLast = false
                end

                if v51 then
                    local PrimaryPart = v51.model.PrimaryPart

                    if PrimaryPart then
                        local CAST_AXIS = Sea.CAST_AXIS
                        local v55 = ((PrimaryPart.Position - ActiveLanding) * Vector3.new(1, 0, 1)):Dot(CAST_AXIS)
                        local v56 = 8

                        if p38.ThrowBoost or p38.ThrowFinds and v51.special then
                            local v57 = if p38.TargetLast and p39 > 0 then (v55 - p38.TargetLast) / p39 else 0

                            p38.TargetLast = v55
                            v55 += v57 * 0.07333333333333333
                            v56 = 30
                        end

                        local v58 = math.clamp(v55, -50, 50)

                        ThrowCinematic.AimOffset = ThrowCinematic.AimOffset + (v58 - ThrowCinematic.AimOffset) * math.clamp(p39 * v56, 0, 1)
                    end
                end
            end
        end
    end,
    StartTally = function(p40) -- StartTally | line: 474
        local v61 = p40.PlayerData:Get()
        local t5 = {}
        local _pairs = pairs
        local v62, v63

        if v61 and v61.Index then
            local Fish = v61.Index.Fish

            if Fish then
                v62 = Fish
                v63 = true
            else
                v63 = false
            end
        else
            v63 = false
        end

        if not v63 then
            v62 = {}
        end

        for v64 in _pairs(v62) do
            t5[v64] = true
        end

        local Left = p40.UI:Get("Left")
        local v65 = Left and rawget(Left, "AutoEarnings")

        p40.Tally = {
            Fish = 0,
            Best = nil,
            BestOrder = -1,
            New = 0,
            Known = t5,
            CoinsFrom = if type(v65) ~= "number" then 0 else v65
        }
    end,
    Count = function(p41, p42, p43) -- Count | line: 485
        local Tally = p41.Tally

        if not Tally or not p41.On or type(p42) ~= "table" or type(p43) == "table" and (p43.Offline or p43.Pet) then
            return
        end

        local v66 = if p42.Name then { p42 } else p42

        for _, v67 in ipairs(v66) do
            local v68 = type(v67) == "table" and p41.Content.Item.Fish.Items[v67.Name]

            if v68 then
                Tally.Fish += 1

                local v69 = v68.Rarity and p41.Config.RarityConfig.GetOrder(v68.Rarity) or -1

                if Tally.BestOrder < v69 then
                    Tally.Best = v68.Rarity
                    Tally.BestOrder = v69
                end

                if not Tally.Known[v67.Name] then
                    Tally.Known[v67.Name] = true
                    Tally.New += 1
                end
            end
        end
    end,
    Summarize = function(p44, p45) -- Summarize | line: 507
        local C10 = p44.Config.PolishConfig.C10
        local Tally = p44.Tally
        local t7

        if not C10.Enabled or not Tally or Tally.Fish == 0 then
            return
        else
            t7 = { string.format(C10.FishFormat, p45, Tally.Fish) }

            if Tally.Best then
                local v71 = p44.Controllers.ThrowCinematic.Sub.Effects:RarityVFXColor(Tally.Best)

                table.insert(t7, string.format(C10.BestFormat, v71:ToHex(), string.upper(Tally.Best)))
            end
        end

        local Left = p44.UI:Get("Left")
        local v73 = Left and rawget(Left, "AutoEarnings")
        local v74 = if type(v73) == "number" then v73 - Tally.CoinsFrom else 0

        if v74 > 0 then
            table.insert(t7, string.format(C10.CoinsFormat, p44.Vendors.MoneyLib.HandleMoney(v74)))
        end

        if Tally.New > 0 then
            table.insert(t7, string.format(C10.NewFormat, Tally.New))
        end

        p44.Utils.Messaging.Notification({
            Style = "Reward",
            Text = table.concat(t7, C10.Separator),
            Duration = C10.Duration
        })
    end,
    OnInput = function(p46) -- OnInput | line: 530
        local C10 = p46.Config.PolishConfig.C10
        local elapsed = os.clock()
        local v75 = elapsed - (p46.LastInput or elapsed)

        p46.LastInput = elapsed

        if p46.On and C10.Enabled and C10.AwaySeconds <= v75 then
            p46:Summarize(C10.AwayTitle)
            p46:StartTally()
        end
    end,
    Init = function(p47) -- Init | line: 541
        -- upvalues: Players (copy), UserInputService (copy), WaitFor (copy)
        p47.On = false
        p47.DrivingThrow = false
        p47.ThrowFinds = false
        p47.ThrowBoost = false
        p47.TargetLast = false
        p47.FilterButtons = {}
        task.spawn(function() -- line: 549
            -- upvalues: p47 (copy)
            local v76 = p47.Utils.Common.Resume(p47.PlayerData:Get())

            if v76 and v76.AutoFishing == true then
                task.wait(5)
                p47:SetOn(true)

                for _ = 1, 10 do
                    if p47:EquipRod() then
                        return
                    end

                    task.wait(1)
                end
            end
        end)

        local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
        local v77 = WaitFor.Path(PlayerGui, { "HUD", "Left", "AutoButons" })

        for _, v78 in ipairs({ "AutoDelete", "AutoSell" }) do
            local v79 = v77 and v77:FindFirstChild(v78)

            if v79 and v79:IsA("GuiButton") then
                p47.FilterButtons[v78] = v79
                v79.MouseButton1Click:Connect(function() -- line: 570
                    -- upvalues: p47 (copy), v78 (copy)
                    p47:OpenFilterPanel(v78)
                end)
            elseif v77 then
                warn(string.format("AutoFishing | AutoButons.%s missing -- that shortcut stays dead", v78))
            end
        end

        p47:RefreshButtons()
        p47.PlayerData:OnUpdate("Gamepasses", function() -- line: 578
            -- upvalues: p47 (copy)
            p47:RefreshButtons()
        end)
        p47.BagFull = false
        p47.PlayerData:OnUpdate("Inventory", function() -- line: 582
            -- upvalues: p47 (copy)
            if p47.BagFull then
                local v80 = p47.PlayerData:Get()

                if v80 and type(v80.Inventory) == "table" and not p47.Services.Backpack:GetCap().IsCapped then
                    p47.BagFull = false
                    p47:RefreshButtons()
                end
            end
        end)
        p47.Events.Client("FishesReceivedNotification"):Connect(function(p48, p49) -- line: 592
            -- upvalues: p47 (copy)
            p47:Count(p48, p49)
        end)
        UserInputService.InputBegan:Connect(function() -- line: 595
            -- upvalues: p47 (copy)
            p47:OnInput()
        end)
    end
}
