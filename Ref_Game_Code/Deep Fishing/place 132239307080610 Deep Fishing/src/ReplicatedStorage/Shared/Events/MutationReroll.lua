-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t2 = {
    Spin = true,
    Skip = true,
    AutoStop = true,
    AutoSeen = true
}

return {
    Server = function(p1) -- Server | line: 21
        -- upvalues: t2 (copy)
        p1.Events.Server("MutationReroll"):Connect(function(p2, p3, ...) -- line: 22
            -- upvalues: p1 (copy), t2 (copy)
            if type(p3) == "string" and t2[p3] then
                local MutationReroll = p1.Server.Controllers.MutationReroll

                if p3 == "Skip" then
                    MutationReroll:Skip(p2)
                elseif p3 == "AutoStop" then
                    MutationReroll:SetAutoStop(p2, ...)
                elseif p3 == "AutoSeen" then
                    MutationReroll:MarkAutoSpinSeen(p2)
                else
                    MutationReroll:Spin(p2, ...)
                end
            end
        end)
    end,
    Client = function(p4) -- Client | line: 41
        p4.Events.Client("MutationReroll"):Connect(function(p5, p6) -- line: 42
            -- upvalues: p4 (copy)
            local Map = p4.Controllers.Map
            local v1 = Map and rawget(Map, "MutationDealer")

            if v1 then
                if p5 == "Result" then
                    v1:OnResult(p6)
                elseif p5 == "Denied" then
                    v1:OnDenied(p6)
                end
            end
        end)
    end
}
