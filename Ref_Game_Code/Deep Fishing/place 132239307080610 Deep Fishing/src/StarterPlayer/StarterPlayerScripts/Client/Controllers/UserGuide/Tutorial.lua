-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local MoneyLib = require(ReplicatedStorage.Shared.Vendors.MoneyLib)
local WorldFolder = require(ReplicatedStorage.Shared.Modules.World.WorldFolder)
local t1 = {}
local v1 = Color3.fromRGB(120, 235, 120)
local v2 = Color3.fromRGB(85, 200, 105)
local t2 = {
    PC = Enum.UserInputType.MouseButton1,
    Console = Enum.KeyCode.ButtonR2
}
local t3 = {
    Sell = "NPC_Sell",
    Offline = "NPC_Offline"
}
local LocalPlayer = Players.LocalPlayer

local function formatNumber(p1) -- line: 58
    -- upvalues: MoneyLib (copy)
    return MoneyLib.DealWithPoints((math.floor(p1)))
end

local function action(p2) -- line: 62
    return string.format("<font color=\"%s\">%s</font>", "#FFC800", p2)
end

local function money(p3) -- line: 66
    return string.format("<font color=\"%s\">%s</font>", "#78EB78", p3)
end

local function worldPositionOf(p4) -- line: 70
    if not p4 then
        return nil
    end

    if p4:IsA("Attachment") then
        return p4.WorldCFrame.Position
    end

    if p4:IsA("BasePart") then
        return p4.Position
    end

    if p4:IsA("PVInstance") then
        return p4:GetPivot().Position
    end

    local v3 = p4:FindFirstChildWhichIsA("BasePart", true)

    return v3 and v3.Position
end

local function interactable(...) -- line: 87
    -- upvalues: WorldFolder (copy)
    local v4 = WorldFolder.Interactable()

    for _, v5 in ipairs({ ... }) do
        if not v4 then
            return nil
        end

        v4 = v4:FindFirstChild(v5)
    end

    return v4
end

local function worldHighlightTarget(p5) -- line: 98
    -- upvalues: WorldFolder (copy), t3 (copy)
    local v6 = WorldFolder.Reference(t3[p5] or p5) or WorldFolder.Path({ "Map", p5 })

    return if v6 and (v6:IsA("Model") or v6:IsA("BasePart")) then v6 else nil
end

local function beamAnchorPosition(p6) -- line: 106
    -- upvalues: worldHighlightTarget (copy)
    local v7 = worldHighlightTarget(p6)
    local v8 = v7 and v7:FindFirstChild("BeamAnchor", true)

    return if v8 and v8:IsA("Attachment") then v8.WorldCFrame.Position else nil
end

local function pierPosition() -- line: 115
    -- upvalues: CollectionService (copy), WorldFolder (copy)
    local v9 = WorldFolder.Get()

    if v9 then
        for _, v10 in ipairs(CollectionService:GetTagged("PierAttachment")) do
            if v10:IsA("Attachment") and v10:IsDescendantOf(v9) then
                return v10.WorldPosition + Vector3.new(0, 1.5, 0)
            end
        end
    end

    return nil
end

local function onScreen(p7) -- line: 128
    while p7 and not p7:IsA("LayerCollector") do
        if p7:IsA("GuiObject") and not p7.Visible then
            return false
        end

        p7 = p7.Parent
    end

    return p7 ~= nil and p7.Enabled
end

local function optionMatches(p8, p9) -- line: 139
    if string.find(p8, "[" .. p9 .. "]", 1, true) then
        return true
    end

    return string.match(p8, "^%s*(.-)%s*$") == p9
end

local function fadeSequence(p10, p11) -- line: 146
    local t4 = {}

    for _, v12 in ipairs(p10.Keypoints) do
        table.insert(t4, NumberSequenceKeypoint.new(v12.Time, 1 - (1 - v12.Value) * p11))
    end

    return NumberSequence.new(t4)
end

function t1.ShowFishHere(p12) -- line: 154
    -- upvalues: ReplicatedStorage (copy), RunService (copy), fadeSequence (copy)
    if p12.FishHere then
        return
    end

    local FishHere = ReplicatedStorage:FindFirstChild("FishHere")

    if FishHere and FishHere:FindFirstChild("Base") then
        local clone = FishHere:Clone()
        local Base = clone.Base
        local v14 = Base:FindFirstChild("Bob", true)
        local v15 = Base:FindFirstChild("Diamond", true)
        local v16 = Base:FindFirstChild("Disc", true)
        local v17 = Base:FindFirstChild("Ripples", true)
        local t5 = {}

        for _, descendant in ipairs(Base:GetDescendants()) do
            if descendant:IsA("Beam") then
                table.insert(t5, {
                    Property = "Transparency",
                    Item = descendant,
                    Sequence = descendant.Transparency
                })
            elseif descendant:IsA("TextLabel") then
                table.insert(t5, {
                    Property = "TextTransparency",
                    Item = descendant,
                    Value = descendant.TextTransparency
                })
            elseif descendant:IsA("UIStroke") then
                table.insert(t5, {
                    Property = "Transparency",
                    Item = descendant,
                    Value = descendant.Transparency
                })
            elseif descendant:IsA("Frame") and descendant ~= v14 then
                table.insert(t5, {
                    Property = "BackgroundTransparency",
                    Item = descendant,
                    Value = descendant.BackgroundTransparency
                })
            end
        end

        local ImageTransparency = v16 and v16.ImageTransparency or 0
        local Size = if v16 then v16.Size or UDim2.new() else UDim2.new()
        local Rotation = v15 and v15.Rotation or 45
        local t10 = {
            HideAt = nil
        }

        p12.FishHere = t10

        local elapsed = os.clock()
        local n1 = -1
        local connection

        local function apply(p13) -- line: 190
            -- upvalues: t5 (copy), n1 (ref), fadeSequence (copy)
            if p13 == n1 or math.abs(p13 - n1) < 0.01 and p13 > 0 and p13 < 1 then
                return
            end

            n1 = p13

            for _, v20 in ipairs(t5) do
                if v20.Sequence then
                    v20.Item[v20.Property] = fadeSequence(v20.Sequence, p13)
                else
                    v20.Item[v20.Property] = 1 - (1 - v20.Value) * p13
                end
            end
        end

        apply(0)
        clone.Parent = workspace
        connection = RunService.Heartbeat:Connect(function() -- line: 205
            -- upvalues: clone (copy), v14 (copy), v15 (copy), v16 (copy), ImageTransparency (copy), Size (copy), Rotation (copy), t10 (copy), elapsed (copy), connection (ref), apply (copy)
            local elapsed2 = os.clock()
            local v22 = math.clamp((elapsed2 - elapsed) / 0.5, 0, 1)
            local HideAt = t10.HideAt
            local v23, v24

            if HideAt then
                v23 = math.min(v22, 1 - math.clamp((elapsed2 - t10.HideAt) / 0.5, 0, 1))
                v24 = elapsed2 - t10.HideAt >= 3.2
            end

            if HideAt and v24 then
                connection:Disconnect()
                clone:Destroy()

                return
            end

            if not HideAt then
                v23 = v22
            end

            apply(v23)

            local v28 = math.sin(elapsed2 * 2)

            if v14 then
                v14.Position = UDim2.fromScale(0, v28 * 0.04)
            end

            if v15 then
                v15.Rotation = Rotation + math.sin(elapsed2 * 1.3) * 6
            end

            if v16 then
                v16.ImageTransparency = 1 - (1 - math.clamp(ImageTransparency + 0.08 + v28 * 0.08, 0, 1)) * v23
                v16.Size = UDim2.new(Size.X.Scale * (v28 * 0.04 + 1), 0, Size.Y.Scale * (v28 * 0.04 + 1), 0)
            end
        end)
        table.insert(p12.Cleanups, function() -- line: 229
            -- upvalues: p12 (copy), v17 (copy), t10 (copy)
            t10.HideAt = os.clock()

            if v17 then
                v17.Enabled = false
            end

            if p12.FishHere == t10 then
                p12.FishHere = nil
            end
        end)
    end
end

function t1.Stop(p14) -- line: 240
    for _, v32 in ipairs(p14.Cleanups) do
        v32()
    end

    p14.Cleanups = {}
end

function t1.ClearStep(p15) -- line: 247
    p15:Stop()
    p15:Clear()
end

function t1.PulseDialogOption(p16, p17, p18) -- line: 252
    -- upvalues: TweenService (copy), v1 (copy), LocalPlayer (copy)
    local v33 = p16.DialogPulses[p17]

    if v33 then
        if v33.Button.Parent then
            return
        end

        v33.Tween:Cancel()
        p16.DialogPulses[p17] = nil
    end

    for _, child in ipairs(LocalPlayer.PlayerGui:GetChildren()) do
        if child.Name == "Selection" and (child:IsA("BillboardGui") or child:IsA("ScreenGui")) then
            local Content = child:FindFirstChild("Content")

            for _, v34 in ipairs(Content and Content:GetChildren() or {}) do
                local v35 = v34:FindFirstChild("TextButton", true)

                if v34.Name ~= "Template" and v35 and v35:IsA("TextButton") then
                    local Text = v35.Text

                    if string.find(Text, "[" .. p18 .. "]", 1, true) or string.match(Text, "^%s*(.-)%s*$") == p18 then
                        local TextColor3 = v35.TextColor3
                        local tween = TweenService:Create(v35, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                            TextColor3 = v1
                        })

                        tween:Play()
                        p16.DialogPulses[p17] = {
                            Button = v35,
                            Tween = tween
                        }
                        table.insert(p16.Cleanups, function() -- line: 276
                            -- upvalues: p16 (copy), p17 (copy), v35 (copy), TextColor3 (copy), tween (copy)
                            local v38 = p16.DialogPulses[p17]

                            if v38 and v38.Button == v35 then
                                p16.DialogPulses[p17] = nil
                            end

                            tween:Cancel()

                            if v35.Parent then
                                v35.TextColor3 = TextColor3
                            end
                        end)

                        return
                    end
                end
            end
        end
    end
end

function t1.StopSellDecalPulse(p19) -- line: 293
    local SellDecalPulse = p19.SellDecalPulse

    if not SellDecalPulse then
        return
    end

    p19.SellDecalPulse = nil
    SellDecalPulse.Tween:Cancel()

    if SellDecalPulse.Decal.Parent then
        SellDecalPulse.Decal.Color3 = SellDecalPulse.Original
    end
end

function t1.PulseSellDecal(p20) -- line: 305
    -- upvalues: TweenService (copy), v2 (copy), worldHighlightTarget (copy)
    local SellDecalPulse = p20.SellDecalPulse

    if SellDecalPulse and SellDecalPulse.Decal.Parent then
        return
    end

    p20:StopSellDecalPulse()

    local Sell = worldHighlightTarget("Sell")
    local v39 = Sell and Sell:FindFirstChild("ShadowPart", true)
    local Decal = v39 and v39:FindFirstChildWhichIsA("Decal")

    if not Decal then
        return
    end

    local tween = TweenService:Create(Decal, TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Color3 = v2
    })

    tween:Play()
    p20.SellDecalPulse = {
        Decal = Decal,
        Tween = tween,
        Original = Decal.Color3
    }
    table.insert(p20.Cleanups, function() -- line: 324
        -- upvalues: p20 (copy)
        p20:StopSellDecalPulse()
    end)
end

function t1.Overlay(p21, p22, p23, p24) -- line: 329
    p21:Spotlight(p22, p23, {
        Arrow = true,
        Fit = true,
        DisplayOrder = p24
    })
end

function t1.Show(p25, p26) -- line: 333
    local v41 = p25.Steps[p26]

    if not v41 then
        p25.Current = nil
        p25:ClearStep()

        return
    end

    if p25.Current ~= v41 then
        if p25.Current then
            p25.Current.Active = false
        end

        p25:ClearStep()
        p25.Current = v41
        v41.Active = true
    end
end

function t1.OnCompleted(p27) -- line: 351
    if p27.Completed then
        return
    end

    p27.Completed = true
    p27.Events.Client("Tutorial"):Fire(true, 100)
    p27:ClearStep()
    task.spawn(function() -- line: 358
        -- upvalues: p27 (copy)
        p27:WaitForRodHype()
        p27:Celebrate("That's the basics, go fish!", 5)
        p27.Utils.Messaging.Confetti()
        p27.Modules.Sound.Play("Magical_Shield")
    end)
end

function t1.WaitForRodHype(_) -- line: 366
    -- upvalues: LocalPlayer (copy)
    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return
    end

    local v42 = os.clock() + 8

    task.wait(0.5)

    while PlayerGui:FindFirstChild("RodHype") and os.clock() < v42 do
        task.wait(0.1)
    end
end

function t1.Advance(p29) -- line: 378
    if p29.Advancing then
        return
    end

    p29.Advancing = true
    task.delay(0.5, function() -- line: 383
        -- upvalues: p29 (copy)
        if p29.Current then
            p29.Events.Client("Tutorial"):Fire(true, p29.Current.StepNumber + 1)
        end

        p29:ClearStep()
        p29.Advancing = false
    end)
end

function t1.NoteSale(p30) -- line: 392
    p30.Sales += 1
end

function t1.RequestStart(p31) -- line: 396
    -- upvalues: LocalPlayer (copy)
    if not p31.StartRequested then
        p31.IntroWaitBegan = p31.IntroWaitBegan or os.clock()

        if LocalPlayer:GetAttribute("IntroCameraDone") == true or os.clock() - p31.IntroWaitBegan > 20 then
            p31.StartDelayBegan = p31.StartDelayBegan or os.clock()

            if os.clock() - p31.StartDelayBegan >= 0.5 then
                p31.StartRequested = true
                p31.Events.Client("Tutorial"):Fire(true, 1)
            end
        end
    end
end

function t1.Active(p32, p33) -- line: 412
    local v43

    if p32.Steps ~= nil then
        v43 = not p32.Completed

        if v43 then
            v43 = p33.Tutorial ~= nil and p33.Tutorial < 100
        end
    else
        v43 = false
    end

    return v43
end

function t1.Update(p34, p35) -- line: 416
    -- upvalues: LocalPlayer (copy), worldHighlightTarget (copy)
    if os.clock() < p34.NextUpdate then
        return
    end

    p34.NextUpdate = os.clock() + 0.3

    if LocalPlayer:GetAttribute("LoadingScreenDone") ~= false then
        if p35.Tutorial == -1 then
            p34:RequestStart()
        else
            p34:Show(p35.Tutorial)

            local Current = p34.Current

            if Current then
                if Current.Update then
                    Current:Update()
                end

                if not Current.Done then
                    local Text, Text2, Text3 = Current:GetText()

                    p34:SetKeyBanner(Text, Text2, Text3, Current.StepNumber)

                    local v44 = Current.GetPosition and Current:GetPosition()

                    if v44 then
                        p34:PathTo("Tutorial", v44, true)
                    else
                        p34:ClearPath("Tutorial")
                    end

                    local v45 = Current.Highlight and Current:Highlight()

                    p34:Highlight(if v45 then worldHighlightTarget(v45) else nil)

                    if Current.Value >= Current.InitialValue and Current.Active then
                        Current.Done = true

                        if Current.StepNumber >= #p34.Steps then
                            p34:OnCompleted()
                        else
                            p34:Advance()
                        end
                    end
                end
            end
        end
    end
end

function t1.Add(p36, ...) -- line: 464
    for _, v46 in ipairs({ ... }) do
        v46.Value = 0
        table.insert(p36.Steps, v46)
        v46.StepNumber = #p36.Steps
    end
end

function t1.TotalCaught(p37) -- line: 472
    local n2 = 0

    for _, v47 in pairs((p37.PlayerData:Get().Index or {}).Fish or {}) do
        n2 += v47.Count or 0
    end

    return n2
end

function t1.CastSettled(p38) -- line: 480
    local ThrowCinematic = p38.Controllers.ThrowCinematic

    if not ThrowCinematic then
        return true
    end

    if ThrowCinematic.Active then
        return false
    end

    local v48 = ThrowCinematic.Sub and ThrowCinematic.Sub.ThrowCamera

    if v48 == nil then
        return true
    end

    return rawget(v48, "SavedCameraType") == nil
end

function t1.HookedSinceStep(p39, p40) -- line: 492
    local ThrowCinematic = p39.Controllers.ThrowCinematic
    local v49 = if ThrowCinematic then ThrowCinematic:CaughtFishCount() else 0

    if p40.Hooked == nil then
        p40.Hooked = 0
        p40.Seen = v49
    end

    if p40.Seen < v49 then
        p40.Hooked += v49 - p40.Seen
    end

    p40.Seen = v49

    return p40.Hooked
end

function t1.FirstRod(p41) -- line: 506
    local v50, v51

    for v52, v53 in pairs(p41.Content.Item.Rod.Items or {}) do
        local v54 = tonumber(v53.Price) or 0

        if v54 > 0 and (v50 == nil or v54 < v50) then
            v51 = v52
            v50 = v54
        end
    end

    return v50 or 500, v51
end

function t1.FirstRodPrice(p42) -- line: 518
    return (p42:FirstRod())
end

function t1.OpenPanel(_, p44) -- line: 523
    -- upvalues: LocalPlayer (copy)
    local Interfaces = LocalPlayer.PlayerGui:FindFirstChild("Interfaces")
    local v55 = Interfaces and Interfaces:FindFirstChild(p44)

    return if v55 and v55:IsA("GuiObject") and v55.Visible then v55 else nil
end

function t1.UpgradeCard(p45, p46) -- line: 532
    local Upgrades = p45:OpenPanel("Upgrades")
    local Content = Upgrades and Upgrades:FindFirstChild("Content")
    local v56 = Content and Content:FindFirstChild(p46)

    return if v56 and v56:IsA("GuiObject") then v56 else nil
end

function t1.RodShopRow(p47) -- line: 539
    local _, v57 = p47:FirstRod()
    local v58 = v57 and p47:OpenPanel("Rods")
    local Content = v58 and v58:FindFirstChild("Content")
    local ScrollingFrame = Content and Content:FindFirstChild("ScrollingFrame")
    local v59 = ScrollingFrame and ScrollingFrame:FindFirstChild(v57)

    if v59 and v59:IsA("GuiObject") then
        local Content2 = v59:FindFirstChild("Content")

        if not (Content2 and Content2:IsA("GuiObject")) then
            return v59
        end

        return Content2
    end

    return nil
end

function t1.Cash(p48) -- line: 552
    return p48.PlayerData:Get().Cash or 0
end

function t1.FishCount(p49) -- line: 556
    local n3 = 0

    for _, v60 in pairs(p49.PlayerData:Get().Inventory or {}) do
        if type(v60) == "table" and v60.Type == "Fish" then
            n3 += 1
        end
    end

    return n3
end

function t1.HoldingRod(_) -- line: 566
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character
    local Tool = Character and Character:FindFirstChildOfClass("Tool")

    return Tool ~= nil and Tool.Name:find("Rod", 1, true) ~= nil
end

function t1.HotbarRodSlot(_) -- line: 572
    -- upvalues: LocalPlayer (copy)
    local HUD = LocalPlayer.PlayerGui:FindFirstChild("HUD")
    local Footer = HUD and HUD:FindFirstChild("Footer")
    local v61 = Footer and Footer:FindFirstChild("Hotbar")

    v61 = v61 and v61.Visible and v61:FindFirstChild("Rod")

    return if v61 and v61:IsA("GuiObject") then v61 else nil
end

function t1.OverlayRodSlot(p52, p53, p54) -- line: 580
    if p52:HoldingRod() or p52:AnyInterfaceOpen() then
        if p53 then
            p53.UnequippedAt = nil
        end

        p52:ClearSpotlight()
    else
        if p53 and p54 then
            p53.UnequippedAt = p53.UnequippedAt or os.clock()

            if os.clock() - p53.UnequippedAt < p54 then
                p52:ClearSpotlight()

                return
            end
        end

        p52:Overlay("HotbarRod", function() -- line: 595
            -- upvalues: p52 (copy)
            return p52:HotbarRodSlot()
        end)
    end
end

function t1.PurchaseStep(p55, p56) -- line: 600
    -- upvalues: MoneyLib (copy), formatNumber (copy), money (copy), worldPositionOf (copy), interactable (copy), worldHighlightTarget (copy)
    return {
        InitialValue = 1,
        GetText = function(p57) -- GetText | line: 603
            -- upvalues: p55 (copy), p56 (copy), MoneyLib (copy), formatNumber (copy), money (copy)
            local v62 = p56.Price()

            if not (p55:Cash() < v62 and p57.Value < 1) then
                return p56.BuyText
            end

            local format = string.format
            local v63 = "$" .. MoneyLib.DealWithPoints((math.floor(v62)))
            local v64 = string.format("<font color=\"%s\">%s</font>", "#78EB78", v63)
            local format2 = string.format
            local v66 = math.min(p55:Cash(), v62)

            return format("Save up %s (%s)", v64, money(format2("$%s/$%s", MoneyLib.DealWithPoints((math.floor(v66))), formatNumber(v62))))
        end,
        GetPosition = function(p58) -- GetPosition | line: 614
            -- upvalues: p55 (copy), p56 (copy), worldPositionOf (copy), interactable (copy), worldHighlightTarget (copy)
            if p55:Cash() < p56.Price() and p58.Value < 1 then
                return nil
            end

            local v67 = worldHighlightTarget(p56.Interactable)
            local v68 = v67 and v67:FindFirstChild("BeamAnchor", true)

            return (if not (v68 and v68:IsA("Attachment")) then nil else v68.WorldCFrame.Position) or worldPositionOf(interactable(p56.Interactable))
        end,
        Highlight = function(p59) -- Highlight | line: 620
            -- upvalues: p55 (copy), p56 (copy)
            return if not (p55:Cash() < p56.Price()) or not (p59.Value < 1) then p56.Interactable else nil
        end,
        Update = p56.Update
    }
end

function t1.BuildSteps(p60) -- line: 630
    -- upvalues: t2 (copy), LocalPlayer (copy), action (copy), money (copy), worldPositionOf (copy), interactable (copy), worldHighlightTarget (copy), pierPosition (copy), onScreen (copy)
    p60:Add({
        InitialValue = 1,
        GetText = function() -- GetText | line: 634
            -- upvalues: action (copy)
            return string.format("Head to the %s", action("Pier"))
        end,
        GetPosition = function() -- GetPosition | line: 637
            -- upvalues: pierPosition (copy)
            return (pierPosition())
        end,
        Update = function(p61) -- Update | line: 640
            -- upvalues: p60 (copy)
            p60:ShowFishHere()
            p61.Value = p60.Controllers.Fishing.CanThrow and 1 or 0
        end
    }, {
        InitialValue = 1,
        GetText = function() -- GetText | line: 647
            -- upvalues: p60 (copy), t2 (copy), action (copy)
            if not p60:HoldingRod() then
                return string.format("Equip your %s", action("Rod"))
            end

            local v69 = t2[p60.Modules.Interaction.Device:Get()]

            if v69 then
                return string.format("<font color=\"%s\">%s</font>", "#FFC800", "Hold"), v69, string.format("to charge, %s to cast", action("let go"))
            end

            return string.format("%s to charge, %s to cast", string.format("<font color=\"%s\">%s</font>", "#FFC800", "Hold"), action("let go"))
        end,
        Update = function(p62) -- Update | line: 657
            -- upvalues: p60 (copy)
            p60:OverlayRodSlot()

            if p60:HoldingRod() and not p62.EquipReported then
                p62.EquipReported = true
                p60.Events.Client("Tutorial"):Fire(true, "EquippedRod")
            end

            local ThrowId = p60.Controllers.ThrowCinematic.ThrowId

            if ThrowId ~= nil and ThrowId ~= p62.SeenThrowId then
                p62.SeenThrowId = ThrowId
                p62.Value = 1
            end
        end
    }, {
        InitialValue = 1,
        GetText = function() -- GetText | line: 673
            -- upvalues: action (copy)
            return string.format("Catch fish as your %s floats %s", string.format("<font color=\"%s\">%s</font>", "#FFC800", "bait"), action("UP"))
        end,
        Update = function(p63) -- Update | line: 676
            -- upvalues: p60 (copy)
            if p60:TotalCaught() < 1 then
                return
            end

            local ThrowCinematic = p60.Controllers.ThrowCinematic
            local v70 = ThrowCinematic and ThrowCinematic.ThrowId

            if p63.CatchThrowId == nil then
                p63.CatchThrowId = v70 or false
            end

            if p60:CastSettled() or v70 ~= p63.CatchThrowId then
                p63.Value = 1
            end
        end
    }, {
        InitialValue = 1,
        GetText = function() -- GetText | line: 692
            return string.format("Sell your fish to the <font color=\"%s\">Merchant</font>", "#FF5050")
        end,
        GetPosition = function() -- GetPosition | line: 695
            -- upvalues: worldPositionOf (copy), interactable (copy), worldHighlightTarget (copy)
            local Sell = worldHighlightTarget("Sell")
            local v71 = Sell and Sell:FindFirstChild("BeamAnchor", true)

            return (if not (v71 and v71:IsA("Attachment")) then nil else v71.WorldCFrame.Position) or worldPositionOf(interactable("NPC_Sell", "Tutorial"))
        end,
        Highlight = function() -- Highlight | line: 698
            return "Sell"
        end,
        Update = function(p64) -- Update | line: 701
            -- upvalues: p60 (copy), LocalPlayer (copy), worldPositionOf (copy), interactable (copy), onScreen (copy)
            p60:PulseDialogOption("SellAll", "Sell All Fish")
            p60:PulseSellDecal()
            p60:Overlay("SellAll", function() -- line: 704
                -- upvalues: p60 (copy), onScreen (copy)
                local SellAll = p60.DialogPulses.SellAll
                local v72 = SellAll and SellAll.Button

                return if v72 and v72.Parent and onScreen(v72) then v72 else nil
            end, 21)

            if not p64.MerchantReported then
                local v73 = worldPositionOf(interactable("NPC_Sell", "Tutorial"))
                local Character = LocalPlayer.Character
                local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

                if v73 and HumanoidRootPart and (HumanoidRootPart.Position - v73).Magnitude <= 25 then
                    p64.MerchantReported = true
                    p60.Events.Client("Tutorial"):Fire(true, "ReachedMerchant")
                end
            end

            if not p64.DialogReported then
                local SellAll = p60.DialogPulses.SellAll

                if SellAll and SellAll.Button.Parent then
                    p64.DialogReported = true
                    p60.Events.Client("Tutorial"):Fire(true, "OpenedSellDialog")
                end
            end

            local elapsed = os.clock()
            local v74 = p60:FishCount()
            local v75 = p60:Cash()

            if p64.BaseSales == nil then
                p64.BaseSales = p60.Sales
                p64.LastFish = v74
                p64.LastCash = v75
            end

            if v74 < p64.LastFish then
                p64.FishLeftAt = elapsed
            end

            if p64.LastCash < v75 then
                p64.CashRoseAt = elapsed
            end

            p64.LastFish = v74
            p64.LastCash = v75

            local v76 = p64.FishLeftAt ~= nil and p64.CashRoseAt ~= nil and math.abs(p64.FishLeftAt - p64.CashRoseAt) <= 3

            p64.Value = (p60.Sales > p64.BaseSales or v76) and 1 or 0
        end
    }, p60:PurchaseStep({
        Interactable = "Upgrades",
        Price = function() -- Price | line: 747
            -- upvalues: p60 (copy)
            return p60.Config.UpgradesConfig.GetPrice("Strength", 0)
        end,
        BuyText = string.format("Upgrade your %s", action("Strength")),
        Update = function(p65) -- Update | line: 752
            -- upvalues: p60 (copy)
            local v78 = p60.PlayerData:Get()

            p65.Value = (v78.Upgrades and v78.Upgrades.Strength or 0) >= 1 and 1 or 0

            if p65.Active and p65.Value < 1 and p60:Cash() >= p60.Config.UpgradesConfig.GetPrice("Strength", 0) then
                p60:Overlay("StrengthCard", function() -- line: 756
                    -- upvalues: p60 (copy)
                    return p60:UpgradeCard("Strength")
                end)
            else
                p60:ClearSpotlight()
            end
        end
    }), {
        InitialValue = 3,
        GetText = function(p66) -- GetText | line: 766
            -- upvalues: p60 (copy), action (copy), money (copy)
            if p60:HoldingRod() then
                return string.format("Catch %s more fish (%s)", string.format("<font color=\"%s\">%s</font>", "#FFC800", "3"), money(string.format("%d/3", (math.min(p66.Value, 3)))))
            end

            return string.format("Equip your %s", action("Rod"))
        end,
        GetPosition = function() -- GetPosition | line: 772
            -- upvalues: pierPosition (copy)
            return (pierPosition())
        end,
        Update = function(p67) -- Update | line: 775
            -- upvalues: p60 (copy)
            p60:OverlayRodSlot(p67, 5)
            p67.Value = p60:HookedSinceStep(p67)
        end
    }, p60:PurchaseStep({
        Interactable = "Rods",
        Price = function() -- Price | line: 781
            -- upvalues: p60 (copy)
            return p60:FirstRodPrice()
        end,
        BuyText = string.format("Buy your first %s", action("Rod")),
        Update = function(p68) -- Update | line: 786
            -- upvalues: p60 (copy)
            local n4 = 0

            for _ in pairs(p60.PlayerData:Get().Rods or {}) do
                n4 += 1
            end

            p68.Value = n4 >= 2 and 1 or 0

            if not (p68.Value < 1 and p60:Cash() >= p60:FirstRodPrice()) then
                p60:ClearSpotlight()
            else
                p60:Overlay("RodRow", function() -- line: 793
                    -- upvalues: p60 (copy)
                    return p60:RodShopRow()
                end)
            end
        end
    }))
end

function t1.Init(p69) -- line: 804
    p69.Steps = {}
    p69.Current = nil
    p69.Cleanups = {}
    p69.DialogPulses = {}
    p69.SellDecalPulse = nil
    p69.FishHere = nil
    p69.Completed = false
    p69.Advancing = false
    p69.StartRequested = false
    p69.IntroWaitBegan = nil
    p69.StartDelayBegan = nil
    p69.Sales = 0
    p69.NextUpdate = 0
    p69:BuildSteps()

    local v81 = p69.PlayerData:Get()

    if v81 and v81.Tutorial and v81.Tutorial > #p69.Steps then
        p69.Completed = true
    end

    for _, v82 in ipairs({ "Tutorial", "Index", "Inventory", "Cash", "Upgrades", "Rods" }) do
        p69.PlayerData:OnUpdate(v82, function() -- line: 827
            -- upvalues: p69 (copy)
            p69.NextUpdate = 0
        end)
    end
end

return t1
