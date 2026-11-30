-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Weld = function(p1) -- Weld | line: 3
        local PrimaryPart = p1.PrimaryPart

        if PrimaryPart then
            for _, v1 in ipairs(p1:QueryDescendants("BasePart")) do
                v1.CanCollide = false
                v1.CanQuery = false
                v1.CanTouch = false

                if v1 == PrimaryPart then
                    v1.Anchored = true
                else
                    local WeldConstraint = Instance.new("WeldConstraint")

                    WeldConstraint.Part0 = PrimaryPart
                    WeldConstraint.Part1 = v1
                    WeldConstraint.Parent = v1
                    v1.Anchored = false
                end
            end
        end
    end
}
