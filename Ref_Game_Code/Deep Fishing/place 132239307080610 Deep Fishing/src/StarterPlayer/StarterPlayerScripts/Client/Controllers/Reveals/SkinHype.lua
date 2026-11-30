-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local Animation = require(ReplicatedStorage.Shared.UI.Modules.Animation)
local lerp = math.lerp
local LocalPlayer = Players.LocalPlayer
local t1 = {}
local v1 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy)
local v2 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Bold)
local v3 = Color3.fromRGB(20, 20, 20)
local v4 = Color3.fromRGB(18, 12, 34)
local v5 = Color3.fromRGB(3, 2, 8)
local v6 = Color3.fromRGB(255, 214, 90)
local v7 = Color3.fromRGB(205, 205, 220)
local v8 = Vector2.new(0.56, 0.5)
local v9 = Vector2.new(1.22, 0.25)
local v10 = Vector2.new(1.22, 0.36)
local v11 = Vector2.new(1.22, 0.54)
local v12 = Vector2.new(1.22, 0.69)
local v13 = Vector2.new(1.22, 0.8)
local v14 = Vector2.new(1.22, 0.665)
local v15 = Vector2.new(1.22, 0.74)
local v16 = Vector2.new(1.22, 0.84)
local v17 = Vector2.new(0.7071, -0.7071)
local v18 = Vector2.new(0.7071, 0.7071)

local function phase(p1, p2, p3) -- line: 107
    return (math.clamp((p1 - p2) / p3, 0, 1))
end

local function outCubic(p4) -- line: 111
    return 1 - (1 - p4) ^ 3
end

local function outBack(p5) -- line: 115
    return (p5 - 1) ^ 3 * 2.1 + 1 + (p5 - 1) ^ 2 * 1.1
end

local function inOutSine(p6) -- line: 119
    return (1 - math.cos(3.141592653589793 * p6)) / 2
end

local function at(p7) -- line: 123
    return UDim2.fromScale(p7.X / 1.7777777777777777, p7.Y)
end

local function box(p8, p9) -- line: 127
    return UDim2.fromScale(p8 / 1.7777777777777777, p9)
end

local function commas(p10) -- line: 131
    local v22 = tostring((math.floor(p10)))
    local v23 = string.reverse((string.gsub(string.reverse(v22), "(%d%d%d)", "%1,")))

    return (string.gsub(v23, "^,", ""))
end

local function new(p11, p12, p13) -- line: 137
    local v24 = Instance.new(p11)

    for v25, v26 in pairs(p12) do
        v24[v25] = v26
    end

    v24.Parent = p13

    return v24
end

local function outline(p14, p15) -- line: 146
    -- upvalues: v3 (copy)
    local t2 = {
        Color = v3,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        Thickness = p15,
        LineJoinMode = Enum.LineJoinMode.Miter
    }
    local UIStroke = Instance.new("UIStroke")

    for v27, v28 in pairs(t2) do
        UIStroke[v27] = v28
    end

    UIStroke.Parent = p14

    return UIStroke
end

local function label(p16, p17, p18) -- line: 155
    -- upvalues: v1 (copy)
    local t3 = {
        BackgroundTransparency = 1,
        TextScaled = true,
        TextTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        FontFace = v1,
        Text = p17,
        TextColor3 = Color3.new(1, 1, 1)
    }
    local TextLabel = Instance.new("TextLabel")

    for v29, v30 in pairs(t3) do
        TextLabel[v29] = v30
    end

    TextLabel.Parent = p16

    for v31, v32 in pairs(p18 or {}) do
        TextLabel[v31] = v32
    end

    return TextLabel
end

function t1.Init(p19) -- line: 173
    p19.Expected = {}
    p19.Queue = {}
    p19.Scene = false
    p19.Owned = p19:Snapshot(p19.PlayerData:Get())
    p19.PlayerData:OnUpdate("Skins", function() -- line: 178
        -- upvalues: p19 (copy)
        local v33 = p19:Snapshot(p19.PlayerData:Get())

        for v34, v35 in pairs(v33) do
            local v36 = p19.Owned[v34]

            if v35.Count > (if v36 then v36.Count else 0) then
                p19:Arrived(v34, p19:NewSerial(v36, v35))
            end
        end

        p19.Owned = v33
    end)
end

function t1.Snapshot(p20, p21) -- line: 191
    local Skin = p20.Content.Item.Skin
    local t4 = {}
    local v37 = type(p21) == "table"
    local v38 = if v37 then type(p21.Skins) == "table" else nil
    local v39 = if not v37 or not v38 then {} else p21.Skins

    for v40, v41 in pairs(v39) do
        local t5 = {}

        for _, v42 in ipairs(Skin:GetSerials(p21, v40)) do
            t5[v42] = true
        end

        t4[v40] = {
            Count = Skin:CountOf(v41),
            Serials = t5
        }
    end

    return t4
end

function t1.NewSerial(_, p23, p24) -- line: 207
    local v43

    for v44 in pairs(p24.Serials) do
        if not (p23 and p23.Serials[v44]) and (v43 == nil or v43 < v44) then
            v43 = v44
        end
    end

    return v43
end

function t1.Expect(p25, p26) -- line: 217
    p25.Expected[p26] = os.clock()
end

function t1.ExpectEarned(p27) -- line: 223
    p27.EarnedAt = os.clock()
end

function t1.Arrived(p28, p29, p30) -- line: 227
    local v45 = p28.Expected[p29]

    p28.Expected[p29] = nil

    if not v45 or os.clock() - v45 > 120 then
        local P08 = p28.Config.PolishConfig.P08

        if P08.Enabled and p28.EarnedAt and os.clock() - p28.EarnedAt <= P08.Window then
            p28.EarnedAt = nil
            p28:Play(p29, p30, true)
        end
    else
        p28:Play(p29, p30)
    end
end

function t1.StockMax(p31, p32) -- line: 242
    local function v46() -- line: 243
        -- upvalues: p31 (copy), p32 (copy)
        local Stock = p31.Controllers.Offers.Stock
        local v47 = Stock:ProductToItem(p32)

        return v47 and Stock.Max[v47]
    end

    local ok, result = pcall(v46)

    return if ok and type(result) == "number" and result > 0 then result else nil
end

function t1.Build(p33, p34, p35, p36) -- line: 251
    -- upvalues: Animation (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy), v9 (copy), v10 (copy), v11 (copy), v12 (copy), v13 (copy), v14 (copy), v15 (copy), v16 (copy), commas (copy), label (copy)
    local v48 = Random.new()
    local v49 = p33.Content.Item.Skin.Items[p34]
    local v50 = if p36 and v49 and v49.Rarity then v49.Rarity else "Exclusive"
    local v51 = p33.Config.SkinOfferConfig.Gradients[p34] or p33.Utils.Text.Visuals.RaritySequence(v50)
    local Keypoints = v51.Keypoints
    local Value = Keypoints[1].Value
    local Value2 = Keypoints[#Keypoints].Value
    local t6 = {
        Hold = 0,
        Name = p34,
        Serial = p35,
        Earned = p36,
        Played = {}
    }
    local t7 = {
        Name = "SkinHype",
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        DisplayOrder = 20,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }
    local ScreenGui = Instance.new("ScreenGui")

    for v52, v53 in pairs(t7) do
        ScreenGui[v52] = v53
    end

    ScreenGui.Parent = nil
    t6.Gui = ScreenGui

    local Backdrop = {
        Active = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(1, 1, 1)
    }
    local Frame = Instance.new("Frame")

    for v54, v55 in pairs(Backdrop) do
        Frame[v54] = v55
    end

    Frame.Parent = ScreenGui
    t6.Backdrop = Frame
    t7 = {
        Rotation = 90,
        Color = ColorSequence.new(v4, v5)
    }
    Backdrop = t6.Backdrop
    Frame = Instance.new("UIGradient")

    for v56, v57 in pairs(t7) do
        Frame[v56] = v57
    end

    Frame.Parent = Backdrop
    Backdrop = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1)
    }

    local Frame2 = Instance.new("Frame")

    for v58, v59 in pairs(Backdrop) do
        Frame2[v58] = v59
    end

    Frame2.Parent = ScreenGui
    Backdrop = {
        AspectRatio = 1.7777777777777777
    }
    Frame = Instance.new("UIAspectRatioConstraint")

    for v60, v61 in pairs(Backdrop) do
        Frame[v60] = v61
    end

    Frame.Parent = Frame2
    t6.Stage = Frame2
    t6.Motes = {}

    local v62, v63, ImageLabel, v64, v65, Digits

    for _ = 1, 30 do
        v62 = v48:NextNumber(0.018, 0.05)
        v64 = Vector2.new(v48:NextNumber(0, 1.7777777777777777), v48:NextNumber(0.1, 1.25))
        v63 = v64 - v8
        v65 = {
            BackgroundTransparency = 1,
            Image = "rbxassetid://126573764066273",
            ImageTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(v62 / 1.7777777777777777, v62),
            ImageColor3 = Value:Lerp(Value2, v48:NextNumber())
        }
        ImageLabel = Instance.new("ImageLabel")

        for v66, v67 in pairs(v65) do
            ImageLabel[v66] = v67
        end

        ImageLabel.Parent = Frame2

        local Motes = t6.Motes

        Digits = {
            Image = ImageLabel,
            Start = v64
        }

        if v63.Magnitude > 0.001 then
            Digits.Away = v63.Unit
        else
            Digits.Away = Vector2.new(0, -1)
        end

        Digits.Burst = 0.22 * v48:NextNumber(0.4, 1.3)
        Digits.Rise = v48:NextNumber(0.03, 0.09)
        Digits.Sway = v48:NextNumber(0.005, 0.02)
        Digits.Freq = v48:NextNumber(0.8, 2)
        Digits.Phase = v48:NextNumber(0, 6.283185307179586)
        Digits.Delay = v48:NextNumber(0, 0.5)
        Digits.Opacity = v48:NextNumber(0.3, 0.75)
        table.insert(Motes, Digits)
    end

    Frame = {
        BackgroundTransparency = 1,
        Image = "rbxassetid://126573764066273",
        ImageTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    Frame.Position = UDim2.fromScale(v8.X / 1.7777777777777777, v8.Y)
    Frame.Size = UDim2.fromScale(0.646875, 1.15)
    Frame.ImageColor3 = Value:Lerp(Value2, 0.5)

    local ImageLabel2 = Instance.new("ImageLabel")

    for v68, v69 in pairs(Frame) do
        ImageLabel2[v68] = v69
    end

    ImageLabel2.Parent = Frame2
    t6.Halo = ImageLabel2
    Backdrop = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    Backdrop.Position = UDim2.fromScale(v8.X / 1.7777777777777777, v8.Y)
    Backdrop.Size = UDim2.fromScale(0.43875000000000003, 0.78)

    local Frame3 = Instance.new("Frame")

    for v70, v71 in pairs(Backdrop) do
        Frame3[v70] = v71
    end

    Frame3.Parent = Frame2

    local v72 = {}

    ImageLabel2 = Instance.new("UIScale")

    for v73, v74 in pairs(v72) do
        ImageLabel2[v73] = v74
    end

    ImageLabel2.Parent = Frame3
    t6.ShowcaseScale = ImageLabel2

    local function icon(p37) -- line: 335
        -- upvalues: p33 (copy), v49 (copy), Frame3 (copy)
        local t8 = {
            BackgroundTransparency = 1,
            ImageTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            ScaleType = Enum.ScaleType.Fit,
            ImageColor3 = p37
        }
        local ImageLabel = Instance.new("ImageLabel")

        for v75, v76 in pairs(t8) do
            ImageLabel[v75] = v76
        end

        ImageLabel.Parent = Frame3
        ImageLabel.Image = p33.Content.Images:Icon(v49, ImageLabel)

        return ImageLabel
    end

    t6.Silhouette = icon(Color3.new(0, 0, 0))
    t6.Art = icon(Color3.new(1, 1, 1))
    t6.Art.ImageTransparency = 0
    ImageLabel2 = {
        Rotation = -45,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.44, 0),
            NumberSequenceKeypoint.new(0.56, 1),
            NumberSequenceKeypoint.new(1, 1)
        })
    }
    v62 = t6.Art
    v64 = Instance.new("UIGradient")

    for v77, v78 in pairs(ImageLabel2) do
        v64[v77] = v78
    end

    v64.Parent = v62
    t6.Mask = v64
    ImageLabel2 = {
        Rotation = -45,
        BackgroundTransparency = 1,
        Image = "rbxassetid://126573764066273",
        ImageTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.09000000000000001, 1.014)
    }
    v62 = Instance.new("ImageLabel")

    for v79, v80 in pairs(ImageLabel2) do
        v62[v79] = v80
    end

    v62.Parent = Frame2
    t6.Streak = v62
    t6.Glints = {}

    local v81

    for _ = 1, 4 do
        v63 = t6.Glints
        v81 = {}
        ImageLabel = {
            BackgroundTransparency = 1,
            Image = "rbxassetid://131953808408940",
            Visible = false,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(0.03937500000000001, 0.07),
            ImageColor3 = Color3.new(1, 1, 1):Lerp(Value, 0.25)
        }
        Digits = Instance.new("ImageLabel")

        for v82, v83 in pairs(ImageLabel) do
            Digits[v82] = v83
        end

        Digits.Parent = Frame2
        v81.Image = Digits
        v81.At = v48:NextNumber(0.15, 0.8)
        v81.Along = v48:NextNumber(-0.25, 0.25)
        v81.Life = v48:NextNumber(0.3, 0.45)
        v81.Spin = v48:NextNumber(60, 140)
        table.insert(v63, v81)
    end

    local function block(p38, p39, p40) -- line: 389
        -- upvalues: Frame2 (copy)
        local t9 = {
            BackgroundTransparency = 1,
            Visible = false,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(p38.X / 1.7777777777777777, p38.Y),
            Size = UDim2.fromScale(p39 / 1.7777777777777777, p40)
        }
        local Frame = Instance.new("Frame")

        for v84, v85 in pairs(t9) do
            Frame[v84] = v85
        end

        Frame.Parent = Frame2

        return Frame
    end

    t6.TitleBlock = block(v9, 0.95, 0.12)

    local v86 = {}

    v62 = t6.TitleBlock
    v64 = Instance.new("UIScale")

    for v87, v88 in pairs(v86) do
        v64[v87] = v88
    end

    v64.Parent = v62
    t6.TitleScale = v64
    v86 = t6.TitleBlock
    v62 = if p36 then p33.Config.PolishConfig.P08.Title else "EXCLUSIVE SKIN!"
    t6.Title = label(v86, v62)
    v86 = t6.Title
    v62 = {
        Thickness = 0.08,
        Color = v3,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        LineJoinMode = Enum.LineJoinMode.Miter
    }
    v64 = Instance.new("UIStroke")

    for v89, v90 in pairs(v62) do
        v64[v89] = v90
    end

    v64.Parent = v86
    t6.TitleStroke = v64
    p33.Utils.Text.Visuals.PaintRarity(t6.Title, v50)
    t6.NameBlock = block(v10, 0.95, 0.075)

    local v91 = {}

    v62 = t6.NameBlock
    v64 = Instance.new("UIScale")

    for v92, v93 in pairs(v91) do
        v64[v92] = v93
    end

    v64.Parent = v62
    t6.NameScale = v64
    t6.NameLabel = label(t6.NameBlock, v49 and v49.UIName or p34)
    v91 = t6.NameLabel

    local UIName = {
        Thickness = 0.08,
        Color = v3,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        LineJoinMode = Enum.LineJoinMode.Miter
    }

    v64 = Instance.new("UIStroke")

    for v94, v95 in pairs(UIName) do
        v64[v94] = v95
    end

    v64.Parent = v91
    t6.NameStroke = v64
    v72 = {
        Color = v51
    }
    v91 = t6.NameLabel
    UIName = Instance.new("UIGradient")

    for v96, v97 in pairs(v72) do
        UIName[v96] = v97
    end

    UIName.Parent = v91
    t6.Row = block(v11, 1, 0.18)

    local v98 = {}

    UIName = t6.Row
    v64 = Instance.new("UIScale")

    for v99, v100 in pairs(v98) do
        v64[v99] = v100
    end

    v64.Parent = UIName
    t6.RowScale = v64
    t6.Digits = {}
    t6.Locks = {}

    local v101, v102, UIScale, v103

    if p36 then
        t6.StampAt = 1.47
    elseif p35 then
        v72 = {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        }
        v98 = t6.Row
        UIName = Instance.new("UIListLayout")

        for v104, v105 in pairs(v72) do
            UIName[v104] = v105
        end

        UIName.Parent = v98
        v72 = {
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.055, 1)
        }
        v98 = t6.Row
        UIName = Instance.new("Frame")

        for v106, v107 in pairs(v72) do
            UIName[v106] = v107
        end

        UIName.Parent = v98
        t6.Hash = label(UIName, "#")
        v98 = t6.Hash
        UIName = {
            Thickness = 0.08,
            Color = v3,
            StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
            LineJoinMode = Enum.LineJoinMode.Miter
        }
        v64 = Instance.new("UIStroke")

        for v108, v109 in pairs(UIName) do
            v64[v108] = v109
        end

        v64.Parent = v98
        t6.HashStroke = v64
        v72 = tostring(p35)

        for i = 1, #v72 do
            v63 = {
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                Size = UDim2.fromScale(0.055, 1),
                LayoutOrder = i
            }
            v81 = t6.Row
            v65 = Instance.new("Frame")

            for v110, v111 in pairs(v63) do
                v65[v110] = v111
            end

            v65.Parent = v81
            v81 = {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(1, 1)
            }

            local Frame = Instance.new("Frame")

            for v112, v113 in pairs(v81) do
                Frame[v112] = v113
            end

            Frame.Parent = v65
            v64 = (i - 1) * 0.12 + 1.72
            v65 = t6.Locks
            table.insert(v65, v64)
            v81 = label(Frame, "0")
            v65 = label(Frame, "1")
            Digits = t6.Digits
            v101 = {
                Shown = -1
            }
            v102 = {}
            UIScale = Instance.new("UIScale")

            for v114, v115 in pairs(v102) do
                UIScale[v114] = v115
            end

            UIScale.Parent = Frame
            v101.Scale = UIScale
            v101.Current = v81
            v102 = {
                Thickness = 0.08,
                Color = v3,
                StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
                LineJoinMode = Enum.LineJoinMode.Miter
            }
            UIScale = Instance.new("UIStroke")

            for v116, v117 in pairs(v102) do
                UIScale[v116] = v117
            end

            UIScale.Parent = v81
            v101.CurrentStroke = UIScale
            v101.Next = v65
            v102 = {
                Thickness = 0.08,
                Color = v3,
                StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
                LineJoinMode = Enum.LineJoinMode.Miter
            }
            UIScale = Instance.new("UIStroke")

            for v118, v119 in pairs(v102) do
                UIScale[v118] = v119
            end

            UIScale.Parent = v65
            v101.NextStroke = UIScale
            v102 = (i + 2) * 10
            v103 = string.sub(v72, i, i)
            v101.Travel = v102 + tonumber(v103)
            v101.Lock = v64
            table.insert(Digits, v101)
        end

        t6.StampAt = t6.Locks[#t6.Locks] + 0.12
    else
        t6.Limited = label(t6.Row, "LIMITED EDITION", {
            TextColor3 = v6
        })
        v98 = t6.Limited
        UIName = {
            Thickness = 0.08,
            Color = v3,
            StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
            LineJoinMode = Enum.LineJoinMode.Miter
        }
        v64 = Instance.new("UIStroke")

        for v120, v121 in pairs(UIName) do
            v64[v120] = v121
        end

        v64.Parent = v98
        t6.LimitedStroke = v64
        t6.StampAt = 1.47
    end

    local P08 = p33.Config.PolishConfig.P08

    v98 = not p36 and P08.Enabled and P08.Exclusive

    local v122, v123

    if p36 then
        v122 = 1.27
        v123 = false
        t6.Hold = P08.Hold
    elseif v98 then
        t6.Hold = P08.Hold
        v122 = t6.StampAt + 0.2 + 0.15
        v123 = false
    else
        v123 = true
    end

    if not v123 then
        t6.WearAt = v122
        t6.WearFrom = P08.PopFrom
        t6.WearTime = P08.PopTime
        v64 = if p36 then v11 else v16
        t6.WearBlock = block(v64, 1, 0.18)

        local t10 = {}

        v63 = t6.WearBlock
        v81 = Instance.new("UIScale")

        for v124, v125 in pairs(t10) do
            v81[v124] = v125
        end

        v81.Parent = v63
        t6.WearScale = v81

        local ButtonColors = p33.Modules.World.PrefabFolder.Get("ButtonColors")

        v63 = {
            BackgroundTransparency = 1,
            Text = "",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(P08.ButtonWidth, P08.ButtonHeight),
            BackgroundColor3 = Color3.new(1, 1, 1)
        }
        v81 = t6.WearBlock
        v65 = Instance.new("TextButton")

        for v126, v127 in pairs(v63) do
            v65[v126] = v127
        end

        v65.Parent = v81
        t6.Wear = v65
        t10 = {
            CornerRadius = UDim.new(P08.Corner, 0)
        }
        v63 = t6.Wear
        v81 = Instance.new("UICorner")

        for v128, v129 in pairs(t10) do
            v81[v128] = v129
        end

        v81.Parent = v63
        v63 = t6.Wear
        v81 = P08.ButtonStroke
        v65 = {
            Color = v3,
            StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
            Thickness = v81,
            LineJoinMode = Enum.LineJoinMode.Miter
        }
        ImageLabel = Instance.new("UIStroke")

        for v130, v131 in pairs(v65) do
            ImageLabel[v130] = v131
        end

        ImageLabel.Parent = v63
        t6.WearBorder = ImageLabel
        t6.WearBorder.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        t6.WearBorder.LineJoinMode = Enum.LineJoinMode.Round
        ButtonColors[P08.ButtonColor]:Clone().Parent = t6.Wear
        t6.WearLabel = label(t6.Wear, P08.Button, {
            Size = UDim2.fromScale(P08.TextWidth, P08.TextHeight),
            FontFace = v2
        })
        v63 = t6.WearLabel
        v81 = P08.TextStroke
        v65 = {
            Color = v3,
            StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
            Thickness = v81,
            LineJoinMode = Enum.LineJoinMode.Miter
        }
        ImageLabel = Instance.new("UIStroke")

        for v132, v133 in pairs(v65) do
            ImageLabel[v132] = v133
        end

        ImageLabel.Parent = v63
        t6.WearStroke = ImageLabel
        Animation:InitButton(t6.Wear)
        t6.Wear.Destroying:Once(function() -- line: 499
            -- upvalues: t6 (copy), Animation (copy)
            Animation:SetButtonNil(t6.Wear)
        end)
        t6.Wear.MouseButton1Click:Connect(function() -- line: 502
            -- upvalues: p33 (copy), p34 (copy), p35 (copy), t6 (copy), P08 (copy), ButtonColors (copy)
            if t6.Worn then
                return
            end

            t6.Worn = true
            p33.Modules.Sound.Play(P08.Sound)
            p33.Events.Client("Skins"):Fire(true, "Equip", p34, p35 or 0)
            t6.WearLabel.Text = P08.Worn
            t6.Wear[P08.ButtonColor]:Destroy()
            ButtonColors[P08.WornColor]:Clone().Parent = t6.Wear
        end)
    end

    v122 = if v98 then v14 else v12
    t6.OfPos = v122
    v122 = if v98 then v15 else v13
    t6.BoostPos = v122
    v98 = if not p35 or p36 then nil else p33:StockMax(p34)
    t6.OfBlock = block(t6.OfPos, 1, 0.055)
    v64 = t6.OfBlock
    v63 = if v98 then "of " .. commas(v98) else ""
    t6.Of = label(v64, v63, {
        TextColor3 = v7
    })
    v64 = t6.Of
    v63 = {
        Thickness = 0.08,
        Color = v3,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        LineJoinMode = Enum.LineJoinMode.Miter
    }
    v81 = Instance.new("UIStroke")

    for v134, v135 in pairs(v63) do
        v81[v134] = v135
    end

    v81.Parent = v64
    t6.OfStroke = v81
    t6.BoostBlock = block(t6.BoostPos, 1.05, 0.06)

    local t11 = {}

    for _, v136 in ipairs(p33.Config.SkinBoostConfig.Lines(p34)) do
        v101 = string.format
        v102 = v136.Color
        UIScale = v136.Value
        v103 = v136.Name
        table.insert(t11, v101("<font color=\"%s\">%s</font> %s", v102, UIScale, v103))
    end

    t6.BoostLabel = label(t6.BoostBlock, table.concat(t11, "    "), {
        RichText = true
    })
    v64 = t6.BoostLabel
    v63 = {
        Thickness = 0.08,
        Color = v3,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        LineJoinMode = Enum.LineJoinMode.Miter
    }
    v81 = Instance.new("UIStroke")

    for v137, v138 in pairs(v63) do
        v81[v137] = v138
    end

    v81.Parent = v64
    t6.BoostStroke = v81
    v64 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Value:Lerp(Color3.new(1, 1, 1), 0.55)
    }
    v63 = Instance.new("Frame")

    for v139, v140 in pairs(v64) do
        v63[v139] = v140
    end

    v63.Parent = ScreenGui
    t6.Flash = v63
    t6.Sounds = {
        {
            At = 0.9,
            Name = "Magic_Logo"
        },
        {
            Name = "Bell",
            At = t6.StampAt
        }
    }

    return t6
end

local function fade(p41, p42, p43) -- line: 547
    p41.TextTransparency = p43
    p42.Transparency = p43
end

function t1.Pose(_, p45, p46) -- line: 552
    -- upvalues: lerp (copy), v6 (copy), v8 (copy), v17 (copy), v18 (copy)
    local v142 = math.clamp((p46 - (3 + p45.Hold)) / 0.5, 0, 1)
    local v144 = math.clamp((p46 - 0) / 0.3, 0, 1) * (1 - v142)
    local v145 = p46 - 0.9

    p45.Backdrop.BackgroundTransparency = 1 - v144 * 0.6
    p45.Stage.Position = UDim2.fromScale(0.5, 0.5 - v142 * 1.1 * v142)

    for _, v146 in ipairs(p45.Motes) do
        local v147 = if v145 > 0 then v146.Burst * (1 - math.exp(v145 * -3)) else 0
        local v150 = v146.Start + Vector2.new(v146.Sway * math.sin(p46 * v146.Freq + v146.Phase), -v146.Rise * p46) + v146.Away * v147

        v146.Image.Position = UDim2.fromScale(v150.X / 1.7777777777777777, v150.Y)
        v146.Image.ImageTransparency = 1 - v146.Opacity * math.clamp((p46 - v146.Delay) / 0.5, 0, 1) * (1 - v142)
    end

    local v152 = if v145 >= 0 then math.exp(v145 * -3.5) * 0.4 else 0
    local v155 = math.clamp((p46 - 0.1) / 0.3, 0, 1) * 0.5

    p45.Halo.ImageTransparency = 1 - math.min(v155 + v152, 1) * (1 - v142)

    local Halo2 = p45.Halo
    local v158 = (math.sin(p46 * 1.3) * 0.04 + 1) * 1.15
    local v160 = (math.sin(p46 * 1.3) * 0.04 + 1) * 1.15

    Halo2.Size = UDim2.fromScale(v158 / 1.7777777777777777, v160)
    p45.Silhouette.ImageTransparency = 1 - math.clamp((p46 - 0.1) / 0.3, 0, 1)

    local v164 = (1 - math.cos(3.141592653589793 * math.clamp((p46 - 0.4) / 0.5, 0, 1))) / 2

    p45.Mask.Offset = Vector2.new(-0.5, 0.5):Lerp(Vector2.new(0.5, -0.5), v164) * 1.24

    local v166 = math.clamp((p46 - 0.9) / 0.5, 0, 1)

    p45.ShowcaseScale.Scale = math.sin(3.141592653589793 * v166) * 0.07 * (1 - v166) + 1

    local v168 = p46 >= 0.4 and p46 <= 0.9
    local v169 = v8 + v17 * lerp(-0.62, 0.62, v164) * 0.78

    p45.Streak.Visible = v168

    if v168 then
        p45.Streak.Position = UDim2.fromScale(v169.X / 1.7777777777777777, v169.Y)
        p45.Streak.ImageTransparency = 1 - math.sin(3.141592653589793 * v164) * 0.55
    end

    for _, v171 in ipairs(p45.Glints) do
        local v172 = 0.4 + v171.At * 0.5
        local Life = v171.Life
        local v174 = math.clamp((p46 - v172) / Life, 0, 1)
        local v175 = v172 <= p46 and v174 < 1

        v171.Image.Visible = v175

        if v175 then
            local v178 = v8 + v17 * lerp(-0.62, 0.62, (1 - math.cos(3.141592653589793 * v171.At)) / 2) * 0.78
            local Image = v171.Image
            local v179 = v178 + v18 * v171.Along * 0.78

            Image.Position = UDim2.fromScale(v179.X / 1.7777777777777777, v179.Y)
            v171.Image.ImageTransparency = 1 - math.sin(3.141592653589793 * v174)
            v171.Image.Rotation = v171.Spin * v174
        end
    end

    local n1 = 1

    if v145 >= 0 and v145 < 0.06 then
        n1 = lerp(1, 0.78, v145 / 0.06)
    elseif v145 >= 0.06 then
        n1 = lerp(0.78, 1, 1 - (1 - math.clamp((v145 - 0.06) / 0.5, 0, 1)) ^ 2)
    end

    p45.Flash.BackgroundTransparency = n1
    p45.TitleBlock.Visible = p46 >= 1.02

    local TitleScale = p45.TitleScale
    local v185 = math.clamp((p46 - 1.02) / 0.4, 0, 1)

    TitleScale.Scale = lerp(1.8, 1, (v185 - 1) ^ 3 * 2.1 + 1 + (v185 - 1) ^ 2 * 1.1)

    local Title, TitleStroke = p45.Title, p45.TitleStroke
    local v188 = 1 - math.clamp((p46 - 1.02) / 0.1, 0, 1)

    Title.TextTransparency = v188
    TitleStroke.Transparency = v188
    p45.NameBlock.Visible = p46 >= 1.18

    local NameScale = p45.NameScale
    local v190 = math.clamp((p46 - 1.18) / 0.4, 0, 1)

    NameScale.Scale = lerp(0.55, 1, (v190 - 1) ^ 3 * 2.1 + 1 + (v190 - 1) ^ 2 * 1.1)

    local NameLabel, NameStroke = p45.NameLabel, p45.NameStroke
    local v193 = 1 - math.clamp((p46 - 1.18) / 0.15, 0, 1)

    NameLabel.TextTransparency = v193
    NameStroke.Transparency = v193

    local v194 = p46 - p45.StampAt
    local v196 = math.clamp((p46 - p45.StampAt) / 0.2, 0, 1)
    local v198 = math.clamp((p46 - 1.27) / 0.15, 0, 1)

    p45.Row.Visible = p46 >= 1.27
    p45.RowScale.Scale = (if v194 >= 0 then (1 - math.clamp((v194 - 0) / 0.3, 0, 1)) ^ 2 * 0.08 else 0) + 1

    if p45.Hash then
        local Hash, HashStroke = p45.Hash, p45.HashStroke
        local v201 = 1 - v198

        Hash.TextTransparency = v201
        HashStroke.Transparency = v201
        p45.Hash.TextColor3 = Color3.new(1, 1, 1):Lerp(v6, v196)
    end

    for _, v202 in ipairs(p45.Digits) do
        local Travel = v202.Travel
        local v203 = v202.Lock - 1.27
        local v205 = Travel * (1 - (1 - math.clamp((p46 - 1.27) / v203, 0, 1)) ^ 3)
        local v206 = math.floor(v205)
        local v207 = v205 - v206

        if v206 ~= v202.Shown then
            v202.Shown = v206
            v202.Current.Text = tostring(v206 % 10)
            v202.Next.Text = tostring((v206 + 1) % 10)
        end

        v202.Current.Position = UDim2.fromScale(0.5, 0.5 - v207)
        v202.Next.Position = UDim2.fromScale(0.5, 1.5 - v207)

        local v210 = Color3.new(1, 1, 1):Lerp(v6, v196)

        v202.Current.TextColor3 = v210
        v202.Next.TextColor3 = v210

        local Current, CurrentStroke = v202.Current, v202.CurrentStroke
        local v211 = 1 - v198

        Current.TextTransparency = v211
        CurrentStroke.Transparency = v211

        local Next, NextStroke = v202.Next, v202.NextStroke
        local v212 = 1 - v198

        Next.TextTransparency = v212
        NextStroke.Transparency = v212

        local v213 = p46 - v202.Lock

        v202.Scale.Scale = (if v213 >= 0 then (1 - math.clamp((v213 - 0) / 0.25, 0, 1)) ^ 2 * 0.18 else 0) + 1
    end

    if p45.Limited then
        local Limited, LimitedStroke = p45.Limited, p45.LimitedStroke
        local v216 = 1 - v198

        Limited.TextTransparency = v216
        LimitedStroke.Transparency = v216

        local RowScale = p45.RowScale
        local v218 = math.clamp((p46 - 1.27) / 0.35, 0, 1)

        RowScale.Scale = lerp(1.6, 1, (v218 - 1) ^ 3 * 2.1 + 1 + (v218 - 1) ^ 2 * 1.1)
    end

    if p45.Wear then
        local v221 = math.clamp((p46 - p45.WearAt) / 0.15, 0, 1)

        p45.WearBlock.Visible = p45.WearAt <= p46
        p45.Wear.BackgroundTransparency = 1 - v221
        p45.Wear.Interactable = v221 > 0
        p45.WearBorder.Transparency = 1 - v221

        local WearLabel, WearStroke = p45.WearLabel, p45.WearStroke
        local v222 = 1 - v221

        WearLabel.TextTransparency = v222
        WearStroke.Transparency = v222

        local WearScale, WearFrom, WearAt, WearTime = p45.WearScale, p45.WearFrom, p45.WearAt, p45.WearTime
        local v224 = math.clamp((p46 - WearAt) / WearTime, 0, 1)

        WearScale.Scale = lerp(WearFrom, 1, (v224 - 1) ^ 3 * 2.1 + 1 + (v224 - 1) ^ 2 * 1.1)
    end

    p45.OfBlock.Visible = v194 >= 0

    local Of, OfStroke = p45.Of, p45.OfStroke
    local v227 = 1 - math.clamp((v194 - 0) / 0.25, 0, 1)

    Of.TextTransparency = v227
    OfStroke.Transparency = v227

    local v229 = math.clamp((p46 - (p45.StampAt + 0.2)) / 0.3, 0, 1)

    p45.BoostBlock.Visible = v229 > 0

    local BoostBlock = p45.BoostBlock
    local v230 = p45.BoostPos + Vector2.new(0, (1 - (1 - (1 - v229) ^ 3)) * 0.035)

    BoostBlock.Position = UDim2.fromScale(v230.X / 1.7777777777777777, v230.Y)

    local BoostLabel, BoostStroke = p45.BoostLabel, p45.BoostStroke
    local v231 = 1 - v229

    BoostLabel.TextTransparency = v231
    BoostStroke.Transparency = v231
end

function t1.PlaySounds(p47, p48, p49) -- line: 668
    for v232, v233 in ipairs(p48.Sounds) do
        if not p48.Played[v232] and not (p49 < v233.At) then
            p48.Played[v232] = true

            if p49 - v233.At <= 0.25 then
                p47.Modules.Sound.Play({
                    Volume = 0.25,
                    Name = v233.Name,
                    PlaybackSpeed = v233.Speed
                })
            end
        end
    end
end

function t1.Play(p50, p51, p52, p53) -- line: 680
    -- upvalues: RunService (copy), HideAll (copy), LocalPlayer (copy)
    if p50.Scene then
        table.insert(p50.Queue, {
            Name = p51,
            Serial = p52,
            Earned = p53
        })
        p50:Skip(p50.Scene)
    else
        local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if PlayerGui then
            local Build = p50.Build
            local ok, result = pcall(Build, p50, p51, p52, p53)

            if ok then
                local function v234() -- line: 700
                    -- upvalues: PlayerGui (copy), result (copy), HideAll (copy)
                    if HideAll.IsPushed() then
                        HideAll.Keep(result.Gui)
                    end

                    result.Gui.Parent = PlayerGui
                end

                local ok, result2 = pcall(v234)

                if ok then
                    p50.Scene = result
                    result.Start = os.clock()
                    result.Clock = RunService.Heartbeat:Connect(function() -- line: 715
                        -- upvalues: p50 (copy), result (copy)
                        local v235 = os.clock() - result.Start

                        local function v236() -- line: 718
                            -- upvalues: v235 (copy), p50 (copy), result (copy)
                            p50:Pose(result, v235)
                            p50:PlaySounds(result, v235)
                        end

                        local ok, result2 = pcall(v236)

                        if ok then
                            if 3.5 + result.Hold <= v235 then
                                p50:Finish(result)
                            end
                        else
                            warn(string.format("[SkinHype] %s", (tostring(result2))))
                            p50:Finish(result)
                        end
                    end)
                else
                    warn(string.format("[SkinHype] mount failed: %s", (tostring(result2))))
                    result.Gui:Destroy()
                    p50:PlayNext()
                end
            else
                warn(string.format("[SkinHype] build failed: %s", (tostring(result))))
                p50:PlayNext()
            end
        else
            p50:PlayNext()
        end
    end
end

function t1.Skip(_, p55) -- line: 733
    local v237 = os.clock() - p55.Start
    local v238 = 3 + p55.Hold

    if not (v238 <= v237) then
        for v239, v240 in ipairs(p55.Sounds) do
            if v240.At < v238 then
                p55.Played[v239] = true
            end
        end

        p55.Start = os.clock() - v238
    end
end

function t1.Finish(p56, p57) -- line: 747
    if p56.Scene ~= p57 then
        return
    end

    p56.Scene = false
    p57.Clock:Disconnect()
    p57.Gui:Destroy()
    p56:PlayNext()
end

function t1.PlayNext(p58) -- line: 759
    local v241 = table.remove(p58.Queue, 1)

    if v241 then
        task.defer(function() -- line: 762
            -- upvalues: p58 (copy), v241 (copy)
            p58:Play(v241.Name, v241.Serial, v241.Earned)
        end)
    end
end

return t1
