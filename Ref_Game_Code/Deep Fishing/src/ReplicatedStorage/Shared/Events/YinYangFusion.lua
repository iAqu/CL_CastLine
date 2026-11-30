-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ServerScriptService = game:GetService("ServerScriptService")

return {
    Server = function(p1) -- Server | line: 10
        -- upvalues: Players (copy), ServerScriptService (copy)
        local RemoteThrottle = require(ServerScriptService.Modules.RemoteThrottle)
        local SaveHealth = require(ServerScriptService.Modules.SaveHealth)
        local FusionConfig = p1.Config.FusionConfig
        local YinYangFusion = p1.Events.Server("YinYangFusion")
        local t2 = {}

        local function deny(p2, p3) -- line: 17
            -- upvalues: YinYangFusion (copy)
            YinYangFusion:Fire(true, p2, "Denied", p3)
        end

        local function inWorld(p4) -- line: 21
            -- upvalues: p1 (copy), FusionConfig (copy)
            return p1.Config.WorldsConfig.KeyFromUIName(p4.Data.World or "") == FusionConfig.World
        end

        local function near(p5, p6) -- line: 25
            -- upvalues: FusionConfig (copy)
            local Character = p5.Character
            local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

            if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
                return false
            end

            return (HumanoidRootPart.Position - FusionConfig.Centre).Magnitude <= p6
        end

        local function usable(p7, p8) -- line: 34
            -- upvalues: p1 (copy)
            local v1, v2 = p1.Services.Backpack:CanUseItem(p7, p8, {
                ExpectedType = "Fish",
                AllowLocked = true
            })

            return if v1 then v2 else nil
        end

        local function dropTool(p9, p10) -- line: 39
            -- upvalues: p1 (copy)
            local ToolsDictionary = p1.Services.Backpack:GetToolsDictionary(p9)
            local v3 = ToolsDictionary and ToolsDictionary[p10]

            if not v3 then
                return
            end

            local Character = p9.Character
            local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

            if Humanoid and v3.Parent == Character then
                Humanoid:UnequipTools()
            end

            p1.Server.Controllers.Backpack:CancelToolCleanup(v3)
            v3:Destroy()
        end

        local function forget(p11, p12, p13, p14) -- line: 54
            local v4 = p11.Data[p13]

            if type(v4) == "table" and v4[p14] ~= nil then
                v4[p14] = nil
                p12[p13] = {
                    [p14] = "__nil"
                }
            end
        end

        local function fuse(p15, p16, p17, p18, p19, p20) -- line: 62
            -- upvalues: p1 (copy), FusionConfig (copy), dropTool (copy)
            local v5 = FusionConfig.ResultData(p19, p20)
            local Name = p19.Name

            if type(p19.Data) ~= "table" then
                p19.Data = {}
            end

            local Data2 = p19.Data
            local v6 = tonumber(Data2.Size) or 1
            local v7 = type(p20.Data) == "table" and tonumber(p20.Data.Size) or 1

            Data2.Size = v5.Size
            Data2.Mutation = v5.Mutation
            Data2.Midas = v5.Midas
            Data2.SellMod = v5.SellMod
            Data2.Locked = v5.Locked
            p16.Data.Inventory[p18] = nil

            local t3 = {
                Inventory = {
                    [p17] = {
                        Data = {
                            Size = v5.Size,
                            Mutation = v5.Mutation,
                            Midas = if v5.Midas then v5.Midas else "__nil",
                            SellMod = if v5.SellMod then v5.SellMod else "__nil",
                            Locked = v5.Locked
                        }
                    },
                    [p18] = "__nil"
                }
            }
            local EquippedFish = p16.Data.EquippedFish

            if type(EquippedFish) == "table" and EquippedFish[p18] ~= nil then
                EquippedFish[p18] = nil
                t3.EquippedFish = {
                    [p18] = "__nil"
                }
            end

            local HotbarItems = p16.Data.HotbarItems

            if type(HotbarItems) == "table" and HotbarItems[p18] ~= nil then
                HotbarItems[p18] = nil
                t3.HotbarItems = {
                    [p18] = "__nil"
                }
            end

            local HotbarOrder = p16.Data.HotbarOrder

            if type(HotbarOrder) == "table" and HotbarOrder[p18] ~= nil then
                HotbarOrder[p18] = nil
                t3.HotbarOrder = {
                    [p18] = "__nil"
                }
            end

            local function v8() -- line: 95
                -- upvalues: p15 (copy), p16 (copy), p17 (copy), p18 (copy), t3 (copy), p1 (copy), dropTool (copy)
                p16:Replicate(t3)
                dropTool(p15, p17)
                dropTool(p15, p18)
                p1.Server.Controllers.Backpack:Reconcile(p15)
            end

            local ok, result = pcall(v8)

            if not ok then
                warn(string.format("yinyang_fusion_sync_failed: %s (%s)", p15.Name, (tostring(result))))
            end

            local function v9() -- line: 104
                -- upvalues: p16 (copy), p1 (copy)
                p1.Server.Controllers.Progression.Stats:Record(p16, {
                    YinYangFusions = 1
                })
            end

            local ok2, result2 = pcall(v9)

            if not ok2 then
                warn(string.format("yinyang_fusion_record_failed: %s (%s)", p15.Name, (tostring(result2))))
            end

            return Name, v5.Size, v6, v7
        end

        local function isFirst(p21) -- line: 114
            local Stats = p21.Data.Stats

            return not (type(Stats) == "table" and (tonumber(Stats.YinYangFusions) or 0) > 0)
        end

        local function handle(p22, p23, p24) -- line: 119
            -- upvalues: p1 (copy), SaveHealth (copy), FusionConfig (copy), YinYangFusion (copy), t2 (copy), fuse (copy), Players (copy)
            local Profile = p1.Server.ProfileStore:GetProfile(p22)

            if Profile and type(p23) == "string" and type(p24) == "string" then
                if os.clock() < (t2[p22] or 0) then
                    YinYangFusion:Fire(true, p22, "Denied", "Busy")
                elseif p23 == p24 then
                    YinYangFusion:Fire(true, p22, "Denied", "Same")
                else
                    if p1.Config.WorldsConfig.KeyFromUIName(Profile.Data.World or "") == FusionConfig.World then
                        local Range = FusionConfig.Range
                        local Character = p22.Character
                        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

                        if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") and (HumanoidRootPart.Position - FusionConfig.Centre).Magnitude <= Range then
                            local v11, v12 = p1.Services.Backpack:CanUseItem(p22, p23, {
                                ExpectedType = "Fish",
                                AllowLocked = true
                            })

                            if not v11 then
                                v12 = nil
                            end

                            local v13, v14 = p1.Services.Backpack:CanUseItem(p22, p24, {
                                ExpectedType = "Fish",
                                AllowLocked = true
                            })

                            if not v13 then
                                v14 = nil
                            end

                            if not v12 or not v14 then
                                YinYangFusion:Fire(true, p22, "Denied", "Gone")
                            else
                                local v15 = FusionConfig.Refusal(v12, v14)

                                if v15 then
                                    YinYangFusion:Fire(true, p22, "Denied", v15)
                                else
                                    local IceFishingConfig = p1.Config.IceFishingConfig

                                    if p1.Content.Item.Fish:CanMutate(v12.Name) and not IceFishingConfig.IsIceFish(v12.Name) and not IceFishingConfig.IsIceFish(v14.Name) then
                                        if SaveHealth.IsFailing(p22) then
                                            YinYangFusion:Fire(true, p22, "Denied", "Saving")
                                        else
                                            t2[p22] = os.clock() + FusionConfig.LockSeconds

                                            local Stats = Profile.Data.Stats
                                            local v17 = not (type(Stats) == "table" and (tonumber(Stats.YinYangFusions) or 0) > 0)
                                            local v18, v19, v20, v21 = fuse(p22, Profile, p23, p24, v12, v14)

                                            YinYangFusion:Fire(true, p22, "Fused", {
                                                GUID = p23,
                                                Name = v18,
                                                Size = v19,
                                                YinSize = v20,
                                                YangSize = v21,
                                                First = v17
                                            })
                                            task.spawn(function() -- line: 172
                                                -- upvalues: p22 (copy), Profile (copy)
                                                local function v22() -- line: 173
                                                    -- upvalues: Profile (copy)
                                                    Profile:Save()
                                                end

                                                local ok, result = pcall(v22)

                                                if not ok then
                                                    warn(string.format("yinyang_fusion_save_failed: %s (%s)", p22.Name, (tostring(result))))
                                                end
                                            end)

                                            local Analytics = p1.Server.Controllers.Analytics

                                            if Analytics and Analytics.Fusion then
                                                Analytics:Fusion(p22, v18)
                                            end

                                            local v23 = string.format("%s fused a YinYang %s!", p22.Name, v18)

                                            for _, player in ipairs(Players:GetPlayers()) do
                                                p1.Utils.Messaging.Chat({
                                                    Color = "rgb(255, 214, 120)",
                                                    catchPrefix = true,
                                                    Player = player,
                                                    Text = v23
                                                })
                                            end
                                        end

                                        return
                                    end

                                    YinYangFusion:Fire(true, p22, "Denied", "Unmutatable")
                                end
                            end

                            return
                        end
                    end

                    YinYangFusion:Fire(true, p22, "Denied", "TooFar")
                end
            end
        end

        YinYangFusion:Connect(function(p25, p26, p27, p28) -- line: 197
            -- upvalues: RemoteThrottle (copy), YinYangFusion (copy), handle (copy)
            if RemoteThrottle.Allow(p25, "YinYangFusion", 4) and p26 == "Fuse" then
                local ok, result = pcall(handle, p25, p27, p28)

                if not ok then
                    warn(string.format("yinyang_fusion_failed: %s (%s)", p25.Name, (tostring(result))))
                    YinYangFusion:Fire(true, p25, "Denied", "Gone")
                end
            end
        end)
        Players.PlayerRemoving:Connect(function(p29) -- line: 211
            -- upvalues: t2 (copy)
            t2[p29] = nil
        end)
    end
}
