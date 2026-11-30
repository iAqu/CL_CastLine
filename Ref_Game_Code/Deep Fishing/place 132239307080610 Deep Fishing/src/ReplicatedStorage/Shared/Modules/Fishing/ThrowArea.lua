-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    RELEASE_MARGIN = 3,
    HitboxAt = function(p1, p2, p3, p4) -- HitboxAt | line: 7
        if not p1 then
            return nil
        end

        p3 = p3 or 0

        for _, child in p1:GetChildren() do
            if child:IsA("BasePart") and (p4 == nil or p4(child)) then
                local v2 = child.CFrame:PointToObjectSpace(p2)
                local v3 = child.Size * 0.5

                if math.abs(v2.X) <= v3.X + p3 and math.abs(v2.Y) <= v3.Y + p3 and math.abs(v2.Z) <= v3.Z + p3 then
                    return child
                end
            end
        end

        return nil
    end
}

function t1.IsInside(p5, p6, p7, p8) -- line: 27
    -- upvalues: t1 (copy)
    return t1.HitboxAt(p5, p6, p7, p8) ~= nil
end

return t1
