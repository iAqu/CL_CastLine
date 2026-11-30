-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Time = require(ReplicatedStorage.Shared.Modules.Time)
local v1 = Color3.fromRGB(14, 14, 22)
local v2 = Color3.fromRGB(70, 70, 84)
local t1 = {
    EnsoFrontPivot = 0.06,
    EnsoBackPivot = -0.045,
    SymbolPivot = 1
}
local v3 = Color3.fromRGB(12, 12, 18)
local v4 = Color3.fromRGB(255, 236, 190)
local v5 = Color3.fromRGB(255, 240, 214)
local v6 = Color3.fromRGB(226, 228, 244)
local t2 = {
    EnsoBackPivot = 0.2,
    SymbolPivot = 0.32,
    EnsoFrontPivot = 0.46
}
local t3 = {
    Running = false,
    WaterOn = false,
    Sky = false,
    BreathGrade = false,
    Discs = false,
    EndedAt = false,
    Waves = false,
    WaveHost = false,
    BreathToken = 0,
    TimeScale = 1,
    HushAt = false,
    HushConn = false,
    HushGrade = false,
    HushSuck = false,
    Curtain = false,
    ColourAt = false,
    ArriveAt = false,
    Closing = false,
    Released = false,
    WorldRestored = true,
    Chimes = false,
    ChimesLevel = 0,
    MusicBase = false,
    MusicRestoring = false,
    SkyDegrees = 0,
    LastStep = 0,
    Atmosphere = {
        Density = 0.26,
        Offset = 0.12,
        Glare = 0,
        Haze = 1.1,
        Color = Color3.fromRGB(182, 182, 200),
        Decay = Color3.fromRGB(84, 84, 110)
    },
    NightClock = 14,
    Lighting = {
        ColorCorrection = {
            Offset = true,
            Saturation = -0.3,
            Brightness = 0.03,
            Contrast = 0.12,
            TintColor = Color3.fromRGB(232, 234, 250)
        },
        Bloom = {
            Intensity = 0.4,
            Size = 26,
            Threshold = 1.25
        },
        Lighting = {
            Ambient = Color3.fromRGB(158, 158, 186)
        }
    }
}

local function ease(p1) -- line: 141
    local v7 = math.clamp(p1, 0, 1)

    return v7 * v7 * v7 * (v7 * (v7 * 6 - 15) + 10)
end

local function outCubic(p2) -- line: 146
    local v8 = 1 - math.clamp(p2, 0, 1)

    return 1 - v8 * v8 * v8
end

local function backOut(p3) -- line: 151
    local v9 = math.clamp(p3, 0, 1) - 1

    return v9 * 2.1 * v9 * v9 + 1 + v9 * 1.1 * v9
end

function t3.WaterZones(p4) -- line: 156
    local v10 = p4.Controllers and p4.Controllers.ThrowCinematic

    return v10 and v10.Sub and v10.Sub.WaterZones
end

function t3.TintWater(p5, p6, p7) -- line: 161
    -- upvalues: v1 (copy), v2 (copy)
    local v11 = p5:WaterZones()

    if v11 then
        if p6 then
            v11:SetOverlay(v1, p7, Enum.EasingDirection.Out, {
                Strength = 0.92,
                Reflectance = 0.12,
                Transparency = 0.04,
                TextureColor = v2
            })
        elseif v11.Overlay and v11.Overlay.Color == v1 then
            v11:SetOverlay(nil, p7, Enum.EasingDirection.InOut)
        end
    end
end

function t3.SetNight(p8, p9, p10) -- line: 173
    local DayNight = p8.DayNight

    if DayNight and DayNight.SetForcedNight then
        DayNight:SetForcedNight(p9 and p8:IsPrimary("YinYang"), p10, "YinYang", 14)
    end
end

function t3.Entry(p11) -- line: 180
    local EventStage = p11.EventStage

    return EventStage and EventStage.Entries and EventStage.Entries.YinYang
end

function t3.FindDiscs(p12) -- line: 185
    -- upvalues: t1 (copy), t2 (copy)
    local v12 = p12:Entry()

    v12 = v12 and v12.Stage and v12.Stage:FindFirstChild("Sky")

    if not v12 then
        return nil
    end

    local t4 = {}

    for v13, v14 in pairs(t1) do
        local v15 = v12:FindFirstChild(v13)
        local v16, v17

        if v15 then
            v16 = v15:FindFirstChild("SymA")
            v17 = v15:FindFirstChild("SymB")
        else
            v17 = v15
            v16 = v15
        end

        if v16 and v17 then
            table.insert(t4, {
                A = v16,
                B = v17,
                Beam = v15:FindFirstChildOfClass("Beam"),
                Radius = math.abs(v16.Position.X),
                Rate = v14,
                Delay = t2[v13] or 0
            })
        end
    end

    return t4
end

function t3.TurnCount(_, p14) -- line: 210
    local v18 = p14 / 42
    local v19 = math.floor(v18)
    local v21 = math.clamp(((v18 - v19) * 42 - 37) / 5, 0, 1)

    return v19 + v21 * v21 * v21 * (v21 * (v21 * 6 - 15) + 10)
end

function t3.TurnAngle(p15, p16) -- line: 217
    return p16 * 0.035 + p15:TurnCount(p16) * 3.141592653589793
end

function t3.SkyExtra(p17) -- line: 221
    local EndedAt = p17.EndedAt

    if EndedAt then
        local v23 = math.clamp((os.clock() - EndedAt) * p17.TimeScale / 3.03, 0, 1)

        return v23 * v23 * v23 * 2 * 360
    end

    local ArriveAt = p17.ArriveAt

    if not ArriveAt then
        return 0
    end

    local v24 = (os.clock() - ArriveAt) * p17.TimeScale

    if v24 >= 3.8 then
        p17.ArriveAt = false

        return 0
    end

    local v26 = 1 - math.clamp(v24 / 3.8, 0, 1)

    return (1 - (1 - v26 * v26 * v26)) * 1.5 * 360
end

function t3.StepSky(p18) -- line: 239
    -- upvalues: Time (copy)
    local Sky = p18.Sky

    if not Sky then
        return
    end

    local v27 = (p18:TurnCount(Time.Exact()) * 180 + p18:SkyExtra() + -20) % 360

    if math.abs(v27 - p18.SkyDegrees) > 0.01 then
        p18.SkyDegrees = v27
        Sky.SkyboxOrientation = Vector3.new(0, v27, 0)
    end
end

function t3.StepDiscs(p19) -- line: 251
    -- upvalues: Time (copy)
    local Discs = p19.Discs

    if not Discs then
        Discs = p19:FindDiscs()

        if not Discs then
            return
        end

        p19.Discs = Discs
    end

    local v29 = Time.Exact()
    local v30 = p19:TurnAngle(v29)
    local EndedAt, ArriveAt = p19.EndedAt, p19.ArriveAt
    local v31, v32

    if EndedAt then
        local v33 = (os.clock() - EndedAt) * p19.TimeScale

        v31 = 2.6 * v33 * v33

        local v35 = math.clamp(v33 / 3.03, 0, 1)

        v32 = (1 - v35 ^ 4) * (math.sin(3.141592653589793 * math.clamp(v35 / 0.6, 0, 1)) * 0.1 + 1)
    else
        v32 = 1
        v31 = 0
    end

    for _, v39 in ipairs(Discs) do
        local v40 = if v39.Rate == 1 then v30 + v31 else v29 * v39.Rate + v31 * v39.Rate * 12
        local v41

        if not ArriveAt or EndedAt then
            v41 = v32
        else
            local v43 = math.clamp(((os.clock() - ArriveAt) * p19.TimeScale - v39.Delay) / 1.7, 0, 1)
            local v44 = math.clamp(v43, 0, 1) - 1

            v41 = math.max(v44 * 2.1 * v44 * v44 + 1 + v44 * 1.1 * v44, 0.001)

            local v46 = 1 - math.clamp(v43, 0, 1)

            v40 += (1 - (1 - v46 * v46 * v46)) ^ 2 * 6.283185307179586
        end

        local v49 = Vector3.new(math.cos(v40), 0, (math.sin(v40)))
        local v52 = Vector3.new(-math.sin(v40), 0, (math.cos(v40)))
        local v53 = v39.Radius * v41

        v39.A.CFrame = CFrame.fromMatrix(-v49 * v53, v49, v52)
        v39.B.CFrame = CFrame.fromMatrix(v49 * v53, v49, v52)

        if v39.Beam and (EndedAt or ArriveAt) then
            local v55 = math.max(v53 * 2, 0.01)

            v39.Beam.Width0 = v55
            v39.Beam.Width1 = v55
        end
    end
end

function t3.SpawnWave(p20, p21, p22, p23, p24) -- line: 293
    local WaveHost = p20.WaveHost

    if not WaveHost then
        return
    end

    local Attachment = Instance.new("Attachment")
    local Attachment2 = Instance.new("Attachment")

    Attachment.Parent = WaveHost
    Attachment2.Parent = WaveHost

    local Beam = Instance.new("Beam")

    Beam.Attachment0 = Attachment
    Beam.Attachment1 = Attachment2
    Beam.FaceCamera = false
    Beam.Segments = 1
    Beam.Texture = "rbxassetid://131956525958276"
    Beam.TextureMode = Enum.TextureMode.Stretch
    Beam.TextureSpeed = 0
    Beam.LightInfluence = 0
    Beam.LightEmission = p22
    Beam.Color = ColorSequence.new(p21)
    Beam.Transparency = NumberSequence.new(1)
    Beam.Parent = WaveHost
    table.insert(p20.Waves, {
        A = Attachment,
        B = Attachment2,
        Beam = Beam,
        Started = os.clock() + p23,
        Opacity = p24
    })
end

function t3.Tide(p25, p26) -- line: 324
    -- upvalues: v3 (copy), v4 (copy)
    p25:SpawnWave(v3, 0, 0, 0.1 / math.max(p26, 0.2))
    p25:SpawnWave(v4, 0.7, 0.55, 0.25 / math.max(p26, 0.2))
end

function t3.StepWaves(p27) -- line: 329
    local Waves, WaveHost = p27.Waves, p27.WaveHost

    if Waves and WaveHost and #Waves ~= 0 and workspace.CurrentCamera then
        local elapsed = os.clock()

        for i = #Waves, 1, -1 do
            local v56 = Waves[i]
            local v57 = (elapsed - v56.Started) / 7

            if v57 >= 1 then
                v56.Beam:Destroy()
                v56.A:Destroy()
                v56.B:Destroy()
                table.remove(Waves, i)
            elseif v57 >= 0 then
                local v58 = 120 + 1180 * (1 - (1 - v57) * (1 - v57))

                v56.A.CFrame = CFrame.fromMatrix(Vector3.new(-1, -0, -0, -0) * v58, Vector3.new(1, 0, 0), (Vector3.new(0, 0, 1)))
                v56.B.CFrame = CFrame.fromMatrix(Vector3.new(1, 0, 0) * v58, Vector3.new(1, 0, 0), (Vector3.new(0, 0, 1)))
                v56.Beam.Width0 = v58 * 2
                v56.Beam.Width1 = v58 * 2

                local v59 = v56.Opacity + (1 - v56.Opacity) * v57 ^ 2.2
                local v61 = math.clamp(v57 / 0.1, 0, 1)

                v56.Beam.Transparency = NumberSequence.new(1 - (1 - v59) * v61)
            end
        end
    end
end

function t3.MoveWaveHost(p28, p29) -- line: 364
    local WaveHost = p28.WaveHost

    if WaveHost then
        WaveHost.CFrame = CFrame.new(p29.X, p28.SeaY + 0.7, p29.Z)
    end
end

function t3.Breath(p30, p31) -- line: 371
    -- upvalues: TweenService (copy), v5 (copy), v6 (copy)
    if p30:CutsceneActive() then
        return
    end

    local BreathGrade = p30.BreathGrade

    if BreathGrade then
        local v62 = 0.07 * p30:Intensity("YinYang") * (if p30:Submerged() then 0.4 else 1)

        p30.BreathToken += 1

        local BreathToken = p30.BreathToken

        BreathGrade.Brightness = 0

        local v63 = TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

        if not p31 then
            v62 = -v62 * 0.6
        end

        TweenService:Create(BreathGrade, v63, {
            Brightness = v62,
            TintColor = if p31 then v5 else v6
        }):Play()
        task.delay(0.9, function() -- line: 388
            -- upvalues: p30 (copy), BreathGrade (copy), BreathToken (copy), TweenService (copy)
            if BreathGrade.Parent and BreathToken == p30.BreathToken then
                TweenService:Create(BreathGrade, TweenInfo.new(3.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Brightness = 0,
                    TintColor = Color3.new(1, 1, 1)
                }):Play()
            end
        end)
    end
end

function t3.PlayCue(p32, p33, p34) -- line: 398
    -- upvalues: SoundService (copy)
    if p32:CutsceneActive() then
        return nil
    end

    local Mutations = SoundService:FindFirstChild("Mutations")
    local v64 = Mutations and Mutations:FindFirstChild(p33)

    if not (v64 and v64:IsA("Sound")) then
        return nil
    end

    local clone = v64:Clone()

    clone.Volume = v64.Volume * (if p32.EndedAt then 1 else 0.5 + 0.5 * p32:Intensity("YinYang"))
    clone.TimePosition = p34 or 0
    clone.Parent = SoundService
    clone:Play()
    p32:AddInstance(clone)
    clone.Ended:Once(function() -- line: 413
        -- upvalues: clone (copy)
        clone:Destroy()
    end)

    return clone
end

function t3.DuckMusic(p35, p36, p37) -- line: 419
    -- upvalues: SoundService (copy), TweenService (copy)
    local Music = SoundService:FindFirstChild("Music")

    if not Music or not Music:IsA("SoundGroup") or p35:CutsceneActive() then
        return
    elseif not p35.MusicBase then
        p35.MusicBase = p35.MusicRestoring or Music.Volume
    end

    p35.MusicRestoring = false
    TweenService:Create(Music, TweenInfo.new(p37, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Volume = p35.MusicBase * p36
    }):Play()
end

function t3.RestoreMusic(p38, p39) -- line: 431
    -- upvalues: SoundService (copy), TweenService (copy)
    local MusicBase = p38.MusicBase
    local Music = SoundService:FindFirstChild("Music")

    p38.MusicBase = false

    if not (MusicBase and Music and Music:IsA("SoundGroup")) then
        return
    end

    p38.MusicRestoring = MusicBase

    local tween = TweenService:Create(Music, TweenInfo.new(p39, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        Volume = MusicBase
    })

    tween.Completed:Once(function(p40) -- line: 438
        -- upvalues: p38 (copy), MusicBase (copy)
        if p40 == Enum.PlaybackState.Completed and p38.MusicRestoring == MusicBase then
            p38.MusicRestoring = false
        end
    end)
    tween:Play()
end

function t3.StepChimes(p41) -- line: 447
    local Chimes = p41.Chimes

    if Chimes and Chimes.Parent then
        local elapsed = os.clock()
        local v68 = 1 - math.exp(-(elapsed - p41.LastStep) / 1.4)

        p41.LastStep = elapsed

        local v69 = if not p41.Running or not p41.WaterOn then 0 elseif p41:CutsceneActive() then 0 else 1

        p41.ChimesLevel += (v69 - p41.ChimesLevel) * v68
        Chimes.Volume = p41.ChimesBase * p41.ChimesLevel
    end
end

function t3.EnsureHush(p42) -- line: 460
    -- upvalues: Lighting (copy)
    if p42.HushGrade then
        return
    end

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

    ColorCorrectionEffect.Name = "YinYangHush"
    ColorCorrectionEffect.Parent = Lighting
    p42.HushGrade = ColorCorrectionEffect
end

function t3.SetHush(p43, p44, p45) -- line: 470
    local HushGrade = p43.HushGrade

    if not HushGrade then
        return
    end

    p45 = p45 or 0
    HushGrade.Saturation = p44 * -1 + 0.38 * p45
    HushGrade.Contrast = p44 * 0.16
    HushGrade.Brightness = p44 * -0.05 + 0.05 * p45
end

function t3.ClearHush(p46) -- line: 481
    if p46.HushGrade then
        p46.HushGrade:Destroy()
        p46.HushGrade = false
    end
end

function t3.BuildCurtain(p47) -- line: 488
    -- upvalues: Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return
    end

    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "YinYangCurtain"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ClipToDeviceSafeArea = false
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.DisplayOrder = 900001

    local function image(p48, p49, p50, p51) -- line: 500
        -- upvalues: ScreenGui (copy)
        local ImageLabel = Instance.new("ImageLabel")

        ImageLabel.Name = p48
        ImageLabel.Image = p49
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
        ImageLabel.ImageTransparency = 1
        ImageLabel.ZIndex = p50
        ImageLabel.Active = false

        if p51 then
            ImageLabel.SizeConstraint = Enum.SizeConstraint.RelativeYY
        end

        ImageLabel.Parent = ScreenGui

        return ImageLabel
    end

    local t8 = {
        Screen = ScreenGui
    }
    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.Name = "Edge"
    ImageLabel.Image = "rbxassetid://70437110144058"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel.ImageTransparency = 1
    ImageLabel.ZIndex = 1
    ImageLabel.Active = false
    ImageLabel.Parent = ScreenGui
    t8.Edge = ImageLabel
    t8.Splat = image("Splat", "rbxassetid://116274363129746", 2, true)
    t8.Drop = image("Drop", "rbxassetid://132548921243368", 3, true)
    p47.Curtain = t8
    p47.Curtain.Drop.AnchorPoint = Vector2.new(0.5, 1)
    p47.Curtain.Edge.Size = UDim2.fromScale(1.6, 1.6)
    ScreenGui.Parent = PlayerGui
end

function t3.ClearCurtain(p52) -- line: 527
    if p52.Curtain then
        p52.Curtain.Screen:Destroy()
        p52.Curtain = false
    end
end

function t3.StepHush(p53) -- line: 534
    local v71 = (os.clock() - p53.HushAt) * p53.TimeScale
    local v73 = math.clamp(v71 / 1.5, 0, 1)
    local v74 = v73 * v73 * v73 * (v73 * (v73 * 6 - 15) + 10)

    p53:SetHush(v74)

    local Curtain = p53.Curtain

    if not Curtain then
        return
    end

    Curtain.Edge.ImageTransparency = 1 - v74 * 0.9

    local v75 = 1.6 - v74 * 0.44

    Curtain.Edge.Size = UDim2.fromScale(v75, v75)

    local v76 = (v71 - 0.95) / 0.55

    if not (v76 >= 0 and v76 < 1) then
        Curtain.Drop.ImageTransparency = 1
    else
        local v77 = 0.14 + 0.2 * v76

        Curtain.Drop.ImageTransparency = 0
        Curtain.Drop.Size = UDim2.fromScale(v77 * 0.42, v77)
        Curtain.Drop.Position = UDim2.fromScale(0.5, -0.2 + 0.7 * v76 * v76)
    end
end

function t3.StopHush(p54) -- line: 556
    if p54.HushConn then
        p54.HushConn:Disconnect()
        p54.HushConn = false
    end

    p54.HushAt = false
end

function t3.StopOverture(p55) -- line: 564
    p55:StopHush()

    if p55.HushSuck and p55.HushSuck.Parent then
        p55.HushSuck:Stop()
    end

    p55.HushSuck = false
    p55.ColourAt = false
    p55:ClearCurtain()
    p55:ClearHush()
end

function t3.Outranked(p56) -- line: 575
    local v78 = p56:PrimaryEvent()
    local Mutations, v79

    if not v78 or v78 == "YinYang" then
        return false
    else
        Mutations = p56.Config.MutationConfig.Mutations
        v79 = Mutations.Yang and Mutations.Yang.Priority or 0
    end

    for v81, v82 in pairs(Mutations) do
        if (v82.Event or v81) == v78 and v79 <= (v82.Priority or 0) then
            return true
        end
    end

    return false
end

function t3.Overture(p57) -- line: 590
    -- upvalues: RunService (copy)
    if p57:Outranked() then
        return nil
    end

    p57:StopOverture()
    p57:EnsureHush()
    p57:BuildCurtain()
    p57:DuckMusic(0.15, 1.0499999999999998)
    p57.HushSuck = p57:PlayCue("YinYangSuck", 1.5299999999999998)
    p57.HushAt = os.clock()
    p57.HushConn = RunService.Heartbeat:Connect(function() -- line: 600
        -- upvalues: p57 (copy)
        p57:StepHush()
    end)

    return 1.5 / p57.TimeScale
end

function t3.StepColour(p58) -- line: 606
    local ColourAt = p58.ColourAt

    if not ColourAt then
        return
    end

    local v83 = (os.clock() - ColourAt) * p58.TimeScale
    local Curtain = p58.Curtain

    if Curtain then
        local v85 = 1 - math.clamp(v83 / 0.16, 0, 1)
        local v86 = (1 - v85 * v85 * v85) * 1.1 + 0.5

        Curtain.Splat.Size = UDim2.fromScale(v86, v86)

        local Splat = Curtain.Splat
        local v88 = math.clamp((v83 - 0.3) / 0.75, 0, 1)

        Splat.ImageTransparency = v88 * v88 * v88 * (v88 * (v88 * 6 - 15) + 10)

        local Edge = Curtain.Edge
        local v90 = math.clamp((v83 - 0.1) / 1.5, 0, 1)

        Edge.ImageTransparency = v90 * v90 * v90 * (v90 * (v90 * 6 - 15) + 10) * 0.9 + 0.1

        local v92 = 1 - math.clamp(v83 / 1.6, 0, 1)
        local v93 = (1 - v92 * v92 * v92) * 0.6 + 1.16

        Curtain.Edge.Size = UDim2.fromScale(v93, v93)

        if v83 > 1.8 then
            p58:ClearCurtain()
        end
    end

    local v95 = math.clamp((v83 - 0.45) / 2.9, 0, 1)
    local v96 = 1 - v95 * v95 * v95 * (v95 * (v95 * 6 - 15) + 10)

    p58:SetHush(v96)

    if v96 <= 0 then
        p58.ColourAt = false
        p58:ClearHush()
    end
end

function t3.CastRunning(p59) -- line: 632
    local Controllers = p59.Controllers
    local v97 = Controllers and rawget(Controllers, "ThrowCinematic")

    return v97 ~= nil and v97.Active == true
end

function t3.TideIfSeen(p60) -- line: 638
    if p60.WaterOn and not p60:Submerged() and not p60:CutsceneActive() then
        p60:Tide(1)
        p60:PlayCue("YinYangTide")
    end
end

function t3.RestoreWorld(p61) -- line: 645
    if p61.WorldRestored then
        return
    end

    p61.WorldRestored = true

    local EventStage = p61.EventStage

    if EventStage then
        EventStage:Drop("YinYang")
    end

    p61.Sky = false
    p61:RefreshSky()
    p61:RefreshLighting(0.4)
    p61:SetNight(false, true)
    p61:TintWater(false, 0.2)
    p61:RestoreMusic(2.5)
end

function t3.Release(p62) -- line: 662
    -- upvalues: v4 (copy)
    p62:PlayCue("YinYangEnd")
    p62:PlayCue("YinYangChime")
    p62:PlayCue("YinYangTide")

    local EndedAt = p62.EndedAt

    local function restore() -- line: 667
        -- upvalues: p62 (copy), EndedAt (copy), v4 (copy)
        if p62.EndedAt ~= EndedAt then
            return
        end

        p62:RestoreWorld()
        p62:SetHush(0, 1)
        p62:SpawnWave(v4, 0.7, 0, 0.45)
    end

    local Controllers = p62.Controllers
    local v98 = Controllers and Controllers.Map.EventFlash

    if v98 and not p62:CutsceneActive() then
        v98:Play(restore, nil, "YinYang")
    else
        if p62.EndedAt ~= EndedAt then
            return
        end

        p62:RestoreWorld()
        p62:SetHush(0, 1)
        p62:SpawnWave(v4, 0.7, 0, 0.45)
    end
end

function t3.StepClosing(p63) -- line: 684
    if p63.Closing then
        local v99 = (os.clock() - p63.EndedAt) * p63.TimeScale

        if v99 < 3.03 then
            local v101 = math.clamp(v99 / 3.03, 0, 1)

            p63:SetHush(v101 * v101 * v101 * (v101 * (v101 * 6 - 15) + 10))
        elseif p63.Released then
            if p63.WorldRestored then
                local v103 = math.clamp((v99 - 3.03 - 0.1) / 2.4, 0, 1)
                local v104 = 1 - v103 * v103 * v103 * (v103 * (v103 * 6 - 15) + 10)

                p63:SetHush(0, v104)

                if v104 <= 0 then
                    p63.Closing = false
                    p63:ClearHush()
                end
            else
                p63:SetHush(1)
            end
        else
            p63.Released = true
            p63:Release()
        end
    end
end

function t3.Turn(p64, p65) -- line: 706
    p64:TideIfSeen()
    p64:Breath(p65 % 2 == 0)
    p64:PlayCue("YinYangTurn")
end

function t3.Step(p66) -- line: 712
    -- upvalues: Time (copy)
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        p66:MoveWaveHost(CurrentCamera.CFrame.Position)
    end

    p66:StepChimes()

    if p66.EndedAt then
        p66:StepClosing()
        p66:StepDiscs()
        p66:StepWaves()
        p66:StepSky()
    elseif p66.Running then
        local elapsed = os.clock()

        if p66.NextSurvey <= elapsed then
            p66.NextSurvey = elapsed + 3

            local YinYang = p66:IsPrimary("YinYang")
            local v105 = p66:WaterZones()

            if YinYang ~= p66.WaterOn or YinYang and v105 and not v105.Overlay then
                p66.WaterOn = YinYang
                p66:TintWater(YinYang, 2)
            end
        end

        p66:StepColour()
        p66:StepDiscs()
        p66:StepWaves()
        p66:StepSky()

        local v107 = math.floor((Time.Now() + 1.75) / 42)

        if v107 ~= p66.LastCycle then
            p66.LastCycle = v107
            p66:Turn(v107)
        end
    end
end

function t3.Opening(p67, p68) -- line: 749
    p67:Task(task.delay(0.5, function() -- line: 750
        -- upvalues: p67 (copy)
        if p67.Running then
            p67:TideIfSeen()
            p67:Breath(true)
        end
    end))

    if p68 then
        p67:Task(task.delay(4, function() -- line: 757
            -- upvalues: p67 (copy)
            if p67.Running then
                p67:RestoreMusic(3)
            end
        end))
    end

    p67:Task(task.delay(3.4, function() -- line: 763
        -- upvalues: p67 (copy)
        local EventStage = p67.EventStage
        local v108 = p67:Entry()

        if not (p67.Running and EventStage and v108 and v108.Alive) then
            return
        end

        local FireMoment = EventStage.FireMoment
        local t9 = {
            Kind = "KoiDance",
            Near = 1
        }
        local ok, result = pcall(FireMoment, EventStage, v108, t9)

        if not ok then
            warn(string.format("yin_yang_opening_dance_failed: %s", (tostring(result))))
        end
    end))
end

function t3.Start(p69) -- line: 775
    -- upvalues: RunService (copy), SoundService (copy), Lighting (copy), Time (copy)
    local v109 = p69.HushAt ~= false

    p69:StopHush()
    p69:Clean()

    if not p69.WorldRestored then
        p69.WorldRestored = true
        p69:TintWater(false, 0.2)
    end

    p69.HushSuck = false
    p69.Running = false
    p69.Sky = false
    p69.Discs = false
    p69.EndedAt = false
    p69.Closing = false
    p69.Released = false
    p69.Chimes = false
    p69.ColourAt = false
    p69.ArriveAt = false
    p69.Waves = {}
    p69.WaveHost = false
    p69.BreathGrade = false
    p69.SkyDegrees = 0

    if not v109 then
        p69:ClearCurtain()
        p69:ClearHush()
        p69:RestoreMusic(1)
    end

    local YinYang = p69.Modules.World.PrefabFolder.Get("MutationEvents"):FindFirstChild("YinYang")

    if YinYang then
        local clone = YinYang:Clone()

        clone.Name = "YinYangModel_Client"

        local v110 = p69:TakeSky(clone)

        if v110 then
            p69.Sky = v110
            p69:AddInstance(v110)
        end

        p69:TakeBody(clone, "YinYangBody")
        p69:BeginStage("YinYang", clone)
        clone.Parent = workspace
        p69:AddInstance(clone)
        p69:SetModelParticles(clone, true)
        p69:AttachBodies()

        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

        ColorCorrectionEffect.Name = "YinYangBreath"
        ColorCorrectionEffect.Brightness = 0
        ColorCorrectionEffect.Parent = Lighting
        p69.BreathGrade = ColorCorrectionEffect
        p69:AddInstance(ColorCorrectionEffect)

        local Part = Instance.new("Part")

        Part.Name = "YinYangWaves"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(1, 1, 1)
        Part.Parent = clone
        p69.WaveHost = Part
        p69.SeaY = p69.EventStage and p69.EventStage:SeaY() or 15.546875
        p69:RefreshLighting(3)
        p69:RefreshSky()
        p69:SetNight(true, true)
        p69.WaterOn = p69:IsPrimary("YinYang")

        if p69.WaterOn then
            p69:TintWater(true, 2.5)
        end

        local Mutations = SoundService:FindFirstChild("Mutations")
        local YinYangChimes = Mutations and Mutations:FindFirstChild("YinYangChimes")

        if YinYangChimes and YinYangChimes:IsA("Sound") then
            local clone = YinYangChimes:Clone()

            p69.ChimesBase = YinYangChimes.Volume
            p69.ChimesLevel = 0
            p69.LastStep = os.clock()
            clone.Volume = 0
            clone.Parent = SoundService
            clone:Play()
            p69:AddInstance(clone)
            p69.Chimes = clone
        end

        p69.Running = true
        p69.NextSurvey = 0
        p69.LastCycle = math.floor((Time.Now() + 1.75) / 42)
        p69:Connect(RunService.Heartbeat, function() -- line: 873
            -- upvalues: p69 (copy)
            p69:Step()
        end)

        if p69.Primed == true then
            p69.ArriveAt = os.clock()
            p69:Opening(v109)
        end

        if v109 then
            p69.ColourAt = os.clock()

            if p69.Curtain then
                p69.Curtain.Drop.ImageTransparency = 1
            end

            p69:PlayCue("YinYangBoom")
            p69:PlayCue("YinYangTrail")
        end
    else
        warn(string.format("mutation_event_prefab_missing: %s", "YinYang"))
        p69:StopOverture()
        p69:RestoreMusic(1)
    end
end

function t3.End(p70) -- line: 890
    if p70.EndedAt then
        return
    end

    local Running = p70.Running and p70.WaterOn and not p70:Submerged() and not p70:CutsceneActive() and not p70:CastRunning()

    p70:StopOverture()
    p70.Running = false
    p70.ArriveAt = false
    p70.EndedAt = os.clock()
    p70.Closing = Running
    p70.Released = false
    p70.WorldRestored = not Running

    local EventStage = p70.EventStage
    local v113 = p70:Entry()

    if Running and EventStage and v113 and v113.Alive then
        local FireMoment = EventStage.FireMoment
        local t10 = {
            Kind = "KoiDance",
            Near = 1
        }
        local ok, result = pcall(FireMoment, EventStage, v113, t10)

        if not ok then
            warn(string.format("yin_yang_closing_dance_failed: %s", (tostring(result))))
        end
    end

    p70:FinishStage("YinYang")

    if Running then
        p70:EnsureHush()
        p70:DuckMusic(0.3, 1.6)
        p70:PlayCue("YinYangSuck")
    else
        p70:TideIfSeen()
        p70:Breath(true)
        p70:PlayCue("YinYangTurn")
    end

    local YinYangModel_Client = workspace:FindFirstChild("YinYangModel_Client")

    if YinYangModel_Client then
        p70:SetModelParticles(YinYangModel_Client, false)
    end

    p70:SetBodyParticles(false)

    local WaterOn = p70.WaterOn

    p70.WaterOn = false

    if Running then
        p70:Task(task.delay(9.03 / p70.TimeScale, function() -- line: 930
            -- upvalues: p70 (copy)
            p70:FinishEnd()
        end))
    else
        if WaterOn then
            p70:TintWater(false, 3)
        end

        p70:RestoreMusic(2.5)
        p70:Task(task.delay(3, function() -- line: 940
            -- upvalues: p70 (copy)
            p70.Sky = false
            p70:RefreshSky()
            p70:RefreshLighting(3)
            p70:SetNight(false)
        end))
        p70:Task(task.delay(5.5, function() -- line: 947
            -- upvalues: p70 (copy)
            p70:FinishEnd()
        end))
    end
end

function t3.FinishEnd(p71) -- line: 952
    p71:RestoreWorld()
    p71.BreathGrade = false
    p71.WaveHost = false
    p71.Waves = false
    p71.Discs = false
    p71.EndedAt = false
    p71.Closing = false
    p71.Chimes = false
    p71:ClearHush()
    p71:ClearCurtain()
    p71:RestoreMusic(1)
    p71:Clean()
end

return t3
