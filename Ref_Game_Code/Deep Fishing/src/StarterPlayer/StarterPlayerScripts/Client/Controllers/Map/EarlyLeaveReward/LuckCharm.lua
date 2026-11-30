-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")
local SFXFolder = require(ReplicatedStorage.Shared.Utils.Common.SFXFolder)
local RandomRange = require(ReplicatedStorage.Shared.Modules.Math.RandomRange)
local lerp = math.lerp
local v1 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy, Enum.FontStyle.Italic)
local v2 = Color3.fromRGB(255, 196, 64)
local v3 = Color3.fromRGB(255, 238, 158)
local v4 = Color3.fromRGB(94, 234, 74)
local v5 = Color3.fromRGB(8, 60, 16)
local v6 = Color3.fromRGB(70, 36, 6)
local v7 = Color3.new(1, 1, 1)
local v8 = Vector2.new(0.5, 0.5)
local t1 = {
    Pop = "Cloversfx",
    Tick = "CloverTick",
    Boom = "CloverBoom",
    Prize = "CloverPrice"
}

local function make(p1, p2, p3) -- line: 96
    local v9 = Instance.new(p1)

    for v10, v11 in pairs(p2) do
        v9[v10] = v11
    end

    v9.Parent = p3

    return v9
end

local function tween(p4, p5, p6, p7, p8) -- line: 105
    -- upvalues: TweenService (copy)
    local tween = TweenService:Create(p4, TweenInfo.new(p5, p7 or Enum.EasingStyle.Quad, p8 or Enum.EasingDirection.Out), p6)

    tween:Play()

    return tween
end

local function pick(p9) -- line: 111
    return p9[math.random(1, #p9)]
end

local function at(p10, p11) -- line: 115
    return UDim2.fromOffset(p10, p11)
end

local function ease(p12, p13, p14) -- line: 119
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p12, 0, 1), p13, p14)
end

local function textStroke(p15, p16, p17) -- line: 123
    local t2 = {
        Color = p16,
        Thickness = p17,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        LineJoinMode = Enum.LineJoinMode.Miter
    }
    local UIStroke = Instance.new("UIStroke")

    for v12, v13 in pairs(t2) do
        UIStroke[v12] = v13
    end

    UIStroke.Parent = p15

    return UIStroke
end

local function isShown(p18) -- line: 134
    while true do
        if not p18 then
            return false
        end

        if not p18:IsA("GuiObject") or p18.Visible then
            if p18:IsA("ScreenGui") then
                return p18.Enabled
            end

            p18 = p18.Parent
            continue
        end

        break
    end

    return false
end

local t3 = {}

t3.__index = t3

function t3.new(p19, p20) -- line: 151
    -- upvalues: Players (copy), RunService (copy), SoundService (copy), t1 (copy), t3 (copy)
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    local self = setmetatable({}, t3)

    self.Percent = p19
    self.Minutes = p20
    self.Value = -1
    self.Alive = true
    self.Updaters = {}
    self.Trackers = {}
    self.Sounds = {}
    self.Anchor = nil
    self.Holding = false
    self.Riding = false
    self.Converging = false
    self.Collecting = false
    self.Charging = false
    self.Charge = 0
    self.Orbiters = {}

    local t5 = {
        Name = "EarlyLeaveLuck",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ClipToDeviceSafeArea = false,
        DisplayOrder = 41,
        SafeAreaCompatibility = Enum.SafeAreaCompatibility.None,
        ScreenInsets = Enum.ScreenInsets.None,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }
    local ScreenGui = Instance.new("ScreenGui")

    for v16, v17 in pairs(t5) do
        ScreenGui[v16] = v17
    end

    ScreenGui.Parent = PlayerGui
    self.Gui = ScreenGui

    local t6 = {
        Name = "Root",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local Gui = self.Gui
    local Frame = Instance.new("Frame")

    for v18, v19 in pairs(t6) do
        Frame[v18] = v19
    end

    Frame.Parent = Gui
    self.Frame = Frame

    local AbsoluteSize = self.Frame.AbsoluteSize
    local X, Y = AbsoluteSize.X, AbsoluteSize.Y

    self.W = X
    self.H = Y
    self.U = self.H / 900

    local LuckEffectUI = PlayerGui:FindFirstChild("LuckEffectUI")
    local Clover = LuckEffectUI and LuckEffectUI:FindFirstChild("Clover")

    for v20, v21 in pairs(t1) do
        local v22 = Clover and Clover:FindFirstChild(v21)

        if v22 and v22:IsA("Sound") then
            self.Sounds[v20] = v22
        end
    end

    local SoundPack = SoundService:FindFirstChild("SoundPack")
    local Magical_Pop = SoundPack and SoundPack:FindFirstChild("Magical_Pop")

    if Magical_Pop and Magical_Pop:IsA("Sound") then
        self.Sounds.Land = Magical_Pop
    end

    local Build = self.Build
    local ok, result = pcall(Build, self)

    if not ok then
        self.Gui:Destroy()
        error(result, 0)
    end

    self.Connection = RunService.RenderStepped:Connect(function(p21) -- line: 207
        -- upvalues: self (copy)
        self:Step(p21)
    end)

    return self
end

function t3:Build() -- line: 213
    -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy)
    local H, Frame = self.H, self.Frame
    local t7 = {
        Name = "Dim",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 1,
        BackgroundColor3 = Color3.new(0, 0, 0),
        Size = UDim2.fromScale(1, 1)
    }
    local Frame2 = Instance.new("Frame")

    for v23, v24 in pairs(t7) do
        Frame2[v23] = v24
    end

    Frame2.Parent = Frame
    self.Dim = Frame2

    local t8 = {
        Name = "Vignette",
        BackgroundTransparency = 1,
        Image = "rbxassetid://15958884095",
        ImageTransparency = 1,
        ZIndex = 2,
        ImageColor3 = v2,
        Size = UDim2.fromScale(1, 1)
    }
    local ImageLabel = Instance.new("ImageLabel")

    for v25, v26 in pairs(t8) do
        ImageLabel[v25] = v26
    end

    ImageLabel.Parent = Frame
    self.Vignette = ImageLabel

    local t9 = {
        BackgroundTransparency = 1,
        Image = "rbxassetid://96469859456803",
        ImageTransparency = 1,
        Visible = false,
        ZIndex = 10,
        AnchorPoint = v8,
        ImageColor3 = v2
    }
    local ImageLabel2 = Instance.new("ImageLabel")

    for v27, v28 in pairs(t9) do
        ImageLabel2[v27] = v28
    end

    ImageLabel2.Parent = Frame
    self.HaloA = ImageLabel2

    local t10 = {
        BackgroundTransparency = 1,
        Image = "rbxassetid://96469859456803",
        ImageTransparency = 1,
        Visible = false,
        ZIndex = 11,
        AnchorPoint = v8,
        ImageColor3 = v4
    }
    local ImageLabel3 = Instance.new("ImageLabel")

    for v29, v30 in pairs(t10) do
        ImageLabel3[v29] = v30
    end

    ImageLabel3.Parent = Frame
    self.HaloB = ImageLabel3

    local t11 = {
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 50,
        AnchorPoint = v8
    }
    local v31 = H * 0.1
    local v32 = H * 0.1

    t11.Size = UDim2.fromOffset(v31, v32)

    local Frame3 = Instance.new("Frame")

    for v33, v34 in pairs(t11) do
        Frame3[v33] = v34
    end

    Frame3.Parent = Frame
    self.Clover = Frame3

    local t12 = {
        Scale = 0
    }
    local Clover = self.Clover
    local UIScale = Instance.new("UIScale")

    for v35, v36 in pairs(t12) do
        UIScale[v35] = v36
    end

    UIScale.Parent = Clover
    self.CloverScale = UIScale

    local t13 = {
        BackgroundTransparency = 1,
        Image = "rbxassetid://84460427738969",
        ZIndex = 51,
        AnchorPoint = v8,
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        ScaleType = Enum.ScaleType.Fit
    }
    local Clover2 = self.Clover
    local ImageLabel4 = Instance.new("ImageLabel")

    for v37, v38 in pairs(t13) do
        ImageLabel4[v37] = v38
    end

    ImageLabel4.Parent = Clover2
    self.CloverIcon = ImageLabel4

    local t14 = {
        BackgroundTransparency = 1,
        Text = "",
        TextScaled = true,
        TextTransparency = 1,
        Visible = false,
        ZIndex = 60,
        AnchorPoint = v8
    }
    local v39 = H * 0.62
    local v40 = H * 0.085

    t14.Size = UDim2.fromOffset(v39, v40)
    t14.FontFace = v1
    t14.TextColor3 = v7

    local TextLabel = Instance.new("TextLabel")

    for v41, v42 in pairs(t14) do
        TextLabel[v41] = v42
    end

    TextLabel.Parent = Frame
    self.Amount = TextLabel

    local Amount = self.Amount
    local t15 = {
        Thickness = 0.06,
        Color = v5,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        LineJoinMode = Enum.LineJoinMode.Miter
    }
    local UIStroke = Instance.new("UIStroke")

    for v43, v44 in pairs(t15) do
        UIStroke[v43] = v44
    end

    UIStroke.Parent = Amount
    self.AmountStroke = UIStroke

    local t16 = {
        Scale = 1
    }
    local Amount2 = self.Amount
    local UIScale2 = Instance.new("UIScale")

    for v45, v46 in pairs(t16) do
        UIScale2[v45] = v46
    end

    UIScale2.Parent = Amount2
    self.AmountScale = UIScale2

    local t17 = {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, v4),
            ColorSequenceKeypoint.new(0.42, v4),
            ColorSequenceKeypoint.new(0.5, v7),
            ColorSequenceKeypoint.new(0.58, v4),
            ColorSequenceKeypoint.new(1, v4)
        }),
        Offset = Vector2.new(-1, 0)
    }
    local Amount3 = self.Amount
    local UIGradient = Instance.new("UIGradient")

    for v47, v48 in pairs(t17) do
        UIGradient[v47] = v48
    end

    UIGradient.Parent = Amount3
    self.AmountGradient = UIGradient

    local t18 = {
        BackgroundTransparency = 1,
        TextScaled = true,
        TextTransparency = 1,
        Visible = false,
        ZIndex = 60,
        AnchorPoint = v8
    }
    local v49 = self.W / 2
    local v50 = H * 0.4

    t18.Position = UDim2.fromOffset(v49, v50)

    local v51 = H * 0.5
    local v52 = H * 0.036

    t18.Size = UDim2.fromOffset(v51, v52)
    t18.FontFace = v1
    t18.TextColor3 = v3
    t18.Text = if self.Minutes == 1 then "1 MINUTE" else string.format("%d MINUTES", self.Minutes)

    local TextLabel2 = Instance.new("TextLabel")

    for v53, v54 in pairs(t18) do
        TextLabel2[v53] = v54
    end

    TextLabel2.Parent = Frame
    self.Sub = TextLabel2

    local Sub = self.Sub
    local t19 = {
        Thickness = 0.08,
        Color = v6,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        LineJoinMode = Enum.LineJoinMode.Miter
    }
    local UIStroke2 = Instance.new("UIStroke")

    for v55, v56 in pairs(t19) do
        UIStroke2[v55] = v56
    end

    UIStroke2.Parent = Sub
    self.SubStroke = UIStroke2
    self.SubStroke.Transparency = 1
end

function t3:Step(p24) -- line: 275
    local elapsed = os.clock()
    local Updaters = self.Updaters
    local n1 = 1

    while n1 <= #Updaters do
        local v57 = Updaters[n1]
        local Fn = v57.Fn
        local v58 = elapsed - v57.Born
        local ok, result = pcall(Fn, v58, p24)
        local v59

        if ok then
            v59 = not not result
        else
            v59 = false
            warn(string.format("early_leave_luck_step: %s", (tostring(result))))
        end

        if v59 then
            n1 += 1
        else
            Updaters[n1] = Updaters[#Updaters]
            Updaters[#Updaters] = nil
        end
    end

    self:Project()
end

function t3:Project() -- line: 298
    for v60, v61 in pairs(self.Trackers) do
        local ok, result = pcall(v61)

        if not ok then
            self.Trackers[v60] = nil
            warn(string.format("early_leave_luck_track: %s %s", v60, (tostring(result))))
        end
    end
end

function t3:Every(p27) -- line: 309
    table.insert(self.Updaters, {
        Fn = p27,
        Born = os.clock()
    })
end

function t3:After(p29, p30) -- line: 313
    task.delay(p29, function() -- line: 314
        -- upvalues: self (copy), p30 (copy)
        if self.Alive then
            p30()
        end
    end)
end

function t3.Temp(_, p32, p33) -- line: 321
    task.delay(p33, function() -- line: 322
        -- upvalues: p32 (copy)
        if p32.Parent then
            p32:Destroy()
        end
    end)
end

function t3:Sound(p35, p36, p37) -- line: 330
    -- upvalues: Debris (copy), SFXFolder (copy)
    local v62 = self.Sounds[p35]

    if not v62 then
        return
    end

    local clone = v62:Clone()

    clone.PlaybackSpeed = p36 or 1
    clone.Volume = v62.Volume * (p37 or 1)
    clone.Parent = SFXFolder()
    clone:Play()
    Debris:AddItem(clone, (if clone.TimeLength > 0 then clone.TimeLength / clone.PlaybackSpeed else 6) + 0.25)
end

function t3.ToScreen(_, p39) -- line: 344
    local v64 = workspace.CurrentCamera:WorldToViewportPoint(p39)

    return v64.X, v64.Y, v64.Z
end

function t3:SizeAt(p41, p42, p43, p44) -- line: 350
    local v65 = math.rad(workspace.CurrentCamera.FieldOfView)

    return (math.clamp(p42 * self.H / (math.max(p41, 0.5) * 2 * math.tan(v65 / 2)), self.H * p43, self.H * p44))
end

function t3:Ring(p46, p47, p48, p49, p50, p51) -- line: 356
    -- upvalues: v8 (copy)
    local t21 = {
        BackgroundTransparency = 1,
        AnchorPoint = v8,
        Position = UDim2.fromOffset(p46, p47),
        Size = UDim2.fromOffset(p48, p48),
        ZIndex = p51 or 15
    }
    local Frame = self.Frame
    local Frame2 = Instance.new("Frame")

    for v72, v73 in pairs(t21) do
        Frame2[v72] = v73
    end

    Frame2.Parent = Frame

    local t22 = {
        CornerRadius = UDim.new(0.5, 0)
    }
    local UICorner = Instance.new("UICorner")

    for v74, v75 in pairs(t22) do
        UICorner[v74] = v75
    end

    UICorner.Parent = Frame2

    local t23 = {
        Color = p49,
        Thickness = p50,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    }
    local UIStroke = Instance.new("UIStroke")

    for v76, v77 in pairs(t23) do
        UIStroke[v76] = v77
    end

    UIStroke.Parent = Frame2

    return Frame2, UIStroke
end

function t3:Dot(p53, p54, p55, p56, p57) -- line: 367
    -- upvalues: v8 (copy)
    local t24 = {
        BorderSizePixel = 0,
        AnchorPoint = v8,
        Position = UDim2.fromOffset(p53, p54),
        Size = UDim2.fromOffset(p55, p55),
        BackgroundColor3 = p56,
        ZIndex = p57 or 20
    }
    local Frame = self.Frame
    local Frame2 = Instance.new("Frame")

    for v78, v79 in pairs(t24) do
        Frame2[v78] = v79
    end

    Frame2.Parent = Frame

    local t25 = {
        CornerRadius = UDim.new(0.5, 0)
    }
    local UICorner = Instance.new("UICorner")

    for v80, v81 in pairs(t25) do
        UICorner[v80] = v81
    end

    UICorner.Parent = Frame2

    return Frame2
end

function t3:Bar(p59, p60, p61, p62, p63, p64, p65, p66) -- line: 378
    -- upvalues: v8 (copy)
    local t26 = {
        BorderSizePixel = 0,
        AnchorPoint = v8,
        Position = UDim2.fromOffset(p59, p60),
        Size = UDim2.fromOffset(p61, p62),
        Rotation = math.deg(p63) - 90,
        BackgroundColor3 = p64,
        ZIndex = p66 or 18
    }
    local Frame = self.Frame
    local Frame2 = Instance.new("Frame")

    for v82, v83 in pairs(t26) do
        Frame2[v82] = v83
    end

    Frame2.Parent = Frame

    local t27 = {
        CornerRadius = UDim.new(0.5, 0)
    }
    local UICorner = Instance.new("UICorner")

    for v84, v85 in pairs(t27) do
        UICorner[v84] = v85
    end

    UICorner.Parent = Frame2

    local t28 = {
        Rotation = 90,
        Transparency = if p65 then NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(1, 0)
        }) else NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(1, 1)
        })
    }
    local UIGradient = Instance.new("UIGradient")

    for v86, v87 in pairs(t28) do
        UIGradient[v86] = v87
    end

    UIGradient.Parent = Frame2

    return Frame2
end

function t3:Star(p68, p69, p70, p71, p72, p73) -- line: 394
    -- upvalues: TweenService (copy), RandomRange (copy), v7 (copy), v8 (copy)
    local t29 = {
        BackgroundTransparency = 1,
        AnchorPoint = v8,
        Position = UDim2.fromOffset(p68, p69),
        Size = UDim2.fromOffset(p70, p70),
        Rotation = RandomRange(0, 45),
        ZIndex = p73 or 32
    }
    local Frame = self.Frame
    local Frame2 = Instance.new("Frame")

    for v88, v89 in pairs(t29) do
        Frame2[v88] = v89
    end

    Frame2.Parent = Frame

    local t30 = {
        Scale = 0
    }
    local UIScale = Instance.new("UIScale")

    for v90, v91 in pairs(t30) do
        UIScale[v90] = v91
    end

    UIScale.Parent = Frame2

    for _, v92 in ipairs({ 0, 90 }) do
        local t31 = {
            BorderSizePixel = 0,
            AnchorPoint = v8,
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.15, 1),
            Rotation = v92,
            BackgroundColor3 = p71
        }
        local Frame = Instance.new("Frame")

        for v93, v94 in pairs(t31) do
            Frame[v93] = v94
        end

        Frame.Parent = Frame2

        local t32 = {
            CornerRadius = UDim.new(0.5, 0)
        }
        local UICorner = Instance.new("UICorner")

        for v95, v96 in pairs(t32) do
            UICorner[v95] = v96
        end

        UICorner.Parent = Frame

        local t33 = {
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.5, 0),
                NumberSequenceKeypoint.new(1, 1)
            })
        }
        local UIGradient = Instance.new("UIGradient")

        for v97, v98 in pairs(t33) do
            UIGradient[v97] = v98
        end

        UIGradient.Parent = Frame
    end

    local t34 = {
        BorderSizePixel = 0,
        AnchorPoint = v8,
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.24, 0.24),
        BackgroundColor3 = v7
    }
    local Frame3 = Instance.new("Frame")

    for v99, v100 in pairs(t34) do
        Frame3[v99] = v100
    end

    Frame3.Parent = Frame2

    local t35 = {
        CornerRadius = UDim.new(0.5, 0)
    }
    local UICorner = Instance.new("UICorner")

    for v101, v102 in pairs(t35) do
        UICorner[v101] = v102
    end

    UICorner.Parent = Frame3

    local v103 = p72 * 0.35
    local t36 = {
        Scale = 1
    }
    local Back = Enum.EasingStyle.Back

    TweenService:Create(UIScale, TweenInfo.new(v103, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t36):Play()

    local t37 = {
        Rotation = Frame2.Rotation + 90
    }
    local Linear = Enum.EasingStyle.Linear

    TweenService:Create(Frame2, TweenInfo.new(p72, Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t37):Play()
    self:After(p72 * 0.4, function() -- line: 421
        -- upvalues: p72 (copy), UIScale (copy), TweenService (copy)
        local v104 = p72 * 0.6
        local t38 = {
            Scale = 0
        }
        local Quad = Enum.EasingStyle.Quad
        local In = Enum.EasingDirection.In

        TweenService:Create(UIScale, TweenInfo.new(v104, Quad or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t38):Play()
    end)
    self:Temp(Frame2, p72 + 0.05)
end

function t3:Flash(p75, p76, p77) -- line: 427
    -- upvalues: TweenService (copy)
    local t39 = {
        BorderSizePixel = 0,
        ZIndex = 90,
        BackgroundColor3 = p75,
        BackgroundTransparency = p76,
        Size = UDim2.fromScale(1, 1)
    }
    local Frame = self.Frame
    local Frame2 = Instance.new("Frame")

    for v105, v106 in pairs(t39) do
        Frame2[v105] = v106
    end

    Frame2.Parent = Frame

    local t40 = {
        BackgroundTransparency = 1
    }

    TweenService:Create(Frame2, TweenInfo.new(p77, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t40):Play()
    self:Temp(Frame2, p77 + 0.05)
end

function t3:Ghost() -- line: 437
    -- upvalues: TweenService (copy), v3 (copy), v8 (copy)
    local Clover = self.Clover
    local v107 = Clover.Size.X.Offset * self.CloverScale.Scale

    if v107 < 2 or not Clover.Visible then
        return
    end

    local t41 = {
        BackgroundTransparency = 1,
        Image = "rbxassetid://84460427738969",
        ImageTransparency = 0.55,
        ZIndex = 49,
        AnchorPoint = v8,
        Position = Clover.Position,
        Size = UDim2.fromOffset(v107, v107),
        ImageColor3 = v3,
        Rotation = Clover.Rotation
    }
    local Frame = self.Frame
    local ImageLabel = Instance.new("ImageLabel")

    for v108, v109 in pairs(t41) do
        ImageLabel[v108] = v109
    end

    ImageLabel.Parent = Frame

    local t42 = {
        ImageTransparency = 1
    }
    local v110 = v107 * 0.7
    local v111 = v107 * 0.7

    t42.Size = UDim2.fromOffset(v110, v111)
    TweenService:Create(ImageLabel, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t42):Play()
    self:Temp(ImageLabel, 0.3)
end

function t3:Inward(p80, p81, p82) -- line: 452
    -- upvalues: TweenService (copy), RandomRange (copy), v3 (copy), v4 (copy)
    local v112 = RandomRange(0, 6.283185307179586)
    local v113 = self.H * RandomRange(p82 * 0.6, p82)
    local v114 = self.H * 0.035
    local v115 = self.H * RandomRange(0.04, 0.08)
    local v117 = math.max(2, RandomRange(2, 4) * self.U)
    local v118 = self:Bar(p80 + math.cos(v112) * v113, p81 + math.sin(v112) * v113, v117, v115, v112, if math.random() < 0.65 then v3 else v4, false, 18)

    v118.BackgroundTransparency = 0.3

    local v119 = RandomRange(0.24, 0.36)
    local t43 = {
        BackgroundTransparency = 0.9
    }
    local v120 = p80 + math.cos(v112) * v114
    local v121 = p81 + math.sin(v112) * v114

    t43.Position = UDim2.fromOffset(v120, v121)

    local v122 = v115 * 0.3

    t43.Size = UDim2.fromOffset(v117, v122)

    local Quad = Enum.EasingStyle.Quad
    local In = Enum.EasingDirection.In

    TweenService:Create(v118, TweenInfo.new(v119, Quad or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t43):Play()
    self:Temp(v118, v119)
end

function t3:Open(p84) -- line: 471
    -- upvalues: TweenService (copy)
    local H, Vignette = self.H, self.Vignette
    local t44 = {
        ImageTransparency = 0.7
    }
    local Sine = Enum.EasingStyle.Sine

    TweenService:Create(Vignette, TweenInfo.new(0.5, Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t44):Play()
    self:Sound("Pop", 0.9, 0.9)
    self.Clover.Visible = true

    local Clover = self.Clover
    local v123 = H * 0.1
    local v124 = H * 0.1

    Clover.Size = UDim2.fromOffset(v123, v124)

    local CloverScale = self.CloverScale
    local t45 = {
        Scale = 1
    }
    local Back = Enum.EasingStyle.Back

    TweenService:Create(CloverScale, TweenInfo.new(0.4, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t45):Play()

    local elapsed = os.clock()

    self.Trackers.Clover = function() -- line: 480
        -- upvalues: self (copy), p84 (copy), elapsed (copy)
        local v125, v126, v127 = self:ToScreen(p84())

        self.Clover.Visible = v127 > 0
        self.Clover.Position = UDim2.fromOffset(v125, v126)
        self.Clover.Rotation = math.sin((os.clock() - elapsed) * 3) * 8
    end

    self.Converging = true

    local n2 = 0

    self:Every(function(p85, p86) -- line: 489
        -- upvalues: self (copy), n2 (ref)
        if not self.Converging then
            return false
        end

        n2 += p86 * 22 * (math.min(p85, 1.5) + 0.5)

        while n2 >= 1 do
            n2 -= 1

            local CloverPosition = self.Clover.Position

            self:Inward(CloverPosition.X.Offset, CloverPosition.Y.Offset, 0.34)
        end

        return true
    end)
end

function t3:Ride(p88) -- line: 505
    -- upvalues: RandomRange (copy), v3 (copy), v7 (copy)
    self.Converging = false
    self.Riding = true

    local elapsed = os.clock()

    self.Trackers.Clover = function() -- line: 509
        -- upvalues: self (copy), p88 (copy), elapsed (copy)
        if p88.Parent then
            local v130, v131, v132 = self:ToScreen(p88.Position)

            self.Clover.Visible = v132 > 0

            local v133 = self:SizeAt(v132, 3.2, 0.045, 0.1)

            self.Clover.Size = UDim2.fromOffset(v133, v133)
            self.Clover.Position = UDim2.fromOffset(v130, v131)
            self.Clover.Rotation = (os.clock() - elapsed) * 420 % 360
        end
    end

    local n3 = 0
    local n4 = 0

    self:Every(function(_, p90) -- line: 522
        -- upvalues: self (copy), n3 (ref), n4 (ref), RandomRange (copy), v3 (copy), v7 (copy)
        if not self.Riding then
            return false
        end

        n3 += p90

        if n3 >= 0.025 then
            n3 = 0
            self:Ghost()
        end

        n4 += p90

        if n4 >= 0.08 and self.Clover.Visible then
            n4 = 0

            local CloverPosition = self.Clover.Position
            local Offset = self.Clover.Size.X.Offset
            local v134 = CloverPosition.X.Offset + RandomRange(-0.6, 0.6) * Offset
            local v135 = CloverPosition.Y.Offset + RandomRange(-0.6, 0.6) * Offset
            local v136 = Offset * RandomRange(0.45, 0.7)
            local t46 = {
                v3,
                v7
            }

            self:Star(v134, v135, v136, t46[math.random(1, #t46)], RandomRange(0.35, 0.5))
        end

        return true
    end)
end

function t3:Dive(p92) -- line: 543
    -- upvalues: TweenService (copy), RandomRange (copy), v3 (copy), v4 (copy), v7 (copy)
    self.Riding = false
    self.Trackers.Clover = nil
    self.Anchor = p92

    local v138, v139, v140 = self:ToScreen(p92)
    local CloverScale = self.CloverScale
    local t47 = {
        Scale = 0
    }
    local Back = Enum.EasingStyle.Back
    local In = Enum.EasingDirection.In

    TweenService:Create(CloverScale, TweenInfo.new(0.18, Back or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t47):Play()

    local Clover = self.Clover
    local t48 = {
        Position = UDim2.fromOffset(v138, v139),
        Rotation = self.Clover.Rotation + 120
    }
    local Quad = Enum.EasingStyle.Quad
    local In2 = Enum.EasingDirection.In

    TweenService:Create(Clover, TweenInfo.new(0.18, Quad or Enum.EasingStyle.Quad, In2 or Enum.EasingDirection.Out), t48):Play()
    self:Sound("Tick", 0.7, 0.9)

    if not (v140 <= 0) then
        for i = 1, 2 do
            self:After((i - 1) * RandomRange(0.08, 0.12), function() -- line: 555
                -- upvalues: self (copy), v138 (copy), v139 (copy), i (copy), TweenService (copy), RandomRange (copy), v3 (copy), v4 (copy)
                local v144, v145 = self:Ring(v138, v139, self.H * RandomRange(0.05, 0.07), if i == 1 then v3 else v4, RandomRange(0.06, 0.09), 16)
                local v146 = self.H * RandomRange(0.2, 0.3) * ((i - 1) * 0.35 + 1)
                local v147 = RandomRange(0.45, 0.6)
                local t49 = {
                    Size = UDim2.fromOffset(v146, v146)
                }
                local Quint = Enum.EasingStyle.Quint

                TweenService:Create(v144, TweenInfo.new(v147, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t49):Play()

                local t50 = {
                    Transparency = 1,
                    Thickness = 0.004
                }
                local Quint2 = Enum.EasingStyle.Quint

                TweenService:Create(v145, TweenInfo.new(v147, Quint2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t50):Play()
                self:Temp(v144, v147)
            end)
        end

        for _ = 1, 4 do
            local v148 = RandomRange(0, 6.283185307179586)
            local v149 = self.H * RandomRange(0.04, 0.1)
            local v150 = v138 + math.cos(v148) * v149 * 1.5
            local v151 = v139 + math.sin(v148) * v149
            local v152 = RandomRange(16, 28) * self.U + 6
            local t51 = {
                v3,
                v7
            }

            self:Star(v150, v151, v152, t51[math.random(1, #t51)], RandomRange(0.4, 0.6))
        end
    end
end

function t3:Tick(p94) -- line: 573
    -- upvalues: TweenService (copy), RandomRange (copy), lerp (copy), v2 (copy), v4 (copy)
    local Anchor = self.Anchor

    if not Anchor then
        return
    end

    local H = self.H
    local v153 = lerp(0.7, 0.25, p94)

    self.Vignette.ImageTransparency = math.max(v153 - 0.3, 0.05)

    local Vignette2 = self.Vignette
    local t52 = {
        ImageTransparency = v153
    }
    local Sine = Enum.EasingStyle.Sine

    TweenService:Create(Vignette2, TweenInfo.new(0.35, Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t52):Play()
    self.Charge = p94

    if not self.Charging then
        self.Charging = true

        local n5 = 0

        self:Every(function(_, p96) -- line: 587
            -- upvalues: self (copy), Anchor (copy), n5 (ref)
            if not self.Charging then
                return false
            end

            n5 += p96 * 46 * (0.25 + self.Charge)

            while n5 >= 1 do
                n5 -= 1

                local v156, v157, v158 = self:ToScreen(Anchor)

                if v158 > 0 then
                    self:Inward(v156, v157, 0.45)
                end
            end

            return true
        end)
    end

    if not self.Trackers.Amount then
        self.Amount.Visible = true

        local Amount = self.Amount
        local t53 = {
            TextTransparency = 0
        }

        TweenService:Create(Amount, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t53):Play()

        self.Trackers.Amount = function() -- line: 606
            -- upvalues: self (copy), Anchor (copy)
            local v159, v160, v161 = self:ToScreen(Anchor + Vector3.new(0, 4, 0))

            self.Amount.Visible = v161 > 0
            self.Amount.Position = UDim2.fromOffset(v159, v160)
        end
    end

    local v164 = math.max(10, math.floor(self.Percent * 0.8 * p94 / 10 + 0.5) * 10)

    if v164 ~= self.Value then
        self.Value = v164
        self.Amount.Text = string.format("+%d%% LUCK", v164)
        self.AmountScale.Scale = 1.18

        local AmountScale = self.AmountScale
        local t54 = {
            Scale = 1
        }

        TweenService:Create(AmountScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t54):Play()
    end

    self:Sound("Tick", p94 * 0.85 + 0.75, 0.9)

    local v165, v166, v167 = self:ToScreen(Anchor)

    if v167 <= 0 then
        return
    end

    local v170, v171 = self:Ring(v165, v166, H * RandomRange(0.3, 0.42), if math.random() < 0.5 then v2 else v4, 0.012, 15)

    v171.Transparency = 1

    local v172 = RandomRange(0.3, 0.4)
    local v173 = H * 0.06
    local v174 = H * 0.06
    local t55 = {
        Size = UDim2.fromOffset(v173, v174)
    }
    local Quad = Enum.EasingStyle.Quad
    local In = Enum.EasingDirection.In

    TweenService:Create(v170, TweenInfo.new(v172, Quad or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t55):Play()

    local t56 = {
        Transparency = 0.15,
        Thickness = 0.12
    }
    local Quad2 = Enum.EasingStyle.Quad
    local In2 = Enum.EasingDirection.In

    TweenService:Create(v171, TweenInfo.new(v172, Quad2 or Enum.EasingStyle.Quad, In2 or Enum.EasingDirection.Out), t56):Play()
    self:Temp(v170, v172)
end

function t3:PlaceClover(p98, p99, p100, p101, p102) -- line: 635
    -- upvalues: lerp (copy)
    self.Clover.Position = UDim2.fromOffset(p98, p99)
    self.CloverScale.Scale = p100

    local v175 = self.H * 0.1 * p100
    local v177 = math.exp(p101 * -4)

    self.HaloA.Position = UDim2.fromOffset(p98, p99)

    local HaloA = self.HaloA
    local v178 = v175 * 3.2
    local v179 = v175 * 3.2

    HaloA.Size = UDim2.fromOffset(v178, v179)
    self.HaloA.Rotation = p101 * 18 + (1 - math.exp(p101 * -3)) * 60
    self.HaloA.ImageTransparency = math.clamp(lerp(0.35 - v177 * 0.25, 1, p102), 0, 1)
    self.HaloB.Position = UDim2.fromOffset(p98, p99)

    local HaloB = self.HaloB
    local v184 = v175 * 2.4
    local v185 = v175 * 2.4

    HaloB.Size = UDim2.fromOffset(v184, v185)
    self.HaloB.Rotation = -(p101 * 26 + (1 - math.exp(p101 * -3)) * 70)
    self.HaloB.ImageTransparency = math.clamp(lerp(0.5 - v177 * 0.2, 1, p102), 0, 1)

    local v191 = math.min(p101 / 0.4, 1) * (1 - p102)

    for _, v192 in ipairs(self.Orbiters) do
        local v193 = v175 * v192.Radius

        for v194, v195 in ipairs(v192.Dots) do
            local v196 = v192.Phase + (p101 - v194 * 0.05) * v192.Speed
            local v197 = p98 + math.cos(v196) * v193
            local v198 = p99 + math.sin(v196) * v193 * 0.92

            v195.Position = UDim2.fromOffset(v197, v198)
            v195.BackgroundTransparency = 1 - v191 * (1 - (v194 - 1) * 0.22)
        end
    end
end

function t3:Release(p104) -- line: 665
    -- upvalues: TweenService (copy), RandomRange (copy), lerp (copy), v2 (copy), v3 (copy), v4 (copy), v7 (copy), v8 (copy)
    local H, U = self.H, self.U
    local v199 = self.Anchor or p104:GetPivot().Position

    local function cagePoint() -- line: 668
        -- upvalues: p104 (copy), v199 (copy)
        if p104.Parent then
            return p104:GetPivot().Position
        end

        return v199
    end

    self:Flash(v7, 0.15, 0.42)
    self:After(0.09, function() -- line: 673
        -- upvalues: self (copy), v4 (copy)
        self:Flash(v4, 0.45, 0.55)
    end)
    self:Sound("Boom", 0.95, 1)
    self:Sound("Pop", 1.25, 0.8)
    self.Vignette.ImageTransparency = 0.1

    local Vignette = self.Vignette
    local t57 = {
        ImageTransparency = 0.7
    }
    local Sine = Enum.EasingStyle.Sine

    TweenService:Create(Vignette, TweenInfo.new(0.9, Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t57):Play()
    self.Charging = false

    local elapsed = os.clock()

    self.ReleasedAt = elapsed

    local v201, v202, v203 = self:ToScreen(if p104.Parent then p104:GetPivot().Position else v199)

    if v203 > 0 then
        for i = 1, 3 do
            self:After((i - 1) * 0.07 + RandomRange(0, 0.03), function() -- line: 689
                -- upvalues: self (copy), H (copy), v201 (copy), v202 (copy), i (copy), TweenService (copy), RandomRange (copy), v2 (copy), v4 (copy), v7 (copy)
                local v207, v208 = self:Ring(v201, v202, H * 0.12, if i == 1 then v7 elseif i == 2 then v2 else v4, RandomRange(0.05, 0.08), 16)
                local v209 = RandomRange(0.55, 0.8)
                local v210 = H * (i * 0.35 + 0.9 + RandomRange(0, 0.25))
                local t58 = {
                    Size = UDim2.fromOffset(v210, v210)
                }
                local Quint = Enum.EasingStyle.Quint

                TweenService:Create(v207, TweenInfo.new(v209, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t58):Play()

                local t59 = {
                    Transparency = 1,
                    Thickness = 0.004
                }
                local Quint2 = Enum.EasingStyle.Quint

                TweenService:Create(v208, TweenInfo.new(v209, Quint2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t59):Play()
                self:Temp(v207, v209)
            end)
        end

        for _ = 1, 16 do
            local v211 = RandomRange(0, 6.283185307179586)
            local v213 = math.max(2, RandomRange(3, 6) * U)
            local v214 = H * RandomRange(0.05, 0.1)
            local v215 = v201 + math.cos(v211) * H * 0.05
            local v216 = v202 + math.sin(v211) * H * 0.05
            local t60 = {
                v3,
                v2,
                v4
            }
            local v217 = self:Bar(v215, v216, v213, v214, v211, t60[math.random(1, #t60)], true, 18)
            local v218 = H * RandomRange(0.35, 0.7)
            local v219 = RandomRange(0.45, 0.75)
            local t61 = {
                BackgroundTransparency = 1
            }
            local v220 = v201 + math.cos(v211) * v218
            local v221 = v202 + math.sin(v211) * v218

            t61.Position = UDim2.fromOffset(v220, v221)

            local v222 = v213 * 0.6
            local v223 = v214 * RandomRange(1.6, 2.6)

            t61.Size = UDim2.fromOffset(v222, v223)

            local Quint = Enum.EasingStyle.Quint

            TweenService:Create(v217, TweenInfo.new(v219, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t61):Play()
            self:Temp(v217, v219)
        end

        for _ = 1, 7 do
            local v224 = H * RandomRange(0.03, 0.05)
            local t62 = {
                BackgroundTransparency = 1,
                Image = "rbxassetid://84460427738969",
                ZIndex = 40,
                AnchorPoint = v8,
                Position = UDim2.fromOffset(v201, v202),
                Size = UDim2.fromOffset(v224, v224),
                Rotation = RandomRange(-30, 30)
            }
            local Frame = self.Frame
            local ImageLabel = Instance.new("ImageLabel")
            local v225, v226, v227 = pairs(t62)

            for v228, v229 in v225, v226, v227 do
                ImageLabel[v228] = v229
            end

            ImageLabel.Parent = Frame

            local v230 = RandomRange(-2.670353755551324, -0.47123889803846897)
            local v231 = H * RandomRange(0.9, 1.5)
            local v232 = math.cos(v230) * v231
            local v233 = math.sin(v230) * v231
            local v234 = v201
            local v235 = v202
            local v236 = RandomRange(-400, 400)
            local v237 = RandomRange(0.8, 1.1)

            self:Every(function(p105, p106) -- line: 727
                -- upvalues: H (copy), ImageLabel (copy), v232 (copy), v233 (ref), v234 (ref), v235 (ref), v236 (copy), v237 (copy)
                if v237 <= p105 then
                    ImageLabel:Destroy()

                    return false
                end

                v233 += H * 2.4 * p106
                v234 += v232 * p106
                v235 += v233 * p106

                local v241 = v234
                local v242 = v235

                ImageLabel.Position = UDim2.fromOffset(v241, v242)
                ImageLabel.Rotation += v236 * p106
                ImageLabel.ImageTransparency = (p105 / v237) ^ 2

                return true
            end)
        end

        for _ = 1, 8 do
            local v243 = RandomRange(0, 6.283185307179586)
            local v244 = H * RandomRange(0.1, 0.32)

            self:After(RandomRange(0, 0.4), function() -- line: 744
                -- upvalues: self (copy), U (copy), v201 (copy), v202 (copy), v243 (copy), v244 (copy), RandomRange (copy), v3 (copy), v4 (copy), v7 (copy)
                local v246 = v201 + math.cos(v243) * v244
                local v247 = v202 + math.sin(v243) * v244
                local v248 = RandomRange(28, 56) * U + 10
                local t63 = {
                    v3,
                    v7,
                    v4
                }

                self:Star(v246, v247, v248, t63[math.random(1, #t63)], RandomRange(0.5, 0.8))
            end)
        end
    end

    local v249 = self.W / 2
    local v250 = H * 0.4
    local v251 = v250 + H * 0.24162500000000003
    local v252 = v251 + H * 0.089625

    self.Value = self.Percent
    self.Amount.Text = string.format("+%d%% LUCK", self.Percent)
    self.Amount.Visible = true
    self.Amount.TextTransparency = 0
    self.AmountScale.Scale = 1.75

    local AmountScale = self.AmountScale
    local t64 = {
        Scale = 1
    }
    local Back = Enum.EasingStyle.Back

    TweenService:Create(AmountScale, TweenInfo.new(0.5, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t64):Play()
    self:After(0.85, function() -- line: 762
        -- upvalues: self (copy), TweenService (copy)
        local AmountScale = self.AmountScale
        local t65 = {
            Scale = 1.45
        }
        local Back = Enum.EasingStyle.Back

        TweenService:Create(AmountScale, TweenInfo.new(0.55, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t65):Play()
    end)

    self.Trackers.Amount = function() -- line: 765
        -- upvalues: self (copy), v199 (copy), elapsed (copy), v249 (copy), v251 (copy), TweenService (copy), lerp (copy)
        local v253 = os.clock() - elapsed
        local v254 = (v253 - 0.15) / 0.5
        local Back = Enum.EasingStyle.Back
        local Out = Enum.EasingDirection.Out
        local Value = TweenService:GetValue(math.clamp(v254, 0, 1), Back, Out)
        local v255, v256, v257 = self:ToScreen(v199 + Vector3.new(0, 4, 0))

        if v257 <= 0 then
            v255 = v249
            v256 = v251
        end

        self.Amount.Visible = true

        local Amount = self.Amount
        local v258 = lerp(v255, v249, Value)
        local v259 = lerp(v256, v251, Value)

        Amount.Position = UDim2.fromOffset(v258, v259)

        if v253 >= 0.65 then
            self.Trackers.Amount = nil
        end
    end

    self.Clover.Visible = true
    self.CloverIcon.ImageTransparency = 0

    local Clover = self.Clover
    local v260 = H * 0.1
    local v261 = H * 0.1

    Clover.Size = UDim2.fromOffset(v260, v261)
    self.CloverScale.Scale = 0
    self.HaloA.Visible = true
    self.HaloB.Visible = true
    self.Orbiters = {}

    for i = 1, 3 do
        local t66 = {}

        for j = 1, 4 do
            local v264 = self:Dot(0, 0, (9 - j * 1.6) * U + 2, if i % 2 == 0 then v3 else v4, 45)

            v264.BackgroundTransparency = 1
            t66[j] = v264
        end

        table.insert(self.Orbiters, {
            Dots = t66,
            Phase = i / 3 * 6.283185307179586 + RandomRange(-0.4, 0.4),
            Speed = (i % 2 == 0 and -1 or 1) * RandomRange(1.6, 2.4),
            Radius = RandomRange(0.62, 0.8)
        })
    end

    self.Trackers.Clover = function() -- line: 801
        -- upvalues: self (copy), p104 (copy), H (copy), v199 (copy), elapsed (copy), v249 (copy), v250 (copy), TweenService (copy), lerp (copy)
        local v265 = os.clock() - elapsed
        local v266 = (v265 - 0.85) / 0.55
        local Quint = Enum.EasingStyle.Quint
        local InOut = Enum.EasingDirection.InOut
        local Value = TweenService:GetValue(math.clamp(v266, 0, 1), Quint, InOut)
        local v268, v269, v270 = self:ToScreen((if p104.Parent then p104:GetPivot().Position else v199) + Vector3.new(0, 7, 0))

        if v270 <= 0 then
            v268 = v249
            v269 = v250
        end

        local v272 = math.min(v265 / 0.8, 1)
        local v273 = if v265 < 0.1 then lerp(0, 1.3, v265 / 0.1) else math.exp(-5 * (v265 - 0.1)) * 0.3 * math.cos(11 * (v265 - 0.1)) + 1

        self.Clover.Rotation = math.exp(-4 * v265) * -14 * math.cos(9 * v265) + math.sin(v265 * 1.3) * 3 * v272
        self:PlaceClover(lerp(v268, v249, Value), lerp(v269, v250, Value) + math.sin(v265 * 1.8) * H * 0.006 * v272, v273 * lerp(2.4, 3, Value) + math.sin(v265 * 2.4) * 0.03 * v272, v265, 0)
    end

    self:After(0.85, function() -- line: 826
        -- upvalues: self (copy), TweenService (copy)
        local Dim = self.Dim
        local t68 = {
            BackgroundTransparency = 0.8
        }
        local Sine = Enum.EasingStyle.Sine

        TweenService:Create(Dim, TweenInfo.new(0.55, Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t68):Play()
    end)
    self:After(1.29, function() -- line: 829
        -- upvalues: self (copy), H (copy), U (copy), v249 (copy), v250 (copy), TweenService (copy), RandomRange (copy), v2 (copy), v3 (copy), v4 (copy), v7 (copy)
        self:Sound("Prize", 1, 0.9)

        local n6 = 1

        self:After(0, function() -- line: 832
            -- upvalues: n6 (copy), self (copy), H (copy), v249 (copy), v250 (copy), TweenService (copy), RandomRange (copy), v2 (copy), v7 (copy)
            local v291, v292 = self:Ring(v249, v250, H * 0.1 * 3, if n6 == 1 then v7 else v2, RandomRange(0.04, 0.06), 16)
            local v293 = RandomRange(0.6, 0.8)
            local v294 = H * (n6 * 0.4 + 1.1 + RandomRange(0, 0.2))
            local t69 = {
                Size = UDim2.fromOffset(v294, v294)
            }
            local Quint = Enum.EasingStyle.Quint

            TweenService:Create(v291, TweenInfo.new(v293, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t69):Play()

            local t70 = {
                Transparency = 1,
                Thickness = 0.004
            }
            local Quint2 = Enum.EasingStyle.Quint

            TweenService:Create(v292, TweenInfo.new(v293, Quint2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t70):Play()
            self:Temp(v291, v293)
        end)

        local n7 = 2

        self:After(0.08, function() -- line: 832
            -- upvalues: n7 (copy), self (copy), H (copy), v249 (copy), v250 (copy), TweenService (copy), RandomRange (copy), v2 (copy), v7 (copy)
            local v297, v298 = self:Ring(v249, v250, H * 0.1 * 3, if n7 == 1 then v7 else v2, RandomRange(0.04, 0.06), 16)
            local v299 = RandomRange(0.6, 0.8)
            local v300 = H * (n7 * 0.4 + 1.1 + RandomRange(0, 0.2))
            local t71 = {
                Size = UDim2.fromOffset(v300, v300)
            }
            local Quint = Enum.EasingStyle.Quint

            TweenService:Create(v297, TweenInfo.new(v299, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t71):Play()

            local t72 = {
                Transparency = 1,
                Thickness = 0.004
            }
            local Quint2 = Enum.EasingStyle.Quint

            TweenService:Create(v298, TweenInfo.new(v299, Quint2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t72):Play()
            self:Temp(v297, v299)
        end)

        for _ = 1, 8 do
            local v301 = RandomRange(0, 6.283185307179586)
            local v302 = H * RandomRange(0.16, 0.36)

            self:After(RandomRange(0, 0.3), function() -- line: 843
                -- upvalues: v301 (copy), v302 (copy), self (copy), U (copy), v249 (copy), v250 (copy), RandomRange (copy), v3 (copy), v4 (copy), v7 (copy)
                local v304 = v249 + math.cos(v301) * v302 * 1.3
                local v305 = v250 + math.sin(v301) * v302
                local v306 = RandomRange(28, 52) * U + 10
                local t73 = {
                    v3,
                    v7,
                    v4
                }

                self:Star(v304, v305, v306, t73[math.random(1, #t73)], RandomRange(0.5, 0.8))
            end)
        end
    end)
    self:After(1.35, function() -- line: 849
        -- upvalues: self (copy), H (copy), v249 (copy), v252 (copy), TweenService (copy)
        self.Sub.Visible = true

        local Sub = self.Sub
        local v308 = v252 + H * 0.02

        Sub.Position = UDim2.fromOffset(v249, v308)

        local Sub2 = self.Sub
        local t74 = {
            TextTransparency = 0,
            Position = UDim2.fromOffset(v249, v252)
        }
        local Back = Enum.EasingStyle.Back

        TweenService:Create(Sub2, TweenInfo.new(0.35, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t74):Play()

        local SubStroke = self.SubStroke
        local t75 = {
            Transparency = 0
        }

        TweenService:Create(SubStroke, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t75):Play()
    end)
    self.Holding = true

    local n8 = 0

    self:Every(function(p107, p108) -- line: 859
        -- upvalues: self (copy), H (copy), U (copy), n8 (ref), RandomRange (copy), v3 (copy), v4 (copy), v7 (copy)
        local v309 = p107 % 1.5 / 1

        self.AmountGradient.Offset = Vector2.new(if v309 <= 1 then -1 + 2 * v309 else 1, 0)

        if p107 > 0.6 then
            n8 += p108 * 3

            while n8 >= 1 do
                n8 -= 1

                local CloverPosition = self.Clover.Position
                local v311 = RandomRange(0, 6.283185307179586)
                local v312 = H * RandomRange(0.12, 0.3)
                local v313 = CloverPosition.X.Offset + math.cos(v311) * v312 * 1.4
                local v314 = CloverPosition.Y.Offset + math.sin(v311) * v312
                local v315 = RandomRange(20, 40) * U + 6
                local t76 = {
                    v3,
                    v7,
                    v4
                }

                self:Star(v313, v314, v315, t76[math.random(1, #t76)], RandomRange(0.45, 0.7))
            end
        end

        return self.Holding
    end)

    local n9 = 0

    self:Every(function(_, p110) -- line: 876
        -- upvalues: self (copy), H (copy), U (copy), n9 (ref), RandomRange (copy), v2 (copy), v3 (copy), v4 (copy)
        if not self.Holding then
            return false
        end

        n9 += p110 * 10

        while n9 >= 1 do
            n9 -= 1

            local v318 = RandomRange(0, self.W)
            local v319 = H + 10
            local v320 = H * RandomRange(0.22, 0.45)
            local v321 = RandomRange(1.6, 2.6)
            local v322 = RandomRange(10, 30) * U
            local v323 = RandomRange(2, 4)
            local v324 = RandomRange(3, 7) * U + 2
            local t77 = {
                v2,
                v3,
                v4
            }
            local v325 = self:Dot(v318, v319, v324, t77[math.random(1, #t77)], 8)

            self:Every(function(p111) -- line: 887
                -- upvalues: v318 (copy), v319 (copy), v320 (copy), v321 (copy), v322 (copy), v323 (copy), v325 (copy)
                if v321 <= p111 or not v325.Parent then
                    v325:Destroy()

                    return false
                end

                local v327 = v318 + math.sin(p111 * v323) * v322
                local v328 = v319 - v320 * p111

                v325.Position = UDim2.fromOffset(v327, v328)
                v325.BackgroundTransparency = 0.35 + 0.65 * (p111 / v321)

                return true
            end)
        end

        return true
    end)
end

function t3.HudButton(_, p113) -- line: 901
    -- upvalues: Players (copy), isShown (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
    local HUD = PlayerGui and PlayerGui:FindFirstChild("HUD")
    local Boosts = HUD and HUD:FindFirstChild("Boosts")
    local v329 = Boosts and Boosts:FindFirstChild(p113)

    return if v329 and v329:IsA("GuiObject") and isShown(v329) and v329.AbsoluteSize.X > 0 then v329 else nil
end

function t3.PopChip(_, p115) -- line: 912
    -- upvalues: TweenService (copy)
    local UIScale = p115:FindFirstChildOfClass("UIScale")
    local UIScale2 = UIScale
    local v330 = UIScale == nil

    if not UIScale then
        local t78 = {
            Name = "__RevealPop"
        }

        UIScale = Instance.new("UIScale")

        for v331, v332 in pairs(t78) do
            UIScale[v331] = v332
        end

        UIScale.Parent = p115
        UIScale2 = UIScale
    end

    local v333 = if v330 then 1 else UIScale.Scale
    local t79 = {
        Scale = v333 * 1.45
    }

    TweenService:Create(UIScale, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t79):Play()
    task.delay(0.08, function() -- line: 920
        -- upvalues: UIScale2 (ref), v333 (copy), v330 (copy), TweenService (copy)
        local UIScale = UIScale2
        local t80 = {
            Scale = v333
        }
        local Back = Enum.EasingStyle.Back
        local tween = TweenService:Create(UIScale, TweenInfo.new(0.45, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t80)

        tween:Play()

        if v330 then
            tween.Completed:Once(function() -- line: 923
                -- upvalues: UIScale2 (ref)
                UIScale2:Destroy()
            end)
        end
    end)
end

function t3:DropHalo(p117) -- line: 931
    -- upvalues: TweenService (copy)
    for _, v334 in ipairs({
            self.HaloA,
            self.HaloB
        }) do
        local t81 = {
            ImageTransparency = 1
        }
        local Size = v334.Size
        local v335 = v334.Size.X.Offset * 0.3
        local v336 = v334.Size.Y.Offset * 0.3

        t81.Size = Size + UDim2.fromOffset(v335, v336)
        TweenService:Create(v334, TweenInfo.new(p117, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t81):Play()
    end

    for _, v337 in ipairs(self.Orbiters) do
        for _, v338 in ipairs(v337.Dots) do
            local v339 = p117 * 0.7
            local t82 = {
                BackgroundTransparency = 1
            }

            TweenService:Create(v338, TweenInfo.new(v339, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t82):Play()
        end
    end
end

function t3:Collect(p119) -- line: 946
    -- upvalues: TweenService (copy), RandomRange (copy), lerp (copy), v2 (copy), v3 (copy), v4 (copy), v7 (copy), v8 (copy)
    if self.Alive then
        self.Collecting = true
        self.Holding = false

        local H, U = self.H, self.U

        self.Trackers.Amount = nil
        self.Trackers.Clover = nil

        local Dim = self.Dim
        local t83 = {
            BackgroundTransparency = 1
        }

        TweenService:Create(Dim, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t83):Play()
        task.wait(0.15)

        if not self.Alive then
            return
        end

        local Clover = self.Clover
        local v340 = self:HudButton(p119)

        if v340 then
            local AbsolutePosition = self.Frame.AbsolutePosition
            local v341 = v340.AbsolutePosition + v340.AbsoluteSize / 2 - AbsolutePosition
            local X, Y = v341.X, v341.Y
            local Offset = Clover.Position.X.Offset
            local Offset2 = Clover.Position.Y.Offset
            local Rotation = Clover.Rotation
            local v342 = math.max(v340.AbsoluteSize.X, v340.AbsoluteSize.Y)
            local Scale = self.CloverScale.Scale
            local v343 = v342 / (H * 0.1)
            local v344 = lerp(Offset, X, 0.3)
            local v345 = math.min(Offset2, Y) - H * 0.22
            local v346 = if Offset <= X then 1 else -1
            local v347 = self.ReleasedAt or os.clock()
            local AmountPosition = self.Amount.Position
            local SubPosition = self.Sub.Position
            local Scale2 = self.AmountScale.Scale
            local v348 = if v340:IsA("ImageButton") or v340:IsA("ImageLabel") then v340.Image else "rbxassetid://84460427738969"
            local t84 = {
                BackgroundTransparency = 1,
                ImageTransparency = 1,
                ZIndex = 52,
                AnchorPoint = v8,
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(1, 1),
                Image = v348,
                ScaleType = Enum.ScaleType.Fit
            }
            local ImageLabel = Instance.new("ImageLabel")

            for v349, v350 in pairs(t84) do
                ImageLabel[v349] = v350
            end

            ImageLabel.Parent = Clover

            local v351 = false
            local n10 = 0

            self:Every(function(p120, p121) -- line: 997
                -- upvalues: self (copy), Clover (copy), X (copy), Y (copy), Offset (copy), Offset2 (copy), Rotation (copy), Scale (copy), v343 (copy), v344 (copy), v345 (copy), AmountPosition (copy), SubPosition (copy), Scale2 (copy), ImageLabel (copy), v351 (ref), n10 (ref), v346 (copy), v347 (copy), TweenService (copy), lerp (copy)
                local v353 = math.min(p120 / 0.85, 1)
                local v354 = if v353 < 0.5 then v353 ^ 3 * 4 else 1 - (v353 * -2 + 2) ^ 3 / 2
                local v357 = math.sin(math.min(v353 / 0.22, 1) * 3.141592653589793) * 0.15 + 1
                local v358 = 1 - v354
                local v359 = v358 * v358 * Offset + v358 * 2 * v354 * v344 + v354 * v354 * X
                local v360 = v358 * v358 * Offset2 + v358 * 2 * v354 * v345 + v354 * v354 * Y

                Clover.Rotation = Rotation + v346 * 360 * v354
                self:PlaceClover(v359, v360, lerp(Scale, v343, v354) * v357, os.clock() - v347, (math.min(v353 * 1.5, 1)))

                local v365 = math.clamp((v353 - 0.4) / 0.6, 0, 1)

                ImageLabel.ImageTransparency = 1 - v365
                self.CloverIcon.ImageTransparency = v365

                local Quad = Enum.EasingStyle.Quad
                local In = Enum.EasingDirection.In
                local Value = TweenService:GetValue(math.clamp(v353, 0, 1), Quad, In)
                local Amount = self.Amount
                local v366 = lerp(AmountPosition.X.Offset, v359, Value)
                local v367 = lerp(AmountPosition.Y.Offset, v360, Value)

                Amount.Position = UDim2.fromOffset(v366, v367)
                self.AmountScale.Scale = Scale2 * (1 - Value * 0.9)
                self.Amount.TextTransparency = Value
                self.AmountStroke.Transparency = Value

                local Sub = self.Sub
                local v368 = lerp(SubPosition.X.Offset, v359, Value)
                local v369 = lerp(SubPosition.Y.Offset, v360, Value)

                Sub.Position = UDim2.fromOffset(v368, v369)
                self.Sub.TextTransparency = math.min(Value * 1.5, 1)
                self.SubStroke.Transparency = math.min(Value * 1.5, 1)
                n10 += p121

                if n10 >= 0.025 and v353 > 0.22 and v353 < 0.97 then
                    n10 = 0
                    self:Ghost()
                end

                if v353 >= 1 then
                    v351 = true

                    return false
                end

                return true
            end)

            local v372 = os.clock() + 0.85 + 0.5

            while not v351 and self.Alive and os.clock() < v372 do
                task.wait()
            end

            if self.Alive then
                Clover.Visible = false
                self.HaloA.Visible = false
                self.HaloB.Visible = false
                self:Sound("Land", 1, 0.8)

                local v373, v374 = self:Ring(X, Y, v342, v2, 0.06, 70)
                local v375 = v342 * 2.8
                local v376 = v342 * 2.8
                local t85 = {
                    Size = UDim2.fromOffset(v375, v376)
                }
                local Quint = Enum.EasingStyle.Quint

                TweenService:Create(v373, TweenInfo.new(0.45, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t85):Play()

                local t86 = {
                    Transparency = 1,
                    Thickness = 0.004
                }
                local Quint2 = Enum.EasingStyle.Quint

                TweenService:Create(v374, TweenInfo.new(0.45, Quint2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t86):Play()
                self:Temp(v373, 0.45)

                for _ = 1, 5 do
                    local v377 = RandomRange(0, 6.283185307179586)
                    local v378 = v342 * RandomRange(0.6, 1.3)
                    local v379 = X + math.cos(v377) * v378
                    local v380 = Y + math.sin(v377) * v378
                    local v381 = RandomRange(16, 30) * U + 6
                    local t87 = {
                        v3,
                        v7,
                        v4
                    }

                    self:Star(v379, v380, v381, t87[math.random(1, #t87)], RandomRange(0.4, 0.6), 72)
                end

                self:PopChip(v340)
            end
        else
            self:DropHalo(0.35)

            local Amount = self.Amount
            local t88 = {
                TextTransparency = 1
            }

            TweenService:Create(Amount, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t88):Play()

            local AmountStroke = self.AmountStroke
            local t89 = {
                Transparency = 1
            }

            TweenService:Create(AmountStroke, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t89):Play()

            local Sub = self.Sub
            local t90 = {
                TextTransparency = 1
            }

            TweenService:Create(Sub, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t90):Play()

            local SubStroke = self.SubStroke
            local t91 = {
                Transparency = 1
            }

            TweenService:Create(SubStroke, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t91):Play()

            local CloverScale = self.CloverScale
            local t92 = {
                Scale = 0
            }
            local Back = Enum.EasingStyle.Back
            local In = Enum.EasingDirection.In

            TweenService:Create(CloverScale, TweenInfo.new(0.4, Back or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t92):Play()

            local t93 = {
                Rotation = Clover.Rotation + 180
            }
            local Quad = Enum.EasingStyle.Quad
            local In2 = Enum.EasingDirection.In

            TweenService:Create(Clover, TweenInfo.new(0.4, Quad or Enum.EasingStyle.Quad, In2 or Enum.EasingDirection.Out), t93):Play()
        end
    end
end

function t3:Close(p123) -- line: 1056
    -- upvalues: TweenService (copy)
    if self.Alive then
        self.Holding = false
        self.Converging = false
        self.Riding = false
        self.Charging = false

        local Vignette = self.Vignette
        local t94 = {
            ImageTransparency = 1
        }
        local Sine = Enum.EasingStyle.Sine

        TweenService:Create(Vignette, TweenInfo.new(p123, Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t94):Play()

        local Dim = self.Dim
        local t95 = {
            BackgroundTransparency = 1
        }

        TweenService:Create(Dim, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t95):Play()

        if not self.Collecting then
            self.Trackers.Amount = nil
            self.Trackers.Clover = nil
            self:DropHalo(0.3)

            local Amount = self.Amount
            local t96 = {
                TextTransparency = 1
            }

            TweenService:Create(Amount, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t96):Play()

            local AmountStroke = self.AmountStroke
            local t97 = {
                Transparency = 1
            }

            TweenService:Create(AmountStroke, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t97):Play()

            local Sub = self.Sub
            local t98 = {
                TextTransparency = 1
            }

            TweenService:Create(Sub, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t98):Play()

            local SubStroke = self.SubStroke
            local t99 = {
                Transparency = 1
            }

            TweenService:Create(SubStroke, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t99):Play()

            local CloverScale = self.CloverScale
            local t100 = {
                Scale = 0
            }
            local Back = Enum.EasingStyle.Back
            local In = Enum.EasingDirection.In

            TweenService:Create(CloverScale, TweenInfo.new(0.3, Back or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t100):Play()
        end

        task.delay(math.max(p123, self.Collecting and 1.6 or 0.3) + 0.1, function() -- line: 1076
            -- upvalues: self (copy)
            self:Destroy()
        end)
    end
end

function t3:Destroy() -- line: 1081
    if self.Alive then
        self.Alive = false
        self.Trackers = {}
        self.Connection:Disconnect()
        self.Gui:Destroy()
    end
end

return t3
