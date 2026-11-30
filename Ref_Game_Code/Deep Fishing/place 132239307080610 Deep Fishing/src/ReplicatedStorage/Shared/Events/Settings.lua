-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local t1 = {
    PartyInvites = true,
    PondVisitors = true
}
local t2 = {
    PartyInvites = {
        Everyone = true,
        Friends = true,
        Noone = true
    },
    PondVisitors = {
        Everyone = true,
        Friends = true,
        Noone = true
    },
    RareCutscene = {
        All = true,
        Exclusive = true,
        Exotic = true,
        None = true
    },
    PondFishSize = {
        Default = true,
        Medium = true,
        Small = true
    },
    WeatherEffects = {
        Auto = true,
        Full = true,
        Light = true
    },
    BaitMode = {
        Auto = true,
        None = true
    }
}

local function isBaitChoice(p1, p2, p3) -- line: 17
    if p2 == "BaitMode" then
        return p1.Content.Item.Bait.Items[p3] ~= nil
    end

    return false
end

local t3 = {
    FishMagnet = "Fish Magnet"
}
local t4 = {}

local function publish(p4, p5) -- line: 27
    -- upvalues: t1 (copy)
    local Profile = p4.Server.ProfileStore:GetProfile(p5, nil, true)

    if Profile then
        local v1 = Profile.Data.Settings or {}

        for v2 in pairs(t1) do
            local v3 = v1[v2]

            if v3 == nil then
                v3 = p4.Config.PlayerDataConfig.Settings[v2]
            end

            p5:SetAttribute(v2, v3)
        end
    end
end

function t4.Server(p6) -- line: 43
    -- upvalues: Players (copy), t1 (copy), t2 (copy), t3 (copy), publish (copy)
    p6.Events.Server("Settings"):Connect(function(p7, p8, p9) -- line: 44
        -- upvalues: p6 (copy), t1 (copy), t2 (copy), t3 (copy)
        if type(p8) == "string" and p9 ~= nil then
            local Profile = p6.Server.ProfileStore:GetProfile(p7)

            if Profile then
                local v4 = p6.Config.PlayerDataConfig.Settings[p8] ~= nil
                local v6 = typeof(p6.Config.PlayerDataConfig.Settings[p8]) == typeof(p9)

                if v4 and v6 then
                    if not (type(p9) ~= "string" or t2[p8] and t2[p8][p9]) and (p8 ~= "BaitMode" or p6.Content.Item.Bait.Items[p9] == nil) then
                        return
                    end

                    local v7 = t3[p8]

                    if v7 and (not Profile.Data.Gamepasses or Profile.Data.Gamepasses[v7] ~= true) then
                        return
                    end

                    if Profile.Data.Settings[p8] ~= p9 then
                        Profile.Data.Settings[p8] = p9
                        Profile:Replicate("Settings")

                        if t1[p8] then
                            p7:SetAttribute(p8, p9)
                        end

                        if p8 == "AutoFeed" and p9 == true then
                            p6.Server.Controllers.Pond:AutoFeedNow(p7, Profile)
                        end

                        if p8 == "PondVisitors" then
                            p6.Server.Controllers.Islands:EnforcePondAccess(p7)
                        end
                    end
                end
            end
        end
    end)

    local function publishWhenLoaded(p10) -- line: 91
        -- upvalues: p6 (copy), publish (copy)
        task.spawn(function() -- line: 92
            -- upvalues: p10 (copy), p6 (copy), publish (copy)
            for _ = 1, 60 do
                if p6.Server.ProfileStore:GetProfile(p10, nil, true) then
                    break
                end

                task.wait(1)
            end

            if p10.Parent then
                publish(p6, p10)
            end
        end)
    end

    Players.PlayerAdded:Connect(publishWhenLoaded)

    for _, player in ipairs(Players:GetPlayers()) do
        task.spawn(function() -- line: 92
            -- upvalues: p6 (copy), player (copy), publish (copy)
            for _ = 1, 60 do
                if p6.Server.ProfileStore:GetProfile(player, nil, true) then
                    break
                end

                task.wait(1)
            end

            if player.Parent then
                publish(p6, player)
            end
        end)
    end
end

return t4
