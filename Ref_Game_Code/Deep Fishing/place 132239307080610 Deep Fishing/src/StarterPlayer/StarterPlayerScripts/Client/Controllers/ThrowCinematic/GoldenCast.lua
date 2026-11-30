-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local FXSprites = require(ReplicatedStorage.Shared.Modules.VFX.FXSprites)
local SFXFolder = require(ReplicatedStorage.Shared.Utils.Common.SFXFolder)

require(ReplicatedStorage.Shared.Modules.Math.RandomRange)

local Sequence = require(ReplicatedStorage.Shared.Modules.VFX.Procedural).Sequence
local t1 = {}
local v1 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 214, 90)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 170, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(225, 120, 25))
})
local v2 = ColorSequence.new(Color3.fromRGB(255, 226, 130), Color3.fromRGB(255, 170, 60))

local function emitter(p1, p2) -- line: 53
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)

    for v3, v4 in pairs(p2) do
        ParticleEmitter[v3] = v4
    end

    ParticleEmitter.Parent = p1

    return ParticleEmitter
end

local v5 = Sequence({
    { 0, 0 },
    { 0.12, 1.4 },
    { 0.25, -0.6 },
    { 0.38, 1.2 },
    { 0.52, -0.5 },
    { 0.66, 1.3 },
    { 0.8, -0.4 },
    { 1, 0.6 }
})
local v6 = Sequence({
    { 0, 0.05 },
    { 0.12, 0.35 },
    { 0.25, 0 },
    { 0.38, 0.4 },
    { 0.52, 0.05 },
    { 0.66, 0.45 },
    { 0.8, 0.2 },
    { 1, 1 }
})

local function shimmer() -- line: 72
    -- upvalues: SoundService (copy), SFXFolder (copy)
    local v7 = SoundService:FindFirstChild("GoldenCastShimmer", true)

    if not (v7 and v7:IsA("Sound")) then
        return nil
    end

    local clone = v7:Clone()

    clone.TimePosition = 0.5
    clone.Parent = SFXFolder()
    clone.Ended:Once(function() -- line: 80
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
    clone:Play()

    return clone
end

local function fadeOut(p3) -- line: 87
    -- upvalues: TweenService (copy)
    if p3 and p3.Parent then
        local tween = TweenService:Create(p3, TweenInfo.new(0.5), {
            Volume = 0
        })

        tween.Completed:Once(function() -- line: 92
            -- upvalues: p3 (copy)
            p3:Destroy()
        end)
        tween:Play()
    end
end

local function leafEmitter(p4, p5) -- line: 98
    -- upvalues: FXSprites (copy), v1 (copy), emitter (copy), v5 (copy), v6 (copy)
    return (emitter(p4, {
        Name = "GoldenLeaf",
        LightEmission = 0.2,
        Brightness = 2,
        Drag = 3,
        Acceleration = Vector3.new(0, -5, 0),
        Texture = FXSprites.GoldLeaf,
        Color = v1,
        Lifetime = NumberRange.new(1.1, 1.9),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-220, 220),
        Squash = v5,
        Transparency = v6,
        Rate = p5
    }))
end

function t1.Init(p6) -- line: 116
    p6.GoldenRun = false
end

function t1.Begin(p7, p8) -- line: 120
    -- upvalues: RunService (copy), FXSprites (copy), Sequence (copy), v2 (copy), emitter (copy), shimmer (copy), leafEmitter (copy)
    p7:Finish()

    if type(p8) ~= "table" or p8.golden ~= true or rawget(p7.Cinematic, "Simple") then
        return
    else
        local Haptics = rawget(p7.Controllers.Input, "Haptics")

        if Haptics then
            Haptics:Pulse("Golden")
        end
    end

    local bait = p8.bait

    if bait and bait:IsA("BasePart") then
        local Attachment = Instance.new("Attachment")

        Attachment.Name = "GoldenCast"
        Attachment.Parent = bait

        local t2 = {
            Scale = 0,
            Bloomed = false,
            Bait = bait,
            Att = Attachment,
            Leaf = leafEmitter(Attachment, 30),
            Twinkle = emitter(Attachment, {
                Name = "GoldenTwinkle",
                LightEmission = 1,
                LockedToPart = true,
                ZOffset = 0.4,
                Rate = 7,
                Texture = FXSprites.Spark,
                Color = v2,
                Lifetime = NumberRange.new(0.25, 0.4),
                Rotation = NumberRange.new(0, 90),
                Transparency = Sequence({
                    { 0, 0.2 },
                    { 1, 0.8 }
                })
            }),
            Halo = emitter(Attachment, {
                Name = "GoldenHalo",
                LightEmission = 0.5,
                LockedToPart = true,
                ZOffset = -0.3,
                Rate = 9,
                Texture = FXSprites.SoftBall,
                Color = v2,
                SpreadAngle = Vector2.new(0, 0),
                Lifetime = NumberRange.new(0.5, 0.7),
                Transparency = Sequence({
                    { 0, 1 },
                    { 0.3, 0.55 },
                    { 1, 1 }
                })
            }),
            Sound = shimmer(),
            Diameter = math.max(bait.Size.X, 0.5)
        }

        p7.GoldenRun = t2
        p7:Rescale(t2, 1)
        t2.Conn = RunService.Heartbeat:Connect(function() -- line: 175
            -- upvalues: p7 (copy), t2 (copy)
            p7:Step(t2)
        end)
    end
end

function t1.Rescale(_, p10, p11) -- line: 180
    -- upvalues: Sequence (copy)
    local v9 = math.clamp(p11, 1, 16)
    local v10 = p10.Scale > 0
    local v11 = if v10 then math.abs(v9 - p10.Scale) / p10.Scale < 0.08 else nil

    if v10 and v11 then
        return
    end

    p10.Scale = v9

    local v13 = p10.Diameter * v9
    local v14 = 0.9 * v13

    p10.Leaf.Size = Sequence({
        {
            0,
            v14 * 0.6
        },
        { 0.15, v14 },
        {
            1,
            v14 * 0.7
        }
    })
    p10.Leaf.Speed = NumberRange.new(v9 * 1, v9 * 3)
    p10.Leaf.Acceleration = Vector3.new(0, v9 * -5, 0)
    p10.Twinkle.Size = Sequence({
        { 0, 0 },
        {
            0.35,
            1.1 * v13
        },
        { 1, 0 }
    })
    p10.Halo.Size = Sequence({
        {
            0,
            1.7600000000000002 * v13
        },
        {
            1,
            2.53 * v13
        }
    })
end

function t1.Bloom(p12, p13) -- line: 196
    -- upvalues: Debris (copy), FXSprites (copy), Sequence (copy), v2 (copy), emitter (copy), fadeOut (copy), leafEmitter (copy)
    fadeOut(p13.Sound)
    p13.Sound = nil

    local Bait = p13.Bait
    local ActiveLanding = rawget(p12.Cinematic, "ActiveLanding")
    local Y = if typeof(ActiveLanding) == "Vector3" then ActiveLanding.Y else Bait.Position.Y
    local v17 = Vector3.new(Bait.Position.X, Y - 1.5, Bait.Position.Z)
    local Part = Instance.new("Part")

    Part.Name = "GoldenBloom"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(v17)
    Part.Parent = workspace

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local Diameter = p13.Diameter

    emitter(Attachment, {
        LightEmission = 0.8,
        Drag = 2.5,
        Acceleration = Vector3.new(0, 0.6, 0),
        Texture = FXSprites.SoftBall,
        Color = v2,
        Lifetime = NumberRange.new(1.6, 2.6),
        Speed = NumberRange.new(2, 7),
        Size = Sequence({
            {
                0,
                0.2 * Diameter
            },
            {
                0.3,
                0.55 * Diameter
            },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 1 },
            { 0.15, 0.35 },
            { 0.7, 0.55 },
            { 1, 1 }
        })
    }):Emit(22)

    local v18 = leafEmitter(Attachment, 0)

    v18.Size = Sequence({
        {
            0,
            0.4 * Diameter
        },
        {
            0.15,
            0.7 * Diameter
        },
        {
            1,
            0.5 * Diameter
        }
    })
    v18.Speed = NumberRange.new(3, 8)
    v18.Acceleration = Vector3.new(0, -1.5, 0)
    v18:Emit(12)
    Debris:AddItem(Part, 3)
    p13.Leaf.Rate = 5
    p13.Twinkle.Rate = 3.5
    p13.Halo.Rate = 4.5
    p12:Rescale(p13, 1)
end

function t1.Step(p14, p15) -- line: 242
    local Bait = p15.Bait
    local Cinematic = p14.Cinematic

    if Bait.Parent and rawget(Cinematic, "ActiveBait") == Bait and Cinematic.Active and not rawget(Cinematic, "Returning") then
        local Effects = Cinematic.Sub.Effects

        if not p15.Bloomed then
            if rawget(Effects, "SplashedIn") then
                p15.Bloomed = true
                p14:Bloom(p15)
            else
                p14:Rescale(p15, Cinematic.Sub.ThrowCamera.ZoomScale or 1)
            end
        end
    else
        p14:Finish()
    end
end

function t1.Finish(p16) -- line: 260
    -- upvalues: Debris (copy), fadeOut (copy)
    local GoldenRun = p16.GoldenRun

    if not GoldenRun then
        return
    end

    p16.GoldenRun = false

    if GoldenRun.Conn then
        GoldenRun.Conn:Disconnect()
    end

    fadeOut(GoldenRun.Sound)
    GoldenRun.Sound = nil
    GoldenRun.Leaf.Enabled = false
    GoldenRun.Twinkle.Enabled = false
    GoldenRun.Halo.Enabled = false
    Debris:AddItem(GoldenRun.Att, 2.15)
end

return t1
