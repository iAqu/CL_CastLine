-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Cruise = 10,
    CruiseSpeed = 24,
    ENTRANCE = {
        {
            T = -16,
            P = Vector3.new(-640, -168, -250)
        },
        {
            T = 0,
            P = Vector3.new(-480, -165, -190)
        },
        {
            T = 4,
            P = Vector3.new(-370, -160, -135)
        },
        {
            T = 8,
            P = Vector3.new(-262, -133, -80),
            Mark = "Spire"
        },
        {
            T = 10.2,
            P = Vector3.new(-190, -52, -46)
        },
        {
            T = 12.4,
            P = Vector3.new(-128, 10, -22),
            Mark = "Surface"
        },
        {
            T = 13.2,
            P = Vector3.new(-112, 15, -16),
            Mark = "Toll"
        },
        {
            T = 15.6,
            P = Vector3.new(-58, 10, -2)
        },
        {
            T = 18,
            P = Vector3.new(16, 10, 12)
        }
    },
    LOOP = {
        Vector3.new(150, 0, 40),
        Vector3.new(300, 0, -5),
        Vector3.new(305, 0, -90),
        Vector3.new(165, 0, -142),
        Vector3.new(-25, 0, -152),
        Vector3.new(-215, 0, -128),
        Vector3.new(-325, 0, -62),
        Vector3.new(-290, 0, 30),
        Vector3.new(-145, 0, 76),
        (Vector3.new(15, 0, 74))
    },
    JoinTime = 22
}

local function knot(p1, p2, p3) -- line: 51
    return p1 + math.max((p3 - p2).Magnitude, 0.001) ^ 0.5
end

local function centripetal(p4, p5, p6, p7, p8) -- line: 55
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

local function spline(p9, p10) -- line: 69
    -- upvalues: centripetal (copy)
    local v10 = #p9
    local t2 = {}

    local function at(p11) -- line: 72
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

local function smooth(p12, p13, p14) -- line: 96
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

local function resample(p15) -- line: 111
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

local function nearest(p16, p17, p18) -- line: 127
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

local function monotone(p19, p20, p21, p22) -- line: 139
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

    return function(p23) -- line: 165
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

function t1.BumpHeight(p24, p25) -- line: 187
    if p24.Shape == "Arch" then
        local v45 = math.sin(3.141592653589793 * p25)

        return p24.Height * v45 * v45
    end

    local v46 = p24.Ramp or 0.25
    local v48 = math.sin(1.5707963267948966 * (if p25 < v46 then p25 / v46 elseif 1 - v46 < p25 then (1 - p25) / v46 else 1))

    return p24.Height * v48 * v48
end

function t1.Build(p26, p27, p28, p29, p30) -- line: 201
    -- upvalues: t1 (copy), spline (copy), smooth (copy), resample (copy), monotone (copy)
    local function world(p31) -- line: 202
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

    table.insert(t9, t1.JoinTime)
    table.insert(t10, n5)

    local v95 = monotone(t9, t10, (t10[2] - t10[1]) / (t9[2] - t9[1]), t1.CruiseSpeed)

    local function locate(p32) -- line: 280
        -- upvalues: v56 (copy), v57 (copy), n4 (ref), v85 (copy)
        local v96 = p32 % v57 / 2 + 1
        local v99 = math.clamp(math.floor(v96), 1, #v56 - 1)
        local v100 = v56[v99]:Lerp(v56[v99 + 1], v96 - v99)
        local v102 = math.floor((n4 + p32) / 2) + 1
        local v104 = math.max(1, v102 - 10)
        local v107 = math.min(#v85, v102 + 220)
        local n9 = 1e999

        for i = v104, v107 do
            local Magnitude = ((v85[i] - v100) * Vector3.new(1, 0, 1)).Magnitude

            if Magnitude < n9 then
                n9 = Magnitude
                v102 = i
            end
        end

        return (v102 - 1) * 2
    end

    table.sort(p29, function(p33, p34) -- line: 295
        return p33.Start < p34.Start
    end)

    local n10 = 0

    for _, v108 in ipairs(p29) do
        v108.Arc = locate(v108.Start)
        v108.ArcEnd = locate(v108.Start + v108.Length)

        local v109 = v108.Boost or 0

        v108.T = t1.JoinTime + (v108.Arc - n4 - n10) / t1.CruiseSpeed
        v108.Duration = (v108.ArcEnd - v108.Arc) / (t1.CruiseSpeed + v109 / 2)
        n10 += v109 * v108.Duration / 2
    end

    return {
        Samples = v85,
        Count = #v85,
        JoinArc = n4,
        JoinTime = t1.JoinTime,
        Marks = t11,
        Loop = v56,
        LoopLength = v57,
        Clock = v95,
        Bumps = p29
    }
end

function t1.ArcAt(p35, p36) -- line: 321
    -- upvalues: t1 (copy)
    if p36 <= p35.JoinTime then
        return p35.Clock(p36)
    end

    local v110 = p35.JoinArc + t1.CruiseSpeed * (p36 - p35.JoinTime)

    for _, v111 in ipairs(p35.Bumps) do
        local Boost = v111.Boost

        if Boost and not (p36 <= v111.T) then
            local Duration = v111.Duration
            local v113 = math.min(p36 - v111.T, Duration)

            v110 += Boost * (v113 / 2 - Duration / 12.566370614359172 * math.sin(6.283185307179586 * v113 / Duration))
        end
    end

    return v110
end

function t1.SpeedAt(p37, p38) -- line: 338
    -- upvalues: t1 (copy)
    return (t1.ArcAt(p37, p38 + 0.05) - t1.ArcAt(p37, p38 - 0.05)) / 0.1
end

function t1.Point(p39, p40) -- line: 342
    local Samples = p39.Samples
    local v117 = p40 / 2 + 1

    if v117 <= 1 then
        return Samples[1] + (Samples[1] - Samples[2]) * (1 - v117)
    end

    if p39.Count <= v117 then
        local v118 = (p40 - (p39.Count - 1) * 2) % p39.LoopLength
        local Loop = p39.Loop
        local v119 = v118 / 2 + 1
        local v122 = math.clamp(math.floor(v119), 1, #Loop - 1)

        return Loop[v122]:Lerp(Loop[v122 + 1], v119 - v122)
    end

    local v123 = math.floor(v117)

    return Samples[v123]:Lerp(Samples[v123 + 1], v117 - v123)
end

function t1.Line(p41, p42) -- line: 360
    return {
        Line = true,
        Start = p41,
        Direction = p42.Unit
    }
end

function t1.PointOf(p43, p44) -- line: 364
    -- upvalues: t1 (copy)
    if p43.Line then
        return p43.Start + p43.Direction * p44
    end

    return t1.Point(p43, p44)
end

t1.Sample = 2

return t1
