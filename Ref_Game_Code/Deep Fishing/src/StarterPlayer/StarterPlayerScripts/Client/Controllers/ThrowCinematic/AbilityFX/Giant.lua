-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local Kit = require(script.Parent.Kit)
local _, Seq, Emitter, With = Kit.Roll, Kit.Seq, Kit.Emitter, Kit.With
local Amount, TEX, Sprites = Kit.Amount, Kit.TEX, Kit.Sprites
local v1 = Color3.fromRGB(140, 230, 100)
local v2 = Color3.fromRGB(225, 255, 200)
local v3 = Color3.fromRGB(70, 190, 60)
local v4 = Color3.fromRGB(230, 220, 195)
local t1 = {
    14, 22
}
local t2 = {}

local function dust() -- line: 57
    -- upvalues: Seq (copy), Sprites (copy), v4 (copy)
    return {
        LightEmission = 0.3,
        LightInfluence = 0.7,
        Drag = 4,
        Texture = Sprites.SoftBall,
        Color = ColorSequence.new(v4),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(85, 85),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(5, 10),
        Size = Seq({
            { 0, 1 },
            { 1, 3.2 }
        }),
        Transparency = Seq({
            { 0, 0.3 },
            { 1, 1 }
        })
    }
end

local function backOut(p1) -- line: 73
    local v5 = p1 - 1

    return v5 * v5 * (v5 * 2.7 + 1.7) + 1
end

function t2.Charge(p2, p3) -- line: 78
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), dust (copy)
    local _, v6 = Kit.Host("AbilityThump", CFrame.new(p3.Ground + Vector3.new(0, 0.08, 0)), Vector3.new(1, 1, 1), nil, p3.Folder)
    local v7 = Emitter(v6, With(Kit.Flat(TEX.Ring, ColorSequence.new(v1, v3)), {
        LightEmission = 0,
        Lifetime = NumberRange.new(0.6),
        Size = Seq({
            { 0, 1.5 },
            { 0.5, 12.8 },
            { 1, 16 }
        }),
        Transparency = Seq({
            { 0, 0 },
            { 0.6, 0.3 },
            { 1, 1 }
        })
    }))
    local v8 = Emitter(v6, With(Kit.Flat(TEX.Glow, ColorSequence.new(v1, v3)), {
        LightEmission = 0.2,
        Lifetime = NumberRange.new(0.6),
        Size = Seq({
            { 0, 2 },
            { 0.4, 9 },
            { 1, 9.9 }
        }),
        Transparency = Seq({
            { 0, 0.35 },
            { 0.5, 0.6 },
            { 1, 1 }
        })
    }))
    local v9 = Emitter(v6, (dust()))
    local v10 = Emitter(v6, With(Kit.Drop(v4), {
        Acceleration = Vector3.new(0, -60, 0),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(50, 50),
        Lifetime = NumberRange.new(0.4, 0.6),
        Speed = NumberRange.new(8, 14),
        Size = Seq({
            { 0, 0.4, 0.12 },
            { 1, 0.25 }
        })
    }))

    task.spawn(function() -- line: 101
        -- upvalues: p3 (copy), v7 (copy), v8 (copy), v9 (copy), v10 (copy), Amount (copy)
        while p3.Alive() do
            v7:Emit(1)
            v8:Emit(1)
            v9:Emit(Amount(10, p3.Tier))
            v10:Emit(Amount(6, p3.Tier))
            task.wait(0.55)
        end
    end)

    local v11 = p3.Tip or p3.Root

    Kit.Live(p3, Emitter(v11, {
        LightEmission = 0.6,
        LockedToPart = true,
        Rate = 1.8,
        Texture = TEX.Bloom,
        Color = ColorSequence.new(v2, v1),
        Lifetime = NumberRange.new(0.55),
        Size = Seq({
            { 0, 0.6 },
            { 0.7, 5 },
            { 1, 5.5 }
        }),
        Transparency = Seq({
            { 0, 0.3 },
            { 0.6, 0.6 },
            { 1, 1 }
        })
    }))

    local AbilityGrowth = Kit.Block("AbilityGrowth")

    AbilityGrowth.Transparency = 1
    AbilityGrowth.Size = Vector3.new(4.8, 0.2, 4.8)
    AbilityGrowth.CFrame = CFrame.new(p3.Ground + Vector3.new(0, 0.2, 0))
    AbilityGrowth.Parent = p3.Folder
    Kit.Live(p3, Emitter(AbilityGrowth, {
        LightEmission = 0.25,
        Texture = TEX.Glow,
        Color = ColorSequence.new(v1, v3),
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(6, 6),
        Rate = 18 * p3.Tier,
        Lifetime = NumberRange.new(0.9, 1.3),
        Speed = NumberRange.new(4, 8),
        Size = Seq({
            { 0, 0.5 },
            { 0.8, 2.55, 0.5 },
            { 1, 3 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.2, 0.1 },
            { 0.8, 0.45 },
            { 1, 1 }
        })
    }))
    Kit.PlayAt(p2, "Growth", p3.Ground, 0.12, 1.2)
end

function t2.Flight(_, p5) -- line: 143
    -- upvalues: Seq (copy), Emitter (copy), TEX (copy), v1 (copy), v2 (copy)
    local v12 = Emitter(p5.Att, {
        LockedToPart = true,
        ZOffset = -0.4,
        Rate = 8,
        Texture = TEX.Bloom,
        Color = ColorSequence.new(v2, v1),
        Lifetime = NumberRange.new(0.3),
        Transparency = Seq({
            { 0, 0.55 },
            { 0.7, 0.8 },
            { 1, 1 }
        })
    })
    local v13 = Emitter(p5.Att, {
        Texture = TEX.Ring,
        Color = ColorSequence.new(v2, v1),
        Lifetime = NumberRange.new(0.5, 0.7),
        Rate = 5 * p5.Tier,
        Transparency = Seq({
            { 0, 0.35 },
            { 1, 1 }
        })
    })
    local v14 = Emitter(p5.Att, {
        Drag = 1,
        Texture = TEX.Soft,
        Color = ColorSequence.new(v1),
        Lifetime = NumberRange.new(0.6, 1),
        Rate = 7 * p5.Tier,
        Transparency = Seq({
            { 0, 0.5 },
            { 1, 1 }
        })
    })

    p5.Emitters = { v12, v13, v14 }
    table.insert(p5.Sized, function(p6, p7) -- line: 169
        -- upvalues: v12 (copy), v13 (copy), v14 (copy), Seq (copy)
        v12.Size = Seq({
            {
                0,
                p7 * 2.6 * 0.6
            },
            {
                0.7,
                p7 * 2.6
            },
            {
                1,
                p7 * 2.6 * 1.1
            }
        })
        v13.Size = Seq({
            {
                0,
                p7 * 0.8
            },
            {
                1,
                p7 * 3.4
            }
        })
        v14.Size = Seq({
            {
                0,
                p7 * 0.5
            },
            {
                1,
                p7 * 1.6
            }
        })
        v14.Speed = NumberRange.new(p6 * 1, p6 * 3)
    end)
end

function t2.Land(_, p9, p10) -- line: 177
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), Sprites (copy), v1 (copy), v2 (copy), t1 (copy)
    local v16, v17 = Kit.Host("AbilityWhump", CFrame.new(p10 - Vector3.new(0, 0.3, 0)), Vector3.new(3, 1, 3), 2.5, p9.Folder)

    for v18, v19 in ipairs(t1) do
        Kit.Later((v18 - 1) * 0.16, p9.Alive, function() -- line: 180
            -- upvalues: v17 (copy), v19 (copy), Kit (copy), Seq (copy), Emitter (copy), With (copy), Sprites (copy), v1 (copy), v2 (copy)
            Emitter(v17, With(Kit.Flat(Sprites.Ripple, ColorSequence.new(v2, v1)), {
                LightEmission = 0.25,
                LightInfluence = 0.3,
                EmissionDirection = Enum.NormalId.Bottom,
                Lifetime = NumberRange.new(0.8),
                Size = Seq({
                    { 0, 2 },
                    {
                        0.5,
                        v19 * 0.8
                    },
                    { 1, v19 }
                }),
                Transparency = Seq({
                    { 0, 0.2 },
                    { 1, 1 }
                })
            })):Emit(1)
        end)
    end

    Emitter(v16, With(Kit.Under(TEX.Bubble), {
        Drag = 2.6,
        Acceleration = Vector3.new(0, 6, 0),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Bottom,
        SpreadAngle = Vector2.new(60, 60),
        Lifetime = NumberRange.new(1, 1.7),
        Speed = NumberRange.new(8, 22),
        Size = Seq({
            { 0, 0.4 },
            { 0.3, 1.2, 0.5 },
            { 1, 0.5 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.1, 0.15 },
            { 0.7, 0.4 },
            { 1, 1 }
        })
    })):Emit(Amount(24, p9.Tier))
end

function t2.Payoff(p11, p12) -- line: 205
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), Sprites (copy), v1 (copy)
    local v20 = p11.Cinematic.HangPoint or p12.Bait.Position
    local v21 = Kit.NearFish(p11, v20, Amount(6, p12.Tier))

    if #v21 == 0 then
        return
    end

    local _, v22 = Kit.Host("AbilitySwell", CFrame.new(v20), Vector3.new(1, 1, 1), #v21 * 0.1 + 2, p12.Folder)
    local v23 = Emitter(v22, With(Kit.Under(TEX.Bubble), {
        Drag = 2.5,
        Acceleration = Vector3.new(0, 6, 0),
        Lifetime = NumberRange.new(0.6, 1),
        Speed = NumberRange.new(3, 8),
        Size = Seq({
            { 0, 0.3 },
            { 0.3, 0.8, 0.3 },
            { 1, 0.3 }
        }),
        Transparency = Seq({
            { 0, 0.15 },
            { 0.7, 0.4 },
            { 1, 1 }
        })
    }))

    for v24, v25 in ipairs(v21) do
        Kit.Later((v24 - 1) * 0.1, p12.Alive, function() -- line: 221
            -- upvalues: v22 (copy), v23 (copy), v25 (copy), Kit (copy), Seq (copy), Emitter (copy), With (copy), Sprites (copy), v1 (copy)
            local Part = v25.Part

            if Part.Parent then
                local v27 = math.clamp(math.max(Part.Size.X, Part.Size.Y, Part.Size.Z), 2, 10)

                v22.WorldPosition = Part.Position
                Emitter(v22, With(Kit.Under(Sprites.Ripple, v1), {
                    Lifetime = NumberRange.new(0.7),
                    Rotation = NumberRange.new(0, 360),
                    Size = Seq({
                        {
                            0,
                            v27 * 0.7
                        },
                        {
                            0.4,
                            v27 * 1.9
                        },
                        {
                            1,
                            v27 * 2.3
                        }
                    }),
                    Transparency = Seq({
                        { 0, 0.15 },
                        { 0.5, 0.45 },
                        { 1, 1 }
                    })
                })):Emit(1)
                v23:Emit(4)
            end
        end)
    end
end

function t2.Reveal(p13) -- line: 239
    -- upvalues: RunService (copy), Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), v1 (copy), v3 (copy), dust (copy)
    local Avatar = p13.Avatar
    local Model = Avatar.Model
    local v28 = Avatar.Pivot.Position.Y - p13.Ground.Y
    local v29 = if p13.Short then 0.18 else 0.3
    local v30 = if p13.Short then 0 else 0.25
    local elapsed = os.clock()

    p13.Swollen = true

    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 248
        -- upvalues: p13 (copy), Avatar (copy), Model (copy), v28 (copy), elapsed (copy), connection (ref), v30 (copy), v29 (copy)
        if not p13.Alive() or not Model.Parent then
            connection:Disconnect()

            return
        end

        local v31 = os.clock() - elapsed
        local v32

        if v31 < 0.3 then
            local v33 = v31 / 0.3 - 1

            v32 = v29 * (v33 * v33 * (v33 * 2.7 + 1.7) + 1)
        elseif v31 < v30 + 0.3 then
            v32 = v29
        else
            local v35 = math.clamp((v31 - 0.3 - v30) / 0.4, 0, 1)

            v32 = v29 * (1 - v35) * (1 - v35) * math.cos(v35 * 3.141592653589793 * 1.5)
        end

        local v38 = 1 + v32

        Model:ScaleTo(v38)
        Model:PivotTo(Avatar.Pivot + Vector3.new(0, v28 * (v38 - 1), 0))

        if v30 + 0.3 + 0.4 <= v31 then
            connection:Disconnect()
            Model:ScaleTo(1)
            Model:PivotTo(Avatar.Pivot)
            p13.Swollen = false
        end
    end)

    local _, v40 = Kit.Host("Thump", CFrame.new(p13.Ground + Vector3.new(0, 0.12, 0)), Vector3.new(1, 1, 1), nil, p13.Folder)
    local v41 = Emitter(v40, With(Kit.Flat(TEX.Ring, ColorSequence.new(v1, v3)), {
        LightEmission = 0.5,
        Lifetime = NumberRange.new(0.7),
        Size = Seq({
            { 0, 1.5 },
            {
                0.5,
                9.600000000000001 * p13.Scale
            },
            {
                1,
                12 * p13.Scale
            }
        }),
        Transparency = Seq({
            { 0, 0.1 },
            { 0.6, 0.4 },
            { 1, 1 }
        })
    }))

    v41:Emit(1)
    Kit.Later(v30 + 0.3, p13.Alive, function() -- line: 281
        -- upvalues: v41 (copy)
        v41:Emit(1)
    end)
    Emitter(v40, (dust())):Emit(Amount(10, p13.Tier))

    local Growth = Kit.Block("Growth")

    Growth.Transparency = 1
    Growth.Size = Vector3.new(4.4, 0.2, 4.4)
    Growth.CFrame = CFrame.new(p13.Ground + Vector3.new(0, 0.3, 0))
    Growth.Parent = p13.Folder
    Emitter(Growth, {
        LightEmission = 0.5,
        Drag = 1,
        Texture = TEX.Glow,
        Color = ColorSequence.new(v1, v3),
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(8, 8),
        Lifetime = NumberRange.new(0.9, 1.4),
        Speed = NumberRange.new(4, 9),
        Size = Seq({
            { 0, 0.4 },
            { 0.8, 2.0999999999999996, 0.4 },
            { 1, 2.55 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.2, 0.15 },
            { 0.8, 0.5 },
            { 1, 1 }
        })
    }):Emit(Amount(14, p13.Tier))
    p13.Play("Growth", 0.12, 1.2)
end

return t2
