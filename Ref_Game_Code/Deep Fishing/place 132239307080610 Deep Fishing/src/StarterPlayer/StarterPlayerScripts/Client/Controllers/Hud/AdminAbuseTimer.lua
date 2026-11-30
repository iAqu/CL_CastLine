-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local v1 = Color3.fromRGB(255, 255, 255)
local v2 = Color3.fromRGB(255, 200, 0)
local v3 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v4 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local v5 = TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
local v6 = Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("HUD"):FindFirstChild("UpdateTimer", true)
local UIStroke = v6 and v6:FindFirstChildOfClass("UIStroke")
local v7 = if UIStroke then UIStroke.Transparency else 0.5

return {
    Line = function(p1) -- Line | line: 28
        -- upvalues: Players (copy), v1 (copy)
        if p1.Label and p1.Label.Parent then
            return p1.Label
        end

        local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
        local HUD = PlayerGui and PlayerGui:FindFirstChild("HUD")
        local v8 = HUD and HUD:FindFirstChild("UpdateTimer", true)

        if not v8 then
            return nil
        end

        local v9 = v8.Parent:FindFirstChild("AdminAbuseTimer") or v8:Clone()

        v9.Name = "AdminAbuseTimer"
        v9.LayoutOrder = 1
        v9.Visible = false
        v9.TextTransparency = 1
        v9.TextColor3 = v1
        v9.Parent = v8.Parent
        p1.Label = v9
        p1.Stroke = v9:FindFirstChildOfClass("UIStroke")

        if p1.Stroke then
            p1.Stroke.Transparency = 1
        end

        p1.Mode = "Hidden"

        return v9
    end,
    SetBreathe = function(p2, p3) -- SetBreathe | line: 56
        -- upvalues: TweenService (copy), v1 (copy), v2 (copy), v5 (copy)
        if p2.Breathe then
            p2.Breathe:Cancel()
            p2.Breathe = nil
        end

        local Label = p2.Label

        if Label then
            Label.TextColor3 = v1

            if p3 then
                p2.Breathe = TweenService:Create(Label, v5, {
                    TextColor3 = v2
                })
                p2.Breathe:Play()
            end
        end
    end,
    Fade = function(p4, p5) -- Fade | line: 72
        -- upvalues: TweenService (copy), v3 (copy), v4 (copy)
        local Label = p4.Label

        if not Label then
            return
        end

        p4.Token = (p4.Token or 0) + 1

        local Token = p4.Token
        local v10

        if p5 then
            v10 = v4
        else
            v10 = v3
            Label.Visible = true
        end

        TweenService:Create(Label, v10, {
            TextTransparency = p5 and 1 or 0
        }):Play()

        if p4.Stroke then
            TweenService:Create(p4.Stroke, v10, {
                Transparency = if p5 then 1 else p4.StrokeRest
            }):Play()
        end

        if p5 then
            task.delay(v10.Time, function() -- line: 89
                -- upvalues: p4 (copy), Label (copy), Token (copy)
                if p4.Token == Token then
                    Label.Visible = false
                end
            end)
        end
    end,
    ModeFor = function(_, p7, p8) -- ModeFor | line: 97
        if not p7 then
            return "Hidden", 0
        end

        local v11 = p7 - 900

        if not (p7 <= p8) and not (v11 + 60 <= p8) then
            if v11 <= p8 then
                return "Live", 0
            end

            local v12 = v11 - p8

            if v12 <= 3600 then
                return "Countdown", v12
            end
        end

        return "Hidden", 0
    end,
    Render = function(p9, p10) -- Render | line: 118
        -- upvalues: Time (copy)
        local v13 = p9:Line()

        if not v13 then
            return
        end

        local v14, v15 = p9:ModeFor(p10, Time.Now())

        if v14 == "Countdown" then
            v13.Text = string.format("Admin Abuse in: %s", string.format("<font color=\"%s\">%s</font>", "#FFC800", p9.Utils.Common.Elapsed(math.max(v15, 0), "Full")))
        elseif v14 == "Live" then
            v13.Text = "Admin Abuse LIVE!"
        end

        if v14 == p9.Mode then
            return
        end

        p9.Mode = v14
        p9:SetBreathe(v14 == "Live")
        p9:Fade(v14 == "Hidden")
    end,
    Init = function(p11) -- Init | line: 141
        -- upvalues: v7 (copy)
        p11.StrokeRest = v7
        p11.Mode = "Hidden"
    end
}
