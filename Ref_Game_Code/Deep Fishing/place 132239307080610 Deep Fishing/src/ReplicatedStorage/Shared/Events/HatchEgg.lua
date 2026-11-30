-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 11
        local RemoteThrottle = require(game:GetService("ServerScriptService").Modules.RemoteThrottle)

        p1.Events.Server("HatchEgg"):Connect(function(p2, p3, p4, p5) -- line: 15
            -- upvalues: p1 (copy), RemoteThrottle (copy)
            if type(p3) == "string" and RemoteThrottle.Allow(p2, "HatchEgg", 8) then
                local Hatchery = p1.Server.Controllers.Hatchery

                if p3 == "Place" then
                    Hatchery:Place(p2, p4)
                elseif p3 == "Hatch" then
                    Hatchery:Hatch(p2, p4)
                elseif p3 == "Done" then
                    Hatchery:Done(p2, p4, p5)
                end
            end
        end)
    end,
    Client = function(_) -- Client | line: 31
    end
}
