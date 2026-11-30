-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 3
        p1.Events.Server(script.Name):Connect(function(p2, p3, p4) -- line: 7
            -- upvalues: p1 (copy)
            local Streak = p1.Server.Controllers.Progression.Streak

            if p4 == "Station" then
                Streak:HoldForStation(p2, p3 == true)
            elseif p4 == "Menu" then
                Streak:HoldForMenu(p2, p3 == true)
            else
                Streak:HoldForCutscene(p2, p3 == true)
            end
        end)
    end
}
