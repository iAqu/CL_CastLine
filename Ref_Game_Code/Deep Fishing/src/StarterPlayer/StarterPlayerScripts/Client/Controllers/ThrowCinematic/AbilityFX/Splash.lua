-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Kit = require(script.Parent.Kit)
local Roll, Seq, Emitter, With = Kit.Roll, Kit.Seq, Kit.Emitter, Kit.With
local Amount, TEX, Sprites = Kit.Amount, Kit.TEX, Kit.Sprites
local v1 = Color3.fromRGB(225, 245, 255)
local v2 = Color3.fromRGB(120, 200, 255)
local t1 = {
    0.22, 0.5
}

return {
    Charge = function(_, p2) -- Charge | line: 43
        -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), v1 (copy)
        local _, v3 = Kit.Host("AbilityRipple", CFrame.new(p2.Ground + Vector3.new(0, 0.08, 0)), Vector3.new(1, 1, 1), nil, p2.Folder)

        Kit.Live(p2, Emitter(v3, With(Kit.Ripple(v1), {
            Rate = 3,
            Lifetime = NumberRange.new(0.8),
            Size = Seq({
                { 0, 1 },
                { 1, 8 }
            }),
            Transparency = Seq({
                { 0, 1 },
                { 0.2, 0.1 },
                { 1, 1 }
            })
        }))):Emit(1)

        local AbilityCrown = Kit.Block("AbilityCrown")

        AbilityCrown.Transparency = 1
        AbilityCrown.Size = Vector3.new(4, 0.2, 4)
        AbilityCrown.CFrame = CFrame.new(p2.Ground + Vector3.new(0, 0.1, 0))
        AbilityCrown.Parent = p2.Folder
        Kit.Live(p2, Emitter(AbilityCrown, With(Kit.Drop(v1), {
            Acceleration = Vector3.new(0, -42, 0),
            Shape = Enum.ParticleEmitterShape.Cylinder,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(14, 14),
            Rate = 20 * p2.Tier,
            Lifetime = NumberRange.new(0.4, 0.6),
            Speed = NumberRange.new(7, 11),
            Size = Seq({
                { 0, 0.36, 0.1 },
                { 1, 0.14 }
            })
        })))
        Kit.Live(p2, Emitter(AbilityCrown, With(Kit.Sheet(v1), {
            Shape = Enum.ParticleEmitterShape.Cylinder,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(18, 18),
            Rate = 8 * p2.Tier,
            Lifetime = NumberRange.new(0.4, 0.6),
            Speed = NumberRange.new(8, 13),
            Size = Seq({
                { 0, 0.4 },
                { 0.3, 1.3, 0.3 },
                { 1, 0.5 }
            })
        })))
        Kit.Live(p2, Emitter(p2.Line or p2.Root, With(Kit.Drop(v1), {
            Acceleration = Vector3.new(0, -40, 0),
            Shape = Enum.ParticleEmitterShape.Box,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
            Rate = 8 * p2.Tier,
            Lifetime = NumberRange.new(0.35, 0.6),
            Speed = NumberRange.new(0.5, 2),
            Size = Seq({
                { 0, 0.3, 0.08 },
                { 1, 0.1 }
            })
        })))
    end,
    Release = function(_, p4) -- Release | line: 88
        -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), v1 (copy)
        local _, v4 = Kit.Host("AbilityKick", CFrame.new(p4.Ground + Vector3.new(0, 0.1, 0)), Vector3.new(1, 1, 1), nil, p4.Folder)

        Emitter(v4, With(Kit.Drop(v1), {
            Acceleration = Vector3.new(0, -42, 0),
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(35, 35),
            Lifetime = NumberRange.new(0.45, 0.65),
            Speed = NumberRange.new(8, 13),
            Size = Seq({
                { 0, 0.3, 0.1 },
                { 1, 0.14 }
            })
        })):Emit(Amount(12, p4.Tier))
        Emitter(v4, With(Kit.Sheet(v1), {
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(30, 30),
            Lifetime = NumberRange.new(0.4, 0.6),
            Speed = NumberRange.new(10, 15),
            Size = Seq({
                { 0, 0.4 },
                { 0.3, 1.3, 0.3 },
                { 1, 0.5 }
            })
        })):Emit(Amount(6, p4.Tier))
    end,
    Flight = function(_, p6) -- Flight | line: 107
        -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), v1 (copy)
        local v5 = Emitter(p6.Att, With(Kit.Drop(v1), {
            Lifetime = NumberRange.new(0.35, 0.6),
            Rate = 16 * p6.Tier
        }))
        local v6 = Emitter(p6.Att, With(Kit.Sheet(v1), {
            Lifetime = NumberRange.new(0.3, 0.5),
            Rate = 7 * p6.Tier
        }))

        p6.Emitters = { v5, v6 }
        table.insert(p6.Sized, function(p7, p8) -- line: 117
            -- upvalues: v5 (copy), v6 (copy), Seq (copy)
            v5.Size = Seq({
                {
                    0,
                    p8 * 0.3,
                    p8 * 0.1
                },
                {
                    1,
                    p8 * 0.1
                }
            })
            v5.Speed = NumberRange.new(p7 * 2, p7 * 6)
            v5.Acceleration = Vector3.new(0, p7 * -30, 0)
            v6.Size = Seq({
                {
                    0,
                    p8 * 0.3
                },
                {
                    0.4,
                    p8 * 0.9,
                    p8 * 0.3
                },
                {
                    1,
                    p8 * 0.4
                }
            })
            v6.Speed = NumberRange.new(p7 * 3, p7 * 7)
            v6.Acceleration = Vector3.new(0, p7 * -34, 0)
        end)
    end,
    Land = function(_, p10, p11) -- Land | line: 127
        -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy)
        local v10 = Kit.Host("AbilityStreams", CFrame.new(p11), Vector3.new(1, 1, 1), 2, p10.Folder)

        for i = 1, 5 do
            local v11 = ((i - 1) / 4 - 0.5) * 1.2217304763960306 + Roll(-0.08, 0.08)
            local Unit = (Vector3.new(0, -math.cos(v11), 0) + p10.Dir * math.sin(v11)).Unit
            local Attachment = Instance.new("Attachment")

            Attachment.Parent = v10
            Attachment.WorldCFrame = CFrame.lookAt(p11, p11 + Unit)

            local v13 = Emitter(Attachment, With(Kit.Under(TEX.Bubble), {
                Drag = 2.2,
                Acceleration = Vector3.new(0, 5, 0),
                EmissionDirection = Enum.NormalId.Front,
                SpreadAngle = Vector2.new(3, 3),
                Lifetime = NumberRange.new(0.7, 1.1),
                Speed = NumberRange.new(14, 30),
                Size = Seq({
                    { 0, 0.25 },
                    { 0.3, 0.55, 0.2 },
                    { 1, 0.2 }
                }),
                Transparency = Seq({
                    { 0, 1 },
                    { 0.1, 0.15 },
                    { 0.7, 0.4 },
                    { 1, 1 }
                })
            }))

            Kit.Later((i - 1) * 0.05 * Roll(0.6, 1.4), p10.Alive, function() -- line: 146
                -- upvalues: p10 (copy), v13 (copy), Amount (copy)
                v13:Emit(Amount(7, p10.Tier))
            end)
        end
    end,
    Payoff = function(p12, p13) -- Payoff | line: 152
        -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), Sprites (copy)
        local v14 = p12.Cinematic.HangPoint or p13.Bait.Position
        local _, v15 = Kit.Host("AbilityPops", CFrame.new(v14), Vector3.new(1, 1, 1), 1.9, p13.Folder)
        local v16 = Emitter(v15, With(Kit.Under(TEX.Bubble), {
            Drag = 3,
            Acceleration = Vector3.new(0, 6, 0),
            Lifetime = NumberRange.new(0.45, 0.75),
            Speed = NumberRange.new(3, 8),
            Size = Seq({
                { 0, 0.2 },
                { 0.3, 0.5, 0.2 },
                { 1, 0.15 }
            }),
            Transparency = Seq({
                { 0, 0.15 },
                { 0.7, 0.4 },
                { 1, 1 }
            })
        }))
        local v17 = Emitter(v15, With(Kit.Under(Sprites.Ripple), {
            Lifetime = NumberRange.new(0.4),
            Rotation = NumberRange.new(0, 360),
            Size = Seq({
                { 0, 0.4 },
                { 1, 2.2, 0.77 }
            }),
            Transparency = Seq({
                { 0, 0.2 },
                { 1, 1 }
            })
        }))
        local v18 = Roll(0, 6.283185307179586)

        for i = 1, 5 do
            local v19 = v18 + i / 5 * 3.141592653589793 * 2 + Roll(-0.4, 0.4)
            local v20 = Roll(1.5, 3)
            local v23 = p13.Dir * (math.cos(v19) * v20) + Vector3.new(0, math.sin(v19) * v20, 0)

            Kit.Later((i - 1) * 0.08, p13.Alive, function() -- line: 174
                -- upvalues: p13 (copy), v14 (copy), v15 (copy), v16 (copy), v17 (copy), v23 (copy), Amount (copy)
                v15.WorldPosition = v14 + v23
                v16:Emit(Amount(5, p13.Tier))
                v17:Emit(1)
            end)
        end
    end,
    Reveal = function(p14) -- Reveal | line: 182
        -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), v1 (copy), v2 (copy), t1 (copy)
        local _, v24 = Kit.Host("Crown", CFrame.new(p14.Ground + Vector3.new(0, 0.12, 0)), Vector3.new(1, 1, 1), nil, p14.Folder)

        Emitter(v24, With(Kit.Sheet(v1), {
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(34, 34),
            Lifetime = NumberRange.new(0.45, 0.7),
            Speed = NumberRange.new(13, 20),
            Size = Seq({
                { 0, 0.4 },
                { 0.3, 1.2, 0.3 },
                { 1, 0.5 }
            })
        })):Emit(Amount(12, p14.Tier))
        Emitter(v24, With(Kit.Drop(v2), {
            Acceleration = Vector3.new(0, -55, 0),
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(50, 50),
            Lifetime = NumberRange.new(0.45, 0.8),
            Speed = NumberRange.new(9, 18),
            Size = Seq({
                { 0, 0.26, 0.08 },
                { 1, 0.09 }
            })
        })):Emit(Amount(16, p14.Tier))

        local v25 = Emitter(v24, With(Kit.Ripple(v1), {
            Lifetime = NumberRange.new(0.6, 0.8),
            Size = Seq({
                { 0, 1 },
                { 1, 6, 1.5 }
            }),
            Transparency = Seq({
                { 0, 0.25 },
                { 1, 1 }
            })
        }))

        v25:Emit(1)

        if not p14.Short then
            for _, v26 in ipairs(t1) do
                Kit.Later(v26, p14.Alive, function() -- line: 207
                    -- upvalues: v25 (copy)
                    v25:Emit(1)
                end)
            end
        end
    end
}
