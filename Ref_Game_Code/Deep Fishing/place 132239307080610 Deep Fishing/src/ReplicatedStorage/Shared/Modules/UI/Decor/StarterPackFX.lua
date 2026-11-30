-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Sound = require(ReplicatedStorage.Shared.Modules.Sound)
local v1 = Color3.fromRGB(8, 24, 48)
local v2 = Color3.fromRGB(150, 235, 255)
local t1 = {
    {
        X = 0.14,
        Width = 0.06,
        Rotation = 22,
        Opacity = 0.65
    },
    {
        X = 0.37,
        Width = 0.11,
        Rotation = 18,
        Opacity = 0.5
    },
    {
        X = 0.6,
        Width = 0.05,
        Rotation = 25,
        Opacity = 0.7
    },
    {
        X = 0.8,
        Width = 0.09,
        Rotation = 20,
        Opacity = 0.55
    }
}
local t2 = {
    {
        X = 0.22,
        Width = 0.05,
        Rotation = 24,
        Opacity = 0.45
    },
    {
        X = 0.5,
        Width = 0.08,
        Rotation = 19,
        Opacity = 0.35
    },
    {
        X = 0.74,
        Width = 0.04,
        Rotation = 26,
        Opacity = 0.5
    }
}
local t3 = {
    5, 9
}
local v3 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.75, 0.2),
    NumberSequenceKeypoint.new(1, 0.75)
})
local v4 = Color3.fromRGB(200, 245, 255)
local v5 = Color3.fromRGB(220, 250, 255)
local t4 = {
    0.008, 0.02
}
local t5 = {
    1.2, 2.2
}
local t6 = {
    0.04, 0.08
}
local t7 = {
    3.5, 6
}
local t8 = {
    0.3, 2.2
}
local t9 = {
    0.04, 0.09
}
local t10 = {
    1, 1.3
}
local t11 = {
    0.25, 0.7
}
local t12 = {
    0.9, 1.5
}
local t13 = {
    0.035, 0.06
}
local t14 = {
    2.6, 3.4
}
local t15 = {
    3.8, 5
}
local t16 = {
    2.5, 3.5
}
local v6 = Color3.fromRGB(110, 255, 90)
local v7 = Vector2.new(2.2, 3.4)
local t17 = {
    0.1, 0.45
}
local v8 = Color3.fromRGB(170, 255, 150)
local t18 = {
    {
        Delay = 0,
        Opacity = 0.9,
        Thickness = 0.05
    },
    {
        Delay = 0.28,
        Opacity = 0.55,
        Thickness = 0.035
    }
}
local t19 = {
    2.2, 3.4
}
local t20 = {
    0.4, 1.6
}
local v9 = Random.new()
local t21 = {}

local function roll(p1) -- line: 133
    -- upvalues: v9 (copy)
    return v9:NextNumber(p1[1], p1[2])
end

local function easeOut(p2) -- line: 137
    return 1 - (1 - p2) ^ 3
end

local function easeInOut(p3) -- line: 141
    return (1 - math.cos(3.141592653589793 * p3)) / 2
end

local function softBack(p4, p5) -- line: 146
    local v11 = p4 - 1

    return (p5 + 1) * v11 * v11 * v11 + 1 + p5 * v11 * v11
end

local function playPitched(p6, p7, p8) -- line: 151
    -- upvalues: Sound (copy)
    Sound.Play({
        Name = p6,
        Volume = p7,
        PlaybackSpeed = p8
    })
end

local function round(p9) -- line: 155
    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(0.5, 0)
    UICorner.Parent = p9
end

local function copyCorner(p10, p11) -- line: 161
    local UICorner = p10:FindFirstChildOfClass("UICorner")

    if UICorner then
        UICorner:Clone().Parent = p11
    end
end

local function centreIn(p12, p13) -- line: 168
    local AbsoluteSize = p13.AbsoluteSize

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return 0.5, 0.5
    end

    local v12 = p12.AbsolutePosition + p12.AbsoluteSize / 2 - p13.AbsolutePosition

    return v12.X / AbsoluteSize.X, v12.Y / AbsoluteSize.Y
end

local function bandGradient(p14, p15) -- line: 177
    local UIGradient = Instance.new("UIGradient")

    UIGradient.Rotation = 20
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5 - p14, 1),
        NumberSequenceKeypoint.new(0.5 - p14 * 0.5, 1 - (1 - p15) * 0.5),
        NumberSequenceKeypoint.new(0.5, p15),
        NumberSequenceKeypoint.new(p14 * 0.5 + 0.5, 1 - (1 - p15) * 0.5),
        NumberSequenceKeypoint.new(p14 + 0.5, 1),
        NumberSequenceKeypoint.new(1, 1)
    })

    return UIGradient
end

local function waterLayer(p16) -- line: 192
    -- upvalues: v3 (copy)
    local CanvasGroup = Instance.new("CanvasGroup")

    CanvasGroup.Name = "__FXWater"
    CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5)
    CanvasGroup.Position = UDim2.fromScale(0.5, 0.5)
    CanvasGroup.Size = UDim2.fromScale(1, 1)
    CanvasGroup.BackgroundTransparency = 1
    CanvasGroup.ZIndex = 0

    local UICorner = p16:FindFirstChildOfClass("UICorner")

    if UICorner then
        UICorner:Clone().Parent = CanvasGroup
    end

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Rotation = 90
    UIGradient.Transparency = v3
    UIGradient.Parent = CanvasGroup
    CanvasGroup.Parent = p16

    return CanvasGroup
end

local function newBubble(p17) -- line: 209
    -- upvalues: v4 (copy), v5 (copy)
    local Frame = Instance.new("Frame")

    Frame.Name = "__FXBubble"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.SizeConstraint = Enum.SizeConstraint.RelativeYY
    Frame.BackgroundColor3 = v4
    Frame.BorderSizePixel = 0
    Frame.ZIndex = 0
    Frame.Visible = false

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(0.5, 0)
    UICorner.Parent = Frame

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = v5
    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.Thickness = 0.09
    UIStroke.Parent = Frame

    local Frame2 = Instance.new("Frame")

    Frame2.Name = "Shine"
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame2.Position = UDim2.fromScale(0.32, 0.3)
    Frame2.Size = UDim2.fromScale(0.26, 0.26)
    Frame2.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame2.BorderSizePixel = 0
    Frame2.ZIndex = 0

    local UICorner2 = Instance.new("UICorner")

    UICorner2.CornerRadius = UDim.new(0.5, 0)
    UICorner2.Parent = Frame2
    Frame2.Parent = Frame
    Frame.Parent = p17

    return {
        Frame = Frame,
        Rim = UIStroke,
        Shine = Frame2
    }
end

local function drawBubble(p18, p19, p20, p21, p22) -- line: 238
    p18.Frame.Position = UDim2.fromScale(p19, p20)
    p18.Frame.Size = UDim2.fromScale(p21, p21)
    p18.Frame.BackgroundTransparency = 1 - p22 * 0.3
    p18.Rim.Transparency = 1 - p22 * 0.9
    p18.Shine.BackgroundTransparency = 1 - p22 * 0.8
    p18.Frame.Visible = true
end

local t22 = {}

t22.__index = t22

local function newFx() -- line: 250
    -- upvalues: t22 (copy)
    return (setmetatable({
        updates = {},
        stops = {},
        starts = {}
    }, t22))
end

function t22.add(p23, p24, p25, p26) -- line: 254
    if p24 then
        table.insert(p23.updates, p24)
    end

    if p25 then
        table.insert(p23.stops, p25)
    end

    if p26 then
        table.insert(p23.starts, p26)
    end
end

function t22.dim(p27, p28) -- line: 266
    -- upvalues: TweenService (copy), v1 (copy)
    local ScreenGui = p28:FindFirstAncestorWhichIsA("ScreenGui")

    if not ScreenGui then
        return
    end

    local Frame = Instance.new("Frame")

    Frame.Name = "__FXDim"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundColor3 = v1
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.ZIndex = p28.ZIndex - 1
    Frame.Visible = false
    Frame.Parent = ScreenGui

    local tween = nil

    p27:add(function(p29) -- line: 283
        -- upvalues: Frame (copy)
        Frame.BackgroundTransparency = 1 - math.clamp(p29 / 0.35, 0, 1) * 0.5
    end, function() -- line: 285
        -- upvalues: Frame (copy), tween (ref), TweenService (copy)
        local tween2 = TweenService:Create(Frame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        })

        tween = tween2
        tween2.Completed:Once(function(p30) -- line: 288
            -- upvalues: tween2 (copy), Frame (copy), tween (ref)
            if p30 == Enum.PlaybackState.Completed and tween == tween2 then
                Frame.Visible = false
            end
        end)
        tween2:Play()
    end, function() -- line: 294
        -- upvalues: Frame (copy), tween (ref)
        if tween then
            tween:Cancel()
            tween = nil
        end

        Frame.BackgroundTransparency = 1
        Frame.Visible = true
    end)
end

function t22.shafts(p31, p32, p33, p34) -- line: 304
    -- upvalues: v2 (copy), t3 (copy), v9 (copy)
    local t24 = {}

    for _, v14 in p33 do
        local Frame = Instance.new("Frame")

        Frame.Name = "__FXShaft"
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.Size = UDim2.fromScale(v14.Width, 2.4)
        Frame.BackgroundColor3 = v2
        Frame.BorderSizePixel = 0

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.5, 0),
            NumberSequenceKeypoint.new(1, 1)
        })
        UIGradient.Parent = Frame
        Frame.Parent = p32
        table.insert(t24, {
            Frame = Frame,
            Spec = v14,
            Period = v9:NextNumber(t3[1], t3[2]),
            Phase = v9:NextNumber(0, 10)
        })
    end

    p31:add(function(p35) -- line: 323
        -- upvalues: p32 (copy), p34 (copy), t24 (copy)
        for _, v15 in t24 do
            local Spec = v15.Spec
            local v16 = (p35 + v15.Phase) * 6.283185307179586 / v15.Period

            v15.Frame.Rotation = Spec.Rotation + math.sin(v16) * 3
            v15.Frame.Position = UDim2.fromScale(Spec.X + math.sin(v16 * 0.7 + 1.3) * 0.02, 0.45)
            v15.Frame.BackgroundTransparency = 1 - math.clamp(Spec.Opacity + math.sin(v16 * 1.3 + 0.4) * 0.15, 0, 1)
        end

        if p34 > 0 then
            p32.GroupTransparency = 1 - math.clamp(p35 / p34, 0, 1)
        end
    end, function() -- line: 334
        -- upvalues: p32 (copy)
        p32.Visible = false
    end, function() -- line: 336
        -- upvalues: p32 (copy), p34 (copy)
        p32.GroupTransparency = p34 > 0 and 1 or 0
        p32.Visible = true
    end)
end

function t22.ambientBubbles(p36, p37, p38) -- line: 342
    -- upvalues: t4 (copy), t5 (copy), t6 (copy), t7 (copy), t8 (copy), v9 (copy), newBubble (copy), drawBubble (copy)
    local t26 = {}

    for i = 1, p38 do
        t26[i] = {
            Bubble = newBubble(p37)
        }
    end

    local function respawn(p39, p40, p41) -- line: 347
        -- upvalues: t4 (copy), t5 (copy), t6 (copy), t7 (copy), t8 (copy), v9 (copy)
        p39.Start = p40 + (if p41 then v9:NextNumber(0, t8[2]) else v9:NextNumber(t8[1], t8[2]))
        p39.Life = v9:NextNumber(t7[1], t7[2])
        p39.X = v9:NextNumber(0.04, 0.96)
        p39.Size = v9:NextNumber(t6[1], t6[2])
        p39.Wobble = v9:NextNumber(t4[1], t4[2])
        p39.WobblePeriod = v9:NextNumber(t5[1], t5[2])
        p39.Phase = v9:NextNumber(0, 6.283185307179586)
    end

    p36:add(function(p42) -- line: 356
        -- upvalues: t26 (copy), respawn (copy), drawBubble (copy)
        for _, v21 in t26 do
            if v21.Start then
                if p42 - v21.Start >= v21.Life then
                    respawn(v21, p42, false)
                end
            else
                respawn(v21, p42, true)
            end

            local v22 = (p42 - v21.Start) / v21.Life

            if v22 >= 0 then
                local v24 = v21.X + math.sin(p42 * 6.283185307179586 / v21.WobblePeriod + v21.Phase) * v21.Wobble

                drawBubble(v21.Bubble, v24, 1.08 - 1.16 * v22 ^ 1.15, v21.Size, (math.min(v22 / 0.12, 1, (1 - v22) / 0.3)))
            elseif v21.Bubble.Frame.Visible then
                v21.Bubble.Frame.Visible = false
            end
        end
    end, function() -- line: 371
        -- upvalues: t26 (copy)
        for _, v28 in t26 do
            v28.Bubble.Frame.Visible = false
            v28.Start = nil
        end
    end)
end

function t22.burstPool(p43, p44, p45) -- line: 379
    -- upvalues: t4 (copy), t5 (copy), v9 (copy), newBubble (copy), drawBubble (copy)
    local Frame = Instance.new("Frame")

    Frame.Name = "__FXBurst"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundTransparency = 1
    Frame.ZIndex = 0
    Frame.Parent = p44

    local t27 = {}

    for i = 1, p45 do
        t27[i] = {
            Active = false,
            Bubble = newBubble(Frame)
        }
    end

    local function spawn(p46, p47, p48, p49, p50, p51) -- line: 392
        -- upvalues: t27 (copy), t4 (copy), t5 (copy), v9 (copy)
        for _, v29 in t27 do
            if not v29.Active then
                v29.Active = true
                v29.Start = p46
                v29.X = p47
                v29.From = p48
                v29.To = p49
                v29.Size = p50
                v29.Life = p51
                v29.Wobble = v9:NextNumber(t4[1], t4[2])
                v29.WobblePeriod = v9:NextNumber(t5[1], t5[2])
                v29.Phase = v9:NextNumber(0, 6.283185307179586)

                return
            end
        end
    end

    p43:add(function(p52) -- line: 409
        -- upvalues: t27 (copy), drawBubble (copy)
        for _, v30 in t27 do
            if v30.Active then
                local v31 = (p52 - v30.Start) / v30.Life

                if v31 >= 1 then
                    v30.Active = false
                    v30.Bubble.Frame.Visible = false
                elseif v31 >= 0 then
                    local v33 = v30.X + math.sin(p52 * 6.283185307179586 / v30.WobblePeriod + v30.Phase) * v30.Wobble
                    local v34 = v30.From + (v30.To - v30.From) * (1 - (1 - v31) ^ 3)

                    drawBubble(v30.Bubble, v33, v34, v30.Size, (math.min(v31 / 0.1, 1, (1 - v31) / 0.45)))
                end
            end
        end
    end, function() -- line: 423
        -- upvalues: t27 (copy)
        for _, v37 in t27 do
            v37.Active = false
            v37.Bubble.Frame.Visible = false
        end
    end)

    return spawn
end

function t22.surface(p53, p54) -- line: 432
    -- upvalues: t9 (copy), t10 (copy), t11 (copy), t12 (copy), v9 (copy), roll (copy)
    p53:add(nil, nil, function() -- line: 433
        -- upvalues: p54 (copy), t9 (copy), t10 (copy), t11 (copy), t12 (copy), v9 (copy), roll (copy)
        for _ = 1, 14 do
            p54(0.05 + v9:NextNumber(0, 0.5), v9:NextNumber(0.03, 0.97), v9:NextNumber(t10[1], t10[2]), v9:NextNumber(t11[1], t11[2]), v9:NextNumber(t9[1], t9[2]), roll(t12))
        end
    end)
end

local function stickerParts(p55, p56) -- line: 440
    local Worth = p55:FindFirstChild("Worth")
    local child

    for _, child2 in p55:GetChildren() do
        if child2:IsA("ImageLabel") and child2 ~= p56 then
            child = child2
            break
        end
    end

    if not (Worth and Worth:IsA("TextLabel")) then
        Worth = nil
    end

    return Worth, child
end

local function pokeCurve(p57) -- line: 452
    local v43 = math.floor(p57 / 0.32)

    if v43 >= 2 then
        return 0
    end

    local v44 = p57 - v43 * 0.32
    local v45 = if v43 == 0 then 1 else 0.6

    if v44 < 0.12 then
        return v45 * (1 - (1 - v44 / 0.12) ^ 3)
    end

    return v45 * (1 - (1 - math.cos(3.141592653589793 * ((v44 - 0.12) / 0.2))) / 2)
end

local function towards(p58, p59) -- line: 466
    local v47 = p59.AbsolutePosition + p59.AbsoluteSize / 2 - (p58.AbsolutePosition + p58.AbsoluteSize / 2)

    if v47.Magnitude < 1 then
        return 0, 0
    end

    local Unit = v47.Unit

    return Unit.X, Unit.Y
end

local function contentScales(p60, p61, p62) -- line: 475
    local t28 = {}
    local t29 = {}

    for _, child in p60:GetChildren() do
        if child:IsA("GuiObject") and not p62[child] and not child:FindFirstChildOfClass("UIScale") then
            local UIScale = Instance.new("UIScale")

            UIScale.Name = "__FXScale"
            UIScale.Parent = child
            table.insert(t28, UIScale)

            local AnchorPoint = child.AnchorPoint

            if child ~= p61 and (AnchorPoint.X ~= 0.5 or AnchorPoint.Y ~= 0.5) then
                local Position, Size = child.Position, child.Size
                local v50 = 0.5 - AnchorPoint.X
                local v51 = 0.5 - AnchorPoint.Y

                table.insert(t29, {
                    Object = child,
                    Anchor = AnchorPoint,
                    Position = Position,
                    Centred = UDim2.new(Position.X.Scale + Size.X.Scale * v50, Position.X.Offset + Size.X.Offset * v50, Position.Y.Scale + Size.Y.Scale * v51, Position.Y.Offset + Size.Y.Offset * v51)
                })
            end
        end
    end

    return t28, t29
end

local function setScales(p63, p64) -- line: 504
    if not p63 then
        return
    end

    for _, v52 in p63 do
        v52.Scale = p64
    end
end

function t22.sticker(p65, p66, p67, p68) -- line: 512
    -- upvalues: t16 (copy), v9 (copy), bandGradient (copy), stickerParts (copy)
    local v53, v54 = stickerParts(p66, p67)

    if not (v53 or v54) then
        return
    end

    local UIScale, TextLabel, v55, UIStroke
    local n1 = 0
    local n2 = 0
    local n3 = 0

    if v53 then
        n1 = v53.Rotation
        n2 = v53.TextTransparency

        local UIStroke2 = v53:FindFirstChildOfClass("UIStroke")

        UIStroke = UIStroke2
        n3 = if UIStroke2 then UIStroke2.Transparency else 0

        if not v53:FindFirstChildOfClass("UIScale") then
            local UIScale2 = Instance.new("UIScale")

            UIScale = UIScale2
            UIScale2.Name = "__FXStamp"
            UIScale2.Parent = v53
        end

        local TextLabel2 = Instance.new("TextLabel")

        TextLabel = TextLabel2
        TextLabel2.Name = "__FXShine"
        TextLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
        TextLabel2.Position = UDim2.fromScale(0.5, 0.5)
        TextLabel2.Size = UDim2.fromScale(1, 1)
        TextLabel2.BackgroundTransparency = 1
        TextLabel2.Text = v53.Text
        TextLabel2.RichText = v53.RichText
        TextLabel2.FontFace = v53.FontFace
        TextLabel2.TextScaled = v53.TextScaled
        TextLabel2.TextSize = v53.TextSize
        TextLabel2.TextWrapped = v53.TextWrapped
        TextLabel2.TextXAlignment = v53.TextXAlignment
        TextLabel2.TextYAlignment = v53.TextYAlignment
        TextLabel2.TextColor3 = Color3.new(1, 1, 1)
        TextLabel2.ZIndex = v53.ZIndex
        TextLabel2.Visible = false

        local v56 = bandGradient(0.14, 0.1)

        v55 = v56
        v56.Parent = TextLabel2
        TextLabel2.Parent = v53
    end

    local Position = if v54 then v54.Position else nil
    local v57 = if v54 then v54.ImageTransparency else 0
    local v58 = if p68 then 1.15 else 0
    local n4 = 0

    p65:add(function(p69) -- line: 554
        -- upvalues: p66 (copy), p67 (copy), p68 (copy), v53 (copy), v54 (copy), UIScale (ref), TextLabel (ref), v55 (ref), UIStroke (ref), n1 (ref), n2 (ref), n3 (ref), n4 (ref), v58 (copy), Position (copy), v57 (copy), t16 (copy), v9 (copy)
        local v59 = p69 - v58
        local v60 = if v59 >= 0 then v59 % 1.7 else -1

        if v53 then
            local v61 = n1
            local v62, v63

            if p68 and p69 < 1.02 then
                local v64 = (p69 - 0.6200000000000001) / 0.4

                if v64 < 0 then
                    v62 = 0
                    v63 = 0
                else
                    local v65 = v64 - 1

                    v62 = (v65 * 2.4 * v65 * v65 + 1 + v65 * 1.4 * v65) * -0.8 + 1.8
                    v61 = n1 + (1 - (1 - (1 - v64) ^ 3)) * -10
                    v63 = math.clamp(v64 / 0.4, 0, 1)
                end
            else
                if v60 >= 0 and v60 < 0.35 then
                    local v67 = v60 / 0.35

                    v62 = math.sin(3.141592653589793 * v67) * 0.1200000000000001 + 1
                    v61 = n1 + math.sin(v67 * 6.283185307179586) * 4 * (1 - v67)
                else
                    v62 = 1
                end

                v63 = 1
            end

            if UIScale then
                UIScale.Scale = v62
            end

            v53.Rotation = v61
            v53.TextTransparency = 1 - (1 - n2) * v63

            if UIStroke then
                UIStroke.Transparency = 1 - (1 - n3) * v63
            end

            local v71 = (p69 - n4) / 0.7

            if v59 < 0 then
                TextLabel.Visible = false
            elseif v71 >= 1 then
                n4 = p69 + v9:NextNumber(t16[1], t16[2])
                TextLabel.Visible = false
            elseif v71 >= 0 then
                TextLabel.Visible = true
                v55.Offset = Vector2.new((1 - math.cos(3.141592653589793 * v71)) / 2 * 2 + -1, 0)
            end
        end

        if not v54 then
            return
        end

        local v74 = v57
        local n5 = 0

        if p68 and p69 < 1.15 then
            local v75 = (p69 - 0.8) / 0.35

            if v75 < 0 then
                n5 = -0.35
                v74 = 1
            else
                n5 = (1 - (1 - (1 - v75) ^ 3)) * -0.35
                v74 = 1 - (1 - v57) * math.clamp(v75 / 0.5, 0, 1)
            end
        elseif v60 >= 0 then
            local v79 = math.floor(v60 / 0.32)
            local v80

            if v79 >= 2 then
                v80 = 0
            else
                local v81 = v60 - v79 * 0.32
                local v82 = if v79 == 0 then 1 else 0.6

                v80 = if v81 < 0.12 then v82 * (1 - (1 - v81 / 0.12) ^ 3) else v82 * (1 - (1 - math.cos(3.141592653589793 * ((v81 - 0.12) / 0.2))) / 2)
            end

            n5 = v80 * 0.12
        end

        v54.ImageTransparency = v74

        local AbsoluteSize = p66.AbsoluteSize

        if not (AbsoluteSize.X > 0 and AbsoluteSize.Y > 0) then
            return
        end

        local v84 = p67.AbsolutePosition + p67.AbsoluteSize / 2 - (v54.AbsolutePosition + v54.AbsoluteSize / 2)
        local v85, v86

        if v84.Magnitude < 1 then
            v85 = 0
            v86 = 0
        else
            local Unit = v84.Unit

            v85 = Unit.X
            v86 = Unit.Y
        end

        v54.Position = Position + UDim2.fromScale(v85 * n5 * AbsoluteSize.Y / AbsoluteSize.X, v86 * n5)
    end, function() -- line: 612
        -- upvalues: v53 (copy), v54 (copy), UIScale (ref), TextLabel (ref), UIStroke (ref), n1 (ref), n2 (ref), n3 (ref), Position (copy), v57 (copy)
        if v53 then
            if UIScale then
                UIScale.Scale = 1
            end

            v53.Rotation = n1
            v53.TextTransparency = n2

            if UIStroke then
                UIStroke.Transparency = n3
            end

            TextLabel.Visible = false
        end

        if v54 then
            v54.Position = Position
            v54.ImageTransparency = v57
        end
    end, function() -- line: 628
        -- upvalues: p68 (copy), n4 (ref), v58 (copy), v9 (copy)
        n4 = v58 + (if p68 then 0.3 else v9:NextNumber(0.5, 1.5))
    end)
end

function t22.items(p70, p71, p72, p73) -- line: 633
    -- upvalues: Sound (copy), t12 (copy), t13 (copy), t14 (copy), t15 (copy), v9 (copy), roll (copy), stickerParts (copy), contentScales (copy)
    local v88 = p72 ~= nil
    local t32 = {}

    for i = 1, 4 do
        local v89 = p71:FindFirstChild("Loot" .. i)
        local t33, v90, v91

        if v89 then
            v91 = v89:FindFirstChild("Icon")

            if v91 and v91:IsA("GuiObject") then
                t33 = {}

                local v92

                v92, v90 = stickerParts(v89, v91)

                if v92 then
                    t33[v92] = true
                end

                if v90 then
                    t33[v90] = true
                end

                p70:sticker(v89, v91, v88)

                local v93 = {}
                local v94

                if v88 then
                    v94, v93 = contentScales(v89, v91, t33)
                end

                table.insert(t32, {
                    Index = i,
                    Slot = v89,
                    Icon = v91,
                    Scales = v94,
                    Moved = v93,
                    BasePosition = v91.Position,
                    BaseRotation = v91.Rotation,
                    Period = v9:NextNumber(t14[1], t14[2]),
                    SwayPeriod = v9:NextNumber(t15[1], t15[2]),
                    Phase = v9:NextNumber(0, 10)
                })
            end
        else
            v91 = v89
        end
    end

    local t35 = {}

    p70:add(function(p74) -- line: 668
        -- upvalues: p72 (copy), p73 (copy), t32 (copy), t35 (copy), v88 (copy), Sound (copy), t12 (copy), t13 (copy), v9 (copy), roll (copy)
        for _, v95 in t32 do
            local v96 = if v88 then 0.18 + (v95.Index - 1) * 0.1 else 0

            if v88 then
                if p74 < v96 then
                    local Scales = v95.Scales

                    if Scales then
                        for _, v97 in Scales do
                            v97.Scale = 0
                        end
                    end
                else
                    local Scales = v95.Scales
                    local v99 = math.clamp((p74 - v96) / 0.55, 0, 1) - 1
                    local v100 = v99 * 2.15 * v99 * v99 + 1 + v99 * 1.15 * v99

                    if Scales then
                        for _, v101 in Scales do
                            v101.Scale = v100
                        end
                    end

                    if not t35[v95] then
                        t35[v95] = true

                        local v102 = 0.9 + (v95.Index - 1) * 0.1

                        Sound.Play({
                            Name = "BubblePop",
                            Volume = 0.3,
                            PlaybackSpeed = v102
                        })

                        local Slot = v95.Slot
                        local AbsoluteSize = p72.AbsoluteSize
                        local v103, v104

                        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
                            v103 = 0.5
                            v104 = 0.5
                        else
                            local v105 = Slot.AbsolutePosition + Slot.AbsoluteSize / 2 - p72.AbsolutePosition

                            v103 = v105.X / AbsoluteSize.X
                            v104 = v105.Y / AbsoluteSize.Y
                        end

                        for _ = 1, 2 do
                            p73(p74 + v9:NextNumber(0, 0.12), v103 + v9:NextNumber(-0.03, 0.03), v104, v104 - v9:NextNumber(0.35, 0.6), v9:NextNumber(t13[1], t13[2]), roll(t12))
                        end
                    end
                end
            end

            local v109 = if v88 then math.clamp((p74 - v96 - 0.33) / 0.8, 0, 1) else 1
            local v111 = p74 + v95.Phase

            v95.Icon.Position = v95.BasePosition + UDim2.fromScale(0, math.sin(v111 * 6.283185307179586 / v95.Period) * 0.025 * v109)
            v95.Icon.Rotation = v95.BaseRotation + math.sin(v111 * 6.283185307179586 / v95.SwayPeriod) * 2 * v109
        end
    end, function() -- line: 691
        -- upvalues: t32 (copy)
        for _, v114 in t32 do
            v114.Icon.Position = v114.BasePosition
            v114.Icon.Rotation = v114.BaseRotation

            local Scales = v114.Scales

            if Scales then
                for _, v115 in Scales do
                    v115.Scale = 1
                end
            end

            for _, v116 in v114.Moved do
                v116.Object.AnchorPoint = v116.Anchor
                v116.Object.Position = v116.Position
            end
        end
    end, function() -- line: 701
        -- upvalues: t32 (copy), t35 (copy)
        table.clear(t35)

        for _, v117 in t32 do
            local Scales = v117.Scales

            if Scales then
                for _, v118 in Scales do
                    v118.Scale = 0
                end
            end

            for _, v119 in v117.Moved do
                v119.Object.AnchorPoint = Vector2.new(0.5, 0.5)
                v119.Object.Position = v119.Centred
            end
        end
    end)
end

function t22.price(p75, p76) -- line: 713
    -- upvalues: Sound (copy)
    local sale = p76:FindFirstChild("sale")
    local Frame = sale and sale:FindFirstChildWhichIsA("Frame")
    local v120 = Frame and Frame.Size
    local TextLabel = p76:FindFirstChild("TextLabel")
    local UIScale

    if TextLabel then
        local UIScale2 = Instance.new("UIScale")

        UIScale = UIScale2
        UIScale2.Name = "__FXPunch"
        UIScale2.Parent = TextLabel
    end

    local Frame2 = Instance.new("Frame")

    Frame2.Name = "__FXFlash"
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame2.Position = UDim2.fromScale(0.5, 0.5)
    Frame2.Size = UDim2.fromScale(1, 1)
    Frame2.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame2.BorderSizePixel = 0
    Frame2.ZIndex = p76.ZIndex - 1
    Frame2.Visible = false

    local UICorner = p76:FindFirstChildOfClass("UICorner")

    if UICorner then
        UICorner:Clone().Parent = Frame2
    end

    Frame2.Parent = p76

    local v121 = false

    local function drawStrike(p77) -- line: 736
        -- upvalues: Frame (copy), v120 (copy)
        if Frame then
            Frame.Size = UDim2.new(v120.X.Scale * p77, v120.X.Offset, v120.Y.Scale, v120.Y.Offset)
        end
    end

    p75:add(function(p78) -- line: 741
        -- upvalues: p76 (copy), Frame (copy), UIScale (ref), Frame2 (copy), v121 (ref), v120 (copy), Sound (copy)
        local v123 = 1 - (1 - math.clamp((p78 - 1.01) / 0.22, 0, 1)) ^ 3

        if Frame then
            Frame.Size = UDim2.new(v120.X.Scale * v123, v120.X.Offset, v120.Y.Scale, v120.Y.Offset)
        end

        local v124 = p78 - 1.28

        if v124 >= 0 and v124 < 0.45 then
            Frame2.Visible = p76.Visible
            Frame2.BackgroundTransparency = 1 - (1 - (1 - (1 - v124 / 0.45) ^ 3)) * 0.8
        elseif Frame2.Visible then
            Frame2.Visible = false
        end

        if UIScale then
            local v125 = if v124 >= 0 and v124 < 0.06 then 1 + 0.25 * v124 / 0.06 elseif v124 >= 0.06 and v124 < 0.56 then (1 - (1 - (v124 - 0.06) / 0.5) ^ 3) * -0.25 + 1.25 else 1

            UIScale.Scale = v125
        end

        if v124 >= 0 and not v121 then
            v121 = true

            if p76.Visible then
                Sound.Play({
                    Name = "Twinkle",
                    Volume = 0.35,
                    PlaybackSpeed = 1
                })
            end
        end
    end, function() -- line: 765
        -- upvalues: Frame (copy), UIScale (ref), Frame2 (copy), v120 (copy)
        if Frame then
            Frame.Size = UDim2.new(v120.X.Scale * 1, v120.X.Offset, v120.Y.Scale, v120.Y.Offset)
        end

        Frame2.Visible = false

        if UIScale then
            UIScale.Scale = 1
        end
    end, function() -- line: 771
        -- upvalues: Frame (copy), v121 (ref), v120 (copy)
        v121 = false

        if Frame then
            Frame.Size = UDim2.new(v120.X.Scale * 0, v120.X.Offset, v120.Y.Scale, v120.Y.Offset)
        end
    end)
end

function t22.buyButton(p79, p80, p81, p82) -- line: 777
    -- upvalues: v6 (copy), v7 (copy), t17 (copy), v8 (copy), t18 (copy), t19 (copy), v9 (copy), bandGradient (copy)
    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.Name = "__FXBuyGlow"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = "rbxassetid://98868014260922"
    ImageLabel.ImageColor3 = v6
    ImageLabel.ImageTransparency = 1
    ImageLabel.AnchorPoint = p80.AnchorPoint
    ImageLabel.Position = p80.Position
    ImageLabel.Size = UDim2.fromScale(p80.Size.X.Scale * v7.X, p80.Size.Y.Scale * v7.Y)
    ImageLabel.ZIndex = 0
    ImageLabel.Visible = false
    ImageLabel.Parent = p80.Parent

    local Frame = Instance.new("Frame")

    Frame.Name = "__FXGlint"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame.BorderSizePixel = 0
    Frame.ZIndex = p80.ZIndex - 1
    Frame.Visible = false

    local UICorner = p80:FindFirstChildOfClass("UICorner")

    if UICorner then
        UICorner:Clone().Parent = Frame
    end

    local v126 = bandGradient(0.12, 0.15)

    v126.Parent = Frame
    Frame.Parent = p80

    local t36 = {}

    for _, v127 in t18 do
        local Frame = Instance.new("Frame")

        Frame.Name = "__FXRipple"
        Frame.AnchorPoint = p80.AnchorPoint
        Frame.Position = p80.Position
        Frame.Size = p80.Size
        Frame.BackgroundTransparency = 1
        Frame.ZIndex = 0
        Frame.Visible = false

        local UICorner = p80:FindFirstChildOfClass("UICorner")

        if UICorner then
            UICorner:Clone().Parent = Frame
        end

        local UIStroke = Instance.new("UIStroke")

        UIStroke.Color = v8
        UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
        UIStroke.Thickness = v127.Thickness
        UIStroke.Transparency = 1
        UIStroke.Parent = Frame
        Frame.Parent = p80.Parent
        table.insert(t36, {
            Frame = Frame,
            Stroke = UIStroke,
            Spec = v127
        })
    end

    local Size = p80.Size
    local n6 = 0

    p79:add(function(p83) -- line: 825
        -- upvalues: p80 (copy), p82 (copy), ImageLabel (copy), Frame (copy), v126 (copy), t36 (copy), Size (copy), n6 (ref), t17 (copy), t19 (copy), v9 (copy)
        local Visible = p80.Visible

        for _, v128 in t36 do
            local v129 = p83 - p82 - v128.Spec.Delay
            local v130 = v129 % 2 / 1.1

            if Visible and v129 >= 0 and v130 < 1 then
                local v131 = (1 - (1 - v130) ^ 3) * 0.7 * p80.AbsoluteSize.Y

                v128.Frame.Size = UDim2.new(Size.X.Scale, Size.X.Offset + v131, Size.Y.Scale, Size.Y.Offset + v131)
                v128.Stroke.Transparency = 1 - v128.Spec.Opacity * (1 - v130)
                v128.Frame.Visible = true
            elseif v128.Frame.Visible then
                v128.Frame.Visible = false
            end
        end

        local v133 = math.clamp((p83 - p82) / 0.4, 0, 1)
        local v135 = math.cos(p83 * 6.283185307179586 / 1.8) * 0.5 + 0.5
        local v136 = t17[1] + (t17[2] - t17[1]) * v135

        ImageLabel.Visible = Visible and v133 > 0
        ImageLabel.ImageTransparency = 1 - v133 * (1 - v136)

        local v137 = (p83 - n6) / 0.9

        if v137 >= 1 then
            n6 = p83 + v9:NextNumber(t19[1], t19[2])
            Frame.Visible = false
        elseif v137 >= 0 then
            Frame.Visible = Visible
            v126.Offset = Vector2.new((1 - math.cos(3.141592653589793 * v137)) / 2 * 2 + -1, 0)
        end
    end, function() -- line: 852
        -- upvalues: ImageLabel (copy), Frame (copy), t36 (copy)
        ImageLabel.Visible = false
        Frame.Visible = false

        for _, v139 in t36 do
            v139.Frame.Visible = false
        end
    end, function() -- line: 858
        -- upvalues: p81 (copy), Frame (copy), n6 (ref)
        n6 = p81()
        Frame.Visible = false
    end)
end

local function buildPopup(p84) -- line: 864
    -- upvalues: t1 (copy), waterLayer (copy), newFx (copy)
    local v140 = newFx()

    v140:dim(p84)

    local v141 = waterLayer(p84)

    v140:shafts(v141, t1, 0.6)
    v140:ambientBubbles(v141, 8)

    local v142 = v140:burstPool(p84, 22)

    v140:surface(v142)

    local Content = p84:FindFirstChild("Content")
    local Loot = Content and Content:FindFirstChild("Loot")

    if Loot then
        v140:items(Loot, p84, v142)
    end

    local StarterPack = Content and Content:FindFirstChild("StarterPack")

    if StarterPack and StarterPack:IsA("GuiObject") then
        v140:price(StarterPack)
        v140:buyButton(StarterPack, function() -- line: 880
            return 1.28
        end, 1.28)
    end

    return v140
end

local function buildCard(p85) -- line: 887
    -- upvalues: t2 (copy), t20 (copy), roll (copy), waterLayer (copy), newFx (copy)
    local v143 = newFx()
    local v144 = waterLayer(p85)

    v143:shafts(v144, t2, 0)
    v143:ambientBubbles(v144, 5)

    local Loot = p85:FindFirstChild("Loot")

    if Loot then
        v143:items(Loot, nil, nil)
    end

    local StarterPack = p85:FindFirstChild("StarterPack")

    if StarterPack and StarterPack:IsA("GuiObject") then
        v143:buyButton(StarterPack, function() -- line: 898
            -- upvalues: t20 (copy), roll (copy)
            return roll(t20)
        end, 0)
    end

    return v143
end

local function run(p86, p87) -- line: 905
    -- upvalues: RunService (copy)
    if p86.Stop then
        p86.Stop()
    end

    for _, v145 in p86.starts do
        v145()
    end

    local elapsed = os.clock()
    local connection, stop

    local function stop2() -- line: 914
        -- upvalues: p86 (copy), connection (ref), stop (ref)
        if p86.Stop ~= stop then
            return
        end

        p86.Stop = nil

        if connection then
            connection:Disconnect()
        end

        for _, v146 in p86.stops do
            v146()
        end
    end

    stop = stop2
    p86.Stop = stop2
    connection = RunService.RenderStepped:Connect(function() -- line: 927
        -- upvalues: p86 (copy), p87 (copy), elapsed (copy), stop2 (copy)
        local v147 = os.clock() - elapsed

        if p87(v147, stop2) ~= false then
            for _, v148 in p86.updates do
                v148(v147)
            end
        end
    end)

    return stop2
end

local t38 = {}

function t38.Popup(p88) -- line: 941
    -- upvalues: t21 (copy), buildPopup (copy), run (copy)
    local v149 = t21[p88]

    if not v149 then
        v149 = buildPopup(p88)
        t21[p88] = v149
        p88.Destroying:Once(function() -- line: 946
            -- upvalues: p88 (copy), t21 (copy)
            t21[p88] = nil
        end)
    end

    return (run(v149, function(p89, p90) -- line: 950
        -- upvalues: p88 (copy)
        if not (p89 > 0.5) or p88.Visible then
            return true
        end

        p90()

        return false
    end))
end

local function panelOf(p91) -- line: 959
    while p91.Parent and not p91.Parent:IsA("ScreenGui") do
        p91 = p91.Parent
    end

    return if p91:IsA("GuiObject") then p91 else nil
end

function t38.Card(p92) -- line: 967
    -- upvalues: t21 (copy), buildCard (copy), run (copy), panelOf (copy)
    local v151 = t21[p92]

    if not v151 then
        v151 = buildCard(p92)
        t21[p92] = v151
        p92.Destroying:Once(function() -- line: 972
            -- upvalues: p92 (copy), t21 (copy)
            t21[p92] = nil
        end)
    end

    local Parent = p92.Parent
    local v152 = Parent and Parent.Parent
    local v153 = panelOf(p92)

    return (run(v151, function(p93, p94) -- line: 979
        -- upvalues: p92 (copy), Parent (copy), v153 (copy), v152 (copy)
        if v153 and p93 > 0.5 and not v153.Visible then
            p94()

            return false
        end

        if Parent and Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        if not (v152 and v152:IsA("ScrollingFrame")) then
            return true
        end

        local Y = v152.AbsolutePosition.Y
        local v154 = Y + v152.AbsoluteWindowSize.Y
        local Y2 = p92.AbsolutePosition.Y

        if Y < Y2 + p92.AbsoluteSize.Y then
            return Y2 < v154
        end

        return false
    end))
end

return t38
