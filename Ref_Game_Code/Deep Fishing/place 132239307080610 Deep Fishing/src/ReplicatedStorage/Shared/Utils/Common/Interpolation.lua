-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")

return function(p1, p2, p3) -- line: 10
    -- upvalues: TweenService (copy)
    p3 = p3 or {}

    local v2 = p3.Invert or false
    local v3 = p3.EasingStyle or Enum.EasingStyle.Linear
    local v4 = p3.EasingDirection or Enum.EasingDirection.Out
    local v5 = tick()

    repeat
        local v7 = math.clamp(tick() - v5, 0, p1) / p1

        task.wait()
    until p2(TweenService:GetValue(if v2 then 1 - v7 else v7, v3, v4)) or v7 >= 1
end
