-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

debug.setmemorycategory("NumberTween")

local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Debris = game:GetService("Debris")
local Round = require(ReplicatedStorage.Shared.Modules.Math.Round)
local GenerateGUID = require(ReplicatedStorage.Shared.Utils.Common.GenerateGUID)
local Interpolation = require(ReplicatedStorage.Shared.Utils.Common.Interpolation)
local MoneyLib = require(ReplicatedStorage.Shared.Vendors.MoneyLib)

local function paletteOf(p1) -- line: 39
    local MainGradient = p1:FindFirstChild("MainGradient")
    local Green = p1:FindFirstChild("Green")
    local Red = p1:FindFirstChild("Red")

    if MainGradient and Green and Red and MainGradient:IsA("UIGradient") and Green:IsA("UIGradient") and Red:IsA("UIGradient") then
        return MainGradient, Green, Red
    end

    return nil, nil, nil
end

local function wear(p2, p3, p4, p5) -- line: 53
    p2.Enabled = p2 == p5
    p3.Enabled = p3 == p5
    p4.Enabled = p4 == p5
end

local function countTime(p6) -- line: 59
    return (math.clamp(math.log10(math.abs(p6) + 1) * 0.13 + 0.35, 0.35, 1))
end

return function(p7) -- line: 73
    -- upvalues: TweenService (copy), Debris (copy), Round (copy), GenerateGUID (copy), Interpolation (copy), MoneyLib (copy), paletteOf (copy)
    local History, TextLabel, Value, OldValue = p7.History, p7.TextLabel, p7.Value, p7.OldValue
    local v3 = OldValue
    local v4 = p7.Prefix or ""
    local IsColorDisabled = p7.IsColorDisabled

    local function setNumber(p8) -- line: 81
        -- upvalues: TextLabel (copy), v4 (copy), MoneyLib (copy)
        TextLabel.Text = string.format("%s%s", v4 or "", MoneyLib.HandleMillion(p8))
    end

    if type(OldValue) ~= "number" then
        v3 = Value
        OldValue = Value
    end

    local v5 = Value - OldValue
    local v6 = GenerateGUID()

    TextLabel:SetAttribute("UUID", v6)

    if not TextLabel:GetAttribute("TextColor3") then
        TextLabel:SetAttribute("TextColor3", TextLabel.TextColor3)
    end

    local TextColor3 = TextLabel:GetAttribute("TextColor3")
    local v7, v8, v9 = paletteOf(TextLabel)

    if v5 == 0 then
        if v7 then
            v7.Enabled = v7 == v7
            v8.Enabled = v8 == v7
            v9.Enabled = v9 == v7
        elseif not IsColorDisabled then
            TextLabel.TextColor3 = TextColor3
        end

        TextLabel.Text = string.format("%s%s", v4 or "", MoneyLib.HandleMillion(Value))
    else
        local UIScale

        if v7 then
            local v11 = if v5 > 0 then v8 else v9

            v7.Enabled = v7 == v11
            v8.Enabled = v8 == v11
            v9.Enabled = v9 == v11

            local UIScale2 = TextLabel:FindFirstChildOfClass("UIScale")

            UIScale = UIScale2

            if not UIScale2 then
                UIScale2 = Instance.new("UIScale")
                UIScale = UIScale2
                UIScale2.Parent = TextLabel
            end

            TweenService:Create(UIScale2, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1.12
            }):Play()
        elseif not IsColorDisabled then
            TextLabel.TextColor3 = if v5 > 0 then Color3.fromRGB(0, 255, 0) else Color3.fromRGB(255, 0, 0)
        end

        if History then
            local Template = History:FindFirstChild("Template")
            local clone

            if Template then
                clone = Template:Clone()

                local TextLabel2 = clone:FindFirstChildOfClass("TextLabel")

                if TextLabel2 then
                    local v13 = if v5 > 0 then "+" else "-"

                    TextLabel2.TextColor3 = TextLabel.TextColor3
                    TextLabel2.Text = v13 .. (v4 or "") .. (if v5 >= 1E+06 then MoneyLib.DealWithPoints((math.abs(v5))) else MoneyLib.NumWithCommas((math.abs(v5))))
                    TextLabel2.Rotation = 0
                    TweenService:Create(TextLabel2, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, true), {
                        Rotation = 5
                    }):Play()

                    local UIScale = TextLabel2:FindFirstChildOfClass("UIScale")

                    if UIScale then
                        UIScale.Scale = 0
                        TweenService:Create(UIScale, TweenInfo.new(0.75, Enum.EasingStyle.Back), {
                            Scale = 1
                        }):Play()
                    end

                    local UIStroke = TextLabel2:FindFirstChildOfClass("UIStroke")

                    if UIStroke then
                        task.delay(1.75, Interpolation, 0.25, function(p9) -- line: 163
                            -- upvalues: TextLabel2 (copy), UIStroke (copy)
                            TextLabel2.TextTransparency = p9
                            UIStroke.Transparency = p9
                        end)
                    end
                end

                clone.Visible = true
                clone.Parent = History
                Debris:AddItem(clone, 2)
            end
        end

        task.spawn(Interpolation, math.clamp(math.log10(math.abs(v5) + 1) * 0.13 + 0.35, 0.35, 1), function(p10) -- line: 179
            -- upvalues: TextLabel (copy), Value (copy), v3 (ref), v4 (copy), v5 (copy), v6 (copy), TextColor3 (copy), v7 (copy), v8 (copy), v9 (copy), UIScale (ref), TweenService (copy), Round (copy), MoneyLib (copy)
            if TextLabel:GetAttribute("UUID") ~= v6 then
                return
            end

            local v19 = Round(v3 + v5 * p10, 0)

            TextLabel.Text = string.format("%s%s", v4 or "", MoneyLib.HandleMillion(v19))

            if p10 == 1 or Value == v19 then
                TextLabel.Text = string.format("%s%s", v4 or "", MoneyLib.HandleMillion(Value))

                if v7 then
                    v7.Enabled = v7 == v7
                    v8.Enabled = v8 == v7
                    v9.Enabled = v9 == v7

                    if UIScale then
                        TweenService:Create(UIScale, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Scale = 1
                        }):Play()
                    end
                else
                    TextLabel.TextColor3 = TextColor3
                end
            end
        end, {
            EasingStyle = Enum.EasingStyle.Quint,
            EasingDirection = Enum.EasingDirection.Out
        })
    end
end
