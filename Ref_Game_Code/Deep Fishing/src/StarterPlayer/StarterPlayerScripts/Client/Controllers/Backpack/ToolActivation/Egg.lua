-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local LocalPlayer = game:GetService("Players").LocalPlayer

return {
    LastNotifyAt = 0,
    OnActivated = function(p1) -- OnActivated | line: 21
        -- upvalues: LocalPlayer (copy)
        local v1 = p1.Controllers.Islands:CurrentPond() == LocalPlayer.UserId
        local Hatchery = p1.Controllers.Pets.Hatchery
        local v2 = v1 and Hatchery ~= nil and Hatchery:PointTheWay()
        local elapsed = os.clock()

        if elapsed - p1.LastNotifyAt < 1.5 then
            return
        end

        p1.LastNotifyAt = elapsed

        local v3

        if v1 then
            local v4 = p1.PlayerData:Get()
            local n1 = 0

            for _ in pairs(v4 and v4.PlacedEggs or {}) do
                n1 += 1
            end

            v3 = if p1.Config.PetConfig.Hatchery.Slots <= n1 then "Hatchery full! Hatch an egg first" elseif v2 then "Follow the beam to the <font color=\"#FFC800\">Hatchery</font>" else "Place your egg on a <font color=\"#FFC800\">glowing slot</font>"
        else
            v3 = "Eggs hatch in your <font color=\"#FFC800\">Pond</font>"
        end

        p1.Utils.Messaging.Notification({
            Duration = 3,
            Text = v3,
            Style = if v3 == "Hatchery full! Hatch an egg first" then "Error" else nil
        })
    end
}
