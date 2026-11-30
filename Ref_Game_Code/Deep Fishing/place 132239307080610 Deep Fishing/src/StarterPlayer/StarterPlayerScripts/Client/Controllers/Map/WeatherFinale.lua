-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Mutation = game:GetService("ReplicatedStorage").Shared.Modules.Items.Mutation

return {
    Armed = {},
    Warned = false,
    Moment = function(p1, p2, p3) -- Moment | line: 20
        for _, v1 in ipairs(p2.Spec.Moments or {}) do
            if v1.Kind == p3 then
                local v2 = table.clone(v1)

                v2.Near = p1.Config.PolishConfig.W09.Near

                return v2
            end
        end

        return nil
    end,
    Fire = function(p4, p5, p6) -- Fire | line: 31
        local v3 = p4.Config.PolishConfig.W09.Finales[p6.Name]
        local v4 = v3 and p4:Moment(p6, v3.Kind)

        if not v4 then
            return
        end

        local v5 = p5:EntryIntensity(p6) * p5:Detail()

        for i = 1, math.max(1, (math.floor(v3.Count * v5 + 0.5))) do
            task.delay((i - 1) * v3.Gap, function() -- line: 41
                -- upvalues: p5 (copy), p6 (copy), v3 (copy), v4 (copy)
                if p6.Alive then
                    local FireMoment = p5.FireMoment
                    local ok, result = pcall(FireMoment, p5, p6, v4)

                    if not ok then
                        warn(string.format("[WeatherFinale] %s %s: %s", p6.Name, v3.Kind, (tostring(result))))
                    end
                end
            end)
        end
    end,
    Check = function(p7) -- Check | line: 53
        -- upvalues: Mutation (copy)
        local W09 = p7.Config.PolishConfig.W09
        local EventStage = rawget(p7.Controllers.Map, "EventStage")
        local v8 = EventStage and rawget(EventStage, "Entries")

        for v9, v10 in pairs(p7.Config.MutationConfig.Mutations) do
            local Attribute = Mutation:GetAttribute(v9)

            if v10.Permanent or v10.FollowsEvent then
                p7.Armed[v9] = nil
            elseif type(Attribute) ~= "number" or Attribute <= 0 then
                p7.Armed[v9] = nil
            elseif W09.Before < Attribute then
                p7.Armed[v9] = true
            else
                local v11 = p7.Armed[v9] == true

                p7.Armed[v9] = false

                local v12 = v8 and v8[v10.Event]

                if W09.Enabled and v11 and v12 and v12.Alive and v12.State ~= "Sinking" then
                    p7:Fire(EventStage, v12)
                end
            end
        end
    end,
    Init = function(p8) -- Init | line: 77
        task.spawn(function() -- line: 78
            -- upvalues: p8 (copy)
            while true do
                task.wait(p8.Config.PolishConfig.W09.CheckEvery)

                local Check = p8.Check
                local ok, result = pcall(Check, p8)

                if not ok and not p8.Warned then
                    p8.Warned = true
                    warn(string.format("[WeatherFinale] %s", (tostring(result))))
                end
            end
        end)
    end
}
