-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

local function holdsKey(p1, p2) -- line: 23
    for _, v1 in p1.Data.Inventory do
        if type(v1) == "table" and v1.Type == "Key" and v1.Name == p2 then
            return true
        end
    end

    return false
end

local function near(p3, p4, p5) -- line: 32
    local v2 = p3.Character and p3.Character:FindFirstChild("HumanoidRootPart")

    if p4 == nil or v2 == nil then
        return false
    end

    return (v2.Position - p4).Magnitude <= p5
end

local function guardPosition(p6) -- line: 39
    local VolcanoConfig = p6.Config.VolcanoConfig
    local v3 = p6.Modules.World.WorldFolder.ForKey(VolcanoConfig.World)
    local Interactable = v3 and v3:FindFirstChild("Interactable")
    local v4 = Interactable and Interactable:FindFirstChild(VolcanoConfig.Keeper)

    return v4 and v4:GetPivot().Position
end

local function leverPosition(p7, p8) -- line: 47
    local v5 = p7.Modules.World.WorldFolder.ForKey(p7.Config.VolcanoConfig.SubWorld)
    local v6 = v5 and v5:FindFirstChild("Lever" .. p8, true)

    return if v6 and v6:IsA("Model") then v6:GetPivot().Position else nil
end

local function rotunda(p9) -- line: 57
    local v7 = p9.Modules.World.WorldFolder.ForKey(p9.Config.VolcanoConfig.SubWorld)

    return v7 and v7:FindFirstChild(p9.Config.VolcanoConfig.Room, true)
end

local function slotKey(p10) -- line: 63
    return "Slot" .. p10
end

local function allPlaced(p11, p12) -- line: 67
    for v8 in ipairs(p12.Slots) do
        if not p12.Filled(p11.Slots, v8) then
            return false
        end
    end

    return true
end

local function leversDone(p13, p14) -- line: 76
    return p14.AllPulled(p13:GetAttribute(p14.LeverAttribute))
end

local function giveKey(p15, p16, p17, p18) -- line: 80
    -- upvalues: holdsKey (copy), guardPosition (copy)
    local VolcanoConfig = p15.Config.VolcanoConfig

    if p18.KeyInserted then
        return
    end

    local v9 = guardPosition(p15)
    local TalkRadius = VolcanoConfig.TalkRadius
    local v10 = p16.Character and p16.Character:FindFirstChild("HumanoidRootPart")

    if not (v9 ~= nil and v10 ~= nil and (v10.Position - v9).Magnitude <= TalkRadius and holdsKey(p17, VolcanoConfig.Key)) then
        return
    end

    p18.KeyInserted = true
    p17:Replicate({
        Volcano = {
            KeyInserted = true
        }
    })
    p15.Events.Server("Volcano"):Fire(true, p16, "KeyGiven")
end

local function pullLever(p19, p20, p21) -- line: 93
    -- upvalues: leverPosition (copy)
    local VolcanoConfig = p19.Config.VolcanoConfig
    local Attribute, v11

    if type(p21) ~= "number" or p21 % 1 ~= 0 or p21 < 1 or VolcanoConfig.Levers < p21 then
        v11 = true
    else
        Attribute = p20:GetAttribute(VolcanoConfig.LeverAttribute)

        if type(Attribute) ~= "number" then
            Attribute = 0
        end

        v11 = false
    end

    if not v11 and not VolcanoConfig.Pulled(Attribute, p21) then
        local v12 = leverPosition(p19, p21)
        local LeverRadius = VolcanoConfig.LeverRadius
        local v13 = p20.Character and p20.Character:FindFirstChild("HumanoidRootPart")

        if v12 ~= nil and v13 ~= nil and (v13.Position - v12).Magnitude <= LeverRadius then
            local v14 = Attribute + 2 ^ (p21 - 1)

            p20:SetAttribute(VolcanoConfig.LeverAttribute, v14)
            p19.Events.Server("Volcano"):Fire(true, p20, "Lever", p21, v14)
        end
    end
end

local function placeFish(p22, p23, p24, p25, p26) -- line: 111
    local VolcanoConfig = p22.Config.VolcanoConfig
    local Volcano = p22.Events.Server("Volcano")

    if type(p26) ~= "number" or p26 % 1 ~= 0 or not VolcanoConfig.Slots[p26] then
        return
    end

    local v15 = "Slot" .. p26
    local v16 = VolcanoConfig.Slots[p26]

    if p25.KeyInserted and not VolcanoConfig.Filled(p25.Slots, p26) then
        if VolcanoConfig.AllPulled(p23:GetAttribute(VolcanoConfig.LeverAttribute)) then
            local v17 = p22.Modules.World.WorldFolder.ForKey(p22.Config.VolcanoConfig.SubWorld)
            local v18 = v17 and v17:FindFirstChild(p22.Config.VolcanoConfig.Room, true)
            local v19 = v18 and v18:FindFirstChild(v15)
            local Tray = v19 and v19:FindFirstChild("Tray")

            if Tray and Tray:IsA("BasePart") then
                local Position = Tray.Position
                local SlotRadius = VolcanoConfig.SlotRadius
                local v20 = p23.Character and p23.Character:FindFirstChild("HumanoidRootPart")

                if Position ~= nil and v20 ~= nil and (v20.Position - Position).Magnitude <= SlotRadius then
                    local EquippedItemData, EquippedItemData2 = p22.Services.Backpack:GetEquippedItemData(p23)

                    if not EquippedItemData or EquippedItemData.Type ~= "Fish" then
                        Volcano:Fire(true, p23, "Refused", string.format("Hold a %s to place it here!", v16))
                    elseif EquippedItemData.Name == v16 then
                        if p22.Services.Backpack:CanUseItem(p23, EquippedItemData2, {
                            ExpectedType = "Fish"
                        }) then
                            p24.Data.Inventory[EquippedItemData2] = nil
                            p25.Slots[v15] = v16
                            p24:Replicate({
                                Inventory = {
                                    [EquippedItemData2] = "__nil"
                                },
                                Volcano = {
                                    Slots = p25.Slots
                                }
                            })
                            Volcano:Fire(true, p23, "Placed", p26)
                        else
                            Volcano:Fire(true, p23, "Refused", "Unlock that fish first!")
                        end
                    else
                        Volcano:Fire(true, p23, "Refused", string.format("This slot wants a %s!", v16))
                    end
                end
            end
        else
            Volcano:Fire(true, p23, "Refused", "Pull all 4 levers first!")
        end
    end
end

local function claimRod(p27, p28, p29, p30) -- line: 158
    -- upvalues: allPlaced (copy)
    local VolcanoConfig = p27.Config.VolcanoConfig
    local Volcano = p27.Events.Server("Volcano")

    if p30.KeyInserted and not p30.RodUnlocked and allPlaced(p30, VolcanoConfig) then
        if VolcanoConfig.AllPulled(p28:GetAttribute(VolcanoConfig.LeverAttribute)) then
            local v21 = p27.Modules.World.WorldFolder.ForKey(p27.Config.VolcanoConfig.SubWorld)
            local v22 = v21 and v21:FindFirstChild(p27.Config.VolcanoConfig.Room, true)
            local v23 = v22 and v22:FindFirstChild("RodPedestal", true)
            local v24 = v23 and v23:FindFirstChild("RodDisplay", true)

            if v24 and v24:IsA("Attachment") then
                local WorldPosition = v24.WorldPosition
                local PedestalRadius = VolcanoConfig.PedestalRadius
                local v25 = p28.Character and p28.Character:FindFirstChild("HumanoidRootPart")

                if WorldPosition ~= nil and v25 ~= nil and (v25.Position - WorldPosition).Magnitude <= PedestalRadius then
                    local Rod = VolcanoConfig.Rod
                    local v26 = p27.Content.Item.Rod:Get(Rod, true)
                    local v27 = if v26 then type(v26.Price) == "number" else nil

                    if v26 and v27 then
                        if p29.Data.Rods[Rod] then
                            p30.RodUnlocked = true
                            p29:Replicate({
                                Volcano = {
                                    RodUnlocked = true
                                }
                            })
                            Volcano:Fire(true, p28, "RodClaimed", Rod)
                        else
                            local Price = v26.Price

                            if (p29.Data.Cash or 0) < Price then
                                Volcano:Fire(true, p28, "NoCash", Price)
                            else
                                p30.RodUnlocked = true
                                p29.Data.Cash -= Price
                                p27.Modules.Items.Enchant.Own(p29.Data.Rods, Rod)
                                p29:Replicate({
                                    Cash = p29.Data.Cash,
                                    Rods = p29.Data.Rods,
                                    Volcano = {
                                        RodUnlocked = true
                                    }
                                })
                                p27.Server.Controllers.Progression.Stats:Record(p29, {
                                    CoinsSpent = Price
                                })

                                local Analytics = p27.Server.Controllers.Analytics

                                Analytics:Sink(p28, p29, Price, Analytics.Transaction.Shop, Rod)
                                Analytics:SyncRods(p28, p29)
                                p27.Server.Controllers.Economy.RodShop:Equip(p28, p29, Rod)
                                Volcano:Fire(true, p28, "RodClaimed", Rod)
                            end
                        end
                    end
                end
            end
        else
            Volcano:Fire(true, p28, "Refused", "Pull all 4 levers first!")
        end
    end
end

function t1.Server(p31) -- line: 209
    -- upvalues: giveKey (copy), pullLever (copy), placeFish (copy), claimRod (copy)
    local RemoteThrottle = require(game:GetService("ServerScriptService").Modules.RemoteThrottle)

    p31.Events.Server("Volcano"):Connect(function(p32, p33, p34) -- line: 212
        -- upvalues: p31 (copy), RemoteThrottle (copy), giveKey (copy), pullLever (copy), placeFish (copy), claimRod (copy)
        if p33 ~= "GiveKey" and p33 ~= "PullLever" and p33 ~= "PlaceFish" and p33 ~= "ClaimRod" then
            return
        end

        if RemoteThrottle.Allow(p32, "Volcano", 4) then
            local Profile = p31.Server.ProfileStore:GetProfile(p32)

            if Profile then
                local VolcanoConfig = p31.Config.VolcanoConfig
                local v28 = p31.Config.WorldsConfig.Get(if p33 == "GiveKey" then VolcanoConfig.World else VolcanoConfig.SubWorld)

                if v28 and Profile.Data.World == v28.UIName then
                    if type(Profile.Data.Volcano) ~= "table" then
                        Profile.Data.Volcano = {
                            KeyInserted = false,
                            RodUnlocked = false,
                            Slots = {}
                        }
                    end

                    local Volcano2 = Profile.Data.Volcano

                    if type(Volcano2.Slots) ~= "table" then
                        Volcano2.Slots = {}
                    end

                    if p33 == "GiveKey" then
                        giveKey(p31, p32, Profile, Volcano2)
                    elseif p33 == "PullLever" then
                        pullLever(p31, p32, p34)
                    elseif p33 == "PlaceFish" then
                        placeFish(p31, p32, Profile, Volcano2, p34)
                    else
                        claimRod(p31, p32, Profile, Volcano2)
                    end
                end
            end
        end
    end)
end

return t1
