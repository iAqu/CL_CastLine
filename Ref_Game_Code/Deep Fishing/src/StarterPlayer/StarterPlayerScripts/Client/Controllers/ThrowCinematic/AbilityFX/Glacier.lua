-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Kit = require(script.Parent.Kit)
local Roll, Seq, Emitter, With = Kit.Roll, Kit.Seq, Kit.Emitter, Kit.With
local Amount, TEX, Sprites = Kit.Amount, Kit.TEX, Kit.Sprites
local v1 = Color3.fromRGB(150, 215, 255)
local v2 = Color3.fromRGB(225, 245, 255)
local v3 = Color3.fromRGB(95, 170, 240)
local v4 = Color3.fromRGB(235, 248, 255)
local t1 = {}

local function snow() -- line: 63
    -- upvalues: Seq (copy), TEX (copy), v4 (copy)
    return {
        Texture = TEX.Snowflake,
        Color = ColorSequence.new(v4),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-90, 90),
        Size = Seq({
            { 0, 0 },
            { 0.2, 0.34, 0.12 },
            { 1, 0.1 }
        }),
        Transparency = Seq({
            { 0, 0.1 },
            { 0.7, 0.3 },
            { 1, 1 }
        })
    }
end

local function shard(p1, p2, p3, p4, p5, p6, p7, p8) -- line: 74
    -- upvalues: Kit (copy), v1 (copy), v2 (copy), v3 (copy)
    local v5 = CFrame.new(p2) * p5
    local v6 = if math.random() < 0.35 then v2 elseif math.random() < 0.5 then v3 else v1
    local v7 = Kit.Chunk("Ice", Vector3.new(p4, 0.05, p4), v5, v6, p1)

    v7.Transparency = 1
    Kit.Later(p7, p8, function() -- line: 79
        -- upvalues: p3 (copy), p4 (copy), p6 (copy), v5 (copy), v7 (copy), Kit (copy)
        if v7.Parent then
            v7.Transparency = 0.15
            Kit.Tween(v7, p6, {
                Size = Vector3.new(p4, p3, p4),
                CFrame = v5 * CFrame.new(0, p3 * 0.5, 0)
            }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        end
    end)

    return v7
end

local function melt(p9, p10) -- line: 89
    -- upvalues: Kit (copy)
    if p9.Parent then
        local Size = p9.Size

        Kit.Tween(p9, p10, {
            Transparency = 1,
            Size = Vector3.new(Size.X * 0.4, Size.Y * 0.2, Size.Z * 0.4)
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    end
end

local function crystals(p11, p12, p13, p14, p15, p16, p17, p18, p19) -- line: 97
    -- upvalues: Roll (copy), shard (copy)
    local v11 = table.create(p13)
    local v12 = Roll(0, 6.283185307179586)

    for i = 1, p13 do
        local v13 = v12 + i / p13 * 3.141592653589793 * 2 + Roll(-0.35, 0.35)
        local v14 = Roll(p14, p15) * p18
        local v17 = Vector3.new(math.cos(v13), 0, (math.sin(v13)))
        local v18 = Roll(p16, p17) * p18
        local v19 = v18 * Roll(0.28, 0.42)
        local v20 = CFrame.lookAt(Vector3.new(0, 0, 0), v17) * CFrame.Angles(-Roll(0.1, 0.5), 0, Roll(-0.2, 0.2)) * CFrame.Angles(0, Roll(0, 1.5), 0)

        v11[i] = shard(p11, p12 + v17 * v14, v18, v19, v20, 0.45, (i - 1) * 0.18 * Roll(0.5, 1.5), p19)
    end

    return v11
end

function t1.Charge(p20, p21) -- line: 112
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), v1 (copy), v3 (copy), v4 (copy), snow (copy), crystals (copy)
    local _, v21 = Kit.Host("AbilityFrost", CFrame.new(p21.Ground + Vector3.new(0, 0.07, 0)), Vector3.new(1, 1, 1), nil, p21.Folder)

    Kit.Live(p21, Emitter(v21, With(Kit.Flat(TEX.Crack, ColorSequence.new(v1, v3)), {
        Rate = 0.7142857142857143,
        Lifetime = NumberRange.new(2.6),
        Size = Seq({
            { 0, 1.5 },
            { 0.5, 5.95 },
            { 1, 7 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.15, 0.65 },
            { 0.75, 0.75 },
            { 1, 1 }
        })
    }))):Emit(1)
    Kit.Live(p21, Emitter(v21, With(Kit.Flat(TEX.Glow, ColorSequence.new(v1)), {
        Rate = 0.7142857142857143,
        Lifetime = NumberRange.new(2.6),
        Size = Seq({
            { 0, 2 },
            { 0.5, 7 },
            { 1, 8.049999999999999 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.2, 0.85 },
            { 0.75, 0.9 },
            { 1, 1 }
        })
    }))):Emit(1)
    p21.Ice = crystals(p21.Folder, p21.Ground, Amount(8, p21.Tier), 1.6, 3.2, 1.2, 3.4, 1, p21.Alive)

    local v22 = p21.Line or p21.Root

    Kit.Live(p21, Emitter(v22, With(snow(), {
        Acceleration = Vector3.new(0, -9, 0),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Rate = 12 * p21.Tier,
        Lifetime = NumberRange.new(0.7, 1.2),
        Speed = NumberRange.new(0.5, 2)
    })))
    Kit.Live(p21, Emitter(v22, {
        LockedToPart = true,
        Texture = TEX.Soft,
        Color = ColorSequence.new(v4),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Rate = 6 * p21.Tier,
        Lifetime = NumberRange.new(0.5, 0.8),
        Size = Seq({
            { 0, 0.5 },
            { 1, 1.4 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.3, 0.8 },
            { 1, 1 }
        })
    }))
    Kit.PlayAt(p20, "IceLakeCrackA", p21.Ground, 0.16, 1.1)
end

function t1.Release(_, p23) -- line: 150
    -- upvalues: melt (copy)
    for _, v23 in ipairs(p23.Ice or {}) do
        melt(v23, 0.4)
    end
end

function t1.Flight(_, p25) -- line: 156
    -- upvalues: Seq (copy), Emitter (copy), With (copy), TEX (copy), v1 (copy), v4 (copy), snow (copy)
    local v24 = Emitter(p25.Att, {
        LockedToPart = true,
        ZOffset = -0.4,
        Rate = 10,
        Texture = TEX.Bloom,
        Color = ColorSequence.new(v1),
        Lifetime = NumberRange.new(0.12, 0.16),
        Transparency = Seq({
            { 0, 0.65 },
            { 1, 1 }
        })
    })
    local v25 = Emitter(p25.Att, With(snow(), {
        Drag = 1.5,
        Lifetime = NumberRange.new(0.6, 1),
        Rate = 20 * p25.Tier
    }))
    local v26 = Emitter(p25.Att, {
        Texture = TEX.Soft,
        Color = ColorSequence.new(v4),
        Lifetime = NumberRange.new(0.5, 0.8),
        Rate = 12 * p25.Tier,
        Transparency = Seq({
            { 0, 1 },
            { 0.2, 0.75 },
            { 1, 1 }
        })
    })

    p25.Emitters = { v24, v25, v26 }
    table.insert(p25.Sized, function(p26, p27) -- line: 179
        -- upvalues: v24 (copy), v25 (copy), v26 (copy), Seq (copy)
        v24.Size = Seq({
            {
                0,
                p27 * 1.6
            },
            {
                1,
                p27 * 1.6
            }
        })
        v25.Size = Seq({
            { 0, 0 },
            {
                0.2,
                p27 * 0.6,
                p27 * 0.2
            },
            {
                1,
                p27 * 0.15
            }
        })
        v25.Speed = NumberRange.new(p26 * 1, p26 * 4)
        v25.Acceleration = Vector3.new(0, p26 * -10, 0)
        v26.Size = Seq({
            {
                0,
                p27 * 0.8
            },
            {
                1,
                p27 * 2.2
            }
        })
    end)
end

function t1.Land(_, p29, p30) -- line: 188
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), Sprites (copy), v1 (copy), v2 (copy), melt (copy)
    local v29 = Amount(5, p29.Tier)

    for i = 1, v29 do
        local v30 = if v29 > 1 then (i - 1) / (v29 - 1) - 0.5 else 0
        local Unit = (Vector3.new(Roll(-0.25, 0.25), -1, Roll(-0.25, 0.25)) + p29.Dir * (v30 * 1.3)).Unit
        local v32 = Roll(5, 10)
        local v33 = 0.7 * Roll(0.7, 1.3)
        local v34 = p30 + p29.Dir * (v30 * 2)
        local v35 = CFrame.lookAt(v34, v34 + Unit) * CFrame.Angles(-1.5707963267948966, 0, 0)
        local v36 = Kit.Chunk("Icicle", Vector3.new(v33, 0.1, v33), v35, if i % 2 == 0 then v2 else v1, p29.Folder)

        v36.Transparency = 0.15
        Kit.Tween(v36, 0.32 * Roll(0.8, 1.3), {
            Size = Vector3.new(v33, v32, v33),
            CFrame = v35 * CFrame.new(0, v32 * 0.5, 0)
        }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        Kit.Later(0.32 + 0.5 * Roll(0.7, 1.3), p29.Alive, function() -- line: 200
            -- upvalues: v36 (copy), melt (copy)
            melt(v36, 0.5)
        end)
    end

    local v37 = Kit.Host("AbilityChill", CFrame.new(p30 - Vector3.new(0, 1.5, 0)), Vector3.new(3, 2, 3), 2.5, p29.Folder)

    Emitter(v37, With(Kit.Under(Sprites.SoftBall), {
        Drag = 2.5,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Bottom,
        SpreadAngle = Vector2.new(40, 40),
        Lifetime = NumberRange.new(0.8, 1.2),
        Speed = NumberRange.new(5, 11),
        Size = Seq({
            { 0, 1.5 },
            { 1, 4.5 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.15, 0.55 },
            { 1, 1 }
        })
    })):Emit(Amount(8, p29.Tier))
    Emitter(v37, With(Kit.Under(TEX.Snowflake), {
        Drag = 2.5,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Bottom,
        SpreadAngle = Vector2.new(45, 45),
        Lifetime = NumberRange.new(0.9, 1.5),
        Speed = NumberRange.new(8, 20),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-90, 90),
        Size = Seq({
            { 0, 0.2 },
            { 0.3, 0.6, 0.2 },
            { 1, 0.2 }
        }),
        Transparency = Seq({
            { 0, 0.1 },
            { 0.7, 0.35 },
            { 1, 1 }
        })
    })):Emit(Amount(18, p29.Tier))
end

function t1.Payoff(p31, p32) -- line: 231
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), v1 (copy), v2 (copy), melt (copy)
    local v38 = p31.Cinematic.HangPoint or p32.Bait.Position
    local v39 = Amount(7, p32.Tier)
    local v40 = table.create(v39)

    for i = 1, v39 do
        local v41 = i / v39 * 3.141592653589793 * 2 + Roll(-0.4, 0.4)
        local Unit = (p32.Dir * math.cos(v41) + Vector3.new(0, math.sin(v41), 0) + p32.Right * Roll(-0.4, 0.4)).Unit
        local v44 = 3 * Roll(0.6, 1.3)
        local v45 = v44 * Roll(0.26, 0.4)
        local v46 = CFrame.lookAt(v38, v38 + Unit) * CFrame.Angles(-1.5707963267948966, 0, 0)
        local v49 = Kit.Chunk("Ice", Vector3.new(v45, 0.05, v45), v46, if i % 3 == 0 then v2 else v1, p32.Folder)

        v49.Transparency = 1
        Kit.Later((i - 1) * 0.07 * Roll(0.6, 1.4), p32.Alive, function() -- line: 243
            -- upvalues: v44 (copy), v45 (copy), v46 (copy), v49 (copy), Kit (copy), Roll (copy)
            if v49.Parent then
                v49.Transparency = 0.15
                Kit.Tween(v49, 0.35 * Roll(0.8, 1.4), {
                    Size = Vector3.new(v45, v44, v45),
                    CFrame = v46 * CFrame.new(0, v44 * 0.5, 0)
                }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            end
        end)
        v40[i] = v49
    end

    Kit.Later(2, p32.Alive, function() -- line: 252
        -- upvalues: v40 (copy), melt (copy)
        for _, v51 in ipairs(v40) do
            melt(v51, 0.5)
        end
    end)

    local _, v52 = Kit.Host("AbilityFlurry", CFrame.new(v38), Vector3.new(1, 1, 1), 2.5, p32.Folder)

    Emitter(v52, With(Kit.Under(TEX.Snowflake), {
        Drag = 2.2,
        Lifetime = NumberRange.new(0.9, 1.6),
        Speed = NumberRange.new(6, 18),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-90, 90),
        Size = Seq({
            { 0, 0.2 },
            { 0.3, 0.7, 0.25 },
            { 1, 0.2 }
        }),
        Transparency = Seq({
            { 0, 0.1 },
            { 0.7, 0.35 },
            { 1, 1 }
        })
    })):Emit(Amount(22, p32.Tier))
end

function t1.Reveal(p33) -- line: 269
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), v1 (copy), v4 (copy), snow (copy), melt (copy), crystals (copy)
    local v53 = crystals(p33.Folder, p33.Ground, Amount(7, p33.Tier), 1.7, 3, 1.4, 3.6, p33.Scale, p33.Alive)

    Kit.Later(p33.Short and 0.35 or 1.35, p33.Alive, function() -- line: 271
        -- upvalues: v53 (copy), melt (copy)
        for _, v54 in ipairs(v53) do
            melt(v54, 0.4)
        end
    end)

    local _, v55 = Kit.Host("Flurry", CFrame.new(p33.Ground + Vector3.new(0, 0.3, 0)), Vector3.new(1, 1, 1), nil, p33.Folder)

    Emitter(v55, With(snow(), {
        Drag = 2,
        Acceleration = Vector3.new(0, -8, 0),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(60, 60),
        Lifetime = NumberRange.new(0.8, 1.4),
        Speed = NumberRange.new(6, 16)
    })):Emit(Amount(26, p33.Tier))
    Emitter(v55, With(Kit.Flat(TEX.Crack, ColorSequence.new(v4, v1)), {
        Lifetime = NumberRange.new(1.1),
        Size = Seq({
            { 0, 1.5 },
            { 0.4, 6 },
            { 1, 7 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.15, 0.2 },
            { 0.7, 0.4 },
            { 1, 1 }
        })
    })):Emit(1)
    p33.Play("CaveIceShatter", 0.12, 1.1)
end

return t1
