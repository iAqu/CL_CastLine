-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    OnActivated = function(p1, p2) -- OnActivated | line: 3
        local GUID = p2.Slot and p2.Slot.GUID or p1.EquippedGUID

        if GUID then
            p1.Events.Client("ConsumeBait"):Fire(true, GUID)
        end
    end,
    OnEquipped = function(p3, _) -- OnEquipped | line: 11
        local InputGuide = p3.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Open({
                From = "Bait",
                Action = "use the bait",
                ControllerKey = Enum.KeyCode.ButtonR2
            })
        end
    end,
    OnUnequipped = function(p5) -- OnUnequipped | line: 19
        local InputGuide = p5.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Dismiss("Bait")
        end
    end
}
