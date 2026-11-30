-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Lamps = {},
    Written = -1,
    WasNight = nil,
    IsLamp = function(p1, p2) -- IsLamp | line: 14
        local Parent = p2.Parent

        for _ = 1, p1.Config.PolishConfig.W11.LampDepth do
            if not Parent or Parent == workspace then
                return false
            end

            local v1 = string.lower(Parent.Name)

            for _, v2 in ipairs(p1.Config.PolishConfig.W11.LampNames) do
                if string.find(v1, v2, 1, true) then
                    return true
                end
            end

            Parent = Parent.Parent
        end

        return false
    end,
    Collect = function(p3, p4) -- Collect | line: 33
        p3:Restore()
        p3.World = p4
        p3.Collected = false

        if p3.Config.PolishConfig.W11.Enabled then
            p3.Collected = true

            for _, descendant in ipairs(p4:GetDescendants()) do
                if descendant:IsA("Light") and p3:IsLamp(descendant) then
                    p3.Lamps[descendant] = descendant.Brightness
                end
            end

            p3.Written = -1
        end
    end,
    Restore = function(p5) -- Restore | line: 49
        for v3, v4 in pairs(p5.Lamps) do
            if v3.Parent then
                v3.Brightness = v4
            end
        end

        table.clear(p5.Lamps)
    end,
    Check = function(p6) -- Check | line: 58
        local W11 = p6.Config.PolishConfig.W11
        local DayNight = rawget(p6.Controllers.Map, "DayNight")
        local v5 = if DayNight then DayNight.NightAlpha else 0

        if W11.Enabled then
            if not p6.Collected and p6.World and p6.World.Parent then
                p6:Collect(p6.World)
            end

            p6.WasNight = W11.NightFrom <= v5

            if not (math.abs(v5 - p6.Written) <= W11.Step) then
                p6.Written = v5

                local v7 = W11.DayShare + (1 - W11.DayShare) * v5

                for v8, v9 in pairs(p6.Lamps) do
                    if v8.Parent then
                        v8.Brightness = v9 * v7
                    else
                        p6.Lamps[v8] = nil
                    end
                end
            end
        else
            if p6.Written >= 0 then
                for v10, v11 in pairs(p6.Lamps) do
                    if v10.Parent then
                        v10.Brightness = v11
                    end
                end

                p6.Written = -1
            end

            p6.WasNight = nil
        end
    end,
    Init = function(p7) -- Init | line: 95
        p7.Controllers.Islands:OnWorldReady(function(p8) -- line: 96
            -- upvalues: p7 (copy)
            p7:Collect(p8)
        end)
        task.spawn(function() -- line: 99
            -- upvalues: p7 (copy)
            while true do
                task.wait(p7.Config.PolishConfig.W11.CheckEvery)

                local Check = p7.Check
                local ok, result = pcall(Check, p7)

                if not ok and not p7.Warned then
                    p7.Warned = true
                    warn(string.format("[Nightfall] %s", (tostring(result))))
                end
            end
        end)
    end
}
