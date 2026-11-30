-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local AdService = game:GetService("AdService")
local t1 = {}

local function rewardLine(p1, p2) -- line: 8
    local _ = p2.Name
    local DisplayName

    if p2.Type == "Potion" then
        local v1 = p1.Config.PotionConfig.Get(p2.Name)

        if v1 then
            DisplayName = v1.DisplayName
        end

        if not v1 or not DisplayName then
            DisplayName = p2.Name .. " Potion"
        end
    else
        local Category = p1.Content.Item:GetCategory(p2.Type)
        local v2 = Category and Category:Get(p2.Name, true)

        if v2 then
            DisplayName = v2.UIName
        end

        if not v2 or not DisplayName then
            DisplayName = p2.Name
        end
    end

    return string.format("<font color=\"%s\">+%d</font> %s", "#78EB78", p2.Amount or 1, DisplayName)
end

function t1.Server(p3) -- line: 21
    -- upvalues: Exact (copy), AdService (copy), rewardLine (copy)
    local DailyClaimableConfig = p3.Config.DailyClaimableConfig
    local self = setmetatable({}, {
        __mode = "k"
    })
    local self2 = setmetatable({}, {
        __mode = "k"
    })

    local function sync(p4) -- line: 26
        -- upvalues: DailyClaimableConfig (copy), Exact (copy)
        local v5, v6 = DailyClaimableConfig.Ensure(p4.Data, Exact())

        if v6 then
            p4:Replicate({
                DailyClaimable = v5
            })
        end

        return v5
    end

    local function claim(p5, p6) -- line: 34
        -- upvalues: p3 (copy), DailyClaimableConfig (copy), self (copy), Exact (copy), rewardLine (copy)
        if self[p5] then
            return
        end

        local v7, v8 = DailyClaimableConfig.Ensure(p6.Data, Exact())

        if v8 then
            p6:Replicate({
                DailyClaimable = v7
            })
        end

        local v9 = DailyClaimableConfig.State(v7, Exact())

        if v9 ~= "Free" and v9 ~= "Again" then
            return
        end

        local v10 = DailyClaimableConfig.Find(v7.Reward)

        self[p5] = true

        local function v11() -- line: 47
            -- upvalues: p5 (copy), v10 (copy), p3 (copy)
            p3.Server.Controllers.Economy.Reward:Grand(p5, {
                Type = v10.Type,
                Name = v10.Name,
                Amount = v10.Amount,
                Duration = v10.Duration
            })
        end

        local ok, result = pcall(v11)

        self[p5] = nil

        if not ok then
            warn(string.format("daily_claimable_grant: %s", (tostring(result))))

            return
        end

        if v9 == "Free" then
            v7.Free = true
        else
            v7.AdClaimed = true
        end

        p6:Replicate({
            DailyClaimable = v7
        })
        p3.Utils.Messaging.Notification({
            Style = "Reward",
            Sound = "Magic_Logo",
            Player = p5,
            Text = "Daily Reward: " .. rewardLine(p3, v10) .. "!"
        })
    end

    local function watch(p7, p8) -- line: 76
        -- upvalues: p3 (copy), DailyClaimableConfig (copy), self2 (copy), Exact (copy), AdService (copy)
        if self2[p7] then
            return
        end

        local v12, v13 = DailyClaimableConfig.Ensure(p8.Data, Exact())

        if v13 then
            p8:Replicate({
                DailyClaimable = v12
            })
        end

        if DailyClaimableConfig.State(v12, Exact()) ~= "Ad" then
            return
        end

        local v14 = p3.Services.Monetization:Get(DailyClaimableConfig.ProductName)

        if not v14 or v14.Id == 0 then
            warn("daily_claimable_no_product")
        else
            self2[p7] = true

            local function v16() -- line: 92
                -- upvalues: p7 (copy), v14 (copy), AdService (copy)
                return AdService:ShowRewardedVideoAdAsync(p7, (AdService:CreateAdRewardFromDevProductId(v14.Id)))
            end

            local ok
            local result

            ok, result = pcall(v16)
            self2[p7] = nil

            if not ok then
                warn(string.format("daily_claimable_show: %s", (tostring(result))))
                result = nil
            end

            if result ~= Enum.ShowAdResult.ShowCompleted then
                p3.Utils.Messaging.Notification({
                    Text = "Ad couldn't be shown, try again later",
                    Style = "Error",
                    Duration = 4,
                    Sound = "Error",
                    Player = p7
                })
                p3.Events.Server("DailyClaimable"):Fire(true, p7, "AdFailed")
            end
        end
    end

    p3.Events.Server("DailyClaimable"):Connect(function(p9, p10) -- line: 116
        -- upvalues: p3 (copy), DailyClaimableConfig (copy), claim (copy), watch (copy), Exact (copy)
        local Profile = p3.Server.ProfileStore:GetProfile(p9)

        if Profile then
            if p10 == "Sync" then
                local v18, v19 = DailyClaimableConfig.Ensure(Profile.Data, Exact())

                if v19 then
                    Profile:Replicate({
                        DailyClaimable = v18
                    })
                end
            elseif p10 == "Claim" then
                claim(p9, Profile)
            elseif p10 == "Watch" then
                watch(p9, Profile)
            end
        end
    end)
end

return t1
