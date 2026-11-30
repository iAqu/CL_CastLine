-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local Kit = require(script.Parent.Kit)
local Roll, Seq, Emitter, With = Kit.Roll, Kit.Seq, Kit.Emitter, Kit.With
local Amount, TEX, Sprites = Kit.Amount, Kit.TEX, Kit.Sprites
local v1 = Color3.fromRGB(104, 58, 150)
local v2 = Color3.fromRGB(78, 40, 118)
local v3 = Color3.fromRGB(190, 120, 215)
local v4 = Color3.fromRGB(38, 20, 58)
local v5 = Color3.fromRGB(170, 100, 255)
local t1 = {}

local function ink() -- line: 75
    -- upvalues: Sprites (copy), v4 (copy)
    return {
        LightEmission = 0,
        LightInfluence = 0.2,
        Texture = Sprites.SoftBall,
        Color = ColorSequence.new(v4),
        Rotation = NumberRange.new(0, 360)
    }
end

local function arm(p1, p2, p3) -- line: 85
    -- upvalues: Kit (copy), Roll (copy), v1 (copy), v2 (copy), v3 (copy)
    local v6 = if p3 < 1 then 5 else 8
    local v7 = p2.Length / v6
    local v8 = table.create(v6)

    for i = 1, v6 do
        local v9 = (i - 1) / (v6 - 1)
        local v10 = p2.Width * (1 - v9 * 0.72)
        local v11 = if i == v6 then v3 elseif i % 2 == 0 then v2 else v1
        local v14 = Kit.Chunk("Arm", Vector3.new(v10, v7 * 1.25, v10 * 0.85), CFrame.new(p2.Base), v11, p1)

        v14.Transparency = 1
        v8[i] = v14
    end

    local v15 = p2.Up:Cross(p2.Lean)

    if v15.Magnitude < 0.001 then
        v15 = p2.Up:Cross((Vector3.new(1, 0, 0)))
    end

    return {
        Spec = p2,
        Parts = v8,
        Each = v7,
        Axis = v15.Unit,
        Phase = Roll(0, 6.283185307179586),
        Speed = Roll(2.2, 3.4),
        Delay = p2.Delay or 0
    }
end

local function pose(p4, p5, p6, p7, p8) -- line: 112
    local Spec = p4.Spec
    local v16 = #p4.Parts
    local Unit, v17 = Spec.Up, Spec.Base
    local v18 = p4.Each * p5

    for v19, v20 in ipairs(p4.Parts) do
        local v21 = v19 / v16
        local v24 = (Spec.Curl * v21 * 2 + math.sin(p6 * p4.Speed + p4.Phase + v21 * 2.4) * Spec.Sway * v21 * 2) / v16

        Unit = (CFrame.fromAxisAngle(p4.Axis, v24 * p5) * Unit).Unit

        local v25 = v17 + Unit * v18

        table.insert(p7, v20)

        local v26 = CFrame.lookAt(v17:Lerp(v25, 0.5), v25, p4.Axis) * CFrame.Angles(-1.5707963267948966, 0, 0)

        v17 = v25
        table.insert(p8, v26)
    end
end

local function arms(p9, p10, p11, p12, p13) -- line: 129
    -- upvalues: RunService (copy), arm (copy), pose (copy)
    local v27 = table.create(#p10)

    for v28, v29 in ipairs(p10) do
        v27[v28] = arm(p9, v29, p11)
    end

    local t2 = {
        Done = false,
        Started = os.clock(),
        SinkAt = os.clock() + 0.45 + p12
    }
    local t3 = {}
    local t4 = {}
    local connection

    local function finish() -- line: 137
        -- upvalues: v27 (copy), t2 (copy), connection (ref)
        t2.Done = true
        connection:Disconnect()

        for _, v30 in ipairs(v27) do
            for _, v31 in ipairs(v30.Parts) do
                v31:Destroy()
            end
        end
    end

    connection = RunService.Heartbeat:Connect(function() -- line: 146
        -- upvalues: p9 (copy), p13 (copy), v27 (copy), t2 (copy), t3 (copy), t4 (copy), finish (copy), pose (copy)
        local elapsed = os.clock()

        if not p9.Parent then
            finish()

            return
        end

        if not p13() and elapsed < t2.SinkAt then
            t2.SinkAt = elapsed
        end

        table.clear(t3)
        table.clear(t4)

        local v33 = math.clamp((elapsed - t2.SinkAt) / 0.4, 0, 1)

        for _, v34 in ipairs(v27) do
            local v36 = math.clamp((elapsed - t2.Started - v34.Delay) / 0.45, 0, 1)
            local v38 = math.max((1 - (1 - v36) * (1 - v36) * (1 - v36)) * (1 - v33 * v33), 0.02)
            local v39 = if v36 <= 0 then 1 else v33 * v33

            if v34.Shown ~= v39 then
                v34.Shown = v39

                for _, v40 in ipairs(v34.Parts) do
                    v40.Transparency = v39
                end
            end

            pose(v34, v38, elapsed, t3, t4)
        end

        workspace:BulkMoveTo(t3, t4, Enum.BulkMoveMode.FireCFrameChanged)

        if v33 >= 1 then
            finish()
        end
    end)

    function t2.Release() -- line: 176
        -- upvalues: t2 (copy)
        t2.SinkAt = math.min(t2.SinkAt, os.clock())
    end

    return t2
end

local function ring(p14, p15, p16, p17, p18) -- line: 182
    -- upvalues: Roll (copy)
    local v41 = table.create(p15)
    local v42 = Roll(0, 6.283185307179586)

    for i = 1, p15 do
        local v43 = v42 + i / p15 * 3.141592653589793 * 2 + Roll(-0.4, 0.4)
        local v46 = Vector3.new(math.cos(v43), 0, (math.sin(v43)))

        v41[i] = p18(p14 + v46 * Roll(p16, p17), v46, i)
    end

    return v41
end

function t1.Charge(p19, p20) -- line: 193
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy), v4 (copy), ink (copy), arms (copy), ring (copy)
    local _, v47 = Kit.Host("AbilityInk", CFrame.new(p20.Ground + Vector3.new(0, 0.07, 0)), Vector3.new(1, 1, 1), nil, p20.Folder)
    local v48 = Emitter(v47, With(Kit.Flat(TEX.Ink, ColorSequence.new(v4)), {
        LightEmission = 0,
        LightInfluence = 0.2,
        Lifetime = NumberRange.new(3.5),
        Size = Seq({
            { 0, 0.5 },
            { 0.2, 5.1 },
            { 1, 6 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.1, 0.25 },
            { 0.8, 0.35 },
            { 1, 1 }
        })
    }))
    local v50 = ring(p20.Ground, Amount(4, p20.Tier), 3.5, 5, function(p21, p22, p23) -- line: 202
        -- upvalues: v47 (copy), v48 (copy), Roll (copy)
        v47.WorldPosition = p21 + Vector3.new(0, 0.07, 0)
        v48:Emit(1)

        return {
            Up = Vector3.new(0, 1, 0),
            Base = p21 - Vector3.new(0, 0.3, 0),
            Lean = -p22,
            Length = Roll(4.5, 7.5),
            Width = 1 * Roll(0.85, 1.2),
            Curl = Roll(0.5, 1.1),
            Sway = Roll(0.25, 0.45),
            Delay = (p23 - 1) * 0.12 + Roll(0, 0.08)
        }
    end)

    p20.Arms = arms(p20.Folder, v50, p20.Tier, 30, p20.Alive)
    Kit.Live(p20, Emitter(p20.Line or p20.Root, With(ink(), {
        Acceleration = Vector3.new(0, -16, 0),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Rate = 9 * p20.Tier,
        Lifetime = NumberRange.new(0.5, 0.8),
        Speed = NumberRange.new(0.5, 1.5),
        Size = Seq({
            { 0, 0.3 },
            { 1, 0.12 }
        }),
        Transparency = Seq({
            { 0, 0.2 },
            { 1, 0.7 }
        })
    })))
    Kit.PlayAt(p19, "KrakenRumble", p20.Ground, 0.14, 1)
end

function t1.Release(_, p25) -- line: 230
    if p25.Arms then
        p25.Arms.Release()
    end
end

function t1.Flight(_, p27) -- line: 236
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), TEX (copy), v3 (copy), v5 (copy), ink (copy)
    local v51 = Emitter(p27.Att, {
        LockedToPart = true,
        ZOffset = -0.4,
        Rate = 10,
        Texture = TEX.Bloom,
        Color = ColorSequence.new(v5),
        Lifetime = NumberRange.new(0.12, 0.16),
        Transparency = Seq({
            { 0, 0.6 },
            { 1, 1 }
        })
    })
    local v52 = Emitter(p27.Att, With(ink(), {
        Lifetime = NumberRange.new(0.6, 1),
        Rate = 18 * p27.Tier,
        Transparency = Seq({
            { 0, 0.25 },
            { 0.6, 0.55 },
            { 1, 1 }
        })
    }))
    local v53 = Emitter(p27.Att, With(Kit.Spark(v3, v5), {
        Drag = 1.5,
        Lifetime = NumberRange.new(0.4, 0.7),
        Rate = 12 * p27.Tier
    }))

    p27.Emitters = { v51, v52, v53 }
    table.insert(p27.Sized, function(p28, p29) -- line: 257
        -- upvalues: v51 (copy), v52 (copy), v53 (copy), Seq (copy)
        v51.Size = Seq({
            {
                0,
                p29 * 1.8
            },
            {
                1,
                p29 * 1.8
            }
        })
        v52.Size = Seq({
            {
                0,
                p29 * 0.6
            },
            {
                1,
                p29 * 1.8
            }
        })
        v52.Speed = NumberRange.new(0, p28 * 2)
        v53.Size = Seq({
            {
                0,
                p29 * 0.3,
                p29 * 0.1
            },
            { 1, 0 }
        })
        v53.Speed = NumberRange.new(p28 * 2, p28 * 6)
    end)
end

function t1.Land(p30, p31, p32) -- line: 266
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), ink (copy), arms (copy), ring (copy)
    local v56 = math.clamp(p30.Cinematic.Sub.ThrowCamera.ZoomScale or 1, 1, 16) ^ 0.8
    local v60 = ring(p32, Amount(4, p31.Tier), v56 * 3.2 * 0.7, v56 * 3.2 * 1.3, function(p33, p34, p35) -- line: 268
        -- upvalues: v56 (copy), Roll (copy)
        return {
            Up = Vector3.new(0, 1, 0),
            Base = p33 - Vector3.new(0, v56 * 3, 0),
            Lean = -p34,
            Length = v56 * 11 * Roll(0.8, 1.2),
            Width = v56 * 1.2 * Roll(0.85, 1.2),
            Curl = Roll(0.7, 1.3),
            Sway = Roll(0.2, 0.4),
            Delay = (p35 - 1) * 0.06
        }
    end)

    arms(p31.Folder, v60, p31.Tier, 1, p31.Alive)
    Emitter(Kit.Host("AbilityInkCloud", CFrame.new(p32 - Vector3.new(0, 2, 0)), Vector3.new(4, 2, 4), 3, p31.Folder), With(ink(), {
        Drag = 2,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Bottom,
        SpreadAngle = Vector2.new(50, 50),
        Lifetime = NumberRange.new(1.2, 1.8),
        Speed = NumberRange.new(4, 10),
        Size = Seq({
            { 0, 1.5 },
            { 1, 5.5 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.15, 0.45 },
            { 1, 1 }
        })
    })):Emit(Amount(8, p31.Tier))
end

function t1.Payoff(p36, p37) -- line: 295
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), ink (copy), arms (copy)
    local v63 = p36.Cinematic.HangPoint or p37.Bait.Position
    local v64 = if not ((workspace.CurrentCamera.CFrame.Position - v63):Dot(p37.Right) > 0) then p37.Right else -p37.Right
    local v65 = math.max(2, Amount(4, p37.Tier))
    local v66 = table.create(v65)

    for i = 1, v65 do
        local v67 = (i - 1) / (v65 - 1) * 19 + 3 + Roll(-2, 2)

        v66[i] = {
            Up = Vector3.new(0, 1, 0),
            Base = v63 + p37.Dir * v67 + v64 * Roll(4, 9) - Vector3.new(0, 13, 0),
            Lean = if i % 2 == 0 then p37.Dir else -p37.Dir,
            Length = Roll(16, 24),
            Width = 2 * Roll(0.85, 1.2),
            Curl = Roll(0.6, 1.2),
            Sway = Roll(0.2, 0.4),
            Delay = (i - 1) * 0.12 + Roll(0, 0.1)
        }
    end

    arms(p37.Folder, v66, p37.Tier, 2, p37.Alive)

    local v68 = v63 + p37.Dir * 12.5 + v64 * 9 - Vector3.new(0, 9.1, 0)

    Emitter(Kit.Host("AbilityInkDeep", CFrame.lookAt(v68, v68 + p37.Dir), Vector3.new(4, 3, 22), 3.5, p37.Folder), With(ink(), {
        Drag = 1.5,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(30, 30),
        Lifetime = NumberRange.new(1.6, 2.4),
        Speed = NumberRange.new(2, 6),
        Size = Seq({
            { 0, 2.5 },
            { 1, 8 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.2, 0.5 },
            { 1, 1 }
        })
    })):Emit(Amount(12, p37.Tier))
    Kit.PlayAt(p36, "KrakenRumble", v63, 0.16, 0.9)
end

function t1.Grab(_, p39, p40) -- line: 331
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), TEX (copy), ink (copy)
    local model = p40 and p40.model and p40.model.Parent and p40.model.PrimaryPart

    if not model then
        return
    end

    local _, v70 = Kit.Host("AbilityGrab", CFrame.new(model.Position), Vector3.new(1, 1, 1), 1.6, p39.Folder)

    Emitter(v70, With(ink(), {
        Drag = 2,
        Lifetime = NumberRange.new(0.6, 0.9),
        Speed = NumberRange.new(1, 4),
        Size = Seq({
            { 0, 0.8 },
            { 1, 2.6 }
        }),
        Transparency = Seq({
            { 0, 0.4 },
            { 1, 1 }
        })
    })):Emit(3)
    Emitter(v70, With(Kit.Under(TEX.Bubble), {
        Drag = 2.5,
        Acceleration = Vector3.new(0, 7, 0),
        Lifetime = NumberRange.new(0.5, 0.8),
        Speed = NumberRange.new(3, 7),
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
    })):Emit(3)
end

function t1.Reveal(p41) -- line: 354
    -- upvalues: Kit (copy), Roll (copy), Seq (copy), Emitter (copy), Amount (copy), TEX (copy), v1 (copy), v5 (copy), arms (copy)
    local v71 = Vector3.new(p41.Ground.X, p41.FloorY, p41.Ground.Z)
    local v72 = Amount(4, p41.Tier)
    local v73 = table.create(v72)

    for i = 1, v72 do
        local v74 = if i % 2 == 0 then 1 else -1
        local v75 = v71 + p41.Right * (v74 * Roll(2.6, 5.2)) + p41.Back * Roll(0.5, 3.5)
        local v76 = (p41.Ground - v75) * Vector3.new(1, 0, 1)

        v73[i] = {
            Up = Vector3.new(0, 1, 0),
            Base = v75 - Vector3.new(0, 0.3, 0),
            Lean = v76.Unit,
            Length = Roll(5.5, 9) * p41.Scale,
            Width = 1 * Roll(0.85, 1.2),
            Curl = Roll(0.6, 1.2),
            Sway = Roll(0.25, 0.45),
            Delay = (i - 1) * 0.08 + Roll(0, 0.06)
        }
    end

    arms(p41.Folder, v73, p41.Tier, p41.Short and 0.15 or 1, p41.Alive)
    Emitter(Kit.Host("Ink", CFrame.new(v71 + p41.Back * 2 + Vector3.new(0, 0.5, 0)), Vector3.new(9, 1, 3), nil, p41.Folder), {
        Drag = 1.5,
        Texture = TEX.Soft,
        Color = ColorSequence.new(v5, v1),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(30, 30),
        Lifetime = NumberRange.new(1, 1.6),
        Speed = NumberRange.new(2, 5),
        Size = Seq({
            { 0, 1.5 },
            { 1, 5 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.2, 0.72 },
            { 1, 1 }
        })
    }):Emit(Amount(8, p41.Tier))
    p41.Play("KrakenRumble", 0.14, 1)
end

return t1
