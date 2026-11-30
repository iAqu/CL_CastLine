-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Proximity = false
}

function t1.Start(p1, p2) -- line: 8
    p1:Stop()

    local Interactable = p2:FindFirstChild("Interactable")
    local Abilities = Interactable and Interactable:FindFirstChild("Abilities")
    local ProximityAttachment = Abilities and Abilities:FindFirstChild("ProximityAttachment")

    if ProximityAttachment then
        p1.Proximity = p1.Modules.Interaction.Proximity.Create(function() -- line: 16
            -- upvalues: p1 (copy)
            p1.Controllers.Map.AbilityStage:Open()
        end, {
            Name = "AbilityProximity",
            MaxActivationDistance = 10,
            ActionText = "Abilities",
            ObjectText = "",
            Parent = ProximityAttachment
        }) or false
    end
end

function t1.Stop(p3) -- line: 27
    if p3.Proximity then
        p3.Proximity.Clear()
        p3.Proximity = false
    end
end

return t1
