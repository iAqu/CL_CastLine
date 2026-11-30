-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local t1 = {}

local function rewardLine(p1, p2) -- line: 6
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

    local v3 = if p2.Type == "Currency" then p1.Vendors.MoneyLib.DealWithPoints(p2.Amount) else tostring(p2.Amount or 1)

    return string.format("<font color=\"%s\">+%s</font> %s", "#78EB78", v3, DisplayName)
end

function t1.Server(p3) -- line: 20
    -- upvalues: Exact (copy), rewardLine (copy)
    local DailyRewardsConfig = p3.Config.DailyRewardsConfig
    local self = setmetatable({}, {
        __mode = "k"
    })

    local function ensure(p4) -- line: 24
        -- upvalues: DailyRewardsConfig (copy), Exact (copy)
        local DailyRewards = p4.Data.DailyRewards

        if type(DailyRewards) == "table" then
            return DailyRewards
        end

        local Stats = p4.Data.Stats
        local v6 = DailyRewardsConfig.Migrate(Stats and Stats.FirstJoin or 0, Exact())

        p4.Data.DailyRewards = v6
        p4:Replicate({
            DailyRewards = v6
        })

        return v6
    end

    local function resolve(p5, p6) -- line: 36
        -- upvalues: p3 (copy)
        if not p6.Casts then
            return p6
        end

        local v7 = p3.Services.Monetization.MonetizationConfig.ExpectedCoinsPerCast(p3, p5.Data)

        return {
            Type = p6.Type,
            Name = p6.Name,
            Amount = math.max(math.floor(v7 * p6.Casts + 0.5), 1)
        }
    end

    local function claimOne(p7, p8, p9, p10) -- line: 44
        -- upvalues: p3 (copy), DailyRewardsConfig (copy), resolve (copy)
        local v10 = p9.Claimed + 1
        local t5 = {}

        for _, v11 in ipairs(DailyRewardsConfig.Rewards(v10)) do
            table.insert(t5, (resolve(p8, v11)))
        end

        local function v13() -- line: 51
            -- upvalues: p7 (copy), t5 (copy), p3 (copy)
            for _, v14 in ipairs(t5) do
                p3.Server.Controllers.Economy.Reward:Grand(p7, {
                    Type = v14.Type,
                    Name = v14.Name,
                    Amount = v14.Amount,
                    Duration = v14.Duration
                })
            end
        end

        local ok, result = pcall(v13)

        if ok then
            p9.Claimed = v10

            if v10 == DailyRewardsConfig.NormalDays then
                p9.Day7 = true
            end

            if p9.Unlocked < v10 then
                p9.Unlocked = v10
            end

            if p9.Claimed >= p9.Unlocked then
                p9.LastClaim = p10
            end

            return t5
        end

        warn(string.format("daily_rewards_grant: %s", (tostring(result))))

        return nil
    end

    local function backfillDay7(p11, p12, p13) -- line: 79
        -- upvalues: p3 (copy), DailyRewardsConfig (copy), self (copy), rewardLine (copy)
        if self[p11] or p13.Day7 or p13.Claimed < DailyRewardsConfig.NormalDays then
            return
        end

        p13.Day7 = true

        local v15 = DailyRewardsConfig.Reward(DailyRewardsConfig.NormalDays)

        if not p3.Content.Item:GetCategory(v15.Type):Owns(p12.Data, v15.Name) then
            local function v16() -- line: 87
                -- upvalues: p11 (copy), v15 (copy), p3 (copy)
                p3.Server.Controllers.Economy.Reward:Grand(p11, {
                    Type = v15.Type,
                    Name = v15.Name,
                    Amount = v15.Amount
                })
            end

            local ok, result = pcall(v16)

            if not ok then
                p13.Day7 = nil
                warn(string.format("daily_rewards_day7_backfill: %s", (tostring(result))))

                return
            end

            p3.Utils.Messaging.Notification({
                Style = "Reward",
                Sound = "Magic_Logo",
                Player = p11,
                Text = string.format("Day %d: %s!", DailyRewardsConfig.NormalDays, rewardLine(p3, v15))
            })
        end

        p12.Data.DailyRewards = p13
        p12:Replicate({
            DailyRewards = p13
        })
    end

    local function claim(p14, p15, p16) -- line: 107
        -- upvalues: p3 (copy), DailyRewardsConfig (copy), self (copy), ensure (copy), claimOne (copy), Exact (copy)
        if self[p14] then
            return
        end

        local v17 = ensure(p15)
        local v18 = Exact()

        if not DailyRewardsConfig.CanClaim(v17, v18) then
            return
        end

        local v20 = math.max(v17.Unlocked, v17.Claimed + 1)
        local v24 = math.clamp(math.floor(if type(p16) ~= "number" or p16 ~= p16 then v17.Claimed + 1 else p16), v17.Claimed + 1, v20)

        self[p14] = true

        local v25 = false

        while v17.Claimed < v24 and DailyRewardsConfig.CanClaim(v17, v18) and p14.Parent ~= nil and claimOne(p14, p15, v17, v18) do
            v25 = true
        end

        self[p14] = nil

        if v25 and p14.Parent ~= nil then
            p15.Data.DailyRewards = v17
            p15:Replicate({
                DailyRewards = v17
            })
            p3.Server.Controllers.Analytics:Learned(p14, "DailyReward", p15)
        end
    end

    p3.Events.Server("DailyRewards"):Connect(function(p17, p18, p19) -- line: 141
        -- upvalues: p3 (copy), ensure (copy), backfillDay7 (copy), claim (copy)
        local Profile = p3.Server.ProfileStore:GetProfile(p17, nil, true)

        if Profile then
            if p18 == "Sync" then
                backfillDay7(p17, Profile, (ensure(Profile)))
            elseif p18 == "Claim" then
                claim(p17, Profile, p19)
            end
        end
    end)
end

return t1
