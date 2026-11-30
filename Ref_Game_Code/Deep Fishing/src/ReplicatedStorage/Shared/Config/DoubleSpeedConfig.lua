-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Multiplier = 1.5,
    Ramp = 0.25,
    New = function() -- New | line: 16
        return {
            Enabled = false,
            Since = 0,
            From = 1
        }
    end
}

function t1.Scale(p1) -- line: 20
    -- upvalues: t1 (copy)
    if not p1 then
        return 1
    end

    local v1 = if p1.Enabled then t1.Multiplier else 1

    if t1.Ramp <= 0 then
        return v1
    end

    local v2 = p1.From or 1
    local v4 = math.clamp((os.clock() - (p1.Since or 0)) / t1.Ramp, 0, 1)

    return v2 + (v1 - v2) * v4
end

function t1.Target(p2) -- line: 37
    -- upvalues: t1 (copy)
    if p2 and p2.Enabled then
        return t1.Multiplier
    end

    return 1
end

function t1.Flip(p3, p4) -- line: 41
    -- upvalues: t1 (copy)
    p3.From = t1.Scale(p3)
    p3.Enabled = p4
    p3.Since = os.clock()

    return p3
end

return t1
