-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")

return {
    Paint = function(p1, p2) -- Paint | line: 11
        -- upvalues: Players (copy)
        local ItemValue = p2:FindFirstChild("ItemValue")
        local Item, LocalPlayer, Value, Value2, v1

        if ItemValue then
            local FishValue = ItemValue:FindFirstChild("FishValue")

            if ItemValue:IsA("TextLabel") and FishValue and FishValue:IsA("NumberValue") then
                local SellMod = ItemValue:FindFirstChild("SellMod")

                Item = p1.Services.Item
                LocalPlayer = Players.LocalPlayer
                Value = FishValue.Value

                if SellMod and SellMod:IsA("NumberValue") then
                    Value2 = SellMod.Value
                end

                v1 = false
            else
                v1 = true
            end
        else
            v1 = true
        end

        if v1 then
            return
        end

        local v2 = Item:BoostSellValue(LocalPlayer, Value, Value2)
        local FishName = ItemValue:FindFirstChild("FishName")
        local CandyConfig = p1.Config.CandyConfig
        local v3

        if not (FishName and FishName:IsA("StringValue")) then
            v3 = p1.Vendors.MoneyLib.HandleMoney(v2)
        else
            local v4, v5 = CandyConfig.Payout(p1, p1.PlayerData:Get(), FishName.Value, v2)

            v3 = CandyConfig.Format(v4, v5)

            if v4 == CandyConfig.Currency then
                ItemValue.RichText = true
                v3 = string.format("<font color=\"%s\">🍬%s</font>", CandyConfig.HTMLColor, v3)
            end
        end

        if ItemValue.Text ~= v3 then
            ItemValue.Text = v3
        end
    end,
    PaintAll = function(p3) -- PaintAll | line: 40
        -- upvalues: CollectionService (copy)
        for _, v6 in ipairs(CollectionService:GetTagged("ItemBillboard")) do
            p3:Paint(v6)
        end
    end,
    Init = function(p4) -- Init | line: 48
        -- upvalues: CollectionService (copy)
        CollectionService:GetInstanceAddedSignal("ItemBillboard"):Connect(function(p5) -- line: 49
            -- upvalues: p4 (copy)
            p4:Paint(p5)
        end)
        task.spawn(function() -- line: 52
            -- upvalues: p4 (copy)
            while true do
                p4:PaintAll()
                task.wait(1)
            end
        end)
    end
}
