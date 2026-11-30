-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local LocalPlayer = Players.LocalPlayer
local MoneyLib = require(game:GetService("ReplicatedStorage").Shared.Vendors.MoneyLib)
local Animation = require(game:GetService("ReplicatedStorage").Shared.UI.Modules.Animation)

local function formatNumber(p1) -- line: 19
    -- upvalues: MoneyLib (copy)
    return MoneyLib.DealWithPoints((math.floor(p1)))
end

return {
    IsAllowed = function(p2) -- IsAllowed | line: 25
        -- upvalues: LocalPlayer (copy)
        local v1 = p2.PlayerData:Get()

        if not ((v1 and v1.Level or 1) < 5) then
            local EquippedItemData, EquippedItemData2 = p2.Services.Backpack:GetEquippedItemData()

            if EquippedItemData and EquippedItemData2 and p2.Services.Backpack:IsGiftable(EquippedItemData) then
                return (p2.Services.Backpack:CanUseItem(LocalPlayer, EquippedItemData2, {
                    ExpectedType = EquippedItemData.Type
                }))
            end
        end

        return false
    end,
    IsCasting = function(p3, p4) -- IsCasting | line: 42
        local Baits = p3.Controllers.Fishing.Baits
        local v2 = Baits and Baits.Active

        if v2 then
            for _, v3 in pairs(v2) do
                local Replica = v3.Replica

                if Replica and Replica:IsActive() and Replica.Data.Owner == p4.UserId then
                    return true
                end
            end
        end

        return false
    end,
    CanGift = function(p5, p6) -- CanGift | line: 57
        if not p5.Allowed or p5:IsCasting(p6) then
            return false
        end

        return p5.Controllers.Islands:SharesWorld(p6)
    end,
    ApplyPrompts = function(p7) -- ApplyPrompts | line: 67
        for v4, v5 in pairs(p7.Prompts) do
            local v6 = p7:CanGift(v4)

            if v6 ~= (p7.PromptEnabled[v4] == true) then
                p7.PromptEnabled[v4] = v6 or nil

                if v5.Instance and v5.Instance.Parent then
                    p7.Modules.Interaction.Proximity.SetEnabled(v5.Instance, v6)
                end
            end
        end
    end,
    Refresh = function(p8) -- Refresh | line: 79
        p8.Allowed = p8:IsAllowed()
        p8:ApplyPrompts()
    end,
    Unbind = function(p9, p10) -- Unbind | line: 84
        local v7 = p9.Prompts[p10]

        if not v7 then
            return
        end

        p9.Prompts[p10] = nil
        p9.PromptEnabled[p10] = nil

        if v7.Clear then
            v7.Clear()
        end
    end,
    BindCharacter = function(p11, p12, p13) -- BindCharacter | line: 96
        p11:Unbind(p12)

        local HumanoidRootPart = p11.Utils.Common.WaitFor.Child(p13, "HumanoidRootPart")

        if HumanoidRootPart and p12.Character == p13 and not p11.Prompts[p12] then
            local v8 = p11.Modules.Interaction.Proximity.Create(function() -- line: 108
                -- upvalues: p11 (copy), p12 (copy)
                p11.Events.Client("Gift"):Fire(true, "Request", p12.UserId)
            end, {
                Name = "GiftProximity",
                ActionText = "Gift",
                HoldDuration = 1,
                MaxActivationDistance = 12,
                ObjectText = p12.DisplayName,
                KeyboardKeyCode = Enum.KeyCode.F,
                Parent = HumanoidRootPart,
                HighlightParent = p13
            })

            if not v8 then
                return
            end

            local v9 = p11:CanGift(p12)

            p11.Modules.Interaction.Proximity.SetEnabled(v8.Instance, v9)
            p11.Prompts[p12] = v8
            p11.PromptEnabled[p12] = v9 or nil
        end
    end,
    BindPlayer = function(p14, p15) -- BindPlayer | line: 130
        -- upvalues: LocalPlayer (copy)
        if p15 == LocalPlayer then
            return
        end

        p14.CharacterConnections[p15] = p15.CharacterAdded:Connect(function(p16) -- line: 135
            -- upvalues: p14 (copy), p15 (copy)
            p14:BindCharacter(p15, p16)
        end)

        if p15.Character then
            p14:BindCharacter(p15, p15.Character)
        end
    end,
    Dismiss = function(p17, p18) -- Dismiss | line: 144
        if type(p18) == "number" then
            local v10 = p17.Cards[p18]

            if v10 then
                p17.Cards[p18] = nil
                v10:Destroy()
            end
        end
    end,
    Answer = function(p19, p20, p21) -- Answer | line: 157
        if p19.Cards[p20] then
            p19:Dismiss(p20)
            p19.Events.Client("Gift"):Fire(true, p21, p20)
        end
    end,
    Present = function(p22, p23) -- Present | line: 165
        -- upvalues: Exact (copy), LocalPlayer (copy), Animation (copy)
        local v11 = type(p23) == "table"
        local v12 = if v11 then type(p23.FromUserId) == "number" else nil

        if not v11 or not v12 or not p22.List or not p22.Template then
            return
        end

        p22:Dismiss(p23.FromUserId)

        local v13 = p23.Item or {}
        local clone = p22.Template:Clone()

        clone.Name = tostring(p23.FromUserId)
        p22.Order += 1
        clone.LayoutOrder = p22.Order

        local Content = clone.Content
        local Avatar = clone:FindFirstChild("Avatar")
        local Icon = Avatar and Avatar:FindFirstChild("Icon")

        if Icon then
            Icon.Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", p23.FromUserId)
        end

        Content.Header.Text = string.format(p22.HeaderFormat, p23.FromName or "Someone")

        local v14 = p22.Services.Backpack:IsRelicUsed(v13)
        local v15 = v13.Name or "Fish"
        local Footer = Content.Footer
        local format = string.format
        local FooterFormat = p22.FooterFormat
        local v16 = p22.Modules.Items.ItemDataToText.GetRichTextPrefix(v13)

        if v14 then
            v15 = p22.Config.BossRelicConfig.UsedName(v15)
        end

        Footer.Text = format(FooterFormat, v16 .. v15)

        local RarityName = p22.Services.Item:GetRarityName(v13)

        Content.Rarity.Text = RarityName
        p22.Utils.Text.Visuals.PaintRarity(Content.Rarity, RarityName)

        local v17 = p22.Services.Backpack:RelicKey(v13)

        if v14 then
            Content.Value.Text = p22.Config.BossRelicConfig.USED_TEXT
        elseif v17 then
            Content.Value.RichText = true
            Content.Value.Text = p22.Config.BossRelicConfig.Text(v17, p22.Config.PotionConfig)
        elseif v13.Type == "Fish" then
            local CandyConfig = p22.Config.CandyConfig

            Content.Value.Text = CandyConfig.Format(CandyConfig.Payout(p22, p22.PlayerData:Get(), v13.Name, p22.Services.Item:GetSellValue(LocalPlayer, v13)))
        else
            Content.Value.Text = ""
        end

        clone.Visible = true
        clone.Parent = p22.List
        p22.Cards[p23.FromUserId] = clone
        Content.Buttons.Accept.MouseButton1Click:Connect(function() -- line: 220
            -- upvalues: p22 (copy), p23 (copy)
            p22:Answer(p23.FromUserId, "Accept")
        end)
        Content.Buttons.Decline.MouseButton1Click:Connect(function() -- line: 223
            -- upvalues: p22 (copy), p23 (copy)
            p22:Answer(p23.FromUserId, "Decline")
        end)

        for _, v18 in ipairs({
                Content.Buttons.Accept,
                Content.Buttons.Decline
            }) do
            Animation:InitButton(v18)
            v18.Destroying:Once(function() -- line: 228
                -- upvalues: v18 (copy), Animation (copy)
                Animation:SetButtonNil(v18)
            end)
        end

        local ExpiresAt = p23.ExpiresAt
        local v19 = if type(ExpiresAt) == "number" then math.max(ExpiresAt - Exact(), 0) else 10

        task.delay(v19, function() -- line: 238
            -- upvalues: p22 (copy), p23 (copy), clone (copy)
            if p22.Cards[p23.FromUserId] == clone then
                p22:Dismiss(p23.FromUserId)
            end
        end)
    end,
    OfferThanks = function(p24, p25) -- OfferThanks | line: 245
        -- upvalues: Animation (copy)
        local S09 = p24.Config.PolishConfig.S09
        local FromUserId, v21

        if S09.Enabled and type(p25) == "table" then
            if type(p25.FromUserId) == "number" and p24.List and p24.Template then
                FromUserId = p25.FromUserId

                local v22 = p24.ThankCards[FromUserId]

                if v22 then
                    v22:Destroy()
                end

                v21 = false
            else
                v21 = true
            end
        else
            v21 = true
        end

        if v21 then
            return
        end

        local clone = p24.Template:Clone()

        clone.Name = "Thanks" .. tostring(FromUserId)
        p24.Order += 1
        clone.LayoutOrder = p24.Order

        local Content = clone.Content
        local Avatar = clone:FindFirstChild("Avatar")
        local Icon = Avatar and Avatar:FindFirstChild("Icon")

        if Icon then
            Icon.Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", FromUserId)
        end

        Content.Header.Text = string.format(S09.HeaderFormat, (tostring(p25.FromName or "Someone")))
        Content.Footer.Text = tostring(p25.Label or "")
        Content.Rarity.Text = ""
        Content.Value.Text = ""
        Content.Buttons.Decline.Visible = false

        local Accept = Content.Buttons.Accept
        local TextLabel = Accept:FindFirstChild("TextLabel")

        if TextLabel and TextLabel:IsA("TextLabel") then
            TextLabel.Text = S09.ButtonText
        end

        clone.Visible = true
        clone.Parent = p24.List
        p24.ThankCards[FromUserId] = clone
        Accept.MouseButton1Click:Connect(function() -- line: 278
            -- upvalues: p24 (copy), FromUserId (ref)
            p24:SendThanks(FromUserId)
        end)
        Animation:InitButton(Accept)
        Accept.Destroying:Once(function() -- line: 282
            -- upvalues: Accept (copy), Animation (copy)
            Animation:SetButtonNil(Accept)
        end)
        task.delay(S09.Window, function() -- line: 285
            -- upvalues: p24 (copy), FromUserId (ref), clone (copy)
            if p24.ThankCards[FromUserId] == clone then
                p24.ThankCards[FromUserId] = nil
                clone:Destroy()
            end
        end)
    end,
    SendThanks = function(p26, p27) -- SendThanks | line: 293
        local v25 = p26.ThankCards[p27]

        if not v25 then
            return
        end

        p26.ThankCards[p27] = nil
        v25:Destroy()
        p26.Events.Client("Gift"):Fire(true, "Thanks", p27)
    end,
    Thanked = function(p28, _) -- Thanked | line: 303
        -- upvalues: TweenService (copy), Debris (copy), LocalPlayer (copy)
        local S09 = p28.Config.PolishConfig.S09
        local Character = LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if S09.Enabled and HumanoidRootPart and PlayerGui then
            local BillboardGui = Instance.new("BillboardGui")

            BillboardGui.Name = "GiftThanks"
            BillboardGui.Size = UDim2.fromOffset(S09.BurstWidth, S09.BurstHeight)
            BillboardGui.StudsOffset = Vector3.new(0, S09.Above, 0)
            BillboardGui.AlwaysOnTop = true
            BillboardGui.LightInfluence = 0
            BillboardGui.Adornee = HumanoidRootPart
            BillboardGui.Parent = PlayerGui

            local v26 = Random.new()
            local Hearts = S09.Hearts
            local n1 = 0

            for i = 1, Hearts do
                local TextLabel = Instance.new("TextLabel")

                TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                TextLabel.Position = UDim2.fromScale(0.5, 0.8)

                local v27 = S09.HeartSize * v26:NextNumber(0.75, 1.25)

                TextLabel.Size = UDim2.fromScale(v27, v27)
                TextLabel.BackgroundTransparency = 1
                TextLabel.Text = S09.Heart
                TextLabel.TextScaled = true
                TextLabel.TextColor3 = S09.HeartColor
                TextLabel.TextTransparency = 1
                TextLabel.Rotation = v26:NextNumber(-S09.Tilt, S09.Tilt)
                TextLabel.Parent = BillboardGui

                local UIStroke = Instance.new("UIStroke")

                UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
                UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
                UIStroke.Thickness = S09.HeartStroke
                UIStroke.Color = S09.HeartStrokeColor
                UIStroke.Transparency = 1
                UIStroke.Parent = TextLabel

                local v29 = math.rad(-90 + v26:NextNumber(-S09.Fan, S09.Fan) / 2)
                local v30 = S09.Reach * v26:NextNumber(0.6, 1)
                local v31 = (i - 1) * S09.Stagger * v26:NextNumber(0.6, 1.4)

                n1 = math.max(n1, v31)
                TweenService:Create(TextLabel, TweenInfo.new(S09.BurstTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v31), {
                    Position = UDim2.fromScale(0.5 + math.cos(v29) * v30, 0.8 + math.sin(v29) * v30),
                    Rotation = TextLabel.Rotation + v26:NextNumber(-S09.Tilt, S09.Tilt)
                }):Play()

                local v33 = TweenInfo.new(S09.BurstTime * 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v31)

                TweenService:Create(TextLabel, v33, {
                    TextTransparency = 0
                }):Play()
                TweenService:Create(UIStroke, v33, {
                    Transparency = 0
                }):Play()

                local v34 = TweenInfo.new(S09.BurstTime * 0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, v31 + S09.BurstTime * 0.55)

                TweenService:Create(TextLabel, v34, {
                    TextTransparency = 1
                }):Play()
                TweenService:Create(UIStroke, v34, {
                    Transparency = 1
                }):Play()
            end

            p28.Modules.Sound.Play({
                Name = S09.Sound,
                Volume = S09.SoundVolume
            })
            Debris:AddItem(BillboardGui, n1 + S09.BurstTime + 0.3)
        end
    end,
    Init = function(p30) -- Init | line: 361
        -- upvalues: Players (copy), RunService (copy), LocalPlayer (copy)
        p30.ThankCards = {}
        p30.Prompts = {}
        p30.PromptEnabled = {}
        p30.Cards = {}
        p30.CharacterConnections = {}
        p30.Order = 0
        p30.Allowed = false

        local PlayerGui = p30.Utils.Common.WaitFor.Child(LocalPlayer, "PlayerGui")
        local v35 = PlayerGui and p30.Utils.Common.WaitFor.Path(PlayerGui, { "HUD", "Right", "GiftRequests" })
        local v36 = true

        if v35 then
            local v37 = p30.Utils.Common.WaitFor.Child(v35, "Template")

            if v37 then
                p30.List = v35
                p30.Template = v37
                p30.HeaderFormat = v37.Content.Header.Text
                p30.FooterFormat = v37.Content.Footer.Text
                v37.Visible = false

                local t2 = {}

                local function onToolChanged(p31) -- line: 384
                    -- upvalues: p30 (copy)
                    if p31:IsA("Tool") then
                        p30:Refresh()
                    end
                end

                local function watchLocal(p32) -- line: 389
                    -- upvalues: p30 (copy), t2 (copy), onToolChanged (copy)
                    for _, v38 in t2 do
                        v38:Disconnect()
                    end

                    table.clear(t2)
                    table.insert(t2, p32.ChildAdded:Connect(onToolChanged))
                    table.insert(t2, p32.ChildRemoved:Connect(onToolChanged))
                    p30:Refresh()
                end

                LocalPlayer.CharacterAdded:Connect(watchLocal)

                if LocalPlayer.Character then
                    watchLocal(LocalPlayer.Character)
                end

                v36 = false
            end
        end

        if v36 then
            return
        end

        for _, player in ipairs(Players:GetPlayers()) do
            p30:BindPlayer(player)
        end

        Players.PlayerAdded:Connect(function(p33) -- line: 408
            -- upvalues: p30 (copy)
            p30:BindPlayer(p33)
        end)
        Players.PlayerRemoving:Connect(function(p34) -- line: 412
            -- upvalues: p30 (copy)
            local v39 = p30.CharacterConnections[p34]

            if v39 then
                v39:Disconnect()
                p30.CharacterConnections[p34] = nil
            end

            p30:Unbind(p34)
            p30:Dismiss(p34.UserId)
        end)
        p30.PlayerData:OnUpdate("Level", function() -- line: 422
            -- upvalues: p30 (copy)
            p30:Refresh()
        end)
        p30.PlayerData:OnUpdate("Inventory", function() -- line: 425
            -- upvalues: p30 (copy)
            p30:Refresh()
        end)

        local n2 = 0

        RunService.Heartbeat:Connect(function(p35) -- line: 430
            -- upvalues: p30 (copy), n2 (ref)
            n2 += p35

            if not (n2 < 0.2) then
                n2 = 0

                if p30.Allowed or next(p30.PromptEnabled) then
                    p30:ApplyPrompts()
                end
            end
        end)
        p30:Refresh()
    end
}
