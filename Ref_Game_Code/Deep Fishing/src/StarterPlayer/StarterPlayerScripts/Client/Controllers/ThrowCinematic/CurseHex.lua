-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")
local t1 = {
    Lead = 15,
    MinLead = 6
}
local t2 = {
    {
        Points = 15,
        Radius = 1,
        Spin = 1,
        Gaps = 3,
        Rose = 0.3
    },
    {
        Points = 9,
        Radius = 0.7,
        Spin = -1.6,
        Gaps = 2,
        Rose = 0.75
    }
}
local v1 = Color3.fromRGB(255, 80, 200)
local v2 = Color3.fromRGB(150, 20, 110)
local v3 = Color3.fromRGB(255, 165, 225)
local v4 = Color3.fromRGB(40, 14, 34)

local function ns(...) -- line: 52
    local t3 = { ... }
    local t4 = {}

    for i = 1, #t3, 2 do
        table.insert(t4, NumberSequenceKeypoint.new(t3[i], t3[i + 1]))
    end

    return NumberSequence.new(t4)
end

local function burstEmitter(p1, p2) -- line: 61
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Rotation = NumberRange.new(0, 360)

    for v7, v8 in pairs(p2) do
        ParticleEmitter[v7] = v8
    end

    ParticleEmitter.Parent = p1

    return ParticleEmitter
end

function t1.CanFire(_, _, p5) -- line: 75
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return true
    end

    local v9 = CurrentCamera:WorldToViewportPoint(p5.Position)
    local ViewportSize = CurrentCamera.ViewportSize

    if v9.Z > 0 and v9.X >= ViewportSize.X * 0.04 and v9.X <= ViewportSize.X * 0.96 and v9.Y >= ViewportSize.Y * 0.04 then
        return v9.Y <= ViewportSize.Y * 0.96
    end

    return false
end

function t1.Build(_, p7, p8) -- line: 89
    -- upvalues: t2 (copy), v1 (copy), v3 (copy), v4 (copy), ns (copy)
    local Part = Instance.new("Part")

    Part.Name = "CurseHexAnchor"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Shape = Enum.PartType.Ball
    Part.Size = Vector3.new(1, 1, 1) * p7 * 2

    local v11 = math.max(p8 * 0.1, 0.12)
    local t5 = {}
    local t6 = {}

    for _, v12 in ipairs(t2) do
        local t7 = {
            Points = {},
            Reach = {},
            Spec = v12,
            Phase = math.random() * 3.141592653589793 * 2
        }

        for i = 0, v12.Points - 1 do
            local Attachment = Instance.new("Attachment")

            Attachment.Parent = Part
            t7.Points[i] = Attachment
            t7.Reach[i] = v12.Radius * (0.86 + math.random() * 0.26)
        end

        local t8 = {}

        for _ = 1, v12.Gaps do
            t8[math.random(0, v12.Points - 1)] = true
        end

        for j = 0, v12.Points - 1 do
            if not t8[j] then
                local v13 = math.random() < v12.Rose
                local v14 = v11 * (0.45 + math.random() * 1.05) * v12.Radius
                local v15 = v11 * (0.45 + math.random() * 1.05) * v12.Radius
                local Beam = Instance.new("Beam")

                Beam.Attachment0 = t7.Points[j]
                Beam.Attachment1 = t7.Points[(j + 1) % v12.Points]
                Beam.FaceCamera = true
                Beam.Segments = 1
                Beam.Width0 = v14
                Beam.Width1 = v15
                Beam.LightEmission = 0.45
                Beam.LightInfluence = 0
                Beam.Brightness = 1.3
                Beam.Color = ColorSequence.new(if v13 then v3 else v1)
                Beam.Transparency = NumberSequence.new(1)
                Beam.Parent = Part
                table.insert(t6, {
                    Beam = Beam,
                    Rest = 0.05 + math.random() * 0.4
                })
            end
        end

        table.insert(t5, t7)
    end

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxasset://textures/particles/smoke_main.dds"
    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Sphere
    ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
    ParticleEmitter.ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward
    ParticleEmitter.Rate = 40
    ParticleEmitter.Speed = NumberRange.new(p7 * 1.1, p7 * 1.4)
    ParticleEmitter.Lifetime = NumberRange.new(0.45, 0.6)
    ParticleEmitter.Size = ns(0, p8 * 0.35, 1, p8 * 0.12)
    ParticleEmitter.Transparency = ns(0, 1, 0.3, 0.35, 1, 0.6)
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.RotSpeed = NumberRange.new(-90, 90)
    ParticleEmitter.Color = ColorSequence.new(v4)
    ParticleEmitter.LightEmission = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Parent = Part

    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Texture = "rbxassetid://6490035152"
    ParticleEmitter2.Shape = Enum.ParticleEmitterShape.Sphere
    ParticleEmitter2.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
    ParticleEmitter2.ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward
    ParticleEmitter2.Rate = 28
    ParticleEmitter2.Speed = NumberRange.new(p7 * 1.2, p7 * 1.6)
    ParticleEmitter2.Lifetime = NumberRange.new(0.4, 0.55)
    ParticleEmitter2.Size = ns(0, p8 * 0.12, 1, 0)
    ParticleEmitter2.Transparency = ns(0, 0.2, 1, 0.6)
    ParticleEmitter2.Color = ColorSequence.new(v1, v3)
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.Parent = Part

    return Part, t5, t6, { ParticleEmitter, ParticleEmitter2 }
end

function t1.Burst(_, p10, p11) -- line: 177
    -- upvalues: Debris (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), ns (copy), burstEmitter (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "CurseHexBurst"
    Attachment.Parent = p10
    Debris:AddItem(Attachment, 2.5)

    local v16 = math.clamp(p11, 1.5, 6)
    local v17 = burstEmitter(Attachment, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        Drag = 3,
        LightEmission = 0,
        Shape = Enum.ParticleEmitterShape.Sphere,
        Speed = NumberRange.new(v16 * 1.6, v16 * 3),
        Lifetime = NumberRange.new(0.6, 0.9),
        Size = ns(0, v16 * 0.5, 1, v16 * 1.6),
        Transparency = ns(0, 0.25, 1, 1),
        RotSpeed = NumberRange.new(-60, 60),
        Color = ColorSequence.new(v4)
    })
    local v19 = burstEmitter(Attachment, {
        Texture = "rbxasset://textures/particles/fire_main.dds",
        ZOffset = 0.5,
        Speed = NumberRange.new(v16 * 1.5, v16 * 3),
        SpreadAngle = Vector2.new(35, 35),
        EmissionDirection = Enum.NormalId.Top,
        Acceleration = Vector3.new(0, v16 * 2, 0),
        Lifetime = NumberRange.new(0.4, 0.7),
        Size = ns(0, v16 * 0.5, 0.3, v16 * 0.9, 1, 0),
        Transparency = ns(0, 0.1, 1, 1),
        Rotation = NumberRange.new(-20, 20),
        Color = ColorSequence.new(v1, v2)
    })
    local v20 = burstEmitter(Attachment, {
        Texture = "rbxassetid://10176632695",
        ZOffset = -1,
        Lifetime = NumberRange.new(0.5, 0.62),
        Size = ns(0, v16 * 0.5, 1, v16 * 3),
        Transparency = ns(0, 0.05, 0.5, 0.45, 1, 1),
        Color = ColorSequence.new(v1, v3)
    })
    local v21 = burstEmitter(Attachment, {
        Texture = "rbxassetid://122774206578249",
        Drag = 2,
        ZOffset = 0.6,
        Shape = Enum.ParticleEmitterShape.Sphere,
        Speed = NumberRange.new(v16 * 0.8, v16 * 2),
        Lifetime = NumberRange.new(0.5, 0.8),
        Size = ns(0, 0, 0.3, v16 * 0.45, 1, 0),
        Color = ColorSequence.new(Color3.fromRGB(255, 228, 246))
    })

    v17:Emit(12)
    v19:Emit(10)
    v20:Emit(1)
    v21:Emit(8)
    task.delay(0.09, function() -- line: 231
        -- upvalues: v20 (copy)
        if v20.Parent then
            v20:Emit(1)
        end
    end)
end

function t1.PlaySound(p12) -- line: 238
    p12.Modules.Sound.Play("CursedHex")
end

function t1.Fire(p13, p14, p15, p16) -- line: 244
    -- upvalues: RunService (copy)
    local pendingMutation = p14.pendingMutation
    local v22 = p14.model and p14.model.PrimaryPart
    local v23, v24, v25, v26, t11, v27

    if not pendingMutation or not v22 or p14.curse or p14.fighting then
        return
    else
        local v29 = math.max(v22.Size.X, v22.Size.Y, v22.Size.Z)

        v23 = v29 * 0.5

        local v30

        v24, v25, v26, v30 = p13:Build(v23 * 2.6, v29)
        v24.CFrame = CFrame.new(v22.Position)
        v24.Parent = workspace

        local v31 = p13.Cinematic.Sub.MutationStrike:Pace(0.85, p15, p16)

        t11 = {
            Connection = false,
            Shown = false,
            Anchor = v24,
            Emitters = v30,
            Started = os.clock(),
            Time = 0.85 * v31
        }
        p14.curse = t11
        v27 = if math.random() < 0.5 then -2.6 else 2.6
    end

    local Heartbeat = RunService.Heartbeat

    t11.Connection = Heartbeat:Connect(function() -- line: 262
        -- upvalues: p13 (copy), p14 (copy), pendingMutation (copy), v23 (ref), v24 (ref), v25 (ref), v26 (ref), t11 (ref), v27 (ref)
        local model = p14.model

        model = model and model.Parent and model.PrimaryPart

        if p14.curse ~= t11 or not model then
            p13:Cancel(p14, t11)

            return
        end

        local v32 = os.clock() - t11.Started
        local v34 = math.min(v32 / t11.Time, 1)
        local v35 = v23 * (v34 * -2 * v34 * v34 + 2.6)
        local CurrentCamera = workspace.CurrentCamera
        local v36 = if CurrentCamera then CFrame.lookAt(model.Position, CurrentCamera.CFrame.Position) else CFrame.new(model.Position)

        v24.CFrame = v36

        for _, v37 in ipairs(v25) do
            local Points = v37.Spec.Points
            local v38 = v37.Phase + v32 * v27 * v37.Spec.Spin

            for i = 0, Points - 1 do
                local v39 = i / Points * 3.141592653589793 * 2 + v38
                local v40 = v35 * v37.Reach[i]

                v37.Points[i].Position = Vector3.new(math.cos(v39) * v40, math.sin(v39) * v40, 0)
            end
        end

        if not t11.Shown then
            local v45 = math.min(v32 / 0.15, 1)

            for _, v46 in ipairs(v26) do
                v46.Beam.Transparency = NumberSequence.new(1 - (1 - v46.Rest) * v45)
            end

            t11.Shown = v45 >= 1
        end

        if v34 >= 1 then
            p13:Land(p14, t11, pendingMutation)
        end
    end)
end

function t1.Land(p17, p18, p19, p20) -- line: 299
    -- upvalues: v1 (copy)
    p17:Cancel(p18, p19)

    if p18.pendingMutation ~= p20 then
        return
    end

    p18.pendingMutation = nil

    local MutationStrike = p17.Cinematic.Sub.MutationStrike

    if not (MutationStrike:Swap(p18, p20) and p18.model.PrimaryPart) then
        return
    end

    local PrimaryPart = p18.model.PrimaryPart

    p17:Burst(PrimaryPart, (math.max(PrimaryPart.Size.X, PrimaryPart.Size.Y)))

    local v47 = p17.Config.MutationConfig.Get(p20)

    MutationStrike:ShowMutatedText(PrimaryPart, if v47 then v47.SurfaceColor else v1)
    p17:PlaySound()
end

function t1.Cancel(_, p22, p23) -- line: 320
    -- upvalues: Debris (copy)
    p23 = p23 or p22.curse

    if not p23 then
        return
    end

    if p22.curse == p23 then
        p22.curse = nil
    end

    if p23.Connection then
        p23.Connection:Disconnect()
        p23.Connection = false
    end

    local Anchor = p23.Anchor

    if Anchor.Parent then
        for _, v49 in ipairs(p23.Emitters) do
            v49.Enabled = false
        end

        for _, child in ipairs(Anchor:GetChildren()) do
            if child:IsA("Beam") then
                child:Destroy()
            end
        end

        Debris:AddItem(Anchor, 0.7)
    end
end

return t1
