-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")

return {
    FadeBlackout = function(p1) -- FadeBlackout | line: 8
        -- upvalues: TweenService (copy)
        if p1.Enabled then
            local FillTransparency = p1.FillTransparency
            local tween = TweenService:Create(p1, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                FillTransparency = 1
            })

            tween.Completed:Once(function() -- line: 18
                -- upvalues: p1 (copy), FillTransparency (copy)
                p1.Enabled = false
                p1.FillTransparency = FillTransparency
            end)
            tween:Play()
        end
    end,
    SwapText = function(p2, p3) -- SwapText | line: 25
        -- upvalues: TweenService (copy)
        local UIStroke = p2:FindFirstChildWhichIsA("UIStroke")
        local TextTransparency = p2.TextTransparency
        local v1 = if UIStroke then UIStroke.Transparency else 0
        local v2 = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
        local tween = TweenService:Create(p2, v2, {
            TextTransparency = 1
        })

        if UIStroke then
            TweenService:Create(UIStroke, v2, {
                Transparency = 1
            }):Play()
        end

        tween.Completed:Once(function() -- line: 34
            -- upvalues: p2 (copy), p3 (copy), UIStroke (copy), TextTransparency (copy), v2 (copy), v1 (copy), TweenService (copy)
            p2.Text = p3
            TweenService:Create(p2, v2, {
                TextTransparency = TextTransparency
            }):Play()

            if UIStroke then
                TweenService:Create(UIStroke, v2, {
                    Transparency = v1
                }):Play()
            end
        end)
        tween:Play()
    end
}
