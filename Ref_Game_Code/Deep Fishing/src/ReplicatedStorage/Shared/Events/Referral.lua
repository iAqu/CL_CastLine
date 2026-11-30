-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")

return {
    Server = function(p1) -- Server | line: 5
        -- upvalues: Players (copy)
        p1.Events.Server("Referral"):Connect(function(p2, p3) -- line: 6
            -- upvalues: p1 (copy), Players (copy)
            if p3 ~= "Claim" then
                return
            end

            local Profile = p1.Server.ProfileStore:GetProfile(p2)

            if Profile then
                local function fail(p4) -- line: 19
                    -- upvalues: p2 (copy), p1 (copy)
                    p1.Events.Server("Referral"):Fire(true, p2, "ClaimFailed", p4)
                end

                local ReferralConfig = p1.Config.ReferralConfig
                local Referral = Profile.Data.Referral

                if Referral.LinkedWithUserId == 0 then
                    return fail("NotLinked")
                end

                if Referral.IsClaimed then
                    return fail("AlreadyClaimed")
                end

                if Profile.Data.Stats.SecondsPlayed < ReferralConfig.SecondsToBeEligable then
                    return fail("NotEligible")
                end

                local PlayerByUserId = Players:GetPlayerByUserId(Referral.LinkedWithUserId)

                if not PlayerByUserId then
                    return fail("FriendNotInServer")
                end

                local Profile2 = p1.Server.ProfileStore:GetProfile(PlayerByUserId, nil, true)

                if not Profile2 then
                    return fail("FriendNotInServer")
                end

                if Profile2.Data.Stats.SecondsPlayed < ReferralConfig.SecondsToBeEligable then
                    return fail("FriendNotEligible")
                end

                local Cash = ReferralConfig.Cash
                local t2 = {}
                local t3 = {}

                if Cash > 0 then
                    table.insert(t2, {
                        Type = "Currency",
                        Amount = Cash
                    })
                    table.insert(t3, p1.Vendors.MoneyLib.HandleMoney(Cash))
                end

                if ReferralConfig.ItemName ~= "" then
                    local v1 = p1.Content.Item:FindInfo(ReferralConfig.ItemName)

                    if v1 then
                        table.insert(t2, {
                            Type = v1.Type,
                            Name = v1.Name
                        })
                        table.insert(t3, v1.UIName or v1.Name)
                    else
                        warn("referral_item_missing:", ReferralConfig.ItemName)
                    end
                end

                if ReferralConfig.Bait and ReferralConfig.Bait.Name ~= "" then
                    local v3 = p1.Content.Item:FindInfo(ReferralConfig.Bait.Name)

                    if v3 then
                        table.insert(t2, {
                            Type = v3.Type,
                            Name = v3.Name,
                            Amount = ReferralConfig.Bait.Amount
                        })
                        table.insert(t3, string.format("%dx %s", ReferralConfig.Bait.Amount, v3.UIName or v3.Name))
                    else
                        warn("referral_bait_missing:", ReferralConfig.Bait.Name)
                    end
                end

                Referral.IsClaimed = true
                Profile:Replicate("Referral")

                if #t2 > 0 then
                    p1.Server.Controllers.Economy.Reward:BulkGrand(p2, t2)
                end

                table.insert(t3, string.format("<font color=\"#78EB78\">+%d%% Luck</font>", (math.round(ReferralConfig.PermanentLuckBoost * 100))))
                p1.Utils.Messaging.Notification({
                    Style = "Reward",
                    Duration = 6,
                    Sound = "Magic_Logo",
                    Player = p2,
                    Text = "Referral Reward: " .. table.concat(t3, " + ") .. "!"
                })
                p1.Events.Server("Referral"):Fire(true, p2, "Claimed", Cash)
            end
        end)
    end
}
