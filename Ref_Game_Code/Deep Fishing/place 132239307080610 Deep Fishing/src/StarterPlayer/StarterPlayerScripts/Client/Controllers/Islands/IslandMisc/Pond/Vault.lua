-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Proximity = false,
    Instance = false,
    Active = false,
    Thread = false
}

function t1.ClosePanel(p1) -- line: 10
    local Vault = p1.UI:Get("Vault")

    if Vault and Vault:IsOpened() then
        Vault:Close()
    end
end

function t1.Start(p2, p3) -- line: 17
    p2:Stop()

    local Interactable = p3:FindFirstChild("Interactable")
    local Vault = Interactable and Interactable:FindFirstChild("Vault")
    local Hitbox = Vault and Vault:FindFirstChild("Hitbox")
    local ProximityAttachment = Hitbox and Hitbox:FindFirstChild("ProximityAttachment")

    if not ProximityAttachment then
        return
    end

    p2.Active = true
    p2.Proximity = p2.Modules.Interaction.Proximity.Create(function() -- line: 27
        -- upvalues: p2 (copy)
        if p2:AtHome() then
            p2.UI:Open("Vault")
        end
    end, {
        ActionText = "Open Vault",
        ObjectText = "",
        MaxActivationDistance = 10,
        Parent = ProximityAttachment
    })
    p2.Instance = p2.Proximity and p2.Proximity.Instance or false
    p2.Thread = task.spawn(function() -- line: 38
        -- upvalues: p2 (copy)
        while p2.Active do
            local v1 = p2:AtHome()

            if p2.Instance then
                p2.Modules.Interaction.Proximity.SetEnabled(p2.Instance, v1)
            end

            if not v1 then
                p2:ClosePanel()
            end

            task.wait(0.25)
        end
    end)
end

function t1.Stop(p4) -- line: 52
    p4.Active = false

    if p4.Thread then
        local cancel = task.cancel
        local Thread = p4.Thread

        pcall(cancel, Thread)
        p4.Thread = false
    end

    if p4.Proximity then
        p4.Proximity.Clear()
        p4.Proximity = false
    end

    p4.Instance = false
    p4:ClosePanel()
end

return t1
