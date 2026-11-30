-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ServerScriptService = game:GetService("ServerScriptService")

return {
    Server = function(p1) -- Server | line: 7
        -- upvalues: ServerScriptService (copy)
        local RemoteThrottle = require(ServerScriptService.Modules.RemoteThrottle)
        local WorldsConfig = p1.Config.WorldsConfig
        local World = p1.Config.IceFishingConfig.World

        p1.Events.Server("IceFishing"):Connect(function(p2, p3, p4) -- line: 13
            -- upvalues: p1 (copy), RemoteThrottle (copy), WorldsConfig (copy), World (copy)
            if RemoteThrottle.Allow(p2, "IceFishing", 6) and type(p3) == "string" then
                local Profile = p1.Server.ProfileStore:GetProfile(p2, nil, true)

                if Profile and WorldsConfig.KeyFromUIName(Profile.Data.World or "") == World then
                    local IceFishing = p1.Server.Controllers.IceFishing

                    if p3 == "Sync" then
                        IceFishing:Sync(p2, Profile)
                    elseif p3 == "Start" then
                        IceFishing:Start(p2, Profile)
                    elseif p3 == "Claim" then
                        IceFishing:Claim(p2, Profile)
                    elseif p3 == "Bait" then
                        IceFishing:Bait(p2, Profile, p4)
                    elseif p3 == "Tap" then
                        IceFishing:Tap(p2, Profile, p4)
                    elseif p3 == "SetStage" then
                        IceFishing:SetStage(p2, Profile, p4)
                    elseif p3 == "Buy" then
                        IceFishing:BuyUpgrade(p2, Profile, p4)
                    elseif p3 == "AutoStop" then
                        IceFishing:SetAutoStop(p2, Profile, p4)
                    end
                end
            end
        end)
    end
}
