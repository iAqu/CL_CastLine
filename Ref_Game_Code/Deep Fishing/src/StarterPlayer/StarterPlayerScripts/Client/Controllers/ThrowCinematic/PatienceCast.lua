-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local FXSprites = require(ReplicatedStorage.Shared.Modules.VFX.FXSprites)
local Sound = require(ReplicatedStorage.Shared.Modules.Sound)
local Sequence = require(ReplicatedStorage.Shared.Modules.VFX.Procedural).Sequence
local t1 = {}
local v1 = ColorSequence.new(Color3.fromRGB(225, 170, 255), Color3.fromRGB(160, 80, 240))
local v2 = ColorSequence.new(Color3.fromRGB(215, 160, 255))

local function emitter(p1, p2) -- line: 43
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(0, 0)

    for v3, v4 in pairs(p2) do
        ParticleEmitter[v3] = v4
    end

    ParticleEmitter.Parent = p1

    return ParticleEmitter
end

local function bell() -- line: 57
    -- upvalues: Sound (copy)
    Sound.Play({
        Name = "Bell",
        Volume = 0.16,
        PlaybackSpeed = 0.8
    })
end

function t1.Init(p3) -- line: 61
    p3.PatienceRun = false
end

function t1.Begin(p4, p5) -- line: 65
    -- upvalues: RunService (copy), FXSprites (copy), Sequence (copy), v1 (copy), v2 (copy), emitter (copy)
    p4:Finish()

    if type(p5) == "table" and p5.patience == true and not rawget(p4.Cinematic, "Simple") then
        local bait = p5.bait

        if bait and bait:IsA("BasePart") then
            local Attachment = Instance.new("Attachment")

            Attachment.Name = "PatienceCast"
            Attachment.Parent = bait

            local t2 = {
                Scale = 0,
                Settled = false,
                Bait = bait,
                Att = Attachment,
                Sand = emitter(Attachment, {
                    Name = "PatienceSand",
                    LightEmission = 0.6,
                    Rate = 45,
                    Texture = FXSprites.SoftBall,
                    Color = v1,
                    Lifetime = NumberRange.new(0.7, 1.1),
                    Transparency = Sequence({
                        { 0, 0.1 },
                        { 0.7, 0.35 },
                        { 1, 1 }
                    })
                }),
                Glow = emitter(Attachment, {
                    Name = "PatienceGlow",
                    LightEmission = 0.5,
                    LockedToPart = true,
                    ZOffset = -0.3,
                    Rate = 3,
                    Texture = FXSprites.SoftBall,
                    Color = v2,
                    Lifetime = NumberRange.new(1.3),
                    Transparency = Sequence({
                        { 0, 1 },
                        { 0.4, 0.6 },
                        { 1, 1 }
                    })
                }),
                Diameter = math.max(bait.Size.X, 0.5)
            }

            p4.PatienceRun = t2
            p4:Rescale(t2, 1)
            t2.Conn = RunService.Heartbeat:Connect(function() -- line: 108
                -- upvalues: p4 (copy), t2 (copy)
                p4:Step(t2)
            end)
        end
    end
end

function t1.Rescale(_, p7, p8) -- line: 113
    -- upvalues: Sequence (copy)
    local v5 = math.clamp(p8, 1, 16)
    local v6 = p7.Scale > 0
    local v7 = if v6 then math.abs(v5 - p7.Scale) / p7.Scale < 0.08 else nil

    if v6 and v7 then
        return
    end

    p7.Scale = v5

    local v9 = p7.Diameter * v5
    local v10 = 0.16 * v9

    p7.Sand.Size = Sequence({
        { 0, v10 },
        {
            1,
            v10 * 0.5
        }
    })
    p7.Sand.Acceleration = Vector3.new(0, v5 * -14, 0)
    p7.Glow.Size = Sequence({
        {
            0,
            1.68 * v9
        },
        {
            1,
            3.12 * v9
        }
    })
end

local function ring(p9, p10, p11) -- line: 126
    -- upvalues: Debris (copy), FXSprites (copy), Sequence (copy), v2 (copy), emitter (copy)
    local Part = Instance.new("Part")

    Part.Name = "PatienceRing"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(p9)
    Part.Parent = workspace

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part
    emitter(Attachment, {
        LightEmission = 0.7,
        LockedToPart = true,
        Texture = FXSprites.Ripple,
        Color = v2,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Speed = NumberRange.new(0.01),
        Lifetime = NumberRange.new(p11),
        Size = Sequence({
            {
                0,
                p10 * 0.1
            },
            { 1, p10 }
        }),
        Transparency = Sequence({
            { 0, 1 },
            { 0.12, 0.25 },
            { 1, 1 }
        })
    }):Emit(1)
    Debris:AddItem(Part, p11 + 0.2)
end

function t1.Settle(p12, p13) -- line: 156
    -- upvalues: Sound (copy), ring (copy)
    local Bait = p13.Bait
    local ActiveLanding = rawget(p12.Cinematic, "ActiveLanding")
    local Y = if typeof(ActiveLanding) == "Vector3" then ActiveLanding.Y else Bait.Position.Y
    local v13 = Vector3.new(Bait.Position.X, Y + 0.15, Bait.Position.Z)
    local v14 = 18 * p13.Diameter

    ring(v13, v14, 2.2)
    task.delay(0.5, ring, v13, v14 * 0.6, 1.32)
    Sound.Play({
        Name = "Bell",
        Volume = 0.16,
        PlaybackSpeed = 0.8
    })
    p13.Sand.Rate = 8
    p12:Rescale(p13, 1)
end

function t1.Step(p14, p15) -- line: 171
    local Bait = p15.Bait
    local Cinematic = p14.Cinematic

    if Bait.Parent and rawget(Cinematic, "ActiveBait") == Bait and Cinematic.Active and not rawget(Cinematic, "Returning") then
        if not p15.Settled then
            if rawget(Cinematic.Sub.Effects, "SplashedIn") then
                p15.Settled = true
                p14:Settle(p15)
            else
                p14:Rescale(p15, Cinematic.Sub.ThrowCamera.ZoomScale or 1)
            end
        end
    else
        p14:Finish()
    end
end

function t1.Finish(p16) -- line: 188
    -- upvalues: Debris (copy)
    local PatienceRun = p16.PatienceRun

    if not PatienceRun then
        return
    end

    p16.PatienceRun = false

    if PatienceRun.Conn then
        PatienceRun.Conn:Disconnect()
    end

    PatienceRun.Sand.Enabled = false
    PatienceRun.Glow.Enabled = false
    Debris:AddItem(PatienceRun.Att, 1.55)
end

return t1
