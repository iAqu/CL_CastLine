-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local t2 = {
    Changed = "These pieces just changed",
    TooFar = "Get closer to the stall",
    Bought = "Already bought! Pull the lever for new pieces",
    Full = "Decoration storage full",
    Error = "Something went wrong, coins refunded",
    SpinBusy = "The lever is still spinning",
    SpinFar = "Get closer to the lever",
    SpinCash = "Not enough money"
}

return {
    Server = function(p1) -- Server | line: 18
        -- upvalues: Players (copy)
        local RemoteThrottle = require(game:GetService("ServerScriptService").Modules.RemoteThrottle)
        local PondStallConfig = p1.Config.PondStallConfig
        local DecorStall = p1.Events.Server("DecorStall")
        local t3 = {}

        Players.PlayerRemoving:Connect(function(p2) -- line: 24
            -- upvalues: t3 (copy)
            t3[p2] = nil
        end)

        local function deny(p3, p4) -- line: 28
            -- upvalues: DecorStall (copy)
            DecorStall:Fire(true, p3, "Denied", p4)
        end

        local function interactable() -- line: 32
            -- upvalues: p1 (copy), PondStallConfig (copy)
            local v1 = p1.Modules.World.WorldFolder.ForKey(PondStallConfig.World)

            return v1 and v1:FindFirstChild("Interactable")
        end

        local function near(p5, p6, p7) -- line: 37
            local Character = p5.Character
            local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

            if not (HumanoidRootPart and p6) then
                return false
            end

            return (HumanoidRootPart.Position - p6).Magnitude <= p7
        end

        local function padPosition(p8) -- line: 46
            -- upvalues: p1 (copy), PondStallConfig (copy)
            local v2 = p1.Modules.World.WorldFolder.ForKey(PondStallConfig.World)
            local Interactable = v2 and v2:FindFirstChild("Interactable")
            local v3 = Interactable and Interactable:FindFirstChild(PondStallConfig.Model)
            local Slots = v3 and v3:FindFirstChild("Slots")
            local v4 = Slots and Slots:FindFirstChild("Slot" .. p8)
            local Display = v4 and v4:FindFirstChild("Display")

            return Display and Display.Position
        end

        local function leverPosition() -- line: 55
            -- upvalues: p1 (copy), PondStallConfig (copy)
            local v5 = p1.Modules.World.WorldFolder.ForKey(PondStallConfig.World)
            local Interactable = v5 and v5:FindFirstChild("Interactable")
            local v6 = Interactable and Interactable:FindFirstChild(PondStallConfig.LeverModel)

            return if v6 and v6:IsA("Model") then v6:GetPivot().Position else nil
        end

        local function sync(p9, p10) -- line: 61
            if p10 then
                p9:Replicate({
                    DecorStall = "__nil"
                })
            end

            p9:Replicate({
                Cash = p9.Data.Cash,
                DecorStall = p9.Data.DecorStall
            })
        end

        local function track(p11, p12, p13, p14) -- line: 68
            -- upvalues: p1 (copy)
            local function v7() -- line: 69
                -- upvalues: p11 (copy), p12 (copy), p13 (copy), p14 (copy), p1 (copy)
                p1.Server.Controllers.Progression.Stats:Record(p12, {
                    CoinsSpent = p13
                })

                local Analytics = p1.Server.Controllers.Analytics

                Analytics:Sink(p11, p12, p13, Analytics.Transaction.Shop, p14)
            end

            local ok, result = pcall(v7)

            if not ok then
                warn(string.format("decor_stall_tracking: %s", (tostring(result))))
            end
        end

        local function spin(p15, p16) -- line: 79
            -- upvalues: p1 (copy), PondStallConfig (copy), DecorStall (copy), t3 (copy), sync (copy), track (copy)
            local elapsed = os.clock()

            if t3[p15] and elapsed - t3[p15] < PondStallConfig.SpinSeconds then
                DecorStall:Fire(true, p15, "Denied", "SpinBusy")

                return
            end

            if p16.Data.World == PondStallConfig.World then
                local v8 = p1.Modules.World.WorldFolder.ForKey(PondStallConfig.World)
                local Interactable = v8 and v8:FindFirstChild("Interactable")
                local v9 = Interactable and Interactable:FindFirstChild(PondStallConfig.LeverModel)
                local Position = if not (v9 and v9:IsA("Model")) then nil else v9:GetPivot().Position
                local SpinRange = PondStallConfig.SpinRange
                local Character = p15.Character
                local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

                if HumanoidRootPart and Position and (HumanoidRootPart.Position - Position).Magnitude <= SpinRange then
                    local v10 = PondStallConfig.SpinPrice(p16.Data)

                    if (p16.Data.Cash or 0) < v10 then
                        DecorStall:Fire(true, p15, "Denied", "SpinCash")
                    else
                        t3[p15] = elapsed
                        p16.Data.Cash -= v10

                        local v11 = PondStallConfig.Roll(Random.new())

                        p16.Data.DecorStall = {
                            Offer = v11,
                            Bought = {}
                        }
                        sync(p16, true)
                        DecorStall:Fire(true, p15, "Spun", v11)
                        track(p15, p16, v10, "Decor Spin")
                    end

                    return
                end
            end

            DecorStall:Fire(true, p15, "Denied", "SpinFar")
        end

        local function buy(p17, p18, p19, p20) -- line: 104
            -- upvalues: p1 (copy), PondStallConfig (copy), DecorStall (copy), padPosition (copy), sync (copy), track (copy)
            if type(p19) == "number" and p19 % 1 == 0 and type(p20) == "string" then
                local v12, v13 = PondStallConfig.Offer(p18.Data)
                local v14 = v12 and v12[p19]

                if v14 then
                    if v14 == p20 then
                        if p18.Data.World == PondStallConfig.World then
                            local v15 = padPosition(p19)
                            local BuyRange = PondStallConfig.BuyRange
                            local Character = p17.Character
                            local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

                            if HumanoidRootPart and v15 and (HumanoidRootPart.Position - v15).Magnitude <= BuyRange then
                                local v16 = PondStallConfig.PriceOf(p20)

                                if v16 then
                                    if v13[p20] then
                                        DecorStall:Fire(true, p17, "Denied", "Bought")
                                    elseif p1.Server.Controllers.PondDecor:Room(p18, p20) < 1 then
                                        DecorStall:Fire(true, p17, "Denied", "Full")
                                    elseif (p18.Data.Cash or 0) < v16 then
                                        p1.Utils.Messaging.Notification({
                                            Text = "Not enough money",
                                            Style = "Error",
                                            Sound = "Error",
                                            Player = p17
                                        })
                                    else
                                        local DecorStall2 = p18.Data.DecorStall

                                        if type(DecorStall2.Bought) ~= "table" then
                                            DecorStall2.Bought = {}
                                        end

                                        p18.Data.Cash -= v16
                                        DecorStall2.Bought[p20] = true

                                        local function v17() -- line: 149
                                            -- upvalues: p17 (copy), p20 (copy), p1 (copy)
                                            p1.Server.Controllers.Economy.Reward:Grand(p17, {
                                                Type = "Decoration",
                                                Amount = 1,
                                                Sellable = true,
                                                Name = p20
                                            })
                                        end

                                        local ok, result = pcall(v17)

                                        if ok then
                                            p18:Replicate({
                                                Cash = p18.Data.Cash,
                                                DecorStall = p18.Data.DecorStall
                                            })
                                            DecorStall:Fire(true, p17, "Bought", p19, p20)
                                            track(p17, p18, v16, p20)
                                        else
                                            warn(string.format("decor_stall_grant: %s: %s", p20, (tostring(result))))
                                            p18.Data.Cash += v16
                                            DecorStall2.Bought[p20] = nil
                                            sync(p18, true)
                                            DecorStall:Fire(true, p17, "Denied", "Error")
                                        end
                                    end
                                end

                                return
                            end
                        end

                        DecorStall:Fire(true, p17, "Denied", "TooFar")
                    else
                        DecorStall:Fire(true, p17, "Denied", "Changed")
                    end
                end
            end
        end

        DecorStall:Connect(function(p21, p22, p23, p24) -- line: 165
            -- upvalues: p1 (copy), RemoteThrottle (copy), spin (copy), buy (copy)
            if RemoteThrottle.Allow(p21, "DecorStall", 4) then
                local Profile = p1.Server.ProfileStore:GetProfile(p21)

                if Profile then
                    if p22 == "Spin" then
                        spin(p21, Profile)
                    elseif p22 == "Buy" then
                        buy(p21, Profile, p23, p24)
                    end
                end
            end
        end)
    end,
    Client = function(p25) -- Client | line: 181
        -- upvalues: t2 (copy)
        local PondStallConfig = p25.Config.PondStallConfig

        p25.Events.Client("DecorStall"):Connect(function(p26, p27, p28) -- line: 183
            -- upvalues: p25 (copy), PondStallConfig (copy), t2 (copy)
            if p26 ~= "Denied" or not t2[p27] then
                if p26 == "Bought" and type(p28) == "string" then
                    p25.Utils.Messaging.Notification({
                        Style = "Success",
                        Text = string.format("Bought <font color=\"#FFC800\">%s</font>! Place it in your pond", PondStallConfig.DisplayName(p28))
                    })
                end
            else
                p25.Utils.Messaging.Notification({
                    Style = "Error",
                    Sound = "Error",
                    Text = t2[p27]
                })
            end
        end)
    end
}
