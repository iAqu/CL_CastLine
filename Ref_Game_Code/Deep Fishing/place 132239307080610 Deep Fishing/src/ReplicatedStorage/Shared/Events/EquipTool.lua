-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 4
        p1.Events.Server("EquipTool"):Connect(function(p2, p3, p4) -- line: 5
            -- upvalues: p1 (copy)
            if type(p3) == "string" then
                local v1 = if p4 == "Equip" or p4 == "Unequip" then p4 else nil

                p1.Server.Controllers.Backpack:RequestEquip(p2, p3, v1)
            end
        end)
    end
}
