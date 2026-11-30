-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ServerScriptService = game:GetService("ServerScriptService")

return {
    Server = function(p1) -- Server | line: 15
        -- upvalues: Players (copy), ServerScriptService (copy)
        local BloomFilter = p1.Modules.BloomFilter
        local RemoteThrottle = require(ServerScriptService.Modules.RemoteThrottle)

        p1.Events.Server("PondLike"):Connect(function(p2, p3) -- line: 19
            -- upvalues: p1 (copy), BloomFilter (copy), RemoteThrottle (copy), Players (copy)
            if typeof(p3) ~= "number" or p3 % 1 ~= 0 or p3 == p2.UserId or not RemoteThrottle.Allow(p2, "PondLike", 2) then
                return
            end

            local Islands = p1.Server.Controllers.Islands

            if Islands:PondOf(p2) == p3 then
                local Profile = p1.Server.ProfileStore:GetProfile(p2)
                local PlayerByUserId = Players:GetPlayerByUserId(p3)
                local v1 = PlayerByUserId and p1.Server.ProfileStore:GetProfile(PlayerByUserId)

                if Profile and v1 then
                    local PondLikesGiven = Profile.Data.PondLikesGiven
                    local v2 = if type(PondLikesGiven) == "table" and PondLikesGiven.data then BloomFilter.Deserialize(PondLikesGiven) else BloomFilter.forCapacity(10000, 1E-04)

                    if not v2:Test(p3) then
                        v2:Add(p3)
                        Profile.Data.PondLikesGiven = v2:Serialize()
                        Profile:Replicate({
                            PondLikesGiven = Profile.Data.PondLikesGiven
                        })
                        v1.Data.PondLikes = (tonumber(v1.Data.PondLikes) or 0) + 1
                        v1:Replicate({
                            PondLikes = v1.Data.PondLikes
                        })
                        Islands:SetLikes(PlayerByUserId, v1.Data.PondLikes)
                        p1.Utils.Messaging.Notification({
                            Style = "Success",
                            Player = PlayerByUserId,
                            Text = string.format("<font color=\"#FFC800\">%s</font> liked your pond!", p2.DisplayName)
                        })
                        p1.Utils.Messaging.Notification({
                            Style = "Success",
                            Player = p2,
                            Text = string.format("You liked <font color=\"#FFC800\">%s</font>'s pond!", PlayerByUserId.DisplayName)
                        })
                    end
                end
            end
        end)
    end
}
