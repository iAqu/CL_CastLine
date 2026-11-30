-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StrokeSize = require(ReplicatedStorage.Shared.Utils.Text.StrokeSize)
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local FXSprites = require(ReplicatedStorage.Shared.Modules.VFX.FXSprites)
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local v1 = Color3.fromRGB(225, 245, 255)
local v2 = Color3.fromRGB(8, 18, 40)
local v3 = Color3.new(1, 1, 1)
local v4 = Color3.fromRGB(28, 24, 42)
local v5 = Color3.fromRGB(46, 42, 66)
local v6 = Color3.fromRGB(236, 228, 255)
local v7 = Color3.fromRGB(90, 235, 255)
local v8 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy)
local v9 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Bold)
local t2 = {
    [Enum.KeyCode.ButtonB] = true,
    [Enum.KeyCode.Backspace] = true
}
local t1 = {}

t1.BreachExit = 0.2

local t3 = {
    Secret = 1,
    Exotic = 2,
    Divine = 3,
    Exclusive = 4
}
local t4 = {
    "Secret",
    "Exotic",
    "Divine",
    "Exclusive"
}
local t5 = {
    Stamp = "SECRET",
    MusicDuck = 0.3,
    Turn = 0.42,
    Run = 0.8,
    Launch = 1,
    Apex = 1.56,
    Hang = 1.8,
    End = 2.16,
    TurnReach = 0.3,
    RunReach = 0.92,
    LaunchReach = 1.24,
    LaunchRise = 0.29,
    RunSpeed = 1.45,
    RunSpeedEnd = 1.75,
    LaunchVx = 1.45,
    LaunchVy = 2.9,
    ApexVx = 0.1,
    YankSpeed = 2.3,
    YankMin = 45,
    YankMax = 150,
    SlowIn = 1.32,
    SlowFloor = 1.5,
    SlowRise = 1.6,
    SlowOut = 1.78,
    SlowRate = 0.085,
    TailBeatHz = 3.4,
    FaceTurn = 0.2792526803190927
}
local t6 = {
    Stamp = "EXOTIC",
    MusicDuck = 0.15,
    HideWall = true,
    Circle = 1.55,
    Ascent = 1.15,
    Settle = 0.4,
    Hover = 0.62,
    Yank = 0.38,
    CircleLaps = 1.05,
    CircleKappa = 2.2,
    R0 = 0.55,
    R1 = 0.28,
    R2 = 0.06,
    Top = 1,
    TopOmega = 1,
    Bob = 0.015,
    YankSpeed = 2,
    YankMin = 45,
    YankMax = 150,
    StrikeLead = 0.06,
    SlowRate = 0.14,
    SlowSpan = 0.22,
    Bank = 0.5235987755982988,
    NoseUp = 0.17453292519943295
}
local t7 = {
    Stamp = "EXCLUSIVE",
    MusicDuck = 0.02,
    HideWall = true,
    Blackout = 1.3,
    Ascent = 2.7,
    Freeze = 0.12,
    Yank = 0.4,
    Top = 0.9,
    YankSpeed = 1.9,
    YankMin = 45,
    YankMax = 150,
    FreezeRate = 0.03,
    FreezeSpan = 0.035,
    Column = 0.36,
    ColumnSleeve = 3.4
}

local function smoother(p1) -- line: 218
    local v10 = math.clamp(p1, 0, 1)

    return v10 * v10 * v10 * (v10 * (v10 * 6 - 15) + 10)
end

local function window(p2, p3, p4) -- line: 224
    if p4 <= p3 then
        if p3 <= p2 then
            return 1
        end

        return 0
    end

    local v12 = math.clamp((p2 - p3) / (p4 - p3), 0, 1)

    return v12 * v12 * v12 * (v12 * (v12 * 6 - 15) + 10)
end

local function easeOut(p5, p6) -- line: 231
    return 1 - (1 - math.clamp(p5, 0, 1)) ^ (p6 or 3)
end

local function surge(p7) -- line: 237
    local v13 = math.clamp(p7, 0, 1)

    return v13 * v13 * (6 - v13 * 8 + v13 * 3 * v13)
end

local function hermite(p8, p9, p10, p11, p12, p13) -- line: 244
    local v15 = math.clamp(p13 / p12, 0, 1)
    local v16 = v15 * v15
    local v17 = v15 * v15 * v15

    return p8 * (v17 * 2 - v16 * 3 + 1) + p9 * ((v17 - v16 * 2 + v15) * p12) + p10 * (v16 * 3 - v17 * 2) + p11 * ((v17 - v16) * p12), p8 * ((v16 * 6 - v15 * 6) / p12) + p9 * (v16 * 3 - v15 * 4 + 1) + p10 * ((v15 * 6 - v16 * 6) / p12) + p11 * (v16 * 3 - v15 * 2)
end

local function springStep(p14, p15, p16, p17, p18) -- line: 253
    local v19 = math.exp(-p17 * p18)
    local v20 = p14 - p16
    local v21 = (p15 + p17 * v20) * p18

    return p16 + (v20 + v21) * v19, (p15 - p17 * v21) * v19
end

local function key(p19, p20, p21) -- line: 260
    return {
        T = p19,
        P = p20,
        V = p21
    }
end

local function samplePath(p22, p23) -- line: 266
    -- upvalues: hermite (copy)
    local v22 = p22[1]

    if p23 <= v22.T then
        return v22.P, v22.V
    end

    local v23 = p22[#p22]

    if v23.T <= p23 then
        return v23.P + v23.V * (p23 - v23.T), v23.V
    end

    for i = 1, #p22 - 1 do
        local v24 = p22[i]
        local v25 = p22[i + 1]

        if p23 <= v25.T then
            return hermite(v24.P, v24.V, v25.P, v25.V, v25.T - v24.T, p23 - v24.T)
        end
    end

    return v23.P, v23.V
end

local function curve(p24) -- line: 287
    local t8 = {}

    for _, v26 in ipairs(p24) do
        table.insert(t8, {
            v26[1],
            v26[2],
            0
        })
    end

    table.sort(t8, function(p25, p26) -- line: 292
        return p25[1] < p26[1]
    end)

    for i = 2, #t8 - 1 do
        local v29 = (t8[i][2] - t8[i - 1][2]) / math.max(t8[i][1] - t8[i - 1][1], 1E-06)
        local v32 = (t8[i + 1][2] - t8[i][2]) / math.max(t8[i + 1][1] - t8[i][1], 1E-06)

        if v29 * v32 > 0 then
            t8[i][3] = 2 * v29 * v32 / (v29 + v32)
        end
    end

    return t8
end

local function sampleCurve(p27, p28) -- line: 305
    -- upvalues: hermite (copy)
    local v33 = #p27

    if v33 == 0 then
        return 0
    end

    if p28 <= p27[1][1] then
        return p27[1][2]
    end

    if not (p27[v33][1] <= p28) then
        for i = 1, v33 - 1 do
            local v34 = p27[i]
            local v35 = p27[i + 1]

            if p28 <= v35[1] then
                local v36 = v35[1] - v34[1]

                if v36 <= 1E-06 then
                    return v35[2]
                end

                return (hermite(v34[2], v34[3], v35[2], v35[3], v36, p28 - v34[1]))
            end
        end
    end

    return p27[v33][2]
end

local function channels(p29) -- line: 331
    -- upvalues: curve (copy)
    local t10 = {}

    for _, v37 in ipairs(p29) do
        for v38, v39 in pairs(v37) do
            if v38 ~= "at" then
                t10[v38] = t10[v38] or {}
                table.insert(t10[v38], {
                    v37.at,
                    v39
                })
            end
        end
    end

    local t12 = {}

    for v41, v42 in pairs(t10) do
        t12[v41] = curve(v42)
    end

    return t12
end

local function channel(p30, p31, p32, p33) -- line: 348
    -- upvalues: sampleCurve (copy)
    local v43 = p30[p31]

    if v43 then
        return (sampleCurve(v43, p32))
    end

    return p33
end

local function flatUnit(p34) -- line: 356
    local v44 = p34 * Vector3.new(1, 0, 1)

    return if not (v44.Magnitude < 1E-04) then v44.Unit else nil
end

local function rotFromTo(p35, p36) -- line: 364
    local v46 = math.clamp(p35:Dot(p36), -1, 1)

    if v46 > 0.9999 then
        return CFrame.identity
    end

    local v47 = p35:Cross(p36)

    if v47.Magnitude < 1E-04 then
        v47 = p35:Cross((Vector3.new(1, 0, 0)))

        if v47.Magnitude < 1E-04 then
            v47 = p35:Cross((Vector3.new(0, 0, 1)))
        end
    end

    return CFrame.fromAxisAngle(v47.Unit, (math.acos(v46)))
end

local function range(p37) -- line: 379
    if typeof(p37) == "NumberRange" then
        return p37
    end

    if type(p37) ~= "table" then
        return NumberRange.new(p37)
    end

    return NumberRange.new(p37[1], p37[2] or p37[1])
end

local function sequence(p38) -- line: 389
    if typeof(p38) == "NumberSequence" then
        return p38
    end

    if type(p38) ~= "table" then
        return NumberSequence.new(p38)
    end

    local t13 = {}

    for _, v48 in ipairs(p38) do
        table.insert(t13, NumberSequenceKeypoint.new(v48[1], v48[2]))
    end

    return NumberSequence.new(t13)
end

local function colors(p39) -- line: 403
    if typeof(p39) == "ColorSequence" then
        return p39
    end

    if typeof(p39) == "Color3" then
        return ColorSequence.new(p39)
    end

    return ColorSequence.new(p39[1], p39[2])
end

local t14 = {
    Lifetime = true,
    Speed = true,
    Rotation = true,
    RotSpeed = true
}
local t15 = {
    Size = true,
    Transparency = true,
    Squash = true
}

function t1.Current(p40) -- line: 420
    return (rawget(p40, "ShowcaseRun"))
end

function t1.Emitter(p41, p42, p43) -- line: 426
    -- upvalues: sequence (copy), t14 (copy), t15 (copy)
    local v51 = p41:Current()
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Rate = 0

    for v52, v53 in pairs(p43) do
        if v52 ~= "RealTime" then
            if t14[v52] then
                if typeof(v53) == "NumberRange" then
                    ParticleEmitter[v52] = v53
                elseif type(v53) == "table" then
                    ParticleEmitter[v52] = NumberRange.new(v53[1], v53[2] or v53[1])
                else
                    ParticleEmitter[v52] = NumberRange.new(v53)
                end
            elseif t15[v52] then
                ParticleEmitter[v52] = sequence(v53)
            elseif v52 == "Color" then
                if typeof(v53) == "ColorSequence" then
                    ParticleEmitter.Color = v53
                elseif typeof(v53) == "Color3" then
                    ParticleEmitter.Color = ColorSequence.new(v53)
                else
                    ParticleEmitter.Color = ColorSequence.new(v53[1], v53[2])
                end
            else
                ParticleEmitter[v52] = v53
            end
        end
    end

    local v54 = v51 ~= nil and not p43.RealTime

    ParticleEmitter.TimeScale = v54 and v51.AppliedRate or 1
    ParticleEmitter.Parent = p42

    if v54 then
        table.insert(v51.Emitters, ParticleEmitter)
    end

    return ParticleEmitter
end

function t1.Host(p44, p45, p46) -- line: 457
    local v55 = p44:Current()
    local Part = Instance.new("Part")

    Part.Name = p46 or "ShowcaseHost"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = p45
    Part.Parent = v55.Folder

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    return Part, Attachment
end

local function aimed(p47, p48, p49) -- line: 476
    local Unit = p49.Unit
    local v56 = Unit:Cross((Vector3.new(0, 1, 0)))

    if v56.Magnitude < 0.01 then
        v56 = Vector3.new(1, 0, 0)
    end

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = p47
    Attachment.WorldCFrame = CFrame.fromMatrix(p48, v56.Unit, Unit)

    return Attachment
end

function t1.Animate(p50, p51, p52, p53, p54) -- line: 489
    local v57 = p50:Current()

    table.insert(v57.Anims, {
        Start = if p53 then v57.Clock else v57.Tau,
        Life = math.max(p51, 0.001),
        Fn = p52,
        Wall = p53,
        Done = p54
    })
end

function t1.StepAnims(p55) -- line: 500
    local v58 = p55:Current()
    local Anims = v58.Anims

    for i = #Anims, 1, -1 do
        local v59 = Anims[i]
        local v60 = (if v59.Wall then v58.Clock else v58.Tau) - v59.Start
        local v62 = math.clamp(v60 / v59.Life, 0, 1)

        v59.Fn(v62, v60)

        if v62 >= 1 then
            table.remove(Anims, i)

            if v59.Done then
                v59.Done()
            end
        end
    end
end

function t1.WaterRing(p56, p57, p58, p59, p60, p61, p62, p63) -- line: 520
    -- upvalues: FXSprites (copy)
    local v63 = p56:Current()
    local Part = Instance.new("Part")

    Part.Name = "ShowcaseRing"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(p59, 0.05, p59)
    Part.CFrame = CFrame.new(p57.X, v63.Water + 0.08, p57.Z)
    Part.Parent = v63.Folder

    local Decal = Instance.new("Decal")

    Decal.Face = Enum.NormalId.Top
    Decal.Texture = FXSprites.Ripple
    Decal.Color3 = p58
    Decal.Transparency = 1
    Decal.Parent = Part
    p56:Animate(p61, function(p64) -- line: 539
        -- upvalues: p59 (copy), p60 (copy), p62 (copy), p63 (copy), Part (copy), Decal (copy)
        local v64 = if p63 then p64 * p64 else 1 - (1 - math.clamp(p64, 0, 1)) ^ 3
        local v65 = p59 + (p60 - p59) * v64

        Part.Size = Vector3.new(v65, 0.05, v65)

        local v66 = if p63 then math.sin(p64 * 3.141592653589793) else (1 - p64) ^ 1.3 * math.min(p64 / 0.06, 1)

        Decal.Transparency = 1 - (1 - p62) * v66
    end, false, function() -- line: 545
        -- upvalues: Part (copy)
        Part:Destroy()
    end)
end

local function pinned(p65, p66) -- line: 554
    local Attachment = Instance.new("Attachment")

    Attachment.Parent = p65
    Attachment.WorldPosition = p66

    return Attachment
end

function t1.LightBeam(p67, p68, p69, p70, p71) -- line: 562
    -- upvalues: sequence (copy)
    local BeamHost = p67:Current().BeamHost
    local Attachment = Instance.new("Attachment")

    Attachment.Parent = BeamHost
    Attachment.WorldPosition = p68

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Parent = BeamHost
    Attachment2.WorldPosition = p69

    local Beam = Instance.new("Beam")

    Beam.Attachment0 = Attachment
    Beam.Attachment1 = Attachment2
    Beam.Texture = p71 and "rbxassetid://10171855090" or "rbxassetid://5310883966"
    Beam.TextureMode = Enum.TextureMode.Wrap
    Beam.TextureLength = p71 and 7 or 5
    Beam.TextureSpeed = p71 and 1.3 or 2.2
    Beam.Brightness = p71 and 1 or 1.6
    Beam.LightEmission = 1
    Beam.LightInfluence = 0
    Beam.FaceCamera = true
    Beam.Color = ColorSequence.new(p70)
    Beam.Width0 = 0
    Beam.Width1 = 0

    if p71 then
        Beam.Transparency = sequence({
            { 0, 0.55 },
            { 0.7, 0.75 },
            { 1, 1 }
        })
    else
        Beam.Transparency = sequence({
            { 0, 0.15 },
            { 0.6, 0.45 },
            { 1, 1 }
        })
    end

    Beam.Parent = BeamHost

    return Beam
end

function t1.Bolt(p72, p73, p74, p75, p76) -- line: 591
    -- upvalues: v6 (copy)
    local v70 = p72:Current()
    local t17 = { p73, p74 }
    local v71 = (p74 - p73).Magnitude * 0.16

    for _ = 1, 5 do
        local t18 = {
            t17[1]
        }

        for i = 1, #t17 - 1 do
            local v72 = t17[i]
            local v73 = t17[i + 1]
            local v74 = v73 - v72
            local v75 = v74:Cross((Vector3.new(0, 1, 0)))

            if v75.Magnitude < 0.001 then
                v75 = Vector3.new(1, 0, 0)
            end

            local v76 = v74:Cross(v75)
            local v77 = v75.Unit * ((math.random() * 2 - 1) * v71) + v76.Unit * ((math.random() * 2 - 1) * v71 * 0.6)

            table.insert(t18, (v72 + v73) * 0.5 + v77)
            table.insert(t18, v73)
        end

        t17 = t18
        v71 *= 0.52
    end

    local t19 = {}

    local function segment(p77, p78, p79) -- line: 614
        -- upvalues: v70 (copy), t19 (copy), v6 (copy)
        local BeamHost = v70.BeamHost
        local Attachment = Instance.new("Attachment")

        Attachment.Parent = BeamHost
        Attachment.WorldPosition = p77

        local BeamHost2 = v70.BeamHost
        local Attachment2 = Instance.new("Attachment")

        Attachment2.Parent = BeamHost2
        Attachment2.WorldPosition = p78

        for i = 1, 2 do
            local Beam = Instance.new("Beam")

            Beam.Attachment0 = Attachment
            Beam.Attachment1 = Attachment2
            Beam.FaceCamera = true
            Beam.LightEmission = 1
            Beam.LightInfluence = 0
            Beam.Segments = 1
            Beam.Brightness = i == 1 and 4 or 2
            Beam.Color = ColorSequence.new(if i == 1 then v6 else v70.Tint)

            if i == 1 then
                Beam.Width0 = p79
            else
                Beam.Width0 = p79 * 5
            end

            Beam.Width1 = Beam.Width0
            Beam.Transparency = NumberSequence.new(i == 1 and 0 or 0.72)
            Beam.Parent = v70.BeamHost
            table.insert(t19, {
                Beam = Beam,
                Base = Beam.Transparency
            })
        end

        table.insert(t19, {
            Attachment = Attachment
        })
        table.insert(t19, {
            Attachment = Attachment2
        })
    end

    for i = 1, #t17 - 1 do
        segment(t17[i], t17[i + 1], p75 * (1 - i * 0.45 / #t17))
    end

    for _ = 1, p76 do
        local v82 = t17[math.random(math.floor(#t17 * 0.25), (math.floor(#t17 * 0.7)))]
        local v83 = (p74 - p73).Magnitude * (0.12 + math.random() * 0.14)
        local Unit2 = ((p74 - p73).Unit + Vector3.new(math.random() * 2 - 1, -0.2, math.random() * 2 - 1) * 1.2).Unit

        for i = 1, 4 do
            local v90 = v82 + Unit2 * (v83 / 4) + Vector3.new(math.random() * 2 - 1, math.random() * 2 - 1, math.random() * 2 - 1) * v83 * 0.08

            segment(v82, v90, p75 * 0.45 * (1 - i / 5))
            v82 = v90
        end
    end

    p72:Animate(0.46, function(_, p81) -- line: 653
        -- upvalues: t19 (copy)
        local v91 = p81 < 0.08 or p81 > 0.12 and p81 < 0.24 or p81 >= 0.24
        local v92 = if p81 >= 0.24 then (p81 - 0.24) / 0.22 else 0

        for _, v93 in ipairs(t19) do
            local Beam = v93.Beam

            if Beam then
                Beam.Enabled = v91

                if v92 > 0 then
                    local Value = v93.Base.Keypoints[1].Value

                    Beam.Transparency = NumberSequence.new(Value + (1 - Value) * math.clamp(v92, 0, 1))
                end
            end
        end
    end, true, function() -- line: 666
        -- upvalues: t19 (copy)
        for _, v94 in ipairs(t19) do
            local v95 = v94.Beam or v94.Attachment

            if v95 then
                v95:Destroy()
            end
        end
    end)
end

function t1.PlaySound(p82, p83, p84, p85, p86) -- line: 678
    -- upvalues: Debris (copy), SoundService (copy)
    local v96 = SoundService:FindFirstChild(p83, true)

    if not (v96 and v96:IsA("Sound")) then
        return nil
    end

    local clone = v96:Clone()

    clone.PlayOnRemove = false
    clone.Looped = p86 == true

    if p85 then
        clone.PlaybackSpeed = p85
    end

    if p84 then
        clone.Volume = p84
    end

    clone.Parent = SoundService
    clone:Play()

    local v97 = p82:Current()

    if p86 then
        if v97 then
            table.insert(v97.Loops, clone)

            return clone
        end
    else
        Debris:AddItem(clone, clone.TimeLength / math.max(clone.PlaybackSpeed, 0.1) + 1)

        if v97 then
            table.insert(v97.Cues, clone)
        end
    end

    return clone
end

function t1.FadeSound(_, p88, p89) -- line: 709
    -- upvalues: Debris (copy), TweenService (copy)
    if p88 and p88.Parent then
        TweenService:Create(p88, TweenInfo.new(p89), {
            Volume = 0
        }):Play()
        Debris:AddItem(p88, p89 + 0.05)
    end
end

function t1.Shake(p90, p91) -- line: 717
    local v98 = p90:Current()

    v98.ShakeAmp = math.max(v98.ShakeAmp, p91)
end

function t1.FovKick(p92, p93) -- line: 722
    p92:Current().FovPunch += p93
end

function t1.GradeFlash(p94, p95, p96) -- line: 728
    local v99 = p94:Current()

    table.insert(v99.Flashes, {
        Start = v99.Clock,
        Peak = p95,
        Life = p96
    })
end

function t1.CollectBillboards(p97) -- line: 740
    -- upvalues: Players (copy)
    local v100 = p97:Current()
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
    local model = v100.Fish.model
    local t24 = {}

    local function consider(p98) -- line: 745
        -- upvalues: model (copy), t24 (copy)
        if not (p98:IsA("BillboardGui") and p98.Enabled) then
            return
        end

        local Adornee = p98.Adornee
        local v101 = model

        if model then
            v101 = p98:IsDescendantOf(model)

            if not v101 then
                v101 = Adornee == model or Adornee and Adornee:IsDescendantOf(model)
            end
        end

        if not v101 then
            table.insert(t24, p98)
        end
    end

    for _, descendant in ipairs(workspace:GetDescendants()) do
        consider(descendant)
    end

    if PlayerGui then
        for _, child in ipairs(PlayerGui:GetChildren()) do
            if child:IsA("BillboardGui") then
                consider(child)
            elseif not child:IsA("LayerCollector") then
                for _, descendant in ipairs(child:GetDescendants()) do
                    consider(descendant)
                end
            end
        end
    end

    v100.BillboardCandidates = t24
end

function t1.HideBillboards(p99) -- line: 774
    local v102 = p99:Current()
    local t25 = {}

    for _, v103 in ipairs(v102.BillboardCandidates or {}) do
        if v103.Parent and v103.Enabled then
            t25[v103] = true
            v103.Enabled = false
        end
    end

    v102.HiddenBillboards = t25
    v102.BillboardCandidates = nil
end

function t1.RestoreBillboards(_, p101) -- line: 787
    for v104 in pairs(p101.HiddenBillboards or {}) do
        if v104.Parent then
            v104.Enabled = true
        end
    end

    p101.HiddenBillboards = nil
end

local function newSkipButton(p102) -- line: 797
    -- upvalues: UserInputService (copy)
    local v105 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
    local TextButton = Instance.new("TextButton")

    TextButton.Name = "Skip"
    TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
    TextButton.Position = UDim2.fromScale(0.915, 0.05)
    TextButton.Size = UDim2.fromScale(0.3, 0.05)
    TextButton.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
    TextButton.BackgroundTransparency = 0.45
    TextButton.AutoButtonColor = false
    TextButton.Font = Enum.Font.FredokaOne
    TextButton.TextScaled = true
    TextButton.Text = v105 and "Tap to Skip" or "Click to Skip"
    TextButton.TextColor3 = Color3.new(1, 1, 1)
    TextButton.TextTransparency = 0.1
    TextButton.Modal = true
    TextButton.Visible = false
    TextButton.ZIndex = 20

    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")

    UIAspectRatioConstraint.AspectRatio = 3.6
    UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height
    UIAspectRatioConstraint.Parent = TextButton

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(0.5, 0)
    UICorner.Parent = TextButton

    local UIPadding = Instance.new("UIPadding")

    UIPadding.PaddingTop = UDim.new(0.2, 0)
    UIPadding.PaddingBottom = UDim.new(0.2, 0)
    UIPadding.PaddingLeft = UDim.new(0.1, 0)
    UIPadding.PaddingRight = UDim.new(0.1, 0)
    UIPadding.Parent = TextButton

    local UIStroke = Instance.new("UIStroke")

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Thickness = 0.04
    UIStroke.Color = Color3.new(1, 1, 1)
    UIStroke.Transparency = 0.7
    UIStroke.Parent = TextButton
    TextButton.Parent = p102

    return TextButton
end

function t1.OpenStage(p103) -- line: 840
    -- upvalues: Players (copy), TweenService (copy), HideAll (copy)
    local v106 = p103:Current()
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")

    if not PlayerGui then
        return
    end

    p103:FlushScreens()

    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "RareShowcaseStage"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.DisplayOrder = 40
    ScreenGui.Parent = PlayerGui
    v106.Stage = ScreenGui
    HideAll.Push("RareShowcase", {
        ScreenGui,
        PlayerGui:FindFirstChild("Vignette")
    })
    v106.ScreensHidden = true

    local function bar(p104) -- line: 861
        -- upvalues: ScreenGui (copy), TweenService (copy)
        local Frame = Instance.new("Frame")

        Frame.Name = p104 and "BarTop" or "BarBottom"
        Frame.BackgroundColor3 = Color3.new(0, 0, 0)
        Frame.BorderSizePixel = 0
        Frame.AnchorPoint = Vector2.new(0, p104 and 0 or 1)
        Frame.Size = UDim2.fromScale(1, 0.09)
        Frame.Position = UDim2.fromScale(0, p104 and -0.09 or 1.09)
        Frame.ZIndex = 5
        Frame.Parent = ScreenGui
        TweenService:Create(Frame, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.fromScale(0, p104 and 0 or 1)
        }):Play()

        return Frame
    end

    v106.BarTop = bar(true)
    v106.BarBottom = bar(false)
    p103:OpenSkip(v106)
end

function t1.OpenSkip(p105, p106) -- line: 881
    -- upvalues: UserInputService (copy), t2 (copy), newSkipButton (copy)
    local v108 = newSkipButton(p106.Stage)

    p106.SkipButton = v108
    v108.Activated:Connect(function() -- line: 884
        -- upvalues: p105 (copy), p106 (copy)
        p105:Skip(p106)
    end)
    p106.SkipInput = UserInputService.InputBegan:Connect(function(p107, p108) -- line: 887
        -- upvalues: p105 (copy), p106 (copy), t2 (copy)
        if not p108 and t2[p107.KeyCode] then
            p105:Skip(p106)
        end
    end)
    task.delay(0.45, function() -- line: 892
        -- upvalues: p105 (copy), p106 (copy), v108 (copy)
        if p105:Current() == p106 and p105.Active and not p106.Released and v108.Parent then
            v108.Visible = true
        end
    end)
end

function t1.CloseSkip(_, p110) -- line: 899
    if p110.SkipInput then
        p110.SkipInput:Disconnect()
        p110.SkipInput = nil
    end

    if p110.SkipButton then
        p110.SkipButton.Visible = false
    end
end

function t1.Skip(p111, p112) -- line: 914
    if p111:Current() ~= p112 or not p111.Active or p112.Released or not p112.SkipButton or not p112.SkipButton.Visible then
        return
    end

    p111:CloseSkip(p112)
    p111.Cinematic.Events.Client("ReelBait"):Fire(true, false, true)
    p112.GradeKeys = {}
    p112.Flashes = {}
    p111:ClearGrade(p112)
    p111:ClearVortex(p112)
    p111:Finish(p112)

    for _, v109 in ipairs(p112.Emitters) do
        if v109.Parent then
            v109.Rate = 0
            v109.TimeScale = 1
        end
    end

    for _, v110 in ipairs(p112.Cues) do
        p111:FadeSound(v110, 0.3)
    end

    p112.Cues = {}

    local Stage = p112.Stage

    if Stage then
        for _, child in ipairs(Stage:GetChildren()) do
            if child:IsA("GuiObject") and child ~= p112.BarTop and child ~= p112.BarBottom then
                child.Visible = false
            end
        end
    end

    p111:Release()
end

function t1.CloseLetterbox(_, p114, p115) -- line: 953
    -- upvalues: TweenService (copy)
    for _, v111 in ipairs({
            {
                p114.BarTop,
                -0.09
            },
            {
                p114.BarBottom,
                1.09
            }
        }) do
        local v112 = v111[1]

        if v112 and v112.Parent then
            TweenService:Create(v112, TweenInfo.new(p115, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Position = UDim2.fromScale(0, v111[2]),
                Size = UDim2.fromScale(1, 0.09)
            }):Play()
        end
    end
end

function t1.SizeLetterbox(p116, p117, p118) -- line: 966
    -- upvalues: TweenService (copy)
    local v113 = p116:Current()

    for _, v114 in ipairs({
            v113.BarTop,
            v113.BarBottom
        }) do
        if v114 and v114.Parent then
            TweenService:Create(v114, TweenInfo.new(p118, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(1, p117)
            }):Play()
        end
    end
end

function t1.RestoreScreens(_, p120, p121) -- line: 979
    -- upvalues: HideAll (copy), t1 (copy)
    if p120.ScreensHidden then
        p120.ScreensHidden = nil

        local v115 = false

        local function restore() -- line: 985
            -- upvalues: v115 (ref), HideAll (copy)
            if not v115 then
                v115 = true
                HideAll.Pop("RareShowcase")
            end
        end

        if p121 <= 0 then
            if not v115 then
                v115 = true
                HideAll.Pop("RareShowcase")
            end
        else
            t1.PendingRestore = restore
            task.delay(p121, function() -- line: 997
                -- upvalues: v115 (ref), restore (copy), HideAll (copy), t1 (copy)
                if rawget(t1, "PendingRestore") == restore then
                    t1.PendingRestore = nil
                end

                if not v115 then
                    v115 = true
                    HideAll.Pop("RareShowcase")
                end
            end)
        end
    end
end

function t1.FlushScreens(_) -- line: 1005
    -- upvalues: t1 (copy)
    local PendingRestore = rawget(t1, "PendingRestore")

    t1.PendingRestore = nil

    if PendingRestore then
        PendingRestore()
    end
end

function t1.ScreenFlash(p123, p124, p125, p126) -- line: 1014
    -- upvalues: Debris (copy), TweenService (copy)
    local v116 = p123:Current()
    local v117 = v116 and v116.Stage

    if v117 and v117.Parent then
        local Frame = Instance.new("Frame")

        Frame.Name = "Flash"
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.Position = UDim2.fromScale(0.5, 0.5)
        Frame.Size = UDim2.fromScale(1.6, 1.6)
        Frame.BackgroundColor3 = p124
        Frame.BackgroundTransparency = p125
        Frame.BorderSizePixel = 0
        Frame.ZIndex = 4
        Frame.Parent = v117
        TweenService:Create(Frame, TweenInfo.new(p126, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        }):Play()
        Debris:AddItem(Frame, p126 + 0.05)
    end
end

function t1.DuckMusic(p127, p128, p129) -- line: 1037
    -- upvalues: SoundService (copy), TweenService (copy)
    local v118 = p127:Current()
    local Music = SoundService:FindFirstChild("Music")

    if not (Music and Music:IsA("SoundGroup")) then
        return
    end

    if v118.MusicVolume == nil then
        v118.MusicVolume = Music.Volume
    end

    TweenService:Create(Music, TweenInfo.new(p129), {
        Volume = v118.MusicVolume * p128
    }):Play()
end

function t1.RestoreMusic(_, p131) -- line: 1049
    -- upvalues: SoundService (copy), TweenService (copy)
    local MusicVolume = p131.MusicVolume

    p131.MusicVolume = nil

    if MusicVolume ~= nil then
        local Music = SoundService:FindFirstChild("Music")

        if Music and Music:IsA("SoundGroup") then
            TweenService:Create(Music, TweenInfo.new(1.2), {
                Volume = MusicVolume
            }):Play()
        end
    end
end

function t1.StageGlints(p132, p133, p134, p135, p136) -- line: 1063
    -- upvalues: Debris (copy), TweenService (copy), v3 (copy)
    local v119 = p132:Current()
    local v120 = v119 and v119.Stage

    if v120 and v120.Parent then
        for _ = 1, p133 do
            local ImageLabel = Instance.new("ImageLabel")

            ImageLabel.Name = "StageGlint"
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            ImageLabel.BackgroundTransparency = 1
            ImageLabel.Image = "rbxassetid://122774206578249"

            if math.random() < 0.5 then
                ImageLabel.ImageColor3 = p136
            else
                ImageLabel.ImageColor3 = v3
            end

            ImageLabel.Position = p134

            local v121 = 0.025 + math.random() * 0.035

            ImageLabel.Size = UDim2.fromScale(0, v121)
            ImageLabel.Rotation = math.random() * 360
            ImageLabel.ZIndex = 12

            local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")

            UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height
            UIAspectRatioConstraint.Parent = ImageLabel
            ImageLabel.Parent = v120

            local v122 = math.random() * 3.141592653589793 * 2
            local v123 = p135 * (0.4 + math.random() * 0.6)
            local v124 = 0.45 + math.random() * 0.4

            TweenService:Create(ImageLabel, TweenInfo.new(v124, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Position = p134 + UDim2.fromScale(math.cos(v122) * v123 * 1.6, math.sin(v122) * v123),
                Rotation = ImageLabel.Rotation + (math.random() * 2 - 1) * 180,
                Size = UDim2.fromScale(0, v121 * 0.3)
            }):Play()
            TweenService:Create(ImageLabel, TweenInfo.new(v124, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                ImageTransparency = 1
            }):Play()
            Debris:AddItem(ImageLabel, v124 + 0.05)
        end
    end
end

function t1.Pick(p137) -- line: 1106
    -- upvalues: t3 (copy), t4 (copy)
    local n1 = 0
    local v125

    for _, v126 in ipairs(p137.Cinematic.Sub.FishSchool.Fish or {}) do
        if v126.caught and v126.model and v126.model.Parent and v126.model.PrimaryPart then
            local v127 = p137.Content.Item.Fish:Get(v126.name, true)
            local v128 = if v126.boss then 4 else v127 and t3[v127.Rarity] or 0

            if n1 < v128 then
                n1 = v128
                v125 = v126
            end
        end
    end

    if v125 then
        local v129 = t4[n1]
        local Settings = p137.PlayerData:Get().Settings

        if p137.Config.RareShowcaseConfig.Shows(Settings and Settings.RareCutscene, v129) then
            return v129, v125
        end
    end

    return nil, nil
end

function t1.IsPrimed(p138) -- line: 1129
    return p138:Current() ~= nil
end

function t1.NewRun(p139, p140, p141) -- line: 1133
    -- upvalues: t1 (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = "RareShowcaseFX"
    Folder.Parent = workspace

    local t27 = {
        Tau = 0,
        Clock = 0,
        Rate = 1,
        AppliedRate = 1,
        ShakeAmp = 0,
        FovPunch = 0,
        Tier = p140,
        Fish = p141,
        Folder = Folder,
        Emitters = {},
        Anims = {},
        Loops = {},
        Cues = {},
        Flashes = {},
        Fired = {},
        Junk = {},
        Tint = p139.Cinematic.Sub.Effects:RarityVFXColor(p140)
    }

    t1.ShowcaseRun = t27

    return t27
end

function t1.Prime(p142) -- line: 1165
    -- upvalues: t3 (copy)
    if p142.Active then
        return false
    end

    local Cinematic = p142.Cinematic

    if not (Cinematic.Active and Cinematic.HangPoint and Cinematic.ActiveLanding) then
        return false
    end

    local v130, v131 = p142:Pick()

    if not v130 or not v131 then
        return false
    end

    local v132 = p142:Current()

    if v132 then
        if not v132.Priming or t3[v130] <= t3[v132.Tier] then
            return false
        end

        p142:Teardown()
    end

    p142:NewRun(v130, v131).Priming = true
    p142:CollectBillboards()
    p142:PrimeFX()

    return true
end

function t1.PrimeFX(p143) -- line: 1194
    -- upvalues: v1 (copy)
    local v133 = p143:Current()
    local model = v133.Fish.model
    local v134 = model and model.PrimaryPart

    if not v134 then
        return
    end

    local Highlight = Instance.new("Highlight")

    Highlight.Name = "ShowcaseRim"
    Highlight.FillColor = v133.Tint
    Highlight.FillTransparency = 1
    Highlight.OutlineColor = v133.Tint
    Highlight.OutlineTransparency = 0.45
    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    Highlight.Adornee = model
    Highlight.Parent = v133.Folder
    v133.Rim = Highlight

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = v134
    table.insert(v133.Junk, Attachment)
    v133.FishAttachment = Attachment
    v133.Bubbles = p143:Emitter(Attachment, {
        Texture = "rbxassetid://77024587778878",
        LightEmission = 0.8,
        Acceleration = Vector3.new(0, 6, 0),
        Drag = 0.8,
        Rate = 26,
        Color = {
            v1,
            v133.Tint
        },
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(50, 50),
        Lifetime = { 0.6, 1.1 },
        Speed = { 3, 7 },
        Size = {
            { 0, 0.3 },
            { 0.5, 0.8 },
            { 1, 0.15 }
        },
        Transparency = {
            { 0, 0.3 },
            { 1, 1 }
        }
    })
end

function t1.Begin(p144) -- line: 1233
    if p144.Active then
        return false
    end

    local Cinematic = p144.Cinematic

    if not (Cinematic.Active and Cinematic.ReturnStart and Cinematic.SurfaceTo) then
        return false
    end

    local v135 = p144:Current()

    if not v135 then
        local v136, v137 = p144:Pick()

        if not v136 or not v137 then
            return false
        end

        v135 = p144:NewRun(v136, v137)
        p144:CollectBillboards()
        p144:PrimeFX()
    end

    local Fish = v135.Fish
    local model = Fish.model

    model = model and model.Parent and model.PrimaryPart

    local BaitAttachment = model and model:FindFirstChild("BaitAttachment")
    local ActiveLanding, HangPoint = Cinematic.ActiveLanding, Cinematic.HangPoint

    if model and BaitAttachment and ActiveLanding and HangPoint and Fish.restOffset then
        v135.Priming = false
        p144.Active = true
        Cinematic.ShowcaseHold = true

        local Setup = p144.Setup
        local ok, result = pcall(Setup, p144, model, BaitAttachment, ActiveLanding, HangPoint)

        if ok then
            local t28 = {}

            v135.Token = t28
            task.delay(v135.WallEnd + 2.5, function() -- line: 1275
                -- upvalues: p144 (copy), v135 (ref), t28 (copy)
                if p144:Current() == v135 and v135.Token == t28 and p144.Active then
                    warn(string.format("rare_showcase_overran: tier=%s clock=%.2f", v135.Tier, v135.Clock))
                    p144:Release()
                end
            end)

            return true
        end

        warn(string.format("rare_showcase_setup_failed: %s", (tostring(result))))
        p144:Stop()

        return false
    end

    p144:Stop()

    return false
end

function t1.Setup(p145, p146, p147, p148, p149) -- line: 1285
    -- upvalues: TweenService (copy), t1 (copy), v3 (copy), channels (copy)
    local v138 = p145:Current()
    local Cinematic = p145.Cinematic
    local Fish = v138.Fish
    local CurrentCamera = workspace.CurrentCamera

    v138.Primary = p146
    v138.B = p147.Position

    if v138.B.Z > 0 then
        v138.Basis = CFrame.Angles(0, 3.141592653589793, 0)
    else
        v138.Basis = CFrame.identity
    end

    v138.Upright = Fish.upright == true
    v138.RestRotInv = Fish.restOffset.Rotation:Inverse()

    local Size = p146.Size

    v138.L = math.max(Size.X, Size.Y, Size.Z)
    v138.H = Size.Y
    v138.R = Size.Magnitude * 0.5
    v138.S = math.clamp(v138.L, 8, 150)
    v138.HalfExtent = Size * (0.5 * v138.S / math.max(v138.L, 0.001))
    v138.V = math.clamp(v138.S / 22, 0.55, 4)
    v138.Water = p148.Y
    v138.Anchor = Vector3.new(p149.X, p148.Y, p149.Z)
    v138.Mouth0 = p149
    v138.M0 = p146.CFrame.Rotation

    local v141 = Cinematic.ArcVelocity or Vector3.new(0, 0, 0)

    v138.V0 = if v141.Magnitude > v138.S + 20 then v141.Unit * (v138.S + 20) else v141

    local Position = CurrentCamera and CurrentCamera.CFrame.Position or v138.Anchor + Vector3.new(0, 0, 20)
    local v142 = (Position - v138.Anchor) * Vector3.new(1, 0, 1)

    v138.Toward = (if v142.Magnitude < 1E-04 then nil else v142.Unit) or Vector3.new(0, 0, 1)

    local v143 = ((p145:AnglerPosition() or Position) - v138.Anchor) * Vector3.new(1, 0, 1)

    v138.ToAngler = (if v143.Magnitude < 1E-04 then nil else v143.Unit) or v138.Toward
    p145:ChooseLateral(v138.Toward:Cross((Vector3.new(0, 1, 0))).Unit)
    v138.YawSign = (Vector3.new(0, 1, 0)):Cross(v138.Toward):Dot(v138.Lat) >= 0 and 1 or -1

    local Part = Instance.new("Part")

    Part.Name = "ShowcaseBeams"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(v138.Anchor)
    Part.Parent = v138.Folder
    v138.BeamHost = Part

    if v138.Tier == "Secret" then
        p145:BuildSecret()
    elseif v138.Tier == "Divine" and rawget(t1, "BuildDivine") then
        p145:BuildDivine()
    elseif v138.Tier == "Exotic" or v138.Tier == "Divine" then
        p145:BuildExotic()
    else
        p145:BuildExclusive()
    end

    p145:BuildClock()

    local v144 = p145.Config.RareShowcaseConfig.Hold[v138.Tier]

    if v144 and v138.WallEnd > v144 + 0.05 then
        warn(string.format("rare_showcase_hold_short: tier=%s timeline=%.2f hold=%.2f", v138.Tier, v138.WallEnd, v144))
    end

    v138.Shots = channels(v138.ShotRows(p145))
    v138.GradeKeys = channels(v138.GradeRows(p145))
    v138.Beats = v138.BeatList(p145)
    table.sort(v138.Beats, function(p150, p151) -- line: 1354
        -- upvalues: p145 (copy)
        return (p150.W or p145:WallAt(p150.T)) < (p151.W or p145:WallAt(p151.T))
    end)
    p145:OpenStage()
    Cinematic.Sub.FishTag:SetHidden(true)
    p145:HideBillboards()
    p145:HideOthers()
    p145:HideBait()

    if v138.Spec.HideWall then
        p145:HideWall()
    end

    p145:DuckMusic(v138.Spec.MusicDuck, 0.5)
    p145:MakeGrade()
    p145.Cinematic.Sub.Effects:StopWind()

    local Rim = v138.Rim

    if Rim then
        Rim.OutlineTransparency = 0
        Rim.OutlineColor = v3
        TweenService:Create(Rim, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            OutlineColor = v3:Lerp(v138.Tint, 0.6)
        }):Play()
    end

    if v138.Bubbles then
        v138.Bubbles.Rate = 0
    end
end

function t1.ChooseLateral(p152, p153) -- line: 1394
    local v145 = p152:Current()

    if p153:Dot(v145.ToAngler) >= 0 then
        v145.Lat = p153
    else
        v145.Lat = -p153
    end

    local v146 = (v145.M0 * v145.Basis:Inverse()).RightVector * Vector3.new(1, 0, 1)
    local Unit = if v146.Magnitude < 1E-04 then nil else v146.Unit
    local v147 = p152:FlankFrame(1.5707963267948966, 0, 0).RightVector * Vector3.new(1, 0, 1)
    local Unit2 = if v147.Magnitude < 1E-04 then nil else v147.Unit

    if not v145.Upright and Unit and Unit2 then
        v145.EntryYaw = math.atan2(Unit2:Cross(Unit).Y, (Unit2:Dot(Unit)))
    else
        v145.EntryYaw = 0
    end

    v145.EntrySpan = 0.75 + math.max(math.abs(v145.EntryYaw) - 1.5707963267948966, 0) * 0.35 / 1.5707963267948966
end

function t1.AnglerPosition(_) -- line: 1404
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local Tool = Character and Character:FindFirstChildOfClass("Tool")
    local v150 = Tool and Tool:FindFirstChild("RodAttachment", true)

    if v150 and v150:IsA("Attachment") then
        return v150.WorldPosition
    end

    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    return if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then HumanoidRootPart.Position else nil
end

function t1.RateAt(p155, p156) -- line: 1419
    -- upvalues: sampleCurve (copy)
    return (math.max(sampleCurve(p155:Current().RateKeys, p156), 0.01))
end

function t1.BuildClock(p157) -- line: 1426
    local v153 = p157:Current()
    local t29 = {
        0
    }
    local n2 = 0
    local n3 = 0
    local n4 = 0.01

    while n3 < v153.End + 0.6 do
        n2 += 0.002 / p157:RateAt(n3 + 0.001)
        n3 += 0.002

        if n4 - 1E-09 <= n3 then
            table.insert(t29, n2)
            n4 += 0.01
        end
    end

    v153.WallSamples = t29
    v153.WallGrid = 0.01
    v153.WallEnd = p157:WallAt(v153.End)
end

function t1.WallAt(p158, p159) -- line: 1445
    local v154 = p158:Current()
    local WallSamples = v154.WallSamples
    local v155 = math.max(p159, 0) / v154.WallGrid
    local v156 = math.floor(v155)

    if v156 + 2 > #WallSamples then
        return WallSamples[#WallSamples]
    end

    local v157 = WallSamples[v156 + 1]

    return v157 + (WallSamples[v156 + 2] - v157) * (v155 - v156)
end

function t1.Advance(p160, p161) -- line: 1458
    local v158 = p160:Current()
    local v159 = p160:RateAt(v158.Tau)

    v158.Rate = v159
    v158.Tau += p161 * v159
    v158.Clock += p161
end

function t1.ApplyTimeScale(p162) -- line: 1466
    local v160 = p162:Current()
    local v161 = math.clamp(v160.Rate, 0, 1)

    if math.abs(v161 - v160.AppliedRate) < 0.004 then
        return
    end

    v160.AppliedRate = v161

    local Emitters = v160.Emitters

    for i = #Emitters, 1, -1 do
        local v163 = Emitters[i]

        if v163.Parent then
            v163.TimeScale = v161
        else
            table.remove(Emitters, i)
        end
    end
end

function t1.FlankFrame(p163, p164, p165, p166) -- line: 1492
    local v164 = p163:Current()
    local v165, v166

    if v164.Upright then
        v165 = 0
        v166 = 0
    else
        v165 = p164
        v166 = p166
    end

    local Lat = v164.Lat
    local v167 = Lat * math.cos(v165) + Vector3.new(0, 1, 0) * math.sin(v165)
    local v168 = -Lat * math.sin(v165) + Vector3.new(0, 1, 0) * math.cos(v165)
    local v169 = CFrame.fromMatrix(Vector3.new(0, 0, 0), v167:Cross(v168), v168, -v167)

    return CFrame.fromAxisAngle(Vector3.new(0, 1, 0), p165) * v169 * CFrame.Angles(0, 0, v166)
end

function t1.TravelFrame(p167, p168, p169) -- line: 1506
    local v170 = p167:Current()
    local v171, v172

    if v170.Upright then
        local v173 = p168 * Vector3.new(1, 0, 1)

        v171 = (if v173.Magnitude < 1E-04 then nil else v173.Unit) or v170.Lat
        v172 = 0
    else
        v172 = p169
        v171 = p168
    end

    local Unit = v171.Unit
    local v174 = Vector3.new(0, 1, 0) - Unit * Unit:Dot((Vector3.new(0, 1, 0)))

    if v174.Magnitude < 0.001 then
        v174 = v170.Toward
    end

    local Unit2 = v174.Unit

    return CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit:Cross(Unit2), Unit2, -Unit) * CFrame.Angles(0, 0, v172)
end

function t1.PoseAt(p170, p171) -- line: 1523
    -- upvalues: samplePath (copy)
    local v175 = p170:Current()

    if v175.PoseTau == p171 and v175.Pose then
        return v175.Pose
    end

    local v176 = v175.Space == "Centre" and not (v175.MouthFrom and v175.MouthFrom <= p171)
    local v177, v178

    if not (v175.MouthFrom and v175.MouthFrom <= p171) then
        v177, v178 = samplePath(v175.Path, p171)
    else
        v177, v178 = samplePath(v175.MouthPath, p171)
    end

    local v179 = v175.Orient(p170, p171, v178)
    local v180 = v175.EntryYaw or 0
    local v182 = math.clamp(p171 / v175.EntrySpan, 0, 1)
    local v183 = v180 * (1 - v182 * v182 * v182 * (v182 * (v182 * 6 - 15) + 10))

    if math.abs(v183) > 1E-04 then
        v179 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v183) * v179
    end

    local v184 = v179 * v175.Basis
    local v185
    local v186 = v184

    if v175.HangFix and not v175.Upright then
        local v187 = v175.End - 0.22
        local v188 = v175.End - 0.06

        if v188 <= v187 then
            v185 = if v187 <= p171 then 1 else 0
        else
            local v190 = math.clamp((p171 - v187) / (v188 - v187), 0, 1)

            v185 = v190 * v190 * v190 * (v190 * (v190 * 6 - 15) + 10)
        end

        if v185 > 0 then
            v186 = v184:Lerp(v175.HangFix * v184, v185)
        end
    end

    if p171 < 0.36 then
        local M0 = v175.M0
        local v192 = math.clamp(p171 / 0.36, 0, 1)

        v186 = M0:Lerp(v186, v192 * v192 * v192 * (v192 * (v192 * 6 - 15) + 10))
    end

    local v193 = v186:VectorToWorldSpace(v175.B)
    local v194

    if v176 then
        v194 = v177 + v193
    else
        v194 = v177
        v177 -= v193
    end

    local v195 = v175.Water - v175.H * 0.8 - 2

    if v194.Y < v195 then
        local v196 = v195 - v194.Y

        v194 += Vector3.new(0, v196, 0)
        v177 += Vector3.new(0, v196, 0)
    end

    local t30 = {
        Mouth = v194,
        Centre = v177,
        M = v186,
        V = v178
    }

    v175.PoseTau = p171
    v175.Pose = t30

    return t30
end

function t1.SolveHangFix(p172, p173) -- line: 1578
    -- upvalues: rotFromTo (copy)
    local v197 = p172:Current()
    local v198 = (p173 * v197.Basis):VectorToWorldSpace(-v197.B)

    if v198.Magnitude > 0.001 then
        v197.HangFix = rotFromTo(v198.Unit, (Vector3.new(-0, -1, -0, -0)))
    else
        v197.HangFix = nil
    end
end

function t1.ApplyPose(p174, p175) -- line: 1585
    local v199 = p174:Current()
    local Fish = v199.Fish

    Fish.showcaseOrient = p175.M * v199.RestRotInv
    Fish.showcaseBlend = 1
    Fish.showcaseCalm = 1
    Fish.showcaseSpin = nil
end

local t31 = {
    { -0.09, 1 },
    { -0.045, 2 },
    { 0, 3 },
    { 0.045, 2 },
    { 0.09, 1 }
}

function t1.Heading(p176, p177, p178, p179, p180) -- line: 1601
    -- upvalues: samplePath (copy), t31 (copy)
    local v200 = p176:Current()
    local v201 = p178 * (p180 or 0)

    for _, v202 in ipairs(t31) do
        local _, v204 = samplePath(v200.Path, (math.max(p177 + v202[1], 0)))
        local Magnitude = v204.Magnitude

        if Magnitude > 1E-04 then
            v201 += v204 / Magnitude * (v202[2] * math.min(Magnitude / p179, 1))
        end
    end

    if v201.Magnitude < 0.001 then
        return p178
    end

    return v201.Unit
end

function t1.MouthVelocity(p181, p182) -- line: 1617
    local Mouth = p181:PoseAt(p182 - 0.004).Mouth
    local Mouth2 = p181:PoseAt(p182 + 0.004).Mouth

    p181:PoseAt(p182)

    return (Mouth2 - Mouth) / 0.008
end

local function tailBeat(p183, p184, p185) -- line: 1626
    if p184 <= 1E-04 then
        return CFrame.identity
    end

    return CFrame.Angles(0, p184 * math.sin(p183 * p185 * 3.141592653589793 * 2), 0)
end

function t1.HideOthers(p186) -- line: 1639
    local v209 = p186:Current()
    local t32 = {}

    for _, v210 in ipairs(p186.Cinematic.Sub.FishSchool.Fish or {}) do
        if v210.caught and v210 ~= v209.Fish and v210.model and v210.model.Parent then
            local t33 = {}
            local t34 = {}

            for _, descendant in ipairs(v210.model:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    table.insert(t33, descendant)
                elseif (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") or descendant:IsA("Highlight") or descendant:IsA("BillboardGui")) and descendant.Enabled then
                    descendant.Enabled = false
                    table.insert(t34, descendant)
                end
            end

            table.insert(t32, {
                Parts = t33,
                Toggles = t34
            })
        end
    end

    v209.Others = t32

    local Clock = v209.Clock

    v209.OthersFrom = 0
    v209.OthersTo = 1
    v209.OthersAt = Clock
    v209.OthersSpan = 0.2
end

function t1.ShowOthers(p187, p188) -- line: 1660
    local v211 = p187:Current()

    if not v211.Others or v211.OthersTo == 0 then
        return
    end

    v211.OthersFrom = p187:OthersAlpha()
    v211.OthersTo = 0
    v211.OthersAt = v211.Clock
    v211.OthersSpan = p188

    for _, v212 in ipairs(v211.Others) do
        for _, v213 in ipairs(v212.Toggles) do
            if v213.Parent then
                v213.Enabled = true
            end
        end

        v212.Toggles = {}
    end
end

function t1.OthersAlpha(p189) -- line: 1679
    local v214 = p189:Current()
    local v217 = math.clamp((v214.Clock - v214.OthersAt) / math.max(v214.OthersSpan, 0.001), 0, 1)
    local v218 = v217 * v217 * v217 * (v217 * (v217 * 6 - 15) + 10)

    return v214.OthersFrom + (v214.OthersTo - v214.OthersFrom) * v218
end

function t1.StepOthers(p190) -- line: 1685
    local v219 = p190:Current()

    if v219.Others then
        local v220 = p190:OthersAlpha()

        if v219.OthersWritten ~= v220 then
            v219.OthersWritten = v220

            for _, v221 in ipairs(v219.Others) do
                for _, v222 in ipairs(v221.Parts) do
                    v222.LocalTransparencyModifier = v220
                end
            end
        end
    end
end

function t1.RestoreOthers(_, p192) -- line: 1702
    for _, v223 in ipairs(p192.Others or {}) do
        for _, v224 in ipairs(v223.Parts) do
            if v224.Parent then
                v224.LocalTransparencyModifier = 0
            end
        end

        for _, v225 in ipairs(v223.Toggles) do
            if v225.Parent then
                v225.Enabled = true
            end
        end
    end

    p192.Others = nil
end

function t1.HideBait(p193) -- line: 1721
    local v226 = p193:Current()
    local ActiveBait = p193.Cinematic.ActiveBait

    if not (ActiveBait and ActiveBait.Parent) then
        return
    end

    local t36 = {
        ActiveBait
    }
    local t37 = {}

    for _, descendant in ipairs(ActiveBait:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            table.insert(t36, descendant)
        elseif (descendant:IsA("Trail") or descendant:IsA("ParticleEmitter")) and descendant.Enabled then
            descendant.Enabled = false
            table.insert(t37, descendant)
        end
    end

    for _, v227 in ipairs(t36) do
        v227.LocalTransparencyModifier = 1
    end

    v226.BaitHidden = {
        Parts = t36,
        Toggles = t37
    }
end

function t1.HideWall(p194) -- line: 1747
    -- upvalues: TweenService (copy)
    local v228 = p194:Current()
    local Water = workspace:FindFirstChild("Water")
    local WaterWall = Water and Water:FindFirstChild("WaterWall")

    if not WaterWall then
        return
    end

    local t38 = {}

    for _, descendant in ipairs(WaterWall:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            table.insert(t38, descendant)
        end
    end

    v228.WallParts = t38

    local v229 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    for _, v230 in ipairs(t38) do
        TweenService:Create(v230, v229, {
            LocalTransparencyModifier = 1
        }):Play()
    end
end

function t1.ShowWall(_, p196) -- line: 1767
    -- upvalues: TweenService (copy)
    local WallParts = p196.WallParts

    p196.WallParts = nil

    if WallParts then
        local v231 = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

        for _, v232 in ipairs(WallParts) do
            if v232.Parent then
                TweenService:Create(v232, v231, {
                    LocalTransparencyModifier = 0
                }):Play()
            end
        end
    end
end

function t1.ShowBait(_, p198) -- line: 1781
    local BaitHidden = p198.BaitHidden

    p198.BaitHidden = nil

    if BaitHidden then
        for _, v233 in ipairs(BaitHidden.Parts) do
            if v233.Parent then
                v233.LocalTransparencyModifier = 0
            end
        end

        for _, v234 in ipairs(BaitHidden.Toggles) do
            if v234.Parent then
                v234.Enabled = true
            end
        end
    end
end

function t1.UpdateLine(p199) -- line: 1803
    -- upvalues: sampleCurve (copy)
    local v235 = p199:Current()
    local ActiveBait = p199.Cinematic.ActiveBait

    ActiveBait = ActiveBait and ActiveBait.Parent and ActiveBait:FindFirstChildOfClass("Beam")

    if ActiveBait and v235.SagKeys then
        ActiveBait.CurveSize1 = sampleCurve(v235.SagKeys, v235.Tau)
    end
end

function t1.ResetLine(p200) -- line: 1813
    local ActiveBait = p200.Cinematic.ActiveBait

    ActiveBait = ActiveBait and ActiveBait.Parent and ActiveBait:FindFirstChildOfClass("Beam")

    if ActiveBait then
        ActiveBait.CurveSize1 = 0
    end
end

function t1.Twang(p201) -- line: 1822
    p201.Cinematic.LineSnapAt = os.clock()
    p201.Cinematic.Sub.RodFlex:Yank(1.15)
end

function t1.MakeGrade(p202) -- line: 1831
    -- upvalues: Lighting (copy)
    local v236 = p202:Current()
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

    ColorCorrectionEffect.Name = "RareShowcaseGrade"
    ColorCorrectionEffect.Parent = Lighting
    v236.Grade = ColorCorrectionEffect

    local DepthOfFieldEffect = Instance.new("DepthOfFieldEffect")

    DepthOfFieldEffect.Name = "RareShowcaseDOF"
    DepthOfFieldEffect.FarIntensity = 0
    DepthOfFieldEffect.NearIntensity = 0
    DepthOfFieldEffect.FocusDistance = 40
    DepthOfFieldEffect.InFocusRadius = 20
    DepthOfFieldEffect.Parent = Lighting
    v236.Dof = DepthOfFieldEffect
end

function t1.UpdateGrade(p203, _) -- line: 1847
    -- upvalues: v3 (copy), sampleCurve (copy)
    local v237 = p203:Current()
    local GradeKeys, Clock = v237.GradeKeys, v237.Clock
    local v238 = #v237.Flashes
    local n5 = 0

    for i = v238, 1, -1 do
        local v239 = v237.Flashes[i]
        local v240 = (v237.Clock - v239.Start) / v239.Life

        if v240 >= 1 then
            table.remove(v237.Flashes, i)
        else
            n5 += v239.Peak * (1 - v240) * (1 - v240)
        end
    end

    local Grade = v237.Grade

    if Grade and Grade.Parent then
        local b = GradeKeys.b

        Grade.Brightness = (if b then sampleCurve(b, Clock) else 0) + n5

        local c = GradeKeys.c

        if c then
            Grade.Contrast = sampleCurve(c, Clock)
        else
            Grade.Contrast = 0
        end

        local s = GradeKeys.s

        if s then
            Grade.Saturation = sampleCurve(s, Clock)
        else
            Grade.Saturation = 0
        end

        local v241 = v237.GradeTint or v237.Tint
        local tint = GradeKeys.tint

        Grade.TintColor = v3:Lerp(v241, (math.clamp(if tint then sampleCurve(tint, Clock) else 0, 0, 1)))
    end

    local Dof = v237.Dof

    if Dof and Dof.Parent then
        local dof = GradeKeys.dof
        local v243 = if dof then sampleCurve(dof, Clock) else 0

        Dof.FarIntensity = v243
        Dof.NearIntensity = v243 * 0.3
        Dof.InFocusRadius = math.max(v237.R * 1.6, 8)
        Dof.FocusDistance = v237.FocusDistance or 40
    end

    local Vignette = p203.Cinematic.Sub.Effects:GetVignette()

    if not Vignette then
        return
    end

    local vig = GradeKeys.vig
    local v246 = math.clamp(if vig then sampleCurve(vig, Clock) else 0, 0, 1)

    if v246 > 0.005 then
        v237.VignetteTouched = true
        Vignette.Visible = true
        Vignette.ImageColor3 = v237.VignetteColor or v237.Tint:Lerp(Color3.new(), 0.55)
        Vignette.ImageTransparency = 1 - v246
    elseif v237.VignetteTouched then
        Vignette.ImageTransparency = 1
    end
end

function t1.ClearGrade(p205, p206) -- line: 1890
    -- upvalues: Debris (copy), TweenService (copy), v3 (copy)
    local Grade = p206.Grade

    p206.Grade = nil

    if Grade and Grade.Parent then
        TweenService:Create(Grade, TweenInfo.new(0.35), {
            Brightness = 0,
            Contrast = 0,
            Saturation = 0,
            TintColor = v3
        }):Play()
        Debris:AddItem(Grade, 0.4)
    end

    local Dof = p206.Dof

    p206.Dof = nil

    if Dof and Dof.Parent then
        TweenService:Create(Dof, TweenInfo.new(0.3), {
            FarIntensity = 0,
            NearIntensity = 0
        }):Play()
        Debris:AddItem(Dof, 0.35)
    end

    if p206.VignetteTouched then
        p206.VignetteTouched = false

        local Vignette = p205.Cinematic.Sub.Effects:GetVignette()

        if Vignette then
            TweenService:Create(Vignette, TweenInfo.new(0.3), {
                ImageTransparency = 1
            }):Play()
            task.delay(0.35, function() -- line: 1913
                -- upvalues: Vignette (copy)
                if Vignette.Parent and Vignette.ImageTransparency >= 0.99 then
                    Vignette.Visible = false
                end
            end)
        end
    end
end

function t1.StepCamera(p207, p208, p209) -- line: 1930
    -- upvalues: sampleCurve (copy)
    local v247 = p207:Current()
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local Shots, Clock = v247.Shots, v247.Clock
    local _CFrame, FieldOfView = CurrentCamera.CFrame, CurrentCamera.FieldOfView

    v247.ShakeAmp = v247.ShakeAmp * math.exp(-p208 * 7)
    v247.FovPunch = v247.FovPunch * math.exp(-p208 * 6)

    local v250 = if p209 then p209.Centre else v247.Primary.Position
    local look = Shots.look
    local v252 = math.clamp(if look then sampleCurve(look, Clock) else 1, 0, 1)
    local v253 = (v247.LookAnchor or v250):Lerp(v250, v252)
    local Lat = v247.Lat
    local leadLat = Shots.leadLat
    local v254 = Lat * ((if leadLat then sampleCurve(leadLat, Clock) else 0) * v247.S)
    local leadUp = Shots.leadUp
    local v255 = v253 + (v254 + Vector3.new(0, 1, 0) * ((if leadUp then sampleCurve(leadUp, Clock) else 0) * v247.S))
    local fov = Shots.fov
    local v256 = (if fov then sampleCurve(fov, Clock) else 60) + v247.FovPunch
    local ViewportSize = CurrentCamera.ViewportSize
    local v258 = math.tan(math.rad(v256) * 0.5)
    local v260 = v258 * math.max(ViewportSize.X / math.max(ViewportSize.Y, 1), 1)
    local yaw = Shots.yaw
    local v262 = math.rad(if yaw then sampleCurve(yaw, Clock) else 0) * v247.YawSign
    local elev = Shots.elev
    local v264 = math.rad(if elev then sampleCurve(elev, Clock) else 8)
    local v265 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v262):VectorToWorldSpace(v247.Toward) * math.cos(v264) + Vector3.new(0, 1, 0) * math.sin(v264)
    local v266 = if p209 then p209.M else v247.Primary.CFrame.Rotation
    local LookVector = v266.LookVector
    local v267 = v265:Cross((Vector3.new(0, 1, 0)))
    local v268 = if v267.Magnitude > 0.001 then v267.Unit else v247.Lat
    local Unit = v268:Cross(-v265).Unit
    local v269 = v247.S * 0.5
    local HalfExtent = v247.HalfExtent

    local function reach(p210) -- line: 1973
        -- upvalues: v266 (copy), LookVector (copy), HalfExtent (copy)
        return math.abs((v266.RightVector:Dot(p210))) * HalfExtent.X + math.abs((v266.UpVector:Dot(p210))) * HalfExtent.Y + math.abs((LookVector:Dot(p210))) * HalfExtent.Z
    end

    local v275 = v247.Room or 0
    local v276 = v247.RoomVelocity or 0
    local v277 = v247.RoomTarget or 0
    local v279 = math.exp(p208 * -6)
    local v280 = v275 - v277
    local v281 = (v276 + v280 * 6) * p208
    local v282 = v277 + (v280 + v281) * v279
    local v283 = (v276 - v281 * 6) * v279

    v247.Room = v282
    v247.RoomVelocity = v283

    local v285 = (1 - math.min(math.abs(v247.Room), 1) * 0.22) * 0.6
    local v290 = math.max(reach(v268) / (v260 * 0.48), reach(Unit) / (v258 * v285), math.abs((LookVector:Dot(v265))) * v269 * 2.2)
    local v291 = v247.FrameDistance or v290
    local v292 = v247.FrameVelocity or 0
    local v294 = math.exp(p208 * -5)
    local v295 = v291 - v290
    local v296 = (v292 + v295 * 5) * p208
    local v297 = v290 + (v295 + v296) * v294
    local v298 = (v292 - v296 * 5) * v294

    v247.FrameDistance = v297
    v247.FrameVelocity = v298

    local v299 = (v247.LookRadius or v269) / (v260 * 0.48)
    local v301 = math.clamp(v299 + (v247.FrameDistance - v299) * v252, 10, 480)
    local k = Shots.k
    local v302 = v301 * (if k then sampleCurve(k, Clock) else 1)
    local v303 = v255 + v265 * v302
    local Room2 = v247.Room
    local v304, v305

    if math.abs(Room2) > 0.001 then
        local UpVector = CFrame.lookAt(v303, v255).UpVector
        local v306 = v302 * v258
        local v307 = reach(UpVector) / v306
        local v308 = (v250 - v255):Dot(UpVector) / v306
        local v313 = UpVector * ((if v247.Room > 0 then math.max(v308 + v307 - 0.24, 0) else math.min(v308 - v307 + 0.24, 0)) * v306 * math.abs(v247.Room))

        v304 = v303 + v313
        v305 = v255 + v313
    else
        v304 = v303
        v305 = v255
    end

    local v314 = v247.Water + 1.5 + v302 * 0.02

    if v304.Y < v314 then
        v304 = Vector3.new(v304.X, v314, v304.Z)
    end

    local roll = Shots.roll
    local v316 = math.rad(if roll then sampleCurve(roll, Clock) else 0)
    local v317 = CFrame.lookAt(v304, v305) * CFrame.Angles(0, 0, v316)

    if v247.ShakeAmp > 0.01 then
        local elapsed = os.clock()
        local v318 = math.rad(v247.ShakeAmp)

        v317 *= CFrame.Angles(math.noise(elapsed * 16, 0.3) * 2 * v318, math.noise(0.7, elapsed * 16) * 2 * v318, math.noise(elapsed * 11, 2.1) * v318 * 0.5)
    end

    v247.FocusDistance = (v304 - v250).Magnitude

    local v320 = math.clamp(Clock / 0.5, 0, 1)
    local v321 = v320 * v320 * v320 * (v320 * (v320 * 6 - 15) + 10)
    local v323 = math.clamp((Clock - (v247.WallEnd - 0.45)) / 0.8500000000000001, 0, 1)
    local v325 = math.min(v321, 1 - v323 * v323 * v323 * (v323 * (v323 * 6 - 15) + 10))

    if v325 >= 0.999 then
        CurrentCamera.CFrame = v317
        CurrentCamera.FieldOfView = v256
    else
        local v326 = _CFrame.Position + _CFrame.LookVector * (v304 - v305).Magnitude
        local v327 = _CFrame.Position:Lerp(v317.Position, v325)
        local v328 = v326:Lerp(v317.Position + v317.LookVector * (v304 - v305).Magnitude, v325)
        local v329 = CFrame.lookAt(v327, v328)
        local _, _, v330 = v317:ToOrientation()
        local _, _, v331 = v329:ToOrientation()

        CurrentCamera.CFrame = v329 * CFrame.Angles(0, 0, (v330 - v331) * v325)
        CurrentCamera.FieldOfView = FieldOfView + (v256 - FieldOfView) * v325
    end
end

function t1.BaitPosition(p211) -- line: 2039
    local v332 = p211:Current()

    return if p211.Active and v332 and not v332.Priming and v332.Path then p211:PoseAt(v332.Tau).Mouth else nil
end

function t1.Step(p212, p213) -- line: 2047
    local v333 = p212:Current()

    if v333 and not v333.Priming then
        if v333.Released then
            p212:StepTail(p213)
        elseif p212.Active then
            local StepActive = p212.StepActive
            local ok, result = pcall(StepActive, p212, p213)

            if not ok then
                warn(string.format("rare_showcase_step_failed: %s", (tostring(result))))
                p212:Release()
            end
        end
    end
end

function t1.StepActive(p214, p215) -- line: 2070
    local Cinematic = p214.Cinematic
    local v334 = p214:Current()

    if Cinematic.ReturnStart then
        Cinematic.ReturnStart += p215
    end

    if v334.Tau >= v334.End then
        p214:Release()
    else
        local Tau = v334.Tau
        local v335 = p214:PoseAt(Tau)

        p214:ApplyPose(v335)
        p214:FireBeats()
        v334.Update(p214, Tau, p215, v335)
        p214:StepAnims()
        p214:StepOthers()
        p214:UpdateLine()
        p214:UpdateGrade(p215)
        p214:StepCamera(p215, v335)
        p214:ApplyTimeScale()
        p214:Advance(p215)
    end
end

function t1.FireBeats(p216) -- line: 2096
    local v336 = p216:Current()

    for _, v337 in ipairs(v336.Beats) do
        if not v336.Fired[v337] and (if v337.W then v336.Clock >= v337.W else v336.Tau >= v337.T) then
            v336.Fired[v337] = true
            p216[v337.Name](p216)
        end
    end
end

function t1.StepTail(p217, p218) -- line: 2110
    local v338 = p217:Current()

    v338.Clock += p218
    v338.Tau += p218

    local v339 = v338.Clock - v338.ReleasedAt
    local Fish = v338.Fish

    if Fish then
        local v341 = math.clamp(v339 / 0.6, 0, 1)

        Fish.showcaseCalm = 1 - v341 * v341 * v341 * (v341 * (v341 * 6 - 15) + 10)
    end

    local function v342() -- line: 2119
        -- upvalues: p217 (copy), p218 (copy)
        p217:StepAnims()
        p217:StepOthers()
        p217:UpdateGrade(p218)
        p217:StepCamera(p218, nil)
    end

    pcall(v342)

    if v339 >= 0.65 then
        p217:Teardown()
    end
end

function t1.Release(p219) -- line: 2134
    if p219.Active then
        local v343 = p219:Current()
        local Cinematic = p219.Cinematic

        p219.Active = false
        Cinematic.ShowcaseHold = false
        v343.Token = nil
        p219:CloseSkip(v343)

        if not v343.Path then
            p219:Teardown()

            return
        end

        local Tau = v343.Tau
        local v344 = p219:PoseAt(Tau)
        local v345 = p219:MouthVelocity(Tau) * p219:RateAt(Tau)

        Cinematic.SurfaceTo = v344.Mouth
        Cinematic.BreachSpeed = math.max(v345.Y, 0)
        Cinematic.ReturnFrom = v344.Mouth

        if Cinematic.ReturnStart then
            Cinematic.ReturnStart = os.clock() - (Cinematic.ClimbDuration or 0)
        end

        local Fish = v343.Fish

        if Fish then
            Fish.restOffset = CFrame.new(-v344.M:VectorToWorldSpace(v343.B)) * v344.M
            Fish.showcaseOrient = nil
            Fish.showcaseBlend = 0
            Fish.showcaseSpin = nil
            Fish.showcaseCalm = 1
            Fish.renderDir = Vector3.new(-0, -1, -0, -0)

            if Fish.rodLength then
                Fish.swingOff = Vector3.new(-0, -1, -0, -0) * Fish.rodLength
                Fish.swingPrev = Fish.swingOff
            end

            Fish.hangPrev = v344.Mouth
        end

        v343.Released = true
        v343.ReleasedAt = v343.Clock
        p219:ShowOthers(0.5)
        p219:ShowBait(v343)
        p219:ResetLine()
        p219:HideStamp()
        p219:CloseLetterbox(v343, 0.35)
        p219:RestoreScreens(v343, 0.35)
        Cinematic.Sub.FishTag:SetHidden(false)
        p219:RestoreBillboards(v343)
        p219:RestoreMusic(v343)

        for _, v346 in ipairs(v343.Loops) do
            p219:FadeSound(v346, 0.5)
        end

        v343.Loops = {}
    end
end

function t1.Teardown(p220) -- line: 2199
    -- upvalues: Debris (copy), TweenService (copy), t1 (copy)
    local v347 = p220:Current()

    if not v347 then
        return
    end

    t1.ShowcaseRun = nil
    p220.Active = false
    p220.Cinematic.ShowcaseHold = false
    v347.Token = nil
    p220:CloseSkip(v347)
    p220:ClearVortex(v347)
    p220:Finish(v347)
    p220:ClearGrade(v347)
    p220.Cinematic.Sub.FishTag:SetHidden(false)
    p220:RestoreBillboards(v347)
    p220:RestoreOthers(v347)
    p220:ShowBait(v347)
    p220:ShowWall(v347)
    p220:RestoreMusic(v347)
    p220:CloseLetterbox(v347, 0.3)
    p220:RestoreScreens(v347, 0.3)

    for _, v348 in ipairs(v347.Loops) do
        p220:FadeSound(v348, 0.3)
    end

    local StampLabel = v347.StampLabel

    if StampLabel and StampLabel.Parent then
        p220.Utils.Text.Visuals.Clear(StampLabel)
    end

    local Stage = v347.Stage

    if Stage then
        Debris:AddItem(Stage, 0.5)
    end

    local Fish = v347.Fish

    if Fish then
        Fish.showcaseOrient = nil
        Fish.showcaseBlend = nil
        Fish.showcaseCalm = nil
        Fish.showcaseSpin = nil
    end

    if v347.Pose and not v347.Released then
        p220:ResetLine()
    end

    for _, v349 in ipairs(v347.Emitters) do
        if v349.Parent then
            v349.Rate = 0
            v349.TimeScale = 1
        end
    end

    for _, v350 in ipairs(v347.Junk) do
        if v350.Parent then
            for _, descendant in ipairs(v350:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                    descendant.Enabled = false
                end
            end

            if v350:IsA("ParticleEmitter") then
                v350.Enabled = false
            end

            Debris:AddItem(v350, 1.2)
        end
    end

    local Rim = v347.Rim

    if Rim and Rim.Parent then
        TweenService:Create(Rim, TweenInfo.new(0.35), {
            OutlineTransparency = 1,
            FillTransparency = 1
        }):Play()
    end

    v347.Anims = {}

    for _, descendant in ipairs(v347.Folder:GetDescendants()) do
        if descendant:IsA("Beam") then
            TweenService:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Width0 = 0,
                Width1 = 0
            }):Play()
        elseif descendant:IsA("Trail") then
            descendant.Enabled = false
        elseif descendant:IsA("Decal") then
            TweenService:Create(descendant, TweenInfo.new(0.3), {
                Transparency = 1
            }):Play()
        end
    end

    Debris:AddItem(v347.Folder, 3)
end

function t1.Stop(p221) -- line: 2286
    if p221:Current() then
        p221:Teardown()
    else
        p221.Active = false
    end
end

function t1.StampWord(p222, p223, p224, p225, p226, p227) -- line: 2301
    -- upvalues: StrokeSize (copy), TweenService (copy), v3 (copy), v4 (copy), v8 (copy)
    local v351 = p222:Current()
    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "StampWord"
    TextLabel.AnchorPoint = p226
    TextLabel.Size = p224
    TextLabel.Position = p225
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v8
    TextLabel.Text = p223
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = v3
    TextLabel.TextStrokeTransparency = 1
    TextLabel.TextTransparency = 1
    TextLabel.ZIndex = 10
    TextLabel.Parent = v351.Stage

    local ImageLabel

    if not p227 then
        ImageLabel = Instance.new("ImageLabel")
        ImageLabel.Name = "StampHalo"
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        ImageLabel.Position = UDim2.fromScale(p225.X.Scale + p224.X.Scale * (0.5 - p226.X), p225.Y.Scale + p224.Y.Scale * (0.5 - p226.Y))
        ImageLabel.Size = UDim2.fromScale(p224.X.Scale * 0.95, p224.Y.Scale * 1.7)
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.Image = "http://www.roblox.com/asset/?id=109843538634222"
        ImageLabel.ImageColor3 = v351.Tint:Lerp(v3, 0.45)
        ImageLabel.ImageTransparency = 1
        ImageLabel.ScaleType = Enum.ScaleType.Stretch
        ImageLabel.ZIndex = 8
        ImageLabel.Parent = v351.Stage
        TweenService:Create(ImageLabel, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageTransparency = 0.5
        }):Play()
    end

    local UIScale = Instance.new("UIScale")

    UIScale.Parent = TextLabel
    p222.Utils.Text.Visuals.PaintRarity(TextLabel, v351.Tier)

    local UIStroke = Instance.new("UIStroke")

    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Color = v4
    StrokeSize.Apply(UIStroke, 7)
    UIStroke.Transparency = 1
    UIStroke.Parent = TextLabel
    v351.StampLabel = TextLabel
    v351.StampScale = UIScale
    v351.StampStroke = UIStroke

    if ImageLabel then
        table.insert(v351.StampParts, ImageLabel)
    end

    table.insert(v351.StampParts, TextLabel)

    return TextLabel, UIScale, UIStroke
end

function t1.StampName(p228, p229, p230, p231, p232) -- line: 2361
    -- upvalues: StrokeSize (copy), TweenService (copy), v3 (copy), v4 (copy), v9 (copy)
    local v352 = p228:Current()
    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "StampName"
    TextLabel.AnchorPoint = p231
    TextLabel.Size = p229
    TextLabel.Position = p230 + UDim2.fromScale(0, 0.015)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v9
    TextLabel.Text = tostring(v352.Fish.name)
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = v3
    TextLabel.TextStrokeTransparency = 1
    TextLabel.TextTransparency = 1
    TextLabel.ZIndex = 10

    local UIStroke = Instance.new("UIStroke")

    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Color = v4
    StrokeSize.Apply(UIStroke, 3)
    UIStroke.Transparency = 1
    UIStroke.Parent = TextLabel
    TextLabel.Parent = v352.Stage
    table.insert(v352.StampParts, TextLabel)
    task.delay(p232, function() -- line: 2386
        -- upvalues: p230 (copy), TextLabel (copy), UIStroke (copy), TweenService (copy)
        if TextLabel.Parent then
            local v353 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

            TweenService:Create(TextLabel, v353, {
                TextTransparency = 0,
                Position = p230
            }):Play()
            TweenService:Create(UIStroke, v353, {
                Transparency = 0
            }):Play()
        end
    end)

    return TextLabel
end

function t1.StampGhosts(p233, p234, p235, p236, p237) -- line: 2397
    -- upvalues: Debris (copy), TweenService (copy), v8 (copy)
    local v354 = p233:Current()

    for v355, v356 in ipairs(p235) do
        local v357 = if v355 % 2 == 1 then -1 else 1
        local TextLabel = Instance.new("TextLabel")

        TextLabel.AnchorPoint = p234.AnchorPoint
        TextLabel.Size = p234.Size
        TextLabel.Position = p234.Position + UDim2.fromScale(p236 * v357, v357 * -0.01)
        TextLabel.BackgroundTransparency = 1
        TextLabel.FontFace = v8
        TextLabel.Text = p234.Text
        TextLabel.TextScaled = true
        TextLabel.TextColor3 = v356
        TextLabel.TextTransparency = 0.35
        TextLabel.TextStrokeTransparency = 1
        TextLabel.Rotation = p234.Rotation
        TextLabel.ZIndex = 9
        TextLabel.Parent = v354.Stage

        local UIScale = Instance.new("UIScale")

        UIScale.Scale = 1.9
        UIScale.Parent = TextLabel
        TweenService:Create(UIScale, TweenInfo.new(p237 + 0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play()
        TweenService:Create(TextLabel, TweenInfo.new(p237, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Rotation = 0,
            TextTransparency = 1,
            Position = p234.Position
        }):Play()
        Debris:AddItem(TextLabel, p237 + 0.15)
    end
end

function t1.StampUnderline(p238, p239, p240, p241) -- line: 2428
    -- upvalues: TweenService (copy), sequence (copy)
    local v358 = p238:Current()
    local Frame = Instance.new("Frame")

    Frame.Name = "StampUnderline"
    Frame.AnchorPoint = Vector2.new(0.5, 0)
    Frame.Position = p239
    Frame.Size = UDim2.fromScale(0, 0.007)
    Frame.BackgroundColor3 = v358.Tint
    Frame.BorderSizePixel = 0
    Frame.ZIndex = 10
    Frame.Parent = v358.Stage

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Transparency = sequence({
        { 0, 1 },
        { 0.2, 0 },
        { 0.8, 0 },
        { 1, 1 }
    })
    UIGradient.Parent = Frame
    table.insert(v358.StampParts, Frame)
    task.delay(p241, function() -- line: 2443
        -- upvalues: p240 (copy), Frame (copy), TweenService (copy)
        if Frame.Parent then
            TweenService:Create(Frame, TweenInfo.new(0.34, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(p240, 0.007)
            }):Play()
        end
    end)
end

function t1.Slam(p242, p243, p244, p245, p246, p247) -- line: 2452
    -- upvalues: TweenService (copy)
    p244.Scale = p246
    p243.Rotation = p247
    TweenService:Create(p244, TweenInfo.new(0.38, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play()
    TweenService:Create(p243, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextTransparency = 0,
        Rotation = 0
    }):Play()
    TweenService:Create(p245, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 0
    }):Play()
    task.delay(0.42, function() -- line: 2461
        -- upvalues: p242 (copy), p244 (copy), TweenService (copy)
        if p244.Parent then
            local v359 = p242:Current()

            if v359 and not v359.StampHidden and v359.StampScale == p244 then
                v359.StampBreathe = TweenService:Create(p244, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                    Scale = 1.03
                })
                v359.StampBreathe:Play()
            end
        end
    end)
end

function t1.HideStamp(p248) -- line: 2472
    -- upvalues: TweenService (copy)
    local v360 = p248:Current()

    if not v360 or v360.StampHidden then
        return
    else
        v360.StampHidden = true
        v360.RoomTarget = 0

        if v360.StampBreathe then
            v360.StampBreathe:Cancel()
            v360.StampBreathe = nil
        end
    end

    local v362 = TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

    for _, v363 in ipairs(v360.StampParts or {}) do
        if v363.Parent then
            if v363:IsA("TextLabel") then
                TweenService:Create(v363, v362, {
                    TextTransparency = 1
                }):Play()

                local UIStroke = v363:FindFirstChildOfClass("UIStroke")

                if UIStroke then
                    TweenService:Create(UIStroke, v362, {
                        Transparency = 1
                    }):Play()
                end
            elseif v363:IsA("ImageLabel") then
                TweenService:Create(v363, v362, {
                    ImageTransparency = 1
                }):Play()
            elseif v363:IsA("Frame") then
                TweenService:Create(v363, v362, {
                    BackgroundTransparency = 1
                }):Play()
            end
        end
    end

    if v360.StampScale and v360.StampScale.Parent then
        TweenService:Create(v360.StampScale, v362, {
            Scale = 1.12
        }):Play()
    end
end

function t1.FlashRim(p249, p250, p251) -- line: 2509
    -- upvalues: TweenService (copy), v3 (copy)
    local v364 = p249:Current()
    local Rim = v364.Rim

    if not (Rim and Rim.Parent) then
        return
    end

    Rim.OutlineColor = v3
    Rim.OutlineTransparency = 0
    Rim.FillColor = v3
    Rim.FillTransparency = p251 or 1
    TweenService:Create(Rim, TweenInfo.new(p250, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FillTransparency = 1,
        OutlineColor = v3:Lerp(v364.Tint, 0.6)
    }):Play()
end

function t1.DressFish(p252, p253) -- line: 2527
    -- upvalues: v1 (copy), v3 (copy), sequence (copy)
    local v365 = p252:Current()
    local Primary, V = v365.Primary, v365.V
    local v366 = Primary.Size.Y * 0.4
    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, v366, 0)
    Attachment.Parent = Primary

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, -v366, 0)
    Attachment2.Parent = Primary
    table.insert(v365.Junk, Attachment)
    table.insert(v365.Junk, Attachment2)

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.Color = ColorSequence.new(v1, v365.Tint)
    Trail.LightEmission = 0.7
    Trail.LightInfluence = 0
    Trail.Lifetime = p253
    Trail.MinLength = 0
    Trail.WidthScale = sequence({
        { 0, 1 },
        { 1, 0.15 }
    })
    Trail.Transparency = sequence({
        { 0, 0.45 },
        { 1, 1 }
    })
    Trail.Enabled = false
    Trail.Parent = Attachment
    v365.Trail = Trail
    v365.Drip = p252:Emitter(Primary, {
        Texture = "rbxassetid://77024587778878",
        LightEmission = 1,
        Color = v1,
        EmissionDirection = Enum.NormalId.Bottom,
        SpreadAngle = Vector2.new(45, 45),
        Lifetime = { 0.5, 0.9 },
        Speed = {
            2 * V,
            6 * V
        },
        Acceleration = Vector3.new(0, -70 * V, 0),
        Size = {
            {
                0,
                0.4 * V
            },
            { 1, 0 }
        },
        Transparency = {
            { 0, 0.15 },
            { 1, 0.9 }
        },
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    })
    v365.Glints = p252:Emitter(Primary, {
        Texture = "rbxassetid://122774206578249",
        LockedToPart = true,
        ZOffset = 0.6,
        Color = {
            v365.Tint,
            v3
        },
        Lifetime = { 0.5, 0.9 },
        Speed = { 0.5, 2 },
        SpreadAngle = Vector2.new(180, 180),
        Rotation = { 0, 360 },
        RotSpeed = { -90, 90 },
        Size = {
            { 0, 0 },
            {
                0.4,
                0.8 * V
            },
            { 1, 0 }
        },
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    })
    table.insert(v365.Junk, v365.Drip)
    table.insert(v365.Junk, v365.Glints)
end

function t1.Eruption(p254, p255, p256, p257, p258) -- line: 2595
    -- upvalues: FXSprites (copy), v1 (copy), v3 (copy)
    local v369 = p254:Current()
    local v370 = p256 * (p258 or 1)
    local ShowcaseErupt, ShowcaseErupt2 = p254:Host(CFrame.new(p255.X, v369.Water + 0.1, p255.Z), "ShowcaseErupt")

    ShowcaseErupt.Size = Vector3.new(p256 * 1.4, 0.2, p256 * 1.4)
    p254:Emitter(ShowcaseErupt2, {
        LightEmission = 0.15,
        LightInfluence = 0.7,
        Drag = 0.4,
        Texture = FXSprites.WaterSheet,
        Color = v1,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(10, 10),
        Lifetime = { 0.6, 0.95 },
        Speed = {
            34 * v370,
            56 * v370
        },
        Acceleration = Vector3.new(0, -100 * v370, 0),
        Size = {
            {
                0,
                p256 * 1.2
            },
            {
                0.35,
                p256 * 4.2
            },
            {
                1,
                p256 * 2
            }
        },
        Transparency = {
            { 0, 0.15 },
            { 0.55, 0.35 },
            { 1, 1 }
        }
    }):Emit((math.floor(math.sqrt(p256) * 12 + 5)))
    p254:Emitter(ShowcaseErupt2, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.15,
        Color = v1,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(12, 12),
        Lifetime = { 0.6, 0.95 },
        Speed = {
            38 * v370,
            60 * v370
        },
        Acceleration = Vector3.new(0, -100 * v370, 0),
        Rotation = { 0, 360 },
        RotSpeed = { -60, 60 },
        Size = {
            {
                0,
                p256 * 3
            },
            {
                0.4,
                p256 * 7
            },
            {
                1,
                p256 * 2.4
            }
        },
        Transparency = {
            { 0, 0.3 },
            { 0.5, 0.5 },
            { 1, 1 }
        }
    }):Emit((math.floor(math.sqrt(p256) * 14 + 4)))
    p254:Emitter(ShowcaseErupt, {
        LightEmission = 0.15,
        LightInfluence = 0.7,
        ShapePartial = 0.7,
        Drag = 0.5,
        Texture = FXSprites.WaterSheet,
        Color = v1,
        Shape = Enum.ParticleEmitterShape.Disc,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(18, 18),
        Lifetime = { 0.55, 0.85 },
        Speed = {
            p256 * 14,
            p256 * 24
        },
        Acceleration = Vector3.new(0, p256 * -70, 0),
        Size = {
            {
                0,
                p256 * 1
            },
            {
                0.3,
                p256 * 3.2
            },
            {
                1,
                p256 * 1.8
            }
        },
        Transparency = {
            { 0, 0.2 },
            { 0.55, 0.4 },
            { 1, 1 }
        }
    }):Emit((math.floor(math.sqrt(p256) * 14 + 6)))
    p254:Emitter(ShowcaseErupt2, {
        Texture = "rbxassetid://77024587778878",
        LightEmission = 0.5,
        Color = v1,
        SpreadAngle = Vector2.new(70, 70),
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = { 0.7, 1.3 },
        Speed = {
            p256 * 22,
            p256 * 36
        },
        Acceleration = Vector3.new(0, p256 * -80, 0),
        Rotation = { 0, 360 },
        RotSpeed = { -220, 220 },
        Size = {
            {
                0,
                p256 * 1.1
            },
            {
                1,
                p256 * 0.3
            }
        },
        Transparency = {
            { 0, 0.05 },
            { 0.75, 0.35 },
            { 1, 1 }
        }
    }):Emit((math.floor(math.sqrt(p256) * 48 + 12)))
    p254:Emitter(ShowcaseErupt2, {
        Texture = "rbxassetid://10439119562",
        Rotation = 90,
        Drag = 3,
        Color = { v1, p257 },
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(24, 24),
        Lifetime = { 0.3, 0.55 },
        Speed = {
            55 * v370,
            95 * v370
        },
        Acceleration = Vector3.new(0, -60 * v370, 0),
        Size = {
            {
                0,
                p256 * 2.4
            },
            {
                1,
                p256 * 0.4
            }
        },
        Transparency = {
            { 0, 0.05 },
            { 1, 1 }
        }
    }):Emit((math.floor(math.sqrt(p256) * 18 + 6)))
    p254:Emitter(ShowcaseErupt2, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.15,
        Acceleration = Vector3.new(0, -3, 0),
        Drag = 1.4,
        Color = v1:Lerp(p257, 0.2),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(35, 35),
        Lifetime = { 1.6, 2.4 },
        Speed = {
            6 * v370,
            12 * v370
        },
        Rotation = { 0, 360 },
        RotSpeed = { -20, 20 },
        Size = {
            {
                0,
                p256 * 4
            },
            {
                1,
                p256 * 11
            }
        },
        Transparency = {
            { 0, 0.8 },
            { 0.3, 0.66 },
            { 1, 1 }
        }
    }):Emit((math.floor(math.sqrt(p256) * 12 + 4)))

    local v390 = p254:Emitter(ShowcaseErupt2, {
        Texture = "rbxassetid://6967022163",
        LockedToPart = true,
        Lifetime = 0.32,
        Speed = 0,
        Color = p257:Lerp(v3, 0.4),
        Rotation = { 0, 360 },
        Size = {
            { 0, 0 },
            {
                0.25,
                p256 * 11
            },
            { 1, 0 }
        },
        Transparency = {
            { 0, 0 },
            { 0.6, 0.25 },
            { 1, 1 }
        }
    })

    v390:Emit(1)
    p254:Animate(0.09, function() -- line: 2705
    end, false, function() -- line: 2705
        -- upvalues: v390 (copy)
        if v390.Parent then
            v390:Emit(1)
        end
    end)
    p254:Emitter(ShowcaseErupt2, {
        LightEmission = 0.15,
        LightInfluence = 0.8,
        Speed = 0.05,
        ZOffset = -0.8,
        Texture = FXSprites.Foam,
        Color = v1,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(0, 0),
        Lifetime = { 1.8, 2.4 },
        Rotation = { 0, 360 },
        RotSpeed = { -8, 8 },
        Size = {
            {
                0,
                p256 * 6
            },
            {
                0.35,
                p256 * 13
            },
            {
                1,
                p256 * 17
            }
        },
        Transparency = {
            { 0, 0.3 },
            { 0.3, 0.5 },
            { 1, 1 }
        }
    }):Emit(4)
    p254:WaterRing(p255, v1, p256 * 6, p256 * 48, 1.1, 0.25)
    p254:Animate(0.12, function() -- line: 2728
    end, false, function() -- line: 2728
        -- upvalues: p254 (copy), p255 (copy), p256 (copy), p257 (copy)
        p254:WaterRing(p255, p257, p256 * 4, p256 * 36, 1.2, 0.45)
    end)
end

function t1.BuildSecret(p259) -- line: 2737
    -- upvalues: t5 (copy), curve (copy)
    local v393 = p259:Current()

    v393.Spec = t5

    local S, Lat = v393.S, v393.Lat
    local v395 = Vector3.new(v393.Anchor.X, v393.Water - 0.3 * v393.H, v393.Anchor.Z)

    local function at(p260, p261) -- line: 2744
        -- upvalues: S (copy), Lat (copy), v395 (copy)
        return v395 + Lat * (p260 * S) + Vector3.new(0, 1, 0) * p261
    end

    local v396 = t5.Apex - t5.Launch
    local v397 = t5.LaunchReach + (t5.LaunchVx + t5.ApexVx) * v396 * 0.5
    local v398 = (t5.LaunchRise + t5.LaunchVy * v396 * 0.5) * S
    local v399 = v395 + Lat * (v397 * S) + Vector3.new(0, 1, 0) * v398
    local v400 = v399 + Lat * (t5.ApexVx * S * (t5.Hang - t5.Apex) * 0.5)
    local v402 = math.clamp(t5.YankSpeed * S, t5.YankMin, t5.YankMax)
    local v403 = v400 + Vector3.new(0, 1, 0) * (v402 * 0.5 * (t5.End - t5.Hang))

    v393.Space = "Mouth"
    v393.End = t5.End
    v393.Yank = v402

    local t45 = {
        T = 0,
        P = v393.Mouth0,
        V = v393.V0
    }
    local t46 = {
        T = t5.Turn,
        P = v395 + Lat * (t5.TurnReach * S) + Vector3.new(0, 0, 0),
        V = Lat * (t5.RunSpeed * S)
    }
    local t47 = {
        T = t5.Run,
        P = v395 + Lat * (t5.RunReach * S) + Vector3.new(0, 0, 0),
        V = Lat * (t5.RunSpeedEnd * S)
    }
    local Launch, LaunchReach = t5.Launch, t5.LaunchReach
    local v404 = t5.LaunchRise * S

    v393.Path = {
        t45,
        t46,
        t47,
        {
            T = Launch,
            P = v395 + Lat * (LaunchReach * S) + Vector3.new(0, 1, 0) * v404,
            V = Lat * (t5.LaunchVx * S) + Vector3.new(0, 1, 0) * (t5.LaunchVy * S)
        },
        {
            T = t5.Apex,
            P = v399,
            V = Lat * (t5.ApexVx * S)
        },
        {
            V = Vector3.new(0, 0, 0),
            T = t5.Hang,
            P = v400
        },
        {
            T = t5.End,
            P = v403,
            V = Vector3.new(0, 1, 0) * v402
        }
    }
    v393.RateKeys = curve({
        { 0, 1 },
        {
            t5.SlowIn,
            1
        },
        {
            t5.SlowFloor,
            t5.SlowRate
        },
        {
            t5.SlowRise,
            t5.SlowRate
        },
        {
            t5.SlowOut,
            1
        },
        {
            t5.End + 1,
            1
        }
    })
    v393.PitchKeys = curve({
        { 0, 90 },
        { 0.4, 12 },
        {
            t5.Run,
            6
        },
        {
            t5.Launch,
            50
        },
        {
            t5.Apex - 0.06,
            6
        },
        {
            t5.Apex + 0.1,
            -6
        },
        {
            t5.Hang,
            -8
        },
        {
            t5.Hang + 0.13,
            45
        },
        {
            t5.End - 0.06,
            90
        }
    })
    v393.BeatKeys = curve({
        { 0, 0 },
        { 0.4, 0.17 },
        {
            t5.Run,
            0.15
        },
        {
            t5.Launch,
            0.07
        },
        {
            t5.Apex,
            0.05
        },
        {
            t5.Hang,
            0.04
        },
        {
            t5.Hang + 0.1,
            0
        }
    })
    v393.SagKeys = curve({
        { 0, 0.4 },
        {
            t5.Run,
            0
        },
        {
            t5.Launch,
            0.3
        },
        {
            t5.Apex,
            3.2
        },
        {
            t5.Hang,
            2.6
        },
        {
            t5.Hang + 0.08,
            0
        },
        {
            t5.End,
            0
        }
    })
    v393.FaceSign = (Vector3.new(0, 1, 0)):Cross(Lat):Dot(v393.Toward) >= 0 and 1 or -1
    v393.Orient = p259.OrientSecret
    v393.Update = p259.UpdateSecret
    v393.ShotRows = p259.ShotsSecret
    v393.GradeRows = p259.GradeSecret
    v393.BeatList = p259.BeatsSecret
    p259:SolveHangFix(p259:FlankFrame(1.5707963267948966, 0, 0))
    v393.EruptAt = t5.Launch

    local v405

    for i = 0, 60 do
        local v406 = t5.Run + (t5.Apex - t5.Run) * i / 60

        v393.PoseTau = nil

        local v407 = p259:PoseAt(v406)
        local v408 = v407.Centre.Y < v393.Water

        if v405 and not v408 then
            v393.EruptAt = v406
            v393.EruptPoint = v407.Centre
            break
        end

        v405 = v408
    end

    v393.PoseTau = nil
    v393.Pose = nil
end

function t1.OrientSecret(p262, p263, _) -- line: 2831
    -- upvalues: t5 (copy), sampleCurve (copy)
    local v409 = p262:Current()
    local v411 = math.rad((sampleCurve(v409.PitchKeys, p263)))
    local v412 = p262:Heading(p263, v409.Lat, v409.S * 0.3)
    local v415 = math.atan2(v412:Dot((Vector3.new(0, 1, 0))), (v412:Dot(v409.Lat)))
    local v416 = t5.Turn - 0.12
    local v417 = t5.Turn + 0.04
    local v418

    if v417 <= v416 then
        v418 = if v416 <= p263 then 1 else 0
    else
        local v420 = math.clamp((p263 - v416) / (v417 - v416), 0, 1)

        v418 = v420 * v420 * v420 * (v420 * (v420 * 6 - 15) + 10)
    end

    local v421 = t5.Apex - 0.16
    local v422 = t5.Apex + 0.02
    local v423

    if v422 <= v421 then
        v423 = if v421 <= p263 then 1 else 0
    else
        local v425 = math.clamp((p263 - v421) / (v422 - v421), 0, 1)

        v423 = v425 * v425 * v425 * (v425 * (v425 * 6 - 15) + 10)
    end

    local v426 = v418 * (1 - v423)
    local v427 = v411 + (v415 - v411) * v426
    local v428 = t5.FaceTurn * v409.FaceSign
    local v429 = t5.Apex - 0.25
    local v430 = t5.Apex + 0.05
    local v431

    if v430 <= v429 then
        v431 = if v429 <= p263 then 1 else 0
    else
        local v433 = math.clamp((p263 - v429) / (v430 - v429), 0, 1)

        v431 = v433 * v433 * v433 * (v433 * (v433 * 6 - 15) + 10)
    end

    local v434 = v428 * v431
    local Hang = t5.Hang
    local v435 = t5.Hang + 0.16
    local v436

    if v435 <= Hang then
        v436 = if Hang <= p263 then 1 else 0
    else
        local v438 = math.clamp((p263 - Hang) / (v435 - Hang), 0, 1)

        v436 = v438 * v438 * v438 * (v438 * (v438 * 6 - 15) + 10)
    end

    local v439 = v434 * (1 - v436)
    local v440 = sampleCurve(v409.BeatKeys, p263)
    local TailBeatHz = t5.TailBeatHz
    local v441 = if v440 <= 1E-04 then CFrame.identity else CFrame.Angles(0, v440 * math.sin(p263 * TailBeatHz * 3.141592653589793 * 2), 0)

    return p262:FlankFrame(v427, v439, 0) * v441
end

function t1.ShotsSecret(p265) -- line: 2845
    -- upvalues: t5 (copy)
    local v443 = p265:Current()
    local v444 = p265:WallAt(t5.Apex)
    local v445 = p265:WallAt(t5.Hang)
    local WallEnd = v443.WallEnd

    return {
        {
            at = 0,
            yaw = 0,
            elev = 8,
            k = 1.5,
            fov = 64,
            roll = 0,
            leadLat = 0,
            leadUp = 0
        },
        {
            yaw = 24,
            elev = 5,
            k = 1.2,
            fov = 60,
            leadLat = 0.3,
            at = p265:WallAt(t5.Turn)
        },
        {
            yaw = 32,
            elev = 4,
            k = 1.1,
            fov = 60,
            leadLat = 0.3,
            at = p265:WallAt(t5.Run)
        },
        {
            yaw = 26,
            elev = -3,
            k = 1.15,
            fov = 64,
            leadLat = 0.1,
            leadUp = 0.05,
            at = p265:WallAt(t5.Launch)
        },
        {
            yaw = 14,
            elev = -9,
            k = 1.1,
            fov = 60,
            roll = 0,
            leadLat = 0,
            leadUp = 0.1,
            at = v444 - 0.25
        },
        {
            yaw = 36,
            elev = -5,
            k = 1,
            fov = 54,
            roll = 3,
            leadUp = 0.12,
            at = v444 + 0.9
        },
        {
            yaw = 42,
            elev = -2,
            k = 1.02,
            fov = 55,
            roll = 2,
            leadUp = 0.1,
            at = v445
        },
        {
            yaw = 30,
            elev = 8,
            k = 1.35,
            fov = 66,
            roll = 0,
            leadUp = 0,
            at = WallEnd
        }
    }
end

function t1.GradeSecret(p266) -- line: 2868
    -- upvalues: t5 (copy)
    local v446 = p266:WallAt(t5.Apex)
    local v447 = p266:WallAt(t5.Hang)
    local WallEnd = p266:Current().WallEnd

    return {
        {
            at = 0,
            b = 0,
            c = 0,
            s = 0,
            tint = 0,
            vig = 0,
            dof = 0
        },
        {
            at = 0.4,
            c = 0.05,
            s = 0.1,
            tint = 0.12
        },
        {
            b = 0,
            c = 0.06,
            s = 0.1,
            vig = 0,
            at = v446 - 0.3
        },
        {
            b = -0.05,
            c = 0.12,
            s = 0.06,
            tint = 0.2,
            vig = 0.3,
            dof = 0.3,
            at = v446 + 0.15
        },
        {
            b = -0.04,
            c = 0.1,
            vig = 0.24,
            dof = 0.26,
            at = v447
        },
        {
            b = 0,
            c = 0,
            s = 0,
            tint = 0,
            vig = 0,
            dof = 0,
            at = WallEnd - 0.1
        }
    }
end

function t1.BeatsSecret(p267) -- line: 2883
    -- upvalues: t5 (copy)
    local v448 = p267:Current()

    return {
        {
            T = 0,
            Name = "SecretOpen"
        },
        {
            Name = "SecretRun",
            T = t5.Turn - 0.1
        },
        {
            Name = "SecretErupt",
            T = v448.EruptAt
        },
        {
            Name = "SecretApex",
            T = t5.Apex - 0.05
        },
        {
            Name = "SecretRewind",
            W = p267:WallAt(t5.Hang) - 1.05
        },
        {
            Name = "SecretYank",
            T = t5.Hang
        }
    }
end

function t1.SecretOpen(p268) -- line: 2896
    -- upvalues: v1 (copy)
    local v449 = p268:Current()

    p268:DressFish(0.45)
    p268:PlaySound("SwishReverse", 0.4, 1.25)

    local V = v449.V
    local ShowcaseWake, ShowcaseWake2 = p268:Host(CFrame.lookAt(v449.Anchor, v449.Anchor + v449.Lat), "ShowcaseWake")

    v449.WakeHost = ShowcaseWake

    local ShowcaseWakeTail = p268:Host(CFrame.lookAt(v449.Anchor, v449.Anchor + v449.Lat), "ShowcaseWakeTail")

    v449.WakeTail = ShowcaseWakeTail

    local Unit = (-v449.Lat + Vector3.new(0, 1.25, 0)).Unit
    local ShowcaseWakeTailPosition = ShowcaseWakeTail.Position
    local Unit2 = Unit.Unit
    local v450 = Unit2:Cross((Vector3.new(0, 1, 0)))

    if v450.Magnitude < 0.01 then
        v450 = Vector3.new(1, 0, 0)
    end

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = ShowcaseWakeTail
    Attachment.WorldCFrame = CFrame.fromMatrix(ShowcaseWakeTailPosition, v450.Unit, Unit2)

    local ShowcaseWakePosition = ShowcaseWake.Position
    local Unit3 = (v449.Lat * 0.4 + v449.Toward + Vector3.new(0, 0.9, 0)).Unit.Unit
    local v451 = Unit3:Cross((Vector3.new(0, 1, 0)))

    if v451.Magnitude < 0.01 then
        v451 = Vector3.new(1, 0, 0)
    end

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Parent = ShowcaseWake
    Attachment2.WorldCFrame = CFrame.fromMatrix(ShowcaseWakePosition, v451.Unit, Unit3)

    local ShowcaseWakePosition2 = ShowcaseWake.Position
    local Unit4 = (v449.Lat * 0.4 - v449.Toward + Vector3.new(0, 0.9, 0)).Unit.Unit
    local v452 = Unit4:Cross((Vector3.new(0, 1, 0)))

    if v452.Magnitude < 0.01 then
        v452 = Vector3.new(1, 0, 0)
    end

    local Attachment3 = Instance.new("Attachment")

    Attachment3.Parent = ShowcaseWake
    Attachment3.WorldCFrame = CFrame.fromMatrix(ShowcaseWakePosition2, v452.Unit, Unit4)

    local function bow(p269) -- line: 2917
        -- upvalues: p268 (copy), V (copy), v1 (copy)
        return p268:Emitter(p269, {
            Texture = "rbxasset://textures/particles/smoke_main.dds",
            LightEmission = 0.2,
            Drag = 1.2,
            Color = v1,
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(14, 20),
            Lifetime = { 0.35, 0.6 },
            Speed = {
                14 * V,
                26 * V
            },
            Acceleration = Vector3.new(0, -60 * V, 0),
            Rotation = { 0, 360 },
            RotSpeed = { -70, 70 },
            Size = {
                {
                    0,
                    2.4 * V
                },
                {
                    0.5,
                    6 * V
                },
                {
                    1,
                    3.5 * V
                }
            },
            Transparency = {
                { 0, 0.15 },
                { 0.6, 0.45 },
                { 1, 1 }
            }
        })
    end

    v449.Wake = {
        p268:Emitter(Attachment, {
            Texture = "rbxassetid://77024587778878",
            LightEmission = 0.5,
            Color = v1,
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(20, 30),
            Lifetime = { 0.5, 0.9 },
            Speed = {
                20 * V,
                38 * V
            },
            Acceleration = Vector3.new(0, -80 * V, 0),
            Rotation = { 0, 360 },
            RotSpeed = { -200, 200 },
            Size = {
                {
                    0,
                    1.5 * V
                },
                {
                    1,
                    0.35 * V
                }
            },
            Transparency = {
                { 0, 0.05 },
                { 1, 1 }
            }
        }),
        p268:Emitter(Attachment, {
            Texture = "rbxasset://textures/particles/smoke_main.dds",
            LightEmission = 0.2,
            Drag = 1,
            Color = v1,
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(24, 32),
            Lifetime = { 0.45, 0.8 },
            Speed = {
                12 * V,
                24 * V
            },
            Acceleration = Vector3.new(0, -40 * V, 0),
            Rotation = { 0, 360 },
            RotSpeed = { -60, 60 },
            Size = {
                {
                    0,
                    3.5 * V
                },
                {
                    1,
                    10 * V
                }
            },
            Transparency = {
                { 0, 0.25 },
                { 1, 1 }
            }
        }),
        bow(Attachment2),
        bow(Attachment3),
        p268:Emitter(ShowcaseWake2, {
            Texture = "rbxasset://textures/particles/smoke_main.dds",
            LightEmission = 0.15,
            Speed = 0.05,
            ZOffset = -0.8,
            Color = v1,
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(0, 0),
            Lifetime = { 1.3, 1.8 },
            Rotation = { 0, 360 },
            RotSpeed = { -10, 10 },
            Size = {
                {
                    0,
                    5 * V
                },
                {
                    0.4,
                    12 * V
                },
                {
                    1,
                    16 * V
                }
            },
            Transparency = {
                { 0, 0.2 },
                { 0.4, 0.4 },
                { 1, 1 }
            }
        })
    }
end

function t1.SecretRun(p270) -- line: 2984
    local v457 = p270:Current()

    for _, v458 in ipairs(v457.Wake or {}) do
        v458.Rate = v458.Orientation == Enum.ParticleOrientation.VelocityPerpendicular and 40 or 80
    end

    v457.ReelZing = p270:PlaySound("Reel", 0.45, 1.7, true)
    p270:PlaySound("WindWoosh", 0.35, 1.2)
end

function t1.SecretErupt(p271) -- line: 2993
    -- upvalues: v1 (copy)
    local v459 = p271:Current()
    local v460 = v459.EruptPoint or v459.Pose.Centre

    for _, v461 in ipairs(v459.Wake or {}) do
        v461.Rate = 0
    end

    p271:FadeSound(v459.ReelZing, 0.25)
    p271:Eruption(v460, math.clamp(v459.V * 0.9, 0.6, 3.2), v459.Tint)
    p271:ScreenFlash(v1, 0.55, 0.25)
    p271:Shake(0.9)
    p271:FovKick(7)

    if v459.Trail then
        v459.Trail.Enabled = true
    end

    if v459.Drip then
        v459.Drip.Rate = 60
        v459.Drip:Emit(20)
    end

    if v459.Glints then
        v459.Glints.Rate = 16
    end

    p271:PlaySound("WaterPop")
    p271:PlaySound("CastImpact", 0.9, 0.85)
    p271:PlaySound("Magical_Pop", 0.8)
end

function t1.SecretApex(p272) -- line: 3019
    -- upvalues: v1 (copy), v3 (copy)
    local v463 = p272:Current()
    local V = v463.V
    local ShowcaseApex = p272:Host(CFrame.new(v463.Pose.Centre), "ShowcaseApex")

    ShowcaseApex.Size = Vector3.new(1, 1, 1) * math.clamp(v463.R * 1.2, 2, 80)
    p272:Emitter(ShowcaseApex, {
        Texture = "rbxassetid://77024587778878",
        LightEmission = 1,
        Color = v1,
        SpreadAngle = Vector2.new(180, 180),
        Lifetime = { 1.4, 2 },
        Speed = {
            3 * V,
            11 * V
        },
        Acceleration = Vector3.new(0, -26 * V, 0),
        Rotation = { 0, 360 },
        RotSpeed = { -120, 120 },
        Size = {
            {
                0,
                0.55 * V
            },
            {
                1,
                0.2 * V
            }
        },
        Transparency = {
            { 0, 0.05 },
            { 0.8, 0.3 },
            { 1, 1 }
        },
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    }):Emit((math.floor(math.sqrt(V) * 46)))

    local v468 = math.clamp(v463.R, 4, 60)

    p272:Emitter(v463.FishAttachment, {
        Texture = "rbxassetid://5076152048",
        LockedToPart = true,
        Speed = 0,
        Lifetime = 2.2,
        Color = v463.Tint:Lerp(v3, 0.35),
        ZOffset = -v468,
        Size = {
            { 0, 0 },
            {
                0.1,
                v468 * 2.6
            },
            {
                1,
                v468 * 2.2
            }
        },
        Transparency = {
            { 0, 1 },
            { 0.1, 0.55 },
            { 0.7, 0.7 },
            { 1, 1 }
        }
    }):Emit(1)
    p272:Emitter(v463.FishAttachment, {
        Texture = "rbxassetid://6967022163",
        LockedToPart = true,
        Speed = 0,
        Lifetime = 1.6,
        Color = {
            v3,
            v463.Tint
        },
        Rotation = { 0, 360 },
        RotSpeed = { -12, 12 },
        ZOffset = -v468 * 0.9,
        Size = {
            { 0, 0 },
            {
                0.12,
                v468 * 2.4
            },
            {
                1,
                v468 * 1.9
            }
        },
        Transparency = {
            { 0, 0.35 },
            { 0.4, 0.6 },
            { 1, 1 }
        }
    }):Emit(1)

    if v463.Glints then
        v463.Glints:Emit(18)
    end

    p272:FlashRim(0.5, 0.6)
    p272:ScreenFlash(v3, 0.72, 0.18)
    v463.Drone = p272:PlaySound("Wind", 0, 0.38, true)
    p272:PlaySound("CatchSecret", 0.9)
    p272:PlaySound("Twinkle", 0.6)
    p272:ShowSecretStamp()
end

function t1.SecretRewind(p273) -- line: 3077
    p273:PlaySound("SwishReverse", 0.65)
end

function t1.SecretYank(p274) -- line: 3081
    local v469 = p274:Current()

    p274:Twang()
    p274:HideStamp()
    p274:Shake(0.6)
    p274:FovKick(9)
    p274:FlashRim(0.35)

    if v469.Drip then
        v469.Drip:Emit(40)
        v469.Drip.Rate = 50
    end

    if v469.Glints then
        v469.Glints.Rate = 0
    end

    p274:FadeSound(v469.Drone, 0.25)
    v469.Drone = nil
    p274:PlaySound("WindWoosh", 0.8)
    p274:PlaySound("WaterDrop", 0.8)
    p274:PlaySound("CastImpact", 0.45, 1.25)
end

function t1.UpdateSecret(p275, p276, _, p278) -- line: 3102
    -- upvalues: t5 (copy)
    local v470 = p275:Current()
    local WakeHost = v470.WakeHost

    if WakeHost and WakeHost.Parent and p276 < v470.EruptAt + 0.1 then
        local v472 = Vector3.new(p278.Mouth.X, v470.Water + 0.1, p278.Mouth.Z)

        WakeHost.CFrame = CFrame.lookAt(v472, v472 + v470.Lat)

        local WakeTail = v470.WakeTail

        if WakeTail and WakeTail.Parent then
            local v473 = p278.Centre * 2 - p278.Mouth
            local v475 = Vector3.new(v473.X, v470.Water + 0.1, v473.Z)

            WakeTail.CFrame = CFrame.lookAt(v475, v475 + v470.Lat)
        end
    end

    local Drone = v470.Drone

    if Drone and Drone.Parent then
        Drone.Volume = (1 - math.clamp((v470.Rate - t5.SlowRate) / (1 - t5.SlowRate), 0, 1)) * 0.45
    end
end

function t1.ShowSecretStamp(p279) -- line: 3123
    -- upvalues: v3 (copy)
    local v477 = p279:Current()

    v477.StampParts = {}
    v477.RoomTarget = 1

    local v478, v479, v480 = p279:StampWord("SECRET", UDim2.fromScale(0.62, 0.15), UDim2.fromScale(0.5, 0.11499999999999999), Vector2.new(0.5, 0))

    p279:Slam(v478, v479, v480, 2.4, -7)
    p279:StampGhosts(v478, {
        v3,
        v477.Tint
    }, 0.05, 0.28)
    p279:StampUnderline(UDim2.fromScale(0.5, 0.27), 0.34, 0.1)
    p279:StampName(UDim2.fromScale(0.6, 0.056), UDim2.fromScale(0.5, 0.28500000000000003), Vector2.new(0.5, 0), 0.16)
    p279:StageGlints(20, UDim2.fromScale(0.5, 0.19), 0.26, v477.Tint)
end

function t1.BuildExotic(p280) -- line: 3139
    -- upvalues: t6 (copy), hermite (copy), curve (copy)
    local v481 = p280:Current()

    v481.Spec = t6

    local S = v481.S
    local v482 = t6.R0 * S + 3
    local v483 = t6.R1 * S + 2
    local v484 = t6.R2 * S
    local Toward, Lat = v481.Toward, v481.Lat
    local v485 = v481.Anchor - Toward * v482
    local v486 = v481.Water - 0.3 * v481.H * 0.8
    local v487 = v481.Water + t6.Top * S + 8
    local Circle, Ascent = t6.Circle, t6.Ascent
    local v488 = Circle + Ascent
    local v489 = v488 + t6.Hover
    local v490 = v489 + t6.Yank
    local v491 = 6.283185307179586 * t6.CircleLaps
    local v492 = 3 - t6.CircleKappa
    local v493 = t6.CircleKappa - 2
    local v494 = v491 * t6.CircleKappa / Circle
    local TopOmega = t6.TopOmega
    local v495 = TopOmega * t6.Settle * 0.5
    local v497 = math.ceil((v491 + v494 * Ascent * 0.4 + v495) / 6.283185307179586) * 3.141592653589793 * 2 - v491 - v495
    local v499 = math.clamp(t6.YankSpeed * S, t6.YankMin, t6.YankMax)
    local Y = v481.Mouth0.Y
    local V0 = v481.V0
    local v500 = t6.Bob * S

    local function dir(p281) -- line: 3172
        -- upvalues: Toward (copy), Lat (copy)
        return Toward * math.cos(p281) + Lat * math.sin(p281)
    end

    local function position(p282) -- line: 3176
        -- upvalues: v482 (copy), v483 (copy), v484 (copy), Toward (copy), Lat (copy), v485 (copy), v486 (copy), v487 (copy), Circle (copy), Ascent (copy), v488 (copy), v489 (copy), v491 (copy), v492 (copy), v493 (copy), v494 (copy), TopOmega (copy), v495 (copy), v497 (copy), v499 (copy), Y (copy), V0 (copy), v500 (copy), t6 (copy), hermite (copy)
        local v501, v502, v503

        if p282 <= Circle then
            local v504 = p282 / Circle

            v502 = v491 * (v492 * v504 * v504 + v493 * v504 * v504 * v504)

            local v505 = v483 - v482
            local v506 = math.clamp(v504, 0, 1)

            v503 = v482 + v505 * (v506 * v506 * v506 * (v506 * (v506 * 6 - 15) + 10))

            local v507 = v486 - Y
            local v509 = math.clamp(p282 / 0.3, 0, 1)

            v501 = Y + v507 * (v509 * v509 * v509 * (v509 * (v509 * 6 - 15) + 10))
        elseif p282 <= v488 then
            local v510 = (p282 - Circle) / Ascent

            v502 = hermite(v491, v494 * Ascent, v491 + v497, TopOmega * Ascent, 1, v510)
            v503 = hermite(v483, 0, v484, 0, 1, v510)

            local v511 = v487 - v486
            local v512 = math.clamp(v510, 0, 1)

            v501 = v486 + v511 * (v512 * v512 * (6 - v512 * 8 + v512 * 3 * v512))
        elseif p282 <= v489 then
            local v513 = p282 - v488
            local v515 = math.min(v513 / t6.Settle, 1)

            v502 = v491 + v497 + TopOmega * t6.Settle * (v515 - v515 * v515 * 0.5)
            v503 = v484
            v501 = v487 + v500 * (1 - math.cos(6.283185307179586 * v513 / t6.Hover)) * 0.5
        else
            local v517 = (p282 - v489) / t6.Yank

            v502 = v491 + v497 + v495
            v503 = v484
            v501 = v487 + hermite(0, 0, v499 * t6.Yank * 0.5, v499 * t6.Yank, 1, v517)
        end

        return Vector3.new(v485.X, v501, v485.Z) + (Toward * math.cos(v502) + Lat * math.sin(v502)) * v503 + V0 * (p282 * math.exp(-p282 / 0.1))
    end

    local t52 = {}
    local n6 = 0

    while n6 < v490 + 1E-06 do
        local v525 = (position(n6 + 0.002) - position((math.max(n6 - 0.002, 0)))) / (n6 + 0.002 - math.max(n6 - 0.002, 0))

        table.insert(t52, {
            T = n6,
            P = position(n6),
            V = v525
        })
        n6 += 0.04
    end

    if t52[#t52].T < v490 - 1E-04 then
        table.insert(t52, {
            T = v490,
            P = position(v490),
            V = Vector3.new(0, 1, 0) * v499
        })
    end

    t52[1] = {
        T = 0,
        P = position(0),
        V = t52[1].V
    }
    v481.Space = "Mouth"
    v481.End = v490
    v481.Yank = v499
    v481.Path = t52
    v481.Eye = v485
    v481.EyeRadius = v482 + v481.R * 0.3
    v481.Marks = {
        Circle = Circle,
        Settle = v488,
        Yank = v489,
        Strike = v488 + t6.StrikeLead
    }

    local Strike = v481.Marks.Strike

    v481.RateKeys = curve({
        { 0, 1 },
        {
            Strike - 0.02,
            1
        },
        {
            Strike + 0.06,
            t6.SlowRate
        },
        {
            Strike + 0.06 + t6.SlowSpan,
            t6.SlowRate
        },
        {
            Strike + 0.06 + t6.SlowSpan + 0.24,
            1
        },
        {
            v490 + 1,
            1
        }
    })
    v481.SagKeys = curve({
        { 0, 0.4 },
        {
            Circle * 0.5,
            0.1
        },
        { Circle, 0.2 },
        { v488, 1.8 },
        { v489, 1.6 },
        {
            v489 + 0.08,
            0
        },
        { v490, 0 }
    })
    v481.LookAnchor = Vector3.new(v485.X, v481.Water + 1, v485.Z)
    v481.LookRadius = v481.EyeRadius
    v481.GradeTint = Color3.fromRGB(196, 190, 255)
    v481.VignetteColor = Color3.fromRGB(10, 8, 30)
    v481.Orient = p280.OrientExotic
    v481.Update = p280.UpdateExotic
    v481.ShotRows = p280.ShotsExotic
    v481.GradeRows = p280.GradeExotic
    v481.BeatList = p280.BeatsExotic
    p280:SolveHangFix(p280:FlankFrame(1.5707963267948966, 0, 0))
end

function t1.OrientExotic(p283, p284, _) -- line: 3259
    -- upvalues: t6 (copy)
    local v527 = p283:Current()
    local Marks, Lat = v527.Marks, v527.Lat
    local v528 = v527.S * 0.6
    local v529 = Marks.Settle - 0.45
    local Settle = Marks.Settle
    local v530

    if Settle <= v529 then
        v530 = if v529 <= p284 then 1 else 0
    else
        local v532 = math.clamp((p284 - v529) / (Settle - v529), 0, 1)

        v530 = v532 * v532 * v532 * (v532 * (v532 * 6 - 15) + 10)
    end

    local v533 = p283:Heading(p284, Lat, v528, v530 * 6)
    local v534

    if p284 < Marks.Settle + 0.12 then
        local v535 = Marks.Circle - 0.1
        local v536 = Marks.Circle + 0.3
        local v537

        if v536 <= v535 then
            v537 = if v535 <= p284 then 1 else 0
        else
            local v539 = math.clamp((p284 - v535) / (v536 - v535), 0, 1)

            v537 = v539 * v539 * v539 * (v539 * (v539 * 6 - 15) + 10)
        end

        local v540 = 1 - v537
        local v541 = v533 * Vector3.new(1, 0, 1)
        local Unit = (((if v541.Magnitude < 1E-04 then nil else v541.Unit) or v527.Lat) * math.cos(t6.NoseUp) + Vector3.new(0, 1, 0) * math.sin(t6.NoseUp)).Unit
        local v544 = Unit:Lerp(v533, 1 - v540)
        local v545 = -t6.Bank * (v540 * 0.6 + 0.4)

        if not (v544.Magnitude > 0.001) then
            v544 = Unit
        end

        local v546 = p283:TravelFrame(v544, v545)
        local v547 = p283:FlankFrame(1.5707963267948966, 0, 0)
        local v549 = math.clamp((p284 - 0) / 0.55, 0, 1)

        v534 = v547:Lerp(v546, v549 * v549 * v549 * (v549 * (v549 * 6 - 15) + 10))
    end

    local v550 = p284 - Marks.Settle
    local v552 = math.sin(v550 * 1.9) * 0.13962634015954636
    local Settle2 = Marks.Settle
    local v553 = Marks.Settle + 0.3
    local v554

    if v553 <= Settle2 then
        v554 = if Settle2 <= p284 then 1 else 0
    else
        local v556 = math.clamp((p284 - Settle2) / (v553 - Settle2), 0, 1)

        v554 = v556 * v556 * v556 * (v556 * (v556 * 6 - 15) + 10)
    end

    local v557 = v552 * v554
    local v559 = math.sin(v550 * 1.3) * 0.06981317007977318
    local v560 = 1.5707963267948966 - v559
    local Yank = Marks.Yank
    local v561 = v527.End - 0.06
    local v562

    if v561 <= Yank then
        v562 = if Yank <= p284 then 1 else 0
    else
        local v564 = math.clamp((p284 - Yank) / (v561 - Yank), 0, 1)

        v562 = v564 * v564 * v564 * (v564 * (v564 * 6 - 15) + 10)
    end

    local v565 = p283:FlankFrame(v559 + v560 * v562, v557, 0)

    if v534 then
        local v566 = Marks.Settle - 0.25
        local v567 = Marks.Settle + 0.12
        local v568

        if v567 <= v566 then
            v568 = if v566 <= p284 then 1 else 0
        else
            local v570 = math.clamp((p284 - v566) / (v567 - v566), 0, 1)

            v568 = v570 * v570 * v570 * (v570 * (v570 * 6 - 15) + 10)
        end

        v565 = v534:Lerp(v565, v568)
    end

    local v571 = Marks.Circle - 0.2
    local v572 = Marks.Circle + 0.3
    local v573

    if v572 <= v571 then
        v573 = if v571 <= p284 then 1 else 0
    else
        local v575 = math.clamp((p284 - v571) / (v572 - v571), 0, 1)

        v573 = v575 * v575 * v575 * (v575 * (v575 * 6 - 15) + 10)
    end

    local v576 = (1 - v573) * 0.14
    local Circle, Settle3 = Marks.Circle, Marks.Settle
    local v577

    if Settle3 <= Circle then
        v577 = if Circle <= p284 then 1 else 0
    else
        local v579 = math.clamp((p284 - Circle) / (Settle3 - Circle), 0, 1)

        v577 = v579 * v579 * v579 * (v579 * (v579 * 6 - 15) + 10)
    end

    local v580 = v577 * 0.05
    local Yank2 = Marks.Yank
    local v581 = Marks.Yank + 0.1
    local v582

    if v581 <= Yank2 then
        v582 = if Yank2 <= p284 then 1 else 0
    else
        local v584 = math.clamp((p284 - Yank2) / (v581 - Yank2), 0, 1)

        v582 = v584 * v584 * v584 * (v584 * (v584 * 6 - 15) + 10)
    end

    local v585 = v580 * (1 - v582)

    return v565 * (if v576 <= 1E-04 then CFrame.identity else CFrame.Angles(0, v576 * math.sin(p284 * 3.1 * 3.141592653589793 * 2), 0)) * (if v585 <= 1E-04 then CFrame.identity else CFrame.Angles(0, v585 * math.sin(p284 * 1.6 * 3.141592653589793 * 2), 0))
end

function t1.ShotsExotic(p286) -- line: 3297
    local v591 = p286:Current()
    local Marks = v591.Marks
    local v592 = p286:WallAt(Marks.Strike)

    return {
        {
            at = 0,
            yaw = 0,
            elev = 10,
            k = 1.5,
            fov = 66,
            roll = 0,
            look = 0.4
        },
        {
            yaw = -12,
            elev = 40,
            k = 1.15,
            fov = 66,
            look = 0,
            at = p286:WallAt(0.5)
        },
        {
            yaw = -48,
            elev = 52,
            k = 1.05,
            look = 0,
            at = p286:WallAt(Marks.Circle)
        },
        {
            yaw = -34,
            elev = 24,
            k = 1.25,
            fov = 62,
            look = 0.85,
            at = p286:WallAt(Marks.Circle + 0.35)
        },
        {
            yaw = 4,
            elev = -13,
            k = 1.1,
            fov = 46,
            look = 1,
            at = p286:WallAt(Marks.Settle)
        },
        {
            yaw = 58,
            elev = -6,
            k = 0.95,
            fov = 50,
            roll = -3,
            at = v592 + 1.3
        },
        {
            yaw = 66,
            elev = -2,
            k = 1,
            fov = 54,
            roll = -1,
            at = p286:WallAt(Marks.Yank)
        },
        {
            yaw = 48,
            elev = 8,
            k = 1.35,
            fov = 66,
            roll = 0,
            at = v591.WallEnd
        }
    }
end

function t1.GradeExotic(p287) -- line: 3316
    local v593 = p287:Current()
    local Marks = v593.Marks
    local v594 = p287:WallAt(Marks.Strike)

    return {
        {
            at = 0,
            b = 0,
            c = 0,
            s = 0,
            tint = 0,
            vig = 0,
            dof = 0
        },
        {
            at = 0.9,
            b = -0.12,
            c = 0.12,
            s = -0.35,
            tint = 0.55,
            vig = 0.35
        },
        {
            b = -0.14,
            c = 0.14,
            s = -0.3,
            tint = 0.6,
            vig = 0.4,
            dof = 0,
            at = p287:WallAt(Marks.Settle)
        },
        {
            b = -0.08,
            c = 0.16,
            s = -0.15,
            tint = 0.5,
            vig = 0.32,
            dof = 0.3,
            at = v594 + 0.4
        },
        {
            b = -0.06,
            c = 0.12,
            s = -0.1,
            tint = 0.4,
            vig = 0.25,
            dof = 0.2,
            at = p287:WallAt(Marks.Yank)
        },
        {
            b = 0,
            c = 0,
            s = 0,
            tint = 0,
            vig = 0,
            dof = 0,
            at = v593.WallEnd - 0.05
        }
    }
end

function t1.BeatsExotic(p288) -- line: 3330
    local Marks = p288:Current().Marks
    local v595 = p288:WallAt(Marks.Strike)

    return {
        {
            T = 0,
            Name = "ExoticOpen"
        },
        {
            T = 0.45,
            Name = "ExoticOmen"
        },
        {
            T = 1.15,
            Name = "ExoticOmen"
        },
        {
            Name = "ExoticRiser",
            W = math.max(p288:WallAt(Marks.Circle) - 1.25, 0.05)
        },
        {
            Name = "ExoticBreakout",
            T = Marks.Circle
        },
        {
            Name = "ExoticCrackle",
            W = math.max(v595 - 0.4, 0)
        },
        {
            Name = "ExoticStrike",
            T = Marks.Strike
        },
        {
            Name = "ExoticArc",
            W = v595 + 0.75
        },
        {
            Name = "ExoticArc",
            W = v595 + 1.35
        },
        {
            Name = "ExoticCollapse",
            T = Marks.Yank
        }
    }
end

function t1.ExoticOpen(p289) -- line: 3348
    -- upvalues: v1 (copy), v2 (copy), v5 (copy)
    local v598 = p289:Current()
    local V, Eye, EyeRadius = v598.V, v598.Eye, v598.EyeRadius

    p289:DressFish(0.6)
    v598.StormWind = p289:PlaySound("Wind", 0, 0.75, true)
    v598.RainLoop = p289:PlaySound("Rain", 0, 0.9, true)

    local ShowcaseEye, ShowcaseEye2 = p289:Host(CFrame.new(Eye.X, v598.Water + 0.12, Eye.Z), "ShowcaseEye")

    ShowcaseEye.Size = Vector3.new(EyeRadius * 0.5, 0.2, EyeRadius * 0.5)
    v598.EyeShadow = p289:Emitter(ShowcaseEye2, {
        Texture = "rbxassetid://5076152048",
        LightEmission = 0,
        Speed = 0.05,
        Lifetime = 8,
        ZOffset = -1.2,
        Color = v2,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Size = {
            {
                0,
                EyeRadius * 0.2
            },
            {
                0.08,
                EyeRadius * 1.1
            },
            {
                1,
                EyeRadius * 1.2
            }
        },
        Transparency = {
            { 0, 1 },
            { 0.05, 0.35 },
            { 1, 0.4 }
        }
    })
    v598.EyeShadow:Emit(1)
    v598.EyeRings = p289:Emitter(ShowcaseEye2, {
        Texture = "rbxassetid://10176632695",
        LightEmission = 0.6,
        Speed = 0.05,
        Lifetime = 0.9,
        ZOffset = -1,
        Rate = 4,
        Color = v1,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Size = {
            {
                0,
                EyeRadius * 2.3
            },
            {
                1,
                EyeRadius * 0.5
            }
        },
        Transparency = {
            { 0, 1 },
            { 0.3, 0.55 },
            { 1, 1 }
        }
    })
    v598.EyeBubbles = p289:Emitter(ShowcaseEye, {
        Texture = "rbxassetid://77024587778878",
        LightEmission = 0.7,
        Acceleration = Vector3.new(0, 4, 0),
        Rate = 30,
        Color = v1,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(70, 70),
        Lifetime = { 0.5, 0.9 },
        Speed = {
            3 * V,
            7 * V
        },
        Size = {
            {
                0,
                0.3 * V
            },
            {
                0.5,
                0.8 * V
            },
            {
                1,
                0.1 * V
            }
        },
        Transparency = {
            { 0, 0.3 },
            { 1, 1 }
        },
        Shape = Enum.ParticleEmitterShape.Disc,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    })
    v598.ArmSpawn = 0
    v598.Arms = {}
    v598.Strands = {}
    p289:BuildVortex()

    local v601 = v598.Water + v598.S * 2.4 + 70
    local ShowcaseStorm = p289:Host(CFrame.new(Eye.X, v601, Eye.Z), "ShowcaseStorm")

    ShowcaseStorm.Size = Vector3.new(v598.S * 12 + 300, 4, v598.S * 12 + 300)
    v598.Clouds = p289:Emitter(ShowcaseStorm, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0,
        Rate = 0,
        Color = v5,
        EmissionDirection = Enum.NormalId.Bottom,
        Lifetime = { 3.5, 5 },
        Speed = { 0.5, 2 },
        Rotation = { 0, 360 },
        RotSpeed = { -6, 6 },
        Size = {
            {
                0,
                40 + v598.S * 0.6
            },
            {
                1,
                70 + v598.S
            }
        },
        Transparency = {
            { 0, 1 },
            { 0.25, 0.35 },
            { 0.75, 0.4 },
            { 1, 1 }
        },
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    })
    v598.Clouds.Rate = 30
    v598.Clouds:Emit(40)

    local ShowcaseRain = p289:Host(CFrame.new(Eye.X, v598.Water + v598.S * 1.6 + 45, Eye.Z), "ShowcaseRain")

    ShowcaseRain.Size = Vector3.new(v598.S * 5 + 120, 2, v598.S * 5 + 120)
    v598.Rain = p289:Emitter(ShowcaseRain, {
        Texture = "rbxassetid://9873202830",
        LightEmission = 0.3,
        Lifetime = 0.6,
        Squash = 2,
        Rate = 0,
        Size = 1,
        Transparency = 0.45,
        Color = Color3.fromRGB(200, 208, 255),
        Orientation = Enum.ParticleOrientation.FacingCameraWorldUp,
        EmissionDirection = Enum.NormalId.Bottom,
        Speed = { 380, 440 },
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    })
end

function t1.ExoticOmen(p290) -- line: 3449
    local v606 = p290:Current()

    p290:GradeFlash(0.18, 0.28)

    if v606.Rain then
        v606.Rain.Rate = math.min(v606.Rain.Rate + 260, 520)
    end

    p290:PlaySound("Thunder", 0.35, 0.7)
end

function t1.ExoticRiser(p291) -- line: 3458
    local v608 = p291:Current()

    p291:PlaySound("Growth", 0.7, (math.clamp(1.55 / math.max(p291:WallAt(v608.Marks.Circle) - v608.Clock, 0.3), 0.9, 2.5)))
end

function t1.ExoticBreakout(p292) -- line: 3465
    -- upvalues: v1 (copy), v3 (copy)
    local v611 = p292:Current()
    local Eye = v611.Eye

    p292:Eruption(Vector3.new(Eye.X, v611.Water, Eye.Z), math.clamp(v611.V * 1.1, 0.7, 3.6), v611.Tint, 0.5)
    p292:ScreenFlash(v611.Tint:Lerp(v3, 0.5), 0.6, 0.25)
    p292:Shake(1.1)
    p292:FovKick(6)

    if v611.Trail then
        v611.Trail.Enabled = true
    end

    if v611.Drip then
        v611.Drip.Rate = 55
    end

    if v611.Glints then
        v611.Glints.Rate = 10
    end

    v611.SpoutOn = true

    local v615 = math.clamp(v611.R * 0.55, 3, 40)
    local _, ShowcaseSpout = p292:Host(CFrame.new(Eye.X, v611.Water + 0.2, Eye.Z), "ShowcaseSpout")

    v611.SpoutBody = p292:Emitter(ShowcaseSpout, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.2,
        Rate = 50,
        Color = {
            v1,
            v1:Lerp(v611.Tint, 0.25)
        },
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(5, 5),
        Lifetime = { 0.5, 0.65 },
        Speed = { 20, 26 },
        Rotation = { 0, 360 },
        RotSpeed = { -120, 120 },
        Size = {
            {
                0,
                v615 * 0.8
            },
            { 0.5, v615 },
            {
                1,
                v615 * 0.7
            }
        },
        Transparency = {
            { 0, 0.35 },
            { 0.6, 0.5 },
            { 1, 1 }
        }
    })
    p292:PlaySound("Magic_Explosion", 0.8)
    p292:PlaySound("WaterPop")
    p292:PlaySound("Thunder", 0.5, 0.85)
end

function t1.ExoticCrackle(p293) -- line: 3505
    p293:PlaySound("Zap", 0.8, 1)
end

function t1.ExoticStrike(p294) -- line: 3509
    -- upvalues: v3 (copy), v6 (copy)
    local v616 = p294:Current()
    local Centre = v616.Pose.Centre

    p294:Bolt(Centre + Vector3.new(0, 1, 0) * (380 + v616.S * 2) - v616.Toward * (60 + v616.S) + v616.Lat * (40 + v616.S * 0.5), Centre + Vector3.new(0, 1, 0) * (v616.H * 0.3), math.clamp(1.4 * v616.V, 1.1, 4), 2)
    p294:ScreenFlash(v6, 0.45, 0.14)
    p294:GradeFlash(0.45, 0.35)
    p294:Shake(1.4)
    p294:FovKick(5)
    p294:FlashRim(0.6, 0.5)

    local V = v616.V
    local v620 = math.clamp(v616.R, 4, 60)

    p294:Emitter(v616.FishAttachment, {
        Texture = "rbxassetid://6967022163",
        LockedToPart = true,
        RealTime = true,
        Speed = 0,
        Lifetime = 0.4,
        Color = {
            v3,
            v616.Tint
        },
        Rotation = { 0, 360 },
        ZOffset = -v620 * 0.8,
        Size = {
            { 0, 0 },
            {
                0.12,
                v620 * 1.7
            },
            {
                1,
                v620 * 1.3
            }
        },
        Transparency = {
            { 0, 0.15 },
            { 0.5, 0.55 },
            { 1, 1 }
        }
    }):Emit(1)

    local v622 = p294:Emitter(v616.Primary, {
        Texture = "rbxassetid://8068783649",
        Drag = 2.5,
        Color = {
            v3,
            v616.Tint
        },
        SpreadAngle = Vector2.new(180, 180),
        Lifetime = { 0.5, 1 },
        Speed = {
            10 * V,
            26 * V
        },
        Acceleration = Vector3.new(0, -30 * V, 0),
        Rotation = { 0, 360 },
        RotSpeed = { -500, 500 },
        Size = {
            {
                0,
                0.7 * V
            },
            { 1, 0 }
        },
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
    })

    v622:Emit((math.floor(math.sqrt(V) * 40)))
    table.insert(v616.Junk, v622)
    v616.Crawl = p294:Emitter(v616.Primary, {
        Texture = "rbxassetid://16664675233",
        LockedToPart = true,
        Speed = 0,
        Rate = 34,
        ZOffset = 0.5,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4,
        FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
        Color = {
            v3,
            v616.Tint
        },
        Lifetime = { 0.2, 0.35 },
        Rotation = { 0, 360 },
        Size = {
            {
                0,
                0.3 * v616.S * 0.35
            },
            {
                1,
                0.45 * v616.S * 0.35
            }
        },
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
    })
    table.insert(v616.Junk, v616.Crawl)
    v616.Drone = p294:PlaySound("Wind", 0, 0.34, true)
    p294:PlaySound("Thunder", 1, 1.05)
    p294:PlaySound("Bell", 0.5, 0.9)
    p294:ShowExoticStamp()
end

function t1.ExoticArc(p295) -- line: 3573
    local v624 = p295:Current()

    if v624.Pose then
        local Centre = v624.Pose.Centre
        local Unit = Vector3.new(math.random() * 2 - 1, math.random() * 0.6 + 0.2, math.random() * 2 - 1).Unit

        p295:Bolt(Centre + Unit * v624.R * 0.4, Centre + Unit * (v624.R * 1.6 + 8), math.clamp(0.4 * v624.V, 0.3, 1.4), 1)
        p295:GradeFlash(0.12, 0.2)
        p295:PlaySound("Zap", 0.35, 1.4)
        p295:KickStamp()
    end
end

function t1.ExoticCollapse(p296) -- line: 3586
    -- upvalues: Debris (copy), v1 (copy)
    local v631 = p296:Current()
    local Eye = v631.Eye

    p296:Twang()
    p296:HideStamp()
    v631.SpoutOn = false
    v631.VortexOff = true

    for _, v632 in ipairs({
            v631.EyeRings,
            v631.EyeBubbles,
            v631.Clouds,
            v631.Rain,
            v631.Crawl,
            v631.SpoutBody
        }) do
        if v632 and v632.Parent then
            v632.Rate = 0
        end
    end

    if v631.EyeShadow and v631.EyeShadow.Parent then
        v631.EyeShadow:Clear()
    end

    local V = v631.V
    local Centre = v631.Pose.Centre
    local ShowcaseCurtain = p296:Host(CFrame.new((Vector3.new(Eye.X, (Centre.Y + v631.Water) * 0.5, Eye.Z))), "ShowcaseCurtain")

    ShowcaseCurtain.Size = Vector3.new(v631.R * 1.4, math.max(Centre.Y - v631.Water, 2), v631.R * 1.4)
    p296:Emitter(ShowcaseCurtain, {
        Texture = "rbxassetid://77024587778878",
        LightEmission = 1,
        Color = v1,
        EmissionDirection = Enum.NormalId.Bottom,
        SpreadAngle = Vector2.new(25, 25),
        Lifetime = { 0.6, 1 },
        Speed = {
            8 * V,
            18 * V
        },
        Acceleration = Vector3.new(0, -90 * V, 0),
        Rotation = { 0, 360 },
        Size = {
            {
                0,
                0.6 * V
            },
            {
                1,
                0.15 * V
            }
        },
        Transparency = {
            { 0, 0.1 },
            { 1, 1 }
        },
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    }):Emit((math.floor(math.sqrt(V) * 90)))

    local v641 = Vector3.new(Eye.X, v631.Water, Eye.Z)

    p296:WaterRing(v641, v1, v631.S * 0.6, v631.S * 6 + 40, 1.4, 0.3)
    p296:Animate(0.1, function() -- line: 3623
    end, false, function() -- line: 3623
        -- upvalues: p296 (copy), v631 (copy), v641 (copy)
        p296:WaterRing(v641, v631.Tint, v631.S * 0.5, v631.S * 4.5 + 30, 1.3, 0.5)
    end)
    Debris:AddItem(ShowcaseCurtain, 3)
    p296:Shake(0.7)
    p296:FovKick(9)
    p296:FadeSound(v631.Drone, 0.25)
    v631.Drone = nil
    p296:FadeSound(v631.StormWind, 0.8)
    p296:FadeSound(v631.RainLoop, 0.8)
    p296:PlaySound("WaterDrop", 1)
    p296:PlaySound("WindWoosh", 0.8)
    p296:PlaySound("CastImpact", 0.6, 0.75)
end

function t1.SpawnArm(p297) -- line: 3641
    -- upvalues: Debris (copy), v1 (copy), sequence (copy)
    local v643 = p297:Current()
    local Eye, EyeRadius = v643.Eye, v643.EyeRadius
    local v644 = math.random() * 3.141592653589793 * 2
    local ShowcaseArm = p297:Host(CFrame.new(Eye), "ShowcaseArm")
    local v645 = EyeRadius * (0.08 + math.random() * 0.06)
    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(-v645 * 0.5, 0, 0)
    Attachment.Parent = ShowcaseArm

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(v645 * 0.5, 0, 0)
    Attachment2.Parent = ShowcaseArm

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.FaceCamera = false
    Trail.Color = ColorSequence.new(v1, v1:Lerp(v643.Tint, 0.35))
    Trail.LightEmission = 0.35
    Trail.LightInfluence = 0
    Trail.Lifetime = 0.55
    Trail.MinLength = 0
    Trail.Transparency = sequence({
        { 0, 0.3 },
        { 1, 1 }
    })
    Trail.WidthScale = sequence({
        { 0, 1 },
        { 1, 0.3 }
    })
    Trail.Enabled = false
    Trail.Parent = ShowcaseArm

    local v648 = 0.8 + math.random() * 0.25
    local v649 = 3.141592653589793 * (1.1 + math.random() * 0.4)
    local v650 = 1 - math.random() * 0.15

    local function place(p298) -- line: 3670
        -- upvalues: v643 (copy), Eye (copy), EyeRadius (copy), v644 (copy), ShowcaseArm (copy), v649 (copy), v650 (copy)
        local v651 = v644 + v649 * (p298 * p298 * 0.6 + p298 * 0.4)
        local v652 = EyeRadius * v650 * (1 - p298 * 0.88 * p298)
        local v654 = Vector3.new(Eye.X, v643.Water + 0.14, Eye.Z) + (v643.Toward * math.cos(v651) + v643.Lat * math.sin(v651)) * v652
        local v655 = v654 - Vector3.new(Eye.X, v654.Y, Eye.Z)
        local v656 = if v655.Magnitude > 0.001 then v655.Unit else v643.Lat

        ShowcaseArm.CFrame = CFrame.fromMatrix(v654, v656, (Vector3.new(0, 1, 0)))
    end

    place(0)
    Trail.Enabled = true
    p297:Animate(v648, function(p299) -- line: 3680
        -- upvalues: place (copy)
        place(p299)
    end, false, function() -- line: 3682
        -- upvalues: ShowcaseArm (copy), Trail (copy), Debris (copy)
        Trail.Enabled = false
        Debris:AddItem(ShowcaseArm, 0.7)
    end)
end

function t1.SpawnStrand(p300) -- line: 3690
    -- upvalues: Debris (copy), v1 (copy), v3 (copy), sequence (copy)
    local v657 = p300:Current()
    local Eye = v657.Eye
    local ShowcaseStrand = p300:Host(CFrame.new(Eye), "ShowcaseStrand")
    local v659 = math.max(v657.S * 0.07, 0.6)
    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, -v659 * 0.5, 0)
    Attachment.Parent = ShowcaseStrand

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, v659 * 0.5, 0)
    Attachment2.Parent = ShowcaseStrand

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.FaceCamera = true
    Trail.Color = ColorSequence.new(v1, v657.Tint:Lerp(v3, 0.3))
    Trail.LightEmission = 0.55
    Trail.LightInfluence = 0
    Trail.Lifetime = 0.35
    Trail.MinLength = 0
    Trail.Transparency = sequence({
        { 0, 0.3 },
        { 1, 1 }
    })
    Trail.Enabled = false
    Trail.Parent = ShowcaseStrand

    local v662 = math.random() * 3.141592653589793 * 2
    local v663 = 1.2 + math.random() * 0.5
    local v664 = 0.6 + math.random() * 0.35
    local v665 = 0.45 + math.random() * 0.15

    local function place(p301) -- line: 3717
        -- upvalues: v657 (copy), Eye (copy), ShowcaseStrand (copy), v662 (copy), v663 (copy), v664 (copy)
        local Pose = v657.Pose
        local v666 = if Pose then Pose.Centre.Y else v657.Water + v657.S
        local v668 = Vector3.new(Eye.X, v657.Water + 0.2, Eye.Z)
        local v669 = v657.Water + 0.2 + (v666 - v657.Water) * p301
        local v670 = v662 + v663 * 3.141592653589793 * 2 * p301
        local v671 = v657.R * v664 * (1.25 - p301 * 0.6)

        ShowcaseStrand.CFrame = CFrame.new(Vector3.new(v668.X, v669, v668.Z) + (v657.Toward * math.cos(v670) + v657.Lat * math.sin(v670)) * v671)
    end

    place(0)
    Trail.Enabled = true
    p300:Animate(v665, function(p302) -- line: 3728
        -- upvalues: place (copy)
        place(p302)
    end, false, function() -- line: 3730
        -- upvalues: ShowcaseStrand (copy), Trail (copy), Debris (copy)
        Trail.Enabled = false
        Debris:AddItem(ShowcaseStrand, 0.5)
    end)
end

local v672 = Color3.fromRGB(236, 250, 255)
local v673 = Color3.fromRGB(140, 205, 238)
local v674 = Color3.fromRGB(6, 20, 44)

local function vortexPart(p303, p304, p305) -- line: 3757
    local Part = Instance.new("Part")

    Part.Name = p303
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.SmoothPlastic
    Part.Color = p304
    Part.Size = Vector3.new(0.05, 0.05, 0.05)
    Part.Parent = p305

    return Part
end

function t1.BuildVortex(p306) -- line: 3772
    -- upvalues: Sea (copy), v672 (copy), v673 (copy), v674 (copy)
    local v675 = p306:Current()
    local EyeRadius = v675.EyeRadius
    local t63 = {
        Surface = Sea.SurfaceY(),
        Outer = EyeRadius * 1.1,
        Inner = EyeRadius * 0.3,
        Blocks = {},
        Parts = {},
        Frames = {},
        Depth = EyeRadius * 0.18
    }
    local Folder = v675.Folder
    local Part = Instance.new("Part")

    Part.Name = "ShowcaseVortexEye"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.SmoothPlastic
    Part.Color = v674
    Part.Size = Vector3.new(0.05, 0.05, 0.05)
    Part.Parent = Folder
    t63.Eye = Part
    t63.Eye.Shape = Enum.PartType.Cylinder
    t63.Eye.Transparency = 1

    for i = 1, 5 do
        for j = 1, 14 do
            local v676 = (j - 1) / 13
            local v677 = v672:Lerp(v673, v676 * 0.6)
            local Folder = v675.Folder
            local Part = Instance.new("Part")

            Part.Name = "ShowcaseFoam"
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.CastShadow = false
            Part.Material = Enum.Material.SmoothPlastic
            Part.Color = v677
            Part.Size = Vector3.new(0.05, 0.05, 0.05)
            Part.Parent = Folder
            table.insert(t63.Blocks, {
                Part = Part,
                U = v676,
                Arm = (i - 1) / 5 * 3.141592653589793 * 2 + (math.random() - 0.5) * 0.2,
                Size = EyeRadius * (0.1 - v676 * 0.05) * (0.85 + math.random() * 0.3),
                Jitter = (math.random() - 0.5) * 0.1,
                Phase = math.random() * 3.141592653589793 * 2
            })
            table.insert(t63.Parts, Part)
        end
    end

    v675.Vortex = t63
end

function t1.ClearVortex(_, p308) -- line: 3805
    local Vortex = p308.Vortex

    p308.Vortex = nil

    if Vortex then
        for _, v678 in ipairs(Vortex.Parts) do
            v678:Destroy()
        end

        Vortex.Eye:Destroy()
    end
end

function t1.StepVortex(p309, p310) -- line: 3817
    local v679 = p309:Current()
    local Vortex = v679.Vortex

    if not Vortex then
        return
    end

    local v681 = math.clamp((p310 - v679.Marks.Circle) / 0.22, 0, 1)

    if v681 >= 1 then
        p309:ClearVortex(v679)
    else
        local Eye, Toward, Lat = v679.Eye, v679.Toward, v679.Lat
        local Outer = Vortex.Outer
        local v683 = math.clamp(p310 / 0.45, 0, 1)
        local v684 = v683 * v683 * v683 * (v683 * (v683 * 6 - 15) + 10)
        local v685 = v681 * v681
        local v686 = p310 * 1.4 + p310 * 0.9 * p310
        local Frames = Vortex.Frames

        for v687, v688 in ipairs(Vortex.Blocks) do
            local U = v688.U
            local v689 = (Outer + (Vortex.Inner - Outer) * U ^ 0.8) * (v684 * 0.65 + 0.35) * (1 - v685)
            local v690 = v688.Arm + 2.6 * U + v686 * (1 + 1.6 * U) + v688.Jitter
            local v691 = v688.Size * v684 * (1 - v685)
            local v692 = Toward * math.cos(v690) + Lat * math.sin(v690)
            local Unit = (Lat * math.cos(v690) - Toward * math.sin(v690) - v692 * 0.45).Unit
            local v693 = U ^ 1.6 * Vortex.Depth + v685 * Vortex.Depth
            local v696 = 0.12 * v691 * math.sin(p310 * 5 + v688.Phase)
            local v698 = Vector3.new(Eye.X, Vortex.Surface + v691 * 0.1 - v693 + v696, Eye.Z) + v692 * v689
            local Part = v688.Part
            local v700 = math.max(v691 * 2.2, 0.05)

            if math.abs(Part.Size.Z - v700) > 0.01 then
                Part.Size = Vector3.new(math.max(v691 * 0.85, 0.05), math.max(v691 * 0.3, 0.05), v700)
            end

            Frames[v687] = CFrame.lookAt(v698, v698 + Unit) * CFrame.Angles(0, 0, math.sin(p310 * 3.3 + v688.Phase) * 0.12)
        end

        workspace:BulkMoveTo(Vortex.Parts, Frames, Enum.BulkMoveMode.FireCFrameChanged)

        local v708 = Vortex.Inner * 2.5 * v684 * (1 - v685)
        local Eye2 = Vortex.Eye

        if v708 > 0.1 then
            Eye2.Transparency = 0
            Eye2.Size = Vector3.new(0.2, v708, v708)
            Eye2.CFrame = CFrame.new(Eye.X, Vortex.Surface - Vortex.Depth - 0.4, Eye.Z) * CFrame.Angles(0, 0, 1.5707963267948966)
        elseif Eye2.Transparency < 1 then
            Eye2.Transparency = 1
        end
    end
end

function t1.UpdateExotic(p311, p312, p313, p314) -- line: 3871
    -- upvalues: t6 (copy)
    local v709 = p311:Current()
    local v710 = p313 * v709.Rate

    p311:StepVortex(p312)

    if not v709.VortexOff and p312 < v709.Marks.Settle + 0.2 then
        v709.ArmSpawn += v710

        while v709.ArmSpawn >= 0.14 do
            v709.ArmSpawn -= 0.14
            p311:SpawnArm()
        end
    end

    if v709.SpoutOn then
        v709.StrandSpawn = (v709.StrandSpawn or 0) + v710

        while v709.StrandSpawn >= 0.09 do
            v709.StrandSpawn -= 0.09
            p311:SpawnStrand()
        end

        local SpoutBody = v709.SpoutBody

        if SpoutBody and SpoutBody.Parent then
            local v712 = math.max(p314.Centre.Y - v709.Water, 4) / 0.58

            SpoutBody.Speed = NumberRange.new(v712 * 0.85, v712 * 1.1)
        end
    end

    for _, v713 in ipairs({
            {
                v709.StormWind,
                0.55
            },
            {
                v709.RainLoop,
                0.5
            }
        }) do
        local v714 = v713[1]

        if v714 and v714.Parent and not v709.VortexOff then
            local v715 = v713[2]
            local v717 = math.clamp(v709.Clock / 1.2, 0, 1)

            v714.Volume = v715 * (v717 * v717 * v717 * (v717 * (v717 * 6 - 15) + 10))
        end
    end

    local Drone = v709.Drone

    if Drone and Drone.Parent then
        Drone.Volume = (1 - math.clamp((v709.Rate - t6.SlowRate) / (1 - t6.SlowRate), 0, 1)) * 0.42
    end
end

function t1.ShowExoticStamp(p315) -- line: 3907
    -- upvalues: v3 (copy), v7 (copy)
    local v719 = p315:Current()

    v719.StampParts = {}
    v719.RoomTarget = 1

    local v720, v721, v722 = p315:StampWord(string.upper(v719.Tier), UDim2.fromScale(0.6, 0.15), UDim2.fromScale(0.5, 0.11499999999999999), Vector2.new(0.5, 0))

    p315:Slam(v720, v721, v722, 1.6, 4)
    p315:StampGhosts(v720, {
        v7,
        v719.Tint,
        v3
    }, 0.035, 0.22)
    p315:StampUnderline(UDim2.fromScale(0.5, 0.27), 0.3, 0.08)
    p315:StampName(UDim2.fromScale(0.6, 0.056), UDim2.fromScale(0.5, 0.28500000000000003), Vector2.new(0.5, 0), 0.14)
    p315:StageGlints(22, UDim2.fromScale(0.5, 0.19), 0.26, v719.Tint)
    p315:Jitter(v720, 0.5, 0.012)
end

function t1.Jitter(_, p317, p318, p319) -- line: 3921
    local Position = p317.Position
    local elapsed = os.clock()

    task.spawn(function() -- line: 3924
        -- upvalues: p317 (copy), p318 (copy), p319 (copy), Position (copy), elapsed (copy)
        while p317.Parent and os.clock() - elapsed < p318 do
            local v723 = 1 - (os.clock() - elapsed) / p318

            p317.Position = Position + UDim2.fromScale((math.random() * 2 - 1) * p319 * v723, (math.random() * 2 - 1) * p319 * v723)
            task.wait(0.03)
        end

        if p317.Parent then
            p317.Position = Position
        end
    end)
end

function t1.KickStamp(p320) -- line: 3936
    -- upvalues: TweenService (copy)
    local v724 = p320:Current()
    local StampScale = v724.StampScale

    if not StampScale or not StampScale.Parent or v724.StampHidden then
        return
    elseif v724.StampBreathe then
        v724.StampBreathe:Cancel()
        v724.StampBreathe = nil
    end

    StampScale.Scale = 1.08
    TweenService:Create(StampScale, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play()

    if v724.StampLabel then
        p320:Jitter(v724.StampLabel, 0.22, 0.008)
    end
end

function t1.BuildExclusive(p321) -- line: 3957
    -- upvalues: t7 (copy), hermite (copy), curve (copy)
    local v726 = p321:Current()

    v726.Spec = t7

    local S = v726.S
    local Blackout = t7.Blackout
    local v727 = Blackout + t7.Ascent
    local v728 = v727 + t7.Freeze
    local v729 = v728 + t7.Yank

    v726.Marks = {
        Blackout = Blackout,
        Top = v727,
        Unleash = v728
    }
    v726.End = v729
    v726.Space = "Centre"

    local v731 = math.clamp(t7.YankSpeed * S, t7.YankMin, t7.YankMax)

    v726.Yank = v731

    local v732 = p321:FlankFrame(1.5707963267948966, 0, 0) * v726.Basis
    local v734 = Vector3.new(v726.Anchor.X, v726.Water + 0.3, v726.Anchor.Z) - v732:VectorToWorldSpace(v726.B)
    local v735 = v726.Mouth0 - v726.M0:VectorToWorldSpace(v726.B)
    local v736 = Vector3.new(v726.Anchor.X, 0, v726.Anchor.Z)
    local v737 = v726.Water + t7.Top * S + 8 + v726.H * 0.5
    local V0 = v726.V0

    local function position(p322) -- line: 3981
        -- upvalues: S (copy), Blackout (copy), v727 (copy), v734 (copy), v735 (copy), v736 (copy), v737 (copy), V0 (copy), t7 (copy)
        if p322 <= Blackout then
            local v739 = math.clamp(p322 / 0.6, 0, 1)
            local v740 = v739 * v739 * v739 * (v739 * (v739 * 6 - 15) + 10)
            local v742 = math.sin(p322 * 2.4) * 0.012 * S
            local v744 = math.clamp((p322 - 0.3) / 0.5, 0, 1)
            local v745 = Vector3.new(0, 1, 0) * (v742 * (v744 * v744 * v744 * (v744 * (v744 * 6 - 15) + 10)))

            return v735:Lerp(v734, v740) + v745 + V0 * (p322 * math.exp(-p322 / 0.1))
        end

        if p322 <= v727 then
            local v748 = (p322 - Blackout) / t7.Ascent
            local v750 = math.sin(Blackout * 2.4) * 0.012 * S
            local v752 = math.clamp(v748 / 0.2, 0, 1)
            local v753 = Vector3.new(0, 1, 0) * (v750 * (1 - v752 * v752 * v752 * (v752 * (v752 * 6 - 15) + 10)))
            local v754 = Vector3.new(v734.X, 0, v734.Z)
            local v755 = math.clamp(v748, 0, 1)
            local v756 = v754:Lerp(v736, v755 * v755 * v755 * (v755 * (v755 * 6 - 15) + 10))
            local X2 = v756.X
            local Y = v734.Y
            local v757 = v737 - v734.Y
            local v758 = math.clamp(v748, 0, 1)

            return Vector3.new(X2, Y + v757 * (v758 * v758 * (6 - v758 * 8 + v758 * 3 * v758)), v756.Z) + v753
        end

        return (Vector3.new(v736.X, v737, v736.Z))
    end

    local t65 = {}
    local n7 = 0

    while n7 < v728 - 1E-06 do
        local v761 = math.max(n7 - 0.002, 0)

        table.insert(t65, {
            T = n7,
            P = position(n7),
            V = (position(n7 + 0.002) - position(v761)) / (n7 + 0.002 - v761)
        })
        n7 += 0.05
    end

    table.insert(t65, {
        V = Vector3.new(0, 0, 0),
        T = v728,
        P = position(v728)
    })
    v726.Path = t65
    v726.RateKeys = curve({
        { 0, 1 },
        {
            v727 - 0.12,
            1
        },
        {
            v727,
            t7.FreezeRate
        },
        {
            v727 + t7.FreezeSpan,
            t7.FreezeRate
        },
        {
            v728 + 0.04,
            1
        },
        {
            v729 + 1,
            1
        }
    })
    v726.PitchKeys = curve({
        { 0, 90 },
        {
            Blackout + 0.5,
            90
        },
        {
            v727 - 0.35,
            4
        },
        { v728, 4 },
        {
            v729 - 0.07,
            90
        }
    })
    v726.SagKeys = curve({
        { 0, 1 },
        { Blackout, 1.2 },
        {
            Blackout + 0.8,
            2.8
        },
        { v727, 2.6 },
        { v728, 2.4 },
        {
            v728 + 0.08,
            0
        },
        { v729, 0 }
    })
    v726.LookAnchor = Vector3.new(v726.Anchor.X, v726.Water + 1.5, v726.Anchor.Z)
    v726.LookRadius = v726.S * 0.6
    v726.GradeTint = Color3.fromRGB(214, 200, 255)
    v726.VignetteColor = Color3.new(0, 0, 0)
    v726.Orient = p321.OrientExclusive
    v726.Update = p321.UpdateExclusive
    v726.ShotRows = p321.ShotsExclusive
    v726.GradeRows = p321.GradeExclusive
    v726.BeatList = p321.BeatsExclusive
    p321:SolveHangFix(p321:FlankFrame(1.5707963267948966, 0, 0))

    local v763 = v726.Orient(p321, v728, (Vector3.new(0, 0, 0))) * v726.Basis
    local v764 = Vector3.new(v736.X, v737, v736.Z) + v763:VectorToWorldSpace(v726.B)
    local t68 = {}
    local v765 = v728

    while v765 < v729 + 1E-06 do
        local v766 = (v765 - v728) / t7.Yank
        local v767, v768 = hermite(0, 0, v731 * t7.Yank * 0.5, v731 * t7.Yank, 1, v766)

        table.insert(t68, {
            T = v765,
            P = v764 + Vector3.new(0, 1, 0) * v767,
            V = Vector3.new(0, 1, 0) * (v768 / t7.Yank)
        })
        v765 += 0.04
    end

    if t68[#t68].T < v729 - 1E-04 then
        table.insert(t68, {
            T = v729,
            P = v764 + Vector3.new(0, 1, 0) * (v731 * t7.Yank * 0.5),
            V = Vector3.new(0, 1, 0) * v731
        })
    end

    v726.MouthPath = t68
    v726.MouthFrom = v728
    v726.EmergeAt = Blackout + 0.3

    for i = 0, 40 do
        local v769 = Blackout + t7.Ascent * 0.5 * i / 40

        v726.PoseTau = nil

        if p321:PoseAt(v769).Centre.Y - v726.H * 0.3 > v726.Water then
            v726.EmergeAt = v769
            break
        end
    end

    v726.PoseTau = nil
    v726.Pose = nil
end

function t1.OrientExclusive(p323, p324, _) -- line: 4076
    -- upvalues: t7 (copy), sampleCurve (copy)
    local v770 = p323:Current()
    local Marks = v770.Marks
    local v772 = math.rad((sampleCurve(v770.PitchKeys, p324)))
    local v774 = math.clamp((p324 - (Marks.Blackout + 0.15)) / (t7.Ascent - 0.2), 0, 1)
    local v775 = 6.283185307179586 * (v774 * v774 * v774 * (v774 * (v774 * 6 - 15) + 10))
    local Blackout = Marks.Blackout
    local v776 = Marks.Blackout + 0.4
    local v777

    if v776 <= Blackout then
        v777 = if Blackout <= p324 then 1 else 0
    else
        local v779 = math.clamp((p324 - Blackout) / (v776 - Blackout), 0, 1)

        v777 = v779 * v779 * v779 * (v779 * (v779 * 6 - 15) + 10)
    end

    local v780 = v777 * 0.06
    local v781 = Marks.Top - 0.3
    local Top = Marks.Top
    local v782

    if Top <= v781 then
        v782 = if v781 <= p324 then 1 else 0
    else
        local v784 = math.clamp((p324 - v781) / (Top - v781), 0, 1)

        v782 = v784 * v784 * v784 * (v784 * (v784 * 6 - 15) + 10)
    end

    local v785 = v780 * (1 - v782)

    return p323:FlankFrame(v772, v775, 0) * (if v785 <= 1E-04 then CFrame.identity else CFrame.Angles(0, v785 * math.sin(p324 * 0.9 * 3.141592653589793 * 2), 0))
end

function t1.ShotsExclusive(p326) -- line: 4087
    local v789 = p326:Current()
    local Marks = v789.Marks
    local v790 = p326:WallAt(Marks.Blackout)
    local v791 = p326:WallAt(Marks.Top)
    local v792 = p326:WallAt(Marks.Unleash)

    return {
        {
            at = 0,
            yaw = 0,
            elev = 6,
            k = 1.6,
            fov = 60,
            roll = 0,
            look = 0.2
        },
        {
            at = 0.6,
            yaw = -6,
            elev = 3,
            k = 1.45,
            fov = 58,
            roll = 3,
            look = 0
        },
        {
            yaw = -14,
            elev = 3,
            k = 1.25,
            fov = 56,
            roll = 3,
            look = 0,
            at = v790 - 0.05
        },
        {
            yaw = -22,
            elev = 7,
            k = 1.45,
            fov = 64,
            roll = 0,
            look = 0.6,
            at = v790 + 0.35
        },
        {
            yaw = -120,
            elev = -16,
            k = 1,
            fov = 60,
            roll = -3,
            look = 1,
            at = v790 + 1.5
        },
        {
            yaw = -236,
            elev = 4,
            k = 1.05,
            fov = 52,
            roll = 0,
            at = v791
        },
        {
            yaw = -246,
            elev = -6,
            k = 0.9,
            fov = 48,
            roll = 6,
            at = v791 + 1.1
        },
        {
            yaw = -251,
            elev = -5,
            k = 0.92,
            fov = 50,
            roll = 5,
            at = v792
        },
        {
            yaw = -340,
            elev = 8,
            k = 1.35,
            fov = 64,
            roll = 0,
            at = v789.WallEnd
        }
    }
end

function t1.GradeExclusive(p327) -- line: 4111
    local v793 = p327:Current()
    local Marks = v793.Marks
    local v794 = p327:WallAt(Marks.Blackout)
    local v795 = p327:WallAt(Marks.Top)
    local v796 = p327:WallAt(Marks.Unleash)

    return {
        {
            at = 0,
            b = 0,
            c = 0,
            s = 0,
            tint = 0,
            vig = 0,
            dof = 0
        },
        {
            at = 0.5,
            b = -0.28,
            c = 0.2,
            s = -0.55,
            tint = 0.7,
            vig = 0.72
        },
        {
            b = -0.3,
            c = 0.22,
            s = -0.6,
            tint = 0.75,
            vig = 0.78,
            at = v794 - 0.05
        },
        {
            b = -0.18,
            c = 0.16,
            s = -0.3,
            tint = 0.6,
            vig = 0.5,
            at = v794 + 0.4
        },
        {
            b = -0.16,
            c = 0.18,
            s = -0.2,
            tint = 0.55,
            vig = 0.45,
            dof = 0,
            at = v795
        },
        {
            b = -0.2,
            c = 0.24,
            s = -0.1,
            vig = 0.55,
            dof = 0.35,
            at = v795 + 0.3
        },
        {
            b = -0.18,
            c = 0.2,
            dof = 0.3,
            at = v796
        },
        {
            b = 0,
            c = 0,
            s = 0,
            tint = 0,
            vig = 0,
            dof = 0,
            at = v793.WallEnd - 0.05
        }
    }
end

function t1.BeatsExclusive(p328) -- line: 4129
    local v797 = p328:Current()
    local Marks = v797.Marks

    return {
        {
            T = 0,
            Name = "ExclusiveOpen"
        },
        {
            T = 0.25,
            Name = "ExclusiveHeartbeat"
        },
        {
            T = 0.85,
            Name = "ExclusiveHeartbeat"
        },
        {
            Name = "ExclusiveSlam",
            T = Marks.Blackout
        },
        {
            Name = "ExclusiveEmerge",
            T = v797.EmergeAt
        },
        {
            Name = "ExclusiveFreeze",
            T = Marks.Top - 0.02
        },
        {
            Name = "ExclusiveUnleash",
            T = Marks.Unleash
        }
    }
end

function t1.Flavor(p329, p330) -- line: 4143
    local v798 = p329:Current()
    local v799 = v798 and v798.Fish
    local BossFlavor = script:FindFirstChild("BossFlavor")

    if not (v799 and BossFlavor) then
        return
    end

    local function v800() -- line: 4150
        -- upvalues: BossFlavor (copy)
        return require(BossFlavor)
    end

    local ok, result = pcall(v800)

    if not ok then
        warn(string.format("rare_showcase_flavor_load_failed: err=%s", (tostring(result))))

        return
    end

    local v801 = result[v799.name]
    local v802 = v801 and v801[p330]

    if v802 then
        local ok, result = pcall(v802, p329, v798)

        if not ok then
            warn(string.format("rare_showcase_flavor_failed: fish=%s beat=%s err=%s", tostring(v799.name), p330, (tostring(result))))
        end
    end
end

function t1.ExclusiveOpen(p331) -- line: 4168
    -- upvalues: v3 (copy), t7 (copy)
    local v803 = p331:Current()

    p331:Flavor("Open")

    local V, Anchor = v803.V, v803.Anchor

    p331:DressFish(0.7)

    if v803.Drip then
        v803.Drip.Rate = 0
    end

    local ShowcaseGlow, ShowcaseGlow2 = p331:Host(CFrame.new(Anchor.X, v803.Water + 0.1, Anchor.Z), "ShowcaseGlow")

    ShowcaseGlow.Size = Vector3.new(v803.S * 0.6, 0.2, v803.S * 0.6)
    v803.Glow = p331:Emitter(ShowcaseGlow2, {
        Texture = "rbxassetid://5076152048",
        Speed = 0.05,
        Lifetime = 9,
        ZOffset = -0.5,
        Color = v803.Tint,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Size = {
            {
                0,
                v803.S * 0.2
            },
            {
                0.12,
                v803.S * 1.5
            },
            {
                1,
                v803.S * 1.7
            }
        },
        Transparency = {
            { 0, 1 },
            { 0.1, 0.35 },
            { 1, 0.5 }
        }
    })
    v803.Glow:Emit(1)
    v803.GlowUp = p331:Emitter(ShowcaseGlow2, {
        Texture = "rbxassetid://5076152048",
        Speed = 0,
        Lifetime = 9,
        Color = v803.Tint:Lerp(v3, 0.3),
        Size = {
            { 0, 0 },
            {
                0.1,
                v803.S * 0.9
            },
            {
                1,
                v803.S * 1.1
            }
        },
        Transparency = {
            { 0, 1 },
            { 0.1, 0.55 },
            { 1, 0.7 }
        }
    })
    v803.GlowUp:Emit(1)
    v803.GlowBubbles = p331:Emitter(ShowcaseGlow, {
        Texture = "rbxassetid://77024587778878",
        LightEmission = 0.8,
        Acceleration = Vector3.new(0, 5, 0),
        Rate = 24,
        Color = {
            v3,
            v803.Tint
        },
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(60, 60),
        Lifetime = { 0.6, 1.1 },
        Speed = {
            2 * V,
            6 * V
        },
        Size = {
            {
                0,
                0.3 * V
            },
            {
                0.5,
                0.8 * V
            },
            {
                1,
                0.1 * V
            }
        },
        Transparency = {
            { 0, 0.3 },
            { 1, 1 }
        },
        Shape = Enum.ParticleEmitterShape.Disc,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    })
    v803.Shafts = {}

    for i = 1, 6 do
        local v806 = math.random() * 3.141592653589793 * 2
        local v807 = v803.S * (0.2 + math.random() * 0.35)
        local v808 = v803.S * (0.45 + math.random() * 0.6) + 6
        local v809 = 0.17453292519943295 * (math.random() * 2 - 1)
        local v813 = v803.Toward * math.cos(v806 + 1.3) + v803.Lat * math.sin(v806 + 1.3)
        local v815 = Vector3.new(Anchor.X, v803.Water + 0.1, Anchor.Z) + (v803.Toward * math.cos(v806) + v803.Lat * math.sin(v806)) * v807
        local v816 = p331:LightBeam(v815, v815 + Vector3.new(0, 1, 0) * (math.cos(v809) * v808) + v813 * (math.sin(v809) * v808), v803.Tint:Lerp(v3, 0.25))

        v816.Texture = ""

        local v818 = (0.8 + math.random() * 1) * math.max(v803.V, 0.7)
        local v819 = (i - 1) * 0.14 + 0.1 + math.random() * 0.08
        local v820 = math.random() * 3.141592653589793 * 2

        table.insert(v803.Shafts, v816)
        p331:Animate(t7.Blackout + 0.3, function(_, p333) -- line: 4235
            -- upvalues: v816 (copy), v818 (copy), v819 (copy), v820 (copy), t7 (copy)
            local v822 = math.clamp((p333 - v819) / 0.3, 0, 1)
            local v823 = v822 * v822 * v822 * (v822 * (v822 * 6 - 15) + 10)
            local v825 = math.clamp((p333 - t7.Blackout + 0.05) / 0.2, 0, 1)
            local v826 = 1 - v825 * v825 * v825 * (v825 * (v825 * 6 - 15) + 10)
            local v829 = v818 * v823 * v826 * (math.sin(p333 * 3.1 + v820) * 0.14 + 1)

            v816.Width0 = v829
            v816.Width1 = v829 * 0.25
        end, false, function() -- line: 4241
            -- upvalues: v816 (copy)
            v816:Destroy()
        end)
    end

    local ShowcaseStars = p331:Host(CFrame.new(Anchor.X, v803.Water + 260 + v803.S * 2, Anchor.Z), "ShowcaseStars")

    ShowcaseStars.Size = Vector3.new(900 + v803.S * 10, 4, 900 + v803.S * 10)
    v803.Stars = p331:Emitter(ShowcaseStars, {
        Texture = "rbxassetid://122774206578249",
        Speed = 0,
        Rate = 0,
        Color = {
            v3,
            v803.Tint:Lerp(v3, 0.5)
        },
        Lifetime = { 2.5, 4 },
        Rotation = { 0, 360 },
        Size = {
            { 0, 0 },
            { 0.3, 5 },
            { 0.7, 4 },
            { 1, 0 }
        },
        Transparency = {
            { 0, 0.1 },
            { 1, 0.4 }
        },
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    })
    v803.RingSpawn = 0
    v803.Rumble = p331:PlaySound("KrakenRumble", 0.55, 0.8)
end

function t1.ExclusiveHeartbeat(p334) -- line: 4266
    local v832 = p334:Current()
    local v833 = p334:PlaySound("Thunder", 0.75, 0.33)

    if v833 then
        task.delay(0.45, function() -- line: 4270
            -- upvalues: p334 (copy), v833 (copy)
            p334:FadeSound(v833, 0.15)
        end)
    end

    p334:FlashRim(0.4, 0.75)
    p334:FovKick(-2.5)
    p334:GradeFlash(0.06, 0.25)

    if v832.Stars and v832.Stars.Parent then
        v832.Stars.Rate = 70
    end

    if v832.Glow and v832.Glow.Parent then
        v832.Glow:Emit(1)
    end
end

function t1.ExclusiveSlam(p335) -- line: 4285
    -- upvalues: v1 (copy), v3 (copy), t7 (copy), sequence (copy)
    local v834 = p335:Current()
    local Anchor = v834.Anchor
    local v836 = Vector3.new(Anchor.X, v834.Water - 0.5, Anchor.Z)
    local v837 = v836 + Vector3.new(0, 1400, 0)
    local v838 = p335:LightBeam(v836, v837, v834.Tint:Lerp(v3, 0.55))

    v838.Brightness = 1.2
    v838.Transparency = sequence({
        { 0, 0.3 },
        { 0.25, 0.42 },
        { 0.7, 0.8 },
        { 1, 1 }
    })

    local v839 = p335:LightBeam(v836, v837, v834.Tint, true)

    v839.Texture = "rbxassetid://14050983225"
    v839.TextureMode = Enum.TextureMode.Stretch
    v839.TextureSpeed = 0
    v839.Transparency = sequence({
        { 0, 0.35 },
        { 0.4, 0.65 },
        { 1, 1 }
    })
    v834.Column = { v838, v839 }

    local v840 = v834.S * t7.Column + 5
    local ColumnSleeve = t7.ColumnSleeve

    v834.ColumnWidth = v840
    p335:Animate(0.4, function(p336) -- line: 4309
        -- upvalues: v838 (copy), v839 (copy), v840 (copy), ColumnSleeve (copy)
        local v841 = p336 < 0.2
        local v842 = if v841 then p336 / 0.2 * 1.5 else nil

        if not v841 or not v842 then
            local v844 = math.clamp((p336 - 0.2) / 0.8, 0, 1)

            v842 = 1.5 - v844 * v844 * v844 * (v844 * (v844 * 6 - 15) + 10) * 0.5
        end

        local v845 = v840 * v842

        v838.Width0 = v845
        v838.Width1 = v845

        local v846 = v845 * ColumnSleeve
        local v847 = v845 * ColumnSleeve

        v839.Width0 = v846
        v839.Width1 = v847
    end)

    for v848, v849 in ipairs({ 9, 12.5, 16 }) do
        p335:Animate(0.12 * (v848 - 1) + 0.001, function() -- line: 4315
        end, false, function() -- line: 4315
            -- upvalues: p335 (copy), v834 (copy), Anchor (copy), v848 (copy), v849 (copy), v1 (copy)
            p335:WaterRing(Anchor, if v848 == 2 then v834.Tint else v1, v834.S * 0.8, v834.S * v849 + 60, 1.2 + 0.25 * v848, 0.2)
        end)
    end

    p335:Eruption(Vector3.new(Anchor.X, v834.Water, Anchor.Z), math.clamp(v834.V * 1.2, 0.8, 4), v834.Tint)

    for _, v855 in ipairs({ v834.GlowBubbles }) do
        if v855 and v855.Parent then
            v855.Rate = 0
        end
    end

    if v834.GlowUp and v834.GlowUp.Parent then
        v834.GlowUp:Clear()
    end

    local ShowcaseMotes = p335:Host(CFrame.new(Anchor.X, v834.Water + 0.5, Anchor.Z), "ShowcaseMotes")

    ShowcaseMotes.Size = Vector3.new(v840 * 0.9, 0.2, v840 * 0.9)
    v834.ColumnMotes = p335:Emitter(ShowcaseMotes, {
        Texture = "rbxassetid://122774206578249",
        Rate = 40,
        Color = {
            v3,
            v834.Tint
        },
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(8, 8),
        Lifetime = { 1.6, 2.4 },
        Speed = {
            v834.S * 0.5,
            v834.S * 0.9
        },
        Rotation = { 0, 360 },
        RotSpeed = { -90, 90 },
        Size = {
            { 0, 0 },
            {
                0.2,
                0.9 * v834.V
            },
            { 1, 0 }
        },
        Transparency = {
            { 0, 0.1 },
            { 1, 0.8 }
        },
        Shape = Enum.ParticleEmitterShape.Disc,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    })
    v834.Orbits = {}
    p335:SpawnOrbit(1)
    p335:SpawnOrbit(2)
    p335:SpawnOrbit(3)
    p335:ScreenFlash(v834.Tint:Lerp(v3, 0.6), 0.5, 0.3)
    p335:GradeFlash(0.4, 0.3)
    p335:Shake(1.6)
    p335:FovKick(10)
    p335:FadeSound(v834.Rumble, 0.4)
    p335:PlaySound("Magic_Explosion", 1)
    p335:PlaySound("Thunder", 0.9, 0.9)
    p335:PlaySound("KrakenBreach", 0.55)
    v834.Pad = p335:PlaySound("Cosmic", 0.6)
    p335:Flavor("Slam")
end

function t1.SpawnOrbit(p337, p338) -- line: 4365
    -- upvalues: v3 (copy), sequence (copy)
    local v858 = p337:Current()
    local ShowcaseOrbit = p337:Host(CFrame.new(v858.Anchor), "ShowcaseOrbit")
    local v860 = math.max(v858.S * 0.035, 0.35)
    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, -v860 * 0.5, 0)
    Attachment.Parent = ShowcaseOrbit

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, v860 * 0.5, 0)
    Attachment2.Parent = ShowcaseOrbit

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.FaceCamera = true
    Trail.Color = ColorSequence.new(v3, v858.Tint)
    Trail.LightEmission = 1
    Trail.LightInfluence = 0
    Trail.Lifetime = 0.4
    Trail.MinLength = 0
    Trail.Transparency = sequence({
        { 0, 0.2 },
        { 1, 1 }
    })
    Trail.Parent = ShowcaseOrbit

    local v863 = p337:Emitter(Attachment, {
        Texture = "rbxassetid://122774206578249",
        Speed = 0,
        Rate = 26,
        Color = {
            v3,
            v858.Tint
        },
        Lifetime = { 0.9, 1.4 },
        Rotation = { 0, 360 },
        Size = {
            { 0, 0 },
            {
                0.2,
                0.7 * v858.V
            },
            { 1, 0 }
        }
    })
    local v864 = v858.R * (p338 * 0.12 + 0.62 + math.random() * 0.08)
    local v866 = math.rad(18 + math.random() * 22) * (if p338 % 2 == 0 then 1 else -1)
    local v870 = v858.Toward * math.cos(p338 * 2.1) + v858.Lat * math.sin(p338 * 2.1)
    local v871 = CFrame.fromAxisAngle(v870, v866)
    local v872 = (2.2 + math.random() * 1.4) * (if p338 == 2 then -1 else 1)
    local v873 = math.random() * 3.141592653589793 * 2

    table.insert(v858.Orbits, {
        Host = ShowcaseOrbit,
        Trail = Trail,
        Motes = v863
    })
    p337:Animate(60, function(_, p340) -- line: 4402
        -- upvalues: v858 (copy), ShowcaseOrbit (copy), v864 (copy), v871 (copy), v872 (copy), v873 (copy)
        local Pose = v858.Pose

        if not Pose then
            return
        end

        local v874 = v873 + p340 * v872
        local v877 = v871:VectorToWorldSpace((Vector3.new(math.cos(v874), 0, (math.sin(v874)))))

        ShowcaseOrbit.CFrame = CFrame.new(Pose.Centre + v877 * v864)
    end)
end

function t1.ExclusiveEmerge(p341) -- line: 4413
    local v878 = p341:Current()

    if v878.Drip then
        v878.Drip.Rate = 80
        v878.Drip:Emit(30)
    end

    if v878.Trail then
        v878.Trail.Enabled = true
    end

    if v878.Glints then
        v878.Glints.Rate = 8
    end

    p341:PlaySound("WaterDrop", 0.8, 0.8)
    p341:PlaySound("WaterPop", 0.8, 0.7)
    p341:Flavor("Emerge")
end

function t1.ExclusiveFreeze(p342) -- line: 4430
    -- upvalues: v3 (copy)
    local v879 = p342:Current()
    local v880 = math.clamp(v879.R, 4, 70)

    p342:Emitter(v879.FishAttachment, {
        Texture = "rbxassetid://6967022163",
        LockedToPart = true,
        RealTime = true,
        Speed = 0,
        Lifetime = 1.4,
        Color = {
            v3,
            v879.Tint
        },
        Rotation = { 0, 360 },
        ZOffset = -v880,
        Size = {
            { 0, 0 },
            {
                0.15,
                v880 * 2
            },
            {
                1,
                v880 * 1.6
            }
        },
        Transparency = {
            { 0, 0.2 },
            { 0.5, 0.5 },
            { 1, 1 }
        }
    }):Emit(1)
    p342:Emitter(v879.FishAttachment, {
        Texture = "rbxassetid://5076152048",
        LockedToPart = true,
        RealTime = true,
        Speed = 0,
        Lifetime = 1.6,
        Color = v879.Tint:Lerp(v3, 0.4),
        ZOffset = -v880 * 1.1,
        Size = {
            { 0, 0 },
            {
                0.15,
                v880 * 2.2
            },
            {
                1,
                v880 * 2
            }
        },
        Transparency = {
            { 0, 1 },
            { 0.15, 0.5 },
            { 1, 1 }
        }
    }):Emit(1)

    if v879.Drip then
        v879.Drip.Rate = 0
    end

    p342:FlashRim(0.6, 0.4)
    p342:ScreenFlash(v3, 0.6, 0.12)
    p342:PlaySound("Magic_Logo", 0.9)
    p342:PlaySound("Bell", 0.7, 0.75)
    p342:PlaySound("Thunder", 0.45, 0.55)
    p342:SizeLetterbox(0.12, 0.4)
    p342:ShowExclusiveCard()
    p342:Flavor("Freeze")
end

function t1.ExclusiveUnleash(p343) -- line: 4472
    -- upvalues: v1 (copy), v3 (copy), t7 (copy)
    local v881 = p343:Current()

    p343:Twang()
    p343:HideStamp()
    p343:SizeLetterbox(0.09, 0.3)

    local v882 = v881.ColumnWidth or v881.S
    local Column = v881.Column

    if Column then
        local ColumnSleeve = t7.ColumnSleeve

        p343:Animate(0.4, function(p344) -- line: 4481
            -- upvalues: Column (copy), ColumnSleeve (copy), v882 (copy)
            local v883

            if p344 < 0.15 then
                v883 = 1 + 0.5 * (p344 / 0.15)
            else
                local v885 = math.clamp((p344 - 0.15) / 0.85, 0, 1)

                v883 = (1 - v885 * v885 * v885 * (v885 * (v885 * 6 - 15) + 10)) * 1.5
            end

            local v886 = v882 * v883
            local v887 = Column[1]
            local v888 = Column[1]

            v887.Width0 = v886
            v888.Width1 = v886

            local v889 = Column[2]
            local v890 = Column[2]
            local v891 = v886 * ColumnSleeve
            local v892 = v886 * ColumnSleeve

            v889.Width0 = v891
            v890.Width1 = v892
        end)
    end

    for _, v893 in ipairs({
            v881.ColumnMotes,
            v881.Stars,
            v881.Glints
        }) do
        if v893 and v893.Parent then
            v893.Rate = 0
        end
    end

    if v881.Glow and v881.Glow.Parent then
        v881.Glow:Clear()
    end

    for _, v894 in ipairs(v881.Orbits or {}) do
        v894.Trail.Enabled = false

        if v894.Motes.Parent then
            v894.Motes.Rate = 0
        end
    end

    local V = v881.V
    local v895 = math.clamp(v881.R, 4, 70)
    local _, ShowcaseBlast = p343:Host(CFrame.new(v881.Pose.Centre), "ShowcaseBlast")

    p343:Emitter(ShowcaseBlast, {
        Texture = "rbxassetid://10176632695",
        LockedToPart = true,
        Speed = 0,
        Lifetime = 0.5,
        ZOffset = 1,
        Color = {
            v3,
            v881.Tint
        },
        Size = {
            {
                0,
                v895 * 1.2
            },
            {
                1,
                v895 * 7
            }
        },
        Transparency = {
            { 0, 0.2 },
            { 0.5, 0.5 },
            { 1, 1 }
        }
    }):Emit(1)
    p343:Emitter(ShowcaseBlast, {
        Texture = "rbxassetid://122774206578249",
        Drag = 1.5,
        Color = {
            v3,
            v881.Tint
        },
        SpreadAngle = Vector2.new(180, 180),
        Lifetime = { 0.7, 1.2 },
        Speed = {
            v895 * 1.2,
            v895 * 2.6
        },
        Rotation = { 0, 360 },
        RotSpeed = { -200, 200 },
        Size = {
            { 0, 0 },
            {
                0.2,
                1.1 * V
            },
            { 1, 0 }
        }
    }):Emit((math.floor(math.sqrt(V) * 60)))
    p343:WaterRing(v881.Anchor, v1, v881.S * 0.5, v881.S * 8 + 40, 1.3, 0.35)
    p343:ScreenFlash(v881.Tint:Lerp(v3, 0.5), 0.45, 0.28)
    p343:GradeFlash(0.35, 0.35)
    p343:Shake(1.1)
    p343:FovKick(12)
    p343:FadeSound(v881.Pad, 0.6)
    p343:PlaySound("Magic_Explosion", 0.9)
    p343:PlaySound("WindWoosh", 0.9)
    p343:PlaySound("CastImpact", 0.6, 0.7)
    p343:Flavor("Unleash")
end

function t1.UpdateExclusive(p345, p346, p347, _) -- line: 4538
    -- upvalues: v3 (copy), t7 (copy)
    local v898 = p345:Current()
    local Marks = v898.Marks

    if p346 < Marks.Blackout - 0.1 then
        v898.RingSpawn += p347 * v898.Rate

        while v898.RingSpawn >= 0.34 do
            v898.RingSpawn -= 0.34
            p345:WaterRing(v898.Anchor, v898.Tint:Lerp(v3, 0.3), v898.S * 2.6 + 10, v898.S * 0.15, 0.7, 0.35, true)
        end
    end

    local Column = v898.Column

    if not (Column and Marks.Blackout + 0.4 < p346 and p346 < Marks.Unleash) then
        return
    end

    local v899 = Marks.Blackout + 0.4
    local v900 = Marks.Blackout + 0.8
    local v901

    if v900 <= v899 then
        v901 = if v899 <= p346 then 1 else 0
    else
        local v903 = math.clamp((p346 - v899) / (v900 - v899), 0, 1)

        v901 = v903 * v903 * v903 * (v903 * (v903 * 6 - 15) + 10)
    end

    local v904 = v901 * 0.07
    local v907 = (v898.ColumnWidth or 1) * (v904 * math.sin(v898.Clock * 3.3) + 1)
    local v908 = Column[1]
    local v909 = Column[1]

    v908.Width0 = v907
    v909.Width1 = v907

    local v910 = Column[2]
    local v911 = Column[2]
    local v912 = v907 * t7.ColumnSleeve
    local v913 = v907 * t7.ColumnSleeve

    v910.Width0 = v912
    v911.Width1 = v913
end

function t1.ShowExclusiveCard(p349) -- line: 4560
    -- upvalues: TweenService (copy), v3 (copy), v7 (copy), v8 (copy), sequence (copy)
    local v914 = p349:Current()
    local Stage = v914.Stage

    if not (Stage and Stage.Parent) then
        return
    end

    v914.StampParts = {}
    v914.RoomTarget = -1

    local Frame = Instance.new("Frame")

    Frame.Name = "CardBand"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(-0.5, 0.74)
    Frame.Size = UDim2.fromScale(1, 0.2)
    Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame.BackgroundTransparency = 0.35
    Frame.BorderSizePixel = 0
    Frame.ZIndex = 8
    Frame.Parent = Stage

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Transparency = sequence({
        { 0, 1 },
        { 0.18, 0.1 },
        { 0.82, 0.1 },
        { 1, 1 }
    })
    UIGradient.Parent = Frame
    table.insert(v914.StampParts, Frame)
    TweenService:Create(Frame, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Position = UDim2.fromScale(0.5, 0.74)
    }):Play()

    for _, v915 in ipairs({ 0.64, 0.84 }) do
        local Frame = Instance.new("Frame")

        Frame.Name = "CardLine"
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.Position = UDim2.fromScale(0.5, v915)
        Frame.Size = UDim2.fromScale(0, 0.005)
        Frame.BackgroundColor3 = v914.Tint
        Frame.BorderSizePixel = 0
        Frame.ZIndex = 9
        Frame.Parent = Stage

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Transparency = sequence({
            { 0, 1 },
            { 0.25, 0 },
            { 0.75, 0 },
            { 1, 1 }
        })
        UIGradient.Parent = Frame
        table.insert(v914.StampParts, Frame)
        TweenService:Create(Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(0.8, 0.005)
        }):Play()
    end

    p349:StampName(UDim2.fromScale(0.62, 0.055), UDim2.fromScale(0.5, 0.655), Vector2.new(0.5, 0), 0.1)

    local v916, v917, v918 = p349:StampWord("EXCLUSIVE", UDim2.fromScale(0.74, 0.12), UDim2.fromScale(0.5, 0.715), Vector2.new(0.5, 0), true)

    p349:Slam(v916, v917, v918, 1.8, 0)
    p349:StampGhosts(v916, {
        v914.Tint,
        v7
    }, 0.02, 0.3)
    p349:Jitter(v916, 0.35, 0.006)

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "CardSheen"
    TextLabel.AnchorPoint = v916.AnchorPoint
    TextLabel.Size = v916.Size
    TextLabel.Position = v916.Position
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v8
    TextLabel.Text = v916.Text
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = v3
    TextLabel.TextStrokeTransparency = 1
    TextLabel.TextTransparency = 0.1
    TextLabel.ZIndex = 11

    local UIGradient2 = Instance.new("UIGradient")

    UIGradient2.Transparency = sequence({
        { 0, 1 },
        { 0.42, 1 },
        { 0.5, 0.15 },
        { 0.58, 1 },
        { 1, 1 }
    })
    UIGradient2.Offset = Vector2.new(-1, 0)
    UIGradient2.Rotation = 15
    UIGradient2.Parent = TextLabel
    TextLabel.Parent = Stage
    table.insert(v914.StampParts, TextLabel)
    task.delay(0.25, function() -- line: 4629
        -- upvalues: TextLabel (copy), UIGradient2 (copy), TweenService (copy)
        if TextLabel.Parent then
            TweenService:Create(UIGradient2, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                Offset = Vector2.new(1, 0)
            }):Play()
        end
    end)
    p349:StageGlints(26, UDim2.fromScale(0.5, 0.77), 0.3, v914.Tint)
end

function t1.Finish(p350, p351) -- line: 4637
    local Finish = p351.Finish

    p351.Finish = nil

    if Finish then
        local ok, result = pcall(Finish, p350, p351)

        if not ok then
            warn(string.format("rare_showcase_finish_failed: tier=%s err=%s", tostring(p351.Tier), (tostring(result))))
        end
    end
end

local t72 = {
    smoother = smoother,
    window = window,
    easeOut = easeOut,
    key = key,
    curve = curve,
    sampleCurve = sampleCurve,
    flatUnit = flatUnit,
    sequence = sequence,
    tailBeat = tailBeat,
    pinned = pinned,
    FX = {
        Glow = "rbxassetid://5076152048",
        Starburst = "rbxassetid://6967022163",
        Glint = "rbxassetid://122774206578249",
        Spray = "rbxassetid://77024587778878"
    },
    StampFont = v8
}

function t1.Init(p352) -- line: 4669
    -- upvalues: t1 (copy), t72 (copy)
    p352.Active = false
    t1.ShowcaseRun = nil
    t1.PendingRestore = nil

    local Divine = script:FindFirstChild("Divine")

    if not Divine then
        return
    end

    local function v919() -- line: 4678
        -- upvalues: Divine (copy), t1 (copy), t72 (copy)
        require(Divine)(t1, t72)
    end

    local ok, result = pcall(v919)

    if not ok then
        warn(string.format("rare_showcase_divine_load_failed: err=%s", (tostring(result))))
    end
end

return t1
