-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Client = function(p1) -- Client | line: 4
        p1.Events.Client("Upgrades"):Connect(function(p2) -- line: 5
            -- upvalues: p1 (copy)
            if type(p2) == "table" and p2.Type == "Error" then
                p1.Utils.Messaging.Notification({
                    Style = "Error",
                    Duration = 4,
                    Text = p2.Message or "Purchase failed"
                })
            end
        end)
    end,
    Server = function(p3) -- Server | line: 19
        p3.Events.Server("Upgrades"):Connect(function(p4, p5, p6) -- line: 20
            -- upvalues: p3 (copy)
            if p5 ~= "Buy" or type(p6) ~= "string" then
                return
            end

            local UpgradesConfig = p3.Config.UpgradesConfig

            if table.find(UpgradesConfig.Order, p6) then
                local Profile = p3.Server.ProfileStore:GetProfile(p4)

                if Profile then
                    local v1 = UpgradesConfig.KeyForData(Profile.Data)
                    local v2 = UpgradesConfig.LevelOf(Profile.Data, p6, v1)

                    if not (UpgradesConfig.MaxLevelFor(p6, v1) <= v2) then
                        local v3 = UpgradesConfig.GetPrice(p6, v2, v1)
                        local v4 = p3.Config.WorldsConfig.Worlds[v1]
                        local v5 = v4 ~= nil and v4.Currency == p3.Config.CandyConfig.Currency
                        local v6, v7, v8

                        if v5 then
                            v6, v7 = p3.Server.Controllers.Economy.Candy:Spend(p4, Profile, v3, p6)
                        else
                            v8 = (Profile.Data.Cash or 0) < v3
                        end

                        if v5 and v6 or not v5 and not v8 then
                            local v9 = UpgradesConfig.IsMastered(Profile.Data, v1)

                            if not v5 then
                                Profile.Data.Cash -= v3
                            end

                            local v10 = UpgradesConfig.LevelsFor(Profile.Data, v1, true)

                            v10[p6] = UpgradesConfig.NextLevel(p6, v2, v1)

                            if v1 == "World 1" then
                                Profile:Replicate({
                                    Cash = Profile.Data.Cash,
                                    Upgrades = v10
                                })
                            else
                                Profile:Replicate({
                                    Cash = Profile.Data.Cash,
                                    WorldUpgrades = {
                                        [v1] = v10
                                    }
                                })
                            end

                            local Analytics = p3.Server.Controllers.Analytics

                            if not v5 then
                                p3.Server.Controllers.Progression.Stats:Record(Profile, {
                                    CoinsSpent = v3
                                })
                                Analytics:Sink(p4, Profile, v3, Analytics.Transaction.Shop, p6)
                            end

                            Analytics:UpgradeBought(p4, p6, v2 + 1)
                            Analytics:SyncUpgrades(p4, Profile)

                            local Quest = p3.Server.Controllers.Progression.Quest

                            if Quest then
                                Quest:OnUpgradeBought(p4, Profile)
                            end

                            if not v9 and UpgradesConfig.IsMastered(Profile.Data, v1) then
                                p3.Utils.Messaging.Notification({
                                    Style = "Success",
                                    Duration = 6,
                                    Confetti = true,
                                    Player = p4,
                                    Text = "<font color=\"#FFC800\">" .. v1 .. "</font> Mastered! More Secrets and Exotics here"
                                })
                                Analytics:WorldMastered(p4, Profile, v1)
                            end
                        elseif v5 then
                            p3.Events.Server("Upgrades"):Fire(true, p4, {
                                Type = "Error",
                                Message = v7
                            })
                        else
                            p3.Events.Server("Upgrades"):Fire(true, p4, {
                                Type = "Error",
                                Message = "Not enough money"
                            })
                        end
                    end
                end
            end
        end)
    end
}
