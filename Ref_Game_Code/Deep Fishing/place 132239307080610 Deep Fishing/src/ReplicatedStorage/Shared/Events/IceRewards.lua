-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t2 = {
    NotReached = "Need more <font color=\"#7FD8FF\">Ice Shards</font>",
    Claimed = "Already claimed",
    Error = "Something went wrong, try again"
}

return {
    Server = function(p1) -- Server | line: 11
        local RemoteThrottle = require(game:GetService("ServerScriptService").Modules.RemoteThrottle)
        local IceRewardsConfig = p1.Config.IceRewardsConfig
        local IceRewards = p1.Events.Server("IceRewards")

        local function deny(p2, p3) -- line: 16
            -- upvalues: IceRewards (copy)
            IceRewards:Fire(true, p2, "Denied", p3)
        end

        local function grantFor(p4) -- line: 20
            -- upvalues: p1 (copy)
            if p4.Type ~= "Potion" or not p4.Instant then
                return {
                    Type = p4.Type,
                    Name = p4.Name,
                    Amount = p4.Amount
                }
            end

            return {
                Type = "Potion",
                Instant = true,
                Name = p1.Config.PotionConfig.KeyForItem(p4.Name) or p4.Name,
                Amount = p4.Amount
            }
        end

        local function claim(p5, p6, p7) -- line: 32
            -- upvalues: p1 (copy), IceRewardsConfig (copy), IceRewards (copy), grantFor (copy)
            if type(p7) ~= "number" or p7 ~= math.floor(p7) or not IceRewardsConfig.Tiers[p7] then
                return
            end

            local Data = p6.Data

            if IceRewardsConfig.IsClaimed(Data, p7) then
                IceRewards:Fire(true, p5, "Denied", "Claimed")
            elseif IceRewardsConfig.IsReached(Data, p7) then
                local Reward = IceRewardsConfig.Tiers[p7].Reward

                if type(Data.IceRewards) ~= "table" then
                    Data.IceRewards = {}
                end

                local v1 = tostring(p7)

                Data.IceRewards[v1] = true

                local v2 = Reward.Type == "Title"

                if not v2 then
                    local function v3() -- line: 55
                        -- upvalues: p5 (copy), Reward (copy), p1 (copy), grantFor (copy)
                        return p1.Server.Controllers.Economy.Reward:Grand(p5, grantFor(Reward), {
                            Sku = "Ice Rewards"
                        })
                    end

                    local ok, result = pcall(v3)

                    if not ok then
                        warn(string.format("ice_reward_grant: %s tier %d %s %s: %s", p5.Name, p7, Reward.Type, Reward.Name, (tostring(result))))
                        p6:Replicate({
                            IceRewards = Data.IceRewards
                        })
                        IceRewards:Fire(true, p5, "Denied", "Error")

                        return
                    end

                    v2 = type(result) == "table" and #result > 0
                end

                if v2 then
                    p6:Replicate({
                        IceRewards = Data.IceRewards
                    })

                    if Reward.Type == "Title" then
                        p1.Server.Controllers.Progression.Title:Recheck(p5, p6)
                    end

                    IceRewards:Fire(true, p5, "Claimed", p7)
                else
                    Data.IceRewards[v1] = nil
                    IceRewards:Fire(true, p5, "Denied", "Error")
                end
            else
                IceRewards:Fire(true, p5, "Denied", "NotReached")
            end
        end

        IceRewards:Connect(function(p8, p9, p10) -- line: 79
            -- upvalues: p1 (copy), RemoteThrottle (copy), claim (copy)
            if RemoteThrottle.Allow(p8, "IceRewards", 4) then
                local Profile = p1.Server.ProfileStore:GetProfile(p8)

                if Profile and p9 == "Claim" then
                    claim(p8, Profile, p10)
                end
            end
        end)
    end,
    Client = function(p11) -- Client | line: 93
        -- upvalues: t2 (copy)
        local IceRewardsConfig = p11.Config.IceRewardsConfig

        p11.Events.Client("IceRewards"):Connect(function(p12, p13) -- line: 95
            -- upvalues: p11 (copy), IceRewardsConfig (copy), t2 (copy)
            if p12 == "Denied" and t2[p13] then
                p11.Utils.Messaging.Notification({
                    Style = "Error",
                    Sound = "Error",
                    Text = t2[p13]
                })

                return
            end

            if p12 == "Claimed" then
                local v4 = IceRewardsConfig.Tiers[p13]
                local v5 = v4 and v4.Reward

                if not v5 then
                    return
                end

                local v6

                if v5.Type == "Title" then
                    v6 = string.format("Title \"%s\"", v5.Name)
                else
                    local Category = p11.Content.Item:GetCategory(v5.Type)
                    local format, UIName

                    if Category then
                        Category = Category:Get(v5.Name, true)
                        format = string.format
                        UIName = Category and Category.UIName or v5.Name
                    else
                        format = string.format
                        UIName = v5.Name
                    end

                    v6 = format("%s x%d", UIName, v5.Amount or 1)
                end

                p11.Utils.Messaging.Notification({
                    Style = "Reward",
                    Text = "Ice Reward: " .. v6,
                    Confetti = v5.Type == "Title"
                })
            end
        end)
    end
}
