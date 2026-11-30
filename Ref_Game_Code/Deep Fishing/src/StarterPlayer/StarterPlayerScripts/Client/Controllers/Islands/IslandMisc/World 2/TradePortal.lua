-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Proximity = false,
    Sending = false
}

function t1.Go(p1) -- line: 12
    if p1.Sending then
        return
    end

    p1.Sending = true
    p1.Events.Client("TradeHub"):Fire(true, "Go")
    task.delay(3, function() -- line: 18
        -- upvalues: p1 (copy)
        p1.Sending = false
    end)
end

function t1.Start(p2, p3) -- line: 23
    p2:Stop()

    local v1 = p3:FindFirstChild("TradePortal", true)
    local Root = v1 and v1:FindFirstChild("Root")
    local ProximityAttachment = Root and Root:FindFirstChild("ProximityAttachment")

    if ProximityAttachment then
        p2.Proximity = p2.Modules.Interaction.Proximity.Create(function() -- line: 31
            -- upvalues: p2 (copy)
            p2:Go()
        end, {
            ActionText = "Trading Hub",
            ObjectText = "",
            MaxActivationDistance = 10,
            Parent = ProximityAttachment
        }) or false
    end
end

function t1.Stop(p4) -- line: 41
    if p4.Proximity then
        p4.Proximity.Clear()
        p4.Proximity = false
    end
end

return t1
