-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StrokeSize = require(ReplicatedStorage.Shared.Utils.Text.StrokeSize)
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ConsoleIcons = require(ReplicatedStorage.Shared.Utils.Text.ConsoleIcons)
local LocalPlayer = Players.LocalPlayer
local t1 = {}
local v1 = Color3.fromRGB(0, 255, 0)
local v2 = Color3.fromRGB(255, 200, 0)
local v3 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v4 = TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
local v5 = TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local v6 = Color3.fromRGB(255, 70, 70)
local t2 = {
    Fish = true,
    Item = true
}
local t3 = {
    Rod = Enum.KeyCode.ButtonL2,
    Inventory = Enum.KeyCode.ButtonL3
}
local t4 = {
    [Enum.UserInputType.MouseButton1] = true,
    [Enum.UserInputType.Touch] = true
}
local t5 = {}

t5[Enum.UserInputType["Gamepad" .. 1]] = true
t5[Enum.UserInputType["Gamepad" .. 2]] = true
t5[Enum.UserInputType["Gamepad" .. 3]] = true
t5[Enum.UserInputType["Gamepad" .. 4]] = true
t5[Enum.UserInputType["Gamepad" .. 5]] = true
t5[Enum.UserInputType["Gamepad" .. 6]] = true
t5[Enum.UserInputType["Gamepad" .. 7]] = true
t5[Enum.UserInputType["Gamepad" .. 8]] = true

local function scaled(p1, p2) -- line: 88
    return UDim2.new(p1.X.Scale * p2, p1.X.Offset * p2, p1.Y.Scale * p2, p1.Y.Offset * p2)
end

local function newSpring(p3, p4, p5, p6) -- line: 92
    return {
        Velocity = 0,
        Value = p3,
        Target = p3,
        Omega = 6.283185307179586 / p4,
        Zeta = math.clamp(p5, 0.05, 1),
        Epsilon = p6
    }
end

local function snap(p7, p8) -- line: 104
    p7.Value = p8
    p7.Target = p8
    p7.Velocity = 0
end

local function stepSpring(p9, p10) -- line: 110
    local v7 = p9.Value - p9.Target
    local Velocity, Omega, Zeta = p9.Velocity, p9.Omega, p9.Zeta
    local v8, v9

    if Zeta >= 1 then
        local v11 = math.exp(-Omega * p10)
        local v12 = Velocity + Omega * v7

        v8 = (v7 + v12 * p10) * v11
        v9 = (Velocity - Omega * v12 * p10) * v11
    else
        local v14 = Omega * math.sqrt(1 - Zeta * Zeta)
        local v16 = math.exp(-Zeta * Omega * p10)
        local v18 = math.cos(v14 * p10)
        local v20 = math.sin(v14 * p10)

        v8 = v16 * (v7 * v18 + (Velocity + Zeta * Omega * v7) / v14 * v20)
        v9 = v16 * (Velocity * v18 - (v7 * Omega * Omega + Zeta * Omega * Velocity) / v14 * v20)
    end

    if not (math.abs(v8) < p9.Epsilon and math.abs(v9) < p9.Epsilon * Omega) then
        p9.Value = p9.Target + v8
        p9.Velocity = v9

        return false
    end

    p9.Value = p9.Target
    p9.Velocity = 0

    return true
end

local function escape(p11) -- line: 132
    local v21 = string.gsub(p11, "&", "&amp;")
    local v22 = string.gsub(v21, "<", "&lt;")

    return (string.gsub(v22, ">", "&gt;"))
end

local function addWords(p12, p13) -- line: 139
    for match in string.gmatch(p13, "%S+") do
        local t6 = {
            Plain = match
        }
        local v23 = string.gsub(match, "&", "&amp;")
        local v24 = string.gsub(v23, "<", "&lt;")

        t6.Rich = string.gsub(v24, ">", "&gt;")
        table.insert(p12, t6)
    end

    return p12
end

local function join(p14, p15, p16, p17, p18) -- line: 146
    local t7 = {}

    for i = p15, p16 do
        table.insert(t7, p14[i][p17])
    end

    return table.concat(t7, p18)
end

local function isSlotFrame(p19) -- line: 154
    local GuiObject

    if p19 ~= nil then
        GuiObject = p19:IsA("GuiObject")

        if GuiObject then
            GuiObject = p19:FindFirstChild("Content") ~= nil and p19.Content:IsA("GuiButton")
        end
    else
        GuiObject = false
    end

    return GuiObject
end

function t1.Setup(p20, p21, p22) -- line: 159
    -- upvalues: ContextActionService (copy), GuiService (copy), RunService (copy), UserInputService (copy), LocalPlayer (copy), t4 (copy)
    p20.Core = p22
    p20.Bar = p21
    p20.BarHome = p21.Position
    p20.Fixed = p22.Config.HotbarConfig.Fixed
    p20.FixedSet = {}

    for _, v26 in ipairs(p20.Fixed) do
        p20.FixedSet[v26] = true
    end

    p20.Slots = {}
    p20.Keys = {}
    p20.Removing = {}
    p20.InfoCache = {}
    p20.TextBoundsCache = {}
    p20.Moving = {}
    p20.Shown = nil
    p20.Dropped = nil
    p20.Collapsed = nil

    local UIListLayout = p21:FindFirstChildOfClass("UIListLayout")

    p20.Gap = if UIListLayout then UIListLayout.Padding.Scale else 0.02
    p20.AnchorY = 1

    if not UIListLayout or UIListLayout.VerticalAlignment ~= Enum.VerticalAlignment.Center then
        if UIListLayout and UIListLayout.VerticalAlignment == Enum.VerticalAlignment.Top then
            p20.AnchorY = 0
        end
    else
        p20.AnchorY = 0.5
    end

    if UIListLayout then
        UIListLayout:Destroy()
    end

    p21.Active = false

    local v28 = p21:WaitForChild("Template", 10)
    local v29 = false

    if v28 then
        local GuiObject

        if v28 ~= nil then
            GuiObject = v28:IsA("GuiObject")

            if GuiObject then
                GuiObject = v28:FindFirstChild("Content") ~= nil and v28.Content:IsA("GuiButton")
            end
        else
            GuiObject = false
        end

        v29 = not GuiObject
    end

    if v29 then
        v28 = nil
        warn("[Hotbar] HUD.Footer.Hotbar.Template has no Content button -- fish and items get no slots")
    elseif not v28 then
        warn("[Hotbar] HUD.Footer.Hotbar.Template never arrived -- fish and items get no slots")
    end

    if v28 then
        v28.Visible = false
    end

    p20.Template = v28

    local v30 = v28 or p21:FindFirstChild("Rod")

    p20.SlotSize = if v30 then v30.Size else UDim2.fromScale(0.13, 0.9375)
    p20.CurrentSize = p20.SlotSize
    p20.Factor = nil

    for _, v32 in ipairs(p20.Fixed) do
        local v33 = p21:FindFirstChild(v32)
        local GuiObject

        if v33 ~= nil then
            GuiObject = v33:IsA("GuiObject")

            if GuiObject then
                GuiObject = v33:FindFirstChild("Content") ~= nil and v33.Content:IsA("GuiButton")
            end
        else
            GuiObject = false
        end

        if GuiObject then
            p20:MakeSlot(v32, v32, v33, nil)
        else
            warn(string.format("[Hotbar] HUD.Footer.Hotbar.%s missing (or has no Content button) -- that entry is left off the bar", v32))
        end
    end

    local TutorialHide = p22.Controllers.Hud.TutorialHide

    if TutorialHide then
        TutorialHide.Changed.Event:Connect(function() -- line: 218
            -- upvalues: p20 (copy)
            p20:Render()
        end)
    end

    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "HotbarDragLayer"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true

    local ScreenGui2 = p21:FindFirstAncestorOfClass("ScreenGui")

    if ScreenGui2 then
        ScreenGui.ScreenInsets = ScreenGui2.ScreenInsets
    end

    ScreenGui.DisplayOrder = 1000
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    p20.DragLayer = ScreenGui
    UserInputService.InputChanged:Connect(function(p23) -- line: 235
        -- upvalues: p20 (copy)
        if p23.UserInputType == Enum.UserInputType.MouseMovement then
            p20:UpdateHover()
        end

        if p20.PadCursor and p23.KeyCode == Enum.KeyCode.Thumbstick1 and p23.Position.Magnitude > 0.5 then
            p20.StickCancelledKey = p20.PadCursor.Key
            p20:SetPadCursor(nil)
        end

        p20:OnPointerMoved(p23)
    end)
    UserInputService.InputEnded:Connect(function(p24) -- line: 246
        -- upvalues: p20 (copy), t4 (copy)
        if t4[p24.UserInputType] then
            p20.PointerUpAt = os.clock()
        end

        p20:OnPointerUp(p24)
    end)
    UserInputService.InputBegan:Connect(function(p25) -- line: 252
        -- upvalues: p20 (copy), t4 (copy)
        if t4[p25.UserInputType] then
            p20.PointerDownAt = os.clock()
        end

        if p25.KeyCode == Enum.KeyCode.ButtonX then
            p20:RemoveSelected()
        end
    end)
    ContextActionService:BindActionAtPriority("HotbarPadPress", function(_, p27) -- line: 260
        -- upvalues: p20 (copy)
        if p27 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass
        end

        local v34 = p20:SelectedSlot() or p20:CursorSlot()

        if not v34 then
            return Enum.ContextActionResult.Pass
        end

        p20:SetPadCursor(nil)
        p20:PadPress(v34)

        return Enum.ContextActionResult.Sink
    end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.ButtonA)
    RunService.Heartbeat:Connect(function() -- line: 272
        -- upvalues: p20 (copy)
        p20:CheckStuckDrag()
        p20:UpdateHover()
    end)
    UserInputService.LastInputTypeChanged:Connect(function() -- line: 276
        -- upvalues: p20 (copy)
        p20:UpdateHover()
    end)
    GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(function() -- line: 279
        -- upvalues: p20 (copy)
        p20:UpdateHover()
    end)
    UserInputService.WindowFocusReleased:Connect(function() -- line: 282
        -- upvalues: p20 (copy)
        p20:CancelDrag()
    end)
    GuiService.MenuOpened:Connect(function() -- line: 285
        -- upvalues: p20 (copy)
        p20:CancelDrag()
    end)
    p21:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 288
        -- upvalues: p20 (copy)
        for _, v35 in pairs(p20.Slots) do
            p20:FitName(v35)
        end
    end)
end

function t1.ToScreen(_, p29) -- line: 295
    -- upvalues: GuiService (copy)
    local GuiInset = GuiService:GetGuiInset()

    return Vector2.new(p29.X + GuiInset.X, p29.Y + GuiInset.Y)
end

function t1.Info(p30, p31, p32) -- line: 300
    local v36 = p31 .. "|" .. p32
    local v37 = p30.InfoCache[v36]

    if v37 == nil then
        local Category = p30.Content.Item:GetCategory(p31)

        v37 = Category and Category:Get(p32, true) or false
        p30.InfoCache[v36] = v37
    end

    return v37 or nil
end

function t1.Wake(p33, p34) -- line: 312
    -- upvalues: RunService (copy)
    p33.Moving[p34] = true

    if not p33.StepConnection then
        p33.StepConnection = RunService.RenderStepped:Connect(function(p35) -- line: 315
            -- upvalues: p33 (copy)
            p33:Step(p35)
        end)
    end
end

function t1.Step(p36, p37) -- line: 321
    -- upvalues: stepSpring (copy)
    local t8 = {}

    for v39 in pairs(p36.Moving) do
        if v39.Before then
            v39.Before()
        end

        local v40 = not v39.Hold

        for _, v41 in pairs(v39.Springs) do
            if not stepSpring(v41, p37) then
                v40 = false
            end
        end

        v39.Apply()

        if v40 then
            table.insert(t8, v39)
        end
    end

    for _, v42 in ipairs(t8) do
        p36.Moving[v42] = nil

        if v42.Settled then
            v42.Settled()
        end
    end

    if next(p36.Moving) == nil and p36.StepConnection then
        p36.StepConnection:Disconnect()
        p36.StepConnection = nil
    end
end

function t1.TweenOn(_, p39, p40, p41, p42, p43) -- line: 350
    -- upvalues: TweenService (copy)
    local v43 = p39.Tweens[p40]

    if v43 then
        v43:Cancel()
    end

    local tween = TweenService:Create(p41, p42, p43)

    p39.Tweens[p40] = tween
    tween:Play()

    return tween
end

function t1.MakeSlot(p44, p45, p46, p47, p48) -- line: 362
    local Content = p47:FindFirstChild("Content")
    local UIStroke = Content:FindFirstChildOfClass("UIStroke")
    local Number = Content:FindFirstChild("Number")
    local t9 = {
        Locked = false,
        Held = false,
        Hover = false,
        MouseIn = false,
        Key = p45,
        Kind = p46,
        GUID = p48,
        Frame = p47,
        Trigger = Content,
        Content = Content,
        ContentPosition = Content.Position,
        ContentSize = Content.Size,
        Stroke = UIStroke,
        StrokeColor = UIStroke and UIStroke.Color,
        StrokeThickness = UIStroke and UIStroke.Thickness,
        Icon = Content:FindFirstChild("Icon"),
        NameLabel = Content:FindFirstChild("ItemName"),
        Weight = Content:FindFirstChild("Weight"),
        Number = Number,
        NumberLabel = Number and Number:FindFirstChildWhichIsA("TextLabel"),
        Padlock = Content:FindFirstChild("Locked"),
        Tweens = {}
    }

    p47.AnchorPoint = Vector2.new(0.5, p44.AnchorY)
    p47.Active = false

    for _, descendant in ipairs(p47:GetDescendants()) do
        if descendant:IsA("GuiObject") and descendant ~= Content then
            descendant.Active = false
        end
    end

    Content.Active = true
    Content.Interactable = true
    t9.X = {
        Value = 0.5,
        Target = 0.5,
        Velocity = 0,
        Omega = 15.707963267948966,
        Zeta = 0.75,
        Epsilon = 1E-04
    }
    t9.Width = {
        Value = 1,
        Target = 1,
        Velocity = 0,
        Omega = 15.707963267948966,
        Zeta = 0.75,
        Epsilon = 1E-04
    }
    t9.Motion = {
        Springs = {
            t9.X,
            t9.Width
        },
        Apply = function() -- Apply | line: 405
            -- upvalues: p44 (copy), t9 (copy)
            p44:ApplyFrame(t9)
        end
    }
    t9.Lift = {
        Value = 0,
        Target = 0,
        Velocity = 0,
        Omega = 22.439947525641376,
        Zeta = 0.6,
        Epsilon = 2E-04
    }
    t9.Scale = {
        Value = 1,
        Target = 1,
        Velocity = 0,
        Omega = 19.634954084936208,
        Zeta = 0.55,
        Epsilon = 0.001
    }
    t9.Body = {
        Springs = {
            t9.Lift,
            t9.Scale
        },
        Apply = function() -- Apply | line: 413
            -- upvalues: p44 (copy), t9 (copy)
            p44:ApplyContent(t9)
        end
    }
    p44:ApplyContent(t9)
    Content.InputBegan:Connect(function(p49) -- line: 419
        -- upvalues: p44 (copy), t9 (copy)
        p44:OnPointerDown(t9, p49)
    end)
    Content.MouseEnter:Connect(function() -- line: 422
        -- upvalues: p44 (copy), t9 (copy)
        t9.MouseIn = true
        p44:UpdateHover()
    end)
    Content.MouseLeave:Connect(function() -- line: 426
        -- upvalues: p44 (copy), t9 (copy)
        t9.MouseIn = false
        p44:UpdateHover()
    end)
    Content.Activated:Connect(function() -- line: 430
        -- upvalues: p44 (copy), t9 (copy)
        local v44 = p44.PointerDownAt or 0
        local v45 = p44.PointerUpAt or 0

        if not (v45 < v44 or os.clock() - v45 < 0.2) then
            p44:PadPress(t9)
        end
    end)
    p44.Slots[p45] = t9

    return t9
end

function t1.Wanted(p50, p51) -- line: 442
    -- upvalues: LocalPlayer (copy)
    local Inventory = p51.Inventory
    local Backpack = p50.Services.Backpack
    local t12 = {}

    for v46, v47 in ipairs(p50.Fixed) do
        if p50.Slots[v47] and not p50:TutorialHidden(p50.Slots[v47].Frame) then
            table.insert(t12, {
                Group = 1,
                Key = v47,
                Kind = v47,
                Default = v46
            })
        end
    end

    local elapsed = os.clock()

    local function live(p52) -- line: 453
        -- upvalues: p50 (copy), Inventory (copy), Backpack (copy), elapsed (copy), LocalPlayer (copy)
        local v48 = p50.Removing[p52]

        if v48 and elapsed - v48 < 2 then
            return false
        end

        local v49 = Inventory[p52]

        if type(v49) == "table" and type(v49.Name) == "string" then
            return not Backpack:HasHideTag(LocalPlayer, v49, Inventory)
        end

        return false
    end

    local v50 = p51.EquippedFish or {}

    for v51, v52 in pairs(v50) do
        if type(v52) == "number" then
            local v53 = p50.Removing[v51]

            if not v53 or not (elapsed - v53 < 2) then
                local v54 = Inventory[v51]

                if type(v54) == "table" and type(v54.Name) == "string" and not Backpack:HasHideTag(LocalPlayer, v54, Inventory) and Inventory[v51].Type == "Fish" then
                    table.insert(t12, {
                        Kind = "Fish",
                        Group = 2,
                        Key = v51,
                        GUID = v51,
                        Default = v52
                    })
                end
            end
        end
    end

    local t15 = {}

    for v55, v56 in pairs(p51.HotbarItems or {}) do
        if type(v56) == "number" and v50[v55] == nil then
            local v57 = p50.Removing[v55]

            if not v57 or not (elapsed - v57 < 2) then
                local v58 = Inventory[v55]

                if type(v58) == "table" and type(v58.Name) == "string" and not Backpack:HasHideTag(LocalPlayer, v58, Inventory) then
                    table.insert(t15, {
                        Kind = "Item",
                        Group = 3,
                        Key = v55,
                        GUID = v55,
                        Default = v56
                    })
                end
            end
        end
    end

    table.sort(t15, function(p53, p54) -- line: 475
        return p53.Default > p54.Default
    end)

    for i = 1, math.min(#t15, p50.Config.HotbarConfig.ItemsMax) do
        table.insert(t12, t15[i])
    end

    local LocalOrder = p50.LocalOrder or p51.HotbarOrder or {}

    table.sort(t12, function(p55, p56) -- line: 483
        -- upvalues: LocalOrder (copy)
        if p55.Group == 1 ~= (p56.Group == 1) then
            return p55.Group == 1
        end

        if p55.Group ~= 1 then
            local v61 = LocalOrder[p55.Key]
            local v62 = LocalOrder[p56.Key]

            if v61 and v62 and v61 ~= v62 then
                return v61 < v62
            end

            if v61 ~= nil ~= (v62 ~= nil) then
                return v61 ~= nil
            end

            if p55.Group ~= p56.Group then
                return p55.Group < p56.Group
            end

            if p55.Default == p56.Default then
                return p55.Key < p56.Key
            end
        end

        return p55.Default < p56.Default
    end)

    return t12
end

function t1.TutorialHidden(p57, p58) -- line: 508
    local TutorialHide = p57.Controllers.Hud.TutorialHide

    return TutorialHide ~= nil and (TutorialHide:Hides(p58))
end

function t1.Render(p59) -- line: 513
    local v64 = p59.PlayerData:Get()
    local v65 = if v64 then type(v64.Inventory) == "table" else nil

    if v64 and v65 then
        local v66 = p59:Wanted(v64)
        local t17 = {}
        local t18 = {}
        local t19 = {}

        for _, v67 in ipairs(v66) do
            local v68 = p59.Slots[v67.Key]

            if v68 then
                t18[v67.Key] = true
                table.insert(t17, v67.Key)
                v68.Kind = v67.Kind

                if p59.FixedSet[v67.Key] and not v68.Frame.Visible then
                    v68.Frame.Visible = true
                    t19[v68] = true
                end

                p59:Paint(v68, v64)
            elseif p59.Template then
                t18[v67.Key] = true
                table.insert(t17, v67.Key)

                local clone = p59.Template:Clone()

                clone.Name = v67.Key
                clone.Visible = true
                v68 = p59:MakeSlot(v67.Key, v67.Kind, clone, v67.GUID)
                clone.Parent = p59.Bar
                t19[v68] = true
                v68.Kind = v67.Kind

                if p59.FixedSet[v67.Key] and not v68.Frame.Visible then
                    v68.Frame.Visible = true
                    t19[v68] = true
                end

                p59:Paint(v68, v64)
            end
        end

        for v69, v70 in pairs(p59.Slots) do
            if not t18[v69] then
                if p59.FixedSet[v69] then
                    v70.Frame.Visible = false
                else
                    p59:Discard(v70)
                end
            end
        end

        local Drag = p59.Drag

        if Drag and Drag.Active then
            local v71 = #t17 == #p59.Keys

            for _, v72 in ipairs(p59.Keys) do
                v71 = v71 and t18[v72] == true
            end

            if v71 then
                p59.Keys = p59.Keys
            else
                p59:CancelDrag()
                p59.Keys = t17
            end
        else
            p59.Keys = t17
        end

        p59:Layout(true)

        for v73 in pairs(t19) do
            p59:PopIn(v73)
        end

        p59:PaintHeld()
    end
end

function t1.Paint(p60, p61, p62) -- line: 577
    -- upvalues: t2 (copy), addWords (copy)
    if p61.Kind == "Rod" then
        local v74 = p62.RodEquipped or "Wooden Rod"
        local Shown = p60.Content.Item.Skin:GetShown(p62)
        local v75 = v74 .. "|" .. tostring(Shown)

        if p61.Painted ~= v75 then
            p61.Painted = v75

            local v76 = p60:Info("Rod", v74)
            local v77 = if Shown then p60:Info("Skin", Shown) else nil

            if not Shown or not v77 then
                v77 = v76
            end

            local t20 = {}
            local UIName = if v76 then v76.UIName else nil

            if v76 and UIName then
                v74 = UIName
            end

            p60:SetName(p61, (addWords(t20, v74)))

            if p61.Icon then
                local Icon = p61.Icon

                if v77 then
                    Icon.Image = p60.Content.Images:Icon(v77, p61.Icon)
                else
                    Icon.Image = ""
                end
            end
        end
    elseif t2[p61.Kind] then
        local v78 = p62.Inventory[p61.GUID]

        if type(v78) == "table" then
            local v79 = p60.Modules.Items.ItemDataToText.GetMutation(v78)
            local Amount = v78.Data and v78.Data.Amount or 1
            local v80 = v78.Data and v78.Data.Size
            local v81 = p60.Modules.Items.Lock.IsLocked(v78)
            local Key = p60.Content.Item.Key
            local v82 = v78.Type == "Key" and Key.IsEnchanted(v78.Name, p62)
            local v83 = p60.Modules.Items.ItemDataToText.GetMidas(v78)
            local v84 = p60.Services.Backpack:IsRelicUsed(v78)
            local v85 = p60.Modules.Items.ItemDataToText.IsBandaged(v78)
            local v86 = string.format("%s|%s|%s|%s|%s|%s|%s|%s|%s|%s", v78.Type, v78.Name, tostring(v79), tostring(v80), tostring(Amount), tostring(v81), tostring(v82), tostring(v83), tostring(v84), (tostring(v85)))

            if p61.Painted ~= v86 then
                p61.Painted = v86

                if p61.Padlock then
                    p61.Padlock.Visible = v81
                end

                local v87 = p60:Info(v78.Type, v78.Name)
                local v88 = v87 and v87.Rarity

                if p61.Locked ~= v81 or p61.Rarity ~= v88 then
                    p61.Locked = v81
                    p61.Rarity = v88
                    p60:PaintStroke(p61)
                end

                local UIName = v87 and v87.UIName or v78.Name
                local t21 = {}

                if v85 then
                    local BANDAGED_TAG = p60.Modules.Items.ItemDataToText.BANDAGED_TAG
                    local t22 = {
                        Plain = BANDAGED_TAG
                    }
                    local format = string.format
                    local v89 = p60.Modules.Items.ItemDataToText.BANDAGED_COLOR:ToHex()
                    local v90 = string.gsub(BANDAGED_TAG, "&", "&amp;")
                    local v91 = string.gsub(v90, "<", "&lt;")

                    t22.Rich = format("<font color=\"#%s\">%s</font>", v89, (string.gsub(v91, ">", "&gt;")))
                    table.insert(t21, t22)
                end

                if v83 then
                    local MIDAS_TAG = p60.Modules.Items.ItemDataToText.MIDAS_TAG
                    local t23 = {
                        Plain = MIDAS_TAG
                    }
                    local format = string.format
                    local v92 = p60.Modules.Items.ItemDataToText.MIDAS_COLOR:ToHex()
                    local v93 = string.gsub(MIDAS_TAG, "&", "&amp;")
                    local v94 = string.gsub(v93, "<", "&lt;")

                    t23.Rich = format("<font color=\"#%s\">%s</font>", v92, (string.gsub(v94, ">", "&gt;")))
                    table.insert(t21, t23)
                end

                if v79 then
                    local v95 = p60.Config.MutationConfig.Get(v79)
                    local v96 = string.gsub(v79, "&", "&amp;")
                    local v97 = string.gsub(v96, "<", "&lt;")
                    local v98 = string.gsub(v97, ">", "&gt;")

                    if v95 and v95.SurfaceColor then
                        v98 = string.format("<font color=\"#%s\">%s</font>", v95.SurfaceColor:ToHex(), v98)
                    end

                    table.insert(t21, {
                        Plain = "[" .. v79 .. "]",
                        Rich = "[" .. v98 .. "]"
                    })
                end

                if v82 then
                    table.insert(t21, {
                        Plain = "[Enchanted]",
                        Rich = Key.EnchantedTag
                    })
                end

                local v99 = v78.Type == "Key" and Key.Progress(v78.Name, Amount)

                if v99 then
                    table.insert(t21, {
                        Plain = v99,
                        Rich = v99
                    })
                end

                if v82 or v99 then
                    p61.NameForcedSplit = #t21
                else
                    p61.NameForcedSplit = nil
                end

                addWords(t21, UIName)

                if v84 then
                    local USED_TAG = p60.Config.BossRelicConfig.USED_TAG
                    local t27 = {
                        Plain = USED_TAG
                    }
                    local format = string.format
                    local v100 = string.gsub(USED_TAG, "&", "&amp;")
                    local v101 = string.gsub(v100, "<", "&lt;")

                    t27.Rich = format("<font color=\"#AAAAAA\">%s</font>", (string.gsub(v101, ">", "&gt;")))
                    table.insert(t21, t27)
                end

                p60:SetName(p61, t21)

                if p61.NameLabel then
                    local v102 = v83 ~= nil or v79 ~= nil or v82 or v84
                    local PaintName = p60.Utils.Text.Visuals.PaintName
                    local NameLabel = p61.NameLabel

                    if v102 then
                        v88 = nil
                    end

                    PaintName(NameLabel, v88)
                end

                if p61.Weight then
                    if v78.Type ~= "Fish" or p60.Services.Backpack:RelicKey(v78) then
                        if p60.Services.Backpack:IsAmountStacked(v78.Type) then
                            p61.Weight.Text = "x" .. Amount
                            p61.Weight.Visible = true
                        else
                            p61.Weight.Visible = false
                        end
                    else
                        local Fish = p60.Content.Item.Fish

                        p61.Weight.Text = Fish:FormatWeight(Fish:GetWeight(v78))
                        p61.Weight.Visible = true
                    end
                end

                if p61.Icon then
                    local Icon = p61.Icon

                    if v82 then
                        Icon.Image = p60.Content.Images:Icon({
                            Enchanted = true,
                            Type = v78.Type,
                            Name = v78.Name
                        }, p61.Icon)
                    else
                        Icon.Image = p60.Content.Images:Icon(v78, p61.Icon)
                    end
                end
            end
        end
    end
end

function t1.TextBounds(p63, p64, p65) -- line: 687
    -- upvalues: TextService (copy)
    local v103 = string.format("%s|%s|%s", p64.Family, p64.Weight.Name, p65)
    local v104 = p63.TextBoundsCache[v103]

    if v104 then
        return v104
    end

    local GetTextBoundsParams = Instance.new("GetTextBoundsParams")

    GetTextBoundsParams.Text = p65
    GetTextBoundsParams.Font = p64
    GetTextBoundsParams.Size = 100
    GetTextBoundsParams.Width = 1E+05

    local GetTextBoundsAsync = TextService.GetTextBoundsAsync
    local ok, result = pcall(GetTextBoundsAsync, TextService, GetTextBoundsParams)

    if not ok then
        result = Vector2.new(#p65 * 100 * 0.55, 120)
    end

    p63.TextBoundsCache[v103] = result

    return result
end

function t1.SetName(p66, p67, p68) -- line: 704
    -- upvalues: join (copy)
    local NameLabel = p67.NameLabel

    if not NameLabel then
        return
    end

    p67.NameTokens = p68
    NameLabel.RichText = true
    NameLabel.Text = join(p68, 1, #p68, "Rich", " ")
    p66:FitName(p67)
end

function t1.FitName(p69, p70) -- line: 715
    -- upvalues: join (copy)
    local NameLabel, NameTokens = p70.NameLabel, p70.NameTokens

    if not (NameLabel and NameTokens and #NameTokens > 0) then
        return
    end

    p70.NameSeq = (p70.NameSeq or 0) + 1

    local NameSeq = p70.NameSeq

    task.spawn(function() -- line: 722
        -- upvalues: p69 (copy), p70 (copy), NameLabel (copy), NameTokens (copy), NameSeq (copy), join (copy)
        local AbsoluteSize = p69.Bar.AbsoluteSize
        local ContentSize = p70.ContentSize
        local v105 = NameLabel.Size.X.Scale * ContentSize.X.Scale * p69.CurrentSize.X.Scale * AbsoluteSize.X
        local v106 = NameLabel.Size.Y.Scale * ContentSize.Y.Scale * p69.CurrentSize.Y.Scale * AbsoluteSize.Y

        if v105 <= 0 or v106 <= 0 then
            return
        end

        local FontFace = NameLabel.FontFace
        local Y = p69:TextBounds(FontFace, "Ag").Y

        local function widthOf(p71, p72) -- line: 732
            -- upvalues: FontFace (copy), p69 (copy), NameTokens (copy), join (copy)
            return p69:TextBounds(FontFace, join(NameTokens, p71, p72, "Plain", " ")).X
        end

        local NameForcedSplit = p70.NameForcedSplit
        local v107 = NameForcedSplit or 0
        local v108 = NameForcedSplit or #NameTokens - 1
        local n1 = 0
        local n2 = (-1e999)

        for i = v107, v108 do
            local v109, v110

            if i == 0 then
                v110 = 1
                v109 = p69:TextBounds(FontFace, join(NameTokens, 1, #NameTokens, "Plain", " ")).X
            else
                local X = p69:TextBounds(FontFace, join(NameTokens, 1, i, "Plain", " ")).X
                local v112 = #NameTokens

                v110 = 2
                v109 = math.max(X, p69:TextBounds(FontFace, join(NameTokens, i + 1, v112, "Plain", " ")).X)
            end

            local v115 = math.min(v105 * 100 / math.max(v109, 1), v106 * 100 / (v110 * Y))

            if n2 < v115 then
                n2 = v115
                n1 = i
            end
        end

        local NameLabel2, v116

        if p70.NameSeq ~= NameSeq or p70.Discarded then
            return
        else
            NameLabel2 = NameLabel
            v116 = if n1 == 0 then join(NameTokens, 1, #NameTokens, "Rich", " ") else join(NameTokens, 1, n1, "Rich", " ") .. "\n" .. join(NameTokens, n1 + 1, #NameTokens, "Rich", " ")
        end

        NameLabel2.Text = v116

        local NameFit = NameLabel:FindFirstChild("NameFit")

        if not NameFit then
            NameFit = Instance.new("UITextSizeConstraint")
            NameFit.Name = "NameFit"
            NameFit.Parent = NameLabel
        end

        NameFit.MaxTextSize = math.max(1, (math.floor(n2 * 0.94)))
    end)
end

function t1.Geometry(p73, p74) -- line: 771
    local SlotSize, Gap = p73.SlotSize, p73.Gap
    local v120 = math.max(p74, 1)
    local v122 = math.min(1, (1 - Gap * (v120 - 1)) / v120 / SlotSize.X.Scale)
    local v123 = SlotSize.X.Scale * v122
    local v124 = (1 - (v120 * v123 + (v120 - 1) * Gap)) / 2
    local t28 = {}

    for i = 1, v120 do
        t28[i] = v124 + (i - 1) * (v123 + Gap) + v123 / 2
    end

    return v122, t28
end

function t1.ApplyFrame(p75, p76) -- line: 787
    p76.Frame.Position = UDim2.fromScale(p76.X.Value, p75.AnchorY)

    local Frame = p76.Frame
    local SlotSize = p75.SlotSize
    local Value = p76.Width.Value

    Frame.Size = UDim2.new(SlotSize.X.Scale * Value, SlotSize.X.Offset * Value, SlotSize.Y.Scale * Value, SlotSize.Y.Offset * Value)
end

function t1.ApplyContent(_, p78) -- line: 792
    if p78.Flying then
        return
    end

    local ContentPosition = p78.ContentPosition

    p78.Content.Position = UDim2.new(ContentPosition.X.Scale, ContentPosition.X.Offset, ContentPosition.Y.Scale - p78.Lift.Value, ContentPosition.Y.Offset)

    local Content, ContentSize = p78.Content, p78.ContentSize
    local v125 = math.max(p78.Scale.Value, 0)

    Content.Size = UDim2.new(ContentSize.X.Scale * v125, ContentSize.X.Offset * v125, ContentSize.Y.Scale * v125, ContentSize.Y.Offset * v125)
end

function t1.Layout(p79, p80) -- line: 801
    local Collapsed = p79.Collapsed
    local v126 = #p79.Keys

    if Collapsed and table.find(p79.Keys, Collapsed) then
        v126 -= 1
    end

    local v127, v128 = p79:Geometry(v126)
    local v129 = v127 ~= p79.Factor

    p79.Factor = v127

    local SlotSize = p79.SlotSize

    p79.CurrentSize = UDim2.new(SlotSize.X.Scale * v127, SlotSize.X.Offset * v127, SlotSize.Y.Scale * v127, SlotSize.Y.Offset * v127)

    local n3 = 0

    for _, v130 in ipairs(p79.Keys) do
        local v131 = p79.Slots[v130]
        local Target = v131.X.Target
        local v132

        if v130 == Collapsed then
            v132 = 0
        else
            v132 = v127
            n3 += 1
            v131.Index = n3
            Target = v128[n3]
        end

        if p80 and v131.Placed then
            if v131.X.Target ~= Target or v131.Width.Target ~= v132 then
                v131.X.Target = Target
                v131.Width.Target = v132
                p79:Wake(v131.Motion)
            end
        else
            p79.Moving[v131.Motion] = nil

            local X = v131.X

            X.Value = Target
            X.Target = Target
            X.Velocity = 0

            local Width = v131.Width

            Width.Value = v132
            Width.Target = v132
            Width.Velocity = 0
            p79:ApplyFrame(v131)
        end

        v131.Placed = true

        if v129 then
            p79:FitName(v131)
        end
    end

    local v133

    for _, v134 in ipairs(p79.Keys) do
        local v135 = p79.Slots[v134]

        if v134 ~= Collapsed then
            local Trigger = v135.Trigger

            if v133 then
                Trigger.NextSelectionLeft = v133.Trigger
            else
                Trigger.NextSelectionLeft = nil
            end

            v135.Trigger.NextSelectionRight = nil

            if v133 then
                v133.Trigger.NextSelectionRight = v135.Trigger
            end

            v133 = v135
        end
    end

    p79:PaintNumbers()
end

function t1.PopIn(p81, p82) -- line: 852
    local Scale = p82.Scale

    Scale.Value = 0.4
    Scale.Target = 0.4
    Scale.Velocity = 0
    p82.Scale.Target = p82.Hover and 1.05 or 1
    p81:ApplyContent(p82)
    p81:Wake(p82.Body)
end

function t1.Discard(p83, p84) -- line: 859
    p83.Slots[p84.Key] = nil
    p84.Discarded = true

    if p83.HoverSlot == p84 then
        p83.HoverSlot = nil
    end

    local Drag = p83.Drag

    if Drag and Drag.Slot == p84 then
        p83:CancelDrag()
    end

    p84.Frame.Interactable = false
    p84.Content.Interactable = false
    p83.Moving[p84.Motion] = nil

    local Ghost = p84.Ghost
    local v136

    if Ghost then
        v136 = Ghost.S
    else
        Ghost = p84.Body
        v136 = p84.Scale
    end

    v136.Omega = 31.41592653589793
    v136.Zeta = 1
    v136.Target = 0

    Ghost.Settled = function() -- line: 879
        -- upvalues: p84 (copy)
        p84.Content:Destroy()
        p84.Frame:Destroy()
    end

    p83:Wake(Ghost)
end

function t1.PaintHeld(p85) -- line: 886
    local v137 = p85.Core:HeldKey()

    for v138, v139 in pairs(p85.Slots) do
        local v140 = v138 == v137

        if v139.Held ~= v140 then
            v139.Held = v140
            p85:PaintStroke(v139)
        end
    end
end

function t1.PaintStroke(p86, p87) -- line: 897
    -- upvalues: StrokeSize (copy), v1 (copy), v2 (copy), v3 (copy), v6 (copy)
    if p87.Stroke then
        local t29

        if p86.Collapsed == p87.Key then
            t29 = {
                Color = v6,
                Thickness = p87.StrokeThickness + StrokeSize.Pixels(p87.Stroke, 1)
            }
        elseif p87.Held or p86.PadCursor == p87 then
            t29 = {
                Color = v1,
                Thickness = p87.StrokeThickness + StrokeSize.Pixels(p87.Stroke, 1)
            }
        elseif p87.Locked and p86.Utils.Text.Visuals.PaintFavourite(p87.Stroke, p87.Rarity, v2) then
            t29 = {
                Thickness = p87.StrokeThickness
            }
        else
            t29 = {}

            if p87.Locked then
                t29.Color = v2
            else
                t29.Color = p87.StrokeColor
            end

            t29.Thickness = p87.StrokeThickness
        end

        if t29.Color then
            p86.Utils.Text.Visuals.Clear(p87.Stroke)
        end

        p86:TweenOn(p87, "Stroke", p87.Stroke, v3, t29)
    end
end

function t1.ShowNumbers(p88) -- line: 917
    -- upvalues: UserInputService (copy)
    if not UserInputService.KeyboardEnabled then
        return false
    end

    local Gamepad = p88.Controllers.Input.Gamepad

    return not (Gamepad and Gamepad:IsGamepad())
end

function t1.PaintNumbers(p89) -- line: 925
    local v141 = p89:ShowNumbers()
    local n4 = 0

    for _, v142 in ipairs(p89.Keys) do
        local v143 = p89.Slots[v142]

        if v142 ~= p89.Collapsed then
            n4 += 1
        end

        if v143.Number then
            local Number = v143.Number

            if v141 then
                if n4 <= 10 then
                    Number.Visible = not v143.Flying
                else
                    Number.Visible = false
                end
            else
                Number.Visible = v141
            end
        end

        if v143.NumberLabel then
            v143.NumberLabel.Text = tostring(n4 % 10)
        end

        p89:PaintPadGlyph(v143)
    end
end

function t1.PaintPadGlyph(p90, p91) -- line: 943
    -- upvalues: ConsoleIcons (copy), t3 (copy)
    local v145 = if p90.PadCursor == p91 then Enum.KeyCode.ButtonA else t3[p91.Key]

    if not p91.Number or not v145 and not p91.PadGlyph then
        return
    end

    local Gamepad = p90.Controllers.Input.Gamepad
    local v146 = if v145 and Gamepad and Gamepad:IsGamepad() then ConsoleIcons.Get(v145) else ""
    local PadGlyph = p91.PadGlyph

    if not PadGlyph then
        if v146 == "" then
            return
        end

        local Number = p91.Number

        PadGlyph = Instance.new("ImageLabel")
        PadGlyph.Name = "PadGlyph"
        PadGlyph.BackgroundTransparency = 1
        PadGlyph.AnchorPoint = Number.AnchorPoint
        PadGlyph.Position = Number.Position
        PadGlyph.Size = Number.Size
        PadGlyph.ScaleType = Enum.ScaleType.Fit
        PadGlyph.ZIndex = Number.ZIndex + 1
        PadGlyph.Parent = p91.Content
        p91.PadGlyph = PadGlyph
    end

    PadGlyph.Image = v146
    PadGlyph.Visible = v146 ~= ""
end

function t1.MouseHovers(_) -- line: 972
    -- upvalues: UserInputService (copy), t5 (copy)
    if not UserInputService.MouseEnabled then
        return false
    end

    local LastInputType = UserInputService:GetLastInputType()

    if LastInputType == Enum.UserInputType.Touch then
        return false
    end

    return not t5[LastInputType]
end

function t1.InRest(_, p94, p95) -- line: 980
    local Frame = p94.Frame
    local AbsoluteSize, AbsolutePosition = Frame.AbsoluteSize, Frame.AbsolutePosition
    local ContentSize, ContentPosition = p94.ContentSize, p94.ContentPosition
    local v147 = Vector2.new(AbsoluteSize.X * ContentSize.X.Scale + ContentSize.X.Offset, AbsoluteSize.Y * ContentSize.Y.Scale + ContentSize.Y.Offset)
    local v148 = AbsolutePosition + Vector2.new(AbsoluteSize.X * ContentPosition.X.Scale + ContentPosition.X.Offset, AbsoluteSize.Y * ContentPosition.Y.Scale + ContentPosition.Y.Offset) - v147 * p94.Content.AnchorPoint

    if p95.X >= v148.X and p95.X <= v148.X + v147.X and p95.Y >= v148.Y then
        return p95.Y <= v148.Y + v147.Y
    end

    return false
end

function t1.SlotAtMouse(p96) -- line: 991
    -- upvalues: UserInputService (copy)
    local HoverSlot = p96.HoverSlot

    if HoverSlot and not HoverSlot.Discarded and (HoverSlot.MouseIn or p96:InRest(HoverSlot, UserInputService:GetMouseLocation())) then
        return HoverSlot
    end

    for _, v149 in ipairs(p96.Keys) do
        local v150 = p96.Slots[v149]

        if v150 and v150.MouseIn and not v150.Discarded then
            return v150
        end
    end

    return nil
end

function t1.HoverTarget(p97) -- line: 1006
    -- upvalues: GuiService (copy), UserInputService (copy), t5 (copy)
    if not p97.Shown or p97.Drag and p97.Drag.Active then
        return nil
    end

    if t5[UserInputService:GetLastInputType()] then
        local SelectedObject = GuiService.SelectedObject

        for _, v151 in pairs(p97.Slots) do
            if SelectedObject and v151.Trigger == SelectedObject then
                return v151
            end
        end

        return p97:CursorSlot()
    end

    if p97.PadCursor then
        p97:CursorSlot()
    end

    if not p97:MouseHovers() then
        return nil
    end

    local v152 = p97:SlotAtMouse()
    local Dropped = p97.Dropped

    if Dropped then
        if v152 == Dropped or v152 == nil and not Dropped.Discarded and p97:InRest(Dropped, UserInputService:GetMouseLocation()) then
            return nil
        end

        p97.Dropped = nil
    end

    return v152
end

function t1.UpdateHover(p98) -- line: 1039
    local v153 = p98:HoverTarget()
    local HoverSlot = p98.HoverSlot

    if v153 ~= HoverSlot then
        if HoverSlot then
            p98:SetHover(HoverSlot, false)
        end

        if v153 then
            p98:SetHover(v153, true)
        end
    end
end

function t1.SetHover(p99, p100, p101) -- line: 1053
    if p101 then
        p99.HoverSlot = p100
    elseif p99.HoverSlot == p100 then
        p99.HoverSlot = nil
    end

    if p100.Discarded then
        return
    end

    p100.Hover = p101
    p100.Lift.Target = p101 and 0.075 or 0
    p100.Scale.Target = p101 and 1.05 or 1
    p99:Wake(p100.Body)
end

function t1.Press(p102, p103) -- line: 1069
    if not p103.Discarded then
        if not p103.Flying then
            p103.Scale.Velocity -= 3.5
            p102:Wake(p103.Body)
        end

        p102.Core:Activate(p103)
    end
end

function t1.SetPadCursor(p104, p105) -- line: 1080
    local PadCursor = p104.PadCursor

    if PadCursor == p105 then
        return
    end

    p104.PadCursor = p105

    if PadCursor and not PadCursor.Discarded then
        p104:PaintStroke(PadCursor)
    end

    if p105 and not p105.Discarded then
        p104:PaintStroke(p105)
    end

    p104:UpdateHover()
    p104:PaintNumbers()
end

function t1.CursorSlot(p106) -- line: 1096
    -- upvalues: UserInputService (copy), t5 (copy)
    local PadCursor = p106.PadCursor

    if not PadCursor or not PadCursor.Discarded and p106.Shown and t5[UserInputService:GetLastInputType()] then
        return PadCursor
    end

    p106:SetPadCursor(nil)

    return nil
end

function t1.PadPress(p107, p108) -- line: 1105
    local elapsed = os.clock()

    if not (elapsed - (p108.PadPressedAt or 0) < 0.2) then
        p108.PadPressedAt = elapsed
        p107:Press(p108)
    end
end

function t1.SelectedSlot(p109) -- line: 1114
    -- upvalues: GuiService (copy)
    local SelectedObject = GuiService.SelectedObject

    if SelectedObject and p109.Shown then
        for _, v154 in pairs(p109.Slots) do
            if v154.Trigger == SelectedObject and not v154.Discarded then
                return v154
            end
        end
    end

    return nil
end

function t1.PressIndex(p110, p111) -- line: 1127
    local v155 = p110.Keys[p111]
    local v156 = v155 and p110.Slots[v155]

    if v156 then
        p110:Press(v156)
    end
end

function t1.Remove(p112, p113) -- line: 1135
    -- upvalues: t2 (copy)
    if t2[p113.Kind] and not p113.Discarded then
        p112.Modules.Sound.Play("UIClick")

        local elapsed = os.clock()

        for v157, v158 in pairs(p112.Removing) do
            if elapsed - v158 >= 2 then
                p112.Removing[v157] = nil
            end
        end

        p112.Removing[p113.Key] = elapsed

        if p113.Kind == "Fish" then
            p112.Events.Client("EquipFish"):Fire(true, "Unequip", p113.GUID)
        else
            p112.Events.Client("Hotbar"):Fire(true, "Unpin", p113.GUID)
        end

        p112:Render()
    end
end

function t1.SetShown(p114, p115) -- line: 1155
    -- upvalues: TweenService (copy), v4 (copy), v5 (copy)
    if p114.Shown == p115 then
        return
    end

    local v159 = p114.Shown == nil

    p114.Shown = p115

    local Bar, BarHome = p114.Bar, p114.BarHome
    local v160 = UDim2.new(BarHome.X.Scale, BarHome.X.Offset, 1 + Bar.Size.Y.Scale * 1.1, BarHome.Y.Offset)

    if p114.BarTween then
        p114.BarTween:Cancel()
        p114.BarTween = nil
    end

    if not p115 then
        p114:CancelDrag()

        for _, v161 in pairs(p114.Slots) do
            v161.MouseIn = false
        end
    end

    p114:UpdateHover()

    if v159 then
        if not p115 then
            BarHome = v160
        end

        Bar.Position = BarHome
        Bar.Visible = p115
    elseif p115 then
        Bar.Visible = true

        local tween = TweenService:Create(Bar, v5, {
            Position = BarHome
        })

        p114.BarTween = tween
        tween.Completed:Connect(function(p116) -- line: 1186
            -- upvalues: p114 (copy)
            if p116 == Enum.PlaybackState.Completed then
                p114:UpdateHover()
            end
        end)
        tween:Play()
    else
        local tween = TweenService:Create(Bar, v4, {
            Position = v160
        })

        p114.BarTween = tween
        tween.Completed:Connect(function(p117) -- line: 1195
            -- upvalues: p114 (copy), Bar (copy)
            if p117 == Enum.PlaybackState.Completed and not p114.Shown then
                Bar.Visible = false
            end
        end)
        tween:Play()
    end
end

function t1.OnPointerDown(p118, p119, p120) -- line: 1205
    local UserInputType = p120.UserInputType

    if UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local Drag = p118.Drag

    if Drag and Drag.Input == p120 and os.clock() - Drag.Time < 0.1 then
        return
    end

    local v162 = UserInputType == Enum.UserInputType.MouseButton1 and p118:SlotAtMouse() or p119

    if not v162.Discarded and p118.Shown then
        local v163 = p118:ToScreen(p120.Position)

        if Drag then
            if Drag.Active then
                return
            end

            p118:Charge(Drag, false)
            p118.Drag = nil
        end

        local t30 = {
            Active = false,
            Slot = v162,
            Pointer = UserInputType,
            Input = p120,
            Time = os.clock(),
            Start = v163
        }

        p118.Drag = t30

        if UserInputType == Enum.UserInputType.Touch and not p118.FixedSet[v162.Key] then
            p118:Charge(t30, true)
            task.delay(0.5, function() -- line: 1240
                -- upvalues: p118 (copy), t30 (copy)
                if p118.Drag == t30 and not t30.Active then
                    p118:BeginDrag(t30, t30.Start)
                end
            end)
        end
    end
end

function t1.Charge(p121, p122, p123) -- line: 1248
    local Slot = p122.Slot
    local Scale, v164

    if p122.Pointer ~= Enum.UserInputType.Touch or Slot.Discarded or Slot.Flying then
        return
    else
        Scale = Slot.Scale
        v164 = if p123 then 0.93 elseif Slot.Hover then 1.05 else 1
    end

    Scale.Target = v164
    p121:Wake(Slot.Body)
end

function t1.OnPointerMoved(p124, p125) -- line: 1257
    local Drag = p124.Drag

    if not Drag then
        return
    end

    local v166 = Drag.Pointer == Enum.UserInputType.MouseButton1
    local v167, v168

    if v166 then
        v167 = p125.UserInputType == Enum.UserInputType.MouseMovement
    else
        v168 = p125 == Drag.Input
    end

    if not (v166 and v167 or not v166 and v168) then
        return
    end

    local v169 = p124:ToScreen(p125.Position)

    if not Drag.Active then
        if (v169 - Drag.Start).Magnitude < 8 then
            return
        end

        if Drag.Pointer == Enum.UserInputType.Touch or p124.FixedSet[Drag.Slot.Key] then
            p124:Charge(Drag, false)
            p124.Drag = nil

            return
        end

        p124:BeginDrag(Drag, v169)

        if not Drag.Active then
            return
        end
    end

    p124:MoveGhost(Drag, v169)
end

function t1.OnPointerUp(p126, p127) -- line: 1288
    local Drag = p126.Drag

    if not Drag then
        return
    end

    local v170 = Drag.Pointer == Enum.UserInputType.Touch
    local v171, v172

    if v170 then
        v171 = p127 == Drag.Input
    else
        v172 = p127.UserInputType == Drag.Pointer
    end

    if v170 and v171 or not v170 and v172 then
        p126.Drag = nil

        if Drag.Active then
            p126:Release(Drag)
        else
            p126:Charge(Drag, false)

            if not Drag.Slot.Discarded then
                p126:Press(Drag.Slot)
            end
        end
    end
end

function t1.Release(p128, p129) -- line: 1312
    if p128.Collapsed == p129.Slot.Key then
        p128:DropAway(p129)
    else
        p128:Drop(p129, false)
    end
end

function t1.CheckStuckDrag(p130) -- line: 1320
    -- upvalues: UserInputService (copy)
    local Drag = p130.Drag

    if Drag and Drag.Active and Drag.Pointer == Enum.UserInputType.MouseButton1 and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
        p130.Drag = nil
        p130:Release(Drag)
    end
end

function t1.RemoveSelected(p131) -- line: 1329
    -- upvalues: GuiService (copy), UserInputService (copy), t2 (copy), t5 (copy)
    if not p131.Shown or not t5[UserInputService:GetLastInputType()] then
        return
    end

    local SelectedObject = GuiService.SelectedObject

    for v173, v174 in ipairs(p131.Keys) do
        local v175 = p131.Slots[v174]

        if v175 and SelectedObject and v175.Trigger == SelectedObject then
            if t2[v175.Kind] then
                p131:Remove(v175)

                local v177 = p131.Keys[math.min(v173, #p131.Keys)]
                local v178 = v177 and p131.Slots[v177]

                if v178 then
                    GuiService.SelectedObject = v178.Trigger
                end
            end

            return
        end
    end
end

function t1.BeginDrag(p132, p133, p134) -- line: 1351
    local Slot = p133.Slot

    if Slot.Discarded or not Slot.Frame.Parent or not p132.Shown then
        p132:Charge(p133, false)
        p132.Drag = nil

        return
    end

    p133.Active = true
    p133.Original = table.clone(p132.Keys)
    p133.Samples = {}
    p133.Point = p134
    p132:UpdateHover()

    local v179 = p132:Fly(Slot)
    local S, S2 = v179.S, v179.S

    S.Omega = 19.634954084936208
    S2.Zeta = 0.55

    local R, R2 = v179.R, v179.R

    R.Omega = 34.90658503988659
    R2.Zeta = 0.6
    v179.Follow = p133
    v179.Hold = true
    v179.Changed = false
    p133.Ghost = v179
    p133.Offset = Vector2.new(v179.X.Value, v179.Y.Value) - p133.Start
    p132.Modules.Sound.Play("UIClick")
end

function t1.RestCardSize(p135, p136) -- line: 1375
    local AbsoluteSize = p136.Frame.AbsoluteSize

    for _, v180 in ipairs(p135.Keys) do
        local v181 = p135.Slots[v180]

        if v181 and v180 ~= p135.Collapsed then
            AbsoluteSize = v181.Frame.AbsoluteSize
            break
        end
    end

    local ContentSize = p136.ContentSize

    return Vector2.new(AbsoluteSize.X * ContentSize.X.Scale + ContentSize.X.Offset, AbsoluteSize.Y * ContentSize.Y.Scale + ContentSize.Y.Offset)
end

function t1.Fly(p137, p138) -- line: 1388
    local Ghost = p138.Ghost

    if Ghost then
        return Ghost
    end

    local Content = p138.Content
    local AbsolutePosition, AbsoluteSize = Content.AbsolutePosition, Content.AbsoluteSize
    local v182 = AbsolutePosition + AbsoluteSize * Content.AnchorPoint
    local v183 = p137:RestCardSize(p138)
    local t31 = {
        Hold = true,
        Slot = p138
    }
    local X = v182.X

    t31.X = {
        Velocity = 0,
        Omega = 28.559933214452666,
        Zeta = 1,
        Epsilon = 0.25,
        Value = X,
        Target = X
    }

    local Y = v182.Y

    t31.Y = {
        Velocity = 0,
        Omega = 28.559933214452666,
        Zeta = 1,
        Epsilon = 0.25,
        Value = Y,
        Target = Y
    }

    local v184 = AbsoluteSize.X / math.max(v183.X, 1)

    t31.S = {
        Velocity = 0,
        Omega = 19.634954084936208,
        Zeta = 0.55,
        Epsilon = 0.001,
        Value = v184,
        Target = v184
    }
    t31.R = {
        Value = 0,
        Target = 0,
        Velocity = 0,
        Omega = 34.90658503988659,
        Zeta = 0.6,
        Epsilon = 0.05
    }
    t31.Springs = {
        t31.X,
        t31.Y,
        t31.S,
        t31.R
    }

    t31.Before = function() -- line: 1407
        -- upvalues: p137 (copy), t31 (copy)
        p137:AimGhost(t31)
    end

    t31.Apply = function() -- line: 1410
        -- upvalues: p137 (copy), t31 (copy)
        p137:ApplyGhost(t31)
    end

    t31.Settled = function() -- line: 1413
        -- upvalues: p137 (copy), p138 (copy)
        p137:Land(p138)
    end

    p138.Ghost = t31
    p138.Flying = true
    p137.Moving[p138.Body] = nil

    if p138.Number then
        p138.Number.Visible = false
    end

    Content.Interactable = false
    p138.MouseIn = false
    Content.Parent = p137.DragLayer
    p137:ApplyGhost(t31)
    p137:Wake(t31)

    return t31
end

function t1.ApplyGhost(p139, p140) -- line: 1430
    local Slot = p140.Slot
    local v188 = p139:RestCardSize(Slot)
    local v189 = math.max(p140.S.Value, 0)
    local Content = Slot.Content

    Content.Position = UDim2.fromOffset(p140.X.Value, p140.Y.Value)
    Content.Size = UDim2.fromOffset(v188.X * v189, v188.Y * v189)
    Content.Rotation = p140.R.Value
end

function t1.AimGhost(p141, p142) -- line: 1440
    local Slot = p142.Slot

    if Slot.Discarded then
        p142.S.Target = 0
        p142.Hold = false
    else
        local Follow = p142.Follow

        if Follow then
            local v190 = p141:PointerVelocity(Follow)

            p142.R.Target = math.clamp(v190.X * 0.012, -12, 12)
            p142.S.Target = p141.Collapsed == Slot.Key and 0.85 or 1.12
            p142.Hold = true
        else
            local Frame = Slot.Frame
            local AbsolutePosition, AbsoluteSize = Frame.AbsolutePosition, Frame.AbsoluteSize
            local ContentPosition = Slot.ContentPosition
            local v192 = if Slot.Hover then 0.075 else 0

            p142.X.Target = AbsolutePosition.X + AbsoluteSize.X * ContentPosition.X.Scale + ContentPosition.X.Offset
            p142.Y.Target = AbsolutePosition.Y + AbsoluteSize.Y * (ContentPosition.Y.Scale - v192) + ContentPosition.Y.Offset
            p142.S.Target = Slot.Hover and 1.05 or 1
            p142.R.Target = 0
            p142.Hold = p141.Moving[Slot.Motion] == true
        end
    end
end

function t1.Land(p143, p144) -- line: 1466
    local Ghost = p144.Ghost

    p144.Ghost = nil
    p144.Flying = false

    local Content = p144.Content

    Content.Rotation = 0
    Content.Parent = p144.Frame
    Content.Interactable = true

    local Lift = p144.Lift
    local v193 = if p144.Hover then 0.075 else 0

    Lift.Value = v193
    Lift.Target = v193
    Lift.Velocity = 0

    local Scale = p144.Scale
    local v194 = if p144.Hover then 1.05 else 1

    Scale.Value = v194
    Scale.Target = v194
    Scale.Velocity = 0
    p143:ApplyContent(p144)
    p143:PaintNumbers()

    if Ghost and Ghost.Changed then
        p143.Modules.Sound.Play("UIClick")
    end
end

function t1.PointerVelocity(_, p146) -- line: 1483
    local Samples = p146.Samples
    local elapsed = os.clock()

    while #Samples > 0 and elapsed - Samples[1].Time > 0.08 do
        table.remove(Samples, 1)
    end

    local v195 = Samples[1]

    if v195 and p146.Point then
        local v198 = (p146.Point - v195.Point) / math.max(elapsed - v195.Time, 0.016666666666666666)

        if v198.Magnitude > 3000 then
            v198 = v198.Unit * 3000
        end

        return v198
    end

    return Vector2.zero
end

function t1.MoveGhost(p147, p148, p149) -- line: 1500
    local Ghost = p148.Ghost

    if not Ghost then
        return
    end

    table.insert(p148.Samples, {
        Time = os.clock(),
        Point = p149
    })
    p148.Point = p149

    local v199 = p149 + p148.Offset
    local X = Ghost.X
    local X2 = v199.X

    X.Value = X2
    X.Target = X2
    X.Velocity = 0

    local Y = Ghost.Y
    local Y2 = v199.Y

    Y.Value = Y2
    Y.Target = Y2
    Y.Velocity = 0
    p147:ApplyGhost(Ghost)
    p147:Reorder(p148, v199)
end

function t1.InCancelZone(p150, p151) -- line: 1514
    local v200 = p150.CurrentSize.Y.Scale * p150.Bar.AbsoluteSize.Y

    return p151 < p150.Bar.AbsolutePosition.Y - v200 * 1.5
end

function t1.InRemoveZone(p152, p153) -- line: 1519
    return p153 < p152.DragLayer.AbsoluteSize.Y * 0.5
end

function t1.Reorder(p154, p155, p156) -- line: 1523
    -- upvalues: t2 (copy)
    local Slot = p155.Slot
    local Key = Slot.Key
    local v201 = table.find(p154.Keys, Key)

    if not v201 then
        return
    end

    local v202 = t2[Slot.Kind] == true and p154:InRemoveZone(p156.Y)
    local v203 = v202 ~= (p154.Collapsed == Key)

    if v203 then
        if v202 then
            p154.Collapsed = Key
        else
            p154.Collapsed = nil
        end

        p154:PaintStroke(Slot)
    end

    local v204 = if v202 or p154:InCancelZone(p156.Y) then table.find(p155.Original, Key) or v201 else math.max(p154:IndexAt(p156.X, v201), p154:FixedCount() + 1)

    if v204 ~= v201 then
        table.remove(p154.Keys, v201)

        local Keys = p154.Keys

        v203 = true
        table.insert(Keys, v204, Key)
    end

    if v203 then
        p154:Layout(true)
    end
end

function t1.FixedCount(p157) -- line: 1549
    local n5 = 0

    for _, v207 in ipairs(p157.Keys) do
        if p157.FixedSet[v207] then
            n5 += 1
        end
    end

    return n5
end

function t1.IndexAt(p158, p159, p160) -- line: 1559
    local _, v208 = p158:Geometry(#p158.Keys)
    local X = p158.Bar.AbsolutePosition.X
    local X2 = p158.Bar.AbsoluteSize.X
    local v209 = p160
    local n6 = 1e999

    for v210, v211 in ipairs(v208) do
        local v213 = math.abs(X + v211 * X2 - p159)

        if v213 < n6 then
            n6 = v213
            v209 = v210
        end
    end

    if v209 == p160 or not v208[p160] or #v208 < 2 then
        return v209
    end

    local v214 = (v208[2] - v208[1]) * X2

    if math.abs(X + v208[p160] * X2 - p159) < v214 * 0.65 then
        return p160
    end

    return v209
end

function t1.Drop(p161, p162, p163) -- line: 1579
    local Ghost = p162.Ghost

    p162.Ghost = nil

    if p161.Collapsed then
        p161.Collapsed = nil
        p161:PaintStroke(p162.Slot)
        p161:Layout(true)
    end

    local v216

    if p163 then
        local t33 = {}

        for _, v217 in ipairs(p162.Original) do
            if p161.Slots[v217] then
                table.insert(t33, v217)
            end
        end

        p161.Keys = t33
        v216 = false
        p161:Layout(true)
    else
        v216 = false

        for v218, v219 in ipairs(p161.Keys) do
            if p162.Original[v218] ~= v219 then
                v216 = true
                break
            end

            v216 = false
        end
    end

    p161.Dropped = p162.Slot
    p161:UpdateHover()

    if Ghost then
        Ghost.Follow = nil
        Ghost.Changed = v216

        local S, S2 = Ghost.S, Ghost.S

        S.Omega = Ghost.X.Omega
        S2.Zeta = 1

        local R, R2 = Ghost.R, Ghost.R

        R.Omega = Ghost.X.Omega
        R2.Zeta = 1
        p161:AimGhost(Ghost)

        for _, v220 in ipairs(Ghost.Springs) do
            v220.Velocity = -v220.Omega * (v220.Value - v220.Target)
        end

        p161:Wake(Ghost)
    end

    if v216 then
        p161:CommitOrder()
    end
end

function t1.DropAway(p164, p165) -- line: 1627
    local Ghost = p165.Ghost

    p165.Ghost = nil
    p164.Collapsed = nil

    if Ghost then
        Ghost.Follow = nil
    end

    p164:Remove(p165.Slot)
    p164:UpdateHover()
end

function t1.CancelDrag(p166) -- line: 1638
    local Drag = p166.Drag

    p166.Drag = nil

    if Drag and Drag.Active then
        p166:Drop(Drag, true)
    end
end

function t1.CommitOrder(p167) -- line: 1646
    local t34 = {}

    for v221, v222 in ipairs(p167.Keys) do
        t34[v222] = v221
    end

    p167.LocalOrder = t34
    p167.Events.Client("Hotbar"):Fire(true, "Order", table.clone(p167.Keys))
end

return t1
