-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}
local t2 = {
    NoLost = "No lost streak to restore",
    NoFishing = "Restore your streak where you can fish"
}

local function owned(p1) -- line: 12
    if p1.Data then
        return tonumber(p1.Data.Amount) or 1
    end

    return 1
end

local function spend(p2, p3, p4, p5) -- line: 16
    local v1 = p4.Data and tonumber(p4.Data.Amount) or 1

    if v1 <= p5 then
        p2.Data.Inventory[p3] = nil
    else
        p4.Data.Amount = v1 - p5
    end

    return v1 <= p5
end

local function isCount(p6) -- line: 26
    if type(p6) == "number" and p6 >= 1 then
        return p6 % 1 == 0
    end

    return false
end

function t1.Server(p7) -- line: 30
    -- upvalues: t2 (copy)
    local PotionConfig = p7.Config.PotionConfig
    local self = setmetatable({}, {
        __mode = "k"
    })

    p7.Events.Server("Potion"):Connect(function(p8, p9, p10, p11) -- line: 34
        -- upvalues: p7 (copy), PotionConfig (copy), self (copy), t2 (copy)
        if type(p10) ~= "string" then
            return
        end

        local v3

        if p9 == "Drink" then
            v3 = 1
        else
            if p9 ~= "DrinkMany" or not (type(p11) == "number" and p11 >= 1 and p11 % 1 == 0) then
                return
            end

            v3 = p11
        end

        local elapsed = os.clock()

        if elapsed - (self[p8] or 0) < 0.4 then
            return
        end

        self[p8] = elapsed

        local Profile = p7.Server.ProfileStore:GetProfile(p8)

        if Profile then
            local v4 = Profile.Data.Inventory[p10]

            if type(v4) == "table" and v4.Type == "Potion" and not ((v4.Data and tonumber(v4.Data.Amount) or 1) < v3) then
                local v6 = p7.Content.Item.Potion:Get(v4.Name, true)

                if not v6 or v6.Effect ~= "RestoreStreak" then
                    local v7 = PotionConfig.KeyForItem(v4.Name)
                    local v8 = v7 and PotionConfig.Get(v7)

                    if v8 then
                        if PotionConfig.PausedWorlds[Profile.Data.World] then
                            p7.Utils.Messaging.Notification({
                                Text = "Potions don't work here",
                                Style = "Error",
                                Sound = "Error",
                                Duration = 3,
                                Player = p8
                            })
                        else
                            local v9 = v4.Data and tonumber(v4.Data.Amount) or 1

                            if v9 <= v3 then
                                Profile.Data.Inventory[p10] = nil
                            else
                                v4.Data.Amount = v9 - v3
                            end

                            local v10 = v9 <= v3

                            PotionConfig.Extend(Profile.Data, v7, v8.Duration * v3)

                            if v10 then
                                v4 = "__nil"
                            end

                            Profile:Replicate({
                                Inventory = {
                                    [p10] = v4
                                },
                                Potions = Profile.Data.Potions
                            })
                            p7.Server.Controllers.Analytics:Learned(p8, "Potion", Profile)

                            local v11 = PotionConfig.Remaining(Profile.Data, v7)

                            p7.Utils.Messaging.Notification({
                                Sound = "BubblePop",
                                Player = p8,
                                Text = string.format("%s: <font color=\"%s\">%d min</font> left!", v8.DisplayName, "#78EB78", (math.floor(v11 / 60 + 0.5)))
                            })
                        end
                    else
                        warn(string.format("potion_drink_unknown: %s", (tostring(v4.Name))))
                    end
                elseif p9 == "Drink" then
                    local v13, v14 = p7.Server.Controllers.Progression.Streak:RestoreLost(p8)

                    if v13 then
                        local v15 = v4.Data and tonumber(v4.Data.Amount) or 1

                        if v15 <= 1 then
                            Profile.Data.Inventory[p10] = nil
                        else
                            v4.Data.Amount = v15 - 1
                        end

                        if v15 <= 1 then
                            v4 = "__nil"
                        end

                        Profile:Replicate({
                            Inventory = {
                                [p10] = v4
                            }
                        })
                        p7.Server.Controllers.Analytics:Learned(p8, "Potion", Profile)
                        p7.Utils.Messaging.Notification({
                            Style = "Success",
                            Sound = "BubblePop",
                            Player = p8,
                            Text = string.format("Streak restored: <font color=\"%s\">%d</font>!", "#FF9A22", p8:GetAttribute("Streak") or 0)
                        })
                    else
                        p7.Utils.Messaging.Notification({
                            Style = "Error",
                            Sound = "Error",
                            Duration = 3,
                            Player = p8,
                            Text = t2[v14] or "No lost streak to restore"
                        })
                    end
                end
            end
        end
    end)
end

return t1
