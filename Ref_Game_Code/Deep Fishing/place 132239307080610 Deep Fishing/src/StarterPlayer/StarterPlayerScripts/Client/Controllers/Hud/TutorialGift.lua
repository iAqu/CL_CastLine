-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Sound = require(ReplicatedStorage.Shared.Modules.Sound)
local RandomRange = require(ReplicatedStorage.Shared.Modules.Math.RandomRange)
local t1 = {
    "Click to grow!",
    "Keep clicking!",
    "One more!"
}
local v1 = Color3.fromRGB(255, 200, 40)
local v2 = Color3.new(1, 1, 1)
local v3 = Color3.new(0, 0, 0)
local v4 = Color3.fromRGB(28, 18, 40)
local v5 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 70, 70)),
    ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 220, 40)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(70, 235, 90)),
    ColorSequenceKeypoint.new(0.75, Color3.fromRGB(60, 150, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 70, 255))
})
local v6 = ColorSequence.new(v2, Color3.fromRGB(255, 226, 120))
local t2 = {
    Color3.fromRGB(255, 206, 58),
    Color3.fromRGB(232, 56, 78),
    Color3.fromRGB(80, 200, 255),
    Color3.fromRGB(120, 235, 120),
    Color3.fromRGB(255, 255, 255)
}
local v7 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy, Enum.FontStyle.Italic)
local v8 = Vector2.new(0.5, 0.5)

local function make(p1, p2, p3) -- line: 101
    local v9 = Instance.new(p1)

    for v10, v11 in pairs(p2) do
        v9[v10] = v11
    end

    v9.Parent = p3

    return v9
end

local function tween(p4, p5, p6, p7, p8) -- line: 110
    -- upvalues: TweenService (copy)
    local tween = TweenService:Create(p4, TweenInfo.new(p5, p7 or Enum.EasingStyle.Quad, p8 or Enum.EasingDirection.Out), p6)

    tween:Play()

    return tween
end

local function at(p9, p10) -- line: 116
    return UDim2.fromOffset(p9, p10)
end

local function wobble(p11, p12, p13) -- line: 121
    if p11 < 0 then
        return 0
    end

    return p12 * math.exp(p11 * -5) * math.sin(p11 * p13)
end

local function isShown(p14) -- line: 130
    while true do
        if not p14 then
            return false
        end

        if not p14:IsA("GuiObject") or p14.Visible then
            if p14:IsA("ScreenGui") then
                return p14.Enabled
            end

            p14 = p14.Parent
            continue
        end

        break
    end

    return false
end

local function playSound(p15, p16, p17) -- line: 144
    -- upvalues: Sound (copy)
    Sound.Play({
        Name = p15,
        PlaybackSpeed = p16 or 1,
        VolumeScale = p17
    })
end

local function textLine(p18, p19, p20, p21, p22) -- line: 148
    -- upvalues: v2 (copy), v4 (copy), v7 (copy), v8 (copy)
    local t3 = {
        BackgroundTransparency = 1,
        TextScaled = true,
        ZIndex = 20,
        AnchorPoint = v8,
        Position = p20,
        Size = p21,
        FontFace = v7,
        Text = p18,
        TextColor3 = v2
    }
    local TextLabel = Instance.new("TextLabel")

    for v16, v17 in pairs(t3) do
        TextLabel[v16] = v17
    end

    TextLabel.Parent = p19

    local t4 = {
        Thickness = 0.08,
        Color = v4,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        LineJoinMode = Enum.LineJoinMode.Miter
    }
    local UIStroke = Instance.new("UIStroke")

    for v18, v19 in pairs(t4) do
        UIStroke[v18] = v19
    end

    UIStroke.Parent = TextLabel

    local t5 = {
        Rotation = 90,
        Color = p22
    }
    local UIGradient = Instance.new("UIGradient")

    for v20, v21 in pairs(t5) do
        UIGradient[v20] = v21
    end

    UIGradient.Parent = TextLabel

    local t6 = {
        Scale = 0
    }
    local UIScale = Instance.new("UIScale")

    for v22, v23 in pairs(t6) do
        UIScale[v22] = v23
    end

    UIScale.Parent = TextLabel

    return TextLabel, UIScale, UIGradient
end

local t7 = {}

t7.__index = t7

function t7.new(p23) -- line: 165
    -- upvalues: RunService (copy), t7 (copy)
    local self = setmetatable({}, t7)
    local t9 = {
        Name = "Scene",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local Frame = Instance.new("Frame")

    for v25, v26 in pairs(t9) do
        Frame[v25] = v26
    end

    Frame.Parent = p23
    self.Frame = Frame

    local AbsoluteSize = self.Frame.AbsoluteSize
    local X, Y = AbsoluteSize.X, AbsoluteSize.Y

    self.W = X
    self.H = Y
    self.Born = os.clock()
    self.Alive = true
    self.Updaters = {}
    self.Connection = RunService.RenderStepped:Connect(function(p24) -- line: 173
        -- upvalues: self (copy)
        local elapsed = os.clock()

        for i = #self.Updaters, 1, -1 do
            local v27 = self.Updaters[i]
            local Fn = v27.Fn
            local v28 = elapsed - v27.Born
            local ok, result = pcall(Fn, v28, p24)

            if not ok then
                warn(string.format("[TutorialGift] %s", (tostring(result))))
            end

            if not ok or not result then
                table.remove(self.Updaters, i)
            end
        end
    end)

    return self
end

function t7:Every(p26) -- line: 190
    table.insert(self.Updaters, {
        Fn = p26,
        Born = os.clock()
    })
end

function t7:After(p28, p29) -- line: 194
    task.delay(p28, function() -- line: 195
        -- upvalues: self (copy), p29 (copy)
        if self.Alive then
            p29()
        end
    end)
end

function t7:Destroy() -- line: 202
    self.Alive = false
    self.Connection:Disconnect()
    self.Frame:Destroy()
end

function t7:Ring(p32, p33, p34, p35, p36, p37) -- line: 208
    -- upvalues: TweenService (copy), v8 (copy)
    local t11 = {
        BackgroundTransparency = 1,
        ZIndex = 8,
        AnchorPoint = v8,
        Position = UDim2.fromOffset(p32, p33),
        Size = UDim2.fromOffset(p34, p34)
    }
    local Frame = self.Frame
    local Frame2 = Instance.new("Frame")

    for v29, v30 in pairs(t11) do
        Frame2[v29] = v30
    end

    Frame2.Parent = Frame

    local t12 = {
        CornerRadius = UDim.new(0.5, 0)
    }
    local UICorner = Instance.new("UICorner")

    for v31, v32 in pairs(t12) do
        UICorner[v31] = v32
    end

    UICorner.Parent = Frame2

    local t13 = {
        Thickness = 0.04,
        Color = p36,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    }
    local UIStroke = Instance.new("UIStroke")

    for v33, v34 in pairs(t13) do
        UIStroke[v33] = v34
    end

    UIStroke.Parent = Frame2

    local t14 = {
        Size = UDim2.fromOffset(p35, p35)
    }
    local Quint = Enum.EasingStyle.Quint

    TweenService:Create(Frame2, TweenInfo.new(p37, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t14):Play()

    local t15 = {
        Transparency = 1
    }
    local Quint2 = Enum.EasingStyle.Quint

    TweenService:Create(UIStroke, TweenInfo.new(p37, Quint2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t15):Play()
    task.delay(p37, function() -- line: 216
        -- upvalues: Frame2 (copy)
        Frame2:Destroy()
    end)
end

function t7:Sparkle(p39, p40, p41, p42, p43) -- line: 222
    -- upvalues: TweenService (copy), RandomRange (copy), v8 (copy)
    local t16 = {
        BackgroundTransparency = 1,
        ZIndex = 25,
        AnchorPoint = v8,
        Position = UDim2.fromOffset(p39, p40),
        Size = UDim2.fromOffset(p41, p41),
        Rotation = RandomRange(0, 45)
    }
    local Frame = self.Frame
    local Frame2 = Instance.new("Frame")

    for v35, v36 in pairs(t16) do
        Frame2[v35] = v36
    end

    Frame2.Parent = Frame

    local t17 = {
        Scale = 0
    }
    local UIScale = Instance.new("UIScale")

    for v37, v38 in pairs(t17) do
        UIScale[v37] = v38
    end

    UIScale.Parent = Frame2

    for _, v39 in ipairs({ 0, 90 }) do
        local t18 = {
            BorderSizePixel = 0,
            AnchorPoint = v8,
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.16, 1),
            Rotation = v39,
            BackgroundColor3 = p42
        }
        local Frame = Instance.new("Frame")

        for v40, v41 in pairs(t18) do
            Frame[v40] = v41
        end

        Frame.Parent = Frame2

        local t19 = {
            CornerRadius = UDim.new(0.5, 0)
        }
        local UICorner = Instance.new("UICorner")

        for v42, v43 in pairs(t19) do
            UICorner[v42] = v43
        end

        UICorner.Parent = Frame
    end

    local v44 = p43 * 0.35
    local t20 = {
        Scale = 1
    }
    local Back = Enum.EasingStyle.Back

    TweenService:Create(UIScale, TweenInfo.new(v44, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t20):Play()

    local t21 = {
        Rotation = Frame2.Rotation + 90
    }
    local Linear = Enum.EasingStyle.Linear

    TweenService:Create(Frame2, TweenInfo.new(p43, Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t21):Play()
    self:After(p43 * 0.4, function() -- line: 237
        -- upvalues: p43 (copy), UIScale (copy), TweenService (copy)
        local v45 = p43 * 0.6
        local t22 = {
            Scale = 0
        }
        local Quad = Enum.EasingStyle.Quad
        local In = Enum.EasingDirection.In

        TweenService:Create(UIScale, TweenInfo.new(v45, Quad or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t22):Play()
    end)
    task.delay(p43 + 0.05, function() -- line: 240
        -- upvalues: Frame2 (copy)
        Frame2:Destroy()
    end)
end

function t7.SparkleBurst(p44, p45, p46, p47, p48, p49, p50) -- line: 246
    -- upvalues: RandomRange (copy), v1 (copy), v2 (copy)
    for _ = 1, p47 do
        local v46 = RandomRange(0, 6.283185307179586)
        local v47 = RandomRange(p48, p49)

        p44:Sparkle(p45 + math.cos(v46) * v47, p46 + math.sin(v46) * v47, p50 * RandomRange(0.7, 1.2), if math.random() < 0.5 then v1 else v2, RandomRange(0.45, 0.75))
    end
end

function t7:Flash(p52, p53) -- line: 253
    -- upvalues: TweenService (copy), v2 (copy)
    local t23 = {
        BorderSizePixel = 0,
        ZIndex = 40,
        BackgroundColor3 = v2,
        BackgroundTransparency = p52,
        Size = UDim2.fromScale(1, 1)
    }
    local Frame = self.Frame
    local Frame2 = Instance.new("Frame")

    for v48, v49 in pairs(t23) do
        Frame2[v48] = v49
    end

    Frame2.Parent = Frame

    local t24 = {
        BackgroundTransparency = 1
    }

    TweenService:Create(Frame2, TweenInfo.new(p53, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t24):Play()
    task.delay(p53, function() -- line: 258
        -- upvalues: Frame2 (copy)
        Frame2:Destroy()
    end)
end

function t7:Confetti(p55, p56) -- line: 264
    -- upvalues: RandomRange (copy), t2 (copy), v8 (copy)
    local H = self.H

    for _ = 1, 48 do
        local v50 = H * RandomRange(0.008, 0.014)
        local v51 = v50 * RandomRange(1.6, 2.4)
        local t25 = {
            BorderSizePixel = 0,
            ZIndex = 30,
            AnchorPoint = v8,
            Position = UDim2.fromOffset(p55, p56),
            Size = UDim2.fromOffset(v50, v51),
            Rotation = RandomRange(0, 360),
            BackgroundColor3 = t2[math.random(1, #t2)]
        }
        local Frame = self.Frame
        local Frame2 = Instance.new("Frame")
        local v52, v53, v54 = pairs(t25)

        for v55, v56 in v52, v53, v54 do
            Frame2[v55] = v56
        end

        Frame2.Parent = Frame

        local v57 = RandomRange(-2.8902652413026098, -0.25132741228718347)
        local v58 = H * RandomRange(0.7, 1.45)
        local v59 = math.cos(v57) * v58
        local v60 = math.sin(v57) * v58
        local v61 = RandomRange(-540, 540)
        local v62 = RandomRange(5, 10)
        local v63 = 1.7 * RandomRange(0.7, 1)
        local v64 = p55
        local v65 = p56

        self:Every(function(p57, p58) -- line: 280
            -- upvalues: H (copy), v50 (copy), v51 (copy), Frame2 (copy), v59 (ref), v60 (ref), v61 (copy), v62 (copy), v63 (copy), v64 (ref), v65 (ref)
            if v63 <= p57 then
                Frame2:Destroy()

                return false
            end

            local v67 = math.exp(-2.2 * p58)

            v59 *= v67
            v60 = v60 * v67 + H * 1.5 * p58
            v64 += v59 * p58
            v65 += v60 * p58

            local v72 = v64 + math.sin(p57 * v62) * v50
            local v73 = v65

            Frame2.Position = UDim2.fromOffset(v72, v73)

            local v76 = v50 * math.abs((math.cos(p57 * v62))) + 1

            Frame2.Size = UDim2.fromOffset(v76, v51)
            Frame2.Rotation += v61 * p58
            Frame2.BackgroundTransparency = math.clamp((p57 / v63 - 0.7) / 0.3, 0, 1)

            return true
        end)
    end
end

return {
    Gui = false,
    Seen = false,
    Phase = false,
    ShowAt = 0,
    IntroDeadline = 0,
    HudRight = function(_) -- HudRight | line: 308
        -- upvalues: Players (copy)
        local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
        local HUD = PlayerGui and PlayerGui:FindFirstChild("HUD")
        local Right = HUD and HUD:FindFirstChild("Right")

        return if Right and Right:IsA("GuiObject") then Right else nil
    end,
    PopupScene = function(p60, p61) -- PopupScene | line: 315
        -- upvalues: TweenService (copy), Sound (copy), t1 (copy), v1 (copy), v2 (copy), v3 (copy), v5 (copy), v6 (copy), v8 (copy), textLine (copy)
        local H = p61.H
        local v78 = H * 0.34
        local v79 = p61.W / 2
        local v80 = H * 0.44
        local t27 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 1,
            BackgroundColor3 = v3,
            Size = UDim2.fromScale(1, 1)
        }
        local Frame = p61.Frame
        local Frame2 = Instance.new("Frame")

        for v81, v82 in pairs(t27) do
            Frame2[v81] = v82
        end

        Frame2.Parent = Frame

        local t28 = {
            BackgroundTransparency = 0.55
        }

        TweenService:Create(Frame2, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t28):Play()

        local t29 = {}

        for v83, v84 in ipairs({
                {
                    Spin = 40,
                    Size = 1,
                    Transparency = 0.2,
                    Color = v1
                },
                {
                    Spin = -26,
                    Size = 0.75,
                    Transparency = 0.5,
                    Color = v2
                }
            }) do
            local v85 = v78 * 2.3 * v84.Size
            local t30 = {
                BackgroundTransparency = 1,
                Image = "rbxassetid://96469859456803",
                AnchorPoint = v8,
                Position = UDim2.fromOffset(v79, v80),
                Size = UDim2.fromOffset(v85, v85),
                ImageColor3 = v84.Color,
                ImageTransparency = v84.Transparency,
                ZIndex = 1 + v83
            }
            local Frame = p61.Frame
            local ImageLabel = Instance.new("ImageLabel")

            for v86, v87 in pairs(t30) do
                ImageLabel[v86] = v87
            end

            ImageLabel.Parent = Frame

            local t31 = {
                Scale = 0
            }
            local UIScale = Instance.new("UIScale")

            for v88, v89 in pairs(t31) do
                UIScale[v88] = v89
            end

            UIScale.Parent = ImageLabel

            local t32 = {
                Scale = 1
            }
            local Back = Enum.EasingStyle.Back

            TweenService:Create(UIScale, TweenInfo.new(0.6, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t32):Play()
            t29[v83] = {
                Image = ImageLabel,
                Scale = UIScale,
                Spin = v84.Spin
            }
        end

        local t33 = {
            BackgroundTransparency = 1,
            ZIndex = 10,
            AnchorPoint = v8,
            Position = UDim2.fromOffset(v79, v80),
            Size = UDim2.fromOffset(v78, v78)
        }
        local Frame3 = p61.Frame
        local Frame4 = Instance.new("Frame")

        for v90, v91 in pairs(t33) do
            Frame4[v90] = v91
        end

        Frame4.Parent = Frame3

        local t34 = {
            Scale = 0
        }
        local UIScale = Instance.new("UIScale")

        for v92, v93 in pairs(t34) do
            UIScale[v92] = v93
        end

        UIScale.Parent = Frame4

        local t35 = {
            BackgroundTransparency = 1,
            Image = "rbxassetid://140248442392382",
            ZIndex = 10,
            AnchorPoint = v8,
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            ScaleType = Enum.ScaleType.Fit
        }
        local ImageLabel = Instance.new("ImageLabel")

        for v94, v95 in pairs(t35) do
            ImageLabel[v94] = v95
        end

        ImageLabel.Parent = Frame4

        local Frame5 = p61.Frame
        local v96 = v80 - v78 * 0.7
        local v97 = UDim2.fromOffset(v79, v96)
        local v98 = v78 * 2.4
        local v99 = v78 * 0.3
        local _, v100, v101 = textLine("FREE GIFT!", Frame5, v97, UDim2.fromOffset(v98, v99), v5)
        local v102 = t1[1]
        local Frame6 = p61.Frame
        local v103 = v80 + v78 * 0.66
        local v104 = UDim2.fromOffset(v79, v103)
        local v105 = v78 * 2.2
        local v106 = v78 * 0.17
        local v107, v108 = textLine(v102, Frame6, v104, UDim2.fromOffset(v105, v106), v6)

        Sound.Play({
            Name = "Magical_Pop",
            PlaybackSpeed = 1,
            VolumeScale = nil
        })

        local t36 = {
            Scale = 1
        }
        local Back = Enum.EasingStyle.Back

        TweenService:Create(UIScale, TweenInfo.new(0.6, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t36):Play()
        p61:Ring(v79, v80, v78 * 0.5, v78 * 2.4, v1, 0.7)
        p61:After(0.15, function() -- line: 355
            -- upvalues: v100 (copy), TweenService (copy)
            local t37 = {
                Scale = 1
            }
            local Back = Enum.EasingStyle.Back

            TweenService:Create(v100, TweenInfo.new(0.5, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t37):Play()
        end)
        p61:After(0.4, function() -- line: 358
            -- upvalues: v108 (copy), TweenService (copy)
            local t38 = {
                Scale = 1
            }
            local Back = Enum.EasingStyle.Back

            TweenService:Create(v108, TweenInfo.new(0.4, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t38):Play()
        end)

        local n1 = 0
        local n2 = 1
        local n3 = 1
        local n4 = 1
        local n5 = (-1e999)
        local n6 = (-1e999)
        local v111 = false
        local n7 = 0
        local v112 = false
        local n8 = 0

        p61:Every(function(p62, p63) -- line: 372
            -- upvalues: t29 (copy), v101 (copy), n4 (ref)
            for _, v113 in ipairs(t29) do
                v113.Image.Rotation += v113.Spin * n4 * p63
            end

            v101.Rotation = p62 * 45 % 360

            return true
        end)
        p61:Every(function(p64, p65) -- line: 380
            -- upvalues: p61 (copy), H (copy), v78 (copy), v79 (copy), v80 (copy), Frame4 (copy), v108 (copy), n1 (ref), n2 (ref), n3 (ref), n5 (ref), n6 (ref), v111 (ref), n7 (ref), v112 (ref), n8 (ref)
            if v112 then
                return false
            end

            local v114 = n3
            local v115

            if v111 then
                local v117 = math.clamp((os.clock() - n7) / 0.5, 0, 1)

                v114 += v117 * 0.15
                v115 = math.sin(p64 * 60) * 12 * (v117 * 0.7 + 0.3)
            elseif n1 == 0 then
                local v119 = (p64 - 0.6) % 2.2 - 0.2

                v115 = if v119 < 0 then 0 else math.exp(v119 * -5) * 8 * math.sin(v119 * 24)
            else
                local v123 = p64 - n5
                local v124 = n1 * 4 + 7

                v115 = if v123 < 0 then 0 else v124 * math.exp(v123 * -5) * math.sin(v123 * 40)
            end

            n2 += (v114 - n2) * math.min(p65 * 12, 1)

            local v131 = v78 * n2
            local v132 = v78 * n2

            Frame4.Size = UDim2.fromOffset(v131, v132)
            Frame4.Rotation = v115

            local v134 = v80 + math.sin(p64 * 2) * H * 0.012

            Frame4.Position = UDim2.fromOffset(v79, v134)

            if p64 > 1 and not v111 then
                local v137 = math.exp(math.max(p64 - n6, 0) * -8) * 0.25

                v108.Scale = math.max(math.sin(p64 * 5), 0) * 0.06 + 1 + v137
            end

            n8 += p65

            while n8 >= 0.3 do
                n8 -= 0.3
                p61:SparkleBurst(v79, v80, 1, v78 * 0.5 * n2, v78 * 0.85 * n2, v78 * 0.12)
            end

            return true
        end)

        local n9 = 0
        local t39 = {
            BackgroundTransparency = 1,
            Text = "",
            AutoButtonColor = false,
            ZIndex = 50,
            Size = UDim2.fromScale(1, 1)
        }
        local Frame7 = p61.Frame
        local TextButton = Instance.new("TextButton")

        for v140, v141 in pairs(t39) do
            TextButton[v140] = v141
        end

        TextButton.Parent = Frame7
        TextButton.Activated:Connect(function() -- line: 418
            -- upvalues: p60 (copy), p61 (copy), v78 (copy), v79 (copy), v80 (copy), UIScale (copy), v107 (copy), v108 (copy), n1 (ref), n2 (ref), n3 (ref), n4 (ref), n5 (ref), n6 (ref), v111 (ref), n7 (ref), n9 (ref), TweenService (copy), Sound (copy), t1 (copy), v1 (copy)
            local elapsed = os.clock()

            if v111 or elapsed - p61.Born < 0.3 or elapsed - n9 < 0.15 then
                return
            end

            n9 = elapsed
            n1 += 1
            n5 = elapsed - p61.Born
            n3 = n1 * 0.14 + 1
            n4 += 0.5
            UIScale.Scale = 1.12

            local t40 = {
                Scale = 1
            }
            local Back = Enum.EasingStyle.Back

            TweenService:Create(UIScale, TweenInfo.new(0.4, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t40):Play()

            local v143 = n1 * 0.15 + 0.9

            Sound.Play({
                Name = "BubblePop",
                VolumeScale = nil,
                PlaybackSpeed = v143 or 1
            })
            p61:Ring(v79, v80, v78 * 0.6 * n2, v78 * 2 * n2, v1, 0.45)
            p61:SparkleBurst(v79, v80, n1 + 3, v78 * 0.45, v78 * 0.9, v78 * 0.15)

            if n1 >= #t1 then
                v111 = true
                n7 = elapsed
                p60.Phase = "Opening"

                local t41 = {
                    Scale = 0
                }
                local Back = Enum.EasingStyle.Back
                local In = Enum.EasingDirection.In

                TweenService:Create(v108, TweenInfo.new(0.25, Back or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t41):Play()
                Sound.Play({
                    Name = "U9EggRattle",
                    PlaybackSpeed = 1.1,
                    VolumeScale = nil
                })
                p60.Events.Client("Tutorial"):Fire(true, "OpenGift")
            else
                v107.Text = t1[n1 + 1]
                n6 = elapsed - p61.Born
            end
        end)

        while true do
            if v111 then
                local v148 = os.clock() + 3
                local v149 = false

                while os.clock() < v148 do
                    local v150 = p60.PlayerData:Get()

                    v149 = v150 ~= nil and v150.TutorialGift == 2

                    if v149 and os.clock() - n7 >= 0.5 then
                        break
                    end

                    task.wait()
                end

                if v149 then
                    v112 = true
                    TextButton:Destroy()
                    Sound.Play({
                        Name = "ConfettiBurst",
                        PlaybackSpeed = 1,
                        VolumeScale = nil
                    })
                    p61:Flash(0.2, 0.45)
                    p61:Ring(v79, v80, v78 * 0.6, v78 * 3.4, v2, 0.6)
                    p61:Confetti(v79, v80)
                    Frame4.Rotation = 0

                    local t42 = {
                        Scale = 1.5
                    }

                    TweenService:Create(UIScale, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t42):Play()

                    local t43 = {
                        ImageTransparency = 1
                    }

                    TweenService:Create(ImageLabel, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t43):Play()

                    for _, v153 in ipairs(t29) do
                        local Scale = v153.Scale
                        local t44 = {
                            Scale = 1.6
                        }

                        TweenService:Create(Scale, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t44):Play()

                        local Image = v153.Image
                        local t45 = {
                            ImageTransparency = 1
                        }

                        TweenService:Create(Image, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t45):Play()
                    end

                    local t46 = {
                        Scale = 0
                    }
                    local Back = Enum.EasingStyle.Back
                    local In = Enum.EasingDirection.In

                    TweenService:Create(v100, TweenInfo.new(0.3, Back or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t46):Play()

                    local t47 = {
                        BackgroundTransparency = 1
                    }

                    TweenService:Create(Frame2, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t47):Play()

                    local Coins = p60.Config.PotionConfig.Get("Coins")

                    if not (Coins and Coins.Coins) then
                        warn("[TutorialGift] PotionConfig has no Coins bonus -- the coin reveal was skipped")
                    else
                        p60.Controllers.Reveals.LuckEffect:Play("CoinsBoost", math.floor(Coins.Coins * 100 + 0.5), 0)
                    end

                    task.wait(1.7)

                    return
                end

                v111 = false
                n1 = 0
                n3 = 1
                n4 = 1
                p60.Phase = "Showing"
                v107.Text = t1[1]

                local t48 = {
                    Scale = 1
                }
                local Back = Enum.EasingStyle.Back

                TweenService:Create(v108, TweenInfo.new(0.3, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t48):Play()
                continue
            end

            local v155 = p60.PlayerData:Get()

            if v155 and v155.TutorialGift == 1 then
                task.wait(0.1)
                continue
            end

            break
        end

        v112 = true

        local t49 = {
            BackgroundTransparency = 1
        }

        TweenService:Create(Frame2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t49):Play()

        local t50 = {
            Scale = 0
        }
        local Back2 = Enum.EasingStyle.Back
        local In = Enum.EasingDirection.In

        TweenService:Create(UIScale, TweenInfo.new(0.3, Back2 or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t50):Play()
        task.wait(0.35)
    end,
    RunScene = function(p66, p67) -- RunScene | line: 510
        -- upvalues: t7 (copy)
        local v156 = t7.new(p66.Gui)
        local ok, result = pcall(p67, p66, v156)

        if not ok then
            warn(string.format("[TutorialGift] %s", (tostring(result))))
        end

        v156:Destroy()
    end,
    HoldState = function(p68) -- HoldState | line: 522
        if p68.Phase == "Opening" then
            return "Revealing"
        end

        return if p68.Seen == 1 then "Waiting" else nil
    end,
    Update = function(p69) -- Update | line: 532
        -- upvalues: Players (copy), isShown (copy)
        local v157 = p69.PlayerData:Get()

        if not v157 then
            return
        end

        local v158 = v157.TutorialGift or 0
        local Seen = p69.Seen

        p69.Seen = v158

        if p69.Phase ~= "Showing" and p69.Phase ~= "Opening" then
            if v158 == 1 then
                if not p69.Phase then
                    local v159 = Seen ~= false and Seen ~= 1

                    p69.Phase = "Due"
                    p69.ShowAt = os.clock() + (v159 and 2 or 0)
                    p69.IntroDeadline = os.clock() + 20
                end

                local v160 = Players.LocalPlayer:GetAttribute("IntroCameraDone") == true or os.clock() >= p69.IntroDeadline
                local v161 = p69:HudRight()

                if not (os.clock() < p69.ShowAt) and v160 and v161 and isShown(v161) then
                    p69.Phase = "Showing"
                    task.spawn(function() -- line: 564
                        -- upvalues: p69 (copy)
                        p69:RunScene(p69.PopupScene)

                        if p69.Phase == "Opening" then
                            local LuckEffect = p69.Controllers.Reveals.LuckEffect
                            local v162 = os.clock() + 15

                            while LuckEffect and LuckEffect.Running and os.clock() < v162 do
                                task.wait(0.2)
                            end
                        end

                        p69.Phase = false
                    end)
                end
            else
                p69.Phase = false
            end
        end
    end,
    Init = function(p70) -- Init | line: 577
        -- upvalues: Players (copy)
        local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
        local t51 = {
            Name = "TutorialGift",
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            DisplayOrder = 41,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        }
        local ScreenGui = Instance.new("ScreenGui")

        for v163, v164 in pairs(t51) do
            ScreenGui[v163] = v164
        end

        ScreenGui.Parent = PlayerGui
        p70.Gui = ScreenGui
        task.spawn(function() -- line: 584
            -- upvalues: p70 (copy)
            while true do
                p70:Update()
                task.wait(0.25)
            end
        end)
    end
}
