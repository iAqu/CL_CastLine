-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local v1 = Color3.fromRGB(255, 80, 80)
local v2 = Color3.fromRGB(255, 170, 60)
local v3 = Color3.fromRGB(255, 255, 255)
local v4 = Color3.fromRGB(190, 190, 190)

return {
    ProductToItem = function(p1, p2) -- ProductToItem | line: 19
        for v5, v6 in pairs(p1.Configs) do
            if v6.Products and v6.Products[p2] then
                return v5
            end
        end

        return nil
    end,
    ProductOf = function(_, p4) -- ProductOf | line: 28
        local Product = p4:GetAttribute("Product")

        if type(Product) ~= "string" or Product == "" then
            return p4.Name
        end

        return Product
    end,
    DisplayName = function(p5, p6) -- DisplayName | line: 36
        local v7 = p5.Configs[p6]

        return v7 and v7.Name or p6
    end,
    IsProductSoldOut = function(p7, p8) -- IsProductSoldOut | line: 41
        local v8 = p7:ProductToItem(p8)

        if v8 then
            return (p7.Current[v8] or 1) <= 0
        end

        return false
    end,
    SoldOutToast = function(p9, p10) -- SoldOutToast | line: 49
        p9.Utils.Messaging.Notification({
            Style = "Error",
            Duration = 3,
            Sound = "Error",
            Text = string.format("%s is SOLD OUT!", p9:DisplayName(p10))
        })
    end,
    TextFor = function(p11, p12) -- TextFor | line: 60
        -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy)
        local v9 = p11.Current[p12]
        local v10 = p11.Max[p12]

        if not (v9 and v10 and v10 > 0) then
            return "Loading...", v4
        end

        local v11 = p11.Configs[p12]
        local v12 = v11 and v11.LowStockPercentage or 20

        if v9 <= 0 then
            return string.format("0/%d (SOLD OUT)", v10), v1
        end

        local v13 = string.format("%d/%d", v9, v10)

        if v9 < v10 * v12 / 100 then
            return v13, v2
        end

        return v13, v3
    end,
    Paint = function(p13, p14, p15) -- Paint | line: 75
        p13.Current[p14] = p15

        local v14, v15 = p13:TextFor(p14)

        for _, v16 in ipairs(p13.Labels[p14] or {}) do
            if v16.Parent then
                v16.Text = v14
                v16.TextColor3 = v15
            end
        end

        for _, v17 in ipairs(p13.Prompts[p14] or {}) do
            if v17.Parent then
                p13.Modules.Interaction.Proximity.SetEnabled(v17, p15 > 0)
            end
        end
    end,
    RegisterLabel = function(p16, p17) -- RegisterLabel | line: 94
        if p16.Registered[p17] or not p17:IsA("TextLabel") and not p17:IsA("TextBox") then
            return
        end

        local v18 = p16.LabelToItem[p17.Name]

        if v18 then
            p16.Registered[p17] = true
            table.insert(p16.Labels[v18], p17)

            if p16.Current[v18] then
                p16:Paint(v18, p16.Current[v18])
            elseif p16.Ready then
                task.spawn(function() -- line: 114
                    -- upvalues: p16 (copy), v18 (copy)
                    p16:Fetch(v18)
                end)
            end
        end
    end,
    RegisterPurchase = function(p18, p19) -- RegisterPurchase | line: 120
        if p18.Registered[p19] then
            return
        end

        local v20 = p18:ProductToItem(p18:ProductOf(p19))

        if v20 then
            p18.Registered[p19] = true

            if p19:IsA("GuiButton") then
                table.insert(p18.Buttons[v20], p19)
                p18.ElementConnections[p19] = {
                    p19.MouseButton1Click:Connect(function() -- line: 135
                        -- upvalues: p18 (copy), v20 (copy)
                        if (p18.Current[v20] or 1) <= 0 then
                            p18:SoldOutToast(v20)
                        end
                    end)
                }
            elseif p19:IsA("ProximityPrompt") then
                table.insert(p18.Prompts[v20], p19)
            end

            if p18.Current[v20] then
                p18:Paint(v20, p18.Current[v20])
            end
        end
    end,
    Unregister = function(p20, p21) -- Unregister | line: 150
        p20.Registered[p21] = nil

        local v23 = p20.ElementConnections[p21]

        if v23 then
            for _, v24 in ipairs(v23) do
                v24:Disconnect()
            end

            p20.ElementConnections[p21] = nil
        end

        for _, v25 in ipairs({
                p20.Labels,
                p20.Buttons,
                p20.Prompts
            }) do
            for _, v26 in pairs(v25) do
                local v27 = table.find(v26, p21)

                if v27 then
                    table.remove(v26, v27)
                end
            end
        end
    end,
    Fetch = function(p22, p23) -- Fetch | line: 171
        local function v28() -- line: 172
            -- upvalues: p22 (copy), p23 (copy)
            return p22.Remotes.GetStockFunction:InvokeServer(p23)
        end

        local ok, result = pcall(v28)

        if ok and type(result) == "number" then
            p22:Paint(p23, result)
        end
    end,
    LoadConfigs = function(p24) -- LoadConfigs | line: 180
        local function v29() -- line: 181
            -- upvalues: p24 (copy)
            return p24.Remotes.GetAllStockConfigs:InvokeServer()
        end

        local ok, result = pcall(v29)

        if not ok or type(result) ~= "table" then
            return false
        end

        p24.Configs = result

        for v30, v31 in pairs(result) do
            p24.Max[v30] = v31.InitialStock

            if v31.LabelName then
                p24.LabelToItem[v31.LabelName] = v30
            end

            p24.Labels[v30] = {}
            p24.Buttons[v30] = {}
            p24.Prompts[v30] = {}
        end

        return true
    end,
    Resolve = function(p25) -- Resolve | line: 202
        -- upvalues: ReplicatedStorage (copy)
        local WaitFor = p25.Utils.Common.WaitFor
        local v32 = WaitFor.Child(ReplicatedStorage, "Events", 30)
        local v33 = v32 and WaitFor.Child(v32, "Game", 30)

        if not v33 then
            return false
        end

        p25.Remotes = {}

        for _, v34 in ipairs({ "GetStockFunction", "GetAllStockConfigs", "UpdateStockEvent", "UpdateConfigEvent", "OutOfStock" }) do
            p25.Remotes[v34] = WaitFor.Child(v33, v34, 30)
        end

        if p25.Remotes.GetStockFunction == nil or p25.Remotes.GetAllStockConfigs == nil then
            return false
        end

        return p25.Remotes.UpdateStockEvent ~= nil
    end,
    Listen = function(p26) -- Listen | line: 227
        p26.Remotes.UpdateStockEvent.OnClientEvent:Connect(function(p27, p28) -- line: 228
            -- upvalues: p26 (copy)
            if type(p27) == "string" and type(p28) == "number" then
                p26:Paint(p27, p28)
            end
        end)

        if p26.Remotes.UpdateConfigEvent then
            p26.Remotes.UpdateConfigEvent.OnClientEvent:Connect(function(p29, p30) -- line: 235
                -- upvalues: p26 (copy)
                if type(p29) ~= "string" or type(p30) ~= "number" then
                    return
                end

                p26.Max[p29] = p30

                if p26.Configs[p29] then
                    p26.Configs[p29].InitialStock = p30
                end

                p26:Paint(p29, p26.Current[p29] or 0)
            end)
        end

        if p26.Remotes.OutOfStock then
            p26.Remotes.OutOfStock.OnClientEvent:Connect(function(p31) -- line: 248
                -- upvalues: p26 (copy)
                p26.Utils.Messaging.Notification({
                    Style = "Error",
                    Duration = 4,
                    Text = tostring(p31)
                })
            end)
        end
    end,
    Watch = function(p32) -- Watch | line: 258
        -- upvalues: CollectionService (copy)
        CollectionService:GetInstanceAddedSignal("StockText"):Connect(function(p33) -- line: 259
            -- upvalues: p32 (copy)
            p32:RegisterLabel(p33)
        end)
        CollectionService:GetInstanceRemovedSignal("StockText"):Connect(function(p34) -- line: 262
            -- upvalues: p32 (copy)
            p32:Unregister(p34)
        end)
        CollectionService:GetInstanceAddedSignal("StockPurchase"):Connect(function(p35) -- line: 265
            -- upvalues: p32 (copy)
            p32:RegisterPurchase(p35)
        end)
        CollectionService:GetInstanceRemovedSignal("StockPurchase"):Connect(function(p36) -- line: 268
            -- upvalues: p32 (copy)
            p32:Unregister(p36)
        end)

        for _, v35 in ipairs(CollectionService:GetTagged("StockText")) do
            p32:RegisterLabel(v35)
        end

        for _, v36 in ipairs(CollectionService:GetTagged("StockPurchase")) do
            p32:RegisterPurchase(v36)
        end
    end,
    Init = function(p37) -- Init | line: 280
        p37.Configs = {}
        p37.Current = {}
        p37.Max = {}
        p37.LabelToItem = {}
        p37.Labels = {}
        p37.Buttons = {}
        p37.Prompts = {}
        p37.Registered = {}
        p37.ElementConnections = {}
        p37.Remotes = {}
        p37.Ready = false
        task.spawn(function() -- line: 293
            -- upvalues: p37 (copy)
            if not p37:Resolve() then
                warn(string.format("[Stock] %s", "stock remotes never arrived -- every label stays on Loading..."))

                return
            end

            if not p37:LoadConfigs() then
                warn(string.format("[Stock] %s", "GetAllStockConfigs returned nothing -- every label stays on Loading..."))

                return
            end

            p37:Watch()
            p37:Listen()

            for v37 in pairs(p37.Max) do
                task.spawn(function() -- line: 308
                    -- upvalues: v37 (copy), p37 (copy)
                    p37:Fetch(v37)
                end)
            end

            p37.Ready = true
        end)
    end
}
