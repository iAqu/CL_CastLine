-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    OnActivated = function(p1, p2) -- OnActivated | line: 7
        local v1 = p1.Handlers and p1.Handlers.BossRelic

        if v1 then
            v1:OnActivated(p2)
        end
    end,
    OnEquipped = function(p3, p4) -- OnEquipped | line: 14
        local v2 = p3.Handlers and p3.Handlers.BossRelic

        if v2 then
            v2:OnEquipped(p4)
        end
    end,
    OnUnequipped = function(p5) -- OnUnequipped | line: 21
        local v3 = p5.Handlers and p5.Handlers.BossRelic

        if v3 then
            v3:OnUnequipped()
        end
    end
}
