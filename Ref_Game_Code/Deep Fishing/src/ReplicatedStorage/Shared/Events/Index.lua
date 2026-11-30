-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 10
        p1.Events.Server("Index"):Connect(function(p2, p3, p4) -- line: 11
            -- upvalues: p1 (copy)
            if type(p3) ~= "string" then
                return
            end

            local v1 = if p4 == "Items" then "Items" else "Fish"
            local Profile = p1.Server.ProfileStore:GetProfile(p2)
            local v2 = Profile and Profile.Data.Index and Profile.Data.Index[v1]
            local v3 = v2 and v2[p3]

            if v3 and v3.New then
                v3.New = nil
                Profile:Replicate({
                    Index = {
                        [v1] = {
                            [p3] = {
                                New = "__nil"
                            }
                        }
                    }
                })
            end
        end)
    end
}
