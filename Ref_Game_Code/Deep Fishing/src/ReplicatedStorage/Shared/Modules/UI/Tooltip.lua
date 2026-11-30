-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local t1 = {}
local v1 = Vector2.new(20, 20)
local t2
local v2 = false
local n1 = 0
local t3, v3, v4
local t4 = {}

local function visuals() -- line: 68
    -- upvalues: ReplicatedStorage (copy)
    return require(ReplicatedStorage.Shared.Utils.Text.Visuals)
end

local function child(p1, p2) -- line: 72
    return if p1 then p1:FindFirstChild(p2) else nil
end

local function resolve() -- line: 78
    -- upvalues: Players (copy), t2 (ref), v2 (ref)
    if t2 and t2.Frame.Parent then
        return t2
    end

    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local Tooltip = PlayerGui and PlayerGui:FindFirstChild("Tooltip")
    local Tooltip2 = Tooltip and Tooltip:FindFirstChild("Tooltip")

    if Tooltip2 then
        for _, child in ipairs(Tooltip:GetChildren()) do
            if child ~= Tooltip2 and child:IsA("GuiObject") then
                child:Destroy()
            end
        end

        Tooltip2.Visible = false

        local Header = Tooltip2:FindFirstChild("Header")
        local Info = if Header then Header:FindFirstChild("Info") else nil
        local TitleRow = if Info then Info:FindFirstChild("TitleRow") else nil
        local Body = Tooltip2:FindFirstChild("Body")
        local Hint = if Body then Body:FindFirstChild("Hint") else nil
        local t5 = {
            Screen = Tooltip,
            Frame = Tooltip2,
            Scale = Tooltip2:FindFirstChildOfClass("UIScale"),
            Header = Header
        }

        t5.HeaderColor = Header and Header.BackgroundColor3
        t5.IconTile = if Header then Header:FindFirstChild("IconTile") else nil
        t5.Info = Info
        t5.InfoSize = Info and Info.Size

        local Title = if TitleRow then TitleRow:FindFirstChild("Title") else nil

        if not Title then
            Title = if Info then Info:FindFirstChild("Title") else nil
        end

        t5.Title = Title
        t5.Owned = if TitleRow then TitleRow:FindFirstChild("Owned") else nil
        t5.Rarity = if Info then Info:FindFirstChild("Rarity") else nil

        if Body then
            t5.Description = Body:FindFirstChild("Description")
            t5.Slots = Body:FindFirstChild("Slots")
            t5.Lines = Body:FindFirstChild("Lines")
        else
            t5.Description = nil
            t5.Slots = nil
            t5.Lines = nil
        end

        t5.Hint = Hint
        t5.HintColor = Hint and Hint.TextColor3

        local IconTile = t5.IconTile

        t5.Icon = if IconTile then IconTile:FindFirstChild("Icon") else nil

        local Slots = t5.Slots

        t5.SlotTemplate = if Slots then Slots:FindFirstChild("Slot") else nil

        local Lines = t5.Lines

        t5.LineTemplate = if Lines then Lines:FindFirstChild("Line") else nil

        for _, v5 in ipairs({
                t5.Slots,
                t5.Lines
            }) do
            for _, v6 in ipairs(v5 and v5:GetChildren() or {}) do
                if v6:IsA("GuiObject") and v6 ~= t5.SlotTemplate and v6 ~= t5.LineTemplate then
                    v6:Destroy()
                end
            end
        end

        if t5.SlotTemplate then
            t5.SlotTemplate.Visible = false
        end

        if t5.LineTemplate then
            t5.LineTemplate.Visible = false
        end

        t2 = t5

        return t5
    end

    if not v2 then
        v2 = true
        warn("tooltip_template_missing: PlayerGui.Tooltip.Tooltip")
    end

    return nil
end

local function textOf(p3) -- line: 144
    if not p3 then
        return nil
    end

    if p3:IsA("TextLabel") then
        return p3
    end

    return p3:FindFirstChildWhichIsA("TextLabel")
end

local function setText(p4, p5) -- line: 154
    if not (p4 and p4:IsA("GuiObject")) then
        return
    end

    local v7 = p5 ~= nil and p5 ~= ""

    p4.Visible = v7

    local v8 = if not p4 then nil elseif p4:IsA("TextLabel") then p4 else p4:FindFirstChildWhichIsA("TextLabel")

    if v8 and v7 then
        v8.Text = p5
    end
end

local function clearClones() -- line: 166
    -- upvalues: t4 (copy)
    for _, v9 in ipairs(t4) do
        v9:Destroy()
    end

    table.clear(t4)
end

local function fill(p6, p7) -- line: 173
    -- upvalues: ReplicatedStorage (copy), t4 (copy)
    local Visuals = require(ReplicatedStorage.Shared.Utils.Text.Visuals)

    for _, v10 in ipairs(t4) do
        v10:Destroy()
    end

    table.clear(t4)

    if p6.Title then
        local v11 = p7.Title or ""

        p6.Title.RichText = string.find(v11, "<font", 1, true) ~= nil
        p6.Title.Text = v11
    end

    if p6.Header then
        if p7.Rarity then
            Visuals.PaintRarity(p6.Header, p7.Rarity)
        else
            Visuals.Clear(p6.Header)
            p6.Header.BackgroundColor3 = p6.HeaderColor
        end
    end

    local Rarity = p6.Rarity
    local v12 = p7.RarityText or p7.Rarity

    if Rarity and Rarity:IsA("GuiObject") then
        local v13 = v12 ~= nil and v12 ~= ""

        Rarity.Visible = v13

        if Rarity then
            if not Rarity:IsA("TextLabel") then
                Rarity = Rarity:FindFirstChildWhichIsA("TextLabel")
            end
        else
            Rarity = nil
        end

        if Rarity and v13 then
            Rarity.Text = v12
        end
    end

    local Owned = p6.Owned
    local Owned2 = p7.Owned

    if Owned and Owned:IsA("GuiObject") then
        local v14 = Owned2 ~= nil and Owned2 ~= ""

        Owned.Visible = v14

        if Owned then
            if not Owned:IsA("TextLabel") then
                Owned = Owned:FindFirstChildWhichIsA("TextLabel")
            end
        else
            Owned = nil
        end

        if Owned and v14 then
            Owned.Text = Owned2
        end
    end

    local v15 = p7.Icon ~= nil and p7.Icon ~= ""

    if p6.IconTile then
        p6.IconTile.Visible = v15
    end

    if p6.Icon and v15 then
        p6.Icon.Image = p7.Icon
    end

    if p6.Info and p6.InfoSize then
        local Info = p6.Info

        if v15 then
            Info.Size = p6.InfoSize
        elseif p6.IconTile then
            Info.Size = UDim2.new(1, 0, p6.InfoSize.Y.Scale, p6.InfoSize.Y.Offset)
        else
            Info.Size = p6.InfoSize
        end
    end

    if p6.Description then
        local Description = p7.Description
        local Description2 = p6.Description

        if Description ~= nil then
            Description2.Visible = Description ~= ""
        else
            Description2.Visible = false
        end

        p6.Description.Text = Description or ""
    end

    local Slots = p7.Slots

    if p6.Slots then
        local Slots2 = p6.Slots

        if Slots ~= nil then
            if #Slots > 0 then
                Slots2.Visible = p6.SlotTemplate ~= nil
            else
                Slots2.Visible = false
            end
        else
            Slots2.Visible = false
        end

        if p6.Slots.Visible then
            for v16, v17 in ipairs(Slots) do
                local clone = p6.SlotTemplate:Clone()

                clone.Name = "Slot" .. v16
                clone.LayoutOrder = v16
                clone.Visible = true

                local Icon = clone:FindFirstChild("Icon")

                if Icon and Icon:IsA("ImageLabel") then
                    Icon.Image = v17.Icon or ""
                end

                local Odds = clone:FindFirstChild("Odds")
                local Text = v17.Text

                if Odds and Odds:IsA("GuiObject") then
                    local v18 = Text ~= nil and Text ~= ""

                    Odds.Visible = v18

                    if not Odds:IsA("TextLabel") then
                        Odds = Odds:FindFirstChildWhichIsA("TextLabel")
                    end

                    if Odds and v18 then
                        Odds.Text = Text
                    end
                end

                local UIStroke = clone:FindFirstChildOfClass("UIStroke")

                if UIStroke and v17.Rarity then
                    Visuals.PaintRarity(UIStroke, v17.Rarity)
                end

                clone.Parent = p6.Slots
                table.insert(t4, clone)
            end
        end
    end

    local Lines = p7.Lines

    if p6.Lines then
        local Lines2 = p6.Lines

        if Lines ~= nil then
            if #Lines > 0 then
                Lines2.Visible = p6.LineTemplate ~= nil
            else
                Lines2.Visible = false
            end
        else
            Lines2.Visible = false
        end

        if p6.Lines.Visible then
            for v19, v20 in ipairs(Lines) do
                local clone = p6.LineTemplate:Clone()

                clone.Name = "Line" .. v19
                clone.LayoutOrder = v19
                clone.Visible = true

                local v21 = if not clone then nil elseif clone:IsA("TextLabel") then clone else clone:FindFirstChildWhichIsA("TextLabel")

                if v21 then
                    v21.Text = v20
                end

                clone.Parent = p6.Lines
                table.insert(t4, clone)
            end
        end
    end

    if p6.Hint then
        local Hint = p6.Hint

        if p7.Hint ~= nil then
            Hint.Visible = p7.Hint ~= ""
        else
            Hint.Visible = false
        end

        p6.Hint.Text = p7.Hint or ""
        p6.Hint.TextColor3 = p7.HintColor or p6.HintColor
    end
end

local function onScreen(p8) -- line: 264
    if not p8.Parent then
        return false
    end

    local v22 = p8

    while v22 do
        if v22:IsA("GuiObject") then
            if not v22.Visible then
                return false
            end
        elseif v22:IsA("LayerCollector") then
            return v22.Enabled and v22:IsDescendantOf(game)
        end

        v22 = v22.Parent
    end

    return false
end

local function applyScale(p9) -- line: 282
    -- upvalues: UserInputService (copy)
    local Scale = p9.Scale

    if Scale then
        local AbsoluteSize = p9.Screen.AbsoluteSize

        if not (AbsoluteSize.Y <= 0) then
            local v24 = math.clamp(AbsoluteSize.Y / 1080, 0.6, 1.5)

            if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then
                v24 *= 1.3
            end

            local Offset = p9.Frame.Size.X.Offset

            Scale.Scale = if Offset > 0 then math.min(v24, AbsoluteSize.X * 0.9 / Offset) else v24
        end
    end
end

local function place(p10) -- line: 302
    -- upvalues: UserInputService (copy), t1 (copy), v1 (copy), t3 (ref), v4 (ref), onScreen (copy)
    local t6 = t3

    if t6 then
        if not t6.Source or onScreen(t6.Source) then
            local Frame = p10.Frame
            local AbsoluteSize = Frame.AbsoluteSize
            local AbsoluteSize2 = p10.Screen.AbsoluteSize
            local Anchor = t6.Anchor
            local v26, v27

            if Anchor then
                local AbsolutePosition, AbsoluteSize3 = Anchor.AbsolutePosition, Anchor.AbsoluteSize

                v26 = AbsolutePosition.X + AbsoluteSize3.X + 12

                if v26 + AbsoluteSize.X > AbsoluteSize2.X - 8 then
                    v26 = AbsolutePosition.X - 12 - AbsoluteSize.X
                end

                v27 = AbsolutePosition.Y
            else
                local v28 = t6.Point or UserInputService:GetMouseLocation()

                v26 = v28.X + v1.X

                if v26 + AbsoluteSize.X > AbsoluteSize2.X - 8 then
                    v26 = v28.X - v1.X - AbsoluteSize.X
                end

                v27 = v28.Y + v1.Y

                if v27 + AbsoluteSize.Y > AbsoluteSize2.Y - 8 then
                    v27 = v28.Y - v1.Y - AbsoluteSize.Y
                end
            end

            local v31 = math.clamp(v26, 8, (math.max(AbsoluteSize2.X - AbsoluteSize.X - 8, 8)))
            local v34 = math.clamp(v27, 8, (math.max(AbsoluteSize2.Y - AbsoluteSize.Y - 8, 8)))
            local v35 = Vector2.new(math.round(v31), (math.round(v34)))

            if v35 ~= v4 then
                v4 = v35
                Frame.Position = UDim2.fromOffset(v35.X, v35.Y)
            end
        else
            t1:Hide()
        end
    end
end

function t1.Show(_, p12, p13, p14, p15) -- line: 348
    -- upvalues: RunService (copy), n1 (ref), t3 (ref), v3 (ref), v4 (ref), resolve (copy), fill (copy), applyScale (copy), place (copy)
    local v36 = resolve()

    if v36 and type(p12) == "table" then
        n1 += 1
        t3 = {
            Token = n1,
            Source = p13,
            Anchor = p14,
            Point = p15
        }
        fill(v36, p12)
        applyScale(v36)
        v36.Frame.Visible = true
        v4 = nil
        place(v36)

        if t3 and t3.Token == n1 then
            v3 = v3 or RunService.RenderStepped:Connect(function() -- line: 366
                -- upvalues: resolve (copy), place (copy)
                local v37 = resolve()

                if v37 then
                    place(v37)
                end
            end)

            return n1
        end
    end

    return nil
end

function t1.Hide(_, p17) -- line: 377
    -- upvalues: t2 (ref), t3 (ref), v3 (ref)
    if p17 and (not t3 or t3.Token ~= p17) then
        return
    end

    t3 = nil

    if v3 then
        v3:Disconnect()
        v3 = nil
    end

    local t7 = t2

    if t7 and t7.Frame.Parent then
        t7.Frame.Visible = false
    end
end

function t1.IsShowing(_, p19) -- line: 392
    -- upvalues: t3 (ref)
    if t3 == nil then
        return false
    end

    if p19 == nil then
        return true
    end

    return t3.Token == p19
end

function t1.Frame(_) -- line: 396
    -- upvalues: resolve (copy)
    local v38 = resolve()

    return v38 and v38.Frame
end

function t1.Bind(p21, p22, p23, p24) -- line: 403
    -- upvalues: GuiService (copy), UserInputService (copy)
    local v39
    local t8 = {}

    local function close() -- line: 406
        -- upvalues: p21 (copy), v39 (ref)
        if not v39 then
            return
        end

        p21:Hide(v39)
        v39 = nil
    end

    local function open(p25, p26) -- line: 412
        -- upvalues: p21 (copy), p22 (copy), p23 (copy), v39 (ref)
        if v39 then
            p21:Hide(v39)
            v39 = nil
        end

        local v42 = p23()

        if not v42 then
            return nil
        end

        v39 = p21:Show(v42, p22, p25, p26)

        return v39
    end

    table.insert(t8, p22.MouseEnter:Connect(function() -- line: 421
        -- upvalues: p21 (copy), p22 (copy), p23 (copy), v39 (ref), UserInputService (copy)
        if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
            return
        end

        if v39 then
            p21:Hide(v39)
            v39 = nil
        end

        local v45 = p23()

        if v45 then
            v39 = p21:Show(v45, p22, nil, nil)
        end
    end))
    table.insert(t8, p22.MouseLeave:Connect(close))
    table.insert(t8, p22.SelectionGained:Connect(function() -- line: 429
        -- upvalues: p21 (copy), p22 (copy), p23 (copy), v39 (ref)
        if v39 then
            p21:Hide(v39)
            v39 = nil
        end

        local v48 = p23()

        if v48 then
            v39 = p21:Show(v48, p22, p22, nil)
        end
    end))
    table.insert(t8, p22.SelectionLost:Connect(close))

    if p24 and p24.Touch then
        table.insert(t8, p22.InputBegan:Connect(function(p27) -- line: 434
            -- upvalues: p21 (copy), p22 (copy), p23 (copy), v39 (ref), GuiService (copy)
            if p27.UserInputType ~= Enum.UserInputType.Touch then
                return
            end

            local GuiInset = GuiService:GetGuiInset()
            local v50 = Vector2.new(p27.Position.X, p27.Position.Y) + GuiInset

            if v39 then
                p21:Hide(v39)
                v39 = nil
            end

            local v52 = p23()
            local v53

            if v52 then
                v39 = p21:Show(v52, p22, nil, v50)
                v53 = v39
            end

            if not v53 then
                return
            end

            task.delay(3, function() -- line: 442
                -- upvalues: v53 (ref), p21 (copy)
                p21:Hide(v53)
            end)
        end))
    end

    return function() -- line: 448
        -- upvalues: p21 (copy), v39 (ref), t8 (copy)
        if v39 then
            p21:Hide(v39)
            v39 = nil
        end

        for _, v55 in ipairs(t8) do
            v55:Disconnect()
        end

        table.clear(t8)
    end
end

return t1
