-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local WaitFor = require(ReplicatedStorage.Shared.Utils.Common.WaitFor)
local v1 = UDim2.new(1, 0, 0.07, 0)
local v2 = Color3.fromRGB(120, 235, 120)
local v3 = Color3.fromRGB(255, 255, 255)
local t1 = {
    { v3, 0.08 },
    { v2, 0.15 },
    { v3, 0.08 },
    { v2, 0.15 }
}
local n1 = 0

for _, v4 in ipairs(t1) do
    n1 += v4[2]
end

local v5 = n1 + 0.4 + 0.35
local t2 = {
    Common = "rgb(255,255,255)"
}
local t3 = {
    Divine = true
}
local v6 = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v7 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local v8 = TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
local t4 = {}

local function formatNumber(p1) -- line: 58
    return (tostring((math.floor(p1))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end

local function formatCountdown(p2) -- line: 64
    local v11 = math.max(math.ceil(p2), 0)
    local v12 = v11 // 3600
    local v13 = v11 % 3600 // 60

    if v12 > 0 then
        return string.format("%dh %dm", v12, v13)
    end

    return string.format("%dm %ds", v13, v11 % 60)
end

function t4.IsUnlocked(p3) -- line: 74
    local v14 = p3.PlayerData:Get()

    return (v14 and v14.Tutorial or -1) >= 100
end

function t4.IsShown(p4) -- line: 79
    return p4:IsUnlocked() and p4.Open and not p4.Suppressed and not p4.PartyShown and not p4.CardHold
end

function t4.Refresh(p5, p6) -- line: 83
    -- upvalues: TweenService (copy)
    if p5.Frame then
        local v15 = p5:IsShown()

        p5.ToggleToken += 1

        local ToggleToken = p5.ToggleToken

        if p5.ToggleTween then
            p5.ToggleTween:Cancel()
            p5.ToggleTween = nil
        end

        if not p6 then
            p5.Scrolling.Position = p5.ScrollingHome
            p5.Frame.Visible = v15

            return
        end

        if v15 then
            if not p5.Frame.Visible then
                p5.Scrolling.Position = p5.ScrollingHome + UDim2.fromScale(1.25, 0)
            end

            p5.Frame.Visible = true
            p5.ToggleTween = TweenService:Create(p5.Scrolling, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Position = p5.ScrollingHome
            })
            p5.ToggleTween:Play()
        elseif p5.Frame.Visible then
            p5.ToggleTween = TweenService:Create(p5.Scrolling, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Position = p5.ScrollingHome + UDim2.fromScale(1.25, 0)
            })
            p5.ToggleTween:Play()
            p5.ToggleTween.Completed:Connect(function(p7) -- line: 125
                -- upvalues: p5 (copy), ToggleToken (copy)
                if p7 == Enum.PlaybackState.Completed and ToggleToken == p5.ToggleToken then
                    p5.Frame.Visible = false
                end
            end)
        end
    end
end

function t4.SetFishing(p8, p9) -- line: 132
    -- upvalues: v1 (copy)
    if not p8.Frame or p8.Fishing == p9 then
        return
    end

    p8.Fishing = p9

    if p8.Modules.Interaction.Device:Get() == "Mobile" then
        if p9 and p8.PartyShown and p8.PartyYield then
            p8.PartyYield()
        end

        p8.Suppressed = p9
        p8:Refresh(true)
    else
        local v16 = if p9 then v1 else p8.HomePosition

        p8.Frame:SetAttribute("Show", v16)

        local Hide = p8.Frame:GetAttribute("Hide")

        if typeof(Hide) == "UDim2" then
            p8.Frame:SetAttribute("Hide", UDim2.new(Hide.X.Scale, Hide.X.Offset, v16.Y.Scale, v16.Y.Offset))
        end

        if not (math.abs(p8.Frame.Position.X.Scale - v16.X.Scale) > 0.001) then
            p8.Frame:TweenPosition(v16, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true)
        end
    end
end

function t4.SetOpen(p10, p11) -- line: 162
    if p11 and p10.PartyShown and p10.PartyYield then
        p10.PartyYield()
    end

    if p10.Open ~= p11 then
        p10.Open = p11
        p10:Refresh(true)
    end
end

function t4.SetPartyShown(p12, p13) -- line: 173
    if p12.PartyShown ~= p13 then
        p12.PartyShown = p13
        p12:Refresh(true)
    end
end

function t4.SetCardHold(p14, p15) -- line: 181
    if p14.CardHold ~= p15 then
        p14.CardHold = p15
        p14:Refresh(true)
    end
end

function t4.CurrentDay(p16) -- line: 189
    local v18 = p16.PlayerData:Get()

    v18 = v18 and v18.Quests and v18.Quests.Day

    return if type(v18) == "number" then v18 else nil
end

function t4.SavedSetting(p17, p18) -- line: 195
    local v19 = p17.PlayerData:Get()
    local v20 = v19 and v19.Settings

    return v20 and v20[p18]
end

function t4.SaveSetting(p19, p20, p21) -- line: 201
    if p19.Sent[p20] ~= p21 and p19:SavedSetting(p20) ~= p21 then
        p19.Sent[p20] = p21
        p19.Events.Client("Settings"):Fire(true, p20, p21)
    end
end

function t4.StartsOpen(p22) -- line: 209
    if p22:CurrentDay() == nil then
        return true
    end

    return p22:SavedSetting("QuestsOpen") ~= false
end

function t4.RememberOpen(p23, p24) -- line: 213
    if p23:CurrentDay() then
        p23:SaveSetting("QuestsOpen", p24)
        p23:CheckNewDailies()
    end
end

function t4.CheckNewDailies(p25) -- line: 221
    local v21 = p25:CurrentDay()

    if p25.Icon and v21 then
        if p25.Open then
            p25:SaveSetting("QuestsSeenDay", v21)
        elseif p25:SavedSetting("QuestsSeenDay") ~= v21 and p25.Sent.QuestsSeenDay ~= v21 and not p25.Icon.notices.NewDailies then
            local v22 = p25.PlayerData:Get().Quests.Pool or {}

            for _, v23 in pairs(v22) do
                if type(v23) == "table" and v23.Id and not v23.Done then
                    local function v24() -- line: 241
                        -- upvalues: p25 (copy)
                        p25.Icon:notify(p25.Icon.selected, "NewDailies")
                    end

                    pcall(v24)

                    return
                end
            end
        end
    end
end

function t4.QuestText(p26, p27, p28) -- line: 249
    -- upvalues: t2 (copy), t3 (copy)
    local Goal = p27.Goal
    local v26 = math.min(p28.Progress or 0, Goal)
    local v27 = if p28.Done then "#78EB78" else "#FFC800"
    local v28 = if Goal == 1 then "" else string.format("(<font color='%s'>%d/%d</font>)", v27, v26, Goal)
    local Type = p27.Type

    if Type == "LegendaryPromise" then
        local Legendary = p26.Content.Colors:RarityToHTML("Legendary")
        local v29 = Goal - v26

        if p28.Done or v29 <= 0 then
            return string.format("<font color='%s'>Legendary</font> on the line!", Legendary)
        end

        return string.format("<font color='%s'>Legendary</font> in %d %s", Legendary, v29, if v29 == 1 then "cast" else "casts")
    end

    if Type == "CatchFish" then
        return string.format("Catch %d Fish %s", Goal, v28)
    end

    if Type == "CatchRarity" then
        local v30 = t2[p27.Rarity] or p26.Content.Colors:RarityToHTML(p27.Rarity)
        local v31 = if t3[p27.Rarity] then "" else "+"

        return string.format("Catch %d <font color='%s'>%s%s</font> Fish %s", Goal, v30, p27.Rarity, v31, v28)
    end

    if Type == "CatchMutated" then
        return string.format("Catch %d <font color='#FFC800'>Mutated</font> Fish %s", Goal, v28)
    end

    if Type == "CatchMutation" then
        local v32 = p26.Content.Colors:Color3ToHTML(p26.Content.Colors:VariationToColor3(p27.Mutation))

        return string.format("Catch %d <font color='%s'>%s</font> Fish %s", Goal, v32, p27.Mutation, v28)
    end

    if Type == "CatchWeight" then
        return string.format("Catch %d Fish over <font color='#FFC800'>%s Kg</font> %s", Goal, tostring((math.floor(p27.MinKg))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""), v28)
    end

    if Type == "BuyUpgrades" then
        return string.format("Buy %d <font color='#FFC800'>Upgrades</font> %s", Goal, v28)
    end

    if Type == "UseBaits" then
        return string.format("Use %d <font color='#FFC800'>Baits</font> %s", Goal, v28)
    end

    if Type == "ReachLevel" then
        return string.format("Reach <font color='#78EB78'>Level %d</font> %s", Goal, v28)
    end

    if Type == "SellFish" then
        return string.format("Sell %d Fish %s", Goal, v28)
    end

    if Type == "EarnFromSelling" then
        local MoneyLib = p26.Vendors.MoneyLib

        return string.format("Earn <font color='#78EB78'>%s</font> selling Fish (<font color='%s'>%s</font>)", MoneyLib.HandleMoney(Goal), v27, MoneyLib.HandleMoney(v26))
    end

    if Type == "PerfectCasts" then
        return string.format("Throw %d <font color='#FFC800'>Perfect</font> Casts %s", Goal, v28)
    end

    if Type == "GoldenThrows" then
        return string.format("Trigger %d <font color='#FFC800'>Golden</font> Throws %s", Goal, v28)
    end

    if Type == "UnlockWorld" then
        local v34 = p26.Config.WorldsConfig.Get(p27.World)

        return string.format("Unlock <font color='#FFC800'>%s</font> %s", v34 and v34.DisplayName or p27.World, v28)
    end

    if Type == "FeedBigMouth" then
        return string.format("Feed the <font color='#FFC800'>Big Mouth</font> %s", v28)
    end

    if Type == "RerollMutation" then
        return string.format("Reroll a Mutation at the <font color='#FFC800'>Mutation Dealer</font> %s", v28)
    end

    if Type == "UnlockOffline" then
        return string.format("Unlock the <font color='#FFC800'>Offline Fisher</font> %s", v28)
    end

    if Type == "PondFish" then
        return string.format("Add a Fish to your <font color='#FFC800'>Pond</font> %s", v28)
    end

    return string.format("%s %s", tostring(Type), v28)
end

function t4.PaintRow(p29, p30, p31, p32) -- line: 311
    local v36 = math.min(p32.Progress or 0, p31.Goal)
    local Content = p30.Content

    Content.QuestGoal.QuestObject.Text = string.gsub(p29:QuestText(p31, p32), "%s+$", "")
    Content.ProgressBar.Fill.Size = UDim2.fromScale(if p31.Goal > 0 then v36 / p31.Goal else 1, 1)
    Content.Reward.Coins.Text = p29.Vendors.MoneyLib.HandleMoney(p31.Coins or 0)
    Content.Reward.XP.Text = p29.Vendors.MoneyLib.DealWithPoints(p31.XP or 0) .. "XP"
    p29:PaintItemReward(p30, p31)
    p29:FitReward(p30)
    p29:PaintGo(p30, p31, p32)
end

function t4.PaintItemReward(p33, p34, p35) -- line: 323
    local Reward = p34.Content.Reward
    local Item = Reward:FindFirstChild("Item")
    local ItemAmount = Reward:FindFirstChild("ItemAmount")
    local ItemLine = Reward:FindFirstChild("ItemLine")

    if not Item then
        return
    end

    local v37 = p35.Items and p35.Items[1]
    local v38 = v37 and p33.Content.Item[v37.Type]

    v38 = v38 and v38.Items and v38.Items[v37.Name]
    v38 = v38 and v38.Icons and v38.Icons.Default
    Item.Visible = v38 ~= nil

    if ItemLine then
        ItemLine.Visible = v38 ~= nil
    end

    if ItemAmount then
        if v38 ~= nil then
            ItemAmount.Visible = (v37.Amount or 1) > 1
        else
            ItemAmount.Visible = false
        end
    end

    if not v38 then
        return
    end

    local v39 = tostring(v38)

    Item.Image = if not string.find(v39, "://", 1, true) then "rbxassetid://" .. v39 else v39

    if ItemAmount then
        ItemAmount.Text = "x" .. tostring(v37.Amount or 1)
    end
end

function t4.FitReward(_, p37) -- line: 352
    local Reward = p37.Content.Reward
    local X, Y = Reward.AbsoluteSize.X, Reward.AbsoluteSize.Y

    if Y <= 0 then
        return
    end

    local n2 = 1
    local v41 = Reward

    while v41 do
        local UIScale = v41:FindFirstChildOfClass("UIScale")

        if UIScale then
            n2 *= UIScale.Scale
        end

        v41 = v41.Parent
    end

    local t5 = {}
    local n3 = 0
    local n4 = 0
    local n5 = 0

    for _, child in ipairs(Reward:GetChildren()) do
        if child:IsA("TextLabel") then
            table.insert(t5, child)

            if child.Visible then
                n3 += utf8.len(child.Text) or #child.Text
                n4 += 1
            end
        elseif child:IsA("GuiObject") and child.Visible then
            n5 += child.AbsoluteSize.X
            n4 += 1
        end
    end

    local UIListLayout = Reward:FindFirstChildOfClass("UIListLayout")
    local v42 = if UIListLayout then UIListLayout.Padding.Scale * X * math.max(n4 - 1, 0) else 0
    local v46 = math.floor(Y * 0.72 / n2)

    if n3 > 0 then
        v46 = math.min(v46, (math.floor((X - v42 - n5) / (n3 * 0.45 * n2))))
    end

    local v49 = math.max(v46, 1)

    for _, v50 in ipairs(t5) do
        if v50.TextSize ~= v49 then
            v50.TextSize = v49
        end
    end
end

local self = setmetatable({}, {
    __mode = "k"
})

function t4.PaintGo(p38, p39, p40, p41) -- line: 396
    -- upvalues: self (copy)
    local P18 = p38.Config.PolishConfig.P18
    local Go = p39.Content:FindFirstChild("Go")
    local v52 = Go

    if P18.Enabled and (p40.Guide or p40.Route or P18.Routes[p40.Type] or p38:TipOf(p40)) and not p41.Done then
        p38:PlaceGoal(p39, P18.GoalLeft)

        if not Go then
            local TextButton = Instance.new("TextButton")

            v52 = TextButton
            TextButton.Name = "Go"
            TextButton.AnchorPoint = Vector2.new(0, 0.5)
            TextButton.Position = UDim2.fromScale(P18.X, P18.Y)
            TextButton.SizeConstraint = Enum.SizeConstraint.RelativeXX
            TextButton.Size = UDim2.fromScale(P18.Width, P18.Width)
            TextButton.BackgroundColor3 = Color3.new(1, 1, 1)
            TextButton.AutoButtonColor = true
            TextButton.Text = ""

            local UICorner = Instance.new("UICorner")

            UICorner.CornerRadius = UDim.new(P18.Corner, 0)
            UICorner.Parent = TextButton

            local UIGradient = Instance.new("UIGradient")

            UIGradient.Rotation = 90
            UIGradient.Color = ColorSequence.new(P18.Top, P18.Bottom)
            UIGradient.Parent = TextButton

            local UIStroke = Instance.new("UIStroke")

            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
            UIStroke.LineJoinMode = Enum.LineJoinMode.Round
            UIStroke.Thickness = P18.BorderStroke
            UIStroke.Color = P18.StrokeColor
            UIStroke.Parent = TextButton

            local TextLabel = Instance.new("TextLabel")

            TextLabel.Name = "TextLabel"
            TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            TextLabel.Position = UDim2.fromScale(0.5, 0.5)
            TextLabel.Size = UDim2.fromScale(P18.LabelSize, P18.LabelSize)
            TextLabel.BackgroundTransparency = 1
            TextLabel.FontFace = P18.Font
            TextLabel.Text = P18.Text
            TextLabel.TextScaled = true
            TextLabel.TextColor3 = Color3.new(1, 1, 1)
            TextLabel.Parent = TextButton

            local UIStroke2 = Instance.new("UIStroke")

            UIStroke2.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
            UIStroke2.LineJoinMode = Enum.LineJoinMode.Miter
            UIStroke2.Thickness = P18.TextStroke
            UIStroke2.Color = P18.StrokeColor
            UIStroke2.Parent = TextLabel
            TextButton.Parent = p39.Content
            p39.Interactable = true
            p39.Content.Interactable = true
            TextButton.Activated:Connect(function() -- line: 454
                -- upvalues: p38 (copy), v52 (ref), self (copy)
                local v53 = self[v52]

                if v53 then
                    if p38.GoBeam and v53 == p38.GoBeamQuest then
                        p38:ClearGoBeam()
                    elseif not (v53.Guide and p38.Controllers.UserGuide:IsRequested(v53.Guide)) then
                        p38:Go(v53)
                    else
                        p38.Controllers.UserGuide:EndRequest(v53.Guide)
                    end
                end
            end)
        end

        self[v52] = p40

        local v54 = v52

        v54.Visible = true
        p38:PaintGoLabel(v54)
    else
        if Go then
            Go.Visible = false

            if p38.GoBeam and self[Go] == p38.GoBeamQuest then
                p38:ClearGoBeam()
            end
        end

        p38:PlaceGoal(p39, nil)
    end
end

function t4.PlaceGoal(p42, p43, p44) -- line: 473
    local QuestGoal = p43.Content.QuestGoal
    local Size = p42.Template.Content.QuestGoal.Size
    local v55 = if p44 then QuestGoal.Position.X.Scale - p44 else Size.X.Scale

    if QuestGoal.Size.X.Scale ~= v55 then
        QuestGoal.Size = UDim2.new(v55, 0, Size.Y.Scale, Size.Y.Offset)
    end
end

function t4.PaintGoLabel(p45, p46) -- line: 482
    -- upvalues: self (copy)
    local P18 = p45.Config.PolishConfig.P18
    local TextLabel = p46:FindFirstChild("TextLabel")

    if not TextLabel then
        return
    end

    local v56 = self[p46]

    if not not (if p45.GoBeam then v56 and (v56 == p45.GoBeamQuest or v56.Guide and p45.Controllers.UserGuide:IsRequested(v56.Guide)) else v56 and v56.Guide and p45.Controllers.UserGuide:IsRequested(v56.Guide)) then
        TextLabel.Text = P18.StopText
    else
        TextLabel.Text = P18.Text
    end
end

function t4.PaintGoLabels(p47) -- line: 492
    for _, v57 in pairs(p47.Rows) do
        local Go = v57.Content:FindFirstChild("Go")

        if Go then
            p47:PaintGoLabel(Go)
        end
    end
end

function t4.TipOf(p48, p49) -- line: 501
    local v58 = p49.Id and p48.Config.PolishConfig.P18.Tips[p49.Id]
    local v59 = p48.PlayerData:Get()

    return if v58 and v59 and p48.Config.MomentsConfig.IsCalm(v59) then string.gsub(v58, "{(.-)}", "<font color='#FFC800'>%1</font>") else nil
end

function t4.Go(p50, p51) -- line: 510
    local P18 = p50.Config.PolishConfig.P18

    if p51.Guide then
        p50:ClearGoBeam()
        p50.Controllers.UserGuide:RequestGuide(p51.Guide)
    else
        local v60 = p51.Route or P18.Routes[p51.Type]

        if v60 then
            if v60 == "Baits" then
                local Inventory = p50.UI:Get("Inventory")

                if Inventory and (not Inventory.Shown or Inventory.Tab ~= P18.BaitsTab) then
                    p50.Controllers.Backpack:OpenInventory(P18.BaitsTab)
                end
            elseif v60 == "Teleport" then
                p50.UI:Open(P18.TeleportPanel)
            elseif v60 == "Upgrades" then
                local v61 = p50.Modules.World.WorldFolder.Get()
                local v62 = v61 and v61:FindFirstChild(P18.Stand, true)

                if v62 and (v62:IsA("Model") or v62:IsA("BasePart")) then
                    p50:GuideTo(v62:GetPivot().Position, p51)
                else
                    p50.Utils.Messaging.Notification({
                        Text = P18.NoStandText,
                        Duration = P18.NoStandDuration
                    })
                end
            end
        else
            local v63 = p50:TipOf(p51)

            if v63 then
                p50.Controllers.UserGuide:Tip(v63)
            end
        end
    end
end

function t4.ClearGoBeam(p52) -- line: 543
    p52.GoBeam = nil
    p52.GoBeamQuest = nil
    p52.Controllers.UserGuide:ClearPath("QuestGo")
    p52:PaintGoLabels()
end

function t4.GuideTo(p53, p54, p55) -- line: 550
    -- upvalues: Players (copy)
    local P18 = p53.Config.PolishConfig.P18

    p53:ClearGoBeam()

    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local UserGuide = p53.Controllers.UserGuide

    if HumanoidRootPart then
        UserGuide:PathTo("QuestGo", p54, false)

        if UserGuide:HasPath("QuestGo") then
            local t8 = {}

            p53.GoBeam = t8
            p53.GoBeamQuest = p55
            p53:PaintGoLabels()

            local v64 = p53.Modules.World.WorldFolder.Get()
            local v65 = os.clock() + P18.BeamSeconds

            task.spawn(function() -- line: 569
                -- upvalues: p53 (copy), p54 (copy), P18 (copy), UserGuide (copy), HumanoidRootPart (copy), t8 (copy), v64 (copy), v65 (copy)
                while p53.GoBeam == t8 do
                    task.wait(P18.CheckSeconds)

                    if p53.GoBeam ~= t8 then
                        break
                    end

                    local v66 = p54 - HumanoidRootPart.Position

                    if os.clock() >= v65 then
                        p53:ClearGoBeam()
                    elseif not UserGuide:HasPath("QuestGo") or not HumanoidRootPart.Parent or Vector2.new(v66.X, v66.Z).Magnitude <= P18.ArriveDistance or p53.Modules.World.WorldFolder.Get() ~= v64 then
                        p53:ClearGoBeam()
                    end
                end
            end)
        end
    end
end

function t4.RestoreRow(p56, p57) -- line: 585
    p57.Content.Position = p56.ContentHome
    p57.BackgroundTransparency = p56.RowTransparency
    p57.Content.ProgressBar.Fill.BackgroundColor3 = p56.FillColor
    p57.Content.ProgressBar.Fill.BackgroundTransparency = p56.FillTransparency
end

function t4.PunchCounter(_, p59) -- line: 592
    -- upvalues: TweenService (copy), v6 (copy), v7 (copy)
    local QuestObject = p59.Content.QuestGoal.QuestObject
    local QuestPunch = QuestObject:FindFirstChild("QuestPunch")

    if not QuestPunch then
        QuestPunch = Instance.new("UIScale")
        QuestPunch.Name = "QuestPunch"
        QuestPunch.Parent = QuestObject
    end

    QuestPunch.Scale = 1

    local tween = TweenService:Create(QuestPunch, v6, {
        Scale = 1.12
    })

    tween.Completed:Connect(function() -- line: 603
        -- upvalues: QuestPunch (ref), TweenService (copy), v7 (copy)
        TweenService:Create(QuestPunch, v7, {
            Scale = 1
        }):Play()
    end)
    tween:Play()
end

function t4.SetPulse(p60, p61, p62, p63) -- line: 609
    -- upvalues: TweenService (copy), v8 (copy)
    local v67 = p60.Pulses[p61]

    if not p63 or v67 then
        if not p63 and v67 then
            v67:Cancel()
            p60.Pulses[p61] = nil
            p62.Content.ProgressBar.Fill.BackgroundTransparency = p60.FillTransparency
        end
    else
        local tween = TweenService:Create(p62.Content.ProgressBar.Fill, v8, {
            BackgroundTransparency = 0.35
        })

        p60.Pulses[p61] = tween
        tween:Play()
    end
end

function t4.PlayCompletion(p64, p65, p66) -- line: 624
    -- upvalues: TweenService (copy), t1 (copy), v5 (copy)
    p64:SetPulse(p65, p66, false)

    if p64:IsShown() then
        p64.Retiring[p65] = true
        p64.BusyUntil = os.clock() + v5

        local Fill = p66.Content.ProgressBar.Fill

        task.spawn(function() -- line: 641
            -- upvalues: p64 (copy), p65 (copy), p66 (copy), Fill (copy), TweenService (copy), t1 (copy)
            for _, v68 in ipairs(t1) do
                TweenService:Create(Fill, TweenInfo.new(v68[2], Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v68[1]
                }):Play()
                task.wait(v68[2])
            end

            task.wait(0.4)

            local v69 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

            TweenService:Create(p66, v69, {
                BackgroundTransparency = 1
            }):Play()
            TweenService:Create(p66.Content, v69, {
                Position = p64.ContentHome + UDim2.fromScale(1.25, 0)
            }):Play()
            task.wait(0.35)
            p66.Visible = false
            p64:RestoreRow(p66)
            p64.Retiring[p65] = nil
        end)
    else
        if p64.Icon then
            local function v70() -- line: 628
                -- upvalues: p64 (copy)
                p64.Icon:notify(p64.Icon.selected)
            end

            pcall(v70)
        end

        p66.Visible = false
        p64:RestoreRow(p66)
    end
end

function t4.PlayEntrance(p67, p68) -- line: 665
    -- upvalues: TweenService (copy)
    if not p67:IsShown() then
        return
    end

    p68.Content.Position = p67.ContentHome + UDim2.fromScale(1.25, 0)
    p68.BackgroundTransparency = 1
    task.delay(math.max(p67.BusyUntil - os.clock(), 0), function() -- line: 673
        -- upvalues: p67 (copy), p68 (copy), TweenService (copy)
        local v72 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

        TweenService:Create(p68, v72, {
            BackgroundTransparency = p67.RowTransparency
        }):Play()
        TweenService:Create(p68.Content, v72, {
            Position = p67.ContentHome
        }):Play()
    end)
end

function t4.ActiveEntries(p69) -- line: 680
    local v73 = p69.PlayerData:Get()
    local Quests = v73 and v73.Quests or {}
    local QuestsConfig = p69.Config.QuestsConfig
    local t9 = {}
    local v74 = Quests.Line or {}
    local n6 = 0

    for v75, v76 in ipairs(QuestsConfig.ActiveLineIds(v74, p69.Config.MomentsConfig.IsCalm(v73))) do
        local v77 = QuestsConfig.LineQuest(v76)
        local v78 = v74[v76]

        if v77 then
            if v78 then
                if not v78.Done then
                    t9["L_" .. v76] = {
                        Quest = v77,
                        Progress = v78.Progress or 0,
                        Order = 10 + v75
                    }
                    n6 += 1
                end
            else
                t9["L_" .. v76] = {
                    Quest = v77,
                    Progress = 0,
                    Order = 10 + v75
                }
                n6 += 1
            end
        end
    end

    local t12 = {}

    for v81, v82 in pairs(Quests.Pool or {}) do
        if type(v82) == "table" and v82.Id and not v82.Done and QuestsConfig.Pool[v82.Id] then
            table.insert(t12, {
                Slot = tonumber(v81) or 0,
                Instance = v82
            })
        end
    end

    table.sort(t12, function(p70, p71) -- line: 707
        return p70.Slot < p71.Slot
    end)

    for _, v83 in ipairs(t12) do
        if n6 >= 2 then
            break
        end

        local Instance = v83.Instance

        t9["P_" .. Instance.Id] = {
            Quest = QuestsConfig.Pool[Instance.Id],
            Progress = Instance.Progress or 0,
            Order = 20 + v83.Slot
        }
        n6 += 1
    end

    return t9
end

function t4.Rebuild(p72) -- line: 728
    if p72.Frame then
        local v84 = p72:ActiveEntries()
        local v85 = p72.PlayerData:Get()
        local v86 = (v85 and v85.Quests or {}).Line or {}
        local t14 = {}

        for _, v87 in pairs((v85 and v85.Quests or {}).Pool or {}) do
            if type(v87) == "table" and v87.Id and v87.Done then
                t14[v87.Id] = true
            end
        end

        for v88, v89 in pairs(p72.Rows) do
            if not v84[v88] then
                if v89.Visible and not p72.Retiring[v88] then
                    local v90, v91

                    if v88:sub(1, 2) == "L_" then
                        local v92 = v88:sub(3)

                        v90 = p72.Config.QuestsConfig.LineQuest(v92)

                        local v93 = v86[v92]

                        v91 = v90 ~= nil and v93 ~= nil and v93.Done == true and p72.Known[v88] ~= nil
                    else
                        local v94 = v88:sub(3)

                        v90 = p72.Config.QuestsConfig.Pool[v94]
                        v91 = v90 ~= nil and t14[v94] == true and p72.Known[v88] ~= nil
                    end

                    if v91 then
                        p72:PaintRow(v89, v90, {
                            Done = true,
                            Progress = v90.Goal
                        })
                        p72:PlayCompletion(v88, v89)
                    else
                        p72:SetPulse(v88, v89, false)
                        v89.Visible = false
                    end
                end

                p72.Known[v88] = nil
            end
        end

        for v95, v96 in pairs(v84) do
            local v97 = p72.Rows[v95]

            if v97 then
                if not v97.Visible and not p72.Retiring[v95] then
                    v97.Visible = true

                    if not p72.FirstBuild then
                        p72:PlayEntrance(v97)
                    end
                end
            else
                v97 = p72.Template:Clone()
                v97.Name = v95
                v97.Visible = true
                v97.Parent = p72.Template.Parent
                p72.Rows[v95] = v97
                v97.Content.Reward:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 776
                    -- upvalues: p72 (copy), v97 (ref)
                    p72:FitReward(v97)
                end)

                if not p72.FirstBuild then
                    p72:PlayEntrance(v97)
                end
            end

            local Order = v96.Order

            v97.LayoutOrder = Order

            if not p72.Retiring[v95] then
                local v100 = p72.Known[v95]
                local v101 = v97

                p72:PaintRow(v101, v96.Quest, {
                    Progress = v96.Progress
                })

                if v100 and not v100.Done and v96.Progress > (v100.Progress or 0) and v97.Visible and not p72.FirstBuild then
                    p72:PunchCounter(v97)
                end

                p72:SetPulse(v95, v101, v96.Progress / v96.Quest.Goal >= 0.8)
                p72.Known[v95] = {
                    Done = false,
                    Progress = v96.Progress
                }
            end
        end
    end
end

function t4.UpdateHeader(p73) -- line: 803
    -- upvalues: Exact (copy), formatCountdown (copy)
    local v103 = p73.PlayerData:Get()

    v103 = v103 and v103.Quests and v103.Quests.Day

    local HeaderText = p73.HeaderText

    if type(v103) == "number" then
        local v104 = p73.Config.QuestsConfig.SecondsUntilNextDay(Exact())

        HeaderText = string.format("%s (Refresh in: %s)", p73.HeaderText, formatCountdown(v104))
    end

    if p73.HeaderLabel.Text ~= HeaderText then
        p73.HeaderLabel.Text = HeaderText
    end
end

function t4.EnsureIcon(p74) -- line: 816
    if p74.Icon or not p74:IsUnlocked() then
        return
    end

    p74.Open = p74:StartsOpen()
    p74:Refresh()

    local function v105() -- line: 824
        -- upvalues: p74 (copy)
        local v106 = p74.Vendors.TopbarPlus.new()

        v106:setName("Quests")
        v106:setLabel("Quests")
        v106:align("Right")
        v106.deselectWhenOtherIconSelected = false
        v106.selected:Connect(function() -- line: 831
            -- upvalues: p74 (copy)
            p74:SetOpen(true)
            p74:RememberOpen(true)
        end)
        v106.deselected:Connect(function() -- line: 835
            -- upvalues: p74 (copy)
            p74:SetOpen(false)
            p74:RememberOpen(false)
        end)
        p74.Icon = v106

        if p74.Open then
            v106:select()
        end
    end

    local ok, result = pcall(v105)

    if ok then
        p74:CheckNewDailies()
    else
        warn(string.format("[Quests] topbar icon failed: %s", (tostring(result))))
    end
end

function t4.Init(p75) -- line: 851
    -- upvalues: Players (copy), WaitFor (copy)
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    local v107 = WaitFor.Path(PlayerGui, { "HUD_Clip", "Right", "Quests" })
    local v108 = v107 and WaitFor.Path(v107, { "Scrolling", "Content" })
    local Template = v108 and v108:FindFirstChild("Template")

    if not v107 or not v108 or not Template or not Template:IsA("Frame") then
        warn("[Quests] HUD_Clip.Right.Quests UI is missing -- quest panel disabled")

        return
    end

    p75.Frame = v107
    p75.Template = Template
    p75.Rows = {}
    p75.Known = {}
    p75.Retiring = {}
    p75.BusyUntil = 0
    p75.FirstBuild = true
    p75.Scrolling = v108.Parent
    p75.ScrollingHome = p75.Scrolling.Position
    p75.ToggleToken = 0
    p75.ToggleTween = nil
    p75.HomePosition = v107.Position
    p75.Fishing = false
    p75.Suppressed = false
    p75.PartyShown = false
    p75.CardHold = false

    local Content = Template:FindFirstChild("Content")

    if not Content or not Content:IsA("Frame") then
        warn("[Quests] Template.Content is missing -- quest panel disabled")

        return
    end

    p75.ContentHome = Content.Position
    p75.RowTransparency = Template.BackgroundTransparency
    p75.FillColor = Content.ProgressBar.Fill.BackgroundColor3
    p75.FillTransparency = Content.ProgressBar.Fill.BackgroundTransparency
    p75.Pulses = {}
    p75.Open = p75:StartsOpen()
    p75.Sent = {}
    Template.Visible = false
    v108.Active = false

    local QuestObject = Content.QuestGoal:FindFirstChild("QuestObject")

    if QuestObject and QuestObject:IsA("TextLabel") then
        QuestObject.RichText = true
    end

    p75.PlayerData:OnUpdate("Quests", function() -- line: 900
        -- upvalues: p75 (copy)
        p75:Rebuild()
        p75:CheckNewDailies()
    end)
    p75.PlayerData:OnUpdate("Tutorial", function() -- line: 904
        -- upvalues: p75 (copy)
        p75:EnsureIcon()
        p75:Refresh()
    end)
    p75:Rebuild()
    p75.FirstBuild = false
    p75:Refresh()
    p75:EnsureIcon()

    local Header = v108:FindFirstChild("Header")
    local TextLabel = Header and Header:FindFirstChild("TextLabel")

    if not TextLabel or not TextLabel:IsA("TextLabel") then
        warn("[Quests] Content.Header.TextLabel is missing -- daily countdown disabled")

        return
    end

    p75.HeaderLabel = TextLabel
    p75.HeaderText = TextLabel.Text
    task.spawn(function() -- line: 922
        -- upvalues: p75 (copy)
        while true do
            p75:UpdateHeader()
            task.wait(1)
        end
    end)
end

return t4
