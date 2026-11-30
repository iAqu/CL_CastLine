-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")
local StrokeSize = require(ReplicatedStorage.Shared.Utils.Text.StrokeSize)
local t1 = {}
local t2 = {
    "LevelUpText",
    "HighscoreText"
}
local v1 = Color3.new(1, 1, 1)
local v2 = Color3.fromRGB(20, 20, 20)

local function styleLabel(p1, p2, p3) -- line: 25
    -- upvalues: StrokeSize (copy), v1 (copy), v2 (copy)
    p1.BackgroundTransparency = 1
    p1.Font = Enum.Font.FredokaOne
    p1.TextSize = p2
    p1.TextScaled = false
    p1.TextColor3 = v1
    p1.TextStrokeTransparency = 1
    p1.AutomaticSize = Enum.AutomaticSize.XY

    local UIStroke = Instance.new("UIStroke")

    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Color = v2
    UIStroke.Transparency = 0.1

    local v3 = p3 / p2

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke:SetAttribute("StrokeDesignThickness", v3)
    UIStroke.Thickness = v3 * StrokeSize.BillboardFactor()
    UIStroke.Parent = p1
end

function t1.LabelOf(p4, p5) -- line: 46
    local v4 = p4.Content.Item.Fish.Items[p5]

    return v4 and v4.UIName or p5
end

function t1.Show(p6, p7, p8, p9) -- line: 51
    -- upvalues: TweenService (copy), Debris (copy), RunService (copy), t2 (copy), styleLabel (copy)
    local S01 = p6.Config.PolishConfig.S01
    local Character = p7.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
        return
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera and (CurrentCamera.CFrame.Position - HumanoidRootPart.Position).Magnitude > S01.MaxDistance then
        return
    end

    for _, v5 in ipairs(t2) do
        local v6 = HumanoidRootPart:FindFirstChild(v5)

        if v6 then
            task.spawn(function() -- line: 65
                -- upvalues: p6 (copy), p7 (copy), p8 (copy), p9 (copy), v6 (copy)
                local v7 = os.clock() + 8

                while os.clock() < v7 and v6.Parent do
                    task.wait(0.25)
                end

                p6:Show(p7, p8, p9)
            end)

            return
        end
    end

    local RareCatchText = HumanoidRootPart:FindFirstChild("RareCatchText")

    if RareCatchText then
        RareCatchText:Destroy()
    end

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "RareCatchText"
    BillboardGui.Size = UDim2.fromOffset(S01.Width, S01.Height)
    BillboardGui.StudsOffset = Vector3.new(0, S01.Offset, 0)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = S01.MaxDistance
    BillboardGui.Adornee = HumanoidRootPart
    BillboardGui.Parent = HumanoidRootPart

    local Frame = Instance.new("Frame")

    Frame.BackgroundTransparency = 1
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.Parent = BillboardGui

    local UIScale = Instance.new("UIScale")

    UIScale.Parent = Frame

    local Frame2 = Instance.new("Frame")

    Frame2.BackgroundTransparency = 1
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame2.Position = UDim2.fromScale(0.5, 0.5)
    Frame2.Size = UDim2.fromScale(1, 1)
    Frame2.Parent = Frame

    local UIListLayout = Instance.new("UIListLayout")

    UIListLayout.FillDirection = Enum.FillDirection.Vertical
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = Frame2

    local UIScale2 = Instance.new("UIScale")

    UIScale2.Scale = S01.PopFrom
    UIScale2.Parent = Frame2

    local TextLabel = Instance.new("TextLabel")

    styleLabel(TextLabel, S01.TitleSize, S01.Stroke)

    if p9 == "Exclusive" then
        TextLabel.Text = S01.BossTitle
    else
        TextLabel.Text = string.format(S01.TitleFormat, string.upper(p9))
    end

    TextLabel.LayoutOrder = 1
    TextLabel.Parent = Frame2
    p6.Utils.Text.Visuals.PaintRarity(TextLabel, p9)

    local TextLabel2 = Instance.new("TextLabel")

    styleLabel(TextLabel2, S01.NameSize, S01.Stroke)
    TextLabel2.Text = p6:LabelOf(p8)
    TextLabel2.LayoutOrder = 2
    TextLabel2.Parent = Frame2

    local function fitToDistance() -- line: 128
        -- upvalues: S01 (copy), HumanoidRootPart (copy), UIScale (copy)
        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return
        end

        local Magnitude = (CurrentCamera.CFrame.Position - HumanoidRootPart.Position).Magnitude

        UIScale.Scale = math.clamp(S01.RefDistance / math.max(Magnitude, 1), S01.ScaleMin, S01.ScaleMax)
    end

    local CurrentCamera2 = workspace.CurrentCamera

    if CurrentCamera2 then
        local Magnitude = (CurrentCamera2.CFrame.Position - HumanoidRootPart.Position).Magnitude

        UIScale.Scale = math.clamp(S01.RefDistance / math.max(Magnitude, 1), S01.ScaleMin, S01.ScaleMax)
    end

    task.spawn(function() -- line: 136
        -- upvalues: S01 (copy), HumanoidRootPart (copy), BillboardGui (copy), UIScale (copy), RunService (copy)
        while BillboardGui.Parent do
            RunService.RenderStepped:Wait()

            if BillboardGui.Parent and HumanoidRootPart.Parent then
                local CurrentCamera = workspace.CurrentCamera

                if CurrentCamera then
                    local Magnitude = (CurrentCamera.CFrame.Position - HumanoidRootPart.Position).Magnitude

                    UIScale.Scale = math.clamp(S01.RefDistance / math.max(Magnitude, 1), S01.ScaleMin, S01.ScaleMax)
                end
            end
        end
    end)
    TweenService:Create(UIScale2, TweenInfo.new(S01.PopTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play()
    task.delay(S01.PopTime + S01.HoldTime, function() -- line: 146
        -- upvalues: S01 (copy), BillboardGui (copy), Frame2 (copy), TweenService (copy)
        if BillboardGui.Parent then
            local v11 = TweenInfo.new(S01.ExitTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

            TweenService:Create(BillboardGui, v11, {
                StudsOffset = Vector3.new(0, S01.Offset + S01.Rise, 0)
            }):Play()

            for _, descendant in ipairs(Frame2:GetDescendants()) do
                if descendant:IsA("TextLabel") then
                    TweenService:Create(descendant, v11, {
                        TextTransparency = 1
                    }):Play()
                elseif descendant:IsA("UIStroke") then
                    TweenService:Create(descendant, v11, {
                        Transparency = 1
                    }):Play()
                end
            end
        end
    end)
    Debris:AddItem(BillboardGui, S01.PopTime + S01.HoldTime + S01.ExitTime + 0.2)
end

function t1.Announce(p10, p11, p12, p13) -- line: 165
    if p13 == "Exclusive" or not p10.Controllers.Islands:SharesWorld(p11) then
        return
    end

    local S01 = p10.Config.PolishConfig.S01
    local v13 = string.format(S01.BannerFormat, p11.DisplayName, p10:LabelOf(p12))

    p10.Controllers.Hud.MapNotifications:Line(v13, S01.BannerTints[p13])
end

function t1.Init(p14) -- line: 177
    -- upvalues: Players (copy)
    p14.Events.Client("RareCatch"):Connect(function(p15, p16, p17) -- line: 178
        -- upvalues: p14 (copy), Players (copy)
        if p14.Config.PolishConfig.S01.Enabled and typeof(p15) == "Instance" and p15:IsA("Player") and type(p16) == "string" and type(p17) == "string" and p15 ~= Players.LocalPlayer then
            local v14 = p14.PlayerData:Get()
            local v15 = v14 and v14.Settings

            if not v15 or v15.HideOtherCatches ~= true then
                p14:Show(p15, p16, p17)
            end

            p14:Announce(p15, p16, p17)
        end
    end)
end

return t1
