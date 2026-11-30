-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local StrokeSize = require(game:GetService("ReplicatedStorage").Shared.Utils.Text.StrokeSize)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")
local t1 = {}
local v1 = Color3.fromRGB(120, 235, 120)
local v2 = Color3.fromRGB(45, 165, 80)
local v3 = Color3.fromRGB(18, 48, 24)
local v4 = Color3.fromRGB(20, 20, 20)

local function styleLabel(p1, p2, p3, p4) -- line: 50
    -- upvalues: StrokeSize (copy)
    p1.BackgroundTransparency = 1
    p1.Font = Enum.Font.FredokaOne
    p1.TextSize = p2
    p1.TextScaled = false
    p1.TextColor3 = p3
    p1.TextStrokeTransparency = 1

    local UIStroke = Instance.new("UIStroke")

    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Color = p4
    UIStroke.Transparency = 0.1
    StrokeSize.Apply(UIStroke, 3)
    UIStroke.Parent = p1
end

local function fit(p5, p6) -- line: 66
    local Magnitude = (p6 - p5.Root.Position).Magnitude

    p5.Scale.Scale = math.clamp(20 / math.max(Magnitude, 1), 0.3, 1.1)
end

function t1.StopRender(p7) -- line: 71
    if p7.RenderConnection then
        p7.RenderConnection:Disconnect()
        p7.RenderConnection = nil
    end
end

function t1.Track(p8, p9) -- line: 80
    -- upvalues: RunService (copy)
    p8.Active[p9] = true

    if not p8.RenderConnection then
        p8.RenderConnection = RunService.RenderStepped:Connect(function() -- line: 86
            -- upvalues: p8 (copy)
            local CurrentCamera = workspace.CurrentCamera
            local v6 = false

            for v7 in pairs(p8.Active) do
                if v7.Billboard.Parent and v7.Root.Parent then
                    if CurrentCamera then
                        local Magnitude = (CurrentCamera.CFrame.Position - v7.Root.Position).Magnitude

                        v7.Scale.Scale = math.clamp(20 / math.max(Magnitude, 1), 0.3, 1.1)
                    end

                    v6 = true
                else
                    p8.Active[v7] = nil
                end
            end

            if not v6 then
                p8:StopRender()
            end
        end)
    end
end

function t1.PlayVFX(p10, p11) -- line: 107
    p10.Modules.VFX.ParticleVFX.Play(p11, p10.Modules.VFX.ParticleVFX.Effect("LevelUp"), 0.5)
end

function t1.Show(p12, p13, p14) -- line: 111
    -- upvalues: TweenService (copy), Debris (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), styleLabel (copy)
    local Character = p13.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
        return
    end

    local CurrentCamera = workspace.CurrentCamera

    if not (CurrentCamera and (CurrentCamera.CFrame.Position - HumanoidRootPart.Position).Magnitude > 220) then
        local v9 = HumanoidRootPart:FindFirstChild("HighscoreText") or HumanoidRootPart:FindFirstChild("RareCatchText")

        if v9 then
            task.spawn(function() -- line: 128
                -- upvalues: p12 (copy), p13 (copy), p14 (copy), v9 (copy)
                local v10 = os.clock() + 8

                while os.clock() < v10 and v9.Parent do
                    task.wait(0.25)
                end

                p12:Show(p13, p14)
            end)
        else
            local LevelUpText = HumanoidRootPart:FindFirstChild("LevelUpText")

            if LevelUpText then
                LevelUpText:Destroy()
            end

            local BillboardGui = Instance.new("BillboardGui")

            BillboardGui.Name = "LevelUpText"
            BillboardGui.Size = UDim2.fromOffset(460, 120)
            BillboardGui.StudsOffset = Vector3.new(0, 0, 0)
            BillboardGui.AlwaysOnTop = true
            BillboardGui.LightInfluence = 0
            BillboardGui.MaxDistance = 220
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

            styleLabel(TextLabel, 52, Color3.new(1, 1, 1), v3)
            TextLabel.Text = "Level Up!"
            TextLabel.AutomaticSize = Enum.AutomaticSize.XY
            TextLabel.Size = UDim2.fromOffset(0, 56)
            TextLabel.LayoutOrder = 1
            TextLabel.Parent = Frame2

            local UIGradient = Instance.new("UIGradient")

            UIGradient.Color = ColorSequence.new(v1, v2)
            UIGradient.Rotation = 90
            UIGradient.Parent = TextLabel

            local TextLabel2 = Instance.new("TextLabel")

            styleLabel(TextLabel2, 42, Color3.new(1, 1, 1), v4)
            TextLabel2.Text = "Level " .. tostring(p14)
            TextLabel2.AutomaticSize = Enum.AutomaticSize.XY
            TextLabel2.Size = UDim2.fromOffset(0, 48)
            TextLabel2.LayoutOrder = 2
            TextLabel2.Parent = Frame2

            local t2 = {
                Billboard = BillboardGui,
                Root = HumanoidRootPart,
                Scale = UIScale
            }

            if CurrentCamera then
                local Magnitude = (CurrentCamera.CFrame.Position - t2.Root.Position).Magnitude

                t2.Scale.Scale = math.clamp(20 / math.max(Magnitude, 1), 0.3, 1.1)
            end

            p12:Track(t2)
            UIScale2.Scale = 0.3
            TweenService:Create(UIScale2, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play()
            p12:PlayVFX(HumanoidRootPart)
            task.delay(1.8, function() -- line: 222
                -- upvalues: BillboardGui (copy), Frame2 (copy), UIScale2 (copy), TweenService (copy)
                if BillboardGui.Parent then
                    local v12 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

                    TweenService:Create(BillboardGui, v12, {
                        StudsOffset = Vector3.new(0, 3, 0)
                    }):Play()
                    TweenService:Create(UIScale2, v12, {
                        Scale = 1.15
                    }):Play()

                    for _, descendant in ipairs(Frame2:GetDescendants()) do
                        if descendant:IsA("TextLabel") then
                            TweenService:Create(descendant, v12, {
                                TextTransparency = 1
                            }):Play()
                        elseif descendant:IsA("UIStroke") then
                            TweenService:Create(descendant, v12, {
                                Transparency = 1
                            }):Play()
                        end
                    end
                end
            end)
            Debris:AddItem(BillboardGui, 2.5)
        end
    end
end

function t1.Init(p15) -- line: 241
    -- upvalues: Players (copy)
    p15.Active = {}
    p15.RenderConnection = nil
    p15.Events.Client("LevelUp"):Connect(function(p16, p17) -- line: 245
        -- upvalues: p15 (copy), Players (copy)
        if typeof(p16) == "Instance" and p16:IsA("Player") and type(p17) == "number" and (p16 ~= Players.LocalPlayer or not p15.Config.MomentsConfig.InCalmTutorial(p15.PlayerData:Get())) then
            p15:Show(p16, p17)
        end
    end)
end

return t1
