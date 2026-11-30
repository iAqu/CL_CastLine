-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t2 = {
    Roll = "Roll"
}

return {
    Server = function(p1) -- Server | line: 13
        -- upvalues: t2 (copy)
        p1.Events.Server("Trail"):Connect(function(p2, p3) -- line: 14
            -- upvalues: p1 (copy), t2 (copy)
            if type(p3) == "string" and t2[p3] then
                local Trail = p1.Server.Controllers.Trail

                Trail[t2[p3]](Trail, p2)
            end
        end)
    end,
    Client = function(p4) -- Client | line: 23
        p4.Events.Client("Trail"):Connect(function(p5, p6) -- line: 24
            -- upvalues: p4 (copy)
            local Map = p4.Controllers.Map
            local v1 = Map and rawget(Map, "TrailSpin")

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
