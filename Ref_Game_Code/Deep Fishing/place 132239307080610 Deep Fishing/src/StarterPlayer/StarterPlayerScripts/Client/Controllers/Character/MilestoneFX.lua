-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local FXSprites = require(ReplicatedStorage.Shared.Modules.VFX.FXSprites)
local Sound = require(ReplicatedStorage.Shared.Modules.Sound)
local Sequence = require(ReplicatedStorage.Shared.Modules.VFX.Procedural).Sequence
local t1 = {}
local v1 = Color3.fromRGB(130, 236, 255)
local v2 = Color3.fromRGB(255, 214, 110)
local v3 = Color3.fromRGB(215, 245, 255)

local function emitter(p1, p2) -- line: 38
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(0, 0)

    for v4, v5 in pairs(p2) do
        ParticleEmitter[v4] = v5
    end

    ParticleEmitter.Parent = p1

    return ParticleEmitter
end

local function ping(p3, p4) -- line: 54
    -- upvalues: Sound (copy)
    Sound.Play({
        Name = p4,
        Parent = p3
    })
end

local function ring(p5, p6, p7, p8, p9) -- line: 58
    -- upvalues: FXSprites (copy), Sequence (copy), emitter (copy)
    return (emitter(p5, {
        LightEmission = 0.6,
        Texture = FXSprites.Ripple,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Color = ColorSequence.new(p6),
        Speed = NumberRange.new(0.01),
        Lifetime = NumberRange.new(p8),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            { 0, 1 },
            {
                0.35,
                p7 * 1.4
            },
            {
                1,
                p7 * 2
            }
        }),
        Transparency = Sequence({
            {
                0,
                1 - p9
            },
            {
                0.5,
                1 - p9 * 0.6
            },
            { 1, 1 }
        })
    }))
end

function t1.Init(p10) -- line: 73
    -- upvalues: Players (copy)
    p10.LastLevels = {}
    p10.Events.Client("LevelUp"):Connect(function(p11, p12) -- line: 75
        -- upvalues: p10 (copy)
        p10:OnLevel(p11, p12)
    end)
    Players.PlayerRemoving:Connect(function(p13) -- line: 78
        -- upvalues: p10 (copy)
        p10.LastLevels[p13] = nil
    end)
end

function t1.OnLevel(p14, p15, p16) -- line: 83
    if typeof(p15) ~= "Instance" or type(p16) ~= "number" then
        return
    end

    local v6 = p14.LastLevels[p15] or p16 - 1

    p14.LastLevels[p15] = p16

    if math.floor(p16 / 5) <= math.floor(v6 / 5) then
        return
    end

    local Character = p15.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local CurrentCamera = workspace.CurrentCamera

    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") and CurrentCamera and not ((HumanoidRootPart.Position - CurrentCamera.CFrame.Position).Magnitude > 120) then
        p14:Play(HumanoidRootPart, math.floor(p16 / 10) > math.floor(v6 / 10))
    end
end

function t1.Play(_, p18, p19) -- line: 106
    -- upvalues: Debris (copy), FXSprites (copy), Sound (copy), Sequence (copy), v1 (copy), v2 (copy), v3 (copy), emitter (copy), ring (copy)
    local v13 = p18.Position - Vector3.new(0, 3, 0)
    local Part = Instance.new("Part")

    Part.Name = "MilestoneSonar"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(4, 0.2, 4)
    Part.CFrame = CFrame.new(v13 + Vector3.new(0, 0.15, 0))
    Part.Parent = workspace

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part
    ring(Attachment, v1, 26, 1.1, 0.85):Emit(1)
    Sound.Play({
        Name = "MilestoneSonar",
        Parent = Attachment
    })

    local v14 = ring(Attachment, v1, 34, 1.6, 0.55)

    task.delay(0.25, function() -- line: 125
        -- upvalues: v14 (copy)
        if v14.Parent then
            v14:Emit(1)
        end
    end)

    if p19 then
        local v15 = ring(Attachment, v2, 42, 2, 0.6)

        task.delay(0.5, function() -- line: 132
            -- upvalues: Attachment (copy), v15 (copy), Sound (copy)
            if v15.Parent then
                v15:Emit(1)
                Sound.Play({
                    Name = "MilestoneSonarGold",
                    Parent = Attachment
                })
            end
        end)
    end

    emitter(Part, {
        ShapePartial = 0.75,
        LightEmission = 0.5,
        Acceleration = Vector3.new(0, 3, 0),
        Drag = 0.8,
        Texture = FXSprites.SoftBall,
        Shape = Enum.ParticleEmitterShape.Disc,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
        EmissionDirection = Enum.NormalId.Top,
        Color = ColorSequence.new(v3, if p19 then v2 else v1),
        Lifetime = NumberRange.new(1.2, 1.8),
        Speed = NumberRange.new(5, 9),
        SpreadAngle = Vector2.new(8, 8),
        Size = Sequence({
            { 0, 0.18 },
            { 0.6, 0.38 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.15 },
            { 0.75, 0.35 },
            { 1, 1 }
        })
    }):Emit(p19 and 24 or 16)

    local v18 = if p19 then 2.5 else 1.85
    local v17 = if p19 then 0.5 else 0

    Debris:AddItem(Part, math.max(v18, v17 + 0.9) + 0.3)
end

return t1
