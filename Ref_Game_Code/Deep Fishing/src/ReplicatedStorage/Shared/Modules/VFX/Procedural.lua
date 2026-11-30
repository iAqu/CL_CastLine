-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Sequence = function(p1) -- Sequence | line: 3
        local v1 = table.create(#p1)

        for v2, v3 in ipairs(p1) do
            v1[v2] = NumberSequenceKeypoint.new(v3[1], v3[2], v3[3] or 0)
        end

        return NumberSequence.new(v1)
    end,
    Numbers = function(...) -- Numbers | line: 11
        local t1 = { ... }
        local t2 = {}

        for i = 1, #t1, 2 do
            table.insert(t2, NumberSequenceKeypoint.new(t1[i], t1[i + 1]))
        end

        return NumberSequence.new(t2)
    end,
    Emitter = function(p2, p3) -- Emitter | line: 20
        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Rate = 0
        ParticleEmitter.LightInfluence = 0
        ParticleEmitter.LightEmission = 1

        for v6, v7 in pairs(p3) do
            ParticleEmitter[v6] = v7
        end

        ParticleEmitter.Parent = p2

        return ParticleEmitter
    end
}
