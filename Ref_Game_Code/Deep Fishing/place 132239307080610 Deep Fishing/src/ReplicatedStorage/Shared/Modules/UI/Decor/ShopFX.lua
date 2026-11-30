-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local t1 = {}

local function iconCenter(p1) -- line: 10
    return UDim2.fromScale(p1.Position.X.Scale + (0.5 - p1.AnchorPoint.X) * p1.Size.X.Scale, p1.Position.Y.Scale + (0.5 - p1.AnchorPoint.Y) * p1.Size.Y.Scale)
end

local function sprite(p2, p3, p4, p5) -- line: 17
    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.Name = "__FX"
    ImageLabel.Image = p3
    ImageLabel.ImageColor3 = p4
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.SizeConstraint = Enum.SizeConstraint.RelativeYY
    ImageLabel.Size = UDim2.fromScale(0, 0)
    ImageLabel.ZIndex = p5
    ImageLabel.Visible = false
    ImageLabel.Parent = p2

    return ImageLabel
end

local t2 = {}

t2.__index = t2

local function newCard(p6) -- line: 35
    -- upvalues: t2 (copy)
    return (setmetatable({
        card = p6,
        updates = {},
        stops = {},
        starts = {}
    }, t2))
end

function t2.add(p7, p8, p9, p10) -- line: 39
    table.insert(p7.updates, p8)

    if p9 then
        table.insert(p7.stops, p9)
    end

    if p10 then
        table.insert(p7.starts, p10)
    end
end

local function easeInOut(p11) -- line: 51
    return (1 - math.cos(3.141592653589793 * p11)) / 2
end

local function bandGradient(p12, p13) -- line: 55
    local UIGradient = Instance.new("UIGradient")

    UIGradient.Rotation = 20
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5 - p12, 1),
        NumberSequenceKeypoint.new(0.5 - p12 * 0.5, 1 - (1 - p13) * 0.5),
        NumberSequenceKeypoint.new(0.5, p13),
        NumberSequenceKeypoint.new(p12 * 0.5 + 0.5, 1 - (1 - p13) * 0.5),
        NumberSequenceKeypoint.new(p12 + 0.5, 1),
        NumberSequenceKeypoint.new(1, 1)
    })

    return UIGradient
end

local function sweeper(p14, p15, p16, p17, p18, p19) -- line: 70
    return function(p20) -- line: 71
        -- upvalues: p14 (copy), p15 (copy), p16 (copy), p17 (copy), p18 (copy), p19 (copy)
        local v2 = (p20 + p19) % p18

        if v2 < 1.1 then
            p14.Visible = true
            p15.Offset = Vector2.new((1 - math.cos(3.141592653589793 * (v2 / 1.1))) / 2 * 2 + -1, 0)
        elseif p14.Visible then
            p14.Visible = false
        end

        local v4 = (v2 - 1.1 - 0.15) / 2

        if not (v4 >= 0 and v4 < 1) then
            if p16.Visible then
                p16.Visible = false
            end
        else
            p16.Visible = true
            p17.Offset = Vector2.new((1 - math.cos(3.141592653589793 * v4)) / 2 * 2 + -1, 0)
            p16.BackgroundTransparency = 1 - math.sin(3.141592653589793 * v4)
        end
    end
end

function t2.shine(p21, p22, p23, p24, p25) -- line: 90
    -- upvalues: bandGradient (copy)
    local function layer(p26, p27) -- line: 91
        -- upvalues: p21 (copy), p22 (copy), bandGradient (copy)
        local Frame = Instance.new("Frame")

        Frame.Name = "__FXShine"
        Frame.Size = UDim2.fromScale(1, 1)
        Frame.BackgroundColor3 = Color3.new(1, 1, 1)
        Frame.BorderSizePixel = 0
        Frame.ZIndex = p22
        Frame.Visible = false

        local UICorner = p21.card:FindFirstChildOfClass("UICorner")

        if UICorner then
            UICorner:Clone().Parent = Frame
        end

        local v7 = bandGradient(p26, p27)

        v7.Parent = Frame
        Frame.Parent = p21.card

        return Frame, v7
    end

    local v8, v9 = layer(0.14, p23)
    local v10, v11 = layer(0.3, 1 - (1 - p23) * 0.6)

    p21:add(function(p28) -- line: 71
        -- upvalues: p24 (copy), p25 (copy), v8 (copy), v9 (copy), v10 (copy), v11 (copy)
        local v13 = (p28 + p25) % p24

        if v13 < 1.1 then
            v8.Visible = true
            v9.Offset = Vector2.new((1 - math.cos(3.141592653589793 * (v13 / 1.1))) / 2 * 2 + -1, 0)
        elseif v8.Visible then
            v8.Visible = false
        end

        local v15 = (v13 - 1.1 - 0.15) / 2

        if not (v15 >= 0 and v15 < 1) then
            if v10.Visible then
                v10.Visible = false
            end
        else
            v10.Visible = true
            v11.Offset = Vector2.new((1 - math.cos(3.141592653589793 * v15)) / 2 * 2 + -1, 0)
            v10.BackgroundTransparency = 1 - math.sin(3.141592653589793 * v15)
        end
    end, function() -- line: 110
        -- upvalues: v8 (copy), v10 (copy)
        v8.Visible = false
        v10.Visible = false
    end)
end

function t2.float(p29, p30, p31, p32, p33, p34, p35) -- line: 116
    local Position, Rotation = p30.Position, p30.Rotation

    p29:add(function(p36) -- line: 118
        -- upvalues: p30 (copy), p31 (copy), p32 (copy), p33 (copy), p34 (copy), p35 (copy), Position (copy), Rotation (copy)
        local v18 = p36 + p35

        p30.Position = Position + UDim2.fromScale(0, math.sin(v18 * 6.283185307179586 / p33) * p31)

        if p32 > 0 then
            p30.Rotation = Rotation + math.sin(v18 * 6.283185307179586 / p34) * p32
        end
    end, function() -- line: 124
        -- upvalues: p30 (copy), Position (copy), Rotation (copy)
        p30.Position = Position
        p30.Rotation = Rotation
    end)
end

function t2.glow(p37, p38, p39, p40, p41, p42, p43, p44) -- line: 130
    -- upvalues: sprite (copy)
    local v21 = sprite(p37.card, "rbxassetid://98868014260922", p40, p41)

    v21.Position = p38
    v21.Size = UDim2.fromScale(p39, p39)
    v21.ImageTransparency = p43

    local v22 = math.random() * p44

    p37:add(function(p45) -- line: 136
        -- upvalues: p42 (copy), p43 (copy), p44 (copy), v21 (copy), v22 (copy)
        v21.ImageTransparency = p42 + (p43 - p42) * (math.cos((p45 + v22) * 6.283185307179586 / p44) * 0.5 + 0.5)
    end, function() -- line: 138
        -- upvalues: v21 (copy)
        v21.Visible = false
    end, function() -- line: 140
        -- upvalues: v21 (copy)
        v21.Visible = true
    end)

    return v21
end

function t2.twinkles(p46, p47, p48, p49, p50, p51) -- line: 146
    -- upvalues: sprite (copy)
    local v25 = Random.new()
    local t4 = {}

    for i = 1, p47 do
        t4[i] = {
            start = nil,
            image = sprite(p46.card, "rbxassetid://131953808408940", p49[(i - 1) % #p49 + 1], p51)
        }
    end

    p46:add(function(p52) -- line: 152
        -- upvalues: p48 (copy), p50 (copy), v25 (copy), t4 (copy)
        for _, v26 in t4 do
            if not v26.start or p52 - v26.start > v26.life + v26.gap then
                v26.start = p52 + (if v26.start then 0 else v25:NextNumber() * 1.5)
                v26.life = 0.7 + v25:NextNumber() * 0.5
                v26.gap = 0.4 + v25:NextNumber() * 1.4
                v26.size = p50 * (0.6 + 0.4 * v25:NextNumber())
                v26.rotation = v25:NextNumber() * 90
                v26.image.Position = UDim2.fromScale(v25:NextNumber(p48[1], p48[2]), v25:NextNumber(p48[3], p48[4]))
            end

            local v33 = (p52 - v26.start) / v26.life

            if v33 >= 0 and v33 < 1 then
                local v35 = math.sin(3.141592653589793 * v33) * v26.size

                v26.image.Visible = true
                v26.image.Size = UDim2.fromScale(v35, v35)
                v26.image.Rotation = v26.rotation + v33 * 90
            elseif v26.image.Visible then
                v26.image.Visible = false
            end
        end
    end, function() -- line: 172
        -- upvalues: t4 (copy)
        for _, v36 in t4 do
            v36.image.Visible = false
            v36.start = nil
        end
    end)
end

local t5 = {
    HeroLuckyChest = {
        raySpeed = 12,
        motion = "wiggle",
        period = 4.2,
        glow = Color3.fromRGB(255, 150, 140),
        sparks = {
            Color3.fromRGB(255, 230, 160),
            Color3.fromRGB(255, 120, 110)
        }
    },
    CharmLuckyChest = {
        raySpeed = -9,
        motion = "hop",
        period = 3.6,
        glow = Color3.fromRGB(255, 170, 230),
        sparks = {
            Color3.fromRGB(255, 215, 245),
            Color3.fromRGB(255, 140, 215)
        }
    },
    PirateLuckyChest = {
        raySpeed = 7,
        motion = "rattle",
        period = 5,
        glow = Color3.fromRGB(255, 215, 130),
        sparks = {
            Color3.fromRGB(255, 225, 120),
            Color3.fromRGB(120, 255, 170)
        }
    }
}

local function chestCard(p53, p54) -- line: 207
    -- upvalues: sprite (copy), newCard (copy)
    local ImageLabel = p53:FindFirstChild("ImageLabel")

    if not ImageLabel then
        return nil
    end

    local v37 = newCard(p53)
    local v38 = UDim2.fromScale(ImageLabel.Position.X.Scale + (0.5 - ImageLabel.AnchorPoint.X) * ImageLabel.Size.X.Scale, ImageLabel.Position.Y.Scale + (0.5 - ImageLabel.AnchorPoint.Y) * ImageLabel.Size.Y.Scale)
    local v39 = math.random() * p54.period
    local Sunburst = p53:FindFirstChild("Sunburst")

    if Sunburst and Sunburst:IsA("GuiObject") then
        local CanvasGroup = Instance.new("CanvasGroup")

        CanvasGroup.Name = "__FXRays"
        CanvasGroup.Size = UDim2.fromScale(1, 1)
        CanvasGroup.BackgroundTransparency = 1
        CanvasGroup.ZIndex = Sunburst.ZIndex
        CanvasGroup.Visible = false

        local UICorner = p53:FindFirstChildOfClass("UICorner")

        if UICorner then
            UICorner:Clone().Parent = CanvasGroup
        end

        local clone = Sunburst:Clone()

        for _, child in clone:GetChildren() do
            if child:IsA("LuaSourceContainer") then
                child:Destroy()
            end
        end

        clone.Name = "Rays"
        clone.Visible = true
        clone.Parent = CanvasGroup
        CanvasGroup.Parent = p53

        local Rotation = Sunburst.Rotation

        v37:add(function(p55) -- line: 240
            -- upvalues: p54 (copy), v39 (copy), clone (copy), Rotation (copy)
            clone.Rotation = Rotation + (p55 + v39) * p54.raySpeed % 360
        end, function() -- line: 242
            -- upvalues: Sunburst (copy), CanvasGroup (copy)
            CanvasGroup.Visible = false
            Sunburst.Visible = true
        end, function() -- line: 245
            -- upvalues: Sunburst (copy), CanvasGroup (copy)
            Sunburst.Visible = false
            CanvasGroup.Visible = true
        end)
    end

    v37:glow(v38, 0.75, p54.glow, ImageLabel.ZIndex - 1, 0.3, 0.6, 2.4)
    v37:twinkles(3, {
        0.2, 0.8, 0.12, 0.5
    }, p54.sparks, 0.1, ImageLabel.ZIndex + 1)

    local ImageLabelPosition, Size, Rotation = ImageLabel.Position, ImageLabel.Size, ImageLabel.Rotation
    local v40 = if p54.motion == "hop" then 0.5 else 0.6
    local t6 = {}

    for i = 1, 6 do
        t6[i] = {
            image = sprite(p53, "rbxassetid://131953808408940", p54.sparks[(i - 1) % #p54.sparks + 1], ImageLabel.ZIndex + 2)
        }
    end

    local v41 = Random.new()
    local n1 = -1

    v37:add(function(p56) -- line: 264
        -- upvalues: p53 (copy), p54 (copy), ImageLabel (copy), v38 (copy), v39 (copy), ImageLabelPosition (copy), Size (copy), Rotation (copy), t6 (copy), v41 (copy), n1 (ref), v40 (copy)
        local v42 = p56 + v39
        local v43 = v42 % p54.period
        local v45 = math.sin(v42 * 6.283185307179586 / 2.6) * 0.008
        local v46, v47

        if p54.motion == "wiggle" and v43 < v40 then
            local v48 = v43 / v40

            v46 = 0
            v47 = math.sin(v48 * 3.141592653589793 * 6) * 5 * math.sin(v48 * 3.141592653589793)
        elseif p54.motion == "hop" and v43 < v40 then
            v46 = 0
            v45 -= math.sin(3.141592653589793 * v43 / v40) * 0.04
            v47 = 0
        elseif p54.motion == "rattle" and v43 < v40 then
            local v54 = math.sin(3.141592653589793 * v43 / v40)

            v46 = math.sin(v43 * 6.283185307179586 * 14) * 0.01 * v54
            v47 = math.sin(v43 * 6.283185307179586 * 9) * 2.5 * v54
        else
            v46 = 0
            v47 = 0
        end

        local v57 = (v43 - v40) / 0.4
        local v58 = if v57 >= 0 and v57 < 1 then math.sin(3.141592653589793 * v57) * 0.07 + 1 else 1

        ImageLabel.Position = ImageLabelPosition + UDim2.fromScale(v46, v45)
        ImageLabel.Rotation = Rotation + v47
        ImageLabel.Size = UDim2.fromScale(Size.X.Scale * v58, Size.Y.Scale * v58)

        local v61 = math.floor(v42 / p54.period)

        if v61 ~= n1 then
            n1 = v61

            for v62, v63 in t6 do
                local v64 = v62 / 6 * 6.283185307179586 + v41:NextNumber(-0.4, 0.4)
                local v65 = math.cos(v64)
                local v66 = math.sin(v64)

                v63.dx = v65
                v63.dy = v66
                v63.distance = v41:NextNumber(0.22, 0.34)
                v63.size = v41:NextNumber(0.07, 0.11)
            end
        end

        local v67 = (v43 - v40) / 0.65
        local AbsoluteSize = p53.AbsoluteSize
        local v68 = AbsoluteSize.X > 0 and AbsoluteSize.Y / AbsoluteSize.X or 1

        for _, v69 in t6 do
            if v67 >= 0 and v67 < 1 then
                local v70 = (1 - (1 - v67) ^ 3) * v69.distance
                local v71 = v69.size * (1 - v67)

                v69.image.Visible = true
                v69.image.Position = v38 + UDim2.fromScale(v69.dx * v70 * v68, v69.dy * v70)
                v69.image.Size = UDim2.fromScale(v71, v71)
                v69.image.Rotation = v67 * 180
            elseif v69.image.Visible then
                v69.image.Visible = false
            end
        end
    end, function() -- line: 313
        -- upvalues: ImageLabel (copy), ImageLabelPosition (copy), Size (copy), Rotation (copy), t6 (copy)
        ImageLabel.Position = ImageLabelPosition
        ImageLabel.Size = Size
        ImageLabel.Rotation = Rotation

        for _, v72 in t6 do
            v72.image.Visible = false
        end
    end)
    v37:shine(ImageLabel.ZIndex + 1, 0.55, 5, v39)

    return v37
end

local function serverLuckCard(p57) -- line: 324
    -- upvalues: sprite (copy), newCard (copy)
    local v73 = newCard(p57)
    local Clover = p57:FindFirstChild("Clover")
    local BoostText = p57:FindFirstChild("BoostText")
    local Boost = BoostText and BoostText:FindFirstChild("Boost")

    if Clover then
        v73:glow(UDim2.fromScale(Clover.Position.X.Scale + (0.5 - Clover.AnchorPoint.X) * Clover.Size.X.Scale, Clover.Position.Y.Scale + (0.5 - Clover.AnchorPoint.Y) * Clover.Size.Y.Scale), 1.8, Color3.fromRGB(210, 255, 170), Clover.ZIndex - 1, 0.2, 0.55, 2.2)
        v73:float(Clover, 0.035, 4, 2.6, 3.7, math.random() * 3)
        v73:twinkles(4, {
            0.02, 0.2, 0.1, 0.9
        }, {
            Color3.fromRGB(220, 255, 210),
            Color3.fromRGB(140, 255, 120)
        }, 0.16, Clover.ZIndex + 1)
    end

    if Boost and Boost:IsA("GuiObject") then
        local v74 = sprite(p57, "rbxassetid://98868014260922", Color3.fromRGB(255, 245, 150), 2)

        v74.AnchorPoint = Vector2.new(0.5, 0.5)
        v74.SizeConstraint = Enum.SizeConstraint.RelativeXY
        v73:add(function(p58) -- line: 341
            -- upvalues: p57 (copy), v74 (copy), Boost (copy)
            if not Boost.Visible then
                v74.Visible = false

                return
            end

            local v75 = Boost.AbsolutePosition - p57.AbsolutePosition
            local AbsoluteSize = Boost.AbsoluteSize
            local v77 = math.sin(p58 * 6.283185307179586 / 1.3) * 0.5 + 0.5
            local v78 = AbsoluteSize.Y * (v77 * 0.25 + 2)

            v74.Visible = true
            v74.Position = UDim2.fromOffset(v75.X + AbsoluteSize.X / 2, v75.Y + AbsoluteSize.Y / 2)
            v74.Size = UDim2.fromOffset(v78, v78)
            v74.ImageTransparency = 0.45 - v77 * 0.25
        end, function() -- line: 353
            -- upvalues: v74 (copy)
            v74.Visible = false
        end)
    end

    v73:shine(4, 0.6, 4.5, math.random() * 4.5)

    return v73
end

local t7 = {
    DoubleCoins = {
        phase = 0,
        glow = Color3.fromRGB(255, 225, 130),
        sparks = { Color3.fromRGB(255, 240, 180) }
    },
    UltraLucky = {
        phase = 3,
        glow = Color3.fromRGB(245, 150, 255),
        sparks = { Color3.fromRGB(250, 200, 255) }
    }
}

local function gpBigCard(p59, p60) -- line: 367
    -- upvalues: newCard (copy)
    local Icon = p59:FindFirstChild("Icon")

    if not Icon then
        return nil
    end

    local v79 = newCard(p59)

    v79:glow(UDim2.fromScale(Icon.Position.X.Scale + (0.5 - Icon.AnchorPoint.X) * Icon.Size.X.Scale, Icon.Position.Y.Scale + (0.5 - Icon.AnchorPoint.Y) * Icon.Size.Y.Scale), 1.9, p60.glow, Icon.ZIndex - 1, 0.3, 0.6, 2.8)
    v79:float(Icon, 0.03, 3, 2.8, 4.1, math.random() * 3)
    v79:twinkles(2, {
        0.03, 0.16, 0.1, 0.9
    }, p60.sparks, 0.2, Icon.ZIndex + 1)
    v79:shine(4, 0.6, 6, p60.phase)

    return v79
end

local function gentleCard(p61, p62, p63, p64, p65) -- line: 380
    -- upvalues: newCard (copy)
    local Icon = p61:FindFirstChild("Icon")

    if not Icon then
        return nil
    end

    local v80 = newCard(p61)

    v80:float(Icon, p62, p63, 3.2 + math.random() * 0.6, 4.7, math.random() * 4)
    v80:shine(4, 0.72, p64, p65)

    return v80
end

local function build(p66) -- line: 391
    -- upvalues: t5 (copy), chestCard (copy), serverLuckCard (copy), t7 (copy), gpBigCard (copy), gentleCard (copy)
    local t8 = {}

    local function push(p67) -- line: 393
        -- upvalues: t8 (copy)
        if p67 then
            table.insert(t8, p67)
        end
    end

    local LuckyChests = p66:FindFirstChild("LuckyChests")

    if LuckyChests then
        for v81, v82 in t5 do
            local v83 = LuckyChests:FindFirstChild(v81)

            if v83 then
                local v84 = chestCard(v83, v82)

                if v84 then
                    table.insert(t8, v84)
                end
            end
        end
    end

    local ServerLuck = p66:FindFirstChild("ServerLuck")
    local Content = ServerLuck and ServerLuck:FindFirstChild("Content")

    if Content then
        local v85 = serverLuckCard(Content)

        if v85 then
            table.insert(t8, v85)
        end
    end

    local GPBig = p66:FindFirstChild("GPBig")

    if GPBig then
        for v86, v87 in t7 do
            local v88 = GPBig:FindFirstChild(v86)

            if v88 then
                local v89 = gpBigCard(v88, v87)

                if v89 then
                    table.insert(t8, v89)
                end
            end
        end
    end

    local GPSmall = p66:FindFirstChild("GPSmall")

    if GPSmall then
        for v90, v91 in { "SuperLucky", "MoreMutation", "Lucky", "FishMagnet", "DoubleXP", "ExtraPet", "AutoSell", "VIP" } do
            local v92 = GPSmall:FindFirstChild(v91)

            if v92 then
                local v93 = gentleCard(v92, 0.02, 2, 9, v90 * 1.5)

                if v93 then
                    table.insert(t8, v93)
                end
            end
        end
    end

    local Coins = p66:FindFirstChild("Coins")

    if Coins then
        for i = 1, 5 do
            local v94 = Coins:FindFirstChild("Coins" .. i)

            if v94 then
                local v95 = gentleCard(v94, 0.015, 0, 10, -i * 0.25)

                if v95 then
                    table.insert(t8, v95)
                end
            end
        end
    end

    return t8
end

return function(p68) -- line: 448
    -- upvalues: RunService (copy), t1 (copy), build (copy)
    local v96 = t1[p68]

    if not v96 then
        v96 = build(p68)
        t1[p68] = v96
        p68.Destroying:Once(function() -- line: 453
            -- upvalues: p68 (copy), t1 (copy)
            t1[p68] = nil
        end)
    end

    for _, v97 in v96 do
        for _, v98 in v97.starts do
            v98()
        end
    end

    local connection = RunService.RenderStepped:Connect(function() -- line: 464
        -- upvalues: p68 (copy), v96 (ref)
        local elapsed = os.clock()
        local Y = p68.AbsolutePosition.Y
        local v99 = Y + p68.AbsoluteWindowSize.Y

        for _, v100 in v96 do
            local card = v100.card
            local Y2 = card.AbsolutePosition.Y

            if card.Visible and Y < Y2 + card.AbsoluteSize.Y and Y2 < v99 then
                for _, v101 in v100.updates do
                    v101(elapsed)
                end
            end
        end
    end)

    return function() -- line: 479
        -- upvalues: v96 (ref), connection (copy)
        connection:Disconnect()

        for _, v102 in v96 do
            for _, v103 in v102.stops do
                v103()
            end
        end
    end
end
