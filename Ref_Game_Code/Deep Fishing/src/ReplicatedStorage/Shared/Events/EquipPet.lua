-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 8
        local self = setmetatable({}, {
            __mode = "k"
        })

        local function prune(p2, p3, p4) -- line: 13
            local Inventory = p2.Data.Inventory

            for v2, v3 in pairs(p3) do
                local v4 = Inventory[v2]

                if type(v3) ~= "number" or type(v4) ~= "table" or v4.Type ~= "Pet" then
                    p3[v2] = nil
                    p4[v2] = "__nil"
                end
            end
        end

        local function pruneSpots(p5, p6, p7) -- line: 26
            local t3 = {}

            for v5, v6 in pairs(p5) do
                if type(v6) ~= "number" or v6 % 1 ~= 0 or v6 < 1 or p7 < v6 or t3[v6] then
                    p5[v5] = nil
                    p6[v5] = "__nil"
                else
                    t3[v6] = true
                end
            end
        end

        local function freeSpot(p8, p9) -- line: 40
            local t4 = {}

            for _, v7 in pairs(p8) do
                if type(v7) == "number" then
                    t4[v7] = true
                end
            end

            for i = 1, p9 do
                if not t4[i] then
                    return i
                end
            end

            return nil
        end

        p1.Events.Server("EquipPet"):Connect(function(p10, p11, p12) -- line: 55
            -- upvalues: p1 (copy), self (copy), prune (copy), pruneSpots (copy), freeSpot (copy)
            if type(p11) == "string" and type(p12) == "string" then
                local Profile = p1.Server.ProfileStore:GetProfile(p10)

                if Profile then
                    local elapsed = os.clock()

                    if not (elapsed - (self[p10] or 0) < 0.05) then
                        self[p10] = elapsed

                        local v8 = p11 == "PondEquip" or p11 == "PondUnequip"

                        if not v8 or p1.Server.Controllers.Islands:AtHome(p10) then
                            if type(Profile.Data.EquippedPets) ~= "table" then
                                Profile.Data.EquippedPets = {}
                            end

                            if type(Profile.Data.PondPets) ~= "table" then
                                Profile.Data.PondPets = {}
                            end

                            local EquippedPets2, PondPets2 = Profile.Data.EquippedPets, Profile.Data.PondPets
                            local t5 = {}
                            local t6 = {}

                            prune(Profile, EquippedPets2, t5)
                            prune(Profile, PondPets2, t6)
                            pruneSpots(PondPets2, t6, p1.Config.PetConfig.MaxPondPets)

                            if v8 then
                                if p11 == "PondEquip" and PondPets2[p12] == nil and EquippedPets2[p12] == nil then
                                    local v9 = p1.Services.Backpack:CanUseItem(p10, p12, {
                                        ExpectedType = "Pet",
                                        AllowLocked = true
                                    }) and freeSpot(PondPets2, p1.Config.PetConfig.MaxPondPets)

                                    if v9 then
                                        PondPets2[p12] = v9
                                        t6[p12] = v9
                                    end
                                elseif p11 == "PondUnequip" and PondPets2[p12] ~= nil then
                                    PondPets2[p12] = nil
                                    t6[p12] = "__nil"
                                end
                            elseif p11 == "Equip" and EquippedPets2[p12] == nil and PondPets2[p12] == nil then
                                if p1.Services.Backpack:CanUseItem(p10, p12, {
                                    ExpectedType = "Pet",
                                    AllowLocked = true
                                }) then
                                    local v10 = p1.Config.PetConfig.MaxEquippedFor(Profile.Data)
                                    local n1 = 0
                                    local n2 = 0
                                    local n3 = 0

                                    for _, v11 in pairs(EquippedPets2) do
                                        n1 += 1
                                        n3 = n1

                                        if type(v11) == "number" then
                                            n2 = math.max(n2, v11)
                                        end
                                    end

                                    while v10 <= n3 do
                                        local n4 = 1e999
                                        local v12

                                        for v13, v14 in pairs(EquippedPets2) do
                                            if type(v14) == "number" and v14 < n4 then
                                                n4 = v14
                                                v12 = v13
                                            end
                                        end

                                        if v12 then
                                            EquippedPets2[v12] = nil
                                            t5[v12] = "__nil"
                                            n3 -= 1
                                            continue
                                        end

                                        break
                                    end

                                    if n3 < v10 then
                                        EquippedPets2[p12] = n2 + 1
                                        t5[p12] = n2 + 1
                                    end
                                end
                            elseif p11 == "Unequip" and EquippedPets2[p12] ~= nil then
                                EquippedPets2[p12] = nil
                                t5[p12] = "__nil"
                            end

                            if next(t5) or next(t6) then
                                local t7 = {}

                                if next(t5) then
                                    t7.EquippedPets = t5
                                end

                                if next(t6) then
                                    t7.PondPets = t6
                                end

                                Profile:Replicate(t7)
                                p1.Server.Controllers.Pet:Refresh(p10)
                            end
                        end
                    end
                end
            end
        end)
    end
}
