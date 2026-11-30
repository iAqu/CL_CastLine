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
local _ = {
    Plays = 0.8,
    Lured = 1.8,
    Snuff = 2.4,
    Eyes = 3,
    Face = 3.4,
    Chomp = 4.1,
    Reel = 4.7,
    Reveal = 5.4
}
local t2 = {
    From = Vector3.new(-30, 4, 8),
    Radius = 7,
    Depth = 5,
    Lift = 2.5,
    Hang = Vector3.new(0, 2.6, 3.5),
    Settle = 0.35,
    Sway = 1.3,
    SwayRate = 2.2,
    Bob = 1.4,
    BobRate = 9,
    Nudge = 1.47,
    NudgePush = 4,
    Lean = 1.5,
    Glow = 1.4,
    Out = 0.12,
    Flare = 2,
    FlareSettle = 0.6,
    Chimes = { 0.87, 1.57 }
}
local _ = {
    Back = 4,
    Lunge = 0.3,
    FaceIn = 0.3,
    JawWide = 0.55,
    JawOpen = 0.45,
    JawShut = 0.15,
    Wave = 0.3,
    EyesHot = 2,
    EyesRest = 1.4,
    Line = 60,
    Jolt = 0.22
}
local t3 = {
    In = 1.2,
    Out = 1.6,
    Saturation = -0.12,
    Brightness = -0.1,
    NavySaturation = -0.2,
    NavyBrightness = -0.26,
    NavyIn = 0.15,
    Lift = 0.4,
    Fov = -7,
    Tint = Color3.fromRGB(226, 222, 255),
    Water = Color3.fromRGB(34, 22, 64),
    NavyTint = Color3.fromRGB(176, 192, 250),
    NavyWater = Color3.fromRGB(8, 18, 40)
}
local _ = {
    TremblePeriod = 0.7,
    TrembleTug = 3,
    EyesJerk = 6,
    ChompYank = 8,
    AimCenterRate = 1.5,
    ScatterRate = 3,
    Breath = 16,
    Watchdog = 5.8,
    RevealSlack = 0.4
}

local function unitOr(p1, p2) -- line: 118
    if p1.Magnitude > 1E-04 then
        return p1.Unit
    end

    return p2
end

local function cinematicOf(p3) -- line: 122
    return p3.Controllers and p3.Controllers.ThrowCinematic
end

function t1.BossFish(p4) -- line: 127
    -- upvalues: BossEventConfig (copy)
    local v1 = p4.Controllers and p4.Controllers.ThrowCinematic

    if not (v1 and v1.BossIndex and v1.ActiveLanding) then
        return nil
    end

    local v2 = v1.Sub and v1.Sub.FishSchool
    local v3 = v2 and v2:FindByIndex(v1.BossIndex)
    local JackOLure = BossEventConfig.Events.JackOLure

    if v3 and JackOLure and v3.name == JackOLure.Encounter.Fish then
        return v3, v2, v1
    end

    return nil
end

local function waterZones(p5) -- line: 141
    local v4 = p5.Controllers and p5.Controllers.ThrowCinematic

    return v4 and v4.Sub and v4.Sub.WaterZones
end

local function grade(p6, p7, p8, p9, p10, p11, p12) -- line: 147
    -- upvalues: TweenService (copy)
    local Tint = p6.Tint

    if Tint then
        TweenService:Create(Tint, TweenInfo.new(p11, Enum.EasingStyle.Sine, p12), {
            TintColor = p7,
            Saturation = p8,
            Brightness = p9
        }):Play()
    end

    local v5 = p6.Controllers and p6.Controllers.ThrowCinematic

    v5 = v5 and v5.Sub and v5.Sub.WaterZones

    if v5 then
        v5:SetOverlay(p10, p11, p12)
    end
end

function t1.TintIn(p13) -- line: 162
    -- upvalues: TweenService (copy), Lighting (copy), t3 (copy)
    if p13.Tint then
        return
    end

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

    ColorCorrectionEffect.Name = "JackBossTint"
    ColorCorrectionEffect.Parent = Lighting
    p13.Tint = ColorCorrectionEffect
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(t3.In, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        TintColor = t3.Tint,
        Saturation = t3.Saturation,
        Brightness = t3.Brightness
    }):Play()

    local v6 = p13.Controllers and p13.Controllers.ThrowCinematic

    v6 = v6 and v6.Sub and v6.Sub.WaterZones

    if v6 then
        v6:SetOverlay(t3.Water, t3.In + 0.3, Enum.EasingDirection.Out)
    end
end

function t1.TintOut(p14) -- line: 181
    -- upvalues: TweenService (copy), Debris (copy), t3 (copy)
    local Tint = p14.Tint

    p14.Tint = false

    if not Tint then
        return
    end

    TweenService:Create(Tint, TweenInfo.new(t3.Out, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        Saturation = 0,
        Brightness = 0,
        TintColor = Color3.new(1, 1, 1)
    }):Play()
    Debris:AddItem(Tint, t3.Out + 0.1)

    local v7 = p14.Controllers and p14.Controllers.ThrowCinematic

    v7 = v7 and v7.Sub and v7.Sub.WaterZones

    if v7 then
        v7:SetOverlay(nil, t3.Out, Enum.EasingDirection.InOut)
    end
end

local function releaseAim(p15, p16) -- line: 199
    local v8 = p15.Controllers and p15.Controllers.ThrowCinematic

    if p16 and v8 and p16.AimWasLocked ~= nil then
        v8.AimLocked = p16.AimWasLocked
        p16.AimWasLocked = nil
    end
end

local function releaseFov(p17) -- line: 209
    local v9 = p17 and p17.Lens

    if v9 then
        v9.ShowcaseFOV = 0
        p17.Lens = nil
    end
end

local function releaseSchool(p18) -- line: 217
    local v10 = p18.Controllers and p18.Controllers.ThrowCinematic

    v10 = v10 and v10.Sub and v10.Sub.FishSchool

    if v10 then
        v10:Lure(nil)
    end
end

function t1.Watch(p19, p20) -- line: 226
    -- upvalues: Sea (copy), t1 (copy)
    local v11 = p19.Controllers and p19.Controllers.ThrowCinematic
    local Active = v11 and v11.Active and v11.ActiveLanding and v11.ArcFrom

    if p20.Cast and (not Active or v11.ThrowId ~= p20.Cast.ThrowId) then
        local Cast = p20.Cast

        p20.Cast = nil
        t1.CastEnded(p19, p20, Cast)
    end

    if Active and not p20.Cast then
        p20.Cast = {
            Landing = v11.ActiveLanding,
            Far = -Sea.CAST_RIGHT,
            ThrowId = v11.ThrowId
        }
    end

    local Cast = p20.Cast

    if Cast then
        if not Cast.Boss and t1.BossFish(p19) then
            Cast.Boss = true
        end

        if Cast.Boss and v11.HoldStart and p20.Mode == "Show" then
            t1.Start(p19, p20, v11)
        end
    end

    return v11
end

function t1.Start(p21, p22, p23) -- line: 252
    -- upvalues: t1 (copy)
    p22.Mode = "Encounter"
    p22.Encounter = {
        Clock = 0,
        NextTremble = 0,
        Cues = {},
        AimWasLocked = p23.AimLocked == true
    }
    p23.AimLocked = true
    p22.Model.Parent = nil
    p21:Drone(true)
    t1.TintIn(p21)
    p22.MusicBox = p21:Play("JackMusicBox", 0.6, 0.85)
    p21:Play("JackWhisper", 0.6, 1.2)
end

local function handOffRoot(_, p25, p26) -- line: 270
    local v12 = CFrame.lookAt(Vector3.new(0, 0, 0), p25.Heading)

    return CFrame.new(p26 - v12:VectorToWorldSpace(p25.Mouth)) * v12
end

local function plan(p27, p28, p29, p30) -- line: 278
    -- upvalues: Sea (copy), Path (copy)
    local Rig = p27.Rig
    local v13 = p29 and p29:BossFish()

    v13 = v13 and v13.model and v13.model.PrimaryPart
    p28.FishScale = (v13 and v13.Size.Z or Rig.Length * 0.185) / Rig.Length

    local BaitAttachment = v13 and v13:FindFirstChild("BaitAttachment")

    if not (BaitAttachment and BaitAttachment:IsA("Attachment")) then
        p28.Mouth = Vector3.new(0, -4.7, -24.3)
    else
        p28.Mouth = BaitAttachment.Position
    end

    local v14 = -p27.Cast.Far * Vector3.new(1, 0, 1)
    local CAST_RIGHT = Sea.CAST_RIGHT

    p28.Heading = if v14.Magnitude > 1E-04 then v14.Unit else CAST_RIGHT

    local v15 = (p27.Cast.Far * Vector3.new(1, 0, 1)):Cross((Vector3.new(0, 1, 0)))

    if v15.Magnitude > 1E-04 then
        p28.Right = v15.Unit
    else
        p28.Right = Vector3.new(1, 0, 0)
    end

    p28.Hang = p30

    local v16 = CFrame.lookAt(Vector3.new(0, 0, 0), p28.Heading)
    local v18 = CFrame.new(p30 - v16:VectorToWorldSpace(p28.Mouth)) * v16 * (Vector3.new(0, Rig.RefY, Rig.RefZ) * p28.FishScale)

    p28.Line = Path.Line(v18 - p28.Heading * 60, p28.Heading)
end

local function lanternAt(p31, p32, p33) -- line: 295
    -- upvalues: Smoothstep (copy), t2 (copy)
    local v20 = Vector3.new(-t2.Radius, t2.Lift, 0)
    local v21

    if p33 < 0.8 then
        v21 = t2.From:Lerp(v20, (math.sin(math.clamp(p33 / 0.8, 0, 1) * 3.141592653589793 * 0.5)))
    elseif p33 < 1.8 then
        local v24 = 6.283185307179586 * Smoothstep((p33 - 0.8) / 1)

        v21 = Vector3.new(-t2.Radius * math.cos(v24), t2.Lift, -t2.Depth * math.sin(v24))
    else
        local v27 = Smoothstep((p33 - 1.8) / t2.Settle)

        v21 = v20:Lerp(t2.Hang, v27) + Vector3.new(t2.Sway * v27 * math.sin((p33 - 1.8) * t2.SwayRate), 0, 0)
    end

    local v32 = if p33 < 1.8 then 0 else Smoothstep((p33 - 1.8) / t2.Settle)
    local v35 = t2.Bob * (1 - 0.5 * v32) * math.sin(p33 * t2.BobRate)

    return p32 + p31.Right * v21.X + Vector3.new(0, 1, 0) * (v21.Y + v35) + p31.Heading * v21.Z
end

local function cue(p34, p35, p36) -- line: 312
    if p34.Cues[p35] or p34.Clock < p36 then
        return false
    end

    p34.Cues[p35] = true

    return true
end

function t1.Step(p37, p38, p39, p40) -- line: 320
    -- upvalues: TweenService (copy), Path (copy), Rig (copy), FX (copy), Smoothstep (copy), t1 (copy), t2 (copy), t3 (copy), grade (copy), plan (copy), lanternAt (copy)
    local Encounter = p38.Encounter
    local v36 = p40.Sub and p40.Sub.FishSchool
    local v37 = p40.HangPoint or p38.Cast.Landing

    if not Encounter.Line then
        plan(p38, Encounter, v36, v37)
        Rig.SetScale(p38, Encounter.FishScale)
        p38.Sim = Rig.NewSim()
        p38.Model.Parent = p38.Folder
    end

    Encounter.Clock += p39

    local Clock = Encounter.Clock
    local FX2 = p38.FX

    if p40.AimOffset then
        p40.AimOffset = p40.AimOffset * math.exp(-1.5 * p39)
    end

    if Encounter.NextTremble <= Clock then
        Encounter.NextTremble = Clock + 0.7
        p40:BaitTug((Vector3.new(0, -3, 0)))
    end

    local v39 = if Clock < 2.4 + t2.Out then lanternAt(Encounter, v37, Clock) else nil

    if not (Encounter.Cues.Lean or Encounter.Clock < 0.3) then
        Encounter.Cues.Lean = true

        if v39 then
            local v40 = (v39 - v37) * Vector3.new(1, 0, 1)
            local Right = Encounter.Right

            if v40.Magnitude > 1E-04 then
                Right = v40.Unit
            end

            p40:BaitTug(Right * t2.Lean)
        end
    end

    if Clock >= 0.8 and Clock < 3 and v39 and v36 then
        v36:Lure(v39, -Encounter.Heading)
    end

    for v41, v42 in ipairs(t2.Chimes) do
        local v43 = "Chime" .. v41

        if not (Encounter.Cues[v43] or Encounter.Clock < v42) then
            Encounter.Cues[v43] = true
            p37:Play("Twinkle", 0.35, 1.2 + 0.15 * v41)
            FX.Emit(FX2.Embers, 8, FX2.Tier)
        end
    end

    local Nudge = t2.Nudge

    if not (Encounter.Cues.Nudge or Encounter.Clock < Nudge) then
        Encounter.Cues.Nudge = true

        if v39 then
            local v44 = (lanternAt(Encounter, v37, Clock + 0.03) - v39) * Vector3.new(1, 0, 1)
            local Right = Encounter.Right

            if v44.Magnitude > 1E-04 then
                Right = v44.Unit
            end

            p40:BaitTug(Right * t2.NudgePush)
        end
    end

    if not (Encounter.Cues.Slow or Encounter.Clock < 1.8) then
        Encounter.Cues.Slow = true

        if p38.MusicBox then
            TweenService:Create(p38.MusicBox, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                PlaybackSpeed = 0.55
            }):Play()
        end
    end

    if not (Encounter.Cues.Snuff or Encounter.Clock < 2.4) then
        Encounter.Cues.Snuff = true
        FX2.Halo:Clear()
        FX2.LanternGlow:Clear()
        FX.Emit(FX2.Snuff, 6, FX2.Tier)
        p37:Play("JackSnuff", 1, 1)
        p37:Fade(p38.MusicBox, 0.08)
        p38.MusicBox = nil
        p37:Drone(false)
        grade(p37, t3.NavyTint, t3.NavySaturation, t3.NavyBrightness, t3.NavyWater, t3.NavyIn, Enum.EasingDirection.Out)
    end

    if not (Encounter.Cues.Eyes or Encounter.Clock < 3) then
        Encounter.Cues.Eyes = true

        if v36 then
            v36:Lure(nil)
            v36:Scatter(v37, 3)
        end

        FX.EyeSnap(p38)
        p37:Play("JackCackle", 0.9, 1)
        p40:BaitTug((Vector3.new(0, -6, 0)))

        local v45 = p40.Sub and p40.Sub.ThrowCamera

        if v45 then
            v45.ShowcaseFOV = t3.Fov
            workspace.CurrentCamera.FieldOfView += t3.Fov
            Encounter.Lens = v45
        end

        grade(p37, t3.Tint, t3.Saturation, t3.Brightness, t3.Water, t3.Lift, Enum.EasingDirection.InOut)
    end

    if not (Encounter.Cues.Face or Encounter.Clock < 3.4) then
        Encounter.Cues.Face = true
        p37:Play("JackFlare", 1, 1)
        p37:Play("JackRoar", 0.75, 0.9)
        p37:Drone(true)
    end

    if not (Encounter.Cues.Chomp or Encounter.Clock < 4.1) then
        Encounter.Cues.Chomp = true

        local v46 = Encounter and Encounter.Lens

        if v46 then
            v46.ShowcaseFOV = 0
            Encounter.Lens = nil
        end

        p37:Play("JackChomp", 1.1, 0.9)
        FX.Breath(p38, 16)
    end

    if not (Encounter.Cues.Bite or Encounter.Clock < 4.3999999999999995) then
        Encounter.Cues.Bite = true
        p40:BaitTug((Vector3.new(0, -8, 0)))
        p40.BiteTwangAt = os.clock()
    end

    if not (Encounter.Cues.Reel or Encounter.Clock < 4.7) then
        Encounter.Cues.Reel = true
        p37:Play("JackSurf", 0.4, 1.1, nil, 1)
    end

    local v47 = if Clock >= 4.1 then 4 * (1 - math.sin(math.clamp((Clock - 4.1) / 0.3, 0, 1) * 3.141592653589793 * 0.5)) else 4
    local v50 = if Clock < 3.4 then 1 else 1 - Smoothstep((Clock - 3.4) / 0.3)
    local v51

    if Clock >= 3.4 then
        v51 = 0.04 + 0.51 * Smoothstep((Clock - 3.4) / 0.45)

        if Clock >= 4.249999999999999 then
            v51 = 0.55 * (1 - Smoothstep((Clock - 4.249999999999999) / 0.15))
        end
    else
        v51 = 0.04
    end

    local v52 = t2.Glow * (1 + 0.12 * math.noise(p38.Clock * 5.3, p38.Noise))
    local n1 = 1

    if Clock >= 3.4 then
        v52 = t2.Flare + (t2.Glow - t2.Flare) * Smoothstep((Clock - 3.4) / t2.FlareSettle)
    elseif Clock >= 2.4 then
        local v54 = math.clamp((Clock - 2.4) / t2.Out, 0, 1)

        n1 = 1 - v54
        v52 *= 1 - v54
    end

    local v55 = Clock >= 3
    local v56 = if v55 then 2 + -0.6000000000000001 * Smoothstep((Clock - 3.4) / 2.0000000000000004) else 0
    local v57 = Smoothstep((Clock - 4.7) / 0.7000000000000002)
    local v58 = 0.3 * (1 - v57)
    local v59 = 0.06 * (1 - v57)

    if Clock >= 4.1 then
        v59 += 0.22 * math.exp(-(Clock - 4.1) * 3) * (1 - v57)
    end

    local v61 = v37 - Encounter.Hang
    local Line = Encounter.Line

    Rig.Pose(p38, {
        Beat = 0.7,
        Periscope = 0,
        DepthFade = false,
        Point = function(p41) -- Point | line: 451
            -- upvalues: v61 (copy), Line (copy), Path (copy)
            return Path.PointOf(Line, p41) + v61
        end,
        Arc = 60 - v47,
        Scale = Encounter.FishScale,
        Clock = p38.Clock,
        Dt = p39,
        Wave = v58,
        Fin = v58,
        Jaw = v51,
        Eyes = v56,
        Brow = if v55 then Smoothstep((Clock - 3) / 0.2) else 0,
        LureGlow = v52,
        LureSway = v59,
        FadeBody = v50,
        FadeLure = v50,
        LureShown = n1,
        FadeEyes = v55 and 0 or 1
    })

    local Rig2 = p38.Rig

    if v39 and p38.LureWorld and Rig2.LureGlow then
        local v62 = v39 - p38.LureWorld
        local t5 = {
            Rig2.Lure.Part,
            Rig2.LureGlow.Part
        }

        workspace:BulkMoveTo(t5, {
            t5[1].CFrame + v62,
            t5[2].CFrame + v62
        }, Enum.BulkMoveMode.FireCFrameChanged)
        p38.LureWorld = v39
    end

    FX.Step(p38, {
        Halo = (not v39 or not (Clock < 2.4)) and not (Clock >= 3.4) and 0 or 1,
        LanternGlow = (not v39 or not (Clock < 2.4)) and not (Clock >= 3.4) and 0 or 1,
        Embers = if v39 and Clock < 2.4 then 0.6 elseif Clock >= 3.4 then 0.5 else 0,
        Bubbles = not (Clock >= 4.1 and Clock < 4.699999999999999) and 0 or 0.8,
        EyeGlow = if v55 then 1 - 0.5 * v57 else 0,
        EyeWisps = if Clock >= 3.4 then 1 - v57 else 0
    }, nil)

    if not (Clock >= 5.4) then
        return
    end

    local HandOff = t1.HandOff
    local v63 = CFrame.lookAt(Vector3.new(0, 0, 0), Encounter.Heading)

    HandOff(p37, p38, p40, CFrame.new(v37 - v63:VectorToWorldSpace(Encounter.Mouth)) * v63)
end

function t1.HandOff(p42, p43, p44, p45) -- line: 498
    -- upvalues: FX (copy), t1 (copy)
    local Encounter = p43.Encounter
    local v64 = p44.Sub and p44.Sub.FishSchool

    p43.HandedFish = v64 and v64:BossFish()

    if v64 then
        v64:Lure(nil)
        v64:RevealBoss(p43.Cast.Far, p45)
    end

    FX.Step(p43, {}, nil)

    local v65 = Encounter and Encounter.Lens

    if v65 then
        v65.ShowcaseFOV = 0
        Encounter.Lens = nil
    end

    local v66 = p42.Controllers and p42.Controllers.ThrowCinematic

    if Encounter and v66 and Encounter.AimWasLocked ~= nil then
        v66.AimLocked = Encounter.AimWasLocked
        Encounter.AimWasLocked = nil
    end

    t1.TintOut(p42)
    p42:Drone(false)
    p43.Model.Parent = nil
    p43.Mode = "Gone"
end

function t1.CastEnded(p46, p47, _) -- line: 517
    -- upvalues: BossEventConfig (copy), Rig (copy), FX (copy), t1 (copy)
    local Encounter = p47.Encounter

    p47.Encounter = nil

    if Encounter then
        local Lens = Encounter.Lens

        if Lens then
            Lens.ShowcaseFOV = 0
            Encounter.Lens = nil
        end

        local v67 = p46.Controllers and p46.Controllers.ThrowCinematic

        if Encounter and v67 and Encounter.AimWasLocked ~= nil then
            v67.AimLocked = Encounter.AimWasLocked
            Encounter.AimWasLocked = nil
        end

        local v68 = p46.Controllers and p46.Controllers.ThrowCinematic

        v68 = v68 and v68.Sub and v68.Sub.FishSchool

        if v68 then
            v68:Lure(nil)
        end

        FX.Step(p47, {}, nil)
        t1.TintOut(p46)
        p46:Drone(false)
        p46:Fade(p47.MusicBox, 0.3)
        p47.MusicBox = nil
    end

    if p47.Mode ~= "Encounter" and p47.Mode ~= "Gone" then
        return
    end

    local HandedFish = p47.HandedFish

    p47.HandedFish = nil

    if HandedFish and HandedFish.caught then
        BossEventConfig.MarkDone("JackOLure")
        p47.Mode = "Done"
    elseif p47.Forced then
        p47.Mode = "Done"
    else
        p47.Mode = "Show"
        Rig.SetScale(p47, 1)
        p46:Rise(p47)
    end
end

function t1.Watchdog(p49) -- line: 552
    -- upvalues: Sea (copy), t1 (copy)
    local v69, v70, v71 = t1.BossFish(p49)
    local v72, v73

    if not v69 or v69.revealed then
        v73 = true
    elseif v71.HoldStart then
        local View = p49.View

        v72 = View and View.Mode == "Encounter"
        v73 = false
    else
        v73 = true
    end

    if v73 or os.clock() - v71.HoldStart < 5.8 + (if v72 then 0.4 else 0) then
        return
    end

    local HangPoint = v71.HangPoint
    local v74 = v69.model and v69.model.PrimaryPart
    local BaitAttachment = v74 and v74:FindFirstChild("BaitAttachment")
    local v75

    if HangPoint and BaitAttachment and BaitAttachment:IsA("Attachment") then
        local v76 = CFrame.lookAt(Vector3.new(0, 0, 0), Sea.CAST_RIGHT)
        local v77 = v69.model:GetPivot():PointToObjectSpace(v74.CFrame:PointToWorldSpace(BaitAttachment.Position))

        v75 = CFrame.new(HangPoint - v76:VectorToWorldSpace(v77)) * v76
    end

    v70:RevealBoss(-Sea.CAST_RIGHT, v75)
end

function t1.Dispose(p50, p51) -- line: 576
    -- upvalues: t1 (copy)
    local Encounter = p51.Encounter

    if Encounter then
        local Lens = Encounter.Lens

        if Lens then
            Lens.ShowcaseFOV = 0
            Encounter.Lens = nil
        end

        local v78 = p50.Controllers and p50.Controllers.ThrowCinematic

        if Encounter and v78 and Encounter.AimWasLocked ~= nil then
            v78.AimLocked = Encounter.AimWasLocked
            Encounter.AimWasLocked = nil
        end

        local v79 = p50.Controllers and p50.Controllers.ThrowCinematic

        v79 = v79 and v79.Sub and v79.Sub.FishSchool

        if v79 then
            v79:Lure(nil)
        end

        p51.Encounter = nil
    end

    t1.TintOut(p50)
    p50:Drone(false)
end

return t1
