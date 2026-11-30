-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local t1 = {}
local t2 = {
    High = 1,
    Medium = 0.6,
    Low = 0.35
}
local v1 = Color3.new(1, 1, 1)
local v2 = Color3.fromRGB(190, 228, 248)
local v3 = Color3.fromRGB(226, 242, 252)
local v4 = Color3.fromRGB(110, 226, 255)
local t3 = {
    Color3.fromRGB(90, 255, 176),
    Color3.fromRGB(80, 214, 255),
    Color3.fromRGB(168, 120, 255)
}
local v5 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, t3[1]),
    ColorSequenceKeypoint.new(0.5, t3[2]),
    ColorSequenceKeypoint.new(1, t3[3])
})
local t4 = {
    SnowRate = 22,
    SnowHeight = 2.2,
    SnowSpread = 4,
    Floes = 26,
    FloeInner = 0.9,
    FloeOuter = 3.4,
    FloeThick = 0.8,
    FloeRise = 0.4,
    FloeFront = 0.75,
    FloeSink = 0.9,
    FloeLife = 9,
    Glaze = 0.6,
    GlazeFill = 0.72,
    Crust = 70,
    CrustLife = 2.6,
    Breath = 14,
    Shards = 110,
    ShardFall = 1.2,
    RoarPitch = 0.72,
    RoarDelay = 0.12,
    FloeSize = { 0.08, 0.22 },
    ShardSpeed = { 1.4, 3.2 }
}
local t5 = {
    Motes = 10,
    RibbonIn = 0.6,
    Coil = 0.85,
    Wave = 0.35,
    Shed = 40,
    ShedLife = 2.4,
    Tint = 0.85,
    Retreat = 0.8,
    Burst = 50,
    SongPitch = 0.9,
    Ribbons = {
        {
            Side = -1,
            Lift = 7.5,
            Width = 0.5,
            Curve = 0.9,
            Color = 1,
            Speed = -0.55,
            Spin = 0.55
        },
        {
            Side = 0.35,
            Lift = 9,
            Width = 0.36,
            Curve = -1.3,
            Color = 2,
            Speed = -0.4,
            Spin = -0.4
        },
        {
            Side = 1,
            Lift = 6.2,
            Width = 0.44,
            Curve = 0.6,
            Color = 3,
            Speed = -0.7,
            Spin = 0.75
        }
    },
    Rings = {
        {
            Delay = 0,
            Reach = 7,
            Life = 1.3
        },
        {
            Delay = 0.15,
            Reach = 9.5,
            Life = 1.55
        },
        {
            Delay = 0.32,
            Reach = 12,
            Life = 1.8
        }
    }
}

local function tier() -- line: 67
    -- upvalues: Players (copy), t2 (copy)
    return t2[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1
end

local function count(p1) -- line: 71
    -- upvalues: Players (copy), t2 (copy)
    return (math.max(1, (math.floor(p1 * (t2[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1)))))
end

local function pinned(p2, p3) -- line: 75
    local Attachment = Instance.new("Attachment")

    Attachment.Parent = p2
    Attachment.WorldPosition = p3

    return Attachment
end

local function bodyHost(p4, p5, p6) -- line: 82
    local Primary = p5.Primary
    local v8 = p4:Host(if Primary and Primary.Parent then Primary.CFrame else CFrame.new(p5.Pose and p5.Pose.Centre or p5.Anchor), p6)

    if Primary then
        v8.Size = Primary.Size * 0.85
    else
        v8.Size = Vector3.new(p5.S, p5.S * 0.4, p5.S * 0.4)
    end

    return v8
end

local function retint(p7, p8, p9, p10, p11) -- line: 90
    -- upvalues: TweenService (copy)
    local Rim = p7.Rim

    if Rim and Rim.Parent then
        TweenService:Create(Rim, TweenInfo.new(p11, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            OutlineColor = p8,
            FillColor = p9,
            FillTransparency = p10
        }):Play()
    end
end

local t6 = {
    Open = function(p12, p13) -- Open | line: 104
        -- upvalues: Players (copy), t2 (copy), v1 (copy), v3 (copy), t4 (copy)
        local TyrantSnow = p12:Host(CFrame.new(p13.Anchor + Vector3.new(0, 1, 0) * p13.S * t4.SnowHeight), "TyrantSnow")

        TyrantSnow.Size = Vector3.new(p13.S * t4.SnowSpread, 0.2, p13.S * t4.SnowSpread)
        p12:Emitter(TyrantSnow, {
            Texture = "rbxassetid://42427179",
            LockedToPart = false,
            Color = { v1, v3 },
            Shape = Enum.ParticleEmitterShape.Box,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
            EmissionDirection = Enum.NormalId.Bottom,
            Lifetime = { 4, 6 },
            Speed = {
                p13.S * 0.05,
                p13.S * 0.12
            },
            SpreadAngle = Vector2.new(25, 25),
            Rotation = { 0, 360 },
            RotSpeed = { -60, 60 },
            Rate = t4.SnowRate * (t2[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1),
            Size = {
                { 0, 0 },
                {
                    0.15,
                    0.9 * p13.V
                },
                {
                    0.85,
                    0.7 * p13.V
                },
                { 1, 0 }
            },
            Transparency = {
                { 0, 0.4 },
                { 0.8, 0.55 },
                { 1, 1 }
            }
        })
    end,
    Slam = function(p14, p15) -- Slam | line: 125
        -- upvalues: Debris (copy), Players (copy), TweenService (copy), t2 (copy), v2 (copy), v3 (copy), t4 (copy)
        local v13 = Random.new()
        local t7 = {}
        local v14 = p15.S * t4.FloeInner
        local v15 = p15.S * t4.FloeOuter

        for _ = 1, math.max(1, (math.floor(t4.Floes * (t2[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1)))) do
            local v18 = v13:NextNumber(0, 6.283185307179586)
            local v21 = v14 + (v15 - v14) * math.sqrt((v13:NextNumber()))
            local v24 = p15.Anchor + Vector3.new(math.cos(v18), 0, (math.sin(v18))) * v21
            local v25 = p15.S * v13:NextNumber(t4.FloeSize[1], t4.FloeSize[2])
            local v26 = v25 * v13:NextNumber(0.55, 1.2)
            local Part = Instance.new("Part")

            Part.Name = "TyrantFloe"
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.CastShadow = false
            Part.Material = Enum.Material.Ice
            Part.Color = v3:Lerp(v2, v13:NextNumber(0, 0.7))
            Part.Transparency = 1
            Part.Size = Vector3.new(v25, t4.FloeThick, v26)

            local v31 = CFrame.Angles(math.rad((v13:NextNumber(-5, 5))), v13:NextNumber(0, 6.283185307179586), (math.rad((v13:NextNumber(-5, 5)))))
            local v32 = CFrame.new(v24.X, p15.Water + t4.FloeThick * 0.3, v24.Z) * v31

            Part.CFrame = v32 - Vector3.new(0, 1, 0) * (t4.FloeThick * 2)
            Part.Parent = p15.Folder
            Debris:AddItem(Part, t4.FloeLife)

            local v35 = (v21 - v14) / math.max(v15 - v14, 1) * t4.FloeFront

            table.insert(t7, {
                Part = Part,
                Rest = v32,
                Delay = v35
            })
            task.delay(v35, function() -- line: 153
                -- upvalues: Part (copy), v32 (copy), TweenService (copy), t4 (copy)
                if Part.Parent then
                    TweenService:Create(Part, TweenInfo.new(t4.FloeRise, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                        Transparency = 0.15,
                        CFrame = v32
                    }):Play()
                end
            end)
        end

        p15.TyrantFloes = t7
        p14:PlaySound("GlacierTyrantCrack", 0.7, 0.9)
    end,
    Freeze = function(p16, p17) -- Freeze | line: 163
        -- upvalues: Players (copy), t2 (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), t4 (copy), bodyHost (copy), retint (copy)
        retint(p17, v4, v3, t4.GlazeFill, t4.Glaze)

        local TyrantCrust = bodyHost(p16, p17, "TyrantCrust")

        p17.TyrantCrust = TyrantCrust
        p16:Emitter(TyrantCrust, {
            Texture = "rbxassetid://10439119562",
            RealTime = true,
            LockedToPart = false,
            Color = { v1, v2 },
            Shape = Enum.ParticleEmitterShape.Box,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            SpreadAngle = Vector2.new(180, 180),
            Lifetime = t4.CrustLife,
            Speed = { 0.2, 0.6 },
            Rotation = { 0, 360 },
            Size = {
                { 0, 0 },
                {
                    0.15,
                    0.55 * p17.V
                },
                {
                    0.85,
                    0.5 * p17.V
                },
                { 1, 0 }
            },
            Transparency = {
                { 0, 0.2 },
                { 0.8, 0.35 },
                { 1, 1 }
            }
        }):Emit((math.max(1, (math.floor(t4.Crust * (t2[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1))))))

        local Pose = p17.Pose

        if Pose then
            local v39 = Pose.Mouth - Pose.Centre
            local v40 = if v39.Magnitude > 0.1 then v39.Unit else Vector3.new(0, 1, 0)
            local _, TyrantBreath = p16:Host(CFrame.lookAt(Pose.Mouth, Pose.Mouth + v40) * CFrame.Angles(-1.5707963267948966, 0, 0), "TyrantBreath")

            p16:Emitter(TyrantBreath, {
                Texture = "rbxasset://textures/particles/smoke_main.dds",
                LockedToPart = false,
                Drag = 1.2,
                Color = { v1, v3 },
                SpreadAngle = Vector2.new(22, 22),
                Lifetime = { 2.2, 3 },
                Speed = {
                    p17.S * 0.35,
                    p17.S * 0.75
                },
                Rotation = { 0, 360 },
                RotSpeed = { -30, 30 },
                Size = {
                    {
                        0,
                        p17.S * 0.12
                    },
                    {
                        0.4,
                        p17.S * 0.3
                    },
                    {
                        1,
                        p17.S * 0.45
                    }
                },
                Transparency = {
                    { 0, 0.35 },
                    { 0.6, 0.6 },
                    { 1, 1 }
                }
            }):Emit((math.max(1, (math.floor(t4.Breath * (t2[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1))))))
        end

        p16:PlaySound("GlacierTyrantCrack", 0.6, 0.75)
    end,
    Unleash = function(p18, p19) -- Unleash | line: 204
        -- upvalues: Players (copy), TweenService (copy), t2 (copy), v1 (copy), v4 (copy), t4 (copy), bodyHost (copy), retint (copy)
        p18:Emitter(p19.TyrantCrust or bodyHost(p18, p19, "TyrantCrust"), {
            Texture = "rbxassetid://10439119562",
            LockedToPart = false,
            Drag = 0.6,
            Color = { v1, v4 },
            Shape = Enum.ParticleEmitterShape.Box,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            SpreadAngle = Vector2.new(180, 180),
            Lifetime = { 0.9, 1.6 },
            Speed = {
                p19.S * t4.ShardSpeed[1],
                p19.S * t4.ShardSpeed[2]
            },
            Acceleration = Vector3.new(0, -p19.S * t4.ShardFall, 0),
            Size = {
                {
                    0,
                    0.9 * p19.V
                },
                {
                    1,
                    0.2 * p19.V
                }
            },
            Transparency = {
                { 0, 0.05 },
                { 0.7, 0.3 },
                { 1, 1 }
            }
        }):Emit((math.max(1, (math.floor(t4.Shards * math.sqrt(p19.V) * (t2[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1))))))

        local Rim = p19.Rim

        if Rim and Rim.Parent then
            Rim.FillColor = v1
            Rim.FillTransparency = 0.3
            retint(p19, v1:Lerp(p19.Tint, 0.6), v1, 1, 0.45)
        end

        local v49 = Random.new()

        for _, v50 in ipairs(p19.TyrantFloes or {}) do
            local Part = v50.Part

            task.delay(v50.Delay * 0.4 + v49:NextNumber(0, 0.15), function() -- line: 230
                -- upvalues: v49 (copy), Part (copy), TweenService (copy), t4 (copy)
                if Part.Parent then
                    local v54 = Part.CFrame * CFrame.Angles(math.rad((v49:NextNumber(-14, 14))), 0, (math.rad((v49:NextNumber(-14, 14)))))

                    TweenService:Create(Part, TweenInfo.new(t4.FloeSink, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Transparency = 1,
                        CFrame = v54 - Vector3.new(0, 1, 0) * t4.FloeThick * 3
                    }):Play()
                end
            end)
        end

        p18:PlaySound("GlacierTyrantShatter", 0.85, 0.9)
        task.delay(t4.RoarDelay, function() -- line: 238
            -- upvalues: p18 (copy), t4 (copy)
            p18:PlaySound("GlacierTyrantFar", 0.75, t4.RoarPitch)
        end)
    end
}
local t10 = {
    Open = function(p20, p21) -- Open | line: 245
        -- upvalues: Players (copy), t2 (copy), t3 (copy), t5 (copy)
        local ElderMotes = p20:Host(CFrame.new(p21.Anchor + Vector3.new(0, 1, 0) * p21.S * 3), "ElderMotes")

        ElderMotes.Size = Vector3.new(p21.S * 3, 0.2, p21.S * 3)
        p20:Emitter(ElderMotes, {
            Texture = "rbxassetid://122774206578249",
            LockedToPart = false,
            Color = {
                t3[1],
                t3[3]
            },
            Shape = Enum.ParticleEmitterShape.Box,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
            EmissionDirection = Enum.NormalId.Bottom,
            Lifetime = { 4, 6 },
            Speed = {
                p21.S * 0.08,
                p21.S * 0.15
            },
            SpreadAngle = Vector2.new(15, 15),
            Rotation = { 0, 360 },
            Rate = t5.Motes * (t2[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1),
            Size = {
                { 0, 0 },
                {
                    0.2,
                    0.8 * p21.V
                },
                {
                    0.8,
                    0.6 * p21.V
                },
                { 1, 0 }
            },
            Transparency = {
                { 0, 0.3 },
                { 0.7, 0.5 },
                { 1, 1 }
            }
        })
    end,
    Slam = function(p22, p23) -- Slam | line: 265
        -- upvalues: v1 (copy), t3 (copy), t5 (copy)
        local ElderAurora = p22:Host(CFrame.new(p23.Anchor), "ElderAurora")
        local v57 = p23.Lat or Vector3.new(1, 0, 0)
        local t11 = {}
        local v58 = p23.Anchor + Vector3.new(0, 1, 0) * p23.S * 0.6

        for v59, v60 in ipairs(t5.Ribbons) do
            local v61 = p23.Anchor + v57 * v60.Side * p23.S * 2.6 + Vector3.new(0, 1, 0) * p23.S * v60.Lift
            local Attachment = Instance.new("Attachment")

            Attachment.Parent = ElderAurora
            Attachment.WorldPosition = v61

            local Attachment2 = Instance.new("Attachment")

            Attachment2.Parent = ElderAurora
            Attachment2.WorldPosition = v58

            local Beam = Instance.new("Beam")

            Beam.Attachment0 = Attachment
            Beam.Attachment1 = Attachment2
            Beam.Texture = "rbxassetid://10171855090"
            Beam.TextureMode = Enum.TextureMode.Stretch
            Beam.TextureSpeed = v60.Speed
            Beam.LightEmission = 1
            Beam.LightInfluence = 0
            Beam.FaceCamera = true
            Beam.Segments = 30
            Beam.Width0 = 0
            Beam.Width1 = 0

            local v62 = t3[v60.Color]
            local v63 = t3[v60.Color % #t3 + 1]

            Beam.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, v63),
                ColorSequenceKeypoint.new(0.5, v62),
                ColorSequenceKeypoint.new(1, v1:Lerp(v62, 0.6))
            })
            Beam.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.2, 0.45),
                NumberSequenceKeypoint.new(0.8, 0.35),
                NumberSequenceKeypoint.new(1, 0.6)
            })
            Beam.Parent = ElderAurora
            table.insert(t11, {
                Beam = Beam,
                Top = Attachment,
                Low = Attachment2,
                Spec = v60,
                Phase = v59 * 2.1,
                Width = p23.S * v60.Width
            })
        end

        p23.ElderRibbons = t11

        local v64

        p22:Animate(60, function(_, p25) -- line: 304
            -- upvalues: p23 (copy), t11 (copy), v58 (copy), v64 (ref), t5 (copy)
            local Pose = p23.Pose
            local v66 = math.clamp(p25 / t5.RibbonIn, 0, 1)
            local v67 = if v64 then math.clamp((p25 - v64) / 0.8, 0, 1) else 0

            if not v64 and p23.ElderEmerged then
                v64 = p25
            end

            for _, v69 in ipairs(t11) do
                if not v69.Retreat then
                    local v70 = v69.Width * v66

                    v69.Beam.Width0 = v70 * 1.6
                    v69.Beam.Width1 = v70 * (1 - v67 * 0.4)
                    v69.Beam.CurveSize0 = p23.S * v69.Spec.Curve * (1 + t5.Wave * math.sin(p25 * 1.3 + v69.Phase))
                    v69.Beam.CurveSize1 = -p23.S * v69.Spec.Curve * 0.6 * (1 + t5.Wave * math.cos(p25 * 1.1 + v69.Phase))

                    if Pose and v67 > 0 then
                        local v75 = v69.Phase + p25 * v69.Spec.Spin * 2
                        local v78 = Vector3.new(math.cos(v75), 0, (math.sin(v75))) * p23.R * t5.Coil

                        v69.Low.WorldPosition = v58:Lerp(Pose.Centre + v78, v67)
                    end
                end
            end
        end)
        p22:PlaySound("AuroraElderFar", 0.55, 0.85)
    end,
    Emerge = function(_, p27) -- Emerge | line: 330
        p27.ElderEmerged = true
    end,
    Freeze = function(p28, p29) -- Freeze | line: 334
        -- upvalues: Players (copy), t2 (copy), t3 (copy), v5 (copy), t5 (copy), bodyHost (copy), retint (copy)
        retint(p29, t3[1], t3[2], t5.Tint, 0.6)
        p28:Emitter(bodyHost(p28, p29, "ElderShed"), {
            Texture = "rbxassetid://122774206578249",
            RealTime = true,
            LockedToPart = false,
            Color = v5,
            Shape = Enum.ParticleEmitterShape.Box,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
            Lifetime = t5.ShedLife,
            Speed = { 0.5, 2 },
            Acceleration = Vector3.new(0, -p29.S * 0.04, 0),
            SpreadAngle = Vector2.new(180, 180),
            Rotation = { 0, 360 },
            RotSpeed = { -40, 40 },
            Size = {
                { 0, 0 },
                {
                    0.2,
                    0.75 * p29.V
                },
                {
                    0.8,
                    0.5 * p29.V
                },
                { 1, 0 }
            },
            Transparency = {
                { 0, 0.15 },
                { 0.7, 0.4 },
                { 1, 1 }
            }
        }):Emit((math.max(1, (math.floor(t5.Shed * (t2[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1))))))
        p28:PlaySound("AuroraElderCrest", 0.75, t5.SongPitch)
    end,
    Unleash = function(p30, p31) -- Unleash | line: 356
        -- upvalues: Players (copy), t2 (copy), v1 (copy), t3 (copy), v5 (copy), t5 (copy), retint (copy)
        for _, v83 in ipairs(p31.ElderRibbons or {}) do
            v83.Retreat = true

            local WorldPosition = v83.Low.WorldPosition
            local WorldPosition2 = v83.Top.WorldPosition
            local Width0, Width1 = v83.Beam.Width0, v83.Beam.Width1

            p30:Animate(t5.Retreat, function(p32) -- line: 362
                -- upvalues: v83 (copy), WorldPosition (copy), WorldPosition2 (copy), Width0 (copy), Width1 (copy)
                local v84 = 1 - (1 - p32) ^ 3

                v83.Low.WorldPosition = WorldPosition:Lerp(WorldPosition2, v84)
                v83.Beam.Width0 = Width0 * (1 - v84)
                v83.Beam.Width1 = Width1 * (1 - v84)
            end, true)
        end

        for _, v85 in ipairs(t5.Rings) do
            task.delay(v85.Delay, function() -- line: 370
                -- upvalues: p30 (copy), p31 (copy), v85 (copy), t3 (copy), t5 (copy)
                if p30:Current() ~= p31 then
                    return
                end

                local v86 = table.find(t5.Rings, v85) or 1

                p30:WaterRing(p31.Anchor, t3[(v86 - 1) % #t3 + 1], p31.S * 0.6, p31.S * v85.Reach + 40, v85.Life, 0.3)
            end)
        end

        local v87 = p31.Pose and p30:Host(CFrame.new(p31.Pose.Centre), "ElderBurst")

        if v87 then
            p30:Emitter(v87, {
                Texture = "rbxassetid://122774206578249",
                LockedToPart = false,
                Drag = 1.4,
                Color = v5,
                SpreadAngle = Vector2.new(180, 180),
                Lifetime = { 1.2, 2 },
                Speed = {
                    p31.S * 0.6,
                    p31.S * 1.4
                },
                Acceleration = Vector3.new(0, p31.S * 0.15, 0),
                Rotation = { 0, 360 },
                RotSpeed = { -120, 120 },
                Size = {
                    { 0, 0 },
                    {
                        0.15,
                        1.1 * p31.V
                    },
                    { 1, 0 }
                },
                Transparency = {
                    { 0, 0.1 },
                    { 0.7, 0.4 },
                    { 1, 1 }
                }
            }):Emit((math.max(1, (math.floor(t5.Burst * math.sqrt(p31.V) * (t2[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1))))))
        end

        retint(p31, v1:Lerp(p31.Tint, 0.6), v1, 1, 0.5)
        p30:PlaySound("AuroraElderBreach", 0.6, 0.85)
    end
}

t1["Glacier Tyrant"] = t6
t1["The Aurora Elder"] = t10

return t1
