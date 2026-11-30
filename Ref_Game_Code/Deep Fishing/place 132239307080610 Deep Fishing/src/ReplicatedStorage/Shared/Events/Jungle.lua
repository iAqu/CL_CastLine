-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

local function holdsKey(p1, p2) -- line: 3
    for _, v1 in p1.Data.Inventory do
        if type(v1) == "table" and v1.Type == "Key" and v1.Name == p2 then
            return true
        end
    end

    return false
end

local function near(p3, p4, p5) -- line: 12
    local v2 = p3.Character and p3.Character:FindFirstChild("HumanoidRootPart")

    if p4 == nil or v2 == nil then
        return false
    end

    return (v2.Position - p4).Magnitude <= p5
end

local function keeperPosition(p6) -- line: 17
    local JungleConfig = p6.Config.JungleConfig
    local v3 = p6.Modules.World.WorldFolder.ForKey(JungleConfig.World)
    local Interactable = v3 and v3:FindFirstChild("Interactable")
    local v4 = Interactable and Interactable:FindFirstChild(JungleConfig.Keeper)

    return v4 and v4:GetPivot().Position
end

local function jungleWorld(p7) -- line: 25
    return p7.Modules.World.WorldFolder.ForKey(p7.Config.JungleConfig.SubWorld)
end

local function buttonPosition(p8, p9) -- line: 29
    local v5 = p8.Modules.World.WorldFolder.ForKey(p8.Config.JungleConfig.SubWorld)
    local v6 = v5 and v5:FindFirstChild(p8.Config.JungleConfig.ButtonKey(p9), true)

    return if v6 and v6:IsA("Model") then v6:GetPivot().Position else nil
end

local function heartRoom(p10) -- line: 38
    local v7 = p10.Modules.World.WorldFolder.ForKey(p10.Config.JungleConfig.SubWorld)

    return v7 and v7:FindFirstChild(p10.Config.JungleConfig.Room, true)
end

local function socketPosition(p11, p12) -- line: 43
    local JungleConfig = p11.Config.JungleConfig
    local v8 = p11.Modules.World.WorldFolder.ForKey(p11.Config.JungleConfig.SubWorld)
    local v9 = v8 and v8:FindFirstChild(p11.Config.JungleConfig.Room, true)
    local v10 = v9 and v9:FindFirstChild(JungleConfig.Sockets)
    local v11 = v10 and v10:FindFirstChild(JungleConfig.SocketKey(p12))

    return if v11 and v11:IsA("Model") then v11:GetPivot().Position else nil
end

local function allPlaced(p13, p14) -- line: 54
    for v12 in ipairs(p14.Slots) do
        if not p14.Filled(p13.Slots, v12) then
            return false
        end
    end

    return true
end

local function giveKey(p15, p16, p17, p18) -- line: 63
    -- upvalues: holdsKey (copy), keeperPosition (copy)
    local JungleConfig, WorldGateConfig = p15.Config.JungleConfig, p15.Config.WorldGateConfig
    local v13, TalkRadius, v14, v15

    if p18.KeyInserted then
        v15 = true
    elseif WorldGateConfig.Unlocked(p17.Data, WorldGateConfig.Get(JungleConfig.World)) then
        v13 = keeperPosition(p15)
        TalkRadius = JungleConfig.TalkRadius
        v14 = p16.Character and p16.Character:FindFirstChild("HumanoidRootPart")
        v15 = false
    else
        v15 = true
    end

    if v15 or not (v13 ~= nil and v14 ~= nil and (v14.Position - v13).Magnitude <= TalkRadius and holdsKey(p17, JungleConfig.Key)) then
        return
    end

    p18.KeyInserted = true
    p17:Replicate({
        Jungle = {
            KeyInserted = true
        }
    })
    p15.Events.Server("Jungle"):Fire(true, p16, "KeyGiven")
end

local function pressButton(p19, p20, p21, p22, p23) -- line: 77
    -- upvalues: buttonPosition (copy)
    local JungleConfig = p19.Config.JungleConfig

    if type(p23) ~= "number" or p23 % 1 ~= 0 or p23 < 1 or JungleConfig.Buttons < p23 then
        return
    end

    local v16, ButtonRadius, v17, v18

    if not p22.KeyInserted or JungleConfig.Pressed(p22.Buttons, p23) then
        v18 = true
    else
        v16 = buttonPosition(p19, p23)
        ButtonRadius = JungleConfig.ButtonRadius
        v17 = p20.Character and p20.Character:FindFirstChild("HumanoidRootPart")
        v18 = false
    end

    if v18 or v16 == nil or v17 == nil or not ((v17.Position - v16).Magnitude <= ButtonRadius) then
        return
    end

    p22.Buttons[JungleConfig.ButtonKey(p23)] = true
    p21:Replicate({
        Jungle = {
            Buttons = p22.Buttons
        }
    })
    p19.Events.Server("Jungle"):Fire(true, p20, "Pressed", p23)
end

local function placeFish(p24, p25, p26, p27, p28) -- line: 93
    local JungleConfig = p24.Config.JungleConfig
    local Jungle = p24.Events.Server("Jungle")

    if type(p28) ~= "number" or p28 % 1 ~= 0 or not JungleConfig.Slots[p28] then
        return
    end

    local v19 = "Slot" .. p28
    local v20 = JungleConfig.Slots[p28]

    if p27.KeyInserted and not JungleConfig.Filled(p27.Slots, p28) then
        if JungleConfig.AllPressed(p27.Buttons) then
            local v21 = p24.Modules.World.WorldFolder.ForKey(p24.Config.JungleConfig.SubWorld)
            local v22 = v21 and v21:FindFirstChild(JungleConfig.Room, true)
            local v23 = v22 and v22:FindFirstChild(v19)
            local Tray = v23 and v23:FindFirstChild("Tray")

            if Tray and Tray:IsA("BasePart") then
                local Position = Tray.Position
                local SlotRadius = JungleConfig.SlotRadius
                local v24 = p25.Character and p25.Character:FindFirstChild("HumanoidRootPart")

                if Position ~= nil and v24 ~= nil and (v24.Position - Position).Magnitude <= SlotRadius then
                    local EquippedItemData, EquippedItemData2 = p24.Services.Backpack:GetEquippedItemData(p25)

                    if not EquippedItemData or EquippedItemData.Type ~= "Fish" then
                        Jungle:Fire(true, p25, "Refused", string.format("Hold a %s to place it here!", v20))
                    elseif EquippedItemData.Name == v20 then
                        if p24.Services.Backpack:CanUseItem(p25, EquippedItemData2, {
                            ExpectedType = "Fish"
                        }) then
                            p26.Data.Inventory[EquippedItemData2] = nil
                            p27.Slots[v19] = v20
                            p26:Replicate({
                                Inventory = {
                                    [EquippedItemData2] = "__nil"
                                },
                                Jungle = {
                                    Slots = p27.Slots
                                }
                            })
                            Jungle:Fire(true, p25, "Placed", p28)
                        else
                            Jungle:Fire(true, p25, "Refused", "Unlock that fish first!")
                        end
                    else
                        Jungle:Fire(true, p25, "Refused", string.format("This slot wants a %s!", v20))
                    end
                end
            end
        else
            Jungle:Fire(true, p25, "Refused", JungleConfig.Text.ButtonsFirst)
        end
    end
end

local function insertKey(p29, p30, p31, p32, p33) -- line: 138
    -- upvalues: holdsKey (copy), socketPosition (copy)
    local JungleConfig = p29.Config.JungleConfig
    local Jungle = p29.Events.Server("Jungle")

    if type(p33) == "number" and p33 % 1 == 0 and JungleConfig.Keys[p33] and p32.KeyInserted and not JungleConfig.Inserted(p32.Keys, p33) then
        if JungleConfig.AllPressed(p32.Buttons) then
            local v25 = socketPosition(p29, p33)
            local KeyRadius = JungleConfig.KeyRadius
            local v26 = p30.Character and p30.Character:FindFirstChild("HumanoidRootPart")

            if v25 ~= nil and v26 ~= nil and (v26.Position - v25).Magnitude <= KeyRadius then
                local v27 = JungleConfig.Keys[p33]

                if holdsKey(p31, v27) then
                    p32.Keys[JungleConfig.SocketKey(p33)] = true
                    p31:Replicate({
                        Jungle = {
                            Keys = p32.Keys
                        }
                    })
                    Jungle:Fire(true, p30, "KeyPlaced", p33)
                else
                    Jungle:Fire(true, p30, "Refused", string.format(JungleConfig.Text.NeedKey, v27))
                end
            end
        else
            Jungle:Fire(true, p30, "Refused", JungleConfig.Text.ButtonsFirst)
        end
    end
end

local function claimRod(p34, p35, p36, p37) -- line: 164
    -- upvalues: allPlaced (copy)
    local JungleConfig = p34.Config.JungleConfig
    local Jungle = p34.Events.Server("Jungle")

    if not p37.KeyInserted or p37.RodUnlocked or not JungleConfig.AllPressed(p37.Buttons) then
        return
    end

    if not allPlaced(p37, JungleConfig) or not JungleConfig.AllInserted(p37.Keys) then
        Jungle:Fire(true, p35, "Refused", JungleConfig.Text.RodNeeds)

        return
    end

    local v28 = p34.Modules.World.WorldFolder.ForKey(p34.Config.JungleConfig.SubWorld)
    local v29 = v28 and v28:FindFirstChild(p34.Config.JungleConfig.Room, true)
    local v30 = v29 and v29:FindFirstChild("RodPedestal", true)
    local v31 = v30 and v30:FindFirstChild("RodDisplay", true)

    if v31 and v31:IsA("Attachment") then
        local WorldPosition = v31.WorldPosition
        local PedestalRadius = JungleConfig.PedestalRadius
        local v32 = p35.Character and p35.Character:FindFirstChild("HumanoidRootPart")

        if WorldPosition ~= nil and v32 ~= nil and (v32.Position - WorldPosition).Magnitude <= PedestalRadius then
            local Rod = JungleConfig.Rod
            local v33 = p34.Content.Item.Rod:Get(Rod, true)
            local v34 = if v33 then type(v33.Price) == "number" else nil

            if v33 and v34 then
                if p36.Data.Rods[Rod] then
                    p37.RodUnlocked = true
                    p36:Replicate({
                        Jungle = {
                            RodUnlocked = true
                        }
                    })
                    Jungle:Fire(true, p35, "RodClaimed", Rod)
                else
                    local Price = v33.Price

                    if (p36.Data.Cash or 0) < Price then
                        Jungle:Fire(true, p35, "NoCash", Price)
                    else
                        p37.RodUnlocked = true
                        p36.Data.Cash -= Price
                        p34.Modules.Items.Enchant.Own(p36.Data.Rods, Rod)
                        p36:Replicate({
                            Cash = p36.Data.Cash,
                            Rods = p36.Data.Rods,
                            Jungle = {
                                RodUnlocked = true
                            }
                        })
                        p34.Server.Controllers.Progression.Stats:Record(p36, {
                            CoinsSpent = Price
                        })

                        local Analytics = p34.Server.Controllers.Analytics

                        Analytics:Sink(p35, p36, Price, Analytics.Transaction.Shop, Rod)
                        Analytics:SyncRods(p35, p36)
                        p34.Server.Controllers.Economy.RodShop:Equip(p35, p36, Rod)
                        Jungle:Fire(true, p35, "RodClaimed", Rod)
                    end
                end
            end
        end
    end
end

function t1.Server(p38) -- line: 213
    -- upvalues: giveKey (copy), pressButton (copy), placeFish (copy), insertKey (copy), claimRod (copy)
    local RemoteThrottle = require(game:GetService("ServerScriptService").Modules.RemoteThrottle)

    p38.Events.Server("Jungle"):Connect(function(p39, p40, p41) -- line: 216
        -- upvalues: p38 (copy), RemoteThrottle (copy), giveKey (copy), pressButton (copy), placeFish (copy), insertKey (copy), claimRod (copy)
        if p40 ~= "GiveKey" and p40 ~= "PressButton" and p40 ~= "PlaceFish" and p40 ~= "InsertKey" and p40 ~= "ClaimRod" then
            return
        end

        if RemoteThrottle.Allow(p39, "Jungle", 4) then
            local Profile = p38.Server.ProfileStore:GetProfile(p39)

            if Profile then
                local JungleConfig = p38.Config.JungleConfig
                local v35 = p38.Config.WorldsConfig.Get(if p40 == "GiveKey" then JungleConfig.World else JungleConfig.SubWorld)

                if v35 and Profile.Data.World == v35.UIName then
                    if type(Profile.Data.Jungle) ~= "table" then
                        Profile.Data.Jungle = {
                            KeyInserted = false,
                            RodUnlocked = false,
                            Slots = {},
                            Buttons = {},
                            Keys = {}
                        }
                    end

                    local Jungle2 = Profile.Data.Jungle

                    if type(Jungle2.Slots) ~= "table" then
                        Jungle2.Slots = {}
                    end

                    if type(Jungle2.Buttons) ~= "table" then
                        Jungle2.Buttons = {}
                    end

                    if type(Jungle2.Keys) ~= "table" then
                        Jungle2.Keys = {}
                    end

                    if p40 == "GiveKey" then
                        giveKey(p38, p39, Profile, Jungle2)
                    elseif p40 == "PressButton" then
                        pressButton(p38, p39, Profile, Jungle2, p41)
                    elseif p40 == "PlaceFish" then
                        placeFish(p38, p39, Profile, Jungle2, p41)
                    elseif p40 == "InsertKey" then
                        insertKey(p38, p39, Profile, Jungle2, p41)
                    else
                        claimRod(p38, p39, Profile, Jungle2)
                    end
                end
            end
        end
    end)
end

return t1
