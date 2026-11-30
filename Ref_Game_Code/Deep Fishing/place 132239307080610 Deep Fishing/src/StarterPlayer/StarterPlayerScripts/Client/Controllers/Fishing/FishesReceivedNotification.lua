-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local v1 = UDim2.new(1, 0, 0, 0)
local v2 = UDim2.new(0, 0, 0, 0)
local t1 = {
    "HUD_Clip",
    "Right",
    "Quests"
}
local t2 = {
    "HUD_Clip",
    "Right",
    "PartyMobile"
}
local t3 = {
    "TouchGui",
    "TouchControlFrame",
    "JumpButton"
}
local t4 = {
    "New",
    "Biggest",
    "Giant",
    "Midas",
    "Spike",
    "Treasure"
}
local t5 = {
    New = "NEW!",
    Biggest = "BIGGEST!",
    Giant = "GIANT",
    Treasure = "TREASURE!"
}
local t6 = {
    New = Color3.fromRGB(64, 214, 104),
    Biggest = Color3.fromRGB(255, 190, 40),
    Giant = Color3.fromRGB(176, 110, 255),
    Treasure = Color3.fromRGB(199, 125, 255)
}
local v3 = Color3.fromRGB(255, 255, 255)
local v4 = Color3.fromRGB(20, 24, 36)
local v5 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy)
local t7 = {
    "Weight",
    "Mutation",
    "Sold"
}
local MoneyLib = require(game:GetService("ReplicatedStorage").Shared.Vendors.MoneyLib)

local function formatNumber(p1) -- line: 49
    -- upvalues: MoneyLib (copy)
    return MoneyLib.DealWithPoints((math.floor(p1)))
end

local t8 = {
    ByRarity = function(p2, p3) -- ByRarity | line: 55
        local v6 = table.clone(p3)

        table.sort(v6, function(p4, p5) -- line: 57
            -- upvalues: p2 (copy)
            return (p2.Config.RarityConfig.GetOrder(p4.Rarity) or 0) < (p2.Config.RarityConfig.GetOrder(p5.Rarity) or 0)
        end)

        return v6
    end
}

local function rarityForColor(p6) -- line: 63
    if p6 == "Mythic" then
        return "Mythical"
    end

    return p6
end

function t8.ResolveSold(p7, p8) -- line: 70
    -- upvalues: Players (copy)
    if type(p8.SoldFor) == "number" then
        return true, p8.SoldFor, p8.Currency
    end

    if p8.AutoDeleted then
        return false, nil
    end

    local v7 = p7.Content.Item.Fish:Get(p8.Name, true)

    if not v7 then
        return false, nil
    end

    local v8 = p7.PlayerData:Get()

    if not p7.Modules.Items.AutoDelete.WouldSell(v8, p8.Rarity, p8.Mutation) then
        return false, nil
    end

    local v9 = v7.Weight or 1
    local v11 = math.max((p8.Weight or v9) / v9, 0)
    local SellValue = p7.Services.Item:GetSellValue(Players.LocalPlayer, {
        Type = "Fish",
        Name = p8.Name,
        Data = {
            Size = v11 ^ 0.3333333333333333,
            Mutation = p8.Mutation,
            Midas = p8.Midas
        }
    })
    local v12, v13 = p7.Config.CandyConfig.Payout(p7, v8, p8.Name, SellValue)

    return true, v13, v12
end

function t8.GetFrame(p9) -- line: 96
    -- upvalues: Players (copy)
    local _frame = p9._frame

    if _frame and _frame.Parent then
        return _frame
    end

    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")

    for _, v14 in ipairs({ "HUD", "HUD_Clip" }) do
        local v15 = PlayerGui and PlayerGui:FindFirstChild(v14)
        local v16 = v15 and v15:FindFirstChild("FishesReceivedNotification", true)

        if v16 and v16:IsA("Frame") then
            p9._frame = v16

            return v16
        end
    end

    if not p9._missingWarned then
        p9._missingWarned = true
        warn("[FishesReceivedNotification] frame not found under PlayerGui.HUD or HUD_Clip -- catch cards are off")
    end

    return nil
end

function t8.StackCeiling(p10) -- line: 119
    -- upvalues: Players (copy), t1 (copy), t2 (copy)
    local function find(p11) -- line: 120
        -- upvalues: Players (copy)
        local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")

        for _, v17 in ipairs(p11) do
            PlayerGui = PlayerGui and PlayerGui:FindFirstChild(v17)
        end

        return if PlayerGui and PlayerGui:IsA("GuiObject") then PlayerGui else nil
    end

    local Social = p10.Controllers.Social
    local v18 = Social and rawget(Social, "Party")
    local v19 = v18 and rawget(v18, "Collapse")

    if v19 and rawget(v19, "Shown") then
        local v20 = find(t2)

        if v20 and v20.Visible then
            return v20
        end
    end

    return (find(t1))
end

function t8.PlaceTouchStack(p12, p13) -- line: 140
    -- upvalues: Players (copy), t3 (copy)
    if rawget(p12, "TouchFrame") ~= p13 then
        p12.TouchFrame = p13
        p12.TouchHomeBottom = p13.Position.Y.Scale + p13.Size.Y.Scale * (1 - p13.AnchorPoint.Y)
        p13.AnchorPoint = Vector2.new(1, 1)
    end

    local TouchHomeBottom = p12.TouchHomeBottom
    local Parent = p13.Parent
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")

    for _, v21 in ipairs(t3) do
        PlayerGui = PlayerGui and PlayerGui:FindFirstChild(v21)
    end

    if PlayerGui and PlayerGui:IsA("GuiObject") and Parent and Parent:IsA("GuiObject") and Parent.AbsoluteSize.Y > 0 then
        TouchHomeBottom = math.min(TouchHomeBottom, (PlayerGui.AbsolutePosition.Y - Parent.AbsolutePosition.Y) / Parent.AbsoluteSize.Y - 0.01)
    end

    p13.Position = UDim2.new(p13.Position.X.Scale, p13.Position.X.Offset, TouchHomeBottom, 0)
end

function t8.HoldColumn(p14, p15) -- line: 159
    p14.ReleaseToken = (rawget(p14, "ReleaseToken") or 0) + 1

    if rawget(p14, "ColumnHeld") == true == p15 then
        return
    end

    p14.ColumnHeld = p15

    local Quests = p14.Controllers.Quests

    if Quests and Quests.SetCardHold then
        Quests:SetCardHold(p15)
    end

    local Social = p14.Controllers.Social
    local v23 = Social and rawget(Social, "Party")
    local v24 = v23 and rawget(v23, "Collapse")

    if v24 and v24.SetHold then
        v24:SetHold(p15)
    end

    local v25 = p14.UI and p14.UI:Get("Boosts")

    if v25 and v25.SetHold then
        v25:SetHold("CatchCards", p15)
    end
end

function t8.ReleaseColumnSoon(p16) -- line: 181
    p16.ReleaseToken = (rawget(p16, "ReleaseToken") or 0) + 1

    local ReleaseToken = p16.ReleaseToken

    task.delay(0.44999999999999996, function() -- line: 184
        -- upvalues: p16 (copy), ReleaseToken (copy)
        if ReleaseToken == p16.ReleaseToken and #(p16.Live or {}) == 0 then
            p16:HoldColumn(false)
        end
    end)
end

function t8.StackLimit(p17, p18) -- line: 191
    if rawget(p17, "Touch") then
        local Template = p18:FindFirstChild("Template")
        local UIListLayout = p18:FindFirstChildOfClass("UIListLayout")
        local LayerCollector = p18:FindFirstAncestorWhichIsA("LayerCollector")

        if not (Template and Template:IsA("GuiObject") and UIListLayout and LayerCollector and LayerCollector:IsA("GuiBase2d")) then
            return 9
        end

        local v26 = UIListLayout.Padding.Scale * p18.AbsoluteSize.Y + UIListLayout.Padding.Offset
        local v27 = Template.AbsoluteSize.Y + v26
        local v28 = LayerCollector.AbsolutePosition.Y + game:GetService("GuiService").TopbarInset.Max.Y + 6
        local v29 = p18.AbsolutePosition.Y + p18.AbsoluteSize.Y - v28

        if v27 <= 0 then
            return 9
        end

        return (math.clamp(math.floor((v29 + v26) / v27), 1, 9))
    end

    local v32 = p17:StackCeiling()

    if not (v32 and v32.Visible) then
        return 9
    end

    local UIScale = v32:FindFirstChildOfClass("UIScale")

    if UIScale and UIScale.Scale <= 0 then
        return 9
    end

    local Template = p18:FindFirstChild("Template")
    local UIListLayout = p18:FindFirstChildOfClass("UIListLayout")

    if Template and Template:IsA("GuiObject") and UIListLayout then
        local v33 = Template.AbsoluteSize.Y + UIListLayout.Padding.Scale * p18.AbsoluteSize.Y + UIListLayout.Padding.Offset
        local v34 = p18.AbsolutePosition.Y + p18.AbsoluteSize.Y - (v32.AbsolutePosition.Y + v32.AbsoluteSize.Y)

        if v33 <= 0 then
            return 9
        end

        return (math.clamp(math.floor((v34 + UIListLayout.Padding.Scale * p18.AbsoluteSize.Y) / v33), 1, 9))
    end

    return 9
end

function t8.SnapshotIndex(p19, p20) -- line: 229
    local t9 = {}
    local v37 = p20 and p20.Index and p20.Index.Fish

    if type(v37) == "table" then
        for v38, v39 in pairs(v37) do
            if type(v39) == "table" then
                t9[v38] = tonumber(v39.BestSize) or 1
            end
        end
    end

    p19.IndexSnapshot = t9
end

function t8.CallOuts(p21, p22) -- line: 242
    local C01 = p21.Config.PolishConfig.C01

    if p22.Treasure and C01 and C01.Enabled then
        return {
            Treasure = true
        }
    end

    local IndexSnapshot = rawget(p21, "IndexSnapshot")

    if C01 and C01.Enabled and IndexSnapshot and type(p22.Weight) == "number" then
        local v40 = p21.Content.Item.Fish.Items[p22.Name]

        if v40 then
            local v42 = math.max(p22.Weight / (v40.Weight or 1), 0) ^ 0.3333333333333333
            local v43 = IndexSnapshot[p22.Name]
            local t10 = {}

            if v43 ~= nil then
                if v43 + 0.002 < v42 then
                    t10.Biggest = true
                end
            else
                t10.New = true
            end

            if p21.Modules.Fishing.FishSize.FromQuantile(C01.GiantQuantile, v40.SizeRange) <= v42 then
                t10.Giant = true
            end

            if p21.Config.PolishConfig.P20.Enabled and p22.Midas then
                t10.Midas = true
            end

            if p21.Config.PolishConfig.P20.Enabled and p21.Config.PolishConfig.P20.Spike.Enabled and p22.Spike then
                t10.Spike = true
            end

            IndexSnapshot[p22.Name] = math.max(v43 or 0, v42)

            if next(t10) then
                return t10
            end
        end

        return nil
    end

    return nil
end

local function calloutLabel(p23, p24, p25, p26) -- line: 276
    -- upvalues: v3 (copy), v4 (copy), v5 (copy)
    local TextLabel = Instance.new("TextLabel")

    TextLabel.LayoutOrder = p25
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Size = p24
    TextLabel.BackgroundTransparency = 1
    TextLabel.Text = p23
    TextLabel.TextScaled = true
    TextLabel.FontFace = v5
    TextLabel.TextColor3 = v3

    local UIStroke = Instance.new("UIStroke")

    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Thickness = p26
    UIStroke.Color = v4
    UIStroke.Parent = TextLabel

    return TextLabel
end

function t8.ShowCallOuts(p27, p28, p29, p30) -- line: 296
    -- upvalues: TweenService (copy), t4 (copy), t5 (copy), t6 (copy), v4 (copy), calloutLabel (copy)
    local C01 = p27.Config.PolishConfig.C01
    local Frame = Instance.new("Frame")

    Frame.Name = "CallOuts"
    Frame.BackgroundTransparency = 1
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Size = UDim2.fromScale(C01.PillWidth, 1)
    Frame.Position = UDim2.fromScale(-C01.PillWidth / 2 - C01.PillGap, 0.5)

    local UIListLayout = Instance.new("UIListLayout")

    UIListLayout.FillDirection = Enum.FillDirection.Vertical
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(C01.PillSpacing, 0)
    UIListLayout.Parent = Frame

    local t11 = {}

    for v45, v46 in ipairs(t4) do
        if p30[v46] then
            local v47 = v46 == "Midas" and p27.Config.PolishConfig.P20
            local v48 = v46 == "Spike" and p27.Config.PolishConfig.P20.Spike
            local v49 = v47 or v48
            local v51 = calloutLabel(if v49 then v49.Text else t5[v46], UDim2.fromScale(1, C01.PillHeight), v45 * 2, C01.TextStroke)

            v51.Name = v46
            v51.BackgroundTransparency = 0

            if v49 then
                v51.BackgroundColor3 = v49.Color
            else
                v51.BackgroundColor3 = t6[v46]
            end

            local UICorner = Instance.new("UICorner")

            UICorner.CornerRadius = UDim.new(0.5, 0)
            UICorner.Parent = v51

            local UIStroke = Instance.new("UIStroke")

            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
            UIStroke.Thickness = C01.BorderStroke
            UIStroke.Color = v4
            UIStroke.Parent = v51

            local UIPadding = Instance.new("UIPadding")

            UIPadding.PaddingTop = UDim.new(C01.PillInset, 0)
            UIPadding.PaddingBottom = UDim.new(C01.PillInset, 0)
            UIPadding.Parent = v51
            table.insert(t11, v51)

            if v49 then
                v51.TextColor3 = v49.Ink
                UIStroke.Color = v49.Ink
            end

            if v47 then
                p27:Sheen(v51, v47, C01.PillInset, (#t11 - 1) * C01.PopStagger + C01.PopTime + v47.SheenDelay)
            elseif v48 then
                p27:Jolt(v51, v48, (#t11 - 1) * C01.PopStagger + C01.PopTime + v48.JoltDelay)
            end

            if v46 == "New" then
                local IndexRewardsConfig = p27.Config.IndexRewardsConfig

                if IndexRewardsConfig.Discovered({
                    Index = {
                        Fish = {
                            [p29.Name] = {}
                        }
                    }
                }) > 0 then
                    local v52 = calloutLabel(string.format(C01.IndexFormat, IndexRewardsConfig.Discovered(p27.PlayerData:Get()), IndexRewardsConfig.Total), UDim2.fromScale(1, C01.SubLineHeight), v45 * 2 + 1, C01.TextStroke)

                    v52.Name = "IndexLine"
                    v52.Parent = Frame
                    table.insert(t11, v52)
                end
            end

            v51.Parent = Frame
        end
    end

    for _, v53 in ipairs(t11) do
        local UIScale = Instance.new("UIScale")

        UIScale.Scale = 0
        UIScale.Parent = v53
    end

    Frame.Parent = p28
    p27.Modules.Sound.Play({
        Name = "Twinkle",
        PlaybackSpeed = C01.TwinklePitch
    })

    for v54, v55 in ipairs(t11) do
        TweenService:Create(v55:FindFirstChildOfClass("UIScale"), TweenInfo.new(C01.PopTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, (v54 - 1) * C01.PopStagger), {
            Scale = 1
        }):Play()
    end
end

function t8.Jolt(_, p32, p33, p34) -- line: 377
    -- upvalues: TweenService (copy)
    task.delay(p34, function() -- line: 378
        -- upvalues: p32 (copy), p33 (copy), TweenService (copy)
        local UIScale = p32:FindFirstChildOfClass("UIScale")

        if UIScale and p32.Parent then
            local tween = TweenService:Create(UIScale, TweenInfo.new(p33.JoltOut, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = p33.JoltScale
            })

            tween.Completed:Once(function() -- line: 384
                -- upvalues: UIScale (copy), p33 (copy), TweenService (copy)
                TweenService:Create(UIScale, TweenInfo.new(p33.JoltBack, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Scale = 1
                }):Play()
            end)
            tween:Play()
        end
    end)
end

function t8.Sheen(_, p36, p37, p38, p39) -- line: 391
    -- upvalues: TweenService (copy)
    local Frame = Instance.new("Frame")

    Frame.Name = "Sheen"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.fromScale(1, 1 / (1 - p38 * 2))
    Frame.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame.BorderSizePixel = 0

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(0.5, 0)
    UICorner.Parent = Frame

    local v56 = p37.SheenWidth / 2
    local UIGradient = Instance.new("UIGradient")

    UIGradient.Rotation = p37.SheenAngle
    UIGradient.Offset = Vector2.new(-1, 0)
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5 - v56, 1),
        NumberSequenceKeypoint.new(0.5, 1 - p37.SheenPeak),
        NumberSequenceKeypoint.new(0.5 + v56, 1),
        NumberSequenceKeypoint.new(1, 1)
    })
    UIGradient.Parent = Frame
    Frame.Parent = p36
    TweenService:Create(UIGradient, TweenInfo.new(p37.SheenTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, p39), {
        Offset = Vector2.new(1, 0)
    }):Play()
end

function t8.Shine(_, p41) -- line: 422
    -- upvalues: TweenService (copy)
    local Frame = Instance.new("Frame")

    Frame.Name = "Shine"
    Frame.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame.BorderSizePixel = 0
    Frame.Size = UDim2.fromScale(1.2, 1)
    Frame.Position = UDim2.fromScale(-0.1, 0)
    Frame.ZIndex = 50

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Rotation = 20
    UIGradient.Offset = Vector2.new(-1.2, 0)
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.42, 1),
        NumberSequenceKeypoint.new(0.5, 0.5),
        NumberSequenceKeypoint.new(0.58, 1),
        NumberSequenceKeypoint.new(1, 1)
    })
    UIGradient.Parent = Frame
    Frame.Parent = p41

    local tween = TweenService:Create(UIGradient, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Offset = Vector2.new(1.2, 0)
    })

    tween.Completed:Connect(function() -- line: 449
        -- upvalues: Frame (copy)
        Frame:Destroy()
    end)
    tween:Play()
end

function t8.WashExtension(_, p43, p44, p45, p46) -- line: 455
    -- upvalues: TweenService (copy)
    local MobileExtrend = p43:FindFirstChild("MobileExtrend")

    if MobileExtrend and MobileExtrend:IsA("GuiObject") and MobileExtrend.Visible then
        local clone = p44:Clone()

        clone.AnchorPoint = Vector2.zero
        clone.Position = UDim2.fromScale(0, 0)
        clone.Size = UDim2.fromScale(1, 1)
        clone.BackgroundTransparency = 1
        clone.Parent = MobileExtrend
        TweenService:Create(clone, p46, {
            BackgroundTransparency = p45
        }):Play()
    end
end

function t8.MarkDeleted(p47, p48) -- line: 469
    -- upvalues: TweenService (copy)
    local v57 = TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local AutoDelete = p48:FindFirstChild("AutoDelete")

    if AutoDelete and AutoDelete:IsA("GuiObject") then
        AutoDelete.BackgroundTransparency = 1
        TweenService:Create(AutoDelete, v57, {
            BackgroundTransparency = 0
        }):Play()
        p47:WashExtension(p48, AutoDelete, 0, v57)
    end

    local ItemName = p48:FindFirstChild("ItemName")

    if ItemName and ItemName:IsA("TextLabel") then
        ItemName.RichText = true
        ItemName.Text = string.format("<s>%s</s>", ItemName.Text)
    end

    for _, descendant in ipairs(p48:GetDescendants()) do
        if descendant:IsA("TextLabel") and descendant.TextTransparency < 0.4 then
            TweenService:Create(descendant, v57, {
                TextTransparency = 0.4
            }):Play()
        end

        if descendant:IsA("UIStroke") and descendant.Transparency < 0.4 then
            TweenService:Create(descendant, v57, {
                Transparency = 0.4
            }):Play()
        end
    end
end

function t8.FitStats(_, p50) -- line: 495
    -- upvalues: t7 (copy)
    local t12 = {}

    for _, v58 in ipairs(t7) do
        local v59 = p50:FindFirstChild(v58)

        if v59 and v59:IsA("GuiObject") and v59.Visible then
            table.insert(t12, v59)
        end
    end

    if #t12 < 3 then
        return
    end

    local UIListLayout = p50:FindFirstChildOfClass("UIListLayout")
    local v60 = if UIListLayout then UIListLayout.Padding.Scale else 0
    local v61 = (1 - (#t12 - 1) * v60) / #t12

    for _, v62 in ipairs(t12) do
        v62.Size = UDim2.new(v62.Size.X, UDim.new(v61, 0))
    end
end

function t8.MarkSold(p51, p52) -- line: 515
    -- upvalues: TweenService (copy)
    local AutoSell = p52:FindFirstChild("AutoSell")

    if not (AutoSell and AutoSell:IsA("GuiObject")) then
        return
    end

    AutoSell.BackgroundTransparency = 1

    local v63 = TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    TweenService:Create(AutoSell, v63, {
        BackgroundTransparency = 0
    }):Play()
    p51:WashExtension(p52, AutoSell, 0, v63)
end

function t8.Dismiss(p53, p54) -- line: 525
    -- upvalues: TweenService (copy), v1 (copy)
    local Live = p53.Live

    if Live then
        local v64 = table.find(Live, p54)

        if v64 then
            table.remove(Live, v64)

            if #Live == 0 then
                local Frame = p53:GetFrame()

                if Frame then
                    Frame.Visible = false
                end

                if rawget(p53, "ColumnHeld") then
                    p53:ReleaseColumnSoon()
                end
            end
        end
    end

    local Container, v65

    if not p54.Parent or p54:GetAttribute("Dismissed") then
        return
    else
        p54:SetAttribute("Dismissed", true)
        Container = p54:FindFirstChild("Container")

        local Parent = p54.Parent

        v65 = Parent and Parent.Parent
    end

    if not Container or not Container:IsA("GuiObject") or not v65 or not v65:IsA("GuiObject") then
        p54:Destroy()

        return
    end

    local v67 = p54.AbsolutePosition - v65.AbsolutePosition
    local AbsoluteSize = p54.AbsoluteSize

    p54.AnchorPoint = Vector2.zero
    p54.Size = UDim2.fromOffset(AbsoluteSize.X, AbsoluteSize.Y)
    p54.Position = UDim2.fromOffset(v67.X, v67.Y)
    p54.Parent = v65

    local tween = TweenService:Create(Container, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Position = v1
    })

    tween.Completed:Connect(function() -- line: 567
        -- upvalues: p54 (copy)
        p54:Destroy()
    end)
    tween:Play()
end

function t8.Show(p55, p56, p57, p58) -- line: 573
    -- upvalues: TweenService (copy), v1 (copy), v2 (copy), MoneyLib (copy)
    local Frame = p55:GetFrame()
    local clone, Container, Colors, v68, v69, v70

    if Frame then
        local Template = Frame:FindFirstChild("Template")

        if Template and p56 then
            Template.Visible = false
            clone = Template:Clone()
            clone.Name = "Notification"
            clone.ClipsDescendants = Template.ClipsDescendants
            p55.Counter = (p55.Counter or 0) + 1
            clone.LayoutOrder = p55.Counter
            Container = clone.Container
            Colors = p55.Content.Colors
            v68 = p56.Rarity or "Common"
            v69 = if v68 == "Mythic" then "Mythical" else v68
            v70 = false
        else
            v70 = true
        end
    else
        v70 = true
    end

    if v70 then
        return
    end

    local Visuals = p55.Utils.Text.Visuals

    Container.ItemName.Text = p56.Name or "Fish"
    Container.ItemName.RichText = p56.Midas ~= nil

    if p56.Midas then
        local ItemDataToText = p55.Modules.Items.ItemDataToText

        Container.ItemName.Text = string.format("<font color=\"#%s\">%s</font> %s", ItemDataToText.MIDAS_COLOR:ToHex(), ItemDataToText.MIDAS_TAG, p56.Name or "Fish")
    end

    Container.Rarity.Text = v68
    Visuals.PaintRarity(Container, v68, 0.55)

    local MobileExtrend = Container:FindFirstChild("MobileExtrend")

    if MobileExtrend and MobileExtrend:IsA("GuiObject") then
        MobileExtrend.Visible = rawget(p55, "Touch") == true

        if MobileExtrend.Visible then
            Visuals.PaintRarity(MobileExtrend, v68, 0.55)
        end
    end

    local UIStroke = Container:FindFirstChildOfClass("UIStroke")

    if UIStroke then
        if MobileExtrend and MobileExtrend:IsA("GuiObject") and MobileExtrend.Visible then
            UIStroke.Enabled = false

            local Frame = Instance.new("Frame")

            Frame.Name = "MobileOutline"
            Frame.BackgroundTransparency = 1
            Frame.BorderSizePixel = 0
            Frame.Size = UDim2.fromScale(MobileExtrend.Position.X.Scale + MobileExtrend.Size.X.Scale, 1)
            Frame.ZIndex = math.max(Container.ZIndex, MobileExtrend.ZIndex) + 1

            local clone = UIStroke:Clone()

            clone.Enabled = true
            clone.Parent = Frame
            Frame.Parent = Container
            Visuals.PaintRarity(clone, v68)
        end

        Visuals.PaintRarity(UIStroke, v68)
    end

    if Visuals.HasRamp(v68) then
        Visuals.PaintRarity(Container.Rarity, v68)
    else
        local UIGradient = Container.Rarity:FindFirstChildOfClass("UIGradient")

        if UIGradient then
            UIGradient.Color = Colors:RarityToGradient(v69)
        end
    end

    local Stats = Container:FindFirstChild("Stats")
    local Mutation = Stats and Stats:FindFirstChild("Mutation")

    if Mutation then
        local v71 = if p56.Mutation then p55.Config.MutationConfig.Get(p56.Mutation) else nil

        if v71 then
            Mutation.Text = string.format("[%s]", p56.Mutation)

            if not Visuals.PaintMutation(Mutation, p56.Mutation) then
                local UIGradient = Mutation:FindFirstChildOfClass("UIGradient")

                if UIGradient then
                    UIGradient.Color = Colors:Color3ToGradient(v71.SurfaceColor)
                end
            end

            Mutation.Visible = true
        elseif not p56.Mutation or p56.Mutation == "" then
            Mutation.Visible = false
        else
            Mutation.Text = p56.Mutation
            Mutation.Visible = true
        end
    end

    local Weight = Stats and Stats:FindFirstChild("Weight")

    if Weight then
        if p56.Weight then
            Weight.Text = p55.Content.Item.Fish:FormatWeight(p56.Weight)
            Weight.Visible = true
        else
            Weight.Visible = false
        end
    end

    local v72, v73, v74 = p55:ResolveSold(p56)
    local Sold = Stats and Stats:FindFirstChild("Sold")

    if Sold then
        local Amount2 = if type(p56.Amount) == "number" then p56.Amount else nil
        local v75 = if v72 then v73 == nil else nil

        if not v72 or v75 then
            Sold.Visible = Amount2 ~= nil
        else
            Sold.Visible = true
        end

        local v76 = if v72 then v73 == nil else nil

        if not v72 or v76 then
            if Amount2 then
                p55.Modules.UI.CurrencyIcon.Set(Sold, "+" .. MoneyLib.DealWithPoints((math.floor(Amount2))))
            end
        else
            p55.Modules.UI.CurrencyIcon.Set(Sold, "+" .. MoneyLib.DealWithPoints((math.floor(v73))), p55.Config.CandyConfig.IconOf(v74))
        end
    end

    if Stats then
        p55:FitStats(Stats)
    end

    Container.Position = v1

    if rawget(p55, "Touch") then
        p55:PlaceTouchStack(Frame)
        p55:HoldColumn(true)
    end

    clone.Visible = true
    Frame.Visible = true
    clone.Parent = Frame
    p55.Live = p55.Live or {}
    table.insert(p55.Live, clone)

    local v77 = p55:StackLimit(Frame)

    while v77 < #p55.Live do
        p55:Dismiss(p55.Live[1])
    end

    local tween = TweenService:Create(Container, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = v2
    })

    tween.Completed:Connect(function() -- line: 704
        -- upvalues: p55 (copy), p56 (copy), p57 (copy), p58 (copy), clone (ref), Container (ref), v72 (copy)
        if clone.Parent then
            if p58 then
                p55:ShowCallOuts(Container, p56, p58)
            end

            if p56.AutoDeleted then
                p55:MarkDeleted(Container)
            else
                if v72 then
                    p55:MarkSold(Container)
                end

                if p57 then
                    p55:Shine(clone)
                end
            end
        end
    end)
    tween:Play()
    task.delay(2, function() -- line: 724
        -- upvalues: p55 (copy), clone (ref)
        p55:Dismiss(clone)
    end)
end

function t8.TallyValue(p59, p60) -- line: 729
    -- upvalues: Players (copy)
    local v78 = type(p60.Name) == "string" and p59.Content.Item.Fish.Items[p60.Name]

    if p60.AutoDeleted or not v78 then
        return nil, 0
    end

    if type(p60.SoldFor) == "number" then
        return p60.Currency or "Cash", p60.SoldFor
    end

    local v79 = v78.Weight or 1
    local v81 = math.max((p60.Weight or v79) / v79, 0) ^ 0.3333333333333333
    local SellValue = p59.Services.Item:GetSellValue(Players.LocalPlayer, {
        Type = "Fish",
        Name = p60.Name,
        Data = {
            Size = v81,
            Mutation = p60.Mutation,
            Midas = p60.Midas
        }
    })

    return p59.Config.CandyConfig.Payout(p59, p59.PlayerData:Get(), p60.Name, SellValue or 0)
end

function t8.PlaceTally(p61, p62) -- line: 747
    -- upvalues: v2 (copy)
    local C14 = p61.Config.PolishConfig.C14
    local Frame = p62.Frame
    local GuiParent = p62.Gui.Parent

    if Frame.Parent and GuiParent and GuiParent:IsA("GuiBase2d") then
        local Template = Frame:FindFirstChild("Template")
        local AbsoluteSize = if Template and Template:IsA("GuiObject") then Template.AbsoluteSize else Frame.AbsoluteSize
        local Container = Template and Template:FindFirstChild("Container")
        local v82 = if not (Container and Container:IsA("GuiObject")) then 0 else AbsoluteSize.Y * (1 - v2.Y.Scale - (1 - Container.AnchorPoint.Y) * Container.Size.Y.Scale)
        local v83 = Frame.AbsolutePosition + Frame.AbsoluteSize - GuiParent.AbsolutePosition

        p62.Gui.Size = UDim2.fromOffset(AbsoluteSize.X * C14.Width, AbsoluteSize.Y * C14.Height)
        p62.Gui.Position = UDim2.fromOffset(v83.X, v83.Y - v82 + AbsoluteSize.Y * C14.Below)
    end
end

function t8.BuildTally(p63, p64, p65) -- line: 764
    -- upvalues: RunService (copy), v4 (copy), v5 (copy)
    local C14 = p63.Config.PolishConfig.C14
    local Frame = Instance.new("Frame")

    Frame.Name = "HaulTally"
    Frame.AnchorPoint = Vector2.new(1, 0)
    Frame.BackgroundTransparency = 1
    Frame.ZIndex = p64.ZIndex

    local TextLabel = Instance.new("TextLabel")

    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.fromScale(0.5, 0.5)
    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v5
    TextLabel.TextScaled = true
    TextLabel.TextXAlignment = Enum.TextXAlignment.Right
    TextLabel.TextColor3 = if p65 == p63.Config.CandyConfig.Currency then C14.CandyColor else C14.Color
    TextLabel.ZIndex = p64.ZIndex
    TextLabel.Parent = Frame

    local UIStroke = Instance.new("UIStroke")

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Thickness = C14.Stroke
    UIStroke.Color = v4
    UIStroke.Parent = TextLabel

    local UIScale = Instance.new("UIScale")

    UIScale.Parent = TextLabel
    Frame.Parent = p64.Parent

    local t13 = {
        Shown = 0,
        Target = 0,
        Gui = Frame,
        Frame = p64,
        Label = TextLabel,
        Stroke = UIStroke,
        Scale = UIScale,
        Currency = p65,
        LastAt = os.clock()
    }

    p63:PlaceTally(t13)
    t13.Clock = RunService.Heartbeat:Connect(function(p66) -- line: 793
        -- upvalues: p63 (copy), p65 (copy), C14 (copy), TextLabel (copy), UIStroke (copy), t13 (copy)
        p63:PlaceTally(t13)
        t13.Shown = t13.Shown + (t13.Target - t13.Shown) * (1 - math.exp(-C14.TickRate * p66))

        local v88 = math.floor(t13.Shown + 0.5)

        if v88 ~= t13.Written then
            t13.Written = v88
            p63.Modules.UI.CurrencyIcon.Set(TextLabel, string.format(C14.Format, p63.Config.CandyConfig.Format(p65, v88)), p63.Config.CandyConfig.IconOf(p65))
        end

        local v89 = os.clock() - t13.LastAt - C14.Hold

        if not (v89 > 0) then
            return
        end

        local v91 = math.clamp(v89 / C14.FadeTime, 0, 1)

        TextLabel.TextTransparency = v91
        UIStroke.Transparency = v91

        if v91 >= 1 then
            p63:EndTally(t13)
        end
    end)

    return t13
end

function t8.EndTally(p67, p68) -- line: 818
    p68.Clock:Disconnect()
    p68.Gui:Destroy()

    if p67.HaulTally == p68 then
        p67.HaulTally = nil
    end
end

function t8.Tally(p69, p70) -- line: 826
    -- upvalues: TweenService (copy)
    local C14 = p69.Config.PolishConfig.C14

    if C14.Enabled then
        local v92, v93 = p69:TallyValue(p70)
        local Frame = p69:GetFrame()

        if not (v92 and v93 > 0 and Frame and Frame.Parent) then
            return
        end

        local HaulTally = p69.HaulTally

        if HaulTally then
            if os.clock() - HaulTally.LastAt > C14.Gap then
                p69:EndTally(HaulTally)
                HaulTally = nil
            elseif HaulTally.Currency ~= v92 or HaulTally.Frame ~= Frame or not HaulTally.Gui.Parent then
                p69:EndTally(HaulTally)
                HaulTally = nil
            end
        end

        if not HaulTally then
            HaulTally = p69:BuildTally(Frame, v92)
            p69.HaulTally = HaulTally
        end

        HaulTally.Target += v93
        HaulTally.LastAt = os.clock()
        HaulTally.Label.TextTransparency = 0
        HaulTally.Stroke.Transparency = 0
        HaulTally.Scale.Scale = C14.PopScale
        TweenService:Create(HaulTally.Scale, TweenInfo.new(C14.PopTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play()
    end
end

function t8.Init(p71) -- line: 853
    p71.Touch = p71.Modules.Interaction.Device:Get() == "Mobile"
    p71.Events.Client("FishesReceivedNotification"):Connect(function(p72, p73) -- line: 855
        -- upvalues: p71 (copy)
        if type(p72) ~= "table" or p73 and p73.Offline then
            return
        end

        local v94 = if p72.Name then { p72 } else p72
        local elapsed = os.clock()

        if #v94 > 0 and elapsed - (p71.CollectSoundAt or (-1e999)) >= 0.35 then
            p71.CollectSoundAt = elapsed
            p71.Modules.Sound.Play("Collect")
        end

        local v95 = p71:ByRarity(v94)
        local v96 = v95
        local t14 = {}

        for _, v97 in ipairs(v95) do
            t14[v97] = p71:CallOuts(v97)
        end

        if next(t14) then
            local t15 = {}
            local t16 = {}

            for _, v98 in ipairs(v95) do
                table.insert(if t14[v98] then t16 else t15, v98)
            end

            v96 = table.move(t16, 1, #t16, #t15 + 1, t15)
        end

        task.spawn(function() -- line: 880
            -- upvalues: v96 (ref), t14 (copy), p71 (copy)
            for v100, v101 in ipairs(v96) do
                if v100 > 1 then
                    task.wait(0.12)
                end

                p71:Show(v101, v100 == #v96, t14[v101])

                local Tally = p71.Tally
                local ok, result = pcall(Tally, p71, v101)

                if not ok then
                    warn(string.format("[FishesReceivedNotification] tally: %s", (tostring(result))))
                end
            end
        end)
    end)
end

return t8
