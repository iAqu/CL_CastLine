-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local t1 = {
    Priority = {
        Weather = 100,
        Underwater = 300,
        Cutscene = 500,
        Combo = 1000
    },
    Layers = {},
    Tweens = {},
    Base = {},
    BaseCaptured = false
}
local t2 = {
    Atmosphere = {
        Class = "Atmosphere",
        Properties = { "Density", "Glare", "Haze", "Color", "Decay" }
    },
    ColorCorrection = {
        Class = "ColorCorrectionEffect",
        Properties = { "TintColor", "Saturation", "Brightness", "Contrast" }
    },
    Bloom = {
        Class = "BloomEffect",
        Properties = { "Intensity", "Size", "Threshold" }
    },
    SunRays = {
        Class = "SunRaysEffect",
        Properties = { "Intensity", "Spread" }
    },
    Sky = {
        Class = "Sky",
        Properties = { "MoonAngularSize", "SunAngularSize" }
    },
    Lighting = {
        Properties = { "Ambient" }
    }
}

function t1.Target(_, p2) -- line: 49
    -- upvalues: Lighting (copy), t2 (copy)
    local v1 = t2[p2]

    if not v1 then
        return nil
    end

    if v1.Class then
        return Lighting:FindFirstChildOfClass(v1.Class)
    end

    return Lighting
end

function t1.CaptureBase(p3) -- line: 60
    -- upvalues: t2 (copy)
    if p3.BaseCaptured then
        return
    end

    p3.Base = {}

    for v2, v3 in pairs(t2) do
        local v4 = p3:Target(v2)

        if v4 then
            local t3 = {}

            for _, v5 in ipairs(v3.Properties) do
                t3[v5] = v4[v5]
            end

            p3.Base[v2] = t3
        end
    end

    p3.BaseCaptured = true
end

function t1.Rebase(p4, p5) -- line: 84
    -- upvalues: t2 (copy)
    p4:CaptureBase()

    local v6 = t2[p5]
    local v7 = p4:Target(p5)

    if v6 and v7 then
        local t4 = {}

        for _, v8 in ipairs(v6.Properties) do
            t4[v8] = v7[v8]
        end

        p4.Base[p5] = t4
    end
end

local function step(p6, p7) -- line: 104
    if typeof(p7) == "number" and typeof(p6) == "number" then
        return p6 + p7
    end

    if typeof(p7) ~= "Color3" or typeof(p6) ~= "Color3" then
        return p7
    end

    return Color3.new(p6.R * p7.R, p6.G * p7.G, p6.B * p7.B)
end

function t1.Resolve(p8) -- line: 113
    -- upvalues: t2 (copy), step (copy)
    local t5 = {}

    for v9, v10 in pairs(p8.Layers) do
        table.insert(t5, {
            Name = v9,
            Priority = v10.Priority,
            Settings = v10.Settings
        })
    end

    table.sort(t5, function(p9, p10) -- line: 118
        if p9.Priority == p10.Priority then
            return p9.Name < p10.Name
        end

        return p9.Priority < p10.Priority
    end)

    local t7 = {}

    for v11, v12 in pairs(p8.Base) do
        local t8 = {}

        for v13, v14 in pairs(v12) do
            t8[v13] = v14
        end

        t7[v11] = t8
    end

    for _, v15 in ipairs(t5) do
        for v16, v17 in pairs(v15.Settings) do
            local v18 = t7[v16]
            local v19 = t2[v16]

            if v18 and v19 then
                local v20 = v17.Offset == true

                for _, v21 in ipairs(v19.Properties) do
                    local v22 = v17[v21]

                    if v22 ~= nil then
                        if v20 then
                            v22 = step(v18[v21], v22)
                        end

                        v18[v21] = v22
                    end
                end
            end
        end
    end

    return t7
end

function t1.Apply(p11, p12) -- line: 153
    -- upvalues: TweenService (copy)
    local v23 = p11:Resolve()
    local v24 = TweenInfo.new(p12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    for _, v25 in pairs(p11.Tweens) do
        v25:Cancel()
    end

    table.clear(p11.Tweens)

    for v26, v27 in pairs(v23) do
        local v28 = p11:Target(v26)

        if v28 then
            local tween = TweenService:Create(v28, v24, v27)

            p11.Tweens[v26] = tween
            tween:Play()
        end
    end
end

function t1.BaseCopy(p13) -- line: 176
    p13:CaptureBase()

    local t9 = {}

    for v29, v30 in pairs(p13.Base) do
        local t10 = {}

        for v31, v32 in pairs(v30) do
            t10[v31] = v32
        end

        t9[v29] = t10
    end

    return t9
end

function t1.Set(p14, p15, p16, p17, p18) -- line: 190
    p14:CaptureBase()
    p14.Layers[p15] = {
        Priority = p16,
        Settings = p17
    }
    p14:Apply(p18 or 0.4)
end

function t1.Clear(p19, p20, p21) -- line: 196
    if p19.Layers[p20] then
        p19.Layers[p20] = nil
        p19:Apply(p21 or 0.4)
    end
end

function t1.Describe(p22) -- line: 204
    local t11 = {}

    for v33, v34 in pairs(p22.Layers) do
        table.insert(t11, {
            Name = v33,
            Priority = v34.Priority
        })
    end

    table.sort(t11, function(p23, p24) -- line: 209
        if p23.Priority == p24.Priority then
            return p23.Name < p24.Name
        end

        return p23.Priority < p24.Priority
    end)

    local t13 = {
        "base"
    }

    for _, v35 in ipairs(t11) do
        table.insert(t13, string.format("%s(%d)", v35.Name, v35.Priority))
    end

    return table.concat(t13, " < ")
end

function t1.Init(p25) -- line: 223
    p25:CaptureBase()
end

return t1
