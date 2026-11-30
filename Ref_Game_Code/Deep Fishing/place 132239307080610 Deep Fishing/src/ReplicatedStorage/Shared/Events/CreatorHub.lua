-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local GroupService = game:GetService("GroupService")
local Players = game:GetService("Players")
local t1 = {}

local function lookupCreator(p1, p2) -- line: 12
    -- upvalues: GroupService (copy)
    local CreatorHubConfig = p1.Config.CreatorHubConfig
    local GetGroupsAsync = GroupService.GetGroupsAsync
    local UserId = p2.UserId
    local ok, result = pcall(GetGroupsAsync, GroupService, UserId)

    if not ok then
        return nil
    end

    for _, v1 in ipairs(result) do
        if v1.Id == CreatorHubConfig.StarGroupId or v1.Id == p1.Config.GroupId and table.find(CreatorHubConfig.GroupRanks, v1.Rank) then
            return true
        end
    end

    return false
end

local function notify(p3, p4, p5, p6) -- line: 31
    p3.Utils.Messaging.Notification({
        Sound = "Magic_Logo",
        Player = p4,
        Text = p5,
        Style = p6
    })
end

function t1.Server(p7) -- line: 40
    -- upvalues: Time (copy), Players (copy), lookupCreator (copy)
    local t2 = {}
    local t3 = {}

    Players.PlayerRemoving:Connect(function(p8) -- line: 45
        -- upvalues: t2 (copy), t3 (copy)
        t2[p8] = nil
        t3[p8] = nil
    end)

    local function publish(p9, p10, p11) -- line: 50
        -- upvalues: t3 (copy)
        t3[p9] = p11 or nil
        p9:SetAttribute("CreatorVerified", p11 or nil)

        if p10.Data.IsCreator ~= p11 then
            p10.Data.IsCreator = p11
            p10:Replicate({
                IsCreator = p11
            })
        end
    end

    local function check(p12, p13) -- line: 60
        -- upvalues: p7 (copy), t3 (copy), publish (copy), lookupCreator (copy)
        for i = 1, 5 do
            if not p12.Parent then
                return
            end

            local v2 = lookupCreator(p7, p12)

            if v2 ~= nil then
                publish(p12, p13, v2)

                return
            end

            if i < 5 then
                task.wait(5)
            end
        end

        if p12.Parent then
            t3[p12] = nil
            p12:SetAttribute("CreatorVerified", nil)

            if p13.Data.IsCreator ~= false then
                p13.Data.IsCreator = false
                p13:Replicate({
                    IsCreator = false
                })
            end
        end
    end

    task.spawn(function() -- line: 83
        -- upvalues: p7 (copy), t2 (copy), check (copy)
        while true do
            task.wait(5)

            for _, v3 in pairs(p7.Server.ProfileStore:GetActiveProfiles()) do
                local _player_object = v3._player_object

                if _player_object and not t2[_player_object] then
                    t2[_player_object] = true
                    task.spawn(check, _player_object, v3)
                end
            end
        end
    end)
    p7.Events.Server("CreatorHub"):Connect(function(p14, p15) -- line: 96
        -- upvalues: p7 (copy), t3 (copy), Time (copy), Players (copy)
        local Profile = p7.Server.ProfileStore:GetProfile(p14)

        if Profile then
            local Data = Profile.Data

            if t3[p14] then
                local CreatorHubConfig = p7.Config.CreatorHubConfig
                local v4 = CreatorHubConfig.Week(Time.Now())

                if p15 == "Drop" then
                    if Data.CreatorDropWeek ~= v4 then
                        Data.CreatorDropWeek = v4
                        Profile:Replicate({
                            CreatorDropWeek = v4
                        })

                        local t4 = {}

                        for _, v5 in ipairs(CreatorHubConfig.WeeklyDrop) do
                            table.insert(t4, table.clone(v5))
                        end

                        p7.Server.Controllers.Economy.Reward:BulkGrand(p14, t4)
                        p7.Utils.Messaging.Notification({
                            Text = "<font color=\"#FFC800\">Weekly Creator Drop</font> claimed!",
                            Style = "Success",
                            Sound = "Magic_Logo",
                            Player = p14
                        })
                    end
                elseif p15 == "Luck" then
                    if Data.CreatorLuckWeek ~= v4 then
                        local v6 = workspace:GetAttribute("ServerLuck") or 1

                        if CreatorHubConfig.ServerLuck <= v6 then
                            local v7 = string.format("Server already has x%d Luck. Boost kept", v6)

                            p7.Utils.Messaging.Notification({
                                Style = "Warning",
                                Sound = "Magic_Logo",
                                Player = p14,
                                Text = v7
                            })
                        else
                            Data.CreatorLuckWeek = v4
                            Profile:Replicate({
                                CreatorLuckWeek = v4
                            })
                            workspace:SetAttribute("ServerLuck", CreatorHubConfig.ServerLuck)
                            workspace:SetAttribute("ServerInterval", p7.Services.ServerLuck.DurationFor(CreatorHubConfig.ServerLuck))

                            for _, player in ipairs(Players:GetPlayers()) do
                                local v8 = string.format("%s started <font color=\"#FFC800\">x%d Server Luck</font>!", p14.DisplayName, CreatorHubConfig.ServerLuck)

                                p7.Utils.Messaging.Notification({
                                    Style = "Success",
                                    Sound = "Magic_Logo",
                                    Player = player,
                                    Text = v8
                                })
                            end
                        end
                    end
                elseif p15 == "Skin" then
                    if Data.IsCreatorSkinClaimed or CreatorHubConfig.Skin == "" then
                        return
                    end

                    Data.IsCreatorSkinClaimed = true
                    Profile:Replicate({
                        IsCreatorSkinClaimed = true
                    })
                    p7.Server.Controllers.Economy.Reward:Grand(p14, {
                        Type = "Skin",
                        Name = CreatorHubConfig.Skin
                    })

                    local v9 = string.format("<font color=\"#FFC800\">%s</font> claimed!", CreatorHubConfig.Skin)

                    p7.Utils.Messaging.Notification({
                        Style = "Success",
                        Sound = "Magic_Logo",
                        Player = p14,
                        Text = v9
                    })
                end
            end
        end
    end)
end

return t1
