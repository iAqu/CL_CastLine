-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local AdService = game:GetService("AdService")
local AnalyticsService = game:GetService("AnalyticsService")
local t1 = {
    Packs = function(p1) -- Packs | line: 6
        local t2 = {}

        for _, v1 in pairs(p1.Services.Monetization.MonetizationConfig._data) do
            if v1.AdReward and v1.Id ~= 0 then
                table.insert(t2, v1)
            end
        end

        table.sort(t2, function(p2, p3) -- line: 13
            return p2.Price < p3.Price
        end)

        return t2
    end
}

function t1.Server(p4) -- line: 19
    -- upvalues: AdService (copy), AnalyticsService (copy), t1 (copy)
    local self = setmetatable({}, {
        __mode = "k"
    })
    local self2 = setmetatable({}, {
        __mode = "k"
    })

    local function isPlatformActive(p5) -- line: 23
        -- upvalues: self (copy), AnalyticsService (copy)
        local v4 = self[p5]

        if v4 ~= nil then
            return v4
        end

        local function v5() -- line: 28
            -- upvalues: p5 (copy), AnalyticsService (copy)
            return AnalyticsService:GetPlayerSegmentsAsync(p5)
        end

        local ok, result = pcall(v5)

        if not ok then
            warn(string.format("ad_reward_segments: %s", (tostring(result))))
            result = nil
        end

        local v6 = result ~= nil and result.HasData == true and result.PlatformSpenderStatus == Enum.PlayerPlatformSpenderStatus.Active

        self[p5] = v6

        return v6
    end

    local function eligiblePack(p6) -- line: 41
        -- upvalues: p4 (copy), isPlatformActive (copy), t1 (copy)
        local Profile = p4.Server.ProfileStore:GetProfile(p6)

        if Profile then
            local Data = Profile.Data

            if not ((Data.Tutorial or 0) < 100) and not ((Data.Stats and Data.Stats.RobuxSpent or 0) > 0) then
                if type(Data.AdRewards) ~= "table" then
                    Data.AdRewards = {}
                end

                if not isPlatformActive(p6) then
                    for _, v7 in ipairs(t1.Packs(p4)) do
                        if not Data.AdRewards[v7.Name] then
                            return v7.Name
                        end
                    end
                end
            end
        end

        return nil
    end

    local function reply(p7) -- line: 67
        -- upvalues: p4 (copy), eligiblePack (copy)
        p4.Events.Server("AdReward"):Fire(true, p7, "Eligible", (eligiblePack(p7)))
    end

    p4.Events.Server("AdReward"):Connect(function(p8, p9, p10) -- line: 71
        -- upvalues: p4 (copy), self2 (copy), eligiblePack (copy), AdService (copy)
        if p9 == "Check" then
            p4.Events.Server("AdReward"):Fire(true, p8, "Eligible", (eligiblePack(p8)))
        elseif p9 == "Watch" and not self2[p8] then
            self2[p8] = true

            local ok, result = pcall(eligiblePack, p8)

            if ok and result and result == p10 then
                local v8 = p4.Services.Monetization:Get(result)

                local function v9() -- line: 89
                    -- upvalues: p8 (copy), v8 (copy), AdService (copy)
                    return AdService:ShowRewardedVideoAdAsync(p8, (AdService:CreateAdRewardFromDevProductId(v8.Id)))
                end

                local ok, result2 = pcall(v9)

                self2[p8] = nil

                if not ok then
                    warn(string.format("ad_reward_show: %s", (tostring(result2))))
                    result2 = nil
                end

                if result2 ~= Enum.ShowAdResult.ShowCompleted then
                    p4.Utils.Messaging.Notification({
                        Text = "Ad couldn't be shown, try again later",
                        Style = "Error",
                        Duration = 4,
                        Sound = "Error",
                        Player = p8
                    })
                    p4.Events.Server("AdReward"):Fire(true, p8, "Eligible", (eligiblePack(p8)))
                end
            else
                self2[p8] = nil
                p4.Events.Server("AdReward"):Fire(true, p8, "Eligible", (eligiblePack(p8)))
            end
        end
    end)
end

return t1
