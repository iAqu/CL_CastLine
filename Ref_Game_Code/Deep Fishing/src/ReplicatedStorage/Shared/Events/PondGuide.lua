-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

local function seedIncome(_, p2) -- line: 23
    local Pond = p2.Data.Pond

    if type(Pond) == "table" then
        Pond.PendingIncome = (Pond.PendingIncome or 0) + 250
        p2:Replicate({
            Pond = {
                PendingIncome = Pond.PendingIncome
            }
        })
    end
end

local function completeReward(p3, p4) -- line: 35
    local v1 = p3.Content.Item.Food:Get("Shrimp", true)

    if v1 then
        p3.Server.Controllers.Economy.Reward:Grand(p4, {
            Type = "Food",
            Amount = 1,
            Name = v1.Name
        })
        p3.Utils.Messaging.Notification({
            Style = "Reward",
            Duration = 4,
            Player = p4,
            Text = string.format("Guide reward: <font color=\"#78EB78\">+1</font> %s", v1.UIName or v1.Name)
        })

        return
    end

    warn(string.format("pond_guide_reward_missing: %s", "Shrimp"))
end

function t1.Server(p5) -- line: 63
    -- upvalues: seedIncome (copy), completeReward (copy)
    p5.Events.Server("PondGuide"):Connect(function(p6, p7, p8) -- line: 64
        -- upvalues: p5 (copy), seedIncome (copy), completeReward (copy)
        local Profile = p5.Server.ProfileStore:GetProfile(p6)

        if Profile then
            if p7 == "Seen" then
                if not Profile.Data.PondSeen then
                    Profile.Data.PondSeen = true
                    Profile:Replicate({
                        PondSeen = true
                    })
                    p5.Server.Controllers.Analytics:PondSpotlightShown(p6)
                end
            elseif p7 == "Step" and type(p8) == "number" then
                local v2 = Profile.Data.PondGuide or -1

                if not (v2 >= 100) and p8 == math.max(v2, 0) + 1 then
                    local Pond = p5.Config.WorldsConfig.Get("Pond")

                    if Pond and Profile.Data.World == Pond.UIName then
                        local v3 = if p8 >= 6 then 100 else p8

                        Profile.Data.PondGuide = v3
                        Profile:Replicate({
                            PondGuide = v3
                        })

                        if p8 == 1 then
                            p5.Server.Controllers.Analytics:PondArrived(p6, Profile)
                        end

                        if p8 == 3 then
                            seedIncome(p5, Profile)
                        end

                        if v3 == 100 then
                            completeReward(p5, p6)
                        end

                        p5.Server.Controllers.Analytics:SyncPond(p6, Profile)
                    end
                end
            end
        end
    end)
end

return t1
