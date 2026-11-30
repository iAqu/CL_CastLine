-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    WatchSummon = function(p1, p2) -- WatchSummon | line: 15
        local BossEventConfig = p1.Config.BossEventConfig
        local BossEvent = rawget(p1.Controllers.Map, "BossEvent")
        local Cutscene = p1.Controllers.Cutscene

        if BossEvent and Cutscene then
            for _, v1 in ipairs(p2) do
                if BossEventConfig.IsActive(v1.Boss) then
                    return
                end
            end

            for _, v2 in ipairs(p2) do
                BossEvent:Hold(v2.Boss, 3)
            end

            task.spawn(function() -- line: 32
                -- upvalues: p2 (copy), BossEventConfig (copy), BossEvent (copy), Cutscene (copy)
                local v3 = os.clock() + 3

                while os.clock() < v3 do
                    for _, v4 in ipairs(p2) do
                        if BossEventConfig.IsActive(v4.Boss) then
                            for _, v5 in ipairs(p2) do
                                if v5.Boss ~= v4.Boss then
                                    BossEvent:Release(v5.Boss)
                                end
                            end

                            Cutscene:PlayCrownSummon(v4.Boss, true)

                            return
                        end
                    end

                    task.wait()
                end
            end)
        end
    end,
    OnActivated = function(p3, p4) -- OnActivated | line: 51
        local GUID = p4.GUID or p4.Slot and p4.Slot.GUID
        local Info = p4.Info

        if GUID and Info then
            local elapsed = os.clock()

            if p3.ArmedGUID ~= GUID or elapsed - (p3.ArmedAt or 0) > 6 then
                p3.ArmedGUID = GUID
                p3.ArmedAt = elapsed

                local Events = p3.Config.BossEventConfig.Events
                local v8 = Info.Bosses or {
                    {
                        Weight = 1,
                        Boss = Info.Boss
                    }
                }
                local n1 = 0

                for _, v9 in ipairs(v8) do
                    n1 += v9.Weight
                end

                local t1 = {}

                for _, v10 in ipairs(v8) do
                    local v11 = Events[v10.Boss]
                    local format = string.format
                    local v12 = "<font color=\"#FFC800\">%s</font> %d%%"
                    local DisplayName

                    if v11 then
                        DisplayName = v11.DisplayName

                        if not DisplayName then
                            DisplayName = tostring(v10.Boss)
                        end
                    else
                        DisplayName = tostring(v10.Boss)
                    end

                    table.insert(t1, format(v12, DisplayName, (math.floor(v10.Weight / n1 * 100 + 0.5))))
                end

                p3.Utils.Messaging.Notification({
                    Style = "Warning",
                    Duration = 6,
                    Text = string.format("Click again to summon for %d min: %s", Info.Minutes or p3.Config.BossEventConfig.DefaultMinutes, table.concat(t1, ", "))
                })
            else
                p3.ArmedGUID = nil

                local v6 = Info.Bosses or {
                    {
                        Weight = 1,
                        Boss = Info.Boss
                    }
                }

                p3:WatchSummon(v6)
                p3.Events.Client("FishingObject"):Fire(true, "Open", GUID)
            end
        end
    end,
    OnEquipped = function(p5) -- OnEquipped | line: 88
        p5.ArmedGUID = nil

        local InputGuide = p5.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Open({
                From = "Summon",
                Action = "summon the boss",
                ControllerKey = Enum.KeyCode.ButtonR2
            })
        end
    end,
    OnUnequipped = function(p6) -- OnUnequipped | line: 96
        p6.ArmedGUID = nil

        local InputGuide = p6.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Dismiss("Summon")
        end
    end
}
