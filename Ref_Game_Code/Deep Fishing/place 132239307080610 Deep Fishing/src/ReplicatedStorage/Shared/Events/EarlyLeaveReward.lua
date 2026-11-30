-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 3
        p1.Events.Server("EarlyLeaveReward"):Connect(function(p2, p3) -- line: 4
            -- upvalues: p1 (copy)
            if p3 ~= "Claim" and p3 ~= "Seen" and p3 ~= "ChestDropped" then
                return
            end

            local Profile = p1.Server.ProfileStore:GetProfile(p2)

            if Profile then
                local EarlyLeaveRewardConfig = p1.Config.EarlyLeaveRewardConfig

                if p3 == "ChestDropped" then
                    local StayChest = p1.Server.Controllers.StayChest

                    if StayChest then
                        StayChest:Start(p2)
                    end
                elseif p3 == "Seen" then
                    if not Profile.Data.IsEarlyLeaveRewardSeen and not Profile.Data.IsEarlyLeaveRewardClaimed then
                        Profile.Data.IsEarlyLeaveRewardSeen = true
                        Profile:Replicate({
                            IsEarlyLeaveRewardSeen = true
                        })

                        if EarlyLeaveRewardConfig.LuckPotion and EarlyLeaveRewardConfig.CanGrantLuck(Profile.Data) then
                            p1.Server.Controllers.Economy.Reward:Grand(p2, {
                                Type = "Potion",
                                Name = EarlyLeaveRewardConfig.LuckPotion
                            }, {
                                Sku = "Early Leave Reward"
                            })

                            local StayChest = p1.Server.Controllers.StayChest

                            if StayChest then
                                StayChest:Arm(p2)
                            end
                        end
                    end
                elseif EarlyLeaveRewardConfig.CanClaim(Profile.Data) then
                    local v1 = p1.Content.FishingObjects:Get(EarlyLeaveRewardConfig.CageName, true)

                    if v1 then
                        Profile.Data.IsEarlyLeaveRewardClaimed = true
                        Profile:Replicate({
                            IsEarlyLeaveRewardClaimed = true
                        })

                        local FishingObject = p1.Server.Controllers.Fishing.FishingObject

                        if FishingObject:OpenCage(p2, Profile, v1) then
                            local t1 = {}
                            local t2 = {}
                            local Coins = EarlyLeaveRewardConfig.Coins

                            if Coins then
                                local v2 = Coins[1] + math.random() * (Coins[2] - Coins[1])
                                local v5 = math.max(math.floor(FishingObject:PerCast(Profile.Data) * v2 + 0.5), 1)

                                table.insert(t1, {
                                    Type = "Currency",
                                    Amount = v5
                                })
                                table.insert(t2, string.format("<font color=\"#78EB78\">$%s</font>", p1.Vendors.MoneyLib.HandleMillion(v5)))
                            end

                            local BaitAmount = EarlyLeaveRewardConfig.BaitAmount

                            if BaitAmount then
                                local v6 = FishingObject:PickBait(EarlyLeaveRewardConfig.BaitTier or 0.5)

                                if v6 then
                                    local v7 = math.random(BaitAmount[1], BaitAmount[2])

                                    table.insert(t1, {
                                        Type = "Bait",
                                        Name = v6,
                                        Amount = v7
                                    })
                                    table.insert(t2, string.format("%dx %s", v7, v6))
                                end
                            end

                            if #t1 > 0 then
                                p1.Server.Controllers.Economy.Reward:BulkGrand(p2, t1, {
                                    Sku = "Early Leave Reward"
                                })
                                p1.Utils.Messaging.Notification({
                                    Style = "Reward",
                                    Duration = 6,
                                    Sound = "Magic_Logo",
                                    Player = p2,
                                    Text = "The cage also held " .. table.concat(t2, " + ") .. "!"
                                })
                            end

                            p1.Events.Server("EarlyLeaveReward"):Fire(true, p2, "Claimed")
                        else
                            Profile.Data.IsEarlyLeaveRewardClaimed = false
                            Profile:Replicate({
                                IsEarlyLeaveRewardClaimed = false
                            })
                        end
                    else
                        warn("early_leave_cage_missing:", EarlyLeaveRewardConfig.CageName)
                    end
                end
            end
        end)
    end
}
