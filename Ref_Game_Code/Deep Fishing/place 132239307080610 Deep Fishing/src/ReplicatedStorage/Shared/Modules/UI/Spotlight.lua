-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local t1 = {}
local t2 = {
    Top = "👇",
    Bottom = "👆",
    Left = "👉",
    Right = "👈"
}

local function easeOutCubic(p1) -- line: 26
    return 1 - (1 - p1) ^ 3
end

function t1.EnsureGui(p2) -- line: 30
    -- upvalues: Players (copy)
    if p2.Screen and p2.Screen.Parent then
        return p2.Screen
    end

    local Spotlight = script:FindFirstChild("Spotlight")

    if not Spotlight then
        return nil
    end

    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    local Spotlight2 = PlayerGui:FindFirstChild("Spotlight")

    if Spotlight2 then
        Spotlight2:Destroy()
    end

    local clone = Spotlight:Clone()

    clone.ResetOnSpawn = false
    clone.IgnoreGuiInset = false
    clone.ClipToDeviceSafeArea = false
    clone.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
    clone.ScreenInsets = Enum.ScreenInsets.None
    clone.DisplayOrder = 2
    clone.Enabled = false
    clone.Parent = PlayerGui
    p2.Screen = clone
    p2.Point = clone:WaitForChild("Point")
    p2.Arrow = clone:WaitForChild("Arrow")
    p2.ArrowLabel = p2.Arrow:FindFirstChild("TextLabel")
    p2.Arrow.Visible = false
    p2.ArrowScale = p2.Arrow:FindFirstChildOfClass("UIScale")

    if not p2.ArrowScale then
        p2.ArrowScale = Instance.new("UIScale")
        p2.ArrowScale.Parent = p2.Arrow
    end

    p2.ArrowScale.Scale = 1
    p2.Faded = {}

    for _, descendant in ipairs(clone:GetDescendants()) do
        if descendant:IsA("UIStroke") then
            table.insert(p2.Faded, {
                Property = "Transparency",
                Instance = descendant,
                Authored = descendant.Transparency
            })
        elseif descendant:IsA("ImageLabel") then
            table.insert(p2.Faded, {
                Property = "ImageTransparency",
                Instance = descendant,
                Authored = descendant.ImageTransparency
            })
        elseif descendant:IsA("TextLabel") then
            table.insert(p2.Faded, {
                Property = "TextTransparency",
                Instance = descendant,
                Authored = descendant.TextTransparency
            })
        end
    end

    return clone
end

function t1.Gui(p3) -- line: 82
    return p3.Screen
end

function t1.Fade(p4, p5, p6) -- line: 86
    -- upvalues: TweenService (copy)
    for _, v1 in ipairs(p4.Faded) do
        local v2 = if p5 then v1.Authored else 1

        if p6 <= 0 then
            v1.Instance[v1.Property] = v2
        else
            TweenService:Create(v1.Instance, TweenInfo.new(p6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                [v1.Property] = v2
            }):Play()
        end
    end
end

function t1.Resolve(p7) -- line: 101
    local v3 = p7.Target and p7.Target()

    if not (v3 and v3:IsA("GuiObject") and v3.Visible and v3.AbsoluteSize.X > 0 and v3.AbsoluteSize.Y > 0) then
        return nil, nil, nil, nil
    end

    local LayerCollector = v3:FindFirstAncestorWhichIsA("LayerCollector")

    if not (LayerCollector and LayerCollector.Enabled) then
        return nil, nil, nil, nil
    end

    local AbsolutePosition, AbsoluteSize = v3.AbsolutePosition, v3.AbsoluteSize
    local v4 = math.max(AbsoluteSize.X, AbsoluteSize.Y) + 16
    local v5 = if p7.Fit then AbsoluteSize.X + 16 else v4

    if p7.Fit then
        v4 = AbsoluteSize.Y + 16
    end

    return AbsolutePosition.X + AbsoluteSize.X / 2, AbsolutePosition.Y + AbsoluteSize.Y / 2, v5, v4
end

function t1.PopArrow(p8) -- line: 118
    -- upvalues: TweenService (copy)
    if p8.ArrowPop then
        p8.ArrowPop:Cancel()
    end

    p8.ArrowScale.Scale = 0
    p8.Arrow.Visible = true
    p8.ArrowPop = TweenService:Create(p8.ArrowScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    })
    p8.ArrowPop:Play()
end

function t1.PlaceArrow(p9) -- line: 132
    -- upvalues: t2 (copy)
    if not p9.ShowArrow or not p9.Landed then
        p9.Arrow.Visible = false
        p9.ArrowState = nil

        return
    end

    local AbsolutePosition = p9.Screen.AbsolutePosition
    local AbsolutePosition2, AbsoluteSize = p9.Point.AbsolutePosition, p9.Point.AbsoluteSize
    local v6 = AbsolutePosition2.X + AbsoluteSize.X / 2 - AbsolutePosition.X
    local v7 = AbsolutePosition2.Y + AbsoluteSize.Y / 2 - AbsolutePosition.Y
    local v8 = 14 + (p9.PulsePhase or 0) * 30
    local v9 = p9.ArrowSide or "Top"

    if v9 == "Bottom" then
        p9.Arrow.AnchorPoint = Vector2.new(0.5, 0)
        p9.Arrow.Position = UDim2.fromOffset(v6, AbsolutePosition2.Y + AbsoluteSize.Y - AbsolutePosition.Y + v8)
    elseif v9 == "Left" then
        p9.Arrow.AnchorPoint = Vector2.new(1, 0.5)
        p9.Arrow.Position = UDim2.fromOffset(AbsolutePosition2.X - AbsolutePosition.X - v8, v7)
    elseif v9 == "Right" then
        p9.Arrow.AnchorPoint = Vector2.new(0, 0.5)
        p9.Arrow.Position = UDim2.fromOffset(AbsolutePosition2.X + AbsoluteSize.X - AbsolutePosition.X + v8, v7)
    else
        p9.Arrow.AnchorPoint = Vector2.new(0.5, 1)
        p9.Arrow.Position = UDim2.fromOffset(v6, AbsolutePosition2.Y - AbsolutePosition.Y - v8)
    end

    local v10 = t2[v9] or "👇"

    if p9.ArrowLabel and p9.ArrowLabel.Text ~= v10 then
        p9.ArrowLabel.Text = v10
    end

    if p9.ArrowState ~= nil then
        if p9.ArrowState == "Positioned" then
            p9.ArrowState = "Shown"
            p9:PopArrow()
        end
    else
        p9.ArrowState = "Positioned"
    end
end

function t1.Step(p10) -- line: 173
    local v11, v12, v13, v14 = p10:Resolve()

    if v11 and v12 and v13 and v14 then
        local AbsolutePosition, AbsoluteSize = p10.Screen.AbsolutePosition, p10.Screen.AbsoluteSize
        local v15 = v11 - AbsolutePosition.X
        local v16 = v12 - AbsolutePosition.Y
        local v17, v18

        if p10.Landed then
            v18 = v14
            v17 = v13
        else
            local v20 = math.clamp((os.clock() - p10.BeganAt - 0.4) / 0.35, 0, 1)
            local v21 = 1 - (1 - v20) ^ 3
            local v22 = AbsoluteSize.X / 2
            local v23 = AbsoluteSize.Y / 2
            local v24 = math.max(v13, v14) * 0.1 * 2 * (1 - v21)

            v15 = v22 + (v15 - v22) * v21
            v16 = v23 + (v16 - v23) * v21
            v17 = v13 + v24
            v18 = v14 + v24

            if v20 >= 1 then
                p10.Landed = true
                p10.LandedAt = os.clock()
            end
        end

        local v25 = 0

        if p10.Landed then
            p10.PulsePhase = (1 - math.cos((os.clock() - p10.LandedAt) * 3.141592653589793 / 0.3)) / 2
            v25 = 14 * p10.PulsePhase
        end

        p10.Point.Position = UDim2.fromOffset(v15, v16)
        p10.Point.Size = UDim2.fromOffset(v17 + v25 * 2, v18 + v25 * 2)
        p10.Point.Visible = true
        p10.Screen.Enabled = true
        p10:PlaceArrow()
    else
        p10.Screen.Enabled = false
        p10.BeganAt = os.clock()
        p10.Landed = false
        p10.Arrow.Visible = false
        p10.ArrowState = nil
    end
end

function t1.Track(p11, p12) -- line: 217
    -- upvalues: RunService (copy)
    p11:Stop()

    if not p11:EnsureGui() then
        return
    end

    p11.Target = p12.Target
    p11.ShowArrow = p12.Arrow == true
    p11.ArrowSide = p12.ArrowSide
    p11.Fit = p12.Fit == true
    p11.Screen.DisplayOrder = p12.DisplayOrder or 2
    p11.BeganAt = os.clock()
    p11.Landed = false
    p11.PulsePhase = 0
    p11.ArrowState = nil
    p11:Fade(false, 0)
    p11:Fade(true, 0.25)
    p11.Connection = RunService.RenderStepped:Connect(function() -- line: 235
        -- upvalues: p11 (copy)
        p11:Step()
    end)
end

function t1.Stop(p13) -- line: 240
    p13.Token = nil

    if p13.Connection then
        p13.Connection:Disconnect()
        p13.Connection = nil
    end

    p13.Target = nil
    p13.Landed = false
    p13.ArrowState = nil

    if p13.ArrowPop then
        p13.ArrowPop:Cancel()
        p13.ArrowPop = nil
    end

    if p13.Arrow then
        p13.Arrow.Visible = false
        p13.ArrowScale.Scale = 1
    end

    if p13.Screen then
        p13.Point.Visible = false
        p13.Screen.Enabled = false
    end
end

function t1.Hide(p14, p15) -- line: 263
    if p14.Connection then
        if not p15 or p15 <= 0 then
            p14:Stop()
        else
            local t6 = {}

            p14.Token = t6
            p14:Fade(false, p15)
            task.delay(p15, function() -- line: 275
                -- upvalues: p14 (copy), t6 (copy)
                if p14.Token == t6 then
                    p14:Stop()
                end
            end)
        end
    end
end

return t1
