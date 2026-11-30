-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")

return {
    Server = function(p1) -- Server | line: 5
        -- upvalues: Players (copy)
        local t2 = {
            Left = true,
            Right = true
        }
        local t3 = {}
        local self = setmetatable({}, {
            __mode = "k"
        })
        local PetConfig = p1.Config.PetConfig
        local Pet = p1.Content.Item.Pet
        local StarMerge = p1.Events.Server("StarMerge")
        local SaveHealth = require(game.ServerScriptService.Modules.SaveHealth)

        local function same(p2, p3) -- line: 15
            -- upvalues: PetConfig (copy), Pet (copy)
            if p2.Name == p3.Name and Pet:IsShiny(p2) == Pet:IsShiny(p3) then
                return PetConfig.StarsOf(p2) == PetConfig.StarsOf(p3)
            end

            return false
        end

        local function valid(p4, p5, p6) -- line: 19
            -- upvalues: p1 (copy), PetConfig (copy), Pet (copy)
            local v2 = p5[p6]

            if type(v2) == "table" and v2.Type == "Pet" and Pet.Items[v2.Name] ~= nil and PetConfig.StarsOf(v2) < PetConfig.Stars.Max then
                return (p1.Services.Backpack:CanUseItem(p4, p6, {
                    ExpectedType = "Pet",
                    AllowLocked = true
                }))
            end

            return false
        end

        local function merge(p7, p8, p9) -- line: 28
            -- upvalues: p1 (copy), PetConfig (copy), Pet (copy), StarMerge (copy), SaveHealth (copy), valid (copy)
            local Data = p8.Data
            local Inventory = Data.Inventory
            local Left, Right = p9.Left, p9.Right

            p9.Left = nil
            p9.Right = nil

            local v3 = Inventory[Left]
            local v4 = Inventory[Right]

            if not v3
                or not v4
                or not valid(p7, Inventory, Left)
                or not valid(p7, Inventory, Right)
                or v3.Name ~= v4.Name
                or Pet:IsShiny(v3) ~= Pet:IsShiny(v4)
                or PetConfig.StarsOf(v3) ~= PetConfig.StarsOf(v4) then
                StarMerge:Fire(true, p7, "Rejected", "changed")

                return
            end

            if SaveHealth.IsFailing(p7) then
                StarMerge:Fire(true, p7, "Rejected", "saving")
            else
                local v5 = PetConfig.StarsOf(v3) + 1
                local v6 = Pet:IsShiny(v3)
                local v7, v8 = PetConfig.MergeLevel(v3, v4, PetConfig.MaxLevel(Pet.Items[v3.Name], v6, v5))
                local v9 = table.clone(v3)

                v9.Data = table.clone(if type(v3.Data) == "table" then v3.Data else {})
                v9.Data.Stars = v5
                v9.Data.Level = v7
                v9.Data.XP = v8

                local v10 = type(v3.Data) == "table"
                local Locked = if v10 then v3.Data.Locked else nil

                if not v10 or not Locked then
                    Locked = type(v4.Data) == "table" and v4.Data.Locked
                end

                v9.Data.Locked = Locked or nil

                local v11 = p1.Utils.Common.GenerateGUID()

                Inventory[v11] = v9
                Inventory[Left] = nil
                Inventory[Right] = nil

                local t6 = {
                    Inventory = {
                        [v11] = v9,
                        [Left] = "__nil",
                        [Right] = "__nil"
                    }
                }
                local v12 = false

                for _, v13 in { "EquippedPets", "PondPets" } do
                    local v14 = Data[v13]

                    if type(v14) == "table" and (v14[Left] ~= nil or v14[Right] ~= nil) then
                        local v15 = if v14[Left] == nil then v14[Right] else v14[Left]

                        v14[Left] = nil
                        v14[Right] = nil

                        local t8 = {
                            [Left] = "__nil",
                            [Right] = "__nil"
                        }

                        if not v12 then
                            v14[v11] = v15
                            v12 = true
                            t8[v11] = v15
                        end

                        t6[v13] = t8
                    end
                end

                p8:Replicate(t6)
                p1.Server.Controllers.Pet:Refresh(p7)
                p1.Server.Controllers.Progression.Stats:Record(p8, {
                    StarMerges = 1
                })
                StarMerge:Fire(true, p7, "Merged", v11, {
                    Name = v9.Name,
                    Shiny = v6,
                    Stars = v5,
                    Level = v7
                })
            end
        end

        StarMerge:Connect(function(p10, p11, p12, p13) -- line: 78
            -- upvalues: p1 (copy), t2 (copy), t3 (copy), self (copy), PetConfig (copy), Pet (copy), StarMerge (copy), valid (copy), merge (copy)
            if type(p11) ~= "string" then
                return
            end

            local elapsed = os.clock()

            if not (elapsed - (self[p10] or 0) < 0.25) or p11 == "Reset" then
                self[p10] = elapsed

                local v16 = t3[p10]

                if not v16 then
                    v16 = {}
                    t3[p10] = v16
                end

                if p11 == "Reset" then
                    if v16.Left or v16.Right then
                        v16.Left = nil
                        v16.Right = nil
                        StarMerge:Fire(true, p10, "Reset")
                    end
                elseif t2[p12] then
                    local Profile = p1.Server.ProfileStore:GetProfile(p10)

                    if Profile and p1.Server.Controllers.Islands:AtHome(p10) then
                        local v17 = if p12 == "Left" then "Right" else "Left"

                        if p11 == "Remove" then
                            v16[p12] = nil
                            StarMerge:Fire(true, p10, "Removed", p12)
                        elseif p11 == "Add" and type(p13) == "string" and not v16[p12] and v16[v17] ~= p13 then
                            local Inventory = Profile.Data.Inventory

                            if not valid(p10, Inventory, p13) then
                                StarMerge:Fire(true, p10, "Rejected", "invalid")
                            else
                                local v18 = v16[v17]
                                local v19 = true

                                if v18 then
                                    if Inventory[v18] then
                                        local v20 = Inventory[v18]
                                        local v21 = Inventory[p13]

                                        v19 = v20.Name == v21.Name and Pet:IsShiny(v20) == Pet:IsShiny(v21) and PetConfig.StarsOf(v20) == PetConfig.StarsOf(v21)
                                    else
                                        v19 = false
                                    end
                                end

                                if not v19 then
                                    StarMerge:Fire(true, p10, "Rejected", "mismatch")
                                else
                                    v16[p12] = p13
                                    StarMerge:Fire(true, p10, "Added", p12, p13)

                                    if v16.Left and v16.Right then
                                        merge(p10, Profile, v16)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
        Players.PlayerRemoving:Connect(function(p14) -- line: 129
            -- upvalues: t3 (copy)
            t3[p14] = nil
        end)
    end
}
