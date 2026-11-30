-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 3
        local RemoteThrottle = require(game:GetService("ServerScriptService").Modules.RemoteThrottle)
        local Raid = p1.Events.Server("Raid")

        Raid:Connect(function(p2, p3) -- line: 7
            -- upvalues: p1 (copy), RemoteThrottle (copy), Raid (copy)
            if p3 == "Sync" and RemoteThrottle.Allow(p2, "Raid", 1) then
                Raid:Fire(true, p2, "Points", p1.Server.Controllers.Raid:Contribution(p2), false)
            end
        end)
    end
}
