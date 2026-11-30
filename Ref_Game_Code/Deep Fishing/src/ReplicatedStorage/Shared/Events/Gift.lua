-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Players = game:GetService("Players")

local function notify(p1, p2, p3, p4, p5) -- line: 13
    p1.Utils.Messaging.Notification({
        Duration = 4,
        Player = p2,
        Text = p3,
        Style = p4,
        TextColor3 = p5
    })
end

local function levelOf(p6, p7) -- line: 23
    local Profile = p6.Server.ProfileStore:GetProfile(p7, nil, true)

    return Profile and Profile.Data.Level or 0
end

local function worldOf(p8, p9) -- line: 28
    local Profile = p8.Server.ProfileStore:GetProfile(p9, nil, true)
    local v1 = Profile and Profile.Data

    return p8.Config.WorldsConfig.KeyFromUIName(v1 and v1.World or "") or "World 1"
end

local function isCasting(p10, p11) -- line: 34
    local Fishing = p10.Server.Controllers.Fishing.Fishing
    local v2, v3

    if Fishing == nil or Fishing.IsCasting == nil then
        v3 = false
    else
        local v4 = Fishing:IsCasting(p11)

        if v4 then
            v2 = v4
            v3 = true
        else
            v3 = false
        end
    end

    if not v3 then
        v2 = false
    end

    return v2
end

local function withinReach(p12, p13) -- line: 39
    local v5 = p12.Character and p12.Character:FindFirstChild("HumanoidRootPart")
    local v6 = p13.Character and p13.Character:FindFirstChild("HumanoidRootPart")

    if not (v5 and v6) then
        return false
    end

    return (v5.Position - v6.Position).Magnitude <= 60
end

local t1 = {
    Thankable = {}
}

function t1.Server(p14) -- line: 51
    -- upvalues: Exact (copy), Players (copy), t1 (copy)
    local SaveHealth = require(game.ServerScriptService.Modules.SaveHealth)
    local t2 = {}
    local self = setmetatable({}, {
        __mode = "k"
    })

    local function send(p15, p16, p17) -- line: 56
        -- upvalues: p14 (copy)
        p14.Events.Server("Gift"):Fire(true, p15, p16, p17)
    end

    local Thankable = t1.Thankable

    local function thankKey(p18, p19) -- line: 61
        return tostring(p18) .. ":" .. tostring(p19)
    end

    local function thank(p20, p21) -- line: 65
        -- upvalues: p14 (copy), Thankable (copy), Players (copy)
        local S09 = p14.Config.PolishConfig.S09
        local v8 = tostring(p20.UserId) .. ":" .. tostring(p21)
        local v9 = Thankable[v8]

        Thankable[v8] = nil

        if S09.Enabled and v9 and os.clock() - v9.At <= S09.Window then
            local PlayerByUserId = Players:GetPlayerByUserId(p21)

            if not PlayerByUserId then
                return
            end

            local v10 = string.format(S09.ToastFormat, p20.DisplayName, v9.Label)
            local ToastColor = S09.ToastColor

            p14.Utils.Messaging.Notification({
                Style = "Success",
                Duration = 4,
                Player = PlayerByUserId,
                Text = v10,
                TextColor3 = ToastColor
            })

            local t5 = {
                FromUserId = p20.UserId
            }

            p14.Events.Server("Gift"):Fire(true, PlayerByUserId, "Thanked", t5)
        end
    end

    local function release(p22) -- line: 81
        if p22 and p22.Connection then
            p22.Connection:Disconnect()
            p22.Connection = nil
        end
    end

    local function cancel(p23, p24, p25) -- line: 88
        -- upvalues: p14 (copy), t2 (copy), Players (copy)
        if t2[p23] ~= p24 then
            return
        end

        t2[p23] = nil

        if p24 and p24.Connection then
            p24.Connection:Disconnect()
            p24.Connection = nil
        end

        if p24.Receiver:IsDescendantOf(Players) then
            local Receiver = p24.Receiver

            p14.Events.Server("Gift"):Fire(true, Receiver, "Close", p23)
        end

        local PlayerByUserId = Players:GetPlayerByUserId(p23)

        if PlayerByUserId and p25 then
            p14.Utils.Messaging.Notification({
                Style = "Warning",
                TextColor3 = nil,
                Duration = 4,
                Player = PlayerByUserId,
                Text = p25
            })
        end
    end

    local function request(p26, p27) -- line: 103
        -- upvalues: p14 (copy), SaveHealth (copy), t2 (copy), self (copy), cancel (copy), Exact (copy), Players (copy)
        local elapsed = os.clock()

        if not (elapsed - (self[p26] or 0) < 5) then
            local PlayerByUserId = Players:GetPlayerByUserId(p27)

            if PlayerByUserId and PlayerByUserId ~= p26 and p14.Server.ProfileStore:GetProfile(PlayerByUserId, nil, true) then
                local Trade = p14.Server.Controllers.Trade

                if Trade:Banned(p26) then
                    self[p26] = elapsed
                    p14.Utils.Messaging.Message({
                        Text = "❌ You are banned from gifting",
                        Style = "Error",
                        Player = p26
                    })
                elseif Trade:Banned(PlayerByUserId) then
                    local v11 = string.format("%s can't get gifts right now", PlayerByUserId.DisplayName)

                    p14.Utils.Messaging.Notification({
                        Style = "Error",
                        TextColor3 = nil,
                        Duration = 4,
                        Player = p26,
                        Text = v11
                    })
                elseif t2[p26.UserId] then
                    p14.Utils.Messaging.Notification({
                        Text = "Gift request already pending",
                        Style = "Error",
                        TextColor3 = nil,
                        Duration = 4,
                        Player = p26
                    })
                elseif not (SaveHealth.IsFailing(p26) or SaveHealth.IsFailing(PlayerByUserId)) then
                    local Profile = p14.Server.ProfileStore:GetProfile(p26, nil, true)

                    if (Profile and Profile.Data.Level or 0) < 5 then
                        local v12 = string.format("Reach <font color=\"#FFC800\">Level %d</font> to gift", 5)

                        p14.Utils.Messaging.Notification({
                            Style = "Error",
                            TextColor3 = nil,
                            Duration = 4,
                            Player = p26,
                            Text = v12
                        })
                    else
                        local Profile = p14.Server.ProfileStore:GetProfile(PlayerByUserId, nil, true)

                        if (Profile and Profile.Data.Level or 0) < 5 then
                            local v13 = string.format("%s needs Level %d to get gifts", PlayerByUserId.DisplayName, 5)

                            p14.Utils.Messaging.Notification({
                                Style = "Error",
                                TextColor3 = nil,
                                Duration = 4,
                                Player = p26,
                                Text = v13
                            })
                        else
                            local Profile = p14.Server.ProfileStore:GetProfile(p26, nil, true)
                            local v14 = Profile and Profile.Data
                            local v15 = p14.Config.WorldsConfig.KeyFromUIName(v14 and v14.World or "") or "World 1"
                            local Profile2 = p14.Server.ProfileStore:GetProfile(PlayerByUserId, nil, true)
                            local v16 = Profile2 and Profile2.Data

                            if v15 == (p14.Config.WorldsConfig.KeyFromUIName(v16 and v16.World or "") or "World 1") then
                                local Fishing = p14.Server.Controllers.Fishing.Fishing

                                if Fishing ~= nil and Fishing.IsCasting ~= nil and Fishing:IsCasting(PlayerByUserId) then
                                    local v17 = string.format("%s is busy fishing", PlayerByUserId.DisplayName)

                                    p14.Utils.Messaging.Notification({
                                        Style = "Error",
                                        TextColor3 = nil,
                                        Duration = 4,
                                        Player = p26,
                                        Text = v17
                                    })
                                else
                                    local v18 = p26.Character and p26.Character:FindFirstChild("HumanoidRootPart")
                                    local v19 = PlayerByUserId.Character and PlayerByUserId.Character:FindFirstChild("HumanoidRootPart")

                                    if v18 and v19 and (v18.Position - v19.Position).Magnitude <= 60 then
                                        local EquippedItemData, EquippedItemData2 = p14.Services.Backpack:GetEquippedItemData(p26)

                                        if EquippedItemData and EquippedItemData2 then
                                            if p14.Services.Backpack:IsGiftable(EquippedItemData) and p14.Services.Backpack:CanUseItem(p26, EquippedItemData2, {
                                                ExpectedType = EquippedItemData.Type
                                            }) then
                                                if not (p14.Services.Backpack:CountsTowardCap(EquippedItemData) and p14.Services.Backpack:GetCap(PlayerByUserId).IsCapped) then
                                                    self[p26] = elapsed

                                                    local t6 = {
                                                        Receiver = PlayerByUserId,
                                                        GUID = EquippedItemData2,
                                                        Type = EquippedItemData.Type
                                                    }

                                                    t2[p26.UserId] = t6

                                                    local Character = p26.Character

                                                    if Character then
                                                        t6.Connection = Character.ChildRemoved:Connect(function(p28) -- line: 197
                                                            -- upvalues: p26 (copy), PlayerByUserId (copy), t6 (copy), cancel (copy)
                                                            if p28:IsA("Tool") then
                                                                cancel(p26.UserId, t6, string.format("Gift to %s cancelled, item put away", PlayerByUserId.DisplayName))
                                                            end
                                                        end)
                                                    end

                                                    local t7 = {
                                                        FromUserId = p26.UserId,
                                                        FromName = p26.DisplayName,
                                                        Item = {
                                                            Name = EquippedItemData.Name,
                                                            Type = EquippedItemData.Type,
                                                            Data = {
                                                                Size = EquippedItemData.Data and EquippedItemData.Data.Size,
                                                                Mutation = EquippedItemData.Data and EquippedItemData.Data.Mutation,
                                                                Used = EquippedItemData.Data and EquippedItemData.Data.Used
                                                            }
                                                        },
                                                        ExpiresAt = Exact() + 10
                                                    }

                                                    p14.Events.Server("Gift"):Fire(true, PlayerByUserId, "Request", t7)

                                                    local v20 = string.format("Gift request sent to <font color=\"#FFC800\">%s</font>!", PlayerByUserId.DisplayName)

                                                    p14.Utils.Messaging.Notification({
                                                        Style = "Success",
                                                        TextColor3 = nil,
                                                        Duration = 4,
                                                        Player = p26,
                                                        Text = v20
                                                    })
                                                    task.delay(10, function() -- line: 224
                                                        -- upvalues: p26 (copy), PlayerByUserId (copy), t6 (copy), p14 (copy), t2 (copy), Players (copy)
                                                        if t2[p26.UserId] ~= t6 then
                                                            return
                                                        end

                                                        t2[p26.UserId] = nil

                                                        if t6 and t6.Connection then
                                                            t6.Connection:Disconnect()
                                                            t6.Connection = nil
                                                        end

                                                        if PlayerByUserId:IsDescendantOf(Players) then
                                                            local UserId = p26.UserId

                                                            p14.Events.Server("Gift"):Fire(true, PlayerByUserId, "Close", UserId)
                                                        end

                                                        if not p26:IsDescendantOf(Players) then
                                                            return
                                                        end

                                                        local v21 = string.format("Gift request to %s expired", PlayerByUserId.DisplayName)

                                                        p14.Utils.Messaging.Notification({
                                                            Style = "Warning",
                                                            TextColor3 = nil,
                                                            Duration = 4,
                                                            Player = p26,
                                                            Text = v21
                                                        })
                                                    end)
                                                else
                                                    local v22 = string.format("%s's backpack is full", PlayerByUserId.DisplayName)

                                                    p14.Utils.Messaging.Notification({
                                                        Style = "Error",
                                                        TextColor3 = nil,
                                                        Duration = 4,
                                                        Player = p26,
                                                        Text = v22
                                                    })
                                                end
                                            else
                                                p14.Utils.Messaging.Notification({
                                                    Text = "This item can't be gifted",
                                                    Style = "Error",
                                                    TextColor3 = nil,
                                                    Duration = 4,
                                                    Player = p26
                                                })
                                            end
                                        else
                                            p14.Utils.Messaging.Notification({
                                                Text = "Hold an item to gift it",
                                                Style = "Error",
                                                TextColor3 = nil,
                                                Duration = 4,
                                                Player = p26
                                            })
                                        end
                                    end
                                end
                            else
                                local v23 = string.format("%s is in another world", PlayerByUserId.DisplayName)

                                p14.Utils.Messaging.Notification({
                                    Style = "Error",
                                    TextColor3 = nil,
                                    Duration = 4,
                                    Player = p26,
                                    Text = v23
                                })
                            end
                        end
                    end
                else
                    p14.Utils.Messaging.Notification({
                        Text = "Gifting paused while saving. Try again soon",
                        Style = "Error",
                        TextColor3 = nil,
                        Duration = 4,
                        Player = p26
                    })
                end
            end
        end
    end

    local function accept(p29, p30) -- line: 240
        -- upvalues: p14 (copy), SaveHealth (copy), t2 (copy), Thankable (copy), Players (copy)
        local v24 = t2[p30]

        if not v24 or v24.Receiver ~= p29 then
            return
        end

        t2[p30] = nil

        if v24.Connection then
            v24.Connection:Disconnect()
            v24.Connection = nil
        end

        local PlayerByUserId = Players:GetPlayerByUserId(p30)

        if not PlayerByUserId then
            p14.Utils.Messaging.Notification({
                Text = "That player left",
                Style = "Error",
                TextColor3 = nil,
                Duration = 4,
                Player = p29
            })

            return
        end

        local Profile = p14.Server.ProfileStore:GetProfile(PlayerByUserId, nil, true)
        local v25 = Profile and Profile.Data
        local v26 = p14.Config.WorldsConfig.KeyFromUIName(v25 and v25.World or "") or "World 1"
        local Profile2 = p14.Server.ProfileStore:GetProfile(p29, nil, true)
        local v27 = Profile2 and Profile2.Data

        if v26 == (p14.Config.WorldsConfig.KeyFromUIName(v27 and v27.World or "") or "World 1") then
            local Trade = p14.Server.Controllers.Trade

            if Trade:Banned(PlayerByUserId) or Trade:Banned(p29) then
                p14.Utils.Messaging.Notification({
                    Text = "Gift no longer available",
                    Style = "Error",
                    TextColor3 = nil,
                    Duration = 4,
                    Player = p29
                })
            elseif PlayerByUserId:GetAttribute("TutorialReplay") == true or p29:GetAttribute("TutorialReplay") == true then
                p14.Utils.Messaging.Notification({
                    Text = "Gifting is off during a tutorial replay",
                    Style = "Error",
                    TextColor3 = nil,
                    Duration = 4,
                    Player = p29
                })
            else
                local v28, v29 = p14.Services.Backpack:CanUseItem(PlayerByUserId, v24.GUID, {
                    ExpectedType = v24.Type
                })

                if not (v28 and p14.Services.Backpack:IsGiftable(v29)) then
                    p14.Utils.Messaging.Notification({
                        Text = "Gift no longer available",
                        Style = "Error",
                        TextColor3 = nil,
                        Duration = 4,
                        Player = p29
                    })
                elseif not (p14.Services.Backpack:CountsTowardCap(v29) and p14.Services.Backpack:GetCap(p29).IsCapped) then
                    local Profile = p14.Server.ProfileStore:GetProfile(PlayerByUserId)

                    if Profile then
                        local Profile2 = p14.Server.ProfileStore:GetProfile(p29)

                        if Profile2 then
                            if not (SaveHealth.IsFailing(PlayerByUserId) or SaveHealth.IsFailing(p29)) then
                                local v30 = p14.Services.Item:FullName(v29)
                                local v31 = p14.Services.Backpack:IsAmountStacked(v29.Type)
                                local v32 = v31 and v29.Data and tonumber(v29.Data.Amount) or 1

                                if not (v31 and v32 < 1) then
                                    local v33 = if v31 then v32 > 1 else nil

                                    if not v31 or not v33 then
                                        Profile.Data.Inventory[v24.GUID] = nil
                                        Profile:Replicate({
                                            Inventory = {
                                                [v24.GUID] = "__nil"
                                            }
                                        })
                                    else
                                        v29.Data.Amount = v32 - 1
                                        Profile:Replicate({
                                            Inventory = {
                                                [v24.GUID] = v29
                                            }
                                        })
                                    end

                                    p14.Server.Controllers.Backpack:Reconcile(PlayerByUserId)

                                    local function v34() -- line: 315
                                        -- upvalues: p29 (copy), v29 (copy), v31 (copy), p14 (copy)
                                        if v31 then
                                            return p14.Server.Controllers.Economy.Reward:Grand(p29, {
                                                Amount = 1,
                                                Type = v29.Type,
                                                Name = v29.Name
                                            })
                                        end

                                        return p14.Server.Controllers.Economy.Reward:Grand(p29, v29)
                                    end

                                    local ok, result = pcall(v34)

                                    if ok then
                                        if not result or #result == 0 then
                                            warn(string.format("gift_grant_failed: %s -> %s", PlayerByUserId.Name, p29.Name))

                                            if v31 and v32 > 1 then
                                                v29.Data.Amount = v32
                                            else
                                                Profile.Data.Inventory[v24.GUID] = v29
                                            end

                                            Profile:Replicate({
                                                Inventory = {
                                                    [v24.GUID] = v29
                                                }
                                            })
                                            p14.Server.Controllers.Backpack:Reconcile(PlayerByUserId)
                                            p14.Utils.Messaging.Notification({
                                                Text = "Gift couldn't be delivered",
                                                Style = "Error",
                                                TextColor3 = nil,
                                                Duration = 4,
                                                Player = p29
                                            })
                                            p14.Utils.Messaging.Notification({
                                                Text = "Your gift couldn't be delivered",
                                                Style = "Error",
                                                TextColor3 = nil,
                                                Duration = 4,
                                                Player = PlayerByUserId
                                            })

                                            return
                                        end
                                    else
                                        warn(string.format("gift_grant_errored: %s -> %s (%s)", PlayerByUserId.Name, p29.Name, (tostring(result))))
                                    end

                                    task.spawn(function() -- line: 338
                                        -- upvalues: Profile (copy), Profile2 (copy)
                                        local Save = Profile.Save

                                        pcall(Save, Profile)

                                        local Save2 = Profile2.Save

                                        pcall(Save2, Profile2)
                                    end)

                                    local v36 = string.format("%s accepted your <font color=\"#FFC800\">%s</font>!", p29.DisplayName, v30)

                                    p14.Utils.Messaging.Notification({
                                        Style = "Success",
                                        TextColor3 = nil,
                                        Duration = 4,
                                        Player = PlayerByUserId,
                                        Text = v36
                                    })

                                    local v37 = string.format("You received %s from %s!", v30, PlayerByUserId.DisplayName)

                                    p14.Utils.Messaging.Notification({
                                        Style = "Reward",
                                        TextColor3 = nil,
                                        Duration = 4,
                                        Player = p29,
                                        Text = v37
                                    })

                                    if p14.Config.PolishConfig.S09.Enabled then
                                        Thankable[tostring(p29.UserId) .. ":" .. tostring(p30)] = {
                                            At = os.clock(),
                                            Label = v30
                                        }

                                        local t18 = {
                                            FromUserId = p30,
                                            FromName = PlayerByUserId.DisplayName,
                                            Label = v30
                                        }

                                        p14.Events.Server("Gift"):Fire(true, p29, "Thankable", t18)
                                    end
                                else
                                    p14.Utils.Messaging.Notification({
                                        Text = "Gift no longer available",
                                        Style = "Error",
                                        TextColor3 = nil,
                                        Duration = 4,
                                        Player = p29
                                    })
                                end
                            else
                                p14.Utils.Messaging.Notification({
                                    Text = "Gifting paused while saving. Try again soon",
                                    Style = "Error",
                                    TextColor3 = nil,
                                    Duration = 4,
                                    Player = p29
                                })
                            end
                        end
                    end
                else
                    p14.Utils.Messaging.Notification({
                        Text = "Backpack full! Sell some fish",
                        Style = "Error",
                        TextColor3 = nil,
                        Duration = 4,
                        Player = p29
                    })

                    local v38 = string.format("%s's backpack is full", p29.DisplayName)

                    p14.Utils.Messaging.Notification({
                        Style = "Error",
                        TextColor3 = nil,
                        Duration = 4,
                        Player = PlayerByUserId,
                        Text = v38
                    })
                end
            end
        else
            local v39 = string.format("%s is in another world", PlayerByUserId.DisplayName)

            p14.Utils.Messaging.Notification({
                Style = "Error",
                TextColor3 = nil,
                Duration = 4,
                Player = p29,
                Text = v39
            })
        end
    end

    local function decline(p31, p32) -- line: 353
        -- upvalues: p14 (copy), t2 (copy), Players (copy)
        local v40 = t2[p32]

        if not v40 or v40.Receiver ~= p31 then
            return
        end

        t2[p32] = nil

        if v40.Connection then
            v40.Connection:Disconnect()
            v40.Connection = nil
        end

        local PlayerByUserId = Players:GetPlayerByUserId(p32)

        if PlayerByUserId then
            local v41 = string.format("%s declined your gift", p31.DisplayName)

            p14.Utils.Messaging.Notification({
                Style = "Error",
                TextColor3 = nil,
                Duration = 4,
                Player = PlayerByUserId,
                Text = v41
            })
        end
    end

    p14.Events.Server("Gift"):Connect(function(p33, p34, p35) -- line: 368
        -- upvalues: thank (copy), request (copy), accept (copy), decline (copy)
        if type(p35) == "number" then
            if p34 == "Request" then
                request(p33, p35)
            elseif p34 == "Accept" then
                accept(p33, p35)
            elseif p34 == "Decline" then
                decline(p33, p35)
            elseif p34 == "Thanks" then
                thank(p33, p35)
            end
        end
    end)
    Players.PlayerRemoving:Connect(function(p36) -- line: 383
        -- upvalues: p14 (copy), t2 (copy), Thankable (copy), Players (copy)
        local v42 = t2[p36.UserId]

        if v42 then
            t2[p36.UserId] = nil

            if v42.Connection then
                v42.Connection:Disconnect()
                v42.Connection = nil
            end

            if v42.Receiver:IsDescendantOf(Players) then
                local Receiver = v42.Receiver
                local UserId = p36.UserId

                p14.Events.Server("Gift"):Fire(true, Receiver, "Close", UserId)
            end
        end

        for v43, v44 in pairs(t2) do
            if v44.Receiver == p36 then
                t2[v43] = nil

                if v44 and v44.Connection then
                    v44.Connection:Disconnect()
                    v44.Connection = nil
                end
            end
        end

        for v45 in pairs(Thankable) do
            local v46, v47 = string.match(v45, "^(%-?%d+):(%-?%d+)$")

            if tonumber(v46) == p36.UserId or tonumber(v47) == p36.UserId then
                Thankable[v45] = nil
            end
        end
    end)
end

function t1.Client(p37) -- line: 409
    p37.Events.Client("Gift"):Connect(function(p38, p39) -- line: 410
        -- upvalues: p37 (copy)
        local Gift = p37.Controllers.Social.Gift

        if Gift then
            if p38 == "Request" then
                Gift:Present(p39)
            elseif p38 == "Close" then
                Gift:Dismiss(p39)
            elseif p38 == "Thankable" then
                Gift:OfferThanks(p39)
            elseif p38 == "Thanked" then
                Gift:Thanked(p39)
            end
        end
    end)
end

return t1
