-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t2 = {
    Roll = "Roll",
    AutoStart = "AutoStart",
    AutoStop = "AutoStop"
}

return {
    Server = function(p1) -- Server | line: 20
        -- upvalues: t2 (copy)
        p1.Events.Server("Enchant"):Connect(function(p2, p3, p4) -- line: 21
            -- upvalues: p1 (copy), t2 (copy)
            if type(p3) == "string" and t2[p3] then
                local Enchant = p1.Server.Controllers.Enchant

                Enchant[t2[p3]](Enchant, p2, p4)
            end
        end)
    end,
    Client = function(p5) -- Client | line: 30
        p5.Events.Client("Enchant"):Connect(function(p6, p7) -- line: 31
            -- upvalues: p5 (copy)
            local Map = p5.Controllers.Map
            local v1 = Map and rawget(Map, "EnchantShrine")

            if v1 then
                if p6 == "Result" then
                    v1:OnResult(p7)
                elseif p6 == "Denied" then
                    v1:OnDenied(p7)
                elseif p6 == "AutoRoll" or p6 == "AutoEnd" then
                    v1:OnAuto(p6, p7)
                end
            end
        end)
    end
}
