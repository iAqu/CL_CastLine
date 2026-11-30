-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    OnEquipped = function(p1, p2) -- OnEquipped | line: 7
        local v1 = p2 and p2.Info
        local v2 = v1 and v1.ToolTip

        if v2 and v2 ~= "" then
            local InputGuide = p1.UI:Get("InputGuide")

            if InputGuide then
                InputGuide:Open({
                    From = "Scroll",
                    Text = v2
                })
            end
        end
    end,
    OnUnequipped = function(p3) -- OnUnequipped | line: 20
        local InputGuide = p3.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Dismiss("Scroll")
        end
    end
}
