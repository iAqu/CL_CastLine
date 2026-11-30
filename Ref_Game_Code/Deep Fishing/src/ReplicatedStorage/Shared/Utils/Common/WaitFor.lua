-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Child = function(p1, p2, p3) -- Child | line: 5
        p3 = p3 or 10

        local v2 = p1:WaitForChild(p2, p3)

        if not v2 then
            warn(string.format("[WaitFor] %s has no child %q after %ds", p1:GetFullName(), p2, p3))
        end

        return v2
    end,
    Path = function(p4, p5, p6) -- Path | line: 14
        p6 = p6 or 10

        local v4 = p4

        for v5, v6 in ipairs(p5) do
            v4 = v4:WaitForChild(v6, p6)

            if not v4 then
                warn(string.format("[WaitFor] %s.%s -- %q never arrived after %ds", p4:GetFullName(), table.concat(p5, ".", 1, v5), v6, p6))

                return nil
            end
        end

        return v4
    end
}
