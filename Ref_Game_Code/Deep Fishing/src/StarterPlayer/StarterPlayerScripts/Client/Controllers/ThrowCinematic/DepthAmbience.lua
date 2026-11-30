-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local SFXFolder = require(ReplicatedStorage.Shared.Utils.Common.SFXFolder)
local t1 = {}

local function at(p1, p2) -- line: 21
    local v1 = p1[1]

    if p2 <= v1[1] then
        return v1[2]
    end

    for i = 2, #p1 do
        local v2 = p1[i]

        if p2 < v2[1] then
            local v3 = p1[i - 1]
            local v4 = (p2 - v3[1]) / (v2[1] - v3[1])

            if typeof(v3[2]) == "Color3" then
                return v3[2]:Lerp(v2[2], v4)
            end

            return v3[2] + (v2[2] - v3[2]) * v4
        end
    end

    return p1[#p1][2]
end

local function range(p3) -- line: 40
    return NumberRange.new(p3[1], p3[2])
end

local function spread(p4, p5) -- line: 44
    local v6 = (p4[1] + p4[2]) * 0.5
    local v7 = (p4[2] - p4[1]) * 0.5

    return NumberSequence.new({
        NumberSequenceKeypoint.new(0, v6, v7),
        NumberSequenceKeypoint.new(1, v6 * p5, v7 * p5)
    })
end

local function fadeSequence(p6) -- line: 53
    return NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1 - p6),
        NumberSequenceKeypoint.new(0.5, 1 - p6 * 0.35),
        NumberSequenceKeypoint.new(1, 1)
    })
end

function t1.Settings(p7) -- line: 61
    return p7.Config.UnderwaterLookConfig.Ambience
end

function t1.Init(p8) -- line: 65
    p8.On = false
    p8.Fade = 0
    p8.Conn = false
    p8.Shade = false
    p8.TopGradient = false
    p8.BottomGradient = false
    p8.ShadeTop = -1
    p8.ShadeBottom = -1
    p8.Host = false
    p8.Snow = false
    p8.GlowCyan = false
    p8.GlowViolet = false
    p8.Rush = false
    p8.LureGlow = false
    p8.SurfaceAt = 0
    p8.RigRates = setmetatable({}, {
        __mode = "k"
    })
    p8.Scale = 1
    p8.LastY = false
    p8.Vertical = 0
    p8.Bed = false
    p8.Hum = false
    p8.Muffle = false
    p8.ColorDepth = -100
end

function t1.BuildShade(p9) -- line: 91
    -- upvalues: Players (copy), fadeSequence (copy)
    local Shade = p9.Shade

    if Shade and Shade.Parent then
        return Shade
    end

    local Shade2 = p9:Settings().Shade
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")

    if not PlayerGui then
        return nil
    end

    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "DepthShade"
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = Shade2.DisplayOrder
    ScreenGui.Enabled = false

    local function band(p10, p11, p12, p13, p14) -- line: 107
        -- upvalues: ScreenGui (copy), fadeSequence (copy)
        local Frame = Instance.new("Frame")

        Frame.Name = p10
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.Size = UDim2.fromScale(1, p11)
        Frame.Position = UDim2.fromScale(0.5, p12)
        Frame.BackgroundColor3 = p13
        Frame.BorderSizePixel = 0

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Rotation = p14
        UIGradient.Transparency = fadeSequence(0)
        UIGradient.Parent = Frame
        Frame.Parent = ScreenGui

        return UIGradient
    end

    p9.TopGradient = band("Surface", Shade2.TopHeight, Shade2.TopHeight * 0.5, Shade2.TopColor, 90)
    p9.BottomGradient = band("Abyss", Shade2.BottomHeight, 1 - Shade2.BottomHeight * 0.5, Shade2.BottomColor, 270)
    p9.ShadeTop = -1
    p9.ShadeBottom = -1
    ScreenGui.Parent = PlayerGui
    p9.Shade = ScreenGui

    return ScreenGui
end

function t1.BuildHost(p15) -- line: 131
    -- upvalues: spread (copy)
    local Host = p15.Host

    if Host and Host.Parent then
        return Host
    end

    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    local v8 = p15:Settings()
    local Part = Instance.new("Part")

    Part.Name = "DepthSnow"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = v8.Snow.Box
    Part.CFrame = CurrentCamera.CFrame

    local Snow = v8.Snow
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Name = "Snow"
    ParticleEmitter.Texture = Snow.Texture
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LightEmission = Snow.Glow[1][2]
    ParticleEmitter.Brightness = Snow.Brightness
    ParticleEmitter.Color = ColorSequence.new(Snow.Color[1][2])

    local Lifetime = Snow.Lifetime

    ParticleEmitter.Lifetime = NumberRange.new(Lifetime[1], Lifetime[2])

    local Speed = Snow.Speed

    ParticleEmitter.Speed = NumberRange.new(Speed[1], Speed[2])
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Acceleration = Vector3.new(0, Snow.Rise, 0)
    ParticleEmitter.Drag = 0.6
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.RotSpeed = NumberRange.new(-30, 30)
    ParticleEmitter.Size = spread(Snow.Size, 0.7)
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, 0.35),
        NumberSequenceKeypoint.new(0.8, 0.45),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box
    ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    ParticleEmitter.Rate = 0
    ParticleEmitter.Parent = Part

    local Glow = v8.Glow

    local function glow(p16, p17) -- line: 180
        -- upvalues: Part (copy), Glow (copy), spread (copy)
        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Name = p16
        ParticleEmitter.Texture = Glow.Texture
        ParticleEmitter.LightInfluence = 0
        ParticleEmitter.LightEmission = 1
        ParticleEmitter.Brightness = Glow.Brightness
        ParticleEmitter.Color = ColorSequence.new(p17[1], p17[2])

        local Lifetime = Glow.Lifetime

        ParticleEmitter.Lifetime = NumberRange.new(Lifetime[1], Lifetime[2])

        local Speed = Glow.Speed

        ParticleEmitter.Speed = NumberRange.new(Speed[1], Speed[2])
        ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
        ParticleEmitter.Acceleration = Vector3.new(0, Glow.Rise, 0)
        ParticleEmitter.Drag = 0.8
        ParticleEmitter.Size = spread(Glow.Size, 0.8)
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.2, 0.15),
            NumberSequenceKeypoint.new(0.5, 0.5),
            NumberSequenceKeypoint.new(0.8, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        })
        ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box
        ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
        ParticleEmitter.Rate = 0
        ParticleEmitter.Parent = Part

        return ParticleEmitter
    end

    p15.GlowCyan = glow("GlowCyan", Glow.Cyan)
    p15.GlowViolet = glow("GlowViolet", Glow.Violet)

    local Rush = v8.Rush
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Name = "Rush"
    ParticleEmitter2.Texture = Rush.Texture
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.LightEmission = 0.5
    ParticleEmitter2.Color = ColorSequence.new(Rush.Color)
    ParticleEmitter2.Orientation = Enum.ParticleOrientation.VelocityParallel
    ParticleEmitter2.Rotation = NumberRange.new(90)
    ParticleEmitter2.EmissionDirection = Enum.NormalId.Top
    ParticleEmitter2.SpreadAngle = Vector2.new(4, 4)

    local Lifetime2 = Rush.Lifetime

    ParticleEmitter2.Lifetime = NumberRange.new(Lifetime2[1], Lifetime2[2])

    local Speed2 = Rush.Speed

    ParticleEmitter2.Speed = NumberRange.new(Speed2[1], Speed2[2])
    ParticleEmitter2.Size = spread(Rush.Size, 0.5)
    ParticleEmitter2.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.25, 0.55),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter2.Shape = Enum.ParticleEmitterShape.Box
    ParticleEmitter2.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    ParticleEmitter2.Rate = 0
    ParticleEmitter2.Parent = Part
    p15.Rush = ParticleEmitter2
    p15.Snow = ParticleEmitter
    p15.ColorDepth = -100
    Part.Parent = CurrentCamera
    p15.Host = Part

    return Part
end

function t1.PlayLoop(_, p19) -- line: 241
    -- upvalues: SoundService (copy), SFXFolder (copy)
    local v9 = SoundService:FindFirstChild(p19.Sound, true)

    if not (v9 and v9:IsA("Sound")) then
        return nil
    end

    local clone = v9:Clone()

    clone.Looped = true
    clone.Volume = 0
    clone.Parent = SFXFolder()

    if p19.Start then
        clone.TimePosition = p19.Start
    end

    clone:Play()

    return clone
end

function t1.BuildMuffle(p20) -- line: 257
    -- upvalues: SoundService (copy)
    local Muffle = p20.Muffle

    if Muffle and Muffle.Parent then
        return Muffle
    end

    local Music = SoundService:FindFirstChild("Music")

    if not (Music and Music:IsA("SoundGroup")) then
        return nil
    end

    local UnderwaterMuffle = Music:FindFirstChild("UnderwaterMuffle")

    if UnderwaterMuffle then
        UnderwaterMuffle:Destroy()
    end

    local EqualizerSoundEffect = Instance.new("EqualizerSoundEffect")

    EqualizerSoundEffect.Name = "UnderwaterMuffle"
    EqualizerSoundEffect.LowGain = 0
    EqualizerSoundEffect.MidGain = 0
    EqualizerSoundEffect.HighGain = 0
    EqualizerSoundEffect.Parent = Music
    p20.Muffle = EqualizerSoundEffect

    return EqualizerSoundEffect
end

function t1.Enter(p21, p22) -- line: 280
    -- upvalues: Players (copy), RunService (copy)
    if p22 then
        return
    end

    p21.On = true
    p21.LastY = false
    p21.Vertical = 0
    p21.Scale = p21:Settings().Tiers[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1
    p21:ScaleRig()

    local v10 = p21:BuildShade()

    if v10 then
        v10.Enabled = true
    end

    if not rawget(p21.Cinematic, "Simple") then
        p21:BuildHost()
    end

    local v11 = p21:Settings()
    local Bed = p21.Bed

    if not (Bed and Bed.Parent) then
        p21.Bed = p21:PlayLoop(v11.Bed) or false
    end

    local Hum = p21.Hum

    if not (Hum and Hum.Parent) then
        p21.Hum = p21:PlayLoop(v11.Hum) or false

        if p21.Hum then
            p21.Hum.PlaybackSpeed = v11.Hum.Pitch
        end
    end

    p21:BuildMuffle()

    if not p21.Conn then
        p21.Conn = RunService.RenderStepped:Connect(function(p23) -- line: 310
            -- upvalues: p21 (copy)
            local Step = p21.Step
            local ok, result = pcall(Step, p21, p23)

            if not ok then
                warn(string.format("depth_ambience_step_failed: %s", (tostring(result))))
                p21:Shutdown()
            end
        end)
    end
end

function t1.ScaleRig(p24) -- line: 320
    local Effects = p24.Cinematic.Sub.Effects
    local UnderwaterCamToggles = rawget(Effects, "UnderwaterCamToggles")

    if not UnderwaterCamToggles then
        return
    end

    local t4 = {}

    for _, v12 in ipairs(rawget(Effects, "UnderwaterSunlight") or {}) do
        t4[v12[1]] = true
    end

    local RigRates = p24.RigRates

    for _, v13 in ipairs(UnderwaterCamToggles) do
        if v13:IsA("ParticleEmitter") and not t4[v13] then
            local v14 = RigRates[v13]

            if not v14 then
                v14 = v13.Rate
                RigRates[v13] = v14
            end

            v13.Rate = v14 * p24.Scale
        end
    end
end

function t1.Exit(p25) -- line: 343
    if p25.On then
        p25.On = false

        for _, v15 in ipairs({
                p25.Snow,
                p25.GlowCyan,
                p25.GlowViolet,
                p25.Rush
            }) do
            if v15 and v15.Parent then
                v15.Rate = 0
            end
        end

        p25:DropLure()

        local Surface = p25:Settings().Surface
        local elapsed = os.clock()

        if p25.Vertical > Surface.MinRise and elapsed - p25.SurfaceAt > Surface.Cooldown and not rawget(p25.Cinematic, "Simple") then
            p25.SurfaceAt = elapsed
            p25:Surfacing()
        end
    end
end

function t1.Surfacing(p26) -- line: 362
    -- upvalues: Debris (copy), Players (copy), TweenService (copy)
    local Surface = p26:Settings().Surface
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")

    if not PlayerGui then
        return
    end

    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "SurfaceDrops"
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = p26:Settings().Shade.DisplayOrder

    local Frame = Instance.new("Frame")

    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundColor3 = Surface.Color
    Frame.BackgroundTransparency = 1 - Surface.Wash
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    TweenService:Create(Frame, TweenInfo.new(Surface.WashTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    }):Play()

    local v16 = Surface.WashTime

    for _ = 1, Surface.Drops do
        local v17 = Surface.Size[1] + math.random() * (Surface.Size[2] - Surface.Size[1])
        local v18 = Surface.Fall[1] + math.random() * (Surface.Fall[2] - Surface.Fall[1])
        local v19 = Surface.Life[1] + math.random() * (Surface.Life[2] - Surface.Life[1])

        v16 = math.max(v16, v19)

        local ImageLabel = Instance.new("ImageLabel")

        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.Image = Surface.Texture
        ImageLabel.ImageColor3 = Surface.Color
        ImageLabel.ImageTransparency = 1 - Surface.Alpha * (0.6 + math.random() * 0.4)

        local v20 = UDim2.fromScale(0.05 + math.random() * 0.9, 0.05 + math.random() * 0.55)

        ImageLabel.Position = v20
        ImageLabel.Size = UDim2.fromScale(0, v17)

        local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")

        UIAspectRatioConstraint.AspectRatio = 0.7
        UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height
        UIAspectRatioConstraint.Parent = ImageLabel
        ImageLabel.Parent = ScreenGui
        TweenService:Create(ImageLabel, TweenInfo.new(v19, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            ImageTransparency = 1,
            Position = v20 + UDim2.fromScale(0, v18),
            Size = UDim2.fromScale(0, v17 * 1.35)
        }):Play()
    end

    ScreenGui.Parent = PlayerGui
    Debris:AddItem(ScreenGui, v16 + 0.1)
end

function t1.DropLure(p27) -- line: 412
    -- upvalues: Debris (copy)
    local LureGlow = p27.LureGlow

    p27.LureGlow = false

    if not LureGlow then
        return
    end

    LureGlow.Rate = 0

    local LureGlowParent = LureGlow.Parent

    if LureGlowParent then
        Debris:AddItem(LureGlowParent, p27:Settings().Lure.Lifetime + 0.1)
    end
end

function t1.SetLure(p28, p29) -- line: 425
    if p28.On then
        local Lure = p28:Settings().Lure
        local v22 = math.clamp((p29 - Lure.From) / (Lure.Full - Lure.From), 0, 1) * p28.Fade
        local ActiveBait = p28.Cinematic.ActiveBait
        local LureGlow = p28.LureGlow
        local ParticleEmitter

        if not LureGlow or LureGlow.Parent and LureGlow.Parent.Parent == ActiveBait and ActiveBait and ActiveBait.Parent then
            ParticleEmitter = LureGlow
        else
            ParticleEmitter = false
            p28:DropLure()
        end

        local v23 = v22 <= 0
        local Simple = if not v23 then rawget(p28.Cinematic, "Simple") else nil

        if v23 or Simple then
            if ParticleEmitter then
                ParticleEmitter.Rate = 0
            end
        else
            if not ParticleEmitter then
                if not (ActiveBait and ActiveBait:IsA("BasePart") and ActiveBait.Parent) then
                    return
                end

                local Attachment = Instance.new("Attachment")

                Attachment.Name = "DepthLureGlow"
                ParticleEmitter = Instance.new("ParticleEmitter")
                ParticleEmitter.Texture = Lure.Texture
                ParticleEmitter.Color = ColorSequence.new(Lure.Color)
                ParticleEmitter.LightEmission = 1
                ParticleEmitter.LightInfluence = 0
                ParticleEmitter.LockedToPart = true
                ParticleEmitter.Speed = NumberRange.new(0)
                ParticleEmitter.Lifetime = NumberRange.new(Lure.Lifetime)
                ParticleEmitter.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, Lure.Size * 0.6),
                    NumberSequenceKeypoint.new(0.4, Lure.Size),
                    NumberSequenceKeypoint.new(1, Lure.Size * 1.15)
                })
                ParticleEmitter.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.35, 1 - Lure.Peak),
                    NumberSequenceKeypoint.new(1, 1)
                })
                ParticleEmitter.ZOffset = -0.5
                ParticleEmitter.Rate = 0
                ParticleEmitter.Parent = Attachment
                Attachment.Parent = ActiveBait
                p28.LureGlow = ParticleEmitter
            end

            ParticleEmitter.Rate = Lure.Rate * v22
        end
    end
end

function t1.SetShade(p30, p31) -- line: 477
    -- upvalues: at (copy), fadeSequence (copy)
    local TopGradient, BottomGradient = p30.TopGradient, p30.BottomGradient

    if not (TopGradient and BottomGradient and TopGradient.Parent) then
        return
    end

    local Shade = p30:Settings().Shade
    local v24 = at(Shade.Top, p31) * p30.Fade
    local v25 = at(Shade.Bottom, p31) * p30.Fade

    if math.abs(v24 - p30.ShadeTop) > 0.004 then
        p30.ShadeTop = v24
        TopGradient.Transparency = fadeSequence(v24)
    end

    if math.abs(v25 - p30.ShadeBottom) > 0.004 then
        p30.ShadeBottom = v25
        BottomGradient.Transparency = fadeSequence(v25)
    end

    TopGradient.Offset = Vector2.new(0, math.sin(os.clock() * 3.141592653589793 * 2 * Shade.ShimmerHz) * Shade.Shimmer)
end

function t1.SetParticles(p32, p33) -- line: 496
    -- upvalues: at (copy)
    local Host = p32.Host
    local CurrentCamera = workspace.CurrentCamera
    local v29 = if not p32.On or Host and Host.Parent or rawget(p32.Cinematic, "Simple") then Host else p32:BuildHost()

    if v29 and v29.Parent and CurrentCamera then
        local v30 = p32:Settings()

        v29.CFrame = CFrame.new((CurrentCamera.CFrame * CFrame.new(0, 0, -v30.Snow.Ahead)).Position)

        if p32.On then
            local v31 = p32.Fade * p32.Scale
            local Snow = p32.Snow

            if Snow then
                Snow.Rate = at(v30.Snow.Rate, p33) * v31
            end

            local v32 = at(v30.Glow.Rate, p33) * v31 * 0.5

            if p32.GlowCyan then
                p32.GlowCyan.Rate = v32
            end

            if p32.GlowViolet then
                p32.GlowViolet.Rate = v32
            end

            local Rush = p32.Rush

            if Rush then
                local Rush2 = v30.Rush
                local v34 = math.clamp((math.abs(p32.Vertical) - Rush2.From) / (Rush2.Full - Rush2.From), 0, 1)

                Rush.Rate = Rush2.Rate * v34 * v31

                local v35 = if p32.Vertical < 0 then Enum.NormalId.Top else Enum.NormalId.Bottom

                if Rush.EmissionDirection ~= v35 then
                    Rush.EmissionDirection = v35
                end
            end

            if Snow and math.abs(p33 - p32.ColorDepth) > 2 then
                p32.ColorDepth = p33
                Snow.Color = ColorSequence.new(at(v30.Snow.Color, p33))
                Snow.LightEmission = at(v30.Snow.Glow, p33)
            end
        end
    end
end

function t1.SetAudio(p34, p35) -- line: 539
    -- upvalues: at (copy)
    local v37 = p34:Settings()
    local Fade, Bed = p34.Fade, p34.Bed

    if Bed and Bed.Parent then
        Bed.Volume = at(v37.Bed.Volume, p35) * Fade
        Bed.PlaybackSpeed = at(v37.Bed.Pitch, p35)
    end

    local Hum = p34.Hum

    if Hum and Hum.Parent then
        Hum.Volume = at(v37.Hum.Volume, p35) * Fade
    end

    local Muffle = p34.Muffle

    if Muffle and Muffle.Parent then
        Muffle.HighGain = at(v37.Muffle.High, p35) * Fade
        Muffle.MidGain = at(v37.Muffle.Mid, p35) * Fade
    end
end

function t1.Step(p36, p37) -- line: 558
    local v38 = p36:Settings()
    local v39 = if p36.On then 1 else 0
    local v40 = if p36.On then v38.FadeIn else v38.FadeOut

    if p36.Fade < v39 then
        p36.Fade = math.min(p36.Fade + p37 / v40, v39)
    elseif v39 < p36.Fade then
        p36.Fade = math.max(p36.Fade - p37 / v40, v39)
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera and p37 > 0 then
        local Y = CurrentCamera.CFrame.Position.Y
        local LastY = p36.LastY

        p36.LastY = Y

        local v43 = if LastY then math.clamp((Y - LastY) / p37, -400, 400) else 0

        p36.Vertical = p36.Vertical + (v43 - p36.Vertical) * (1 - math.exp(-p37 / v38.Rush.Smoothing))
    end

    local v47 = rawget(p36.Cinematic.Sub.DepthLook, "Depth") or 0

    p36:SetShade(v47)
    p36:SetParticles(v47)
    p36:SetLure(v47)
    p36:SetAudio(v47)

    if not p36.On and p36.Fade <= 0 then
        p36:Shutdown()
    end
end

function t1.Shutdown(p38) -- line: 586
    -- upvalues: Debris (copy)
    p38.On = false
    p38.Fade = 0

    if p38.Conn then
        p38.Conn:Disconnect()
        p38.Conn = false
    end

    local Shade = p38.Shade

    if Shade and Shade.Parent then
        Shade.Enabled = false
    end

    for _, v48 in ipairs({
            p38.Snow,
            p38.GlowCyan,
            p38.GlowViolet,
            p38.Rush
        }) do
        if v48 and v48.Parent then
            v48.Rate = 0
        end
    end

    p38:DropLure()

    local Host = p38.Host

    if Host and Host.Parent then
        Debris:AddItem(Host, p38:Settings().Snow.Lifetime[2] + 0.5)
    end

    for _, v49 in ipairs({ "Host", "Snow", "GlowCyan", "GlowViolet", "Rush" }) do
        p38[v49] = false
    end

    for _, v50 in ipairs({ "Bed", "Hum", "Muffle" }) do
        local v51 = p38[v50]

        if v51 and v51.Parent then
            v51:Destroy()
        end

        p38[v50] = false
    end
end

return t1
