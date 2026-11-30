-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local Kit = require(script.Parent.Kit)
local Roll, Seq, Emitter, With = Kit.Roll, Kit.Seq, Kit.Emitter, Kit.With
local Amount, TEX, Sprites = Kit.Amount, Kit.TEX, Kit.Sprites
local v1 = Color3.fromRGB(255, 225, 150)
local v2 = Color3.fromRGB(255, 252, 240)
local t1 = {
    Color3.fromRGB(120, 200, 255),
    Color3.fromRGB(255, 150, 40),
    Color3.fromRGB(190, 235, 255),
    Color3.fromRGB(255, 236, 130),
    Color3.fromRGB(140, 230, 100),
    Color3.fromRGB(190, 130, 255)
}
local t2 = {}

local function ribbon(p1, p2, p3, p4, p5) -- line: 87
    -- upvalues: Kit (copy), Seq (copy), v2 (copy)
    local Ribbon = Kit.Block("Ribbon")

    Ribbon.Transparency = 1
    Ribbon.Size = Vector3.new(0.2, 0.2, 0.2)
    Ribbon.CFrame = CFrame.new(p5)
    Ribbon.Parent = p1

    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, p3 * 0.5, 0)
    Attachment.Parent = Ribbon

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, -p3 * 0.5, 0)
    Attachment2.Parent = Ribbon

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.FaceCamera = true
    Trail.Enabled = false
    Trail.Lifetime = p4
    Trail.LightEmission = 0.5
    Trail.LightInfluence = 0
    Trail.Color = ColorSequence.new(v2:Lerp(p2, 0.85), p2)
    Trail.Transparency = Seq({
        { 0, 0.1 },
        { 1, 1 }
    })
    Trail.WidthScale = Seq({
        { 0, 1 },
        { 1, 0.15 }
    })
    Trail.Parent = Ribbon

    return {
        Part = Ribbon,
        Top = Attachment,
        Bottom = Attachment2,
        Trail = Trail
    }
end

local function ribbons(p6, p7, p8, p9) -- line: 114
    -- upvalues: t1 (copy), ribbon (copy)
    local v5 = table.create(#t1)
    local v6 = table.create(#t1)

    for v7, v8 in ipairs(t1) do
        v5[v7] = ribbon(p6, v8, p7, p8, p9)
        v6[v7] = v5[v7].Part
    end

    return v5, v6
end

local function fade(p10) -- line: 124
    for _, v9 in ipairs(p10) do
        v9.Trail.Enabled = false
    end
end

local function show(p11) -- line: 130
    for _, v10 in ipairs(p11) do
        v10.Trail.Enabled = true
    end
end

local function glints() -- line: 136
    -- upvalues: Seq (copy), TEX (copy), v1 (copy), v2 (copy)
    return {
        Texture = TEX.Glint,
        Color = ColorSequence.new(v2, v1),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-80, 80),
        Size = Seq({
            { 0, 0 },
            { 0.3, 0.6, 0.25 },
            { 1, 0 }
        })
    }
end

local function sky(p12, p13, p14, p15, p16, p17) -- line: 146
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), TEX (copy), v1 (copy), v2 (copy), glints (copy)
    local v11 = p13[1]
    local Sky = Kit.Block("Sky")

    Sky.Transparency = 1
    Sky.Size = Vector3.new(0.2, 0.2, 0.2)
    Sky.CFrame = CFrame.new(v11)
    Sky.Parent = p12

    local v12 = table.create(#p13)

    for v13, v14 in ipairs(p13) do
        local Attachment = Instance.new("Attachment")

        Attachment.Position = v14 - v11
        Attachment.Parent = Sky
        v12[v13] = Attachment
    end

    for v15, v16 in ipairs(v12) do
        local v17 = (v15 - 1) * 0.16
        local v18 = p14 - v17 + 0.5

        Kit.Later(v17, p15, function() -- line: 163
            -- upvalues: p15 (copy), p16 (copy), p17 (copy), Sky (copy), v12 (copy), v15 (copy), v18 (copy), v16 (copy), Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), TEX (copy), v1 (copy), v2 (copy), glints (copy)
            if Sky.Parent then
                local v19 = p16 * Roll(0.7, 1.25)
                local v21 = math.min(0.25 / v18, 0.3)
                local v23 = 1 - math.min(0.5 / v18, 0.4)

                Emitter(v16, With(glints(), {
                    LockedToPart = true,
                    Lifetime = NumberRange.new(v18),
                    RotSpeed = NumberRange.new(-25, 25),
                    Size = Seq({
                        { 0, 0 },
                        {
                            v21,
                            v19 * 1.3
                        },
                        {
                            v21 * 2,
                            v19
                        },
                        { v23, v19 },
                        { 1, 0 }
                    })
                })):Emit(1)
                Emitter(v16, {
                    LockedToPart = true,
                    ZOffset = -0.3,
                    Texture = TEX.Bloom,
                    Color = ColorSequence.new(v1),
                    Lifetime = NumberRange.new(v18),
                    Size = Seq({
                        { 0, 0 },
                        {
                            v21,
                            v19 * 2
                        },
                        {
                            v23,
                            v19 * 2
                        },
                        { 1, 0 }
                    }),
                    Transparency = Seq({
                        { 0, 1 },
                        { v21, 0.6 },
                        { v23, 0.7 },
                        { 1, 1 }
                    })
                }):Emit(1)

                local v24 = v12[v15 + 1]

                if not v24 then
                    return
                end

                local Attachment = Instance.new("Attachment")

                Attachment.Position = v16.Position
                Attachment.Parent = Sky

                local Beam = Instance.new("Beam")

                Beam.Attachment0 = v16
                Beam.Attachment1 = Attachment
                Beam.FaceCamera = true
                Beam.Segments = 1
                Beam.LightEmission = 1
                Beam.LightInfluence = 0
                Beam.Width0 = p17
                Beam.Width1 = p17
                Beam.Color = ColorSequence.new(v2, v1)
                Beam.Transparency = NumberSequence.new(0.2)
                Beam.Parent = Sky
                Kit.Tween(Attachment, 0.16, {
                    Position = v24.Position
                }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                Kit.Later(v18 - 0.5, p15, function() -- line: 205
                    -- upvalues: Beam (copy), Kit (copy)
                    if Beam.Parent then
                        Kit.Tween(Beam, 0.5, {
                            Width0 = 0,
                            Width1 = 0
                        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                    end
                end)
            end
        end)
    end
end

function t2.Charge(p18, p19) -- line: 214
    -- upvalues: RunService (copy), Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), TEX (copy), v1 (copy), v2 (copy), ribbons (copy), glints (copy)
    local v25, v26 = ribbons(p19.Folder, 0.6, 0.7, p19.Ground)
    local v27 = table.create(#v26)
    local elapsed = os.clock()
    local v28 = Roll(0, 6.283185307179586)
    local v29 = false
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 221
        -- upvalues: p19 (copy), v25 (copy), v26 (copy), v27 (copy), elapsed (copy), v28 (copy), v29 (ref), connection (ref)
        if p19.Alive() and p19.Root.Parent and p19.Folder.Parent then
            local v30 = os.clock() - elapsed
            local v32 = math.min(v30 / 0.5, 1)
            local v33 = Vector3.new(p19.Root.Position.X, p19.Ground.Y, p19.Root.Position.Z)

            for i = 1, #v26 do
                local v34 = (i - 1) / #v26 * 3.141592653589793 * 2
                local v35 = v28 + v34 + v30 * 3.4
                local v37 = math.sin(v30 * 1.7 + v34 * 2) * 2.2 + 3.2

                v27[i] = CFrame.new(v33 + Vector3.new(math.cos(v35) * 2.6 * v32, v37 * v32, math.sin(v35) * 2.6 * v32))
            end

            workspace:BulkMoveTo(v26, v27, Enum.BulkMoveMode.FireCFrameChanged)

            if not v29 then
                v29 = true

                for _, v41 in ipairs(v25) do
                    v41.Trail.Enabled = true
                end
            end
        else
            connection:Disconnect()

            for _, v42 in ipairs(v25) do
                v42.Trail.Enabled = false
            end
        end
    end)

    local _, v43 = Kit.Host("AbilitySigil", CFrame.new(p19.Ground + Vector3.new(0, 0.08, 0)), Vector3.new(1, 1, 1), nil, p19.Folder)
    local AbilityStars = Kit.Block("AbilityStars")

    AbilityStars.Transparency = 1
    AbilityStars.Size = Vector3.new(8, 0.1, 8)
    AbilityStars.CFrame = CFrame.new(p19.Ground + Vector3.new(0, 0.1, 0))
    AbilityStars.Parent = p19.Folder
    Kit.Live(p19, Emitter(AbilityStars, With(Kit.Flat(TEX.Glint, ColorSequence.new(v2, v1)), {
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Rate = 8 * p19.Tier,
        Lifetime = NumberRange.new(0.8, 1.4),
        RotSpeed = NumberRange.new(-20, 20),
        Size = Seq({
            { 0, 0 },
            { 0.3, 1.6, 0.8 },
            { 1, 0 }
        })
    })))
    Kit.Live(p19, Emitter(v43, With(Kit.Flat(TEX.Ring, ColorSequence.new(v1)), {
        Rate = 0.8333333333333334,
        Lifetime = NumberRange.new(1.2),
        Size = Seq({
            { 0, 1.5 },
            { 1, 10.799999999999999 }
        }),
        Transparency = Seq({
            { 0, 0.4 },
            { 1, 1 }
        })
    }))):Emit(1)

    local AbilityTwinkle = Kit.Block("AbilityTwinkle")

    AbilityTwinkle.Transparency = 1
    AbilityTwinkle.Size = Vector3.new(6, 6, 6)
    AbilityTwinkle.CFrame = CFrame.new(p19.Ground + Vector3.new(0, 3, 0))
    AbilityTwinkle.Parent = p19.Folder
    Kit.Live(p19, Emitter(AbilityTwinkle, With(glints(), {
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Rate = 14 * p19.Tier,
        Size = Seq({
            { 0, 0 },
            { 0.3, 1.1, 0.44000000000000006 },
            { 1, 0 }
        }),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(0.5, 1.5),
        EmissionDirection = Enum.NormalId.Top
    })))
    Kit.PlayAt(p18, "DivineChoir", p19.Ground, 0.12, 1)
end

function t2.Flight(_, p21) -- line: 279
    -- upvalues: Roll (copy), Seq (copy), Emitter (copy), With (copy), TEX (copy), v1 (copy), v2 (copy), ribbons (copy), glints (copy)
    local v44 = Emitter(p21.Att, {
        LockedToPart = true,
        ZOffset = -0.4,
        Rate = 12,
        Texture = TEX.Bloom,
        Color = ColorSequence.new(v2, v1),
        Lifetime = NumberRange.new(0.12, 0.16),
        Transparency = Seq({
            { 0, 0.55 },
            { 1, 1 }
        })
    })
    local v45 = Emitter(p21.Att, With(glints(), {
        Drag = 1.5,
        Lifetime = NumberRange.new(0.5, 0.9),
        Rate = 16 * p21.Tier
    }))

    p21.Emitters = { v44, v45 }

    local v46, v47 = ribbons(p21.Folder, 0.5, 0.6, p21.Bait.Position)
    local v48 = table.create(#v47)

    p21.Ribbons = v46
    p21.RibbonParts = v47
    p21.RibbonFrames = v48
    p21.RibbonPhase = Roll(0, 6.283185307179586)
    table.insert(p21.Sized, function(p22, p23) -- line: 298
        -- upvalues: v44 (copy), v45 (copy), v46 (copy), Seq (copy)
        v44.Size = Seq({
            {
                0,
                p23 * 2.2
            },
            {
                1,
                p23 * 2.2
            }
        })
        v45.Size = Seq({
            { 0, 0 },
            {
                0.3,
                p23 * 0.7,
                p23 * 0.3
            },
            { 1, 0 }
        })
        v45.Speed = NumberRange.new(p22 * 1, p22 * 5)

        for _, v50 in ipairs(v46) do
            v50.Top.Position = Vector3.new(0, p23 * 0.5 * 0.5, 0)
            v50.Bottom.Position = Vector3.new(0, p23 * -0.5 * 0.5, 0)
        end
    end)
end

function t2.Step(_, p25, _, p27) -- line: 309
    local RibbonParts = p25.RibbonParts

    if RibbonParts and not p25.RibbonsDone then
        if p25.Landed then
            p25.RibbonsDone = true

            local Ribbons = p25.Ribbons

            for _, v53 in ipairs(Ribbons) do
                v53.Trail.Enabled = false
            end
        else
            local v54 = if p25.Velocity.Magnitude > 1 then p25.Velocity.Unit else p25.Dir
            local v55 = v54:Cross((Vector3.new(0, 1, 0)))
            local v56 = if v55.Magnitude > 0.001 then v55.Unit else p25.Right
            local Unit = v56:Cross(v54).Unit
            local v57 = 1.4 * p25.Diameter * p25.Scale
            local BaitPosition = p25.Bait.Position

            for i = 1, #RibbonParts do
                local v58 = p25.RibbonPhase + (i - 1) / #RibbonParts * 3.141592653589793 * 2 + p27 * 9

                p25.RibbonFrames[i] = CFrame.new(BaitPosition + (v56 * math.cos(v58) + Unit * math.sin(v58)) * v57)
            end

            workspace:BulkMoveTo(RibbonParts, p25.RibbonFrames, Enum.BulkMoveMode.FireCFrameChanged)

            if not p25.RibbonsShown then
                p25.RibbonsShown = true

                local Ribbons = p25.Ribbons

                for _, v59 in ipairs(Ribbons) do
                    v59.Trail.Enabled = true
                end
            end
        end
    end
end

function t2.Land(_, p29, p30) -- line: 336
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), Sprites (copy), t1 (copy)
    for v60, v61 in ipairs(t1) do
        local v62 = (v60 - 1) / (#t1 - 1) - 0.5
        local v63 = Kit.Chunk("Power", Vector3.new(0.5, 0.5, 0.5), CFrame.new(p30 - Vector3.new(0, 0.3, 0)) * CFrame.Angles(Roll(0, 6), Roll(0, 6), 0), v61, p29.Folder)
        local v66 = Vector3.new(Roll(-1, 1), -Roll(6, 11), Roll(-1, 1)) + p29.Dir * (v62 * 1.4 * 11)
        local v67 = 0.8 * Roll(0.85, 1.2)

        Kit.Tween(v63, v67, {
            Position = v63.Position + v66,
            Orientation = v63.Orientation + Vector3.new(Roll(-240, 240), Roll(-240, 240), 0)
        })
        Kit.Tween(v63, v67, {
            Size = Vector3.new(0.15, 0.15, 0.15)
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        Kit.Vanish(v63, v67 * 0.4, v67 * 0.6)
    end

    local v70, v71 = Kit.Host("AbilityHalo", CFrame.new(p30 - Vector3.new(0, 0.3, 0)), Vector3.new(3, 1, 3), 3, p29.Folder)

    Emitter(v71, With(Kit.Flat(Sprites.Ripple, ColorSequence.new(Color3.new(1, 1, 1))), {
        LightEmission = 0.25,
        LightInfluence = 0.3,
        EmissionDirection = Enum.NormalId.Bottom,
        Lifetime = NumberRange.new(0.9),
        Size = Seq({
            { 0, 2 },
            { 0.5, 14.4 },
            { 1, 18 }
        }),
        Transparency = Seq({
            { 0, 0.15 },
            { 1, 1 }
        })
    })):Emit(1)
    Emitter(v70, With(Kit.Under(TEX.Bubble), {
        Drag = 2.6,
        Acceleration = Vector3.new(0, 6, 0),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Bottom,
        SpreadAngle = Vector2.new(50, 50),
        Lifetime = NumberRange.new(0.9, 1.5),
        Speed = NumberRange.new(8, 22),
        Size = Seq({
            { 0, 0.25 },
            { 0.3, 0.7, 0.3 },
            { 1, 0.25 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.1, 0.15 },
            { 0.7, 0.4 },
            { 1, 1 }
        })
    })):Emit(Amount(22, p29.Tier))
end

function t2.Payoff(p31, p32) -- line: 369
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), Sprites (copy), sky (copy)
    local v72 = p31.Cinematic.HangPoint or p32.Bait.Position
    local v73 = Kit.NearFish(p31, v72, Amount(5, p32.Tier))
    local t4 = {
        p32.Bait.Position
    }

    for _, v74 in ipairs(v73) do
        if v74.Part.Parent then
            table.insert(t4, v74.Part.Position)
        end
    end

    sky(p32.Folder, t4, 2, p32.Alive, 1.6, 0.14)

    local _, v75 = Kit.Host("AbilityHalo", CFrame.new(v72), Vector3.new(1, 1, 1), 2, p32.Folder)

    Emitter(v75, With(Kit.Under(Sprites.Ripple), {
        Lifetime = NumberRange.new(0.7),
        Rotation = NumberRange.new(0, 360),
        Size = Seq({
            { 0, 1 },
            { 0.5, 8 },
            { 1, 10 }
        }),
        Transparency = Seq({
            { 0, 0.15 },
            { 1, 1 }
        })
    })):Emit(1)
end

function t2.Reveal(p33) -- line: 388
    -- upvalues: RunService (copy), Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), v1 (copy), v2 (copy), ribbons (copy), glints (copy), sky (copy)
    local v76 = if p33.Short then 0.55 else 1.1
    local v77, v78 = ribbons(p33.Folder, 0.6, 0.7, p33.Ground)
    local v79 = table.create(#v78)
    local elapsed = os.clock()
    local v80 = Roll(0, 6.283185307179586)
    local v81 = false
    local v82 = p33.Ground + Vector3.new(0, 5.7, 0)
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 397
        -- upvalues: p33 (copy), v77 (copy), v78 (copy), v79 (copy), elapsed (copy), v80 (copy), v81 (ref), v82 (copy), connection (ref), v76 (copy), Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), v1 (copy), v2 (copy), glints (copy)
        if not p33.Alive() then
            connection:Disconnect()

            return
        end

        local v84 = math.clamp((os.clock() - elapsed) / v76, 0, 1)
        local v85 = v84 * v84 * (3 - v84 * 2)
        local v86 = (1 - v85 * 0.85) * 2.6

        for i = 1, #v78 do
            local v87 = v80 + (i - 1) / #v78 * 3.141592653589793 * 2 + v84 * 7

            v79[i] = CFrame.new(p33.Ground + Vector3.new(math.cos(v87) * v86, v85 * 5.4 + 0.3, math.sin(v87) * v86))
        end

        workspace:BulkMoveTo(v78, v79, Enum.BulkMoveMode.FireCFrameChanged)

        if not v81 then
            v81 = true

            for _, v91 in ipairs(v77) do
                v91.Trail.Enabled = true
            end
        end

        if v84 >= 1 then
            connection:Disconnect()

            for _, v92 in ipairs(v77) do
                v92.Trail.Enabled = false
            end

            local _, v93 = Kit.Host("Crown", CFrame.new(v82), Vector3.new(1, 1, 1), nil, p33.Folder)

            Emitter(v93, {
                Texture = TEX.Glint,
                Color = ColorSequence.new(v2, v1),
                Lifetime = NumberRange.new(0.9),
                Rotation = NumberRange.new(-15, 15),
                RotSpeed = NumberRange.new(-12, 12),
                Size = Seq({
                    { 0, 1.7999999999999998 },
                    { 0.2, 6 },
                    { 1, 3.5999999999999996 }
                }),
                Transparency = Seq({
                    { 0, 0.35 },
                    { 0.5, 0.45 },
                    { 1, 1 }
                })
            }):Emit(1)
            Emitter(v93, {
                ZOffset = -0.3,
                Texture = TEX.Bloom,
                Color = ColorSequence.new(v1),
                Lifetime = NumberRange.new(1.1),
                Size = Seq({
                    { 0, 2.4000000000000004 },
                    { 0.3, 5.4 },
                    { 1, 6 }
                }),
                Transparency = Seq({
                    { 0, 1 },
                    { 0.2, 0.6 },
                    { 1, 1 }
                })
            }):Emit(1)
            Emitter(v93, With(glints(), {
                Drag = 2,
                Acceleration = Vector3.new(0, -10, 0),
                Lifetime = NumberRange.new(0.8, 1.4),
                Speed = NumberRange.new(4, 11)
            })):Emit(Amount(16, p33.Tier))
        end
    end)

    if not p33.Short then
        local v94 = table.create(8)

        for i = 1, 8 do
            local v95 = (i - 1) / 7

            v94[i] = p33.Ground + p33.Back * (3.5 + Roll(-0.5, 0.5)) + p33.Right * ((v95 - 0.5) * 12 + Roll(-0.6, 0.6)) + Vector3.new(0, math.sin(v95 * 3.141592653589793) * 5 + 1.5 + Roll(-0.8, 0.8), 0)
        end

        sky(p33.Folder, v94, 2.6, p33.Alive, 1.3, 0.1)
    end

    p33.Play("DivineChoir", 0.14, 1)
end

return t2
