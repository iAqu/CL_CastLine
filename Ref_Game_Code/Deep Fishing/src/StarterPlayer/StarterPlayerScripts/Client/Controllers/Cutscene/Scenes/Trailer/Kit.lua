-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local t1 = {
    UP = Vector3.new(0, 1, 0),
    RAD = 0.017453292519943295,
    lerp = function(p1, p2, p3) -- lerp | line: 9
        return p1 + (p2 - p1) * p3
    end,
    clamp01 = function(p4) -- clamp01 | line: 13
        return (math.clamp(p4, 0, 1))
    end,
    smooth = function(p5) -- smooth | line: 17
        local v1 = math.clamp(p5, 0, 1)

        return v1 * v1 * (3 - v1 * 2)
    end,
    ease = function(p6, p7, p8) -- ease | line: 22
        -- upvalues: TweenService (copy)
        return TweenService:GetValue(math.clamp(p6, 0, 1), p7, p8 or Enum.EasingDirection.InOut)
    end,
    punch = function(p9, p10, p11) -- punch | line: 27
        if p9 < 0 then
            return 0
        end

        if p9 < p10 then
            return p9 / p10
        end

        local v2 = (p9 - p10) / p11

        if v2 >= 1 then
            return 0
        end

        return math.exp(v2 * -4) * math.cos(v2 * 5.2)
    end,
    handheld = function(p12, p13) -- handheld | line: 41
        return CFrame.Angles(math.noise(p12 * 0.22, 3.1) * 0.012 * p13 + math.noise(p12 * 1.1, 7.7) * 0.0025 * p13, math.noise(p12 * 0.18, 5.3) * 0.014 * p13 + math.noise(p12 * 0.9, 1.9) * 0.002 * p13, math.noise(p12 * 0.15, 9.4) * 0.006 * p13)
    end,
    look = function(p14, p15) -- look | line: 49
        local v6 = if (p15 - p14).Magnitude < 0.001 then p14 + Vector3.new(0, 0, -1) else p15

        return CFrame.lookAt(p14, v6, (Vector3.new(0, 1, 0)))
    end,
    bezier = function(p16, p17, p18, p19) -- bezier | line: 56
        local v7 = 1 - p19

        return p16 * (v7 * v7) + p17 * (v7 * 2 * p19) + p18 * (p19 * p19)
    end
}

local function catmull(p20, p21, p22, p23, p24) -- line: 61
    local v8 = p24 * p24
    local v9 = p24 * p24 * p24

    return (p21 * 2 + (p22 - p20) * p24 + (p20 * 2 - p21 * 5 + p22 * 4 - p23) * v8 + (p21 * 3 - p20 - p22 * 3 + p23) * v9) * 0.5
end

function t1.path(p25, p26) -- line: 67
    p26 = p26 or 40

    local t2 = {
        p25[1]
    }
    local t3 = {
        0
    }

    for i = 1, #p25 - 1 do
        local v11 = p25[math.max(i - 1, 1)]
        local v12 = p25[i]
        local v13 = p25[i + 1]
        local v14 = #p25
        local v15 = p25[math.min(i + 2, v14)]

        for j = 1, p26 do
            local v16 = j / p26
            local v17 = v16 * v16
            local v18 = v16 * v16 * v16
            local v19 = (v12 * 2 + (v13 - v11) * v16 + (v11 * 2 - v12 * 5 + v13 * 4 - v15) * v17 + (v12 * 3 - v11 - v13 * 3 + v15) * v18) * 0.5

            table.insert(t3, t3[#t3] + (v19 - t2[#t2]).Magnitude)
            table.insert(t2, v19)
        end
    end

    local t4 = {
        Samples = t2,
        Lengths = t3,
        Total = t3[#t3]
    }

    function t4.At(p27) -- line: 82
        -- upvalues: t2 (copy), t3 (copy), t4 (copy)
        local v21 = math.clamp(p27, 0, t4.Total)
        local v22 = 1
        local v23 = #t3

        while v23 - v22 > 1 do
            local v24 = (v22 + v23) // 2

            if t3[v24] <= v21 then
                v22 = v24
            else
                v23 = v24
            end
        end

        local v25 = t3[v23] - t3[v22]
        local v26 = if v25 > 0 then (v21 - t3[v22]) / v25 else 0

        return t2[v22]:Lerp(t2[v23], v26)
    end

    return t4
end

function t1.seq(p28) -- line: 100
    local t5 = {}

    for _, v27 in ipairs(p28) do
        table.insert(t5, NumberSequenceKeypoint.new(v27[1], v27[2], v27[3] or 0))
    end

    return NumberSequence.new(t5)
end

function t1.colors(p29) -- line: 108
    local t6 = {}

    for _, v31 in ipairs(p29) do
        table.insert(t6, ColorSequenceKeypoint.new(v31[1], v31[2]))
    end

    return ColorSequence.new(t6)
end

function t1.tween(p30, p31, p32, p33, p34) -- line: 116
    -- upvalues: TweenService (copy)
    local tween = TweenService:Create(p30, TweenInfo.new(math.max(p31, 0.01), p33 or Enum.EasingStyle.Quad, p34 or Enum.EasingDirection.Out), p32)

    tween:Play()

    return tween
end

function t1.prop(p35, p36) -- line: 123
    local clone = p35:Clone()

    for _, descendant in ipairs(clone:GetDescendants()) do
        if descendant:IsA("LuaSourceContainer") or descendant:IsA("ProximityPrompt") or descendant:IsA("ClickDetector") then
            descendant:Destroy()
        elseif descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end

    if clone:IsA("BasePart") then
        clone.Anchored = true
        clone.CanCollide = false
        clone.CanQuery = false
        clone.CanTouch = false
    end

    clone.Parent = p36

    return clone
end

return t1
