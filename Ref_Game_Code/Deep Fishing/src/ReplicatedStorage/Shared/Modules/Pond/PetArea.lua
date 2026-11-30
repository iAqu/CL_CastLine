-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Parts = function(p1) -- Parts | line: 12
        local t2 = {}

        for _, child in ipairs(p1:GetChildren()) do
            if child:IsA("BasePart") then
                table.insert(t2, child)
            end
        end

        table.sort(t2, function(p2, p3) -- line: 19
            return p2.Name < p3.Name
        end)

        return t2
    end,
    Point = function(p4, p5, p6) -- Point | line: 25
        return p4.CFrame * Vector3.new(p5 * p4.Size.X, p4.Size.Y / 2, p6 * p4.Size.Z)
    end,
    Contains = function(p7, p8, p9) -- Contains | line: 29
        local v4 = p7.CFrame:PointToObjectSpace(p8)

        if math.abs(v4.X) <= p7.Size.X / 2 - p9 then
            if not (math.abs(v4.Z) <= p7.Size.Z / 2 - p9) then
                return false
            end

            return math.abs(v4.Y - p7.Size.Y / 2) <= 2
        end

        return false
    end
}

function t1.PartAt(p10, p11, p12) -- line: 36
    -- upvalues: t1 (copy)
    for _, v6 in ipairs(p10) do
        if t1.Contains(v6, p11, p12) then
            return v6
        end
    end

    return nil
end

function t1.Clamp(p13, p14, p15) -- line: 45
    local v7 = p13.CFrame:PointToObjectSpace(p14)
    local v9 = math.max(p13.Size.X / 2 - p15, 0)
    local v11 = math.max(p13.Size.Z / 2 - p15, 0)

    return p13.CFrame * Vector3.new(math.clamp(v7.X, -v9, v9), p13.Size.Y / 2, (math.clamp(v7.Z, -v11, v11)))
end

function t1.Surface(p16, p17, p18) -- line: 52
    -- upvalues: t1 (copy)
    local v17 = t1.PartAt(p16, p17, p18)

    return v17 and t1.Clamp(v17, p17, 0)
end

function t1.RandomPoint(p19, p20) -- line: 57
    -- upvalues: t1 (copy)
    local n1 = 0

    for _, v18 in ipairs(p19) do
        n1 += v18.Size.X * v18.Size.Z
    end

    local v19 = math.random() * n1

    for _, v20 in ipairs(p19) do
        v19 -= v20.Size.X * v20.Size.Z

        if v19 <= 0 then
            local v22 = math.max(0.5 - p20 / v20.Size.X, 0)
            local v24 = math.max(0.5 - p20 / v20.Size.Z, 0)

            return t1.Point(v20, (math.random() * 2 - 1) * v22, (math.random() * 2 - 1) * v24)
        end
    end

    return nil
end

local function crossing(p21, p22, p23) -- line: 74
    -- upvalues: t1 (copy)
    local v25 = Vector3.new(0, 0, 0)
    local n2 = 0

    for i = -10, 10 do
        for j = -5, 5 do
            local v26 = t1.Point(p21, i / 20, j / 10)

            if t1.Contains(p22, v26, -p23) then
                v25 += v26
                n2 += 1
            end
        end
    end

    return if n2 > 0 then v25 / n2 else nil
end

function t1.Graph(p24, p25) -- line: 88
    -- upvalues: crossing (copy)
    local t3 = {}

    for i = 1, #p24 do
        for j = i + 1, #p24 do
            local v27 = crossing(p24[i], p24[j], p25)

            if v27 then
                table.insert(t3, {
                    Point = v27,
                    Parts = {
                        [p24[i]] = true,
                        [p24[j]] = true
                    }
                })
            end
        end
    end

    return {
        Parts = p24,
        Crossings = t3
    }
end

local function shares(p26, p27) -- line: 101
    for v28 in pairs(p26) do
        if p27[v28] then
            return true
        end
    end

    return false
end

function t1.Route(p28, p29, p30) -- line: 112
    -- upvalues: t1 (copy)
    local t5 = {}
    local t6 = {}

    for _, v29 in ipairs(p28.Parts) do
        if t1.Contains(v29, p29, -0.05) then
            t5[v29] = true
        end

        if t1.Contains(v29, p30, -0.05) then
            t6[v29] = true
        end
    end

    local v30 = false
    local v31

    for v32 in pairs(t5) do
        if t6[v32] then
            v31 = true
            v30 = true
            break
        end
    end

    if not v30 then
        v31 = false
    end

    if v31 then
        return { p29, p30 }, (p30 - p29).Magnitude
    end

    local Crossings = p28.Crossings
    local v33 = #Crossings + 1
    local t7 = {}
    local t8 = {}
    local t9 = {}

    for v34, v35 in ipairs(Crossings) do
        local Parts = v35.Parts
        local v36 = false
        local v37

        for v38 in pairs(Parts) do
            if t5[v38] then
                v37 = true
                v36 = true
                break
            end
        end

        if not v36 then
            v37 = false
        end

        if v37 then
            t7[v34] = (v35.Point - p29).Magnitude
        end
    end

    while true do
        local n3 = 1e999
        local v39

        for v40, v41 in pairs(t7) do
            if not t9[v40] and v41 < n3 then
                n3 = v41
                v39 = v40
            end
        end

        if v39 then
            if v39 == v33 then
                local t10 = {
                    p30
                }
                local v42 = t8[v33]

                while v42 do
                    table.insert(t10, 1, Crossings[v42].Point)
                    v42 = t8[v42]
                end

                table.insert(t10, 1, p29)

                return t10, n3
            end

            t9[v39] = true

            local v43 = Crossings[v39]
            local Parts = v43.Parts
            local v44 = false
            local v45

            for v46 in pairs(Parts) do
                if t6[v46] then
                    v45 = true
                    v44 = true
                    break
                end
            end

            if not v44 then
                v45 = false
            end

            if v45 then
                local v47 = n3 + (p30 - v43.Point).Magnitude

                if v47 < (t7[v33] or 1e999) then
                    t7[v33] = v47
                    t8[v33] = v39
                end
            end

            for v48, v49 in ipairs(Crossings) do
                if not t9[v48] then
                    local Parts = v43.Parts
                    local Parts2 = v49.Parts
                    local v50 = false
                    local v51

                    for v52 in pairs(Parts) do
                        if Parts2[v52] then
                            v51 = true
                            v50 = true
                            break
                        end
                    end

                    if not v50 then
                        v51 = false
                    end

                    if v51 then
                        local v53 = n3 + (v49.Point - v43.Point).Magnitude

                        if v53 < (t7[v48] or 1e999) then
                            t7[v48] = v53
                            t8[v48] = v39
                        end
                    end
                end
            end

            continue
        end

        break
    end

    return nil, 1e999
end

return t1
