-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local UserInputService = game:GetService("UserInputService")

return {
    ScreenFree = function(p1) -- ScreenFree | line: 7
        if p1.IsOpen then
            return false
        end

        local Manager = p1.UI.Manager

        return not (Manager and #Manager.Opened.Frames > 0)
    end,
    Init = function(p2) -- Init | line: 15
        -- upvalues: UserInputService (copy)
        UserInputService.InputBegan:Connect(function(p3, p4) -- line: 16
            -- upvalues: p2 (copy)
            if not p4 and (p3.UserInputType == Enum.UserInputType.MouseButton1 or p3.KeyCode == Enum.KeyCode.ButtonR2) and p3 ~= p2.CloseConsumedInput and p2:ScreenFree() then
                p2:OnToolActivated()
            end
        end)
        UserInputService.TouchTap:Connect(function(p5, p6) -- line: 30
            -- upvalues: p2 (copy)
            if not p6 and p2:ScreenFree() then
                local v1 = p5[1]

                if v1 and not p2.Controllers.Fishing:TouchBlocked(v1) then
                    p2:OnToolActivated()
                end
            end
        end)

        local t2 = {
            SkinChest = true,
            BossRelic = true,
            BoatBottle = true
        }

        p2.Named = {}
        p2.Handlers = {}

        for _, child in ipairs(script:GetChildren()) do
            if child:IsA("ModuleScript") and (p2.Content.Item:GetCategory(child.Name) or t2[child.Name]) then
                local v2 = require(child)

                setmetatable(v2, {
                    __index = p2
                })
                p2.Handlers[child.Name] = v2

                if rawget(v2, "Init") then
                    v2:Init()
                end
            end
        end
    end,
    OpenAction = function(_, p8) -- OpenAction | line: 60
        local v3 = p8 and p8.Info

        if v3 and v3.ToolTip and v3.ToolTip ~= "" then
            return v3.ToolTip
        end

        return "open"
    end,
    BulkStack = function(p9, p10) -- BulkStack | line: 68
        local v4 = p9.PlayerData:Get()

        v4 = v4 and v4.Inventory and v4.Inventory[p10]

        local v5, v6

        if type(v4) == "table" then
            if type(v4.Data) == "table" then
                local v7 = tonumber(v4.Data.Amount)

                if v7 then
                    v5 = v7
                    v6 = true
                else
                    v6 = false
                end
            else
                v6 = false
            end
        else
            v6 = false
        end

        if not v6 then
            v5 = 1
        end

        return if v5 >= 10 then v4 else nil
    end,
    OpenOrBulk = function(p11, p12, p13) -- OpenOrBulk | line: 78
        local GUID = p12.Slot and p12.Slot.GUID or p11.EquippedGUID

        if GUID then
            local v8 = p11:BulkStack(GUID)

            if v8 then
                p11.UI:Open("BulkOpen", {
                    GUID = GUID,
                    Name = v8.Name,
                    Type = v8.Type,
                    Remote = p13
                })
            else
                p11.Events.Client(p13):Fire(true, "Open", GUID)
            end
        end
    end,
    ResolveSlot = function(p14, p15) -- ResolveSlot | line: 92
        local v9 = p14.SlotsByGUID and p14.SlotsByGUID[p15]

        if v9 then
            return v9
        end

        for _, v10 in pairs(p14.SlotsByKey or {}) do
            if v10.GUID == p15 or v10.GUIDs and table.find(v10.GUIDs, p15) then
                return v10
            end
        end

        return nil
    end,
    ResolveHandler = function(p16, p17) -- ResolveHandler | line: 105
        local v11 = p16:ResolveSlot(p17)
        local ItemData = v11 and v11.ItemData or p16.InventoryCache[p17]
        local v12

        if ItemData and ItemData.Type and ItemData.Name then
            local Category = p16.Content.Item:GetCategory(ItemData.Type)

            v12 = Category and Category:Get(ItemData.Name, true)
        end

        local v13, v14

        if v12 and v12.Kind then
            local v15 = p16.Handlers[v12.Kind]

            if v15 then
                v13 = v15
                v14 = true
            else
                v14 = false
            end
        else
            v14 = false
        end

        if not v14 then
            v13 = ItemData and ItemData.Type and p16.Handlers[ItemData.Type]
        end

        return v13, {
            ItemData = ItemData,
            Info = v12,
            Slot = v11,
            GUID = p17
        }
    end,
    OnEquippedChanged = function(p18, p19) -- OnEquippedChanged | line: 125
        if not p18.Handlers or p19 == p18.NotifiedGUID then
            return
        end

        p18.NotifiedGUID = p19

        local NotifiedHandler = p18.NotifiedHandler

        p18.NotifiedHandler = nil

        if NotifiedHandler and NotifiedHandler.OnUnequipped then
            NotifiedHandler:OnUnequipped()
        end

        if p19 then
            local v16, v17 = p18:ResolveHandler(p19)

            if v16 then
                p18.NotifiedHandler = v16

                if v16.OnEquipped then
                    v16:OnEquipped(v17)
                end
            end
        end
    end,
    RegisterNamed = function(p20, p21, p22) -- RegisterNamed | line: 153
        p20.Named[p21] = p22
    end,
    IsCasting = function(p23) -- IsCasting | line: 157
        local ThrowCinematic = p23.Controllers.ThrowCinematic

        if ThrowCinematic.Active ~= true and rawget(ThrowCinematic, "OutroToken") == nil then
            return p23.Controllers.Fishing.Charging == true
        end

        return true
    end,
    OnToolActivated = function(p24) -- OnToolActivated | line: 164
        local EquippedGUID = p24.EquippedGUID

        if EquippedGUID and not p24:IsCasting() then
            local v18 = p24.Named[EquippedGUID]

            if v18 then
                v18()
            else
                local child

                if p24.Character then
                    for _, child2 in ipairs(p24.Character:GetChildren()) do
                        if child2:IsA("Tool") and child2.Name == EquippedGUID and child2 ~= p24.PredictedTool then
                            child = child2
                            break
                        end
                    end
                end

                local v19, v20 = p24:ResolveHandler(EquippedGUID)

                if v19 and v19.OnActivated then
                    v20.Tool = child
                    v19:OnActivated(v20)
                end
            end
        end
    end
}
