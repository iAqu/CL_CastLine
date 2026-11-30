-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Reveal = 5.2
}
local _ = {
    Creep = 0.3,
    Dive = 0.8,
    Eyes = 1.5,
    Approach = 2.1,
    Jaw = 3,
    Snap = 3.9,
    Settle = 4.4,
    Button = 5.2
}
local t2 = {
    { 0, (Vector3.new(0, 4, -160)) },
    { 1.5, (Vector3.new(0, 4, -130)) },
    { 2.1, (Vector3.new(-2, 3, -95)) },
    { 3, (Vector3.new(-1, 1.5, -38)) },
    { 3.6, (Vector3.new(0, 0.6, -10)) },
    { 3.9, (Vector3.new(0, 0.3, -5)) }
}
local t3 = {
    { 0, 4 },
    { 2.1, 6 },
    { 3, 9 },
    { 3.9, 3 },
    { 5, 0 }
}
local _ = {
    From = 0.2,
    Jaw = 0.11
}
local _ = {
    Size = 1.5,
    Time = 0.15
}
local _ = {
    Wide = 1.33,
    OpenTime = 0.5
}
local _ = {
    Dolly = 0.08
}
local _ = {
    Rate = 2.5,
    Lift = 0.4
}
local _ = {
    Rate = 34,
    Radius = 16
}
local v1 = Color3.fromRGB(196, 234, 252)
local v2 = Color3.new(1, 1, 1)

local function build(p1) -- line: 41
    -- upvalues: v1 (copy), v2 (copy)
    local Kit = p1.Kit
    local v3 = Kit.Host(p1, "TyrantShade", (Vector3.new(4, 4, 4)))

    p1.Shade = Kit.Emitter(v3, {
        Texture = "rbxassetid://5076152048",
        LightEmission = 0,
        ZOffset = -4,
        Color = ColorSequence.new(Color3.fromRGB(4, 12, 22)),
        Size = Kit.Numbers(0, 40, 1, 90),
        Transparency = Kit.Numbers(0, 1, 0.35, 0.4, 1, 1),
        Lifetime = NumberRange.new(2.6, 3),
        Speed = NumberRange.new(0)
    })
    p1.ShadeHost = v3

    local v4 = Kit.Host(p1, "TyrantCreep", (Vector3.new(2, 2, 2)))

    p1.Creep = Kit.Emitter(v4, {
        Texture = "rbxassetid://42427179",
        Color = ColorSequence.new(v2, v1),
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
        Size = Kit.Numbers(0, 0, 0.3, 1.4, 1, 0.6),
        Transparency = Kit.Numbers(0, 1, 0.25, 0.15, 1, 0.6),
        Lifetime = NumberRange.new(2.2, 2.8),
        Speed = NumberRange.new(4, 7),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-40, 40)
    })
    p1.CreepHost = v4

    local v5 = Kit.Host(p1, "TyrantSnap", (Vector3.new(6, 6, 6)))

    p1.Ring = Kit.Emitter(v5, {
        Texture = "rbxassetid://81118633430849",
        Color = ColorSequence.new(v1),
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Back,
        Speed = NumberRange.new(0.01),
        Size = Kit.Numbers(0, 3, 1, 46),
        Transparency = Kit.Numbers(0, 0.15, 0.7, 0.6, 1, 1),
        Lifetime = NumberRange.new(0.7, 0.8)
    })
    p1.Shards = Kit.Emitter(v5, {
        Texture = "rbxassetid://10439119562",
        Drag = 2.4,
        Color = ColorSequence.new(v2, v1),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
        Size = Kit.Numbers(0, 2.6, 1, 0),
        Transparency = Kit.Numbers(0, 0.05, 0.7, 0.4, 1, 1),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(22, 40)
    })
    p1.SnapHost = v5
end

function t1.Start(p2) -- line: 96
    -- upvalues: build (copy)
    local Kit = p2.Kit

    build(p2)
    p2.ShadeHost.CFrame = CFrame.new(Kit.World(p2, (Vector3.new(0, 4, -60))))
    p2.CreepHost.CFrame = CFrame.new(p2.Hang)
    p2.CreepHost.Size = Vector3.new(32, 32, 32)
    p2.SnapHost.CFrame = CFrame.new(p2.Hang)
    p2.Boss:PlayRumble(p2.View, 0.6, 0.9)
    Kit.Emit(p2.Shade, 2)
    Kit.Tug(p2, (Vector3.new(0, -2, 0)))
    p2.Grade = 0.85
end

function t1.Step(p3, p4, _) -- line: 109
    -- upvalues: t2 (copy), t3 (copy)
    local Kit, View = p3.Kit, p3.View

    if Kit.Cue(p3, "Creep", 0.3) then
        p3.Creep.Rate = 34
        p3.Boss:PlayEventSound(View, "Crack", 1.15, 0.35)
    end

    if Kit.Cue(p3, "Dive", 0.8) and p3.School then
        local v6 = Kit.World(p3, (Vector3.new(0, 0, -120)))

        p3.School:Scatter(p3.Hang, 2.5, function(_, p7) -- line: 119
            -- upvalues: p3 (copy), v6 (copy)
            local v7 = (p7 - v6) * Vector3.new(1, 0, 1)

            return (if v7.Magnitude > 0.001 then v7.Unit else p3.Right) + Vector3.new(0, 0.4, 0)
        end)
        Kit.Tug(p3, (Vector3.new(1.5, 0, 0)))
    end

    if Kit.Cue(p3, "Eyes", 1.5) then
        Kit.Emit(p3.Shade, 1)
        p3.Boss:PlayEventSound(View, "Far", 0.62, 0.6)
        Kit.Tug(p3, (Vector3.new(0, 1.5, -1)))
    end

    if Kit.Cue(p3, "Approach", 2.1) then
        p3.Boss:PlayRumble(View, 0.9, 1)
        Kit.Tug(p3, (Vector3.new(0, 2.5, 0)))
    end

    if Kit.Cue(p3, "Jaw", 3) then
        p3.Boss:PlayRoar(View, 0.72, 0.55)
        Kit.Tug(p3, (Vector3.new(0, 1.5, -2)))
    end

    if Kit.Cue(p3, "Snap", 3.9) then
        p3.SnapHost.CFrame = CFrame.new(p3.Hang)
        p3.Creep.Rate = 0
        Kit.Dolly(p3, 0.08)
        Kit.Emit(p3.Ring, 1)
        task.delay(0.12, function() -- line: 143
            -- upvalues: p3 (copy), Kit (copy)
            if p3.Ring.Parent then
                Kit.Emit(p3.Ring, 1)
            end
        end)
        Kit.Emit(p3.Shards, 44)
        p3.Boss:PlayEventSound(View, "Shatter", 1.35, 0.8)
        Kit.Play(p3, "JackChomp", 0.55, 1)
        Kit.Tug(p3, (Vector3.new(0, -8, 0)))

        if p3.Cinematic then
            p3.Cinematic.BiteTwangAt = os.clock()
        end

        p3.Grade = 1
    end

    if Kit.Cue(p3, "Settle", 4.4) then
        Kit.Play(p3, "Twinkle", 0.6, 0.45)
        p3.Grade = 0.55
    end

    local v8 = Kit.Track(t2, p4)
    local v9 = Kit.Track(t3, p4)
    local v10 = if p4 < 3 then 0.2 + -0.09000000000000001 * Kit.Smooth(p4 / 3) elseif p4 < 3.9 then 0.11 + (p3.FishScale * 1.5 - 0.11) * Kit.Smooth((p4 - 3) / 0.8999999999999999) else p3.FishScale * (1.5 + -0.5 * Kit.Smooth((p4 - 4.4 + 0.3) / 0.7))

    if p4 >= 3.9 then
        local v12 = math.clamp((p4 - 3.9) / 0.15, 0, 1)

        v8 *= (1 - v12) * (1 - v12)
    end

    local v13 = 76 * v10
    local v17 = Vector3.new(v8.X, math.min(v8.Y, (math.max(p3.Headroom - v13, 0))), v8.Z)
    local v18 = if p4 >= 3 and p4 < 3.9 then 1 + 0.33000000000000007 * Kit.Smooth((p4 - 3) / 0.5)
        elseif p4 >= 3.9 and p4 < 4.4 then 1.33 * (1 - Kit.Smooth((p4 - 3.9) / 0.15))
        elseif p4 >= 4.4 then Kit.Smooth((p4 - 4.4) / 0.6)
        else 1
    local v19 = Kit.Smooth((p4 - 1.5 - 0.2) / 0.9)
    local v24 = (math.max(math.exp(-((p4 - 2.1) / 0.4) ^ 2), (math.exp(-((p4 - 3) / 0.35) ^ 2))) * 0.6 + 0.5) * (1 - Kit.Smooth((p4 - 4.4) / 0.7999999999999998))

    return {
        Mouth = v17,
        Pitch = v9,
        Scale = v10,
        Fade = v19,
        Glow = 0.15 + 0.85 * Kit.Smooth((p4 - 1.5) / 0.4) + math.exp(-((p4 - 3.9 - 0.1) / 0.25) ^ 2) * 1.1,
        Jaw = v18,
        Wave = v24
    }
end

function t1.Release(p8) -- line: 203
    if p8.Creep then
        p8.Creep.Rate = 0
    end
end

return t1
