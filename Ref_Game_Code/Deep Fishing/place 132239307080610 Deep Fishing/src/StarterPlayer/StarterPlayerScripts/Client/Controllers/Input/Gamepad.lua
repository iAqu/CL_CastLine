-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local CollectionService = game:GetService("CollectionService")
local ContextActionService = game:GetService("ContextActionService")
local GamepadService = game:GetService("GamepadService")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local ConsoleIcons = require(ReplicatedStorage.Shared.Utils.Text.ConsoleIcons)
local WaitFor = require(ReplicatedStorage.Shared.Utils.Common.WaitFor)
local v1 = Color3.new(0, 0, 0)
local v2 = Color3.new(1, 1, 1)
local ButtonR3 = Enum.KeyCode.ButtonR3
local t1 = {
    { "HUD", "Header", "Container", "Buttons" },
    { "HUD", "Left", "ButtonsMobile" }
}
local t2 = {
    Enum.KeyCode.DPadLeft,
    Enum.KeyCode.DPadRight,
    Enum.KeyCode.DPadDown
}
local t3 = {
    "playstation",
    "dualshock",
    "dualsense",
    "ps4",
    "ps5"
}
local t4 = {
    "HUD",
    "Interfaces",
    "Windows"
}
local t5 = {
    [Enum.UserInputType.Gamepad1] = true,
    [Enum.UserInputType.Gamepad2] = true,
    [Enum.UserInputType.Gamepad3] = true,
    [Enum.UserInputType.Gamepad4] = true,
    [Enum.UserInputType.Gamepad5] = true,
    [Enum.UserInputType.Gamepad6] = true,
    [Enum.UserInputType.Gamepad7] = true,
    [Enum.UserInputType.Gamepad8] = true
}
local t6 = {
    {
        Key = "ButtonY",
        Path = { "HUD", "Header", "Container", "Buttons", "Content", "Shop", "Shop" }
    },
    {
        Key = "ButtonY",
        Path = { "HUD", "Left", "ButtonsMobile", "Content", "Shop", "Shop" }
    }
}

local function fillGlyph(p1, p2, p3) -- line: 66
    -- upvalues: v1 (copy), v2 (copy)
    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.Name = "Halo"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Size = UDim2.fromScale(1, 1)
    ImageLabel.Image = p2
    ImageLabel.ScaleType = Enum.ScaleType.Fit

    if p3 then
        ImageLabel.ImageColor3 = Color3.new(1, 1, 1)
    else
        ImageLabel.ImageColor3 = v2
    end

    ImageLabel.ZIndex = p1.ZIndex
    ImageLabel.Parent = p1

    if p3 then
        return
    end

    local ImageLabel2 = Instance.new("ImageLabel")

    ImageLabel2.Name = "Body"
    ImageLabel2.BackgroundTransparency = 1
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel2.Size = UDim2.fromScale(0.88, 0.88)
    ImageLabel2.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel2.Image = p2
    ImageLabel2.ScaleType = Enum.ScaleType.Fit
    ImageLabel2.ImageColor3 = v1
    ImageLabel2.ZIndex = p1.ZIndex + 1
    ImageLabel2.Parent = ImageLabel
end

local t7 = {
    Changed = Instance.new("BindableEvent")
}
local t8 = {
    Shop = function(p4) -- Shop | line: 98
        local Backpack = p4.Controllers.Backpack

        if not (Backpack and Backpack.IsOpen) then
            p4.UI:Open("Shop")
        end
    end
}

function t7.IsGamepad(_) -- line: 107
    -- upvalues: GamepadService (copy), UserInputService (copy), t5 (copy)
    if GamepadService.GamepadCursorEnabled or UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
        return true
    end

    return t5[UserInputService:GetLastInputType()] == true
end

function t7._setSelectable(p6, p7) -- line: 117
    if not p7:IsA("GuiButton") or p7:GetAttribute("NoGamepadSelect") then
        return
    end

    p7.Selectable = true
    p7.Active = true

    if p7.Name == "CloseButton" then
        p7.SelectionOrder = 10

        if p7:IsA("TextButton") then
            p6._closeButtons[p7] = true

            if p6._isGamepad then
                p6:_applyCloseLabel(p7)
            end
        end
    end
end

function t7._sweep(p8, p9) -- line: 139
    p8:_setSelectable(p9)

    for _, descendant in ipairs(p9:GetDescendants()) do
        p8:_setSelectable(descendant)
    end
end

function t7._buildHint(p10, p11, p12) -- line: 146
    -- upvalues: ConsoleIcons (copy), fillGlyph (copy)
    p10:_clearHint(p11)

    local v3 = ConsoleIcons.Get(p12)

    if v3 == "" then
        return
    end

    local Frame = Instance.new("Frame")

    Frame.Name = "_ConsoleHint"
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.fromOffset(34, 34)
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(1, 0)
    Frame.ZIndex = p11.ZIndex + 10
    fillGlyph(Frame, v3, ConsoleIcons.IsCustom(p12))
    Frame.Parent = p11
end

local function closeButtonLabel() -- line: 166
    -- upvalues: UserInputService (copy), t3 (copy)
    local v4 = string.lower(UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonB))

    for _, v5 in ipairs(t3) do
        if string.find(v4, v5, 1, true) then
            return "O"
        end
    end

    return "B"
end

function t7._applyCloseLabel(_, p14) -- line: 177
    -- upvalues: closeButtonLabel (copy)
    if p14:GetAttribute("ConsoleClosePreviousText") == nil then
        p14:SetAttribute("ConsoleClosePreviousText", p14.Text)
    end

    p14.Text = closeButtonLabel()
end

function t7._clearCloseLabel(_, p16) -- line: 184
    local ConsoleClosePreviousText = p16:GetAttribute("ConsoleClosePreviousText")

    if ConsoleClosePreviousText ~= nil then
        p16.Text = ConsoleClosePreviousText
        p16:SetAttribute("ConsoleClosePreviousText", nil)
    end
end

function t7._refreshCloseLabels(p17) -- line: 193
    for v6 in pairs(p17._closeButtons) do
        if v6.Parent then
            if p17._isGamepad then
                p17:_applyCloseLabel(v6)
            else
                p17:_clearCloseLabel(v6)
            end
        else
            p17._closeButtons[v6] = nil
        end
    end
end

function t7._clearHint(_, p19) -- line: 207
    local _ConsoleHint = p19:FindFirstChild("_ConsoleHint")

    if _ConsoleHint then
        _ConsoleHint:Destroy()
    end
end

function t7._refreshHints(p20) -- line: 214
    for v7, v8 in pairs(p20._hintButtons) do
        if v7.Parent then
            if p20._isGamepad then
                if not v7:FindFirstChild("_ConsoleHint") then
                    p20:_buildHint(v7, v8)
                end
            else
                p20:_clearHint(v7)
            end
        else
            p20._hintButtons[v7] = nil
        end
    end
end

function t7._bindHotkey(p21, p22, p23) -- line: 230
    -- upvalues: ContextActionService (copy), t8 (copy)
    local v9 = "ConsoleHotkey_" .. p23

    if not p21._boundHotkeys[v9] then
        p21._boundHotkeys[v9] = true
        ContextActionService:BindActionAtPriority(v9, function(_, p25) -- line: 237
            -- upvalues: p21 (copy), p23 (copy), t8 (copy)
            if p25 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass
            end

            t8[p23](p21)

            return Enum.ContextActionResult.Sink
        end, false, Enum.ContextActionPriority.High.Value, p22)
    end
end

function t7._registerHint(p26, p27) -- line: 246
    -- upvalues: t8 (copy)
    if p27:IsA("GuiButton") and not p26._hintButtons[p27] then
        local ConsoleKey = p27:GetAttribute("ConsoleKey")

        if not ConsoleKey then
            warn(string.format("[Gamepad] %s is tagged %s but carries no %s attribute", p27:GetFullName(), "ConsoleHint", "ConsoleKey"))

            return
        end

        local function v10() -- line: 263
            -- upvalues: ConsoleKey (copy)
            return Enum.KeyCode[ConsoleKey]
        end

        local ok, result = pcall(v10)

        if not ok or typeof(result) ~= "EnumItem" then
            warn(string.format("[Gamepad] %s has an unknown %s of %q", p27:GetFullName(), "ConsoleKey", (tostring(ConsoleKey))))
        elseif t8[p27.Name] then
            p26._hintButtons[p27] = result
            p26:_bindHotkey(result, p27.Name)

            if p26._isGamepad then
                p26:_buildHint(p27, result)
            end
        else
            warn(string.format("[Gamepad] %s is tagged %s with no matching hotkey -- its glyph would press nothing", p27:GetFullName(), "ConsoleHint"))
        end
    end
end

function t7._applyDefaultHints(p28) -- line: 290
    -- upvalues: t6 (copy)
    for _, v11 in ipairs(t6) do
        local v12 = p28.PlayerGui

        for _, v13 in ipairs(v11.Path) do
            v12 = v12 and v12:FindFirstChild(v13)
        end

        if v12 then
            v12:SetAttribute("ConsoleKey", v11.Key)
            v12:AddTag("ConsoleHint")
        else
            warn(string.format("[Gamepad] no button at PlayerGui.%s -- its %s shortcut is unbound", table.concat(v11.Path, "."), v11.Key))
        end
    end
end

function t7._watchHints(p29) -- line: 308
    -- upvalues: CollectionService (copy)
    for _, v14 in ipairs(CollectionService:GetTagged("ConsoleHint")) do
        if v14:IsDescendantOf(p29.PlayerGui) then
            p29:_registerHint(v14)
        end
    end

    CollectionService:GetInstanceAddedSignal("ConsoleHint"):Connect(function(p30) -- line: 315
        -- upvalues: p29 (copy)
        if p30:IsDescendantOf(p29.PlayerGui) then
            p29:_registerHint(p30)
        end
    end)
    CollectionService:GetInstanceRemovedSignal("ConsoleHint"):Connect(function(p31) -- line: 321
        -- upvalues: p29 (copy)
        p29._hintButtons[p31] = nil

        if p31:IsA("GuiObject") then
            p29:_clearHint(p31)
        end
    end)
end

function t7._topWindow(p32) -- line: 329
    local Manager = p32.UI.Manager
    local v15 = Manager and Manager.Opened.Windows

    if v15 then
        for i = #v15, 1, -1 do
            local v16 = v15[i]
            local v17 = Manager.Elements[v16.Name]
            local v18 = v17 and v17.CloseButton

            if v16.Visible and v18 and v18.Parent then
                return v16, v17
            end
        end
    end

    return nil, nil
end

function t7._focusTopWindow(p33) -- line: 346
    -- upvalues: GuiService (copy)
    local _, v19 = p33:_topWindow()

    if not v19 then
        return false
    end

    local CloseButton = v19.CloseButton
    local t9 = {}

    p33._focusToken = t9
    task.spawn(function() -- line: 354
        -- upvalues: p33 (copy), CloseButton (copy), t9 (copy), GuiService (copy)
        local v20 = os.clock() + 1

        while true do
            if os.clock() < v20 then
                if p33._focusToken == t9 then
                    if CloseButton.Visible and CloseButton.AbsoluteSize.X > 0 and CloseButton.AbsoluteSize.Y > 0 then
                        GuiService.SelectedObject = CloseButton

                        return
                    end

                    task.wait()
                    continue
                end

                break
            end

            return
        end
    end)

    return true
end

function t7._topFrame(p34) -- line: 370
    local Manager = p34.UI.Manager
    local v21 = Manager and Manager.Opened.Frames

    return if v21 then v21[#v21] else nil
end

function t7._focusTopFrame(p35) -- line: 379
    -- upvalues: GuiService (copy)
    local v22 = p35:_topFrame()

    if not v22 then
        return false
    end

    v22.SelectionGroup = true
    v22.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
    v22.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
    v22.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
    v22.SelectionBehaviorRight = Enum.SelectionBehavior.Stop

    local t10 = {}

    p35._focusToken = t10
    task.spawn(function() -- line: 393
        -- upvalues: p35 (copy), v22 (copy), t10 (copy), GuiService (copy)
        local v23 = os.clock() + 1

        while true do
            if os.clock() < v23 then
                if p35._focusToken == t10 then
                    if v22.Visible and v22.AbsoluteSize.X > 0 and v22.AbsoluteSize.Y > 0 then
                        GuiService:Select(v22)

                        return
                    end

                    task.wait()
                    continue
                end

                break
            end

            return
        end
    end)

    return true
end

function t7._releaseFocus(p36) -- line: 410
    -- upvalues: GuiService (copy)
    p36._focusToken = nil

    local SelectedObject = GuiService.SelectedObject

    if SelectedObject and SelectedObject:IsDescendantOf(p36.PlayerGui) then
        GuiService.SelectedObject = nil
    end
end

function t7._focusNavBar(p37) -- line: 418
    -- upvalues: GuiService (copy), t1 (copy)
    for _, v24 in ipairs(t1) do
        local v25 = p37.PlayerGui

        for _, v26 in ipairs(v24) do
            v25 = v25 and v25:FindFirstChild(v26)
        end

        local GuiObject = v25 and v25:IsA("GuiObject") and v25.Visible and v25:FindFirstChild("Content")

        if GuiObject then
            for _, child in ipairs(GuiObject:GetChildren()) do
                local GuiObject = child:IsA("GuiObject") and child.Visible and child:FindFirstChildWhichIsA("GuiButton")

                if GuiObject and GuiObject.Visible and GuiObject.Selectable then
                    GuiService.SelectedObject = GuiObject

                    return true
                end
            end
        end
    end

    return false
end

function t7._refreshSelection(p38) -- line: 439
    -- upvalues: GamepadService (copy)
    if p38:IsGamepad() and not GamepadService.GamepadCursorEnabled and not (p38:_focusTopWindow() or p38:_focusTopFrame()) then
        local Backpack = p38.Controllers.Backpack

        if not (Backpack and Backpack.IsOpen) and not (p38._uiMode and p38:_focusNavBar()) then
            p38._uiMode = false
            p38:_releaseFocus()
        end
    end
end

function t7._onEnterUI(p39, p40) -- line: 460
    -- upvalues: GamepadService (copy)
    if p40 ~= Enum.UserInputState.Begin or p39._uiMode or GamepadService.GamepadCursorEnabled then
        return Enum.ContextActionResult.Pass
    end

    local Backpack = p39.Controllers.Backpack

    if p39:_topWindow() or p39:_topFrame() or Backpack and Backpack.IsOpen or not p39:_focusNavBar() then
        return Enum.ContextActionResult.Pass
    end

    p39._uiMode = true

    return Enum.ContextActionResult.Sink
end

function t7._onBack(p41, p42) -- line: 480
    -- upvalues: GamepadService (copy)
    if p42 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Pass
    end

    if GamepadService.GamepadCursorEnabled then
        GamepadService:DisableGamepadCursor()
        p41:_refreshSelection()
    else
        local _, v27 = p41:_topWindow()
        local v28 = if v27 then type(v27.Close) == "function" else nil

        if not v27 or not v28 then
            local v29 = p41:_topFrame()

            if v29 then
                local v30 = p41.UI.Manager.Elements[v29.Name]

                if v30 and type(v30.Close) == "function" then
                    p41.Modules.Sound.Play("UIClose")
                    v30:Close()

                    return Enum.ContextActionResult.Sink
                end
            end

            local Backpack = p41.Controllers.Backpack

            if not (Backpack and Backpack.IsOpen) then
                if not p41._uiMode then
                    return Enum.ContextActionResult.Pass
                end

                p41._uiMode = false
                p41:_releaseFocus()
            else
                Backpack:Close()
            end
        else
            p41.Modules.Sound.Play("UIClose")
            v27:Close()
        end
    end

    return Enum.ContextActionResult.Sink
end

function t7._onCursor(p43, p44) -- line: 523
    -- upvalues: GamepadService (copy)
    if p44 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Pass
    end

    if GamepadService.GamepadCursorEnabled then
        GamepadService:DisableGamepadCursor()
        p43:_refreshSelection()
    else
        p43:_releaseFocus()
        GamepadService:EnableGamepadCursor(nil)
    end

    return Enum.ContextActionResult.Sink
end

function t7._setGamepad(p45, p46) -- line: 539
    if p45._isGamepad == p46 then
        return
    end

    p45._isGamepad = p46
    p45:_refreshHints()
    p45:_refreshCloseLabels()

    if p46 then
        p45:_refreshSelection()
    else
        p45._uiMode = false
        p45:_releaseFocus()
    end

    p45.Changed:Fire(p46)
end

function t7.Init(p47) -- line: 558
    -- upvalues: ContextActionService (copy), Players (copy), UserInputService (copy), WaitFor (copy), ButtonR3 (copy), t2 (copy), t4 (copy)
    p47._hintButtons = {}
    p47._closeButtons = {}
    p47._boundHotkeys = {}
    p47._focusToken = nil
    p47._isGamepad = false
    p47._uiMode = false
    ContextActionService:BindActionAtPriority("ConsoleBack", function(_, p49) -- line: 566
        -- upvalues: p47 (copy)
        return p47:_onBack(p49)
    end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.ButtonB)
    ContextActionService:BindActionAtPriority("ConsoleCursor", function(_, p51) -- line: 570
        -- upvalues: p47 (copy)
        return p47:_onCursor(p51)
    end, false, Enum.ContextActionPriority.High.Value, ButtonR3)
    ContextActionService:BindActionAtPriority("ConsoleEnterUI", function(_, p53) -- line: 574
        -- upvalues: p47 (copy)
        return p47:_onEnterUI(p53)
    end, false, Enum.ContextActionPriority.High.Value, table.unpack(t2))
    UserInputService.LastInputTypeChanged:Connect(function() -- line: 578
        -- upvalues: p47 (copy)
        p47:_setGamepad(p47:IsGamepad())
    end)
    UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- line: 582
        -- upvalues: p47 (copy)
        p47:_setGamepad(p47:IsGamepad())
    end)

    local PlayerGui = WaitFor.Child(Players.LocalPlayer, "PlayerGui")

    if not PlayerGui then
        warn("[Gamepad] PlayerGui never arrived -- controller support stays off")

        return
    end

    p47.PlayerGui = PlayerGui

    local v33 = os.clock() + 30

    while os.clock() < v33 and not (p47.UI.Manager and p47.UI.OnFrameOpened) do
        task.wait()
    end

    if not (p47.UI.Manager and p47.UI.OnFrameOpened) then
        warn("[Gamepad] the UI framework never finished booting -- controller support stays off")
    else
        p47._isGamepad = p47:IsGamepad()

        for _, v34 in ipairs(t4) do
            local v35 = PlayerGui:FindFirstChild(v34)

            if v35 then
                p47:_sweep(v35)

                if v34 == "Windows" then
                    for _, child in ipairs(v35:GetChildren()) do
                        if child:IsA("GuiObject") and child:FindFirstChild("Close", true) then
                            child:GetPropertyChangedSignal("Visible"):Connect(function() -- line: 617
                                -- upvalues: p47 (copy)
                                task.defer(function() -- line: 618
                                    -- upvalues: p47 (copy)
                                    p47:_refreshSelection()
                                end)
                            end)
                        end
                    end
                end

                v35.DescendantAdded:Connect(function(p54) -- line: 625
                    -- upvalues: p47 (copy)
                    p47:_setSelectable(p54)
                end)
            else
                warn(string.format("[Gamepad] PlayerGui.%s is missing -- its buttons stay unreachable on a pad", v34))
            end
        end

        p47:_applyDefaultHints()
        p47:_watchHints()
        p47.UI.OnFrameOpened.Event:Connect(function() -- line: 633
            -- upvalues: p47 (copy)
            task.defer(function() -- line: 634
                -- upvalues: p47 (copy)
                p47:_refreshSelection()
            end)
        end)

        local Backpack = p47.Controllers.Backpack

        if Backpack then
            Backpack.StateChanged.Event:Connect(function() -- line: 641
                -- upvalues: p47 (copy)
                p47:_refreshSelection()
            end)
        end

        p47:_refreshHints()
        p47:_refreshCloseLabels()
        p47:_refreshSelection()
    end
end

return t7
