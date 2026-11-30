-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Client = function(p1) -- Client | line: 3
        p1.Events.Client("Shop"):Connect(function(p2) -- line: 4
            -- upvalues: p1 (copy)
            if type(p2) == "table" and p2.Type == "GiftError" then
                p1.Utils.Messaging.Notification({
                    Style = "Error",
                    Duration = 4,
                    Text = p2.Message or "Can't gift this player right now"
                })
            end
        end)
    end
}
