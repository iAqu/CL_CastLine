-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local v1 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy)
local v2 = Color3.fromRGB(20, 24, 36)
local v3 = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v4 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v5 = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local t1 = {}

function t1.Clear(p1) -- line: 32
    -- upvalues: t1 (copy)
    local Current = rawget(t1, "Current")

    t1.Current = nil

    if Current then
        if Current.Label.Parent then
            p1.Utils.Text.Visuals.Clear(Current.Label)
        end

        Current.Screen:Destroy()
    end
end

function t1.Show(p2, p3) -- line: 44
    -- upvalues: Players (copy), TweenService (copy), t1 (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")

    if not PlayerGui then
        return
    end

    p2:Clear()

    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "LineAlert"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.DisplayOrder = 35

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "Alert"
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.fromScale(0.5, 0.22)
    TextLabel.Size = UDim2.fromScale(0.62, 0.085)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Active = false
    TextLabel.FontFace = v1
    TextLabel.Text = string.format("%s ON THE LINE!", string.upper(p3))
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextTransparency = 1
    TextLabel.Parent = ScreenGui

    local UIScale = Instance.new("UIScale")

    UIScale.Scale = 0.35
    UIScale.Parent = TextLabel
    p2.Utils.Text.Visuals.PaintRarity(TextLabel, p3)

    local UIStroke = Instance.new("UIStroke")

    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Thickness = 0.08
    UIStroke.Color = v2
    UIStroke.Transparency = 1
    UIStroke.Parent = TextLabel
    ScreenGui.Parent = PlayerGui

    local t2 = {
        Screen = ScreenGui,
        Label = TextLabel
    }

    t1.Current = t2
    TweenService:Create(UIScale, v3, {
        Scale = 1
    }):Play()
    TweenService:Create(TextLabel, v4, {
        TextTransparency = 0
    }):Play()
    TweenService:Create(UIStroke, v4, {
        Transparency = 0
    }):Play()
    task.delay(1.35, function() -- line: 93
        -- upvalues: p2 (copy), TextLabel (copy), UIScale (copy), UIStroke (copy), t2 (copy), TweenService (copy), t1 (copy), v5 (copy)
        if rawget(t1, "Current") ~= t2 then
            return
        end

        TweenService:Create(UIScale, v5, {
            Scale = 1.08
        }):Play()
        TweenService:Create(TextLabel, v5, {
            TextTransparency = 1
        }):Play()
        TweenService:Create(UIStroke, v5, {
            Transparency = 1
        }):Play()
        task.delay(0.45, function() -- line: 100
            -- upvalues: p2 (copy), t2 (copy), t1 (copy)
            if rawget(t1, "Current") == t2 then
                p2:Clear()
            end
        end)
    end)
end

return t1
