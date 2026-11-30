-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local Smoothstep = require(game:GetService("ReplicatedStorage").Shared.Modules.Math.Smoothstep)
local lerp = math.lerp
local v1 = Color3.fromRGB(150, 225, 240)
local v2 = Color3.fromRGB(125, 105, 75)

local function flat(p1) -- line: 112
    local v3 = Vector3.new(p1.X, 0, p1.Z)

    if v3.Magnitude > 0.001 then
        return v3.Unit
    end

    return (Vector3.new(0, 0, 1))
end

local function middle(p2) -- line: 117
    if p2 and p2:IsA("Model") then
        return p2:GetBoundingBox().Position
    end

    return if p2 and p2:IsA("BasePart") then p2.Position else nil
end

local function tween(p3, p4, p5) -- line: 124
    -- upvalues: TweenService (copy)
    local tween = TweenService:Create(p3, p4, p5)

    tween:Play()

    return tween
end

return function(p6, p7) -- line: 130
    -- upvalues: TweenService (copy), Debris (copy), Smoothstep (copy), lerp (copy), v1 (copy), v2 (copy)
    local Gate = p7.Gate
    local v4 = p6.Player.Character
    local LeafL = Gate:FindFirstChild("LeafL")
    local LeafR = Gate:FindFirstChild("LeafR")

    if not (v4 and LeafL and LeafR) then
        error("roots_awaken_missing_parts")
    end

    p6.FadeFrame.BackgroundTransparency = 0
    p6:Letterbox(true, 0.01)

    local Color, Gold = p7.Color, p7.Gold
    local WaterRestPosition = p7.WaterRest.Position
    local BoundingBox, BoundingBox2 = LeafL:GetBoundingBox()
    local v5 = LeafR:GetBoundingBox()
    local v6 = (BoundingBox.Position + v5.Position) / 2
    local Unit = v5.Position - BoundingBox.Position
    local v8 = Vector3.new(Unit.X, 0, Unit.Z)

    v5 = if v8.Magnitude > 0.001 then v8.Unit else Vector3.new(0, 0, 1)
    v8 = (Vector3.new(0, 1, 0)):Cross(v5)

    local v7 = Vector3.new(v8.X, 0, v8.Z)
    local v10

    if v7.Magnitude > 0.001 then
        Unit = v7.Unit
        v10 = Unit
    else
        v10 = Vector3.new(0, 0, 1)
        Unit = Vector3.new(0, 0, 1)
    end

    if Unit:Dot(WaterRestPosition - v6) < 0 then
        Unit = -Unit
        v10 = Unit
    end

    LeafL = v6 - Vector3.new(0, 1, 0) * (BoundingBox2.Y / 2)
    v7 = BoundingBox2.X
    v8 = math.min(v7, BoundingBox2.Z)

    local v9 = p7.Basin:FindFirstChild("EmblemStone")
    local v11

    if not (v9 and v9:IsA("Model")) then
        if v9 then
            v11 = v9:IsA("BasePart")
        end

        v7 = if not v9 or not v11 then nil else v9.Position
    else
        v7 = v9:GetBoundingBox().Position
    end

    v7 = v7 or WaterRestPosition + Vector3.new(0, 2, 0)
    v11 = p7.Sluice:FindFirstChild("Flow")

    local v12

    if not (v11 and v11:IsA("Model")) then
        if v11 then
            v12 = v11:IsA("BasePart")
        end

        v9 = if not v11 or not v12 then nil else v11.Position
    else
        v9 = v11:GetBoundingBox().Position
    end

    v9 = v9 or p7.Sluice:GetPivot().Position

    local v13 = p7.Sluice:FindFirstChild("PromptAnchor", true)
    local BasePart

    if not (v13 and v13:IsA("Model")) then
        if v13 then
            BasePart = v13:IsA("BasePart")
        end

        v12 = if not v13 or not BasePart then nil else v13.Position
    else
        v12 = v13:GetBoundingBox().Position
    end

    v11 = v12 or v9
    v13 = v9 - WaterRestPosition

    local HumanoidRootPart, _CFrame = v13.X, v13.Z

    BasePart = Vector3.new(HumanoidRootPart, 0, _CFrame)
    v12 = if BasePart.Magnitude > 0.001 then BasePart.Unit else Vector3.new(0, 0, 1)
    v13 = (Vector3.new(0, 1, 0)):Cross(v12)

    local v14 = WaterRestPosition + v12 * 8

    BasePart = p7.Sluice:FindFirstChild("ChannelWater")

    local X, v15, v16

    if BasePart and BasePart:IsA("BasePart") then
        v15 = BasePart.CFrame
        X = BasePart.Size.Z / 2
        v14 = v15 * Vector3.new(0, 0, X)
        _CFrame = BasePart.CFrame
        v16 = -BasePart.Size.Z / 2
        v15 = _CFrame * Vector3.new(0, 0, v16)

        if not ((v14 - WaterRestPosition).Magnitude < (v15 - WaterRestPosition).Magnitude) then
            v14 = v15
        end
    end

    local v17 = RaycastParams.new()

    v17.FilterType = Enum.RaycastFilterType.Exclude
    v17.FilterDescendantsInstances = {
        v4,
        p6.Folder,
        Gate
    }

    local function floorAt(p8) -- line: 170
        -- upvalues: v17 (copy)
        local v18 = workspace:Raycast(p8 + Vector3.new(0, 4, 0), Vector3.new(-0, -30, -0, -0), v17)

        if v18 then
            return v18.Position
        end

        return p8
    end

    HumanoidRootPart = v4:FindFirstChild("HumanoidRootPart")

    local lookAt = WaterRestPosition - v11
    local v19 = Vector3.new(lookAt.X, 0, lookAt.Z)

    _CFrame = if v19.Magnitude > 0.001 then v19.Unit else Vector3.new(0, 0, 1)
    v4 = v11 + _CFrame * 4

    if HumanoidRootPart and (HumanoidRootPart.Position - v11).Magnitude <= 16 then
        v4 = HumanoidRootPart.Position
    end

    _CFrame = workspace:Raycast(v4 + Vector3.new(0, 4, 0), Vector3.new(-0, -30, -0, -0), v17)

    if _CFrame then
        v4 = _CFrame.Position
    end

    lookAt = CFrame.lookAt

    local Z3 = v11 - v4
    local v20
    local v22 = Vector3.new(Z3.X, 0, Z3.Z)

    v16 = if v22.Magnitude > 0.001 then v22.Unit else Vector3.new(0, 0, 1)
    v15 = p6:CloneRig(lookAt(v4, v4 + v16))

    if not v15 then
        error("roots_awaken_no_rig")
    end

    local RodBack = v15.Model:FindFirstChild("RodBack")

    if RodBack then
        RodBack:Destroy()
    end

    p7.SetGate(0)
    p7.LightBasin(false)
    p7.LightGate(false)
    p7.SetBasin(p7.From)
    p6:HideOthers()

    local function cut(p9) -- line: 195
        -- upvalues: p6 (copy)
        p6:Shot(p9)
        p6:Punch(0, 8, 0.25)
    end

    local v23 = WaterRestPosition - v12 * 11 + v13 * 3 + Vector3.new(0, 6, 0)
    local v24 = WaterRestPosition + v12 * 3 + Vector3.new(0, 1, 0)
    local v25 = p7.Rise * (1 - p7.From) * 0.5

    p6:Shot(function(p10) -- line: 203
        -- upvalues: v23 (copy), v24 (copy), v25 (copy), Smoothstep (copy)
        local v26 = Smoothstep(p10 / 2.6)

        return CFrame.lookAt(v23:Lerp(v24, 0.06 * v26) + Vector3.new(0, 1, 0) * v25 * v26, v24), 50
    end)
    p6:Fade(1, 0.25)
    p7.SetBasin(1, 2.6)
    v19 = p6:Anchor(v14 + Vector3.new(0, 0.3, 0))
    X = p6:Emitter(v19, {
        Texture = "rbxassetid://16865903588",
        LightEmission = 0.3,
        LightInfluence = 0.7,
        Acceleration = Vector3.new(0, -40, 0),
        Drag = 1,
        Color = ColorSequence.new(v1),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.35),
            NumberSequenceKeypoint.new(1, 0.1)
        }),
        Transparency = NumberSequence.new(0.1, 1),
        Lifetime = NumberRange.new(0.5, 0.8),
        Speed = NumberRange.new(6, 10),
        SpreadAngle = Vector2.new(30, 30),
        EmissionDirection = Enum.NormalId.Top
    })

    local v27 = p6:Emitter(v19, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.2,
        LightInfluence = 0.8,
        Drag = 2,
        Color = ColorSequence.new(v1),
        Size = NumberSequence.new(1.5, 3.5),
        Transparency = NumberSequence.new(0.6, 1),
        Lifetime = NumberRange.new(0.8, 1.2),
        Speed = NumberRange.new(1, 3),
        SpreadAngle = Vector2.new(60, 60),
        EmissionDirection = Enum.NormalId.Top
    })

    X:Emit(26)
    v27:Emit(6)
    p6:Sound("U9WaterRush", 1, 0.5)
    p6:Pose(v15.Neck, -0.25, 0, 0, 0.6)
    p6:Wait(1.3)
    X:Emit(18)
    v27:Emit(4)
    p6:Sound("U9WaterSurge", 1.05, 0.35)
    p6:Wait(1.3)

    local v28 = v7 + v13 * 7 - v12 * 2 + Vector3.new(0, 1.2, 0)
    local v29 = v7 + Vector3.new(0, 0.8, 0)

    p6:Shot(function(p11) -- line: 249
        -- upvalues: v28 (copy), v29 (copy), Smoothstep (copy)
        return CFrame.lookAt(v28:Lerp(v29, 0.03 * Smoothstep(p11 / 1)), v29), 40
    end)
    p6:Punch(0, 8, 0.25)
    v16 = p6:Emitter(p6:Anchor(v7 + Vector3.new(0, 2.1, 0)), {
        Texture = "rbxassetid://1053546634",
        LightEmission = 1,
        LightInfluence = 0,
        Acceleration = Vector3.new(0, 3, 0),
        Rate = 14,
        Color = ColorSequence.new(Color, Gold),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.3, 0.45),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new(0.2, 1),
        Lifetime = NumberRange.new(1.2, 1.8),
        Speed = NumberRange.new(0.5, 1.5),
        SpreadAngle = Vector2.new(180, 180)
    })
    p6:Wait(0.15)
    p7.LightBasin(true)
    v16.Enabled = true
    p6:Sound("U11GenCraftChime", 1, 0.5)
    p6:Sound("U9Shimmer", 1, 0.4)
    p6:Wait(0.85)
    v16.Enabled = false

    local PointLight = v6 - WaterRestPosition
    local v21 = Vector3.new(PointLight.X, 0, PointLight.Z)

    v20 = if v21.Magnitude > 0.001 then v21.Unit else Vector3.new(0, 0, 1)
    Z3 = WaterRestPosition + v20 * 10.5
    v22 = workspace:Raycast(Z3 + Vector3.new(0, 4, 0), Vector3.new(-0, -30, -0, -0), v17)

    if v22 then
        Z3 = v22.Position
    end

    local v31 = Z3 + Vector3.new(0, 0.5, 0)

    Z3 = LeafL + Unit * 2.5 + Vector3.new(0, 2, 0)
    v22 = workspace:Raycast(Z3 + Vector3.new(0, 4, 0), Vector3.new(-0, -30, -0, -0), v17)

    if v22 then
        Z3 = v22.Position
    end

    local v32 = Z3 + Vector3.new(0, 0.5, 0)

    v16 = v32 - v31
    Z3 = Vector3.new(v16.X, 0, v16.Z)
    Gate = if Z3.Magnitude > 0.001 then Z3.Unit else Vector3.new(0, 0, 1)
    v16 = p6:Anchor(v31)

    local Parent = v16.Parent

    v21 = {
        Texture = "rbxassetid://6490035152",
        LightEmission = 1,
        LightInfluence = 0,
        Rate = 70,
        Color = ColorSequence.new(Gold, Color)
    }

    local new = NumberSequence.new
    local v30 = NumberSequenceKeypoint.new(0, 1.3)
    local v33 = NumberSequenceKeypoint.new
    local t1 = {}

    v21.Size = new({
        v30,
        v33(1, 0)
    })
    v21.Transparency = NumberSequence.new(0.15, 1)
    v21.Lifetime = NumberRange.new(0.4, 0.7)
    v21.Speed = NumberRange.new(0, 0)
    v22 = p6:Emitter(v16, v21)
    v20 = p6:Emitter(v16, {
        Texture = "rbxassetid://1053546634",
        LightEmission = 1,
        LightInfluence = 0,
        Acceleration = Vector3.new(0, 2, 0),
        Rate = 30,
        Color = ColorSequence.new(Color),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.4),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new(0.2, 1),
        Lifetime = NumberRange.new(1.2, 1.8),
        Speed = NumberRange.new(0.5, 1.5),
        SpreadAngle = Vector2.new(180, 180)
    })
    PointLight = Instance.new("PointLight")
    PointLight.Color = Color
    PointLight.Brightness = 0.55
    PointLight.Range = 12
    PointLight.Shadows = false
    PointLight.Parent = Parent
    v22.Enabled = true
    v20.Enabled = true

    local n1 = 0

    t1[1] = v31
    new = p6:OnStep(function(p12) -- line: 312
        -- upvalues: v31 (copy), v32 (copy), Parent (copy), n1 (ref), t1 (copy)
        n1 += p12

        local v35 = math.clamp(n1 / 1.6, 0, 1)

        t1[1] = v31:Lerp(v32, v35 * v35 * (3 - v35 * 2))
        Parent.CFrame = CFrame.new(t1[1])
    end)

    local v36 = v31 - Gate * 7 + Vector3.new(0, 3, 0)

    p6:Shot(function(p13, p14) -- line: 319
        -- upvalues: Gate (ref), t1 (copy), v36 (ref), Smoothstep (copy), lerp (copy)
        v36 = v36:Lerp(t1[1] - Gate * 7 + Vector3.new(0, 3, 0), 1 - math.exp(-5 * p14))

        return CFrame.lookAt(v36, t1[1] + Gate * 6 + Vector3.new(0, 1.5, 0)), (lerp(55, 62, Smoothstep(p13 / 1.6)))
    end)
    p6:Punch(0, 8, 0.25)
    p6:Sound("U11GenCometWhooshA", 1, 0.5)
    p6:Sound("TravelRiser", 0.9, 0.35)
    p6:Pose(v15.Neck, 0, 0.4, 0, 0.6)
    p6:Wait(1.6)
    new()
    v22.Enabled = false
    v20.Enabled = false
    PointLight:Destroy()

    local v42 = LeafL + Unit * 20 + v5 * 4 + Vector3.new(0, 2.5, 0)
    local v43 = v6 + Vector3.new(0, 5, 0)

    p6:Shot(function(p15) -- line: 334
        -- upvalues: v42 (copy), v43 (copy)
        local v45 = math.max(1 - p15 / 0.3, 0)

        return CFrame.lookAt(v42, v43), v45 * 8 * v45 + 58
    end)
    p7.LightGate(true)
    p6:Shake(0.01, 3)

    local n2 = 0

    v33 = p6:OnStep(function(p16) -- line: 341
        -- upvalues: p7 (copy), n2 (ref)
        n2 += p16

        local v47 = math.clamp(1 - n2 / 0.9, 0, 1)

        p7.SetGate(v47 * 0.03 * (math.sin(n2 * 38) * 0.5 + 0.5))
    end)

    for _, v50 in ipairs({ -5, 0, 5 }) do
        p6:Emitter(p6:Anchor(LeafL + Unit * (v8 / 2 + 1) + v5 * (v50 + (math.random() - 0.5)) + Vector3.new(0, 0.5, 0), 3.9), {
            Texture = "rbxasset://textures/particles/smoke_main.dds",
            LightEmission = 0,
            LightInfluence = 1,
            Acceleration = Vector3.new(0, 1, 0),
            Drag = 2,
            Color = ColorSequence.new(v2),
            Size = NumberSequence.new(1.2, 3.5),
            Transparency = NumberSequence.new(0.4, 1),
            Lifetime = NumberRange.new(1, 1.6),
            Speed = NumberRange.new(3, 6),
            SpreadAngle = Vector2.new(70, 70),
            EmissionDirection = Enum.NormalId.Top
        }):Emit(math.random(10, 14))
    end

    p6:Emitter(p6:Anchor(v6 + Vector3.new(0, 1, 0) * (BoundingBox2.Y * 0.45) + Unit, 3.9), {
        Texture = "rbxassetid://1053546634",
        LightEmission = 1,
        LightInfluence = 0,
        Acceleration = Vector3.new(0, -4, 0),
        Drag = 1.5,
        Color = ColorSequence.new(Color),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.5),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new(0.2, 1),
        Lifetime = NumberRange.new(1.4, 2.2),
        Speed = NumberRange.new(1, 3),
        SpreadAngle = Vector2.new(180, 180)
    }):Emit(28)
    p6:Sound("GateRockHit", 1, 0.8)
    p6:Sound("KrakenRumble", 1.2, 0.4)
    p6:Wait(0.9)
    v33()
    p7.SetGate(0)
    v22 = p6:Anchor(v6 + Unit * (v8 / 2 + 0.3)).Parent
    v33 = Instance.new("Attachment")
    v33.Position = Vector3.new(0, 1, 0) * BoundingBox2.Y * 0.48
    v33.Parent = v22

    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(-0, -1, -0, -0) * BoundingBox2.Y * 0.48
    Attachment.Parent = v22

    local Beam = Instance.new("Beam")

    Beam.Attachment0 = v33
    Beam.Attachment1 = Attachment
    Beam.Texture = "rbxassetid://10171855090"
    Beam.TextureMode = Enum.TextureMode.Stretch
    Beam.Color = ColorSequence.new(Gold)
    Beam.LightEmission = 1
    Beam.LightInfluence = 0
    Beam.FaceCamera = true
    Beam.Width0 = 0.3
    Beam.Width1 = 0.3
    Beam.Transparency = NumberSequence.new(1)
    Beam.Parent = v22
    v33 = Instance.new("NumberValue")
    v33.Value = 1
    v33.Changed:Connect(function(p17) -- line: 404
        -- upvalues: Beam (copy)
        Beam.Transparency = NumberSequence.new(p17)
    end)
    p6:Track(v33)
    TweenService:Create(v33, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Value = 0.15
    }):Play()
    p6:Shot(function(p18) -- line: 409
        -- upvalues: v6 (copy), v10 (ref), Smoothstep (copy), lerp (copy)
        local v51 = Smoothstep(p18 / 0.6)

        return CFrame.lookAt(v6 + v10 * lerp(9, 7.5, v51) + Vector3.new(0, 1, 0), v6), 50
    end)
    p6:Punch(0, 8, 0.25)

    local v52 = p6:Sound("GateStoneGrind", 1, 0.6)

    p6:Pose(v15.Neck, 0.1, 0.6, 0, 0.5)
    p6:Wait(0.6)
    p6:Shake(0.005, 1.2)
    v33 = Instance.new("NumberValue")
    v33.Changed:Connect(function(p19) -- line: 419
        -- upvalues: p7 (copy), Beam (copy), lerp (copy)
        p7.SetGate(p19)

        local v53 = lerp(0.3, 9, p19)

        Beam.Width0 = v53
        Beam.Width1 = v53
        Beam.Transparency = NumberSequence.new((lerp(0.15, 1, p19 ^ 2)))
    end)
    p6:Track(v33)
    Attachment = TweenInfo.new(1.8, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)

    local Neck = {
        Value = 1
    }

    TweenService:Create(v33, Attachment, Neck):Play()
    p6:Shot(function(p20) -- line: 428
        -- upvalues: v6 (copy), v10 (ref), Smoothstep (copy), lerp (copy)
        local v55 = Smoothstep(p20 / 2)
        local v56 = v6 + v10 * lerp(12, 18, v55) + Vector3.new(0, 1, 0) * lerp(2, 7, v55)

        return CFrame.lookAt(v56, v6 + Vector3.new(0, 2, 0)), 60
    end)
    p6:Punch(0, 8, 0.25)
    v33 = p6:Anchor(v6 - v10)
    v33.CFrame = CFrame.lookAt(Vector3.new(0, 0, 0), v10)
    Attachment = p6:Emitter(v33, {
        Texture = "rbxassetid://1053546634",
        LightEmission = 1,
        LightInfluence = 0,
        Acceleration = Vector3.new(0, 1.5, 0),
        Rate = 16,
        Color = ColorSequence.new(Gold, Color),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.3, 0.6),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new(0.2, 1),
        Lifetime = NumberRange.new(1.5, 2.5),
        Speed = NumberRange.new(2, 5),
        SpreadAngle = Vector2.new(60, 40),
        EmissionDirection = Enum.NormalId.Front
    })
    p6:Wait(0.4)
    Attachment.Enabled = true
    p6:Punch(0.15, 10, 0.6)

    local v57, v58

    if p6.GradeFx then
        Neck = p6.GradeFx
        v58 = TweenInfo.new(0.6)
        v57 = {
            TintColor = Color3.new(1, 1, 1):Lerp(Gold, 0.15)
        }
        TweenService:Create(Neck, v58, v57):Play()
    end

    Neck = p6:Title(p7.Title, nil, Color, {
        Slam = true
    })
    p6:Sound("Magic_Explosion", 1, 0.5)
    p6:Sound("Twinkle", 1.1, 0.5)
    p6:Wait(1.6)
    Neck(0.4)
    p6:FadeSound(v52, 0, 0.4, true)
    Neck = v6 - v15.Root.Position
    v58 = Vector3.new(Neck.X, 0, Neck.Z)
    v22 = if v58.Magnitude > 0.001 then v58.Unit else Vector3.new(0, 0, 1)
    v15.Model:PivotTo(CFrame.lookAt(v15.Root.Position, v15.Root.Position + v22))

    local v59 = v22:Cross((Vector3.new(0, 1, 0)))
    local HeadPosition = v15.Head.Position

    p6:Shot(function(p21) -- line: 466
        -- upvalues: v22 (ref), v59 (copy), HeadPosition (copy), Smoothstep (copy), lerp (copy)
        local v60 = Smoothstep(p21 / 1)
        local v61 = HeadPosition + v22 * lerp(6, 5.6, v60) + v59 * 2 + Vector3.new(0, 0.6, 0)

        return CFrame.lookAt(v61, HeadPosition - Vector3.new(0, 0.5, 0)), 40
    end)
    p6:Punch(0, 8, 0.25)
    v58 = if v15.IsR15 then p6:LoadAnim(v15.Animator, "rbxassetid://507770677") else nil
    p6:Pose(v15.Neck, 0.1, 0, 0, 0.3)

    if v58 then
        p6:Play(v58, 0.2, 0.9, false)
    end

    p6:Sound("Magical_Pop", 1.15, 0.5)
    p6:Wait(1)
    Attachment.Enabled = false
    v33 = v33.Parent

    if v33 then
        v33.Parent = workspace
        Debris:AddItem(v33, 2.6)
    end

    p6:PlaceCharacter(v15.Root.CFrame)
    p6:Pose(v15.Neck, 0, 0, 0, 0.5)
    p6:Shot(function(p22) -- line: 487
        -- upvalues: v6 (copy), v4 (ref), v22 (ref), v59 (copy), Smoothstep (copy), lerp (copy)
        local v62 = Smoothstep(p22 / 1.1)
        local v63 = v4 - v22 * lerp(6, 5, v62) - v59 * 2.2 + Vector3.new(0, 4, 0)

        return CFrame.lookAt(v63, v6 + Vector3.new(0, 2, 0)), 55
    end)
    p6:Punch(0, 8, 0.25)
    p6:Sound("U9Shimmer", 0.8, 0.3)
    p6:Wait(0.8)

    if v58 then
        v58:Stop(0.3)
    end

    p6:Wait(0.3)
    p7.SetGate(1)
    p6:GlideBack(1.1)
end
