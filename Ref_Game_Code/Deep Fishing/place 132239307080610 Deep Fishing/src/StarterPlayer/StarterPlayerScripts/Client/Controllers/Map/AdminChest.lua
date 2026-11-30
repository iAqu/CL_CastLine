-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local t1 = {
    Playing = false,
    Settings = function(p1) -- Settings | line: 17
        return p1.Config.AdminChestConfig
    end,
    Sound = function(p2, p3) -- Sound | line: 21
        local v1 = p2:Settings().Sounds[p3]

        if v1 then
            p2.Controllers.Sound:Play(v1)
        end
    end
}

local function animate(p4, p5, p6, p7) -- line: 29
    -- upvalues: RunService (copy), TweenService (copy)
    local elapsed = os.clock()

    while true do
        local v3 = math.min((os.clock() - elapsed) / p4, 1)

        p7(TweenService:GetValue(v3, p5, p6), v3)

        if v3 >= 1 then
            break
        end

        RunService.Heartbeat:Wait()
    end
end

local function effectPart(p8, p9, p10) -- line: 41
    local Part = Instance.new("Part")

    Part.Name = p8
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Size = p9
    Part.CFrame = p10

    return Part
end

function t1.Beam(p11, p12, p13) -- line: 57
    -- upvalues: TweenService (copy), Debris (copy)
    local Visual = p11:Settings().Visual
    local v4 = p12 - p13.Y
    local v7 = Vector3.new(Visual.RingStartSize * 2, 1, Visual.RingStartSize * 2)
    local v8 = CFrame.new(p13)
    local Part = Instance.new("Part")

    Part.Name = "AdminChestBeam"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Size = v7
    Part.CFrame = v8
    Part.Transparency = 1
    Part.Parent = workspace

    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, 0.2, 0)
    Attachment.Parent = Part

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, v4, 0)
    Attachment2.Parent = Part

    local function column(p14, p15, p16, p17, p18) -- line: 71
        -- upvalues: Part (copy), Attachment (copy), Attachment2 (copy)
        local Beam = Instance.new("Beam")

        Beam.Attachment0 = Attachment
        Beam.Attachment1 = Attachment2
        Beam.Texture = p14
        Beam.TextureMode = Enum.TextureMode.Wrap
        Beam.TextureLength = p16
        Beam.TextureSpeed = p17
        Beam.Color = ColorSequence.new(p15)
        Beam.LightEmission = 1
        Beam.LightInfluence = 0
        Beam.Brightness = 1.4
        Beam.FaceCamera = true
        Beam.Segments = 1
        Beam.Transparency = p18
        Beam.Width0 = 0
        Beam.Width1 = 0
        Beam.Parent = Part

        return Beam
    end

    local v9 = column("rbxassetid://5310883966", Visual.BeamColor, 18, -2.2, NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.15),
        NumberSequenceKeypoint.new(0.6, 0.35),
        NumberSequenceKeypoint.new(1, 1)
    }))
    local v10 = column("rbxassetid://10171855090", Visual.BeamSleeveColor, 26, -1.2, NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.55),
        NumberSequenceKeypoint.new(0.7, 0.75),
        NumberSequenceKeypoint.new(1, 1)
    }))
    local BeamWidth = Visual.BeamWidth
    local v11 = TweenInfo.new(Visual.BeamInTime, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

    TweenService:Create(v9, v11, {
        Width0 = BeamWidth,
        Width1 = BeamWidth * 0.5
    }):Play()
    TweenService:Create(v10, v11, {
        Width0 = BeamWidth * Visual.BeamSleeve,
        Width1 = BeamWidth * 0.9
    }):Play()

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxassetid://10176632695"
    ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top
    ParticleEmitter.Speed = NumberRange.new(0.01)
    ParticleEmitter.Color = ColorSequence.new(Visual.BeamSleeveColor)
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 6, 3),
        NumberSequenceKeypoint.new(1, 34, 12)
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.45),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Lifetime = NumberRange.new(1.2, 2)
    ParticleEmitter.Rate = Visual.FootRippleRate
    ParticleEmitter.Parent = Attachment

    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Texture = "rbxassetid://122774206578249"
    ParticleEmitter2.EmissionDirection = Enum.NormalId.Top
    ParticleEmitter2.Shape = Enum.ParticleEmitterShape.Disc
    ParticleEmitter2.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
    ParticleEmitter2.Speed = NumberRange.new(3, 9)
    ParticleEmitter2.SpreadAngle = Vector2.new(15, 15)
    ParticleEmitter2.Acceleration = Vector3.new(0, 5, 0)
    ParticleEmitter2.Drag = 0.6
    ParticleEmitter2.Color = ColorSequence.new(Visual.BeamColor)
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.25, 2.2, 1),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter2.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter2.Rotation = NumberRange.new(0, 360)
    ParticleEmitter2.RotSpeed = NumberRange.new(-40, 40)
    ParticleEmitter2.Lifetime = NumberRange.new(1, 2.2)
    ParticleEmitter2.Rate = Visual.FootGlintRate
    ParticleEmitter2.Parent = Part

    return function() -- line: 155
        -- upvalues: Part (copy), v9 (copy), v10 (copy), ParticleEmitter (copy), ParticleEmitter2 (copy), TweenService (copy), Debris (copy)
        local v12 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

        TweenService:Create(v9, v12, {
            Width0 = 0,
            Width1 = 0
        }):Play()
        TweenService:Create(v10, v12, {
            Width0 = 0,
            Width1 = 0
        }):Play()
        ParticleEmitter.Enabled = false
        ParticleEmitter2.Enabled = false
        Debris:AddItem(Part, 2.3)
    end
end

function t1.Trail(p19, p20) -- line: 166
    local Visual = p19:Settings().Visual
    local PrimaryPart = p20.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local v13 = PrimaryPart.Size.X / 2
    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(-v13, 0, 0)
    Attachment.Parent = PrimaryPart

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(v13, 0, 0)
    Attachment2.Parent = PrimaryPart

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.Color = ColorSequence.new(Visual.TrailColor)
    Trail.LightEmission = 1
    Trail.Lifetime = 0.35
    Trail.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.3),
        NumberSequenceKeypoint.new(1, 1)
    })
    Trail.WidthScale = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(1, 0)
    })
    Trail.Parent = PrimaryPart

    return Trail
end

function t1.Splash(p21, p22) -- line: 197
    -- upvalues: TweenService (copy), Debris (copy)
    local Visual = p21:Settings().Visual

    for i = 1, 3 do
        task.delay((i - 1) * 0.2, function() -- line: 201
            -- upvalues: p22 (copy), Visual (copy), i (copy), TweenService (copy), Debris (copy)
            local RingStartSize = Visual.RingStartSize
            local v15 = Vector3.new(0.3, RingStartSize, RingStartSize)
            local v16 = CFrame.new(p22) * CFrame.Angles(0, 0, 1.5707963267948966)
            local Part = Instance.new("Part")

            Part.Name = "AdminChestRing"
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.CastShadow = false
            Part.Size = v15
            Part.CFrame = v16
            Part.Shape = Enum.PartType.Cylinder
            Part.Material = Enum.Material.Neon

            if i == 1 then
                Part.Color = Visual.RingColor
            else
                Part.Color = Color3.new(1, 1, 1)
            end

            Part.Transparency = 0.15
            Part.Parent = workspace

            local v17 = Visual.RingEndSize * (1 - (i - 1) * 0.25)

            TweenService:Create(Part, TweenInfo.new(Visual.RingTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1,
                Size = Vector3.new(0.3, v17, v17)
            }):Play()
            Debris:AddItem(Part, Visual.RingTime + 0.1)
        end)
    end

    local v20 = Vector3.new(Visual.RingStartSize * 2, 1, Visual.RingStartSize * 2)
    local v21 = CFrame.new(p22)
    local Part = Instance.new("Part")

    Part.Name = "AdminChestSpray"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Size = v20
    Part.CFrame = v21
    Part.Transparency = 1
    Part.Parent = workspace

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Enabled = false
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(235, 250, 255))
    ParticleEmitter.LightEmission = 0.3
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, Visual.SpraySize),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Lifetime = NumberRange.new(1.2, 1.9)
    ParticleEmitter.Speed = Visual.SpraySpeed
    ParticleEmitter.SpreadAngle = Vector2.new(30, 30)
    ParticleEmitter.Acceleration = Vector3.new(0, -110, 0)
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top
    ParticleEmitter.Parent = Part
    ParticleEmitter:Emit(Visual.SprayCount)
    Debris:AddItem(Part, 3)
end

function t1.Bubbles(p23, p24, p25) -- line: 243
    -- upvalues: Debris (copy)
    local Visual = p23:Settings().Visual
    local v24 = Vector3.new(Visual.RingStartSize * 2, 1, Visual.RingStartSize * 2)
    local v25 = CFrame.new(p24)
    local Part = Instance.new("Part")

    Part.Name = "AdminChestBubbles"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Size = v24
    Part.CFrame = v25
    Part.Transparency = 1
    Part.Parent = workspace

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Color = ColorSequence.new(Color3.new(1, 1, 1))
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1.5),
        NumberSequenceKeypoint.new(1, 3)
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.3),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Lifetime = NumberRange.new(0.8, 1.6)
    ParticleEmitter.Speed = NumberRange.new(4, 12)
    ParticleEmitter.SpreadAngle = Vector2.new(20, 20)
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top
    ParticleEmitter.Rate = Visual.BubbleRate
    ParticleEmitter.Parent = Part
    task.delay(p25, function() -- line: 264
        -- upvalues: ParticleEmitter (copy)
        ParticleEmitter.Enabled = false
    end)
    Debris:AddItem(Part, p25 + 2)
end

function t1.Play(p26) -- line: 270
    local v26 = p26:Settings()
    local AdminAbuse = p26.Modules.World.PrefabFolder.Get("AdminAbuse")
    local Models = AdminAbuse and AdminAbuse:FindFirstChild("Models")
    local v27 = Models and Models:FindFirstChild(v26.ModelName)

    if v27 then
        p26:PlayAt(v27, v27:GetPivot(), v27:GetScale())
    else
        warn(string.format("admin_chest_missing: template=%s", (tostring(v26.ModelName))))
    end
end

function t1.PlayAt(p27, p28, p29, p30, p31) -- line: 286
    -- upvalues: TweenService (copy), animate (copy)
    local v28 = table.clone(p27:Settings().Visual)

    for v29, v30 in pairs(p31 or {}) do
        v28[v29] = v30
    end

    local Water = workspace:FindFirstChild("Water")
    local Water2 = Water and Water:FindFirstChild("Water")

    if not Water2 then
        warn("admin_chest_missing: water")

        return
    end

    if p27.Playing then
        p27.Playing:Destroy()
    end

    local BoundingBox, BoundingBox2 = Water2:GetBoundingBox()
    local v32 = Vector3.new(p29.Position.X, BoundingBox.Position.Y + BoundingBox2.Y / 2, p29.Position.Z)
    local v33 = p29.Position.Y + v28.DropHeight
    local clone = p28:Clone()

    clone.Name = "AdminLuckyChestDrop"

    for _, descendant in ipairs(clone:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end

    local n1 = 0
    local n2 = 0
    local n3 = 0

    local function place(p32) -- line: 318
        -- upvalues: p29 (copy), clone (copy), n1 (ref), n2 (ref), n3 (ref)
        clone:PivotTo(CFrame.new(p29.Position.X, p32, p29.Position.Z) * CFrame.Angles(0, n1, 0) * p29.Rotation * CFrame.Angles(math.rad(n2), 0, (math.rad(n3))))
    end

    clone:ScaleTo(p30 * v28.AppearScale)
    place(v33)
    clone.Parent = workspace
    p27.Playing = clone

    local v38 = p27:Beam(v33, v32)

    p27:Sound("Appear")
    animate(v28.AppearTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out, function(p33, p34) -- line: 333
        -- upvalues: p30 (copy), v28 (copy), v33 (copy), clone (copy), n1 (ref), place (copy), TweenService (copy)
        clone:ScaleTo(p30 * math.max(v28.AppearScale + (1 - v28.AppearScale) * p33, 0.01))
        n1 = TweenService:GetValue(p34, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * 6.283185307179586
        place(v33)
    end)
    clone:ScaleTo(p30)
    n1 = 0
    animate(v28.SkyHoldTime, Enum.EasingStyle.Linear, Enum.EasingDirection.In, function(_, p36) -- line: 341
        -- upvalues: v28 (copy), v33 (copy), n3 (ref), place (copy)
        n3 = math.sin(p36 * 6.283185307179586) * v28.SkyWobble
        place(v33 + math.sin(p36 * 3.141592653589793) * 3)
    end)
    n3 = 0
    p27:Sound("Fall")

    local v42 = p27:Trail(clone)

    animate(v28.FallTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In, function(p37, p38) -- line: 349
        -- upvalues: p29 (copy), v28 (copy), v33 (copy), n1 (ref), place (copy)
        n1 = (1 - (1 - p38) ^ 2) * v28.FallSpinTurns * 6.283185307179586
        place(v33 + (p29.Position.Y - v33) * p37)
    end)
    n1 = 0
    place(p29.Position.Y)

    if v42 then
        v42.Enabled = false
    end

    p27:Sound("Impact")
    p27:Sound("Splash")
    p27:Splash(v32)
    v38()
    animate(v28.FloatTime, Enum.EasingStyle.Linear, Enum.EasingDirection.In, function(_, p40) -- line: 364
        -- upvalues: p29 (copy), v28 (copy), n3 (ref), place (copy)
        local v43 = p40 * v28.FloatTime
        local v47 = v28.FloatDip * math.exp(-3.2 * v43) * math.cos(6.911503837897546 * v43)

        n3 = v28.FloatRock * math.exp(-1.6 * v43) * math.sin(5.654866776461628 * v43)
        place(p29.Position.Y - v47)
    end)
    n3 = 0
    p27:Sound("Sink")
    p27:Bubbles(v32, v28.SinkTime)
    animate(v28.SinkTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In, function(p41) -- line: 374
        -- upvalues: p29 (copy), v28 (copy), n2 (ref), place (copy)
        n2 = p41 * v28.SinkTilt
        place(p29.Position.Y - v28.SinkDepth * p41)
    end)

    if p27.Playing == clone then
        p27.Playing = false
    end

    clone:Destroy()
end

function t1.Init(p42) -- line: 385
    -- upvalues: Exact (copy)
    local v51 = p42:Settings()

    workspace:GetAttributeChangedSignal(v51.Attribute):Connect(function() -- line: 387
        -- upvalues: p42 (copy), v51 (copy), Exact (copy)
        local Attribute = workspace:GetAttribute(v51.Attribute)

        if type(Attribute) == "number" and not (Exact() - Attribute > v51.LateJoinSeconds) then
            task.spawn(p42.Play, p42)
        end
    end)
end

return t1
