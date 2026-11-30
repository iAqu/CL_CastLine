-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    OnActivated = function(p1, p2) -- OnActivated | line: 3
        local GUID = p2.Slot and p2.Slot.GUID or p1.EquippedGUID
        local ItemData = p2.ItemData

        if GUID and ItemData then
            local InputGuide = p1.UI:Get("InputGuide")

            if InputGuide then
                InputGuide:Dismiss("Token")
            end

            p1.UI:Open("TokenConfirm", {
                Mode = "Redeem",
                Name = ItemData.Name,
                GUID = GUID
            })
        end
    end,
    OnEquipped = function(p3) -- OnEquipped | line: 16
        local InputGuide = p3.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Open({
                From = "Token",
                Action = "redeem it",
                ControllerKey = Enum.KeyCode.ButtonR2
            })
        end
    end,
    OnUnequipped = function(p4) -- OnUnequipped | line: 23
        local InputGuide = p4.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Dismiss("Token")
        end
    end
}
