-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t2 = {
    Feed = true,
    Open = true
}

return {
    Server = function(p1) -- Server | line: 18
        -- upvalues: t2 (copy)
        p1.Events.Server("BigMouth"):Connect(function(p2, p3) -- line: 19
            -- upvalues: p1 (copy), t2 (copy)
            if type(p3) == "string" and t2[p3] then
                if p3 == "Open" then
                    p1.Server.Controllers.BigMouth:Open(p2)
                else
                    p1.Server.Controllers.BigMouth:Feed(p2)
                end
            end
        end)
    end,
    Client = function(p4) -- Client | line: 31
        p4.Events.Client("BigMouth"):Connect(function(p5, p6) -- line: 32
            -- upvalues: p4 (copy)
            local Map = p4.Controllers.Map
            local v1 = Map and rawget(Map, "BigMouthFish")

            if v1 then
                if p5 == "Result" then
                    v1:OnResult(p6)
                elseif p5 == "Skipped" then
                    v1:OnSkipped(p6)
                elseif p5 == "Denied" then
                    v1:OnDenied(p6)
                end
            end
        end)
    end
}
