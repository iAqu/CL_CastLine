-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Client = function(p1) -- Client | line: 3
        p1.Events.Client("RodShop"):Connect(function(p2) -- line: 4
            -- upvalues: p1 (copy)
            if type(p2) == "table" and p2.Type == "Error" then
                p1.Utils.Messaging.Notification({
                    Style = "Error",
                    Duration = 4,
                    Text = p2.Message or "Purchase failed"
                })
            end
        end)
    end
}
