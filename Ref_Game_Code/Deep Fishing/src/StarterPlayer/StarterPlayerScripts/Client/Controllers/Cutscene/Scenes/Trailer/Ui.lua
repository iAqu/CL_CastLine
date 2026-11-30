-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Kit = require(script.Parent.Kit)
local Visuals = require(ReplicatedStorage.Shared.Utils.Text.Visuals)
local t1 = {}

t1.__index = t1

local v1 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy)
local v2 = Color3.fromRGB(110, 220, 255)
local FredokaOne = Enum.Font.FredokaOne

local function stroke(p1, p2, p3) -- line: 28
    local UIStroke = Instance.new("UIStroke")

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Thickness = p2
    UIStroke.Color = p3 or Color3.new(0, 0, 0)
    UIStroke.Parent = p1

    return UIStroke
end

local function label(p4, p5) -- line: 38
    local TextLabel = Instance.new("TextLabel")

    TextLabel.BackgroundTransparency = 1
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.ZIndex = 8

    for v3, v4 in pairs(p5) do
        TextLabel[v3] = v4
    end

    TextLabel.Parent = p4

    return TextLabel
end

local function gradient(p6, p7, p8) -- line: 51
    local UIGradient = Instance.new("UIGradient")

    UIGradient.Color = ColorSequence.new(p7, p8)
    UIGradient.Rotation = 90
    UIGradient.Parent = p6

    return UIGradient
end

local function inflate(p9, p10) -- line: 61
    local CurrentCamera = workspace.CurrentCamera
    local v6 = math.max((if CurrentCamera then CurrentCamera.ViewportSize.Y else 1080) * p10 / 100, 1)

    p9.TextScaled = false
    p9.TextSize = 100

    local Size = p9.Size

    p9.Size = UDim2.new(Size.X.Scale / v6, Size.X.Offset / v6, Size.Y.Scale / v6, Size.Y.Offset / v6)

    local UIScale = Instance.new("UIScale")

    UIScale.Name = "Inflate"
    UIScale.Scale = v6
    UIScale.Parent = p9

    return v6
end

function t1.new(p11) -- line: 75
    -- upvalues: Visuals (copy), t1 (copy)
    local self = setmetatable({}, t1)

    self.D = p11
    self.Gui = p11.Gui
    self.Painted = {}
    p11:Track(function() -- line: 80
        -- upvalues: self (copy), Visuals (copy)
        for v8 in pairs(self.Painted) do
            Visuals.Clear(v8)
        end
    end)

    return self
end

function t1:Counter() -- line: 90
    -- upvalues: RunService (copy), Kit (copy), v1 (copy), v2 (copy), label (copy), inflate (copy)
    local Frame = Instance.new("Frame")

    Frame.Name = "Counter"
    Frame.BackgroundTransparency = 1
    Frame.AnchorPoint = Vector2.new(0.5, 0)
    Frame.Position = UDim2.fromScale(0.5, 0.045)
    Frame.Size = UDim2.fromScale(0.5, 0.12)
    Frame.ZIndex = 8
    Frame.Visible = false
    Frame.Parent = self.Gui

    local UIScale = Instance.new("UIScale")

    UIScale.Parent = Frame

    local v9 = label(Frame, {
        Name = "Value",
        Text = "0m",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        FontFace = v1
    })
    local v10 = inflate(v9, 0.105)
    local UIStroke = Instance.new("UIStroke")

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Thickness = 0.07
    UIStroke.Color = Color3.new(0, 0, 0)
    UIStroke.Parent = v9

    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.Name = "Arrow"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.AnchorPoint = Vector2.new(1, 0.5)
    ImageLabel.Size = UDim2.fromScale(0.11, 0.8)
    ImageLabel.Image = "rbxassetid://16754356198"
    ImageLabel.ImageColor3 = v2
    ImageLabel.ScaleType = Enum.ScaleType.Fit
    ImageLabel.ZIndex = 8
    ImageLabel.Visible = false
    ImageLabel.Parent = Frame

    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")

    UIAspectRatioConstraint.AspectRatio = 1
    UIAspectRatioConstraint.Parent = ImageLabel

    local t3 = {
        Value = 0,
        Holder = Frame,
        Label = v9
    }
    local t4 = nil
    local n1 = 0

    local function show(p13) -- line: 132
        -- upvalues: Frame (copy), UIScale (copy), v9 (copy), v10 (copy), ImageLabel (copy), t3 (copy)
        t3.Value = p13
        v9.Text = tostring((math.floor(p13 + 0.5))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. "m"

        if ImageLabel.Visible then
            local v16 = v9.TextBounds.X * v10 / math.max(Frame.AbsoluteSize.X / UIScale.Scale, 1)

            ImageLabel.Position = UDim2.fromScale(0.5 - v16 / 2 - 0.008, 0.5)
        end
    end

    function t3.Show(_, p15) -- line: 142
        -- upvalues: Frame (copy), UIScale (copy), v9 (copy), UIStroke (copy), ImageLabel (copy), n1 (ref), Kit (copy), v2 (copy)
        local v17 = p15 == "Depth"

        v9.TextColor3 = if v17 then v2 else Color3.new(1, 1, 1)
        ImageLabel.Visible = v17
        n1 += 1
        Frame.Visible = true
        Frame.Rotation = 0
        v9.TextTransparency = 0
        UIStroke.Transparency = 0
        UIScale.Scale = 0.6
        Kit.tween(UIScale, 0.3, {
            Scale = 1
        }, Enum.EasingStyle.Back)
    end

    function t3.Set(_, p17) -- line: 154
        -- upvalues: t4 (ref), show (copy)
        t4 = nil
        show(p17)
    end

    function t3.Run(_, p19, p20, p21, p22) -- line: 159
        -- upvalues: Frame (copy), t4 (ref), show (copy), RunService (copy), Kit (copy)
        local elapsed = os.clock()
        local t5 = {}

        t4 = t5
        show(p19)

        local connection

        connection = RunService.RenderStepped:Connect(function() -- line: 165
            -- upvalues: p19 (copy), p20 (copy), p21 (copy), p22 (copy), elapsed (copy), t5 (copy), connection (ref), Frame (copy), t4 (ref), show (copy), Kit (copy)
            if t4 ~= t5 or not Frame.Parent then
                connection:Disconnect()

                return
            end

            local v20 = math.clamp((os.clock() - elapsed) / p21, 0, 1)

            show(p19 + (p20 - p19) * Kit.ease(v20, p22 or Enum.EasingStyle.Quart, Enum.EasingDirection.Out))

            if v20 >= 1 then
                connection:Disconnect()
            end
        end)
    end

    function t3.Pop(_, p24) -- line: 177
        -- upvalues: UIScale (copy), Kit (copy)
        UIScale.Scale = 1 + (p24 or 0.25)
        Kit.tween(UIScale, 0.35, {
            Scale = 1
        }, Enum.EasingStyle.Back)
    end

    function t3.Droop(_) -- line: 182
        -- upvalues: Frame (copy), Kit (copy)
        Kit.tween(Frame, 0.5, {
            Rotation = -8
        }, Enum.EasingStyle.Back)
    end

    function t3.Hide(_, p27) -- line: 185
        -- upvalues: Frame (copy), v9 (copy), UIStroke (copy), t4 (ref), n1 (ref), Kit (copy)
        t4 = nil
        p27 = p27 or 0.2
        Kit.tween(v9, p27, {
            TextTransparency = 1
        })
        Kit.tween(UIStroke, p27, {
            Transparency = 1
        })

        local v24 = n1

        task.delay(p27, function() -- line: 191
            -- upvalues: v24 (copy), Frame (copy), n1 (ref)
            if n1 == v24 then
                Frame.Visible = false
                Frame.Rotation = 0
            end
        end)
    end

    return t3
end

function t1:Rarity(p29, p30) -- line: 202
    -- upvalues: Kit (copy), Visuals (copy), FredokaOne (copy), label (copy), inflate (copy)
    local Frame = Instance.new("Frame")

    Frame.Name = "Rarity"
    Frame.BackgroundTransparency = 1
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.83)
    Frame.Size = UDim2.fromScale(0.7, 0.15)
    Frame.ZIndex = 8
    Frame.Parent = self.Gui

    local UIScale = Instance.new("UIScale")

    UIScale.Scale = 1.5
    UIScale.Parent = Frame

    local v25 = label(Frame, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Font = FredokaOne,
        Text = string.upper(p30 or p29)
    })

    inflate(v25, 0.14)

    local v26 = Color3.fromRGB(12, 8, 20)
    local UIStroke = Instance.new("UIStroke")

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Thickness = 0.06
    UIStroke.Color = v26 or Color3.new(0, 0, 0)
    UIStroke.Parent = v25

    if not Visuals.PaintRarity(v25, p29) then
        local v27 = v25.TextColor3:Lerp(Color3.new(1, 1, 1), 0.45)
        local TextColor3 = v25.TextColor3
        local UIGradient = Instance.new("UIGradient")

        UIGradient.Color = ColorSequence.new(v27, TextColor3)
        UIGradient.Rotation = 90
        UIGradient.Parent = v25
        v25.TextColor3 = Color3.new(1, 1, 1)
    end

    self.Painted[v25] = true
    Kit.tween(UIScale, 0.22, {
        Scale = 1
    }, Enum.EasingStyle.Back)

    return function(p31) -- line: 230
        -- upvalues: self (copy), Frame (copy), UIScale (copy), v25 (copy), Kit (copy), Visuals (copy)
        p31 = p31 or 0.2
        Kit.tween(UIScale, p31, {
            Scale = 0.85
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        Kit.tween(v25, p31, {
            TextTransparency = 1
        })

        local UIStroke = v25:FindFirstChildOfClass("UIStroke")

        if UIStroke then
            Kit.tween(UIStroke, p31, {
                Transparency = 1
            })
        end

        task.delay(p31 + 0.05, function() -- line: 238
            -- upvalues: self (copy), Frame (copy), v25 (copy), Visuals (copy)
            self.Painted[v25] = nil
            Visuals.Clear(v25)
            Frame:Destroy()
        end)
    end
end

function t1:Tag(p33, p34, p35) -- line: 247
    -- upvalues: Kit (copy), Visuals (copy), FredokaOne (copy), label (copy), inflate (copy)
    local v29 = label(self.Gui, {
        Name = "Tag",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale((p35 or Vector2.new(0.5, 0.78)).X, (p35 or Vector2.new(0.5, 0.78)).Y),
        Size = UDim2.fromScale(0.4, 0.1),
        Font = FredokaOne,
        Text = string.upper(p33),
        TextColor3 = p34
    })
    local v30 = Color3.fromRGB(10, 10, 16)
    local UIStroke = Instance.new("UIStroke")

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Thickness = 0.07
    UIStroke.Color = v30 or Color3.new(0, 0, 0)
    UIStroke.Parent = v29

    local v31 = inflate(v29, 0.095)

    if Visuals.PaintMutation(v29, p33) then
        self.Painted[v29] = true
    end

    local Inflate = v29:FindFirstChild("Inflate")

    Inflate.Scale = 0.4 * v31
    Kit.tween(Inflate, 0.25, {
        Scale = v31
    }, Enum.EasingStyle.Back)

    return function(p36) -- line: 265
        -- upvalues: self (copy), v29 (copy), Kit (copy), Visuals (copy)
        p36 = p36 or 0.12
        Kit.tween(v29, p36, {
            TextTransparency = 1
        })

        local UIStroke = v29:FindFirstChildOfClass("UIStroke")

        if UIStroke then
            Kit.tween(UIStroke, p36, {
                Transparency = 1
            })
        end

        task.delay(p36 + 0.05, function() -- line: 272
            -- upvalues: self (copy), v29 (copy), Visuals (copy)
            self.Painted[v29] = nil
            Visuals.Clear(v29)
            v29:Destroy()
        end)
    end
end

function t1:ExclusiveCard(p38, p39) -- line: 283
    -- upvalues: Kit (copy), Visuals (copy), v1 (copy), label (copy), inflate (copy)
    local Frame = Instance.new("Frame")

    Frame.Name = "ExclusiveCard"
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.ZIndex = 8
    Frame.Parent = self.Gui

    local Frame2 = Instance.new("Frame")

    Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame2.Position = UDim2.fromScale(-0.5, 0.74)
    Frame2.Size = UDim2.fromScale(1, 0.2)
    Frame2.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame2.BackgroundTransparency = 0.35
    Frame2.BorderSizePixel = 0
    Frame2.ZIndex = 8
    Frame2.Parent = Frame

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Transparency = Kit.seq({
        { 0, 1 },
        { 0.18, 0.1 },
        { 0.82, 0.1 },
        { 1, 1 }
    })
    UIGradient.Parent = Frame2
    Kit.tween(Frame2, 0.45, {
        Position = UDim2.fromScale(0.5, 0.74)
    }, Enum.EasingStyle.Quint)

    for _, v33 in ipairs({ 0.64, 0.84 }) do
        local Frame2 = Instance.new("Frame")

        Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame2.Position = UDim2.fromScale(0.5, v33)
        Frame2.Size = UDim2.fromScale(0, 0.005)
        Frame2.BackgroundColor3 = p39
        Frame2.BorderSizePixel = 0
        Frame2.ZIndex = 9
        Frame2.Parent = Frame

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Transparency = Kit.seq({
            { 0, 1 },
            { 0.25, 0 },
            { 0.75, 0 },
            { 1, 1 }
        })
        UIGradient.Parent = Frame2
        Kit.tween(Frame2, 0.5, {
            Size = UDim2.fromScale(0.8, 0.005)
        }, Enum.EasingStyle.Quart)
    end

    local v34 = label(Frame, {
        TextTransparency = 1,
        ZIndex = 10,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.655),
        Size = UDim2.fromScale(0.62, 0.055),
        FontFace = v1,
        Text = string.upper(p38)
    })
    local v35 = Color3.fromRGB(10, 10, 16)
    local UIStroke = Instance.new("UIStroke")

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Thickness = 0.06
    UIStroke.Color = v35 or Color3.new(0, 0, 0)
    UIStroke.Parent = v34
    task.delay(0.1, function() -- line: 327
        -- upvalues: v34 (copy), Kit (copy)
        if v34.Parent then
            Kit.tween(v34, 0.25, {
                TextTransparency = 0
            })
        end
    end)

    local v36 = label(Frame, {
        Text = "EXCLUSIVE",
        ZIndex = 10,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.715),
        Size = UDim2.fromScale(0.74, 0.12),
        FontFace = v1
    })
    local v37 = Color3.fromRGB(14, 6, 24)
    local UIStroke2 = Instance.new("UIStroke")

    UIStroke2.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke2.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke2.Thickness = 0.05
    UIStroke2.Color = v37 or Color3.new(0, 0, 0)
    UIStroke2.Parent = v36

    local v38 = inflate(v36, 0.12)

    local function bare() -- line: 342
        -- upvalues: v36 (copy)
        local clone = v36:Clone()

        for _, child in ipairs(clone:GetChildren()) do
            if child.Name ~= "Inflate" then
                child:Destroy()
            end
        end

        return clone
    end

    for v39, v40 in ipairs({
            p39,
            Color3.fromRGB(90, 235, 255)
        }) do
        local v41 = bare()

        v41.TextColor3 = v40
        v41.TextTransparency = 0.35
        v41.ZIndex = 9

        local v42 = v39 == 1 and -1 or 1

        v41.Position = UDim2.fromScale(v42 * 0.02 + 0.5, 0.715)
        v41.Parent = Frame
        Kit.tween(v41, 0.3, {
            TextTransparency = 1,
            Position = UDim2.fromScale(0.5, 0.715)
        }, Enum.EasingStyle.Quad)
    end

    Visuals.PaintRarity(v36, "Exclusive")
    self.Painted[v36] = true

    local Inflate = v36:FindFirstChild("Inflate")

    Inflate.Scale = 1.8 * v38
    Kit.tween(Inflate, 0.25, {
        Scale = v38
    }, Enum.EasingStyle.Back)

    local v43 = bare()

    v43.TextColor3 = Color3.new(1, 1, 1)
    v43.TextTransparency = 0.1
    v43.ZIndex = 11

    local UIGradient2 = Instance.new("UIGradient")

    UIGradient2.Transparency = Kit.seq({
        { 0, 1 },
        { 0.42, 1 },
        { 0.5, 0.15 },
        { 0.58, 1 },
        { 1, 1 }
    })
    UIGradient2.Offset = Vector2.new(-1, 0)
    UIGradient2.Rotation = 15
    UIGradient2.Parent = v43
    v43.Parent = Frame
    task.delay(0.25, function() -- line: 377
        -- upvalues: v43 (copy), UIGradient2 (copy), Kit (copy)
        if v43.Parent then
            Kit.tween(UIGradient2, 0.8, {
                Offset = Vector2.new(1, 0)
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
        end
    end)

    return function(p40) -- line: 382
        -- upvalues: self (copy), Frame (copy), v36 (copy), Kit (copy), Visuals (copy)
        p40 = p40 or 0.25

        for _, descendant in ipairs(Frame:GetDescendants()) do
            if descendant:IsA("TextLabel") then
                Kit.tween(descendant, p40, {
                    TextTransparency = 1
                })
            elseif descendant:IsA("UIStroke") then
                Kit.tween(descendant, p40, {
                    Transparency = 1
                })
            elseif descendant:IsA("Frame") then
                Kit.tween(descendant, p40, {
                    BackgroundTransparency = 1
                })
            end
        end

        task.delay(p40 + 0.05, function() -- line: 393
            -- upvalues: self (copy), Frame (copy), v36 (copy), Visuals (copy)
            self.Painted[v36] = nil
            Visuals.Clear(v36)
            Frame:Destroy()
        end)
    end
end

return t1
