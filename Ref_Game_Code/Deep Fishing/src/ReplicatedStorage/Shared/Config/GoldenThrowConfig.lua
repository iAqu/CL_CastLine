-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Enchant = require(script.Parent.Parent.Modules.Items.Enchant)
local PetBoostConfig = require(script.Parent.PetBoostConfig)
local SkinBoostConfig = require(script.Parent.SkinBoostConfig)
local t1 = {}

t1.Every = 10
t1.MinEvery = 2
t1.LuckMultiplier = 2

function t1.IsGolden(p1, p2) -- line: 46
    -- upvalues: t1 (copy)
    p2 = p2 or t1.Every

    if p1 > 0 then
        return p1 % p2 == 0
    end

    return false
end

function t1.EveryFor(p3) -- line: 57
    -- upvalues: t1 (copy), Enchant (copy), PetBoostConfig (copy), SkinBoostConfig (copy)
    return (math.max((Enchant.Best(p3, "GoldenEvery") or t1.Every) - (Enchant.Add(p3, "GoldenCut") + SkinBoostConfig.WornGolden(p3) + PetBoostConfig.EquippedGolden(p3)), t1.MinEvery))
end

function t1.MultiplierFor(p4) -- line: 63
    -- upvalues: t1 (copy), Enchant (copy)
    return Enchant.Best(p4, "GoldenMulti") or t1.LuckMultiplier
end

function t1.CastsOf(p5) -- line: 68
    local v3 = p5 and p5.Stats

    return (math.max(math.floor(type(v3) == "table" and tonumber(v3.Casts) or 0), 0))
end

function t1.CycleDisplay(p6) -- line: 77
    -- upvalues: t1 (copy)
    local v6 = t1.CastsOf(p6)

    if v6 == 0 then
        return 0
    end

    return (v6 - 1) % t1.EveryFor(p6) + 1
end

function t1.LastWasGolden(p7) -- line: 88
    -- upvalues: t1 (copy)
    return t1.IsGolden(t1.CastsOf(p7), t1.EveryFor(p7))
end

function t1.CastsUntilGolden(p8) -- line: 94
    -- upvalues: t1 (copy)
    local v7 = t1.EveryFor(p8)

    return v7 - t1.CastsOf(p8) % v7
end

function t1.NextIsGolden(p9) -- line: 105
    -- upvalues: t1 (copy)
    return t1.IsGolden(t1.CastsOf(p9) + 1, t1.EveryFor(p9))
end

function t1.SpikeFor(p10) -- line: 113
    -- upvalues: Enchant (copy)
    local SpikeEvery = Enchant.Best(p10, "SpikeEvery")

    if not SpikeEvery or SpikeEvery <= 0 then
        return nil, 1
    end

    return SpikeEvery, Enchant.Best(p10, "SpikeMulti") or 1
end

function t1.NextIsSpike(p11) -- line: 122
    -- upvalues: t1 (copy)
    local v8 = t1.SpikeFor(p11)

    return v8 ~= nil and (t1.CastsOf(p11) + 1) % v8 == 0
end

function t1.LastWasSpike(p12) -- line: 127
    -- upvalues: t1 (copy)
    local v9 = t1.SpikeFor(p12)
    local v10 = t1.CastsOf(p12)

    if v9 ~= nil and v10 > 0 then
        return v10 % v9 == 0
    end

    return false
end

function t1.SpikeCycleDisplay(p13) -- line: 134
    -- upvalues: t1 (copy)
    local v11 = t1.SpikeFor(p13)
    local v12 = t1.CastsOf(p13)

    if not v11 or v12 == 0 then
        return 0
    end

    return (v12 - 1) % v11 + 1
end

function t1.Label(p14) -- line: 144
    -- upvalues: t1 (copy)
    return string.format("x%s", if p14 then t1.MultiplierFor(p14) else t1.LuckMultiplier)
end

return t1
