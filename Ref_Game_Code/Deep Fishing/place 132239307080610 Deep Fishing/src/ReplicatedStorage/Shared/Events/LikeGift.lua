-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 3
        p1.Events.Server("LikeGift"):Connect(function(p2, p3, p4, p5) -- line: 4
            -- upvalues: p1 (copy)
            if type(p4) == "string" then
                if p3 == "Open" then
                    p1.Server.Controllers.LikeGift:Open(p2, p4)
                elseif p3 == "OpenMany" and p1.Server.Controllers.Fishing.FishingObject:IsCount(p5) then
                    p1.Server.Controllers.LikeGift:OpenMany(p2, p4, p5)
                end
            end
        end)
    end
}
