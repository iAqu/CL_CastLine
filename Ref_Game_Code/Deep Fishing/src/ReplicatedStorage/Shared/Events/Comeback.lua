-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local t1 = {}

local function evaluate(p1, p2) -- line: 8
    -- upvalues: Time (copy)
    local ComebackConfig = p1.Config.ComebackConfig
    local Data = p2.Data
    local v1 = Time.Now()

    if Data.ComebackStage > 0 then
        if v1 - Data.ComebackStartedAt > ComebackConfig.ExpireSeconds() then
            Data.ComebackStage = 0
            p2:Replicate({
                ComebackStage = 0
            })
        end
    elseif Data.Tutorial == 100 and not ((Data.Level or 1) < ComebackConfig.MinLevel) then
        local v2 = Data.LastLeave or 0

        if not (v2 <= 0 or v2 <= Data.ComebackStartedAt) then
            local v3 = v1 - v2

            if not (v3 < ComebackConfig.AwaySeconds()) then
                Data.ComebackStage = 1
                Data.ComebackAwayDays = math.floor(v3 / 86400)
                Data.ComebackStartedAt = v1
                Data.ComebackClaimDay = 0
                p2:Replicate({
                    ComebackStage = 1,
                    ComebackClaimDay = 0,
                    ComebackAwayDays = Data.ComebackAwayDays,
                    ComebackStartedAt = v1
                })
            end
        end
    end
end

function t1.Server(p3) -- line: 50
    -- upvalues: Time (copy), evaluate (copy)
    p3.Events.Server("Comeback"):Connect(function(p4, p5) -- line: 51
        -- upvalues: p3 (copy), Time (copy)
        if p5 ~= "Claim" then
            return
        end

        local Profile = p3.Server.ProfileStore:GetProfile(p4)

        if Profile then
            local ComebackConfig = p3.Config.ComebackConfig
            local Data = Profile.Data
            local v5 = Time.Now()

            if ComebackConfig.CanClaim(Data, v5) then
                local ComebackStage = Data.ComebackStage

                if ComebackConfig.Days[ComebackStage + 1] then
                    Data.ComebackStage = ComebackStage + 1
                else
                    Data.ComebackStage = 0
                end

                Data.ComebackClaimDay = ComebackConfig.DayIndex(v5)
                Profile:Replicate({
                    ComebackStage = Data.ComebackStage,
                    ComebackClaimDay = Data.ComebackClaimDay
                })

                local t2 = {}

                for _, v6 in ipairs(ComebackConfig.Days[ComebackStage].Rewards) do
                    table.insert(t2, table.clone(v6))
                end

                p3.Server.Controllers.Economy.Reward:BulkGrand(p4, t2)
                p3.Utils.Messaging.Notification({
                    Style = "Success",
                    Sound = "Magic_Logo",
                    Player = p4,
                    Text = string.format("Welcome back! <font color=\"#FFC800\">Day %d</font> reward claimed", ComebackStage)
                })
            end
        end
    end)
    task.spawn(function() -- line: 90
        -- upvalues: p3 (copy), evaluate (copy)
        while true do
            task.wait(5)

            for _, v7 in pairs(p3.Server.ProfileStore:GetActiveProfiles()) do
                local ok, result = pcall(evaluate, p3, v7)

                if not ok then
                    warn(string.format("[Comeback] evaluate failed: %s", (tostring(result))))
                end
            end
        end
    end)
end

return t1
