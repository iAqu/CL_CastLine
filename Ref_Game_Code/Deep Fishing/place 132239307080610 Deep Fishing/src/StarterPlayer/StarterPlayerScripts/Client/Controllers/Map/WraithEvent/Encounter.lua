-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Debris = game:GetService("Debris")
local BossEventConfig = require(ReplicatedStorage.Shared.Config.BossEventConfig)
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local Path = require(script.Parent:WaitForChild("Path"))
local Rig = require(script.Parent:WaitForChild("Rig"))
local FX = require(script.Parent:WaitForChild("FX"))
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local t1 = {}
local t2 = {
    TollOne = 0.15,
    Shafts = 0.4,
    Lure = 1,
    Approach = 1.55,
    TollTwo = 1.8,
    Scatter = 2.3,
    Pass = 3.95,
    Chomp = 4.75,
    TollThree = 4.9,
    Reveal = 5.4
}
local _ = {
    Scale = 0.45,
    Aim = Vector3.new(0, -8, -100),
    Back = 7,
    Lunge = 0.28,
    Solid = 1.15,
    JawWide = 0.42,
    JawShut = 0.14,
    Line = 70,
    Wave = 0.8
}
local t3 = {
    { 1.55, 130, 140, -120, -10 },
    { 2.8, -5, 128, -90, -25 },
    { 3.4, -28, 82, 5, -140 },
    { 3.95, 0, -40, 0, -300 }
}

local function trackAt(p1) -- line: 72
    -- upvalues: t3 (copy)
    local v1 = t3[1]
    local v2 = t3[#t3]

    if p1 <= v1[1] then
        return Vector2.new(v1[2] + v1[4] * (p1 - v1[1]), v1[3] + v1[5] * (p1 - v1[1]))
    end

    for i = 1, #t3 - 1 do
        local v3 = t3[i]
        local v4 = t3[i + 1]

        if p1 <= v4[1] then
            local v5 = v4[1] - v3[1]
            local v6 = (p1 - v3[1]) / v5
            local v7 = v6 * v6
            local v8 = v6 * v6 * v6
            local v9 = 2 * v8 - 3 * v7 + 1
            local v10 = v8 - 2 * v7 + v6
            local v11 = 3 * v7 - 2 * v8
            local v12 = v8 - v7

            return Vector2.new(v9 * v3[2] + v10 * v5 * v3[4] + v11 * v4[2] + v12 * v5 * v4[4], v9 * v3[3] + v10 * v5 * v3[5] + v11 * v4[3] + v12 * v5 * v4[5])
        end
    end

    return Vector2.new(v2[2] + v2[4] * (p1 - v2[1]), v2[3] + v2[5] * (p1 - v2[1]))
end

local v13 = t2.Approach - 1.6
local t4 = {}
local t5 = {}
local n1 = 0

for i = 0, math.ceil((t2.Pass + 0.2 - v13) / 0.008333333333333333) do
    local v16 = trackAt(v13 + i * 0.008333333333333333)

    if i > 0 then
        n1 += (v16 - t4[i]).Magnitude
    end

    t4[i + 1] = v16
    t5[i + 1] = n1
end

local t6 = {
    From = v13,
    Points = t4,
    Arcs = t5
}

local function approachArc(p2) -- line: 108
    -- upvalues: t6 (copy)
    local Arcs = t6.Arcs
    local v19 = math.clamp((p2 - t6.From) / 0.008333333333333333 + 1, 1, #Arcs)
    local v20 = math.floor(v19)
    local v23 = math.min(v20 + 1, #Arcs)

    return Arcs[v20] + (Arcs[v23] - Arcs[v20]) * (v19 - v20)
end

local function approachPoint(p3) -- line: 116
    -- upvalues: t6 (copy)
    local Arcs, Points = t6.Arcs, t6.Points

    if p3 <= 0 then
        return Points[1] + (Points[2] - Points[1]).Unit * p3
    end

    local v24 = #Arcs

    if Arcs[v24] <= p3 then
        return Points[v24]
    end

    local n2 = 1

    while v24 - n2 > 1 do
        local v25 = (n2 + v24) // 2

        if Arcs[v25] <= p3 then
            n2 = v25
        else
            v24 = v25
        end
    end

    local v26 = Arcs[v24] - Arcs[n2]

    return Points[n2]:Lerp(Points[v24], if v26 > 0 then (p3 - Arcs[n2]) / v26 else 0)
end

local t7 = {
    Count = 4,
    Texture = "rbxassetid://14050983225",
    Spread = 18,
    Lean = 26,
    In = 0.9,
    Out = 0.8,
    Width = { 10, 26 },
    Colors = {
        Color3.fromRGB(255, 196, 110),
        Color3.fromRGB(186, 130, 255),
        Color3.fromRGB(255, 140, 190),
        Color3.fromRGB(150, 190, 255)
    }
}
local t8 = {
    In = 1.2,
    Out = 1.6,
    Saturation = -0.14,
    Brightness = -0.08,
    DarkSaturation = -0.22,
    DarkBrightness = -0.22,
    DarkIn = 0.5,
    Flash = 0.55,
    FlashOut = 0.45,
    Blur = 16,
    Fov = 7,
    Tint = Color3.fromRGB(222, 212, 255),
    Water = Color3.fromRGB(30, 20, 62),
    DarkTint = Color3.fromRGB(180, 186, 250),
    DarkWater = Color3.fromRGB(10, 14, 40),
    FlashTint = Color3.fromRGB(255, 232, 255)
}
local _ = {
    TremblePeriod = 0.7,
    TrembleTug = 3,
    TollJerk = 4,
    ChompYank = 8,
    AimCenterRate = 1.5,
    ScatterRate = 3,
    Watchdog = 5.8,
    RevealSlack = 0.4
}

local function unitOr(p4, p5) -- line: 182
    if p4.Magnitude > 1E-04 then
        return p4.Unit
    end

    return p5
end

local function cinematicOf(p6) -- line: 186
    return p6.Controllers and p6.Controllers.ThrowCinematic
end

function t1.BossFish(p7) -- line: 190
    -- upvalues: BossEventConfig (copy)
    local v27 = p7.Controllers and p7.Controllers.ThrowCinematic

    if not (v27 and v27.BossIndex and v27.ActiveLanding) then
        return nil
    end

    local v28 = v27.Sub and v27.Sub.FishSchool
    local v29 = v28 and v28:FindByIndex(v27.BossIndex)
    local Wraithwhale = BossEventConfig.Events.Wraithwhale

    if v29 and Wraithwhale and v29.name == Wraithwhale.Encounter.Fish then
        return v29, v28, v27
    end

    return nil
end

local function waterZones(p8) -- line: 204
    local v30 = p8.Controllers and p8.Controllers.ThrowCinematic

    return v30 and v30.Sub and v30.Sub.WaterZones
end

local function grade(p9, p10, p11, p12, p13, p14, p15) -- line: 209
    -- upvalues: TweenService (copy)
    local Tint = p9.Tint

    if Tint then
        TweenService:Create(Tint, TweenInfo.new(p14, Enum.EasingStyle.Sine, p15), {
            TintColor = p10,
            Saturation = p11,
            Brightness = p12
        }):Play()
    end

    local v31 = p9.Controllers and p9.Controllers.ThrowCinematic

    v31 = v31 and v31.Sub and v31.Sub.WaterZones

    if v31 and p13 then
        v31:SetOverlay(p13, p14, p15)
    end
end

function t1.TintIn(p16) -- line: 224
    -- upvalues: TweenService (copy), Lighting (copy), t8 (copy)
    if p16.Tint then
        return
    end

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

    ColorCorrectionEffect.Name = "WraithBossTint"
    ColorCorrectionEffect.Parent = Lighting
    p16.Tint = ColorCorrectionEffect
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(t8.In, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        TintColor = t8.Tint,
        Saturation = t8.Saturation,
        Brightness = t8.Brightness
    }):Play()

    local v32 = p16.Controllers and p16.Controllers.ThrowCinematic

    v32 = v32 and v32.Sub and v32.Sub.WaterZones

    if v32 then
        v32:SetOverlay(t8.Water, t8.In + 0.3, Enum.EasingDirection.Out)
    end
end

function t1.TintOut(p17) -- line: 243
    -- upvalues: TweenService (copy), Debris (copy), t8 (copy)
    local Tint = p17.Tint

    p17.Tint = false

    if not Tint then
        return
    end

    TweenService:Create(Tint, TweenInfo.new(t8.Out, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        Saturation = 0,
        Brightness = 0,
        TintColor = Color3.new(1, 1, 1)
    }):Play()
    Debris:AddItem(Tint, t8.Out + 0.1)

    local v33 = p17.Controllers and p17.Controllers.ThrowCinematic

    v33 = v33 and v33.Sub and v33.Sub.WaterZones

    if v33 then
        v33:SetOverlay(nil, t8.Out, Enum.EasingDirection.InOut)
    end
end

local function releaseAim(p18, p19) -- line: 261
    local v34 = p18.Controllers and p18.Controllers.ThrowCinematic

    if p19 and v34 and p19.AimWasLocked ~= nil then
        v34.AimLocked = p19.AimWasLocked
        p19.AimWasLocked = nil
    end
end

local function releaseFov(p20) -- line: 270
    local v35 = p20 and p20.Lens

    if v35 then
        v35.ShowcaseFOV = 0
        p20.Lens = nil
    end
end

local function releaseSchool(p21) -- line: 278
    local v36 = p21.Controllers and p21.Controllers.ThrowCinematic

    v36 = v36 and v36.Sub and v36.Sub.FishSchool

    if v36 then
        v36:Lure(nil)
    end
end

local function clearShafts(p22, p23) -- line: 286
    -- upvalues: Debris (copy)
    local v37 = p22 and p22.Shafts

    if v37 then
        p22.Shafts = nil

        if not (p23 and p23 > 0) then
            v37.Folder:Destroy()
        else
            Debris:AddItem(v37.Folder, p23 + 0.1)
            v37.Fading = true
        end
    end
end

local function clearFlash(p24) -- line: 300
    if p24 and p24.Blur then
        p24.Blur:Destroy()
        p24.Blur = nil
    end
end

function t1.Watch(p25, p26) -- line: 308
    -- upvalues: Sea (copy), t1 (copy)
    local v38 = p25.Controllers and p25.Controllers.ThrowCinematic
    local Active = v38 and v38.Active and v38.ActiveLanding and v38.ArcFrom

    if p26.Cast and (not Active or v38.ThrowId ~= p26.Cast.ThrowId) then
        local Cast = p26.Cast

        p26.Cast = nil
        t1.CastEnded(p25, p26, Cast)
    end

    if Active and not p26.Cast then
        p26.Cast = {
            Landing = v38.ActiveLanding,
            Far = -Sea.CAST_RIGHT,
            ThrowId = v38.ThrowId
        }
    end

    local Cast = p26.Cast

    if Cast then
        if not Cast.Boss then
            local v39 = t1.BossFish(p25)

            if v39 then
                Cast.Boss = true
                Cast.Fish = v39
            end
        end

        if Cast.Boss and v38.HoldStart and p26.Mode == "Show" then
            t1.Start(p25, p26, v38)
        end
    end

    return v38
end

function t1.Start(p27, p28, p29) -- line: 338
    -- upvalues: FX (copy), t1 (copy)
    p28.Mode = "Encounter"
    p28.Encounter = {
        Clock = 0,
        NextTremble = 0,
        Cues = {},
        AimWasLocked = p29.AimLocked == true
    }
    p29.AimLocked = true
    p28.Model.Parent = nil
    FX.Step(p28, {}, nil)
    FX.PoseBell(p28, 0, 0, 0)
    p27:Drone(true)
    t1.TintIn(p27)
end

local function handOffRoot(p30, p31) -- line: 354
    local v40 = CFrame.lookAt(Vector3.new(0, 0, 0), p30.Heading)

    return CFrame.new(p31 - v40:VectorToWorldSpace(p30.Mouth)) * v40
end

local function plan(p32, p33, p34, p35) -- line: 359
    -- upvalues: Sea (copy), Path (copy)
    local Rig = p32.Rig
    local v41 = p34 and p34:BossFish()

    v41 = v41 and v41.model and v41.model.PrimaryPart
    p33.FishScale = (v41 and v41.Size.Z or Rig.Length * 0.1926) / Rig.Length

    local BaitAttachment = v41 and v41:FindFirstChild("BaitAttachment")

    if not (BaitAttachment and BaitAttachment:IsA("Attachment")) then
        p33.Mouth = Rig.Bait * p33.FishScale
    else
        p33.Mouth = BaitAttachment.Position
    end

    local v42 = -p32.Cast.Far * Vector3.new(1, 0, 1)
    local CAST_RIGHT = Sea.CAST_RIGHT

    p33.Heading = if v42.Magnitude > 1E-04 then v42.Unit else CAST_RIGHT

    local v43 = (p32.Cast.Far * Vector3.new(1, 0, 1)):Cross((Vector3.new(0, 1, 0)))

    if v43.Magnitude > 1E-04 then
        p33.Right = v43.Unit
    else
        p33.Right = Vector3.new(1, 0, 0)
    end

    p33.Hang = p35

    local v44 = CFrame.lookAt(Vector3.new(0, 0, 0), p33.Heading)
    local v45 = CFrame.new(p35 - v44:VectorToWorldSpace(p33.Mouth)) * v44 * (Rig.Neck * p33.FishScale)

    p33.Settle = Path.Line(v45 - p33.Heading * 70, p33.Heading)
end

local function buildShafts(p36, p37, p38) -- line: 376
    -- upvalues: FX (copy), t7 (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = "WraithShafts"

    local v46 = FX.Ghost("WraithShaftHost", Vector3.new(1, 1, 1), Folder)

    v46.CFrame = CFrame.new(p38)

    local t9 = {}
    local WaterY = p36.WaterY

    for i = 1, t7.Count do
        local v47 = (i - 0.5) / t7.Count * 3.141592653589793 * 2 + 0.4
        local v48 = p37.Right * math.cos(v47) + p37.Heading * math.sin(v47) * 0.6
        local v49 = p38 + v48 * t7.Spread * (i % 2 * 0.4 + 0.6) - Vector3.new(0, 14, 0)
        local v51 = Vector3.new(v49.X, WaterY + 2, v49.Z) + v48 * t7.Lean
        local Attachment = Instance.new("Attachment")

        Attachment.WorldPosition = v51
        Attachment.Parent = v46

        local Attachment2 = Instance.new("Attachment")

        Attachment2.WorldPosition = v49
        Attachment2.Parent = v46

        local Beam = Instance.new("Beam")

        Beam.Attachment0 = Attachment
        Beam.Attachment1 = Attachment2
        Beam.Texture = t7.Texture
        Beam.TextureMode = Enum.TextureMode.Stretch
        Beam.TextureSpeed = 0
        Beam.FaceCamera = true
        Beam.LightEmission = 1
        Beam.LightInfluence = 0
        Beam.Segments = 1
        Beam.Width0 = t7.Width[1]
        Beam.Width1 = t7.Width[2]
        Beam.Color = ColorSequence.new(t7.Colors[(i - 1) % #t7.Colors + 1])
        Beam.Transparency = NumberSequence.new(1)
        Beam.Parent = v46
        table.insert(t9, Beam)
    end

    Folder.Parent = p36.FX.Folder
    p37.Shafts = {
        Level = -1,
        Folder = Folder,
        Beams = t9
    }
end

local function setShafts(p39, p40) -- line: 415
    local Shafts = p39.Shafts
    local v52 = if Shafts then math.abs(p40 - Shafts.Level) < 0.02 else nil

    if not Shafts or v52 then
        return
    end

    Shafts.Level = p40

    local v54 = 1 - p40 * 0.55
    local v55 = 1 - p40 * 0.42

    for _, v56 in ipairs(Shafts.Beams) do
        v56.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, (math.min(1, v54 + 0.2))),
            NumberSequenceKeypoint.new(0.45, v55),
            NumberSequenceKeypoint.new(1, 1)
        })
    end
end

local function cue(p41, p42, p43) -- line: 432
    if p41.Cues[p42] or p41.Clock < p43 then
        return false
    end

    p41.Cues[p42] = true

    return true
end

local function pass(p44, p45, p46, p47) -- line: 442
    -- upvalues: TweenService (copy), Debris (copy), FX (copy), t8 (copy)
    local Tint = p44.Tint

    if Tint then
        Tint.TintColor = t8.FlashTint
        Tint.Brightness = t8.Flash
        Tint.Saturation = 0.1
        TweenService:Create(Tint, TweenInfo.new(t8.FlashOut, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            TintColor = t8.Tint,
            Brightness = t8.Brightness,
            Saturation = t8.Saturation
        }):Play()
    end

    local v58 = p44.Controllers and p44.Controllers.ThrowCinematic

    v58 = v58 and v58.Sub and v58.Sub.WaterZones

    if v58 then
        v58:SetOverlay(t8.Water, t8.FlashOut, Enum.EasingDirection.Out)
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        local BlurEffect = Instance.new("BlurEffect")

        BlurEffect.Name = "WraithPassBlur"
        BlurEffect.Size = t8.Blur
        BlurEffect.Parent = CurrentCamera
        p46.Blur = BlurEffect
        TweenService:Create(BlurEffect, TweenInfo.new(t8.FlashOut + 0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = 0
        }):Play()
        Debris:AddItem(BlurEffect, t8.FlashOut + 0.3)

        local FX2 = p45.FX
        local SpiritPart = FX2.SpiritPart

        SpiritPart.CFrame = CurrentCamera.CFrame * CFrame.new(0, 0, -6)
        SpiritPart.Size = Vector3.new(26, 18, 18)
        FX.Emit(FX2.Spirits, 34, FX2.Tier)
    end

    local v59 = p47.Sub and p47.Sub.ThrowCamera

    if v59 then
        v59.ShowcaseFOV = t8.Fov
        p46.Lens = v59
    end

    p44:Play("WraithGong", 0.55, 1.15)
    p44:Play("U9ShockwaveWhoosh", 0.6, 0.85)
end

function t1.Step(p48, p49, p50, p51) -- line: 482
    -- upvalues: Debris (copy), Path (copy), Rig (copy), FX (copy), Smoothstep (copy), t1 (copy), t6 (copy), approachPoint (copy), t7 (copy), t8 (copy), grade (copy), plan (copy), buildShafts (copy), setShafts (copy), pass (copy)
    local Encounter = p49.Encounter
    local v60 = p51.Sub and p51.Sub.FishSchool
    local v61 = p51.HangPoint or p49.Cast.Landing

    if not Encounter.Settle then
        plan(p49, Encounter, v60, v61)
        buildShafts(p49, Encounter, v61)
        Rig.SetScale(p49, 0.45)
        p49.Sim = Rig.NewSim()
    end

    Encounter.Clock += p50

    local Clock = Encounter.Clock
    local FX2 = p49.FX

    if p51.AimOffset then
        p51.AimOffset = p51.AimOffset * math.exp(-1.5 * p50)
    end

    if Encounter.NextTremble <= Clock then
        Encounter.NextTremble = Clock + 0.7
        p51:BaitTug((Vector3.new(0, -3, 0)))
    end

    if not (Encounter.Cues.TollOne or Encounter.Clock < 0.15) then
        Encounter.Cues.TollOne = true
        p48:Play("WraithToll", 0.8, 0.6, nil, 4)
        p51:BaitTug((Vector3.new(0, -4, 0)))
    end

    setShafts(Encounter, Smoothstep((Clock - 0.4) / t7.In) * (1 - Smoothstep((Clock - 3.95) / t7.Out)) * (not (Clock >= 1.8 and Clock < 3.95) and 1 or 0.8))

    if Clock >= 1 and Clock < 2.3 and v60 then
        v60:Lure(v61 + Vector3.new(0, 6, 0) + Encounter.Right * 4, -Encounter.Heading)
    end

    if not (Encounter.Cues.Shimmer or Encounter.Clock < 0.4) then
        Encounter.Cues.Shimmer = true
        p48:Play("U11GenGhostRise", 0.5, 1.2)
    end

    if not (Encounter.Cues.PassSound or Encounter.Clock < 1.5500000000000003) then
        Encounter.Cues.PassSound = true
        p48:Play("WraithPass", 0.9, 1)
    end

    if not (Encounter.Cues.TollTwo or Encounter.Clock < 1.8) then
        Encounter.Cues.TollTwo = true
        p48:Play("WraithToll", 1, 0.66, nil, 4)
        p48:Play("WraithMoan", 0.7, 0.55, nil, 3)
        p51:BaitTug((Vector3.new(0, -4, 0)))
        grade(p48, t8.DarkTint, t8.DarkSaturation, t8.DarkBrightness, t8.DarkWater, t8.DarkIn, Enum.EasingDirection.Out)
    end

    if not (Encounter.Cues.Scatter or Encounter.Clock < 2.3) then
        Encounter.Cues.Scatter = true

        if v60 then
            v60:Lure(nil)
            v60:Scatter(v61, 3)
        end
    end

    local CurrentCamera = workspace.CurrentCamera

    if Clock < 3.95 then
        local Position, v65, v66

        if Clock < 1.55 then
            v66 = true
        elseif CurrentCamera then
            Position = CurrentCamera.CFrame.Position

            local v67 = (v61 - Position) * Vector3.new(1, 0, 1)

            v65 = -Encounter.Heading

            if v67.Magnitude > 1E-04 then
                v65 = v67.Unit
            end

            v66 = false
        else
            v66 = true
        end

        if not v66 then
            local v68 = v65:Cross((Vector3.new(0, 1, 0)))
            local v70 = math.clamp((Clock - 1.55) / 2.4000000000000004, 0, 1)
            local v71 = (Vector3.new(0, -8, -100) - p49.Rig.Neck) * 0.45
            local v72 = Vector3.new(0, v71.Y, 0)
            local Pose = Rig.Pose
            local t10 = {
                Scale = 0.45,
                Calm = 1,
                Wave = 0.8,
                Beat = 0.9,
                Fin = 1.4,
                Lanterns = 1.3,
                Ghost = 1,
                PitchFollow = 0,
                DepthFade = false
            }
            local Position2 = Position
            local v73 = v65

            function t10.Point(p52) -- line: 547
                -- upvalues: v68 (copy), v72 (copy), Position2 (copy), v73 (copy), approachPoint (copy)
                local v74 = approachPoint(p52)

                return Position2 + v68 * v74.X + v73 * v74.Y - v72
            end

            local Arcs = t6.Arcs
            local v77 = math.clamp((Clock - t6.From) / 0.008333333333333333 + 1, 1, #Arcs)
            local v78 = math.floor(v77)
            local v81 = math.min(v78 + 1, #Arcs)

            t10.Arc = Arcs[v78] + (Arcs[v81] - Arcs[v78]) * (v77 - v78) + v71.Z
            t10.Clock = p49.Clock
            t10.Dt = p50
            t10.Jaw = v70 * 0.14 + 0.08
            t10.Eyes = v70 * 0.6 + 1.4
            t10.Windows = v70 * 0.5 + 1.4
            Pose(p49, t10)
            p49.Model.Parent = p49.Folder
            FX.Step(p49, {
                Ghost = 1,
                Bubbles = 0.6,
                EyeGlow = v70 * 0.4 + 0.6
            }, nil)
        else
            p49.Model.Parent = nil
        end
    else
        if not (Encounter.Cues.Pass or Encounter.Clock < 3.95) then
            Encounter.Cues.Pass = true
            pass(p48, p49, Encounter, p51)
            Rig.SetScale(p49, Encounter.FishScale)
            p49.Sim = Rig.NewSim()
            p49.Model.Parent = p49.Folder
        end

        if not (Encounter.Cues.LensBack or Encounter.Clock < 4.4) then
            Encounter.Cues.LensBack = true

            local v82 = Encounter and Encounter.Lens

            if v82 then
                v82.ShowcaseFOV = 0
                Encounter.Lens = nil
            end

            local Out = t7.Out
            local v83 = Encounter and Encounter.Shafts

            if v83 then
                Encounter.Shafts = nil

                if not (Out and Out > 0) then
                    v83.Folder:Destroy()
                else
                    Debris:AddItem(v83.Folder, Out + 0.1)
                    v83.Fading = true
                end
            end
        end

        if not (Encounter.Cues.Chomp or Encounter.Clock < 4.75) then
            Encounter.Cues.Chomp = true
            p51:BaitTug((Vector3.new(0, -8, 0)))
            p51.BiteTwangAt = os.clock()
            FX.Emit(FX2.Bubbles, 30, FX2.Tier)
            p48:Play("WraithWhomp", 0.6, 1.3)
            p48:Drone(false)
        end

        if not (Encounter.Cues.TollThree or Encounter.Clock < 4.9) then
            Encounter.Cues.TollThree = true
            p48:Play("WraithToll", 0.5, 0.8, nil, 3)
        end

        local v84 = Clock - 3.95
        local v85 = if Clock >= 4.47 then 7 * (1 - math.sin(math.clamp((Clock - 4.47) / 0.28, 0, 1) * 3.141592653589793 * 0.5)) else 7
        local v88 = 0.42 * Smoothstep(v84 / 0.35)

        if Clock >= 4.61 then
            v88 = 0.42 * (1 - Smoothstep((Clock - 4.61) / 0.14))
        end

        local v89 = Smoothstep((Clock - 4.75) / 0.6500000000000004)
        local v90 = 1 - Smoothstep(v84 / 1.15)
        local v91 = v61 - Encounter.Hang
        local Settle = Encounter.Settle

        Rig.Pose(p49, {
            Calm = 1,
            Beat = 0.7,
            Lanterns = 1.2,
            PitchFollow = 0,
            DepthFade = false,
            Point = function(p53) -- Point | line: 607
                -- upvalues: v91 (copy), Settle (copy), Path (copy)
                return Path.PointOf(Settle, p53) + v91
            end,
            Arc = 70 - v85,
            Scale = Encounter.FishScale,
            Clock = p49.Clock,
            Dt = p50,
            Wave = 0.3 * (1 - v89),
            Fin = 0.4 * (1 - v89),
            Jaw = v88,
            Eyes = 2 - 0.6 * v89,
            Windows = 1.6 - 0.4 * v89,
            Ghost = v90
        })
        FX.Step(p49, {
            Ghost = v90,
            EyeGlow = 1 - 0.5 * v89,
            Bubbles = Clock < 5.25 and 0.8 or 0
        }, nil)

        if Clock >= 5.4 then
            local HandOff = t1.HandOff
            local v92 = CFrame.lookAt(Vector3.new(0, 0, 0), Encounter.Heading)

            HandOff(p48, p49, p51, CFrame.new(v61 - v92:VectorToWorldSpace(Encounter.Mouth)) * v92)
        end
    end
end

function t1.HandOff(p54, p55, p56, p57) -- line: 634
    -- upvalues: FX (copy), t1 (copy)
    local Encounter = p55.Encounter
    local v93 = p56.Sub and p56.Sub.FishSchool

    p55.HandedFish = v93 and v93:BossFish()

    if v93 then
        v93:Lure(nil)

        if not p55.HandedFish or not p55.HandedFish.revealed then
            v93:RevealBoss(p55.Cast.Far, p57)
        end
    end

    FX.Step(p55, {}, nil)

    local v94 = Encounter and Encounter.Lens

    if v94 then
        v94.ShowcaseFOV = 0
        Encounter.Lens = nil
    end

    local v95 = p54.Controllers and p54.Controllers.ThrowCinematic
    local v96

    if Encounter then
        if v95 and Encounter.AimWasLocked ~= nil then
            v95.AimLocked = Encounter.AimWasLocked
            Encounter.AimWasLocked = nil
        end

        v96 = Encounter.Shafts
    else
        v96 = Encounter
    end

    if v96 then
        Encounter.Shafts = nil
        v96.Folder:Destroy()
    end

    if Encounter and Encounter.Blur then
        Encounter.Blur:Destroy()
        Encounter.Blur = nil
    end

    t1.TintOut(p54)
    p54:Drone(false)
    p55.Model.Parent = nil
    p55.Mode = "Gone"
end

function t1.CastEnded(p58, p59, p60) -- line: 658
    -- upvalues: BossEventConfig (copy), Rig (copy), FX (copy), t1 (copy)
    local Encounter = p59.Encounter

    p59.Encounter = nil

    if Encounter then
        local Lens = Encounter.Lens

        if Lens then
            Lens.ShowcaseFOV = 0
            Encounter.Lens = nil
        end

        local v97 = p58.Controllers and p58.Controllers.ThrowCinematic

        if Encounter and v97 and Encounter.AimWasLocked ~= nil then
            v97.AimLocked = Encounter.AimWasLocked
            Encounter.AimWasLocked = nil
        end

        local v98 = p58.Controllers and p58.Controllers.ThrowCinematic

        v98 = v98 and v98.Sub and v98.Sub.FishSchool

        if v98 then
            v98:Lure(nil)
        end

        local v99 = Encounter and Encounter.Shafts

        if v99 then
            Encounter.Shafts = nil
            v99.Folder:Destroy()
        end

        if Encounter and Encounter.Blur then
            Encounter.Blur:Destroy()
            Encounter.Blur = nil
        end

        FX.Step(p59, {}, nil)
        t1.TintOut(p58)
        p58:Drone(false)
    end

    local v100 = p59.HandedFish or p60 and p60.Fish

    p59.HandedFish = nil

    if not (v100 and v100.caught) then
        if p59.Mode == "Encounter" or p59.Mode == "Gone" then
            if p59.Forced then
                p59.Mode = "Done"
            else
                p59.Mode = "Show"
                Rig.SetScale(p59, 1)
                p58:Rise(p59)
            end
        end
    else
        BossEventConfig.MarkDone("Wraithwhale")
        p59.Mode = "Done"
        p58:Caught()
    end
end

function t1.Watchdog(p61) -- line: 692
    -- upvalues: Sea (copy), t1 (copy)
    local v101, v102, v103 = t1.BossFish(p61)
    local v104, v105

    if not v101 or v101.revealed then
        v105 = true
    elseif v103.HoldStart then
        local View = p61.View

        v104 = View and View.Mode == "Encounter"
        v105 = false
    else
        v105 = true
    end

    if v105 or os.clock() - v103.HoldStart < 5.8 + (if v104 then 0.4 else 0) then
        return
    end

    local HangPoint = v103.HangPoint
    local v106 = v101.model and v101.model.PrimaryPart
    local BaitAttachment = v106 and v106:FindFirstChild("BaitAttachment")
    local v107

    if HangPoint and BaitAttachment and BaitAttachment:IsA("Attachment") then
        local v108 = CFrame.lookAt(Vector3.new(0, 0, 0), Sea.CAST_RIGHT)
        local v109 = v101.model:GetPivot():PointToObjectSpace(v106.CFrame:PointToWorldSpace(BaitAttachment.Position))

        v107 = CFrame.new(HangPoint - v108:VectorToWorldSpace(v109)) * v108
    end

    v102:RevealBoss(-Sea.CAST_RIGHT, v107)
end

function t1.Dispose(p62, p63) -- line: 714
    -- upvalues: t1 (copy)
    local Encounter = p63.Encounter

    if Encounter then
        local Lens = Encounter.Lens

        if Lens then
            Lens.ShowcaseFOV = 0
            Encounter.Lens = nil
        end

        local v110 = p62.Controllers and p62.Controllers.ThrowCinematic

        if Encounter and v110 and Encounter.AimWasLocked ~= nil then
            v110.AimLocked = Encounter.AimWasLocked
            Encounter.AimWasLocked = nil
        end

        local v111 = p62.Controllers and p62.Controllers.ThrowCinematic

        v111 = v111 and v111.Sub and v111.Sub.FishSchool

        if v111 then
            v111:Lure(nil)
        end

        local v112 = Encounter and Encounter.Shafts

        if v112 then
            Encounter.Shafts = nil
            v112.Folder:Destroy()
        end

        if Encounter and Encounter.Blur then
            Encounter.Blur:Destroy()
            Encounter.Blur = nil
        end

        p63.Encounter = nil
    end

    t1.TintOut(p62)
    p62:Drone(false)
end

return t1
