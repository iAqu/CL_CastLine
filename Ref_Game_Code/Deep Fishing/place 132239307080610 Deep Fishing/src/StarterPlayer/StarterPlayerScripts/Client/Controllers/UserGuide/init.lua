-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ConsoleIcons = require(ReplicatedStorage.Shared.Utils.Text.ConsoleIcons)
local StrokeSize = require(ReplicatedStorage.Shared.Utils.Text.StrokeSize)
local t1 = {
    SubModules = script:GetChildren()
}
local t2 = {
    "Tutorial",
    "Ice",
    "Pond",
    "Offline",
    "Upgrades",
    "MutationScroll",
    "BigMouth"
}
local v1 = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
local v2 = Color3.fromRGB(255, 200, 0)
local v3 = Color3.fromRGB(255, 200, 0)
local LocalPlayer = Players.LocalPlayer
local t3 = {
    TypeToken = 0,
    MeasureToken = 0,
    Widths = { 0, 0 }
}
local t4 = {}
local t5 = {}
local t6, t7, v4, v5
local t8 = {}
local t9 = {}
local t10 = {}
local v6 = false

local function positionOf(p1) -- line: 81
    if p1:IsA("Attachment") then
        return p1.WorldPosition
    end

    if p1:IsA("BasePart") then
        return p1.Position
    end

    return if p1:IsA("Model") then p1:GetPivot().Position else nil
end

local function resetBanner() -- line: 94
    -- upvalues: t3 (copy)
    t3.Owner = nil
    t3.LastText = nil
    t3.Step = nil
    t3.CelebrateUntil = nil
    t3.HideAt = nil
    t3.TypeToken += 1

    if t3.Text then
        t3.Text.MaxVisibleGraphemes = -1
        t3.After.MaxVisibleGraphemes = -1
        t3.KeyScale.Scale = 1
    end
end

local function applyBannerAlpha() -- line: 108
    -- upvalues: t3 (copy)
    local Alpha = t3.Alpha

    if t3.AppliedAlpha == Alpha then
        return
    end

    t3.AppliedAlpha = Alpha
    t3.Text.TextTransparency = Alpha
    t3.After.TextTransparency = Alpha
    t3.Key.ImageTransparency = Alpha

    for _, v7 in ipairs(t3.Strokes) do
        v7.Transparency = Alpha
    end

    if t3.Shadow then
        t3.Shadow.ImageTransparency = t3.ShadowBase + (1 - t3.ShadowBase) * Alpha
    end

    t3.Frame.Visible = Alpha < 1
end

local function fadeOut(p2, p3) -- line: 126
    -- upvalues: TweenService (copy)
    TweenService:Create(p2, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), p3):Play()
end

local function fadePath(p4) -- line: 130
    -- upvalues: TweenService (copy)
    local Beam = p4.Beam
    local v8 = Beam and Beam.Transparency
    local NumberValue = Instance.new("NumberValue")

    NumberValue.Changed:Connect(function(p5) -- line: 134
        -- upvalues: Beam (copy), v8 (copy)
        if not (Beam and Beam.Parent) then
            return
        end

        local t11 = {}

        for _, v9 in ipairs(v8.Keypoints) do
            table.insert(t11, NumberSequenceKeypoint.new(v9.Time, v9.Value + (1 - v9.Value) * p5, v9.Envelope))
        end

        Beam.Transparency = NumberSequence.new(t11)
    end)

    local t12 = {
        Value = 1
    }

    TweenService:Create(NumberValue, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), t12):Play()

    for _, v11 in ipairs(p4.Labels) do
        local t13 = {
            TextTransparency = 1
        }

        TweenService:Create(v11, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), t13):Play()
    end

    for _, v12 in ipairs(p4.Strokes) do
        local t14 = {
            Transparency = 1
        }

        TweenService:Create(v12, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), t14):Play()
    end

    task.delay(0.25, function() -- line: 151
        -- upvalues: p4 (copy), NumberValue (copy)
        NumberValue:Destroy()

        for _, v13 in ipairs(p4.Instances) do
            v13:Destroy()
        end
    end)
end

local function removeHighlight() -- line: 159
    -- upvalues: TweenService (copy), t7 (ref)
    if not t7 then
        return
    end

    if t7.Tween then
        t7.Tween:Cancel()
    end

    local Instance = t7.Instance

    t7 = nil

    local t15 = {
        FillTransparency = 1,
        OutlineTransparency = 1
    }

    TweenService:Create(Instance, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), t15):Play()
    task.delay(0.25, function() -- line: 169
        -- upvalues: Instance (copy)
        Instance:Destroy()
    end)
end

local function measure(p6) -- line: 174
    -- upvalues: TextService (copy)
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams")

    GetTextBoundsParams.Text = p6.ContentText
    GetTextBoundsParams.Font = p6.FontFace
    GetTextBoundsParams.Size = 100
    GetTextBoundsParams.Width = 1E+05

    local GetTextBoundsAsync = TextService.GetTextBoundsAsync
    local ok, result = pcall(GetTextBoundsAsync, TextService, GetTextBoundsParams)

    if ok then
        return result.X
    end

    return 0
end

local function keyImage(p7) -- line: 184
    -- upvalues: ConsoleIcons (copy)
    if p7.EnumType == Enum.KeyCode and (string.find(p7.Name, "^Button") or string.find(p7.Name, "^DPad")) then
        return ConsoleIcons.Get(p7)
    end

    if p7 == Enum.UserInputType.MouseButton1 then
        return "rbxassetid://117130848379703"
    end

    return "rbxasset://textures/ui/GuiImagePlaceholder.png"
end

local function sameTarget(p8, p9) -- line: 194
    if typeof(p8) ~= "Vector3" or typeof(p9) ~= "Vector3" then
        return p8 == p9
    end

    return (p8 - p9).Magnitude < 0.5
end

function t1.Action(_, p11) -- line: 201
    return string.format("<font color=\"%s\">%s</font>", "#FFC800", p11)
end

function t1.Complete(p12) -- line: 205
    -- upvalues: v5 (ref)
    p12:Clear()
    p12:Celebrate("Guide complete!", 5)
    p12.Modules.Sound.Play("Magical_Shield")
    p12:ReportGuide(v5, "Done")
end

function t1.LessonDone(_, p14, p15) -- line: 212
    local v15 = p14.Quests and p14.Quests.Line
    local v16 = v15 and v15[p15]

    if type(v16) == "table" then
        return v16.Done == true
    end

    return false
end

function t1.ReportGuide(p16, p17, p18) -- line: 218
    -- upvalues: t8 (copy)
    if p17 then
        local v17 = p17 .. ":" .. p18

        if not t8[v17] then
            t8[v17] = true
            p16.Events.Client("GuideOutcome"):Fire(true, p17, p18)
        end
    end
end

function t1.RequestGuide(p19, p20) -- line: 230
    -- upvalues: v6 (ref)
    v6 = p20
    p19:RepaintGo()
end

function t1.EndRequest(p21, p22) -- line: 235
    -- upvalues: v6 (ref)
    if v6 == p22 then
        v6 = false
        p21:RepaintGo()
    end
end

function t1.IsRequested(_, p24) -- line: 243
    -- upvalues: v6 (ref)
    return v6 == p24
end

function t1.RepaintGo(p25) -- line: 247
    local Quests = rawget(p25.Controllers, "Quests")

    if Quests then
        Quests:PaintGoLabels()
    end
end

function t1.AnyInterfaceOpen(_) -- line: 254
    -- upvalues: LocalPlayer (copy)
    local Interfaces = LocalPlayer.PlayerGui:FindFirstChild("Interfaces")

    for _, v18 in ipairs(Interfaces and Interfaces:GetChildren() or {}) do
        if v18:IsA("GuiObject") and v18.Visible then
            return true
        end
    end

    return false
end

function t1.HeldItem(_, p28) -- line: 264
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character
    local Tool = Character and Character:FindFirstChildOfClass("Tool")

    return Tool and p28.Inventory and p28.Inventory[Tool.Name]
end

function t1.TeleportButton(p29) -- line: 270
    local Header = p29.UI:Get("Header")

    for _, v19 in ipairs(Header and Header.Bars or {}) do
        local Teleport = v19.Content:FindFirstChild("Teleport")

        if v19.Frame.Visible and Teleport and Teleport:IsA("GuiObject") then
            return Teleport
        end
    end

    return nil
end

function t1.HotbarChild(_, p31) -- line: 281
    -- upvalues: LocalPlayer (copy)
    local HUD = LocalPlayer.PlayerGui:FindFirstChild("HUD")
    local Footer = HUD and HUD:FindFirstChild("Footer")
    local Hotbar = Footer and Footer:FindFirstChild("Hotbar")

    if Hotbar and Hotbar:IsA("GuiObject") and Hotbar.Visible then
        local v20 = Hotbar:FindFirstChild(p31)

        return if v20 and v20:IsA("GuiObject") and v20.Visible then v20 else nil
    end

    return nil
end

function t1.RevealCard(_, p33, p34, p35) -- line: 292
    if p33.Tab ~= "Fish" then
        p33:SetTab("Fish")
    end

    task.delay(0.1, function() -- line: 296
        -- upvalues: p34 (copy), p35 (copy)
        local v21 = table.find(p34.Order or {}, p35)

        if not (v21 and p34.StepY and p34.Cols and p34.WindowHeight) then
            return
        end

        local Grid = p34.Grid
        local v22 = (v21 - 1) // p34.Cols
        local v24 = math.max(Grid.AbsoluteCanvasSize.Y - Grid.AbsoluteWindowSize.Y, 0)
        local v25 = v22 * p34.StepY - (p34.WindowHeight - p34.StepY) / 2

        Grid.CanvasPosition = Vector2.new(Grid.CanvasPosition.X, (math.clamp(v25, 0, v24)))
    end)
end

function t1.BagCloseButton(_) -- line: 309
    -- upvalues: LocalPlayer (copy)
    local Interfaces = LocalPlayer.PlayerGui:FindFirstChild("Interfaces")
    local Inventory = Interfaces and Interfaces:FindFirstChild("Inventory")
    local Header = Inventory and Inventory:FindFirstChild("Header")
    local Close = Header and Header:FindFirstChild("Close")
    local CloseButton = Close and Close:FindFirstChild("CloseButton")

    return if CloseButton and CloseButton:IsA("GuiObject") then CloseButton else nil
end

function t1.SlotsFull(p37, p38, p39) -- line: 318
    local v26 = p38.EquippedFish or {}

    if not p39 or v26[p39] then
        return false
    end

    local n1 = 0

    for _ in pairs(v26) do
        n1 += 1
    end

    return p37.Config.EquippedFishConfig.Max <= n1
end

function t1.SpareFish(p40, p41) -- line: 330
    -- upvalues: LocalPlayer (copy)
    local n2 = 1e999
    local v27

    for v28 in pairs(p41.EquippedFish or {}) do
        local v29 = p41.Inventory and p41.Inventory[v28]
        local v30 = type(v29) == "table" and p40.Services.Item:GetSellValue(LocalPlayer, v29) or 0

        if v30 < n2 then
            n2 = v30
            v27 = v28
        end
    end

    return v27
end

function t1.FishTarget(p42, p43, p44) -- line: 342
    -- upvalues: t10 (copy)
    local Inventory = p42.UI:Get("Inventory")
    local v31 = Inventory ~= nil and Inventory.Shown

    if v31 and p42:SlotsFull(p43, p44) then
        t10[p42] = nil

        local Fish = Inventory.Tabs.Fish

        if Inventory.Tab ~= "Fish" then
            Inventory:SetTab("Fish")
        end

        local v32 = p42:SpareFish(p43)

        return "FishUnequip" .. tostring(v32), function() -- line: 352
            -- upvalues: Fish (copy), v32 (copy)
            local v33 = v32 and Fish.Slots[v32]

            return if v33 and v33.Visible then v33 else nil
        end
    end

    if (p43.EquippedFish or {})[p44] then
        if v31 then
            return "FishBagClose", function() -- line: 359
                -- upvalues: p42 (copy)
                return p42:BagCloseButton()
            end
        end

        return "FishSlot" .. p44, function() -- line: 363
            -- upvalues: p42 (copy), p44 (copy)
            return p42:HotbarChild(p44)
        end
    end

    if v31 then
        local Fish = Inventory.Tabs.Fish

        if t10[p42] ~= p44 then
            t10[p42] = p44
            p42:RevealCard(Inventory, Fish, p44)
        end

        return "FishCard" .. p44, function() -- line: 379
            -- upvalues: p44 (copy), Fish (copy)
            local v34 = Fish.CardOf[p44]

            return if v34 and v34.Button.Visible then v34.Button else nil
        end
    end

    t10[p42] = nil

    return "FishItems", function() -- line: 370
        -- upvalues: p42 (copy)
        return p42:HotbarChild("Inventory")
    end
end

function t1.SpotlightFish(p45, p46, p47) -- line: 385
    if p47 then
        local v35, v36 = p45:FishTarget(p46, p47)

        p45:Spotlight(v35, v36, {
            Arrow = true,
            Fit = true
        })
    else
        p45:ClearSpotlight()
    end
end

function t1.WatchPrompt(p48, p49) -- line: 394
    -- upvalues: t9 (copy)
    local v37 = t9[p48]

    if v37 and v37.Prompt == p49 then
        return v37
    end

    if v37 then
        for _, v38 in ipairs(v37.Connections) do
            v38:Disconnect()
        end
    end

    local t16 = {
        Visible = false,
        Near = false,
        Prompt = p49,
        Connections = {}
    }

    t9[p48] = t16

    if p49 then
        table.insert(t16.Connections, p49.PromptShown:Connect(function() -- line: 407
            -- upvalues: t16 (copy)
            t16.Visible = true
        end))
        table.insert(t16.Connections, p49.PromptHidden:Connect(function() -- line: 410
            -- upvalues: t16 (copy)
            t16.Visible = false
        end))
    end

    return t16
end

function t1.AtPrompt(p50, p51) -- line: 417
    -- upvalues: LocalPlayer (copy)
    local v41 = p50:WatchPrompt(p51)

    if p51 then
        local Character = LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local v42 = p51:IsDescendantOf(workspace)

        if v42 then
            v42 = p51.Parent

            if v42 then
                local Parent = p51.Parent

                v42 = if Parent:IsA("Attachment") then Parent.WorldPosition
                    elseif Parent:IsA("BasePart") then Parent.Position
                    elseif Parent:IsA("Model") then Parent:GetPivot().Position
                    else nil
            end
        end

        if HumanoidRootPart and v42 then
            local Magnitude = (HumanoidRootPart.Position - v42).Magnitude

            if p51.MaxActivationDistance + 3 < Magnitude then
                v41.Visible = false
                v41.Near = false
            elseif v41.Visible or Magnitude <= p51.MaxActivationDistance then
                v41.Near = true
            end

            return v41.Near
        end

        v41.Visible = false
        v41.Near = false
    end

    return false
end

function t1.PromptBanner(p52, p53, p54, p55) -- line: 440
    local v43 = p52.Modules.Interaction.Device:Get()

    if v43 == "Mobile" then
        p52:SetBanner("Tap to " .. p54, p55)
    else
        p52:SetKeyBanner("Press", if v43 == "Console" then p53.GamepadKeyCode else p53.KeyboardKeyCode, "to " .. p54, p55)
    end
end

function t1.EnsureBanner(_) -- line: 450
    -- upvalues: LocalPlayer (copy), t3 (copy)
    if t3.Frame and t3.Frame.Parent then
        return t3.Text ~= nil
    end

    local UserGuide = LocalPlayer.PlayerGui:FindFirstChild("UserGuide")
    local UserGuide2 = UserGuide and UserGuide:FindFirstChild("UserGuide")

    if UserGuide2 then
        local Line = UserGuide2:FindFirstChild("Line")

        if Line then
            local v44 = if not Line:FindFirstChild("TextBefore") then "TextBefore"
                elseif not Line:FindFirstChild("TextAfter") then "TextAfter"
                elseif not Line:FindFirstChild("Key") then "Key"
                else nil

            if v44 then
                warn(string.format("user_guide_banner_part_missing: UserGuide.UserGuide.Line.%s", v44))

                return false
            end

            t3.Frame = UserGuide2
            UserGuide2.Visible = false
            t3.Screen = UserGuide
            t3.Line = Line
            t3.Layout = Line:FindFirstChildOfClass("UIListLayout")
            t3.Fit = Line:FindFirstChild("Fit")
            t3.Text = Line:FindFirstChild("TextBefore")
            t3.Key = Line:FindFirstChild("Key")
            t3.KeyScale = t3.Key:FindFirstChildOfClass("UIScale")
            t3.After = Line:FindFirstChild("TextAfter")
            t3.Shadow = UserGuide2:FindFirstChild("Shadow")
            t3.ShadowSize = t3.Shadow and t3.Shadow.Size
            t3.ShadowTarget = nil
            t3.ShadowBase = t3.Shadow and t3.Shadow.ImageTransparency or 0
            t3.Strokes = {}

            for _, v45 in ipairs({
                    t3.Text,
                    t3.After
                }) do
                local UIStroke = v45 and v45:FindFirstChildOfClass("UIStroke")

                if UIStroke then
                    table.insert(t3.Strokes, UIStroke)
                end
            end

            t3.Alpha = 1
            t3.AppliedAlpha = nil
            t3.Scale = UserGuide2:FindFirstChildOfClass("UIScale")

            if not t3.Scale then
                t3.Scale = Instance.new("UIScale")
                t3.Scale.Parent = UserGuide2
            end

            return true
        end

        warn("user_guide_banner_line_missing: UserGuide.UserGuide.Line")
    end

    return false
end

function t1.TypeLabel(p57, p58, p59) -- line: 507
    -- upvalues: t3 (copy)
    local v46 = utf8.len(p58.ContentText) or #p58.ContentText
    local n3 = 0

    while true do
        if n3 < v46 then
            task.wait(0.025)

            if t3.TypeToken ~= p59 then
                break
            end

            local v47 = n3 + 1

            p58.MaxVisibleGraphemes = v47

            if v47 % 3 == 0 then
                p57.Modules.Sound.PlayRandomFromSoundGroup("Typing")
            end

            n3 = v47
            continue
        end

        p58.MaxVisibleGraphemes = -1

        return true
    end

    return false
end

function t1.TypeBanner(p60) -- line: 525
    -- upvalues: TweenService (copy), t3 (copy)
    t3.TypeToken += 1

    local TypeToken = t3.TypeToken

    t3.Text.MaxVisibleGraphemes = 0
    t3.After.MaxVisibleGraphemes = 0
    t3.KeyScale.Scale = 0
    task.spawn(function() -- line: 531
        -- upvalues: p60 (copy), TypeToken (copy), TweenService (copy), t3 (copy)
        if p60:TypeLabel(t3.Text, TypeToken) then
            if t3.Key.Visible then
                TweenService:Create(t3.KeyScale, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Scale = 1
                }):Play()
            end

            if t3.After.Visible then
                p60:TypeLabel(t3.After, TypeToken)
            end
        end
    end)
end

function t1.PunchBanner(_) -- line: 548
    -- upvalues: TweenService (copy), t3 (copy)
    t3.TypeToken += 1
    t3.Text.MaxVisibleGraphemes = -1
    t3.After.MaxVisibleGraphemes = -1
    t3.KeyScale.Scale = 1

    if t3.PunchTween then
        t3.PunchTween:Cancel()
    end

    t3.Scale.Scale = 1.08
    t3.PunchTween = TweenService:Create(t3.Scale, TweenInfo.new(0.12, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Scale = 1
    })
    t3.PunchTween:Play()
end

function t1.SetBanner(p62, p63, p64, p65) -- line: 565
    p62:SetKeyBanner(p63, nil, nil, p64, p65)
end

function t1.SetKeyBanner(p66, p67, p68, p69, p70, p71) -- line: 569
    -- upvalues: TextService (copy), t3 (copy), keyImage (copy)
    if not (p66:EnsureBanner() and (not t3.CelebrateUntil or t3.Owner == p66)) then
        return
    end

    t3.Owner = p66

    local v48 = string.format("%s|%s|%s", p67, tostring(p68), p69 or "")

    if v48 == t3.LastText and p70 == t3.Step then
        return
    end

    local v49 = p70 ~= t3.Step

    t3.Step = p70
    t3.LastText = v48
    t3.HideAt = if p71 then os.clock() + 4 else nil
    t3.Text.Text = p67
    t3.Key.Visible = p68 ~= nil

    if p68 then
        t3.Key.Image = keyImage(p68)
    end

    t3.After.Visible = p69 ~= nil
    t3.After.Text = p69 or ""
    t3.MeasureToken += 1

    local MeasureToken = t3.MeasureToken

    task.spawn(function() -- line: 595
        -- upvalues: p69 (copy), MeasureToken (copy), TextService (copy), t3 (copy)
        local Text = t3.Text
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams")

        GetTextBoundsParams.Text = Text.ContentText
        GetTextBoundsParams.Font = Text.FontFace
        GetTextBoundsParams.Size = 100
        GetTextBoundsParams.Width = 1E+05

        local GetTextBoundsAsync = TextService.GetTextBoundsAsync
        local ok, result = pcall(GetTextBoundsAsync, TextService, GetTextBoundsParams)
        local v51 = if ok then result.X else 0
        local v52 = 0

        if p69 then
            local After = t3.After
            local GetTextBoundsParams = Instance.new("GetTextBoundsParams")

            GetTextBoundsParams.Text = After.ContentText
            GetTextBoundsParams.Font = After.FontFace
            GetTextBoundsParams.Size = 100
            GetTextBoundsParams.Width = 1E+05

            local GetTextBoundsAsync = TextService.GetTextBoundsAsync
            local ok, result = pcall(GetTextBoundsAsync, TextService, GetTextBoundsParams)

            v52 = if ok then result.X else 0
        end

        local t17 = {
            v51,
            v52
        }

        if t3.MeasureToken == MeasureToken then
            t3.Widths = t17
        end
    end)

    if v49 then
        p66:TypeBanner()
    else
        p66:PunchBanner()
    end
end

function t1.Tip(p72, p73) -- line: 610
    -- upvalues: t3 (copy)
    if not t3.CelebrateUntil then
        t3.LastText = nil
        p72:SetBanner(p73, "Tip", true)
    end
end

function t1.HideBanner(p74) -- line: 618
    -- upvalues: t3 (copy)
    if t3.Owner ~= p74 or t3.CelebrateUntil then
        return
    end

    t3.Owner = nil
    t3.LastText = nil
    t3.Step = nil
    t3.CelebrateUntil = nil
    t3.HideAt = nil
    t3.TypeToken += 1

    if t3.Text then
        t3.Text.MaxVisibleGraphemes = -1
        t3.After.MaxVisibleGraphemes = -1
        t3.KeyScale.Scale = 1
    end
end

function t1.Celebrate(p75, p76, p77) -- line: 625
    -- upvalues: t3 (copy)
    p75:SetBanner(p76, "Celebrate")

    if t3.Owner == p75 then
        t3.CelebrateUntil = os.clock() + p77
    end
end

function t1.UpdateLayout(_) -- line: 632
    -- upvalues: TweenService (copy), t3 (copy)
    local AbsoluteSize = t3.Screen.AbsoluteSize
    local Size = t3.Frame.Size
    local Size2 = t3.Line.Size
    local v54 = math.floor(AbsoluteSize.Y * Size.Y.Scale * Size2.Y.Scale)
    local v55 = AbsoluteSize.X * Size.X.Scale * Size2.X.Scale

    t3.Text.TextSize = v54
    t3.After.TextSize = v54

    local v56 = t3.Widths[1] * v54 / 100
    local v57 = 1

    if t3.Key.Visible then
        v56 += v54 * 0.8
        v57 = 1 + 1
    end

    if t3.After.Visible then
        v56 += t3.Widths[2] * v54 / 100
        v57 += 1
    end

    local v58 = v56 + t3.Layout.Padding.Offset * (v57 - 1)
    local Fit = t3.Fit
    local v59 = if v55 < v58 then v55 / v58 else 1

    if math.abs(Fit.Scale - v59) > 0.001 then
        Fit.Scale = v59
    end

    local Shadow = t3.Shadow

    if Shadow and t3.ShadowSize then
        local v62 = math.max(v58 * Fit.Scale + 80, 80)

        if not (t3.ShadowTarget and math.abs(t3.ShadowTarget - v62) < 4) then
            t3.ShadowTarget = v62
            TweenService:Create(Shadow, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, v62, t3.ShadowSize.Y.Scale, t3.ShadowSize.Y.Offset)
            }):Play()
        end
    end
end

function t1.UpdateBanner(p79, p80) -- line: 673
    -- upvalues: t3 (copy), applyBannerAlpha (copy)
    if not p79:EnsureBanner() then
        return
    end

    if t3.CelebrateUntil and os.clock() >= t3.CelebrateUntil then
        t3.Owner = nil
        t3.LastText = nil
        t3.Step = nil
        t3.CelebrateUntil = nil
        t3.HideAt = nil
        t3.TypeToken += 1

        if t3.Text then
            t3.Text.MaxVisibleGraphemes = -1
            t3.After.MaxVisibleGraphemes = -1
            t3.KeyScale.Scale = 1
        end
    end

    local v65

    if t3.LastText ~= nil then
        v65 = not (t3.HideAt and os.clock() >= t3.HideAt)

        if v65 then
            v65 = t3.CelebrateUntil ~= nil or not p79:AnyInterfaceOpen()
        end
    else
        v65 = false
    end

    local v66 = p80 / 0.25

    t3.Alpha = if v65 then math.max(t3.Alpha - v66, 0) else math.min(t3.Alpha + v66, 1)
    applyBannerAlpha()

    if t3.Frame.Visible then
        p79:UpdateLayout()
    end
end

function t1.BeamTemplate(p81) -- line: 691
    local Tutorial = p81.Modules.World.PrefabFolder.Get("Tutorial")
    local Beam = Tutorial and Tutorial:FindFirstChild("Beam")

    if Beam and Beam:IsA("Beam") then
        return Beam
    end

    warn("user_guide_beam_missing: Prefabs.Assets.Tutorial.Beam")

    return nil
end

function t1.BeamArrow(_, p83, p84) -- line: 701
    -- upvalues: TweenService (copy), StrokeSize (copy), v1 (copy), v2 (copy)
    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "UserGuideArrow"
    BillboardGui.Adornee = p84
    BillboardGui.Size = UDim2.fromScale(4, 4)
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 3, 0)
    BillboardGui.AlwaysOnTop = false
    BillboardGui.Parent = p83.Attachment
    table.insert(p83.Instances, BillboardGui)

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Text = "V"
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = v2
    TextLabel.FontFace = Font.fromEnum(Enum.Font.FredokaOne)
    TextLabel.Parent = BillboardGui

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = Color3.new(0, 0, 0)
    StrokeSize.Apply(UIStroke, 3)
    UIStroke.Parent = TextLabel
    table.insert(p83.Labels, TextLabel)
    table.insert(p83.Strokes, UIStroke)

    local tween = TweenService:Create(BillboardGui, v1, {
        StudsOffsetWorldSpace = Vector3.new(0, 1.5, 0)
    })

    tween:Play()
    table.insert(p83.Tweens, tween)
end

function t1.PathTo(p85, p86, p87, p88, p89) -- line: 732
    -- upvalues: LocalPlayer (copy), t4 (copy)
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v70 = t4[p86]

    if v70 then
        local Target = v70.Target

        if (if typeof(Target) == "Vector3" and typeof(p87) == "Vector3" then (Target - p87).Magnitude < 0.5 else Target == p87) and v70.Character == Character and v70.Attachment.Parent then
            v70.Owner = p85

            return
        end
    end

    p85:ClearPath(p86)

    local v71 = p85:BeamTemplate()

    if not (HumanoidRootPart and v71) then
        return
    end

    local v72 = if p89 then Vector3.new(0, 1.5, 0) else Vector3.new(0, 0, 0)
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "UserGuide_" .. p86
    Attachment.Position = v72
    Attachment.Parent = HumanoidRootPart

    local t18 = {
        Owner = p85,
        Target = p87,
        Character = Character,
        Attachment = Attachment,
        Instances = { Attachment },
        Tweens = {},
        Labels = {},
        Strokes = {}
    }

    t4[p86] = t18

    local Part, Attachment2

    if typeof(p87) == "Vector3" then
        Part = Instance.new("Part")
        Part.Name = "UserGuideGPS"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Transparency = 1
        Part.Size = Vector3.new(1, 1, 1)
        Part.Position = p87 + v72
        Part.Parent = workspace
        table.insert(t18.Instances, Part)
        Attachment2 = Instance.new("Attachment")
        Attachment2.Parent = Part
    elseif p89 and p87.Parent and p87.Parent:IsA("BasePart") then
        Part = Instance.new("Attachment")
        Attachment2 = Part
        Part.Name = "UserGuideLift"
        Part.Parent = p87.Parent
        Part.WorldPosition = p87.WorldPosition + v72
        table.insert(t18.Instances, Part)
    else
        Part = p87
        Attachment2 = p87
    end

    local clone = v71:Clone()

    clone.Attachment0 = Attachment2
    clone.Attachment1 = Attachment
    clone.Enabled = true
    clone.Parent = Attachment
    t18.Beam = clone

    if p88 then
        p85:BeamArrow(t18, Part)
    end
end

function t1.ClearPath(_, p91) -- line: 805
    -- upvalues: t4 (copy), fadePath (copy)
    local v73 = t4[p91]

    if not v73 then
        return
    end

    t4[p91] = nil

    for _, v74 in ipairs(v73.Tweens) do
        v74:Cancel()
    end

    fadePath(v73)
end

function t1.HasPath(_, p93) -- line: 817
    -- upvalues: t4 (copy)
    local v75 = t4[p93]

    return v75 ~= nil and v75.Attachment.Parent ~= nil
end

function t1.PathVisible(_, p95, p96) -- line: 822
    -- upvalues: t4 (copy)
    local v76 = t4[p95]

    if v76 then
        v76.Beam.Enabled = p96
    end
end

function t1.Pulse(p97, p98, p99) -- line: 829
    -- upvalues: TweenService (copy), StrokeSize (copy), v3 (copy), t5 (copy)
    local v77 = t5[p98]

    if v77 and v77.Host.Parent then
        v77.Owner = p97

        return
    end

    local v78 = p99()

    if v78 then
        p97:StopPulse(p98)

        local Frame = Instance.new("Frame")

        Frame.Name = "UserGuidePulse"
        Frame.BackgroundTransparency = 1
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.Position = UDim2.fromScale(0.5, 0.5)
        Frame.Size = UDim2.new(1, 16, 1, 16)
        Frame.ZIndex = 0
        Frame.Parent = v78

        local v80 = math.max(StrokeSize.ScreenPixels(1), 1)
        local UIStroke = Instance.new("UIStroke")

        UIStroke.Color = v3
        UIStroke.Thickness = v80 * 3
        UIStroke.Parent = Frame

        local tween = TweenService:Create(UIStroke, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            Thickness = v80 * 6
        })

        tween:Play()
        t5[p98] = {
            Owner = p97,
            Host = Frame,
            Tween = tween
        }
    end
end

function t1.StopPulse(_, p101) -- line: 865
    -- upvalues: TweenService (copy), t5 (copy)
    local v81 = t5[p101]

    if not v81 then
        return
    end

    t5[p101] = nil
    v81.Tween:Cancel()

    local Host = v81.Host
    local UIStroke = Host:FindFirstChildOfClass("UIStroke")

    if UIStroke then
        local t19 = {
            Transparency = 1
        }

        TweenService:Create(UIStroke, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), t19):Play()
    end

    task.delay(0.25, function() -- line: 877
        -- upvalues: Host (copy)
        Host:Destroy()
    end)
end

function t1.Spotlight(p102, p103, p104, p105) -- line: 882
    -- upvalues: t6 (ref)
    if not t6 or t6.Key ~= p103 then
        t6 = {
            Owner = p102,
            Key = p103
        }
        p102.Modules.UI.Spotlight:Track({
            Target = p104,
            Arrow = p105.Arrow,
            ArrowSide = p105.ArrowSide,
            Fit = p105.Fit,
            DisplayOrder = p105.DisplayOrder
        })
    else
        t6.Owner = p102
    end
end

function t1.ClearSpotlight(p106, p107) -- line: 897
    -- upvalues: t6 (ref), t10 (copy)
    t10[p106] = nil

    if t6 and t6.Owner == p106 then
        t6 = nil
        p106.Modules.UI.Spotlight:Hide(p107 or 0.25)
    end
end

function t1.StartHighlightPulse(_) -- line: 906
    -- upvalues: TweenService (copy), t7 (ref)
    t7.Instance.FillTransparency = 1
    t7.Tween = TweenService:Create(t7.Instance, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        FillTransparency = 0.5
    })
    t7.Tween:Play()
end

function t1.Highlight(p109, p110) -- line: 916
    -- upvalues: t7 (ref), removeHighlight (copy)
    if t7 and t7.Target == p110 then
        t7.Owner = p109

        return
    end

    removeHighlight()

    if p110 and (p110:IsA("Model") or p110:IsA("BasePart")) then
        local Highlight = Instance.new("Highlight")

        Highlight.Name = "UserGuideHighlight"
        Highlight.Adornee = p110
        Highlight.FillColor = Color3.new(1, 1, 1)
        Highlight.OutlineColor = Color3.new(1, 1, 1)
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
        Highlight.FillTransparency = 1
        Highlight.Parent = p110
        t7 = {
            Near = false,
            Owner = p109,
            Target = p110,
            Instance = Highlight
        }
        p109:StartHighlightPulse()
    end
end

function t1.ClearHighlight(p111) -- line: 939
    -- upvalues: t7 (ref), removeHighlight (copy)
    if t7 and t7.Owner == p111 then
        removeHighlight()
    end
end

function t1.UpdateHighlight(p112) -- line: 945
    -- upvalues: TweenService (copy), LocalPlayer (copy), t7 (ref), removeHighlight (copy)
    if t7 then
        if t7.Target.Parent then
            local Character = LocalPlayer.Character
            local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
            local Target = t7.Target
            local v82 = if Target:IsA("Attachment") then Target.WorldPosition
                elseif Target:IsA("BasePart") then Target.Position
                elseif Target:IsA("Model") then Target:GetPivot().Position
                else nil

            if HumanoidRootPart and v82 then
                local v83 = (HumanoidRootPart.Position - v82).Magnitude <= 25

                if v83 ~= t7.Near then
                    t7.Near = v83

                    if t7.Tween then
                        t7.Tween:Cancel()
                        t7.Tween = nil
                    end

                    if v83 then
                        TweenService:Create(t7.Instance, TweenInfo.new(0.3), {
                            FillTransparency = 1
                        }):Play()
                    else
                        p112:StartHighlightPulse()
                    end
                end
            end
        else
            removeHighlight()
        end
    end
end

function t1.Clear(p113) -- line: 976
    -- upvalues: t4 (copy), t5 (copy), t9 (copy)
    for v84, v85 in pairs(t4) do
        if v85.Owner == p113 then
            p113:ClearPath(v84)
        end
    end

    for v86, v87 in pairs(t5) do
        if v87.Owner == p113 then
            p113:StopPulse(v86)
        end
    end

    local v88 = t9[p113]

    if v88 then
        t9[p113] = nil

        for _, v89 in ipairs(v88.Connections) do
            v89:Disconnect()
        end
    end

    p113:ClearSpotlight()
    p113:ClearHighlight()
    p113:HideBanner()
end

function t1.Tick(p114, p115) -- line: 999
    -- upvalues: t2 (copy), v4 (ref), v5 (ref)
    local v90 = p114.PlayerData:Get()

    if not v90 then
        return
    end

    local v91, v92

    for _, v93 in ipairs(t2) do
        v91 = rawget(p114, v93)

        if v91 and v91:Active(v90) then
            v92 = v93
            break
        end

        v91 = nil
        v92 = nil
    end

    if v91 ~= v4 then
        if v4 then
            local Stop = rawget(v4, "Stop")

            if Stop then
                Stop(v4)
            end

            v4:Clear()
        end

        v4 = v91
        v5 = v92
        p114:ReportGuide(v92, "Shown")
    end

    if v91 then
        v91:Update(v90)
    end

    p114:UpdateBanner(p115)
    p114:UpdateHighlight()
end

function t1.Init(p116) -- line: 1035
    -- upvalues: RunService (copy)
    p116:InitSubModules()
    RunService.Heartbeat:Connect(function(p117) -- line: 1037
        -- upvalues: p116 (copy)
        p116:Tick(p117)
    end)
end

return t1
