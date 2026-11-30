-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local t2 = {
    Away = "The Traveling Merchant has left",
    Expired = "The Traveling Merchant's stock changed",
    TooFar = "Get closer to the Traveling Merchant",
    SoldOut = "Sold out",
    FragmentsFull = "You already have enough fragments",
    Error = "Something went wrong, coins refunded"
}

return {
    Server = function(p1) -- Server | line: 17
        -- upvalues: Exact (copy)
        local RemoteThrottle = require(game:GetService("ServerScriptService").Modules.RemoteThrottle)
        local MerchantConfig = p1.Config.MerchantConfig
        local Merchant = p1.Events.Server("Merchant")

        local function deny(p2, p3) -- line: 22
            -- upvalues: Merchant (copy)
            Merchant:Fire(true, p2, "Denied", p3)
        end

        local function shopWorld(p4) -- line: 26
            -- upvalues: p1 (copy), MerchantConfig (copy)
            return MerchantConfig.ShopFor(p1.Config.WorldsConfig.KeyFromUIName(p4.Data.World or ""))
        end

        local function nearSpot(p5, p6) -- line: 30
            -- upvalues: p1 (copy), MerchantConfig (copy)
            local Character = p5.Character
            local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
            local v1 = p1.Modules.World.WorldFolder.ForKey(p6)
            local v2 = MerchantConfig.AlwaysOpen[p6]
            local v3

            if v2 then
                local Interactable = v1 and v1:FindFirstChild("Interactable")
                local v4 = Interactable and Interactable:FindFirstChild(v2.Model)

                v3 = v4 and v4:GetPivot().Position
            else
                local v5 = v1 and v1:FindFirstChild(MerchantConfig.Island)
                local MerchantSpot = v5 and v5:FindFirstChild("MerchantSpot")

                v3 = MerchantSpot and MerchantSpot.Position
            end

            if not (HumanoidRootPart and v3) then
                return false
            end

            return (HumanoidRootPart.Position - v3).Magnitude <= 40
        end

        local function open(p7, p8) -- line: 51
            -- upvalues: p1 (copy), MerchantConfig (copy), Merchant (copy), Exact (copy)
            local v6 = MerchantConfig.ShopFor(p1.Config.WorldsConfig.KeyFromUIName(p8.Data.World or ""))
            local v7 = MerchantConfig.Window(Exact(), v6)

            if v7.Present then
                local v8, v9, v10 = MerchantConfig.Ensure(p1, p7, p8.Data, v7.Visit, v6)

                if v10 then
                    p8:Replicate({
                        Merchants = {
                            [v6] = v8
                        }
                    })
                elseif v9 then
                    p8:Replicate({
                        Merchants = {
                            [v6] = "__nil"
                        }
                    })
                    p8:Replicate({
                        Merchants = {
                            [v6] = v8
                        }
                    })
                end
            else
                Merchant:Fire(true, p7, "Denied", "Away")
            end
        end

        local function buy(p9, p10, p11, p12, p13) -- line: 67
            -- upvalues: p1 (copy), MerchantConfig (copy), Merchant (copy), nearSpot (copy), Exact (copy)
            if type(p12) ~= "number" or p12 ~= math.floor(p12) then
                return
            end

            p13 = p13 or 1

            if type(p13) == "number" and p13 == math.floor(p13) and not (p13 < 1) then
                local v12 = MerchantConfig.ShopFor(p1.Config.WorldsConfig.KeyFromUIName(p10.Data.World or ""))
                local v13 = Exact()
                local v14 = MerchantConfig.Window(v13, v12)

                if p11 == v14.Visit then
                    if v14.LeavesAt + 5 <= v13 then
                        Merchant:Fire(true, p9, "Denied", "Away")
                    elseif p1.Config.WorldsConfig.KeyFromUIName(p10.Data.World or "") == v12 and nearSpot(p9, v12) then
                        local Merchants = p10.Data.Merchants
                        local v15 = type(Merchants) == "table" and Merchants[v12]

                        if type(v15) ~= "table" or v15.Visit ~= p11 then
                            Merchant:Fire(true, p9, "Denied", "Expired")
                        else
                            local v16 = v15.Offers[p12]

                            if v16 then
                                if v16.Stock < 1 then
                                    Merchant:Fire(true, p9, "Denied", "SoldOut")
                                else
                                    local v17 = math.min(p13, v16.Stock)
                                    local v18 = v16.Type == "Key" and p1.Content.Item.Key.Items[v16.Name]

                                    if v18 and v18.Kind == "Fragment" then
                                        local FishingObject = p1.Server.Controllers.Fishing.FishingObject
                                        local v19 = v18.Needed - FishingObject:FragmentCount(p10, v16.Name)

                                        if v19 < 1 or FishingObject:KeyOwned(p10, v18.MergesInto) then
                                            Merchant:Fire(true, p9, "Denied", "FragmentsFull")

                                            return
                                        end

                                        v17 = math.min(v17, v19)
                                    end

                                    if v16.Type ~= "Decoration" or not (p1.Server.Controllers.PondDecor:Room(p10, v16.Name) < v17) then
                                        local v20 = v16.Price * v17
                                        local v21 = v16.Currency == p1.Config.CandyConfig.Currency
                                        local v22 = v16.Currency == p1.Config.IceFishingConfig.Currency
                                        local v23 = not v21 and not v22

                                        if not v21 and not v22 then
                                            if (p10.Data.Cash or 0) < v20 then
                                                p1.Utils.Messaging.Notification({
                                                    Text = "Not enough money",
                                                    Style = "Error",
                                                    Sound = "Error",
                                                    Player = p9
                                                })
                                            else
                                                if v23 then
                                                    p10.Data.Cash -= v20
                                                end

                                                v16.Stock -= v17
                                                p10:Replicate({
                                                    Cash = p10.Data.Cash,
                                                    Merchants = {
                                                        [v12] = v15
                                                    }
                                                })

                                                local t4

                                                if v16.Type == "Fish" then
                                                    t4 = {
                                                        Type = "Fish"
                                                    }
                                                    t4.Name = v16.Name

                                                    local t5 = {
                                                        Size = v16.Size
                                                    }

                                                    t4.Data = t5
                                                elseif v16.Type == "Pet" then
                                                    t4 = {
                                                        Type = "Pet"
                                                    }
                                                    t4.Name = v16.Name

                                                    local t6 = {
                                                        Shiny = if v16.Shiny then true else nil
                                                    }

                                                    t4.Data = t6
                                                else
                                                    t4 = {}
                                                    t4.Type = v16.Type
                                                    t4.Name = v16.Name
                                                    t4.Amount = v17
                                                end

                                                local function v24() -- line: 163
                                                    -- upvalues: p9 (copy), t4 (ref), p1 (copy)
                                                    return p1.Server.Controllers.Economy.Reward:Grand(p9, t4)
                                                end

                                                local ok, result = pcall(v24)

                                                if ok then
                                                    if v16.Type == "Key" then
                                                        p1.Server.Controllers.Fishing.FishingObject:SettleFragments(p9, p10)
                                                    end

                                                    if v23 then
                                                        p1.Server.Controllers.Progression.Stats:Record(p10, {
                                                            CoinsSpent = v20
                                                        })

                                                        local Analytics = p1.Server.Controllers.Analytics

                                                        Analytics:Sink(p9, p10, v20, Analytics.Transaction.Shop, v16.Name)
                                                    end

                                                    p1.Server.Controllers.Analytics:Learned(p9, "Merchant", p10)
                                                    Merchant:Fire(true, p9, "Bought", p12, v17)
                                                else
                                                    warn(string.format("merchant_grant: %s %s: %s", v16.Type, v16.Name, (tostring(result))))
                                                    p10.Data.Cash += v20
                                                    v16.Stock += v17
                                                    p10:Replicate({
                                                        Cash = p10.Data.Cash,
                                                        Merchants = {
                                                            [v12] = v15
                                                        }
                                                    })
                                                    Merchant:Fire(true, p9, "Denied", "Error")
                                                end
                                            end
                                        else
                                            local v25, v26 = (if v22 then p1.Server.Controllers.Economy.Shards else p1.Server.Controllers.Economy.Candy):Spend(p9, p10, v20, v16.Name)

                                            if v25 then
                                                if v23 then
                                                    p10.Data.Cash -= v20
                                                end

                                                v16.Stock -= v17
                                                p10:Replicate({
                                                    Cash = p10.Data.Cash,
                                                    Merchants = {
                                                        [v12] = v15
                                                    }
                                                })

                                                local t9

                                                if v16.Type == "Fish" then
                                                    t9 = {
                                                        Type = "Fish"
                                                    }
                                                    t9.Name = v16.Name

                                                    local t10 = {
                                                        Size = v16.Size
                                                    }

                                                    t9.Data = t10
                                                elseif v16.Type == "Pet" then
                                                    t9 = {
                                                        Type = "Pet"
                                                    }
                                                    t9.Name = v16.Name

                                                    local t11 = {
                                                        Shiny = if v16.Shiny then true else nil
                                                    }

                                                    t9.Data = t11
                                                else
                                                    t9 = {}
                                                    t9.Type = v16.Type
                                                    t9.Name = v16.Name
                                                    t9.Amount = v17
                                                end

                                                local function v27() -- line: 163
                                                    -- upvalues: p9 (copy), p1 (copy), t9 (ref)
                                                    return p1.Server.Controllers.Economy.Reward:Grand(p9, t9)
                                                end

                                                local ok, result = pcall(v27)

                                                if ok and v22 and (type(result) ~= "table" or #result == 0) then
                                                    ok = false
                                                    result = "nothing granted"
                                                end

                                                if ok then
                                                    if v16.Type == "Key" then
                                                        p1.Server.Controllers.Fishing.FishingObject:SettleFragments(p9, p10)
                                                    end

                                                    if v23 then
                                                        p1.Server.Controllers.Progression.Stats:Record(p10, {
                                                            CoinsSpent = v20
                                                        })

                                                        local Analytics = p1.Server.Controllers.Analytics

                                                        Analytics:Sink(p9, p10, v20, Analytics.Transaction.Shop, v16.Name)
                                                    end

                                                    p1.Server.Controllers.Analytics:Learned(p9, "Merchant", p10)
                                                    Merchant:Fire(true, p9, "Bought", p12, v17)
                                                else
                                                    warn(string.format("merchant_grant: %s %s: %s", v16.Type, v16.Name, (tostring(result))))

                                                    if v21 then
                                                        p1.Server.Controllers.Economy.Candy:Credit(p9, p10, v20, "Refund")
                                                    elseif v22 then
                                                        p1.Server.Controllers.Economy.Shards:Refund(p9, p10, v20, "Refund")
                                                    else
                                                        p10.Data.Cash += v20
                                                    end

                                                    v16.Stock += v17
                                                    p10:Replicate({
                                                        Cash = p10.Data.Cash,
                                                        Merchants = {
                                                            [v12] = v15
                                                        }
                                                    })
                                                    Merchant:Fire(true, p9, "Denied", "Error")
                                                end
                                            else
                                                p1.Utils.Messaging.Notification({
                                                    Style = "Error",
                                                    Sound = "Error",
                                                    Player = p9,
                                                    Text = v26
                                                })
                                            end
                                        end
                                    else
                                        p1.Utils.Messaging.Notification({
                                            Text = "Decoration storage full",
                                            Style = "Error",
                                            Sound = "Error",
                                            Player = p9
                                        })
                                    end
                                end
                            end
                        end
                    else
                        Merchant:Fire(true, p9, "Denied", "TooFar")
                    end
                else
                    Merchant:Fire(true, p9, "Denied", "Expired")
                end
            end
        end

        Merchant:Connect(function(p14, p15, p16, p17, p18) -- line: 196
            -- upvalues: p1 (copy), RemoteThrottle (copy), open (copy), buy (copy)
            if RemoteThrottle.Allow(p14, "Merchant", 8) then
                local Profile = p1.Server.ProfileStore:GetProfile(p14)

                if Profile then
                    if p15 == "Open" then
                        open(p14, Profile)
                    elseif p15 == "Buy" then
                        buy(p14, Profile, p16, p17, p18)
                    end
                end
            end
        end)
    end,
    Client = function(p19) -- Client | line: 212
        -- upvalues: t2 (copy)
        local MerchantConfig = p19.Config.MerchantConfig

        p19.Events.Client("Merchant"):Connect(function(p20, p21, p22) -- line: 214
            -- upvalues: p19 (copy), MerchantConfig (copy), t2 (copy)
            if p20 == "Denied" and t2[p21] then
                p19.Utils.Messaging.Notification({
                    Style = "Error",
                    Sound = "Error",
                    Text = t2[p21]
                })

                return
            end

            if p20 == "Bought" then
                local v28 = p19.PlayerData:Get()
                local v29 = MerchantConfig.ShopFor(p19.Config.WorldsConfig.KeyFromUIName(v28.World or ""))
                local Merchants = v28.Merchants
                local v30 = type(Merchants) == "table" and Merchants[v29]
                local v31 = v30 and v30.Offers[p21]

                if v31 then
                    local Category = p19.Content.Item:GetCategory(v31.Type)
                    local v32 = Category and Category:Get(v31.Name, true)

                    p19.Utils.Messaging.Notification({
                        Style = "Success",
                        Text = string.format("Bought <font color=\"#FFC800\">%s</font> x%d", v32 and v32.UIName or v31.Name, p22 or 1)
                    })
                end
            end
        end)
    end
}
