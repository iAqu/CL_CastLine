-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    "Every rod can carry two enchants.",
    "An Enchant Stone rolls the first slot.",
    "An Ultra Stone opens and rolls the second.",
    "A new stone replaces the old. Choose well."
}

return {
    Interrupt = function(p1) -- Interrupt | line: 41
        p1.SayId = (p1.SayId or 0) + 1

        return p1.SayId
    end,
    Say = function(p2, p3, p4) -- Say | line: 56
        local v1 = p2:Interrupt()

        for v2, v3 in ipairs(p4) do
            if p2.SayId ~= v1 then
                return
            end

            p3:Talk(v3)

            if v2 < #p4 then
                task.wait(1.2)
            end
        end
    end,
    SlotLine = function(p5, p6, p7) -- SlotLine | line: 70
        local v4 = p5.Config.EnchantConfig.Get(p7)

        if not v4 then
            return string.format("Slot %d holds %s.", p6, p7)
        end

        local v5 = string.format("Slot %d: %s, %s.", p6, p7, p5.Config.EnchantConfig.Describe(p7))

        if v4.Locked then
            v5 ..= " It sleeps for now."
        end

        return v5
    end,
    RodLines = function(p8) -- RodLines | line: 82
        local v6 = p8.PlayerData:Get() or {}
        local v7 = v6.RodEquipped or "Wooden Rod"
        local v8, v9 = p8.Modules.Items.Enchant.Names(v6, v7)

        if not v8 and not v9 then
            return {
                string.format("Your %s carries no enchant.", v7),
                "Bring me an Enchant Stone to wake it."
            }
        end

        local t3 = { string.format("Your %s carries...", v7) }

        if v8 then
            table.insert(t3, p8:SlotLine(1, v8))
        end

        if v9 then
            table.insert(t3, p8:SlotLine(2, v9))
        else
            table.insert(t3, "Slot 2 is sealed. An Ultra Stone opens it.")
        end

        return t3
    end,
    OpenPanel = function(p9, p10, p11, p12) -- OpenPanel | line: 108
        p9:Interrupt()

        if p9.UI:Get(p11) then
            p10:Close()
            p9.UI:Open(p11)
        else
            p10:Talk(p12)
        end
    end,
    BuildDialog = function(p13, p14) -- BuildDialog | line: 120
        -- upvalues: t1 (copy)
        p13.Dialog = p13.Modules.Interaction.Dialog.New(p14):AddHeader({
            Text = "The stone stirs..."
        }):AddProximity({
            Name = "TalkProximity",
            ActionText = "Talk",
            ObjectText = "Stone Mage",
            MaxActivationDistance = 10,
            RequiresLineOfSight = false,
            Parent = p14
        }):AddSelection({
            Text = "Buy Enchant Stones",
            Button = Enum.KeyCode.DPadRight,
            Callback = function(p15) -- Callback | line: 136
                -- upvalues: p13 (copy)
                if p13.Services.Policy:Blocked("x1 Enchant Stone") then
                    p13:Interrupt()
                    p15:Talk("My stones cannot be sold in your region.")
                else
                    p13:OpenPanel(p15, "EnchantShop", "My wares are not laid out yet.")
                end
            end
        }):AddSelection({
            Text = "Enchant Index",
            Button = Enum.KeyCode.DPadDown,
            Callback = function(p16) -- Callback | line: 148
                -- upvalues: p13 (copy)
                p13:OpenPanel(p16, "EnchantIndex", "The archive is not carved yet.")
            end
        }):AddSelection({
            Text = "Auto Enchant",
            Button = Enum.KeyCode.ButtonY,
            Callback = function(p17) -- Callback | line: 155
                -- upvalues: p13 (copy)
                p13:OpenPanel(p17, "AutoEnchant", "The stones are not ready to turn alone.")
            end
        }):AddSelection({
            Text = "What's on my rod?",
            Button = Enum.KeyCode.DPadUp,
            Callback = function(p18) -- Callback | line: 162
                -- upvalues: p13 (copy)
                p13:Say(p18, p13:RodLines())
            end
        }):AddSelection({
            Text = "What is this?",
            Button = Enum.KeyCode.DPadLeft,
            Callback = function(p19) -- Callback | line: 169
                -- upvalues: p13 (copy), t1 (copy)
                p13:Say(p19, t1)
            end
        }):AddSelection({
            Text = "Exit",
            Button = Enum.KeyCode.ButtonB,
            Callback = function(p20) -- Callback | line: 176
                -- upvalues: p13 (copy)
                p13:Interrupt()
                p20:Talk("The stone sleeps again.")
            end
        })
        p13:FitSelection(p13.Dialog)
    end,
    FitSelection = function(_, p22) -- FitSelection | line: 187
        local v16 = #p22.Selections

        if v16 <= 5 then
            return
        end

        local v17 = v16 / 5
        local Content = p22.Billboards.Selection.Content

        Content.Size = UDim2.new(Content.Size.X.Scale, Content.Size.X.Offset, Content.Size.Y.Scale * v17, Content.Size.Y.Offset)

        local UIListLayout = Content:FindFirstChildOfClass("UIListLayout")

        if UIListLayout then
            UIListLayout.Padding = UDim.new(UIListLayout.Padding.Scale / v17, UIListLayout.Padding.Offset)
        end

        for _, child in ipairs(Content:GetChildren()) do
            if child:IsA("Frame") then
                child.Size = UDim2.new(child.Size.X.Scale, child.Size.X.Offset, child.Size.Y.Scale / v17, child.Size.Y.Offset)
            end
        end
    end,
    Bind = function(p23) -- Bind | line: 209
        p23:Interrupt()

        if p23.Dialog then
            p23.Dialog:Clean()

            if p23.Dialog.Proximity then
                p23.Dialog.Proximity.Clear()
            end

            p23.Dialog = false
        end

        local NPC_StoneMage = p23.Modules.World.WorldFolder.Interactable("NPC_StoneMage")

        if NPC_StoneMage then
            p23:BuildDialog(NPC_StoneMage)
        end
    end,
    Init = function(p24) -- Init | line: 232
        p24.Controllers.Map:OnWorldReady(function() -- line: 233
            -- upvalues: p24 (copy)
            p24:Bind()
        end)
    end
}
