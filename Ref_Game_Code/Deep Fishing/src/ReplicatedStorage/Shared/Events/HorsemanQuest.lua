-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local WorldFolder = require(ReplicatedStorage.Shared.Modules.World.WorldFolder)
local t1 = {
    Found = function(p1, p2, p3, p4) -- Found | line: 17
        local HorsemanQuestConfig = p1.Config.HorsemanQuestConfig
        local Profile = p1.Server.ProfileStore:GetProfile(p2)

        if Profile and table.find(HorsemanQuestConfig.Pieces, p3) then
            local HorsemanQuest = Profile.Data.HorsemanQuest

            if not HorsemanQuest.Pieces[p3] then
                HorsemanQuest.Pieces[p3] = true

                if p4 then
                    HorsemanQuest.Casts = 0
                end

                Profile:Replicate({
                    HorsemanQuest = HorsemanQuest
                })

                local v1 = string.format("%s the <font color=\"%s\">%s</font>! Ship pieces: %d/%d", if p4 then "Fished up" else "Found", "#FFC800", p3, HorsemanQuestConfig.Found(Profile.Data), #HorsemanQuestConfig.Pieces)

                if not HorsemanQuest.Started then
                    v1 ..= "\nBring it to the Headless Horseman in the Haunted Hollow"
                end

                p1.Utils.Messaging.Notification({
                    Style = "Success",
                    Duration = 6,
                    Sound = "Magic_Logo",
                    Player = p2,
                    Text = v1
                })
            end
        end
    end
}

function t1.Server(p5) -- line: 49
    -- upvalues: WorldFolder (copy), t1 (copy)
    local HorsemanQuestConfig = p5.Config.HorsemanQuestConfig
    local HorsemanQuest = p5.Events.Server("HorsemanQuest")

    HorsemanQuest:Connect(function(p6, p7, ...) -- line: 53
        -- upvalues: p5 (copy), HorsemanQuestConfig (copy), HorsemanQuest (copy), WorldFolder (copy), t1 (copy)
        local Profile = p5.Server.ProfileStore:GetProfile(p6)

        if Profile then
            local HorsemanQuest2 = Profile.Data.HorsemanQuest

            if p7 == "Accept" then
                if HorsemanQuest2.Started or HorsemanQuestConfig.Active then
                    if not HorsemanQuest2.Started then
                        HorsemanQuest2.Started = true
                        Profile:Replicate({
                            HorsemanQuest = HorsemanQuest2
                        })
                    end

                    HorsemanQuest:Fire(true, p6, "Accepted")
                else
                    HorsemanQuest:Fire(true, p6, "Refused")
                end
            elseif p7 == "IntroDone" then
                if not Profile.Data.HalloweenStory then
                    Profile.Data.HalloweenStory = true
                    Profile:Replicate({
                        HalloweenStory = true
                    })
                end
            elseif p7 == "Pickup" then
                local v2 = select(1, ...)
                local v3 = type(v2) == "string" and HorsemanQuestConfig.Placed[v2]
                local v4 = v3 and WorldFolder.ForKey(v3)
                local v5 = v4 and v4:FindFirstChild(HorsemanQuestConfig.MarkerFolder)
                local v6 = v5 and v5:FindFirstChild(v2)
                local v7 = p6.Character and p6.Character:FindFirstChild("HumanoidRootPart")

                if HorsemanQuestConfig.Active and v6 and v6:IsA("Model") and v7 and p5.Config.WorldsConfig.KeyFromUIName(Profile.Data.World or "") == v3 and not ((v7.Position - v6:GetPivot().Position).Magnitude > HorsemanQuestConfig.PickupRange) then
                    t1.Found(p5, p6, v2)
                end
            elseif p7 == "Give" then
                if HorsemanQuestConfig.State(Profile.Data) == "Active" then
                    local v8 = HorsemanQuestConfig.Held(Profile.Data)

                    for _, v9 in ipairs(v8) do
                        HorsemanQuest2.Given[v9] = true
                    end

                    local v10 = HorsemanQuestConfig.Given(Profile.Data) >= #HorsemanQuestConfig.Pieces

                    if #v8 ~= 0 or v10 then
                        HorsemanQuest2.Claimed = v10
                        Profile:Replicate({
                            HorsemanQuest = HorsemanQuest2
                        })

                        local result
                        local v11 = v10

                        if v10 then
                            local function v13() -- line: 128
                                -- upvalues: p6 (copy), p5 (copy), HorsemanQuestConfig (copy)
                                return p5.Server.Controllers.Economy.Reward:Grand(p6, {
                                    Type = "Boat",
                                    Amount = 1,
                                    Name = HorsemanQuestConfig.Boat
                                })
                            end

                            local ok

                            ok, result = pcall(v13)

                            if not ok or type(result) ~= "table" or #result == 0 then
                                warn(string.format("horseman_grant_failed: %s (%s)", p6.Name, (tostring(result))))
                                HorsemanQuest2.Claimed = false
                                v11 = false
                                Profile:Replicate({
                                    HorsemanQuest = HorsemanQuest2
                                })
                            end
                        end

                        HorsemanQuest:Fire(true, p6, "Given", v8, v11)
                    else
                        HorsemanQuest:Fire(true, p6, "Refused")
                    end
                else
                    HorsemanQuest:Fire(true, p6, "Refused")
                end
            end
        end
    end)
end

return t1
