-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Players = game:GetService("Players")
local t1 = {
    "Interactable",
    "TaskBoard",
    "Board",
    "PromptAttachment"
}
local t2 = {
    Missing = "That item isn't in your bag",
    Locked = "Unlock it in your bag first",
    NotFull = "Fill every crate before sending the boat",
    AtSea = "Your boat is still at sea",
    ClaimFirst = "Claim your returning boat first",
    Expired = "That order ended. Here's the new one",
    Sent = "This order already sailed"
}

return {
    Data = function(p1) -- Data | line: 24
        return p1.PlayerData:Get() or {}
    end,
    Order = function(p2) -- Order | line: 28
        local Cargo = p2:Data().Cargo

        return if type(Cargo) == "table" and type(Cargo.Order) == "table" then Cargo.Order else nil
    end,
    Panel = function(p3) -- Panel | line: 33
        return p3.UI:Get("TaskBoard")
    end,
    PanelOpen = function(p4) -- PanelOpen | line: 37
        local v3 = p4:Panel()

        return v3 ~= nil and (v3:IsOpened())
    end,
    View = function(p5) -- View | line: 42
        -- upvalues: Exact (copy), Players (copy)
        local v4 = p5:Data()
        local v5 = p5:Order()

        if v5 then
            if not v5.Slots[p5.SelectedSlot] then
                p5.SelectedSlot = 1
            end

            v5 = v5.Slots[p5.SelectedSlot]
        end

        local t4 = {
            Cargo = v4.Cargo,
            Now = Exact(),
            Selected = p5.SelectedSlot
        }

        if v5 then
            t4.Have = p5.Config.CargoConfig.Have(p5, Players.LocalPlayer, v4, v5)
            t4.Locked = p5.Config.CargoConfig.Locked(p5, Players.LocalPlayer, v4, v5)
        else
            t4.Have = 0
            t4.Locked = 0
        end

        return t4
    end,
    PaintInto = function(p6, p7) -- PaintInto | line: 58
        p6.Modules.Views.CargoView.Paint(p6, p7, p6:View())
    end,
    Repaint = function(p8) -- Repaint | line: 62
        local v6 = p8:PanelOpen()

        if not (p8.BoardMain or v6) then
            return
        end

        local v7 = p8:View()

        if p8.BoardMain then
            p8.Modules.Views.CargoView.Paint(p8, p8.BoardMain, v7)
        end

        if v6 then
            p8.Modules.Views.CargoView.Paint(p8, p8:Panel().Main, v7)
        end
    end,
    Tick = function(p9) -- Tick | line: 76
        -- upvalues: Exact (copy)
        local CargoConfig = p9.Config.CargoConfig
        local Cargo = p9:Data().Cargo
        local v8 = Exact()
        local v9 = p9:Order()
        local v10 = CargoConfig.Cycle(v8)

        if v9 and v9.Cycle ~= v10 and p9.SyncedCycle ~= v10 then
            p9.SyncedCycle = v10
            p9:Sync()
        end

        local v11 = type(Cargo) == "table" and Cargo.Voyage

        if type(v11) == "table" and v11.ReturnAt <= v8 and p9.Announced ~= v11.ReturnAt then
            p9.Announced = v11.ReturnAt
            p9.Utils.Messaging.Notification({
                Text = "Boat is back! Claim it at the <font color=\"#FFC800\">Task Board</font>",
                Style = "Success",
                Duration = 4,
                Sound = "Magic_Logo"
            })
            p9:Repaint()
        else
            local t5 = {
                Cargo = Cargo,
                Now = v8,
                Selected = p9.SelectedSlot
            }

            if p9.BoardMain then
                p9.Modules.Views.CargoView.Tick(p9, p9.BoardMain, t5)
            end

            if p9:PanelOpen() then
                p9.Modules.Views.CargoView.Tick(p9, p9:Panel().Main, t5)
            end
        end
    end,
    Select = function(p10, p11) -- Select | line: 109
        local v12 = p10:Order()

        if not (v12 and v12.Slots[p11]) then
            return
        end

        p10.SelectedSlot = p11
        p10.Modules.Sound.Play("UIClick")
        p10:Repaint()
    end,
    Give = function(p12) -- Give | line: 119
        -- upvalues: Exact (copy)
        local v13 = p12:Order()

        if v13 then
            local v14 = v13.Slots[p12.SelectedSlot]

            if v14 and p12.Modules.Views.CargoView.CanGive(p12, p12:Data().Cargo, Exact(), v14) then
                p12.Events.Client("Cargo"):Fire(true, "Give", p12.SelectedSlot, v13.Cycle)
            end
        end
    end,
    Send = function(p13) -- Send | line: 131
        -- upvalues: Exact (copy)
        local v15 = p13:Order()

        if v15 then
            if v15.Sent or p13.Config.CargoConfig.Full(v15) then
                if p13.Modules.Views.CargoView.CanSend(p13, p13:Data().Cargo, Exact()) then
                    p13.Modules.Sound.Play("UIClick")
                    p13.Events.Client("Cargo"):Fire(true, "Send", v15.Cycle)
                end
            else
                p13:Refuse("NotFull", 2)
            end
        end
    end,
    Claim = function(p14) -- Claim | line: 147
        p14.Modules.Sound.Play("UIClick")
        p14.Events.Client("Cargo"):Fire(true, "Claim")
    end,
    Sync = function(p15) -- Sync | line: 152
        p15.Events.Client("Cargo"):Fire(true, "Sync")
    end,
    RewardSummary = function(p16, p17) -- RewardSummary | line: 156
        local t6 = {}

        for _, v16 in ipairs(p17 or {}) do
            if v16.Type == "Currency" then
                table.insert(t6, p16.Vendors.MoneyLib.HandleMoney(v16.Amount))
            elseif v16.Type == "XP" then
                table.insert(t6, p16.Vendors.MoneyLib.DealWithPoints(v16.Amount) .. " XP")
            else
                local Category = p16.Content.Item:GetCategory(v16.Type)
                local v18 = Category and Category.Items[v16.Name]
                local UIName = v18 and v18.UIName or v16.Name
                local v19 = tonumber(v16.Amount) or 1

                if v19 > 1 then
                    UIName = string.format("%s x%d", UIName, v19)
                end

                table.insert(t6, UIName)
            end
        end

        return table.concat(t6, ", ")
    end,
    Refuse = function(p18, p19, p20) -- Refuse | line: 174
        -- upvalues: t2 (copy)
        local v20 = t2[p19]
        local elapsed = os.clock()

        if v20 and not (elapsed - (p18.LastRefusal or 0) < 1) then
            p18.LastRefusal = elapsed
            p18.Utils.Messaging.Notification({
                Style = "Error",
                Sound = "Error",
                Text = v20,
                Duration = p20 or 4
            })
        end
    end,
    OnServer = function(p21, p22, p23) -- OnServer | line: 189
        -- upvalues: Exact (copy)
        if p22 == "Denied" then
            p21:Refuse(p23)
        elseif p22 == "Given" then
            p21.Modules.Sound.Play("BubblePop")
        elseif p22 ~= "Sent" or type(p23) ~= "number" then
            if p22 == "Claimed" then
                p21.Utils.Messaging.Notification({
                    Style = "Reward",
                    Duration = 4,
                    Sound = "Magic_Logo",
                    Text = "Cargo claimed! <font color=\"#78EB78\">" .. p21:RewardSummary(p23) .. "</font>"
                })
            end
        else
            local v21 = p21.Modules.Views.CargoView.Duration(p23 - Exact())

            p21.Utils.Messaging.Notification({
                Style = "Success",
                Duration = 4,
                Text = "Boat sent! Back in <font color=\"#FFC800\">" .. v21 .. "</font>"
            })
            p21:Repaint()
        end
    end,
    Open = function(p24) -- Open | line: 212
        local v22 = p24:Panel()

        if v22 and not v22:IsOpened() then
            v22:Open()
        end
    end,
    Clear = function(p25) -- Clear | line: 219
        if p25.Prompt then
            p25.Prompt.Clear()
            p25.Prompt = nil
        end

        p25.BoardMain = nil
    end,
    Bind = function(p26) -- Bind | line: 227
        -- upvalues: t1 (copy)
        p26:Clear()

        local v23 = p26.Modules.World.WorldFolder.Path(t1)

        if not v23 then
            return
        end

        local Parent = v23.Parent

        p26.Prompt = p26.Modules.Interaction.Proximity.Create(function() -- line: 234
            -- upvalues: p26 (copy)
            p26:Open()
        end, {
            Name = "TaskBoardProximity",
            MaxActivationDistance = 12,
            ActionText = "Load Cargo",
            ObjectText = "Task Board",
            Parent = v23,
            HighlightParent = Parent.Parent
        })

        local TaskGui = Parent:FindFirstChild("TaskGui")

        p26.BoardMain = TaskGui and TaskGui:FindFirstChild("Main", true)
        p26:Repaint()
    end,
    Init = function(p27) -- Init | line: 249
        p27.SelectedSlot = 1
        p27.Prompt = nil
        p27.BoardMain = nil
        p27.Controllers.Map:OnWorldReady(function() -- line: 253
            -- upvalues: p27 (copy)
            p27:Bind()
        end)
        p27.PlayerData:OnUpdate("Cargo", function() -- line: 256
            -- upvalues: p27 (copy)
            p27:Repaint()
        end)
        p27.PlayerData:OnUpdate("Inventory", function() -- line: 259
            -- upvalues: p27 (copy)
            p27:Repaint()
        end)
        p27:Sync()

        local Boat = require(script.Boat)

        setmetatable(Boat, {
            __index = p27
        })
        p27.Boat = Boat
        Boat:Start()
        task.spawn(function() -- line: 268
            -- upvalues: p27 (copy)
            while true do
                task.wait(1)

                local function v24() -- line: 271
                    -- upvalues: p27 (copy)
                    p27:Tick()
                end

                local ok, result = pcall(v24)

                if not ok then
                    warn(string.format("task_board_tick: %s", (tostring(result))))
                end
            end
        end)
    end
}
