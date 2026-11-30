-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 3
        p1.Events.Server("Title"):Connect(function(p2, p3, p4) -- line: 4
            -- upvalues: p1 (copy)
            if p3 == "Equip" then
                p1.Server.Controllers.Progression.Title:Equip(p2, p4)
            elseif p3 == "Unequip" then
                p1.Server.Controllers.Progression.Title:Unequip(p2)
            end
        end)
    end
}
