-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    OnActivated = function(p1, p2) -- OnActivated | line: 3
        p1:OpenOrBulk(p2, "LikeGift")
    end,
    OnEquipped = function(p3, p4) -- OnEquipped | line: 7
        local InputGuide = p3.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Open({
                From = "Exclusive",
                Action = p3:OpenAction(p4),
                ControllerKey = Enum.KeyCode.ButtonR2
            })
        end
    end,
    OnUnequipped = function(p5) -- OnUnequipped | line: 15
        local InputGuide = p5.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Dismiss("Exclusive")
        end
    end
}
