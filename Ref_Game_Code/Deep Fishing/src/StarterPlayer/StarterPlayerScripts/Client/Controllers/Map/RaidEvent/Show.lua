-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RaidConfig = require(game:GetService("ReplicatedStorage").Shared.Config.RaidConfig)
local t1 = {
    RIDE = {
        Cruise = 20,
        Fin = -30,
        Station = 95,
        Under = -215
    },
    STATION = {
        Side = 330,
        Back = 400,
        Shore = -272,
        FaceZ = -130
    },
    CRUISE = {
        A = 400,
        B = 250,
        Out = 540,
        Rate = 0.17,
        Near = 0.75,
        Bank = 0.9,
        BankMax = 11,
        Stroke = 1.5,
        Porpoise = {
            Amp = 30,
            Sink = 8,
            Period = 7,
            PitchDeg = 8
        }
    },
    ENTER = {
        Hidden = 6,
        Sink = 15,
        Leap = 17,
        Land = 21,
        Rise = 22.5,
        Roar = 25.5,
        Watch = 29.5,
        Dive = 33,
        Join = 36,
        End = 39,
        Far = 1300,
        Near = 320,
        LeapFrom = 240,
        LeapTo = 100,
        LeapBase = -150,
        LeapHeight = 290,
        LeapPitch = 62,
        LeapRoll = 20
    },
    LOOK = {
        Range = 1400,
        YawDeg = 26,
        PitchDeg = 12,
        Rate = 1.5
    },
    JAW = {
        RestDeg = 4,
        BreathDeg = 3,
        Period = 6,
        RoarDeg = 16,
        WideDeg = 24,
        ShutDeg = 1,
        ChewDeg = 7,
        TideDeg = { 3, 6, 9 }
    },
    SPIN = { 20, 45, 90, 160 },
    SPIN_BOOST = 360,
    LUNGE = {
        Bite = 4,
        Sink = 60,
        Rise = 80,
        RearDeg = 34,
        Fast = 0.5,
        Slow = 0.55,
        Stroke = 1.4,
        Thrash = 0.6
    },
    FLOURISH = {
        At = 10,
        End = 12,
        Charge = {
            Turn = 3,
            From = 1.6,
            Rush = 5,
            Tower = 5.7,
            Hold = 7.9,
            Slam = 8.5,
            Sink = 9.9,
            Back = 10.8,
            X = 215,
            Z = 60,
            FaceX = -36,
            FaceZ = -376,
            Fin = -50,
            Lift = 150,
            RearDeg = 54,
            SlamDeg = -14,
            SwayDeg = 9,
            SwayRate = 2.2,
            HeadDown = 20,
            Stroke = 1.6,
            FlapDeg = 30,
            Thrash = 1
        },
        Breach = {
            Down = 3.2,
            Air = 4,
            Base = -120,
            Height = 290,
            Pitch = 55,
            Roll = 70
        },
        Watch = {
            Lift = 70,
            RearDeg = 34,
            Slow = 0.85,
            Charge = 3.6,
            Fire = 5.6,
            Beam = 3,
            SweepX = 170,
            ReachNear = 440,
            ReachFar = 300,
            Thrash = 0.5
        },
        Slap = {
            LiftDeg = 12,
            SlamDeg = -32,
            First = 3.1,
            Second = 7.1
        },
        Roll = {
            From = 1,
            Seconds = 5.5,
            Lift = 30,
            FlapDeg = 30
        }
    },
    TIDE = {
        Down = 3,
        Emerge = 6,
        Fire = 8.5,
        Beam = 5,
        Settle = 15.5,
        Sink = 18.5,
        End = 21.5,
        RearDeg = 14,
        LeanDeg = 10,
        RecoilDeg = -4,
        Shake = 2.5,
        Lift = 30,
        SweepX = 170,
        ReachNear = 30,
        ReachFar = 225,
        AimYawDeg = 34,
        AimPitchDeg = 30
    },
    CALM = {
        Down = 3,
        Emerge = 6,
        Fire = 8,
        Beam = 5,
        Crouch = 14.5,
        Leap = 15.5,
        Land = 19.5,
        Bow = 21.5,
        End = 25.5,
        RearDeg = 14,
        BowDeg = -18,
        AimFromX = 120,
        AimToX = -560,
        AimFromZ = -40,
        AimToZ = 260,
        AimHeight = 170,
        SkyFrom = 0.55,
        Turn = 0.6,
        LeapBase = -40,
        LeapHeight = 260,
        LeapPitch = 60,
        WaveDeg = 12,
        WavePeriod = 1.3
    },
    BEAM_FADE = 0.35
}

t1.ENTER.Dive = RaidConfig.Stage.Dive
t1.ENTER.Join = RaidConfig.Stage.Join
t1.TIDE.End = RaidConfig.Stage.Tide
t1.BLEND = {
    Jump = 70,
    Seconds = 1.5
}
t1.CHASE = {
    MinCast = 300,
    MinOut = 450,
    Far = 420,
    Behind = 330,
    Drift = 45,
    DriftMax = 580,
    Still = 60,
    Hide = 1,
    Rise = 1,
    Snap = 900,
    Follow = 1.6,
    SpeedRate = 4,
    RideRate = 1.2,
    UnderGap = 30,
    UnderMax = -75,
    Surface = -5,
    BeamFloor = -20,
    FeedLead = 70,
    FeedPerSecond = 45,
    FeedSeconds = 4,
    Steal = {
        Far = 240,
        In = 1.2,
        Hold = 1.2,
        Out = 1.6,
        Bite = 1.6,
        Shut = 0.25
    },
    Weave = {
        Side = 60,
        SidePeriod = 11,
        Along = 90,
        AlongPeriod = 17,
        YawDeg = 7,
        RollDeg = 6
    },
    Beam = {
        Charge = 1.5,
        Seconds = 3,
        Every = 40,
        After = 1.5,
        RearDeg = 10,
        YawFrom = -8,
        YawTo = 30,
        DeepPitch = 4,
        ReachNear = 440,
        ReachFar = 230,
        SideFrom = -120,
        SideTo = 480
    }
}

local RIDE = t1.RIDE
local Every, First = RaidConfig.Hunt.Every, RaidConfig.Hunt.First

local function smooth(p1) -- line: 62
    local v1 = math.clamp(p1, 0, 1)

    return v1 * v1 * (3 - v1 * 2)
end

local function window(p2, p3, p4, p5) -- line: 67
    if p2 <= 0 or p3 + p4 + p5 <= p2 then
        return 0
    end

    if p2 < p3 then
        local v3 = math.clamp(p2 / p3, 0, 1)

        return v3 * v3 * (3 - v3 * 2)
    end

    if p2 < p3 + p4 then
        return 1
    end

    local v5 = math.clamp((p2 - p3 - p4) / p5, 0, 1)

    return 1 - v5 * v5 * (3 - v5 * 2)
end

local function lerp(p6, p7, p8) -- line: 80
    return p6 + (p7 - p6) * p8
end

local function wrap(p9) -- line: 84
    return (p9 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end

local function beamShare(p10, p11, p12) -- line: 88
    -- upvalues: t1 (copy)
    local BEAM_FADE = t1.BEAM_FADE
    local v6 = p10 - p11
    local v7 = p12 - BEAM_FADE * 2

    if v6 <= 0 or BEAM_FADE + v7 + BEAM_FADE <= v6 then
        return 0
    end

    if v6 < BEAM_FADE then
        local v9 = math.clamp(v6 / BEAM_FADE, 0, 1)

        return v9 * v9 * (3 - v9 * 2)
    end

    if v6 < BEAM_FADE + v7 then
        return 1
    end

    local v11 = math.clamp((v6 - BEAM_FADE - v7) / BEAM_FADE, 0, 1)

    return 1 - v11 * v11 * (3 - v11 * 2)
end

local function speedFactor(p13, p14) -- line: 93
    -- upvalues: t1 (copy)
    local LUNGE = t1.LUNGE
    local Fast = LUNGE.Fast
    local v12 = p14 - 0.5
    local v13

    if v12 <= 0 or v12 >= 3.8 then
        v13 = 0
    elseif v12 < 2 then
        local v15 = math.clamp(v12 / 2, 0, 1)

        v13 = v15 * v15 * (3 - v15 * 2)
    elseif v12 < 3.3 then
        v13 = 1
    else
        local v17 = math.clamp((v12 - 2 - 1.3) / 0.5, 0, 1)

        v13 = 1 - v17 * v17 * (3 - v17 * 2)
    end

    local v18 = 1 + Fast * v13
    local Slow = LUNGE.Slow
    local v19 = p14 - LUNGE.Bite
    local v20

    if v19 <= 0 or v19 >= 3 then
        v20 = 0
    elseif v19 < 0.4 then
        local v22 = math.clamp(v19 / 0.4, 0, 1)

        v20 = v22 * v22 * (3 - v22 * 2)
    elseif v19 < 1.6 then
        v20 = 1
    else
        local v24 = math.clamp((v19 - 0.4 - 1.2) / 1.4, 0, 1)

        v20 = 1 - v24 * v24 * (3 - v24 * 2)
    end

    local v25 = v18 - Slow * v20
    local At = t1.FLOURISH.At

    if p13 == 1 then
        local Slow = t1.FLOURISH.Watch.Slow
        local v26 = p14 - At
        local v27

        if v26 <= 0 or v26 >= 10.5 then
            v27 = 0
        elseif v26 < 2 then
            local v29 = math.clamp(v26 / 2, 0, 1)

            v27 = v29 * v29 * (3 - v29 * 2)
        elseif v26 < 8 then
            v27 = 1
        else
            local v31 = math.clamp((v26 - 2 - 6) / 2.5, 0, 1)

            v27 = 1 - v31 * v31 * (3 - v31 * 2)
        end

        return v25 - Slow * v27
    end

    if p13 ~= 2 then
        return v25
    end

    local v32 = p14 - At - 3
    local v33

    if v32 <= 0 or v32 >= 4 then
        v33 = 0
    elseif v32 < 0.5 then
        local v35 = math.clamp(v32 / 0.5, 0, 1)

        v33 = v35 * v35 * (3 - v35 * 2)
    elseif v32 < 3.5 then
        v33 = 1
    else
        local v37 = math.clamp((v32 - 0.5 - 3) / 0.5, 0, 1)

        v33 = 1 - v37 * v37 * (3 - v37 * 2)
    end

    return v25 + v33 * 0.25
end

local t2 = {}
local t3 = {}
local n1 = 0
local n2 = 0

for i = 0, 4 do
    local t4 = {
        [0] = 0
    }
    local v39 = math.floor(Every / 0.1 + 0.5)

    for j = 1, v39 do
        t4[j] = t4[j - 1] + (speedFactor(i, (j - 0.5) * 0.1) - 1) * 0.1
    end

    t2[i] = t4
    t3[i] = t4[v39]
    n2 += t4[v39]
    n1 = n2
end

local function warp(p15) -- line: 119
    -- upvalues: t1 (copy), Every (copy), First (copy), t2 (copy), t3 (copy), n1 (ref)
    local v41 = First - t1.LUNGE.Bite

    if p15 < v41 then
        return p15, nil, nil
    end

    local v43 = math.floor((p15 - v41) / Every)
    local v44 = p15 - v41 - v43 * Every
    local v45 = v43 % 5
    local v47 = math.floor(v43 / 5) * n1

    for i = 0, v45 - 1 do
        v47 += t3[i]
    end

    local v48 = t2[v45]
    local v49 = v44 / 0.1
    local v52 = math.min(math.floor(v49), #v48)
    local v55 = math.min(v52 + 1, #v48)
    local v56 = v48[v52]
    local v57 = v48[v55]
    local v58 = v49 - v52

    return p15 + (v47 + (v56 + (v57 - v56) * v58)), v43, v44
end

local function ellipse(p16) -- line: 139
    -- upvalues: t1 (copy), First (copy)
    local CRUISE = t1.CRUISE
    local v59 = CRUISE.Near + (p16 - First) * CRUISE.Rate

    return CRUISE.A * math.sin(v59), CRUISE.Out - CRUISE.B * math.cos(v59), (math.atan2(-CRUISE.A * math.cos(v59), -CRUISE.B * math.sin(v59)))
end

local function blank(p17) -- line: 147
    -- upvalues: RIDE (copy)
    p17.X = 0
    p17.Z = 0
    p17.Yaw = 0
    p17.Ride = RIDE.Cruise
    p17.Rear = 0
    p17.Roll = 0
    p17.Bend = 0
    p17.TailLift = 0
    p17.Flap = 0
    p17.Boost = 0
    p17.Shake = 0
    p17.Thrash = 0
    p17.Stroke = 1
    p17.Swim = 1
    p17.Roar = 0
    p17.JawTo = 0
    p17.JawWeight = 0
    p17.Look = 0
    p17.HeadPitch = 0
    p17.HeadYaw = 0
    p17.Beam = 0
    p17.Charge = 0
    p17.Gold = false
    p17.Aim = nil
    p17.Sky = false

    return p17
end

local function leap(p18, p19, p20, p21, p22) -- line: 176
    local v64 = math.clamp(p19, 0, 1)

    p18.Ride = p20 + p21 * 4 * v64 * (1 - v64)
    p18.Rear = p22 * math.cos(3.141592653589793 * v64)
end

local function charge(p23, p24, p25, p26, p27, p28) -- line: 182
    -- upvalues: t1 (copy), RIDE (copy)
    local Charge = t1.FLOURISH.Charge
    local v67 = math.clamp(p24 / Charge.Turn, 0, 1)
    local v68 = v67 * v67 * (3 - v67 * 2)
    local v70 = math.clamp((p24 - Charge.Rush) / (Charge.Tower - Charge.Rush), 0, 1)
    local v71 = v70 * v70 * (3 - v70 * 2)
    local v73 = math.clamp((p24 - Charge.Hold) / (Charge.Slam - Charge.Hold), 0, 1)
    local v74 = v73 * v73 * (3 - v73 * 2)
    local v76 = math.clamp((p24 - Charge.Slam - 0.3) / (Charge.Sink - Charge.Slam - 0.3), 0, 1)
    local v77 = v76 * v76 * (3 - v76 * 2)
    local v79 = math.clamp((p24 - Charge.Back) / (t1.FLOURISH.End - Charge.Back), 0, 1)
    local v80 = v79 * v79 * (3 - v79 * 2)
    local v81 = v71 * (1 - v74)
    local v82 = p24 - Charge.Tower + 0.2
    local v83 = Charge.Hold - Charge.Tower
    local v84

    if v82 <= 0 or v83 + 0.4 + 0.4 <= v82 then
        v84 = 0
    elseif v82 < 0.4 then
        local v86 = math.clamp(v82 / 0.4, 0, 1)

        v84 = v86 * v86 * (3 - v86 * 2)
    elseif v82 < v83 + 0.4 then
        v84 = 1
    else
        local v88 = math.clamp((v82 - 0.4 - v83) / 0.4, 0, 1)

        v84 = 1 - v88 * v88 * (3 - v88 * 2)
    end

    if not p28 then
        local v90 = math.clamp((p24 - Charge.From) / (Charge.Rush - Charge.From), 0, 1)
        local v91 = v90 * v90 * (2 - v90)
        local v93 = math.clamp((p24 - Charge.Sink + 0.4) / (Charge.Back - Charge.Sink + 0.4), 0, 1)
        local v94 = v91 * (1 - v93 * v93 * (3 - v93 * 2))
        local v97 = math.atan2(p25 - Charge.X, p26 - Charge.Z)
        local v100 = (math.atan2(Charge.X - Charge.FaceX, Charge.Z - Charge.FaceZ) - v97 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
        local v102 = math.clamp((p24 - Charge.Rush + 1) / 1.5, 0, 1)
        local v103 = v97 + v100 * (v102 * v102 * (3 - v102 * 2))
        local v105 = math.clamp((p24 - Charge.Sink) / (Charge.Back - Charge.Sink), 0, 1)
        local v106 = v68 * (1 - v105 * v105 * (3 - v105 * 2))

        p23.X = p25 + (Charge.X - p25) * v94
        p23.Z = p26 + (Charge.Z - p26) * v94
        p23.Yaw = p27 + ((v103 - p27 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v106
        p23.Roll *= 1 - v106
    end

    p23.Ride += Charge.Fin * v68 * (1 - v77) + Charge.Lift * v81 + (RIDE.Under - RIDE.Cruise) * v77 * (1 - v80)

    local Rear = p23.Rear
    local v108 = math.sin(3.141592653589793 * v68) * -6 + Charge.RearDeg * v81
    local v109 = Charge.SlamDeg * v74
    local v111 = math.clamp((p24 - Charge.Slam) / 1.2, 0, 1)

    p23.Rear = Rear + (v108 + v109 * (1 - v111 * v111 * (3 - v111 * 2)) - math.sin(3.141592653589793 * v77) * 12 + math.sin(3.141592653589793 * v80) * 10)
    p23.Roll = p23.Roll + Charge.SwayDeg * v81 * math.sin((p24 - Charge.Tower) * Charge.SwayRate)

    local Stroke = p23.Stroke
    local Stroke2 = Charge.Stroke
    local v118 = p24 - Charge.From
    local v119 = Charge.Rush - Charge.From - 0.6
    local v120

    if v118 <= 0 or v119 + 0.6 + 0.5 <= v118 then
        v120 = 0
    elseif v118 < 0.6 then
        local v122 = math.clamp(v118 / 0.6, 0, 1)

        v120 = v122 * v122 * (3 - v122 * 2)
    elseif v118 < v119 + 0.6 then
        v120 = 1
    else
        local v124 = math.clamp((v118 - 0.6 - v119) / 0.5, 0, 1)

        v120 = 1 - v124 * v124 * (3 - v124 * 2)
    end

    p23.Stroke = Stroke + Stroke2 * v120
    p23.Flap = Charge.FlapDeg * v81
    p23.Swim = 1 - v81 * 0.5
    p23.HeadPitch = -Charge.HeadDown * v81
    p23.Roar = v84

    local Thrash = Charge.Thrash
    local v125 = p24 - Charge.Tower
    local v126 = Charge.Hold - Charge.Tower - 0.9
    local v127

    if v125 <= 0 or v126 + 0.3 + 0.5 <= v125 then
        v127 = 0
    elseif v125 < 0.3 then
        local v129 = math.clamp(v125 / 0.3, 0, 1)

        v127 = v129 * v129 * (3 - v129 * 2)
    elseif v125 < v126 + 0.3 then
        v127 = 1
    else
        local v131 = math.clamp((v125 - 0.3 - v126) / 0.5, 0, 1)

        v127 = 1 - v131 * v131 * (3 - v131 * 2)
    end

    p23.Thrash = Thrash * v127
    p23.Shake = v84 * 2
    p23.Boost = t1.SPIN_BOOST * v84
    p23.Look = 1 - v77 * (1 - v80)

    if p24 < Charge.Slam then
        p23.JawTo = t1.JAW.WideDeg
        p23.JawWeight = v71
    else
        p23.JawTo = t1.JAW.ShutDeg

        local v133 = math.clamp((p24 - Charge.Slam - 0.4) / 0.8, 0, 1)

        p23.JawWeight = 1 - v133 * v133 * (3 - v133 * 2)
    end
end

local aimAt

function t1.Prepare(p29) -- line: 228
    -- upvalues: RIDE (copy)
    local Pivot = p29.Pivot

    p29.Sea = CFrame.new(Pivot.X, p29.WaterY, Pivot.Z) * (Pivot - Pivot.Position)
    p29.Pose = {
        Jaw = 0,
        Yaw = 0,
        Pitch = 0,
        Rear = 0,
        Spin = 0,
        Swim = 1
    }
    p29.Mods = {
        X = 0,
        Z = 0,
        Yaw = 0,
        Ride = RIDE.Cruise,
        Rear = 0,
        Roll = 0,
        Bend = 0,
        TailLift = 0,
        Flap = 0,
        Boost = 0,
        Shake = 0,
        Thrash = 0,
        Stroke = 1,
        Swim = 1,
        Roar = 0,
        JawTo = 0,
        JawWeight = 0,
        Look = 0,
        HeadPitch = 0,
        HeadYaw = 0,
        Beam = 0,
        Charge = 0,
        Gold = false,
        Aim = nil,
        Sky = false
    }
    p29.Scratch = {
        X = 0,
        Z = 0,
        Yaw = 0,
        Ride = RIDE.Cruise,
        Rear = 0,
        Roll = 0,
        Bend = 0,
        TailLift = 0,
        Flap = 0,
        Boost = 0,
        Shake = 0,
        Thrash = 0,
        Stroke = 1,
        Swim = 1,
        Roar = 0,
        JawTo = 0,
        JawWeight = 0,
        Look = 0,
        HeadPitch = 0,
        HeadYaw = 0,
        Beam = 0,
        Charge = 0,
        Gold = false,
        Aim = nil,
        Sky = false
    }
    p29.LookYaw = 0
    p29.LookPitch = 0
    p29.HuntPoints = {}
    p29.Chase = {
        Lane = false,
        Hide = 0,
        Sinking = false,
        X = 0,
        Z = 0,
        Yaw = 0,
        Speed = 0,
        Drift = 0,
        Turn = 1,
        Now = 0,
        Ride = RIDE.Cruise
    }
    p29.Frame = {
        Hunt = {}
    }
end

function t1.Period(p30) -- line: 241
    -- upvalues: warp (copy)
    local _, v134, v135 = warp(p30)

    return v134, v135
end

local function cruise(p31, p32, p33, p34, p35) -- line: 246
    -- upvalues: t1 (copy), RIDE (copy), warp (copy), ellipse (copy), charge (copy), aimAt (ref)
    local v136, v137, v138 = warp(p32)
    local v139, v140, v141 = ellipse(v136)
    local v142, CRUISE, v143 = ellipse(v136 + 0.5)

    CRUISE = t1.CRUISE
    v142 = math.deg((v143 - v141 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) / 0.5

    if p35 then
        v139 = p35.X
        v140 = p35.Z
        v141 = p35.Yaw
        v142 = 0
    end

    v143 = if v137 then v137 % 5 else nil

    local v145, v146, v147, v148, Stroke, v149, Watch

    if v138 then
        local v150 = 1

        if p34 then
            local v151

            if v138 <= 0 or v138 >= 7.199999999999999 then
                v151 = 0
            elseif v138 < 0.8 then
                Watch = v138 / 0.8
                v145 = math.clamp(Watch, 0, 1)
                v151 = v145 * v145 * (3 - v145 * 2)
            elseif v138 < 5.8 then
                v151 = 1
            else
                v145 = (v138 - 0.8 - 5) / 1.4
                Stroke = math.clamp(v145, 0, 1)
                v151 = 1 - Stroke * Stroke * (3 - Stroke * 2)
            end

            v150 = 1 * (1 - v151)
        end

        if v143 == 4 then
            v148 = v150
        else
            Watch = v138 - t1.FLOURISH.At
            v145 = t1.FLOURISH.End - 2

            if Watch <= 0 or v145 + 1 + 1 <= Watch then
                v149 = 0
            elseif Watch < 1 then
                Stroke = Watch / 1
                v146 = math.clamp(Stroke, 0, 1)
                v149 = v146 * v146 * (3 - v146 * 2)
            elseif Watch < v145 + 1 then
                v149 = 1
            else
                v146 = (Watch - 1 - v145) / 1
                v147 = math.clamp(v146, 0, 1)
                v149 = 1 - v147 * v147 * (3 - v147 * 2)
            end

            v148 = v150 * (1 - v149)
        end
    else
        v148 = 1
    end

    local v144 = CRUISE.Porpoise

    v149 = 6.283185307179586 * v136 / v144.Period
    p33.X = v139
    p33.Z = v140
    p33.Yaw = v141
    p33.Ride = RIDE.Cruise + (v144.Amp * math.sin(v149) - v144.Sink) * v148
    p33.Rear = v144.PitchDeg * math.cos(v149) * v148

    if p35 then
        p33.Roll = (p35.Lean or 0) * t1.CHASE.Weave.RollDeg
    else
        v145 = v142 * CRUISE.Bank
        Stroke = -CRUISE.BankMax
        v146 = CRUISE.BankMax
        p33.Roll = math.clamp(v145, Stroke, v146)
    end

    p33.Stroke = CRUISE.Stroke
    p33.Look = 1

    if not v138 then
        return v137, v138
    end

    v149 = t1.LUNGE

    local v152, v153, v154, v155, v156, Thrash, v157, v158, v159

    if p34 then
        if v138 <= 0 or v138 >= 3.3 then
            v144 = 0
        elseif v138 < 1.2 then
            Watch = v138 / 1.2
            v145 = math.clamp(Watch, 0, 1)
            v144 = v145 * v145 * (3 - v145 * 2)
        elseif v138 < 2.5 then
            v144 = 1
        else
            v145 = (v138 - 1.2 - 1.3) / 0.8
            Stroke = math.clamp(v145, 0, 1)
            v144 = 1 - Stroke * Stroke * (3 - Stroke * 2)
        end

        Watch = v138 - 2.5

        if Watch <= 0 or Watch >= 4.6 then
            v142 = 0
        elseif Watch < 1.5 then
            v145 = Watch / 1.5
            Stroke = math.clamp(v145, 0, 1)
            v142 = Stroke * Stroke * (3 - Stroke * 2)
        elseif Watch < 3.1 then
            v142 = 1
        else
            Stroke = (Watch - 1.5 - 1.6) / 1.5
            v146 = math.clamp(Stroke, 0, 1)
            v142 = 1 - v146 * v146 * (3 - v146 * 2)
        end

        p33.Ride += -v149.Sink * v144 + v149.Rise * v142
        p33.Rear += v149.RearDeg * v142
        Watch = p33.Stroke
        Stroke = v149.Stroke
        v147 = v138 - 0.5

        if v147 <= 0 or v147 >= 4.5 then
            v146 = 0
        elseif v147 < 1 then
            Thrash = v147 / 1
            v152 = math.clamp(Thrash, 0, 1)
            v146 = v152 * v152 * (3 - v152 * 2)
        elseif v147 < 3.5 then
            v146 = 1
        else
            v152 = (v147 - 1 - 2.5) / 1
            v153 = math.clamp(v152, 0, 1)
            v146 = 1 - v153 * v153 * (3 - v153 * 2)
        end

        p33.Stroke = Watch + Stroke * v146
        Watch = t1.JAW

        if not (v138 >= 2 and v138 < v149.Bite) then
            if v149.Bite <= v138 and v138 < v149.Bite + 2.4 then
                v154 = v138 - v149.Bite
                v156 = Watch.WideDeg
                v147 = Watch.ShutDeg
                v152 = v154 / 0.12
                Thrash = math.clamp(v152, 0, 1)
                v155 = v156 + (v147 - v156) * Thrash

                if v154 > 0.35 and v154 < 1.55 then
                    v147 = Watch.ChewDeg
                    v153 = 3.141592653589793 * (v154 - 0.35) / 0.6
                    v152 = math.sin(v153)
                    v156 = v147 * math.abs(v152)
                else
                    v156 = 0
                end

                p33.JawTo = v155 + v156
                v152 = (v154 - 1.6) / 0.8
                v153 = math.clamp(v152, 0, 1)
                p33.JawWeight = 1 - v153 * v153 * (3 - v153 * 2)
                p33.Look = 1 - p33.JawWeight
                Thrash = v149.Thrash
                v153 = v154 - 0.3

                if v153 <= 0 or v153 >= 1.6 then
                    v152 = 0
                elseif v153 < 0.2 then
                    v158 = v153 / 0.2
                    v159 = math.clamp(v158, 0, 1)
                    v152 = v159 * v159 * (3 - v159 * 2)
                elseif v153 < 1.1 then
                    v152 = 1
                else
                    v159 = (v153 - 0.2 - 0.9) / 0.5
                    v157 = math.clamp(v159, 0, 1)
                    v152 = 1 - v157 * v157 * (3 - v157 * 2)
                end

                p33.Thrash = Thrash * v152
            end
        else
            p33.JawTo = Watch.WideDeg
            v155 = (v138 - 2) / 1.2
            v156 = math.clamp(v155, 0, 1)
            p33.JawWeight = v156 * v156 * (3 - v156 * 2)
            p33.Look = 1 - p33.JawWeight
        end
    end

    v149 = v138 - t1.FLOURISH.At

    if not (v149 <= 0 or t1.FLOURISH.End <= v149) then
        if v143 == 0 then
            charge(p33, v149, v139, v140, v141, p35)
        elseif v143 == 2 then
            Watch = t1.FLOURISH.Breach

            if v149 < Watch.Down then
                v155 = v149 / Watch.Down
                v156 = math.clamp(v155, 0, 1)
                v154 = v156 * v156 * (3 - v156 * 2)
                v156 = p33.Ride
                p33.Ride = v156 + (Watch.Base - v156) * v154
                v155 = p33.Rear
                v152 = 3.141592653589793 * v154
                v147 = math.sin(v152) * -16
                v152 = Watch.Pitch
                v158 = (v149 - Watch.Down + 0.8) / 0.8
                v159 = math.clamp(v158, 0, 1)
                p33.Rear = v155 + (v147 + v152 * (v159 * v159 * (3 - v159 * 2)))
            elseif v149 < Watch.Down + Watch.Air then
                v154 = (v149 - Watch.Down) / Watch.Air
                v155 = Watch.Base
                v156 = Watch.Height
                v147 = Watch.Pitch
                Thrash = math.clamp(v154, 0, 1)
                p33.Ride = v155 + v156 * 4 * Thrash * (1 - Thrash)
                v158 = 3.141592653589793 * Thrash
                p33.Rear = v147 * math.cos(v158)
                v155 = p33.Roll
                v147 = Watch.Roll
                v152 = v154 * 1.3
                v153 = math.clamp(v152, 0, 1)
                p33.Roll = v155 + v147 * (v153 * v153 * (3 - v153 * 2))
                v147 = 3.141592653589793 * v154
                p33.Flap = math.sin(v147) * 26
                p33.JawTo = t1.JAW.RoarDeg
                v156 = 3.141592653589793 * v154
                p33.JawWeight = math.sin(v156)
                p33.Look = 0
            else
                v155 = (v149 - Watch.Down - Watch.Air) / 2.6
                v156 = math.clamp(v155, 0, 1)
                v154 = v156 * v156 * (3 - v156 * 2)
                v156 = Watch.Base
                p33.Ride = v156 + (p33.Ride - v156) * v154
                v156 = -Watch.Pitch
                v147 = p33.Rear
                v152 = (v149 - Watch.Down - Watch.Air) / 1.6
                v153 = math.clamp(v152, 0, 1)
                Thrash = v153 * v153 * (3 - v153 * 2)
                p33.Rear = v156 + (v147 - v156) * Thrash
                v155 = p33.Roll
                v147 = Watch.Roll
                v153 = (v149 - Watch.Down - Watch.Air) / 1.8
                v158 = math.clamp(v153, 0, 1)
                p33.Roll = v155 + v147 * (1 - v158 * v158 * (3 - v158 * 2))
            end
        elseif v143 == 1 then
            Watch = t1.FLOURISH.Watch
            v155 = v149 - 1

            if v155 <= 0 or v155 >= 10.799999999999999 then
                v154 = 0
            elseif v155 < 2.4 then
                v156 = v155 / 2.4
                v147 = math.clamp(v156, 0, 1)
                v154 = v147 * v147 * (3 - v147 * 2)
            elseif v155 < 8.2 then
                v154 = 1
            else
                v147 = (v155 - 2.4 - 5.8) / 2.6
                Thrash = math.clamp(v147, 0, 1)
                v154 = 1 - Thrash * Thrash * (3 - Thrash * 2)
            end

            p33.Ride += Watch.Lift * v154
            p33.Rear += Watch.RearDeg * v154

            if not p35 then
                v156 = t1.STATION.Shore
                Thrash = -(0 - v139)
                v152 = -(v156 - v140)
                p33.Yaw = v141 + ((math.atan2(Thrash, v152) - v141 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v154
            end

            p33.Bend *= 1 - v154
            p33.Roll *= 1 - v154
            p33.Swim = 1 - v154 * 0.4
            v154 = Watch.Fire + Watch.Beam
            v156 = (v149 - Watch.Charge) / (Watch.Fire - Watch.Charge)
            v147 = math.clamp(v156, 0, 1)
            v155 = v147 * v147 * (3 - v147 * 2)
            v147 = Watch.Fire
            Thrash = Watch.Beam
            v152 = t1.BEAM_FADE
            v153 = v149 - v147
            v158 = Thrash - v152 * 2

            local v160

            if v153 <= 0 or v152 + v158 + v152 <= v153 then
                v156 = 0
            elseif v153 < v152 then
                v159 = v153 / v152
                v157 = math.clamp(v159, 0, 1)
                v156 = v157 * v157 * (3 - v157 * 2)
            elseif v153 < v152 + v158 then
                v156 = 1
            else
                v157 = (v153 - v152 - v158) / v152
                v160 = math.clamp(v157, 0, 1)
                v156 = 1 - v160 * v160 * (3 - v160 * 2)
            end

            Thrash = math.max(v155, v156)
            v158 = (v149 - v154) / 1
            v159 = math.clamp(v158, 0, 1)
            p33.Roar = Thrash * (1 - v159 * v159 * (3 - v159 * 2))
            Thrash = t1.SPIN_BOOST * v155 * 1.6
            v158 = (v149 - v154) / 1.5
            v159 = math.clamp(v158, 0, 1)
            p33.Boost = Thrash * (1 - v159 * v159 * (3 - v159 * 2))

            if v149 < Watch.Fire then
                p33.Shake = v155 * 1.5
            else
                p33.Shake = t1.TIDE.Shake * v156
            end

            if v149 < Watch.Fire then
                p33.Charge = v155
            else
                p33.Charge = 0
            end

            p33.Beam = v156
            Thrash = Watch.Thrash * v155
            v158 = (v149 - Watch.Fire) / 0.4
            v159 = math.clamp(v158, 0, 1)
            p33.Thrash = Thrash * (1 - v159 * v159 * (3 - v159 * 2))
            v152 = v149 - Watch.Charge
            v153 = v154 - Watch.Charge - 1

            if v152 <= 0 or v153 + 1 + 0.6 <= v152 then
                Thrash = 0
            elseif v152 < 1 then
                v158 = v152 / 1
                v159 = math.clamp(v158, 0, 1)
                Thrash = v159 * v159 * (3 - v159 * 2)
            elseif v152 < v153 + 1 then
                Thrash = 1
            else
                v159 = (v152 - 1 - v153) / 0.6
                v157 = math.clamp(v159, 0, 1)
                Thrash = 1 - v157 * v157 * (3 - v157 * 2)
            end

            p33.Look = 1 - Thrash
            Thrash = (v149 - Watch.Fire) / Watch.Beam
            v147 = math.clamp(Thrash, 0, 1)
            v152 = Watch.ReachNear
            v158 = Watch.ReachFar
            v157 = 3.141592653589793 * v147
            Thrash = v152 + v158 * math.sin(v157)
            v153 = -Watch.SweepX
            v159 = 3.141592653589793 * v147
            v152 = v153 * math.cos(v159)
            v147 = p33.Yaw
            v158 = v139 - math.sin(v147) * Thrash + math.cos(v147) * v152
            v157 = v140 - math.cos(v147) * Thrash - math.sin(v147) * v152
            v153 = Vector3.new(v158, 0.5, v157)
            v152 = p31.Sea * v153

            if Watch.Charge - 1 < v149 and v149 < v154 + 0.6 then
                aimAt(p31, p33, v152)
                v159 = (v149 - Watch.Charge + 1) / 1.5
                v157 = math.clamp(v159, 0, 1)
                v158 = v157 * v157 * (3 - v157 * 2)
                v160 = (v149 - v154) / 0.6

                local v161 = math.clamp(v160, 0, 1)

                v153 = v158 * (1 - v161 * v161 * (3 - v161 * 2))
                p33.HeadYaw *= v153
                p33.HeadPitch *= v153
            end

            p33.Aim = v152
        elseif v143 == 3 then
            Watch = t1.FLOURISH.Slap
            v154 = 0

            for _, v162 in ipairs({
                    Watch.First,
                    Watch.Second
                }) do
                v153 = v149 - v162

                if v153 > -2.1 and v153 <= 0 then
                    local LiftDeg = Watch.LiftDeg
                    local v164 = math.clamp((v153 + 2.1) / 1.7, 0, 1)

                    v157 = LiftDeg * (v164 * v164 * (3 - v164 * 2))
                    v154 = math.max(v154, v157)
                elseif v153 > 0 and v153 < 1.4 then
                    v159 = v153 / 0.16
                    v158 = math.clamp(v159, 0, 1)
                    v157 = Watch.LiftDeg
                    v159 = v157 + (Watch.SlamDeg - v157) * v158

                    local v166 = math.clamp((v153 - 0.5) / 0.9, 0, 1)

                    v154 = v159 * (1 - v166 * v166 * (3 - v166 * 2))
                end
            end

            p33.TailLift = v154
            p33.Rear += math.abs(v154) * -0.25
        else
            Watch = t1.FLOURISH.Roll
            v155 = (v149 - Watch.From) / Watch.Seconds
            v154 = math.clamp(v155, 0, 1)
            v156 = 3.141592653589793 * v154
            v155 = math.sin(v156)
            v156 = p33.Roll
            v152 = math.clamp(v154, 0, 1)
            p33.Roll = v156 + v152 * v152 * (3 - v152 * 2) * 360
            p33.Ride += Watch.Lift * v155
            p33.Flap = Watch.FlapDeg * v155
            p33.Look = 1 - v155
        end
    end

    return v137, v138
end

local function quiet(p36, p37) -- line: 395
    p36.Beam *= p37
    p36.Charge *= p37

    if p37 <= 0 then
        p36.Aim = nil
    end
end

local function laneBeam(p38, p39, p40, p41) -- line: 403
    -- upvalues: t1 (copy), aimAt (ref)
    local Beam = t1.CHASE.Beam
    local v167 = Beam.Charge + Beam.Seconds

    if not (p41 < 0) and not (v167 + 1 < p41) then
        local v169 = math.clamp(p41 / Beam.Charge, 0, 1)
        local v170 = v169 * v169 * (3 - v169 * 2)
        local Charge, Seconds = Beam.Charge, Beam.Seconds
        local BEAM_FADE = t1.BEAM_FADE
        local v171 = p41 - Charge
        local v172 = Seconds - BEAM_FADE * 2
        local v173

        if v171 <= 0 or BEAM_FADE + v172 + BEAM_FADE <= v171 then
            v173 = 0
        elseif v171 < BEAM_FADE then
            local v175 = math.clamp(v171 / BEAM_FADE, 0, 1)

            v173 = v175 * v175 * (3 - v175 * 2)
        elseif v171 < BEAM_FADE + v172 then
            v173 = 1
        else
            local v177 = math.clamp((v171 - BEAM_FADE - v172) / BEAM_FADE, 0, 1)

            v173 = 1 - v177 * v177 * (3 - v177 * 2)
        end

        local v179 = math.clamp((p41 - v167) / 1, 0, 1)
        local v180 = 1 - v179 * v179 * (3 - v179 * 2)
        local v181 = math.max(v170, v173) * v180
        local v183 = math.clamp(p41 / 0.8, 0, 1)
        local v184 = v183 * v183 * (3 - v183 * 2)
        local v186 = math.clamp((p41 - v167) / 0.6, 0, 1)
        local v187 = v184 * (1 - v186 * v186 * (3 - v186 * 2))

        p39.Roar = math.max(p39.Roar, v181)
        p39.Boost = math.max(p39.Boost, t1.SPIN_BOOST * v170 * 1.6 * v180)

        if p41 < Beam.Charge then
            p39.Shake = v170 * 1.5
        else
            p39.Shake = t1.TIDE.Shake * v173
        end

        p39.Charge = if not (p41 < Beam.Charge) then 0 else v170
        p39.Beam = v173
        p39.Look = math.min(p39.Look, 1 - v187)
        p39.JawWeight *= 1 - v181
        p39.Rear += Beam.RearDeg * v187

        local v191 = math.clamp((p41 - Beam.Charge) / Beam.Seconds, 0, 1)

        if p40.BeamDeep then
            local YawFrom, YawTo = Beam.YawFrom, Beam.YawTo
            local v192 = math.clamp(v191, 0, 1)
            local v193 = v192 * v192 * (3 - v192 * 2)

            p39.HeadYaw = (YawFrom + (YawTo - YawFrom) * v193) * p40.Turn * v187
            p39.HeadPitch = Beam.DeepPitch * v187
            p39.Aim = nil
        else
            local v195 = Beam.ReachNear + Beam.ReachFar * math.sin(3.141592653589793 * v191)
            local SideFrom = Beam.SideFrom
            local v196 = (SideFrom + (Beam.SideTo - SideFrom) * v191) * -p40.Turn
            local Yaw = p39.Yaw
            local v199 = Vector3.new(p39.X - math.sin(Yaw) * v195 + math.cos(Yaw) * v196, 0.5, p39.Z - math.cos(Yaw) * v195 - math.sin(Yaw) * v196)
            local v200 = p38.Sea * v199

            aimAt(p38, p39, v200)
            p39.HeadYaw *= v187
            p39.HeadPitch *= v187
            p39.Aim = v200
        end
    end
end

function t1.Cruise(p42, p43, p44, p45, p46) -- line: 441
    -- upvalues: t1 (copy), RIDE (copy), cruise (copy), laneBeam (copy)
    local Chase = p42.Chase

    if p46 or not Chase.Lane then
        Chase = nil
    end

    local v201, v202 = cruise(p42, p43, p44, p45, Chase)

    if Chase then
        local v203 = Chase.Ride - RIDE.Cruise

        p44.Ride += v203

        if v203 < t1.CHASE.BeamFloor then
            p44.Beam *= 0
            p44.Charge *= 0
            p44.Aim = nil
        end

        if Chase.BeamAt then
            laneBeam(p42, p44, Chase, Chase.Now - Chase.BeamAt)
        end
    end

    return v201, v202
end

local function station(p47) -- line: 458
    -- upvalues: t1 (copy)
    local STATION = t1.STATION

    p47.X = STATION.Side
    p47.Z = STATION.Back
    p47.Yaw = math.atan2(STATION.Side, STATION.Back - STATION.FaceZ)
end

local function along(p48, p49) -- line: 465
    -- upvalues: t1 (copy)
    local STATION = t1.STATION

    p48.X = STATION.Side + p49 * math.sin(p48.Yaw)
    p48.Z = STATION.Back + p49 * math.cos(p48.Yaw)
end

function aimAt(p50, p51, p52) -- line: 471
    -- upvalues: t1 (copy)
    local TIDE = t1.TIDE
    local Joints = p50.Rig.Joints
    local v206 = (p50.Sea * CFrame.new(p51.X, p51.Ride, p51.Z) * CFrame.Angles(0, p51.Yaw, 0) * CFrame.new(Joints.Spine3) * CFrame.Angles(math.rad(p51.Rear), 0, 0) * CFrame.new(-Joints.Spine3)):PointToObjectSpace(p52) - Joints.Mouth
    local v209 = math.atan2(-v206.X, -v206.Z)
    local v212 = math.atan2(v206.Y, (math.sqrt(v206.X * v206.X + v206.Z * v206.Z)))

    p51.HeadYaw = math.clamp(math.deg(v209), -TIDE.AimYawDeg, TIDE.AimYawDeg)
    p51.HeadPitch = math.clamp(math.deg(v212) + t1.JAW.RoarDeg / 2, -TIDE.AimPitchDeg, TIDE.AimPitchDeg)
end

function t1.Enter(p53, p54, p55) -- line: 483
    -- upvalues: t1 (copy), RIDE (copy)
    local ENTER, STATION = t1.ENTER, t1.STATION

    p55.X = STATION.Side
    p55.Z = STATION.Back
    p55.Yaw = math.atan2(STATION.Side, STATION.Back - STATION.FaceZ)
    p55.Stroke = 1

    if p54 < ENTER.Hidden then
        local Far = ENTER.Far
        local STATION = t1.STATION

        p55.X = STATION.Side + Far * math.sin(p55.Yaw)
        p55.Z = STATION.Back + Far * math.cos(p55.Yaw)
        p55.Ride = RIDE.Under
    elseif p54 < ENTER.Sink then
        local v218 = (p54 - ENTER.Hidden) / (ENTER.Sink - ENTER.Hidden)
        local Far, Near = ENTER.Far, ENTER.Near
        local v219 = 1 - (1 - v218) * (1 - v218)
        local v220 = Far + (Near - Far) * v219
        local STATION = t1.STATION

        p55.X = STATION.Side + v220 * math.sin(p55.Yaw)
        p55.Z = STATION.Back + v220 * math.cos(p55.Yaw)

        local Under, Fin = RIDE.Under, RIDE.Fin
        local v222 = math.clamp(v218 * 4, 0, 1)
        local v223 = v222 * v222 * (3 - v222 * 2)

        p55.Ride = Under + (Fin - Under) * v223 + math.sin(v218 * 9) * 14
        p55.Stroke = 2.4 - v218
        p55.Rear = math.sin(v218 * 9) * 3
    elseif p54 < ENTER.Leap then
        local v228 = math.clamp((p54 - ENTER.Sink) / (ENTER.Leap - ENTER.Sink), 0, 1)
        local v229 = v228 * v228 * (3 - v228 * 2)
        local Near = ENTER.Near
        local v230 = Near + (ENTER.LeapFrom - Near) * v229
        local STATION = t1.STATION

        p55.X = STATION.Side + v230 * math.sin(p55.Yaw)
        p55.Z = STATION.Back + v230 * math.cos(p55.Yaw)

        local Fin = RIDE.Fin

        p55.Ride = Fin + (ENTER.LeapBase - Fin) * v229

        local v232 = math.sin(3.141592653589793 * v229) * -14
        local LeapPitch = ENTER.LeapPitch
        local v234 = math.clamp((p54 - ENTER.Leap + 0.7) / 0.7, 0, 1)

        p55.Rear = v232 + LeapPitch * (v234 * v234 * (3 - v234 * 2))
        p55.Stroke = 2
    elseif p54 < ENTER.Land then
        local v235 = (p54 - ENTER.Leap) / (ENTER.Land - ENTER.Leap)
        local LeapFrom = ENTER.LeapFrom
        local v236 = LeapFrom + (ENTER.LeapTo - LeapFrom) * v235
        local STATION = t1.STATION

        p55.X = STATION.Side + v236 * math.sin(p55.Yaw)
        p55.Z = STATION.Back + v236 * math.cos(p55.Yaw)

        local LeapBase, LeapHeight, LeapPitch = ENTER.LeapBase, ENTER.LeapHeight, ENTER.LeapPitch
        local v237 = math.clamp(v235, 0, 1)

        p55.Ride = LeapBase + LeapHeight * 4 * v237 * (1 - v237)
        p55.Rear = LeapPitch * math.cos(3.141592653589793 * v237)
        p55.Roll = ENTER.LeapRoll * math.sin(3.141592653589793 * v235)
        p55.Flap = math.sin(3.141592653589793 * v235) * 28
        p55.JawTo = t1.JAW.RoarDeg
        p55.JawWeight = math.sin(3.141592653589793 * v235)
        p55.Boost = t1.SPIN_BOOST * math.sin(3.141592653589793 * v235)
        p55.Stroke = 1.6
    elseif p54 < ENTER.Rise then
        local v244 = math.clamp((p54 - ENTER.Land) / (ENTER.Rise - ENTER.Land), 0, 1)
        local v245 = v244 * v244 * (3 - v244 * 2)
        local LeapTo = ENTER.LeapTo
        local v246 = LeapTo + (0 - LeapTo) * v245
        local STATION = t1.STATION

        p55.X = STATION.Side + v246 * math.sin(p55.Yaw)
        p55.Z = STATION.Back + v246 * math.cos(p55.Yaw)

        local LeapBase = ENTER.LeapBase

        p55.Ride = LeapBase + (RIDE.Under - LeapBase) * v245

        local v247 = -ENTER.LeapPitch

        p55.Rear = v247 + (0 - v247) * v245
    elseif p54 < ENTER.Dive then
        local v249 = math.clamp((p54 - ENTER.Rise) / (ENTER.Roar - ENTER.Rise), 0, 1)
        local v250 = v249 * v249 * (3 - v249 * 2)
        local Under = RIDE.Under

        p55.Ride = Under + (RIDE.Station - Under) * v250
        p55.Rear = math.sin(3.141592653589793 * math.clamp((p54 - ENTER.Rise) / 4, 0, 1)) * 16

        local v253 = p54 - ENTER.Roar

        if v253 <= 0 or v253 >= 4 then
            p55.Roar = 0
        elseif v253 < 0.6 then
            local v255 = math.clamp(v253 / 0.6, 0, 1)

            p55.Roar = v255 * v255 * (3 - v255 * 2)
        elseif v253 < 3.2 then
            p55.Roar = 1
        else
            local v257 = math.clamp((v253 - 0.6 - 2.6) / 0.8, 0, 1)

            p55.Roar = 1 - v257 * v257 * (3 - v257 * 2)
        end

        p55.Boost = t1.SPIN_BOOST * p55.Roar
        p55.Shake = 2 * p55.Roar
        p55.Rear += 14 * p55.Roar
        p55.HeadYaw = 14 * p55.Roar * math.sin((p54 - ENTER.Roar) * 1.7)

        local v260 = p54 - ENTER.Roar
        local v261

        if v260 <= 0 or v260 >= 2.8 then
            v261 = 0
        elseif v260 < 0.4 then
            local v263 = math.clamp(v260 / 0.4, 0, 1)

            v261 = v263 * v263 * (3 - v263 * 2)
        elseif v260 < 2 then
            v261 = 1
        else
            local v265 = math.clamp((v260 - 0.4 - 1.6) / 0.8, 0, 1)

            v261 = 1 - v265 * v265 * (3 - v265 * 2)
        end

        p55.Thrash = v261 * 0.8

        local v267 = math.clamp((p54 - ENTER.Watch + 0.6) / 1.2, 0, 1)

        p55.Look = v267 * v267 * (3 - v267 * 2)
    elseif p54 < ENTER.Join then
        local v269 = math.clamp((p54 - ENTER.Dive) / (ENTER.Join - ENTER.Dive), 0, 1)
        local v270 = v269 * v269 * (3 - v269 * 2)
        local Station = RIDE.Station

        p55.Ride = Station + (RIDE.Under - Station) * v270
        p55.Rear = math.sin(3.141592653589793 * v270) * -18
        p55.TailLift = math.sin(3.141592653589793 * v270) * -20
    else
        t1.Cruise(p53, p54, p55, false)
        p55.Beam *= 0
        p55.Charge *= 0
        p55.Aim = nil

        local v274 = math.clamp((p54 - ENTER.Join) / (ENTER.End - ENTER.Join), 0, 1)
        local v275 = v274 * v274 * (3 - v274 * 2)
        local Under = RIDE.Under

        p55.Ride = Under + (p55.Ride - Under) * v275
        p55.Rear = p55.Rear + math.sin(3.141592653589793 * v275) * 16
    end
end

function t1.Tide(p56, p57, p58, p59) -- line: 542
    -- upvalues: t1 (copy), RIDE (copy), aimAt (ref)
    local TIDE = t1.TIDE

    if p58 < TIDE.Down then
        t1.Cruise(p56, p57, p59, false)
        p59.Beam *= 0
        p59.Charge *= 0
        p59.Aim = nil

        local v278 = math.clamp(p58 / TIDE.Down, 0, 1)
        local v279 = v278 * v278 * (3 - v278 * 2)
        local Ride = p59.Ride

        p59.Ride = Ride + (RIDE.Under - Ride) * v279
        p59.Rear = p59.Rear + math.sin(3.141592653589793 * v279) * -18
        p59.TailLift = math.sin(3.141592653589793 * v279) * -20
        p59.Look = 0
    elseif TIDE.Sink <= p58 then
        t1.Cruise(p56, p57, p59, false)
        p59.Beam *= 0
        p59.Charge *= 0
        p59.Aim = nil

        local v283 = math.clamp((p58 - TIDE.Sink) / (TIDE.End - TIDE.Sink), 0, 1)
        local v284 = v283 * v283 * (3 - v283 * 2)
        local Under = RIDE.Under

        p59.Ride = Under + (p59.Ride - Under) * v284
        p59.Rear = p59.Rear + math.sin(3.141592653589793 * v284) * 16
    else
        local STATION = t1.STATION

        p59.X = STATION.Side
        p59.Z = STATION.Back
        p59.Yaw = math.atan2(STATION.Side, STATION.Back - STATION.FaceZ)
        p59.Stroke = 0.8

        if p58 < TIDE.Settle then
            local Under, Station = RIDE.Under, RIDE.Station
            local v288 = math.clamp((p58 - TIDE.Down) / (TIDE.Emerge - TIDE.Down), 0, 1)
            local v289 = v288 * v288 * (3 - v288 * 2)

            p59.Ride = Under + (Station - Under) * v289
        else
            local v291 = math.clamp((p58 - TIDE.Settle) / (TIDE.Sink - TIDE.Settle), 0, 1)
            local v292 = v291 * v291 * (3 - v291 * 2)
            local Station = RIDE.Station

            p59.Ride = Station + (RIDE.Under - Station) * v292
            p59.Rear = math.sin(3.141592653589793 * v292) * -18
            p59.TailLift = math.sin(3.141592653589793 * v292) * -20
        end

        local v296 = math.clamp((p58 - TIDE.Emerge) / (TIDE.Fire - TIDE.Emerge), 0, 1)
        local v297 = v296 * v296 * (3 - v296 * 2)
        local Fire, Beam = TIDE.Fire, TIDE.Beam
        local BEAM_FADE = t1.BEAM_FADE
        local v298 = p58 - Fire
        local v299 = Beam - BEAM_FADE * 2
        local v300

        if v298 <= 0 or BEAM_FADE + v299 + BEAM_FADE <= v298 then
            v300 = 0
        elseif v298 < BEAM_FADE then
            local v302 = math.clamp(v298 / BEAM_FADE, 0, 1)

            v300 = v302 * v302 * (3 - v302 * 2)
        elseif v298 < BEAM_FADE + v299 then
            v300 = 1
        else
            local v304 = math.clamp((v298 - BEAM_FADE - v299) / BEAM_FADE, 0, 1)

            v300 = 1 - v304 * v304 * (3 - v304 * 2)
        end

        local Ride = p59.Ride
        local Lift = TIDE.Lift
        local v305 = p58 - TIDE.Emerge
        local v306 = TIDE.Fire - TIDE.Emerge
        local Beam2 = TIDE.Beam
        local v307

        if v305 <= 0 or v306 + Beam2 + 1.5 <= v305 then
            v307 = 0
        elseif v305 < v306 then
            local v309 = math.clamp(v305 / v306, 0, 1)

            v307 = v309 * v309 * (3 - v309 * 2)
        elseif v305 < v306 + Beam2 then
            v307 = 1
        else
            local v311 = math.clamp((v305 - v306 - Beam2) / 1.5, 0, 1)

            v307 = 1 - v311 * v311 * (3 - v311 * 2)
        end

        p59.Ride = Ride + Lift * v307
        p59.Rear = p59.Rear + TIDE.RearDeg * math.sin(3.141592653589793 * math.clamp((p58 - TIDE.Down) / 3.5, 0, 1))

        local Rear2 = p59.Rear
        local v314 = TIDE.LeanDeg * v297
        local v316 = math.clamp((p58 - TIDE.Fire) / 0.35, 0, 1)

        p59.Rear = Rear2 + v314 * (1 - v316 * v316 * (3 - v316 * 2))
        p59.Rear += TIDE.RecoilDeg * v300

        local v317 = math.max(v297, v300)
        local v319 = math.clamp((p58 - TIDE.Fire - TIDE.Beam) / 1, 0, 1)

        p59.Roar = v317 * (1 - v319 * v319 * (3 - v319 * 2))

        local v320 = t1.SPIN_BOOST * (v297 * 1.6)
        local v322 = math.clamp((p58 - TIDE.Fire - TIDE.Beam) / 1.5, 0, 1)

        p59.Boost = v320 * (1 - v322 * v322 * (3 - v322 * 2))

        if p58 < TIDE.Fire then
            p59.Shake = v297 * 1.5
        else
            p59.Shake = TIDE.Shake * v300
        end

        local v323 = v297 * 0.5
        local v325 = math.clamp((p58 - TIDE.Fire) / 0.4, 0, 1)

        p59.Thrash = v323 * (1 - v325 * v325 * (3 - v325 * 2))
        p59.Charge = if not (p58 < TIDE.Fire) then 0 else v297
        p59.Beam = v300

        local v327 = math.clamp((p58 - TIDE.Fire) / TIDE.Beam, 0, 1)
        local v334 = Vector3.new(-TIDE.SweepX * math.cos(3.141592653589793 * v327), 0.5, -TIDE.ReachNear - TIDE.ReachFar * math.sin(3.141592653589793 * v327))
        local v335 = p56.Sea * v334

        if TIDE.Emerge - 1 < p58 and p58 < TIDE.Fire + TIDE.Beam + 0.6 then
            aimAt(p56, p59, v335)

            local v337 = math.clamp((p58 - TIDE.Emerge + 1) / 1.5, 0, 1)
            local v338 = v337 * v337 * (3 - v337 * 2)
            local v340 = math.clamp((p58 - TIDE.Fire - TIDE.Beam) / 0.6, 0, 1)
            local v341 = v338 * (1 - v340 * v340 * (3 - v340 * 2))

            p59.HeadYaw *= v341
            p59.HeadPitch *= v341
        end

        p59.Aim = v335
    end
end

function t1.Calm(p60, p61, p62, p63) -- line: 598
    -- upvalues: t1 (copy), RIDE (copy), aimAt (ref)
    local CALM = t1.CALM

    p63.Gold = true

    if p62 < CALM.Down then
        t1.Cruise(p60, p61, p63, false)
        p63.Beam *= 0
        p63.Charge *= 0
        p63.Aim = nil

        local v343 = math.clamp(p62 / CALM.Down, 0, 1)
        local v344 = v343 * v343 * (3 - v343 * 2)
        local Ride = p63.Ride

        p63.Ride = Ride + (RIDE.Under - Ride) * v344
        p63.Rear = p63.Rear + math.sin(3.141592653589793 * v344) * -18
        p63.Look = 0
    else
        local STATION = t1.STATION

        p63.X = STATION.Side
        p63.Z = STATION.Back
        p63.Yaw = math.atan2(STATION.Side, STATION.Back - STATION.FaceZ)
        p63.Stroke = 0.8

        local v348 = math.clamp((p62 - CALM.Emerge) / (CALM.Fire - CALM.Emerge), 0, 1)
        local v349 = v348 * v348 * (3 - v348 * 2)
        local Fire, Beam = CALM.Fire, CALM.Beam
        local BEAM_FADE = t1.BEAM_FADE
        local v350 = p62 - Fire
        local v351 = Beam - BEAM_FADE * 2
        local v352

        if v350 <= 0 or BEAM_FADE + v351 + BEAM_FADE <= v350 then
            v352 = 0
        elseif v350 < BEAM_FADE then
            local v354 = math.clamp(v350 / BEAM_FADE, 0, 1)

            v352 = v354 * v354 * (3 - v354 * 2)
        elseif v350 < BEAM_FADE + v351 then
            v352 = 1
        else
            local v356 = math.clamp((v350 - BEAM_FADE - v351) / BEAM_FADE, 0, 1)

            v352 = 1 - v356 * v356 * (3 - v356 * 2)
        end

        if p62 < CALM.Crouch then
            local v357 = p62 - CALM.Down
            local v358 = CALM.Emerge - CALM.Down
            local v359 = CALM.Fire + CALM.Beam - CALM.Emerge
            local v360 = CALM.Crouch - CALM.Fire - CALM.Beam
            local v361

            if v357 <= 0 or v358 + v359 + v360 <= v357 then
                v361 = 0
            elseif v357 < v358 then
                local v363 = math.clamp(v357 / v358, 0, 1)

                v361 = v363 * v363 * (3 - v363 * 2)
            elseif v357 < v358 + v359 then
                v361 = 1
            else
                local v365 = math.clamp((v357 - v358 - v359) / v360, 0, 1)

                v361 = 1 - v365 * v365 * (3 - v365 * 2)
            end

            local Under, Station = RIDE.Under, RIDE.Station
            local v367 = math.clamp((p62 - CALM.Down) / (CALM.Emerge - CALM.Down), 0, 1)
            local v368 = v367 * v367 * (3 - v367 * 2)

            p63.Ride = Under + (Station - Under) * v368
            p63.Rear = CALM.RearDeg * v361

            local v371 = math.clamp(math.clamp((p62 - CALM.Fire) / CALM.Beam, 0, 1), 0, 1)
            local v372 = v371 * v371 * (3 - v371 * 2)
            local v374 = math.clamp((v372 - CALM.SkyFrom) / (1 - CALM.SkyFrom), 0, 1)
            local v375 = v374 * v374 * (3 - v374 * 2)
            local AimFromX = CALM.AimFromX
            local v376 = AimFromX + (CALM.AimToX - AimFromX) * v372
            local v377 = 0.5 + CALM.AimHeight * v375
            local AimFromZ = CALM.AimFromZ
            local v379 = Vector3.new(v376, v377, AimFromZ + (CALM.AimToZ - AimFromZ) * v372)
            local v380 = p60.Sea * v379

            p63.Yaw = p63.Yaw + ((math.atan2(p63.X - v379.X, p63.Z - v379.Z) - p63.Yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * CALM.Turn * v361
            aimAt(p60, p63, v380)
            p63.HeadYaw *= v361
            p63.HeadPitch *= v361
            p63.Aim = v380

            local v383 = math.max(v349, v352)
            local v385 = math.clamp((p62 - CALM.Fire - CALM.Beam) / 1, 0, 1)

            p63.Roar = v383 * (1 - v385 * v385 * (3 - v385 * 2))

            local v386 = t1.SPIN_BOOST * v349 * 1.6
            local v388 = math.clamp((p62 - CALM.Fire - CALM.Beam) / 1.5, 0, 1)

            p63.Boost = v386 * (1 - v388 * v388 * (3 - v388 * 2))

            if p62 < CALM.Fire then
                p63.Shake = v349 * 1.5
            else
                p63.Shake = t1.TIDE.Shake * v352
            end

            if not (p62 < CALM.Fire) then
                v349 = 0
            end

            p63.Charge = v349
            p63.Beam = v352
        elseif p62 < CALM.Leap then
            local v390 = math.clamp((p62 - CALM.Crouch) / (CALM.Leap - CALM.Crouch), 0, 1)
            local v391 = v390 * v390 * (3 - v390 * 2)
            local Station = RIDE.Station

            p63.Ride = Station + (CALM.LeapBase - Station) * v391

            local LeapPitch = CALM.LeapPitch
            local v393 = math.clamp((p62 - CALM.Leap + 0.6) / 0.6, 0, 1)

            p63.Rear = LeapPitch * (v393 * v393 * (3 - v393 * 2)) - math.sin(3.141592653589793 * v391) * 8
        elseif p62 < CALM.Land then
            local v396 = (p62 - CALM.Leap) / (CALM.Land - CALM.Leap)
            local LeapBase, LeapHeight, LeapPitch = CALM.LeapBase, CALM.LeapHeight, CALM.LeapPitch
            local v397 = math.clamp(v396, 0, 1)

            p63.Ride = LeapBase + LeapHeight * 4 * v397 * (1 - v397)
            p63.Rear = LeapPitch * math.cos(3.141592653589793 * v397)

            local v399 = math.clamp(v396, 0, 1)

            p63.Roll = v399 * v399 * (3 - v399 * 2) * 360
            p63.Flap = math.sin(3.141592653589793 * v396) * 30
            p63.JawTo = t1.JAW.RoarDeg
            p63.JawWeight = math.sin(3.141592653589793 * v396)
            p63.Boost = t1.SPIN_BOOST * math.sin(3.141592653589793 * v396)
            p63.Z = t1.STATION.Back - 50 * v396
            p63.X = t1.STATION.Side - 30 * v396
        elseif p62 < CALM.Bow then
            local v404 = math.clamp((p62 - CALM.Land) / (CALM.Bow - CALM.Land), 0, 1)
            local v405 = v404 * v404 * (3 - v404 * 2)

            p63.Z = t1.STATION.Back - 50
            p63.X = t1.STATION.Side - 30

            local LeapBase = CALM.LeapBase

            p63.Ride = LeapBase + (RIDE.Station - 20 - LeapBase) * v405

            local v406 = -CALM.LeapPitch

            p63.Rear = v406 + (CALM.BowDeg - v406) * v405
            p63.HeadPitch = v405 * -10
            p63.JawTo = t1.JAW.ShutDeg
            p63.JawWeight = v405
            p63.Swim = 1 - v405 * 0.5
        else
            local v408 = math.clamp((p62 - CALM.Bow) / (CALM.End - CALM.Bow), 0, 1)
            local v409 = v408 * v408 * (3 - v408 * 2)

            p63.Z = t1.STATION.Back - 50
            p63.X = t1.STATION.Side - 30

            local v410 = RIDE.Station - 20
            local v411 = RIDE.Under - 40
            local v412 = v409 * v409

            p63.Ride = v410 + (v411 - v410) * v412
            p63.Rear = CALM.BowDeg - v409 * 14
            p63.HeadPitch = -10
            p63.JawTo = t1.JAW.ShutDeg
            p63.JawWeight = 1
            p63.Swim = 0.5
            p63.TailLift = -14 + CALM.WaveDeg * math.sin(6.283185307179586 * (p62 - CALM.Bow) / CALM.WavePeriod)
        end
    end
end

function t1.Latch(p64, p65) -- line: 671
    -- upvalues: t1 (copy)
    local v414 = if not (p65.SurgeEnds and p65.SurgeEnds > 0) then nil else p65.SurgeEnds - p65.SurgeSeconds

    if v414 ~= p64.RawSurge then
        p64.RawSurge = v414

        local v415

        if v414 then
            v415 = math.max(v414, p64.StartedAt + t1.ENTER.Dive)

            if p64.SurgeAt and v415 < p64.SurgeAt + t1.TIDE.End then
                v415 = p64.SurgeAt + t1.TIDE.End
            end

            if type(p65.SurgeShow) == "number" then
                v415 = p65.SurgeShow
            end

            if p64.SurgeAt and p64.SurgeAt < v415 then
                p64.SurgeWas = p64.SurgeAt
            end

            p64.SurgeAt = v415
        end
    end

    local CalmedAt = p65.CalmedAt

    if CalmedAt and not p64.CalmAt then
        p64.CalmAt = math.max(CalmedAt, p64.StartedAt + t1.ENTER.Join)
    end
end

function t1.Mode(p66, p67) -- line: 693
    -- upvalues: t1 (copy)
    local v418 = p67 - p66.StartedAt
    local ENTER = t1.ENTER

    if p66.CalmAt and p66.CalmAt <= p67 and ENTER.Join <= v418 then
        return "Calm", p67 - p66.CalmAt
    end

    local SurgeAt = p66.SurgeAt

    if SurgeAt and SurgeAt <= p67 and p67 < SurgeAt + t1.TIDE.End and ENTER.Join <= v418 then
        return "Tide", p67 - SurgeAt
    end

    local SurgeWas = p66.SurgeWas

    if SurgeWas and SurgeWas <= p67 and p67 < SurgeWas + t1.TIDE.End and ENTER.Join <= v418 then
        return "Tide", p67 - SurgeWas
    end

    if v418 < ENTER.End then
        return "Enter", v418
    end

    return "Cruise", v418
end

function t1.Blocked(p68, p69, p70) -- line: 713
    -- upvalues: RaidConfig (copy)
    return RaidConfig.HuntBlocked(p70, p69.SurgeEnds, p69.SurgeShow, p69.CalmedAt, p68.EndsAt)
end

function t1.Chase(p71, p72, p73, p74, p75, p76) -- line: 717
    -- upvalues: t1 (copy), RIDE (copy)
    local CHASE = t1.CHASE
    local Chase = p71.Chase
    local EndsAt = p71.EndsAt and p75.LeaveSeconds and p71.EndsAt - p75.LeaveSeconds <= p72
    local Cruise = RIDE.Cruise
    local Steal = CHASE.Steal

    if Chase.StealAt then
        local v419 = p72 - Chase.StealAt
        local In, Hold, Out = Steal.In, Steal.Hold, Steal.Out

        if v419 <= 0 or In + Hold + Out <= v419 then
            Chase.Pass = 0
        elseif v419 < In then
            local v421 = math.clamp(v419 / In, 0, 1)

            Chase.Pass = v421 * v421 * (3 - v421 * 2)
        elseif v419 < In + Hold then
            Chase.Pass = 1
        else
            local v423 = math.clamp((v419 - In - Hold) / Out, 0, 1)

            Chase.Pass = 1 - v423 * v423 * (3 - v423 * 2)
        end
    else
        Chase.Pass = 0
    end

    local v424, v425, v426, v427, v428, v429, v430, v431, v432

    if not p76 or p74 ~= "Cruise" or EndsAt then
        v430 = false
        v428 = 0
        v429 = 0
        v431 = Cruise
        v432 = 0
    else
        local Sea = p71.Sea

        v424 = Sea:PointToObjectSpace(p76.From)
        v425 = Sea:PointToObjectSpace(p76.Bait)
        v426 = Sea:VectorToObjectSpace(p76.Axis)
        v427 = Sea:VectorToObjectSpace(p76.Far)

        if Chase.Id ~= p76.Id then
            Chase.Id = p76.Id
            Chase.Along = nil
            Chase.Out = nil
            Chase.Speed = 0
            Chase.Drift = 0
        end

        local v433 = (v425.X - v424.X) * v426.X + (v425.Z - v424.Z) * v426.Z
        local v434 = if not (Chase.Along and p73 > 0) then 0 else (v433 - Chase.Along) / p73

        Chase.Along = v433
        Chase.Speed = Chase.Speed + (v434 - Chase.Speed) * math.min(p73 * CHASE.SpeedRate, 1)

        if math.abs(Chase.Speed) < CHASE.Still then
            Chase.Drift = math.min(Chase.Drift + CHASE.Drift * p73, CHASE.DriftMax)
        end

        local v440 = math.max(v433 - CHASE.Behind + Chase.Drift + math.max(Chase.Speed, 0) / CHASE.Follow, CHASE.MinOut)

        Chase.Out = math.max(Chase.Out or v440, v440)

        local Weave = CHASE.Weave
        local v442 = 1 - Chase.Pass
        local v443 = 6.283185307179586 * p72 / Weave.SidePeriod
        local Far = CHASE.Far
        local Far2 = Steal.Far
        local Pass = Chase.Pass
        local v444 = Far + (Far2 - Far) * Pass + Weave.Side * math.sin(v443) * v442
        local v447 = math.max(Chase.Out + Weave.Along * math.sin(6.283185307179586 * p72 / Weave.AlongPeriod) * v442, CHASE.MinOut)

        v428 = v424.X + v426.X * v447 + v427.X * v444
        v429 = v424.Z + v426.Z * v447 + v427.Z * v444
        v431 = if v425.Y > CHASE.Surface then RIDE.Cruise else math.min(v425.Y - CHASE.UnderGap, CHASE.UnderMax)

        local v451 = math.atan2(-v426.X, -v426.Z)

        Chase.Turn = (v425.X - v428) * math.cos(v451) - (v425.Z - v429) * math.sin(v451) > 0 and -1 or 1
        Chase.Lean = math.cos(v443) * v442 * (v427.Z * math.sin(v451) - v427.X * math.cos(v451) > 0 and 1 or -1)
        v430 = true
        v432 = v451 + math.rad(Weave.YawDeg) * Chase.Lean
    end

    local v452 = Chase.Lane ~= v430

    if Chase.Lane and v430 then
        local v453 = v428 - Chase.X
        local v454 = v429 - Chase.Z

        v452 = v453 * v453 + v454 * v454 > CHASE.Snap * CHASE.Snap
    end

    Chase.Sinking = v452

    if v452 then
        Chase.Hide = math.min(Chase.Hide + p73 / CHASE.Hide, 1)

        if Chase.Hide >= 1 then
            Chase.Lane = v430
            Chase.Feed = nil

            if v430 then
                Chase.X = v428
                Chase.Z = v429
                Chase.Yaw = v432
                Chase.Ride = v431
            end

            p71.LastRoot = nil
            p71.Blend = nil
            Chase.BeamAt = nil
            Chase.BeamNext = math.max(Chase.BeamNext or 0, p72 + CHASE.Rise + CHASE.Beam.After)
        end
    else
        Chase.Hide = math.max(Chase.Hide - p73 / CHASE.Rise, 0)
    end

    if Chase.Lane and v430 and not v452 then
        local v460 = 1 - math.exp(-CHASE.Follow * p73)

        Chase.X += (v428 - Chase.X) * v460
        Chase.Z += (v429 - Chase.Z) * v460
        Chase.Ride = Chase.Ride + (v431 - Chase.Ride) * (1 - math.exp(-CHASE.RideRate * p73))
        Chase.Yaw = v432
    end

    Chase.Now = p72

    local Beam = CHASE.Beam

    if Chase.BeamAt and (not Chase.Lane or p72 - Chase.BeamAt > Beam.Charge + Beam.Seconds + 1) then
        Chase.BeamAt = nil
    end

    if Chase.Lane and v430 and Chase.Hide <= 0 and not Chase.BeamAt and (Chase.BeamNext or 0) <= p72 then
        Chase.BeamAt = p72
        Chase.BeamNext = p72 + Beam.Every

        local v463 = Chase.Ride - RIDE.Cruise < CHASE.BeamFloor

        Chase.BeamDeep = v463
    end
end

function t1.HuntPoint(p77, p78) -- line: 807
    -- upvalues: t1 (copy), RIDE (copy), Every (copy), First (copy)
    local Chase = p77.Chase

    if Chase.Lane and Chase.Feed then
        return Chase.Feed
    end

    local v464 = p77.HuntPoints[p78]

    if v464 then
        return v464
    end

    local Scratch = p77.Scratch

    Scratch.X = 0
    Scratch.Z = 0
    Scratch.Yaw = 0
    Scratch.Ride = RIDE.Cruise
    Scratch.Rear = 0
    Scratch.Roll = 0
    Scratch.Bend = 0
    Scratch.TailLift = 0
    Scratch.Flap = 0
    Scratch.Boost = 0
    Scratch.Shake = 0
    Scratch.Thrash = 0
    Scratch.Stroke = 1
    Scratch.Swim = 1
    Scratch.Roar = 0
    Scratch.JawTo = 0
    Scratch.JawWeight = 0
    Scratch.Look = 0
    Scratch.HeadPitch = 0
    Scratch.HeadYaw = 0
    Scratch.Beam = 0
    Scratch.Charge = 0
    Scratch.Gold = false
    Scratch.Aim = nil
    Scratch.Sky = false

    local v465 = First + p78 * Every

    t1.Cruise(p77, v465, Scratch, true, true)

    local Joints = p77.Rig.Joints
    local v467 = p77.Sea * CFrame.new(Scratch.X, Scratch.Ride, Scratch.Z) * CFrame.Angles(0, Scratch.Yaw, 0) * CFrame.new(Joints.Spine3) * CFrame.Angles(math.rad(Scratch.Rear), 0, 0) * CFrame.new(-Joints.Spine3) * Joints.Mouth
    local v468 = Vector3.new(v467.X, p77.WaterY, v467.Z)

    p77.HuntPoints[p78] = v468

    return v468
end

function t1.Look(p79, p80, p81, p82) -- line: 828
    -- upvalues: t1 (copy)
    local LOOK = t1.LOOK
    local v469, v470

    if p81 then
        local v471 = p80:VectorToObjectSpace(p81 - p80 * p79.Rig.Joints.Neck)

        if v471.Magnitude > 1 and v471.Magnitude < LOOK.Range then
            local v472 = math.rad(LOOK.YawDeg)
            local v473 = math.rad(LOOK.PitchDeg)
            local v476 = math.atan2(-v471.X, -v471.Z)

            if math.abs(v476) < v472 * 2.2 then
                v469 = math.clamp(v476, -v472, v472)
                v470 = math.clamp(math.atan2(v471.Y, (math.sqrt(v471.X * v471.X + v471.Z * v471.Z))), -v473, v473)
            else
                v469 = 0
                v470 = 0
            end
        else
            v469 = 0
            v470 = 0
        end
    else
        v469 = 0
        v470 = 0
    end

    local v483 = math.min(LOOK.Rate * p82, 1)

    p79.LookYaw += (v469 - p79.LookYaw) * v483
    p79.LookPitch += (v470 - p79.LookPitch) * v483
end

function t1.Frame(p83, p84, p85, p86, p87, p88) -- line: 849
    -- upvalues: t1 (copy), RIDE (copy), Every (copy), First (copy)
    local JAW = t1.JAW
    local Pose, Frame, Mods = p83.Pose, p83.Frame, p83.Mods

    Mods.X = 0
    Mods.Z = 0
    Mods.Yaw = 0
    Mods.Ride = RIDE.Cruise
    Mods.Rear = 0
    Mods.Roll = 0
    Mods.Bend = 0
    Mods.TailLift = 0
    Mods.Flap = 0
    Mods.Boost = 0
    Mods.Shake = 0
    Mods.Thrash = 0
    Mods.Stroke = 1
    Mods.Swim = 1
    Mods.Roar = 0
    Mods.JawTo = 0
    Mods.JawWeight = 0
    Mods.Look = 0
    Mods.HeadPitch = 0
    Mods.HeadYaw = 0
    Mods.Beam = 0
    Mods.Charge = 0
    Mods.Gold = false
    Mods.Aim = nil
    Mods.Sky = false

    local v484 = p84 - p83.StartedAt
    local v486 = math.clamp(p86.Tide or 0, 0, 3)

    t1.Latch(p83, p86)

    local v487, v488 = t1.Mode(p83, p84)
    local Chase = p83.Chase

    t1.Chase(p83, p84, p85, v487, p86, p88)

    local Hunt = Frame.Hunt

    Hunt.Index = nil

    if not Chase.Lane or v487 == "Cruise" then
        if v487 == "Enter" then
            t1.Enter(p83, v484, Mods)
        elseif v487 == "Calm" then
            t1.Calm(p83, v484, v488, Mods)
        elseif v487 == "Tide" then
            t1.Tide(p83, v484, v488, Mods)
        else
            local v489, v490 = t1.Period(v484)
            local v491 = v489 == nil or t1.Blocked(p83, p86, p83.StartedAt + First + v489 * Every)

            t1.Cruise(p83, v484, Mods, not v491)

            if v489 and not v491 then
                Hunt.Index = v489
                Hunt.Phase = v490
                Hunt.Point = t1.HuntPoint(p83, v489)
            end

            if p83.EndsAt and p86.LeaveSeconds then
                local v493 = math.clamp((p84 - (p83.EndsAt - p86.LeaveSeconds)) / p86.LeaveSeconds, 0, 1)

                if v493 > 0 then
                    local v494 = v493 * v493
                    local Ride = Mods.Ride

                    Mods.Ride = Ride + (RIDE.Under - 40 - Ride) * v494
                    Mods.Rear = Mods.Rear + math.sin(3.141592653589793 * math.min(v493 * 1.5, 1)) * -16
                    Mods.TailLift = Mods.TailLift + math.sin(3.141592653589793 * math.min(v493 * 1.5, 1)) * -20
                    Mods.Look *= 1 - v493
                    Mods.Beam *= 0
                    Mods.Charge *= 0
                    Mods.Aim = nil
                end
            end
        end
    else
        t1.Cruise(p83, v484, Mods, false)
        Mods.Beam *= 0
        Mods.Charge *= 0
        Mods.Aim = nil
    end

    if v487 ~= "Cruise" and not Chase.Lane then
        local v499, v500 = t1.Period(v484)

        if v499 and v500 < t1.LUNGE.Bite and not t1.Blocked(p83, p86, p83.StartedAt + First + v499 * Every) then
            Hunt.Index = v499
            Hunt.Phase = -1
            Hunt.Point = t1.HuntPoint(p83, v499)
        end
    end

    if Chase.Hide > 0 then
        local v501 = math.clamp(Chase.Hide, 0, 1)
        local v502 = v501 * v501 * (3 - v501 * 2)
        local Ride, Ride2 = Mods.Ride, Mods.Ride

        Mods.Ride = math.min(Ride, Ride2 + (RIDE.Under - Ride2) * v502)
        Mods.Rear = Mods.Rear + (if Chase.Sinking then -16 else 14) * math.sin(3.141592653589793 * Chase.Hide)
        Mods.Look *= 1 - v502

        local v507 = math.clamp(Chase.Hide / 0.3, 0, 1)
        local v508 = 1 - v507 * v507 * (3 - v507 * 2)

        Mods.Beam *= v508
        Mods.Charge *= v508

        if v508 <= 0 then
            Mods.Aim = nil
        end
    end

    if Chase.Lane and Chase.Pass > 0 then
        local Steal = t1.CHASE.Steal
        local WideDeg, ShutDeg = JAW.WideDeg, JAW.ShutDeg
        local v510 = math.clamp((p84 - Chase.StealAt - Steal.Bite) / Steal.Shut, 0, 1)
        local v511 = v510 * v510 * (3 - v510 * 2)

        Mods.JawTo = WideDeg + (ShutDeg - WideDeg) * v511
        Mods.JawWeight = math.max(Mods.JawWeight, Chase.Pass)
    end

    local v512 = p83.Sea * CFrame.new(Mods.X, Mods.Ride, Mods.Z) * CFrame.Angles(0, Mods.Yaw, 0)
    local LastRoot, Blend = p83.LastRoot, p83.Blend

    if LastRoot and p85 < 0.2 and (v512.Position - LastRoot.Position).Magnitude > t1.BLEND.Jump and not Blend then
        Blend = {
            Age = 0,
            From = LastRoot
        }
        p83.Blend = Blend
    end

    if Blend then
        Blend.Age += p85

        local v514 = math.clamp(Blend.Age / t1.BLEND.Seconds, 0, 1)
        local v515 = v514 * v514 * (3 - v514 * 2)

        if v515 >= 1 then
            p83.Blend = nil
        else
            v512 = Blend.From:Lerp(v512, v515)
        end
    end

    p83.LastRoot = v512

    local v516 = if not (LastRoot and p85 > 0) then 0 else (v512.Position - LastRoot.Position).Magnitude / p85
    local v517 = p87

    if Chase.Lane then
        v517 = if p88 then p88.Bait else nil

        local _, v518 = t1.Period(v484)
        local Bite = t1.LUNGE.Bite
        local v519 = if not v518 then First - v484 elseif v518 < Bite then Bite - v518 else Bite + Every - v518
        local CHASE = t1.CHASE
        local v520 = CHASE.FeedLead + CHASE.FeedPerSecond * math.clamp(v519, 0, CHASE.FeedSeconds)
        local v522 = v512 * (p83.Rig.Joints.Mouth + Vector3.new(0, 0, -v520))

        Chase.Feed = Vector3.new(v522.X, math.min(v522.Y, p83.WaterY), v522.Z)
    end

    local Look = t1.Look

    if not (Mods.Look > 0.05 and (Chase.Lane or Mods.Ride > RIDE.Fin - 20)) then
        v517 = nil
    end

    Look(p83, v512, v517, p85)

    local v525 = JAW.RestDeg + JAW.BreathDeg * (math.sin(6.283185307179586 * v484 / JAW.Period) * 0.5 + 0.5) + (JAW.TideDeg[v486] or 0)
    local RoarDeg = JAW.RoarDeg
    local Roar = Mods.Roar
    local v526 = v525 + (RoarDeg - v525) * Roar
    local JawTo, JawWeight = Mods.JawTo, Mods.JawWeight

    Pose.Jaw = v526 + (JawTo - v526) * JawWeight
    Pose.Yaw = p83.LookYaw * Mods.Look + math.rad(Mods.HeadYaw)
    Pose.Pitch = p83.LookPitch * Mods.Look + math.rad(Mods.HeadPitch)
    Pose.Rear = Mods.Rear
    Pose.Roll = Mods.Roll
    Pose.Bend = Mods.Bend
    Pose.TailLift = Mods.TailLift
    Pose.Flap = Mods.Flap
    Pose.Shake = Mods.Shake
    Pose.Thrash = Mods.Thrash
    Pose.Stroke = Mods.Stroke
    Pose.Spin = t1.SPIN[v486 + 1] + Mods.Boost
    Pose.Swim = Mods.Swim
    Frame.Root = v512
    Frame.Pose = Pose
    Frame.Mode = v487
    Frame.Clock = v488
    Frame.Beam = Mods.Beam
    Frame.Charge = Mods.Charge
    Frame.Gold = Mods.Gold
    Frame.Aim = Mods.Aim
    Frame.Sky = Mods.Sky
    Frame.Ride = Mods.Ride
    Frame.Speed = v516
    Frame.Roar = Mods.Roar

    return Frame
end

function t1.Cues(p89, p90, p91) -- line: 980
    -- upvalues: t1 (copy), Every (copy), First (copy)
    table.clear(p91)

    local StartedAt = p89.StartedAt
    local ENTER = t1.ENTER

    local function add(p92, p93, p94, p95, p96) -- line: 984
        -- upvalues: p91 (copy)
        table.insert(p91, {
            At = p92,
            Sound = p93,
            Burst = p94,
            Gain = p95 or 1,
            Shake = p96
        })
    end

    table.insert(p91, {
        Sound = "Rumble",
        Burst = nil,
        Gain = 1,
        Shake = nil,
        At = StartedAt + 0.1
    })
    table.insert(p91, {
        Sound = "Far",
        Burst = nil,
        Gain = 1,
        Shake = nil,
        At = StartedAt + ENTER.Hidden
    })
    table.insert(p91, {
        Sound = "Whoosh",
        Burst = nil,
        Gain = 1,
        Shake = nil,
        At = StartedAt + ENTER.Hidden + 0.5
    })
    table.insert(p91, {
        Sound = "Breach",
        Burst = nil,
        Gain = 1.2,
        Shake = nil,
        At = StartedAt + ENTER.Leap + 0.2
    })
    table.insert(p91, {
        Sound = "Crash",
        Burst = nil,
        Gain = 1.2,
        Shake = 1,
        At = StartedAt + ENTER.Land - 0.2
    })
    table.insert(p91, {
        Sound = "Surface",
        Burst = nil,
        Gain = 1,
        Shake = nil,
        At = StartedAt + ENTER.Rise + 0.4
    })
    table.insert(p91, {
        Sound = "Call",
        Burst = nil,
        Gain = 1.2,
        Shake = 0.8,
        At = StartedAt + ENTER.Roar
    })
    table.insert(p91, {
        Sound = nil,
        Burst = nil,
        Gain = 1,
        Shake = 0.6,
        At = StartedAt + ENTER.Roar + 0.7
    })
    table.insert(p91, {
        Sound = nil,
        Burst = nil,
        Gain = 1,
        Shake = 0.6,
        At = StartedAt + ENTER.Roar + 1.4
    })
    table.insert(p91, {
        Sound = "Dive",
        Burst = nil,
        Gain = 1,
        Shake = nil,
        At = StartedAt + ENTER.Dive + 0.6
    })

    local BeamAt = p89.Chase.BeamAt

    if BeamAt then
        table.insert(p91, {
            Sound = "Charge",
            Burst = nil,
            Gain = 1,
            Shake = nil,
            At = BeamAt + 0.4
        })
        table.insert(p91, {
            Sound = "Fire",
            Burst = "Muzzle",
            Gain = 1.2,
            Shake = 0.4,
            At = BeamAt + t1.CHASE.Beam.Charge
        })
    end

    for _, v529 in ipairs({
            p89.SurgeWas or false,
            p89.SurgeAt or false
        }) do
        if v529 then
            local TIDE = t1.TIDE

            table.insert(p91, {
                Sound = "Dive",
                Burst = nil,
                Gain = 1,
                Shake = nil,
                At = v529 + 0.4
            })
            table.insert(p91, {
                Sound = "Surface",
                Burst = nil,
                Gain = 1,
                Shake = nil,
                At = v529 + TIDE.Down + 0.5
            })
            table.insert(p91, {
                Sound = "Charge",
                Burst = nil,
                Gain = 1,
                Shake = nil,
                At = v529 + TIDE.Emerge
            })
            table.insert(p91, {
                Sound = "Fire",
                Burst = "Muzzle",
                Gain = 1.2,
                Shake = 0.6,
                At = v529 + TIDE.Fire
            })
            table.insert(p91, {
                Sound = "Call",
                Burst = nil,
                Gain = 1,
                Shake = nil,
                At = v529 + TIDE.Fire + 0.1
            })
            table.insert(p91, {
                Sound = "Dive",
                Burst = nil,
                Gain = 1,
                Shake = nil,
                At = v529 + TIDE.Settle + 0.6
            })
        end
    end

    local CalmAt = p89.CalmAt

    if CalmAt then
        local CALM = t1.CALM

        table.insert(p91, {
            Sound = "Dive",
            Burst = nil,
            Gain = 1,
            Shake = nil,
            At = CalmAt + 0.4
        })
        table.insert(p91, {
            Sound = "Surface",
            Burst = nil,
            Gain = 1,
            Shake = nil,
            At = CalmAt + CALM.Down + 0.5
        })
        table.insert(p91, {
            Sound = "Charge",
            Burst = nil,
            Gain = 1,
            Shake = nil,
            At = CalmAt + CALM.Emerge
        })
        table.insert(p91, {
            Sound = "Fire",
            Burst = "Muzzle",
            Gain = 1.2,
            Shake = 0.6,
            At = CalmAt + CALM.Fire
        })
        table.insert(p91, {
            Sound = "Crest",
            Burst = nil,
            Gain = 1,
            Shake = nil,
            At = CalmAt + CALM.Fire + 0.2
        })
        table.insert(p91, {
            Sound = "Boom",
            Burst = "Sky",
            Gain = 1,
            Shake = nil,
            At = CalmAt + CALM.Fire + CALM.Beam - 0.6
        })
        table.insert(p91, {
            Sound = "Breach",
            Burst = nil,
            Gain = 1.2,
            Shake = nil,
            At = CalmAt + CALM.Leap + 0.2
        })
        table.insert(p91, {
            Sound = "Crash",
            Burst = nil,
            Gain = 1.2,
            Shake = 0.8,
            At = CalmAt + CALM.Land - 0.2
        })
        table.insert(p91, {
            Sound = "Song",
            Burst = nil,
            Gain = 1,
            Shake = nil,
            At = CalmAt + CALM.Bow
        })
    else
        local v530 = p89.Last or StartedAt
        local v531 = t1.Period(v530 - StartedAt)

        if v531 then
            for i = math.max(v531 - 1, 0), v531 do
                local v533 = StartedAt + First - t1.LUNGE.Bite + i * Every
                local v534 = v533 + t1.LUNGE.Bite

                if t1.Mode(p89, v534) == "Cruise" and not t1.Blocked(p89, p90, v534) then
                    table.insert(p91, {
                        Sound = "Whoosh",
                        Burst = nil,
                        Gain = 1,
                        Shake = nil,
                        At = v534 - 1.5
                    })
                    table.insert(p91, {
                        Sound = nil,
                        Burst = "Bite",
                        Gain = 1,
                        Shake = nil,
                        At = v534
                    })
                end

                local v535 = v533 + t1.FLOURISH.At

                if t1.Mode(p89, v535 + 4) == "Cruise" then
                    local v536 = i % 5

                    if v536 == 0 then
                        local Charge = t1.FLOURISH.Charge

                        table.insert(p91, {
                            Sound = "Dive",
                            Burst = nil,
                            Gain = 1,
                            Shake = nil,
                            At = v535 + 0.3
                        })
                        table.insert(p91, {
                            Sound = "Whoosh",
                            Burst = nil,
                            Gain = 1.2,
                            Shake = nil,
                            At = v535 + Charge.From + 0.4
                        })
                        table.insert(p91, {
                            Sound = "Breach",
                            Burst = nil,
                            Gain = 1.3,
                            Shake = 0.9,
                            At = v535 + Charge.Rush
                        })
                        table.insert(p91, {
                            Sound = nil,
                            Burst = "Slap",
                            Gain = 1,
                            Shake = nil,
                            At = v535 + Charge.Rush + 0.2
                        })
                        table.insert(p91, {
                            Sound = "Call",
                            Burst = nil,
                            Gain = 1.3,
                            Shake = 0.8,
                            At = v535 + Charge.Tower
                        })
                        table.insert(p91, {
                            Sound = nil,
                            Burst = "Slap",
                            Gain = 1,
                            Shake = 0.6,
                            At = v535 + Charge.Tower + 0.7
                        })
                        table.insert(p91, {
                            Sound = nil,
                            Burst = "Slap",
                            Gain = 1,
                            Shake = 0.6,
                            At = v535 + Charge.Tower + 1.4
                        })
                        table.insert(p91, {
                            Sound = "Crash",
                            Burst = "Bite",
                            Gain = 1.3,
                            Shake = 1.2,
                            At = v535 + Charge.Slam - 0.05
                        })
                        table.insert(p91, {
                            Sound = "Dive",
                            Burst = nil,
                            Gain = 1,
                            Shake = nil,
                            At = v535 + Charge.Slam + 1
                        })
                    elseif v536 == 2 then
                        local Breach = t1.FLOURISH.Breach

                        table.insert(p91, {
                            Sound = "Dive",
                            Burst = nil,
                            Gain = 1,
                            Shake = nil,
                            At = v535 + 0.5
                        })
                        table.insert(p91, {
                            Sound = "Breach",
                            Burst = nil,
                            Gain = 1,
                            Shake = nil,
                            At = v535 + Breach.Down + 0.2
                        })
                        table.insert(p91, {
                            Sound = "Crash",
                            Burst = nil,
                            Gain = 1,
                            Shake = 0.8,
                            At = v535 + Breach.Down + Breach.Air - 0.2
                        })
                    elseif v536 == 1 then
                        local Watch = t1.FLOURISH.Watch

                        table.insert(p91, {
                            Sound = "Surface",
                            Burst = nil,
                            Gain = 1,
                            Shake = nil,
                            At = v535 + 1.4
                        })
                        table.insert(p91, {
                            Sound = "Charge",
                            Burst = nil,
                            Gain = 1,
                            Shake = nil,
                            At = v535 + Watch.Charge
                        })
                        table.insert(p91, {
                            Sound = "Fire",
                            Burst = "Muzzle",
                            Gain = 1.2,
                            Shake = 0.5,
                            At = v535 + Watch.Fire
                        })
                        table.insert(p91, {
                            Sound = "Call",
                            Burst = nil,
                            Gain = 1,
                            Shake = nil,
                            At = v535 + Watch.Fire + 0.1
                        })
                    elseif v536 == 3 then
                        local Slap = t1.FLOURISH.Slap

                        table.insert(p91, {
                            Sound = "Slap",
                            Burst = "Slap",
                            Gain = 1,
                            Shake = 0.35,
                            At = v535 + Slap.First + 0.12
                        })
                        table.insert(p91, {
                            Sound = "Slap",
                            Burst = "Slap",
                            Gain = 1,
                            Shake = 0.35,
                            At = v535 + Slap.Second + 0.12
                        })
                    else
                        table.insert(p91, {
                            Sound = "Whoosh",
                            Burst = nil,
                            Gain = 1,
                            Shake = nil,
                            At = v535 + t1.FLOURISH.Roll.From
                        })
                    end
                end
            end
        end
    end
end

return t1
