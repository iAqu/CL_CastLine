-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")

return function(p1, p2, p3) -- line: 6
    -- upvalues: TweenService (copy)
    local Scale = p1.Scale
    local tween = TweenService:Create(p1, TweenInfo.new(p3 or 0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Scale = p2 or 1.08
    })

    tween:Play()

    return function() -- line: 13
        -- upvalues: p1 (copy), Scale (copy), tween (copy)
        tween:Cancel()
        tween:Destroy()
        p1.Scale = Scale
    end
end
