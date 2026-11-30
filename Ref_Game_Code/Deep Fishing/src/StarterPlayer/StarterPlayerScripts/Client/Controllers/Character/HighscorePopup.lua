-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local StrokeSize = require(game:GetService("ReplicatedStorage").Shared.Utils.Text.StrokeSize)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")
local t1 = {}
local v1 = Color3.fromRGB(255, 200, 60)
local v2 = Color3.fromRGB(255, 150, 30)
local v3 = Color3.fromRGB(60, 40, 10)
local v4 = Color3.fromRGB(20, 20, 20)
local v5 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 70, 70)),
    ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 170, 40)),
    ColorSequenceKeypoint.new(0.33, Color3.fromRGB(255, 240, 70)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(80, 235, 90)),
    ColorSequenceKeypoint.new(0.67, Color3.fromRGB(70, 190, 255)),
    ColorSequenceKeypoint.new(0.83, Color3.fromRGB(190, 110, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 70, 70))
})

local function impactBurst(p1) -- line: 43
    -- upvalues: TweenService (copy), Debris (copy), v1 (copy), v2 (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, 3, 0)
    Attachment.Parent = p1

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxassetid://99582998515060"
    ParticleEmitter.Color = ColorSequence.new(v1, v2)
    ParticleEmitter.LightEmission = 0.7
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Lifetime = NumberRange.new(0.35, 0.6)
    ParticleEmitter.Speed = NumberRange.new(9, 16)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Acceleration = Vector3.new(0, -24, 0)
    ParticleEmitter.Rate = 0
    ParticleEmitter.Rotation = NumberRange.new(0, 90)
    ParticleEmitter.RotSpeed = NumberRange.new(-240, 240)
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.55),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.Parent = Attachment
    ParticleEmitter:Emit(24)

    local Part = Instance.new("Part")

    Part.Name = "HighscorePulse"
    Part.Shape = Enum.PartType.Ball
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.Neon
    Part.Color = v1
    Part.Transparency = 0.4
    Part.Size = Vector3.new(0.6, 0.6, 0.6)
    Part.CFrame = CFrame.new(p1.Position + Vector3.new(0, 3, 0))
    Part.Parent = workspace
    TweenService:Create(Part, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = Vector3.new(7, 7, 7),
        Transparency = 1
    }):Play()
    Debris:AddItem(Attachment, 1)
    Debris:AddItem(Part, 0.5)
end

local function labelStroke(p2) -- line: 92
    return p2:FindFirstChildOfClass("UIStroke")
end

local function styleLabel(p3, p4, p5, p6) -- line: 96
    -- upvalues: StrokeSize (copy), v1 (copy), v3 (copy)
    p3.BackgroundTransparency = 1
    p3.Font = Enum.Font.FredokaOne
    p3.TextSize = p4
    p3.TextScaled = false
    p3.TextColor3 = p5 or v1
    p3.TextStrokeTransparency = 1

    local UIStroke = Instance.new("UIStroke")

    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Color = p6 or v3
    UIStroke.Transparency = 0.1

    local v6 = 4.5 / p4

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke:SetAttribute("StrokeDesignThickness", v6)
    UIStroke.Thickness = v6 * StrokeSize.BillboardFactor()
    UIStroke.Parent = p3
end

local function buildReel(p7, p8, p9) -- line: 117
    -- upvalues: v4 (copy), styleLabel (copy)
    local Frame = Instance.new("Frame")

    Frame.BackgroundTransparency = 1
    Frame.ClipsDescendants = true
    Frame.Size = UDim2.fromOffset(28, 52)
    Frame.LayoutOrder = p8

    local UIScale = Instance.new("UIScale")

    UIScale.Parent = Frame

    local TextLabel = Instance.new("TextLabel")

    styleLabel(TextLabel, 46, Color3.new(1, 1, 1), v4)
    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.Position = UDim2.fromScale(0, 0)
    TextLabel.Text = tostring(math.random(0, 9))
    TextLabel.TextTransparency = 0.4

    local UIStroke = TextLabel:FindFirstChildOfClass("UIStroke")

    if UIStroke then
        UIStroke.Transparency = 0.6
    end

    TextLabel.Parent = Frame

    local clone = TextLabel:Clone()

    clone.Position = UDim2.fromScale(0, -1)
    clone.Parent = Frame
    Frame.Parent = p7

    return {
        LockNow = false,
        Clip = Frame,
        Scale = UIScale,
        Current = TextLabel,
        Incoming = clone,
        Final = p9
    }
end

local function easeOutBack(p10) -- line: 154
    local v7 = p10 - 1

    return v7 * 2.70158 * v7 * v7 + 1 + v7 * 1.70158 * v7
end

local function placeReel(p11, p12) -- line: 161
    p11.Current.Position = UDim2.fromScale(0, p12)
    p11.Incoming.Position = UDim2.fromScale(0, p12 - 1)
end

function t1.Show(p13, p14, p15) -- line: 166
    -- upvalues: Players (copy), TweenService (copy), Debris (copy), RunService (copy), v1 (copy), v3 (copy), v4 (copy), v5 (copy), impactBurst (copy), styleLabel (copy), buildReel (copy)
    local Character = p14.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
        return
    end

    local v8 = HumanoidRootPart:FindFirstChild("LevelUpText") or HumanoidRootPart:FindFirstChild("RareCatchText")

    if v8 then
        task.spawn(function() -- line: 175
            -- upvalues: p13 (copy), p14 (copy), p15 (copy), v8 (copy)
            local v9 = os.clock() + 8

            while os.clock() < v9 and v8.Parent do
                task.wait(0.25)
            end

            p13:Show(p14, p15)
        end)
    else
        local HighscoreText = HumanoidRootPart:FindFirstChild("HighscoreText")

        if HighscoreText then
            HighscoreText:Destroy()
        end

        local v10 = p14 == Players.LocalPlayer
        local v13 = tostring((math.floor(p15 + 0.5))):split("")
        local BillboardGui = Instance.new("BillboardGui")

        BillboardGui.Name = "HighscoreText"
        BillboardGui.Size = UDim2.fromOffset(560, 120)
        BillboardGui.StudsOffset = Vector3.new(0, 0, 0)
        BillboardGui.AlwaysOnTop = true
        BillboardGui.LightInfluence = 0
        BillboardGui.MaxDistance = 250
        BillboardGui.Adornee = HumanoidRootPart
        BillboardGui.Parent = HumanoidRootPart

        local Frame = Instance.new("Frame")

        Frame.BackgroundTransparency = 1
        Frame.Size = UDim2.fromScale(1, 1)
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.Position = UDim2.fromScale(0.5, 0.5)
        Frame.Parent = BillboardGui

        local UIScale = Instance.new("UIScale")

        UIScale.Parent = Frame

        local Frame2 = Instance.new("Frame")

        Frame2.BackgroundTransparency = 1
        Frame2.Size = UDim2.fromScale(1, 1)
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame2.Position = UDim2.fromScale(0.5, 0.5)
        Frame2.Parent = Frame

        local UIListLayout = Instance.new("UIListLayout")

        UIListLayout.FillDirection = Enum.FillDirection.Vertical
        UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Parent = Frame2

        local UIScale2 = Instance.new("UIScale")

        UIScale2.Parent = Frame2

        local TextLabel = Instance.new("TextLabel")

        styleLabel(TextLabel, 50, Color3.new(1, 1, 1), v3)
        TextLabel.Text = "New Highscore!"
        TextLabel.AutomaticSize = Enum.AutomaticSize.XY
        TextLabel.Size = UDim2.fromOffset(0, 54)
        TextLabel.LayoutOrder = 1
        TextLabel.Parent = Frame2

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Color = v5
        UIGradient.Parent = TextLabel

        local Frame3 = Instance.new("Frame")

        Frame3.BackgroundTransparency = 1
        Frame3.AutomaticSize = Enum.AutomaticSize.X
        Frame3.Size = UDim2.fromOffset(0, 52)
        Frame3.LayoutOrder = 2
        Frame3.Parent = Frame2

        local UIListLayout2 = Instance.new("UIListLayout")

        UIListLayout2.FillDirection = Enum.FillDirection.Horizontal
        UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout2.Parent = Frame3

        local TextLabel2 = Instance.new("TextLabel")

        styleLabel(TextLabel2, 46, Color3.new(1, 1, 1), v4)
        TextLabel2.Text = "("
        TextLabel2.AutomaticSize = Enum.AutomaticSize.X
        TextLabel2.Size = UDim2.fromOffset(0, 52)
        TextLabel2.LayoutOrder = 1
        TextLabel2.Parent = Frame3

        local t2 = {}

        for v14, v15 in ipairs(v13) do
            t2[v14] = buildReel(Frame3, 1 + v14, v15)
        end

        local TextLabel3 = Instance.new("TextLabel")

        styleLabel(TextLabel3, 46, Color3.new(1, 1, 1), v4)
        TextLabel3.Text = " Meters)"
        TextLabel3.AutomaticSize = Enum.AutomaticSize.X
        TextLabel3.Size = UDim2.fromOffset(0, 52)
        TextLabel3.LayoutOrder = 90
        TextLabel3.Parent = Frame3

        local t3 = {}

        p13.Token = t3

        local function alive() -- line: 275
            -- upvalues: p13 (copy), BillboardGui (copy), t3 (copy)
            if p13.Token == t3 then
                return BillboardGui.Parent ~= nil
            end

            return false
        end

        UIScale2.Scale = 0.3
        TweenService:Create(UIScale2, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play()

        local function fitToDistance() -- line: 284
            -- upvalues: HumanoidRootPart (copy), UIScale (copy)
            local CurrentCamera = workspace.CurrentCamera

            if not CurrentCamera then
                return
            end

            UIScale.Scale = math.clamp(20 / math.max((CurrentCamera.CFrame.Position - HumanoidRootPart.Position).Magnitude, 1), 0.3, 1.1)
        end

        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            UIScale.Scale = math.clamp(20 / math.max((CurrentCamera.CFrame.Position - HumanoidRootPart.Position).Magnitude, 1), 0.3, 1.1)
        end

        task.spawn(function() -- line: 292
            -- upvalues: p13 (copy), HumanoidRootPart (copy), BillboardGui (copy), UIScale (copy), t3 (copy), RunService (copy)
            while p13.Token == t3 and BillboardGui.Parent ~= nil do
                RunService.RenderStepped:Wait()

                if p13.Token == t3 and BillboardGui.Parent ~= nil and HumanoidRootPart.Parent then
                    local CurrentCamera = workspace.CurrentCamera

                    if CurrentCamera then
                        UIScale.Scale = math.clamp(20 / math.max((CurrentCamera.CFrame.Position - HumanoidRootPart.Position).Magnitude, 1), 0.3, 1.1)
                    end
                end
            end
        end)

        for v19, v20 in ipairs(t2) do
            task.delay(0.9 + (v19 - 1) * 0.22, function() -- line: 302
                -- upvalues: v20 (copy)
                v20.LockNow = true
            end)
            task.spawn(function() -- line: 305
                -- upvalues: p13 (copy), BillboardGui (copy), t3 (copy), v20 (copy), v10 (copy), TweenService (copy), RunService (copy)
                local v21 = math.random(0, 9)

                v20.Incoming.Text = tostring(v21)

                local n1 = 0

                while p13.Token == t3 and BillboardGui.Parent ~= nil and not v20.LockNow do
                    n1 += RunService.RenderStepped:Wait() / 0.055

                    while n1 >= 1 do
                        n1 -= 1
                        v21 = (v21 + 1) % 10
                        v20.Current.Text = v20.Incoming.Text
                        v20.Incoming.Text = tostring(v21)
                    end

                    v20.Current.Position = UDim2.fromScale(0, n1)
                    v20.Incoming.Position = UDim2.fromScale(0, n1 - 1)
                end

                if p13.Token ~= t3 or BillboardGui.Parent == nil then
                    return
                end

                v20.Incoming.Text = v20.Final

                local elapsed = os.clock()

                while p13.Token == t3 and BillboardGui.Parent ~= nil do
                    local v23 = math.clamp((os.clock() - elapsed) / 0.18, 0, 1)
                    local v24 = 1 - n1
                    local v25 = v23 - 1
                    local v26 = n1 + v24 * (v25 * 2.70158 * v25 * v25 + 1 + v25 * 1.70158 * v25)

                    v20.Current.Position = UDim2.fromScale(0, v26)
                    v20.Incoming.Position = UDim2.fromScale(0, v26 - 1)

                    if v23 >= 1 then
                        break
                    end

                    RunService.RenderStepped:Wait()
                end

                if p13.Token ~= t3 or BillboardGui.Parent == nil then
                    return
                end

                local Incoming, Current = v20.Incoming, v20.Current

                v20.Current = Incoming
                v20.Incoming = Current
                v20.Current.Position = UDim2.fromScale(0, 0)
                v20.Incoming.Position = UDim2.fromScale(0, -1)
                v20.Current.TextTransparency = 0

                local UIStroke = v20.Current:FindFirstChildOfClass("UIStroke")

                if UIStroke then
                    UIStroke.Transparency = 0.1
                end

                v20.Scale.Scale = 1.35
                TweenService:Create(v20.Scale, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Scale = 1
                }):Play()

                if v10 then
                    p13.Modules.Sound.Play("Tick")
                end
            end)
        end

        local v27 = (#t2 - 1) * 0.22 + 0.9 + 0.18 + 0.05

        task.delay(v27, function() -- line: 355
            -- upvalues: p13 (copy), HumanoidRootPart (copy), BillboardGui (copy), UIScale2 (copy), Frame3 (copy), t3 (copy), v10 (copy), TweenService (copy), v1 (copy), impactBurst (copy)
            if p13.Token == t3 and BillboardGui.Parent ~= nil then
                impactBurst(HumanoidRootPart)
                UIScale2.Scale = 1.22
                TweenService:Create(UIScale2, TweenInfo.new(0.3, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
                    Scale = 1
                }):Play()

                local v28 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, true)

                for _, descendant in ipairs(Frame3:GetDescendants()) do
                    if descendant:IsA("TextLabel") then
                        TweenService:Create(descendant, v28, {
                            TextColor3 = v1
                        }):Play()
                    end
                end

                if v10 then
                    p13.Modules.Sound.Play("BrightPrice")
                end
            end
        end)
        task.delay(v27 + 1, function() -- line: 375
            -- upvalues: p13 (copy), BillboardGui (copy), Frame2 (copy), UIScale2 (copy), t3 (copy), TweenService (copy)
            if p13.Token == t3 and BillboardGui.Parent ~= nil then
                local v29 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

                TweenService:Create(BillboardGui, v29, {
                    StudsOffset = Vector3.new(0, 3, 0)
                }):Play()
                TweenService:Create(UIScale2, v29, {
                    Scale = 1.15
                }):Play()

                for _, descendant in ipairs(Frame2:GetDescendants()) do
                    if descendant:IsA("TextLabel") then
                        TweenService:Create(descendant, v29, {
                            TextTransparency = 1
                        }):Play()
                    elseif descendant:IsA("UIStroke") then
                        TweenService:Create(descendant, v29, {
                            Transparency = 1
                        }):Play()
                    end
                end
            end
        end)
        Debris:AddItem(BillboardGui, v27 + 1 + 0.5 + 0.2)
    end
end

function t1.Init(p16) -- line: 393
    -- upvalues: Players (copy)
    p16.Events.Client("ThrowRecord"):Connect(function(p17, p18) -- line: 394
        -- upvalues: p16 (copy), Players (copy)
        if typeof(p17) == "Instance" and p17:IsA("Player") and type(p18) == "number" and (p17 ~= Players.LocalPlayer or not p16.Config.MomentsConfig.InCalmTutorial(p16.PlayerData:Get())) then
            p16:Show(p17, p18)
        end
    end)
end

return t1
