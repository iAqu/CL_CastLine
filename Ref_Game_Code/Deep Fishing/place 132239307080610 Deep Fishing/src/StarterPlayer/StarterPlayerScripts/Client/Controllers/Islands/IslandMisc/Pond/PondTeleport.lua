-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Proximity = false
}

function t1.Start(p1, p2) -- line: 11
    p1:Stop()

    local Interactable = p2:FindFirstChild("Interactable")
    local PondTeleport = Interactable and Interactable:FindFirstChild("PondTeleport")
    local ProximityAttachment = PondTeleport and PondTeleport:FindFirstChild("ProximityAttachment")

    if ProximityAttachment then
        p1.Proximity = p1.Modules.Interaction.Proximity.Create(function() -- line: 19
            -- upvalues: p1 (copy)
            p1.UI:Open("PondTeleport")
        end, {
            ActionText = "Visit Ponds",
            ObjectText = "",
            MaxActivationDistance = 10,
            Parent = ProximityAttachment
        }) or false
    end
end

function t1.Stop(p3) -- line: 29
    if p3.Proximity then
        p3.Proximity.Clear()
        p3.Proximity = false
    end

    local PondTeleport = p3.UI:Get("PondTeleport")

    if PondTeleport and PondTeleport:IsOpened() then
        PondTeleport:Close()
    end
end

return t1
