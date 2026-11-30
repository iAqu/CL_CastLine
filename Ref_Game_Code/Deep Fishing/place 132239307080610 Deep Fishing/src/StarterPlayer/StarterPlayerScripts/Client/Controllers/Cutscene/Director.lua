-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local Lighting = game:GetService("Lighting")
local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local t1 = {
    LimitedRods = true
}
local t2 = {
    HighGain = -28,
    MidGain = -9,
    LowGain = 3
}
local t3 = {
    Playing = false,
    LastSkipped = false
}
local t4 = { "ParticleEmitter", "Beam", "Trail", "Light" }

local function isBodyVfx(p1) -- line: 38
    -- upvalues: t4 (copy)
    local RodBodyVFX = p1:GetAttribute("RodBodyVFX")

    if not RodBodyVFX then
        RodBodyVFX = p1.Parent ~= nil and p1.Parent:GetAttribute("RodBodyVFX")
    end

    if RodBodyVFX then
        for _, v1 in ipairs(t4) do
            if p1:IsA(v1) then
                return true
            end
        end
    end

    return false
end

local t5 = {
    BodyVfxOff = {}
}

t5.__index = t5

local function tween(p2, p3, p4, p5, p6) -- line: 55
    -- upvalues: TweenService (copy)
    local tween = TweenService:Create(p2, TweenInfo.new(p3, p5 or Enum.EasingStyle.Sine, p6 or Enum.EasingDirection.InOut), p4)

    tween:Play()

    return tween
end

function t5.new() -- line: 61
    -- upvalues: Players (copy), t5 (copy)
    local self = setmetatable({}, t5)

    self.Player = Players.LocalPlayer
    self.Trash = {}
    self.Steppers = {}
    self.Emitters = {}
    self.Tracks = {}
    self.TimeScale = 1
    self.ShakeAmp = 0
    self.ShakeDecay = 3
    self.Seed = math.random() * 1000

    local Folder = Instance.new("Folder")

    Folder.Name = "Cutscene"
    Folder.Parent = workspace
    self.Folder = Folder
    table.insert(self.Trash, Folder)

    return self
end

function t5:Track(p8) -- line: 81
    table.insert(self.Trash, p8)

    return p8
end

function t5.Wait(_, p10) -- line: 86
    task.wait(p10)
end

function t5:OnStep(p12) -- line: 90
    table.insert(self.Steppers, p12)

    return function() -- line: 92
        -- upvalues: self (copy), p12 (copy)
        local v3 = table.find(self.Steppers, p12)

        if v3 then
            table.remove(self.Steppers, v3)
        end
    end
end

function t5:Shot(p14) -- line: 100
    self.CurrentShot = p14
    self.ShotStart = os.clock()
end

function t5:Shake(p16, p17) -- line: 105
    self.ShakeAmp = math.max(self.ShakeAmp, p16)
    self.ShakeDecay = p17 or 3
end

function t5:SetTimeScale(p19) -- line: 110
    self.TimeScale = p19

    for i = #self.Emitters, 1, -1 do
        local v4 = self.Emitters[i]

        if v4.Parent then
            v4.TimeScale = p19
        else
            table.remove(self.Emitters, i)
        end
    end

    for v5, v6 in pairs(self.Tracks) do
        if v5.IsPlaying then
            v5:AdjustSpeed(v6 * p19)
        end
    end
end

function t5:RampTimeScale(p21, p22) -- line: 127
    local TimeScale = self.TimeScale
    local elapsed = os.clock()
    local v7

    v7 = self:OnStep(function() -- line: 131
        -- upvalues: self (copy), p21 (copy), p22 (copy), TimeScale (copy), elapsed (copy), v7 (ref)
        local v9 = math.clamp((os.clock() - elapsed) / p22, 0, 1)
        local v10 = v9 * v9 * (3 - v9 * 2)

        self:SetTimeScale(TimeScale + (p21 - TimeScale) * v10)

        if v9 >= 1 then
            v7()
        end
    end)
end

function t5:BuildGui() -- line: 141
    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "CutsceneGui"
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ClipToDeviceSafeArea = false
    ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 1000
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local function bar(p24, p25) -- line: 152
        -- upvalues: ScreenGui (copy)
        local Frame = Instance.new("Frame")

        Frame.Name = p24
        Frame.BackgroundColor3 = Color3.new(0, 0, 0)
        Frame.BorderSizePixel = 0
        Frame.AnchorPoint = Vector2.new(0, p25)
        Frame.Position = UDim2.fromScale(0, p25)
        Frame.Size = UDim2.fromScale(1, 0)
        Frame.ZIndex = 5
        Frame.Parent = ScreenGui

        return Frame
    end

    self.TopBar = bar("Top", 0)
    self.BottomBar = bar("Bottom", 1)

    local Frame = Instance.new("Frame")

    Frame.Name = "Fade"
    Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.ZIndex = 10
    Frame.Parent = ScreenGui
    self.FadeFrame = Frame
    ScreenGui.Parent = self.Player:WaitForChild("PlayerGui")
    self.Gui = ScreenGui
end

function t5:Letterbox(p27, p28) -- line: 181
    -- upvalues: TweenService (copy)
    local v11 = UDim2.fromScale(1, if p27 then 0.11 else 0)
    local TopBar = self.TopBar
    local v12 = p28 or 0.8
    local t7 = {
        Size = v11
    }

    TweenService:Create(TopBar, TweenInfo.new(v12, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t7):Play()

    local BottomBar = self.BottomBar

    p28 = p28 or 0.8

    local t8 = {
        Size = v11
    }

    TweenService:Create(BottomBar, TweenInfo.new(p28, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t8):Play()
end

function t5:Fade(p30, p31, p32) -- line: 187
    -- upvalues: TweenService (copy)
    if p32 then
        self.FadeFrame.BackgroundColor3 = p32
    end

    local FadeFrame = self.FadeFrame
    local t9 = {
        BackgroundTransparency = p30
    }
    local tween = TweenService:Create(FadeFrame, TweenInfo.new(p31, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t9)

    tween:Play()

    return tween
end

function t5:Title(p34, p35, p36, p37) -- line: 194
    -- upvalues: TweenService (copy), Debris (copy)
    local v14 = p37 ~= nil and p37.Slam == true
    local Frame = Instance.new("Frame")

    Frame.Name = "Title"
    Frame.BackgroundTransparency = 1
    Frame.AnchorPoint = Vector2.new(0.5, 1)
    Frame.Position = UDim2.fromScale(0.5, 0.85)
    Frame.Size = UDim2.fromScale(0.8, 0.2)
    Frame.ZIndex = 6
    Frame.Parent = self.Gui

    local UIScale = Instance.new("UIScale")

    UIScale.Scale = v14 and 1.35 or 1.25
    UIScale.Parent = Frame

    local TextLabel = Instance.new("TextLabel")

    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.fromScale(1, 0.62)
    TextLabel.Font = Enum.Font.FredokaOne
    TextLabel.TextScaled = true
    TextLabel.Text = p34
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextTransparency = 1
    TextLabel.ZIndex = 6
    TextLabel.Parent = Frame

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Color = ColorSequence.new(Color3.fromRGB(255, 240, 190), p36 or Color3.fromRGB(255, 186, 64))
    UIGradient.Rotation = 90
    UIGradient.Parent = TextLabel

    local UIStroke = Instance.new("UIStroke")

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.Thickness = 0.06
    UIStroke.Color = Color3.fromRGB(40, 18, 4)
    UIStroke.Transparency = 1
    UIStroke.Parent = TextLabel

    local TextLabel2, clone, TextLabel3

    if p35 then
        local TextLabel = Instance.new("TextLabel")

        TextLabel3 = TextLabel
        TextLabel2 = TextLabel
        TextLabel.BackgroundTransparency = 1
        TextLabel.Position = UDim2.fromScale(0, 0.64)
        TextLabel.Size = UDim2.fromScale(1, 0.3)
        TextLabel.Font = Enum.Font.FredokaOne
        TextLabel.TextScaled = true
        TextLabel.Text = p35
        TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.TextTransparency = 1
        TextLabel.ZIndex = 6
        TextLabel.Parent = Frame

        local clone2 = UIStroke:Clone()

        clone = clone2
        clone2.Parent = TextLabel
    end

    local clone2, v15, v16

    if v14 then
        local clone = TextLabel:Clone()

        clone2 = clone
        clone:ClearAllChildren()
        clone.Name = "Shine"
        clone.TextColor3 = Color3.new(1, 1, 1)
        clone.TextTransparency = 0
        clone.ZIndex = 7

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.4, 1),
            NumberSequenceKeypoint.new(0.5, 0.2),
            NumberSequenceKeypoint.new(0.6, 1),
            NumberSequenceKeypoint.new(1, 1)
        })
        UIGradient.Rotation = 20
        UIGradient.Offset = Vector2.new(-1, 0)
        UIGradient.Parent = clone
        clone.Parent = Frame
        v16 = 0.08
        v15 = 0.24
        task.delay(0.3, function() -- line: 267
            -- upvalues: UIGradient (copy), TweenService (copy)
            local t10 = {
                Offset = Vector2.new(1, 0)
            }
            local Quad = Enum.EasingStyle.Quad
            local InOut = Enum.EasingDirection.InOut

            TweenService:Create(UIGradient, TweenInfo.new(0.55, Quad or Enum.EasingStyle.Sine, InOut or Enum.EasingDirection.InOut), t10):Play()
        end)
    else
        v16 = 0.7
        v15 = 1.1
    end

    local t11 = {
        Scale = 1
    }
    local Back = Enum.EasingStyle.Back
    local Out = Enum.EasingDirection.Out

    TweenService:Create(UIScale, TweenInfo.new(v15, Back or Enum.EasingStyle.Sine, Out or Enum.EasingDirection.InOut), t11):Play()

    local t12 = {
        TextTransparency = 0
    }

    TweenService:Create(TextLabel, TweenInfo.new(v16, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t12):Play()

    local t13 = {
        Transparency = 0
    }

    TweenService:Create(UIStroke, TweenInfo.new(v16, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t13):Play()

    if TextLabel3 then
        task.delay(if v14 then 0.3 else 0.35, function() -- line: 277
            -- upvalues: v14 (copy), TextLabel2 (ref), clone (ref), TweenService (copy)
            local TextLabel = TextLabel2
            local v18 = if v14 then 0.25 else 0.7
            local t14 = {
                TextTransparency = 0.1
            }

            TweenService:Create(TextLabel, TweenInfo.new(v18, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t14):Play()

            local clone2 = clone
            local v19 = if v14 then 0.25 else 0.7
            local t15 = {
                Transparency = 0
            }

            TweenService:Create(clone2, TweenInfo.new(v19, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t15):Play()
        end)
    end

    return function(p38) -- line: 283
        -- upvalues: Frame (copy), UIScale (copy), TextLabel (copy), UIStroke (copy), TextLabel2 (ref), clone (ref), clone2 (ref), TweenService (copy), Debris (copy)
        p38 = p38 or 0.6

        local t16 = {
            TextTransparency = 1
        }

        TweenService:Create(TextLabel, TweenInfo.new(p38, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t16):Play()

        local t17 = {
            Transparency = 1
        }

        TweenService:Create(UIStroke, TweenInfo.new(p38, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t17):Play()

        local t18 = {
            Scale = 0.92
        }

        TweenService:Create(UIScale, TweenInfo.new(p38, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t18):Play()

        if clone2 then
            local clone = clone2
            local t19 = {
                TextTransparency = 1
            }

            TweenService:Create(clone, TweenInfo.new(p38, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t19):Play()
        end

        if TextLabel2 then
            local TextLabel = TextLabel2
            local t20 = {
                TextTransparency = 1
            }

            TweenService:Create(TextLabel, TweenInfo.new(p38, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t20):Play()

            local clone2 = clone
            local t21 = {
                Transparency = 1
            }

            TweenService:Create(clone2, TweenInfo.new(p38, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t21):Play()
        end

        Debris:AddItem(Frame, p38 + 0.1)
    end
end

function t5:Grade() -- line: 299
    local CurrentCamera = workspace.CurrentCamera
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

    ColorCorrectionEffect.Name = "CutsceneGrade"
    ColorCorrectionEffect.Contrast = 0.1
    ColorCorrectionEffect.Saturation = 0.05
    ColorCorrectionEffect.TintColor = Color3.fromRGB(255, 250, 240)
    ColorCorrectionEffect.Parent = CurrentCamera

    local BlurEffect = Instance.new("BlurEffect")

    BlurEffect.Name = "CutsceneBlur"
    BlurEffect.Size = 0
    BlurEffect.Parent = CurrentCamera
    self.GradeFx = ColorCorrectionEffect
    self.BlurFx = BlurEffect
    table.insert(self.Trash, ColorCorrectionEffect)
    table.insert(self.Trash, BlurEffect)
end

function t5:Punch(p41, p42, p43) -- line: 317
    -- upvalues: TweenService (copy)
    if self.GradeFx then
        self.GradeFx.Brightness = p41
        self.BlurFx.Size = p42

        local GradeFx = self.GradeFx
        local v21 = p43 or 0.6
        local t22 = {
            Brightness = 0
        }
        local Quad = Enum.EasingStyle.Quad
        local Out = Enum.EasingDirection.Out

        TweenService:Create(GradeFx, TweenInfo.new(v21, Quad or Enum.EasingStyle.Sine, Out or Enum.EasingDirection.InOut), t22):Play()

        local BlurFx = self.BlurFx
        local v22 = p43 or 0.6
        local t23 = {
            Size = 0
        }
        local Quad2 = Enum.EasingStyle.Quad
        local Out2 = Enum.EasingDirection.Out

        TweenService:Create(BlurFx, TweenInfo.new(v22, Quad2 or Enum.EasingStyle.Sine, Out2 or Enum.EasingDirection.InOut), t23):Play()
    end
end

function t5:HideWorldUI() -- line: 329
    -- upvalues: HideAll (copy)
    HideAll.Push("Cutscene", { self.Gui })

    local v23 = self.Player:FindFirstChildOfClass("PlayerGui") and self.Player.PlayerGui:FindFirstChild("UserGuide")

    if v23 and v23:IsA("LayerCollector") then
        local t24 = {
            Gui = v23,
            Wanted = v23.Enabled
        }

        self.HiddenGuide = t24
        v23.Enabled = false
        table.insert(self.Trash, v23:GetPropertyChangedSignal("Enabled"):Connect(function() -- line: 336
            -- upvalues: v23 (copy), t24 (copy)
            if v23.Enabled then
                t24.Wanted = true
                v23.Enabled = false
            end
        end))
    end

    local function v25() -- line: 344
        -- upvalues: self (copy)
        return require(self.Player.PlayerScripts:WaitForChild("PlayerModule", 2)):GetControls()
    end

    local ok, result = pcall(v25)

    if ok and result then
        result:Disable()
        self.Controls = result
    end
end

function t5:CloseInterfaces() -- line: 353
    -- upvalues: t3 (copy)
    local Controllers = t3.Controllers
    local v26 = Controllers and Controllers.ThrowCinematic
    local v27 = v26 and v26.UI and v26.UI.Manager

    v27 = v27 and v27.Opened and v27.Opened.Frames

    if not (v27 and #v27 > 0) then
        return
    end

    v26:CloseInterfaces()

    if self.SavedCamera then
        self.SavedCamera.Fov = 70
    end
end

function t5:ClearBlur() -- line: 367
    -- upvalues: Lighting (copy)
    local t25 = {}

    self.HeldBlurs = t25

    local function hold(p47) -- line: 370
        -- upvalues: self (copy), t25 (copy)
        if p47 == self.BlurFx or t25[p47] ~= nil then
            return
        end

        t25[p47] = p47.Enabled
        p47.Enabled = false
        table.insert(self.Trash, p47:GetPropertyChangedSignal("Enabled"):Connect(function() -- line: 376
            -- upvalues: p47 (copy), t25 (copy)
            if p47.Enabled then
                t25[p47] = true
                p47.Enabled = false
            end
        end))
    end

    for _, v29 in ipairs({
            Lighting,
            workspace.CurrentCamera
        }) do
        for _, child in ipairs(v29:GetChildren()) do
            if child:IsA("BlurEffect") then
                hold(child)
            end
        end
    end

    table.insert(self.Trash, Lighting.ChildAdded:Connect(function(p48) -- line: 390
        -- upvalues: hold (copy)
        if p48:IsA("BlurEffect") then
            hold(p48)
        end
    end))
end

local function anythingOpen() -- line: 399
    -- upvalues: t3 (copy)
    local Controllers = t3.Controllers
    local v31 = Controllers and Controllers.ThrowCinematic
    local UI = v31 and v31.UI and v31.UI.Manager and v31.UI.Manager.Opened

    if not UI then
        return false
    end

    if #(UI.Frames or {}) > 0 then
        return true
    end

    return #(UI.Windows or {}) > 0
end

function t5:RestoreWorldUI() -- line: 409
    -- upvalues: HideAll (copy), anythingOpen (copy)
    for v32, v33 in pairs(self.HeldBlurs or {}) do
        if v33 and v32.Parent and (v32.Name ~= "Blur" or anythingOpen()) then
            v32.Enabled = true
        end
    end

    self.HeldBlurs = nil
    HideAll.Pop("Cutscene")

    local HiddenGuide = rawget(self, "HiddenGuide")

    if HiddenGuide then
        self.HiddenGuide = nil

        if HiddenGuide.Wanted and HiddenGuide.Gui.Parent then
            HiddenGuide.Gui.Enabled = true
        end
    end

    if self.Controls then
        self.Controls:Enable()
    end
end

function t5:StartCamera() -- line: 429
    -- upvalues: RunService (copy), isBodyVfx (copy)
    local CurrentCamera = workspace.CurrentCamera
    local CurrentCamera2 = CurrentCamera

    self.SavedCamera = {
        Type = CurrentCamera.CameraType,
        Subject = CurrentCamera.CameraSubject,
        Fov = CurrentCamera.FieldOfView
    }
    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    RunService:BindToRenderStep("CutsceneCamera", Enum.RenderPriority.Camera.Value + 10, function(p51) -- line: 438
        -- upvalues: self (copy), CurrentCamera2 (ref), isBodyVfx (copy)
        local v35 = p51 * self.TimeScale

        for i = #self.Steppers, 1, -1 do
            local v36 = self.Steppers[i]
            local ok, result = pcall(v36, p51, v35)

            if not ok then
                warn(string.format("[Cutscene] step error: %s", (tostring(result))))
                table.remove(self.Steppers, i)
            end
        end

        local Character = self.Player.Character

        if Character then
            for _, descendant in ipairs(Character:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    descendant.LocalTransparencyModifier = 1
                elseif isBodyVfx(descendant) and descendant.Enabled then
                    descendant.Enabled = false
                    self.BodyVfxOff[descendant] = true
                end
            end
        end

        local CurrentShot = self.CurrentShot

        if not CurrentShot then
            return
        end

        local v37, v38 = CurrentShot(os.clock() - self.ShotStart, p51)

        self.ShakeAmp = self.ShakeAmp * math.exp(-self.ShakeDecay * p51)

        local ShakeAmp2 = self.ShakeAmp
        local v40 = os.clock() * 14
        local v41 = CFrame.Angles(math.noise(v40, self.Seed, 0) * ShakeAmp2, math.noise(self.Seed, v40, 0) * ShakeAmp2, math.noise(0, self.Seed, v40) * ShakeAmp2 * 0.5)

        CurrentCamera2 = workspace.CurrentCamera
        CurrentCamera2.CameraType = Enum.CameraType.Scriptable
        CurrentCamera2.CFrame = v37 * v41

        local CurrentCamera4 = CurrentCamera2

        if self.FocusPoint then
            CurrentCamera4.Focus = CFrame.new(self.FocusPoint)
        else
            CurrentCamera4.Focus = v37 * CFrame.new(0, 0, -40)
        end

        if v38 then
            CurrentCamera2.FieldOfView = v38
        end
    end)
end

function t5:GlideBack(p53) -- line: 484
    self.GlideTime = math.max(p53, 0.05)
end

function t5:PlaceCharacter(p55) -- line: 488
    local Character = self.Player.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
        return
    end

    Character:PivotTo(p55)
    HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
end

function t5:Glide(p57) -- line: 498
    -- upvalues: RunService (copy), TweenService (copy), Debris (copy)
    local CurrentCamera = workspace.CurrentCamera
    local CFrame, FieldOfView = CurrentCamera.CFrame, CurrentCamera.FieldOfView
    local v42 = if self.SavedCamera then self.SavedCamera.Fov else FieldOfView
    local elapsed = os.clock()
    local CFrame2, v43

    local function stop() -- line: 504
        -- upvalues: RunService (copy)
        RunService:UnbindFromRenderStep("CutsceneGlideFirst")
        RunService:UnbindFromRenderStep("CutsceneGlide")
    end

    RunService:UnbindFromRenderStep("CutsceneGlideFirst")
    RunService:UnbindFromRenderStep("CutsceneGlide")
    RunService:BindToRenderStep("CutsceneGlideFirst", Enum.RenderPriority.First.Value, function() -- line: 509
        -- upvalues: CFrame2 (ref)
        if CFrame2 then
            workspace.CurrentCamera.CFrame = CFrame2
        end
    end)
    RunService:BindToRenderStep("CutsceneGlide", Enum.RenderPriority.Camera.Value + 1, function() -- line: 514
        -- upvalues: p57 (copy), CFrame (copy), FieldOfView (copy), elapsed (copy), CFrame2 (ref), v43 (ref), v42 (copy), RunService (copy), TweenService (copy)
        local CurrentCamera = workspace.CurrentCamera
        local v46 = math.clamp((os.clock() - elapsed) / p57, 0, 1)

        v43 = v43 or CurrentCamera.CameraSubject

        if CurrentCamera.CameraSubject ~= v43 then
            RunService:UnbindFromRenderStep("CutsceneGlideFirst")
            RunService:UnbindFromRenderStep("CutsceneGlide")

            return
        end

        if CurrentCamera.CameraType == Enum.CameraType.Scriptable or v46 >= 1 then
            RunService:UnbindFromRenderStep("CutsceneGlideFirst")
            RunService:UnbindFromRenderStep("CutsceneGlide")

            if CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                CurrentCamera.FieldOfView = v42
            end
        else
            CFrame2 = CurrentCamera.CFrame

            local Value = TweenService:GetValue(v46, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

            CurrentCamera.CFrame = CFrame:Lerp(CFrame2, Value)
            CurrentCamera.FieldOfView = FieldOfView + (v42 - FieldOfView) * Value
        end
    end)

    for _, v47 in ipairs({
            self.GradeFx,
            self.BlurFx
        }) do
        local v48 = table.find(self.Trash, v47)

        if v48 then
            table.remove(self.Trash, v48)
        end

        Debris:AddItem(v47, p57 + 0.1)
    end

    if self.GradeFx then
        local GradeFx = self.GradeFx
        local t26 = {
            Brightness = 0,
            Contrast = 0,
            Saturation = 0,
            TintColor = Color3.new(1, 1, 1)
        }

        TweenService:Create(GradeFx, TweenInfo.new(p57, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t26):Play()

        local BlurFx = self.BlurFx
        local t27 = {
            Size = 0
        }

        TweenService:Create(BlurFx, TweenInfo.new(p57, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t27):Play()
    end

    self.GradeFx = nil
    self.BlurFx = nil
end

function t5:StopCamera() -- line: 550
    -- upvalues: RunService (copy)
    RunService:UnbindFromRenderStep("CutsceneCamera")

    local CurrentCamera = workspace.CurrentCamera
    local SavedCamera = self.SavedCamera

    if SavedCamera and not self.KeepCamera then
        CurrentCamera.FieldOfView = SavedCamera.Fov
        CurrentCamera.CameraSubject = SavedCamera.Subject

        local v49 = if SavedCamera.Type == Enum.CameraType.Scriptable then Enum.CameraType.Custom else SavedCamera.Type

        CurrentCamera.CameraType = v49
    end

    for _, v50 in ipairs({
            self.Player.Character,
            self.Player:FindFirstChildOfClass("Backpack")
        }) do
        if v50 then
            for _, descendant in ipairs(v50:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    descendant.LocalTransparencyModifier = 0
                end
            end
        end
    end

    for v51 in pairs(self.BodyVfxOff) do
        if v51.Parent then
            v51.Enabled = true
        end
    end

    table.clear(self.BodyVfxOff)
end

function t5:HideOthers() -- line: 576
    -- upvalues: Players (copy), ReplicatedStorage (copy), t1 (copy)
    local t28 = {}
    local Rod = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder).Get("Rod")

    for _, v52 in ipairs(Rod and Rod:GetChildren() or {}) do
        t28[v52.Name] = true
    end

    local t29 = {}

    local function hideOne(p60) -- line: 585
        -- upvalues: t29 (copy)
        if p60:IsA("BasePart") or p60:IsA("Decal") then
            if p60.LocalTransparencyModifier ~= 1 then
                t29[p60] = "LocalTransparencyModifier"
                p60.LocalTransparencyModifier = 1
            end
        elseif (p60:IsA("Beam") or p60:IsA("Trail") or p60:IsA("ParticleEmitter") or p60:IsA("BillboardGui") or p60:IsA("Highlight")) and p60.Enabled then
            t29[p60] = "Enabled"
            p60.Enabled = false
        end
    end

    local function hide(p61) -- line: 598
        -- upvalues: hideOne (copy)
        hideOne(p61)

        for _, descendant in ipairs(p61:GetDescendants()) do
            hideOne(descendant)
        end
    end

    for _, descendant in ipairs(workspace:GetDescendants()) do
        if (t1[descendant.Name] or t28[descendant.Name] and (descendant:IsA("Model") or descendant:IsA("Tool"))) and not descendant:IsDescendantOf(self.Folder) then
            hideOne(descendant)

            for _, descendant in ipairs(descendant:GetDescendants()) do
                hideOne(descendant)
            end
        end
    end

    local t30 = {}
    local n1 = 0

    self:OnStep(function() -- line: 612
        -- upvalues: self (copy), hideOne (copy), t30 (copy), n1 (ref), Players (copy)
        local Players2 = Players:GetPlayers()

        for _, player in ipairs(Players2) do
            local Character = player.Character

            if player ~= self.Player and Character and t30[player] ~= Character then
                t30[player] = Character
                hideOne(Character)

                for _, descendant in ipairs(Character:GetDescendants()) do
                    hideOne(descendant)
                end
            end
        end

        n1 = n1 % #Players2 + 1

        local v54 = Players2[n1]

        if v54 and v54 ~= self.Player and v54.Character then
            local Character = v54.Character

            hideOne(Character)

            for _, descendant in ipairs(Character:GetDescendants()) do
                hideOne(descendant)
            end
        end
    end)
    self:Track(function() -- line: 628
        -- upvalues: t29 (copy)
        for v55, v56 in pairs(t29) do
            if v55.Parent then
                if v56 == "Enabled" then
                    v55.Enabled = true
                else
                    v55.LocalTransparencyModifier = 0
                end
            end
        end
    end)
end

function t5.HideViews(p62, p63) -- line: 641
    local t31 = {}

    local function hideOne(p64) -- line: 643
        -- upvalues: t31 (copy)
        if p64:IsA("BasePart") or p64:IsA("Decal") then
            if p64.LocalTransparencyModifier ~= 1 then
                t31[p64] = "LocalTransparencyModifier"
                p64.LocalTransparencyModifier = 1
            end
        elseif (p64:IsA("Beam") or p64:IsA("Trail") or p64:IsA("ParticleEmitter") or p64:IsA("BillboardGui") or p64:IsA("Highlight")) and p64.Enabled then
            t31[p64] = "Enabled"
            p64.Enabled = false
        end
    end

    p62:OnStep(function() -- line: 656
        -- upvalues: p63 (copy), hideOne (copy)
        for _, v57 in ipairs(p63) do
            local v58 = workspace:FindFirstChild(v57)

            if v58 then
                for _, descendant in ipairs(v58:GetDescendants()) do
                    hideOne(descendant)
                end
            end
        end
    end)
    p62:Track(function() -- line: 666
        -- upvalues: t31 (copy)
        for v59, v60 in pairs(t31) do
            if v59.Parent then
                if v60 == "Enabled" then
                    v59.Enabled = true
                else
                    v59.LocalTransparencyModifier = 0
                end
            end
        end
    end)
end

function t5.HoldDaylight(p65) -- line: 679
    -- upvalues: t3 (copy)
    local Controllers = t3.Controllers
    local v61 = Controllers and Controllers.Map

    if not v61 then
        return
    end

    local DayNight = rawget(v61, "DayNight")
    local LightingDirector = rawget(v61, "LightingDirector")
    local MutationEvent = rawget(v61, "MutationEvent")

    local function hold(p66) -- line: 688
        -- upvalues: DayNight (copy), LightingDirector (copy), MutationEvent (copy)
        if DayNight then
            DayNight:SetForcedDay(p66, "Cutscene")
        end

        if LightingDirector then
            if p66 then
                LightingDirector:Set("Cutscene", LightingDirector.Priority.Cutscene, LightingDirector:BaseCopy(), 0)
            else
                LightingDirector:Clear("Cutscene", 0)
            end
        end

        if MutationEvent then
            MutationEvent.SkySuppressed = p66
            MutationEvent:RefreshSky()
        end
    end

    if DayNight then
        DayNight:SetForcedDay(true, "Cutscene")
    end

    if LightingDirector then
        LightingDirector:Set("Cutscene", LightingDirector.Priority.Cutscene, LightingDirector:BaseCopy(), 0)
    end

    if MutationEvent then
        MutationEvent.SkySuppressed = true
        MutationEvent:RefreshSky()
    end

    p65:Track(function() -- line: 705
        -- upvalues: DayNight (copy), LightingDirector (copy), MutationEvent (copy)
        if DayNight then
            DayNight:SetForcedDay(false, "Cutscene")
        end

        if LightingDirector then
            LightingDirector:Clear("Cutscene", 0)
        end

        if MutationEvent then
            MutationEvent.SkySuppressed = false
            MutationEvent:RefreshSky()
        end
    end)
end

function t5.HoldWeather(p67) -- line: 710
    -- upvalues: ReplicatedStorage (copy), t3 (copy)
    local Controllers = t3.Controllers
    local v62 = Controllers and Controllers.Map

    if not v62 then
        return
    end

    local MutationEvent = rawget(v62, "MutationEvent")
    local Ambience = rawget(v62, "Ambience")
    local EventStage = rawget(v62, "EventStage")

    if MutationEvent then
        MutationEvent.AmbienceHeld = true
    end

    if Ambience then
        Ambience.WeatherHeld = true
    end

    local EventStage2 = EventStage

    if EventStage then
        EventStage = rawget(EventStage, "Folder")
        EventStage2 = EventStage
    end

    if typeof(EventStage) ~= "Instance" or EventStage.Parent ~= workspace then
        EventStage2 = nil
    else
        EventStage.Parent = ReplicatedStorage
    end

    p67:Track(function() -- line: 731
        -- upvalues: MutationEvent (copy), Ambience (copy), EventStage2 (ref), ReplicatedStorage (copy)
        if MutationEvent then
            MutationEvent.AmbienceHeld = false
        end

        if Ambience then
            Ambience.WeatherHeld = false
        end

        if EventStage2 and EventStage2.Parent == ReplicatedStorage then
            EventStage2.Parent = workspace
        end
    end)
end

function t5.Light(_, p69, p70) -- line: 744
    -- upvalues: t3 (copy)
    local Controllers = t3.Controllers
    local v63 = Controllers and Controllers.Map
    local v64 = v63 and rawget(v63, "LightingDirector")

    if not v64 then
        return
    end

    local v65 = v64:BaseCopy()

    for v66, v67 in pairs(p69 or {}) do
        v65[v66] = v65[v66] or {}

        for v68, v69 in pairs(v67) do
            v65[v66][v68] = v69
        end
    end

    v64:Set("Cutscene", v64.Priority.Cutscene, v65, p70 or 0)
end

function t5:Sky(p72) -- line: 761
    -- upvalues: t3 (copy)
    local Controllers = t3.Controllers
    local v70 = Controllers and Controllers.Map
    local v71 = v70 and rawget(v70, "DayNight")

    if not (v71 and v71.SetSceneSky) then
        return
    end

    v71:SetSceneSky(p72)

    if p72 and not self.HoldingSky then
        self.HoldingSky = true
        self:Track(function() -- line: 771
            -- upvalues: v71 (copy)
            v71:SetSceneSky(nil)
        end)
    end
end

function t5:Atmosphere(p74, p75) -- line: 777
    -- upvalues: TweenService (copy), t3 (copy)
    local Controllers = t3.Controllers
    local v72 = Controllers and Controllers.Map
    local v73 = v72 and rawget(v72, "MutationEvent")
    local AtmosphereFx = self.AtmosphereFx

    if p74 then
        local Atmosphere

        if AtmosphereFx then
            Atmosphere = AtmosphereFx
        else
            Atmosphere = Instance.new("Atmosphere")
            Atmosphere.Name = "CutsceneAtmosphere"
            Atmosphere.Density = 0
            Atmosphere.Haze = 0
            Atmosphere.Glare = 0
            Atmosphere.Parent = game:GetService("Lighting")
            self.AtmosphereFx = Atmosphere
            table.insert(self.Trash, Atmosphere)

            if v73 and not self.HeldAtmosphere then
                self.HeldAtmosphere = true
                v73.AtmosphereHeld = true
                self:Track(function() -- line: 807
                    -- upvalues: v73 (copy)
                    v73.AtmosphereHeld = false
                end)
            end
        end

        if self.AtmosphereTween then
            self.AtmosphereTween:Cancel()
            self.AtmosphereTween = nil
        end

        if (p75 or 0) > 0 then
            local Quad = Enum.EasingStyle.Quad
            local Out = Enum.EasingDirection.Out
            local tween = TweenService:Create(Atmosphere, TweenInfo.new(p75, Quad or Enum.EasingStyle.Sine, Out or Enum.EasingDirection.InOut), p74)

            tween:Play()
            self.AtmosphereTween = tween
        else
            for v75, v76 in pairs(p74) do
                Atmosphere[v75] = v76
            end
        end
    elseif AtmosphereFx then
        self.AtmosphereFx = nil

        if (p75 or 0) > 0 then
            local t32 = {
                Density = 0,
                Haze = 0,
                Glare = 0
            }
            local tween = TweenService:Create(AtmosphereFx, TweenInfo.new(p75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t32)

            tween:Play()
            tween.Completed:Once(function() -- line: 786
                -- upvalues: AtmosphereFx (copy)
                AtmosphereFx:Destroy()
            end)
        else
            AtmosphereFx:Destroy()
        end
    end
end

function t5:Subtitle(p77, p78) -- line: 825
    -- upvalues: TweenService (copy), Debris (copy)
    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "Subtitle"
    TextLabel.BackgroundTransparency = 1
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.fromScale(0.5, 0.945)
    TextLabel.Size = UDim2.fromScale(0.86, 0.0528)
    TextLabel.Font = Enum.Font.FredokaOne
    TextLabel.TextScaled = true
    TextLabel.Text = p77
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextTransparency = 1
    TextLabel.ZIndex = 8
    TextLabel.Parent = self.Gui

    local UIStroke = Instance.new("UIStroke")

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Thickness = 0.03
    UIStroke.Color = Color3.fromRGB(8, 8, 12)
    UIStroke.Transparency = 1
    UIStroke.Parent = TextLabel

    local t33 = {
        TextTransparency = 0
    }

    TweenService:Create(TextLabel, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t33):Play()

    local t34 = {
        Transparency = 0.2
    }

    TweenService:Create(UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t34):Play()
    task.delay(p78, function() -- line: 848
        -- upvalues: TextLabel (copy), UIStroke (copy), TweenService (copy), Debris (copy)
        if TextLabel.Parent then
            local t35 = {
                TextTransparency = 1
            }

            TweenService:Create(TextLabel, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t35):Play()

            local t36 = {
                Transparency = 1
            }

            TweenService:Create(UIStroke, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t36):Play()
            Debris:AddItem(TextLabel, 0.4)
        end
    end)

    return TextLabel
end

function t5:Sound(p80, p81, p82) -- line: 858
    -- upvalues: SoundService (copy), Debris (copy)
    local v77 = SoundService:FindFirstChild(p80, true)

    if v77 and v77:IsA("Sound") then
        local clone = v77:Clone()

        clone.Looped = false
        clone.PlaybackSpeed = p81 or 1

        if p82 then
            clone.Volume = p82
        end

        if self.Muffled then
            self:MuffleSound(clone, true)
        end

        clone.Parent = SoundService
        clone:Play()
        Debris:AddItem(clone, (if clone.TimeLength > 0 then clone.TimeLength / clone.PlaybackSpeed else 10) + 1)

        return clone
    end

    warn(string.format("[Cutscene] sound %s not found", p80))

    return nil
end

function t5:Loop(p84, p85, p86, p87) -- line: 880
    -- upvalues: SoundService (copy)
    local v79 = SoundService:FindFirstChild(p84, true)

    if v79 and v79:IsA("Sound") then
        local clone = v79:Clone()

        clone.Looped = true
        clone.PlaybackSpeed = p86 or 1
        clone.Volume = p85 or v79.Volume

        if self.Muffled then
            self:MuffleSound(clone, true)
        end

        clone.Parent = SoundService
        clone.TimePosition = p87 or 0
        clone:Play()
        self.Loops = self.Loops or {}
        table.insert(self.Loops, clone)
        table.insert(self.Trash, clone)

        return clone
    end

    warn(string.format("[Cutscene] sound %s not found", p84))

    return nil
end

function t5.FadeSound(_, p89, p90, p91, p92) -- line: 902
    -- upvalues: TweenService (copy)
    if p89 and p89.Parent then
        local v80 = math.max(p91, 0.01)
        local t37 = {
            Volume = p90
        }
        local Quad = Enum.EasingStyle.Quad
        local Out = Enum.EasingDirection.Out
        local tween = TweenService:Create(p89, TweenInfo.new(v80, Quad or Enum.EasingStyle.Sine, Out or Enum.EasingDirection.InOut), t37)

        tween:Play()

        if p92 then
            tween.Completed:Once(function() -- line: 908
                -- upvalues: p89 (copy)
                p89:Stop()
            end)
        end
    end
end

function t5.MuffleSound(_, p94, p95) -- line: 914
    -- upvalues: t2 (copy)
    local CutsceneMuffle = p94:FindFirstChild("CutsceneMuffle")

    if not p95 or CutsceneMuffle then
        if not p95 and CutsceneMuffle then
            CutsceneMuffle:Destroy()
        end
    else
        local EqualizerSoundEffect = Instance.new("EqualizerSoundEffect")

        EqualizerSoundEffect.Name = "CutsceneMuffle"

        for v82, v83 in pairs(t2) do
            EqualizerSoundEffect[v82] = v83
        end

        EqualizerSoundEffect.Parent = p94
    end
end

function t5:Muffle(p97) -- line: 928
    self.Muffled = p97

    for _, v84 in ipairs(self.Loops or {}) do
        if v84.Parent then
            self:MuffleSound(v84, p97)
        end
    end
end

function t5:Anchor(p99, p100) -- line: 937
    -- upvalues: Debris (copy)
    local Part = Instance.new("Part")

    Part.Name = "FX"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.CFrame = CFrame.new(p99)
    Part.Parent = self.Folder

    if p100 then
        Debris:AddItem(Part, p100)
    end

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    return Attachment
end

function t5:Emitter(p102, p103) -- line: 957
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Enabled = false

    for v85, v86 in pairs(p103) do
        ParticleEmitter[v85] = v86
    end

    ParticleEmitter.TimeScale = self.TimeScale
    ParticleEmitter.Parent = p102
    table.insert(self.Emitters, ParticleEmitter)

    return ParticleEmitter
end

function t5.LoadAnim(_, p105, p106) -- line: 969
    -- upvalues: ReplicatedStorage (copy)
    local v87 = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder).Get("Animations", 0)
    local v88 = v87 and v87:FindFirstChild(p106)

    if not (v88 and v88:IsA("Animation")) then
        v88 = Instance.new("Animation")
        v88.AnimationId = p106
    end

    local LoadAnimation = p105.LoadAnimation
    local ok, result = pcall(LoadAnimation, p105, v88)

    if ok then
        return result
    end

    warn(string.format("[Cutscene] could not load %s: %s", p106, (tostring(result))))

    return nil
end

function t5:Play(p108, p109, p110, p111, p112) -- line: 985
    if not p108 then
        return nil
    end

    p108.Looped = p111 == true
    p108.Priority = p112 or Enum.AnimationPriority.Action
    p108:Play(p109 or 0.15)
    self.Tracks[p108] = p110 or 1
    p108:AdjustSpeed((p110 or 1) * self.TimeScale)

    return p108
end

function t5:CloneRig(p114, p115) -- line: 997
    -- upvalues: isBodyVfx (copy), t5 (copy)
    local Character = (p115 or self.Player).Character

    if Character then
        local Archivable = Character.Archivable

        Character.Archivable = true

        local clone = Character:Clone()

        Character.Archivable = Archivable

        if clone then
            for _, descendant in ipairs(clone:GetDescendants()) do
                if descendant:IsA("LuaSourceContainer")
                    or descendant:IsA("Tool")
                    or descendant:IsA("ForceField")
                    or descendant:IsA("BillboardGui")
                    or descendant:IsA("Weld") and descendant.Name == "RightGrip"
                    or descendant.Parent and isBodyVfx(descendant) then
                    descendant:Destroy()
                end
            end

            local Humanoid = clone:FindFirstChildOfClass("Humanoid")
            local HumanoidRootPart = clone:FindFirstChild("HumanoidRootPart")

            if Humanoid and HumanoidRootPart then
                Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
                Humanoid.EvaluateStateMachine = false

                local v89 = Humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator", Humanoid)

                for _, v90 in ipairs(v89:GetPlayingAnimationTracks()) do
                    v90:Stop(0)
                end

                for _, descendant in ipairs(clone:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.CanCollide = false
                        descendant.CanQuery = false
                        descendant.CanTouch = false
                        descendant.LocalTransparencyModifier = 0
                    end
                end

                HumanoidRootPart.Anchored = true
                clone.PrimaryPart = HumanoidRootPart
                clone.Name = "CutsceneRig"

                local v91 = Humanoid.RigType == Enum.HumanoidRigType.R15

                clone:PivotTo(p114 + Vector3.new(0, if v91 then Humanoid.HipHeight + HumanoidRootPart.Size.Y / 2 else 3, 0))
                clone.Parent = self.Folder

                local Head = clone:FindFirstChild("Head")
                local UpperTorso = clone:FindFirstChild("UpperTorso")

                self:Play(self:LoadAnim(v89, v91 and "rbxassetid://507766388" or "rbxassetid://180435571"), 0, 1, true, Enum.AnimationPriority.Core)

                return {
                    Model = clone,
                    Humanoid = Humanoid,
                    Animator = v89,
                    Root = HumanoidRootPart,
                    Head = Head,
                    Neck = t5.Joint(Head and Head:FindFirstChild("Neck") or clone:FindFirstChild("Neck", true)),
                    Waist = t5.Joint(UpperTorso and UpperTorso:FindFirstChild("Waist")),
                    IsR15 = v91
                }
            end

            clone:Destroy()
        end
    end

    return nil
end

function t5:Joint() -- line: 1069
    if not self then
        return nil
    end

    if self:IsA("Motor6D") then
        return {
            Property = "C0",
            Target = self,
            Rest = self.C0,
            Rotated = self.Name == "Neck" and self.Parent ~= nil and self.Parent.Name == "Torso"
        }
    end

    return if self:IsA("AnimationConstraint") and self.Attachment0 then {
        Property = "CFrame",
        Rotated = false,
        Target = self.Attachment0,
        Rest = self.Attachment0.CFrame
    } else nil
end

function t5.Pose(_, p118, p119, p120, p121, p122, p123) -- line: 1082
    -- upvalues: TweenService (copy)
    if not p118 then
        return
    end

    local v93 = if p118.Rotated then CFrame.Angles(-p119, p121, p120) else CFrame.Angles(p119, p120, p121)
    local Target = p118.Target
    local t40 = {
        [p118.Property] = p118.Rest * v93
    }

    p123 = p123 or Enum.EasingStyle.Sine

    local InOut = Enum.EasingDirection.InOut

    TweenService:Create(Target, TweenInfo.new(p122, p123 or Enum.EasingStyle.Sine, InOut or Enum.EasingDirection.InOut), t40):Play()
end

function t5:AttachRod(p125, p126) -- line: 1090
    local function isRod(p127) -- line: 1091
        return p127:IsA("Tool") and p127:FindFirstChild("RodAttachment", true) ~= nil
    end

    local child

    for _, v95 in ipairs({
            self.Player.Character,
            self.Player:FindFirstChildOfClass("Backpack")
        }) do
        if v95 and not child then
            for _, child2 in ipairs(v95:GetChildren()) do
                if isRod(child2) then
                    child = child2
                    break
                end
            end
        end
    end

    local v96 = child or p126

    if v96 then
        local Archivable = v96.Archivable

        v96.Archivable = true

        local clone = v96:Clone()

        v96.Archivable = Archivable

        local Grip = clone.Grip
        local Model = Instance.new("Model")

        Model.Name = "CutsceneRod"

        for _, child in ipairs(clone:GetChildren()) do
            child.Parent = Model
        end

        clone:Destroy()

        for _, descendant in ipairs(Model:GetDescendants()) do
            if descendant:IsA("LuaSourceContainer") or descendant:IsA("BillboardGui") then
                descendant:Destroy()
            elseif descendant:IsA("BasePart") then
                descendant.Anchored = false
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
                descendant.Massless = true
                descendant.LocalTransparencyModifier = 0
            end
        end

        local Handle = Model:FindFirstChild("Handle")
        local v97 = p125.Model:FindFirstChild("RightHand") or p125.Model:FindFirstChild("Right Arm")

        if Handle and v97 then
            local RightGripAttachment = v97:FindFirstChild("RightGripAttachment")
            local Weld = Instance.new("Weld")

            Weld.Name = "RightGrip"
            Weld.Part0 = v97
            Weld.Part1 = Handle

            if RightGripAttachment then
                Weld.C0 = RightGripAttachment.CFrame
            else
                Weld.C0 = CFrame.new(0, -1, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)
            end

            Weld.C1 = Grip
            Weld.Parent = v97
            Model.Parent = p125.Model

            return Model, Model:FindFirstChild("RodAttachment", true)
        end

        Model:Destroy()
    end

    return nil, nil
end

function t5:Cleanup(p129) -- line: 1154
    self.Steppers = {}
    self:StopCamera()

    for i = #self.Trash, 1, -1 do
        local v98 = self.Trash[i]

        if typeof(v98) == "Instance" then
            v98:Destroy()
        elseif typeof(v98) == "RBXScriptConnection" then
            v98:Disconnect()
        elseif type(v98) == "function" then
            pcall(v98)
        end
    end

    self.Trash = {}

    if not p129 then
        self:RestoreWorldUI()
    end
end

function t3.Play(p130, p131, p132) -- line: 1173
    -- upvalues: RunService (copy), Debris (copy), t3 (copy), t5 (copy)
    if t3.Playing then
        return false
    end

    local v99 = p130:FindFirstChild(p131)

    if v99 and v99:IsA("ModuleScript") then
        t3.Playing = true
        t3.LastSkipped = false

        local v100 = t5.new()

        local function v101() -- line: 1186
            -- upvalues: p132 (copy), v99 (copy), v100 (copy)
            local v102 = require(v99)

            v100:BuildGui()
            v100:HideWorldUI()
            v100:Grade()
            v100:StartCamera()
            v100:CloseInterfaces()
            v100:ClearBlur()
            v102(v100, p132)
        end

        local ok, result = pcall(v101)

        if not ok then
            warn(string.format("[Cutscene] %s failed: %s", p131, (tostring(result))))
        end

        t3.LastSkipped = v100.Skipped == true

        local GlideTime = if ok then v100.GlideTime else nil

        if GlideTime then
            local Glide = v100.Glide
            local ok, result = pcall(Glide, v100, GlideTime)

            if not ok then
                warn(string.format("[Cutscene] %s glide failed: %s", p131, (tostring(result))))
                RunService:UnbindFromRenderStep("CutsceneGlideFirst")
                GlideTime = nil
                RunService:UnbindFromRenderStep("CutsceneGlide")
            end
        end

        v100:Cleanup(GlideTime ~= nil)

        local Gui = v100.Gui

        if Gui then
            local v103 = if GlideTime then GlideTime * 0.8 else 0.6

            v100:Letterbox(false, v103)
            v100:Fade(1, 0.7)
            Debris:AddItem(Gui, math.max(v103, 0.7) + 0.1)
        end

        if GlideTime then
            task.delay(GlideTime * 0.7, function() -- line: 1220
                -- upvalues: v100 (copy)
                v100:RestoreWorldUI()
            end)
            task.delay(GlideTime, function() -- line: 1223
                -- upvalues: t3 (copy)
                t3.Playing = false
            end)
        else
            t3.Playing = false
        end

        return ok
    end

    warn(string.format("[Cutscene] no scene named %s", p131))

    return false
end

return t3
