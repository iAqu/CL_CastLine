-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")

return {
    Status = {
        Checked = false,
        CanTrade = false,
        Reason = nil,
        Requests = "Everyone"
    },
    Incoming = {},
    Outgoing = nil,
    State = nil,
    Changed = Instance.new("BindableEvent"),
    Send = function(p1, p2, ...) -- Send | line: 13
        p1.Events.Client("Trade"):Fire(true, p2, ...)
    end,
    Window = function(p3) -- Window | line: 17
        local Manager = rawget(p3.UI, "Manager")

        return Manager and Manager.Elements.Trade
    end,
    OpenWindow = function(p4) -- OpenWindow | line: 22
        local v1 = p4:Window()

        if not v1 then
            return false
        end

        if not v1:IsOpened() then
            v1:Open()
        end

        return v1:IsOpened()
    end,
    Show = function(p5, p6) -- Show | line: 33
        if not p5:OpenWindow() then
            task.delay(0.15, function() -- line: 37
                -- upvalues: p5 (copy), p6 (copy)
                if p5.State and p5.State.Id == p6 and not p5:OpenWindow() then
                    p5:Send("Cancel")
                end
            end)
        end
    end,
    CloseWindow = function(p7) -- CloseWindow | line: 47
        local v2 = p7:Window()

        if v2 and v2:IsOpened() then
            v2:Close()
        end
    end,
    Apply = function(p8, p9, p10) -- Apply | line: 54
        if p9 == "Status" and type(p10) == "table" then
            p8.Status = p10
        elseif p9 == "Request" and type(p10) == "table" then
            p8.Incoming[p10.FromUserId] = p10
        elseif p9 == "RequestSent" and type(p10) == "table" then
            p8.Outgoing = p10
        elseif p9 == "RequestClosed" then
            p8.Incoming[p10] = nil

            if p8.Outgoing and p8.Outgoing.ToUserId == p10 then
                p8.Outgoing = nil
            end
        elseif p9 == "State" and type(p10) == "table" then
            local v3 = p8.State == nil or p8.State.Id ~= p10.Id

            p8.State = p10

            if v3 then
                table.clear(p8.Incoming)
                p8.Outgoing = nil
                p8:Show(p10.Id)
            end
        else
            if p9 ~= "Closed" and p9 ~= "Done" or type(p10) ~= "table" then
                return
            end

            if p8.State and p8.State.Id == p10.Id then
                p8.State = nil

                if p9 == "Closed" then
                    p8:CloseWindow()
                end
            end

            if p9 == "Closed" and type(p10.Reason) == "string" then
                p8.Utils.Messaging.Notification({
                    Style = "Error",
                    Duration = 4,
                    Text = p10.Reason
                })
            end
        end

        p8.Changed:Fire(p9)
    end,
    Init = function(p11) -- Init | line: 94
        -- upvalues: Players (copy)
        p11.Events.Client("Trade"):Connect(function(p12, p13) -- line: 95
            -- upvalues: p11 (copy)
            if type(p12) == "string" then
                p11:Apply(p12, p13)
            end
        end)
        p11:Send("Sync")
        p11.PlayerData:OnUpdate("Level", function() -- line: 102
            -- upvalues: p11 (copy)
            p11:Send("Sync")
        end)
        Players.PlayerRemoving:Connect(function(p14) -- line: 106
            -- upvalues: p11 (copy)
            p11.Incoming[p14.UserId] = nil
            p11.Changed:Fire("Players")
        end)

        local function watchPlayer(p15) -- line: 110
            -- upvalues: p11 (copy)
            p15:GetAttributeChangedSignal("TradeLoaded"):Connect(function() -- line: 111
                -- upvalues: p11 (copy)
                p11.Changed:Fire("Players")
            end)
            p15:GetAttributeChangedSignal("TradeBusy"):Connect(function() -- line: 114
                -- upvalues: p11 (copy)
                p11.Changed:Fire("Players")
            end)
            p15:GetAttributeChangedSignal("TradeBanned"):Connect(function() -- line: 117
                -- upvalues: p11 (copy)
                p11.Changed:Fire("Players")
            end)
            p15:GetAttributeChangedSignal("Casting"):Connect(function() -- line: 120
                -- upvalues: p11 (copy)
                p11.Changed:Fire("Players")
            end)
        end

        for _, player in ipairs(Players:GetPlayers()) do
            watchPlayer(player)
        end

        Players.PlayerAdded:Connect(function(p16) -- line: 127
            -- upvalues: p11 (copy), watchPlayer (copy)
            watchPlayer(p16)
            p11.Changed:Fire("Players")
        end)
    end
}
