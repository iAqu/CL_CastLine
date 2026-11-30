-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Reveal = 5.2
}
local _ = {
    Dive = 0.6,
    Crown = 1.2,
    Descent = 2,
    Jaw = 2.8,
    Breath = 3.5,
    Slam = 3.9,
    Settle = 4.4,
    Button = 5.2
}
local t2 = {
    { 0, (Vector3.new(4, 1, -70)) },
    { 1.2, (Vector3.new(3, 0.95, -58)) },
    { 2, (Vector3.new(2, 0.75, -42)) },
    { 2.8, (Vector3.new(1, 0.42, -20)) },
    { 3.5, (Vector3.new(0, 0.14, -5)) },
    { 3.9, (Vector3.new(0, 0.13, -4.5)) }
}
local t3 = {
    { 0, 34 },
    { 1.2, 34 },
    { 2, 44 },
    { 2.8, 36 },
    { 3.5, 16 },
    { 3.9, 12 },
    { 4.4, 6 },
    { 5, 0 }
}
local _ = {
    From = 0.2,
    Breath = 0.11
}
local _ = {
    Size = 1.5,
    Time = 0.15
}
local _ = {
    Wide = 1.68,
    OpenTime = 0.45
}
local _ = {
    Tilt = 6,
    TiltIn = 0.6,
    LevelAt = 3.5,
    LevelTime = 0.5,
    Dolly = 0.08
}
local _ = {
    Rate = 2.5,
    Down = 1.1
}
local _ = {
    First = 1,
    Crown = 8,
    Stream = 7,
    Button = 3
}

local function shades(p1) -- line: 54
    local Kit = p1.Kit
    local v1 = Kit.Host(p1, "KingShade", (Vector3.new(4, 4, 4)))

    p1.Shade = Kit.Emitter(v1, {
        Texture = "rbxassetid://5076152048",
        LightEmission = 0,
        ZOffset = -4,
        Color = ColorSequence.new(Color3.fromRGB(4, 10, 14)),
        Size = Kit.Numbers(0, 40, 1, 95),
        Transparency = Kit.Numbers(0, 1, 0.35, 0.45, 1, 1),
        Lifetime = NumberRange.new(2.4, 2.8),
        Speed = NumberRange.new(0)
    })
    p1.ShadeHost = v1

    local v2 = Kit.Host(p1, "KingEmbers", (Vector3.new(36, 1, 30)))

    p1.Embers = Kit.Emitter(v2, {
        Texture = "rbxassetid://112948575743023",
        Acceleration = Vector3.new(0, -3, 0),
        Drag = 0.4,
        Color = ColorSequence.new(Color3.fromRGB(255, 214, 120), Color3.fromRGB(255, 140, 40)),
        Size = Kit.Numbers(0, 0.5, 0.5, 1.1, 1, 0),
        Transparency = Kit.Numbers(0, 0.1, 0.8, 0.3, 1, 1),
        Lifetime = NumberRange.new(2.4, 3.6),
        Speed = NumberRange.new(2, 6),
        SpreadAngle = Vector2.new(25, 25),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-120, 120),
        EmissionDirection = Enum.NormalId.Bottom
    })
    p1.EmberHost = v2

    local v3 = Kit.Host(p1, "KingSlam", (Vector3.new(6, 0.5, 6)))

    p1.Ring = Kit.Emitter(v3, {
        Texture = "rbxassetid://81118633430849",
        Color = ColorSequence.new(Color3.fromRGB(255, 220, 130)),
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Size = Kit.Numbers(0, 3, 1, 44),
        Transparency = Kit.Numbers(0, 0.15, 0.7, 0.6, 1, 1),
        Lifetime = NumberRange.new(0.7, 0.8)
    })
    p1.Silt = Kit.Emitter(v3, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0,
        LightInfluence = 0.6,
        Drag = 2.2,
        Acceleration = Vector3.new(0, -5, 0),
        Color = ColorSequence.new(Color3.fromRGB(150, 140, 118), Color3.fromRGB(96, 92, 80)),
        Shape = Enum.ParticleEmitterShape.Disc,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
        Size = Kit.Numbers(0, 2.5, 0.4, 9, 1, 14),
        Transparency = Kit.Numbers(0, 0.25, 0.6, 0.5, 1, 1),
        Lifetime = NumberRange.new(1.2, 1.9),
        Speed = NumberRange.new(10, 22),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-40, 40)
    })
    p1.SlamHost = v3
end

function t1.Start(p2) -- line: 117
    -- upvalues: shades (copy)
    local Kit = p2.Kit

    shades(p2)
    p2.ShadeHost.CFrame = CFrame.new(Kit.World(p2, (Vector3.new(0, p2.Headroom * 0.9, -30))))
    p2.EmberHost.CFrame = CFrame.new(Kit.World(p2, (Vector3.new(0, math.min(p2.Headroom * 0.8, 30), -10))))
    p2.SlamHost.CFrame = CFrame.new(p2.Hang)
    p2.Boss:PlayRumble(p2.View, 0.7, 0.9)
    Kit.Emit(p2.Shade, 2)
    Kit.Emit(p2.Embers, 1)
    Kit.Tug(p2, (Vector3.new(0, -3, 0)))
end

local function crownFlames(p3, p4) -- line: 129
    local Crown = p3.View.Crown

    if Crown and Crown.Flames then
        for _, v7 in ipairs(Crown.Flames) do
            v7.Rate = p4
        end
    end
end

function t1.Step(p5, p6, _) -- line: 138
    -- upvalues: t2 (copy), t3 (copy)
    local Kit, View = p5.Kit, p5.View

    p5.EmberHost.CFrame = CFrame.new(Kit.World(p5, (Vector3.new(0, math.min(p5.Headroom * 0.8, 30), -10))))

    if Kit.Cue(p5, "Dive", 0.6) and p5.School then
        local v10 = Kit.World(p5, (Vector3.new(0, p5.Headroom, -30)))

        p5.School:Scatter(p5.Hang, 2.5, function(_, p9) -- line: 145
            -- upvalues: p5 (copy), v10 (copy)
            local v11 = (p9 - v10) * Vector3.new(1, 0, 1)

            return (if v11.Magnitude > 0.001 then v11.Unit else p5.Right) - Vector3.new(0, 1.1, 0)
        end)
        Kit.Tug(p5, (Vector3.new(1.5, 0, 0)))
    end

    if Kit.Cue(p5, "Crown", 1.2) then
        Kit.Look(p5, 6, 0, 0.6)
        Kit.Emit(p5.Embers, 8)
        p5.Boss:PlayEventSound(View, "Far", 0.8, 0.75)
        Kit.Tug(p5, (Vector3.new(0, 2, -1)))
    end

    if Kit.Cue(p5, "Descent", 2) then
        p5.Boss:PlayRumble(View, 1, 1)
        Kit.Tug(p5, (Vector3.new(0, 3, 0)))
    end

    if Kit.Cue(p5, "Jaw", 2.8) then
        p5.Embers.Rate = 7
        p5.Boss:PlayRoar(View, 0.7, 0.55)
        Kit.Tug(p5, (Vector3.new(0, 1.5, -2)))
    end

    if Kit.Cue(p5, "Breath", 3.5) then
        p5.Embers.Rate = 0
        Kit.Look(p5, 0, 0, 0.5)
    end

    if Kit.Cue(p5, "Slam", 3.9) then
        p5.SlamHost.CFrame = CFrame.new(p5.Hang)
        Kit.Dolly(p5, 0.08)
        Kit.Emit(p5.Ring, 1)
        task.delay(0.12, function() -- line: 174
            -- upvalues: p5 (copy), Kit (copy)
            if p5.Ring.Parent then
                Kit.Emit(p5.Ring, 1)
            end
        end)
        Kit.Emit(p5.Silt, 28)
        p5.Boss:PlayRoar(View, 0.85, 1.1)
        Kit.Play(p5, "JackChomp", 0.6, 1)
        Kit.Tug(p5, (Vector3.new(0, -8, 0)))

        if p5.Cinematic then
            p5.Cinematic.BiteTwangAt = os.clock()
        end

        p5.Grade = 1
    end

    if Kit.Cue(p5, "Settle", 4.4) then
        Kit.Play(p5, "Twinkle", 0.7, 0.5)
        p5.Grade = 0.55
    end

    if Kit.Cue(p5, "Button", 4.8) then
        Kit.Emit(p5.Embers, 3)
    end

    local v12 = if not (p6 >= 1.2 and p6 < 5.2) then 0 else 3
    local Crown = p5.View.Crown

    if Crown and Crown.Flames then
        for _, v13 in ipairs(Crown.Flames) do
            v13.Rate = v12
        end
    end

    local v14 = Kit.Track(t2, p6)
    local v15 = Kit.Track(t3, p6)
    local v16 = if p6 < 3.5 then 0.2 + -0.09000000000000001 * Kit.Smooth(p6 / 3.5) elseif p6 < 3.9 then 0.11 + (p5.FishScale * 1.5 - 0.11) * Kit.Smooth((p6 - 3.5) / 0.3999999999999999) else p5.FishScale * (1.5 + -0.5 * Kit.Smooth((p6 - 4.4 + 0.3) / 0.7))
    local v18 = Vector3.new(v14.X, v14.Y * p5.Headroom, v14.Z)

    if p6 >= 3.9 then
        local v20 = math.clamp((p6 - 3.9) / 0.15, 0, 1)

        v18 *= (1 - v20) * (1 - v20)
    end

    local v23 = p5.Length * v16 * math.sin((math.rad(v15))) * 0.9
    local v27 = Vector3.new(v18.X, math.min(v18.Y, (math.max(p5.Headroom - v23, 0))), v18.Z)
    local v28 = if p6 >= 2.8 and p6 < 3.9 then 1 + 0.6799999999999999 * Kit.Smooth((p6 - 2.8) / 0.45)
        elseif p6 >= 3.9 and p6 < 4.4 then 1.68 * (1 - Kit.Smooth((p6 - 3.9) / 0.15))
        elseif p6 >= 4.4 then Kit.Smooth((p6 - 4.4) / 0.6)
        else 1
    local v29 = Kit.Smooth((p6 - 1.2 + 0.4) / 0.6)
    local v34 = (math.max(math.exp(-((p6 - 2) / 0.35) ^ 2), (math.exp(-((p6 - 2.8) / 0.35) ^ 2))) * 0.6 + 0.6) * (1 - Kit.Smooth((p6 - 4.4) / 0.7999999999999998))

    return {
        Mouth = v27,
        Pitch = v15,
        Scale = v16,
        Fade = v29,
        Glow = 0.3 + 0.7 * Kit.Smooth((p6 - 1.2 + 0.4) / 0.6) + math.exp(-((p6 - 3.9 - 0.1) / 0.25) ^ 2) * 1.2,
        Jaw = v28,
        Wave = v34
    }
end

function t1.Release(p10) -- line: 247
    local Crown = p10.View.Crown

    if Crown and Crown.Flames then
        for _, v37 in ipairs(Crown.Flames) do
            v37.Rate = 0
        end
    end
end

return t1
