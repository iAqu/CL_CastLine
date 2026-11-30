-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

local function near(p1, p2, p3) -- line: 14
    local v1 = p1.Character and p1.Character:FindFirstChild("HumanoidRootPart")

    if p2 == nil or v1 == nil then
        return false
    end

    return (v1.Position - p2).Magnitude <= p3
end

local function anchorOf(p4) -- line: 19
    if not p4 then
        return nil
    end

    local v2 = p4:FindFirstChild("PromptAnchor", true)

    if v2 and v2:IsA("BasePart") then
        return v2.Position
    end

    return if p4:IsA("Model") then p4:GetPivot().Position else nil
end

local function puzzleRoot(p5, p6, p7) -- line: 32
    local v3 = p5.Modules.World.WorldFolder.ForKey(p6)
    local Map = v3 and v3:FindFirstChild("Map")

    return Map and Map:FindFirstChild(p7.Root)
end

local function ensureState(p8, p9) -- line: 38
    local v4 = p8[p9.Data]

    if type(v4) ~= "table" then
        v4 = {
            Unlocked = false,
            Steps = {}
        }
        p8[p9.Data] = v4
    end

    if type(v4.Steps) ~= "table" then
        v4.Steps = {}
    end

    if p9.Goals and type(v4.Progress) ~= "table" then
        v4.Progress = {}
    end

    v4.Unlocked = v4.Unlocked == true

    return v4
end

function t1.Server(p10) -- line: 54
    -- upvalues: anchorOf (copy), ensureState (copy)
    local RemoteThrottle = require(game:GetService("ServerScriptService").Modules.RemoteThrottle)
    local WorldGate = p10.Events.Server("WorldGate")
    local WorldGateConfig = p10.Config.WorldGateConfig

    local function replicate(p11, p12, p13) -- line: 59
        p11:Replicate({
            [p12.Data] = {
                Steps = p13.Steps,
                Unlocked = p13.Unlocked,
                Progress = p13.Progress
            }
        })
    end

    WorldGate:Connect(function(p14, p15, p16, p17) -- line: 63
        -- upvalues: p10 (copy), RemoteThrottle (copy), WorldGate (copy), WorldGateConfig (copy), replicate (copy), anchorOf (copy), ensureState (copy)
        if p15 ~= "Step" and p15 ~= "Finish" and p15 ~= "PourQuote" and p15 ~= "Pour" or type(p16) ~= "string" then
            return
        end

        local v5 = WorldGateConfig.Get(p16)
        local v6 = p10.Config.WorldsConfig.Get(p16)

        if v5 and v6 and RemoteThrottle.Allow(p14, "WorldGate", 6) then
            local Profile = p10.Server.ProfileStore:GetProfile(p14)

            if Profile and Profile.Data.World == v6.UIName then
                local v7 = ensureState(Profile.Data, v5)
                local v8 = p10.Modules.World.WorldFolder.ForKey(p16)
                local Map = v8 and v8:FindFirstChild("Map")
                local v9 = Map and Map:FindFirstChild(v5.Root)

                if p15 == "PourQuote" or p15 == "Pour" then
                    local Pour = WorldGateConfig.GoalStep(v5, "Pour")

                    if Pour and not v7.Unlocked and v7.Steps[Pour] ~= true then
                        local v10 = v9 and v9:FindFirstChild(v5.StepFolder)
                        local v11 = anchorOf(v10 and v10:FindFirstChild(Pour))
                        local StepRadius = v5.StepRadius
                        local v12 = p14.Character and p14.Character:FindFirstChild("HumanoidRootPart")

                        if v11 ~= nil and v12 ~= nil and (v12.Position - v11).Magnitude <= StepRadius then
                            local v13, v14, v15 = p10.Server.Controllers.WorldGate:Pour(p14, Profile, v5, p15 == "Pour")

                            WorldGate:Fire(true, p14, v13, p16, v14, v15)
                        else
                            WorldGate:Fire(true, p14, "Refused", p16, "Come closer!")
                        end
                    end
                elseif p15 == "Step" then
                    if type(p17) == "string" and table.find(v5.Steps, p17) then
                        if v7.Unlocked then
                            WorldGate:Fire(true, p14, "Step", p16, p17, v7.Steps[p17])
                        else
                            local v16 = v9 and v9:FindFirstChild(v5.StepFolder)
                            local v17 = anchorOf(v16 and v16:FindFirstChild(p17))
                            local StepRadius = v5.StepRadius
                            local v18 = p14.Character and p14.Character:FindFirstChild("HumanoidRootPart")

                            if v17 ~= nil and v18 ~= nil and (v18.Position - v17).Magnitude <= StepRadius then
                                if v5.Kind == "Dial" then
                                    v7.Steps[p17] = ((tonumber(v7.Steps[p17]) or 0) + 1) % (v5.Positions or 4)
                                else
                                    if v7.Steps[p17] == true then
                                        WorldGate:Fire(true, p14, "Step", p16, p17, true)

                                        return
                                    end

                                    if not WorldGateConfig.GoalMet(Profile.Data, v5, p17) then
                                        WorldGate:Fire(true, p14, "Refused", p16, WorldGateConfig.NeedText(Profile.Data, v5, p17))

                                        return
                                    end

                                    v7.Steps[p17] = true
                                end

                                local v20 = not v5.Finish and WorldGateConfig.AllDone(v5, v7.Steps)

                                if v20 then
                                    v7.Unlocked = true
                                end

                                replicate(Profile, v5, v7)
                                WorldGate:Fire(true, p14, "Step", p16, p17, v7.Steps[p17])

                                if v20 then
                                    WorldGate:Fire(true, p14, "Unlocked", p16)
                                end
                            else
                                WorldGate:Fire(true, p14, "Refused", p16, "Come closer!")
                            end
                        end
                    end
                elseif v5.Finish and not v7.Unlocked then
                    local v22 = anchorOf(v9 and v9:FindFirstChild(v5.Finish))
                    local FinishRadius = v5.FinishRadius
                    local v23 = p14.Character and p14.Character:FindFirstChild("HumanoidRootPart")

                    if v22 ~= nil and v23 ~= nil and (v23.Position - v22).Magnitude <= FinishRadius then
                        if WorldGateConfig.AllDone(v5, v7.Steps) then
                            v7.Unlocked = true
                            replicate(Profile, v5, v7)
                            WorldGate:Fire(true, p14, "Unlocked", p16)
                        else
                            WorldGate:Fire(true, p14, "Refused", p16, v5.Text.NotReady)
                        end
                    else
                        WorldGate:Fire(true, p14, "Refused", p16, "Come closer!")
                    end
                end
            end
        end
    end)
end

return t1
