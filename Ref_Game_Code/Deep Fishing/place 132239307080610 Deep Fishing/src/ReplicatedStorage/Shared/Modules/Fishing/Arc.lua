-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    GRAVITY = 36.4,
    GRAVITY_APEX_REF = 1000
}

function t1.GravityFor(p1) -- line: 37
    -- upvalues: t1 (copy)
    return t1.GRAVITY * (1 + math.max(p1, 0) / t1.GRAVITY_APEX_REF)
end

t1.APEX_RATIO = 0.045
t1.APEX_CEILING = 420
t1.CEILING_SHARP = 3
t1.APEX_FLOOR = 8
t1.MIN_TIME = 0.45
t1.STRETCH_START = 6000
t1.STRETCH_POWER = 0.11
t1.MAX_TIME = 8

function t1.Height(p2, p3) -- line: 86
    return p2 * 4 * p3 * (1 - p3)
end

function t1.TimeFor(p4) -- line: 91
    -- upvalues: t1 (copy)
    local v1 = math.max(p4, 0)

    return (math.max(math.sqrt(v1 * 2 / t1.GravityFor(v1)) * 2, t1.MIN_TIME))
end

local function solveBase(p5, p6, p7) -- line: 103
    -- upvalues: t1 (copy)
    local v4 = (p6 or t1.APEX_RATIO) * math.max(p5, 0)
    local v7 = math.max(v4 / (1 + (v4 / t1.APEX_CEILING) ^ t1.CEILING_SHARP) ^ (1 / t1.CEILING_SHARP), p7 or t1.APEX_FLOOR)
    local v8 = t1.TimeFor(v7)
    local v9 = t1.GRAVITY * v8 * v8 / 8

    return v9 / (1 - v9 / t1.GRAVITY_APEX_REF), v8
end

local _, v10 = solveBase(t1.STRETCH_START)

function t1.Solve(p8, p9, p10) -- line: 122
    -- upvalues: t1 (copy), solveBase (copy), v10 (copy)
    local v11, v12 = solveBase(p8, p9, p10)

    if t1.STRETCH_START < p8 then
        v12 = math.min(v10 * (p8 / t1.STRETCH_START) ^ t1.STRETCH_POWER, t1.MAX_TIME)
    end

    return v11, v12
end

function t1.SpeedFor(p11) -- line: 145
    -- upvalues: t1 (copy)
    local _, v14 = t1.Solve(p11)

    return p11 / math.max(v14, 0.001)
end

t1.REEL_SWAY_RATIO = 0.05
t1.REEL_SWAY_CYCLES = 1.35
t1.REEL_SURFACE_END = 1.5
t1.REEL_EXIT_MAX = 2.5
t1.BREACH_RISE = 130

local function laneProgress(p12) -- line: 199
    return p12 * p12 * p12 * (p12 * (p12 * 6 - 15) + 10)
end

function t1.ReelSurfaceProgress(p13, p14, p15) -- line: 221
    -- upvalues: t1 (copy)
    local v15 = math.clamp(p13, 0, 1)
    local v17 = math.clamp(p14 or 0, 0, 2)
    local v19 = math.clamp(p15 or t1.REEL_SURFACE_END, 0, t1.REEL_EXIT_MAX)

    return v17 * (v15 * v15 * v15 - v15 * 2 * v15 + v15) + (v15 * 3 * v15 - v15 * 2 * v15 * v15) + v19 * (v15 * v15 * v15 - v15 * v15)
end

function t1.ReelFlight(p16, p17, p18, p19, p20, p21) -- line: 240
    -- upvalues: t1 (copy)
    local v20 = math.max(p19, 1E-04)
    local v22 = math.clamp(p20 / v20, 0, 1)
    local v23 = v22 * v22 * v22 * (v22 * (v22 * 6 - 15) + 10)
    local v26 = p16:Lerp(p17, v23) + Vector3.new(0, p18 * v20 * (v22 * v22 * v22 - v22 * 2 * v22 + v22), 0)
    local v27 = (p17 - p16) * Vector3.new(1, 0, 1)
    local Magnitude = v27.Magnitude

    if Magnitude > 0.001 then
        local v29 = math.sin(v23 * 3.141592653589793)

        v26 = v26 + v27.Unit:Cross((Vector3.new(0, 1, 0))) * (math.sin(v23 * 3.141592653589793 * t1.REEL_SWAY_CYCLES * 2) * v29 * Magnitude * t1.REEL_SWAY_RATIO) + Vector3.new(0, (p21 or 0) * v29, 0)
    end

    return v26
end

function t1.Reflect(p22, p23, p24, p25) -- line: 282
    local v34 = p22:Dot(p23)

    if v34 >= 0 then
        return p22
    end

    local v35 = p23 * v34

    return (p22 - v35) * p25 - v35 * p24
end

function t1.Depart(p26, p27, p28, p29, p30, p31) -- line: 306
    if p27 <= 0.001 or p26 <= 0.001 or p29 <= 0.001 then
        return nil, nil
    end

    local function angleFor(p32) -- line: 311
        -- upvalues: p27 (copy), p28 (copy), p29 (copy)
        return (math.atan((p29 * p32 * p32 / 2 - p28) / p27))
    end

    local v37 = p30

    if p31.SpeedPreferred then
        local v38 = p27 / (p26 * p31.SpeedPreferred)
        local v40 = math.atan((p29 * v38 * v38 / 2 - p28) / p27)

        v37 = v40 + (p30 - v40) * (p31.LoftFaith or 1)
    end

    local v41 = math.clamp(v37, p31.ElevationMin, p31.ElevationMax)
    local v42 = p28 + p27 * math.tan(v41)
    local v43 = if v42 > 0 then math.sqrt(v42 * 2 / p29) else nil

    if not v43 or p27 / v43 > p26 * p31.SpeedMax then
        v43 = p27 / (p26 * p31.SpeedMax)
        v41 = math.atan((p29 * v43 * v43 / 2 - p28) / p27)
    elseif p27 / v43 < p26 * p31.SpeedMin then
        v43 = p27 / (p26 * p31.SpeedMin)
        v41 = math.atan((p29 * v43 * v43 / 2 - p28) / p27)
    end

    if not (v41 < p31.ElevationMin - 1E-06) and not (p31.ElevationMax + 1E-06 < v41) and not (p31.TimeMax < v43) then
        return v43, v41
    end

    return nil, nil
end

function t1.Sagitta(p33, p34) -- line: 340
    return p33 * p34 * p34 / 8
end

return t1
