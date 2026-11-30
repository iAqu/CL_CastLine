-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 3
        p1.Events.Server("Ability"):Connect(function(p2, p3, p4) -- line: 4
            -- upvalues: p1 (copy)
            if type(p3) == "string" then
                local Ability = p1.Server.Controllers.Ability

                if p3 == "Roll" then
                    Ability:Roll(p2, p4)
                elseif p3 == "Equip" then
                    Ability:Equip(p2, p4)
                end
            end
        end)
    end,
    Client = function(p5) -- Client | line: 17
        p5.Events.Client("Ability"):Connect(function(p6, p7) -- line: 18
            -- upvalues: p5 (copy)
            local Map = p5.Controllers.Map
            local v1 = Map and rawget(Map, "AbilityStage")

            if v1 then
                if p6 == "Result" then
                    v1:OnResult(p7)
                elseif p6 == "Equipped" then
                    v1:OnEquipped(p7)
                elseif p6 == "Denied" then
                    v1:OnDenied(p7)
                end
            end
        end)
    end
}
