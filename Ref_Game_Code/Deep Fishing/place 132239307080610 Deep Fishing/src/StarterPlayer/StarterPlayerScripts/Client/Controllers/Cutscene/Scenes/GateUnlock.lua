-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local Smoothstep = require(game:GetService("ReplicatedStorage").Shared.Modules.Math.Smoothstep)
local lerp = math.lerp
local v1 = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

local function tween(p1, p2, p3) -- line: 58
    -- upvalues: TweenService (copy)
    local tween = TweenService:Create(p1, p2, p3)

    tween:Play()

    return tween
end

return function(p4, p5) -- line: 64
    -- upvalues: TweenService (copy), Debris (copy), Smoothstep (copy), lerp (copy), v1 (copy)
    local Gate, Color = p5.Gate, p5.Color
    local WorldPosition = p5.Slot.WorldPosition
    local v2 = CFrame.new(WorldPosition + Vector3.new(0, 0, 1) * p5.KeyDepth)
    local BoundingBox, BoundingBox2 = Gate:GetBoundingBox()
    local BoundingBoxPosition = BoundingBox.Position
    local v3 = RaycastParams.new()

    v3.FilterType = Enum.RaycastFilterType.Exclude
    v3.FilterDescendantsInstances = {
        p4.Player.Character,
        p4.Folder
    }

    local v4 = WorldPosition - Vector3.new(0, 0, 7)
    local v5 = workspace:Raycast(v4, Vector3.new(0, -30, 0), v3)
    local v6 = if v5 then v5.Position else v4 - Vector3.new(0, BoundingBox2.Y / 2, 0)
    local v8 = p4:CloneRig(CFrame.lookAt(v6, v6 + Vector3.new(0, 0, 1)))

    if not v8 then
        return
    end

    local RodBack = v8.Model:FindFirstChild("RodBack")

    if RodBack then
        RodBack:Destroy()
    end

    p5.SetGate(0)

    local RightUpperArm = v8.Model:FindFirstChild("RightUpperArm")
    local v9 = p4.Joint(RightUpperArm and RightUpperArm:FindFirstChild("RightShoulder"))

    local function flash(p6, p7) -- line: 92
        -- upvalues: p4 (copy), Color (copy)
        local v10 = p4:Anchor(p6, 2)

        local function burst() -- line: 94
            -- upvalues: p7 (copy), v10 (copy), p4 (copy), Color (copy)
            p4:Emitter(v10, {
                Texture = "rbxassetid://6967022163",
                LightEmission = 1,
                LightInfluence = 0,
                Color = ColorSequence.new(Color),
                Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.25, p7),
                    NumberSequenceKeypoint.new(1, 0)
                }),
                Rotation = NumberRange.new(0, 360),
                Lifetime = NumberRange.new(0.3, 0.3),
                Speed = NumberRange.new(0, 0)
            }):Emit(1)
        end

        burst()
        task.delay(0.09, burst)
        p4:Emitter(v10, {
            Texture = "rbxassetid://10176632695",
            LightEmission = 1,
            LightInfluence = 0,
            Color = ColorSequence.new(Color),
            Size = NumberSequence.new(p7 * 0.2, p7 * 1.4),
            Transparency = NumberSequence.new(0.3, 1),
            Lifetime = NumberRange.new(0.5, 0.5),
            Speed = NumberRange.new(0, 0)
        }):Emit(1)
    end

    p4.FadeFrame.BackgroundTransparency = 0
    p4:Letterbox(true, 0.01)

    local v11 = p5.SpawnKey()
    local v12 = v6 + Vector3.new(0, 3.2, 0) + Vector3.new(0, 0, 1.2)
    local n1 = 0
    local v13 = CFrame.new(v12)
    local v14 = v13
    local v15

    if v11 then
        v11.Parent = p4.Folder
        v11:PivotTo(v13)

        local Attachment = Instance.new("Attachment")

        Attachment.Parent = v11.PrimaryPart
        p4:Emitter(Attachment, {
            Texture = "rbxassetid://122774206578249",
            LightEmission = 1,
            LightInfluence = 0,
            Rate = 14,
            FlipbookLayout = Enum.ParticleFlipbookLayout.None,
            Color = ColorSequence.new(Color),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.3, 0.7),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Transparency = NumberSequence.new(0.15, 1),
            Lifetime = NumberRange.new(0.6, 1.1),
            Speed = NumberRange.new(0.5, 2),
            SpreadAngle = Vector2.new(180, 180)
        }).Enabled = true
        v15 = p4:OnStep(function(_, p9) -- line: 147
            -- upvalues: v11 (copy), v12 (copy), n1 (ref), v14 (ref), Smoothstep (copy)
            n1 += p9

            local v16 = Smoothstep(n1 / 2) * 3

            v14 = CFrame.new(v12 + Vector3.new(0, 1, 0) * v16) * CFrame.Angles(0, n1 * 2.5, 0)
            v11:PivotTo(v14)
        end)
    end

    p4:Shot(function(p10) -- line: 154
        -- upvalues: BoundingBoxPosition (copy), v6 (copy), Smoothstep (copy), lerp (copy)
        local v18 = Smoothstep(p10 / 2)
        local v19 = v6 - Vector3.new(0, 0, 1) * lerp(8, 9, v18) + Vector3.new(-1, 0, 0) * lerp(4.5, 4, v18) + Vector3.new(0, 1, 0) * lerp(1.5, 3.5, v18)
        local v20 = (v6 + Vector3.new(0, 4, 0)):Lerp(BoundingBoxPosition + Vector3.new(0, 2, 0), v18)

        return CFrame.lookAt(v19, v20), (lerp(60, 55, v18))
    end)
    p4:Fade(1, 0.25)
    p4:Sound("Twinkle", 1, 0.5)
    p4:Sound("TravelRiser", 0.8, 0.35)
    p4:Pose(v8.Neck, 0.35, 0, 0, 0.8)
    p4:Pose(v9, 1.6, 0, -0.2, 0.8, Enum.EasingStyle.Back)
    p4:Wait(2)

    if v15 then
        v15()
    end

    local v21 = v2 * CFrame.new(0, 0, -3) * p5.KeyAim
    local v22 = v2 * p5.KeyAim
    local Position = v14.Position

    if v11 then
        local v23 = v14
        local n2 = 0
        local v24

        v24 = p4:OnStep(function(_, p12) -- line: 178
            -- upvalues: v11 (copy), v21 (copy), v22 (copy), Position (ref), v23 (copy), n2 (ref), v24 (ref), Smoothstep (copy)
            n2 += p12

            local v25 = if n2 < 0.55 then v23:Lerp(v21, Smoothstep(n2 / 0.55)) else v21:Lerp(v22, 1 - (1 - math.clamp((n2 - 0.55) / 0.3, 0, 1)) ^ 2)

            Position = v25.Position
            v11:PivotTo(v25)

            if n2 >= 0.8500000000000001 then
                v24()
            end
        end)
    end

    p4:Shot(function(_) -- line: 194
        -- upvalues: WorldPosition (copy), Position (ref)
        local v28 = WorldPosition - Vector3.new(0, 0, 5) + Vector3.new(-6, 0, 0) - Vector3.new(0, 0.5, 0)

        return CFrame.lookAt(v28, Position:Lerp(WorldPosition, 0.5)), 50
    end)
    p4:Pose(v9, 0.3, 0, 0, 0.5)
    p4:Sound("TravelWhoosh", 1.1, 0.5)
    p4:Wait(0.7500000000000001)
    p4:Sound("GateKeyLock", 1, 0.8)
    p4:Wait(0.2499999999999999)
    p4:Shot(function(p14) -- line: 205
        -- upvalues: WorldPosition (copy), Smoothstep (copy), lerp (copy)
        local v30 = WorldPosition - Vector3.new(0, 0, 1) * lerp(3.2, 2.6, (Smoothstep(p14 / 0.9))) + Vector3.new(-0.8, 0, 0) + Vector3.new(0, 0.4, 0)

        return CFrame.lookAt(v30, WorldPosition), 45
    end)
    p4:Wait(0.15)

    if v11 then
        local CFrameValue = Instance.new("CFrameValue")

        CFrameValue.Value = v22
        CFrameValue.Changed:Connect(function(p15) -- line: 214
            -- upvalues: v11 (copy)
            if v11.Parent then
                v11:PivotTo(p15)
            end
        end)
        p4:Track(CFrameValue)
        TweenService:Create(CFrameValue, v1, {
            Value = v2 * p5.KeyTurned * p5.KeyAim
        }):Play()
    end

    p4:Wait(0.35)
    flash(WorldPosition - Vector3.new(0, 0, 0.6), 5)
    p4:Sound("Magical_Pop", 0.9, 0.5)
    p4:Wait(0.4)

    if v11 then
        v11:Destroy()
    end

    p4:Shot(function(p16) -- line: 231
        -- upvalues: BoundingBoxPosition (copy), v6 (copy), Smoothstep (copy), lerp (copy)
        local v32 = v6 - Vector3.new(0, 0, 1) * lerp(10, 9.5, (Smoothstep(p16 / 0.9))) - Vector3.new(-4, 0, 0) + Vector3.new(0, 1, 0)

        return CFrame.lookAt(v32, BoundingBoxPosition), 58
    end)

    local n3 = 0
    local v33 = p4:OnStep(function(_, p18) -- line: 237
        -- upvalues: p5 (copy), n3 (ref)
        n3 += p18

        local v35 = math.clamp(1 - n3 / 0.9, 0, 1)

        p5.SetGate(v35 * 0.03 * (math.sin(n3 * 38) * 0.5 + 0.5))
    end)

    p4:Shake(0.012, 3)
    p5.Dust()
    p4:Sound("GateRockHit", 1, 0.8)
    p4:Sound("KrakenRumble", 1.2, 0.4)
    p4:Pose(v8.Neck, 0.2, 0.15, 0, 0.25)
    p4:Wait(0.9)
    v33()
    p5.SetGate(0)

    local Parent = p4:Anchor(BoundingBoxPosition - Vector3.new(0, 0, 1) * (BoundingBox2.Z / 2 + 0.3)).Parent
    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, 1, 0) * BoundingBox2.Y * 0.48
    Attachment.Parent = Parent

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(-0, -1, -0, -0) * BoundingBox2.Y * 0.48
    Attachment2.Parent = Parent

    local Beam = Instance.new("Beam")

    Beam.Attachment0 = Attachment
    Beam.Attachment1 = Attachment2
    Beam.Texture = "rbxassetid://10171855090"
    Beam.TextureMode = Enum.TextureMode.Stretch
    Beam.Color = ColorSequence.new(Color)
    Beam.LightEmission = 1
    Beam.LightInfluence = 0
    Beam.FaceCamera = true
    Beam.Width0 = 0.3
    Beam.Width1 = 0.3
    Beam.Transparency = NumberSequence.new(1)
    Beam.Parent = Parent

    local NumberValue = Instance.new("NumberValue")

    NumberValue.Value = 1
    NumberValue.Changed:Connect(function(p19) -- line: 274
        -- upvalues: Beam (copy)
        Beam.Transparency = NumberSequence.new(p19)
    end)
    p4:Track(NumberValue)
    TweenService:Create(NumberValue, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Value = 0.15
    }):Play()
    p4:Shot(function(p20) -- line: 280
        -- upvalues: BoundingBoxPosition (copy), v6 (copy), Smoothstep (copy), lerp (copy)
        local v40 = Smoothstep(p20 / 0.6)
        local v41 = v6 - Vector3.new(0, 0, 1) * lerp(6, 4.5, v40) + Vector3.new(0, 1, 0) * lerp(2, 2.6, v40)

        return CFrame.lookAt(v41, BoundingBoxPosition), 55
    end)

    local v42 = p4:Sound("GateStoneGrind", 1, 0.7)

    p4:Wait(0.6)
    p4:Shake(0.006, 1.2)

    local NumberValue2 = Instance.new("NumberValue")

    NumberValue2.Changed:Connect(function(p21) -- line: 291
        -- upvalues: p5 (copy), Beam (copy), lerp (copy)
        p5.SetGate(p21)

        local v43 = lerp(0.3, 9, p21)

        Beam.Width0 = v43
        Beam.Width1 = v43
        Beam.Transparency = NumberSequence.new((lerp(0.15, 1, p21 ^ 2)))
    end)
    p4:Track(NumberValue2)
    TweenService:Create(NumberValue2, TweenInfo.new(1.6, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
        Value = 1
    }):Play()
    p4:Shot(function(p22) -- line: 300
        -- upvalues: BoundingBoxPosition (copy), v6 (copy), Smoothstep (copy), lerp (copy)
        local v46 = Smoothstep(p22 / 2.2)
        local v47 = v6 - Vector3.new(0, 0, 1) * lerp(3, 0.5, v46) + Vector3.new(-1, 0, 0) * lerp(1.5, -1.5, v46) + Vector3.new(0, 1, 0) * lerp(6, 7, v46)

        return CFrame.lookAt(v47, BoundingBoxPosition + Vector3.new(0, 0, 6)), 60
    end)

    local v48 = p4:Anchor(BoundingBoxPosition + Vector3.new(0, 0, 2))
    local v49 = p4:Emitter(v48, {
        Texture = "rbxassetid://122774206578249",
        LightEmission = 1,
        LightInfluence = 0,
        Acceleration = Vector3.new(0, 1.5, 0),
        Rate = 12,
        FlipbookLayout = Enum.ParticleFlipbookLayout.None,
        Color = ColorSequence.new(Color),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.3, 0.9),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new(0.2, 1),
        Lifetime = NumberRange.new(1.5, 2.5),
        Speed = NumberRange.new(2, 5),
        SpreadAngle = Vector2.new(70, 50),
        EmissionDirection = Enum.NormalId.Back
    })

    p4:Wait(0.5)
    v49.Enabled = true
    flash(BoundingBoxPosition - Vector3.new(0, 0, 1), 14)
    p4:Punch(0.2, 10, 0.6)

    if p4.GradeFx then
        TweenService:Create(p4.GradeFx, TweenInfo.new(0.6), {
            TintColor = Color3.new(1, 1, 1):Lerp(Color, 0.2)
        }):Play()
    end

    local v51 = p4:Title(p5.Title, p5.Subtitle, Color, {
        Slam = true
    })

    p4:Sound("Magic_Explosion", 1, 0.6)
    p4:Sound("Twinkle", 1.1, 0.5)
    p4:Wait(1.7000000000000002)
    v51(0.4)

    if v42 then
        TweenService:Create(v42, TweenInfo.new(0.4), {
            Volume = 0
        }):Play()
    end

    p4:Shot(function(p23) -- line: 338
        -- upvalues: v6 (copy), v8 (copy), Smoothstep (copy), lerp (copy)
        local v54 = v6 + Vector3.new(0, 0, 1) * lerp(6.3, 5.8, (Smoothstep(p23 / 1.3))) + Vector3.new(0, 4, 0) + Vector3.new(-1.2, 0, 0)

        return CFrame.lookAt(v54, v8.Head.Position - Vector3.new(0, 0.8, 0)), 55
    end)

    local v55 = if v8.IsR15 then p4:LoadAnim(v8.Animator, "rbxassetid://507770677") else nil

    p4:Pose(v9, 0, 0, 0, 0.2)

    if v55 then
        p4:Pose(v8.Neck, 0.1, 0, 0, 0.3)
        p4:Play(v55, 0.2, 0.9, false)
    else
        p4:Pose(v8.Neck, 0.25, 0, 0, 0.3, Enum.EasingStyle.Back)
    end

    p4:Sound("Magical_Pop", 1.15, 0.5)
    p4:Wait(1.3)
    v49.Enabled = false

    local Parent2 = v48.Parent

    if Parent2 then
        Parent2.Parent = workspace
        Debris:AddItem(Parent2, 2.6)
    end

    p4:PlaceCharacter(v8.Root.CFrame)
    p4:Pose(v8.Neck, 0, 0, 0, 0.5)
    p4:Shot(function(p24) -- line: 365
        -- upvalues: BoundingBoxPosition (copy), v6 (copy), Smoothstep (copy), lerp (copy)
        local v57 = v6 - Vector3.new(0, 0, 1) * lerp(6, 5, (Smoothstep(p24 / 1.1))) - Vector3.new(-2.2, 0, 0) + Vector3.new(0, 4, 0)

        return CFrame.lookAt(v57, BoundingBoxPosition + Vector3.new(0, 0, 6)), 55
    end)
    p4:Wait(0.8)

    if v55 then
        v55:Stop(0.3)
    end

    p4:Wait(0.3)
    p5.SetGate(1)
    p4:GlideBack(1.1)
end
