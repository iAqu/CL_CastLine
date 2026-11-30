-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Client = function(p1) -- Client | line: 6
        p1.Events.Client("OfflineNet"):Connect(function(p2) -- line: 7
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
    Server = function(p3) -- Server | line: 21
        p3.Events.Server("OfflineNet"):Connect(function(p4, p5) -- line: 22
            -- upvalues: p3 (copy)
            if p5 == "Nudged" then
                local Profile = p3.Server.ProfileStore:GetProfile(p4)

                if Profile then
                    Profile.Data.OfflineNudgeAt = os.time()
                    Profile:Replicate({
                        OfflineNudgeAt = Profile.Data.OfflineNudgeAt
                    })
                end
            elseif p5 == "Unlock" then
                local Profile = p3.Server.ProfileStore:GetProfile(p4)

                if Profile and Profile.Data.OfflineUnlocked == false then
                    local Offline = p3.Server.Controllers.Offline

                    if Offline:Anchor(Profile.Data) and Offline:InReach(p4, Profile.Data) then
                        Profile.Data.OfflineUnlocked = true
                        Profile:Replicate({
                            OfflineUnlocked = true
                        })
                        p3.Server.Controllers.Analytics:Learned(p4, "Offline", Profile)

                        local Quest = p3.Server.Controllers.Progression.Quest

                        if Quest and p3.Config.MomentsConfig.IsCalm(Profile.Data) then
                            local OnStateChanged = Quest.OnStateChanged
                            local ok, result = pcall(OnStateChanged, Quest, p4, Profile)

                            if not ok then
                                warn(string.format("offline_unlock_quest_failed: %s", (tostring(result))))
                            end
                        end
                    end
                end
            elseif p5 == "Buy" then
                local OfflineConfig = p3.Config.OfflineConfig

                if OfflineConfig.Enabled then
                    local Profile = p3.Server.ProfileStore:GetProfile(p4)

                    if Profile and Profile.Data.OfflineUnlocked ~= false then
                        local v1 = OfflineConfig.LevelFor(Profile.Data)
                        local v2 = OfflineConfig.PriceFor(v1)

                        if v2 then
                            if (Profile.Data.Cash or 0) < v2 then
                                p3.Events.Server("OfflineNet"):Fire(true, p4, {
                                    Type = "Error",
                                    Message = "Not enough money"
                                })
                            else
                                Profile.Data.Cash -= v2
                                Profile.Data.OfflineNetLevel = v1 + 1
                                Profile:Replicate({
                                    Cash = Profile.Data.Cash,
                                    OfflineNetLevel = Profile.Data.OfflineNetLevel
                                })
                                p3.Server.Controllers.Progression.Stats:Record(Profile, {
                                    CoinsSpent = v2
                                })

                                local Analytics = p3.Server.Controllers.Analytics

                                Analytics:Sink(p4, Profile, v2, Analytics.Transaction.Shop, "OfflineNet")
                            end
                        else
                            p3.Events.Server("OfflineNet"):Fire(true, p4, {
                                Type = "Error",
                                Message = "The net is already as big as it gets!"
                            })
                        end
                    end
                end
            end
        end)
    end
}
