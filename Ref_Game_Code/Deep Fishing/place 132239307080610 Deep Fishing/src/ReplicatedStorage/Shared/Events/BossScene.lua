-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 7
        p1.Events.Server("BossScene"):Connect(function(p2, p3, p4) -- line: 8
            -- upvalues: p1 (copy)
            if p3 == "Seen" and type(p4) == "string" and p1.Config.BossEventConfig.Events[p4] then
                local Profile = p1.Server.ProfileStore:GetProfile(p2)

                if not Profile then
                    return
                end

                local BossScenes = Profile.Data.BossScenes

                if type(BossScenes) ~= "table" then
                    BossScenes = {}
                    Profile.Data.BossScenes = BossScenes
                end

                if not BossScenes[p4] then
                    BossScenes[p4] = true
                    Profile:Replicate({
                        BossScenes = {
                            [p4] = true
                        }
                    })
                end
            end
        end)
    end
}
