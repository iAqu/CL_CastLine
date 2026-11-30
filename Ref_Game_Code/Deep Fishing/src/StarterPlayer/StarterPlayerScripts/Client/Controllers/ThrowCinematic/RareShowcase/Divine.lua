-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local t1 = {
    High = 1,
    Medium = 0.6,
    Low = 0.35
}
local v1 = Color3.new(1, 1, 1)
local v2 = Color3.fromRGB(255, 200, 70)
local v3 = Color3.fromRGB(255, 238, 172)
local v4 = Color3.fromRGB(255, 226, 140)
local v5 = Color3.fromRGB(255, 162, 24)
local v6 = Color3.fromRGB(255, 236, 150)
local v7 = Color3.fromRGB(255, 198, 108)
local v8 = Color3.fromRGB(48, 26, 0)
local t2 = {
    Stamp = "DIVINE",
    MusicDuck = 0.12,
    HideWall = true,
    Settle = 0.6,
    Sway = 1.7,
    Gather = 2.75,
    Dive = 3.1,
    Launch = 3.5,
    Apex = 3.96,
    Hang = 4.22,
    End = 4.56,
    Skim = 0.3,
    Deep = 0.75,
    SwayReach = 0.21,
    SwayAmount = 0.08,
    SwayDip = 0.05,
    GatherReach = 0.42,
    GlideSpeed = 0.2,
    DiveReach = 0.5,
    DiveSpeed = 0.15,
    LaunchReach = 0.72,
    LaunchRise = 0.12,
    LaunchVx = 1.2,
    LaunchVy = 3.4,
    ApexVx = 0.1,
    YankSpeed = 2.3,
    YankMin = 45,
    YankMax = 150,
    SlowRate = 0.08,
    SlowIn = 0.17,
    SlowFloor = 0.04,
    SlowRise = 0.08,
    SlowOut = 0.22,
    FaceTurn = 0.3141592653589793,
    GlideBeat = 0.09,
    GlideHz = 1.4,
    LaunchBeat = 0.17,
    LaunchHz = 3.4,
    UnderlightAt = 0.7,
    SkyAt = 1.5,
    TideAt = 2.2,
    BreathAt = 2.95,
    RiserLead = 1.05,
    Shafts = 7,
    ShaftWave = 0.45,
    Rays = 5,
    RayHeight = 320,
    RayDrop = 0.65,
    RayStagger = 0.4,
    RayRetract = 0.7,
    RayShimmer = 0.08,
    TideIn = 1,
    TideOut = 1.4,
    TideStrength = 0.9,
    TideRings = 3,
    BedVolume = 0.45,
    BedFade = 1.2,
    BedBreath = 0.06,
    GongSkip = 0.45,
    BellSkip = 0.15,
    RainRate = 140,
    RainFor = 0.75,
    StampY = 0.655,
    SheenDelay = 0.3,
    SheenTime = 0.75
}

local function tier() -- line: 84
    -- upvalues: Players (copy), t1 (copy)
    return t1[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1
end

local function count(p1) -- line: 88
    -- upvalues: Players (copy), t1 (copy)
    return (math.max(1, (math.floor(p1 * (t1[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1)))))
end

return function(p2, p3) -- line: 92
    -- upvalues: Players (copy), TweenService (copy), t1 (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy), t2 (copy)
    local smoother, window, easeOut, key = p3.smoother, p3.window, p3.easeOut, p3.key
    local curve, sampleCurve, flatUnit, sequence = p3.curve, p3.sampleCurve, p3.flatUnit, p3.sequence
    local tailBeat, pinned, FX = p3.tailBeat, p3.pinned, p3.FX

    local function rayBeam(p4, p5, p6, p7, p8, p9) -- line: 105
        -- upvalues: sequence (copy)
        local Beam = Instance.new("Beam")

        Beam.Attachment0 = p4
        Beam.Attachment1 = p5
        Beam.Texture = p7
        Beam.TextureMode = Enum.TextureMode.Stretch
        Beam.TextureSpeed = 0
        Beam.Brightness = p8
        Beam.LightEmission = 1
        Beam.LightInfluence = 0
        Beam.FaceCamera = true
        Beam.Segments = 1
        Beam.Color = ColorSequence.new(p6)
        Beam.Transparency = sequence(p9)
        Beam.Width0 = 0
        Beam.Width1 = 0
        Beam.Parent = p4.Parent

        return Beam
    end

    local function sizeRay(p10, p11) -- line: 125
        p10.Core.Width0 = p11 * 0.5
        p10.Core.Width1 = p11 * 0.85
        p10.Sleeve.Width0 = p11 * 1.5
        p10.Sleeve.Width1 = p11 * 2.6
    end

    function p2.BuildDivine(p12) -- line: 132
        -- upvalues: key (copy), curve (copy), v7 (copy), v8 (copy), t2 (copy)
        local v11 = p12:Current()

        v11.Spec = t2

        local S, H, Lat, Toward = v11.S, v11.H, v11.Lat, v11.Toward
        local v12 = Vector3.new(v11.Anchor.X, v11.Water, v11.Anchor.Z)

        local function at(p13, p14, p15) -- line: 141
            -- upvalues: S (copy), Lat (copy), Toward (copy), v12 (copy)
            return v12 + Lat * (p13 * S) + Toward * ((p15 or 0) * S) + Vector3.new(0, 1, 0) * p14
        end

        local v13 = -t2.Skim * H
        local v14 = t2.Apex - t2.Launch
        local v15 = t2.LaunchReach + (t2.LaunchVx + t2.ApexVx) * v14 * 0.5
        local v16 = (t2.LaunchRise + t2.LaunchVy * v14 * 0.5) * S
        local v17 = v12 + Lat * (v15 * S) + Toward * (0 * S) + Vector3.new(0, 1, 0) * v16
        local v18 = v17 + Lat * (t2.ApexVx * S * (t2.Hang - t2.Apex) * 0.5)
        local v20 = math.clamp(t2.YankSpeed * S, t2.YankMin, t2.YankMax)
        local v21 = v18 + Vector3.new(0, 1, 0) * (v20 * 0.5 * (t2.End - t2.Hang))
        local v22 = Lat * (t2.GlideSpeed * S)

        v11.Space = "Mouth"
        v11.End = t2.End
        v11.Yank = v20

        local v23 = key(0, v11.Mouth0, v11.V0)
        local v24 = key(t2.Settle, v12 + Lat * (0 * S) + Toward * (0 * S) + Vector3.new(0, 1, 0) * v13, v22)
        local Sway, SwayReach = t2.Sway, t2.SwayReach
        local v25 = v13 - t2.SwayDip * H
        local SwayAmount = t2.SwayAmount
        local v26 = key(Sway, v12 + Lat * (SwayReach * S) + Toward * ((SwayAmount or 0) * S) + Vector3.new(0, 1, 0) * v25, v22)
        local v27 = key(t2.Gather, v12 + Lat * (t2.GatherReach * S) + Toward * (0 * S) + Vector3.new(0, 1, 0) * v13, v22)
        local Dive, DiveReach = t2.Dive, t2.DiveReach
        local v28 = -t2.Deep * H
        local v29 = key(Dive, v12 + Lat * (DiveReach * S) + Toward * (0 * S) + Vector3.new(0, 1, 0) * v28, Lat * (t2.DiveSpeed * S))
        local Launch, LaunchReach = t2.Launch, t2.LaunchReach
        local v30 = t2.LaunchRise * S

        v11.Path = {
            v23,
            v24,
            v26,
            v27,
            v29,
            key(Launch, v12 + Lat * (LaunchReach * S) + Toward * (0 * S) + Vector3.new(0, 1, 0) * v30, Lat * (t2.LaunchVx * S) + Vector3.new(0, 1, 0) * (t2.LaunchVy * S)),
            key(t2.Apex, v17, Lat * (t2.ApexVx * S)),
            key(t2.Hang, v18, (Vector3.new(0, 0, 0))),
            key(t2.End, v21, Vector3.new(0, 1, 0) * v20)
        }
        v11.RateKeys = curve({
            { 0, 1 },
            {
                t2.Apex - t2.SlowIn,
                1
            },
            {
                t2.Apex - t2.SlowFloor,
                t2.SlowRate
            },
            {
                t2.Apex + t2.SlowRise,
                t2.SlowRate
            },
            {
                t2.Apex + t2.SlowOut,
                1
            },
            {
                t2.End + 1,
                1
            }
        })
        v11.PitchKeys = curve({
            { 0, 90 },
            { 0.45, 10 },
            {
                t2.Settle,
                6
            },
            {
                t2.Gather,
                4
            },
            {
                t2.Dive - 0.05,
                -8
            },
            {
                t2.Launch,
                50
            },
            {
                t2.Apex - 0.06,
                6
            },
            {
                t2.Apex + 0.1,
                -6
            },
            {
                t2.Hang,
                -8
            },
            {
                t2.Hang + 0.13,
                45
            },
            {
                t2.End - 0.06,
                90
            }
        })
        v11.SagKeys = curve({
            { 0, 0.4 },
            {
                t2.Settle,
                0.8
            },
            {
                t2.Gather,
                0.9
            },
            {
                t2.Dive,
                0.3
            },
            {
                t2.Launch,
                0.3
            },
            {
                t2.Apex,
                3.2
            },
            {
                t2.Hang,
                2.6
            },
            {
                t2.Hang + 0.08,
                0
            },
            {
                t2.End,
                0
            }
        })
        v11.FaceSign = (Vector3.new(0, 1, 0)):Cross(Lat):Dot(Toward) >= 0 and 1 or -1
        v11.GradeTint = v7
        v11.VignetteColor = v8
        v11.RayTarget = v17
        v11.Orient = p12.OrientDivine
        v11.Update = p12.UpdateDivine
        v11.ShotRows = p12.ShotsDivine
        v11.GradeRows = p12.GradeDivine
        v11.BeatList = p12.BeatsDivine
        p12:SolveHangFix(p12:FlankFrame(1.5707963267948966, 0, 0))
        v11.EruptAt = t2.Launch

        local v31

        for i = 0, 60 do
            local v32 = t2.Dive + (t2.Apex - t2.Dive) * i / 60

            v11.PoseTau = nil

            local v33 = p12:PoseAt(v32)
            local v34 = v33.Centre.Y < v11.Water

            if v31 and not v34 then
                v11.EruptAt = v32
                v11.EruptPoint = v33.Centre
                break
            end

            v31 = v34
        end

        v11.PoseTau = nil
        v11.Pose = nil
    end

    function p2.OrientDivine(p16, p17, _) -- line: 226
        -- upvalues: window (copy), sampleCurve (copy), flatUnit (copy), tailBeat (copy), t2 (copy)
        local v35 = p16:Current()
        local v37 = math.rad((sampleCurve(v35.PitchKeys, p17)))
        local v38 = p16:Heading(p17, v35.Lat, v35.S * 0.3)
        local v41 = math.atan2(v38:Dot((Vector3.new(0, 1, 0))), (v38:Dot(v35.Lat)))
        local v42 = window(p17, t2.Dive - 0.05, t2.Dive + 0.3) * (1 - window(p17, t2.Apex - 0.16, t2.Apex + 0.02))
        local v43 = v37 + (v41 - v37) * v42
        local v44 = flatUnit(v38)
        local v45 = 0

        if v44 then
            local v46 = window(p17, t2.Settle - 0.2, t2.Settle + 0.2) * (1 - window(p17, t2.Gather, t2.Dive))

            v45 = math.atan2(v44:Dot((Vector3.new(0, 1, 0)):Cross(v35.Lat)), (v44:Dot(v35.Lat))) * v46
        end

        local v49 = t2.FaceTurn * v35.FaceSign * window(p17, t2.Apex - 0.25, t2.Apex + 0.05) * (1 - window(p17, t2.Hang, t2.Hang + 0.16))
        local v50 = t2.GlideBeat * window(p17, 0.3, t2.Settle) * (1 - window(p17, t2.Gather, t2.Dive))
        local v51 = t2.LaunchBeat * window(p17, t2.Gather, t2.Dive) * (1 - window(p17, t2.Apex - 0.1, t2.Apex + 0.05))

        return p16:FlankFrame(v43, v49 + v45, 0) * tailBeat(p17, v50, t2.GlideHz) * tailBeat(p17, v51, t2.LaunchHz)
    end

    function p2.ShotsDivine(p19) -- line: 246
        -- upvalues: t2 (copy)
        local v52 = p19:Current()
        local v53 = p19:WallAt(v52.EruptAt)
        local v54 = p19:WallAt(t2.Apex)
        local v55 = p19:WallAt(t2.Apex + t2.SlowRise)

        return {
            {
                at = 0,
                yaw = 0,
                elev = 9,
                k = 1.55,
                fov = 62,
                roll = 0,
                leadLat = 0,
                leadUp = 0
            },
            {
                yaw = 16,
                elev = 7,
                k = 1.3,
                fov = 56,
                leadUp = 0,
                at = t2.SkyAt - 0.05
            },
            {
                yaw = 22,
                elev = -12,
                k = 1.75,
                fov = 70,
                leadUp = 0.9,
                at = t2.SkyAt + 0.5
            },
            {
                yaw = 26,
                elev = -10,
                k = 1.8,
                fov = 70,
                leadUp = 0.85,
                at = t2.TideAt + 0.05
            },
            {
                yaw = 34,
                elev = 34,
                k = 1.85,
                fov = 64,
                leadUp = 0,
                at = t2.TideAt + 0.45
            },
            {
                yaw = 33,
                elev = 32,
                k = 1.8,
                fov = 63,
                at = t2.TideAt + 0.6
            },
            {
                yaw = 26,
                elev = 7,
                k = 1.2,
                fov = 52,
                at = t2.BreathAt + 0.2
            },
            {
                yaw = 24,
                elev = 5,
                k = 1.1,
                fov = 50,
                leadUp = 0,
                at = v53 - 0.05
            },
            {
                yaw = 22,
                elev = -5,
                k = 1.25,
                fov = 62,
                leadUp = 0.05,
                at = v53 + 0.3
            },
            {
                yaw = 18,
                elev = -12,
                k = 1.08,
                fov = 56,
                roll = 0,
                leadUp = 0.1,
                at = v54 - 0.15
            },
            {
                yaw = 30,
                elev = -3,
                k = 1,
                fov = 50,
                roll = 2,
                leadUp = 0.12,
                at = v54 + 0.9
            },
            {
                yaw = 34,
                elev = 1,
                k = 1.02,
                fov = 50,
                roll = 2,
                leadUp = 0.1,
                at = v55
            },
            {
                yaw = 30,
                elev = 8,
                k = 1.35,
                fov = 66,
                roll = 0,
                leadUp = 0,
                at = v52.WallEnd
            }
        }
    end

    function p2.GradeDivine(p20) -- line: 269
        -- upvalues: t2 (copy)
        local v56 = p20:Current()
        local v57 = p20:WallAt(v56.EruptAt)
        local v58 = p20:WallAt(t2.Apex)
        local v59 = p20:WallAt(t2.Apex + t2.SlowRise)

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
                b = 0.02,
                c = 0.06,
                s = 0.16,
                tint = 0.45,
                vig = 0.16,
                at = t2.UnderlightAt
            },
            {
                b = 0.04,
                c = 0.08,
                s = 0.24,
                tint = 0.6,
                vig = 0.2,
                at = t2.TideAt + 0.6
            },
            {
                b = -0.05,
                c = 0.1,
                s = 0.16,
                tint = 0.55,
                vig = 0.34,
                dof = 0.12,
                at = v57 - 0.1
            },
            {
                b = 0.07,
                c = 0.14,
                s = 0.24,
                tint = 0.5,
                vig = 0.24,
                dof = 0.32,
                at = v58 + 0.1
            },
            {
                b = 0.05,
                c = 0.12,
                s = 0.2,
                tint = 0.45,
                vig = 0.2,
                dof = 0.26,
                at = v59
            },
            {
                b = 0,
                c = 0,
                s = 0,
                tint = 0,
                vig = 0,
                dof = 0,
                at = v56.WallEnd - 0.08
            }
        }
    end

    function p2.BeatsDivine(p21) -- line: 286
        -- upvalues: t2 (copy)
        local v60 = p21:Current()
        local v61 = p21:WallAt(v60.EruptAt)

        return {
            {
                T = 0,
                Name = "DivineOpen"
            },
            {
                Name = "DivineUnderlight",
                W = t2.UnderlightAt
            },
            {
                Name = "DivineSkyOpens",
                W = t2.SkyAt
            },
            {
                Name = "DivineTide",
                W = t2.TideAt
            },
            {
                Name = "DivineRiser",
                W = math.max(v61 - t2.RiserLead, t2.TideAt + 0.05)
            },
            {
                Name = "DivineBreath",
                W = t2.BreathAt
            },
            {
                Name = "DivineBreach",
                T = v60.EruptAt
            },
            {
                Name = "DivineApex",
                T = t2.Apex - 0.05
            },
            {
                Name = "DivineRelease",
                T = t2.Apex + t2.SlowRise
            },
            {
                Name = "DivineYank",
                T = t2.Hang
            }
        }
    end

    function p2.DivineOpen(p22) -- line: 304
        -- upvalues: FX (copy), v2 (copy), v3 (copy)
        local v64 = p22:Current()
        local S = v64.S

        p22:DressFish(0.6)

        if v64.Drip then
            v64.Drip.Color = ColorSequence.new(v3)
        end

        local ShowcaseDivineGlow, ShowcaseDivineGlow2 = p22:Host(CFrame.new(v64.Anchor.X, v64.Water + 0.1, v64.Anchor.Z), "ShowcaseDivineGlow")

        ShowcaseDivineGlow.Size = Vector3.new(S * 0.8, 0.2, S * 0.8)
        v64.GlowHost = ShowcaseDivineGlow
        v64.Glow = p22:Emitter(ShowcaseDivineGlow2, {
            LockedToPart = true,
            Speed = 0.05,
            Lifetime = 5.5,
            ZOffset = -0.5,
            Texture = FX.Glow,
            Color = v2,
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            EmissionDirection = Enum.NormalId.Top,
            Size = {
                {
                    0,
                    S * 0.2
                },
                {
                    0.1,
                    S * 1.4
                },
                {
                    1,
                    S * 1.6
                }
            },
            Transparency = {
                { 0, 1 },
                { 0.08, 0.3 },
                { 0.7, 0.5 },
                { 1, 1 }
            }
        })
        v64.Glow:Emit(1)
        v64.GlowUp = p22:Emitter(ShowcaseDivineGlow2, {
            LockedToPart = true,
            Speed = 0,
            Lifetime = 5.5,
            Texture = FX.Glow,
            Color = v3,
            Size = {
                { 0, 0 },
                {
                    0.1,
                    S * 0.6
                },
                {
                    1,
                    S * 0.7
                }
            },
            Transparency = {
                { 0, 1 },
                { 0.1, 0.7 },
                { 0.7, 0.8 },
                { 1, 1 }
            }
        })
        v64.GlowUp:Emit(1)
        v64.Bed = p22:PlaySound("DivineChoirBed", 0)
        p22:PlaySound("U9Shimmer", 0.45, 0.9)
        p22:PlaySound("SwishReverse", 0.3, 0.8)
        v64.Finish = p22.ClearTide
    end

    function p2.DivineUnderlight(p23) -- line: 343
        -- upvalues: smoother (copy), pinned (copy), FX (copy), rayBeam (copy), Players (copy), t1 (copy), v2 (copy), v3 (copy), t2 (copy)
        local v67 = p23:Current()
        local S, V, GlowHost = v67.S, v67.V, v67.GlowHost
        local Position = if GlowHost then v67.GlowHost.Position else nil

        if not GlowHost or not Position then
            Position = Vector3.new(v67.Anchor.X, v67.Water, v67.Anchor.Z)
        end

        local t8 = {}

        for _ = 1, t2.Shafts do
            table.insert(t8, {
                Radius = S * (0.12 + math.random() * 0.6),
                Angle = math.random() * 3.141592653589793 * 2
            })
        end

        table.sort(t8, function(p24, p25) -- line: 353
            return p24.Radius < p25.Radius
        end)

        local Radius = t8[#t8].Radius
        local v68 = t2.BreathAt - t2.UnderlightAt + 0.2

        for _, v69 in ipairs(t8) do
            local v71 = v67.Toward * math.cos(v69.Angle) + v67.Lat * math.sin(v69.Angle)
            local v73 = Vector3.new(Position.X, v67.Water + 0.1, Position.Z) + v71 * v69.Radius + v67.Lat * (S * 0.2)
            local v75 = math.rad(6 + math.random() * 14)
            local v76 = S * (0.3 + math.random() * 0.45) + 5
            local v77 = v73 + Vector3.new(0, 1, 0) * (math.cos(v75) * v76) + v71 * (math.sin(v75) * v76)
            local v78 = pinned(v67.BeamHost, v73)
            local v79 = pinned(v67.BeamHost, v77)
            local v80 = rayBeam(v78, v79, v3, "rbxassetid://14050983225", 2.2, {
                { 0, 0.2 },
                { 0.6, 0.45 },
                { 1, 1 }
            })
            local v81 = (0.9 + math.random() * 1.4) * math.max(V, 0.7)
            local v82 = 0.04 + v69.Radius / Radius * t2.ShaftWave + math.random() * 0.05
            local v83 = math.random() * 3.141592653589793 * 2

            p23:Animate(v68, function(_, p27) -- line: 370
                -- upvalues: v68 (copy), v80 (copy), v81 (copy), v82 (copy), v83 (copy), smoother (copy)
                local v85 = smoother((p27 - v82) / 0.28)
                local v86 = 1 - smoother((p27 - (v68 - 0.3)) / 0.3)
                local v89 = v81 * v85 * v86 * (math.sin(p27 * 4.3 + v83) * 0.18 + 1)

                v80.Width0 = v89
                v80.Width1 = v89 * 0.2
            end, true, function() -- line: 376
                -- upvalues: v78 (copy), v79 (copy), v80 (copy)
                v80:Destroy()
                v78:Destroy()
                v79:Destroy()
            end)
        end

        if v67.GlowHost then
            v67.Motes = p23:Emitter(v67.GlowHost, {
                Texture = FX.Glint,
                Color = { v3, v2 },
                EmissionDirection = Enum.NormalId.Top,
                SpreadAngle = Vector2.new(12, 12),
                Lifetime = { 1.2, 1.9 },
                Speed = {
                    S * 0.18,
                    S * 0.4
                },
                Rotation = { 0, 360 },
                RotSpeed = { -90, 90 },
                Rate = (t1[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 26,
                Size = {
                    { 0, 0 },
                    {
                        0.25,
                        0.7 * V
                    },
                    { 1, 0 }
                },
                Transparency = {
                    { 0, 0.15 },
                    { 1, 0.7 }
                },
                Shape = Enum.ParticleEmitterShape.Disc,
                ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
            })
        end

        p23:PlaySound("DivineHarp", 0.65)
    end

    function p2.DivineSkyOpens(p28) -- line: 402
        -- upvalues: smoother (copy), easeOut (copy), pinned (copy), rayBeam (copy), v2 (copy), v4 (copy), t2 (copy)
        local v90 = p28:Current()
        local S, RayTarget = v90.S, v90.RayTarget
        local v91 = S * 0.55 + 6

        v90.Rays = {}

        for i = 1, t2.Rays do
            local v92 = ((i - 0.5) / t2.Rays + (math.random() - 0.5) * 0.12 - 0.5) * 2
            local v93 = Vector3.new(RayTarget.X, v90.Water, RayTarget.Z) + v90.Lat * (v92 * v91) + v90.Toward * ((math.random() * 2 - 1) * v91 * 0.4 - v91 * 0.3)
            local v94 = v93 + Vector3.new(0, 1, 0) * (t2.RayHeight + S * 2) - v90.Toward * (S * 0.8 + 70 + math.random() * 40) + v90.Lat * (v92 * (60 + S * 0.4) + (math.random() * 2 - 1) * 30)
            local v95 = pinned(v90.BeamHost, v94)
            local v96 = pinned(v90.BeamHost, v94)
            local t10 = {
                Live = false,
                A0 = v95,
                A1 = v96,
                Top = v94,
                Core = rayBeam(v95, v96, v4, "rbxassetid://14050983225", 3, {
                    { 0, 1 },
                    { 0.2, 0.35 },
                    { 0.85, 0.2 },
                    { 1, 0.5 }
                }),
                Sleeve = rayBeam(v95, v96, v2, "rbxassetid://14050983225", 1.6, {
                    { 0, 1 },
                    { 0.25, 0.65 },
                    { 0.85, 0.5 },
                    { 1, 0.8 }
                }),
                Width = S * (0.1 + math.random() * 0.12) + 3,
                Phase = math.random() * 3.141592653589793 * 2
            }

            table.insert(v90.Rays, t10)

            local v97 = math.random() * t2.RayStagger

            p28:Animate(v97 + t2.RayDrop, function(_, p30) -- line: 432
                -- upvalues: v93 (copy), v94 (copy), v96 (copy), t10 (copy), v97 (copy), smoother (copy), easeOut (copy), t2 (copy)
                local v99 = math.clamp((p30 - v97) / t2.RayDrop, 0, 1)

                if v96.Parent then
                    v96.WorldPosition = v94:Lerp(v93, easeOut(v99, 3))
                end

                local v100 = t10.Width * smoother(v99 / 0.4)

                t10.Core.Width0 = v100 * 0.5
                t10.Core.Width1 = v100 * 0.85
                t10.Sleeve.Width0 = v100 * 1.5
                t10.Sleeve.Width1 = v100 * 2.6
            end, true, function() -- line: 438
                -- upvalues: t10 (copy)
                t10.Live = true
            end)
        end

        p28:GradeFlash(0.06, 0.6)

        local v101 = p28:PlaySound("DivineGong", 0.8)

        if v101 then
            v101.TimePosition = t2.GongSkip
        end
    end

    function p2.DivineTide(p31) -- line: 449
        -- upvalues: v2 (copy), v3 (copy), v5 (copy), v6 (copy), t2 (copy)
        local v102 = p31:Current()
        local S = v102.S
        local WaterZones = p31.Cinematic.Sub.WaterZones

        if WaterZones then
            v102.TidePrevious = WaterZones.Overlay or nil
            v102.TideOn = true
            WaterZones:SetOverlay(v5, t2.TideIn, Enum.EasingDirection.Out, {
                Strength = t2.TideStrength,
                TextureColor = v6
            })
            v102.TideRecord = WaterZones.Overlay
        end

        local Position = v102.GlowHost and v102.GlowHost.Position or v102.Anchor

        for i = 1, t2.TideRings do
            local v103 = S * (5 + math.random() * 4) + 40
            local v104 = 0.3 + math.random() * 0.15
            local v105 = 1.3 + math.random() * 0.5

            p31:Animate((i - 1) * 0.2 + math.random() * 0.06 + 0.001, function() -- line: 465
            end, true, function() -- line: 465
                -- upvalues: p31 (copy), S (copy), Position (copy), v103 (copy), v104 (copy), v105 (copy), i (copy), v2 (copy), v3 (copy)
                p31:WaterRing(Position, if i == 2 then v3 else v2, S * 0.6, v103, v105, v104)
            end)
        end

        if v102.Glow and v102.Glow.Parent then
            v102.Glow:Emit(1)
        end

        local v110 = p31:PlaySound("DivineBell", 0.55)

        if v110 then
            v110.TimePosition = t2.BellSkip
        end

        p31:PlaySound("U9Shimmer", 0.4, 1.1)
    end

    function p2.DivineRiser(p32) -- line: 479
        p32:PlaySound("SwishReverse", 0.6)
    end

    function p2.DivineBreath(p33) -- line: 483
        -- upvalues: TweenService (copy), t2 (copy)
        local v111 = p33:Current()

        v111.BedHeld = true

        local Bed = v111.Bed

        if Bed and Bed.Parent then
            TweenService:Create(Bed, TweenInfo.new(0.35), {
                Volume = t2.BedBreath
            }):Play()
        end

        if v111.Motes and v111.Motes.Parent then
            v111.Motes.Rate = 8
        end

        p33:FovKick(-2)
        p33:PlaySound("WaterDrop", 0.35, 0.7)
    end

    function p2.DivineBreach(p34) -- line: 498
        -- upvalues: FX (copy), Players (copy), t1 (copy), v2 (copy), v3 (copy)
        local v112 = p34:Current()
        local v113 = v112.EruptPoint or v112.Pose.Centre
        local v115 = math.clamp(v112.V * 0.95, 0.6, 3.4)

        if v112.Motes and v112.Motes.Parent then
            v112.Motes.Rate = 0
        end

        p34:FadeSound(v112.Bed, 0.25)
        v112.Bed = nil
        p34:Eruption(v113, v115, v2)

        local _, ShowcaseCrown = p34:Host(CFrame.new(v113.X, v112.Water + 0.15, v113.Z), "ShowcaseCrown")

        p34:Emitter(ShowcaseCrown, {
            LightEmission = 0.6,
            Drag = 0.3,
            Texture = FX.Spray,
            Color = { v3, v2 },
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(28, 28),
            Lifetime = { 1.1, 1.6 },
            Speed = {
                v115 * 20,
                v115 * 34
            },
            Acceleration = Vector3.new(0, v115 * -55, 0),
            Rotation = { 0, 360 },
            RotSpeed = { -160, 160 },
            Size = {
                {
                    0,
                    v115 * 0.9
                },
                {
                    1,
                    v115 * 0.35
                }
            },
            Transparency = {
                { 0, 0.05 },
                { 0.8, 0.3 },
                { 1, 1 }
            }
        }):Emit((math.max(1, (math.floor((math.sqrt(v115) * 70 + 14) * (t1[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1))))))
        p34:ScreenFlash(v3, 0.5, 0.28)
        p34:FovKick(8)

        if v112.Trail then
            v112.Trail.Enabled = true
        end

        if v112.Drip then
            v112.Drip.Rate = 60
            v112.Drip:Emit(20)
        end

        if v112.Glints then
            v112.Glints.Rate = 16
        end

        p34:PlaySound("WaterPop")
        p34:PlaySound("CastImpact", 0.9, 0.85)
        p34:PlaySound("DivineChoir", 1)
    end

    function p2.DivineApex(p35) -- line: 541
        -- upvalues: FX (copy), Players (copy), t1 (copy), v1 (copy), v2 (copy), v3 (copy)
        local v120 = p35:Current()
        local V = v120.V
        local ShowcaseApex = p35:Host(CFrame.new(v120.Pose.Centre), "ShowcaseApex")

        ShowcaseApex.Size = Vector3.new(1, 1, 1) * math.clamp(v120.R * 1.3, 2, 90)
        p35:Emitter(ShowcaseApex, {
            LightEmission = 1,
            Texture = FX.Spray,
            Color = { v3, v2 },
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
        }):Emit((math.max(1, (math.floor(math.sqrt(V) * 46 * (t1[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1))))))

        local v126 = math.clamp(v120.R, 4, 60)

        p35:Emitter(v120.FishAttachment, {
            LockedToPart = true,
            RealTime = true,
            Speed = 0,
            Lifetime = 2,
            Texture = FX.Glow,
            Color = v2:Lerp(v1, 0.35),
            ZOffset = -v126,
            Size = {
                { 0, 0 },
                {
                    0.12,
                    v126 * 3.2
                },
                {
                    1,
                    v126 * 2.6
                }
            },
            Transparency = {
                { 0, 1 },
                { 0.12, 0.45 },
                { 0.7, 0.65 },
                { 1, 1 }
            }
        }):Emit(1)
        p35:Emitter(v120.FishAttachment, {
            LockedToPart = true,
            RealTime = true,
            Speed = 0,
            Lifetime = 1.8,
            Texture = FX.Starburst,
            Color = { v1, v2 },
            Rotation = { 0, 360 },
            RotSpeed = { -10, 10 },
            ZOffset = -v126 * 0.9,
            Size = {
                { 0, 0 },
                {
                    0.12,
                    v126 * 2.6
                },
                {
                    1,
                    v126 * 2.1
                }
            },
            Transparency = {
                { 0, 0.3 },
                { 0.4, 0.55 },
                { 1, 1 }
            }
        }):Emit(1)

        if v120.Glints then
            v120.Glints:Emit(18)
        end

        p35:FlashRim(0.6, 0.5)
        p35:ScreenFlash(v1, 0.72, 0.2)
        v120.Drone = p35:PlaySound("Wind", 0, 0.38, true)
        p35:PlaySound("Twinkle", 0.6)
        p35:PlaySound("DivineBell", 0.35, 1.5)
        p35:ShowDivineStamp()
    end

    function p2.DivineRelease(p36) -- line: 597
        -- upvalues: smoother (copy), FX (copy), Players (copy), t1 (copy), v2 (copy), v3 (copy), t2 (copy)
        local v127 = p36:Current()
        local V = v127.V

        for _, v128 in ipairs(v127.Rays or {}) do
            v128.Live = false

            local WorldPosition = v128.A1.WorldPosition
            local v129 = math.random() * 0.15

            p36:Animate(v129 + t2.RayRetract, function(_, p38) -- line: 605
                -- upvalues: v128 (copy), WorldPosition (copy), v129 (copy), smoother (copy), t2 (copy)
                local v131 = math.clamp((p38 - v129) / t2.RayRetract, 0, 1)

                if v128.A1.Parent then
                    v128.A1.WorldPosition = WorldPosition:Lerp(v128.Top, v131 * v131)
                end

                local v132 = v128.Width * (1 - smoother(v131))

                v128.Core.Width0 = v132 * 0.5
                v128.Core.Width1 = v132 * 0.85
                v128.Sleeve.Width0 = v132 * 1.5
                v128.Sleeve.Width1 = v132 * 2.6
            end, true, function() -- line: 611
                -- upvalues: v128 (copy)
                for _, v133 in ipairs({
                        v128.Core,
                        v128.Sleeve,
                        v128.A0,
                        v128.A1
                    }) do
                    v133:Destroy()
                end
            end)
        end

        local Centre = v127.Pose.Centre
        local ShowcaseGoldRain = p36:Host(CFrame.new(Centre + Vector3.new(0, 1, 0) * (v127.S * 1.2 + 25)), "ShowcaseGoldRain")

        ShowcaseGoldRain.Size = Vector3.new(v127.S * 2.6 + 30, 1, v127.S * 2.6 + 30)

        local v136 = p36:Emitter(ShowcaseGoldRain, {
            LightEmission = 0.7,
            Acceleration = Vector3.new(0, -40, 0),
            Texture = FX.Spray,
            Color = { v3, v2 },
            EmissionDirection = Enum.NormalId.Bottom,
            SpreadAngle = Vector2.new(8, 8),
            Lifetime = { 1, 1.6 },
            Speed = {
                14 + v127.S * 0.2,
                24 + v127.S * 0.3
            },
            Rotation = { 0, 360 },
            RotSpeed = { -120, 120 },
            Size = {
                {
                    0,
                    0.55 * V
                },
                {
                    1,
                    0.25 * V
                }
            },
            Transparency = {
                { 0, 0.1 },
                { 0.8, 0.35 },
                { 1, 1 }
            },
            Shape = Enum.ParticleEmitterShape.Box,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
        })

        v136.Rate = t2.RainRate * (t1[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1)
        p36:Animate(t2.RainFor, function() -- line: 637
        end, true, function() -- line: 637
            -- upvalues: v136 (copy)
            if v136.Parent then
                v136.Rate = 0
            end
        end)
        p36:ClearTide(v127)
        p36:PlaySound("WindWoosh", 0.55, 0.85)
        p36:PlaySound("U9Shimmer", 0.35, 1.2)
    end

    function p2.DivineYank(p39) -- line: 647
        local v137 = p39:Current()

        p39:Twang()
        p39:HideStamp()
        p39:FovKick(9)
        p39:FlashRim(0.35)

        if v137.Drip then
            v137.Drip:Emit(40)
            v137.Drip.Rate = 50
        end

        if v137.Glints then
            v137.Glints.Rate = 0
        end

        p39:FadeSound(v137.Drone, 0.25)
        v137.Drone = nil
        p39:PlaySound("WindWoosh", 0.8)
        p39:PlaySound("WaterDrop", 0.8)
        p39:PlaySound("CastImpact", 0.45, 1.25)
    end

    function p2.UpdateDivine(p40, p41, _, p43) -- line: 667
        -- upvalues: smoother (copy), t2 (copy)
        local v138 = p40:Current()
        local GlowHost = v138.GlowHost

        if GlowHost and GlowHost.Parent and p41 < v138.EruptAt + 0.15 then
            GlowHost.CFrame = CFrame.new(p43.Centre.X, v138.Water + 0.1, p43.Centre.Z)
        end

        local Bed = v138.Bed

        if Bed and Bed.Parent and not v138.BedHeld then
            Bed.Volume = t2.BedVolume * smoother(v138.Clock / t2.BedFade)
        end

        for _, v139 in ipairs(v138.Rays or {}) do
            if v139.Live then
                local v141 = v139.Width * (1 + t2.RayShimmer * math.sin(v138.Clock * 2.4 + v139.Phase))

                v139.Core.Width0 = v141 * 0.5
                v139.Core.Width1 = v141 * 0.85
                v139.Sleeve.Width0 = v141 * 1.5
                v139.Sleeve.Width1 = v141 * 2.6
            end
        end

        local Drone = v138.Drone

        if Drone and Drone.Parent then
            Drone.Volume = (1 - math.clamp((v138.Rate - t2.SlowRate) / (1 - t2.SlowRate), 0, 1)) * 0.4
        end
    end

    function p2.ShowDivineStamp(p44) -- line: 689
        -- upvalues: p3 (copy), sequence (copy), TweenService (copy), v1 (copy), v2 (copy), t2 (copy)
        local v143 = p44:Current()
        local StampY = t2.StampY

        if not (v143.Stage and v143.Stage.Parent) then
            return
        end

        v143.StampParts = {}
        v143.RoomTarget = -1

        local v144, v145, v146 = p44:StampWord(t2.Stamp, UDim2.fromScale(0.56, 0.13), UDim2.fromScale(0.5, StampY), Vector2.new(0.5, 0))
        local Position = v144.Position

        v144.Position = Position + UDim2.fromScale(0, 0.04)
        TweenService:Create(v144, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Position = Position
        }):Play()
        p44:Slam(v144, v145, v146, 1.4, 0)
        p44:StampUnderline(UDim2.fromScale(0.5, StampY + 0.135), 0.3, 0.12)
        p44:StampName(UDim2.fromScale(0.56, 0.05), UDim2.fromScale(0.5, StampY + 0.145), Vector2.new(0.5, 0), 0.2)

        local TextLabel = Instance.new("TextLabel")

        TextLabel.Name = "DivineSheen"
        TextLabel.AnchorPoint = v144.AnchorPoint
        TextLabel.Size = v144.Size
        TextLabel.Position = Position
        TextLabel.BackgroundTransparency = 1
        TextLabel.FontFace = p3.StampFont
        TextLabel.Text = v144.Text
        TextLabel.TextScaled = true
        TextLabel.TextColor3 = v1
        TextLabel.TextStrokeTransparency = 1
        TextLabel.TextTransparency = 0.05
        TextLabel.ZIndex = 11

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Rotation = 90
        UIGradient.Transparency = sequence({
            { 0, 1 },
            { 0.4, 1 },
            { 0.5, 0.1 },
            { 0.6, 1 },
            { 1, 1 }
        })
        UIGradient.Offset = Vector2.new(0, -1)
        UIGradient.Parent = TextLabel
        TextLabel.Parent = v143.Stage
        table.insert(v143.StampParts, TextLabel)
        task.delay(t2.SheenDelay, function() -- line: 725
            -- upvalues: TextLabel (copy), UIGradient (copy), TweenService (copy), t2 (copy)
            if TextLabel.Parent then
                TweenService:Create(UIGradient, TweenInfo.new(t2.SheenTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Offset = Vector2.new(0, 1)
                }):Play()
            end
        end)
        p44:StageGlints(18, UDim2.fromScale(0.5, StampY + 0.065), 0.24, v2)
    end

    function p2.ClearTide(p45, p46, p47) -- line: 733
        -- upvalues: t2 (copy)
        if p46.TideOn then
            p46.TideOn = false

            local WaterZones = p45.Cinematic.Sub.WaterZones

            if not WaterZones then
                return
            end

            local v147 = p47 or t2.TideOut
            local TidePrevious, TideRecord = p46.TidePrevious, p46.TideRecord

            p46.TidePrevious = nil
            p46.TideRecord = nil

            if WaterZones.Overlay == TideRecord then
                if not TidePrevious or TidePrevious.To ~= 1 then
                    WaterZones:SetOverlay(nil, v147, Enum.EasingDirection.In)
                else
                    WaterZones:SetOverlay(TidePrevious.Color, v147, Enum.EasingDirection.Out, {
                        Strength = TidePrevious.Strength,
                        TextureColor = TidePrevious.TextureColor
                    })
                end
            end
        end
    end
end
