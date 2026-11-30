-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 6
        local self = setmetatable({}, {
            __mode = "k"
        })

        local function prune(p2, p3) -- line: 12
            local Inventory = p2.Data.Inventory

            for v2 in pairs(p2.Data.EquippedFish) do
                local v3 = Inventory[v2]

                if type(v3) ~= "table" or v3.Type ~= "Fish" then
                    p2.Data.EquippedFish[v2] = nil
                    p3[v2] = "__nil"
                end
            end
        end

        p1.Events.Server("EquipFish"):Connect(function(p4, p5, p6) -- line: 23
            -- upvalues: p1 (copy), self (copy), prune (copy)
            if type(p5) == "string" and type(p6) == "string" then
                local Profile = p1.Server.ProfileStore:GetProfile(p4)

                if Profile then
                    local elapsed = os.clock()

                    if not (elapsed - (self[p4] or 0) < 0.05) then
                        self[p4] = elapsed

                        if type(Profile.Data.EquippedFish) ~= "table" then
                            Profile.Data.EquippedFish = {}
                        end

                        local EquippedFish2 = Profile.Data.EquippedFish
                        local t3 = {}
                        local t4 = {}

                        prune(Profile, t3)

                        if p5 ~= "Equip" or EquippedFish2[p6] ~= nil then
                            if p5 == "Unequip" and EquippedFish2[p6] ~= nil then
                                EquippedFish2[p6] = nil
                                t3[p6] = "__nil"
                                p1.Server.Controllers.Backpack:RequestEquip(p4, p6, "Unequip")
                            end
                        else
                            local v4, v5 = p1.Services.Backpack:CanUseItem(p4, p6, {
                                ExpectedType = "Fish",
                                AllowLocked = true
                            })

                            if v4 and not p1.Services.Backpack:RelicKey(v5) then
                                local n1 = 0
                                local n2 = 0

                                for _, v6 in pairs(EquippedFish2) do
                                    n1 += 1

                                    if type(v6) == "number" and n2 < v6 then
                                        n2 = v6
                                    end
                                end

                                if n1 < p1.Config.EquippedFishConfig.Max then
                                    EquippedFish2[p6] = n2 + 1
                                    t3[p6] = n2 + 1

                                    local HotbarItems = Profile.Data.HotbarItems

                                    if type(HotbarItems) == "table" and HotbarItems[p6] ~= nil then
                                        HotbarItems[p6] = nil
                                        t4.HotbarItems = {
                                            [p6] = "__nil"
                                        }
                                    end
                                end
                            end
                        end

                        if next(t3) then
                            t4.EquippedFish = t3
                        end

                        if next(t4) then
                            Profile:Replicate(t4)
                        end
                    end
                end
            end
        end)
    end
}
