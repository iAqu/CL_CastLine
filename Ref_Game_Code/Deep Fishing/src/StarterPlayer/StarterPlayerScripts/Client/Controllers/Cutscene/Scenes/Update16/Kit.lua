-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local t1 = {
    UP = Vector3.new(0, 1, 0),
    RAD = 0.017453292519943295,
    lerp = function(p1, p2, p3) -- lerp | line: 8
        return p1 + (p2 - p1) * p3
    end,
    smooth = function(p4) -- smooth | line: 12
        local v1 = math.clamp(p4, 0, 1)

        return v1 * v1 * (3 - v1 * 2)
    end
}

function t1.ease(p5, p6, p7) -- line: 17
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p5, 0, 1), p6, p7 or Enum.EasingDirection.InOut)
end

function t1.punch(p8, p9, p10) -- line: 21
    if p8 < 0 then
        return 0
    end

    if p8 < p9 then
        return p8 / p9
    end

    local v2 = (p8 - p9) / p10

    if v2 >= 1 then
        return 0
    end

    return math.exp(v2 * -4) * math.cos(v2 * 5.2)
end

function t1.handheld(p11, p12) -- line: 34
    return CFrame.Angles(math.noise(p11 * 0.22, 3.1) * 0.012 * p12 + math.noise(p11 * 1.1, 7.7) * 0.0025 * p12, math.noise(p11 * 0.18, 5.3) * 0.014 * p12 + math.noise(p11 * 0.9, 1.9) * 0.002 * p12, math.noise(p11 * 0.15, 9.4) * 0.006 * p12)
end

function t1.look(p13, p14) -- line: 42
    local v6 = if (p14 - p13).Magnitude < 0.001 then p13 + Vector3.new(0, 0, -1) else p14

    return CFrame.lookAt(p13, v6, (Vector3.new(0, 1, 0)))
end

function t1.bezier(p15, p16, p17, p18) -- line: 49
    local v7 = 1 - p18

    return p15 * (v7 * v7) + p16 * (v7 * 2 * p18) + p17 * (p18 * p18)
end

function t1.arc(p19) -- line: 54
    local v8 = math.clamp(p19, 0, 1)

    return v8 * 4 * (1 - v8)
end

function t1.wobble(p20, p21, p22) -- line: 59
    if p20 < 0 then
        return 0
    end

    return math.sin(p20 * p21 * 2 * 3.141592653589793) * math.exp(-p22 * p20)
end

function t1.flatYaw(p23) -- line: 66
    return if not (p23.X * p23.X + p23.Z * p23.Z < 1E-04) then math.atan2(-p23.X, -p23.Z) else nil
end

function t1.lerpAngle(p24, p25, p26) -- line: 73
    return p24 + ((p25 - p24 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * p26
end

function t1.smoothDamp(p27, p28, p29, p30, p31) -- line: 78
    local v14 = 2 / p30
    local v15 = v14 * p31
    local v16 = 1 / (v15 + 1 + v15 * 0.48 * v15 + v15 * 0.235 * v15 * v15)
    local v17 = p27 - p28
    local v18 = (p29 + v17 * v14) * p31

    return p28 + (v17 + v18) * v16, (p29 - v18 * v14) * v16
end

function t1.easeOutBack(p32) -- line: 87
    local v19 = math.clamp(p32, 0, 1) - 1

    return v19 * 2.70158 * v19 * v19 + 1 + v19 * 1.70158 * v19
end

function t1.keys(p33, p34, p35) -- line: 93
    -- upvalues: t1 (copy)
    if p34 <= p33[1][1] then
        return p33[1][2]
    end

    for i = 1, #p33 - 1 do
        local v20 = p33[i]
        local v21 = p33[i + 1]

        if p34 < v21[1] then
            local v22 = (p34 - v20[1]) / (v21[1] - v20[1])

            if p35 then
                v22 = t1.ease(v22, p35)
            end

            return v20[2] + (v21[2] - v20[2]) * v22
        end
    end

    return p33[#p33][2]
end

function t1.spring(p36, p37, p38) -- line: 110
    if p36 <= 0 then
        return 0
    end

    local v23 = 6.283185307179586 / p37
    local v26 = v23 * math.sqrt((math.max(1 - p38 * p38, 1E-04)))

    return 1 - math.exp(-p38 * v23 * p36) * (math.cos(v26 * p36) + p38 * v23 / v26 * math.sin(v26 * p36))
end

function t1.window(p39, p40, p41) -- line: 119
    -- upvalues: t1 (copy)
    return t1.smooth((p39 - p40) / (p41 - p40))
end

function t1.glide(p42, p43) -- line: 123
    -- upvalues: t1 (copy)
    return t1.ease(p42 / p43, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
end

function t1.catmull(p44, p45, p46, p47, p48) -- line: 127
    local v33 = p48 * p48
    local v34 = p48 * p48 * p48

    return (p45 * 2 + (-p44 + p46) * p48 + (p44 * 2 - p45 * 5 + p46 * 4 - p47) * v33 + (-p44 + p45 * 3 - p46 * 3 + p47) * v34) * 0.5
end

function t1.bezier3(p49, p50, p51, p52, p53) -- line: 132
    local v35 = 1 - p53

    return p49 * (v35 * v35 * v35) + p50 * (v35 * 3 * v35 * p53) + p51 * (v35 * 3 * p53 * p53) + p52 * (p53 * p53 * p53)
end

function t1.path(p54, p55) -- line: 137
    -- upvalues: t1 (copy)
    local v36 = #p54

    if v36 == 1 then
        return p54[1]
    end

    local v37 = math.clamp(p55, 0, 1) * (v36 - 1)
    local v40 = math.min(math.floor(v37) + 1, v36 - 1)
    local v41 = v37 - (v40 - 1)
    local v43 = p54[math.max(v40 - 1, 1)]
    local v44 = p54[v40]
    local v45 = p54[v40 + 1]
    local v47 = p54[math.min(v40 + 2, v36)]

    return t1.catmull(v43, v44, v45, v47, v41)
end

function t1.camPath(p56, p57) -- line: 152
    -- upvalues: t1 (copy)
    local v48 = #p56

    if p57 <= p56[1][1] then
        return t1.look(p56[1][2], p56[1][3]), p56[1][4]
    end

    if p56[v48][1] <= p57 then
        return t1.look(p56[v48][2], p56[v48][3]), p56[v48][4]
    end

    local n1 = 1

    while n1 < v48 - 1 and p56[n1 + 1][1] <= p57 do
        n1 += 1
    end

    local v49 = p56[n1]
    local v50 = p56[n1 + 1]
    local v51 = (p57 - v49[1]) / (v50[1] - v49[1])
    local v53 = p56[math.max(n1 - 1, 1)]
    local v55 = p56[math.min(n1 + 2, v48)]

    if n1 == 1 then
        v51 = t1.ease(v51, Enum.EasingStyle.Sine, Enum.EasingDirection.In) * 0.5 + v51 * 0.5
    end

    if n1 == v48 - 1 then
        v51 = t1.ease(v51, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * 0.5 + v51 * 0.5
    end

    local v56 = t1.catmull(v53[2], v49[2], v50[2], v55[2], v51)
    local v57 = t1.catmull(v53[3], v49[3], v50[3], v55[3], v51)
    local v58 = v49[4] + (v50[4] - v49[4]) * t1.smooth(v51)

    return t1.look(v56, v57), v58
end

function t1.approach(p58, p59, p60, p61) -- line: 180
    return p58 + (p59 - p58) * (1 - math.exp(-p60 * p61))
end

function t1.backOut(p62) -- line: 184
    local v61 = p62 - 1

    return v61 * 2.4 * v61 * v61 + 1 + v61 * 1.4 * v61
end

function t1.flat(p63, p64) -- line: 190
    local v62 = Vector3.new(p63.X, 0, p63.Z)

    if v62.Magnitude < 1E-04 then
        return p64 or Vector3.new(0, 0, -1)
    end

    return v62.Unit
end

function t1.orbit(p65, p66, p67, p68) -- line: 198
    return p65 + Vector3.new(math.sin(p68) * p66, p67, math.cos(p68) * p66)
end

function t1.window(p69, p70, p71) -- line: 202
    return (math.clamp((p69 - p70) / (p71 - p70), 0, 1))
end

function t1.hop(p72, p73) -- line: 206
    return p73 * 4 * p72 * (1 - p72)
end

function t1.pulse(p74, p75, p76) -- line: 210
    return (math.sin(math.clamp((p74 - p75) / (p76 - p75), 0, 1) * 3.141592653589793))
end

return t1
