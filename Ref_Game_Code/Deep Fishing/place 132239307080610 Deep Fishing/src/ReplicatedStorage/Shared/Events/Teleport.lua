-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 3
        p1.Events.Server("Teleport"):Connect(function(p2, p3) -- line: 4
            -- upvalues: p1 (copy)
            p1.Server.Controllers.Islands:Teleport(p2, p3)
        end)
    end
}
