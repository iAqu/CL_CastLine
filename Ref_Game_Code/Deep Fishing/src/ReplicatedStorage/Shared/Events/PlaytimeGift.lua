-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}
local MoneyLib = require(game:GetService("ReplicatedStorage").Shared.Vendors.MoneyLib)

local function formatNumber(p1) -- line: 7
    -- upvalues: MoneyLib (copy)
    return MoneyLib.DealWithPoints((math.floor(p1)))
end

local function money(p2) -- line: 13
    return string.format("<font color=\"%s\">%s</font>", "#78EB78", p2)
end

local function grantLine(p3, p4) -- line: 17
    -- upvalues: MoneyLib (copy), money (copy)
    if p4.Type == "Currency" then
        local Amount = p4.Amount

        return money("+" .. MoneyLib.DealWithPoints((math.floor(Amount))) .. " Coins")
    end

    if p4.Type == "Potion" then
        local v1 = p3.Config.PotionConfig.Get(p4.Name)

        return v1 and v1.DisplayName or p4.Name .. " Potion"
    end

    local v3 = "+" .. tostring(p4.Amount or 1)

    return string.format("<font color=\"%s\">%s</font>", "#78EB78", v3) .. " " .. tostring(p4.Name)
end

local function played(p5, p6) -- line: 28
    p5.Server.Controllers.Progression.Stats:Flush(p6)

    local Stats = p6.Data.Stats

    return Stats and Stats.SecondsPlayed or 0
end

local function beginStage(p7, p8, p9) -- line: 34
    local Data = p8.Data

    Data.PlaytimeGiftStage = p9
    p7.Server.Controllers.Progression.Stats:Flush(p8)

    local Stats = p8.Data.Stats

    Data.PlaytimeGiftReadyAt = (Stats and Stats.SecondsPlayed or 0) + p7.Config.PlaytimeGiftConfig.Stages[p9].Duration
    p8:Replicate({
        PlaytimeGiftStage = p9,
        PlaytimeGiftReadyAt = Data.PlaytimeGiftReadyAt
    })
end

function t1.Server(p10) -- line: 44
    -- upvalues: grantLine (copy), beginStage (copy)
    p10.Events.Server("PlaytimeGift"):Connect(function(p11, p12) -- line: 45
        -- upvalues: p10 (copy), grantLine (copy), beginStage (copy)
        if p12 ~= "Claim" then
            return
        end

        local Profile = p10.Server.ProfileStore:GetProfile(p11)

        if Profile then
            local PlaytimeGiftConfig = p10.Config.PlaytimeGiftConfig
            local v5 = PlaytimeGiftConfig.Stages[Profile.Data.PlaytimeGiftStage]

            if v5 then
                p10.Server.Controllers.Progression.Stats:Flush(Profile)

                local Stats = Profile.Data.Stats

                if not ((Stats and Stats.SecondsPlayed or 0) < (Profile.Data.PlaytimeGiftReadyAt or 0)) then
                    local t2 = {}

                    for _, v6 in ipairs(v5.Rewards) do
                        local v7 = table.clone(v6)

                        if v7.Casts then
                            v7.Amount = math.max(math.floor(p10.Services.Monetization.MonetizationConfig.ExpectedCoinsPerCast(p10, Profile.Data) * v7.Casts + 0.5), 1)
                            v7.Casts = nil
                        end

                        table.insert(t2, v7)
                    end

                    p10.Server.Controllers.Economy.Reward:BulkGrand(p11, t2)

                    local t3 = {}

                    for _, v10 in ipairs(t2) do
                        table.insert(t3, grantLine(p10, v10))
                    end

                    p10.Utils.Messaging.Notification({
                        Style = "Reward",
                        Sound = "Magic_Logo",
                        Player = p11,
                        Text = "Free Reward: " .. table.concat(t3, " + ") .. "!"
                    })

                    local v11 = Profile.Data.PlaytimeGiftStage + 1

                    if PlaytimeGiftConfig.Stages[v11] then
                        beginStage(p10, Profile, v11)
                    else
                        Profile.Data.PlaytimeGiftStage = -1
                        Profile.Data.PlaytimeGiftReadyAt = 0
                        Profile:Replicate({
                            PlaytimeGiftStage = -1,
                            PlaytimeGiftReadyAt = 0
                        })
                    end
                end
            end
        end
    end)
    task.spawn(function() -- line: 102
        -- upvalues: p10 (copy), beginStage (copy)
        while true do
            task.wait(5)

            for _, v12 in pairs(p10.Server.ProfileStore:GetActiveProfiles()) do
                if v12.Data.Tutorial == 100 and v12.Data.PlaytimeGiftStage == 0 then
                    beginStage(p10, v12, 1)
                end
            end
        end
    end)
end

return t1
