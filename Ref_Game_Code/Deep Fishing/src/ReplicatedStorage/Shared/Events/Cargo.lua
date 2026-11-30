-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local t2 = {
    "EquippedFish",
    "HotbarItems",
    "HotbarOrder"
}

return {
    Server = function(p1) -- Server | line: 6
        -- upvalues: Exact (copy), t2 (copy)
        local CargoConfig = p1.Config.CargoConfig
        local self = setmetatable({}, {
            __mode = "k"
        })
        local self2 = setmetatable({}, {
            __mode = "k"
        })
        local self3 = setmetatable({}, {
            __mode = "k"
        })

        local function deny(p2, p3) -- line: 12
            -- upvalues: p1 (copy)
            p1.Events.Server("Cargo"):Fire(true, p2, "Denied", p3)
        end

        local function sync(p4) -- line: 16
            -- upvalues: p1 (copy), CargoConfig (copy), Exact (copy)
            local v4, v5, v6 = CargoConfig.Ensure(p1, p4.Data, Exact())

            if v6 then
                p4:Replicate({
                    Cargo = v4
                })
            elseif v5 then
                p4:Replicate({
                    Cargo = {
                        Order = "__nil"
                    }
                })
                p4:Replicate({
                    Cargo = {
                        Order = v4.Order
                    }
                })
            end

            return v4
        end

        local function give(p5, p6, p7, p8) -- line: 27
            -- upvalues: p1 (copy), CargoConfig (copy), sync (copy), t2 (copy)
            if type(p7) ~= "number" or p7 ~= math.floor(p7) then
                return
            end

            local Order = sync(p6).Order

            if p8 ~= Order.Cycle then
                p1.Events.Server("Cargo"):Fire(true, p5, "Denied", "Expired")

                return
            end

            if Order.Sent then
                p1.Events.Server("Cargo"):Fire(true, p5, "Denied", "Sent")
            else
                local v7 = Order.Slots[p7]

                if v7 and not (v7.Given >= v7.Need) then
                    local Data = p6.Data
                    local v8 = CargoConfig.PickOne(p1, p5, Data, v7)

                    if v8 then
                        local v9 = Data.Inventory[v8]
                        local v10 = CargoConfig.StackAmount(v9)
                        local t9 = {
                            Cargo = {
                                Order = Order
                            }
                        }

                        if v7.Type == "Fish" or v10 <= 1 then
                            Data.Inventory[v8] = nil
                            t9.Inventory = {
                                [v8] = "__nil"
                            }

                            for _, v11 in ipairs(t2) do
                                local v12 = Data[v11]

                                if type(v12) == "table" and v12[v8] ~= nil then
                                    v12[v8] = nil
                                    t9[v11] = {
                                        [v8] = "__nil"
                                    }
                                end
                            end
                        else
                            v9.Data.Amount = v10 - 1
                            t9.Inventory = {
                                [v8] = v9
                            }
                        end

                        v7.Given += 1
                        p6:Replicate(t9)
                        p1.Events.Server("Cargo"):Fire(true, p5, "Given", p7)
                    else
                        local v13 = CargoConfig.Locked(p1, p5, Data, v7) > 0 and "Locked" or "Missing"

                        p1.Events.Server("Cargo"):Fire(true, p5, "Denied", v13)
                    end
                end
            end
        end

        local function send(p9, p10, p11) -- line: 74
            -- upvalues: p1 (copy), CargoConfig (copy), sync (copy), Exact (copy)
            local v14 = sync(p10)
            local Order = v14.Order

            if p11 ~= Order.Cycle then
                p1.Events.Server("Cargo"):Fire(true, p9, "Denied", "Expired")

                return
            end

            if not Order.Sent then
                local v15 = Exact()

                if type(v14.Voyage) == "table" then
                    local v16 = v14.Voyage.ReturnAt <= v15 and "ClaimFirst" or "AtSea"

                    p1.Events.Server("Cargo"):Fire(true, p9, "Denied", v16)
                elseif CargoConfig.Full(Order) then
                    local t10 = {}

                    for v17, v18 in ipairs(Order.Rewards) do
                        t10[v17] = table.clone(v18)
                    end

                    v14.Voyage = {
                        ReturnAt = v15 + CargoConfig.VoyageSeconds(Order.Tier),
                        Tier = Order.Tier,
                        Rewards = t10
                    }
                    Order.Sent = true
                    p1.Server.Controllers.Progression.Stats:Record(p10, {
                        TaskBoardsCompleted = 1
                    })
                    p1.Server.Controllers.Social.Crew:AddPoints(p9, "Cargo", 1)
                    p10:Replicate({
                        Cargo = {
                            Order = Order,
                            Voyage = v14.Voyage
                        }
                    })
                    p1.Server.Controllers.Analytics:Learned(p9, "TaskBoard", p10)
                    p1.Events.Server("Cargo"):Fire(true, p9, "Sent", v14.Voyage.ReturnAt)
                else
                    p1.Events.Server("Cargo"):Fire(true, p9, "Denied", "NotFull")
                end
            end
        end

        local function claim(p12, p13) -- line: 111
            -- upvalues: p1 (copy), self3 (copy), sync (copy), Exact (copy)
            if self3[p12] then
                return
            end

            local v19 = sync(p13)
            local Voyage = v19.Voyage

            if type(Voyage) == "table" then
                if Exact() < Voyage.ReturnAt then
                    p1.Events.Server("Cargo"):Fire(true, p12, "Denied", "AtSea")
                else
                    self3[p12] = true
                    v19.Voyage = nil
                    p13:Replicate({
                        Cargo = {
                            Voyage = "__nil"
                        }
                    })

                    local t11 = {}
                    local n1 = 0
                    local n2 = 0

                    for _, v20 in ipairs(Voyage.Rewards) do
                        if v20.Type == "XP" then
                            n2 += v20.Amount
                            n1 = n2
                        else
                            table.insert(t11, v20)
                        end
                    end

                    local Reward = p1.Server.Controllers.Economy.Reward

                    local function v22() -- line: 138
                        -- upvalues: p12 (copy), t11 (copy), Reward (copy)
                        Reward:BulkGrand(p12, t11)
                    end

                    local ok, result = pcall(v22)

                    if ok then
                        local function v23() -- line: 148
                            -- upvalues: p12 (copy), n1 (ref), Reward (copy)
                            Reward:GrantXP(p12, n1)
                        end

                        local ok, result = pcall(v23)

                        if not ok then
                            warn(string.format("cargo_claim_xp: %s", (tostring(result))))
                        end

                        self3[p12] = nil
                        p1.Events.Server("Cargo"):Fire(true, p12, "Claimed", Voyage.Rewards)
                    else
                        self3[p12] = nil
                        warn(string.format("cargo_claim_grant: %s", (tostring(result))))
                        v19.Voyage = Voyage
                        p13:Replicate({
                            Cargo = {
                                Voyage = Voyage
                            }
                        })
                    end
                end
            end
        end

        p1.Events.Server("Cargo"):Connect(function(p14, p15, p16, p17) -- line: 158
            -- upvalues: p1 (copy), CargoConfig (copy), self (copy), self2 (copy), sync (copy), give (copy), send (copy), claim (copy)
            local elapsed = os.clock()

            if p15 == "Sync" then
                if elapsed - (self2[p14] or 0) < CargoConfig.SyncCooldown then
                    return
                end

                self2[p14] = elapsed
            else
                if elapsed - (self[p14] or 0) < CargoConfig.ActionCooldown then
                    return
                end

                self[p14] = elapsed
            end

            local Profile = p1.Server.ProfileStore:GetProfile(p14)

            if Profile then
                if p15 == "Sync" then
                    sync(Profile)
                elseif p15 == "Give" then
                    give(p14, Profile, p16, p17)
                elseif p15 == "Send" then
                    send(p14, Profile, p16)
                elseif p15 == "Claim" then
                    claim(p14, Profile)
                end
            end
        end)
    end,
    Client = function(p18) -- Client | line: 189
        p18.Events.Client("Cargo"):Connect(function(p19, p20) -- line: 190
            -- upvalues: p18 (copy)
            local Map = p18.Controllers.Map
            local v25 = Map and rawget(Map, "TaskBoard")

            if v25 then
                v25:OnServer(p19, p20)
            end
        end)
    end
}
