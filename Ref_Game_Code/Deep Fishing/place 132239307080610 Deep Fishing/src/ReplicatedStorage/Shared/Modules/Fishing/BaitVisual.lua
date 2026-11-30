-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Hide = function(p1) -- Hide | line: 6
        if p1:GetAttribute("BaitAlpha") ~= nil then
            return
        end

        p1:SetAttribute("BaitAlpha", p1.Transparency)
        p1.Transparency = 1

        for _, v1 in ipairs(p1:QueryDescendants("BasePart")) do
            v1:SetAttribute("BaitAlpha", v1.Transparency)
            v1.Transparency = 1
        end

        for _, v2 in ipairs(p1:QueryDescendants("Beam")) do
            v2.Enabled = false
        end

        for _, v3 in ipairs(p1:QueryDescendants("Decal")) do
            v3:SetAttribute("BaitAlpha", v3.Transparency)
            v3.Transparency = 1
        end
    end,
    Show = function(p2) -- Show | line: 27
        local BaitAlpha = p2:GetAttribute("BaitAlpha")

        if BaitAlpha == nil then
            return
        end

        p2.Transparency = BaitAlpha
        p2:SetAttribute("BaitAlpha", nil)

        for _, v4 in ipairs(p2:QueryDescendants("BasePart")) do
            local BaitAlpha = v4:GetAttribute("BaitAlpha")

            if BaitAlpha ~= nil then
                v4.Transparency = BaitAlpha
                v4:SetAttribute("BaitAlpha", nil)
            end
        end

        for _, v5 in ipairs(p2:QueryDescendants("Beam")) do
            v5.Enabled = true
        end

        for _, v6 in ipairs(p2:QueryDescendants("Decal")) do
            local BaitAlpha = v6:GetAttribute("BaitAlpha")

            if BaitAlpha ~= nil then
                v6.Transparency = BaitAlpha
                v6:SetAttribute("BaitAlpha", nil)
            end
        end
    end
}
