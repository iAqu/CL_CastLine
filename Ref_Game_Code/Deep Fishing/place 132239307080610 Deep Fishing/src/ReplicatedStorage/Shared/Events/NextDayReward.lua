-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local NextDayRewardConfig = require(game.ReplicatedStorage.Shared.Config.NextDayRewardConfig)

return {
    Server = function(p1) -- Server | line: 15
        -- upvalues: Time (copy), NextDayRewardConfig (copy)
        p1.Events.Server("NextDayReward"):Connect(function(p2) -- line: 16
            -- upvalues: p1 (copy), Time (copy), NextDayRewardConfig (copy)
            local Profile = p1.Server.ProfileStore:GetProfile(p2)

            if Profile and not Profile.Data.IsNextDayRewardClaimed then
                local NextDayRewardAt = Profile.Data.NextDayRewardAt

                if NextDayRewardAt ~= 0 and not (Time.Now() - NextDayRewardAt < NextDayRewardConfig.WaitSeconds) then
                    Profile.Data.IsNextDayRewardClaimed = true
                    Profile:Replicate({
                        IsNextDayRewardClaimed = true
                    })

                    local v1 = NextDayRewardConfig.RewardSizeMin + math.random() * (NextDayRewardConfig.RewardSizeMax - NextDayRewardConfig.RewardSizeMin)
                    local v2 = p1.Server.Controllers.Economy.Reward:Grand(p2, {
                        Type = "Fish",
                        Name = NextDayRewardConfig.RewardName,
                        Data = {
                            Size = v1
                        }
                    })
                    local Fish = p1.Content.Item.Fish
                    local v3 = Fish:Get(NextDayRewardConfig.RewardName, true)

                    p1.Events.Server("FishesReceivedNotification"):Fire(true, p2, {
                        {
                            Name = NextDayRewardConfig.RewardName,
                            Rarity = v3 and v3.Rarity or "Common",
                            Weight = Fish:GetWeight({
                                Name = NextDayRewardConfig.RewardName,
                                Data = {
                                    Size = v1
                                }
                            })
                        }
                    }, {})

                    local v4 = v2 and v2[1]

                    if v4 and v4.GUID then
                        task.defer(function() -- line: 64
                            -- upvalues: p2 (copy), v4 (copy), p1 (copy)
                            p1.Server.Controllers.Backpack:RequestEquip(p2, v4.GUID, "Equip")
                        end)
                    end

                    p1.Utils.Messaging.Notification({
                        Text = "<font color=\"#FFC800\">BIG FISH</font> claimed!",
                        Style = "Success",
                        Sound = "Magic_Logo",
                        Confetti = true,
                        Player = p2
                    })
                end
            end
        end)
    end
}
