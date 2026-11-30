-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 3
        p1.Events.Server("Party"):Connect(function(p2, p3, p4) -- line: 4
            -- upvalues: p1 (copy)
            local Party = p1.Server.Controllers.Social.Party

            if p3 == "Invite" and type(p4) == "number" then
                Party:Invite(p2, p4)
            elseif p3 == "Accept" and type(p4) == "number" then
                Party:Accept(p2, p4)
            elseif p3 == "Decline" and type(p4) == "number" then
                Party:Decline(p2, p4)
            elseif p3 == "Leave" then
                Party:Leave(p2.UserId)
            elseif p3 ~= "Kick" or type(p4) ~= "number" then
                if p3 == "Status" and type(p4) == "string" then
                    Party:SetStatus(p2, p4)
                end
            else
                Party:Kick(p2, p4)
            end
        end)
    end,
    Client = function(p5) -- Client | line: 22
        p5.Events.Client("Party"):Connect(function(p6, p7) -- line: 23
            -- upvalues: p5 (copy)
            if p6 == "Invite" then
                local PartyRequest = p5.UI:Get("PartyRequest")

                if PartyRequest then
                    PartyRequest:Present(p7)
                end
            elseif p6 == "Invites" then
                task.spawn(function() -- line: 33
                    -- upvalues: p7 (copy), p5 (copy)
                    local v1 = os.clock() + 20
                    local Party

                    while true do
                        if os.clock() < v1 then
                            Party = rawget(p5.Controllers.Social, "Party")

                            if Party then
                                break
                            end

                            task.wait(0.1)
                            continue
                        end

                        return
                    end

                    Party:SetInvites(p7)
                end)

                local PartyRequest = p5.UI:Get("PartyRequest")

                if PartyRequest then
                    PartyRequest:Reconcile(p7)
                end
            end
        end)
    end
}
