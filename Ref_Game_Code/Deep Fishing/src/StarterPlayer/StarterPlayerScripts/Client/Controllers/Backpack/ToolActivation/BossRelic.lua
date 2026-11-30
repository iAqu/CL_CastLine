-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    RelicOf = function(p1, p2) -- RelicOf | line: 5
        local v1 = p2 and p2.Info

        return if v1 and p1.Config.BossRelicConfig.Get(v1.Relic) then v1.Relic else nil
    end,
    IsUsed = function(p3, p4, p5) -- IsUsed | line: 13
        local v2 = p3.PlayerData:Get()

        v2 = p4 and v2 and v2.Inventory and v2.Inventory[p4]

        return p3.Services.Backpack:IsRelicUsed(v2 or p5 and p5.ItemData)
    end,
    Paused = function(p6) -- Paused | line: 20
        local v3 = p6.PlayerData:Get()

        return v3 ~= nil and p6.Config.PotionConfig.PausedWorlds[v3.World] == true
    end,
    OnActivated = function(p7, p8) -- OnActivated | line: 25
        local v4 = p7:RelicOf(p8)
        local GUID = p8.GUID or p8.Slot and p8.Slot.GUID

        if v4 and GUID then
            if p7:IsUsed(GUID, p8) then
                p7.ArmedGUID = nil
                p7.Utils.Messaging.Notification({
                    Text = "Already used",
                    Style = "Error",
                    Duration = 3
                })
            elseif p7.Config.BossRelicConfig.HasEffect(v4) then
                if p7:Paused() then
                    p7.ArmedGUID = nil
                    p7.Utils.Messaging.Notification({
                        Style = "Error",
                        Duration = 3,
                        Text = p7.Config.BossRelicConfig.PAUSED_TEXT
                    })
                elseif not (os.clock() < (p7.RetryAt or 0)) then
                    local elapsed = os.clock()

                    if p7.ArmedGUID ~= GUID or elapsed - (p7.ArmedAt or 0) > 6 then
                        p7.ArmedGUID = GUID
                        p7.ArmedAt = elapsed
                        p7.Utils.Messaging.Notification({
                            Style = "Warning",
                            Duration = 6,
                            Text = string.format("Click again to use: %s", p7.Config.BossRelicConfig.Text(v4, p7.Config.PotionConfig))
                        })
                    else
                        p7.ArmedGUID = nil
                        p7.Events.Client("BossRelic"):Fire(true, "Consume", GUID)
                    end
                end
            else
                p7.ArmedGUID = nil
                p7.Utils.Messaging.Notification({
                    Style = "Error",
                    Duration = 3,
                    Text = p7.Config.BossRelicConfig.SEALED_TEXT
                })
            end
        end
    end,
    OnEquipped = function(p9, p10) -- OnEquipped | line: 78
        p9.ArmedGUID = nil

        local v5 = p9:RelicOf(p10)

        if v5 and not p9:IsUsed(p10.GUID, p10) and p9.Config.BossRelicConfig.HasEffect(v5) and not p9:Paused() then
            local InputGuide = p9.UI:Get("InputGuide")

            if InputGuide then
                InputGuide:Open({
                    From = "BossRelic",
                    Action = "consume it",
                    ControllerKey = Enum.KeyCode.ButtonR2
                })
            end
        end
    end,
    OnUnequipped = function(p11) -- OnUnequipped | line: 90
        p11.ArmedGUID = nil

        local InputGuide = p11.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Dismiss("BossRelic")
        end
    end,
    Init = function(p12) -- Init | line: 98
        p12.Events.Client("BossRelic"):Connect(function(p13, p14, p15) -- line: 99
            -- upvalues: p12 (copy)
            if p13 == "Failed" then
                p12.ArmedGUID = nil
                p12.RetryAt = os.clock() + (tonumber(p14) or 0)
                p12.Utils.Messaging.Notification({
                    Text = "Something went wrong. Your catch is back",
                    Style = "Error",
                    Duration = 3
                })
            elseif p13 == "Consumed" then
                p12.Modules.Sound.Play("FishBite")

                local InputGuide = p12.UI:Get("InputGuide")

                if InputGuide then
                    InputGuide:Dismiss("BossRelic")
                end

                p12.Utils.Messaging.Notification({
                    Duration = 5,
                    Text = string.format("<font color=\"#FFC800\">%s</font>: %s", tostring(p14), (tostring(p15)))
                })
            end
        end)
    end
}
