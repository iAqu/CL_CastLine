-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local BaitLoad = require(game:GetService("ReplicatedStorage").Shared.Modules.Items.BaitLoad)
local t2 = {}

return {
    Server = function(p1) -- Server | line: 13
        -- upvalues: Players (copy), BaitLoad (copy), t2 (copy)
        Players.PlayerRemoving:Connect(function(p2) -- line: 14
            -- upvalues: t2 (copy)
            t2[p2] = nil
        end)
        p1.Events.Server("ConsumeBait"):Connect(function(p3, p4, p5) -- line: 18
            -- upvalues: p1 (copy), BaitLoad (copy), t2 (copy)
            if type(p4) ~= "string" then
                return
            end

            local elapsed = os.clock()

            if not (elapsed - (t2[p3] or (-1e999)) < 0.1) then
                local v1 = if type(p5) == "number" and p5 == p5 then math.clamp(math.floor(p5), 1, 999) else 1
                local Profile = p1.Server.ProfileStore:GetProfile(p3)

                if Profile and not (v1 > 10 and (Profile.Data.Level or 1) < 15) then
                    local v3, v4 = p1.Services.Backpack:CanUseItem(p3, p4, {
                        ExpectedType = "Bait"
                    })

                    if v3 and p1.Content.Item.Bait:Get(v4.Name, true) then
                        local Amount = v4.Data and v4.Data.Amount or 1

                        if not (Amount <= 0) then
                            local v5 = math.min(v1, Amount)

                            t2[p3] = elapsed
                            BaitLoad.Bank(Profile, p4, v4, v5)

                            local Quest = p1.Server.Controllers.Progression.Quest

                            if Quest then
                                Quest:OnBaitUsed(p3, Profile, v5)
                            end

                            local Analytics = p1.Server.Controllers.Analytics

                            if Analytics then
                                Analytics:BaitUsed(p3, Profile, v4.Name, v5)
                            end

                            p1.Utils.Messaging.Notification({
                                Duration = 2,
                                Player = p3,
                                Text = if v5 > 1 then string.format("<font color=\"#FFC800\">%s</font> x%d consumed", v4.Name, v5) else string.format("<font color=\"#FFC800\">%s</font> consumed", v4.Name)
                            })
                        end
                    end
                end
            end
        end)
    end
}
