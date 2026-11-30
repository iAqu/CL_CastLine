-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Kit = require(script.Parent.Kit)
local Roll, Seq, Emitter, With = Kit.Roll, Kit.Seq, Kit.Emitter, Kit.With
local Amount, TEX, Sprites = Kit.Amount, Kit.TEX, Kit.Sprites
local v1 = Random.new()
local v2 = Color3.fromRGB(255, 150, 40)
local v3 = Color3.fromRGB(255, 240, 170)
local v4 = Color3.fromRGB(255, 110, 30)
local v5 = Color3.fromRGB(255, 140, 40)
local v6 = Color3.fromRGB(215, 60, 25)
local v7 = Color3.fromRGB(50, 22, 12)
local t1 = {}

local function flame(p1) -- line: 64
    -- upvalues: Seq (copy), TEX (copy), v2 (copy), v3 (copy), v6 (copy)
    return {
        LightEmission = 0.5,
        Texture = TEX.Glow,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, v3),
            ColorSequenceKeypoint.new(0.4, v2),
            ColorSequenceKeypoint.new(1, v6)
        }),
        Squash = Seq({
            { 0, 0.2 },
            { 1, 0.9 }
        }),
        Size = Seq({
            {
                0,
                p1 * 0.5
            },
            {
                0.2,
                p1,
                p1 * 0.2
            },
            {
                1,
                p1 * 0.15
            }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.12, 0.1 },
            { 0.6, 0.3 },
            { 1, 1 }
        })
    }
end

local function embers() -- line: 79
    -- upvalues: Kit (copy), Seq (copy), With (copy), v3 (copy), v4 (copy)
    return With(Kit.Spark(v3, v4), {
        Size = Seq({
            { 0, 0.26, 0.1 },
            { 1, 0 }
        })
    })
end

local function cube(p2, p3, p4) -- line: 85
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), TEX (copy), v2 (copy), v3 (copy), v5 (copy)
    local v8 = Kit.Chunk("Ember", Vector3.new(1, 1, 1) * p4, CFrame.new(p3) * CFrame.Angles(Roll(0, 6), Roll(0, 6), Roll(0, 6)), v5, p2)

    Emitter(v8, {
        LightEmission = 0.5,
        LockedToPart = true,
        Rate = 8,
        Texture = TEX.Glow,
        Color = ColorSequence.new(v3, v2),
        Lifetime = NumberRange.new(0.25),
        Size = Seq({
            {
                0,
                p4 * 4 * 0.7
            },
            {
                1,
                p4 * 4
            }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.3, 0.45 },
            { 1, 1 }
        })
    })

    return v8
end

function t1.Charge(p5, p6) -- line: 100
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), v7 (copy), flame (copy), embers (copy)
    local v9 = p6.Line or p6.Root

    Kit.Live(p6, Emitter(v9, With(flame(2.8), {
        LockedToPart = true,
        ZOffset = 0.3,
        Acceleration = Vector3.new(0, 7, 0),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Rate = 36 * p6.Tier,
        Lifetime = NumberRange.new(0.3, 0.5)
    }))):Emit(Amount(8, p6.Tier))
    Kit.Live(p6, Emitter(v9, With(embers(), {
        Acceleration = Vector3.new(0, 7, 0),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Rate = 10 * p6.Tier,
        Lifetime = NumberRange.new(0.6, 1.1),
        Speed = NumberRange.new(1, 3)
    })))

    local AbilityCoals = Kit.Block("AbilityCoals")

    AbilityCoals.Transparency = 1
    AbilityCoals.Size = Vector3.new(5, 0.2, 5)
    AbilityCoals.CFrame = CFrame.new(p6.Ground + Vector3.new(0, 0.1, 0))
    AbilityCoals.Parent = p6.Folder

    local _, v10 = Kit.Host("AbilityChar", CFrame.new(p6.Ground + Vector3.new(0, 0.06, 0)), Vector3.new(1, 1, 1), nil, p6.Folder)

    Kit.Live(p6, Emitter(v10, With(Kit.Flat(TEX.Glow, ColorSequence.new(v7)), {
        LightEmission = 0,
        Rate = 0.8333333333333334,
        Lifetime = NumberRange.new(1.6),
        Size = Seq({
            { 0, 3.5 },
            { 0.4, 7 },
            { 1, 7 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.25, 0.4 },
            { 0.7, 0.5 },
            { 1, 1 }
        })
    }))):Emit(1)
    Kit.Live(p6, Emitter(AbilityCoals, With(flame(3), {
        Acceleration = Vector3.new(0, 5, 0),
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(8, 8),
        Rate = 26 * p6.Tier,
        Lifetime = NumberRange.new(0.4, 0.65),
        Speed = NumberRange.new(4, 8)
    })))
    Kit.Live(p6, Emitter(AbilityCoals, With(embers(), {
        Acceleration = Vector3.new(0, 4, 0),
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(12, 12),
        Rate = 6 * p6.Tier,
        Lifetime = NumberRange.new(0.8, 1.4),
        Speed = NumberRange.new(2, 5)
    })))
    Kit.PlayAt(p5, "U10GenFireIgnite", p6.Root.Position, 0.16, 1)
end

function t1.Flight(_, p8) -- line: 155
    -- upvalues: Seq (copy), Emitter (copy), With (copy), TEX (copy), v2 (copy), flame (copy), embers (copy)
    local v11 = Emitter(p8.Att, {
        LockedToPart = true,
        ZOffset = -0.4,
        Rate = 12,
        Texture = TEX.Bloom,
        Color = ColorSequence.new(v2),
        Lifetime = NumberRange.new(0.12, 0.16),
        Transparency = Seq({
            { 0, 0.6 },
            { 1, 1 }
        })
    })
    local v12 = Emitter(p8.Att, With(flame(1), {
        Lifetime = NumberRange.new(0.3, 0.5),
        Rate = 26 * p8.Tier
    }))
    local v13 = Emitter(p8.Att, With(embers(), {
        Drag = 1.5,
        Lifetime = NumberRange.new(0.5, 0.9),
        Rate = 22 * p8.Tier
    }))

    p8.Emitters = { v11, v12, v13 }
    table.insert(p8.Sized, function(p9, p10) -- line: 175
        -- upvalues: v11 (copy), v12 (copy), v13 (copy), Seq (copy)
        local v15 = p10 * 2.6

        v11.Size = Seq({
            {
                0,
                p10 * 1.8
            },
            {
                1,
                p10 * 1.8
            }
        })
        v12.Size = Seq({
            {
                0,
                v15 * 0.5
            },
            {
                0.2,
                v15,
                v15 * 0.2
            },
            {
                1,
                v15 * 0.15
            }
        })
        v12.Speed = NumberRange.new(0, p9 * 2)
        v12.Acceleration = Vector3.new(0, p9 * 5, 0)
        v13.Size = Seq({
            {
                0,
                p10 * 0.4,
                p10 * 0.12
            },
            { 1, 0 }
        })
        v13.Speed = NumberRange.new(p9 * 2, p9 * 6)
        v13.Acceleration = Vector3.new(0, p9 * -22, 0)
    end)
end

function t1.Land(_, p12, p13) -- line: 187
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), Sprites (copy), cube (copy)
    local v18 = Kit.Host("AbilityBoil", CFrame.new(p13 - Vector3.new(0, 1, 0)), Vector3.new(2, 1, 2), 2.5, p12.Folder)

    Emitter(v18, With(Kit.Under(TEX.Bubble), {
        Drag = 3,
        Acceleration = Vector3.new(0, 14, 0),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Bottom,
        SpreadAngle = Vector2.new(24, 24),
        Lifetime = NumberRange.new(0.9, 1.5),
        Speed = NumberRange.new(10, 26),
        Size = Seq({
            { 0, 0.2 },
            { 0.3, 0.6, 0.25 },
            { 1, 0.25 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.1, 0.15 },
            { 0.7, 0.4 },
            { 1, 1 }
        })
    })):Emit(Amount(26, p12.Tier))
    Emitter(v18, With(Kit.Under(Sprites.SoftBall), {
        Drag = 2.5,
        EmissionDirection = Enum.NormalId.Bottom,
        SpreadAngle = Vector2.new(40, 40),
        Lifetime = NumberRange.new(0.7, 1),
        Speed = NumberRange.new(4, 9),
        Size = Seq({
            { 0, 1.5 },
            { 1, 4 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.15, 0.6 },
            { 1, 1 }
        })
    })):Emit(Amount(6, p12.Tier))

    for _ = 1, Amount(5, p12.Tier) do
        local v20 = cube(p12.Folder, p13 + Vector3.new(Roll(-0.6, 0.6), -0.3, Roll(-0.6, 0.6)), 0.6 * Roll(0.7, 1.3))
        local v23 = Vector3.new(Roll(-2, 2), -Roll(4, 8), Roll(-2, 2)) + p12.Dir * Roll(0, 2.5)
        local v24 = 0.9 * Roll(0.8, 1.25)

        Kit.Tween(v20, v24, {
            Position = v20.Position + v23,
            Orientation = v20.Orientation + Vector3.new(Roll(-200, 200), Roll(-200, 200), 0)
        })
        Kit.Tween(v20, v24, {
            Size = v20.Size * 0.3
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        Kit.Vanish(v20, v24 * 0.4, v24 * 0.6)
    end
end

local function seek(_, p15, p16, p17, p18) -- line: 220
    -- upvalues: Kit (copy), v1 (copy), cube (copy)
    Kit.Later(p18, p15.Alive, function() -- line: 221
        -- upvalues: p15 (copy), p16 (copy), p17 (copy), v1 (copy), cube (copy)
        if p16.Parent then
            local v27 = cube(p15.Folder, p17, 0.6)
            local v28 = v1:NextUnitVector() * 2
            local elapsed = os.clock()

            while p15.Alive() and v27.Parent and p16.Parent do
                local v30 = math.clamp((os.clock() - elapsed) / 0.4, 0, 1)
                local v31 = v30 * v30

                v27.Position = p17:Lerp(p16.Position, v31) + v28 * math.sin(v30 * 3.141592653589793)

                if v30 >= 1 then
                    break
                end

                task.wait()
            end

            v27:Destroy()
        end
    end)
end

function t1.Rarest(p19, p20, p21) -- line: 241
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), v1 (copy), cube (copy)
    local model = p21 and p21.model and p21.model.Parent and p21.model.PrimaryPart

    if not model then
        return
    end

    local BaitPosition = p20.Bait.Position
    local v34 = Amount(3, p20.Tier)

    for i = 1, v34 do
        Kit.Later((i - 1) * 0.07, p20.Alive, function() -- line: 221
            -- upvalues: p20 (copy), model (copy), BaitPosition (copy), v1 (copy), cube (copy)
            if model.Parent then
                local v35 = cube(p20.Folder, BaitPosition, 0.6)
                local v36 = v1:NextUnitVector() * 2
                local elapsed = os.clock()

                while p20.Alive() and v35.Parent and model.Parent do
                    local v38 = math.clamp((os.clock() - elapsed) / 0.4, 0, 1)
                    local v39 = v38 * v38

                    v35.Position = BaitPosition:Lerp(model.Position, v39) + v36 * math.sin(v38 * 3.141592653589793)

                    if v38 >= 1 then
                        break
                    end

                    task.wait()
                end

                v35:Destroy()
            end
        end)
    end

    Kit.Later(0.4 + (v34 - 1) * 0.07, p20.Alive, function() -- line: 251
        -- upvalues: p19 (copy), p20 (copy), model (copy), Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), v1 (copy), cube (copy)
        if model.Parent then
            local modelPosition = model.Position
            local _, v42 = Kit.Host("AbilityEmberPop", CFrame.new(modelPosition), Vector3.new(1, 1, 1), 1.5, p20.Folder)

            Emitter(v42, With(Kit.Under(TEX.Bubble), {
                Drag = 3,
                Acceleration = Vector3.new(0, 8, 0),
                Lifetime = NumberRange.new(0.5, 0.9),
                Speed = NumberRange.new(5, 12),
                Size = Seq({
                    { 0, 0.2 },
                    { 0.3, 0.55, 0.2 },
                    { 1, 0.2 }
                }),
                Transparency = Seq({
                    { 0, 0.15 },
                    { 0.7, 0.4 },
                    { 1, 1 }
                })
            })):Emit(Amount(9, p20.Tier))

            for _ = 1, 4 do
                local v43 = cube(p20.Folder, modelPosition, 0.6 * Roll(0.5, 0.9))

                Kit.Tween(v43, 0.45, {
                    Size = Vector3.new(0.05, 0.05, 0.05),
                    Position = modelPosition + v1:NextUnitVector() * Roll(1.5, 3)
                })
                Kit.Vanish(v43, 0.2, 0.25)
            end

            Kit.PlayAt(p19, "U10GenEmberBurst", modelPosition, 0.14, 1.1)
        end
    end)
end

function t1.Payoff(p22, p23) -- line: 274
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy)
    local v44 = p22.Cinematic.HangPoint or p23.Bait.Position

    Emitter(Kit.Host("AbilitySimmer", CFrame.new(v44), Vector3.new(2, 2, 2), 1.8, p23.Folder), With(Kit.Under(TEX.Bubble), {
        Drag = 2,
        Acceleration = Vector3.new(0, 12, 0),
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        Lifetime = NumberRange.new(0.6, 1),
        Speed = NumberRange.new(2, 6),
        Size = Seq({
            { 0, 0.15 },
            { 0.3, 0.45, 0.15 },
            { 1, 0.15 }
        }),
        Transparency = Seq({
            { 0, 0.15 },
            { 0.7, 0.4 },
            { 1, 1 }
        })
    })):Emit(Amount(12, p23.Tier))
end

function t1.Reveal(p24) -- line: 289
    -- upvalues: Kit (copy), Emitter (copy), With (copy), Amount (copy), flame (copy), embers (copy)
    local Flames = Kit.Block("Flames")

    Flames.Transparency = 1
    Flames.Size = Vector3.new(3.2, 0.3, 3.2)
    Flames.CFrame = CFrame.new(p24.Ground + Vector3.new(0, 0.4, 0))
    Flames.Parent = p24.Folder

    local v46 = Emitter(Flames, With(flame(3 * p24.Scale), {
        Acceleration = Vector3.new(0, 6, 0),
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(6, 6),
        Rate = 34 * p24.Tier,
        Lifetime = NumberRange.new(0.4, 0.7),
        Speed = NumberRange.new(4, 9)
    }))

    v46.Enabled = true
    v46:Emit(Amount(10, p24.Tier))
    Emitter(Flames, With(embers(), {
        Drag = 1.2,
        Acceleration = Vector3.new(0, 3, 0),
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(25, 25),
        Lifetime = NumberRange.new(0.8, 1.4),
        Speed = NumberRange.new(5, 13)
    })):Emit(Amount(22, p24.Tier))
    Kit.Later(p24.Short and 0.2 or 0.7, p24.Alive, function() -- line: 317
        -- upvalues: v46 (copy)
        v46.Enabled = false
    end)
end

return t1
