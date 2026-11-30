-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local BossEventConfig = require(ReplicatedStorage.Shared.Config.BossEventConfig)
local WhaleEventConfig = require(ReplicatedStorage.Shared.Config.WhaleEventConfig)
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local lerp = math.lerp
local t1 = {
    Now = os.clock
}

function t1.ServerNow() -- line: 30
    -- upvalues: Exact (copy)
    return Exact()
end

local _ = {
    Step = 2,
    Keep = 420
}
local _ = {
    Knot = 11,
    MinAfterDrop = 1.5,
    Rise = 60,
    RiseTime = 3.5,
    CallAt = 1.2,
    SpoutAt = 2.8
}
local t2 = {
    { 0, 80, 260 },
    { 200, 85, 290 },
    { 320, 95, 360 },
    { 220, 100, 440 },
    { 0, 98, 460 },
    { -220, 95, 440 },
    { -320, 88, 360 },
    { -200, 82, 290 }
}
local t3 = {
    Cruise = 75,
    Switch = 220,
    Accel = 40,
    TurnMax = 0.55,
    LatAccel = 45,
    BankGain = 110,
    BankMax = 0.5585053606381855,
    BankRate = 2.5,
    ClimbMax = 60,
    ClimbStiff = 1.1,
    ClimbRate = 4,
    ClimbAccel = 90,
    BeatMax = 2.2,
    Brake = 400
}
local t4 = {
    TurnMax = t3.TurnMax,
    LatAccel = t3.LatAccel,
    Accel = t3.Brake
}
local t5 = {
    FirstGap = 6,
    Gap = { 7, 12 },
    Weights = {
        { "Dip", 0.32 },
        { "Soar", 0.22 },
        { "Spout", 0.2 },
        { "Roll", 0.12 },
        { "Call", 0.14 }
    },
    Dip = {
        Depth = -75,
        Dive = 95,
        Hold = 1.4,
        Burst = 150,
        Pace = 1.15,
        MaxTime = 9,
        NearLimit = 300,
        Inshore = 0.3,
        AbortLimit = 220
    },
    Roll = {
        Time = 3.4
    },
    Call = {
        Time = 2.4,
        Lift = 35
    },
    Spout = {
        Time = 1.3
    },
    Soar = {
        Climb = 55,
        Glide = 3.5,
        Dive = 75,
        GlidePace = 0.9,
        DivePace = 1.1,
        MaxTime = 18,
        Top = { 170, 230 }
    }
}
local t6 = {
    MinCast = 150,
    FarPerSide = 6,
    FarMin = 230,
    FarMax = 650,
    BehindPerSide = 2.5,
    BehindMin = 90,
    BehindMax = 380,
    Up = 45,
    MinAltitude = 35,
    Gain = 2.2,
    Over = 1.35,
    SpeedMin = 160,
    Accel = 1400,
    TurnMax = 2.2,
    LatAccel = 2500,
    ClimbRate = 10,
    ClimbAccel = 300,
    ClimbShare = 0.7,
    Snap = 900,
    BaitRate = 6
}
local _ = {
    MinCast = 350,
    Radius = 190,
    FarShift = 1.15,
    Ahead = 0.7,
    Under = 45,
    Below = 10,
    Speed = 70,
    Accel = 120,
    Brake = 1500,
    Dive = 140,
    ClimbAccel = 300,
    TurnMax = 1.1,
    LatAccel = 120
}
local t7 = {
    CircleAt = 0.7,
    CallAt = 2.4,
    BreathAt = 3.3,
    LungeAt = 3.8,
    EngulfAt = 4.6,
    BloomAt = 5.3,
    RevealAt = 5.8,
    Back = 70,
    Across = { 72, 56 },
    Deep = 22,
    From = 3.5915926535897933,
    Spin = -1.3,
    Lift = 10,
    Bank = 0.22,
    Catch = 3,
    CircleSize = 1.6,
    LungeSize = 1.1,
    Ease = 2.4,
    Net = {
        Radius = 13,
        Rise = 12,
        Spin = 2.6,
        Rate = 34
    },
    Herd = {
        Orbit = 1.1,
        Radius = { 5, 12 }
    },
    Petals = {
        Rate = 7,
        Bloom = 12
    },
    Glance = {
        Yaw = 4,
        In = 0.8,
        Out = 0.4
    },
    BurstRate = 3,
    TremblePeriod = 0.7,
    TrembleTug = 3,
    AimCenterRate = 1.5,
    Watchdog = 6.2,
    RevealSlack = 0.4,
    TintIn = 1.2,
    TintOut = 1.6,
    Tint = Color3.fromRGB(255, 226, 242),
    TintSaturation = 0.12,
    Bubbles = 70
}
local _ = {
    Beyond = 1200,
    Depth = 90
}
local _ = {
    Depth = -320,
    Dive = 80,
    Pace = 1.2,
    Hide = -40
}

local function flat(p1) -- line: 240
    return p1 * Vector3.new(1, 0, 1)
end

local function unitOr(p2, p3) -- line: 244
    if p2.Magnitude > 1E-04 then
        return p2.Unit
    end

    return p3
end

local function cinematicOf(p4) -- line: 248
    return p4.Controllers and p4.Controllers.ThrowCinematic
end

function t1.BossFish(p5) -- line: 253
    -- upvalues: WhaleEventConfig (copy)
    local v1 = p5.Controllers and p5.Controllers.ThrowCinematic

    if v1 and v1.BossIndex and v1.ActiveLanding then
        local v2 = v1.Sub and v1.Sub.FishSchool
        local v3 = v2 and v2:FindByIndex(v1.BossIndex)

        if v3 and v3.name == WhaleEventConfig.FishName then
            return v3, v2, v1
        end

        return nil
    end

    return nil
end

local function onScreen(p6) -- line: 266
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return false
    end

    local v4, v5 = CurrentCamera:WorldToViewportPoint(p6)

    if v5 then
        v5 = v4.Z > 0 and v4.Z < 2500
    end

    return v5
end

local function trailAt(p7, p8) -- line: 278
    local Frames = p7.Frames
    local v6 = #Frames

    if p7.Arc <= p8 or v6 == 0 then
        return p7.Head + p7.Head.LookVector * (p8 - p7.Arc)
    end

    local v7 = (p8 - p7.TrailStart) / 2

    if v7 <= 0 then
        return Frames[1] + Frames[1].LookVector * (p8 - p7.TrailStart)
    end

    local v8 = math.floor(v7) + 1

    if v6 <= v8 then
        local v9 = p7.TrailStart + (v6 - 1) * 2
        local v10 = p7.Arc - v9

        if v10 > 1E-04 then
            return (Frames[v6]:Lerp(p7.Head, (p8 - v9) / v10))
        end

        return p7.Head
    end

    return Frames[v8]:Lerp(Frames[v8 + 1], v7 - (v8 - 1))
end

local function advance(p9, p10, p11) -- line: 297
    local Arc, Head = p9.Arc, p9.Head

    p9.Arc += p11
    p9.Head = p10

    local Frames = p9.Frames
    local v11 = p9.TrailStart + #Frames * 2

    while v11 <= p9.Arc do
        table.insert(Frames, Head:Lerp(p10, (math.clamp(if p11 > 1E-06 then (v11 - Arc) / p11 else 1, 0, 1))))
        v11 += 2
    end

    local v14 = #Frames - 420

    if not (v14 > 0) then
        return
    end

    table.move(Frames, v14 + 1, #Frames, 1)

    for i = #Frames - v14 + 1, #Frames do
        Frames[i] = nil
    end

    p9.TrailStart += v14 * 2
end

local function seedStraight(p12, p13) -- line: 319
    p12.Frames = table.create(210)
    p12.TrailStart = p12.Arc - 418

    for i = 1, 210 do
        p12.Frames[i] = p13 * CFrame.new(0, 0, (210 - i) * 2)
    end

    p12.Head = p13
end

local function bankOf(p14, p15) -- line: 329
    local _, _, v15 = p14.FrameFrom(p15.Position, p15.LookVector, 0):ToObjectSpace(p15):ToEulerAnglesXYZ()

    return v15
end

local function takeFrame(p16, p17, p18, p19) -- line: 336
    -- upvalues: Sea (copy)
    local LookVector = p18.LookVector

    p17.Pos = p18.Position

    local v16 = LookVector * Vector3.new(1, 0, 1)
    local CAST_AXIS = Sea.CAST_AXIS

    p17.Dir = if v16.Magnitude > 1E-04 then v16.Unit else CAST_AXIS
    p17.Speed = p19 * (LookVector * Vector3.new(1, 0, 1)).Magnitude
    p17.VY = p19 * LookVector.Y

    local _, _, v17 = p16.FrameFrom(p18.Position, p18.LookVector, 0):ToObjectSpace(p18):ToEulerAnglesXYZ()

    p17.Bank = v17
end

local function headFrame(p20, p21) -- line: 345
    local v19 = p21.Dir * p21.Speed + Vector3.new(0, p21.VY, 0)
    local Dir = p21.Dir

    if v19.Magnitude > 1E-04 then
        Dir = v19.Unit
    end

    return p20.FrameFrom(p21.Pos, Dir, p21.Bank) * CFrame.Angles(0, 0, p21.Roll)
end

local function steer(p22, p23, p24, p25, p26) -- line: 352
    -- upvalues: t3 (copy)
    local v21 = math.atan2(p22.Dir:Cross(p24).Y, (p22.Dir:Dot(p24)))
    local v23 = math.min(p26.TurnMax, p26.LatAccel / math.max(p22.Speed, 1)) * p23
    local v25 = math.clamp(v21, -v23, v23)
    local v26 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v25):VectorToWorldSpace(p22.Dir) * Vector3.new(1, 0, 1)
    local Dir = p22.Dir

    p22.Dir = if v26.Magnitude > 1E-04 then v26.Unit else Dir

    local v27 = (p26.Accel or t3.Accel) * p23

    p22.Speed = p22.Speed + math.clamp(p25 - p22.Speed, -v27, v27)

    local v33 = math.clamp(v25 / math.max(p22.Speed * p23, 0.001) * t3.BankGain, -t3.BankMax, t3.BankMax)

    p22.Bank = p22.Bank + (v33 - p22.Bank) * (1 - math.exp(-t3.BankRate * p23))
end

local function climb(p27, p28, p29, p30, p31, p32) -- line: 364
    -- upvalues: t3 (copy)
    local v38 = math.clamp((p29 - p27.Pos.Y) * t3.ClimbStiff, -p30, p30)
    local v39 = (p32 or t3.ClimbAccel) * p28

    p27.VY = p27.VY + math.clamp((v38 - p27.VY) * (1 - math.exp(-(p31 or t3.ClimbRate) * p28)), -v39, v39)
end

local function move(p33, p34) -- line: 370
    local v46 = p33.Dir * p33.Speed * p34 + Vector3.new(0, p33.VY * p34, 0)

    p33.Pos += v46

    return v46.Magnitude
end

local function loopPoint(p35, p36) -- line: 376
    -- upvalues: Sea (copy), t2 (copy)
    local v47 = t2[p36]
    local Origin = p35.Shared.Show.Origin

    return Vector3.new(Origin.X, p35.Flight.WaterY, Origin.Z) + Sea.CAST_RIGHT * v47[1] + Vector3.new(0, 1, 0) * v47[2] + Sea.CAST_AXIS * v47[3]
end

local function pickWaypoint(p37, p38) -- line: 384
    -- upvalues: Sea (copy), t2 (copy)
    local n1 = 1
    local n2 = 1e999

    for i = 1, #t2 do
        local v49 = t2[i]
        local Origin = p37.Shared.Show.Origin
        local v50 = (Vector3.new(Origin.X, p37.Flight.WaterY, Origin.Z) + Sea.CAST_RIGHT * v49[1] + Vector3.new(0, 1, 0) * v49[2] + Sea.CAST_AXIS * v49[3] - p38.Pos) * Vector3.new(1, 0, 1)
        local v51 = v50.Magnitude < 1 or v50.Unit:Dot(p38.Dir) > 0.2
        local v52 = v50.Magnitude + (if v51 then 0 else 2000)

        if v52 < n2 then
            n2 = v52
            n1 = i
        end
    end

    return n1
end

local function nextGestureAt(p39) -- line: 397
    -- upvalues: t1 (copy), t5 (copy)
    return t1.Now() + p39.Random:NextNumber(t5.Gap[1], t5.Gap[2])
end

local function pickGesture(p40) -- line: 401
    -- upvalues: t5 (copy)
    local v53 = p40.Random:NextNumber()

    for _, v54 in ipairs(t5.Weights) do
        v53 -= v54[2]

        if v53 <= 0 and v54[1] ~= p40.LastGesture then
            return v54[1]
        end
    end

    if p40.LastGesture == "Dip" then
        return "Spout"
    end

    return "Dip"
end

local function tailPoint(p41, p42) -- line: 413
    -- upvalues: trailAt (copy)
    return trailAt(p42, p42.Arc - p41.Rig.Length * p42.Scale).Position
end

function t1.Gush(p43, p44, p45) -- line: 417
    local FX = p44.FX
    local v55 = p44.Tier or 1

    if FX.GeyserColumn then
        FX.GeyserColumn:Emit((math.max(math.floor(p45 * 18 * v55), 3)))
        FX.GeyserDrops:Emit((math.max(math.floor(p45 * 22 * v55), 4)))
        FX.GeyserPetals:Emit((math.max(math.floor(p45 * 12 * v55), 2)))
    end

    local v62 = p44.Stay and p44.Stay.Pos

    p43:Play("Geyser", p45 * 0.3 + 0.6, 1, v62)
    task.delay(1.4, function() -- line: 427
        -- upvalues: p43 (copy), p45 (copy), v62 (copy)
        p43:Play("Spout", p45 * 0.3 + 0.6, 1, v62)
    end)
end

local function stepCrossings(p46, p47, p48) -- line: 434
    -- upvalues: t1 (copy), trailAt (copy)
    local WaterY = p47.Flight.WaterY
    local v64 = t1.Now()
    local Pos = p48.Pos
    local Position = trailAt(p48, p48.Arc - p47.Rig.Length * p48.Scale).Position
    local v65 = Pos.Y < WaterY
    local v66 = Position.Y < WaterY
    local Scale = p48.Scale

    if p48.HeadUnder ~= nil and v65 ~= p48.HeadUnder and v64 - (p48.LastHeadSplash or 0) > 0.6 and Scale > 0.5 then
        p48.LastHeadSplash = v64

        local v67 = Vector3.new(Pos.X, WaterY, Pos.Z)

        if v65 then
            p46:Splash("Dive", v67, 0)

            if p48.Mode == "Leave" and not p48.Bloomed then
                p48.Bloomed = true
                p46:Blossoms(v67)
            end

            p46:Play("Dive", 0.8, 1, v67)
            task.delay(0.03, function() -- line: 452
                -- upvalues: p46 (copy), v67 (copy)
                p46:Play("Thunk", 0.8, nil, v67)
            end)
        else
            p46:Splash("Dive", v67, 0.4)
            p46:Play("Splash", 1.2, 0.8, v67)
            p46:Play("Call", 0.9, 0.95)
            t1.Gush(p46, p47, 1)
        end
    end

    if p48.TailUnder ~= nil and v66 ~= p48.TailUnder and v64 - (p48.LastTailSplash or 0) > 0.6 and Scale > 0.5 then
        p48.LastTailSplash = v64

        local v68 = Vector3.new(Position.X, WaterY, Position.Z)

        p46:Splash("Fluke", v68, 0)
        p46:Play("Splash", 1, 0.85, v68)
    end

    p48.HeadUnder = v65
    p48.TailUnder = v66
end

local function stepFX(p49, p50) -- line: 472
    local FX = p49.FX
    local v69 = p49.Tier or 1
    local WaterY = p49.Flight.WaterY
    local v70 = p50.Pos.Y > WaterY + 5 and p50.Visible

    if v70 ~= p50.TrailsOn then
        p50.TrailsOn = v70

        for v71, v72 in ipairs(FX.Trails) do
            v72.Rate = v70 and p50.TrailRates[v71] or 0
        end
    end

    if FX.Rain then
        local v73 = (p50.Pos * Vector3.new(1, 0, 1) - p49.Shared.Show.Origin * Vector3.new(1, 0, 1)).Magnitude < p49.Shared.Rain.Radius
        local Rain = FX.Rain

        if v70 and v73 and p50.Mode == "Patrol" then
            Rain.Rate = p49.Shared.Rain.Rate * v69
        else
            Rain.Rate = 0
        end
    end

    if p50.Bubbles then
        local v74 = p50.Pos.Y < WaterY - 4 and p50.Visible

        p50.BubblePart.CFrame = CFrame.new(p50.Pos)

        local Bubbles = p50.Bubbles

        if v74 then
            Bubbles.Rate = 26 * v69
        else
            Bubbles.Rate = 0
        end
    end
end

function t1.Pose(p51, p52, p53) -- line: 494
    -- upvalues: trailAt (copy)
    local Stay = p52.Stay

    if Stay.Mode == "Flight" then
        p51:Pose(p52, p53)
    else
        local Shared = p51.Shared
        local Rig = p52.Rig
        local Scale, Wave = Stay.Scale, Stay.Wave
        local v75 = Rig.Length * Scale
        local v76 = Rig.Front * Scale
        local v78 = (Shared.Body.Bob * math.sin(6.283185307179586 * Stay.BobClock / Shared.Body.BobPeriod) + Stay.Lift * Shared.Gesture.Lift) * Wave * Scale
        local v79 = Shared.Flap.Amp * (1 + Stay.Lift * Shared.Gesture.FlapBoost) * Wave
        local v80 = math.sin(Stay.FlapPhase) * v79
        local v82 = math.sin(Stay.FlapPhase - Shared.Flap.TipLag) * v79 * Shared.Flap.TipGain
        local CFrames = p52.CFrames
        local SwaySpec = Shared.SwaySpec
        local v85 = math.rad((math.min((Stay.Speed or 0) / 100 * SwaySpec.WindPer100, SwaySpec.WindMax))) * Wave
        local v87 = math.rad((Stay.Lift or 0) * SwaySpec.SpoutKick) * Wave
        local v88 = Rig.Sway or {}

        for i = 1, Rig.Count do
            local v89 = Rig.Z[i] * Scale
            local v90 = v89 - v76
            local v91, v92 = Shared.Heave(v90, Stay.BeatClock, v75)
            local v95 = trailAt(Stay, Stay.Arc - v90) * CFrame.new(0, v91 * Wave + v78, 0) * CFrame.Angles(-math.atan(v92 * Wave), 0, 0) * CFrame.new(0, 0, -v89)
            local v96 = v88[i]

            if v96 and Wave > 0 then
                v95 *= Shared.Sway(v96, Stay.BobClock, v85, v87, Scale)
            end

            local v97 = Rig.Flap[i]

            if v97 then
                local v98 = Rig.Side[i]
                local v99 = Rig.Hinge[v98] * Scale

                v95 = v95 * CFrame.new(v99) * CFrame.Angles(0, 0, v98 * v80) * CFrame.new(-v99)

                if v97 == "Tip" then
                    local v100 = Rig.TipHinge[v98] * Scale

                    v95 = v95 * CFrame.new(v100) * CFrame.Angles(0, 0, v98 * v82) * CFrame.new(-v100)
                end
            end

            local v101 = Rig.Rest[i]

            if Scale ~= 1 then
                v101 = CFrame.new(v101.Position * Scale) * v101.Rotation
            end

            CFrames[i] = v95 * v101
        end

        workspace:BulkMoveTo(Rig.Parts, CFrames, Enum.BulkMoveMode.FireCFrameChanged)
    end
end

local function applyScale(p54, p55) -- line: 547
    if not (math.abs(p55.Scale - p55.AppliedScale) < 0.004 * p55.AppliedScale) then
        p55.AppliedScale = p55.Scale
        p54.Model:ScaleTo(p55.BaseScale * p55.Scale)
    end
end

local function setVisible(p56, p57, p58) -- line: 555
    p57.Visible = p58

    local Model = p56.Model

    if p58 then
        Model.Parent = p56.Folder
    else
        Model.Parent = nil
    end
end

function t1.Attach(p59, p60, p61, p62) -- line: 562
    -- upvalues: WhaleEventConfig (copy), t1 (copy)
    local Flight = p60.Flight
    local n3 = 0

    for _, v103 in ipairs(Flight.Drops) do
        n3 = math.max(n3, v103.Time)
    end

    local v105 = Flight.KnotArc[math.min(11, #Flight.KnotArc)]
    local v106 = WhaleEventConfig.Entry()
    local v107, v108

    if v106 and v106.Stay then
        local Leave = v106.Stay.Leave

        if Leave then
            v107 = Leave
            v108 = true
        else
            v108 = false
        end
    else
        v108 = false
    end

    if not v108 then
        v107 = 0
    end

    local t8 = {
        Mode = "Flight",
        Scale = 1,
        AppliedScale = 1,
        Wave = 1,
        Lift = 0,
        Roll = 0,
        Bank = 0,
        Arc = 0,
        TrailStart = 0,
        Visible = true,
        LeaveAt = p62 and p62 - v107,
        TakeOverAt = math.max(p59:TimeAtArc(Flight, v105), n3 + 1.5),
        BaseScale = p60.Model:GetScale(),
        Frames = {},
        Random = Random.new(),
        TrailRates = {}
    }

    p60.Stay = t8
    p60.Shared = p59.Shared

    for v111, v112 in ipairs(p60.FX.Trails) do
        t8.TrailRates[v111] = v112.Rate
    end

    local t9 = {}

    for _, v113 in ipairs(p60.Cues) do
        if not v113.Exit then
            table.insert(t9, v113)
        end
    end

    p60.Cues = t9

    local v114 = p59.Shared.Ghost("WhaleBubbles", Vector3.new(0, 0, 0), p60.Folder)

    v114.Size = Vector3.new(14, 14, 14)
    t8.BubblePart = v114
    t8.Bubbles = p59.Shared.Emitter(v114, {
        Acceleration = Vector3.new(0, 14, 0),
        Texture = p59.Shared.Tex.Bubble,
        Color = ColorSequence.new(Color3.fromRGB(230, 248, 255)),
        Size = p59.Shared.Numbers(0, 1.2, 1, 2.6),
        Transparency = p59.Shared.Numbers(0, 0.3, 1, 1),
        Lifetime = NumberRange.new(1, 1.8),
        Speed = NumberRange.new(4, 10),
        SpreadAngle = Vector2.new(60, 60)
    })

    if t8.TakeOverAt <= p61 then
        t1.Join(p59, p60, p61)
    end
end

function t1.Join(p63, p64, p65) -- line: 623
    -- upvalues: Sea (copy), t1 (copy), t2 (copy), t3 (copy), t5 (copy), seedStraight (copy), takeFrame (copy)
    local Stay = p64.Stay
    local v115 = Stay.Random:NextInteger(1, #t2)
    local v116 = t2[v115]
    local Origin = p64.Shared.Show.Origin
    local v117 = Vector3.new(Origin.X, p64.Flight.WaterY, Origin.Z) + Sea.CAST_RIGHT * v116[1] + Vector3.new(0, 1, 0) * v116[2] + Sea.CAST_AXIS * v116[3]
    local v119 = t2[v115 % #t2 + 1]
    local Origin2 = p64.Shared.Show.Origin
    local v120 = (Vector3.new(Origin2.X, p64.Flight.WaterY, Origin2.Z) + Sea.CAST_RIGHT * v119[1] + Vector3.new(0, 1, 0) * v119[2] + Sea.CAST_AXIS * v119[3] - v117) * Vector3.new(1, 0, 1)
    local CAST_RIGHT = Sea.CAST_RIGHT

    if v120.Magnitude > 1E-04 then
        CAST_RIGHT = v120.Unit
    end

    local v121 = p63.Shared.FrameFrom(v117, CAST_RIGHT, 0)

    Stay.Arc = 0
    seedStraight(Stay, v121)
    takeFrame(p63.Shared, Stay, v121, t3.Cruise)
    Stay.Waypoint = v115 % #t2 + 1
    Stay.Mode = "Patrol"
    Stay.Late = true

    local v122 = 6.283185307179586 * p65 / p63.Shared.Flap.Period

    Stay.BeatClock = p65
    Stay.BobClock = p65
    Stay.FlapPhase = v122
    Stay.NextGesture = t1.Now() + t5.FirstGap
end

function t1.TakeOver(p66, p67, p68) -- line: 642
    -- upvalues: t1 (copy), t3 (copy), t5 (copy), takeFrame (copy), pickWaypoint (copy)
    local Stay, Flight = p67.Stay, p67.Flight
    local v123 = p66:ArcAt(Flight, p68)

    Stay.Arc = v123
    Stay.TrailStart = v123 - 418
    Stay.Frames = table.create(210)

    for i = 1, 210 do
        Stay.Frames[i] = p66:FrameAt(Flight, Stay.TrailStart + (i - 1) * 2)
    end

    Stay.Head = p66:FrameAt(Flight, v123)

    local v124 = (p66:ArcAt(Flight, p68 + 0.1) - v123) / 0.1

    takeFrame(p66.Shared, Stay, Stay.Head, (math.max(v124, t3.Cruise * 0.7)))

    local v126 = 6.283185307179586 * p68 / p66.Shared.Flap.Period

    Stay.BeatClock = p68
    Stay.BobClock = p68
    Stay.FlapPhase = v126
    Stay.Waypoint = pickWaypoint(p67, Stay)
    Stay.Mode = "Patrol"
    Stay.Opening = {
        Clock = 0,
        BaseY = Stay.Pos.Y
    }
    Stay.NextGesture = t1.Now() + 3.5 + t5.FirstGap
end

local function startGesture(p69, p70, p71) -- line: 663
    -- upvalues: Sea (copy), t1 (copy), t5 (copy), pickGesture (copy)
    local v127 = pickGesture(p71)
    local v128 = (p71.Pos - p70.Shared.Show.Origin):Dot(Sea.CAST_AXIS)
    local v129 = if v127 == "Dip" and (v128 < t5.Dip.NearLimit or p71.Dir:Dot(Sea.CAST_AXIS) < -t5.Dip.Inshore) then "Spout" else v127

    p71.LastGesture = v129
    p71.Gesture = {
        Clock = 0,
        Phase = "Down",
        Kind = v129
    }

    if v129 == "Call" then
        p69:Play("Call", 1, 0.9 + 0.15 * p71.Random:NextNumber())
    elseif v129 == "Spout" then
        t1.Gush(p69, p70, 1.2)
    elseif v129 == "Soar" then
        p71.Gesture.Phase = "Climb"
        p71.Gesture.Top = p70.Flight.WaterY + p71.Random:NextNumber(t5.Soar.Top[1], t5.Soar.Top[2])
    end
end

local function stepGesture(p72, p73, p74, p75, p76) -- line: 682
    -- upvalues: Sea (copy), Smoothstep (copy), t1 (copy), t3 (copy), t5 (copy), startGesture (copy)
    local Gesture = p74.Gesture
    local WaterY = p73.Flight.WaterY

    p74.Lift = 0

    if Gesture then
        Gesture.Clock += p75

        local Kind = Gesture.Kind
        local ClimbMax = t3.ClimbMax
        local Dive, v131, v132
        local v130 = p76

        if Kind == "Dip" then
            local Dip = t5.Dip

            v132 = Dip.Pace

            if Gesture.Phase ~= "Up" and (p74.Pos - p73.Shared.Show.Origin):Dot(Sea.CAST_AXIS) < Dip.AbortLimit then
                Gesture.Phase = "Up"
            end

            local v133

            if Gesture.Phase == "Down" then
                v130 = WaterY + Dip.Depth
                Dive = Dip.Dive

                if p74.Pos.Y <= WaterY + Dip.Depth + 12 then
                    local v134 = Gesture.Clock + Dip.Hold

                    Gesture.Phase = "Hold"
                    Gesture.HoldUntil = v134
                end

                v133 = false
            elseif Gesture.Phase == "Hold" then
                v130 = WaterY + Dip.Depth
                Dive = Dip.Dive

                if Gesture.Clock >= Gesture.HoldUntil then
                    Gesture.Phase = "Up"
                end

                v133 = false
            else
                Dive = Dip.Burst
                v133 = p74.Pos.Y > p76 - 15
            end

            v131 = v133 or Gesture.Clock > Dip.MaxTime
        else
            Dive = ClimbMax

            if Kind == "Roll" then
                local v135 = Gesture.Clock / t5.Roll.Time

                p74.Roll = 6.283185307179586 * Smoothstep(v135)

                if v135 >= 1 then
                    v131 = true
                    p74.Roll = 0
                else
                    v131 = false
                end

                v132 = 1
            elseif Kind == "Call" then
                local v136 = Gesture.Clock / t5.Call.Time

                v130 = p76 + t5.Call.Lift * math.sin(3.141592653589793 * math.clamp(v136, 0, 1))
                p74.Lift = math.sin(3.141592653589793 * math.clamp(v136, 0, 1)) * 0.6
                v131 = v136 >= 1
                v132 = 1
            elseif Kind == "Spout" then
                local v139 = Gesture.Clock / t5.Spout.Time

                p74.Lift = math.sin(3.141592653589793 * math.clamp(v139, 0, 1))
                v131 = v139 >= 1
                v132 = 1
            elseif Kind == "Soar" then
                local Soar = t5.Soar
                local Top, Climb, GlidePace, v141

                if Gesture.Phase == "Climb" then
                    Top = Gesture.Top
                    Climb = Soar.Climb
                    p74.Lift = 0.5

                    if p74.Pos.Y >= Gesture.Top - 15 then
                        local v142 = Gesture.Clock + Soar.Glide

                        Gesture.Phase = "Glide"
                        Gesture.GlideUntil = v142
                        p72:Play("Call", 1, 0.85 + 0.1 * p74.Random:NextNumber())
                        t1.Gush(p72, p73, 1.2)
                    end

                    v141 = false
                    GlidePace = 1
                elseif Gesture.Phase == "Glide" then
                    Climb = ClimbMax
                    Top = Gesture.Top
                    GlidePace = Soar.GlidePace
                    p74.Lift = 0.3

                    if Gesture.Clock >= Gesture.GlideUntil then
                        Gesture.Phase = "Dive"
                    end

                    v141 = false
                else
                    Climb = Soar.Dive
                    GlidePace = Soar.DivePace
                    v141 = p74.Pos.Y < p76 + 15
                    Top = p76
                end

                Dive = Climb
                v131 = v141 or Gesture.Clock > Soar.MaxTime
                v130 = Top
                v132 = GlidePace
            else
                v131 = false
                v132 = 1
            end
        end

        if v131 then
            p74.Gesture = nil
            p74.Roll = 0
            p74.NextGesture = t1.Now() + p74.Random:NextNumber(t5.Gap[1], t5.Gap[2])
        end

        return v130, v132, Dive
    end

    if t1.Now() >= (p74.NextGesture or 1e999) then
        startGesture(p72, p73, p74)
    end

    return p76, 1, t3.ClimbMax
end

local function stepOpening(p77, p78, p79, p80) -- line: 767
    -- upvalues: t1 (copy)
    local Opening = p79.Opening

    if not Opening then
        return
    end

    Opening.Clock += p80

    if not Opening.Called and Opening.Clock >= 1.2 then
        Opening.Called = true
        p77:Play("Call", 1.3, 0.85)
        p77:Announce("The Blossomisle Whale is staying! Catch it!")
    end

    if not Opening.Spouted and Opening.Clock >= 2.8 then
        Opening.Spouted = true
        t1.Gush(p77, p78, 1.6)
    end

    if Opening.Clock >= 7 then
        p79.Opening = nil
    end
end

local function stepPatrol(p81, p82, p83, p84) -- line: 787
    -- upvalues: Sea (copy), t2 (copy), t3 (copy), t4 (copy), steer (copy), stepGesture (copy)
    local v143 = t2[p83.Waypoint]
    local Origin = p82.Shared.Show.Origin
    local v144 = Vector3.new(Origin.X, p82.Flight.WaterY, Origin.Z) + Sea.CAST_RIGHT * v143[1] + Vector3.new(0, 1, 0) * v143[2] + Sea.CAST_AXIS * v143[3]
    local v145 = (v144 - p83.Pos) * Vector3.new(1, 0, 1)

    if v145.Magnitude < t3.Switch then
        p83.Waypoint = p83.Waypoint % #t2 + 1

        local v146 = t2[p83.Waypoint]
        local Origin = p82.Shared.Show.Origin

        v144 = Vector3.new(Origin.X, p82.Flight.WaterY, Origin.Z) + Sea.CAST_RIGHT * v146[1] + Vector3.new(0, 1, 0) * v146[2] + Sea.CAST_AXIS * v146[3]
        v145 = (v144 - p83.Pos) * Vector3.new(1, 0, 1)
    end

    local Y = v144.Y

    if p83.Opening then
        Y += 60 * math.sin(3.141592653589793 * math.clamp(p83.Opening.Clock / 7, 0, 1))
    end

    local v149, v150, v151 = stepGesture(p81, p82, p83, p84, Y)
    local Dir = p83.Dir

    if v145.Magnitude > 1E-04 then
        Dir = v145.Unit
    end

    steer(p83, p84, Dir, t3.Cruise * v150, if p83.Speed > t3.Cruise * 1.5 then t4 else t3)

    local v156 = math.clamp((v149 - p83.Pos.Y) * t3.ClimbStiff, -v151, v151)
    local v157 = t3.ClimbAccel * p84

    p83.VY = p83.VY + math.clamp((v156 - p83.VY) * (1 - math.exp(-t3.ClimbRate * p84)), -v157, v157)
end

local function escortSpot(p85, p86, p87, p88) -- line: 805
    -- upvalues: t6 (copy)
    local v162 = p87.Sub and p87.Sub.ThrowCamera
    local v163 = if v162 then v162.SIDE_DISTANCE * (v162.ZoomScale or 1) else 20
    local Cast = p86.Cast
    local v165 = math.clamp(v163 * t6.FarPerSide, t6.FarMin, t6.FarMax)
    local v167 = math.clamp(v163 * t6.BehindPerSide, t6.BehindMin, t6.BehindMax)
    local v168 = p88 + Cast.Far * v165 - Cast.Axis * v167
    local v171 = math.max(p88.Y + t6.Up, p85.Flight.WaterY + t6.MinAltitude)

    return (Vector3.new(v168.X, v171, v168.Z))
end

local function stepEscort(p89, p90, p91, p92, p93) -- line: 816
    -- upvalues: t3 (copy), t6 (copy), trailAt (copy), seedStraight (copy), takeFrame (copy), steer (copy), stepPatrol (copy), escortSpot (copy)
    local HangPoint = p93.HangPoint

    if not HangPoint then
        stepPatrol(p89, p90, p91, p92)

        return
    end

    if p91.LastBait then
        local v172 = (HangPoint - p91.LastBait) / math.max(p92, 0.001)

        p91.BaitVel = (p91.BaitVel or v172):Lerp(v172, 1 - math.exp(-t6.BaitRate * p92))
    end

    p91.LastBait = HangPoint

    local v175 = p91.BaitVel or Vector3.new(0, 0, 0)
    local v176 = escortSpot(p90, p91, p93, HangPoint)
    local Position, v177

    if not p91.Cast.Joined then
        p91.Cast.Joined = true
        Position = trailAt(p91, p91.Arc - p90.Rig.Length * 0.5).Position

        if (v176 - p91.Pos).Magnitude > t6.Snap then
            local Pos = p91.Pos
            local CurrentCamera = workspace.CurrentCamera

            if CurrentCamera then
                local v178

                v178, v177 = CurrentCamera:WorldToViewportPoint(Pos)

                if v177 then
                    v177 = v178.Z > 0 and v178.Z < 2500
                end
            else
                v177 = false
            end

            if not v177 then
                local CurrentCamera = workspace.CurrentCamera
                local v179

                if CurrentCamera then
                    local v180

                    v180, v179 = CurrentCamera:WorldToViewportPoint(Position)

                    if v179 then
                        v179 = v180.Z > 0 and v180.Z < 2500
                    end
                else
                    v179 = false
                end

                if not v179 then
                    local v181 = v175 * Vector3.new(1, 0, 1)
                    local Axis = p91.Cast.Axis

                    if v181.Magnitude > 1E-04 then
                        Axis = v181.Unit
                    end

                    local v182 = p89.Shared.FrameFrom(v176 - Axis * 250, Axis, 0)

                    seedStraight(p91, v182)
                    takeFrame(p89.Shared, p91, v182, (v175 * Vector3.new(1, 0, 1)).Magnitude)
                end
            end
        end
    end

    local v183 = v175 + (v176 - p91.Pos) * t6.Gain
    local v185 = math.max((v175 * Vector3.new(1, 0, 1)).Magnitude * t6.Over, t6.SpeedMin)
    local v186 = v183 * Vector3.new(1, 0, 1)

    if v185 < v186.Magnitude then
        v186 = v186.Unit * v185
    end

    local Dir = p91.Dir

    if v186.Magnitude > 1E-04 then
        Dir = v186.Unit
    end

    steer(p91, p92, Dir, v186.Magnitude, t6)

    local v187 = math.max(p91.Speed, t3.Cruise) * t6.ClimbShare
    local v191 = (math.clamp(v183.Y, -v187, v187) - p91.VY) * (1 - math.exp(-t6.ClimbRate * p92))

    p91.VY = p91.VY + math.clamp(v191, -t6.ClimbAccel * p92, t6.ClimbAccel * p92)
end

local function stepWater(p94, p95, p96, p97, p98) -- line: 853
    -- upvalues: t3 (copy), t6 (copy), trailAt (copy), seedStraight (copy), takeFrame (copy), steer (copy)
    local Cast = p96.Cast
    local v194 = p98.HangPoint or Cast.Landing
    local v195 = p98.ActiveLanding or Cast.Landing
    local v196 = Vector3.new(v195.X, 0, v195.Z) + Cast.Far * Vector3.new(1, 0, 1) * 190 * 1.15
    local WaterY = p95.Flight.WaterY
    local Position, v197

    if not Cast.Joined then
        Cast.Joined = true
        Position = trailAt(p96, p96.Arc - p95.Rig.Length * 0.5).Position

        if (p96.Pos * Vector3.new(1, 0, 1) - v196).Magnitude > t6.Snap then
            local Pos = p96.Pos
            local CurrentCamera = workspace.CurrentCamera

            if CurrentCamera then
                local v198

                v198, v197 = CurrentCamera:WorldToViewportPoint(Pos)

                if v197 then
                    v197 = v198.Z > 0 and v198.Z < 2500
                end
            else
                v197 = false
            end

            if not v197 then
                local CurrentCamera = workspace.CurrentCamera
                local v199

                if CurrentCamera then
                    local v200

                    v200, v199 = CurrentCamera:WorldToViewportPoint(Position)

                    if v199 then
                        v199 = v200.Z > 0 and v200.Z < 2500
                    end
                else
                    v199 = false
                end

                if not v199 then
                    local v201 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), 1.5707963267948966):VectorToWorldSpace(Cast.Far * Vector3.new(1, 0, 1))
                    local v202 = v196 - Cast.Far * Vector3.new(1, 0, 1) * 190
                    local v205 = math.min(v194.Y - 10, WaterY - 45)
                    local FrameFrom = p94.Shared.FrameFrom
                    local v206 = Vector3.new(v202.X, v205, v202.Z)
                    local Axis = Cast.Axis

                    if v201.Magnitude > 1E-04 then
                        Axis = v201.Unit
                    end

                    local v207 = FrameFrom(v206, Axis, 0)

                    seedStraight(p96, v207)
                    takeFrame(p94.Shared, p96, v207, 70)
                    p96.HeadUnder = true
                    p96.TailUnder = true
                end
            end
        end
    end

    local v208 = p96.Pos * Vector3.new(1, 0, 1) - v196
    local v209 = if v208.Magnitude > 1 then math.atan2(v208.Z, v208.X) else math.atan2(-Cast.Far.Z, -Cast.Far.X)
    local v216 = v196 + Vector3.new(math.cos(v209 + 0.7), 0, (math.sin(v209 + 0.7))) * 190
    local v219 = math.min(v194.Y - 10, WaterY - 45)
    local v220 = if p96.Speed > 140 then 1500 else 120
    local v221 = (v216 - p96.Pos) * Vector3.new(1, 0, 1)
    local Dir = p96.Dir

    if v221.Magnitude > 1E-04 then
        Dir = v221.Unit
    end

    steer(p96, p97, Dir, 70, {
        TurnMax = 1.1,
        LatAccel = 120,
        Accel = v220
    })

    local v223 = math.clamp((v219 - p96.Pos.Y) * t3.ClimbStiff, -140, 140)
    local v224 = 300 * p97

    p96.VY = p96.VY + math.clamp((v223 - p96.VY) * (1 - math.exp(-3 * p97)), -v224, v224)
end

local function handOffFrames(p99, _, p101, p102) -- line: 886
    local v229 = CFrame.lookAt(Vector3.new(0, 0, 0), p101.FinalDir)
    local v230 = CFrame.new(p102 - v229:VectorToWorldSpace(p101.Mouth)) * v229

    return v230, v230 * CFrame.new(0, 0, p99.Rig.Front * p101.FishScale)
end

function t1.TintIn(p103) -- line: 893
    -- upvalues: TweenService (copy), Lighting (copy), t7 (copy)
    if p103.BossTint then
        return
    end

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

    ColorCorrectionEffect.Name = "WhaleBossTint"
    ColorCorrectionEffect.TintColor = Color3.new(1, 1, 1)
    ColorCorrectionEffect.Parent = Lighting
    p103.BossTint = ColorCorrectionEffect
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(t7.TintIn, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        TintColor = t7.Tint,
        Saturation = t7.TintSaturation
    }):Play()
end

function t1.TintOut(p104) -- line: 908
    -- upvalues: TweenService (copy), Debris (copy), t7 (copy)
    local BossTint = p104.BossTint

    p104.BossTint = nil

    if BossTint then
        TweenService:Create(BossTint, TweenInfo.new(t7.TintOut, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Saturation = 0,
            TintColor = Color3.new(1, 1, 1)
        }):Play()
        Debris:AddItem(BossTint, t7.TintOut + 0.1)
    end
end

local function releaseAim(p105, p106) -- line: 921
    local v231 = p105.Controllers and p105.Controllers.ThrowCinematic

    if p106 and v231 and p106.AimWasLocked ~= nil then
        v231.AimLocked = p106.AimWasLocked
        p106.AimWasLocked = nil
    end
end

local function releaseNet(p107, p108) -- line: 932
    -- upvalues: Debris (copy), t7 (copy)
    local v232

    if not p108 or p108.Released then
        return
    else
        p108.Released = true
        v232 = p107.Controllers and p107.Controllers.ThrowCinematic
    end

    local v234 = v232 and v232.Sub and v232.Sub.ThrowCamera

    if v234 and p108.Glanced then
        v234:EncounterLook(0, 0, t7.Glance.Out)
    end

    v232 = v232 and v232.Sub and v232.Sub.FishSchool

    if v232 then
        v232:Lure(nil)
    end

    for _, v235 in ipairs({
            p108.NetBubbles,
            p108.Petals
        }) do
        if v235 then
            v235.Rate = 0
        end
    end

    for _, v236 in ipairs({
            p108.NetHost,
            p108.PetalHost
        }) do
        if v236 then
            Debris:AddItem(v236, 4)
        end
    end
end

local function buildNet(p109, p110, p111) -- line: 959
    -- upvalues: Players (copy), t7 (copy)
    local Shared = p109.Shared
    local v237 = Players.LocalPlayer and ({
        High = 1,
        Medium = 0.6,
        Low = 0.35
    })[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1

    p110.Tier = v237
    p110.NetHost = Shared.Ghost("WhaleNet", p111, p109:FXFolder())
    p110.NetHost.Size = Vector3.new(2, 2, 2)
    p110.NetBubbles = Shared.Emitter(p110.NetHost, {
        Acceleration = Vector3.new(0, 9, 0),
        Texture = Shared.Tex.Bubble,
        Color = ColorSequence.new(Color3.fromRGB(235, 250, 255)),
        Size = Shared.Numbers(0, 0.5, 0.5, 1.3, 1, 1.9),
        Transparency = Shared.Numbers(0, 0.15, 0.8, 0.35, 1, 1),
        Lifetime = NumberRange.new(1.6, 2.6),
        Speed = NumberRange.new(5, 11),
        SpreadAngle = Vector2.new(14, 14),
        EmissionDirection = Enum.NormalId.Top
    })
    p110.PetalHost = Shared.Ghost("WhalePetals", p111 + Vector3.new(0, 26, 0), p109:FXFolder())
    p110.PetalHost.Size = Vector3.new(34, 1, 30)
    p110.Petals = Shared.Emitter(p110.PetalHost, {
        Acceleration = Vector3.new(0, -1.2, 0),
        Drag = 0.6,
        Texture = Shared.Tex.Petal,
        Color = Shared.PetalColor,
        Size = Shared.Numbers(0, 0.9, 1, 0.6),
        Transparency = Shared.Numbers(0, 0.15, 0.8, 0.3, 1, 1),
        Lifetime = NumberRange.new(3, 4.2),
        Speed = NumberRange.new(1.5, 4),
        SpreadAngle = Vector2.new(30, 30),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-140, 140),
        EmissionDirection = Enum.NormalId.Bottom
    })
    p110.Petals.Rate = t7.Petals.Rate * v237
end

function t1.StartEncounter(p112, p113, p114, p115) -- line: 995
    -- upvalues: Sea (copy), t1 (copy), buildNet (copy)
    p114.Mode = "Encounter"
    p114.Gesture = nil
    p114.Roll = 0
    p114.Lift = 0
    p114.Encounter = {
        Phase = "Net",
        Clock = 0,
        NextTremble = 0,
        Cues = {},
        AimWasLocked = p115.AimLocked == true
    }
    p115.AimLocked = true

    local Encounter, Cast = p114.Encounter, p114.Cast
    local v238 = p115.HangPoint or Cast.Landing
    local v239 = p115.ActiveLanding or Cast.Landing

    Encounter.Column = Vector3.new(v239.X, v238.Y, v239.Z)

    local v240 = Cast.Far * Vector3.new(1, 0, 1)
    local v241 = -Sea.CAST_RIGHT

    Encounter.Far = if v240.Magnitude > 1E-04 then v240.Unit else v241
    Encounter.Right = Encounter.Far:Cross((Vector3.new(0, 1, 0))).Unit

    local v242 = p115.Sub and p115.Sub.FishSchool
    local v243 = v242 and v242:BossFish()

    v243 = v243 and v243.model and v243.model.PrimaryPart

    local Z2 = v243 and v243.Size.Z or p113.Rig.Length * 0.12

    Encounter.FishScale = Z2 / p113.Rig.Length

    local BaitAttachment = v243 and v243:FindFirstChild("BaitAttachment")

    if not (BaitAttachment and BaitAttachment:IsA("Attachment")) then
        Encounter.Mouth = Vector3.new(0, 0, -Z2 / 2)
    else
        Encounter.Mouth = BaitAttachment.Position
    end

    Encounter.Hang = v238
    Encounter.Tall = p113.Model:GetExtentsSize().Y / math.max(p114.Scale or 1, 0.001)

    local v246 = v242 and v242.SpawnCtx

    if not (v246 and v246.bottom) then
        Encounter.Floor = v238.Y - 3
    else
        Encounter.Floor = v246.bottom.Y
    end

    Encounter.Surface = p113.Flight.WaterY
    buildNet(p112, Encounter, v238)
    t1.TintIn(p112)
    p112:Play("Call", 0.85, 0.75)
    p115:BaitTug((Vector3.new(0, -2, 0)))
end

local function cue(p116, p117, p118) -- line: 1026
    if p116.Cues[p117] or p116.Clock < p118 then
        return false
    end

    p116.Cues[p117] = true

    return true
end

local function circleAt(p119, p120, p121) -- line: 1036
    -- upvalues: Smoothstep (copy), lerp (copy), t7 (copy)
    local v247 = Smoothstep((p120 - t7.CircleAt) / (t7.LungeAt - t7.CircleAt))
    local v250 = lerp(t7.Across[1], t7.Across[2], v247)
    local v252 = t7.From + t7.Spin * math.max(p120 - t7.CircleAt, 0)
    local v253 = p119.Column + p119.Far * t7.Back + p119.Right * (math.cos(v252) * v250) + p119.Far * (math.sin(v252) * t7.Deep)
    local v254 = p119.Tall * p121
    local v260 = math.clamp(p119.Hang.Y + t7.Lift, p119.Floor + v254 * 0.3, (math.max(p119.Surface - v254 * 0.75, p119.Floor + v254 * 0.3)))

    return (Vector3.new(v253.X, v260, v253.Z))
end

local function stepEncounter(p122, p123, p124, p125, p126) -- line: 1047
    -- upvalues: Debris (copy), Smoothstep (copy), lerp (copy), t3 (copy), t7 (copy), steer (copy), handOffFrames (copy), circleAt (copy)
    local Encounter, Cast = p124.Encounter, p124.Cast

    Encounter.Clock += p125

    local Clock = Encounter.Clock
    local v261 = p126.HangPoint or Cast.Landing
    local v262 = p126.Sub and p126.Sub.FishSchool
    local v263 = p126.Sub and p126.Sub.ThrowCamera

    if p126.AimOffset then
        p126.AimOffset = p126.AimOffset * math.exp(-t7.AimCenterRate * p125)
    end

    if Encounter.NextTremble <= Clock and Encounter.Phase ~= "Done" then
        Encounter.NextTremble = Clock + t7.TremblePeriod
        p126:BaitTug((Vector3.new(0, -t7.TrembleTug, 0)))
    end

    if not (t7.CircleAt <= Clock and Clock < t7.BreathAt) then
        if Encounter.NetBubbles.Rate > 0 then
            Encounter.NetBubbles.Rate = 0
        end
    else
        local v266 = Clock - t7.CircleAt
        local v267 = t7.Net.Spin * v266
        local v270 = math.min(Encounter.Floor + 1.5 + t7.Net.Rise * v266, v261.Y + 30)

        Encounter.NetHost.CFrame = CFrame.new(Vector3.new(v261.X, v270, v261.Z) + Encounter.Right * (math.cos(v267) * t7.Net.Radius) + Encounter.Far * (math.sin(v267) * t7.Net.Radius))
        Encounter.NetBubbles.Rate = t7.Net.Rate * Encounter.Tier
    end

    if not (Encounter.Cues.Herd or Encounter.Clock < 0.4) then
        Encounter.Cues.Herd = true

        if v262 then
            v262:Lure(Vector3.new(v261.X, v261.Y + 2, v261.Z), nil, {
                Spread = 3.141592653589793,
                Orbit = t7.Herd.Orbit,
                Radius = t7.Herd.Radius
            })
        end
    end

    local CircleAt = t7.CircleAt

    if not (Encounter.Cues.Net or Encounter.Clock < CircleAt) then
        Encounter.Cues.Net = true
        p122:Play("Geyser", 0.55, 0.35)
        p126:BaitTug((Vector3.new(0, 1.5, 0)))
    end

    local CallAt = t7.CallAt

    if not (Encounter.Cues.Call or Encounter.Clock < CallAt) then
        Encounter.Cues.Call = true
        p122:Play("Call", 1, 0.95)
        p126:BaitTug((Vector3.new(0, 2, 0)))

        if v263 then
            v263:EncounterLook(0, t7.Glance.Yaw, t7.Glance.In)
            Encounter.Glanced = true
        end
    end

    local BreathAt = t7.BreathAt

    if not (Encounter.Cues.Breath or Encounter.Clock < BreathAt) then
        Encounter.Cues.Breath = true
        Encounter.Petals.Rate = 0
    end

    local LungeAt = t7.LungeAt

    if not (Encounter.Cues.Lunge or Encounter.Clock < LungeAt) then
        Encounter.Cues.Lunge = true
        Encounter.LungeFrom = p124.Pos

        local v272 = (v261 - p124.Pos) * Vector3.new(1, 0, 1)
        local v273 = -Encounter.Right

        Encounter.FinalDir = if v272.Magnitude > 1E-04 then v272.Unit else v273

        for _ = 1, 3 do
            local _, v274 = handOffFrames(p123, p124, Encounter, v261)
            local v275 = (v274.Position - p124.Pos) * Vector3.new(1, 0, 1)
            local FinalDir = Encounter.FinalDir

            Encounter.FinalDir = if v275.Magnitude > 1E-04 then v275.Unit else FinalDir
        end

        if v262 then
            local Column = Encounter.Column

            v262:Scatter(v261, t7.BurstRate, function(_, p128) -- line: 1101
                -- upvalues: Encounter (copy), Column (copy)
                local v276 = (p128 - Column) * Vector3.new(1, 0, 1)
                local Right = Encounter.Right

                if v276.Magnitude > 1E-04 then
                    Right = v276.Unit
                end

                return Right + Vector3.new(0, 0.4, 0)
            end)
        end

        local v277 = p122.Shared.Ghost("WhaleBurst", v261, p122:FXFolder())

        v277.Size = Vector3.new(10, 10, 10)
        Debris:AddItem(v277, 4)
        Encounter.Burst = v277

        local Tier = Encounter.Tier
        local v278 = p122.Shared.Emitter(v277, {
            Acceleration = Vector3.new(0, 12, 0),
            Texture = p122.Shared.Tex.Bubble,
            Color = ColorSequence.new(Color3.fromRGB(235, 250, 255)),
            Size = p122.Shared.Numbers(0, 0.8, 1, 2.2),
            Transparency = p122.Shared.Numbers(0, 0.2, 1, 1),
            Lifetime = NumberRange.new(0.8, 1.7),
            Speed = NumberRange.new(10, 26),
            SpreadAngle = Vector2.new(180, 180)
        })

        v278:Emit((math.max(1, (math.floor(t7.Bubbles * Tier)))))
        Encounter.BurstBubbles = v278

        local v281 = p122.Shared.Emitter(v277, {
            Drag = 1.4,
            Texture = p122.Shared.Tex.Petal,
            Color = p122.Shared.PetalColor,
            Size = p122.Shared.Numbers(0, 1.3, 1, 0.8),
            Transparency = p122.Shared.Numbers(0, 0.2, 1, 1),
            Lifetime = NumberRange.new(1.2, 2.2),
            Speed = NumberRange.new(10, 22),
            SpreadAngle = Vector2.new(35, 35),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-120, 120),
            EmissionDirection = Enum.NormalId.Top
        })

        v281:Emit((math.max(1, (math.floor(26 * Tier)))))
        Encounter.BurstPetals = v281
        p122:Play("Geyser", 0.8, 0.8)
        p122:Play("Spout", 0.7, 0.7)
        p126:BaitTug((Vector3.new(0, 5, 0)))
        p126.BiteTwangAt = os.clock()

        if v263 and Encounter.Glanced then
            v263:EncounterLook(0, 0, t7.Glance.Out)
        end
    end

    local EngulfAt = t7.EngulfAt

    if not (Encounter.Cues.Engulf or Encounter.Clock < EngulfAt) then
        Encounter.Cues.Engulf = true

        if Encounter.BurstBubbles then
            Encounter.Burst.CFrame = CFrame.new(v261)
            Encounter.BurstBubbles:Emit((math.max(1, (math.floor(t7.Bubbles * Encounter.Tier)))))
        end

        p122:Play("Thunk", 0.9, 0.5)
    end

    local BloomAt = t7.BloomAt

    if not (Encounter.Cues.Bloom or Encounter.Clock < BloomAt) then
        Encounter.Cues.Bloom = true

        if Encounter.BurstPetals then
            Encounter.Burst.CFrame = CFrame.new(v261 + Vector3.new(0, 4, 0))
            Encounter.BurstPetals:Emit((math.max(1, (math.floor(t7.Petals.Bloom * Encounter.Tier)))))
        end

        p122:Play("Call", 1.15, 0.8)
    end

    local Pos = p124.Pos
    local Dir

    if Clock < t7.LungeAt then
        p124.Scale = Encounter.FishScale * t7.CircleSize
        p124.Wave = 1

        local v288 = circleAt(Encounter, Clock, p124.Scale)

        if Clock < t7.CircleAt then
            local v289 = (v288 - p124.Pos) * Vector3.new(1, 0, 1)
            local Dir = p124.Dir

            if v289.Magnitude > 1E-04 then
                Dir = v289.Unit
            end

            steer(p124, p125, Dir, 160, {
                TurnMax = 1.6,
                LatAccel = 260,
                Accel = 260
            })

            local v291 = math.clamp((v288.Y - p124.Pos.Y) * t3.ClimbStiff, -120, 120)
            local v292 = 300 * p125

            p124.VY = p124.VY + math.clamp((v291 - p124.VY) * (1 - math.exp(-4 * p125)), -v292, v292)

            local v299 = p124.Dir * p124.Speed * p125 + Vector3.new(0, p124.VY * p125, 0)

            p124.Pos += v299

            local _ = v299.Magnitude
        else
            p124.Pos = v288 + (p124.Pos - v288) * math.exp(-t7.Catch * p125)
        end

        p124.Bank = lerp(p124.Bank, t7.Bank, 1 - math.exp(p125 * -2))

        local v304 = p124.Pos - Pos

        Dir = p124.Dir

        if v304.Magnitude > 1E-04 then
            Dir = v304.Unit
        end
    else
        local _, v305 = handOffFrames(p123, p124, Encounter, v261)
        local v307 = math.clamp((Clock - t7.LungeAt) / (t7.EngulfAt - t7.LungeAt), 0, 1)

        p124.Pos = Encounter.LungeFrom:Lerp(v305.Position, 1 - (1 - v307) ^ t7.Ease)

        if v307 >= 1 then
            p124.Pos = v305.Position
        end

        p124.Bank = p124.Bank * math.exp(p125 * -6)

        local v309 = Smoothstep((Clock - t7.EngulfAt) / (t7.BloomAt - t7.EngulfAt))

        if Clock < t7.EngulfAt then
            p124.Scale = lerp(Encounter.FishScale * t7.CircleSize, Encounter.FishScale * t7.LungeSize, Smoothstep(v307))
        else
            p124.Scale = lerp(Encounter.FishScale * t7.LungeSize, Encounter.FishScale, v309)
        end

        p124.Wave = 1 - v309

        if v307 >= 1 then
            Dir = Encounter.FinalDir
        else
            local v313 = p124.Pos - Pos

            Dir = Encounter.FinalDir

            if v313.Magnitude > 1E-04 then
                Dir = v313.Unit
            end
        end
    end

    local Magnitude = (p124.Pos - Pos).Magnitude

    p124.Speed = Magnitude / math.max(p125, 0.001)

    local v314 = Dir * Vector3.new(1, 0, 1)
    local Dir2 = p124.Dir

    p124.Dir = if v314.Magnitude > 1E-04 then v314.Unit else Dir2
    p124.VY = 0

    if not (t7.RevealAt <= Clock) then
        return false, Dir, Magnitude
    end

    Encounter.Phase = "Done"
    p124.Bank = 0
    p124.Scale = Encounter.FishScale
    p124.Wave = 0

    local _, v315 = handOffFrames(p123, p124, Encounter, v261)

    p124.Pos = v315.Position

    local v316 = Encounter.FinalDir * Vector3.new(1, 0, 1)
    local Dir3 = p124.Dir

    p124.Dir = if v316.Magnitude > 1E-04 then v316.Unit else Dir3

    return true, Encounter.FinalDir, Magnitude
end

function t1.HandOff(p129, p130, p131, p132) -- line: 1213
    -- upvalues: t1 (copy), handOffFrames (copy), releaseNet (copy)
    local Encounter = p131.Encounter
    local v317 = p132.Sub and p132.Sub.FishSchool
    local v319 = handOffFrames(p130, p131, Encounter, p132.HangPoint or Encounter.Hang)

    p131.HandedFish = v317 and v317:BossFish()
    releaseNet(p129, Encounter)

    if v317 then
        v317:RevealBoss(p131.Cast.Far, v319)
    end

    local v320 = p129.Controllers and p129.Controllers.ThrowCinematic

    if Encounter and v320 and Encounter.AimWasLocked ~= nil then
        v320.AimLocked = Encounter.AimWasLocked
        Encounter.AimWasLocked = nil
    end

    t1.TintOut(p129)
    p131.Visible = false
    p130.Model.Parent = nil
    p131.Mode = "Gone"
end

function t1.Reappear(p133, p134, p135, p136) -- line: 1231
    -- upvalues: Sea (copy), t1 (copy), t2 (copy), t3 (copy), t5 (copy), seedStraight (copy), takeFrame (copy), pickWaypoint (copy)
    p135.Scale = 1
    p135.Wave = 1

    if not (math.abs(p135.Scale - p135.AppliedScale) < 0.004 * p135.AppliedScale) then
        p135.AppliedScale = p135.Scale
        p134.Model:ScaleTo(p135.BaseScale * p135.Scale)
    end

    local WaterY = p134.Flight.WaterY
    local v322

    if p136 then
        v322 = p136
    else
        local v323 = t2[1]
        local Origin = p134.Shared.Show.Origin

        v322 = Vector3.new(Origin.X, p134.Flight.WaterY, Origin.Z) + Sea.CAST_RIGHT * v323[1] + Vector3.new(0, 1, 0) * v323[2] + Sea.CAST_AXIS * v323[3]
    end

    local v325 = Vector3.new(v322.X, WaterY - 120, v322.Z) - Sea.CAST_RIGHT * 420

    p135.Waypoint = 1

    local v326 = t2[1]
    local Origin = p134.Shared.Show.Origin
    local v327 = (Vector3.new(Origin.X, p134.Flight.WaterY, Origin.Z) + Sea.CAST_RIGHT * v326[1] + Vector3.new(0, 1, 0) * v326[2] + Sea.CAST_AXIS * v326[3] - v325) * Vector3.new(1, 0, 1)
    local CAST_AXIS = Sea.CAST_AXIS

    if v327.Magnitude > 1E-04 then
        CAST_AXIS = v327.Unit
    end

    local v328 = p133.Shared.FrameFrom(v325, CAST_AXIS, 0)

    seedStraight(p135, v328)
    takeFrame(p133.Shared, p135, v328, t3.Cruise)
    p135.HeadUnder = true
    p135.TailUnder = true
    p135.Mode = "Patrol"
    p135.Waypoint = pickWaypoint(p134, p135)
    p135.NextGesture = t1.Now() + t5.FirstGap
    p135.Visible = true
    p134.Model.Parent = p134.Folder
end

function t1.CastEnded(p137, p138, p139, p140) -- line: 1249
    -- upvalues: BossEventConfig (copy), WhaleEventConfig (copy), t1 (copy), t5 (copy), pickWaypoint (copy), releaseNet (copy)
    local Encounter = p139.Encounter

    if Encounter then
        releaseNet(p137, Encounter)

        local v329 = p137.Controllers and p137.Controllers.ThrowCinematic

        if Encounter and v329 and Encounter.AimWasLocked ~= nil then
            v329.AimLocked = Encounter.AimWasLocked
            Encounter.AimWasLocked = nil
        end

        t1.TintOut(p137)
        p139.Encounter = nil
    end

    if p139.Forced then
        t1.Finish(p137, p138, p139, true)
    elseif p139.Mode == "Gone" then
        local HandedFish = p139.HandedFish

        p139.HandedFish = nil

        if not (HandedFish and HandedFish.caught) then
            t1.Reappear(p137, p138, p139, p140 and p140.Landing)
        else
            BossEventConfig.MarkStayCaught(WhaleEventConfig.EventName)
            t1.Finish(p137, p138, p139, true)
        end
    elseif p139.Mode == "Encounter" then
        t1.Reappear(p137, p138, p139, p140 and p140.Landing)
    elseif p139.Mode ~= "Leave" and p139.Mode ~= "Done" then
        p139.Mode = "Patrol"
        p139.Waypoint = pickWaypoint(p138, p139)
        p139.NextGesture = t1.Now() + t5.FirstGap
        t1.Home(p137, p138, p139)
    end
end

function t1.Home(p141, p142, p143) -- line: 1289
    -- upvalues: Sea (copy), t2 (copy), t3 (copy), trailAt (copy), seedStraight (copy), takeFrame (copy)
    local Origin = p142.Shared.Show.Origin

    if (p143.Pos - Origin):Dot(Sea.CAST_AXIS) < 1200 then
        return
    end

    local Position = trailAt(p143, p143.Arc - p142.Rig.Length * 0.5).Position
    local Pos = p143.Pos
    local CurrentCamera = workspace.CurrentCamera
    local v330

    if CurrentCamera then
        local v331

        v331, v330 = CurrentCamera:WorldToViewportPoint(Pos)

        if v330 then
            v330 = v331.Z > 0 and v331.Z < 2500
        end
    else
        v330 = false
    end

    if v330 then
        return
    end

    local CurrentCamera2 = workspace.CurrentCamera
    local v332

    if CurrentCamera2 then
        local v333

        v333, v332 = CurrentCamera2:WorldToViewportPoint(Position)

        if v332 then
            v332 = v333.Z > 0 and v333.Z < 2500
        end
    else
        v332 = false
    end

    if not v332 then
        local v334 = p143.Random:NextInteger(1, #t2)
        local v335 = t2[v334]
        local Origin = p142.Shared.Show.Origin
        local v336 = Vector3.new(Origin.X, p142.Flight.WaterY, Origin.Z) + Sea.CAST_RIGHT * v335[1] + Vector3.new(0, 1, 0) * v335[2] + Sea.CAST_AXIS * v335[3]
        local v338 = t2[v334 % #t2 + 1]
        local Origin2 = p142.Shared.Show.Origin
        local v339 = Vector3.new(Origin2.X, p142.Flight.WaterY, Origin2.Z) + Sea.CAST_RIGHT * v338[1] + Vector3.new(0, 1, 0) * v338[2] + Sea.CAST_AXIS * v338[3]
        local v341 = Vector3.new(v336.X, p142.Flight.WaterY - 90, v336.Z)
        local FrameFrom = p141.Shared.FrameFrom
        local v342 = (v339 - v336) * Vector3.new(1, 0, 1)
        local CAST_AXIS = Sea.CAST_AXIS

        if v342.Magnitude > 1E-04 then
            CAST_AXIS = v342.Unit
        end

        local v343 = FrameFrom(v341, CAST_AXIS, 0)

        seedStraight(p143, v343)
        takeFrame(p141.Shared, p143, v343, t3.Cruise)
        p143.Waypoint = v334 % #t2 + 1
        p143.HeadUnder = true
        p143.TailUnder = true
    end
end

local function watchCast(p144, p145, p146) -- line: 1310
    -- upvalues: Sea (copy), t1 (copy), t6 (copy)
    local v344 = p144.Controllers and p144.Controllers.ThrowCinematic
    local Active = v344 and v344.Active and v344.ActiveLanding and v344.ArcFrom

    if p146.Cast and (not Active or v344.ThrowId ~= p146.Cast.ThrowId) then
        local Cast = p146.Cast

        p146.Cast = nil
        t1.CastEnded(p144, p145, p146, Cast)

        if p146.Mode == "Done" then
            return nil
        end
    end

    local v345, t10, CAST_AXIS

    if Active and not p146.Cast and p146.Mode ~= "Leave" and p146.Mode ~= "Done" then
        local ArcFrom, ActiveLanding = v344.ArcFrom, v344.ActiveLanding

        v345 = (ActiveLanding - ArcFrom) * Vector3.new(1, 0, 1)
        t10 = {
            Start = ArcFrom,
            Landing = ActiveLanding
        }
        CAST_AXIS = Sea.CAST_AXIS

        if v345.Magnitude > 1E-04 then
            CAST_AXIS = v345.Unit
        end

        t10.Axis = CAST_AXIS
        t10.Far = -Sea.CAST_RIGHT
        t10.Follow = v345.Magnitude >= t6.MinCast
        t10.Dive = v345.Magnitude >= 350
        t10.ThrowId = v344.ThrowId
        p146.Cast = t10
        p146.LastBait = nil
        p146.BaitVel = nil
    end

    return v344
end

local function stepCast(p147, p148, p149, p150, p151) -- line: 1339
    -- upvalues: t1 (copy), stepPatrol (copy), stepEscort (copy), stepWater (copy), stepEncounter (copy)
    local Cast = p149.Cast

    if not Cast.Boss and t1.BossFish(p147) then
        Cast.Boss = true
        Cast.Follow = true
        Cast.Dive = true
    end

    if p149.Mode ~= "Encounter" then
        if p149.Mode == "Gone" then
            return false
        end

        if not (Cast.Boss and p151.HoldStart) then
            if not Cast.Follow or p151.ReturnStart then
                p149.Mode = "Patrol"
                stepPatrol(p147, p148, p149, p150)
            else
                if not p151.DiveStart and not p151.HoldStart and not p151.PullStart then
                    if not p151.DiveStart and not p151.HoldStart and not p151.PullStart then
                        p149.Mode = "Escort"
                        p149.Gesture = nil
                        p149.Roll = 0
                        stepEscort(p147, p148, p149, p150, p151)

                        return false
                    end

                    p149.Mode = "Water"
                    p149.Gesture = nil
                    p149.Roll = 0
                    stepWater(p147, p148, p149, p150, p151)

                    return false
                end

                if Cast.Dive then
                    if not p151.DiveStart and not p151.HoldStart and not p151.PullStart then
                        p149.Mode = "Escort"
                        p149.Gesture = nil
                        p149.Roll = 0
                        stepEscort(p147, p148, p149, p150, p151)

                        return false
                    end

                    p149.Mode = "Water"
                    p149.Gesture = nil
                    p149.Roll = 0
                    stepWater(p147, p148, p149, p150, p151)
                else
                    p149.Mode = "Patrol"
                    stepPatrol(p147, p148, p149, p150)
                end
            end

            return false
        end

        t1.StartEncounter(p147, p148, p149, p151)
    end

    return stepEncounter(p147, p148, p149, p150, p151)
end

function t1.Leave(p152, p153) -- line: 1379
    -- upvalues: t1 (copy), trailAt (copy)
    local Stay = p153.Stay

    if Stay and Stay.Mode ~= "Leave" and Stay.Mode ~= "Done" then
        if Stay.Mode == "Encounter" or Stay.Mode == "Gone" then
            Stay.LeaveAfterCast = true
        else
            if Stay.Visible then
                local Pos = Stay.Pos
                local CurrentCamera = workspace.CurrentCamera
                local v346

                if CurrentCamera then
                    local v347

                    v347, v346 = CurrentCamera:WorldToViewportPoint(Pos)

                    if v346 then
                        v346 = v347.Z > 0 and v347.Z < 2500
                    end
                else
                    v346 = false
                end

                local v348

                if v346 then
                    v348 = false
                else
                    local Position = trailAt(Stay, Stay.Arc - p153.Rig.Length * Stay.Scale).Position
                    local CurrentCamera = workspace.CurrentCamera
                    local v349

                    if CurrentCamera then
                        local v350

                        v350, v349 = CurrentCamera:WorldToViewportPoint(Position)

                        if v349 then
                            v349 = v350.Z > 0 and v350.Z < 2500
                        end
                    else
                        v349 = false
                    end

                    v348 = not v349
                end

                if not v348 then
                    Stay.Mode = "Leave"
                    Stay.Gesture = nil
                    Stay.Roll = 0
                    Stay.Lift = 0
                    p152:Play("Call", 1.1, 0.8)

                    return
                end
            end

            t1.Finish(p152, p153, Stay, true)
        end
    end
end

function t1.Finish(p154, p155, p156, p157) -- line: 1397
    -- upvalues: Debris (copy), t1 (copy)
    if p156.Mode == "Done" then
        return
    end

    p156.Mode = "Done"
    p155.Finished = true

    for _, v351 in ipairs(p155.Rig.Parts) do
        v351.LocalTransparencyModifier = 1
    end

    for _, v352 in ipairs(p155.FX.Trails) do
        v352.Rate = 0
    end

    for _, v353 in ipairs(p155.FX.Vapour) do
        v353.Rate = 0
    end

    if p155.FX.Rain then
        p155.FX.Rain.Rate = 0
    end

    if p156.Bubbles then
        p156.Bubbles.Rate = 0
    end

    t1.TintOut(p154)
    Debris:AddItem(p155.Model, if p157 then 0 else p155.Shared.Show.TrailTail)
    p154:GradeOut()
end

function t1.Step(p158, p159, p160) -- line: 1423
    -- upvalues: t1 (copy), t3 (copy), trailAt (copy), advance (copy), headFrame (copy), steer (copy), pickWaypoint (copy), stepCrossings (copy), stepFX (copy), stepOpening (copy), stepPatrol (copy), watchCast (copy), stepCast (copy)
    local Stay = p159.Stay
    local v355 = t1.Now()
    local v357 = math.clamp(v355 - (Stay.LastClock or v355), 0, 0.1)

    Stay.LastClock = v355

    if Stay.Mode == "Done" then
        return
    end

    if Stay.Mode == "Flight" then
        if p160 < Stay.TakeOverAt then
            p158:Pose(p159, p160)

            if p159.FX.Rain then
                if (p158:FrameAt(p159.Flight, p159.Arc).Position * Vector3.new(1, 0, 1) - p158.Shared.Show.Origin * Vector3.new(1, 0, 1)).Magnitude < p158.Shared.Rain.Radius then
                    p159.FX.Rain.Rate = p158.Shared.Rain.Rate * (p159.Tier or 1)
                else
                    p159.FX.Rain.Rate = 0
                end
            end

            return
        end

        t1.TakeOver(p158, p159, p160)
    end

    local v358 = t1.ServerNow()

    if not Stay.Forced and Stay.Mode ~= "Leave" and (Stay.LeaveAt and Stay.LeaveAt <= v358 or p159.Stopped or Stay.LeaveAfterCast and not Stay.Cast) then
        t1.Leave(p158, p159)

        if Stay.Mode == "Done" then
            return
        end
    end

    stepOpening(p158, p159, Stay, v357)

    local v359 = Stay.Mode == "Leave"
    local v360, v361

    if not v359 then
        v360 = watchCast(p158, p159, Stay)
        v361 = Stay.Mode == "Done"
    end

    if not v359 and v361 then
        return
    end

    if v359 then
        v360 = nil
    end

    local v363 = math.clamp(Stay.Speed / t3.Cruise, 1, t3.BeatMax)

    Stay.BeatClock += v357 * v363
    Stay.BobClock += v357
    Stay.FlapPhase += 6.283185307179586 * v357 / p158.Shared.Flap.Period * v363

    local v364, v365, v366

    if Stay.Mode == "Leave" then
        local v367 = (Stay.Pos - p158.Shared.Show.Origin) * Vector3.new(1, 0, 1)
        local Dir = Stay.Dir

        if v367.Magnitude > 1E-04 then
            Dir = v367.Unit
        end

        steer(Stay, v357, Dir, t3.Cruise * 1.2, t3)

        local v369 = math.clamp((p159.Flight.WaterY + -320 - Stay.Pos.Y) * t3.ClimbStiff, -80, 80)
        local v370 = t3.ClimbAccel * v357
        local VY = Stay.VY
        local v373 = (v369 - Stay.VY) * (1 - math.exp(-2 * v357))
        local v374 = -v370

        v364 = false
        Stay.VY = VY + math.clamp(v373, v374, v370)
    elseif not Stay.Cast or not v360 then
        if Stay.Mode == "Gone" then
            return
        end

        if Stay.Mode ~= "Patrol" then
            Stay.Mode = "Patrol"
            Stay.Waypoint = pickWaypoint(p159, Stay)
        end

        v364 = false
        v365 = nil
        v366 = nil
        stepPatrol(p158, p159, Stay, v357)
    else
        v364, v365, v366 = stepCast(p158, p159, Stay, v357, v360)
    end

    if Stay.Mode ~= "Gone" then
        if v365 then
            advance(Stay, p158.Shared.FrameFrom(Stay.Pos, v365, Stay.Bank), v366)
        else
            local Pos = Stay.Pos
            local v377 = Stay.Dir * Stay.Speed * v357 + Vector3.new(0, Stay.VY * v357, 0)

            Stay.Pos += v377

            local _ = v377.Magnitude

            advance(Stay, headFrame(p158.Shared, Stay), (Stay.Pos - Pos).Magnitude)
        end

        if not (math.abs(Stay.Scale - Stay.AppliedScale) < 0.004 * Stay.AppliedScale) then
            Stay.AppliedScale = Stay.Scale
            p159.Model:ScaleTo(Stay.BaseScale * Stay.Scale)
        end

        stepCrossings(p158, p159, Stay)
        stepFX(p159, Stay)

        if Stay.Visible then
            t1.Pose(p158, p159, p160)
        end

        if v364 then
            t1.HandOff(p158, p159, Stay, v360)
        elseif Stay.Mode == "Leave" and trailAt(Stay, Stay.Arc - p159.Rig.Length * Stay.Scale).Position.Y < p159.Flight.WaterY + -40 then
            t1.Finish(p158, p159, Stay)
        end
    end
end

function t1.CheckForced(p161) -- line: 1515
    -- upvalues: t1 (copy)
    local v379, _, v380 = t1.BossFish(p161)

    if not v379 or p161.View or p161.Presenting or p161.ForcedFor == v380.ThrowId then
        return
    end

    p161.ForcedFor = v380.ThrowId
    p161:Spawn(t1.ServerNow() - 3600, 3600, true, nil)

    local View = p161.View

    if View and View.Stay then
        View.Stay.Forced = true
        t1.Reappear(p161, View, View.Stay, v380.ActiveLanding)
    end
end

function t1.Dispose(p162, p163) -- line: 1535
    -- upvalues: t1 (copy), releaseNet (copy)
    local Stay = p163.Stay

    if not Stay then
        return
    end

    releaseNet(p162, Stay.Encounter)

    local Encounter = Stay.Encounter
    local v381 = p162.Controllers and p162.Controllers.ThrowCinematic

    if Encounter and v381 and Encounter.AimWasLocked ~= nil then
        v381.AimLocked = Encounter.AimWasLocked
        Encounter.AimWasLocked = nil
    end

    t1.TintOut(p162)
end

local function pinnedOnBait(p164, p165) -- line: 1545
    -- upvalues: Sea (copy)
    local v382 = p164.model and p164.model.PrimaryPart
    local BaitAttachment = v382 and v382:FindFirstChild("BaitAttachment")

    if not (p165 and BaitAttachment and BaitAttachment:IsA("Attachment")) then
        return nil
    end

    local lookAt = CFrame.lookAt
    local v383 = Sea.CAST_RIGHT * Vector3.new(1, 0, 1)
    local CAST_AXIS = Sea.CAST_AXIS

    if v383.Magnitude > 1E-04 then
        CAST_AXIS = v383.Unit
    end

    local v384 = lookAt(Vector3.new(0, 0, 0), CAST_AXIS)
    local v385 = p164.model:GetPivot():PointToObjectSpace(v382.CFrame:PointToWorldSpace(BaitAttachment.Position))

    return CFrame.new(p165 - v384:VectorToWorldSpace(v385)) * v384
end

function t1.Watchdog(p166) -- line: 1559
    -- upvalues: Sea (copy), t1 (copy), t7 (copy), pinnedOnBait (copy)
    local v386, v387, v388 = t1.BossFish(p166)
    local v389, v390

    if not v386 or v386.revealed then
        v390 = true
    elseif v388.HoldStart then
        v389 = p166.View and p166.View.Stay
        v390 = false
    else
        v390 = true
    end

    if v390 then
        return
    end

    v389 = v389 and v389.Encounter and v389.Encounter.Phase ~= "Done"

    if t1.Now() - v388.HoldStart >= t7.Watchdog + (if v389 then t7.RevealSlack else 0) then
        v387:RevealBoss(-Sea.CAST_RIGHT, (pinnedOnBait(v386, v388.HangPoint)))
    end
end

return t1
