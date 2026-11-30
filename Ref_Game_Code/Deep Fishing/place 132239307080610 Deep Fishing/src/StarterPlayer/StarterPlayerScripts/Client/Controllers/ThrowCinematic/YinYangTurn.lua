-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")
local t1 = {
    Lead = 15,
    MinLead = 6
}
local v1 = Color3.fromRGB(255, 206, 110)
local v2 = Color3.fromRGB(255, 246, 222)
local v3 = Color3.fromRGB(14, 14, 20)
local v4 = Color3.fromRGB(226, 228, 245)
local t2 = {
    Yang = {
        RingEmission = 0.3,
        PullTexture = "rbxassetid://6490035152",
        PullEmission = 0.7,
        Sound = "GoldenCastShimmer",
        Ring = v1,
        Pull = v1
    },
    Yin = {
        RingEmission = 0,
        PullTexture = "rbxassetid://124691020584550",
        PullEmission = 0,
        Sound = "Magical_Shield",
        Ring = v3,
        Pull = v3
    }
}

local function ns(...) -- line: 39
    local t3 = { ... }
    local t4 = {}

    for i = 1, #t3, 2 do
        table.insert(t4, NumberSequenceKeypoint.new(t3[i], t3[i + 1]))
    end

    return NumberSequence.new(t4)
end

local function burstEmitter(p1, p2) -- line: 48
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

local function image(p3, p4, p5) -- line: 62
    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = p4
    ImageLabel.ImageColor3 = p5
    ImageLabel.ImageTransparency = 1
    ImageLabel.Parent = p3

    return ImageLabel
end

function t1.CanFire(_, _, p8) -- line: 74
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return true
    end

    local v9 = CurrentCamera:WorldToViewportPoint(p8.Position)
    local ViewportSize = CurrentCamera.ViewportSize

    if v9.Z > 0 and v9.X >= ViewportSize.X * 0.04 and v9.X <= ViewportSize.X * 0.96 and v9.Y >= ViewportSize.Y * 0.04 then
        return v9.Y <= ViewportSize.Y * 0.96
    end

    return false
end

function t1.Build(_, p10, p11, p12) -- line: 86
    -- upvalues: ns (copy)
    local Part = Instance.new("Part")

    Part.Name = "YinYangTurnAnchor"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Shape = Enum.PartType.Ball
    Part.Size = Vector3.new(1, 1, 1) * p11 * 2

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "Seal"
    BillboardGui.Adornee = Part
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = 1000
    BillboardGui.ClipsDescendants = false
    BillboardGui.Size = UDim2.fromScale(1, 1)
    BillboardGui.Parent = Part

    local Ring = p10.Ring
    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = "rbxassetid://88420754247850"
    ImageLabel.ImageColor3 = Ring
    ImageLabel.ImageTransparency = 1
    ImageLabel.Parent = BillboardGui
    ImageLabel.Size = UDim2.fromScale(1, 1)

    local v10 = Color3.new(1, 1, 1)
    local ImageLabel2 = Instance.new("ImageLabel")

    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel2.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel2.BackgroundTransparency = 1
    ImageLabel2.Image = "rbxassetid://101213066706696"
    ImageLabel2.ImageColor3 = v10
    ImageLabel2.ImageTransparency = 1
    ImageLabel2.Parent = BillboardGui
    ImageLabel2.Size = UDim2.fromScale(0.782608695652174, 0.782608695652174)

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = p10.PullTexture

    if p10.PullTexture == "rbxassetid://124691020584550" then
        ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2
        ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Loop
        ParticleEmitter.FlipbookFramerate = NumberRange.new(2, 4)
        ParticleEmitter.FlipbookStartRandom = true
    end

    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Sphere
    ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
    ParticleEmitter.ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward
    ParticleEmitter.Rate = 44
    ParticleEmitter.Speed = NumberRange.new(p11 * 1.2, p11 * 1.7)
    ParticleEmitter.Lifetime = NumberRange.new(0.42, 0.58)
    ParticleEmitter.Size = ns(0, p12 * 0.26, 1, p12 * 0.05)
    ParticleEmitter.Transparency = ns(0, 0.8, 0.3, 0.1, 1, 0.4)
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.RotSpeed = NumberRange.new(-120, 120)
    ParticleEmitter.Color = ColorSequence.new(p10.Pull)
    ParticleEmitter.LightEmission = p10.PullEmission
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Parent = Part

    return Part, BillboardGui, ImageLabel2, ImageLabel, ParticleEmitter
end

function t1.BurstYang(_, p14, p15) -- line: 138
    -- upvalues: Debris (copy), v1 (copy), v2 (copy), ns (copy), burstEmitter (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "YinYangTurnBurst"
    Attachment.Parent = p14
    Debris:AddItem(Attachment, 2.5)

    local v11 = math.clamp(p15, 1.5, 7)
    local v12 = burstEmitter(Attachment, {
        Texture = "rbxassetid://6967022163",
        ZOffset = 0.8,
        Lifetime = NumberRange.new(0.34, 0.46),
        Size = ns(0, 0, 0.22, v11 * 3.4, 1, 0),
        Color = ColorSequence.new(v2)
    })
    local v13 = burstEmitter(Attachment, {
        Texture = "rbxassetid://10439119562",
        Drag = 5,
        LightEmission = 0.55,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Shape = Enum.ParticleEmitterShape.Sphere,
        Speed = NumberRange.new(v11 * 7, v11 * 13),
        Lifetime = NumberRange.new(0.45, 0.8),
        Rotation = NumberRange.new(90),
        Size = ns(0, v11 * 1.05, 1, 0),
        Transparency = ns(0, 0, 1, 0.4),
        Color = ColorSequence.new(v2, v1)
    })
    local v14 = burstEmitter(Attachment, {
        Texture = "rbxassetid://10176632695",
        LightEmission = 0.8,
        ZOffset = -1,
        Lifetime = NumberRange.new(0.55, 0.68),
        Size = ns(0, v11 * 0.6, 1, v11 * 3.6),
        Transparency = ns(0, 0.05, 0.5, 0.4, 1, 1),
        Color = ColorSequence.new(v1)
    })
    local v16 = burstEmitter(Attachment, {
        Texture = "rbxassetid://6490035152",
        Drag = 2,
        LightEmission = 0.7,
        ZOffset = 0.6,
        Shape = Enum.ParticleEmitterShape.Sphere,
        Speed = NumberRange.new(v11 * 0.8, v11 * 2.2),
        Acceleration = Vector3.new(0, v11 * 1.8, 0),
        Lifetime = NumberRange.new(0.7, 1.1),
        Size = ns(0, 0, 0.25, v11 * 0.3, 1, 0),
        Color = ColorSequence.new(v2, v1)
    })

    v12:Emit(1)
    v13:Emit(20)
    v14:Emit(1)
    v16:Emit(14)
    task.delay(0.1, function() -- line: 189
        -- upvalues: v14 (copy)
        if v14.Parent then
            v14:Emit(1)
        end
    end)
end

function t1.BurstYin(_, p17, p18) -- line: 196
    -- upvalues: Debris (copy), v3 (copy), v4 (copy), ns (copy), burstEmitter (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "YinYangTurnBurst"
    Attachment.Parent = p17
    Debris:AddItem(Attachment, 2.5)

    local v17 = math.clamp(p18, 1.5, 7)
    local v19 = burstEmitter(Attachment, {
        Texture = "rbxassetid://124691020584550",
        FlipbookStartRandom = true,
        Drag = 3,
        LightEmission = 0,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
        FlipbookMode = Enum.ParticleFlipbookMode.Loop,
        FlipbookFramerate = NumberRange.new(2, 4),
        Shape = Enum.ParticleEmitterShape.Sphere,
        Speed = NumberRange.new(v17 * 3, v17 * 8),
        Acceleration = Vector3.new(0, -v17 * 5, 0),
        Lifetime = NumberRange.new(0.7, 1.1),
        Size = ns(0, v17 * 0.75, 1, v17 * 0.22),
        Transparency = ns(0, 0, 0.7, 0.2, 1, 1),
        RotSpeed = NumberRange.new(-180, 180),
        Color = ColorSequence.new(v3)
    })
    local v20 = burstEmitter(Attachment, {
        Texture = "rbxassetid://124691020584550",
        LightEmission = 0,
        ZOffset = -0.5,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
        FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
        Lifetime = NumberRange.new(0.6, 0.85),
        Size = ns(0, v17 * 0.8, 1, v17 * 3.2),
        Transparency = ns(0, 0.1, 1, 1),
        Color = ColorSequence.new(v3)
    })
    local v21 = burstEmitter(Attachment, {
        Texture = "rbxassetid://6967022163",
        ZOffset = 0.8,
        Lifetime = NumberRange.new(0.2, 0.28),
        Size = ns(0, 0, 0.3, v17 * 2.4, 1, 0),
        Color = ColorSequence.new(v4)
    })
    local v22 = burstEmitter(Attachment, {
        Texture = "rbxassetid://122774206578249",
        Drag = 2,
        ZOffset = 0.6,
        Shape = Enum.ParticleEmitterShape.Sphere,
        Speed = NumberRange.new(v17 * 0.8, v17 * 2),
        Lifetime = NumberRange.new(0.5, 0.85),
        Size = ns(0, 0, 0.3, v17 * 0.42, 1, 0),
        Color = ColorSequence.new(v4)
    })

    v19:Emit(16)
    v20:Emit(3)
    v21:Emit(1)
    v22:Emit(9)
end

function t1.Fire(p19, p20, p21, p22) -- line: 253
    -- upvalues: RunService (copy), t2 (copy)
    local pendingMutation = p20.pendingMutation
    local v23 = p20.model and p20.model.PrimaryPart
    local v24

    if not pendingMutation or not v23 or p20.turn or p20.fighting then
        return
    else
        v24 = t2[pendingMutation] or t2.Yang
    end

    local v26 = math.max(v23.Size.X, v23.Size.Y, v23.Size.Z, 3)
    local v27, v28, v29, v30, v31 = p19:Build(v24, v26 * 4.6 * 0.5, v26)

    v27.CFrame = CFrame.new(v23.Position)
    v27.Parent = workspace

    local v32 = p19.Cinematic.Sub.MutationStrike:Pace(1, p21, p22)
    local t7 = {
        Connection = false,
        Anchor = v27,
        Pull = v31,
        Started = os.clock(),
        Time = 1 * v32
    }

    p20.turn = t7
    t7.Connection = RunService.Heartbeat:Connect(function() -- line: 269
        -- upvalues: p19 (copy), p20 (copy), pendingMutation (copy), v26 (copy), v27 (copy), v28 (copy), v29 (copy), v30 (copy), t7 (copy)
        local model = p20.model

        model = model and model.Parent and model.PrimaryPart

        if p20.turn ~= t7 or not model then
            p19:Cancel(p20, t7)

            return
        end

        local v33 = os.clock() - t7.Started
        local v35 = math.min(v33 / t7.Time, 1)
        local v36 = v35 * v35 * (3 - v35 * 2)

        v27.CFrame = CFrame.new(model.Position)

        local v37 = v26 * (v36 * -2.8999999999999995 + 4.6)
        local v38 = v26 * (v36 * -2.3 + 3.6)

        v28.Size = UDim2.fromScale(v37, v37)
        v29.Size = UDim2.fromScale(v38 / v37, v38 / v37)
        v29.Rotation = v35 * 1080 * v35 * v35
        v30.Rotation = v35 * -300 * v35

        local v40 = math.min(v33 / 0.14, 1)

        v29.ImageTransparency = 1 - v40 * 0.94
        v30.ImageTransparency = 1 - v40 * 0.96

        if v35 >= 1 then
            p19:Land(p20, t7, pendingMutation)
        end
    end)
end

function t1.Land(p23, p24, p25, p26) -- line: 295
    -- upvalues: v1 (copy), t2 (copy)
    p23:Cancel(p24, p25)

    if p24.pendingMutation ~= p26 then
        return
    end

    p24.pendingMutation = nil

    local MutationStrike = p23.Cinematic.Sub.MutationStrike

    if not (MutationStrike:Swap(p24, p26) and p24.model.PrimaryPart) then
        return
    end

    local PrimaryPart = p24.model.PrimaryPart
    local v41 = math.max(PrimaryPart.Size.X, PrimaryPart.Size.Y)

    if p26 == "Yin" then
        p23:BurstYin(PrimaryPart, v41)
    else
        p23:BurstYang(PrimaryPart, v41)
    end

    local v42 = p23.Config.MutationConfig.Get(p26)

    MutationStrike:ShowMutatedText(PrimaryPart, if v42 then v42.SurfaceColor else v1)
    p23.Modules.Sound.Play((t2[p26] or t2.Yang).Sound)
end

function t1.Cancel(_, p28, p29) -- line: 316
    -- upvalues: Debris (copy)
    p29 = p29 or p28.turn

    if not p29 then
        return
    end

    if p28.turn == p29 then
        p28.turn = nil
    end

    if p29.Connection then
        p29.Connection:Disconnect()
        p29.Connection = false
    end

    local Anchor = p29.Anchor

    if Anchor.Parent then
        p29.Pull.Enabled = false

        local Seal = Anchor:FindFirstChild("Seal")

        if Seal then
            Seal:Destroy()
        end

        Debris:AddItem(Anchor, 0.7)
    end
end

return t1
