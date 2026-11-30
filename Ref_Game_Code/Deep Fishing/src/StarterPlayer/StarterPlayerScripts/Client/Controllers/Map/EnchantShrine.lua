-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local EnchantConfig = require(ReplicatedStorage.Shared.Config.EnchantConfig)
local t1 = {
    "Map",
    "Enchant",
    "ProxmityAttachment"
}
local t2 = {
    AutoBusy = true,
    Auto = true,
    Stones = true,
    Far = true,
    Have = true
}
local t3 = {
    ["Enchant Stone"] = EnchantConfig.SLOT_NORMAL,
    ["Ultra Enchant Stone"] = EnchantConfig.SLOT_ULTRA
}
local t4 = {
    Stone = "Hold an <font color=\"#FFC800\">Enchant Stone</font> to enchant your rod",
    Busy = "The stone is still burning",
    AutoBusy = "The stone is still burning",
    Auto = "Pick at least one enchant and a stone limit",
    Stones = "No stones for that slot",
    Far = "Stay by the shrine to auto enchant",
    Have = "Your rod already has that enchant",
    Pool = "The shrine is quiet for now"
}

return {
    Refuse = function(p1, p2) -- Refuse | line: 59
        p1.Utils.Messaging.Notification({
            Style = "Error",
            Duration = 4,
            Text = p2
        })
    end,
    HeldStone = function(p3) -- HeldStone | line: 70
        -- upvalues: t3 (copy)
        local EquippedItemData = p3.Services.Backpack:GetEquippedItemData()
        local v1 = EquippedItemData and EquippedItemData.Name
        local v2 = v1 and t3[v1]

        if v2 then
            return v1, v2
        end

        return nil, nil
    end,
    SlotEnchant = function(p4, p5) -- SlotEnchant | line: 81
        -- upvalues: EnchantConfig (copy)
        local v3, v4 = p4.Modules.Items.Enchant.Names(p4.PlayerData:Get())

        if p5 == EnchantConfig.SLOT_NORMAL then
            return v3
        end

        return v4
    end,
    SetActionText = function(p6, p7) -- SetActionText | line: 86
        local v5 = p6.Prompt and p6.Prompt.Instance

        if v5 then
            v5.ActionText = p7
        end
    end,
    RerollConfirmed = function(p8, p9, p10) -- RerollConfirmed | line: 94
        local PendingReroll = p8.PendingReroll

        if PendingReroll ~= nil and PendingReroll.Slot == p9 and PendingReroll.Name == p10 then
            return os.clock() <= PendingReroll.Until
        end

        return false
    end,
    WarnReroll = function(p11, p12, p13) -- WarnReroll | line: 99
        local t6 = {}

        p11.PendingReroll = {
            Slot = p12,
            Name = p13,
            Until = os.clock() + 6,
            Token = t6
        }
        p11.Utils.Messaging.Notification({
            Style = "Warning",
            Duration = 6,
            Text = string.format("Reroll <font color=\"#FFC800\">%s</font>? You'll lose it. Press again", p13)
        })
        p11:SetActionText("Confirm Reroll")
        task.delay(6, function() -- line: 108
            -- upvalues: p11 (copy), t6 (copy)
            local PendingReroll = p11.PendingReroll

            if PendingReroll and PendingReroll.Token == t6 then
                p11.PendingReroll = nil
                p11:SetActionText("Enchant")
            end
        end)
    end,
    Trigger = function(p14) -- Trigger | line: 117
        local v6, v7 = p14:HeldStone()

        if not v6 or not v7 then
            p14:Refuse("Hold an <font color=\"#FFC800\">Enchant Stone</font> to enchant your rod")
        else
            local v8 = p14:SlotEnchant(v7)

            if not v8 or p14:RerollConfirmed(v7, v8) then
                if p14.PendingReroll then
                    p14.PendingReroll = nil
                    p14:SetActionText("Enchant")
                end

                p14.Events.Client("Enchant"):Fire(true, "Roll")
            else
                p14:WarnReroll(v7, v8)
            end
        end
    end,
    Window = function(p15) -- Window | line: 142
        return p15.UI:Get("Enchantment")
    end,
    OnResult = function(p16, p17) -- OnResult | line: 146
        if type(p17) == "table" and p17.Name then
            local v9 = p16:Window()

            if v9 then
                v9.Pending = p17

                if v9:IsOpened() then
                    v9:Begin(p17)
                else
                    v9:Open()
                end
            else
                p16.Utils.Messaging.Notification({
                    Style = "Success",
                    Duration = 4,
                    Text = string.format("Your rod gained <font color=\"#FFC800\">%s</font>!", p17.Name)
                })
            end
        end
    end,
    OnDenied = function(p18, p19) -- OnDenied | line: 172
        -- upvalues: t2 (copy), t4 (copy)
        local v10 = t4[p19]

        if v10 then
            p18:Refuse(v10)
        end

        if t2[p19] then
            p18:OnAuto("Denied", p19)
        end
    end,
    OnAuto = function(p20, p21, p22) -- OnAuto | line: 185
        local AutoEnchant = p20.UI:Get("AutoEnchant")

        if AutoEnchant then
            AutoEnchant:OnAuto(p21, p22)
        end
    end,
    Clear = function(p23) -- Clear | line: 192
        p23.PendingReroll = nil

        if p23.Prompt then
            p23.Prompt.Clear()
            p23.Prompt = nil
        end
    end,
    Bind = function(p24) -- Bind | line: 200
        -- upvalues: t1 (copy)
        p24:Clear()

        local v11 = p24.Modules.World.WorldFolder.Path(t1)

        if v11 then
            p24.Prompt = p24.Modules.Interaction.Proximity.Create(function() -- line: 209
                -- upvalues: p24 (copy)
                p24:Trigger()
            end, {
                Name = "EnchantProximity",
                MaxActivationDistance = 12,
                ActionText = "Enchant",
                ObjectText = "Enchant Shrine",
                Parent = v11
            })
        end
    end,
    Init = function(p25) -- Init | line: 220
        p25.Prompt = nil
        p25.PendingReroll = nil
        p25.Controllers.Map:OnWorldReady(function() -- line: 223
            -- upvalues: p25 (copy)
            p25:Bind()
        end)
    end
}
