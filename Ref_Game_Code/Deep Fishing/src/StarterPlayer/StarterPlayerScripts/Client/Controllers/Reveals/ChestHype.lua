-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local lerp = math.lerp
local LocalPlayer = Players.LocalPlayer
local t1 = {}
local v1 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy)
local v2 = Color3.fromRGB(20, 20, 20)
local v3 = Color3.fromRGB(46, 30, 20)
local v4 = Color3.fromRGB(10, 6, 4)
local v5 = Color3.fromRGB(235, 215, 185)
local v6 = Color3.fromRGB(225, 220, 210)
local v7 = Color3.fromRGB(255, 214, 90)
local t2 = {
    ["Hero Lucky Chest"] = Color3.fromRGB(255, 214, 110),
    ["Charm Lucky Chest"] = Color3.fromRGB(255, 140, 220),
    ["Pirate Lucky Chest"] = Color3.fromRGB(130, 255, 150),
    ["Elemental Lucky Chest"] = Color3.fromRGB(190, 130, 255)
}
local v8 = Color3.fromRGB(255, 214, 110)
local t3 = {
    [2] = {
        { -0.15, 0.56 },
        { 0.15, 0.56 }
    },
    [3] = {
        { 0, 0.56 },
        { -0.31, 0.56 },
        { 0.31, 0.56 }
    },
    [4] = {
        { 0, 0.56 },
        { -0.31, 0.56 },
        { 0.31, 0.56 },
        { 0, 0.35 }
    },
    [5] = {
        { 0, 0.56 },
        { -0.31, 0.56 },
        { 0.31, 0.56 },
        { -0.155, 0.35 },
        { 0.155, 0.35 }
    }
}
local v9 = Vector2.new(0.3288888888888888, 0.24)
local v10 = Vector2.new(0.8888888888888888, 0.8)
local v11 = Vector2.new(0.8888888888888888, 0.885)

local function phase(p1, p2, p3) -- line: 101
    return (math.clamp((p1 - p2) / p3, 0, 1))
end

local function outBack(p4) -- line: 105
    return (p4 - 1) ^ 3 * 2.1 + 1 + (p4 - 1) ^ 2 * 1.1
end

local function inOutSine(p5) -- line: 109
    return (1 - math.cos(3.141592653589793 * p5)) / 2
end

local function envelope(p6, p7, p8) -- line: 114
    if p6 < p7 or p7 + p8 < p6 then
        return 0
    end

    return (math.sin(3.141592653589793 * (p6 - p7) / p8))
end

local function at(p9) -- line: 121
    return UDim2.fromScale(p9.X / 1.7777777777777777, p9.Y)
end

local function box(p10, p11) -- line: 125
    return UDim2.fromScale(p10 / 1.7777777777777777, p11)
end

local function new(p12, p13, p14) -- line: 129
    local v15 = Instance.new(p12)

    for v16, v17 in pairs(p13) do
        v15[v16] = v17
    end

    v15.Parent = p14

    return v15
end

local function outline(p15, p16) -- line: 138
    -- upvalues: v2 (copy)
    local t4 = {
        Color = v2,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        Thickness = p16,
        LineJoinMode = Enum.LineJoinMode.Miter
    }
    local UIStroke = Instance.new("UIStroke")

    for v18, v19 in pairs(t4) do
        UIStroke[v18] = v19
    end

    UIStroke.Parent = p15

    return UIStroke
end

local function label(p17, p18, p19, p20, p21) -- line: 147
    -- upvalues: v1 (copy)
    local t5 = {
        BackgroundTransparency = 1,
        TextScaled = true,
        TextTransparency = 1,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(p19.X / 1.7777777777777777, p19.Y),
        Size = UDim2.fromScale(p20 / 1.7777777777777777, p21),
        FontFace = v1,
        Text = p18,
        TextColor3 = Color3.new(1, 1, 1)
    }
    local TextLabel = Instance.new("TextLabel")

    for v20, v21 in pairs(t5) do
        TextLabel[v20] = v21
    end

    TextLabel.Parent = p17

    return TextLabel
end

local function glow(p22, p23) -- line: 162
    local t6 = {
        BackgroundTransparency = 1,
        Image = "rbxassetid://126573764066273",
        ImageTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        ImageColor3 = p23
    }
    local ImageLabel = Instance.new("ImageLabel")

    for v22, v23 in pairs(t6) do
        ImageLabel[v22] = v23
    end

    ImageLabel.Parent = p22

    return ImageLabel
end

function t1.Init(p24) -- line: 172
    p24.Expected = {}
    p24.Queue = {}
    p24.Scene = false
    p24.Amounts = p24:Snapshot(p24.PlayerData:Get())
    p24.PlayerData:OnUpdate("Inventory", function() -- line: 177
        -- upvalues: p24 (copy)
        local v24 = p24:Snapshot(p24.PlayerData:Get())

        for v25, v26 in pairs(v24) do
            local v27 = v26 - (p24.Amounts[v25] or 0)

            if v27 > 0 then
                p24:Arrived(v25, v27)
            end
        end

        p24.Amounts = v24
    end)
end

function t1.Snapshot(_, p26) -- line: 190
    local t7 = {}
    local v28 = type(p26) == "table"
    local v29 = if v28 then type(p26.Inventory) == "table" else nil
    local v30 = if not v28 or not v29 then {} else p26.Inventory

    for _, v31 in pairs(v30) do
        if type(v31) == "table" and v31.Type == "Chest" and type(v31.Name) == "string" then
            local v32 = v31.Data and tonumber(v31.Data.Amount) or 1

            t7[v31.Name] = (t7[v31.Name] or 0) + v32
        end
    end

    return t7
end

function t1.ExpectProduct(p27, p28) -- line: 202
    local v33 = string.match(p28, "^(%a+) Chest x(%d+)$")

    if v33 then
        p27.Expected[v33 .. " Lucky Chest"] = os.clock()
    end
end

function t1.Arrived(p29, p30, p31) -- line: 209
    local v34 = p29.Expected[p30]

    p29.Expected[p30] = nil

    if v34 and not (os.clock() - v34 > 120) then
        p29:Play(p30, p31)
    end
end

function t1.TargetOf(_, p33) -- line: 219
    -- upvalues: LocalPlayer (copy)
    local function v35() -- line: 220
        -- upvalues: p33 (copy), LocalPlayer (copy)
        local Inventory = LocalPlayer.PlayerGui.HUD.Footer.Hotbar:FindFirstChild("Inventory")

        if Inventory and Inventory.Visible and Inventory.AbsoluteSize.X > 4 then
            local Stage = p33.Stage
            local v36 = (Inventory.AbsolutePosition + Inventory.AbsoluteSize / 2 - Stage.AbsolutePosition) / Stage.AbsoluteSize

            return Vector2.new(v36.X * 1.7777777777777777, v36.Y)
        end

        return nil
    end

    local ok, result = pcall(v35)

    return if ok then result else nil
end

function t1.Build(p34, p35, p36) -- line: 233
    -- upvalues: v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), t2 (copy), v8 (copy), t3 (copy), v9 (copy), v10 (copy), v11 (copy), label (copy)
    local v37 = Random.new()
    local v38 = p34.Content.Item.Chest.Items[p35]
    local v39 = t2[p35] or v8
    local v40 = math.clamp(p36, 1, 5)
    local v41 = if v40 == 1 then 0.52 else 0.3
    local t8 = {
        Target = false,
        Count = p36,
        Size = v41,
        Played = {}
    }
    local t9 = {
        Name = "ChestHype",
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        DisplayOrder = 20,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }
    local ScreenGui = Instance.new("ScreenGui")

    for v42, v43 in pairs(t9) do
        ScreenGui[v42] = v43
    end

    ScreenGui.Parent = nil
    t8.Gui = ScreenGui

    local t10 = {
        Active = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(1, 1, 1)
    }
    local Frame = Instance.new("Frame")

    for v44, v45 in pairs(t10) do
        Frame[v44] = v45
    end

    Frame.Parent = ScreenGui
    t8.Backdrop = Frame

    local t11 = {
        Rotation = 90,
        Color = ColorSequence.new(v3, v4)
    }
    local Backdrop = t8.Backdrop
    local UIGradient = Instance.new("UIGradient")

    for v46, v47 in pairs(t11) do
        UIGradient[v46] = v47
    end

    UIGradient.Parent = Backdrop

    local t12 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1)
    }
    local Frame2 = Instance.new("Frame")

    for v48, v49 in pairs(t12) do
        Frame2[v48] = v49
    end

    Frame2.Parent = ScreenGui

    local t13 = {
        AspectRatio = 1.7777777777777777
    }
    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")

    for v50, v51 in pairs(t13) do
        UIAspectRatioConstraint[v50] = v51
    end

    UIAspectRatioConstraint.Parent = Frame2
    t8.Stage = Frame2

    local v52 = if v40 == 1 then { { 0, 0.46 } } else t3[v40]

    t8.Chests = {}
    t8.Rays = {}
    t8.Motes = {}
    t8.Dust = {}

    local v53 = if v40 == 1 then 5 else 2
    local v54 = if v40 == 1 then 12 else 3
    local n1 = 0

    for v55, v56 in ipairs(v52) do
        local v57 = Vector2.new(0.8888888888888888 + v56[1], v56[2])
        local v58 = 0.12 + (v55 - 1) * 0.12

        n1 = v58 + 0.3

        local t14 = {
            BackgroundTransparency = 1,
            Image = "rbxassetid://126573764066273",
            ImageTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            ImageColor3 = v39
        }
        local ImageLabel = Instance.new("ImageLabel")

        for v59, v60 in pairs(t14) do
            ImageLabel[v59] = v60
        end

        ImageLabel.Parent = Frame2

        local v61 = v41 * 2.2
        local v62 = v41 * 2.2

        ImageLabel.Size = UDim2.fromScale(v61 / 1.7777777777777777, v62)
        ImageLabel.Position = UDim2.fromScale(v57.X / 1.7777777777777777, v57.Y)

        for _ = 1, v53 do
            local v63 = v37:NextNumber(-28, 28)
            local v64 = v41 * v37:NextNumber(0.7, 1.3)
            local t15 = {
                BackgroundTransparency = 1,
                Image = "rbxassetid://139894671778338",
                ImageTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5)
            }
            local v65 = v41 * v37:NextNumber(0.12, 0.22)

            t15.Size = UDim2.fromScale(v65 / 1.7777777777777777, v64)
            t15.Rotation = v63 + 180
            t15.ImageColor3 = v39

            local ImageLabel = Instance.new("ImageLabel")

            for v66, v67 in pairs(t15) do
                ImageLabel[v66] = v67
            end

            ImageLabel.Parent = Frame2

            local v68 = math.rad(v63)
            local v69 = v57 + Vector2.new(v37:NextNumber(-0.25, 0.25) * v41, v41 * -0.36)

            table.insert(t8.Rays, {
                Image = ImageLabel,
                Centre = v69 + Vector2.new(math.sin(v68), -math.cos(v68)) * (v64 / 2),
                Opacity = v37:NextNumber(0.35, 0.6),
                Phase = v37:NextNumber(0, 6.283185307179586)
            })
        end

        local t17 = {
            BackgroundTransparency = 1,
            Visible = false,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(v41 / 1.7777777777777777, v41)
        }
        local Frame = Instance.new("Frame")

        for v70, v71 in pairs(t17) do
            Frame[v70] = v71
        end

        Frame.Parent = Frame2

        local t18 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            ScaleType = Enum.ScaleType.Fit
        }
        local ImageLabel2 = Instance.new("ImageLabel")

        for v72, v73 in pairs(t18) do
            ImageLabel2[v72] = v73
        end

        ImageLabel2.Parent = Frame
        ImageLabel2.Image = p34.Content.Images:Icon(v38, ImageLabel2)

        local v74 = v39:Lerp(Color3.new(1, 1, 1), 0.5)
        local t19 = {
            BackgroundTransparency = 1,
            Image = "rbxassetid://126573764066273",
            ImageTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            ImageColor3 = v74
        }
        local ImageLabel3 = Instance.new("ImageLabel")

        for v75, v76 in pairs(t19) do
            ImageLabel3[v75] = v76
        end

        ImageLabel3.Parent = Frame
        ImageLabel3.Position = UDim2.fromScale(0.5, 0.45)
        ImageLabel3.Size = UDim2.fromScale(1.25, 0.42)

        local Chests = t8.Chests
        local t20 = {
            Back = ImageLabel,
            Holder = Frame,
            Image = ImageLabel2
        }
        local t21 = {}
        local UIScale = Instance.new("UIScale")

        for v77, v78 in pairs(t21) do
            UIScale[v77] = v78
        end

        UIScale.Parent = Frame
        t20.Scale = UIScale
        t20.Seam = ImageLabel3
        t20.Rest = v57
        t20.DropAt = v58
        t20.Land = n1
        t20.FallTilt = v37:NextNumber(-12, 12)
        t20.RestTilt = v37:NextNumber(-3, 3)
        t20.Phase = v37:NextNumber(0, 6.283185307179586)
        table.insert(Chests, t20)

        for _ = 1, 7 do
            local v79 = if v37:NextNumber() < 0.5 then -1 else 1
            local t22 = {
                BackgroundTransparency = 1,
                Image = "rbxassetid://126573764066273",
                ImageTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                ImageColor3 = v5
            }
            local ImageLabel = Instance.new("ImageLabel")

            for v80, v81 in pairs(t22) do
                ImageLabel[v80] = v81
            end

            ImageLabel.Parent = Frame2

            local v82 = v37:NextNumber(0.025, 0.05) * v41 / 0.52 * 1.4

            ImageLabel.Size = UDim2.fromScale(v82 / 1.7777777777777777, v82)
            table.insert(t8.Dust, {
                Image = ImageLabel,
                From = v57 + Vector2.new(v37:NextNumber(-0.3, 0.3) * v41, v41 * 0.36),
                Velocity = Vector2.new(v79 * v37:NextNumber(0.15, 0.5), -v37:NextNumber(0.02, 0.1)) * v41 / 0.52,
                Land = n1,
                Life = v37:NextNumber(0.45, 0.7),
                Opacity = v37:NextNumber(0.35, 0.6)
            })
        end
    end

    t8.Rattles = { n1 + 0.15 }
    t8.TitleAt = t8.Rattles[1] + 0.15
    t8.ExitAt = t8.Rattles[1] + 0.4 + 0.5
    t8.EndAt = t8.ExitAt + 0.55 + (v40 - 1) * 0.05 + 0.15

    for i = 1, v40 * v54 do
        local v83 = t8.Chests[(i - 1) % v40 + 1]
        local t24 = {
            BackgroundTransparency = 1,
            Image = "rbxassetid://126573764066273",
            ImageTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            ImageColor3 = v39
        }
        local ImageLabel = Instance.new("ImageLabel")

        for v84, v85 in pairs(t24) do
            ImageLabel[v84] = v85
        end

        ImageLabel.Parent = Frame2

        local v86 = v37:NextNumber(0.015, 0.035)

        ImageLabel.Size = UDim2.fromScale(v86 / 1.7777777777777777, v86)
        table.insert(t8.Motes, {
            Image = ImageLabel,
            From = v83.Rest + Vector2.new(v37:NextNumber(-0.3, 0.3) * v41, v41 * -0.05),
            Velocity = Vector2.new(v37:NextNumber(-0.06, 0.06), -v37:NextNumber(0.12, 0.3)),
            Start = v37:NextNumber(t8.Rattles[1], t8.Rattles[1] + 0.4),
            Life = v37:NextNumber(0.9, 1.4),
            Sway = v37:NextNumber(0.005, 0.015),
            Phase = v37:NextNumber(0, 6.283185307179586),
            Opacity = v37:NextNumber(0.5, 0.85)
        })
    end

    if p36 > 1 then
        t8.Counter = label(Frame2, "x1", v9, 0.3, 0.13)
        t8.Counter.TextColor3 = v7

        local Counter = t8.Counter
        local t26 = {
            Thickness = 0.08,
            Color = v2,
            StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
            LineJoinMode = Enum.LineJoinMode.Miter
        }
        local UIStroke = Instance.new("UIStroke")

        for v87, v88 in pairs(t26) do
            UIStroke[v87] = v88
        end

        UIStroke.Parent = Counter
        t8.CounterStroke = UIStroke

        local t27 = {}
        local Counter2 = t8.Counter
        local UIScale = Instance.new("UIScale")

        for v89, v90 in pairs(t27) do
            UIScale[v89] = v90
        end

        UIScale.Parent = Counter2
        t8.CounterScale = UIScale
    end

    t8.Title = label(Frame2, string.upper(p35) .. (if p36 > 1 then " x" .. p36 else "") .. "!", v10, 1.5, 0.12)

    local Title = t8.Title
    local t28 = {
        Thickness = 0.08,
        Color = v2,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        LineJoinMode = Enum.LineJoinMode.Miter
    }
    local UIStroke = Instance.new("UIStroke")

    for v92, v93 in pairs(t28) do
        UIStroke[v92] = v93
    end

    UIStroke.Parent = Title
    t8.TitleStroke = UIStroke

    local t29 = {}
    local Title2 = t8.Title
    local UIScale = Instance.new("UIScale")

    for v94, v95 in pairs(t29) do
        UIScale[v94] = v95
    end

    UIScale.Parent = Title2
    t8.TitleScale = UIScale

    local t30 = {
        Rotation = 90,
        Color = ColorSequence.new(Color3.new(1, 1, 1), v39:Lerp(Color3.new(1, 1, 1), 0.25))
    }
    local Title3 = t8.Title
    local UIGradient2 = Instance.new("UIGradient")

    for v96, v97 in pairs(t30) do
        UIGradient2[v96] = v97
    end

    UIGradient2.Parent = Title3
    t8.Sub = label(Frame2, p36 > 1 and "Open them from your Items" or "Open it from your Items", v11, 1.2, 0.05)
    t8.Sub.TextColor3 = v6

    local Sub = t8.Sub
    local t31 = {
        Thickness = 0.08,
        Color = v2,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        LineJoinMode = Enum.LineJoinMode.Miter
    }
    local UIStroke2 = Instance.new("UIStroke")

    for v98, v99 in pairs(t31) do
        UIStroke2[v98] = v99
    end

    UIStroke2.Parent = Sub
    t8.SubStroke = UIStroke2
    t8.Sounds = {
        {
            Name = "AdminChestImpact",
            At = t8.Chests[1].Land
        },
        {
            Name = "EarlyLeaveRattle",
            At = t8.Rattles[1]
        }
    }

    return t8
end

local function fade(p37, p38, p39) -- line: 405
    p37.TextTransparency = p39
    p38.Transparency = p39
end

function t1.Pose(p40, p41, p42) -- line: 410
    -- upvalues: lerp (copy), v11 (copy)
    local Size = p41.Size
    local v100 = p41.ExitAt <= p42
    local v102 = math.clamp((p42 - p41.ExitAt) / 0.55, 0, 1)
    local v104 = math.clamp((p42 - p41.ExitAt) / 0.2, 0, 1)
    local v106 = math.clamp((p42 - 0) / 0.3, 0, 1) * (1 - v102)

    p41.Backdrop.BackgroundTransparency = 1 - v106 * 0.44999999999999996

    if v100 and p41.Target == false then
        p41.Target = p40:TargetOf(p41) or nil
    end

    local v107 = p41.Rattles[1]
    local v108 = if p42 < v107 or v107 + 0.4 < p42 then 0 else math.sin(3.141592653589793 * (p42 - v107) / 0.4)
    local v110 = if p41.Rattles[1] <= p42 then 0.25 else 0
    local v111 = math.max(v108, v110) * (1 - v102)
    local n2 = 0

    for v112, v113 in ipairs(p41.Chests) do
        local v114 = v113.DropAt <= p42

        v113.Holder.Visible = v114

        if v114 then
            local v116 = math.clamp((p42 - v113.DropAt) / 0.3, 0, 1)
            local v117 = v113.Rest - Vector2.new(0, (1 - v116 * v116) * 1.1)
            local v118 = lerp(v113.FallTilt, v113.RestTilt, v116)
            local v119 = p42 - v113.Land
            local v120

            if v119 >= 0 then
                n2 += 1

                local v126 = v117 - Vector2.new(0, 0.05 * Size * math.exp(-7 * v119) * math.abs((math.sin(12 * v119))))

                v120 = 1 - math.exp(-10 * v119) * 0.08 * math.cos(14 * v119)
                v118 += v108 * 7 * math.sin(p42 * 45 + v113.Phase)
                v117 = v126 - Vector2.new(0, 0.04 * Size * v108 * math.abs((math.sin(p42 * 22 + v113.Phase))))
            else
                v120 = 1
            end

            local v137 = (1 - math.cos(3.141592653589793 * math.clamp((p42 - (p41.ExitAt + (v112 - 1) * 0.05)) / 0.55, 0, 1))) / 2

            if v137 > 0 then
                v117 = v117:Lerp(p41.Target or v113.Rest + Vector2.new(0, 1.2), v137) - Vector2.new(0, math.sin(3.141592653589793 * v137) * 0.15)
                v120 *= lerp(1, 0.22, v137)
            end

            v113.Holder.Position = UDim2.fromScale(v117.X / 1.7777777777777777, v117.Y)
            v113.Holder.Rotation = v118
            v113.Scale.Scale = v120
            v113.Image.ImageTransparency = math.clamp((v137 - 0.75) / 0.25, 0, 1)

            local v142 = math.sin(p42 * 50 + v113.Phase) * 0.3 + 0.7
            local Back = v113.Back
            local v143 = v117 + Vector2.new(0, -0.36 * Size * 0.5)

            Back.Position = UDim2.fromScale(v143.X / 1.7777777777777777, v143.Y)
            v113.Back.ImageTransparency = 1 - math.min(v108 * 0.85 * v142 + v110 * 0.3, 1) * (1 - v137)
            v113.Seam.ImageTransparency = 1 - math.min((if v119 >= 0 then 1 else 0) * 0.1 + v108 * 0.9 * v142 + v110 * 0.3, 1) * (1 - v137)
        end
    end

    for _, v146 in ipairs(p41.Rays) do
        local v148 = math.sin(p42 * 30 + v146.Phase) * 0.25 + 0.75
        local Image, Centre = v146.Image, v146.Centre

        Image.Position = UDim2.fromScale(Centre.X / 1.7777777777777777, Centre.Y)
        v146.Image.ImageTransparency = 1 - v146.Opacity * v111 * v148
    end

    for _, v149 in ipairs(p41.Motes) do
        local v150 = p42 - v149.Start
        local v151 = v150 >= 0 and v150 <= v149.Life

        v149.Image.Visible = v151

        if v151 then
            local v154 = v149.From + v149.Velocity * v150 + Vector2.new(v149.Sway * math.sin(5 * v150 + v149.Phase), 0)

            v149.Image.Position = UDim2.fromScale(v154.X / 1.7777777777777777, v154.Y)
            v149.Image.ImageTransparency = 1 - v149.Opacity * math.sin(3.141592653589793 * v150 / v149.Life) * (1 - v102)
        end
    end

    for _, v156 in ipairs(p41.Dust) do
        local v157 = p42 - v156.Land
        local v158 = v157 >= 0 and v157 <= v156.Life

        v156.Image.Visible = v158

        if v158 then
            local v160 = (1 - math.exp(-4 * v157)) / 4
            local Image = v156.Image
            local v161 = v156.From + v156.Velocity * v160

            Image.Position = UDim2.fromScale(v161.X / 1.7777777777777777, v161.Y)
            v156.Image.ImageTransparency = 1 - v156.Opacity * (1 - v157 / v156.Life)
        end
    end

    if p41.Counter then
        local v162 = if #p41.Chests <= n2 then p41.Count else math.max(n2, 1)

        p41.Counter.Visible = n2 > 0
        p41.Counter.Text = "x" .. v162

        local Land = p41.Chests[math.max(n2, 1)].Land

        p41.CounterScale.Scale = math.exp(math.max(p42 - Land, 0) * -9) * 0.25 + 1

        local Counter, CounterStroke = p41.Counter, p41.CounterStroke

        Counter.TextTransparency = v104
        CounterStroke.Transparency = v104
    end

    local v166 = math.clamp((p42 - p41.TitleAt) / 0.4, 0, 1)

    p41.Title.Visible = p41.TitleAt <= p42
    p41.TitleScale.Scale = lerp(1.8, 1, (v166 - 1) ^ 3 * 2.1 + 1 + (v166 - 1) ^ 2 * 1.1)

    local Title, TitleStroke = p41.Title, p41.TitleStroke
    local v170 = math.max(1 - math.clamp((p42 - p41.TitleAt) / 0.1, 0, 1), v104)

    Title.TextTransparency = v170
    TitleStroke.Transparency = v170

    local v172 = math.clamp((p42 - (p41.TitleAt + 0.3)) / 0.3, 0, 1)

    p41.Sub.Visible = v172 > 0

    local Sub = p41.Sub
    local v173 = v11 + Vector2.new(0, (1 - v172) * 0.03)

    Sub.Position = UDim2.fromScale(v173.X / 1.7777777777777777, v173.Y)

    local Sub2, SubStroke = p41.Sub, p41.SubStroke
    local v175 = math.max(1 - v172, v104)

    Sub2.TextTransparency = v175
    SubStroke.Transparency = v175
end

function t1.PlaySounds(p43, p44, p45) -- line: 511
    for v176, v177 in ipairs(p44.Sounds) do
        if not p44.Played[v176] and not (p45 < v177.At) then
            p44.Played[v176] = true

            if p45 - v177.At <= 0.25 then
                p43.Modules.Sound.Play({
                    Volume = 0.28,
                    Name = v177.Name,
                    PlaybackSpeed = v177.Speed
                })
            end
        end
    end
end

function t1.Play(p46, p47, p48) -- line: 523
    -- upvalues: RunService (copy), HideAll (copy), LocalPlayer (copy)
    if p46.Scene then
        table.insert(p46.Queue, {
            Name = p47,
            Count = p48
        })
        p46:Skip(p46.Scene)
    else
        local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if PlayerGui then
            local Build = p46.Build
            local ok, result = pcall(Build, p46, p47, p48)

            if ok then
                local function v178() -- line: 543
                    -- upvalues: PlayerGui (copy), result (copy), HideAll (copy)
                    if HideAll.IsPushed() then
                        HideAll.Keep(result.Gui)
                    end

                    result.Gui.Parent = PlayerGui
                end

                local ok, result2 = pcall(v178)

                if ok then
                    p46.Scene = result
                    result.Start = os.clock()
                    result.Clock = RunService.Heartbeat:Connect(function() -- line: 557
                        -- upvalues: p46 (copy), result (copy)
                        local v179 = os.clock() - result.Start

                        local function v180() -- line: 560
                            -- upvalues: v179 (copy), p46 (copy), result (copy)
                            p46:Pose(result, v179)
                            p46:PlaySounds(result, v179)
                        end

                        local ok, result2 = pcall(v180)

                        if ok then
                            if result.EndAt <= v179 then
                                p46:Finish(result)
                            end
                        else
                            warn(string.format("[ChestHype] %s", (tostring(result2))))
                            p46:Finish(result)
                        end
                    end)
                else
                    warn(string.format("[ChestHype] mount failed: %s", (tostring(result2))))
                    result.Gui:Destroy()
                    p46:PlayNext()
                end
            else
                warn(string.format("[ChestHype] build failed: %s", (tostring(result))))
                p46:PlayNext()
            end
        else
            p46:PlayNext()
        end
    end
end

function t1.Skip(_, p50) -- line: 575
    if os.clock() - p50.Start >= p50.ExitAt then
        return
    end

    for v181, v182 in ipairs(p50.Sounds) do
        if v182.At < p50.ExitAt then
            p50.Played[v181] = true
        end
    end

    p50.Start = os.clock() - p50.ExitAt
end

function t1.Finish(p51, p52) -- line: 588
    if p51.Scene ~= p52 then
        return
    end

    p51.Scene = false
    p52.Clock:Disconnect()
    p52.Gui:Destroy()
    p51:PlayNext()
end

function t1.PlayNext(p53) -- line: 600
    local v183 = table.remove(p53.Queue, 1)

    if v183 then
        task.defer(function() -- line: 603
            -- upvalues: p53 (copy), v183 (copy)
            p53:Play(v183.Name, v183.Count)
        end)
    end
end

return t1
