-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 19
        local HotbarConfig = p1.Config.HotbarConfig
        local t1 = {}

        for _, v1 in ipairs(HotbarConfig.Fixed) do
            t1[v1] = true
        end

        local self = setmetatable({}, {
            __mode = "k"
        })

        local function remove(p2, p3, p4) -- line: 27
            if p2[p3] ~= nil then
                p2[p3] = nil
                p4[p3] = "__nil"
            end
        end

        local function prune(p5, p6, p7) -- line: 37
            -- upvalues: t1 (copy)
            local Inventory = p5.Inventory

            for v3 in pairs(p5.HotbarItems) do
                if type(Inventory[v3]) ~= "table" or p5.EquippedFish[v3] ~= nil then
                    local HotbarItems = p5.HotbarItems

                    if HotbarItems[v3] ~= nil then
                        HotbarItems[v3] = nil
                        p6[v3] = "__nil"
                    end
                end
            end

            for v5 in pairs(p5.HotbarOrder) do
                if not t1[v5] and p5.EquippedFish[v5] == nil and p5.HotbarItems[v5] == nil then
                    local HotbarOrder = p5.HotbarOrder

                    if HotbarOrder[v5] ~= nil then
                        HotbarOrder[v5] = nil
                        p7[v5] = "__nil"
                    end
                end
            end
        end

        local function pin(p8, p9, p10, p11, p12) -- line: 51
            -- upvalues: p1 (copy), HotbarConfig (copy)
            if p9.HotbarItems[p10] ~= nil or p9.EquippedFish[p10] ~= nil or not p1.Services.Backpack:IsDisplayable(p8, p10, p9) then
                return
            end

            local t4 = {}
            local n1 = 0

            for v6, v7 in pairs(p9.HotbarItems) do
                local v8 = if type(v7) == "number" then v7 else 0

                n1 = math.max(n1, v8)
                table.insert(t4, {
                    GUID = v6,
                    Order = v8
                })
            end

            table.sort(t4, function(p13, p14) -- line: 67
                return p13.Order < p14.Order
            end)

            for i = 1, #t4 - HotbarConfig.ItemsMax + 1 do
                local GUID = t4[i].GUID
                local HotbarItems = p9.HotbarItems

                if HotbarItems[GUID] ~= nil then
                    HotbarItems[GUID] = nil
                    p11[GUID] = "__nil"
                end

                local HotbarOrder = p9.HotbarOrder

                if HotbarOrder[GUID] ~= nil then
                    HotbarOrder[GUID] = nil
                    p12[GUID] = "__nil"
                end
            end

            p9.HotbarItems[p10] = n1 + 1
            p11[p10] = n1 + 1
        end

        local function setOrder(p15, p16, p17) -- line: 79
            -- upvalues: t1 (copy)
            local t6 = {}
            local n2 = 0

            for i = 1, math.min(#p16, 16) do
                local v11 = p16[i]
                local v12, v13

                if type(v11) == "string" and t6[v11] == nil then
                    if t1[v11] then
                        v13 = false
                    elseif p15.EquippedFish[v11] == nil and p15.HotbarItems[v11] == nil then
                        v12 = n2
                        v13 = true
                    else
                        v13 = false
                    end
                else
                    v12 = n2
                    v13 = true
                end

                if not v13 then
                    v12 = n2 + 1
                    t6[v11] = v12
                end

                n2 = v12
            end

            for v14 in pairs(p15.HotbarOrder) do
                if t6[v14] == nil then
                    local HotbarOrder = p15.HotbarOrder

                    if HotbarOrder[v14] ~= nil then
                        HotbarOrder[v14] = nil
                        p17[v14] = "__nil"
                    end
                end
            end

            for v15, v16 in pairs(t6) do
                if p15.HotbarOrder[v15] ~= v16 then
                    p15.HotbarOrder[v15] = v16
                    p17[v15] = v16
                end
            end
        end

        p1.Events.Server("Hotbar"):Connect(function(p18, p19, p20) -- line: 103
            -- upvalues: p1 (copy), self (copy), prune (copy), pin (copy), setOrder (copy)
            if type(p19) ~= "string" then
                return
            end

            local Profile = p1.Server.ProfileStore:GetProfile(p18)

            if Profile then
                local elapsed = os.clock()

                if not (elapsed - (self[p18] or 0) < 0.05) then
                    self[p18] = elapsed

                    local Data = Profile.Data

                    for _, v17 in ipairs({ "HotbarItems", "HotbarOrder", "EquippedFish" }) do
                        if type(Data[v17]) ~= "table" then
                            Data[v17] = {}
                        end
                    end

                    local t7 = {}
                    local t8 = {}

                    prune(Data, t7, t8)

                    if p19 == "Pin" and type(p20) == "string" then
                        pin(p18, Data, p20, t7, t8)
                    elseif p19 == "Unpin" and type(p20) == "string" then
                        local HotbarItems = Data.HotbarItems

                        if HotbarItems[p20] ~= nil then
                            HotbarItems[p20] = nil
                            t7[p20] = "__nil"
                        end

                        local HotbarOrder = Data.HotbarOrder

                        if HotbarOrder[p20] ~= nil then
                            HotbarOrder[p20] = nil
                            t8[p20] = "__nil"
                        end

                        p1.Server.Controllers.Backpack:RequestEquip(p18, p20, "Unequip")
                    elseif p19 == "Order" and type(p20) == "table" then
                        setOrder(Data, p20, t8)
                    end

                    local t9 = {}

                    if next(t7) then
                        t9.HotbarItems = t7
                    end

                    if next(t8) then
                        t9.HotbarOrder = t8
                    end

                    if next(t9) then
                        Profile:Replicate(t9)
                    end
                end
            end
        end)
    end
}
