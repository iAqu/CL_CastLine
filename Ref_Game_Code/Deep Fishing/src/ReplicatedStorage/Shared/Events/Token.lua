-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 5
        local self = setmetatable({}, {
            __mode = "k"
        })

        p1.Events.Server("Token"):Connect(function(p2, p3, p4) -- line: 8
            -- upvalues: p1 (copy), self (copy)
            if p3 == "Redeem" and type(p4) == "string" then
                local elapsed = os.clock()

                if not (elapsed - (self[p2] or 0) < 1) then
                    self[p2] = elapsed

                    local Profile = p1.Server.ProfileStore:GetProfile(p2)

                    if Profile then
                        local v2 = Profile.Data.Inventory[p4]

                        if type(v2) == "table" and v2.Type == "Token" then
                            local v3 = p1.Content.Item.Token:Get(v2.Name, true)
                            local v4 = v3 and p1.Services.Monetization:Get(v3.Pass)

                            if not v4 or v4.Type ~= "Gamepass" then
                                warn(string.format("token_unknown_pass: %s", (tostring(v2.Name))))
                            else
                                local Gifts = p1.Server.Controllers.Monetization.Gifts

                                if Gifts:Holds(Profile.Data, v4) then
                                    p1.Utils.Messaging.Notification({
                                        Style = "Error",
                                        Sound = "Error",
                                        Duration = 3,
                                        Player = p2,
                                        Text = string.format("You already own %s", v4.Name)
                                    })
                                else
                                    local Grant = Gifts.Grant
                                    local t3 = {
                                        GiftId = "Token:" .. p4
                                    }
                                    local ok, result = pcall(Grant, Gifts, Profile, v4, t3)

                                    if not ok then
                                        warn(string.format("token_redeem_grant_failed: %s %s %s", p2.Name, v4.Name, (tostring(result))))
                                    end

                                    if Gifts:Holds(Profile.Data, v4) then
                                        local v5 = v2.Data and tonumber(v2.Data.Amount) or 1
                                        local v6 = v5 <= 1

                                        if v6 then
                                            Profile.Data.Inventory[p4] = nil
                                        else
                                            v2.Data.Amount = v5 - 1
                                        end

                                        if v6 then
                                            v2 = "__nil"
                                        end

                                        Profile:Replicate({
                                            Inventory = {
                                                [p4] = v2
                                            }
                                        })
                                        p1.Utils.Messaging.Notification({
                                            Style = "Success",
                                            Sound = "Magic_Logo",
                                            Confetti = true,
                                            Player = p2,
                                            Text = string.format("<font color=\"#FFC800\">%s</font> Gamepass unlocked!", v4.Name)
                                        })
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
    end
}
