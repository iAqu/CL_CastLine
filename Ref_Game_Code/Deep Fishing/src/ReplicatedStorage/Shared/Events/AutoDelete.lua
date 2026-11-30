-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t2 = {
    AutoDelete = false,
    AutoSell = "Auto Sell"
}

return {
    Server = function(p1) -- Server | line: 28
        -- upvalues: t2 (copy)
        p1.Modules.Items.AutoDelete.Verify(p1.Content.Item.Fish.RarityDepth)
        p1.Events.Server("AutoDelete"):Connect(function(p2, p3, p4, p5, p6) -- line: 32
            -- upvalues: p1 (copy), t2 (copy)
            if type(p3) == "string" and t2[p3] ~= nil and type(p4) == "string" then
                local Profile = p1.Server.ProfileStore:GetProfile(p2)

                if not Profile then
                    return
                end

                local v1 = t2[p3]

                if v1 and (Profile.Data.Gamepasses or {})[v1] ~= true then
                    return
                end

                local v2 = Profile.Data[p3]

                if type(v2) ~= "table" then
                    v2 = p1.Config.AutoDeleteConfig.Defaults()
                    Profile.Data[p3] = v2
                end

                if p4 == "Enabled" then
                    v2.Enabled = p5 == true
                    Profile:Replicate({
                        [p3] = {
                            Enabled = v2.Enabled
                        }
                    })
                elseif p4 == "KeepFrom" then
                    if p1.Modules.Items.AutoDelete.IsRarity(p5) and p1.Modules.Items.AutoDelete.IsKeepFrom(p6) then
                        if type(v2.KeepFrom) ~= "table" then
                            v2.KeepFrom = {}
                        end

                        v2.KeepFrom[p5] = p6
                        Profile:Replicate({
                            [p3] = {
                                KeepFrom = {
                                    [p5] = p6
                                }
                            }
                        })
                    end
                else
                    local v3

                    if p4 == "Rarity" then
                        if not p1.Modules.Items.AutoDelete.IsRarity(p5) then
                            return
                        end

                        v3 = "Rarities"
                    else
                        if p4 ~= "Mutation" or not p1.Modules.Items.AutoDelete.IsMutation(p5) then
                            return
                        end

                        v3 = "Mutations"
                    end

                    local v4 = v2[v3]

                    if p6 == true then
                        v4[p5] = true
                    else
                        v4[p5] = nil
                    end

                    local t5 = {}

                    if p6 == true then
                        t5[p5] = true
                    else
                        t5[p5] = "__nil"
                    end

                    Profile:Replicate({
                        [p3] = {
                            [v3] = t5
                        }
                    })
                end
            end
        end)
    end
}
