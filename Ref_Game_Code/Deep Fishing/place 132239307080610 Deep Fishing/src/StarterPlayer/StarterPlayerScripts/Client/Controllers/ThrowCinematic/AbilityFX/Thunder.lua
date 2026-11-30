-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Kit = require(script.Parent.Kit)
local Roll, Seq, Emitter, With = Kit.Roll, Kit.Seq, Kit.Emitter, Kit.With
local Amount, TEX = Kit.Amount, Kit.TEX
local v1 = Random.new()
local v2 = Color3.fromRGB(255, 236, 130)
local v3 = Color3.fromRGB(250, 220, 60)
local v4 = Color3.fromRGB(255, 250, 200)
local t1 = {
    Segments = 7,
    Jitter = 3.2,
    Thickness = 0.3,
    Forks = 2,
    ForkLength = 9,
    ForkThickness = 0.16,
    Life = 0.38,
    Flicker = 0.05,
    Fade = 0.2
}
local t2 = {
    Segments = 6,
    Jitter = 0.9,
    Thickness = 0.22,
    Forks = 2,
    ForkLength = 3.5,
    ForkThickness = 0.1,
    Life = 0.38,
    Flicker = 0.05,
    Fade = 0.2
}
local t3 = {
    Segments = 7,
    Jitter = 2.4,
    Thickness = 0.18,
    Forks = 1,
    ForkLength = 6,
    ForkThickness = 0.1,
    Life = 0.24,
    Flicker = 0.04,
    Fade = 0.14
}
local t4 = {
    Segments = 6,
    Jitter = 0.7,
    Thickness = 0.14,
    Forks = 1,
    ForkLength = 2.5,
    ForkThickness = 0.08,
    Life = 0.24,
    Flicker = 0.04,
    Fade = 0.14
}
local t5 = {
    Segments = 5,
    Jitter = 0.6,
    Thickness = 0.16,
    Forks = 1,
    ForkLength = 1.5,
    ForkThickness = 0.08,
    Life = 0.16,
    Flicker = 0.03,
    Fade = 0.08
}
local t6 = {
    Segments = 5,
    Jitter = 0.9,
    Thickness = 0.2,
    Forks = 1,
    ForkLength = 3,
    ForkThickness = 0.12,
    Life = 0.3,
    Flicker = 0.04,
    Fade = 0.16
}
local t7 = {
    Segments = 4,
    Jitter = 1.1,
    Thickness = 0.22,
    Forks = 1,
    ForkLength = 4,
    ForkThickness = 0.14,
    Life = 0.3,
    Flicker = 0.05,
    Fade = 0.15
}
local t8 = {
    Segments = 3,
    Jitter = 0.3,
    Thickness = 0.12,
    Forks = 0,
    ForkLength = 0,
    ForkThickness = 0,
    Life = 0.18,
    Flicker = 0.03,
    Fade = 0.1
}
local t9 = {
    Segments = 5,
    Jitter = 1.5,
    Thickness = 0.34,
    Forks = 2,
    ForkLength = 5,
    ForkThickness = 0.14,
    Life = 0.6,
    Flicker = 0.05,
    Fade = 0.3
}
local t10 = {
    Segments = 5,
    Jitter = 0.6,
    Thickness = 0.26,
    Forks = 1,
    ForkLength = 2.5,
    ForkThickness = 0.12,
    Life = 0.6,
    Flicker = 0.05,
    Fade = 0.3
}
local t11 = {
    Segments = 6,
    Jitter = 0.5,
    Thickness = 0.16,
    Forks = 1,
    ForkLength = 1.5,
    ForkThickness = 0.08,
    Life = 0.3,
    Flicker = 0.03,
    Fade = 0.15
}
local t12 = {
    0.2, 0.42, 0.66, 0.9
}
local t13 = {}

local function tipOf(p1) -- line: 115
    if p1.Tip and p1.Tip.Parent then
        return p1.Tip.WorldPosition
    end

    return p1.Root.Position + Vector3.new(0, 2.5, 0)
end

local function sparkProps() -- line: 122
    -- upvalues: TEX (copy), v3 (copy), v4 (copy)
    return {
        Texture = TEX.Speck,
        Color = ColorSequence.new(v4, v3),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-500, 500)
    }
end

local function skyBolt(p2, p3, p4, p5, p6, p7) -- line: 131
    -- upvalues: Kit (copy), Roll (copy), v2 (copy)
    local v7 = p3 + Vector3.new(Roll(-1.5, 1.5), p7 or 10, Roll(-1.5, 1.5))

    Kit.Strike(p2, v7, p4, v2, p6)
    Kit.Strike(v7, p3, p5, v2, p6)
end

local function strikeRod(p8, p9) -- line: 137
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), v3 (copy), v4 (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy), sparkProps (copy), skyBolt (copy)
    local v8 = if not (p9.Tip and p9.Tip.Parent) then p9.Root.Position + Vector3.new(0, 2.5, 0) else p9.Tip.WorldPosition
    local v10 = v8 + Vector3.new(Roll(-10, 10), 48, Roll(-10, 10))

    skyBolt(v10, v8, t1, t2, p9.Folder)
    task.delay(0.09, function() -- line: 141
        -- upvalues: p8 (copy), p9 (copy), v10 (copy), Roll (copy), t3 (copy), t4 (copy), skyBolt (copy)
        if p8.ChargeRun ~= p9 then
            return
        end

        skyBolt(v10 + Vector3.new(Roll(-3, 3), 0, Roll(-3, 3)), if p9.Tip and p9.Tip.Parent then p9.Tip.WorldPosition else p9.Root.Position + Vector3.new(0, 2.5, 0), t3, t4, p9.Folder)
    end)

    local _, v14 = Kit.Host("AbilityStrike", CFrame.new(v8), Vector3.new(1, 1, 1), nil, p9.Folder)

    Emitter(v14, {
        ZOffset = 1,
        Texture = TEX.Starburst,
        Color = ColorSequence.new(v4, v3),
        Lifetime = NumberRange.new(0.22),
        Rotation = NumberRange.new(0, 360),
        Size = Seq({
            { 0, 0 },
            { 0.25, 9 },
            { 1, 0 }
        }),
        Transparency = Seq({
            { 0, 0 },
            { 1, 0.6 }
        })
    }):Emit(1)
    Emitter(v14, With(Kit.Lightning(v3, v4), {
        Lifetime = NumberRange.new(0.14, 0.26),
        Speed = NumberRange.new(3, 9),
        Size = Seq({
            { 0, 3.2, 0.9 },
            { 1, 3.2, 0.9 }
        })
    })):Emit(Amount(5, p9.Tier))

    local _, v15 = Kit.Host("AbilityScorch", CFrame.new(p9.Ground + Vector3.new(0, 0.08, 0)), Vector3.new(1, 1, 1), nil, p9.Folder)

    Emitter(v15, With(Kit.Flat(TEX.Crack, ColorSequence.new(v4, v3)), {
        Lifetime = NumberRange.new(0.55),
        Size = Seq({
            { 0, 1.2 },
            { 1, 7 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.25, 0.1 },
            { 1, 1 }
        })
    })):Emit(1)
    Emitter(v15, With(Kit.Flat(TEX.Ring, ColorSequence.new(v3)), {
        Lifetime = NumberRange.new(0.45),
        Size = Seq({
            { 0, 1 },
            { 1, 10 }
        }),
        Transparency = Seq({
            { 0, 0.3 },
            { 1, 1 }
        })
    })):Emit(1)
    Emitter(v15, With(sparkProps(), {
        Drag = 2.5,
        Acceleration = Vector3.new(0, -60, 0),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(70, 70),
        Lifetime = NumberRange.new(0.35, 0.7),
        Speed = NumberRange.new(14, 30),
        Size = Seq({
            { 0, 0.45, 0.15 },
            { 1, 0 }
        })
    })):Emit(Amount(22, p9.Tier))
    Emitter(v15, {
        Drag = 9,
        Texture = TEX.Streak,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Color = ColorSequence.new(v4, v3),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(80, 80),
        Lifetime = NumberRange.new(0.14, 0.24),
        Speed = NumberRange.new(26, 44),
        Rotation = NumberRange.new(90),
        Size = Seq({
            { 0, 1.3, 0.4 },
            { 1, 0 }
        })
    }):Emit(Amount(10, p9.Tier))
    Kit.BodyFlash(p9, v4, 0.4, 0.45)
    p8.Cinematic.Sub.ThrowCamera:Shake(0.25)
    Kit.PlayAt(p8, "U10GenThunder", v8, 0.22, 1.1)
end

local function chargeRod(p10) -- line: 201
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), TEX (copy), v3 (copy), v4 (copy), sparkProps (copy)
    local v16 = p10.Line or p10.Root

    Kit.Live(p10, Emitter(v16, With(Kit.Lightning(v3, v4), {
        LockedToPart = true,
        ZOffset = 0.4,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Rate = 16 * p10.Tier,
        Lifetime = NumberRange.new(0.1, 0.2),
        Size = Seq({
            { 0, 3.2, 0.7 },
            { 1, 3.2, 0.7 }
        })
    })))
    Kit.Live(p10, Emitter(v16, {
        LockedToPart = true,
        ZOffset = 0.5,
        Texture = TEX.Speck,
        Color = ColorSequence.new(v4),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Rate = 10 * p10.Tier,
        Lifetime = NumberRange.new(0.07, 0.12),
        Rotation = NumberRange.new(0, 360),
        Size = Seq({
            { 0, 0.5, 0.2 },
            { 1, 0.5, 0.2 }
        })
    }))
    Kit.Live(p10, Emitter(v16, With(sparkProps(), {
        Acceleration = Vector3.new(0, -34, 0),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Rate = 8 * p10.Tier,
        Lifetime = NumberRange.new(0.3, 0.55),
        Speed = NumberRange.new(2, 6),
        Size = Seq({
            { 0, 0.32, 0.1 },
            { 1, 0 }
        })
    })))
end

local function crackle(p11, p12) -- line: 235
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), v2 (copy), t5 (copy), sparkProps (copy)
    local _, v17 = Kit.Host("AbilityCrackle", CFrame.new(p12.Ground), Vector3.new(1, 1, 1), nil, p12.Folder)
    local v18 = Emitter(v17, With(sparkProps(), {
        Acceleration = Vector3.new(0, -50, 0),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(60, 60),
        Lifetime = NumberRange.new(0.2, 0.4),
        Speed = NumberRange.new(6, 14),
        Size = Seq({
            { 0, 0.3, 0.1 },
            { 1, 0 }
        })
    }))

    task.wait(0.3)

    while p11.ChargeRun == p12 and p12.Root.Parent do
        local v19 = Roll(0, 6.283185307179586)
        local v20 = Roll(1, 5)
        local RootPosition = p12.Root.Position
        local v24 = Vector3.new(RootPosition.X + math.cos(v19) * v20, p12.Ground.Y + 0.05, RootPosition.Z + math.sin(v19) * v20)

        Kit.Strike(if p12.Tip and p12.Tip.Parent then p12.Tip.WorldPosition else p12.Root.Position + Vector3.new(0, 2.5, 0), v24, t5, v2, p12.Folder)
        v17.WorldPosition = v24
        v18:Emit(3)
        task.wait(Roll(0.18, 0.4))
    end
end

function t13.Charge(p13, p14) -- line: 258
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), sparkProps (copy), strikeRod (copy), chargeRod (copy), crackle (copy)
    Emitter(Kit.Host("AbilityGather", CFrame.new(if not (p14.Tip and p14.Tip.Parent) then p14.Root.Position + Vector3.new(0, 2.5, 0) else p14.Tip.WorldPosition), Vector3.new(8, 8, 8), nil, p14.Folder), With(sparkProps(), {
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
        SpreadAngle = Vector2.new(0, 0),
        Lifetime = NumberRange.new(0.24, 0.3),
        Speed = NumberRange.new(13.333333333333334),
        Size = Seq({
            { 0, 0 },
            { 0.3, 0.4, 0.1 },
            { 1, 0.15 }
        })
    })):Emit(Amount(16, p14.Tier))
    task.delay(0.4, function() -- line: 269
        -- upvalues: p13 (copy), p14 (copy), strikeRod (copy), chargeRod (copy), crackle (copy)
        if p13.ChargeRun ~= p14 then
            return
        end

        strikeRod(p13, p14)
        chargeRod(p14)
        crackle(p13, p14)
    end)
end

function t13.Flight(_, p16) -- line: 279
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), v2 (copy), v3 (copy), v4 (copy), sparkProps (copy)
    local v26 = Emitter(p16.Att, {
        LockedToPart = true,
        ZOffset = -0.4,
        Rate = 14,
        Texture = TEX.Bloom,
        Color = ColorSequence.new(v3),
        SpreadAngle = Vector2.new(0, 0),
        Lifetime = NumberRange.new(0.09, 0.13),
        Transparency = Seq({
            { 0, 0.6 },
            { 0.5, 0.9 },
            { 0.6, 0.6 },
            { 1, 1 }
        })
    })
    local v27 = Emitter(p16.Att, With(Kit.Lightning(v3, v4), {
        LockedToPart = true,
        ZOffset = 0.3,
        Lifetime = NumberRange.new(0.1, 0.2),
        Rate = 16 * p16.Tier
    }))
    local v28 = Emitter(p16.Att, With(sparkProps(), {
        Drag = 2,
        Lifetime = NumberRange.new(0.3, 0.6),
        Rate = 18 * p16.Tier,
        Transparency = Seq({
            { 0, 0 },
            { 1, 0.5 }
        })
    }))

    p16.Emitters = { v26, v27, v28 }
    p16.Glow = v26
    p16.Arcs = v27
    p16.Sparks = v28
    table.insert(p16.Sized, function(p17, p18) -- line: 304
        -- upvalues: v26 (copy), v27 (copy), v28 (copy), Seq (copy)
        v26.Size = Seq({
            {
                0,
                p18 * 1.6
            },
            {
                1,
                p18 * 1.6
            }
        })
        v27.Size = Seq({
            {
                0,
                p18 * 1.5,
                p18 * 1.5 * 0.35
            },
            {
                1,
                p18 * 1.5,
                p18 * 1.5 * 0.35
            }
        })
        v28.Size = Seq({
            {
                0,
                p18 * 0.3,
                p18 * 0.1
            },
            { 1, 0 }
        })
        v28.Speed = NumberRange.new(p17 * 3, p17 * 8)
        v28.Acceleration = Vector3.new(0, p17 * -24, 0)
    end)
    p16.Forks = {}

    for i = 1, Amount(5, p16.Tier) do
        local Fork = Kit.Block("Fork")

        Fork.Transparency = 1
        Fork.Size = Vector3.new(0.2, 0.2, 0.2)
        Fork.CFrame = CFrame.new(p16.Bait.Position)
        Fork.Parent = p16.Folder

        local v31 = table.create(4)

        for j = 1, 4 do
            local Attachment = Instance.new("Attachment")

            Attachment.Parent = Fork
            v31[j] = Attachment
        end

        local v32 = table.create(3)

        v32[1] = Kit.BoltBeam(v31[1], v31[2], 0, v2, Fork)
        v32[2] = Kit.BoltBeam(v31[2], v31[3], 0, v2, Fork)
        v32[3] = Kit.BoltBeam(v31[3], v31[4], 0, v2, Fork)
        p16.Forks[i] = {
            Width = 0,
            Born = -1,
            Pins = v31,
            Beams = v32
        }
    end

    p16.ForkAt = 0
    p16.ForkIndex = 0
end

function t13.Step(_, p20, _, p22) -- line: 335
    -- upvalues: Kit (copy), Roll (copy), v1 (copy)
    for _, v33 in ipairs(p20.Forks) do
        if v33.Born > 0 then
            local v34 = (p22 - v33.Born) / 0.18
            local v35 = if v34 >= 1 then 0 else v33.Width * (1 - v34 * v34)

            if v34 >= 1 then
                v33.Born = -1
            end

            for _, v36 in ipairs(v33.Beams) do
                v36.Width0 = v35
                v36.Width1 = v35
            end
        end
    end

    if p20.Landed or p22 < p20.ForkAt then
        return
    end

    p20.ForkAt = p22 + 0.06 * Roll(0.6, 1.5)
    p20.ForkIndex = p20.ForkIndex % #p20.Forks + 1

    local v37 = p20.Forks[p20.ForkIndex]
    local v38 = p20.Diameter * p20.Scale
    local BaitPosition = p20.Bait.Position
    local v39 = BaitPosition + ((if p20.Velocity.Magnitude > 1 then -p20.Velocity.Unit else -p20.Dir) * Roll(0.4, 1) + v1:NextUnitVector() * Roll(0.4, 0.9)).Unit * (4.5 * v38 * Roll(0.7, 1.3))
    local v40 = Kit.BoltPath(BaitPosition, v39, #v37.Beams, 0.6 * v38)
    local v41 = 0.25 * v38

    for v42, v43 in ipairs(v37.Pins) do
        v43.WorldPosition = v40[v42]
    end

    for _, v44 in ipairs(v37.Beams) do
        v44.Width0 = v41
        v44.Width1 = v41
    end

    v37.Width = v41
    v37.Born = p22
end

function t13.Land(p23, p24, p25) -- line: 372
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), v2 (copy), v3 (copy), t6 (copy), t7 (copy), sparkProps (copy)
    p24.Sparks.Enabled = false
    p24.Glow.Enabled = false
    p24.Arcs.Rate = 5 * p24.Tier

    local v45 = Amount(5, p24.Tier)
    local v46 = Roll(0, 6.283185307179586)

    for i = 1, v45 do
        local v47 = v46 + i / v45 * 3.141592653589793 * 2 + Roll(-0.5, 0.5)
        local v48 = Roll(0.25, 1.1)
        local v49 = Roll(6, 14)

        task.delay((i - 1) * 0.04 * Roll(0.5, 1.5), function() -- line: 382
            -- upvalues: p23 (copy), p24 (copy), p25 (copy), v47 (copy), v48 (copy), v49 (copy), Kit (copy), v2 (copy), t6 (copy)
            if p23.CastRun ~= p24 then
                return
            end

            local Unit = Vector3.new(math.cos(v47) * v48, -1, math.sin(v47) * v48).Unit

            Kit.Strike(p25, p25 + Unit * v49, t6, v2, p24.Folder)
        end)
    end

    local v52 = Amount(3, p24.Tier)

    for i = 1, v52 do
        local v53 = v46 + i / v52 * 3.141592653589793 * 2 + Roll(-0.6, 0.6)
        local v54 = Roll(7, 16)
        local Unit = (Vector3.new(math.cos(v53), 0, (math.sin(v53))) + p24.Dir * 0.5).Unit

        Kit.Strike(p25 + Vector3.new(0, 0.35, 0), p25 + Unit * v54 + Vector3.new(0, 0.35, 0) * Roll(0.5, 2.5), t7, v2, p24.Folder)
    end

    local _, v57 = Kit.Host("AbilitySkate", CFrame.new(p25), Vector3.new(1, 1, 1), nil, p24.Folder)

    Emitter(v57, With(Kit.Flat(TEX.Ring, ColorSequence.new(v3)), {
        Lifetime = NumberRange.new(0.5),
        Size = Seq({
            { 0, 1.5 },
            { 1, 12 }
        }),
        Transparency = Seq({
            { 0, 0.35 },
            { 1, 1 }
        })
    })):Emit(1)
    Emitter(v57, With(sparkProps(), {
        Drag = 2.5,
        Acceleration = Vector3.new(0, -60, 0),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(75, 75),
        Lifetime = NumberRange.new(0.3, 0.6),
        Speed = NumberRange.new(12, 26),
        Size = Seq({
            { 0, 0.4, 0.15 },
            { 1, 0 }
        })
    })):Emit(Amount(16, p24.Tier))
    Kit.PlayAt(p23, "Zap", p25, 0.2, 1.15)
end

local function hop(p26, p27, p28, p29) -- line: 416
    -- upvalues: Kit (copy), Roll (copy), v1 (copy), v2 (copy), t8 (copy)
    local Magnitude = (p29 - p28).Magnitude
    local t14 = {
        Thickness = 0.22,
        Forks = 0,
        ForkLength = 0,
        ForkThickness = 0,
        Life = 0.22,
        Flicker = 0.04,
        Fade = 0.12,
        Segments = math.clamp(math.round(Magnitude / 2.5), 3, 9),
        Jitter = math.clamp(Magnitude * 0.07, 0.35, 1.5)
    }

    Kit.Strike(p28, p29, t14, v2, p27.Folder)
    task.delay(0.07, function() -- line: 430
        -- upvalues: p26 (copy), p27 (copy), p28 (copy), p29 (copy), t14 (copy), Kit (copy), v2 (copy)
        if p26.CastRun ~= p27 then
            return
        end

        local v61 = table.clone(t14)

        v61.Thickness = 0.12100000000000001
        v61.Life = 0.154
        Kit.Strike(p28, p29, v61, v2, p27.Folder)
    end)

    for _ = 1, 4 do
        Kit.Strike(p29, p29 + v1:NextUnitVector() * Roll(1.2, 2.6), t8, v2, p27.Folder)
    end
end

function t13.Payoff(p30, p31) -- line: 444
    -- upvalues: Kit (copy), Amount (copy), hop (copy)
    local v62 = p30.Cinematic.HangPoint or p31.Bait.Position
    local v63 = Kit.NearFish(p30, v62, Amount(6, p31.Tier))

    if #v63 ~= 0 then
        task.spawn(function() -- line: 450
            -- upvalues: p30 (copy), p31 (copy), v63 (copy), hop (copy)
            local BaitPosition = p31.Bait.Position

            for _, v64 in ipairs(v63) do
                if p30.CastRun ~= p31 then
                    return
                end

                if v64.Part.Parent then
                    local PartPosition = v64.Part.Position

                    hop(p30, p31, BaitPosition, PartPosition)
                    BaitPosition = PartPosition
                    task.wait(0.13)
                end
            end
        end)
    end
end

function t13.Reveal(p32) -- line: 466
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), v2 (copy), v3 (copy), v4 (copy), t9 (copy), t10 (copy), t11 (copy), t12 (copy), sparkProps (copy), skyBolt (copy)
    local v65 = p32.Origin + Vector3.new(0, 1.4, 0)

    skyBolt(v65 + Vector3.new(Roll(-4, 4), 15, Roll(-2, 0)), v65, t9, t10, p32.Folder, 5)

    local v68, v69 = Kit.Host("Strike", CFrame.new(p32.Origin), Vector3.new(2.4, 4, 1.4), nil, p32.Folder)

    Emitter(v69, With(Kit.Lightning(v3, v4), {
        Lifetime = NumberRange.new(0.14, 0.28),
        Speed = NumberRange.new(3, 9),
        Size = Seq({
            { 0, 3.2, 0.9 },
            { 1, 3.2, 0.9 }
        })
    })):Emit(Amount(6, p32.Tier))

    if not p32.Short then
        local v70 = Emitter(v68, With(Kit.Lightning(v3, v4), {
            LockedToPart = true,
            ZOffset = 0.5,
            Shape = Enum.ParticleEmitterShape.Box,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
            Rate = 12 * p32.Tier,
            Lifetime = NumberRange.new(0.12, 0.22),
            Size = Seq({
                { 0, 2.4, 0.8 },
                { 1, 2.4, 0.8 }
            })
        }))

        Kit.Later(1, p32.Alive, function() -- line: 486
            -- upvalues: v70 (copy)
            v70.Enabled = false
        end)
    end

    local _, v71 = Kit.Host("Scorch", CFrame.new(p32.Ground + Vector3.new(0, 0.12, 0)), Vector3.new(1, 1, 1), nil, p32.Folder)

    Emitter(v71, With(Kit.Flat(TEX.Crack, ColorSequence.new(v4, v3)), {
        Lifetime = NumberRange.new(0.7),
        Size = Seq({
            { 0, 1.2 },
            { 1, 6 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.2, 0.1 },
            { 1, 1 }
        })
    })):Emit(1)

    local v72 = Emitter(v71, With(sparkProps(), {
        Drag = 2.5,
        Acceleration = Vector3.new(0, -50, 0),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(65, 65),
        Lifetime = NumberRange.new(0.35, 0.7),
        Speed = NumberRange.new(10, 22),
        Size = Seq({
            { 0, 0.4, 0.15 },
            { 1, 0 }
        })
    }))

    v72:Emit(Amount(20, p32.Tier))

    if not p32.Short then
        for _, v73 in ipairs(t12) do
            Kit.Later(v73, p32.Alive, function() -- line: 508
                -- upvalues: p32 (copy), v71 (copy), v72 (copy), Kit (copy), Roll (copy), v2 (copy), t11 (copy)
                local v74 = Roll(0, 6.283185307179586)
                local v75 = Roll(1.5, 3.5)
                local v78 = p32.Ground + Vector3.new(math.cos(v74) * v75, 0.05, math.sin(v74) * v75)

                Kit.Strike(p32.Origin + Vector3.new(Roll(-0.5, 0.5), Roll(-0.5, 1), 0), v78, t11, v2, p32.Folder)
                v71.WorldPosition = v78
                v72:Emit(3)
            end)
        end
    end

    p32.Play("U10GenThunder", 0.14, 1.1)
end

return t13
