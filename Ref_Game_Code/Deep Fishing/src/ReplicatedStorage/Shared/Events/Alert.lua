-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 6
        p1.Events.Server("Alert"):Connect(function(p2, p3, p4) -- line: 7
            -- upvalues: p1 (copy)
            if p3 == "Seen" and type(p4) == "string" then
                local v1 = p1.Config.AlertConfig.Get(p4)

                if v1 then
                    local Profile = p1.Server.ProfileStore:GetProfile(p2)

                    if Profile then
                        local Alerts = Profile.Data.Alerts

                        if type(Alerts) ~= "table" then
                            Alerts = {}
                            Profile.Data.Alerts = Alerts
                        end

                        local v3 = tonumber(Alerts[p4]) or 0

                        if not ((v1.Times or 1) <= v3) then
                            Alerts[p4] = v3 + 1
                            Profile:Replicate({
                                Alerts = {
                                    [p4] = Alerts[p4]
                                }
                            })
                        end
                    end
                end
            end
        end)
    end
}
