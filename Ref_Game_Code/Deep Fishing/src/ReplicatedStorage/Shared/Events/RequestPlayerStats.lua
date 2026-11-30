-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PlayerStatsView = require(ReplicatedStorage.Shared.Modules.Views.PlayerStatsView)

return {
    Server = function(p1) -- Server | line: 7
        -- upvalues: PlayerStatsView (copy)
        p1.Events.Server("RequestPlayerStats"):Connect(function(_, p3) -- line: 8
            -- upvalues: p1 (copy), PlayerStatsView (copy)
            if type(p3) == "number" then
                local Profile = p1.Server.ProfileStore:GetProfile(tostring(p3), nil, true)

                if Profile then
                    return PlayerStatsView.Build(Profile.Data)
                end
            end

            return {}
        end)
    end
}
