-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

local function holdsKey(p1, p2) -- line: 22
    for _, v1 in p1.Data.Inventory do
        if type(v1) == "table" and v1.Type == "Key" and v1.Name == p2 then
            return true
        end
    end

    return false
end

local function nearKeeper(p3, p4) -- line: 33
    local MazeConfig = p3.Config.MazeConfig
    local v2 = p3.Modules.World.WorldFolder.ForKey(MazeConfig.World)
    local Interactable = v2 and v2:FindFirstChild("Interactable")
    local v3 = Interactable and Interactable:FindFirstChild(MazeConfig.Keeper)
    local v4 = p4.Character and p4.Character:FindFirstChild("HumanoidRootPart")

    if not (v3 and v4) then
        return false
    end

    return (v4.Position - v3:GetPivot().Position).Magnitude <= MazeConfig.TalkRadius
end

local function rotunda(p5) -- line: 46
    local v5 = p5.Modules.World.WorldFolder.ForKey(p5.Config.MazeConfig.SubWorld)

    return v5 and v5:FindFirstChild("Rotunda", true)
end

local function near(p6, p7, p8) -- line: 51
    local v6 = p6.Character and p6.Character:FindFirstChild("HumanoidRootPart")

    if p7 == nil or v6 == nil then
        return false
    end

    return (v6.Position - p7).Magnitude <= p8
end

local function slotKey(p9) -- line: 58
    return "Slot" .. p9
end

local function allPlaced(p10, p11) -- line: 62
    for v7 in ipairs(p11.Slots) do
        if not p11.Filled(p10.Slots, v7) then
            return false
        end
    end

    return true
end

local function giveKey(p12, p13, p14, p15) -- line: 71
    -- upvalues: holdsKey (copy), nearKeeper (copy)
    local MazeConfig = p12.Config.MazeConfig

    if not p15.KeyInserted and nearKeeper(p12, p13) and holdsKey(p14, MazeConfig.Key) then
        p15.KeyInserted = true
        p14:Replicate({
            Maze = {
                KeyInserted = true
            }
        })
        p12.Events.Server("Maze"):Fire(true, p13, "KeyGiven")
    end
end

local function placeFish(p16, p17, p18, p19, p20) -- line: 85
    local MazeConfig = p16.Config.MazeConfig
    local Maze = p16.Events.Server("Maze")

    if type(p20) ~= "number" or p20 % 1 ~= 0 or not MazeConfig.Slots[p20] then
        return
    end

    local v8 = "Slot" .. p20
    local v9 = MazeConfig.Slots[p20]
    local v10

    if not p19.KeyInserted or MazeConfig.Filled(p19.Slots, p20) then
        return
    else
        local v12 = p16.Modules.World.WorldFolder.ForKey(p16.Config.MazeConfig.SubWorld)

        v10 = v12 and v12:FindFirstChild("Rotunda", true)
    end

    local v13 = v10 and v10:FindFirstChild(v8)
    local Tray = v13 and v13:FindFirstChild("Tray")

    if Tray and Tray:IsA("BasePart") then
        local Position = Tray.Position
        local SlotRadius = MazeConfig.SlotRadius
        local v14 = p17.Character and p17.Character:FindFirstChild("HumanoidRootPart")

        if Position ~= nil and v14 ~= nil and (v14.Position - Position).Magnitude <= SlotRadius then
            local EquippedItemData, EquippedItemData2 = p16.Services.Backpack:GetEquippedItemData(p17)

            if not EquippedItemData or EquippedItemData.Type ~= "Fish" then
                Maze:Fire(true, p17, "Refused", string.format("Hold a %s to place it here!", v9))
            elseif EquippedItemData.Name == v9 then
                if p16.Services.Backpack:CanUseItem(p17, EquippedItemData2, {
                    ExpectedType = "Fish"
                }) then
                    p18.Data.Inventory[EquippedItemData2] = nil
                    p19.Slots[v8] = v9
                    p18:Replicate({
                        Inventory = {
                            [EquippedItemData2] = "__nil"
                        },
                        Maze = {
                            Slots = p19.Slots
                        }
                    })
                    Maze:Fire(true, p17, "Placed", p20)
                else
                    Maze:Fire(true, p17, "Refused", "Unlock that fish first!")
                end
            else
                Maze:Fire(true, p17, "Refused", string.format("This slot wants a %s!", v9))
            end
        end
    end
end

local function claimRod(p21, p22, p23, p24) -- line: 129
    -- upvalues: allPlaced (copy)
    local MazeConfig = p21.Config.MazeConfig
    local Maze = p21.Events.Server("Maze")
    local v15, v16

    if not p24.KeyInserted or p24.RodUnlocked then
        v16 = true
    elseif allPlaced(p24, MazeConfig) then
        local v17 = p21.Modules.World.WorldFolder.ForKey(p21.Config.MazeConfig.SubWorld)

        v15 = v17 and v17:FindFirstChild("Rotunda", true)
        v16 = false
    else
        v16 = true
    end

    if v16 then
        return
    end

    local v18 = v15 and v15:FindFirstChild("RodPedestal", true)
    local v19 = v18 and v18:FindFirstChild("RodDisplay", true)

    if not (v19 and v19:IsA("Attachment")) then
        return
    end

    local WorldPosition = v19.WorldPosition
    local PedestalRadius = MazeConfig.PedestalRadius
    local v20 = p22.Character and p22.Character:FindFirstChild("HumanoidRootPart")

    if WorldPosition ~= nil and v20 ~= nil and (v20.Position - WorldPosition).Magnitude <= PedestalRadius then
        local Rod = MazeConfig.Rod
        local v21 = p21.Content.Item.Rod:Get(Rod, true)
        local v22 = if v21 then type(v21.Price) == "number" else nil

        if v21 and v22 then
            if p23.Data.Rods[Rod] then
                p24.RodUnlocked = true
                p23:Replicate({
                    Maze = {
                        RodUnlocked = true
                    }
                })
                Maze:Fire(true, p22, "RodClaimed", Rod)
            else
                local Price = v21.Price

                if (p23.Data.Cash or 0) < Price then
                    Maze:Fire(true, p22, "NoCash", Price)
                else
                    p24.RodUnlocked = true
                    p23.Data.Cash -= Price
                    p21.Modules.Items.Enchant.Own(p23.Data.Rods, Rod)
                    p23:Replicate({
                        Cash = p23.Data.Cash,
                        Rods = p23.Data.Rods,
                        Maze = {
                            RodUnlocked = true
                        }
                    })
                    p21.Server.Controllers.Progression.Stats:Record(p23, {
                        CoinsSpent = Price
                    })

                    local Analytics = p21.Server.Controllers.Analytics

                    Analytics:Sink(p22, p23, Price, Analytics.Transaction.Shop, Rod)
                    Analytics:SyncRods(p22, p23)
                    p21.Server.Controllers.Economy.RodShop:Equip(p22, p23, Rod)
                    Maze:Fire(true, p22, "RodClaimed", Rod)
                end
            end
        end
    end
end

function t1.Server(p25) -- line: 176
    -- upvalues: giveKey (copy), placeFish (copy), claimRod (copy)
    local RemoteThrottle = require(game:GetService("ServerScriptService").Modules.RemoteThrottle)

    p25.Events.Server("Maze"):Connect(function(p26, p27, p28) -- line: 179
        -- upvalues: p25 (copy), RemoteThrottle (copy), giveKey (copy), placeFish (copy), claimRod (copy)
        if p27 ~= "GiveKey" and p27 ~= "PlaceFish" and p27 ~= "ClaimRod" then
            return
        end

        if RemoteThrottle.Allow(p26, "Maze", 4) then
            local Profile = p25.Server.ProfileStore:GetProfile(p26)

            if Profile then
                local MazeConfig = p25.Config.MazeConfig
                local v23 = p25.Config.WorldsConfig.Get(if p27 == "GiveKey" then MazeConfig.World else MazeConfig.SubWorld)

                if v23 and Profile.Data.World == v23.UIName then
                    if type(Profile.Data.Maze) ~= "table" then
                        Profile.Data.Maze = {
                            KeyInserted = false,
                            RodUnlocked = false,
                            Slots = {}
                        }
                    end

                    local Maze2 = Profile.Data.Maze

                    if type(Maze2.Slots) ~= "table" then
                        Maze2.Slots = {}
                    end

                    if p27 == "GiveKey" then
                        giveKey(p25, p26, Profile, Maze2)
                    elseif p27 == "PlaceFish" then
                        placeFish(p25, p26, Profile, Maze2, p28)
                    else
                        claimRod(p25, p26, Profile, Maze2)
                    end
                end
            end
        end
    end)
end

return t1
