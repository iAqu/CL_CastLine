-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Kit = require(script.Parent.Kit)
local _, Seq, Emitter, With = Kit.Roll, Kit.Seq, Kit.Emitter, Kit.With
local Amount, TEX, Sprites = Kit.Amount, Kit.TEX, Kit.Sprites
local v1 = Color3.fromRGB(205, 160, 255)
local v2 = Color3.fromRGB(255, 240, 255)
local v3 = Color3.fromRGB(14, 8, 26)
local v4 = Color3.fromRGB(40, 22, 66)
local v5 = Color3.fromRGB(255, 252, 235)
local t1 = {}

local function shade() -- line: 60
    -- upvalues: Sprites (copy), v3 (copy)
    return {
        LightEmission = 0,
        LightInfluence = 0,
        Texture = Sprites.SoftBall,
        Color = ColorSequence.new(v3)
    }
end

local function motes() -- line: 69
    -- upvalues: Seq (copy), Sprites (copy), v4 (copy)
    return {
        LightEmission = 0,
        LightInfluence = 0.2,
        Texture = Sprites.SoftBall,
        Color = ColorSequence.new(v4),
        Size = Seq({
            { 0, 0 },
            { 0.2, 0.32, 0.1 },
            { 1, 0.1 }
        }),
        Transparency = Seq({
            { 0, 0.2 },
            { 0.7, 0.4 },
            { 1, 1 }
        })
    }
end

local function corona(p1, p2) -- line: 80
    -- upvalues: Seq (copy), TEX (copy), v1 (copy), v2 (copy)
    return {
        LockedToPart = true,
        Texture = TEX.Corona,
        Color = ColorSequence.new(v2, v1),
        Lifetime = NumberRange.new(p2),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(8, 16),
        Size = Seq({
            {
                0,
                p1 * 0.8
            },
            { 0.5, p1 },
            {
                1,
                p1 * 0.9
            }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.25, 0.4 },
            { 0.75, 0.4 },
            { 1, 1 }
        })
    }
end

function t1.Charge(p3, p4) -- line: 93
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), TEX (copy), Sprites (copy), v1 (copy), v2 (copy), v3 (copy), motes (copy), corona (copy)
    local v6 = p4.Root.Position + Vector3.new(0, 6, 0)
    local v7, v8 = Kit.Host("AbilityEclipse", CFrame.new(v6), Vector3.new(1, 1, 1), nil, p4.Folder)

    Kit.Live(p4, Emitter(v8, With(corona(5, 1), {
        Rate = 2
    }))):Emit(1)

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = v7
    Attachment.WorldPosition = v6 + workspace.CurrentCamera.CFrame.RightVector * 4.5
    Kit.Live(p4, Emitter(Attachment, With({
        LightEmission = 0,
        LightInfluence = 0,
        Texture = Sprites.SoftBall,
        Color = ColorSequence.new(v3)
    }, {
        LockedToPart = true,
        ZOffset = 0.6,
        Rate = 2,
        Lifetime = NumberRange.new(1),
        Size = Seq({
            { 0, 3.3 },
            { 1, 3.3 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.25, 0 },
            { 0.75, 0 },
            { 1, 1 }
        })
    }))):Emit(1)
    Kit.Tween(Attachment, 1.1, {
        Position = Vector3.new(0, 0, 0)
    }, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
    Kit.Later(1.1, p4.Alive, function() -- line: 112
        -- upvalues: p4 (copy), v8 (copy), Kit (copy), Seq (copy), Emitter (copy), TEX (copy), v1 (copy), v2 (copy)
        Kit.Live(p4, Emitter(v8, {
            LockedToPart = true,
            ZOffset = -0.5,
            Texture = TEX.Bloom,
            Color = ColorSequence.new(v2, v1),
            Lifetime = NumberRange.new(0.9),
            Size = Seq({
                { 0, 4 },
                { 0.3, 8 },
                { 1, 9.2 }
            }),
            Transparency = Seq({
                { 0, 1 },
                { 0.2, 0.55 },
                { 1, 1 }
            })
        })):Emit(1)
    end)

    local _, v9 = Kit.Host("AbilityShadow", CFrame.new(p4.Ground + Vector3.new(0, 0.07, 0)), Vector3.new(1, 1, 1), nil, p4.Folder)

    Kit.Live(p4, Emitter(v9, With(Kit.Flat(Sprites.SoftBall, ColorSequence.new(v3)), {
        LightEmission = 0,
        LightInfluence = 0,
        Rate = 2,
        Lifetime = NumberRange.new(1.2),
        Size = Seq({
            { 0, 4.5 },
            { 0.5, 9 },
            { 1, 9 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.4, 0.62 },
            { 0.7, 0.62 },
            { 1, 1 }
        })
    }))):Emit(1)

    local AbilityDusk = Kit.Block("AbilityDusk")

    AbilityDusk.Transparency = 1
    AbilityDusk.Size = Vector3.new(7, 0.2, 7)
    AbilityDusk.CFrame = CFrame.new(p4.Ground + Vector3.new(0, 0.2, 0))
    AbilityDusk.Parent = p4.Folder
    Kit.Live(p4, Emitter(AbilityDusk, With(motes(), {
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(8, 8),
        Rate = 10 * p4.Tier,
        Lifetime = NumberRange.new(0.9, 1.5),
        Speed = NumberRange.new(2, 5)
    })))
    Kit.PlayAt(p3, "U9GenMysterySting", p4.Ground, 0.14, 1)
end

function t1.Release(_, p6) -- line: 149
    for _, v10 in ipairs(p6.Live) do
        v10.TimeScale = 3
    end
end

function t1.Flight(_, p8) -- line: 155
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Sprites (copy), v1 (copy), v2 (copy), v3 (copy), motes (copy), corona (copy)
    local v11 = Emitter(p8.Att, With(corona(1, 0.3), {
        ZOffset = -0.3,
        Rate = 7
    }))
    local v12 = Emitter(p8.Att, With({
        LightEmission = 0,
        LightInfluence = 0,
        Texture = Sprites.SoftBall,
        Color = ColorSequence.new(v3)
    }, {
        LockedToPart = true,
        ZOffset = 0.5,
        Rate = 7,
        Lifetime = NumberRange.new(0.3),
        Transparency = Seq({
            { 0, 1 },
            { 0.3, 0 },
            { 0.7, 0 },
            { 1, 1 }
        })
    }))
    local v13 = Emitter(p8.Att, With(motes(), {
        Drag = 1.5,
        Lifetime = NumberRange.new(0.6, 1),
        Rate = 16 * p8.Tier
    }))
    local v14 = Emitter(p8.Att, With(Kit.Spark(v2, v1), {
        Drag = 1.5,
        Lifetime = NumberRange.new(0.4, 0.7),
        Rate = 10 * p8.Tier
    }))

    p8.Emitters = { v11, v12, v13, v14 }
    table.insert(p8.Sized, function(p9, p10) -- line: 178
        -- upvalues: v11 (copy), v12 (copy), v13 (copy), v14 (copy), Seq (copy)
        local v16 = p10 * 2.8

        v11.Size = Seq({
            {
                0,
                v16 * 0.85
            },
            { 0.5, v16 },
            {
                1,
                v16 * 0.9
            }
        })
        v12.Size = Seq({
            {
                0,
                p10 * 1.5
            },
            {
                1,
                p10 * 1.5
            }
        })
        v13.Size = Seq({
            { 0, 0 },
            {
                0.2,
                p10 * 0.5,
                p10 * 0.15
            },
            {
                1,
                p10 * 0.15
            }
        })
        v13.Speed = NumberRange.new(p9 * 1, p9 * 4)
        v14.Size = Seq({
            {
                0,
                p10 * 0.3,
                p10 * 0.1
            },
            { 1, 0 }
        })
        v14.Speed = NumberRange.new(p9 * 2, p9 * 6)
    end)
end

function t1.Land(_, p12, p13) -- line: 189
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), Sprites (copy), v3 (copy), v4 (copy)
    local v17, v18 = Kit.Host("AbilityDusk", CFrame.new(p13 - Vector3.new(0, 0.3, 0)), Vector3.new(3, 1, 3), 3, p12.Folder)

    Emitter(v18, With(Kit.Flat(Sprites.Ripple, ColorSequence.new(v4)), {
        LightEmission = 0,
        LightInfluence = 0.2,
        EmissionDirection = Enum.NormalId.Bottom,
        Lifetime = NumberRange.new(0.9),
        Size = Seq({
            { 0, 2 },
            { 0.5, 12.8 },
            { 1, 16 }
        }),
        Transparency = Seq({
            { 0, 0.15 },
            { 1, 1 }
        })
    })):Emit(1)
    Emitter(v17, With({
        LightEmission = 0,
        LightInfluence = 0,
        Texture = Sprites.SoftBall,
        Color = ColorSequence.new(v3)
    }, {
        Drag = 2,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Bottom,
        SpreadAngle = Vector2.new(35, 35),
        Lifetime = NumberRange.new(1.1, 1.6),
        Speed = NumberRange.new(6, 14),
        Size = Seq({
            { 0, 1.5 },
            { 1, 5 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.15, 0.5 },
            { 1, 1 }
        })
    })):Emit(Amount(7, p12.Tier))
end

function t1.Payoff(p14, p15) -- line: 212
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), Sprites (copy), v3 (copy), v5 (copy)
    local v19 = p14.Cinematic.HangPoint or p15.Bait.Position
    local v20, v21 = Kit.Host("AbilityUmbra", CFrame.new(v19), Vector3.new(5, 5, 5), 3, p15.Folder)

    Emitter(v21, With({
        LightEmission = 0,
        LightInfluence = 0,
        Texture = Sprites.SoftBall,
        Color = ColorSequence.new(v3)
    }, {
        ZOffset = -1,
        Lifetime = NumberRange.new(1.8),
        Size = Seq({
            { 0, 3.3 },
            { 0.3, 11 },
            { 1, 12.100000000000001 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.25, 0.45 },
            { 0.6, 0.55 },
            { 1, 1 }
        })
    })):Emit(1)
    Emitter(v20, With({
        LightEmission = 0,
        LightInfluence = 0,
        Texture = Sprites.SoftBall,
        Color = ColorSequence.new(v3)
    }, {
        Drag = 1.5,
        ZOffset = -0.5,
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Lifetime = NumberRange.new(1, 1.6),
        Speed = NumberRange.new(1, 4),
        Size = Seq({
            { 0, 2 },
            { 1, 6 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.2, 0.5 },
            { 1, 1 }
        })
    })):Emit(Amount(8, p15.Tier))
    Kit.Later(0.55, p15.Alive, function() -- line: 231
        -- upvalues: p15 (copy), v21 (copy), Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), Sprites (copy), v5 (copy)
        if v21.Parent then
            Emitter(v21, {
                LockedToPart = true,
                ZOffset = 0.5,
                Texture = TEX.Glint,
                Color = ColorSequence.new(v5),
                Lifetime = NumberRange.new(1.05),
                Rotation = NumberRange.new(-20, 20),
                RotSpeed = NumberRange.new(30, 50),
                Size = Seq({
                    { 0, 0 },
                    { 0.2857142857142857, 3.5999999999999996 },
                    { 0.45714285714285713, 3 },
                    { 0.7142857142857143, 3 },
                    { 1, 0 }
                }),
                Transparency = Seq({
                    { 0, 0.2 },
                    { 0.7142857142857143, 0.2 },
                    { 1, 1 }
                })
            }):Emit(1)
            Kit.Later(0.75, p15.Alive, function() -- line: 248
                -- upvalues: p15 (copy), v21 (copy), Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), Sprites (copy)
                if v21.Parent then
                    Emitter(v21, With(Kit.Under(Sprites.Ripple), {
                        Lifetime = NumberRange.new(0.5),
                        Rotation = NumberRange.new(0, 360),
                        Size = Seq({
                            { 0, 1 },
                            { 1, 6 }
                        }),
                        Transparency = Seq({
                            { 0, 0.15 },
                            { 1, 1 }
                        })
                    })):Emit(1)
                    Emitter(v21, With(Kit.Under(TEX.Bubble), {
                        Drag = 3,
                        Acceleration = Vector3.new(0, 6, 0),
                        Lifetime = NumberRange.new(0.6, 1),
                        Speed = NumberRange.new(5, 12),
                        Size = Seq({
                            { 0, 0.2 },
                            { 0.3, 0.5, 0.2 },
                            { 1, 0.2 }
                        }),
                        Transparency = Seq({
                            { 0, 0.15 },
                            { 0.7, 0.4 },
                            { 1, 1 }
                        })
                    })):Emit(Amount(8, p15.Tier))
                end
            end)
        end
    end)
end

function t1.Reveal(p16) -- line: 270
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), Sprites (copy), v1 (copy), v2 (copy), v3 (copy), corona (copy)
    local v22 = if p16.Short then 0.4 else 1.1
    local v23 = p16.Origin + Vector3.new(0, 1.6, 0) + p16.Back * 2.5
    local v24, v25 = Kit.Host("Eclipse", CFrame.new(v23), Vector3.new(1, 1, 1), nil, p16.Folder)

    Emitter(v25, (corona(8 * p16.Scale, v22 + 0.7))):Emit(1)

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = v24
    Attachment.WorldPosition = v23 + p16.Right * 6.760000000000001
    Emitter(Attachment, With({
        LightEmission = 0,
        LightInfluence = 0,
        Texture = Sprites.SoftBall,
        Color = ColorSequence.new(v3)
    }, {
        LockedToPart = true,
        ZOffset = 0.6,
        Lifetime = NumberRange.new(v22 + 0.7),
        Size = Seq({
            {
                0,
                5.2 * p16.Scale
            },
            {
                1,
                5.2 * p16.Scale
            }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.2, 0 },
            { 0.8, 0 },
            { 1, 1 }
        })
    })):Emit(1)
    Kit.Tween(Attachment, math.min(1.1, v22 * 0.7), {
        Position = Vector3.new(0, 0, 0)
    }, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

    local Dusk = Kit.Block("Dusk")

    Dusk.Transparency = 1
    Dusk.Size = Vector3.new(7, 0.2, 5)
    Dusk.CFrame = CFrame.new(p16.Ground + Vector3.new(0, 0.3, 0))
    Dusk.Parent = p16.Folder
    Emitter(Dusk, With(Kit.Spark(v2, v1), {
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(6, 6),
        Lifetime = NumberRange.new(1, 1.6),
        Speed = NumberRange.new(2, 6),
        Size = Seq({
            { 0, 0 },
            { 0.2, 0.26, 0.1 },
            { 1, 0 }
        })
    })):Emit(Amount(16, p16.Tier))

    if not p16.Short then
        p16.Dim(0.25, 0.3)
        Kit.Later(v22, p16.Alive, function() -- line: 302
            -- upvalues: p16 (copy)
            p16.Undim(0.6)
        end)
    end

    p16.Play("U9GenMysterySting", 0.14, 1)
end

return t1
