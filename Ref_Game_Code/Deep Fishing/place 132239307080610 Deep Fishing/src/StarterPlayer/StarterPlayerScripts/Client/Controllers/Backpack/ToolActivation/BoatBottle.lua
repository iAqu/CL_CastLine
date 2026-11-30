-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    OnActivated = function(p1, p2) -- OnActivated | line: 6
        local GUID = p2.Slot and p2.Slot.GUID or p1.EquippedGUID

        if GUID then
            p1.Controllers.Reveals.JoJoUnbox:RequestOpen(GUID)
        end
    end,
    OnEquipped = function(p3, p4) -- OnEquipped | line: 15
        local InputGuide = p3.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Open({
                From = "BoatBottle",
                Action = p3:OpenAction(p4),
                ControllerKey = Enum.KeyCode.ButtonR2
            })
        end
    end,
    OnUnequipped = function(p5) -- OnUnequipped | line: 23
        local InputGuide = p5.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Dismiss("BoatBottle")
        end
    end
}
