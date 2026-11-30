-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")
local t1 = {
    Lead = 16,
    MinLead = 6
}
local v1 = Color3.fromRGB(255, 200, 90)
local v2 = Color3.fromRGB(255, 96, 20)

local function ns(...) -- line: 36
    local t2 = { ... }
    local t3 = {}

    for i = 1, #t2, 2 do
        table.insert(t3, NumberSequenceKeypoint.new(t2[i], t2[i + 1]))
    end

    return NumberSequence.new(t3)
end

local function burstEmitter(p1, p2) -- line: 45
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Rotation = NumberRange.new(0, 360)

    for v5, v6 in pairs(p2) do
        ParticleEmitter[v5] = v6
    end

    ParticleEmitter.Parent = p1

    return ParticleEmitter
end

function t1.CanFire(_, _, p5) -- line: 59
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return true
    end

    local v7 = CurrentCamera:WorldToViewportPoint(p5.Position)
    local ViewportSize = CurrentCamera.ViewportSize

    if v7.Z > 0 and v7.X >= ViewportSize.X * 0.04 and v7.X <= ViewportSize.X * 0.96 and v7.Y >= ViewportSize.Y * 0.04 then
        return v7.Y <= ViewportSize.Y * 0.96
    end

    return false
end

function t1.BuildBomb(_, p7) -- line: 72
    -- upvalues: v1 (copy), v2 (copy), ns (copy)
    local Part = Instance.new("Part")

    Part.Name = "LavaDropBomb"
    Part.Shape = Enum.PartType.Ball
    Part.Material = Enum.Material.Neon
    Part.Color = v2
    Part.Size = Vector3.new(1, 1, 1) * p7
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false

    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(p7 * 0.4, 0, 0)
    Attachment.Parent = Part

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(-p7 * 0.4, 0, 0)
    Attachment2.Parent = Part

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.Lifetime = 0.35
    Trail.FaceCamera = true
    Trail.LightEmission = 1
    Trail.LightInfluence = 0
    Trail.Color = ColorSequence.new(v1, v2)
    Trail.Transparency = NumberSequence.new(0.1, 1)
    Trail.WidthScale = NumberSequence.new(1, 0.2)
    Trail.Parent = Part

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxasset://textures/particles/explosion01_shockwave_main.dds"
    ParticleEmitter.Rate = 30
    ParticleEmitter.Speed = NumberRange.new(p7 * 0.6, p7 * 1.6)
    ParticleEmitter.SpreadAngle = Vector2.new(35, 35)
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top
    ParticleEmitter.Acceleration = Vector3.new(0, p7 * 4, 0)
    ParticleEmitter.Lifetime = NumberRange.new(0.5, 0.9)
    ParticleEmitter.Size = ns(0, p7 * 0.12, 0.8, p7 * 0.3, 1, 0)
    ParticleEmitter.Transparency = ns(0, 0.2, 0.85, 0.3, 1, 1)
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 190, 120))
    ParticleEmitter.LightEmission = 0.6
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false
    ParticleEmitter.Parent = Part

    return Part, ParticleEmitter
end

function t1.Burst(_, p9, p10) -- line: 123
    -- upvalues: Debris (copy), v1 (copy), v2 (copy), ns (copy), burstEmitter (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "LavaDropBurst"
    Attachment.Parent = p9
    Debris:AddItem(Attachment, 2.5)

    local v11 = math.clamp(p10, 1.5, 6)
    local v12 = ColorSequence.new(v1, v2)
    local v13 = burstEmitter(Attachment, {
        Texture = "rbxassetid://6967022163",
        ZOffset = 0.5,
        Color = v12,
        Lifetime = NumberRange.new(0.34, 0.46),
        Size = ns(0, 0, 0.25, v11 * 2.4, 1, 0),
        Transparency = ns(0, 0, 0.6, 0.2, 1, 1)
    })
    local v14 = burstEmitter(Attachment, {
        Texture = "rbxassetid://10176632695",
        ZOffset = -1,
        Color = v12,
        Lifetime = NumberRange.new(0.5, 0.62),
        Size = ns(0, v11 * 0.4, 1, v11 * 3.2),
        Transparency = ns(0, 0, 0.5, 0.45, 1, 1)
    })
    local v16 = burstEmitter(Attachment, {
        Texture = "rbxassetid://8068783649",
        Drag = 2.2,
        Color = v12,
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(v11 * 2, v11 * 4.5),
        Acceleration = Vector3.new(0, -v11 * 2, 0),
        Size = ns(0, v11 * 0.18, 1, 0),
        RotSpeed = NumberRange.new(-320, 320)
    })
    local v18 = burstEmitter(Attachment, {
        Texture = "rbxasset://textures/particles/explosion01_shockwave_main.dds",
        Drag = 3,
        ZOffset = 0.6,
        Color = ColorSequence.new(Color3.fromRGB(255, 210, 150), v2),
        Lifetime = NumberRange.new(0.6, 1.1),
        Speed = NumberRange.new(v11 * 1.5, v11 * 3.5),
        Acceleration = Vector3.new(0, v11 * 2.5, 0),
        Size = ns(0, v11 * 0.08, 0.8, v11 * 0.14, 0.9, v11 * 0.22, 1, 0),
        Transparency = ns(0, 0.15, 0.85, 0.2, 1, 1)
    })
    local v20 = burstEmitter(Attachment, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.3,
        Color = ColorSequence.new(Color3.fromRGB(255, 220, 190)),
        Lifetime = NumberRange.new(0.8, 1.2),
        Speed = NumberRange.new(v11 * 0.5, v11 * 1.2),
        Acceleration = Vector3.new(0, v11 * 1.2, 0),
        Size = ns(0, v11 * 0.4, 1, v11 * 1.4),
        Transparency = ns(0, 0.55, 1, 1)
    })

    v13:Emit(1)
    v14:Emit(1)
    v16:Emit(16)
    v18:Emit(14)
    v20:Emit(4)
    task.delay(0.09, function() -- line: 183
        -- upvalues: v13 (copy), v14 (copy)
        if v13.Parent then
            v13:Emit(1)
            v14:Emit(1)
        end
    end)
end

function t1.Fire(p11, p12, p13, p14) -- line: 193
    -- upvalues: RunService (copy)
    local pendingMutation = p12.pendingMutation
    local v21 = p12.model and p12.model.PrimaryPart
    local v22, v23, v24, t7

    if not pendingMutation or not v21 or p12.lavaDrop or p12.fighting then
        return
    else
        v22 = math.max(v21.Size.X, v21.Size.Y)
        v23 = p11:BuildBomb((math.clamp(v22 * 0.4, 0.8, 3)))
        v24 = v22 * 4 + 4
        v23.CFrame = CFrame.new(v21.Position + Vector3.new(0, v24, 0))
        v23.Parent = workspace

        local v27 = p11.Cinematic.Sub.MutationStrike:Pace(0.65, p13, p14)

        t7 = {
            Connection = false,
            Bomb = v23,
            Started = os.clock(),
            Time = 0.65 * v27
        }
        p12.lavaDrop = t7

        local Effects = p11.Cinematic.Sub.Effects

        if Effects and Effects.PlayPitched then
            Effects:PlayPitched("BubblePop", 0.3, 0.6)
        end
    end

    local Heartbeat = RunService.Heartbeat

    t7.Connection = Heartbeat:Connect(function() -- line: 215
        -- upvalues: p11 (copy), p12 (copy), pendingMutation (copy), v22 (ref), v23 (ref), v24 (ref), t7 (ref)
        local model = p12.model

        model = model and model.Parent and model.PrimaryPart

        if p12.lavaDrop ~= t7 or not model then
            p11:Cancel(p12, t7)

            return
        end

        local v29 = math.min((os.clock() - t7.Started) / t7.Time, 1)
        local v30 = v24 * (1 - v29 * v29)
        local new = CFrame.new
        local modelPosition = model.Position
        local v31 = v30 + v22 * 0.3 * (1 - v29)

        v23.CFrame = new(modelPosition + Vector3.new(0, v31, 0)) * CFrame.Angles(v29 * 6, v29 * 4, 0)

        if v29 >= 1 then
            p11:Land(p12, t7, pendingMutation)
        end
    end)
end

function t1.Land(p15, p16, p17, p18) -- line: 232
    -- upvalues: v2 (copy)
    p17.Connection:Disconnect()
    p17.Bomb:Destroy()
    p16.lavaDrop = nil

    if p16.pendingMutation ~= p18 then
        return
    end

    p16.pendingMutation = nil

    local MutationStrike = p15.Cinematic.Sub.MutationStrike

    if not (MutationStrike:Swap(p16, p18) and p16.model.PrimaryPart) then
        return
    end

    local PrimaryPart = p16.model.PrimaryPart

    p15:Burst(PrimaryPart, (math.max(PrimaryPart.Size.X, PrimaryPart.Size.Y)))

    local v32 = p15.Config.MutationConfig.Get(p18)

    MutationStrike:ShowMutatedText(PrimaryPart, if v32 then v32.PrimaryColor else v2)

    local Effects = p15.Cinematic.Sub.Effects

    if Effects and Effects.PlayPitched then
        Effects:PlayPitched("BubblePop", 0.45, 0.45)
    end
end

function t1.Cancel(_, p20, p21) -- line: 257
    p21 = p21 or p20.lavaDrop

    if not p21 then
        return
    end

    if p20.lavaDrop == p21 then
        p20.lavaDrop = nil
    end

    if p21.Connection then
        p21.Connection:Disconnect()
    end

    p21.Bomb:Destroy()
end

return t1
