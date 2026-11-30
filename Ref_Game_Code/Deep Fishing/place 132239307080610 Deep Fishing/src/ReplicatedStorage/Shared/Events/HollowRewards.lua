-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t2 = {
    NotReached = "Need more <font color=\"#FFC800\">Candy Corn</font>",
    Claimed = "Already claimed",
    PondFull = "Decoration storage full",
    Error = "Something went wrong, try again"
}

return {
    Server = function(p1) -- Server | line: 15
        local RemoteThrottle = require(game:GetService("ServerScriptService").Modules.RemoteThrottle)
        local HollowRewardsConfig = p1.Config.HollowRewardsConfig
        local HollowRewards = p1.Events.Server("HollowRewards")

        local function deny(p2, p3) -- line: 20
            -- upvalues: HollowRewards (copy)
            HollowRewards:Fire(true, p2, "Denied", p3)
        end

        local function claim(p4, p5, p6) -- line: 24
            -- upvalues: p1 (copy), HollowRewardsConfig (copy), HollowRewards (copy)
            if type(p6) ~= "number" or p6 ~= math.floor(p6) or not HollowRewardsConfig.Tiers[p6] then
                return
            end

            local Data = p5.Data

            if HollowRewardsConfig.IsClaimed(Data, p6) then
                HollowRewards:Fire(true, p4, "Denied", "Claimed")
            elseif HollowRewardsConfig.IsReached(Data, p6) then
                local Reward = HollowRewardsConfig.Tiers[p6].Reward

                if Reward.Type ~= "Decoration" or not (p1.Server.Controllers.PondDecor:Room(p5, Reward.Name) < (Reward.Amount or 1)) then
                    if type(Data.HollowRewards) ~= "table" then
                        Data.HollowRewards = {}
                    end

                    local v1 = tostring(p6)

                    Data.HollowRewards[v1] = true

                    local v2 = Reward.Type == "Title"

                    if not v2 then
                        local function v3() -- line: 51
                            -- upvalues: p4 (copy), Reward (copy), p1 (copy)
                            return p1.Server.Controllers.Economy.Reward:Grand(p4, {
                                Type = Reward.Type,
                                Name = Reward.Name,
                                Amount = Reward.Amount,
                                Data = Reward.Data
                            })
                        end

                        local ok, result = pcall(v3)

                        if not ok then
                            warn(string.format("hollow_reward_grant: %s tier %d %s %s: %s", p4.Name, p6, Reward.Type, Reward.Name, (tostring(result))))
                            p5:Replicate({
                                HollowRewards = Data.HollowRewards
                            })
                            HollowRewards:Fire(true, p4, "Denied", "Error")

                            return
                        end

                        v2 = type(result) == "table" and #result > 0
                    end

                    if v2 then
                        p5:Replicate({
                            HollowRewards = Data.HollowRewards
                        })

                        if Reward.Type == "Title" then
                            p1.Server.Controllers.Progression.Title:Recheck(p4, p5)
                        end

                        HollowRewards:Fire(true, p4, "Claimed", p6)
                    else
                        Data.HollowRewards[v1] = nil
                        HollowRewards:Fire(true, p4, "Denied", "Error")
                    end
                else
                    HollowRewards:Fire(true, p4, "Denied", "PondFull")
                end
            else
                HollowRewards:Fire(true, p4, "Denied", "NotReached")
            end
        end

        HollowRewards:Connect(function(p7, p8, p9) -- line: 82
            -- upvalues: p1 (copy), RemoteThrottle (copy), claim (copy)
            if RemoteThrottle.Allow(p7, "HollowRewards", 4) then
                local Profile = p1.Server.ProfileStore:GetProfile(p7)

                if Profile and p8 == "Claim" then
                    claim(p7, Profile, p9)
                end
            end
        end)
    end,
    Client = function(p10) -- Client | line: 96
        -- upvalues: t2 (copy)
        local HollowRewardsConfig = p10.Config.HollowRewardsConfig

        p10.Events.Client("HollowRewards"):Connect(function(p11, p12) -- line: 98
            -- upvalues: p10 (copy), HollowRewardsConfig (copy), t2 (copy)
            if p11 == "Denied" and t2[p12] then
                p10.Utils.Messaging.Notification({
                    Style = "Error",
                    Sound = "Error",
                    Text = t2[p12]
                })

                return
            end

            if p11 == "Claimed" then
                local v4 = HollowRewardsConfig.Tiers[p12]
                local v5 = v4 and v4.Reward

                if not v5 then
                    return
                end

                local Name = v5.Name

                if v5.Type == "Title" or v5.Type == "Pet" then
                    if v5.Type == "Title" then
                        Name = string.format("Title \"%s\"", v5.Name)
                    end
                else
                    local Category = p10.Content.Item:GetCategory(v5.Type)
                    local format, UIName

                    if Category then
                        Category = Category:Get(v5.Name, true)
                        format = string.format
                        UIName = Category and Category.UIName or v5.Name
                    else
                        format = string.format
                        UIName = v5.Name
                    end

                    Name = format("%s x%d", UIName, v5.Amount or 1)
                end

                p10.Utils.Messaging.Notification({
                    Style = "Reward",
                    Text = "Hollow Reward: " .. Name,
                    Confetti = v5.Type == "Pet" or v5.Type == "Title"
                })
            end
        end)
    end
}
