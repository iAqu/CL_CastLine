-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Sound = require(game.ReplicatedStorage.Shared.Modules.Sound)
local Smoothstep = require(game:GetService("ReplicatedStorage").Shared.Modules.Math.Smoothstep)
local v1 = Color3.fromRGB(10, 22, 48)
local v2 = Color3.fromRGB(14, 30, 70)
local v3 = Color3.fromRGB(150, 205, 235)
local v4 = Color3.fromRGB(12, 20, 34)
local v5 = Color3.fromRGB(205, 220, 235)
local v6 = Color3.new(0, 0, 0)
local v7 = Color3.fromRGB(8, 18, 40)
local v8 = Color3.new(1, 1, 1)
local t1 = {
    Token = 0,
    Playing = false,
    Tweens = {}
}

local function quadOut(p1) -- line: 228
    local v9 = math.clamp(p1, 0, 1)

    return 1 - (1 - v9) * (1 - v9)
end

local function wrapAngle(p2) -- line: 239
    return (p2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end

local function islandOf(p3) -- line: 248
    local Island = rawget(p3, "Island")

    return if typeof(Island) == "Instance" then Island else nil
end

local function chase(p4, p5, p6, p7) -- line: 253
    return p4 + (p5 - p4) * math.min(p6 * p7, 1)
end

local function playPitched(p8, p9, p10) -- line: 257
    -- upvalues: Sound (copy)
    Sound.Play({
        Name = p8,
        Volume = p10,
        PlaybackSpeed = p9
    })
end

local function ghostPart(p11, p12, p13) -- line: 261
    local Part = Instance.new("Part")

    Part.Name = p11
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Position = p12
    Part.Parent = p13

    return Part
end

local function burstEmitter(p14, p15) -- line: 277
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.7, 0.3),
        NumberSequenceKeypoint.new(1, 1)
    })

    for v12, v13 in pairs(p15) do
        if v12 == "Color" and typeof(v13) == "Color3" then
            ParticleEmitter.Color = ColorSequence.new(v13)
        else
            ParticleEmitter[v12] = v13
        end
    end

    ParticleEmitter.Parent = p14

    return ParticleEmitter
end

local function fxPart(p16, p17) -- line: 300
    local Part = Instance.new("Part")

    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.SmoothPlastic
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth

    for v14, v15 in pairs(p17) do
        Part[v14] = v15
    end

    Part.Parent = p16

    return Part
end

local function bolt(p18, p19, p20, p21, p22, p23, p24) -- line: 319
    -- upvalues: fxPart (copy)
    local Model = Instance.new("Model")

    Model.Name = "Bolt"

    local v16 = p20 - p19

    if not (v16.Magnitude < 0.05) then
        local Unit = v16.Unit
        local v17 = Unit:Cross((Vector3.new(0, 1, 0)))

        if v17.Magnitude < 0.001 then
            v17 = Unit:Cross((Vector3.new(1, 0, 0)))
        end

        local Unit2 = v17.Unit
        local Unit3 = Unit:Cross(Unit2).Unit
        local v18 = p19

        for i = 1, p24 do
            local v19 = p19:Lerp(p20, i / p24)

            if i < p24 then
                v19 += Unit2 * ((math.random() * 2 - 1) * p23) + Unit3 * ((math.random() * 2 - 1) * p23)
            end

            local Magnitude = (v19 - v18).Magnitude

            if Magnitude > 0.001 then
                fxPart(Model, {
                    Material = Enum.Material.Neon,
                    Color = p21,
                    Size = Vector3.new(p22, p22, Magnitude),
                    CFrame = CFrame.lookAt(v18:Lerp(v19, 0.5), v19)
                })
            end

            v18 = v19
        end
    end

    Model.Parent = p18

    return Model
end

local function flashAway(p25, p26) -- line: 356
    -- upvalues: Debris (copy), TweenService (copy)
    task.delay(p26, function() -- line: 357
        -- upvalues: p25 (copy), Debris (copy), TweenService (copy)
        if p25.Parent then
            for _, child in ipairs(p25:GetChildren()) do
                if child:IsA("BasePart") then
                    TweenService:Create(child, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play()
                end
            end

            Debris:AddItem(p25, 0.22)
        end
    end)
end

local v20 = require(script.Reveals)({
    burstEmitter = burstEmitter,
    ghostPart = ghostPart,
    fxPart = fxPart,
    bolt = bolt,
    flashAway = flashAway,
    smooth = Smoothstep,
    quadOut = quadOut,
    FX = {
        Starburst = "rbxassetid://6967022163",
        Starburst2 = "rbxassetid://6967022163",
        Ring = "rbxassetid://10176632695",
        Speck = "rbxassetid://8068783649",
        Streak = "rbxassetid://10439119562",
        Sparkle = "rbxassetid://6490035152",
        Glint = "rbxassetid://122774206578249",
        BeamCore = "rbxassetid://5310883966",
        BeamWisp = "rbxassetid://10171855090",
        Smoke = "rbxasset://textures/particles/smoke_main.dds",
        Droplet = "rbxassetid://16865903588",
        Bubble = "rbxassetid://77024587778878"
    }
})

function t1.Tween(p27, p28, p29, p30, p31, p32) -- line: 396
    -- upvalues: TweenService (copy)
    local tween = TweenService:Create(p28, TweenInfo.new(p29, p31 or Enum.EasingStyle.Quad, p32 or Enum.EasingDirection.Out), p30)

    table.insert(p27.Tweens, tween)
    tween:Play()

    return tween
end

function t1.CancelTweens(p33) -- line: 407
    for _, v21 in ipairs(p33.Tweens) do
        v21:Cancel()
    end

    table.clear(p33.Tweens)
end

function t1.After(p34, p35, p36) -- line: 415
    local Token = p34.Token

    task.delay(p35, function() -- line: 417
        -- upvalues: p34 (copy), p36 (copy), Token (copy)
        if p34.Token == Token and p34.Playing then
            p36()
        end
    end)
end

function t1.WaterColorFor(p37, p38) -- line: 424
    local WaterColor = p37.Authored and p37.Authored.WaterColor or Color3.fromRGB(47, 91, 163)
    local v22 = if p38 then p37.Config.MutationConfig.Get(p38) else nil

    if v22 then
        return WaterColor:Lerp(v22.SurfaceColor, 0.45)
    end

    return WaterColor
end

function t1.Snapshot(p39) -- line: 435
    if p39.Authored then
        return
    end

    local t2 = {
        Beams = {},
        FallColors = {}
    }

    t2.ShadowColor = p39.Shadow and p39.Shadow.Color3
    t2.ShadowTransparency = p39.Shadow and p39.Shadow.Transparency
    t2.WaterColor = p39.WaterPart and p39.WaterPart.Color
    t2.TextureColor = p39.WaterTexture and p39.WaterTexture.Color3
    t2.TextureOffsetV = p39.WaterTexture and p39.WaterTexture.OffsetStudsV or 0
    t2.TextureOffsetU = p39.WaterTexture and p39.WaterTexture.OffsetStudsU or 0

    for v23, v24 in ipairs(p39.Falls) do
        t2.FallColors[v23] = v24.Color
    end

    for v25, v26 in ipairs(p39.Beams) do
        t2.Beams[v25] = {
            Color = v26.Color,
            Brightness = v26.Brightness,
            Width0 = v26.Width0,
            Width1 = v26.Width1,
            TextureSpeed = v26.TextureSpeed
        }
    end

    p39.Authored = t2
end

function t1.RestoreAuthored(p40) -- line: 461
    -- upvalues: v6 (copy)
    local Authored = p40.Authored

    if not Authored then
        return
    end

    if p40.Shadow then
        p40.Shadow.Color3 = Authored.ShadowColor or v6
        p40.Shadow.Transparency = Authored.ShadowTransparency or 0.6
    end

    if p40.WaterPart and Authored.WaterColor then
        p40.WaterPart.Color = Authored.WaterColor
    end

    if p40.WaterTexture then
        if Authored.TextureColor then
            p40.WaterTexture.Color3 = Authored.TextureColor
        end

        p40.WaterTexture.OffsetStudsV = Authored.TextureOffsetV
        p40.WaterTexture.OffsetStudsU = Authored.TextureOffsetU
    end

    for v27, v28 in ipairs(p40.Falls) do
        if Authored.FallColors[v27] then
            v28.Color = Authored.FallColors[v27]
        end
    end

    for v29, v30 in ipairs(p40.Beams) do
        local v31 = Authored.Beams[v29]

        if v31 then
            v30.Color = v31.Color
            v30.Brightness = v31.Brightness
            v30.Width0 = v31.Width0
            v30.Width1 = v31.Width1
            v30.TextureSpeed = v31.TextureSpeed
        end
    end
end

function t1.SurfacePoint(p41) -- line: 499
    local WaterPart = p41.WaterPart

    if not WaterPart then
        return p41.WaterPos
    end

    local Size = WaterPart.Size
    local v32 = WaterPart.CFrame:VectorToObjectSpace((Vector3.new(0, 1, 0)))
    local X = v32.X
    local v33 = if math.abs(X) > 0.7 then "X" elseif math.abs(v32.Y) > 0.7 then "Y" else "Z"

    for _ = 1, 8 do
        local v37 = Vector3.new((math.random() - 0.5) * Size.X * 0.85, (math.random() - 0.5) * Size.Y * 0.85, (math.random() - 0.5) * Size.Z * 0.85)
        local v38 = Size[v33] / 2
        local v39 = if v32[v33] >= 0 then 1 else -1
        local v40 = if v33 == "X" then Vector3.new(v38 * v39, v37.Y, v37.Z) elseif v33 == "Y" then Vector3.new(v37.X, v38 * v39, v37.Z) else Vector3.new(v37.X, v37.Y, v38 * v39)
        local v44 = WaterPart.CFrame:PointToWorldSpace(v40)

        if Vector3.new(v44.X - p41.WaterPos.X, 0, v44.Z - p41.WaterPos.Z).Magnitude >= 2.4 then
            return (Vector3.new(v44.X, p41.WaterY, v44.Z))
        end
    end

    return p41.WaterPos + Vector3.new(2.4, 0, 0)
end

function t1.BuildFX(p42) -- line: 531
    -- upvalues: v1 (copy), burstEmitter (copy), fxPart (copy)
    p42:DestroyFX()

    local Folder = Instance.new("Folder")

    Folder.Name = "MutationStageFX"

    local Island = rawget(p42, "Island")

    Folder.Parent = if typeof(Island) ~= "Instance" then nil else Island
    p42.FX = Folder

    local Color3Value = Instance.new("Color3Value")

    Color3Value.Name = "Tint"
    Color3Value.Parent = Folder
    p42.Tint = Color3Value

    local NumberValue = Instance.new("NumberValue")

    NumberValue.Name = "Orbs"
    NumberValue.Parent = Folder
    p42.OrbDriver = NumberValue

    local NumberValue2 = Instance.new("NumberValue")

    NumberValue2.Name = "Converge"
    NumberValue2.Parent = Folder
    p42.ConvergeDriver = NumberValue2

    local v47 = p42.WaterPos - Vector3.new(0, 1.5, 0)
    local Part = Instance.new("Part")

    Part.Name = "Glow"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Position = v47
    Part.Parent = Folder

    local PointLight = Instance.new("PointLight")

    PointLight.Range = 14
    PointLight.Brightness = 0
    PointLight.Shadows = false
    PointLight.Parent = Part
    p42.Glow = PointLight

    local WaterPos = p42.WaterPos
    local Part2 = Instance.new("Part")

    Part2.Name = "Column"
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Transparency = 1
    Part2.Size = Vector3.new(0.2, 0.2, 0.2)
    Part2.Position = WaterPos
    Part2.Parent = Folder

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part2

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, 18, 0)
    Attachment2.Parent = Part2

    local Beam = Instance.new("Beam")

    Beam.Attachment0 = Attachment
    Beam.Attachment1 = Attachment2
    Beam.Texture = "rbxassetid://5310883966"
    Beam.TextureMode = Enum.TextureMode.Wrap
    Beam.TextureLength = 5
    Beam.TextureSpeed = 2.2
    Beam.LightEmission = 1
    Beam.LightInfluence = 0
    Beam.Brightness = 1.4
    Beam.Width0 = 0
    Beam.Width1 = 0
    Beam.FaceCamera = true
    Beam.Enabled = false
    Beam.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.15),
        NumberSequenceKeypoint.new(0.6, 0.45),
        NumberSequenceKeypoint.new(1, 1)
    })
    Beam.Parent = Part2
    p42.Column = Beam

    local Beam2 = Instance.new("Beam")

    Beam2.Attachment0 = Attachment
    Beam2.Attachment1 = Attachment2
    Beam2.Texture = "rbxassetid://10171855090"
    Beam2.TextureMode = Enum.TextureMode.Wrap
    Beam2.TextureLength = 7
    Beam2.TextureSpeed = 1.32
    Beam2.LightEmission = 1
    Beam2.LightInfluence = 0
    Beam2.Brightness = 1
    Beam2.Width0 = 0
    Beam2.Width1 = 0
    Beam2.FaceCamera = true
    Beam2.Enabled = false
    Beam2.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.55),
        NumberSequenceKeypoint.new(0.7, 0.75),
        NumberSequenceKeypoint.new(1, 1)
    })
    Beam2.Parent = Part2
    p42.Sleeve = Beam2
    p42.ColumnHost = Part2
    p42.Orbs = {}
    p42.Tethers = {}
    p42.OrbTrails = {}

    for i = 1, 6 do
        local WaterPos = p42.WaterPos
        local Part = Instance.new("Part")

        Part.Name = "Orb"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.Position = WaterPos
        Part.Parent = Folder
        p42.Orbs[i] = Part

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Parent = Part

        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Texture = "rbxassetid://6490035152"
        ParticleEmitter.Rate = 0
        ParticleEmitter.Lifetime = NumberRange.new(0.3, 0.5)
        ParticleEmitter.Speed = NumberRange.new(0)
        ParticleEmitter.LightEmission = 1
        ParticleEmitter.LightInfluence = 0
        ParticleEmitter.Rotation = NumberRange.new(0, 360)
        ParticleEmitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1.1),
            NumberSequenceKeypoint.new(1, 0)
        })
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1),
            NumberSequenceKeypoint.new(1, 1)
        })
        ParticleEmitter.Parent = Attachment2
        p42.OrbTrails[i] = ParticleEmitter

        local Beam = Instance.new("Beam")

        Beam.Attachment0 = Attachment2
        Beam.Attachment1 = Attachment
        Beam.Width0 = 0.18
        Beam.Width1 = 0.05
        Beam.LightEmission = 1
        Beam.LightInfluence = 0
        Beam.Brightness = 1.5
        Beam.CurveSize0 = 1.5
        Beam.Segments = 12
        Beam.Enabled = false
        Beam.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.55),
            NumberSequenceKeypoint.new(1, 0.95)
        })
        Beam.Parent = Part
        p42.Tethers[i] = Beam
    end

    local WaterPos2 = p42.WaterPos
    local Part3 = Instance.new("Part")

    Part3.Name = "Shafts"
    Part3.Anchored = true
    Part3.CanCollide = false
    Part3.CanQuery = false
    Part3.CanTouch = false
    Part3.CastShadow = false
    Part3.Transparency = 1
    Part3.Size = Vector3.new(0.2, 0.2, 0.2)
    Part3.Position = WaterPos2
    Part3.Parent = Folder
    p42.Shafts = {}

    for i = 1, 16 do
        local Attachment = Instance.new("Attachment")

        Attachment.Parent = Part3

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Parent = Part3

        local Beam = Instance.new("Beam")

        Beam.Attachment0 = Attachment
        Beam.Attachment1 = Attachment2
        Beam.Texture = "rbxassetid://5310883966"
        Beam.TextureMode = Enum.TextureMode.Wrap
        Beam.TextureLength = 4
        Beam.TextureSpeed = 2.2
        Beam.LightEmission = 1
        Beam.LightInfluence = 0
        Beam.Brightness = 1.6
        Beam.Width0 = 0
        Beam.Width1 = 0
        Beam.FaceCamera = true
        Beam.Enabled = false
        Beam.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.2),
            NumberSequenceKeypoint.new(0.55, 0.45),
            NumberSequenceKeypoint.new(1, 1)
        })
        Beam.Parent = Part3
        p42.Shafts[i] = {
            State = "Idle",
            At = 0,
            Height = 0,
            Dir = Vector3.new(0, 1, 0),
            Beam = Beam,
            Foot = Attachment,
            Tip = Attachment2,
            Base = p42.WaterPos
        }
    end

    p42.ShaftSpawnAcc = 0
    p42.ShaftRate = 0
    p42.ShaftBurst = 0
    p42.ShaftScale = 1

    local v48 = p42.WaterPos + Vector3.new(0, 0.15, 0)
    local Part4 = Instance.new("Part")

    Part4.Name = "Surface"
    Part4.Anchored = true
    Part4.CanCollide = false
    Part4.CanQuery = false
    Part4.CanTouch = false
    Part4.CastShadow = false
    Part4.Transparency = 1
    Part4.Size = Vector3.new(0.2, 0.2, 0.2)
    Part4.Position = v48
    Part4.Parent = Folder

    local Attachment3 = Instance.new("Attachment")

    Attachment3.Parent = Part4

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxassetid://77024587778878"
    ParticleEmitter.Rate = 0
    ParticleEmitter.Lifetime = NumberRange.new(0.9, 1.6)
    ParticleEmitter.Speed = NumberRange.new(2.5, 5.5)
    ParticleEmitter.SpreadAngle = Vector2.new(55, 55)
    ParticleEmitter.Acceleration = Vector3.new(0, 2.5, 0)
    ParticleEmitter.Drag = 0.8
    ParticleEmitter.LightEmission = 0.8
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.18),
        NumberSequenceKeypoint.new(0.5, 0.45),
        NumberSequenceKeypoint.new(1, 0.1)
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.6),
        NumberSequenceKeypoint.new(0.6, 0.25),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Parent = Attachment3
    p42.Bubbles = ParticleEmitter

    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Texture = "rbxassetid://16865903588"
    ParticleEmitter2.Rate = 0
    ParticleEmitter2.Lifetime = NumberRange.new(0.55, 0.9)
    ParticleEmitter2.Speed = NumberRange.new(9, 17)
    ParticleEmitter2.SpreadAngle = Vector2.new(70, 70)
    ParticleEmitter2.Acceleration = Vector3.new(0, -42, 0)
    ParticleEmitter2.LightEmission = 0.3
    ParticleEmitter2.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.45),
        NumberSequenceKeypoint.new(1, 0.15)
    })
    ParticleEmitter2.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.15),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter2.Parent = Attachment3
    p42.Drips = ParticleEmitter2

    local ParticleEmitter3 = Instance.new("ParticleEmitter")

    ParticleEmitter3.Texture = "rbxasset://textures/particles/smoke_main.dds"
    ParticleEmitter3.Rate = 0
    ParticleEmitter3.Lifetime = NumberRange.new(1.6, 2.6)
    ParticleEmitter3.Speed = NumberRange.new(0.8, 1.8)
    ParticleEmitter3.SpreadAngle = Vector2.new(60, 60)
    ParticleEmitter3.Acceleration = Vector3.new(0, 0.6, 0)
    ParticleEmitter3.LightEmission = 0.25
    ParticleEmitter3.Rotation = NumberRange.new(0, 360)
    ParticleEmitter3.RotSpeed = NumberRange.new(-20, 20)
    ParticleEmitter3.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 2.5),
        NumberSequenceKeypoint.new(1, 6)
    })
    ParticleEmitter3.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.92),
        NumberSequenceKeypoint.new(0.4, 0.82),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter3.Parent = Attachment3
    p42.Mist = ParticleEmitter3

    local ParticleEmitter4 = Instance.new("ParticleEmitter")

    ParticleEmitter4.Texture = "rbxassetid://10439119562"
    ParticleEmitter4.Rate = 0
    ParticleEmitter4.Lifetime = NumberRange.new(0.45, 0.8)
    ParticleEmitter4.Speed = NumberRange.new(26, 44)
    ParticleEmitter4.SpreadAngle = Vector2.new(22, 22)
    ParticleEmitter4.Acceleration = Vector3.new(0, 6, 0)
    ParticleEmitter4.Orientation = Enum.ParticleOrientation.VelocityParallel
    ParticleEmitter4.LightEmission = 1
    ParticleEmitter4.LightInfluence = 0
    ParticleEmitter4.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1.6),
        NumberSequenceKeypoint.new(1, 0.2)
    })
    ParticleEmitter4.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter4.Parent = Attachment3
    p42.Streaks = ParticleEmitter4

    local function ringEmitter(p43, p44, p45) -- line: 787
        -- upvalues: Attachment3 (copy)
        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Texture = "rbxassetid://10176632695"
        ParticleEmitter.Rate = 0
        ParticleEmitter.Lifetime = NumberRange.new(p45)
        ParticleEmitter.Speed = NumberRange.new(0.25)
        ParticleEmitter.SpreadAngle = Vector2.new(0, 0)
        ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
        ParticleEmitter.LightEmission = 1
        ParticleEmitter.LightInfluence = 0
        ParticleEmitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, p43),
            NumberSequenceKeypoint.new(1, p44)
        })
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.25),
            NumberSequenceKeypoint.new(0.6, 0.55),
            NumberSequenceKeypoint.new(1, 1)
        })
        ParticleEmitter.Parent = Attachment3

        return ParticleEmitter
    end

    p42.RingsSmall = ringEmitter(1.5, 8, 0.55)
    p42.RingsBig = ringEmitter(3, 22, 0.95)

    local ParticleEmitter5 = Instance.new("ParticleEmitter")

    ParticleEmitter5.Texture = "rbxasset://textures/particles/smoke_main.dds"
    ParticleEmitter5.Rate = 0
    ParticleEmitter5.Lifetime = NumberRange.new(0.3, 0.55)
    ParticleEmitter5.Speed = NumberRange.new(10, 17)
    ParticleEmitter5.SpreadAngle = Vector2.new(30, 30)
    ParticleEmitter5.Acceleration = Vector3.new(0, -55, 0)
    ParticleEmitter5.LightEmission = 0.2
    ParticleEmitter5.Rotation = NumberRange.new(0, 360)
    ParticleEmitter5.RotSpeed = NumberRange.new(-120, 120)
    ParticleEmitter5.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1.4),
        NumberSequenceKeypoint.new(1, 0.4)
    })
    ParticleEmitter5.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.35),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter5.Parent = Attachment3
    p42.Spray = ParticleEmitter5

    local ParticleEmitter6 = Instance.new("ParticleEmitter")

    ParticleEmitter6.Texture = "rbxassetid://16865903588"
    ParticleEmitter6.Rate = 0
    ParticleEmitter6.Lifetime = NumberRange.new(0.5, 1)
    ParticleEmitter6.Speed = NumberRange.new(16, 28)
    ParticleEmitter6.SpreadAngle = Vector2.new(55, 55)
    ParticleEmitter6.Acceleration = Vector3.new(0, -45, 0)
    ParticleEmitter6.Drag = 0.6
    ParticleEmitter6.LightEmission = 0.4
    ParticleEmitter6.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.9),
        NumberSequenceKeypoint.new(1, 0.25)
    })
    ParticleEmitter6.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter6.Parent = Attachment3
    p42.Droplets = ParticleEmitter6

    local ParticleEmitter7 = Instance.new("ParticleEmitter")

    ParticleEmitter7.Texture = "rbxassetid://10439119562"
    ParticleEmitter7.Rate = 0
    ParticleEmitter7.Lifetime = NumberRange.new(0.5, 0.85)
    ParticleEmitter7.Speed = NumberRange.new(20, 34)
    ParticleEmitter7.SpreadAngle = Vector2.new(38, 38)
    ParticleEmitter7.Acceleration = Vector3.new(0, -40, 0)
    ParticleEmitter7.Orientation = Enum.ParticleOrientation.VelocityParallel
    ParticleEmitter7.LightEmission = 1
    ParticleEmitter7.LightInfluence = 0
    ParticleEmitter7.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1.5),
        NumberSequenceKeypoint.new(1, 0.2)
    })
    ParticleEmitter7.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter7.Parent = Attachment3
    p42.Crown = ParticleEmitter7

    local v49 = p42.WaterPos + Vector3.new(0, 0.12, 0)
    local Part5 = Instance.new("Part")

    Part5.Name = "Wake"
    Part5.Anchored = true
    Part5.CanCollide = false
    Part5.CanQuery = false
    Part5.CanTouch = false
    Part5.CastShadow = false
    Part5.Transparency = 1
    Part5.Size = Vector3.new(0.2, 0.2, 0.2)
    Part5.Position = v49
    Part5.Parent = Folder

    local Attachment4 = Instance.new("Attachment")

    Attachment4.Parent = Part5

    local ParticleEmitter8 = Instance.new("ParticleEmitter")

    ParticleEmitter8.Texture = "rbxassetid://10176632695"
    ParticleEmitter8.Rate = 0
    ParticleEmitter8.Lifetime = NumberRange.new(0.6, 0.85)
    ParticleEmitter8.Speed = NumberRange.new(0.25)
    ParticleEmitter8.SpreadAngle = Vector2.new(0, 0)
    ParticleEmitter8.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
    ParticleEmitter8.LightEmission = 1
    ParticleEmitter8.LightInfluence = 0
    ParticleEmitter8.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1.8),
        NumberSequenceKeypoint.new(1, 8.5)
    })
    ParticleEmitter8.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(0.5, 0.45),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter8.Parent = Attachment4

    local ParticleEmitter9 = Instance.new("ParticleEmitter")

    ParticleEmitter9.Texture = "rbxasset://textures/particles/smoke_main.dds"
    ParticleEmitter9.Rate = 0
    ParticleEmitter9.Lifetime = NumberRange.new(0.3, 0.4)
    ParticleEmitter9.Speed = NumberRange.new(0.1)
    ParticleEmitter9.SpreadAngle = Vector2.new(0, 0)
    ParticleEmitter9.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
    ParticleEmitter9.LightEmission = 0
    ParticleEmitter9.LightInfluence = 0
    ParticleEmitter9.Color = ColorSequence.new(v1)
    ParticleEmitter9.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 4.5),
        NumberSequenceKeypoint.new(1, 3)
    })
    ParticleEmitter9.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.3),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter9.Parent = Attachment4
    p42.WakeShadow = ParticleEmitter9

    local ParticleEmitter10 = Instance.new("ParticleEmitter")

    ParticleEmitter10.Texture = "rbxassetid://77024587778878"
    ParticleEmitter10.Rate = 0
    ParticleEmitter10.Lifetime = NumberRange.new(0.4, 0.8)
    ParticleEmitter10.Speed = NumberRange.new(1.5, 3.5)
    ParticleEmitter10.SpreadAngle = Vector2.new(25, 25)
    ParticleEmitter10.Acceleration = Vector3.new(0, 2, 0)
    ParticleEmitter10.LightEmission = 0.8
    ParticleEmitter10.LightInfluence = 0
    ParticleEmitter10.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.15),
        NumberSequenceKeypoint.new(0.5, 0.35),
        NumberSequenceKeypoint.new(1, 0.05)
    })
    ParticleEmitter10.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.5),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter10.Parent = Attachment4
    p42.WakeHost = Part5
    p42.WakeRings = ParticleEmitter8
    p42.WakeBubbles = ParticleEmitter10
    p42.WakeStart = nil

    local WaterPart = p42.WaterPart
    local v50 = 6

    if WaterPart then
        local v51 = WaterPart.CFrame:VectorToObjectSpace((Vector3.new(0, 1, 0)))
        local t3 = {}

        for _, v52 in ipairs({ "X", "Y", "Z" }) do
            if math.abs(v51[v52]) < 0.7 then
                table.insert(t3, WaterPart.Size[v52])
            end
        end

        v50 = if #t3 > 0 then math.min(table.unpack(t3)) / 2 * 0.5 else 6
    end

    p42.WakeRadius = math.clamp(v50, 2.5, 6)

    local v55 = p42.WakeRadius * 2.6

    local function circleLayer(p46, p47, p48) -- line: 961
        -- upvalues: p42 (copy), Folder (copy), v55 (copy), fxPart (copy)
        local v58 = fxPart(Folder, {
            Transparency = 1,
            Name = p46,
            Size = Vector3.new(v55 * p48, 0.05, v55 * p48),
            CFrame = CFrame.new(p42.WaterPos + Vector3.new(0, 0.06, 0))
        })
        local SurfaceGui = Instance.new("SurfaceGui")

        SurfaceGui.Face = Enum.NormalId.Top
        SurfaceGui.LightInfluence = 0
        SurfaceGui.Brightness = 2.2
        SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
        SurfaceGui.CanvasSize = Vector2.new(256, 256)
        SurfaceGui.Adornee = v58
        SurfaceGui.Parent = v58

        local ImageLabel = Instance.new("ImageLabel")

        ImageLabel.BackgroundTransparency = 1
        ImageLabel.Size = UDim2.fromScale(1, 1)
        ImageLabel.Image = p47
        ImageLabel.ImageTransparency = 1
        ImageLabel.Parent = SurfaceGui

        return v58, ImageLabel
    end

    local v59, v60 = circleLayer("CircleOuter", "rbxassetid://10176632695", 1)

    p42.CircleOuter = v59
    p42.CircleOuterDecal = v60

    local v61, v62 = circleLayer("CircleInner", "rbxassetid://6967022163", 0.62)

    p42.CircleInner = v61
    p42.CircleInnerDecal = v62
    p42.CircleSize = v55
    p42.CircleLevel = 0
    p42.CircleTarget = 0
    p42.CirclePunch = 0
    p42.CircleAngle = 0

    local v65 = fxPart(Folder, {
        Name = "Motes",
        Transparency = 1,
        Size = Vector3.new(v55 * 1.3, 4, v55 * 1.3),
        CFrame = CFrame.new(p42.WaterPos + Vector3.new(0, 2.5, 0))
    })
    local ParticleEmitter11 = Instance.new("ParticleEmitter")

    ParticleEmitter11.Texture = "rbxassetid://6490035152"
    ParticleEmitter11.Rate = 4
    ParticleEmitter11.Lifetime = NumberRange.new(2.5, 4)
    ParticleEmitter11.Speed = NumberRange.new(0.3, 0.8)
    ParticleEmitter11.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter11.Acceleration = Vector3.new(0, 0.35, 0)
    ParticleEmitter11.LightEmission = 1
    ParticleEmitter11.LightInfluence = 0
    ParticleEmitter11.Rotation = NumberRange.new(0, 360)
    ParticleEmitter11.RotSpeed = NumberRange.new(-40, 40)
    ParticleEmitter11.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.3, 0.35),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter11.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.3, 0.2),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter11.Parent = v65
    p42.Motes = ParticleEmitter11

    local WaterPos3 = p42.WaterPos
    local Part6 = Instance.new("Part")

    Part6.Name = "Burst"
    Part6.Anchored = true
    Part6.CanCollide = false
    Part6.CanQuery = false
    Part6.CanTouch = false
    Part6.CastShadow = false
    Part6.Transparency = 1
    Part6.Size = Vector3.new(0.2, 0.2, 0.2)
    Part6.Position = WaterPos3
    Part6.Parent = Folder

    local Attachment5 = Instance.new("Attachment")

    Attachment5.Parent = Part6
    p42.BurstHost = Part6
    p42.Star = burstEmitter(Attachment5, {
        Texture = "rbxassetid://6967022163",
        Lifetime = NumberRange.new(0.34, 0.46),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.25, 9),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Rotation = NumberRange.new(0, 360)
    })
    p42.BurstRing = burstEmitter(Attachment5, {
        Texture = "rbxassetid://10176632695",
        ZOffset = -1,
        Lifetime = NumberRange.new(0.5, 0.62),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1.2),
            NumberSequenceKeypoint.new(1, 16)
        })
    })
    p42.Sparks = burstEmitter(Attachment5, {
        Texture = "rbxassetid://8068783649",
        Drag = 2.2,
        Acceleration = Vector3.new(0, -12, 0),
        Lifetime = NumberRange.new(0.6, 1.15),
        Speed = NumberRange.new(9, 20),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.9),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-320, 320)
    })
    p42.BurstStreaks = burstEmitter(Attachment5, {
        Texture = "rbxassetid://10439119562",
        Drag = 3,
        Lifetime = NumberRange.new(0.4, 0.7),
        Speed = NumberRange.new(16, 32),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1.6),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Orientation = Enum.ParticleOrientation.VelocityParallel
    })
end

function t1.RevealFolder(p49) -- line: 1072
    local RevealFX = p49.RevealFX

    if RevealFX and RevealFX.Parent then
        return RevealFX
    end

    local Folder = Instance.new("Folder")

    Folder.Name = "RevealFX"

    local FX = p49.FX

    if not FX then
        FX = rawget(p49, "Island")

        if typeof(FX) ~= "Instance" then
            FX = nil
        end
    end

    Folder.Parent = FX
    p49.RevealFX = Folder

    return Folder
end

function t1.DestroyRevealFX(p50) -- line: 1084
    if p50.RevealFX then
        p50.RevealFX:Destroy()
        p50.RevealFX = nil
    end
end

function t1.DestroyFX(p51) -- line: 1091
    p51:DestroyRevealFX()

    if p51.FX then
        p51.FX:Destroy()
        p51.FX = nil
    end

    p51.Tint = nil
    p51.OrbDriver = nil
    p51.ConvergeDriver = nil
    p51.Glow = nil
    p51.Column = nil
    p51.Sleeve = nil
    p51.ColumnHost = nil
    p51.Orbs = nil
    p51.Tethers = nil
    p51.OrbTrails = nil
    p51.Shafts = nil
    p51.Bubbles = nil
    p51.Drips = nil
    p51.Mist = nil
    p51.Streaks = nil
    p51.RingsSmall = nil
    p51.RingsBig = nil
    p51.Spray = nil
    p51.Droplets = nil
    p51.Crown = nil
    p51.BurstHost = nil
    p51.WakeHost = nil
    p51.WakeRings = nil
    p51.WakeBubbles = nil
    p51.WakeShadow = nil
    p51.WakeStart = nil
    p51.CircleOuter = nil
    p51.CircleOuterDecal = nil
    p51.CircleInner = nil
    p51.CircleInnerDecal = nil
    p51.Motes = nil
    p51.Star = nil
    p51.BurstRing = nil
    p51.Sparks = nil
    p51.BurstStreaks = nil
    p51.AppliedTint = nil
    p51.LightColor = nil
end

function t1.ApplyLightColor(p52, p53) -- line: 1138
    -- upvalues: v8 (copy)
    local v66 = ColorSequence.new(p53)

    if p52.Column then
        p52.Column.Color = v66
    end

    if p52.Sleeve then
        p52.Sleeve.Color = v66
    end

    for _, v67 in ipairs(p52.Shafts or {}) do
        v67.Beam.Color = v66
    end

    for _, v68 in ipairs(p52.Tethers or {}) do
        v68.Color = v66
    end

    for _, v69 in ipairs(p52.OrbTrails or {}) do
        v69.Color = ColorSequence.new(p53, v8)
    end

    if p52.Streaks then
        p52.Streaks.Color = ColorSequence.new(p53:Lerp(v8, 0.4), v8)
    end

    if p52.RingsSmall then
        p52.RingsSmall.Color = v66
    end

    if p52.RingsBig then
        p52.RingsBig.Color = v66
    end

    if p52.Crown then
        p52.Crown.Color = ColorSequence.new(p53:Lerp(v8, 0.3), v8)
    end

    if p52.Glow then
        p52.Glow.Color = p53
    end

    for _, v70 in ipairs({
            p52.Star,
            p52.BurstRing,
            p52.Sparks,
            p52.BurstStreaks
        }) do
        if v70 then
            v70.Color = v66
        end
    end
end

local function stageLength(p54) -- line: 1180
    return math.clamp((math.log((math.max(p54, 0.1))) - 0.6931471805599453) / 4.007333185232471, 0, 1) * 19 + 5
end

function t1.BuildFish(p55, p56, p57, p58) -- line: 1188
    local t6 = {
        Type = "Fish",
        Name = p56.Name,
        Data = {
            Size = p56.Data and p56.Data.Size or 1,
            Mutation = p57
        }
    }

    local function v73() -- line: 1197
        -- upvalues: p55 (copy), t6 (copy)
        return p55.Content.Item.Fish:GetInstance(t6)
    end

    local ok, result = pcall(v73)

    if not ok or not result then
        warn(string.format("mutation_stage_no_fish: %s (%s)", tostring(p56.Name), (tostring(result))))

        return nil, nil
    end

    for _, descendant in ipairs(result:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            descendant.CastShadow = false
        end
    end

    local _, BoundingBox = result:GetBoundingBox()
    local v74 = math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z, 0.1)
    local v77 = result:GetScale() * (math.clamp((math.log((math.max(v74, 0.1))) - 0.6931471805599453) / 4.007333185232471, 0, 1) * 19 + 5) / v74 * (p58 or 1)

    result:ScaleTo(v77)
    result.Name = "StageFish"

    return result, v77
end

function t1.ClearFish(p59) -- line: 1223
    if p59.Fish then
        p59.Fish:Destroy()
        p59.Fish = nil
    end

    p59.Silhouette = nil
    p59.Outline = nil
    p59.FlashHL = nil
    p59:ResetPose()
    p59.Flinch = nil
end

function t1.ResetPose(p60) -- line: 1236
    p60.Motion = nil
    p60.PoseMotion = nil
    p60.Pose = nil
    p60.Blend = nil
end

function t1.AttachAura(p61, p62) -- line: 1243
    local Fish = p61.Fish
    local v78 = p61.Modules.VFX.ParticleVFX.Mutation(p62)

    if Fish and Fish.PrimaryPart and v78 then
        p61.Modules.VFX.ParticleVFX.Wear(Fish.PrimaryPart, v78)
    end

    p61:AttachOutline()
end

function t1.AttachOutline(p63) -- line: 1255
    -- upvalues: v4 (copy)
    local Fish = p63.Fish

    if Fish and not p63.Silhouette and not p63.Outline then
        local Highlight = Instance.new("Highlight")

        Highlight.Name = "StageOutline"
        Highlight.FillTransparency = 1
        Highlight.OutlineColor = v4
        Highlight.OutlineTransparency = 0.25
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
        Highlight.Adornee = Fish
        Highlight.Parent = Fish
        p63.Outline = Highlight
    end
end

function t1.ShowFish(p64, p65, p66, p67, p68) -- line: 1273
    -- upvalues: v8 (copy)
    p64:ClearFish()

    local v79, v80 = p64:BuildFish(p65, p66, p68)

    if not (v79 and v80) then
        return
    end

    p64.Fish = v79
    p64.FishScale = v80
    p64.AppliedScale = v80

    local _, BoundingBox = v79:GetBoundingBox()

    p64.FishHeight = BoundingBox.Y

    local Middle = p64.Middle
    local v81 = if Middle then Vector3.new(Middle.Position.X, Middle.Position.Y + -0.9, Middle.Position.Z) else p64.WaterPos + Vector3.new(0, 6, 0)
    local v85 = Vector3.new(v81.X, math.max(v81.Y, p64.WaterY + BoundingBox.Y / 2 + 0.6), v81.Z)
    local v86 = p64.Dealer:CameraAnchor()
    local v87 = if v86 then v86.CFrame.RightVector else Vector3.new(1, 0, 0)
    local v88 = Vector3.new(v87.X, 0, v87.Z)

    if v88.Magnitude < 0.01 then
        v88 = Vector3.new(1, 0, 0)
    end

    p64.FishBase = CFrame.lookAt(v85, v85 + v88.Unit) * CFrame.Angles(0, -0.4537856055185257, 0)
    p64.DiveDistance = v85.Y - p64.WaterY + BoundingBox.Y / 2 + 2.5

    if p67 then
        local Highlight = Instance.new("Highlight")

        Highlight.FillColor = v8
        Highlight.FillTransparency = 0
        Highlight.OutlineTransparency = 1
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
        Highlight.Adornee = v79
        Highlight.Parent = v79
        p64.Silhouette = Highlight
    else
        p64:AttachAura(p66)
    end

    v79:PivotTo(p64.FishBase)

    local Island = rawget(p64, "Island")

    v79.Parent = if typeof(Island) ~= "Instance" then nil else Island
end

function t1.Enter(p69, p70, p71) -- line: 1326
    p69.Island = p70
    p69.Tweens = p69.Tweens or {}
    p69.Token += 1
    p69.Playing = false
    p69.Middle = p70:FindFirstChild("MiddlePart")
    p69.WaterMiddle = p70:FindFirstChild("WaterMiddle")

    local ShadowPart = p70:FindFirstChild("ShadowPart")

    p69.Shadow = ShadowPart and ShadowPart:FindFirstChildWhichIsA("Decal")

    local Water = p70:FindFirstChild("Water")

    p69.WaterPart = Water and Water:FindFirstChild("Water")
    p69.WaterTexture = p69.WaterPart and p69.WaterPart:FindFirstChildWhichIsA("Texture")
    p69.Falls = {}
    p69.Beams = {}

    if Water then
        for _, descendant in ipairs(Water:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Name == "WaterFall" then
                table.insert(p69.Falls, descendant)
            elseif descendant:IsA("Beam") then
                table.insert(p69.Beams, descendant)
            end
        end
    end

    if not (p69.Middle and p69.WaterMiddle and p69.WaterPart) then
        warn(string.format("mutation_stage_incomplete: MiddlePart=%s WaterMiddle=%s Water=%s", tostring(p69.Middle ~= nil), tostring(p69.WaterMiddle ~= nil), (tostring(p69.WaterPart ~= nil))))
    end

    p69:Snapshot()

    local WaterPart = p69.WaterPart

    if WaterPart then
        local v94 = WaterPart.CFrame:VectorToObjectSpace((Vector3.new(0, 1, 0)))
        local v97 = (math.abs(v94.X) * WaterPart.Size.X + math.abs(v94.Y) * WaterPart.Size.Y + math.abs(v94.Z) * WaterPart.Size.Z) / 2

        p69.WaterY = WaterPart.Position.Y + v97
    elseif p69.WaterMiddle then
        p69.WaterY = p69.WaterMiddle.Position.Y
    else
        p69.WaterY = 0
    end

    local v98, v99

    if p69.WaterMiddle then
        local WaterMiddlePosition = p69.WaterMiddle.Position

        if WaterMiddlePosition then
            v98 = WaterMiddlePosition
            v99 = true
        elseif p69.Middle then
            local MiddlePosition = p69.Middle.Position

            if MiddlePosition then
                v98 = MiddlePosition
                v99 = true
            else
                v99 = false
            end
        else
            v99 = false
        end
    elseif p69.Middle then
        local MiddlePosition = p69.Middle.Position

        if MiddlePosition then
            v98 = MiddlePosition
            v99 = true
        else
            v99 = false
        end
    else
        v99 = false
    end

    if not v99 then
        v98 = Vector3.new(0, 0, 0)
    end

    p69.WaterPos = Vector3.new(v98.X, p69.WaterY, v98.Z)
    p69.Item = p71
    p69.Mutation = p69.Modules.Items.ItemDataToText.GetMutation(p71)
    p69:BuildFX()
    p69.Tint.Value = p69:WaterColorFor(p69.Mutation)
    p69.Scroll = 0.6
    p69.ScrollTarget = 0.6
    p69.FallEnergy = 0
    p69.FallTarget = 0.15
    p69.GlowTarget = 0.25
    p69.ColumnWidth = 0
    p69.ColumnTarget = 0
    p69.ScrollOffset = 0
    p69.Charging = false
    p69.BubbleTarget = 3
    p69.DripTarget = 0
    p69.MistTarget = 1
    p69.StreakTarget = 0
    p69.ShaftTarget = 0.4
    p69.GlowLevel = 0
    p69:ShowFish(p71, p69.Mutation, false)

    if not (p69.Fish and p69.FishScale) then
        return
    end

    local t8 = {
        Y = -0.8,
        Pitch = -0.13962634015954636,
        Turn = -0.4363323129985824,
        Punch = -0.35,
        Roll = 0
    }

    p69.Pose = table.clone(t8)
    p69.Blend = {
        Duration = 0.9,
        From = t8,
        Start = os.clock()
    }
    p69.AppliedScale = p69.FishScale * 0.65
    p69.Fish:ScaleTo(p69.AppliedScale)
    p69.Fish:PivotTo(CFrame.new(0, -0.8, 0) * p69.FishBase * CFrame.Angles(0, -0.4363323129985824, 0) * CFrame.Angles(-0.13962634015954636, 0, 0))
end

function t1.Exit(p72) -- line: 1401
    p72:Abort(true)
    p72:ClearFish()
    p72:RestoreAuthored()
    p72:DestroyFX()
    p72.Island = nil
    p72.Item = nil
end

function t1.React(p73) -- line: 1411
    if p73.Fish and not p73.Motion then
        p73.Flinch = {
            Duration = 0.5,
            Start = os.clock()
        }
    end
end

function t1.Ripple(p74, p75, p76) -- line: 1417
    local v100 = if p75 then p74.RingsBig else p74.RingsSmall

    if v100 then
        v100:Emit(p76 or 1)
    end
end

function t1.Splash(p77, p78) -- line: 1424
    if p77.Spray then
        p77.Spray:Emit((math.floor(p78 * 22)))
    end

    if p77.Droplets then
        p77.Droplets:Emit((math.floor(p78 * 40)))
    end

    if p77.Crown then
        p77.Crown:Emit((math.floor(p78 * 14)))
    end

    if p77.Drips then
        p77.Drips:Emit((math.floor(p78 * 24)))
    end

    if p77.Mist then
        p77.Mist:Emit((math.floor(p78 * 6)))
    end

    p77:Ripple(false, 1)
    p77:Ripple(true, 1)
end

function t1.Burst(p79, p80, p81, p82) -- line: 1448
    p82 = p82 or {}

    local Fish = p79.Fish
    local Position = p82.Position

    if not Position then
        Position = if not (Fish and Fish.Parent) then p79.WaterPos else Fish:GetPivot().Position
    end

    if p79.BurstHost then
        p79.BurstHost.Position = Position
    end

    local Star, BurstRing, Sparks, BurstStreaks = p79.Star, p79.BurstRing, p79.Sparks, p79.BurstStreaks

    if Star and BurstRing and Sparks and BurstStreaks then
        local v107 = ColorSequence.new(p80)
        local v108 = p81 * 0.35 + 0.55

        Star.Color = ColorSequence.new(p82.StarColor or p80)
        Star.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.25, v108 * 9),
            NumberSequenceKeypoint.new(1, 0)
        })
        BurstRing.Color = v107
        BurstRing.Size = NumberSequence.new(1.2, v108 * 16)
        Sparks.Color = v107
        Sparks.Acceleration = p82.SparkAccel or Vector3.new(0, -12, 0)
        Sparks.Drag = p82.SparkDrag or 2.2

        local v109 = p82.SparkSpin or 320

        Sparks.RotSpeed = NumberRange.new(-v109, v109)
        BurstStreaks.Color = v107

        local v110 = p82.StreakSpeed or 1

        BurstStreaks.Speed = NumberRange.new(16 * v110, 32 * v110)
        BurstStreaks.Acceleration = p82.StreakAccel or Vector3.new(0, 0, 0)
        Star:Emit(p81 >= 2 and 3 or 2)
        BurstRing:Emit(1)
        Sparks:Emit((math.round(p81 * 40 + 30)))
        BurstStreaks:Emit((math.round(p81 * 12 + 10)))
        task.delay(0.09, function() -- line: 1484
            -- upvalues: Star (copy), BurstRing (copy)
            if Star.Parent then
                Star:Emit(1)
                BurstRing:Emit(1)
            end
        end)
    end
end

function t1.Step(p83, p84, p85) -- line: 1493
    -- upvalues: Sound (copy), Smoothstep (copy), v2 (copy), v3 (copy), v8 (copy)
    local v114 = rawget(p83, "Island")

    if typeof(v114) == "Instance" and v114 then
        local elapsed = os.clock()

        v114 = p83.Tint and p83.Tint.Value

        local v115 = false

        if not v114 or v114 == p83.AppliedTint then
            v115 = true
        else
            p83.AppliedTint = v114

            if p83.WaterPart then
                p83.WaterPart.Color = v114
            end
        end

        local v116

        if not v115 then
            if p83.WaterTexture then
                p83.WaterTexture.Color3 = v114:Lerp(v8, 0.25)
            end

            for _, v117 in ipairs(p83.Falls) do
                v117.Color = v114
            end

            v116 = ColorSequence.new(v114)

            for _, v118 in ipairs(p83.Beams) do
                v118.Color = v116
            end

            if p83.Bubbles then
                p83.Bubbles.Color = ColorSequence.new(v114:Lerp(v8, 0.5))
            end

            if p83.Drips then
                p83.Drips.Color = ColorSequence.new(v114:Lerp(v8, 0.35))
            end

            if p83.Droplets then
                p83.Droplets.Color = ColorSequence.new(v114:Lerp(v8, 0.45))
            end

            if p83.Spray then
                p83.Spray.Color = ColorSequence.new(v114:Lerp(v8, 0.6))
            end

            if p83.Mist then
                p83.Mist.Color = ColorSequence.new(v114:Lerp(v8, 0.3))
            end

            if p83.WakeRings then
                p83.WakeRings.Color = ColorSequence.new(v114:Lerp(v8, 0.55))
            end

            if p83.WakeBubbles then
                p83.WakeBubbles.Color = ColorSequence.new(v114:Lerp(v8, 0.6))
            end

            if not p83.LightColor then
                p83:ApplyLightColor(v114)
            end
        end

        v116 = p83.ScrollTarget or 0.6

        local WaterTexture = p83.Scroll or 0.6
        local v119 = if WaterTexture < v116 then 2.6 else 1.4
        local v120 = v116 - WaterTexture
        local v121 = v119 * p84

        p83.Scroll = WaterTexture + v120 * math.min(v121, 1)
        WaterTexture = p83.WaterTexture

        local Authored, TextureOffsetU

        if WaterTexture then
            v119 = (p83.ScrollOffset or 0) + p83.Scroll * p84
            v120 = WaterTexture.StudsPerTileV
            p83.ScrollOffset = v119 % math.max(v120, 1)
            Authored = p83.Authored

            local TextureOffsetV = if Authored then p83.Authored.TextureOffsetV else nil

            if not Authored or not TextureOffsetV then
                TextureOffsetV = 0
            end

            WaterTexture.OffsetStudsV = TextureOffsetV + p83.ScrollOffset
            Authored = p83.Authored

            if Authored then
                TextureOffsetU = p83.Authored.TextureOffsetU
            end

            if not Authored or not TextureOffsetU then
                TextureOffsetU = 0
            end

            v121 = elapsed * 1.3
            WaterTexture.OffsetStudsU = TextureOffsetU + math.sin(v121) * 0.6 * (p83.FallEnergy or 0)
        end

        WaterTexture = p83.FallTarget or 0
        v116 = p83.FallEnergy or 0
        TextureOffsetU = if v116 < WaterTexture then 2.2 else 1.2
        v120 = WaterTexture - v116
        v121 = TextureOffsetU * p84
        v116 += v120 * math.min(v121, 1)
        p83.FallEnergy = v116
        WaterTexture = p83.Authored

        for v122, v123 in ipairs(p83.Beams) do
            v121 = WaterTexture and WaterTexture.Beams[v122]

            if v121 then
                v123.TextureSpeed = v121.TextureSpeed * (1 + v116 * 8)
                v123.Brightness = v121.Brightness * (1 + v116 * 2)
                v123.Width0 = v121.Width0 * (1 + v116 * 0.30000000000000004)
                v123.Width1 = v121.Width1 * (1 + v116 * 0.30000000000000004)
            end
        end

        local v124, Glow, v125, v126

        if p83.Glow then
            TextureOffsetU = p83.GlowLevel or 0
            v126 = (p83.GlowTarget or 0) - TextureOffsetU
            v124 = p84 * 3
            p83.GlowLevel = TextureOffsetU + v126 * math.min(v124, 1)
            Glow = p83.Glow
            Authored = p83.GlowLevel
            v125 = elapsed * 3.141592653589793 * 2 * 5
            Glow.Brightness = Authored * (1 + math.sin(v125) * 0.25 * v116)
        end

        local v127

        if p83.Streaks then
            Glow = p83.Streaks
            Authored = p83.Streaks.Rate
            v121 = (p83.StreakTarget or 0) - Authored
            v127 = p84 * 5
            Glow.Rate = Authored + v121 * math.min(v127, 1)
        end

        if p83.Bubbles then
            Glow = p83.Bubbles
            Authored = p83.Bubbles.Rate
            v121 = (p83.BubbleTarget or 3) - Authored
            v127 = p84 * 3
            Glow.Rate = Authored + v121 * math.min(v127, 1)
        end

        if p83.Drips then
            Glow = p83.Drips
            Authored = p83.Drips.Rate
            v121 = (p83.DripTarget or 0) - Authored
            v127 = p84 * 3
            Glow.Rate = Authored + v121 * math.min(v127, 1)
        end

        if p83.Mist then
            Glow = p83.Mist
            Authored = p83.Mist.Rate
            v121 = (p83.MistTarget or 1) - Authored
            v127 = p84 * 3
            Glow.Rate = Authored + v121 * math.min(v127, 1)
        end

        if p83.Column then
            Glow = p83.ColumnWidth or 0
            v120 = (p83.ColumnTarget or 0) - Glow
            v121 = p84 * 4
            WaterTexture = Glow + v120 * math.min(v121, 1)
            p83.ColumnWidth = WaterTexture
            p83.Column.Width0 = WaterTexture
            p83.Column.Width1 = WaterTexture * 0.5
            p83.Column.Enabled = WaterTexture > 0.05

            if p83.Sleeve then
                p83.Sleeve.Width0 = WaterTexture * 1.9
                p83.Sleeve.Width1 = WaterTexture * 0.9
                p83.Sleeve.Enabled = WaterTexture > 0.05
            end
        end

        v116 = p83.Orbs

        local v128, v129, WaterPos, v130, v131, v132, v133, v134

        if v116 then
            v134 = if p83.OrbDriver then p83.OrbDriver.Value else 0
            v128 = if p83.ConvergeDriver then p83.ConvergeDriver.Value else 0

            for v135, v136 in ipairs(v116) do
                v127 = p83.Tethers and p83.Tethers[v135]
                v125 = p83.OrbTrails and p83.OrbTrails[v135]

                if v127 then
                    v127.Enabled = v134 > 0.05
                end

                if v125 then
                    if v134 > 0.05 then
                        WaterPos = v134 * 2
                        v125.Rate = math.min(WaterPos, 1) * 22
                    else
                        v125.Rate = 0
                    end
                end

                if v134 > 0.01 then
                    v125 = v135 / 6 * 3.141592653589793 * 2 + elapsed * 1.6 * (1 + v134)
                    v127 = 5.5 * (1 - 0.45 * v134) * (1 - v128)
                    WaterPos = v134 * 12
                    v129 = WaterPos * (if v135 % 2 == 0 then 0.7 else 1)
                    v130 = elapsed * 3 + v135
                    v133 = v129 + math.sin(v130) * 0.4
                    WaterPos = p83.WaterPos
                    v130 = math.cos(v125) * v127
                    v131 = v133 - 1 + v128 * 2
                    v132 = math.sin(v125) * v127
                    v136.Position = WaterPos + Vector3.new(v130, v131, v132)
                end
            end
        end

        v134 = p83.CircleOuterDecal
        v128 = p83.CircleInnerDecal

        local v137, v138

        if v134 and v128 and p83.CircleOuter and p83.CircleInner then
            v120 = p83.CircleLevel or 0
            v124 = (p83.CircleTarget or 0) - v120
            v125 = p84 * 3
            p83.CircleLevel = v120 + v124 * math.min(v125, 1)
            v120 = p83.CirclePunch or 0
            v121 = 1 - p84 * 3.5
            p83.CirclePunch = v120 * math.max(v121, 0)
            v120 = p83.CircleLevel + p83.CirclePunch
            v137 = math.clamp(v120, 0, 1)
            v138 = 0.25 + 4.25 * p83.CircleLevel
            p83.CircleAngle = (p83.CircleAngle or 0) + v138 * p84
            v138 = p83.LightColor or v2

            if p83.CircleColor then
                v120 = p83.CircleColor
                v127 = p84 * 6
                v120 = v120:Lerp(v138, (math.min(v127, 1)))
            else
                v120 = v138
            end

            if p83.LightColor and not p83.CircleLit then
                v120 = v138
            end

            p83.CircleLit = p83.LightColor ~= nil
            p83.CircleColor = v120
            v138 = (p83.CircleSize or 10) * (1 + 0.12 * p83.CirclePunch)
            v126 = p83.WaterPos + Vector3.new(0, 0.06, 0)
            p83.CircleOuter.Size = Vector3.new(v138, 0.05, v138)
            p83.CircleOuter.CFrame = CFrame.new(v126) * CFrame.Angles(0, p83.CircleAngle, 0)
            v121 = p83.CircleInner
            v127 = v138 * 0.62
            v133 = v138 * 0.62
            v121.Size = Vector3.new(v127, 0.05, v133)
            p83.CircleInner.CFrame = CFrame.new(v126 + Vector3.new(0, 0.01, 0)) * CFrame.Angles(0, -p83.CircleAngle * 1.6, 0)
            v134.ImageColor3 = v120
            v128.ImageColor3 = v120
            v134.ImageTransparency = 1 - v137 * 0.85
            v128.ImageTransparency = 1 - v137 * 0.85 * 0.7

            if p83.Motes then
                p83.Motes.Color = ColorSequence.new(p83.LightColor or (v114 or v3):Lerp(v8, 0.6))
            end
        end

        v128 = p83.WakeHost

        local new, LightColor

        if v128 and p83.WakeRings and p83.WakeBubbles then
            v134 = p83.WakeStart

            if v134 then
                v126 = elapsed - v134
                new = p83.WakeLength or 1
                v120 = v126 / math.max(new, 0.1)
                v138 = math.clamp(v120, 0, 1)
                p83.WakeAngle = (p83.WakeAngle or 0) + p84 * (v138 * 4.8 * v138 + 2.2)
                v137 = (p83.WakeRadius or 2.5) * Smoothstep(v138 / 0.3) * (1 - Smoothstep((v138 - 0.45) / 0.55))
                v126 = p83.WaterPos
                v125 = p83.WakeAngle
                new = math.cos(v125) * v137
                v129 = p83.WakeAngle
                v125 = math.sin(v129) * v137
                v128.Position = v126 + Vector3.new(new, 0.12, v125)
                v120 = v138 * 0.5 + 0.5
                p83.WakeRings.Rate = v120 * 18
                p83.WakeBubbles.Rate = v120 * 26

                if p83.WakeShadow then
                    v126 = p83.WakeShadow
                    LightColor = v137 / 1.2
                    v126.Rate = math.min(LightColor, 1) * 45
                end
            elseif p83.WakeRings.Rate ~= 0 then
                p83.WakeRings.Rate = 0
                p83.WakeBubbles.Rate = 0

                if p83.WakeShadow then
                    p83.WakeShadow.Rate = 0
                end
            end
        end

        v128 = p83.Shafts

        if v128 then
            v120 = p83.ShaftRate or 0
            new = (p83.ShaftTarget or 0) - v120
            v125 = p84 * 4
            p83.ShaftRate = v120 + new * math.min(v125, 1)
            v120 = (p83.ShaftSpawnAcc or 0) + p83.ShaftRate * p84
            p83.ShaftSpawnAcc = math.min(v120, 3)

            for _, v139 in ipairs(v128) do
                LightColor = v139.Beam

                if v139.State == "Idle" then
                    if (p83.ShaftBurst or 0) > 0 then
                        p83.ShaftBurst -= 1
                        v133 = p83:SurfacePoint()
                        v129 = (math.random() - 0.5) * 2 * 0.15707963267948966
                        WaterPos = math.random() * 3.141592653589793 * 2
                        v139.Base = v133
                        v130 = math.sin(v129) * math.cos(WaterPos)
                        v131 = math.cos(v129)
                        v132 = math.sin(v129) * math.sin(WaterPos)
                        v139.Dir = Vector3.new(v130, v131, v132)
                        v139.Height = (6 + math.random() * 8) * (p83.ShaftScale or 1)
                        v139.Width = 1.3 * (0.7 + math.random() * 0.6) * 1.3
                        v139.Foot.WorldPosition = v133
                        v139.Tip.WorldPosition = v133
                        v139.State = "Rise"
                        v139.At = elapsed
                        LightColor.Enabled = true
                    elseif p83.ShaftSpawnAcc >= 1 then
                        p83.ShaftSpawnAcc -= 1
                        v133 = p83:SurfacePoint()
                        v129 = (math.random() - 0.5) * 2 * 0.15707963267948966
                        WaterPos = math.random() * 3.141592653589793 * 2
                        v139.Base = v133
                        v130 = math.sin(v129) * math.cos(WaterPos)
                        v131 = math.cos(v129)
                        v132 = math.sin(v129) * math.sin(WaterPos)
                        v139.Dir = Vector3.new(v130, v131, v132)
                        v139.Height = (6 + math.random() * 8) * (p83.ShaftScale or 1)
                        v139.Width = 1.3 * (0.7 + math.random() * 0.6) * 1
                        v139.Foot.WorldPosition = v133
                        v139.Tip.WorldPosition = v133
                        v139.State = "Rise"
                        v139.At = elapsed
                        LightColor.Enabled = true
                    end
                elseif v139.State == "Rise" then
                    v133 = (elapsed - v139.At) / 0.32
                    v125 = math.clamp(v133, 0, 1)
                    WaterPos = math.clamp(v125, 0, 1)
                    v133 = 1 - (1 - WaterPos) * (1 - WaterPos)
                    v139.Tip.WorldPosition = v139.Base + v139.Dir * v139.Height * v133
                    LightColor.Width0 = v139.Width * v133
                    LightColor.Width1 = v139.Width * 0.25 * v133

                    if v125 >= 1 then
                        v139.State = "Hold"
                        v139.At = elapsed + 0.25 + math.random() * 0.55
                    end
                elseif v139.State == "Hold" then
                    if v139.At <= elapsed then
                        v139.State = "Fade"
                        v139.At = elapsed
                    end
                elseif v139.State == "Fade" then
                    v133 = (elapsed - v139.At) / 0.4
                    v125 = math.clamp(v133, 0, 1)
                    LightColor.Width0 = v139.Width * (1 - v125)
                    LightColor.Width1 = v139.Width * 0.25 * (1 - v125)
                    v139.Tip.WorldPosition = v139.Base + v139.Dir * v139.Height * (v125 * 0.25 + 1)

                    if v125 >= 1 then
                        v139.State = "Idle"
                        LightColor.Enabled = false
                    end
                end
            end

            p83.ShaftBurst = 0
        end

        if p83.Charging then
            v137 = (elapsed - p83.ChargeStart) / p83.ChargeLength

            local v140 = math.clamp(v137, 0, 1)

            if not p83.NextTickAt or p83.NextTickAt <= elapsed then
                v137 = v140 * 1.0999999999999999 + 0.8
                v120 = v140 * 0.35 + 0.35
                Sound.Play({
                    Name = "Tick",
                    Volume = v120,
                    PlaybackSpeed = v137
                })
                p83.NextTickAt = elapsed + 0.24 + v140 * -0.16999999999999998
            end

            if not p83.NextRippleAt or p83.NextRippleAt <= elapsed then
                local v141 = v140 > 0.6

                p83:Ripple(v141, 1)
                p83.NextRippleAt = elapsed + (1 - v140 * 0.5) * 0.45
            end

            v137 = p83.NextPopAt

            if not v137 or p83.NextPopAt <= elapsed then
                v137 = 0.7 + math.random() * 0.6
                v120 = v140 * 0.25 + 0.2
                Sound.Play({
                    Name = "BubblePop",
                    Volume = v120,
                    PlaybackSpeed = v137
                })
                p83.NextPopAt = elapsed + 0.6 - v140 * 0.31999999999999995
            end
        end

        p83:StepFish(elapsed, p85)
    end
end

function t1.StepFish(p86, p87, p88) -- line: 1748
    -- upvalues: Smoothstep (copy)
    local Fish, FishBase = p86.Fish, p86.FishBase

    if not (Fish and Fish.Parent and FishBase) then
        return
    end

    local Motion = p86.Motion

    if Motion ~= p86.PoseMotion then
        p86.PoseMotion = Motion

        local Pose = p86.Pose

        if Pose then
            if Motion then
                if Motion.Blend == 0 then
                    p86.Blend = nil
                else
                    p86.Blend = {
                        From = table.clone(Pose),
                        Start = p87,
                        Duration = Motion.Blend or 0.26
                    }
                end
            else
                p86.Blend = {
                    From = table.clone(Pose),
                    Start = p87,
                    Duration = 0.26
                }
            end
        else
            p86.Blend = nil
        end
    end

    local v143, v144, v145, v146, v147, v148

    if Motion then
        v145 = math.clamp((p87 - Motion.Start) / Motion.Duration, 0, 1)

        if Motion.Kind == "Dive" then
            v143 = -p86.DiveDistance * v145 * v145
            v146 = -1.0821041362364843 * Smoothstep(v145 * 1.6)
            v144 = 0
            v147 = 0
            v148 = 0
        elseif Motion.Kind == "Reveal" then
            v143 = math.sin(v145 * 3.141592653589793) * (Motion.Hop or 1.4)

            local v151 = math.clamp(v145, 0, 1)

            v144 = 6.283185307179586 * (1 - (1 - v151) * (1 - v151))

            local v152 = Motion.Punch or 0.45
            local v153

            if v145 < 0.2 then
                local v155 = math.clamp(v145 / 0.2, 0, 1)

                v153 = 1 - (1 - v155) * (1 - v155)
            else
                v153 = 1 - Smoothstep((v145 - 0.2) / 0.8)
            end

            v146 = 0
            v147 = v152 * v153
            v148 = 0
        elseif Motion.Kind ~= "Custom" or not Motion.Fn then
            local v158 = math.clamp(math.min(v145 / 0.6, 1), 0, 1)
            local v159 = 1 - (1 - v158) * (1 - v158)
            local v161 = Smoothstep((math.max((v145 - 0.6) / 0.4, 0)))

            v143 = -p86.DiveDistance + (p86.DiveDistance + 2.8) * v159 - 2.8 * v161
            v146 = math.sin(v145 * 3.141592653589793) * 0.5934119456780721

            local v163 = math.clamp(v145, 0, 1)

            v144 = 6.283185307179586 * (1 - (1 - v163) * (1 - v163))
            v147 = math.sin(v145 * 3.141592653589793) * 0.16
            v148 = 0
        else
            local v165, v166, v167, v168, v169 = Motion.Fn(v145, p87 - Motion.Start)

            v143 = v165 or 0
            v146 = v166 or 0
            v144 = v167 or 0
            v147 = v168 or 0
            v148 = v169 or 0
        end
    else
        v145 = 0
        v143 = math.sin(p88 * 3.141592653589793 * 2 * 0.45) * 0.15
        v144 = math.sin(p88 * 3.141592653589793 * 2 * 0.17) * 0.08726646259971647

        local Flinch = p86.Flinch

        if Flinch then
            local v173 = math.clamp((p87 - Flinch.Start) / Flinch.Duration, 0, 1)

            if v173 >= 1 then
                v146 = 0
                v147 = 0
                v148 = 0
                p86.Flinch = nil
            else
                v144 += math.sin(p87 * 22) * 0.12217304763960307 * (1 - v173)
                v143 += math.sin(v173 * 3.141592653589793) * 0.45
                v146 = 0 + math.sin(v173 * 3.141592653589793) * 0.15707963267948966
                v147 = 0
                v148 = 0
            end
        else
            v146 = 0
            v147 = 0
            v148 = 0
        end
    end

    local Blend = p86.Blend

    if Blend then
        local v178 = math.clamp((p87 - Blend.Start) / Blend.Duration, 0, 1)

        if v178 >= 1 then
            p86.Blend = nil
        else
            local Offset = Blend.Offset

            if not Offset then
                local From = Blend.From

                Offset = {
                    Y = From.Y - v143,
                    Pitch = From.Pitch - v146,
                    Turn = (From.Turn - v144 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793,
                    Punch = From.Punch - v147,
                    Roll = From.Roll - v148
                }
                Blend.Offset = Offset
            end

            local v179 = 1 - Smoothstep(v178)

            v143 += Offset.Y * v179
            v146 += Offset.Pitch * v179
            v144 += Offset.Turn * v179
            v147 += Offset.Punch * v179
            v148 += Offset.Roll * v179
        end
    end

    local Pose = p86.Pose

    if Pose then
        Pose.Y = v143
        Pose.Pitch = v146
        Pose.Turn = v144
        Pose.Punch = v147
        Pose.Roll = v148
    else
        p86.Pose = {
            Y = v143,
            Pitch = v146,
            Turn = v144,
            Punch = v147,
            Roll = v148
        }
    end

    Fish:PivotTo(CFrame.new(0, v143, 0) * FishBase * CFrame.Angles(0, v144, 0) * CFrame.Angles(v146, 0, v148))

    if p86.FishScale and (not Motion or Motion.Kind ~= "Dive") then
        local v181 = p86.FishScale * math.max(v147 + 1, 0.02)

        if math.abs(v181 - (p86.AppliedScale or -1)) > 0.002 then
            p86.AppliedScale = v181
            Fish:ScaleTo(v181)
        end
    end

    if Motion and v145 >= 1 then
        p86.Motion = nil

        if Motion.OnDone then
            Motion.OnDone()
        end
    end
end

function t1.SetMotion(p89, p90) -- line: 1866
    local v183 = table.clone(p90)

    v183.Start = os.clock()
    v183.Duration = p90.Duration or 0.75
    p89.Motion = v183
end

function t1.FlashBody(p91, p92, p93, p94) -- line: 1875
    local Fish = p91.Fish

    if not (Fish and Fish.Parent) then
        return
    end

    local FlashHL = p91.FlashHL

    if not FlashHL or FlashHL.Parent ~= Fish then
        FlashHL = Instance.new("Highlight")
        FlashHL.Name = "StageFlash"
        FlashHL.OutlineTransparency = 1
        FlashHL.FillTransparency = 1
        FlashHL.DepthMode = Enum.HighlightDepthMode.Occluded
        FlashHL.Adornee = Fish
        FlashHL.Parent = Fish
        p91.FlashHL = FlashHL
    end

    FlashHL.FillColor = p92
    FlashHL.FillTransparency = p93
    p91:Tween(FlashHL, p94, {
        FillTransparency = 1
    })
end

function t1.ShadowTo(p95, p96, p97, p98) -- line: 1901
    local Shadow = p95.Shadow

    if not Shadow then
        return
    end

    local t11 = {
        Transparency = p97
    }

    if p96 then
        t11.Color3 = p96
    end

    p95:Tween(Shadow, p98, t11, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end

function t1.ResultLook(p99, p100) -- line: 1913
    -- upvalues: v3 (copy)
    local v184 = p99.Config.MutationConfig.Get(p100.To)

    return if v184 then v184.SurfaceColor else v3, v184 ~= nil and (v184.SellMultiplier or 0) >= 5
end

function t1.DiveCrossing(p101) -- line: 1924
    if p101.DiveDistance and p101.DiveDistance > 0 then
        return (math.sqrt((math.clamp(((if p101.FishBase then p101.FishBase.Position.Y else p101.WaterY) - p101.WaterY - (p101.FishHeight or 0) / 2) / p101.DiveDistance, 0.05, 1))))
    end

    return 0.5
end

function t1.DiveSplash(p102) -- line: 1932
    if p102.Splashed then
        return
    end

    p102.Splashed = true
    p102:Splash(1)
    p102.Modules.Sound.Play("CastImpact")
    p102.Modules.Sound.Play("WaterPop")
    p102.Dealer:Shake(0.5)
end

function t1.BeatDive(p103) -- line: 1943
    local Timing = p103.Config.MutationRerollConfig.Timing

    p103.Phase = "Dive"
    p103.CircleTarget = 0.3
    p103.Motion = {
        Kind = "Dive",
        Start = os.clock(),
        Duration = Timing.Descend
    }
    p103.ScrollTarget = 2.5
    p103.FallTarget = 0.35
    p103.BubbleTarget = 12
    p103.ShaftTarget = 1.5
    p103:ShadowTo(nil, 0.85, Timing.Descend * 0.8)
    p103:Ripple(false, 1)
end

function t1.BeatSubmerge(p104) -- line: 1957
    if p104.Fish then
        p104.Fish.Parent = nil
    end

    p104:ResetPose()
end

function t1.BeatCharge(p105) -- line: 1964
    -- upvalues: v3 (copy), v7 (copy)
    local Timing = p105.Config.MutationRerollConfig.Timing
    local Dealer = p105.Dealer

    p105:BeatSubmerge()
    p105.Phase = "Under"
    p105.WakeStart = os.clock()
    p105.WakeLength = Timing.Charge + Timing.Peak
    p105.WakeAngle = math.random() * 3.141592653589793 * 2
    p105.CircleTarget = 0.55
    p105.Charging = true
    p105.ChargeStart = os.clock()
    p105.ChargeLength = Timing.Charge
    p105.NextTickAt = nil
    p105.NextRippleAt = nil
    p105.NextPopAt = nil
    p105:Tween(p105.Tint, Timing.Charge * 0.85, {
        Value = v3
    }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
    p105:ShadowTo(v3, 0.5, Timing.Charge * 0.85)
    p105.GlowTarget = 0.8
    p105.BubbleTarget = 45
    p105.DripTarget = 14
    p105.MistTarget = 5
    p105.StreakTarget = 8
    p105.ShaftTarget = 4
    p105.ShaftScale = 0.8
    p105.ColumnTarget = 2.25
    p105.FallTarget = 0.7
    p105.ScrollTarget = 5
    p105.OrbDriver.Value = 0
    p105.ConvergeDriver.Value = 0
    p105:Tween(p105.OrbDriver, Timing.Charge, {
        Value = 1
    }, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
    Dealer:Drama(1.5, -6.5)
    Dealer:Vignette(0.55, v7, Timing.Charge)
    Dealer:Grade({
        Saturation = 0.05,
        Brightness = 0
    }, Timing.Charge)
end

function t1.BeatSurge(p106) -- line: 2002
    -- upvalues: Sound (copy), v5 (copy)
    p106.ShaftTarget = 9
    p106.ShaftScale = 1
    p106.StreakTarget = 24
    p106.ColumnTarget = 3.5
    p106.ShaftBurst = 5
    p106.CircleTarget = 0.8
    p106.CirclePunch = 0.25
    p106:ShadowTo(v5, 0.65, 0.4)
    Sound.Play({
        Name = "Growth",
        Volume = 0.7,
        PlaybackSpeed = 0.9
    })
end

function t1.BeatPeak(p107, p108) -- line: 2014
    -- upvalues: Sound (copy), v5 (copy), v7 (copy)
    local Dealer = p107.Dealer

    p107.Charging = false
    p107.ColumnTarget = 5
    p107.FallTarget = 1
    p107.ScrollTarget = 13
    p107.GlowTarget = 1.5
    p107.BubbleTarget = 120
    p107.DripTarget = 40
    p107.MistTarget = 10
    p107.StreakTarget = 50
    p107.ShaftTarget = 14
    p107.ShaftScale = 1.25
    p107.ShaftBurst = 16
    p107.CircleTarget = 1
    p107.CirclePunch = 0.6
    p107:ShadowTo(v5, 0.55, p108 * 0.5)

    if p107.Bubbles then
        p107.Bubbles:Emit(60)
    end

    if p107.Drips then
        p107.Drips:Emit(35)
    end

    if p107.Streaks then
        p107.Streaks:Emit(40)
    end

    if p107.BurstHost then
        p107.BurstHost.Position = p107.WaterPos + Vector3.new(0, 1.5, 0)
    end

    if p107.Star then
        p107.Star:Emit(2)
    end

    p107:Ripple(true, 2)
    p107:Tween(p107.ConvergeDriver, p108, {
        Value = 1
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    Dealer:Drama(2.2, -9)
    Dealer:VignettePulse(v7, 0.3, p108)
    Dealer:Grade({
        Brightness = 0.03
    }, p108 * 0.5)
    Dealer:Shake(0.9)
    Sound.Play({
        Name = "Magic_Explosion",
        Volume = 0.8,
        PlaybackSpeed = 1.2
    })
end

function t1.BeatEmerge(p109, p110, p111, p112, p113) -- line: 2055
    -- upvalues: v3 (copy)
    local Timing = p109.Config.MutationRerollConfig.Timing
    local Dealer = p109.Dealer

    p109.Phase = "Up"
    p109.EmergeAt = os.clock()
    p109.CircleTarget = 0.45
    p109.WakeStart = nil
    p109:ShowFish(p109.Item, p110.To, not p113, p109.SizeRatio)

    if p109.Fish and p109.FishBase then
        p109.Fish:PivotTo(CFrame.new(0, -p109.DiveDistance, 0) * p109.FishBase)
    end

    p109.Motion = {
        Kind = "Emerge",
        Start = os.clock(),
        Duration = Timing.Emerge
    }
    p109:Tween(p109.OrbDriver, 0, {
        Value = 0
    })
    p109.ColumnTarget = 0
    p109.GlowTarget = 1
    p109.BubbleTarget = 20
    p109.DripTarget = 25
    p109.MistTarget = 12
    p109.StreakTarget = 0
    p109.ShaftTarget = 3
    p109.ShaftScale = 1
    p109.ShaftBurst = 6
    p109.ScrollTarget = 5
    p109:ShadowTo(v3, 0.5, Timing.Emerge)
    p109:Splash(1.8)

    if p109.Crown then
        p109.Crown:Emit(24)
    end

    p109.Modules.Sound.Play("WaterDrop")
    p109.Modules.Sound.Play("WaterPop")
    Dealer:Drama(0.8, -3)
    Dealer:Grade({
        Brightness = 0.02
    }, 0.4)
    Dealer:Shake(0.7)

    if p113 then
        p109:After(Timing.Emerge, function() -- line: 2091
            -- upvalues: p109 (copy), p110 (copy), p111 (copy), p112 (copy)
            p109:Reveal(p110, p111, p112)
        end)
    end
end

function t1.BeatHold(p114, p115, p116) -- line: 2097
    -- upvalues: Smoothstep (copy), v7 (copy)
    p114.ScrollTarget = 1.7999999999999998
    p114.DripTarget = 4
    p114.MistTarget = 6
    p114.ShaftTarget = 1.5

    if p115 then
        return
    end

    p114.Dealer:Vignette(0.45, v7, p116)

    if p114.Fish then
        p114:SetMotion({
            Kind = "Custom",
            Duration = p116,
            Fn = function(p117, p118) -- Fn | line: 2108
                -- upvalues: Smoothstep (copy)
                local v187 = p117 * p117

                return 0.3 * Smoothstep(p117), 0, math.sin(p118 * 46) * 0.04363323129985824 * v187, v187 * 0.03, math.sin(p118 * 46 * 0.83 + 1) * 0.061086523819801536 * v187
            end
        })
    end
end

function t1.RevealContext(p119, p120, p121, p122) -- line: 2123
    -- upvalues: Debris (copy), RunService (copy), Sound (copy), v8 (copy)
    local Timing = p119.Config.MutationRerollConfig.Timing
    local v193 = p119.Config.MutationConfig.Get(p120.To)
    local Fish = p119.Fish
    local v194 = if p119.FishBase then p119.FishBase.Position else p119.WaterPos + Vector3.new(0, 4, 0)
    local v195, v196, v197

    if Fish and Fish.Parent then
        local _, BoundingBox = Fish:GetBoundingBox()

        v195 = math.max(BoundingBox.X, BoundingBox.Z, 0.5)
        v197 = math.max(math.min(BoundingBox.X, BoundingBox.Z), 0.3)
        v196 = math.max(BoundingBox.Y, 0.3)
    else
        v195 = 6
        v196 = 2
        v197 = 1.5
    end

    local SellMultiplier = v193 and v193.SellMultiplier or 1
    local Token = p119.Token
    local t12 = {
        Stage = p119,
        Result = p120,
        Info = v193,
        Color = p121,
        Glow = p121:Lerp(v8, 0.45),
        Rare = p122
    }

    t12.Level = if v193 then math.clamp(1 + 0.08 * SellMultiplier, 1, 2.2) else 0.8
    t12.Fish = Fish
    t12.Centre = v194
    t12.Length = v195
    t12.Height = v196
    t12.Width = v197
    t12.S = math.clamp(v195 / 8, 0.8, 2.4)
    t12.WaterY = p119.WaterY
    t12.WaterPos = p119.WaterPos
    t12.Shell = p119.Silhouette
    t12.Early = p119.Silhouette == nil
    t12.Folder = p119:RevealFolder()

    function t12.After(p123, p124) -- line: 2160
        -- upvalues: p119 (copy)
        p119:After(p123, p124)
    end

    function t12.Loop(p125) -- line: 2163
        -- upvalues: p119 (copy), Token (copy), t12 (copy), RunService (copy)
        local Folder = t12.Folder
        local elapsed = os.clock()

        task.spawn(function() -- line: 2166
            -- upvalues: p125 (copy), Folder (copy), elapsed (copy), p119 (copy), Token (copy), RunService (copy)
            while true do
                if p119.Token == Token and Folder.Parent then
                    local v202 = os.clock() - elapsed
                    local ok, result = pcall(p125, v202)

                    if not ok then
                        warn(string.format("mutation_reveal_loop_failed: %s", (tostring(result))))
                    elseif result then
                        RunService.Heartbeat:Wait()
                        continue
                    end
                end

                break
            end
        end)
    end

    function t12.Sound(p126, p127, p128) -- line: 2179
        -- upvalues: Sound (copy)
        p127 = p127 or 1
        Sound.Play({
            Name = p126,
            Volume = p128,
            PlaybackSpeed = p127
        })
    end

    function t12.Burst(p129, p130, p131) -- line: 2182
        -- upvalues: p119 (copy), p121 (copy)
        p119:Burst(p130 or p121, p129, p131)
    end

    function t12.Ripple(p132, p133) -- line: 2185
        -- upvalues: p119 (copy)
        p119:Ripple(p132, p133)
    end

    function t12.Shafts(p134, p135) -- line: 2188
        -- upvalues: p119 (copy)
        p119.ShaftScale = p135 or 1.5
        p119.ShaftTarget = 6

        if p134 then
            p119.ShaftBurst = 16
        end
    end

    function t12.Flood(p136) -- line: 2195
        -- upvalues: p119 (copy), p120 (copy), Timing (copy)
        local function flood() -- line: 2196
            -- upvalues: p119 (copy), p120 (copy), Timing (copy)
            if p119.Tint then
                p119:Tween(p119.Tint, Timing.Reveal * 0.6, {
                    Value = p119:WaterColorFor(p120.To)
                })
            end
        end

        if p136 and p136 > 0 then
            p119:After(p136, flood)
        elseif p119.Tint then
            p119:Tween(p119.Tint, Timing.Reveal * 0.6, {
                Value = p119:WaterColorFor(p120.To)
            })
        end
    end

    function t12.ShellTint(p137, p138) -- line: 2207
        -- upvalues: p119 (copy), t12 (copy)
        local Shell = t12.Shell

        if Shell and Shell.Parent then
            p119:Tween(Shell, p138, {
                FillColor = p137
            })
        end
    end

    function t12.ShellTo(p139, p140, p141) -- line: 2214
        -- upvalues: p119 (copy), t12 (copy), Debris (copy)
        local Shell = t12.Shell

        t12.Shell = nil

        if p119.Silhouette == Shell then
            p119.Silhouette = nil
        end

        if not (Shell and Shell.Parent) then
            return
        end

        p119:Tween(Shell, p140, {
            FillColor = p139
        })
        p119:After(p140, function() -- line: 2224
            -- upvalues: p141 (copy), Shell (copy), p119 (copy)
            p119:Tween(Shell, p141, {
                FillTransparency = 1
            })
        end)
        Debris:AddItem(Shell, p140 + p141 + 0.1)
    end

    function t12.Attach() -- line: 2229
        -- upvalues: p119 (copy), p120 (copy), t12 (copy)
        if not t12.Attached then
            t12.Attached = true
            p119:AttachAura(p120.To)
        end
    end

    function t12.Answer() -- line: 2236
        -- upvalues: p119 (copy), p120 (copy), t12 (copy)
        if t12.Answered then
            return
        end

        t12.Answered = true
        p119.Dealer:OnReveal(p120)
    end

    function t12.Flash(p142, p143, p144) -- line: 2243
        -- upvalues: p119 (copy)
        p119:FlashBody(p142, p143, p144)
    end

    function t12.Motion(p145) -- line: 2246
        -- upvalues: p119 (copy)
        p119:SetMotion(p145)
    end

    return t12
end

function t1.Reveal(p146, p147, p148, p149) -- line: 2256
    -- upvalues: v6 (copy), v7 (copy), v8 (copy), v20 (copy)
    local Timing = p146.Config.MutationRerollConfig.Timing
    local Dealer = p146.Dealer

    p146.Revealed = true
    p146.Mutation = p147.To
    p146.LightColor = p148
    p146:ApplyLightColor(p148)
    p146.FallTarget = 1

    if p146.Change == "Removed" then
        p146.CircleTarget = 0
    else
        p146.CircleTarget = 0.75
        p146.CirclePunch = 0.5
    end

    p146:ShadowTo(v6, 0.65, Timing.Reveal * 0.6)
    p146.GlowTarget = 1.3
    p146.BubbleTarget = 30
    p146.ShaftTarget = 6

    local v204 = p146.Change == "Removed"

    Dealer:VignettePulse(if v204 then v7 else p148, p149 and 0.25 or 0.4, Timing.Reveal)

    if v204 then
        Dealer:Grade({
            Saturation = -0.35,
            Brightness = -0.02,
            TintColor = v8
        }, 0.45)
    else
        Dealer:Grade({
            Saturation = 0.1,
            Brightness = 0.02,
            TintColor = v8:Lerp(p148, 0.12)
        }, 0.4)
    end

    Dealer:Drama(1.6, -5)
    Dealer:Shake(p149 and 0.9 or 0.5)
    p146:After(0.22, function() -- line: 2289
        -- upvalues: Dealer (copy)
        Dealer:Drama(0.3, 2)
    end)

    local v207, v208 = v20.For(p147.To, p146.Change)
    local v209 = p146:RevealContext(p147, p148, p149)
    local ok, result = pcall(v207, v209)

    if not ok then
        warn(string.format("mutation_reveal_style_failed: %s (%s)", tostring(v208), (tostring(result))))

        local Default = v20.Styles.Default

        pcall(Default, v209)
    end

    p146:After(Timing.Reveal, function() -- line: 2301
        -- upvalues: v209 (copy)
        v209.Answer()
    end)
end

function t1.RekinBreach(p150, p151) -- line: 2316
    -- upvalues: RunService (copy)
    local Island = rawget(p150, "Island")

    if typeof(Island) ~= "Instance" then
        Island = nil
    end

    local RekinPart = Island and Island:FindFirstChild("RekinPart")
    local WaterMiddle = p150.WaterMiddle

    if not Island or not RekinPart or not WaterMiddle then
        warn("mutation_stage_no_breach: the island needs RekinPart and WaterMiddle")

        return
    end

    local v210 = p150:BuildFish({
        Name = p150.Config.MutationRerollConfig.Rekin.Name,
        Data = {
            Size = 1
        }
    }, nil, 0.85)

    if v210 then
        v210.Name = "RekinBreach"

        local _, BoundingBox = v210:GetBoundingBox()
        local Y = BoundingBox.Y
        local v211 = p150.WaterY - Y * 0.7
        local v212 = Vector3.new(RekinPart.Position.X, v211, RekinPart.Position.Z)
        local v213 = Vector3.new(WaterMiddle.Position.X, v211, WaterMiddle.Position.Z)
        local v216 = math.max((if p150.FishBase then p150.FishBase.Position.Y + (p150.FishHeight or 0) / 2 else p150.WaterY) + 2.5, p150.WaterY + Y * 1.3) - v211
        local v219 = Vector3.new(v213.X - v212.X, 0, v213.Z - v212.Z)
        local Magnitude = v219.Magnitude
        local v220 = if Magnitude > 0.01 then v219.Unit else Vector3.new(0, 0, 1)

        v210:PivotTo(CFrame.lookAt(v212, v212 + v220))
        v210.Parent = Island

        local Token = p150.Token
        local elapsed = os.clock()
        local v222 = false
        local v223 = false
        local connection

        connection = RunService.RenderStepped:Connect(function() -- line: 2352
            -- upvalues: p150 (copy), p151 (copy), v210 (copy), Y (copy), v212 (copy), v213 (copy), v216 (copy), Magnitude (copy), v220 (copy), Token (copy), elapsed (copy), v222 (ref), v223 (ref), connection (ref)
            local v224 = (os.clock() - elapsed) / p151

            if p150.Token ~= Token or v224 >= 1 then
                connection:Disconnect()
                v210:Destroy()
            else
                local v225 = v216 * 4 * v224 * (1 - v224)
                local v227 = v212:Lerp(v213, v224) + Vector3.new(0, v225, 0)
                local v230 = math.atan2(v216 * 4 * (1 - 2 * v224), (math.max(Magnitude, 1)))
                local v232 = math.sin(v224 * 3.141592653589793) * 0.17453292519943295

                v210:PivotTo(CFrame.lookAt(v227, v227 + v220) * CFrame.Angles(v230, 0, v232))

                if not v222 and Y * 0.7 < v225 then
                    v222 = true
                    p150.Modules.Sound.Play("WaterPop")
                end

                if not v223 and v224 > 0.5 and v225 < Y * 1.0499999999999998 then
                    v223 = true
                    p150:Ripple(true, 3)
                    p150:Splash(1.3)
                    p150.Modules.Sound.Play("CastImpact")
                end
            end
        end)
    end
end

function t1.BeatRekin(p152, p153, p154) -- line: 2379
    -- upvalues: Sound (copy), v6 (copy), v8 (copy)
    local Dealer = p152.Dealer
    local Exclusive = p152.Content.Colors:RarityToColor3("Exclusive")

    p152:RekinBreach(p154)
    p152.GlowTarget = 1.7
    p152.BubbleTarget = 45
    p152.ShaftTarget = 9
    p152.ShaftScale = 1.9
    p152.ShaftBurst = 16
    p152:Burst(Exclusive, 2.4)
    p152:Ripple(true, 3)
    p152:Splash(1.5)

    if p152.Streaks then
        p152.Streaks:Emit(100)
    end

    if p152.Mist then
        p152.Mist:Emit(16)
    end

    p152:ShadowTo(Exclusive, 0.55, p154 * 0.25)
    p152:After(p154 * 0.35, function() -- line: 2398
        -- upvalues: p152 (copy), p154 (copy), v6 (copy)
        p152:ShadowTo(v6, 0.65, p154 * 0.5)
    end)
    Dealer:VignettePulse(Exclusive, 0.18, p154)
    Dealer:Grade({
        Saturation = 0.22,
        Brightness = 0.04,
        TintColor = v8:Lerp(Exclusive, 0.18)
    }, p154 * 0.4)
    Dealer:Drama(-7, 9)
    Dealer:Shake(1.2)
    p152:After(p154 * 0.7, function() -- line: 2407
        -- upvalues: Dealer (copy)
        Dealer:Drama(0.4, 2)
    end)
    Sound.Play({
        Name = "Magic_Explosion",
        Volume = 0.7,
        PlaybackSpeed = 1.15
    })
    p152.Modules.Sound.Play("CatchSecret")
    Dealer:OnRekin(p153)
end

function t1.BeatSettle(p155, p156, p157) -- line: 2415
    -- upvalues: v8 (copy)
    local Dealer = p155.Dealer

    p155.GlowTarget = 0.35
    p155.BubbleTarget = 3
    p155.DripTarget = 0
    p155.MistTarget = 1
    p155.StreakTarget = 0
    p155.ShaftTarget = 0.4
    p155.ShaftScale = 1
    p155.LightColor = nil
    p155.AppliedTint = nil
    p155.CircleTarget = 0
    p155.FallTarget = 0.2
    p155.ScrollTarget = 0.6
    Dealer:Drama(0, 0)
    Dealer:Vignette(1, p156, p157)
    Dealer:Grade({
        Saturation = 0,
        Brightness = 0,
        TintColor = v8
    }, p157)

    local Token = p155.Token

    task.delay(p157 + 2, function() -- line: 2434
        -- upvalues: p155 (copy), Token (copy)
        if p155.Token == Token then
            p155:DestroyRevealFX()
        end
    end)
end

function t1.BeatDone(p158, p159) -- line: 2441
    p158.Playing = false
    p158.Result = nil
    p158.Skipped = false
    p158.Dealer:OnSequenceDone(p159)
end

function t1.Skip(p160) -- line: 2451
    local Result, v235, v236, v237

    if not p160.Playing or not p160.Result or p160.Revealed or p160.Skipped then
        return
    else
        p160.Skipped = true
        Result = p160.Result
        v235, v236 = p160:ResultLook(Result)
        v237 = p160.Config.MutationRerollConfig.RevealOnEmerge == true
    end

    local Timing = p160.Config.MutationRerollConfig.Timing
    local Phase = p160.Phase
    local elapsed = os.clock()

    p160.Token += 1
    p160:CancelTweens()
    p160.Flinch = nil
    p160.WakeStart = nil

    local v239

    if Phase == "Up" then
        v239 = math.max((p160.EmergeAt or elapsed) + Timing.Emerge - elapsed, 0)

        if v237 then
            local Result2 = Result
            local v241 = v235
            local v242 = v236

            p160:After(v239, function() -- line: 2474
                -- upvalues: p160 (copy), Result2 (copy), v241 (copy), v242 (copy)
                p160:Reveal(Result2, v241, v242)
            end)
        end
    else
        local v243

        if Phase == "Under" then
            v243 = 0
        else
            p160.Phase = "Dive"
            p160.Motion = {
                Kind = "Dive",
                Duration = 0.22,
                Start = elapsed
            }

            local v244 = 0.22 * p160:DiveCrossing()

            v243 = 0.22
            p160:After(v244, function() -- line: 2483
                -- upvalues: p160 (copy)
                p160:DiveSplash()
            end)
        end

        p160:After(v243, function() -- line: 2488
            -- upvalues: p160 (copy)
            p160:BeatSubmerge()
            p160.Phase = "Under"
            p160:BeatPeak(0.3)
        end)

        local v245 = v243 + 0.3
        local Result2 = Result
        local v246 = v235
        local v247 = v236
        local v248 = v237

        p160:After(v245, function() -- line: 2494
            -- upvalues: p160 (copy), Result2 (copy), v246 (copy), v247 (copy), v248 (copy)
            p160:BeatEmerge(Result2, v246, v247, v248)
        end)
        v239 = v245 + Timing.Emerge
    end

    p160:After(v239, function() -- line: 2499
        -- upvalues: p160 (copy), v237 (ref)
        p160:BeatHold(v237, 0.2)
    end)

    local v249 = v239 + 0.2

    p160:After(v249, function() -- line: 2503
        -- upvalues: p160 (copy), Result (ref), v235 (ref), v236 (ref), v237 (ref)
        if not v237 then
            p160:Reveal(Result, v235, v236)
        end
    end)

    local v250 = v249 + Timing.Reveal

    if Result.Rekin then
        local Result2 = Result

        p160:After(v250, function() -- line: 2510
            -- upvalues: p160 (copy), Timing (copy), Result2 (copy)
            p160:BeatRekin(Result2, Timing.Rekin)
        end)
        v250 += Timing.Rekin
    end

    p160:After(v250, function() -- line: 2515
        -- upvalues: p160 (copy), v235 (ref), Timing (copy)
        p160:BeatSettle(v235, Timing.Settle)
    end)
    p160:After(v250 + Timing.Settle, function() -- line: 2519
        -- upvalues: p160 (copy), Result (ref)
        p160:BeatDone(Result)
    end)
end

function t1.Play(p161, p162) -- line: 2524
    -- upvalues: Sound (copy)
    local Island = rawget(p161, "Island")

    if typeof(Island) ~= "Instance" or not Island or not p161.Tint or not p161.Item then
        return
    end

    p161:Abort(false)
    p161.Token += 1
    p161.Playing = true
    p161.Result = p162
    p161.Revealed = false
    p161.Skipped = false
    p161.Splashed = false
    p161.Phase = "React"
    p161.Change = p162.Change or "None"

    local v252 = tonumber(p162.FromSize) or 0

    p161.SizeRatio = if v252 > 0 and p162.Size then p162.Size / v252 else 1

    local Timing = p161.Config.MutationRerollConfig.Timing
    local v254 = p161.Config.MutationRerollConfig.RevealOnEmerge == true
    local v255, v256 = p161:ResultLook(p162)
    local Dealer = p161.Dealer

    p161.Flinch = {
        Start = os.clock(),
        Duration = Timing.React
    }
    Sound.Play({
        Name = "Swirly_Beep",
        Volume = 0.6,
        PlaybackSpeed = 1.1
    })
    Dealer:Drama(0.4, -1)

    local v257 = 0 + Timing.React

    p161:After(v257, function() -- line: 2552
        -- upvalues: p161 (copy)
        p161:BeatDive()
    end)
    p161:After(v257 + Timing.Descend * p161:DiveCrossing(), function() -- line: 2557
        -- upvalues: p161 (copy)
        p161:DiveSplash()
    end)

    local v259 = v257 + Timing.Descend

    p161:After(v259, function() -- line: 2562
        -- upvalues: p161 (copy)
        p161:BeatCharge()
    end)
    p161:After(v259 + Timing.Charge * 0.55, function() -- line: 2565
        -- upvalues: p161 (copy)
        p161:BeatSurge()
    end)

    local v261 = v259 + Timing.Charge

    p161:After(v261, function() -- line: 2570
        -- upvalues: p161 (copy), Timing (copy)
        p161:BeatPeak(Timing.Peak)
    end)

    local v262 = v261 + Timing.Peak

    p161:After(v262, function() -- line: 2575
        -- upvalues: p161 (copy), p162 (copy), v255 (copy), v256 (copy), v254 (copy)
        p161:BeatEmerge(p162, v255, v256, v254)
    end)

    local v263 = v262 + Timing.Emerge

    p161:After(v263, function() -- line: 2580
        -- upvalues: p161 (copy), Timing (copy), v254 (copy)
        p161:BeatHold(v254, Timing.Hold)
    end)

    local v264 = v263 + Timing.Hold

    p161:After(v264, function() -- line: 2585
        -- upvalues: p161 (copy), p162 (copy), Timing (copy), v255 (copy), v256 (copy), Dealer (copy), v254 (copy)
        if v254 then
            Dealer:VignettePulse(v255, 0.5, Timing.Reveal)
            p161.Modules.Sound.Play("Twinkle")
        else
            p161:Reveal(p162, v255, v256)
        end
    end)

    local v265 = v264 + Timing.Reveal

    if p162.Rekin then
        p161:After(v265, function() -- line: 2597
            -- upvalues: p161 (copy), p162 (copy), Timing (copy)
            p161:BeatRekin(p162, Timing.Rekin)
        end)
        v265 += Timing.Rekin
    end

    p161:After(v265, function() -- line: 2603
        -- upvalues: p161 (copy), Timing (copy), v255 (copy)
        p161:BeatSettle(v255, Timing.Settle)
    end)
    p161:After(v265 + Timing.Settle, function() -- line: 2608
        -- upvalues: p161 (copy), p162 (copy)
        p161:BeatDone(p162)
    end)
end

function t1.Abort(p163, p164) -- line: 2616
    local Result, Playing, Revealed = p163.Result, p163.Playing, p163.Revealed

    p163.Token += 1
    p163.Playing = false
    p163.Result = nil
    p163.Skipped = false
    p163.Charging = false
    p163.Phase = nil
    p163.WakeStart = nil
    p163.CircleTarget = 0
    p163.CirclePunch = 0
    p163.Motion = nil

    if p163.Pose then
        p163.Pose.Punch = 0
    end

    p163.Flinch = nil
    p163:CancelTweens()
    p163:DestroyRevealFX()

    if p163.Fish and p163.Fish.Parent and p163.FishScale then
        p163.Fish:ScaleTo(p163.FishScale)
        p163.AppliedScale = p163.FishScale
    end

    if Playing and Result then
        p163.Mutation = Result.To
    end

    if p163.Tint then
        p163.Tint.Value = p163:WaterColorFor(p163.Mutation)
    end

    p163.ScrollTarget = 0.6
    p163.FallTarget = 0.15
    p163.GlowTarget = 0.25
    p163.ColumnTarget = 0
    p163.BubbleTarget = 3
    p163.DripTarget = 0
    p163.MistTarget = 1
    p163.StreakTarget = 0
    p163.ShaftTarget = 0.4
    p163.ShaftScale = 1
    p163.ShaftBurst = 0
    p163.LightColor = nil
    p163.AppliedTint = nil

    if p163.OrbDriver then
        p163.OrbDriver.Value = 0
    end

    if p163.ConvergeDriver then
        p163.ConvergeDriver.Value = 0
    end

    if Playing and Result and not Revealed and p164 then
        p163.Dealer:NotifyResult(Result)
    end
end

return t1
