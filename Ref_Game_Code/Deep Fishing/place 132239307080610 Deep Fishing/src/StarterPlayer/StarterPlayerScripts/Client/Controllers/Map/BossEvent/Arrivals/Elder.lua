-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local CrownFX = require(script.Parent.Parent:WaitForChild("CrownFX"))
local t1 = {
    Reveal = 5.6
}
local _ = {
    Light = 0.2,
    Glide = 0.9,
    Turn = 2.5,
    Face = 3.4,
    Song = 4,
    Button = 5
}
local t2 = {
    { 0, (Vector3.new(-170, 34, -120)) },
    { 0.9, (Vector3.new(-120, 28, -118)) },
    { 2, (Vector3.new(20, 18, -122)) },
    { 2.5, (Vector3.new(70, 12, -100)) },
    { 3, (Vector3.new(42, 7, -58)) },
    { 3.4, (Vector3.new(6, 3, -20)) },
    { 4, (Vector3.new(0, 0.6, -4)) },
    { 4.6, (Vector3.new(0, 0.3, -2)) }
}
local t3 = {
    { 2, (Vector3.new(1, 0, 0)) },
    { 2.5, (Vector3.new(0.7, 0, 0.7)) },
    { 3, (Vector3.new(-0.2, 0, 1)) },
    { 3.4, (Vector3.new(0, 0, 1)) }
}
local t4 = {
    { 0.9, 0 },
    { 2, -8 },
    { 2.5, -18 },
    { 3, -7 },
    { 3.4, 0 }
}
local t5 = {
    { 0, 10 },
    { 2, 6 },
    { 3.4, 2 },
    { 4, 0 }
}
local t6 = {
    { 0, 0.22 },
    { 2.5, 0.2 },
    { 3.4, 0.13 }
}
local t7 = {
    { 0, 0.8 },
    { 2.5, 1.1 },
    { 4, 1.7 },
    { 5, 1 }
}
local t8 = {
    Color3.fromRGB(90, 255, 176),
    Color3.fromRGB(80, 214, 255),
    Color3.fromRGB(168, 120, 255)
}
local _ = {
    Rate = 5,
    Motes = 18
}
local _ = {
    Side = 40
}
local _ = {
    Rate = 2
}
local _ = {
    Dolly = 0.05
}

local function build(p1) -- line: 62
    -- upvalues: t8 (copy)
    local Kit = p1.Kit
    local v1 = Kit.Host(p1, "ElderShaft", (Vector3.new(60, 2, 40)))

    p1.Shaft = Kit.Emitter(v1, {
        Texture = "rbxassetid://5076152048",
        LightEmission = 0.6,
        Color = ColorSequence.new(t8[1], t8[3]),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Bottom,
        Size = Kit.Numbers(0, 20, 1, 46),
        Transparency = Kit.Numbers(0, 1, 0.3, 0.72, 1, 1),
        Lifetime = NumberRange.new(2.6, 3.4),
        Speed = NumberRange.new(3, 6),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-8, 8)
    })
    p1.Motes = Kit.Emitter(v1, {
        Texture = "rbxassetid://122774206578249",
        Color = ColorSequence.new(t8[2], t8[1]),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Bottom,
        Size = Kit.Numbers(0, 0, 0.2, 0.8, 1, 0),
        Transparency = Kit.Numbers(0, 0.2, 0.7, 0.45, 1, 1),
        Lifetime = NumberRange.new(3, 4.5),
        Speed = NumberRange.new(2, 5),
        SpreadAngle = Vector2.new(15, 15),
        Rotation = NumberRange.new(0, 360)
    })
    p1.ShaftHost = v1
end

function t1.Start(p2) -- line: 95
    -- upvalues: build (copy)
    local Kit = p2.Kit

    build(p2)
    p2.ShaftHost.CFrame = CFrame.new(Kit.World(p2, (Vector3.new(0, math.min(p2.Headroom * 0.85, 36), -50))))
    p2.Boss:PlayEventSound(p2.View, "Far", 0.9, 0.45)

    if p2.School then
        p2.School:Lure(Kit.World(p2, (Vector3.new(40, 0, 0))), nil, {
            Hold = true
        })
    end

    Kit.Tug(p2, (Vector3.new(1.5, 0, 0)))
    p2.Grade = 0.85
end

function t1.Step(p3, p4, _) -- line: 107
    -- upvalues: CrownFX (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), t7 (copy)
    local Kit, View = p3.Kit, p3.View

    if Kit.Cue(p3, "Light", 0.2) then
        p3.Shaft.Rate = 5
        p3.Motes.Rate = 18
        Kit.Play(p3, "Twinkle", 0.7, 0.35)
    end

    if Kit.Cue(p3, "Glide", 0.9) then
        p3.Boss:PlayEventSound(View, "Breach", 0.8, 0.5)
        Kit.Tug(p3, (Vector3.new(-1.5, 0, 0)))
    end

    if Kit.Cue(p3, "Turn", 2.5) then
        if p3.School then
            local Hang = p3.Hang

            p3.School:Scatter(Hang, 2, function(_, p7) -- line: 123
                -- upvalues: p3 (copy), Kit (copy), Hang (copy)
                if p7.Y >= Hang.Y then
                    return (Kit.Dir(p3, (Vector3.new(-1, 0.5, -0.3))))
                end

                return (Kit.Dir(p3, (Vector3.new(1, -0.5, -0.3))))
            end)
        end

        p3.Boss:PlayEventSound(View, "Crest", 0.95, 0.5)
        Kit.Tug(p3, (Vector3.new(0, 1.5, 0)))
    end

    if Kit.Cue(p3, "Face", 3.4) then
        Kit.Dolly(p3, 0.05)
    end

    if Kit.Cue(p3, "Song", 4) then
        if View.Crown then
            CrownFX.Roar(View)
        end

        p3.Shaft.Rate = 0
        Kit.Emit(p3.Motes, 24)
        Kit.Play(p3, "Twinkle", 0.8, 0.5)
        Kit.Tug(p3, (Vector3.new(0, -5, 0)))

        if p3.Cinematic then
            p3.Cinematic.BiteTwangAt = os.clock()
        end

        p3.Grade = 1
    end

    if Kit.Cue(p3, "Button", 5) then
        p3.Motes.Rate = 0
        p3.Grade = 0.55
    end

    local v4 = if p4 < 2 then Vector3.new(1, 0, 0) elseif p4 >= 3.4 then Vector3.new(0, 0, 1) else Kit.Track(t3, p4)
    local v5 = Kit.Track(t6, p4)

    if p4 >= 4 then
        v5 += (p3.FishScale - v5) * Kit.Smooth((p4 - 4 - 0.1) / 0.8)
    end

    local v6 = Kit.Track(t2, p4)
    local v7 = 98 * v5

    return {
        Mouth = Vector3.new(v6.X, math.min(v6.Y, (math.max(p3.Headroom - v7, 0))), v6.Z),
        Nose = v4,
        Pitch = Kit.Track(t5, p4),
        Roll = Kit.Track(t4, p4),
        Scale = v5,
        Fade = Kit.Smooth((p4 - 0.1) / 0.9),
        Glow = Kit.Track(t7, p4),
        Wave = 1 - Kit.Smooth((p4 - 5 + 0.3) / 0.6)
    }
end

function t1.Release(p8) -- line: 171
    if p8.Shaft then
        p8.Shaft.Rate = 0
        p8.Motes.Rate = 0
    end
end

return t1
