-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local FXSprites = require(ReplicatedStorage.Shared.Modules.VFX.FXSprites)
local Sequence = require(ReplicatedStorage.Shared.Modules.VFX.Procedural).Sequence
local t1 = {}
local v1 = Color3.fromRGB(120, 230, 255)
local v2 = Color3.new(1, 1, 1)

local function emitter(p1, p2) -- line: 42
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)

    for v3, v4 in pairs(p2) do
        ParticleEmitter[v3] = v4
    end

    ParticleEmitter.Parent = p1

    return ParticleEmitter
end

local function luma(p3) -- line: 56
    return 0.299 * p3.R + 0.587 * p3.G + 0.114 * p3.B
end

local function brewColor(p4) -- line: 60
    -- upvalues: v1 (copy)
    local Color

    if p4 then
        local n1 = -1
        local Color2

        for _, descendant in ipairs(p4:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Name == "Liquid" then
                local Color = descendant.Color
                local v5 = 0.299 * Color.R + 0.587 * Color.G + 0.114 * Color.B

                if n1 < v5 then
                    n1 = v5
                    Color2 = descendant.Color
                end
            end

            Color = Color2
        end
    end

    return Color or v1
end

local function stream(p5, p6, p7, p8) -- line: 75
    -- upvalues: FXSprites (copy), Sequence (copy), v2 (copy), emitter (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "BrewStream"
    Attachment.Position = Vector3.new(0, -2.8, 0)
    Attachment.Parent = p5

    local v6 = emitter(Attachment, {
        LightEmission = 0.3,
        Brightness = 1.5,
        LockedToPart = false,
        Texture = FXSprites.SoftBall,
        Color = ColorSequence.new(p7, p6),
        SpreadAngle = Vector2.new(0, 0),
        Lifetime = NumberRange.new(0.55, 0.8),
        Size = Sequence({
            {
                0,
                p8 * 0.5
            },
            {
                0.6,
                p8 * 0.325
            },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 0.7, 0.4 },
            { 1, 1 }
        }),
        Rate = p8 * 150
    })
    local v7 = emitter(Attachment, {
        LightEmission = 1,
        LockedToPart = false,
        Texture = FXSprites.SoftBall,
        Color = ColorSequence.new(v2:Lerp(p7, 0.5)),
        SpreadAngle = Vector2.new(0, 0),
        Lifetime = NumberRange.new(0.33, 0.48),
        Size = Sequence({
            {
                0,
                p8 * 0.2
            },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.2 },
            { 1, 1 }
        }),
        Rate = p8 * 150
    })

    return Attachment, function(p9) -- line: 103
        -- upvalues: v6 (copy), v7 (copy)
        v6.Enabled = p9
        v7.Enabled = p9
    end
end

function t1.Init(p10) -- line: 109
    p10.BrewToken = 0
end

function t1.Play(p11, p12) -- line: 113
    -- upvalues: Debris (copy), RunService (copy), FXSprites (copy), Sequence (copy), v2 (copy), emitter (copy), brewColor (copy), stream (copy)
    local Character = p11.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
        return
    end

    local v8 = Character:FindFirstChild("UpperTorso") or Character:FindFirstChild("Torso")
    local v9 = brewColor(p12 or Character:FindFirstChildOfClass("Tool"))
    local v10 = v2:Lerp(v9, 0.6)

    p11.BrewToken += 1

    local BrewToken = p11.BrewToken

    p11.Modules.Sound.Play("PotionBrew")

    if v8 and v8:IsA("BasePart") then
        local v11 = emitter(v8, {
            Name = "BrewBubbles",
            LightEmission = 0.5,
            ZOffset = 0.3,
            Acceleration = Vector3.new(0, 5, 0),
            Texture = FXSprites.SoftBall,
            Color = ColorSequence.new(v10, v9),
            Shape = Enum.ParticleEmitterShape.Box,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
            ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
            Lifetime = NumberRange.new(0.6, 1),
            Speed = NumberRange.new(0.4, 1.2),
            Size = Sequence({
                { 0, 0.08 },
                { 0.5, 0.2 },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0.15 },
                { 0.7, 0.35 },
                { 1, 1 }
            })
        })

        for i = 0, 2 do
            task.delay(i * 0.22, function() -- line: 145
                -- upvalues: v11 (copy)
                if v11.Parent then
                    v11:Emit(6)
                end
            end)
        end

        Debris:AddItem(v11, 1.8599999999999999)
    end

    local v12, v13 = stream(HumanoidRootPart, v9, v10, 1)
    local v14, v15 = stream(HumanoidRootPart, v9, v10, 0.6)

    v15(false)

    local v16 = math.random() * 3.141592653589793 * 2
    local elapsed = os.clock()

    local function place(p13, p14, p15) -- line: 159
        -- upvalues: v16 (copy)
        local v17 = 1 - (1 - p14) * (1 - p14)
        local v18 = v16 + v17 * 1.6 * 3.141592653589793 * 2
        local v19 = (v17 * -0.9500000000000001 + 1.8) * p15

        p13.Position = Vector3.new(math.cos(v18) * v19, v17 * 5.4 + -2.8, math.sin(v18) * v19)
    end

    local v23 = false
    local v24 = false
    local v25 = false
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 169
        -- upvalues: p11 (copy), HumanoidRootPart (copy), v9 (copy), v10 (copy), BrewToken (copy), v12 (copy), v13 (copy), v14 (copy), v15 (copy), v16 (copy), elapsed (copy), v23 (ref), v24 (ref), v25 (ref), connection (ref)
        local v26 = os.clock() - elapsed

        if BrewToken == p11.BrewToken and HumanoidRootPart.Parent then
            local v28 = math.clamp(v26 / 1.05, 0, 1)
            local v29 = 1 - (1 - v28) * (1 - v28)
            local v30 = v16 + v29 * 1.6 * 3.141592653589793 * 2
            local v31 = (v29 * -0.9500000000000001 + 1.8) * 1

            v12.Position = Vector3.new(math.cos(v30) * v31, v29 * 5.4 + -2.8, math.sin(v30) * v31)

            local v36 = math.clamp((v26 - 0.14) / 1.05, 0, 1)
            local v37 = 1 - (1 - v36) * (1 - v36)
            local v38 = v16 + v37 * 1.6 * 3.141592653589793 * 2
            local v39 = (v37 * -0.9500000000000001 + 1.8) * 0.7

            v14.Position = Vector3.new(math.cos(v38) * v39, v37 * 5.4 + -2.8, math.sin(v38) * v39)

            if not v25 and v26 >= 0.14 then
                v25 = true
                v15(true)
            end

            if not v24 and v26 >= 0.9500000000000001 then
                v24 = true
                p11.Modules.Sound.Play("PotionPop")
            end

            if not v23 and v26 >= 1.05 then
                v23 = true
                v13(false)
                p11:Pop(HumanoidRootPart, v9, v10)
            end

            if v26 >= 1.19 then
                connection:Disconnect()
                v15(false)
            end
        else
            connection:Disconnect()
            v13(false)
            v15(false)
        end
    end)
    Debris:AddItem(v12, 2.29)
    Debris:AddItem(v14, 2.29)
end

function t1.Pop(_, p17, p18, p19) -- line: 202
    -- upvalues: Debris (copy), FXSprites (copy), Sequence (copy), emitter (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "BrewPop"
    Attachment.Position = Vector3.new(0, 3.1, 0)
    Attachment.Parent = p17
    emitter(Attachment, {
        LightEmission = 0.6,
        Texture = FXSprites.SoftBall,
        Color = ColorSequence.new(p19),
        Lifetime = NumberRange.new(0.38),
        Size = Sequence({
            { 0, 0.3 },
            { 0.35, 1.4 },
            { 1, 1.7 }
        }),
        Transparency = Sequence({
            { 0, 0.65 },
            { 0.35, 0.6 },
            { 1, 1 }
        })
    }):Emit(1)
    emitter(Attachment, {
        LightEmission = 0.4,
        LightInfluence = 0.3,
        LockedToPart = false,
        Acceleration = Vector3.new(0, -34, 0),
        Texture = FXSprites.SoftBall,
        Color = ColorSequence.new(p19, p18),
        Lifetime = NumberRange.new(0.6, 0.9),
        Speed = NumberRange.new(5, 9),
        SpreadAngle = Vector2.new(55, 55),
        Size = Sequence({
            { 0, 0.22 },
            { 1, 0.1 }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 1, 0.7 }
        })
    }):Emit(8)
    emitter(Attachment, {
        LightEmission = 1,
        Drag = 3,
        Texture = FXSprites.Spark,
        Color = ColorSequence.new(p19),
        Lifetime = NumberRange.new(0.3, 0.5),
        Speed = NumberRange.new(2, 4),
        Rotation = NumberRange.new(0, 90),
        Size = Sequence({
            { 0, 0 },
            { 0.3, 0.45 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 1, 0.8 }
        })
    }):Emit(5)
    Debris:AddItem(Attachment, 1.3)
end

return t1
