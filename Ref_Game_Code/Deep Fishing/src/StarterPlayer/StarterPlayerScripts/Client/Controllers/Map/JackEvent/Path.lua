-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Cruise = 9,
    CruiseSpeed = 40,
    ENTRANCE = {
        {
            T = -12,
            P = Vector3.new(-380, -120, -6)
        },
        {
            T = 0,
            P = Vector3.new(-245, -113, 4)
        },
        {
            T = 6.6,
            P = Vector3.new(-215, -112, 7)
        },
        {
            T = 7.4,
            P = Vector3.new(-195, -115, 9)
        },
        {
            T = 7.8,
            P = Vector3.new(-172.5, -109, 10)
        },
        {
            T = 8.1,
            P = Vector3.new(-156, -92.5, 11)
        },
        {
            T = 8.6,
            P = Vector3.new(-122, 0, 15),
            Mark = "Breach"
        },
        {
            T = 9.25,
            P = Vector3.new(-82, 73, 18)
        },
        {
            T = 10,
            P = Vector3.new(-30, 110, 22),
            Mark = "Apex"
        },
        {
            T = 10.75,
            P = Vector3.new(22, 73, 25)
        },
        {
            T = 11.45,
            P = Vector3.new(60, 0, 28),
            Mark = "Slam"
        },
        {
            T = 12.35,
            P = Vector3.new(98, -22, 40)
        },
        {
            T = 13.4,
            P = Vector3.new(150, -10, 40)
        }
    },
    LOOP = {
        Vector3.new(220, 0, 30),
        Vector3.new(260, 0, -60),
        Vector3.new(160, 0, -130),
        Vector3.new(0, 0, -140),
        Vector3.new(-170, 0, -115),
        Vector3.new(-250, 0, -30),
        Vector3.new(-170, 0, 60),
        Vector3.new(0, 0, 85),
        (Vector3.new(130, 0, 70))
    },
    JoinTime = 14.6,
    HANG = {
        { -20, 9.7 },
        { 20, 10.35 }
    }
}

local function knot(p1, p2, p3) -- line: 58
    return p1 + math.max((p3 - p2).Magnitude, 0.001) ^ 0.5
end

local function centripetal(p4, p5, p6, p7, p8) -- line: 63
    local v1 = math.max((p5 - p4).Magnitude, 0.001) ^ 0.5 + 0
    local v2 = v1 + math.max((p6 - p5).Magnitude, 0.001) ^ 0.5
    local v3 = v2 + math.max((p7 - p6).Magnitude, 0.001) ^ 0.5
    local v4 = v1 + (v2 - v1) * p8
    local v5 = p4 * ((v1 - v4) / (v1 - 0)) + p5 * ((v4 - 0) / (v1 - 0))
    local v6 = p5 * ((v2 - v4) / (v2 - v1)) + p6 * ((v4 - v1) / (v2 - v1))
    local v7 = p6 * ((v3 - v4) / (v3 - v2)) + p7 * ((v4 - v2) / (v3 - v2))
    local v8 = v5 * ((v2 - v4) / (v2 - 0)) + v6 * ((v4 - 0) / (v2 - 0))
    local v9 = v6 * ((v3 - v4) / (v3 - v1)) + v7 * ((v4 - v1) / (v3 - v1))

    return v8 * ((v2 - v4) / (v2 - v1)) + v9 * ((v4 - v1) / (v2 - v1))
end

local function spline(p9, p10) -- line: 77
    -- upvalues: centripetal (copy)
    local v10 = #p9
    local t2 = {}

    local function at(p11) -- line: 80
        -- upvalues: p9 (copy), p10 (copy), v10 (copy)
        if p10 then
            return p9[(p11 - 1) % v10 + 1]
        end

        if p11 < 1 then
            return p9[1] * 2 - p9[2]
        end

        if v10 < p11 then
            return p9[v10] * 2 - p9[v10 - 1]
        end

        return p9[p11]
    end

    for i = 1, if p10 then v10 else v10 - 1 do
        for j = 0, 23 do
            local v11 = i - 1
            local v12 = if p10 then p9[(v11 - 1) % v10 + 1]
                elseif v11 < 1 then p9[1] * 2 - p9[2]
                elseif v10 < v11 then p9[v10] * 2 - p9[v10 - 1]
                else p9[v11]
            local v13 = if p10 then p9[(i - 1) % v10 + 1]
                elseif i < 1 then p9[1] * 2 - p9[2]
                elseif v10 < i then p9[v10] * 2 - p9[v10 - 1]
                else p9[i]
            local v14 = i + 1
            local v15 = if p10 then p9[(v14 - 1) % v10 + 1]
                elseif v14 < 1 then p9[1] * 2 - p9[2]
                elseif v10 < v14 then p9[v10] * 2 - p9[v10 - 1]
                else p9[v14]
            local v16 = i + 2

            table.insert(t2, (centripetal(v12, v13, v15, if p10 then p9[(v16 - 1) % v10 + 1]
                elseif v16 < 1 then p9[1] * 2 - p9[2]
                elseif v10 < v16 then p9[v10] * 2 - p9[v10 - 1]
                else p9[v16], j / 24)))
        end
    end

    if not p10 then
        table.insert(t2, p9[v10])
    end

    return t2
end

local function smooth(p12, p13, p14) -- line: 104
    local v20 = #p12

    for _ = 1, 10 do
        local v21 = table.clone(p12)

        for i = 1, v20 do
            if p13 or not (i <= p14 or v20 - p14 < i) then
                local v22 = v21[if i == 1 then v20 else i - 1]
                local v23 = v21[if i == v20 then 1 else i + 1]

                p12[i] = v21[i] * 0.5 + (v22 + v23) * 0.25
            end
        end
    end
end

local function resample(p15) -- line: 120
    local t3 = {
        p15[1]
    }
    local n1 = 0

    for i = 2, #p15 do
        local v25 = p15[i - 1]
        local v26 = p15[i]
        local Magnitude = (v26 - v25).Magnitude
        local v27 = 2 - n1

        while v27 <= Magnitude do
            table.insert(t3, v25:Lerp(v26, v27 / Magnitude))
            v27 += 2
        end

        n1 = Magnitude - (v27 - 2)
    end

    return t3
end

local function nearest(p16, p17, p18) -- line: 136
    local v29 = #p16
    local v30 = p18
    local n2 = 1e999

    for i = p18, v29 do
        local Magnitude = (p16[i] - p17).Magnitude

        if Magnitude < n2 then
            n2 = Magnitude
            v30 = i
        end
    end

    return v30
end

local function monotone(p19, p20, p21, p22) -- line: 149
    local v31 = #p19
    local t4 = {}
    local t5 = {}

    for i = 1, v31 - 1 do
        t4[i] = (p20[i + 1] - p20[i]) / (p19[i + 1] - p19[i])
    end

    t5[1] = p21
    t5[v31] = p22

    for i = 2, v31 - 1 do
        if t4[i - 1] * t4[i] <= 0 then
            t5[i] = 0
        else
            t5[i] = (t4[i - 1] + t4[i]) / 2
        end
    end

    for i = 1, v31 - 1 do
        if t4[i] == 0 then
            local v32 = i + 1

            t5[i] = 0
            t5[v32] = 0
        else
            local v33 = t5[i] / t4[i]
            local v34 = t5[i + 1] / t4[i]
            local v35 = v33 * v33 + v34 * v34

            if v35 > 9 then
                local v36 = 3 / math.sqrt(v35)
                local v37 = i + 1
                local v38 = v36 * v33 * t4[i]
                local v39 = v36 * v34 * t4[i]

                t5[i] = v38
                t5[v37] = v39
            end
        end
    end

    return function(p23) -- line: 175
        -- upvalues: p19 (copy), p20 (copy), p21 (copy), p22 (copy), v31 (copy), t5 (copy)
        if p23 <= p19[1] then
            return p20[1] + p21 * (p23 - p19[1])
        end

        if p19[v31] <= p23 then
            return p20[v31] + p22 * (p23 - p19[v31])
        end

        local n3 = 1

        while p19[n3 + 1] < p23 do
            n3 += 1
        end

        local v40 = p19[n3 + 1] - p19[n3]
        local v41 = (p23 - p19[n3]) / v40
        local v42 = v41 * v41
        local v43 = v41 * v41 * v41

        return (v43 * 2 - v42 * 3 + 1) * p20[n3] + (v43 - v42 * 2 + v41) * v40 * t5[n3] + (v43 * -2 + v42 * 3) * p20[n3 + 1] + (v43 - v42) * v40 * t5[n3 + 1]
    end
end

function t1.BumpHeight(p24, p25) -- line: 198
    if p24.Shape == "Arch" then
        local v45 = math.sin(3.141592653589793 * p25)

        return p24.Height * v45 * v45
    end

    local v46 = p24.Ramp or 0.25
    local v48 = math.sin(1.5707963267948966 * (if p25 < v46 then p25 / v46 elseif 1 - v46 < p25 then (1 - p25) / v46 else 1))

    return p24.Height * v48 * v48
end

function t1.Build(p26, p27, p28, p29, p30) -- line: 214
    -- upvalues: t1 (copy), spline (copy), smooth (copy), resample (copy), monotone (copy)
    local function world(p31) -- line: 215
        -- upvalues: p26 (copy), p27 (copy), p28 (copy)
        return p26 + p27 * p31.X + Vector3.new(0, p31.Y, 0) + p28 * p31.Z
    end

    local t6 = {}

    for v50, v51 in ipairs(t1.LOOP) do
        local v52 = v51 + Vector3.new(0, t1.Cruise, 0)

        t6[v50] = p26 + p27 * v52.X + Vector3.new(0, v52.Y, 0) + p28 * v52.Z
    end

    local v54 = spline(t6, true)

    smooth(v54, true, 0)
    table.insert(v54, v54[1])

    local v56 = resample(v54)
    local v57 = (#v56 - 1) * 2
    local v58 = v56[1]
    local Unit = (v56[2] - v56[#v56 - 1]).Unit
    local t7 = {}

    for _, v59 in ipairs(t1.ENTRANCE) do
        local P = v59.P

        table.insert(t7, p26 + p27 * P.X + Vector3.new(0, P.Y, 0) + p28 * P.Z)
    end

    local v62 = #t7
    local v63 = spline(t7, false)
    local v64 = v63[#v63]
    local Unit2 = (v64 - v63[#v63 - 1]).Unit
    local Magnitude = (v58 - v64).Magnitude

    for i = 1, 48 do
        local v65 = i / 48
        local v66 = v65 * v65
        local v67 = v65 * v65 * v65

        table.insert(v63, v64 * (v67 * 2 - v66 * 3 + 1) + Unit2 * (Magnitude * (v67 - v66 * 2 + v65)) + v58 * (v67 * -2 + v66 * 3) + Unit * (Magnitude * (v67 - v66)))
    end

    smooth(v63, false, 6)

    local n4 = 0
    local n5 = 0

    for i = 2, #v63 do
        n5 += (v63[i] - v63[i - 1]).Magnitude
        n4 = n5
    end

    local t8 = {}

    for i = 0, math.max(1, math.ceil(p30 / v57) + 1) - 1 do
        for j = if i == 0 then 1 else 2, #v56 do
            local v73 = i * v57 + (j - 1) * 2
            local n6 = 0

            for _, v74 in ipairs(p29) do
                local v75 = (v73 - v74.Start) / v74.Length

                if v75 > 0 and v75 < 1 then
                    local v76

                    if v74.Shape == "Arch" then
                        local v78 = math.sin(3.141592653589793 * v75)

                        v76 = v74.Height * v78 * v78
                    else
                        local v79 = v74.Ramp or 0.25
                        local v81 = math.sin(1.5707963267948966 * (if v75 < v79 then v75 / v79 elseif 1 - v79 < v75 then (1 - v75) / v79 else 1))

                        v76 = v74.Height * v81 * v81
                    end

                    n6 += v76
                end
            end

            table.insert(t8, v56[j] + Vector3.new(0, n6, 0))
        end
    end

    local v83 = table.clone(v63)

    for i = 2, #t8 do
        table.insert(v83, t8[i])
    end

    local v85 = resample(v83)
    local v87 = math.floor(n5 / 2) + 1
    local t9 = {}
    local t10 = {}
    local t11 = {}
    local v88 = table.move(v85, 1, v87, 1, {})
    local n7 = 1

    for i = 1, v62 do
        local v89 = t1.ENTRANCE[i]
        local v90 = t7[i]
        local v91 = #v88
        local v92 = n7
        local n8 = 1e999

        for j = n7, v91 do
            local Magnitude = (v88[j] - v90).Magnitude

            if Magnitude < n8 then
                n8 = Magnitude
                v92 = j
            end
        end

        n7 = v92

        local v93 = (v92 - 1) * 2

        table.insert(t9, v89.T)
        table.insert(t10, v93)

        if v89.Mark then
            t11[v89.Mark] = v93
        end
    end

    if t11.Apex then
        for _, v94 in ipairs(t1.HANG) do
            table.insert(t9, v94[2])
            table.insert(t10, t11.Apex + v94[1])
        end
    end

    table.insert(t9, t1.JoinTime)
    table.insert(t10, n5)

    local t12 = {}

    for i = 1, #t9 do
        t12[i] = i
    end

    table.sort(t12, function(p32, p33) -- line: 307
        -- upvalues: t9 (copy)
        return t9[p32] < t9[p33]
    end)

    local t13 = {}
    local t14 = {}

    for _, v97 in ipairs(t12) do
        table.insert(t13, t9[v97])
        table.insert(t14, t10[v97])
    end

    local v101 = monotone(t13, t14, (t14[2] - t14[1]) / (t13[2] - t13[1]), t1.CruiseSpeed)

    local function locate(p34) -- line: 319
        -- upvalues: v56 (copy), v57 (copy), n4 (ref), v85 (copy)
        local v102 = p34 % v57 / 2 + 1
        local v105 = math.clamp(math.floor(v102), 1, #v56 - 1)
        local v106 = v56[v105]:Lerp(v56[v105 + 1], v102 - v105)
        local v108 = math.floor((n4 + p34) / 2) + 1
        local v110 = math.max(1, v108 - 10)
        local v113 = math.min(#v85, v108 + 160)
        local n9 = 1e999

        for i = v110, v113 do
            local Magnitude = ((v85[i] - v106) * Vector3.new(1, 0, 1)).Magnitude

            if Magnitude < n9 then
                n9 = Magnitude
                v108 = i
            end
        end

        return (v108 - 1) * 2
    end

    table.sort(p29, function(p35, p36) -- line: 336
        return p35.Start < p36.Start
    end)

    local n10 = 0

    for _, v114 in ipairs(p29) do
        v114.Arc = locate(v114.Start)
        v114.ArcEnd = locate(v114.Start + v114.Length)

        local v115 = v114.Boost or 0

        v114.T = t1.JoinTime + (v114.Arc - n4 - n10) / t1.CruiseSpeed
        v114.Duration = (v114.ArcEnd - v114.Arc) / (t1.CruiseSpeed + v115 / 2)
        n10 += v115 * v114.Duration / 2
    end

    return {
        Samples = v85,
        Count = #v85,
        JoinArc = n4,
        JoinTime = t1.JoinTime,
        Marks = t11,
        Loop = v56,
        LoopLength = v57,
        Clock = v101,
        Bumps = p29
    }
end

function t1.ArcAt(p37, p38) -- line: 363
    -- upvalues: t1 (copy)
    if p38 <= p37.JoinTime then
        return p37.Clock(p38)
    end

    local v116 = p37.JoinArc + t1.CruiseSpeed * (p38 - p37.JoinTime)

    for _, v117 in ipairs(p37.Bumps) do
        local Boost = v117.Boost

        if Boost and not (p38 <= v117.T) then
            local Duration = v117.Duration
            local v119 = math.min(p38 - v117.T, Duration)

            v116 += Boost * (v119 / 2 - Duration / 12.566370614359172 * math.sin(6.283185307179586 * v119 / Duration))
        end
    end

    return v116
end

function t1.SpeedAt(p39, p40) -- line: 381
    -- upvalues: t1 (copy)
    return (t1.ArcAt(p39, p40 + 0.05) - t1.ArcAt(p39, p40 - 0.05)) / 0.1
end

function t1.Point(p41, p42) -- line: 387
    local Samples = p41.Samples
    local v123 = p42 / 2 + 1

    if v123 <= 1 then
        return Samples[1] + (Samples[1] - Samples[2]) * (1 - v123)
    end

    if p41.Count <= v123 then
        local v124 = (p42 - (p41.Count - 1) * 2) % p41.LoopLength
        local Loop = p41.Loop
        local v125 = v124 / 2 + 1
        local v128 = math.clamp(math.floor(v125), 1, #Loop - 1)

        return Loop[v128]:Lerp(Loop[v128 + 1], v125 - v128)
    end

    local v129 = math.floor(v123)

    return Samples[v129]:Lerp(Samples[v129 + 1], v123 - v129)
end

function t1.Line(p43, p44) -- line: 405
    return {
        Line = true,
        Start = p43,
        Direction = p44.Unit
    }
end

function t1.PointOf(p45, p46) -- line: 409
    -- upvalues: t1 (copy)
    if p45.Line then
        return p45.Start + p45.Direction * p46
    end

    return t1.Point(p45, p46)
end

t1.Sample = 2

return t1
