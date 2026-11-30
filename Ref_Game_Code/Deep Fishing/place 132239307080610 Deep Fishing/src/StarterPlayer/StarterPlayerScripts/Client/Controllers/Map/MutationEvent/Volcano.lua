-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Debris = game:GetService("Debris")
local SoundService = game:GetService("SoundService")
local t1 = {
    Density = 0.26,
    Offset = 0.14,
    Glare = 0.2,
    Haze = 2.6,
    Color = Color3.fromRGB(222, 136, 96),
    Decay = Color3.fromRGB(116, 54, 38)
}
local v1 = Color3.fromRGB(40, 30, 38)
local v2 = Color3.fromRGB(255, 150, 100)
local t2 = {
    2.2, 4.5
}
local t3 = {
    5, 8
}
local t4 = {
    1.3, 2
}
local v3 = Color3.fromRGB(255, 120, 30)
local v4 = Color3.fromRGB(150, 56, 26)
local v5 = Color3.fromRGB(46, 36, 36)
local t5 = {
    1.8, 5
}
local v6 = Color3.fromRGB(215, 196, 255)
local v7 = ColorSequence.new(Color3.fromRGB(255, 225, 130), Color3.fromRGB(255, 110, 35))
local v8 = Random.new()
local t6 = {
    Running = false,
    Flash = 0,
    Atmosphere = t1,
    WaterOn = false,
    FlashGrade = false,
    WallOriginals = false,
    Fx = false,
    Bombs = {},
    Bolt = false,
    BoltGlowHost = false,
    BoltGlow = false,
    Craters = {},
    Cores = {},
    NextSurvey = 0,
    NextEruption = 0,
    NextBolt = 0,
    Opening = false,
    Lighting = {
        ColorCorrection = {
            Offset = true,
            Saturation = 0.04,
            Brightness = -0.03,
            Contrast = 0.06,
            TintColor = Color3.fromRGB(255, 230, 212)
        },
        Lighting = {
            Ambient = Color3.fromRGB(150, 110, 94)
        }
    }
}

local function ns(...) -- line: 123
    local t7 = { ... }
    local t8 = {}

    for i = 1, #t7, 2 do
        table.insert(t8, NumberSequenceKeypoint.new(t7[i], t7[i + 1]))
    end

    return NumberSequence.new(t8)
end

local function between(p1) -- line: 132
    -- upvalues: v8 (copy)
    return v8:NextNumber(p1[1], p1[2])
end

function t6.FxPart(p2, p3) -- line: 136
    local Part = Instance.new("Part")

    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.Neon
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.Shape = p3 or Enum.PartType.Block
    Part.Parent = p2.Fx

    return Part
end

function t6.Burst(_, p5, p6) -- line: 151
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Rotation = NumberRange.new(0, 360)

    for v11, v12 in pairs(p6) do
        ParticleEmitter[v11] = v12
    end

    ParticleEmitter.Parent = p5

    return ParticleEmitter
end

function t6.Detail(p7) -- line: 167
    local EventStage = p7.EventStage

    if EventStage and EventStage.Detail then
        local function v13() -- line: 170
            -- upvalues: EventStage (copy)
            return EventStage:Detail()
        end

        local ok, result = pcall(v13)

        if ok and type(result) == "number" then
            return (math.clamp(result, 0.35, 1))
        end
    end

    return 1
end

function t6.WaterZones(p8) -- line: 181
    local v14 = p8.Controllers and p8.Controllers.ThrowCinematic

    return v14 and v14.Sub and v14.Sub.WaterZones
end

function t6.TintWater(p9, p10, p11) -- line: 186
    -- upvalues: TweenService (copy), v1 (copy), v2 (copy)
    local v15 = p9:WaterZones()

    if v15 then
        if p10 then
            v15:SetOverlay(v1, p11, Enum.EasingDirection.Out, {
                Strength = 0.93,
                TextureColor = v2
            })
        elseif v15.Overlay and v15.Overlay.Color == v1 then
            v15:SetOverlay(nil, p11, Enum.EasingDirection.InOut)
        end
    end

    local Water = workspace:FindFirstChild("Water")
    local WaterWall = Water and Water:FindFirstChild("WaterWall")

    if WaterWall then
        if p10 and not p9.WallOriginals then
            p9.WallOriginals = {}

            for _, descendant in ipairs(WaterWall:GetDescendants()) do
                if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                    local Texture = descendant:FindFirstChildOfClass("Texture")

                    p9.WallOriginals[descendant] = {
                        Color = descendant.Color,
                        Texture = Texture,
                        TextureColor = Texture and Texture.Color3
                    }
                end
            end
        end

        for v16, v17 in pairs(p9.WallOriginals or {}) do
            if v16.Parent then
                local v18 = TweenInfo.new(p11, Enum.EasingStyle.Sine)

                TweenService:Create(v16, v18, {
                    Color = if p10 then v17.Color:Lerp(v1, 0.93) else v17.Color
                }):Play()

                if v17.Texture then
                    TweenService:Create(v17.Texture, v18, {
                        Color3 = if p10 then v17.TextureColor:Lerp(v2, 0.93) else v17.TextureColor
                    }):Play()
                end
            end
        end
    end
end

function t6.StageContainer(_) -- line: 226
    local EventStage_Client = workspace:FindFirstChild("EventStage_Client")

    return EventStage_Client and EventStage_Client:FindFirstChild("Volcano")
end

function t6.Survey(p13) -- line: 233
    local v19 = p13:StageContainer()
    local t12 = {}
    local t13 = {}

    if v19 then
        for _, descendant in ipairs(v19:GetDescendants()) do
            if descendant:IsA("Attachment") and descendant.Name == "Crater" and descendant.Parent:IsA("BasePart") then
                table.insert(t12, {
                    Attachment = descendant,
                    Width = descendant.Parent.Size.X
                })
            elseif descendant:IsA("BasePart") and descendant.Name == "BoltCore" then
                table.insert(t13, descendant)
            end
        end
    end

    p13.Craters = t12
    p13.Cores = t13
end

function t6.BuildPools(p14) -- line: 249
    -- upvalues: v6 (copy), ns (copy)
    p14.Bombs = {}

    for i = 1, 28 do
        local v20 = p14:FxPart(Enum.PartType.Ball)
        local Attachment = Instance.new("Attachment")

        Attachment.Parent = v20

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Parent = v20

        local Trail = Instance.new("Trail")

        Trail.Attachment0 = Attachment
        Trail.Attachment1 = Attachment2
        Trail.Lifetime = 0.6
        Trail.LightEmission = 1
        Trail.LightInfluence = 0
        Trail.FaceCamera = true
        Trail.Color = ColorSequence.new(Color3.fromRGB(255, 190, 80), Color3.fromRGB(150, 40, 12))
        Trail.Transparency = NumberSequence.new(0.1, 1)
        Trail.WidthScale = NumberSequence.new(1, 0.15)
        Trail.Enabled = false
        Trail.Parent = v20
        p14.Bombs[i] = {
            State = "idle",
            T = 0,
            Part = v20,
            Trail = Trail,
            A0 = Attachment,
            A1 = Attachment2
        }
    end

    p14.Bolt = {
        T = 0,
        Active = false,
        Visible = false,
        Segs = {}
    }

    for i = 1, 11 do
        local v21 = p14:FxPart()

        v21.Color = v6
        p14.Bolt.Segs[i] = v21
    end

    p14.BoltGlowHost = p14:FxPart()
    p14.BoltGlow = p14:Burst(p14.BoltGlowHost, {
        Texture = "rbxassetid://6490035152",
        ZOffset = -2,
        Color = ColorSequence.new(Color3.fromRGB(180, 150, 255)),
        Transparency = ns(0, 0.4, 1, 1),
        Size = ns(0, 40, 0.3, 80, 1, 60),
        Lifetime = NumberRange.new(0.3),
        Speed = NumberRange.new(0)
    })
end

function t6.BlastAt(p15, p16, p17) -- line: 291
    -- upvalues: Debris (copy), v7 (copy), ns (copy)
    local v22 = p15:FxPart()

    v22.CFrame = CFrame.new(p16)

    local v23 = p15:Burst(v22, {
        Texture = "rbxassetid://6967022163",
        ZOffset = 2,
        Color = v7,
        Lifetime = NumberRange.new(0.3, 0.42),
        Speed = NumberRange.new(0),
        Size = ns(0, 0, 0.25, p17 * 16, 1, 0)
    })
    local v24 = p15:Burst(v22, {
        Texture = "rbxasset://textures/particles/explosion01_smoke_main.dds",
        LightEmission = 0,
        LightInfluence = 1,
        Drag = 1.2,
        Acceleration = Vector3.new(0, 3, 0),
        Color = ColorSequence.new(Color3.fromRGB(74, 58, 52), Color3.fromRGB(118, 100, 94)),
        Transparency = ns(0, 0.25, 0.6, 0.45, 1, 1),
        Size = ns(0, p17 * 5, 1, p17 * 18),
        Lifetime = NumberRange.new(2, 3.2),
        Speed = NumberRange.new(p17 * 12, p17 * 22),
        SpreadAngle = Vector2.new(28, 28),
        RotSpeed = NumberRange.new(-30, 30)
    })
    local v25 = p15:Burst(v22, {
        Texture = "rbxassetid://8068783649",
        Acceleration = Vector3.new(0, -40, 0),
        Drag = 0.8,
        Color = v7,
        Size = ns(0, p17 * 1.1, 1, 0),
        Lifetime = NumberRange.new(0.9, 1.6),
        Speed = NumberRange.new(math.sqrt(p17) * 26, math.sqrt(p17) * 48),
        SpreadAngle = Vector2.new(40, 40),
        RotSpeed = NumberRange.new(-400, 400)
    })
    local v26 = p15:Burst(v22, {
        Texture = "rbxassetid://10439119562",
        Drag = 3,
        Acceleration = Vector3.new(0, -20, 0),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Color = v7,
        Size = ns(0, p17 * 2.6, 1, 0),
        Lifetime = NumberRange.new(0.35, 0.6),
        Speed = NumberRange.new(math.sqrt(p17) * 46, math.sqrt(p17) * 80),
        SpreadAngle = Vector2.new(22, 22)
    })
    local v27 = p15:Burst(v22, {
        Texture = "rbxassetid://10176632695",
        Color = v7,
        Transparency = ns(0, 0.2, 1, 1),
        Size = ns(0, p17 * 4, 1, p17 * 26),
        Lifetime = NumberRange.new(0.45),
        Speed = NumberRange.new(0)
    })
    local v28 = p15:Detail()

    v23:Emit(1)
    v27:Emit(1)
    v24:Emit((math.ceil(9 * v28)))
    v25:Emit((math.ceil(30 * v28)))
    v26:Emit((math.ceil(12 * v28)))
    task.delay(0.09, function() -- line: 353
        -- upvalues: v23 (copy)
        if v23.Parent then
            v23:Emit(1)
        end
    end)
    Debris:AddItem(v22, 3.5)
end

function t6.Boom(p18, p19, p20) -- line: 361
    -- upvalues: Debris (copy), SoundService (copy), v8 (copy)
    local Mutations = SoundService:FindFirstChild("Mutations")
    local Volcano = Mutations and Mutations:FindFirstChild("Volcano")

    if Volcano and Volcano:IsA("Sound") then
        local v32 = p18:FxPart()

        v32.CFrame = CFrame.new(p19)

        local clone = Volcano:Clone()

        clone.Volume = Volcano.Volume * 1.6 * math.min(p20, 2)
        clone.PlaybackSpeed = v8:NextNumber(0.85, 1.05)
        clone.RollOffMode = Enum.RollOffMode.InverseTapered
        clone.RollOffMinDistance = 60
        clone.RollOffMaxDistance = 900
        clone.Parent = v32
        clone:Play()
        Debris:AddItem(v32, clone.TimeLength + 0.5)
    end
end

function t6.Erupt(p21, p22, p23) -- line: 380
    -- upvalues: t3 (copy), t4 (copy), v3 (copy), v8 (copy)
    local WorldPosition = p22.Attachment.WorldPosition
    local Width = p22.Width
    local v34 = math.clamp(Width / 134, 0.3, 3.2)

    p21:BlastAt(WorldPosition, v34)
    p21:Boom(WorldPosition, v34)

    local v35 = Vector3.new(WorldPosition.X, 15.55, WorldPosition.Z)
    local v38 = Vector3.new(p23.X - WorldPosition.X, 0, p23.Z - WorldPosition.Z)
    local v39 = if v38.Magnitude > 1 then v38.Unit else Vector3.new(1, 0, 0)

    for i = 1, math.max(2, (math.floor(v8:NextInteger(t3[1], t3[2]) * p21:Detail() + 0.5))) do
        local v42

        for _, v43 in ipairs(p21.Bombs) do
            if v43.State == "idle" then
                v42 = v43
                break
            end
        end

        if not v42 then
            break
        end

        local v45 = CFrame.Angles(0, math.rad((v8:NextNumber(-80, 80))), 0):VectorToWorldSpace(v39)
        local v46 = Width * 0.55 + v8:NextNumber(20, 70) * v34 ^ 0.7
        local v47 = v8:NextNumber(3, 5) * math.max(v34, 0.6) ^ 0.8

        v42.Size = v47
        v42.From = WorldPosition
        v42.To = v35 + v45 * v46 + Vector3.new(0, v47 * 0.25, 0)
        v42.Duration = v8:NextNumber(t4[1], t4[2])
        v42.Apex = v8:NextNumber(25, 45) * v34 ^ 0.6
        v42.Spin = Vector3.new(v8:NextNumber(-6, 6), v8:NextNumber(-6, 6), v8:NextNumber(-6, 6))
        v42.T = -(i - 1) * 0.06
        v42.State = "fly"
        v42.Part.Size = Vector3.new(1, 1, 1) * v47
        v42.Part.Color = v3
        v42.Part.Material = Enum.Material.Neon
        v42.A0.Position = Vector3.new(0, v47 * 0.35, 0)
        v42.A1.Position = Vector3.new(0, -v47 * 0.35, 0)
        v42.Part.CFrame = CFrame.new(WorldPosition)
    end

    if (WorldPosition - p23).Magnitude < 520 and not p21:CutsceneActive() then
        p21.Flash = 1
    end
end

function t6.Splash(p24, p25, p26) -- line: 429
    -- upvalues: Debris (copy), v7 (copy), ns (copy)
    local v54 = p24:FxPart()

    v54.Size = Vector3.new(1, 0.2, 1)
    v54.CFrame = CFrame.new(p25.X, 15.75, p25.Z)

    local v56 = math.max(p26 / 2.4, 0.6)

    p24:Burst(v54, {
        Texture = "rbxassetid://10176632695",
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Color = ColorSequence.new(Color3.fromRGB(255, 190, 120)),
        Transparency = ns(0, 0.2, 1, 1),
        Size = ns(0, v56 * 1.5, 1, v56 * 11),
        Lifetime = NumberRange.new(0.6),
        Speed = NumberRange.new(0.01),
        SpreadAngle = Vector2.new(0, 0)
    }):Emit(1)
    p24:Burst(v54, {
        Texture = "rbxassetid://16865903588",
        Acceleration = Vector3.new(0, -45, 0),
        LightEmission = 0.3,
        EmissionDirection = Enum.NormalId.Top,
        Color = ColorSequence.new(Color3.fromRGB(230, 236, 240)),
        Size = ns(0, v56 * 0.5, 1, v56 * 0.15),
        Transparency = ns(0, 0.1, 1, 0.8),
        Lifetime = NumberRange.new(0.5, 0.8),
        Speed = NumberRange.new(v56 * 10, v56 * 18),
        SpreadAngle = Vector2.new(25, 25)
    }):Emit((math.ceil(12 * p24:Detail())))
    p24:Burst(v54, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0,
        LightInfluence = 1,
        Drag = 1,
        EmissionDirection = Enum.NormalId.Top,
        Color = ColorSequence.new(Color3.fromRGB(238, 232, 228)),
        Transparency = ns(0, 0.35, 1, 1),
        Size = ns(0, v56 * 2, 1, v56 * 7),
        Lifetime = NumberRange.new(1.2, 1.8),
        Speed = NumberRange.new(4, 8),
        SpreadAngle = Vector2.new(20, 20),
        RotSpeed = NumberRange.new(-40, 40)
    }):Emit((math.ceil(5 * p24:Detail())))
    p24:Burst(v54, {
        Texture = "rbxassetid://8068783649",
        Acceleration = Vector3.new(0, -35, 0),
        Color = v7,
        Size = ns(0, v56 * 0.6, 1, 0),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(8, 16),
        SpreadAngle = Vector2.new(60, 60),
        RotSpeed = NumberRange.new(-400, 400)
    }):Emit((math.ceil(8 * p24:Detail())))
    Debris:AddItem(v54, 2.2)
end

function t6.ResetBomb(_, p28) -- line: 483
    p28.State = "idle"
    p28.Trail.Enabled = false
    p28.Part.Transparency = 1
    p28.Part.Material = Enum.Material.Neon
    p28.Part.MaterialVariant = ""
end

function t6.StepBombs(p29, p30) -- line: 491
    -- upvalues: v3 (copy), v4 (copy), v5 (copy), v8 (copy)
    for _, v63 in ipairs(p29.Bombs) do
        if v63.State == "fly" then
            v63.T += p30

            if not (v63.T < 0) then
                local v65 = math.min(v63.T / v63.Duration, 1)
                local v68 = v63.From:Lerp(v63.To, v65) + Vector3.new(0, 4 * v63.Apex * v65 * (1 - v65), 0)

                v63.Part.CFrame = CFrame.new(v68) * CFrame.Angles(v63.Spin.X * v63.T, v63.Spin.Y * v63.T, v63.Spin.Z * v63.T)

                if v63.Part.Transparency ~= 0 then
                    v63.Part.Transparency = 0
                    v63.Trail.Enabled = true
                end

                if v65 >= 1 then
                    v63.State = "rest"
                    v63.T = 0
                    v63.Trail.Enabled = false
                    v63.Rest = CFrame.new(v63.To) * CFrame.Angles(v8:NextNumber(0, 6), v8:NextNumber(0, 6), v8:NextNumber(0, 6))
                    v63.Part.CFrame = v63.Rest
                    p29:Splash(v63.To, v63.Size)
                end
            end
        elseif v63.State == "rest" then
            v63.T += p30

            local T = v63.T

            if T < 0.52 then
                v63.Part.Color = v3:Lerp(v4, T / 0.52)
            elseif T < 1.3 then
                if v63.Part.Material == Enum.Material.Neon then
                    v63.Part.Material = Enum.Material.Plastic
                    v63.Part.MaterialVariant = "Studs_1"
                end

                v63.Part.Color = v4:Lerp(v5, (T - 0.52) / 0.78)
            elseif T > 2.5 then
                local v69 = (T - 1.3 - 1.2) / 0.9

                if v69 >= 1 then
                    p29:ResetBomb(v63)
                else
                    v63.Part.CFrame = v63.Rest - Vector3.new(0, v63.Size * 1.2 * v69, 0)
                end
            end
        end
    end
end

local function place(p31, p32, p33, p34) -- line: 537
    p31.Size = Vector3.new(p34, p34, (p33 - p32).Magnitude + p34 * 0.5)
    p31.CFrame = CFrame.lookAt((p32 + p33) / 2, p33)
end

local function jitter(p35) -- line: 542
    -- upvalues: v8 (copy)
    return (Vector3.new(v8:NextNumber(-p35, p35), v8:NextNumber(-p35, p35) * 0.5, v8:NextNumber(-p35, p35)))
end

function t6.SetBoltVisible(p36, p37) -- line: 546
    local Bolt = p36.Bolt

    if Bolt.Visible ~= p37 then
        Bolt.Visible = p37

        for _, v75 in ipairs(Bolt.Segs) do
            v75.Transparency = p37 and 0 or 1
        end
    end
end

function t6.Strike(p38, p39) -- line: 557
    -- upvalues: v8 (copy), ns (copy)
    local Cores = p38.Cores

    if not Cores or #Cores == 0 then
        return
    end

    local t15 = {}

    for _, v76 in ipairs(Cores) do
        if v76.Parent and v76.Position.Y > 0 and (v76.Position - p39).Magnitude < 1800 then
            table.insert(t15, v76)
        end
    end

    if #t15 == 0 then
        return
    end

    local v77 = t15[v8:NextInteger(1, #t15)]
    local v79 = math.clamp(v77.Size.Y / 8, 1, 4)
    local v83 = v77.Position + Vector3.new(v8:NextNumber(-10, 10) * v79, -v77.Size.Y * 0.4, v8:NextNumber(-8, 8) * v79)
    local Unit = Vector3.new(v8:NextNumber(-0.8, 0.8), -1, v8:NextNumber(-0.8, 0.8)).Unit
    local v85 = v8:NextNumber(40, 75) * v79
    local t16 = {
        v83
    }

    for i = 1, 7 do
        local v86 = i + 1
        local v87 = v83 + Unit * (v85 * i / 7)
        local v88

        if i < 7 then
            local v89 = v79 * 8

            v88 = Vector3.new(v8:NextNumber(-v89, v89), v8:NextNumber(-v89, v89) * 0.5, v8:NextNumber(-v89, v89))
        else
            v88 = Vector3.new(0, 0, 0)
        end

        t16[v86] = v87 + v88
    end

    local Segs = p38.Bolt.Segs

    for i = 1, 7 do
        local v93 = Segs[i]
        local v94 = t16[i]
        local v95 = t16[i + 1]
        local v96 = (2.4 - (i - 1) / 7) * math.sqrt(v79)

        v93.Size = Vector3.new(v96, v96, (v95 - v94).Magnitude + v96 * 0.5)
        v93.CFrame = CFrame.lookAt((v94 + v95) / 2, v95)
    end

    local n1 = 7

    for _, v98 in ipairs({ 3, 5 }) do
        local Unit2 = (Unit + Vector3.new(v8:NextNumber(-1, 1), v8:NextNumber(-1, 1) * 0.5, v8:NextNumber(-1, 1))).Unit
        local v101 = t16[v98] + Unit2 * v8:NextNumber(10, 18) * v79
        local v104 = v101 + (Unit2 + Vector3.new(v8:NextNumber(-0.8, 0.8), v8:NextNumber(-0.8, 0.8) * 0.5, v8:NextNumber(-0.8, 0.8))).Unit * v8:NextNumber(8, 14) * v79
        local v105 = Segs[n1 + 1]
        local v106 = t16[v98]
        local v107 = math.sqrt(v79) * 1.3

        v105.Size = Vector3.new(v107, v107, (v101 - v106).Magnitude + v107 * 0.5)
        v105.CFrame = CFrame.lookAt((v106 + v101) / 2, v101)

        local v109 = Segs[n1 + 2]
        local v110 = math.sqrt(v79) * 0.9

        v109.Size = Vector3.new(v110, v110, (v104 - v101).Magnitude + v110 * 0.5)
        v109.CFrame = CFrame.lookAt((v101 + v104) / 2, v104)
        n1 += 2
    end

    p38.BoltGlowHost.CFrame = CFrame.new(t16[4])
    p38.BoltGlow.Size = ns(0, v79 * 40, 0.3, v79 * 80, 1, v79 * 60)
    p38.BoltGlow:Emit(1)
    p38.Bolt.Active = true
    p38.Bolt.T = 0
end

function t6.StepBolt(p40, p41) -- line: 600
    local Bolt = p40.Bolt

    if Bolt and Bolt.Active then
        Bolt.T += p41

        if Bolt.T >= 0.26 then
            Bolt.Active = false
            p40:SetBoltVisible(false)
        else
            p40:SetBoltVisible(Bolt.T < 0.07 or Bolt.T >= 0.12)
        end
    end
end

function t6.Step(p42, p43) -- line: 615
    -- upvalues: t2 (copy), t5 (copy), v8 (copy)
    p42.Flash = math.max(p42.Flash - p43 * 1.8, 0)

    if p42.FlashGrade then
        p42.FlashGrade.Brightness = 0.1 * p42.Flash * p42:Intensity("Volcano")
        p42.FlashGrade.TintColor = Color3.new(1, 1, 1):Lerp(Color3.fromRGB(255, 200, 160), p42.Flash)
    end

    p42:StepBombs(p43)
    p42:StepBolt(p43)

    if p42.Running then
        local elapsed = os.clock()
        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return
        end

        local CFrame = CurrentCamera.CFrame
        local CFramePosition = CFrame.Position

        if p42.NextSurvey <= elapsed then
            p42.NextSurvey = elapsed + 3
            p42:Survey()

            local Volcano = p42:IsPrimary("Volcano")
            local v113 = p42:WaterZones()

            if Volcano ~= p42.WaterOn or Volcano and v113 and not v113.Overlay then
                p42.WaterOn = Volcano
                p42:TintWater(Volcano, 2)
            end
        end

        local v115 = 1 / math.sqrt((p42:Detail()))

        if not p42:IsPrimary("Volcano") then
            v115 *= p42.Config.EventPerformanceConfig.Stack.MomentStretch
        end

        if p42.Opening and p42.NextEruption <= elapsed then
            p42.Opening = false
            p42.NextEruption = elapsed + v8:NextNumber(t2[1], t2[2]) * v115 + 2
            p42:Survey()

            local t17 = {}

            for _, v116 in ipairs(p42.Craters) do
                local Attachment = v116.Attachment

                if Attachment.Parent and Attachment.WorldPosition.Y > 0 and (Attachment.WorldPosition - CFramePosition).Magnitude < 1820 then
                    table.insert(t17, v116)
                end
            end

            table.sort(t17, function(p44, p45) -- line: 667
                -- upvalues: CFramePosition (copy)
                return (p44.Attachment.WorldPosition - CFramePosition).Magnitude < (p45.Attachment.WorldPosition - CFramePosition).Magnitude
            end)

            for i = 1, math.min(#t17, 6) do
                local v118 = t17[i]

                p42:Task(task.delay((i - 1) * v8:NextNumber(0.22, 0.4), function() -- line: 672
                    -- upvalues: p42 (copy), CurrentCamera (copy), v118 (copy)
                    if not (p42.Running and v118.Attachment.Parent) then
                        return
                    end

                    p42:Erupt(v118, (workspace.CurrentCamera or CurrentCamera).CFrame.Position)
                end))
            end
        end

        if p42.NextEruption <= elapsed then
            p42.NextEruption = elapsed + v8:NextNumber(t2[1], t2[2]) * v115

            local t18 = {}
            local t19 = {}

            for _, v120 in ipairs(p42.Craters) do
                local Attachment = v120.Attachment

                if Attachment.Parent and Attachment.WorldPosition.Y > 0 then
                    local v121 = Attachment.WorldPosition - CFramePosition

                    if v121.Magnitude < 1400 then
                        table.insert(t19, v120)

                        if v121.Unit:Dot(CFrame.LookVector) > 0.35 then
                            table.insert(t18, v120)
                        end
                    end
                end
            end

            if not (#t18 > 0) then
                t18 = t19
            end

            if #t18 > 0 then
                p42:Erupt(t18[v8:NextInteger(1, #t18)], CFramePosition)
            end
        end

        if p42.NextBolt <= elapsed then
            p42.NextBolt = elapsed + v8:NextNumber(t5[1], t5[2]) * v115
            p42:Strike(CFramePosition)
        end
    end
end

function t6.Start(p46) -- line: 707
    -- upvalues: RunService (copy), Lighting (copy)
    p46:Clean()
    p46.Running = false

    local Volcano = p46.Modules.World.PrefabFolder.Get("MutationEvents"):FindFirstChild("Volcano")

    if not Volcano then
        warn(string.format("mutation_event_prefab_missing: %s", "Volcano"))

        return
    end

    local clone = Volcano:Clone()

    clone.Name = "VolcanoModel_Client"
    p46:BeginStage("Volcano", clone)
    clone.Parent = workspace
    p46:AddInstance(clone)
    p46:SetModelParticles(clone, true)
    p46:RefreshLighting(3)

    local Folder = Instance.new("Folder")

    Folder.Name = "VolcanoFX_Client"
    Folder.Parent = workspace
    p46.Fx = Folder
    p46:AddInstance(Folder)
    p46:BuildPools()

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

    ColorCorrectionEffect.Name = "VolcanoFlash"
    ColorCorrectionEffect.Brightness = 0
    ColorCorrectionEffect.Parent = Lighting
    p46.FlashGrade = ColorCorrectionEffect
    p46:AddInstance(ColorCorrectionEffect)
    p46.Flash = 0
    p46.WaterOn = p46:IsPrimary("Volcano")

    if p46.WaterOn then
        p46:TintWater(true, 2.5)
    end

    p46.Running = true

    local t20 = {}

    p46.Craters = {}
    p46.Cores = t20
    p46.NextSurvey = 0
    p46.Opening = p46.Primed == true
    p46.NextEruption = os.clock() + (p46.Opening and 4.3 or 1.5)
    p46.NextBolt = os.clock() + 2.5
    p46:Connect(RunService.Heartbeat, function(p47) -- line: 757
        -- upvalues: p46 (copy)
        p46:Step(p47)
    end)
end

function t6.End(p48) -- line: 762
    p48.Running = false
    p48:FinishStage("Volcano")

    local VolcanoModel_Client = workspace:FindFirstChild("VolcanoModel_Client")

    if VolcanoModel_Client then
        p48:SetModelParticles(VolcanoModel_Client, false)
    end

    local WaterOn = p48.WaterOn

    p48.WaterOn = false

    if WaterOn then
        p48:TintWater(false, 3)
    end

    p48:Task(task.delay(3, function() -- line: 779
        -- upvalues: p48 (copy)
        p48:RefreshLighting(3)
    end))
    p48:Task(task.delay(5.5, function() -- line: 784
        -- upvalues: p48 (copy)
        p48.FlashGrade = false
        p48:Clean()
    end))
end

return t6
