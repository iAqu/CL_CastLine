-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local SkinBoostConfig = require(ReplicatedStorage.Shared.Config.SkinBoostConfig)
local v1 = Color3.new(1, 1, 1)
local v2 = Color3.fromRGB(255, 225, 150)
local t1 = {}

local function lineText(p1) -- line: 29
    local Color = p1.Color

    if p1.Key == "Golden" then
        return string.format("%s <font color=\"%s\">%s</font>", p1.Name, Color, p1.Value)
    end

    return string.format("<font color=\"%s\">%s</font> %s", Color, p1.Value, p1.Name)
end

local function shine(p2, p3) -- line: 37
    -- upvalues: TweenService (copy), v1 (copy), v2 (copy)
    local UIGradient = Instance.new("UIGradient")

    UIGradient.Name = "Shine"
    UIGradient.Rotation = 20
    UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, v1),
        ColorSequenceKeypoint.new(0.44, v1),
        ColorSequenceKeypoint.new(0.5, v2),
        ColorSequenceKeypoint.new(0.56, v1),
        ColorSequenceKeypoint.new(1, v1)
    })
    UIGradient.Offset = Vector2.new(-1, 0)
    UIGradient.Parent = p2

    local tween = TweenService:Create(UIGradient, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, false, 2.4), {
        Offset = Vector2.new(1, 0)
    })

    task.delay(p3, function() -- line: 57
        -- upvalues: UIGradient (copy), tween (copy)
        if UIGradient.Parent then
            tween:Play()
        end
    end)
    UIGradient.Destroying:Once(function() -- line: 62
        -- upvalues: tween (copy)
        tween:Cancel()
    end)
end

function t1.Fill(p4, p5) -- line: 69
    -- upvalues: SkinBoostConfig (copy), shine (copy)
    local v3 = SkinBoostConfig.Lines(p5)
    local v4 = 1
    local v5 = p4:FindFirstChild("Stat1")

    while v5 do
        if v5:IsA("TextLabel") then
            local v6 = v3[v4]

            v5.Visible = v6 ~= nil

            if v6 then
                local Color = v6.Color

                if v6.Key == "Golden" then
                    v5.Text = string.format("%s <font color=\"%s\">%s</font>", v6.Name, Color, v6.Value)
                else
                    v5.Text = string.format("<font color=\"%s\">%s</font> %s", Color, v6.Value, v6.Name)
                end

                if not v5:FindFirstChild("Shine") then
                    shine(v5, (v4 - 1) * 0.18)
                end
            end
        end

        v4 += 1
        v5 = p4:FindFirstChild("Stat" .. v4)
    end

    if #v3 > v4 - 1 then
        warn(string.format("SkinStatsDisplay | %s has %d boost lines but %s only has %d Stat labels", p5, #v3, p4:GetFullName(), v4 - 1))
    end
end

return t1
