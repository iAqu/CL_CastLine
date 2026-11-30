-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Path = require(script.Parent:WaitForChild("Path"))
local Rig = require(script.Parent:WaitForChild("Rig"))
local FX = require(script.Parent:WaitForChild("FX"))
local Smoothstep = require(game:GetService("ReplicatedStorage").Shared.Modules.Math.Smoothstep)
local _ = {
    Out = 330,
    Up = 25
}
local t2 = {
    First = 18,
    Gap = { 8, 13 },
    Weights = {
        { "LureDance", 0.26 },
        { "Chomp", 0.22 },
        { "Leap", 0.2 },
        { "Dive", 0.18 },
        { "Cackle", 0.14 }
    },
    LureDance = {
        Time = 4.2
    },
    Chomp = {
        Time = 1.8
    },
    Cackle = {
        Time = 2.8
    },
    Leap = {
        Length = 330,
        Height = 78,
        Boost = 30
    },
    Dive = {
        Length = 560,
        Height = -105,
        Ramp = 0.22,
        Boost = -8
    }
}
local t3 = {
    Shallow = -65,
    Hold = 200,
    Depth = -230,
    Length = 340,
    Snuff = 4.2,
    Done = 7.5,
    Clear = 4
}
local t4 = {
    End = 16.5,
    Jaw = {
        { 0, 0 },
        { 8.3, 0 },
        { 8.75, 0.55 },
        { 10.5, 0.6 },
        { 10.85, 0.06 },
        { 11.45, 0 },
        { 12.6, 0.1 },
        { 14.45, 0.1 },
        { 14.55, 0.42 },
        { 14.72, 0.02 },
        { 14.95, 0.42 },
        { 15.12, 0.02 },
        { 15.8, 0.05 }
    },
    Eyes = {
        { 0, 0 },
        { 7, 0 },
        { 7.6, 1.4 },
        { 8.6, 1.8 },
        { 9.9, 2 },
        { 11.5, 1.4 },
        { 14.6, 1.7 },
        { 16, 1.1 }
    },
    Brow = {
        { 0, 0.2 },
        { 8.2, 0.2 },
        { 8.6, 1 },
        { 11.6, 0.8 },
        { 12.5, 0.3 },
        { 14.4, 1 },
        { 15.4, 0.3 }
    },
    Fin = {
        { 0, 0.6 },
        { 8.4, 0.6 },
        { 8.8, 1.7 },
        { 11.3, 1.7 },
        { 11.8, 1 }
    },
    Wave = {
        { 0, 0.5 },
        { 8.4, 0.5 },
        { 8.7, 0.25 },
        { 11.4, 0.3 },
        { 12.2, 1 }
    },
    Beat = {
        { 0, 0.45 },
        { 8.2, 0.45 },
        { 8.6, 1.1 },
        { 11.4, 0.8 },
        { 13, 0.6 }
    },
    HeadPitch = {
        { 14.1, 0 },
        { 14.4, 0.16 },
        { 15.3, 0.16 },
        { 15.9, 0 }
    },
    HeadYaw = {
        { 13.9, 0 },
        { 14.35, -0.5 },
        { 15.4, -0.5 },
        { 16.1, 0 }
    },
    LureGlow = {
        { 0, 0 },
        { 1.2, 0 },
        { 1.5, 0.9 },
        { 3, 1 },
        { 3.15, 1.8 },
        { 3.6, 1.15 },
        { 6.6, 1.15 },
        { 6.75, 2 },
        { 7.1, 1.6 },
        { 8, 0.5 },
        { 8.6, 1.6 },
        { 10, 1.5 },
        { 12, 1.2 },
        { 16, 1.15 }
    },
    Fog = {
        { 0, 0 },
        { 0.4, 1 },
        { 9, 1 },
        { 12, 0.35 },
        { 17, 0.12 }
    },
    Wisps = {
        { 0, 0 },
        { 1, 0.6 },
        { 3, 1 },
        { 6.6, 1 },
        { 7.1, 0 }
    },
    Grade = {
        { 0, 0 },
        { 2.5, 1 },
        { 12, 1 },
        { 17.5, 0.45 }
    }
}
local t1 = {}

t1.Entrance = t4

local function track(p1, p2) -- line: 63
    if p2 <= p1[1][1] then
        return p1[1][2]
    end

    for i = 2, #p1 do
        local v1 = p1[i - 1]
        local v2 = p1[i]

        if p2 <= v2[1] then
            local v3 = (p2 - v1[1]) / (v2[1] - v1[1])
            local v4 = v3 * v3 * (3 - 2 * v3)

            return v1[2] + (v2[2] - v1[2]) * v4
        end
    end

    return p1[#p1][2]
end

t1.Track = track

local function pick(p3) -- line: 79
    -- upvalues: t2 (copy)
    local n1 = 0

    for _, v5 in ipairs(t2.Weights) do
        n1 += v5[2]
    end

    local v6 = p3:NextNumber() * n1

    for _, v7 in ipairs(t2.Weights) do
        v6 -= v7[2]

        if v6 <= 0 then
            return v7[1]
        end
    end

    return t2.Weights[1][1]
end

function t1.Plan(p4, p5, p6, p7, p8) -- line: 96
    -- upvalues: Path (copy), t2 (copy), t3 (copy), pick (copy)
    local v8 = Random.new(math.floor(p7) + 6613)
    local t5 = {}
    local v9 = t2.First

    while v9 < p8 + 60 do
        local v10 = pick(v8)
        local t6 = {
            Kind = v10,
            NominalT = v9,
            Seed = v8:NextInteger(1, 1E+06)
        }
        local v11 = t2[v10]
        local v12

        if v11.Length then
            t6.Bump = {
                Start = (v9 - Path.JoinTime) * Path.CruiseSpeed,
                Length = v11.Length,
                Shape = v10 == "Leap" and "Arch" or "Dive",
                Height = v11.Height,
                Ramp = v11.Ramp,
                Boost = v11.Boost
            }
            v12 = v11.Length / Path.CruiseSpeed
        else
            v12 = v11.Time
        end

        table.insert(t5, t6)
        v9 += v12 + v8:NextNumber(t2.Gap[1], t2.Gap[2])
    end

    local v13 = p8 - t3.Done - t3.Clear
    local v14

    while true do
        local t8 = {}

        for _, v15 in ipairs(t5) do
            if v15.Bump then
                table.insert(t8, v15.Bump)
            end
        end

        v14 = Path.Build(p4, p5, p6, t8, (p8 + 60 - Path.JoinTime) * Path.CruiseSpeed)

        local n2 = 0

        for _, v16 in ipairs(t5) do
            if v16.Bump then
                n2 = v16.Bump.T - v16.NominalT
                v16.T = v16.Bump.T
                v16.Duration = v16.Bump.Duration
            else
                v16.T = v16.NominalT + n2
                v16.Duration = t2[v16.Kind].Time
            end
        end

        local t9 = {}

        for _, v17 in ipairs(t5) do
            if p8 <= v17.T or v17.T + v17.Duration <= v13 then
                table.insert(t9, v17)
            end
        end

        if #t9 == #t5 then
            break
        end

        t5 = t9
    end

    return v14, t5
end

local function addCues(p9, p10) -- line: 159
    -- upvalues: Path (copy), FX (copy)
    local t10 = {}

    local function cue(p11, p12, p13) -- line: 162
        -- upvalues: t10 (copy)
        table.insert(t10, {
            At = p11,
            Fn = p12,
            Keep = p13 == true
        })
    end

    local function sound(p14, p15, p16, p17, p18) -- line: 165
        -- upvalues: p9 (copy), p10 (copy), t10 (copy)
        table.insert(t10, {
            Keep = false,
            At = p14,
            Fn = function() -- line: 166
                -- upvalues: p15 (copy), p16 (copy), p17 (copy), p18 (copy), p9 (copy), p10 (copy)
                p10:Play(p15, p16, p17, if p18 then p18() else p9.Head)
            end
        })
    end

    local function v19() -- line: 170
        -- upvalues: p9 (copy)
        return p9.LureWorld
    end

    table.insert(t10, {
        At = 0,
        Keep = false,
        Fn = function() -- line: 176
            -- upvalues: p9 (copy), p10 (copy)
            p10:Play("JackToll", 1, 1, p9.Post, 4.5)
        end
    })
    table.insert(t10, {
        At = 0,
        Keep = false,
        Fn = function() -- line: 179
            -- upvalues: p9 (copy), p10 (copy)
            p10:Bed(p9, true)
        end
    })

    local v20 = "JackWhisper"
    local n3 = 0.8
    local n4 = 1

    table.insert(t10, {
        At = 1.2,
        Keep = false,
        Fn = function() -- line: 166
            -- upvalues: p9 (copy), p10 (copy), v19 (copy), v20 (copy), n3 (copy), n4 (copy)
            p10:Play(v20, n3, n4, if v19 then v19() else p9.Head)
        end
    })

    local v22 = "JackWhisper"
    local n5 = 0.5
    local n6 = 0.9

    table.insert(t10, {
        At = 2.4,
        Keep = false,
        Fn = function() -- line: 166
            -- upvalues: p9 (copy), p10 (copy), v19 (copy), v22 (copy), n5 (copy), n6 (copy)
            p10:Play(v22, n5, n6, if v19 then v19() else p9.Head)
        end
    })
    table.insert(t10, {
        At = 3,
        Keep = false,
        Fn = function() -- line: 184
            -- upvalues: p9 (copy), p10 (copy), FX (copy)
            local LureWorld = p9.LureWorld

            if LureWorld then
                FX.Splash(p9, Vector3.new(LureWorld.X, p9.WaterY, LureWorld.Z), 0.35)
            end

            p10:Play("WaterDrop", 0.9, 0.8, LureWorld)
            p10:Play("JackFlare", 0.7, 1, LureWorld)
        end
    })
    table.insert(t10, {
        At = 3.2,
        Keep = false,
        Fn = function() -- line: 192
            -- upvalues: p9 (copy), p10 (copy)
            p9.MusicBox = p10:Play("JackMusicBox", 0.8, 0.82, p9.LureWorld)
        end
    })

    local v24 = "JackFlare"
    local n7 = 1
    local n8 = 0.9

    table.insert(t10, {
        At = 6.6,
        Keep = false,
        Fn = function() -- line: 166
            -- upvalues: p9 (copy), p10 (copy), v19 (copy), v24 (copy), n7 (copy), n8 (copy)
            p10:Play(v24, n7, n8, if v19 then v19() else p9.Head)
        end
    })

    local v26 = "JackWhisper"
    local n9 = 1
    local n10 = 0.85

    table.insert(t10, {
        At = 6.65,
        Keep = false,
        Fn = function() -- line: 166
            -- upvalues: p9 (copy), p10 (copy), v19 (copy), v26 (copy), n9 (copy), n10 (copy)
            p10:Play(v26, n9, n10, if v19 then v19() else p9.Head)
        end
    })
    table.insert(t10, {
        At = 7.05,
        Keep = true,
        Fn = function() -- line: 197
            -- upvalues: p9 (copy), p10 (copy)
            p10:Fade(p9.MusicBox, 0.35)
            p9.MusicBox = nil
        end
    })
    table.insert(t10, {
        At = 7.1,
        Keep = false,
        Fn = function() -- line: 202
            -- upvalues: p10 (copy)
            p10:Play("U9RumbleBuild", 1, 1, nil, 1.9)
        end
    })

    local v28 = "JackEruption"
    local n11 = 1
    local n12 = 1
    local v29

    table.insert(t10, {
        At = 7.8,
        Keep = false,
        Fn = function() -- line: 166
            -- upvalues: p9 (copy), p10 (copy), v28 (copy), n11 (copy), n12 (copy), v29 (copy)
            p10:Play(v28, n11, n12, if v29 then v29() else p9.Head)
        end
    })
    table.insert(t10, {
        At = 8.6,
        Keep = false,
        Fn = function() -- line: 206
            -- upvalues: p9 (copy), p10 (copy), Path (copy), FX (copy)
            local v31 = Path.Point(p9.Path, p9.Path.Marks.Breach or 0)

            FX.Splash(p9, Vector3.new(v31.X, p9.WaterY, v31.Z), 2.2)
            FX.Bats(p9, 26, 1.6)
            FX.Breath(p9, 10)
            p10:Play("JackRoar", 1, 0.9, v31)
            p10:Impact(p9, 0.9)
        end
    })

    local v32 = "JackBats"
    local n13 = 1
    local n14 = 1
    local v33

    table.insert(t10, {
        At = 8.75,
        Keep = false,
        Fn = function() -- line: 166
            -- upvalues: p9 (copy), p10 (copy), v32 (copy), n13 (copy), n14 (copy), v33 (copy)
            p10:Play(v32, n13, n14, if v33 then v33() else p9.Head)
        end
    })
    table.insert(t10, {
        At = 9.9,
        Keep = false,
        Fn = function() -- line: 215
            -- upvalues: p9 (copy), p10 (copy), FX (copy)
            p10:Play("JackCackle", 1, 0.78, p9.Head)
            FX.Bats(p9, 14, 0.8)
            FX.Breath(p9, 6)
        end
    })
    table.insert(t10, {
        At = 11.45,
        Keep = false,
        Fn = function() -- line: 220
            -- upvalues: p9 (copy), p10 (copy), Path (copy), FX (copy)
            local v35 = Path.Point(p9.Path, p9.Path.Marks.Slam or 0)
            local v36 = Vector3.new(v35.X, p9.WaterY, v35.Z)

            FX.Slam(p9, v36)
            FX.Splash(p9, v36, 2.4)
            p10:Play("JackBoom", 1, 1, v36)
            p10:Play("JackSurf", 0.8, 1, v36)
            p10:Impact(p9, 1)
        end
    })

    local v37 = "JackChomp"
    local n15 = 0.9
    local n16 = 1
    local v38

    table.insert(t10, {
        At = 14.55,
        Keep = false,
        Fn = function() -- line: 166
            -- upvalues: p9 (copy), p10 (copy), v37 (copy), n15 (copy), n16 (copy), v38 (copy)
            p10:Play(v37, n15, n16, if v38 then v38() else p9.Head)
        end
    })

    local v40 = "JackChomp"
    local n17 = 0.9
    local n18 = 1.1
    local v41

    table.insert(t10, {
        At = 14.95,
        Keep = false,
        Fn = function() -- line: 166
            -- upvalues: p9 (copy), p10 (copy), v40 (copy), n17 (copy), n18 (copy), v41 (copy)
            p10:Play(v40, n17, n18, if v41 then v41() else p9.Head)
        end
    })
    table.insert(t10, {
        At = 16,
        Keep = true,
        Fn = function() -- line: 231
            -- upvalues: p9 (copy), p10 (copy)
            p10:Bed(p9, false)
        end
    })

    for _, v43 in ipairs(p9.Gestures) do
        local T, Duration = v43.T, v43.Duration

        if v43.Kind == "LureDance" then
            table.insert(t10, {
                Keep = false,
                At = T,
                Fn = function() -- line: 239
                    -- upvalues: p9 (copy), p10 (copy)
                    p9.MusicBox = p10:Play("JackMusicBox", 0.55, 0.85, p9.LureWorld)
                end
            })
            table.insert(t10, {
                Keep = true,
                At = T + Duration - 0.2,
                Fn = function() -- line: 242
                    -- upvalues: p9 (copy), p10 (copy)
                    p10:Fade(p9.MusicBox, 0.5)
                    p9.MusicBox = nil
                end
            })
        elseif v43.Kind == "Chomp" then
            local v44 = T + 0.35
            local v45 = "JackChomp"
            local n19 = 0.85
            local n20 = 1
            local v46

            table.insert(t10, {
                Keep = false,
                At = v44,
                Fn = function() -- line: 166
                    -- upvalues: p9 (copy), p10 (copy), v45 (copy), n19 (copy), n20 (copy), v46 (copy)
                    p10:Play(v45, n19, n20, if v46 then v46() else p9.Head)
                end
            })

            local v48 = T + 0.95
            local v49 = "JackChomp"
            local n21 = 0.85
            local n22 = 1.12
            local v50

            table.insert(t10, {
                Keep = false,
                At = v48,
                Fn = function() -- line: 166
                    -- upvalues: p9 (copy), p10 (copy), v49 (copy), n21 (copy), n22 (copy), v50 (copy)
                    p10:Play(v49, n21, n22, if v50 then v50() else p9.Head)
                end
            })
        elseif v43.Kind == "Cackle" then
            local v52 = T + 0.2
            local v53 = "JackCackle"
            local n23 = 0.85
            local n24 = 0.8
            local v54

            table.insert(t10, {
                Keep = false,
                At = v52,
                Fn = function() -- line: 166
                    -- upvalues: p9 (copy), p10 (copy), v53 (copy), n23 (copy), n24 (copy), v54 (copy)
                    p10:Play(v53, n23, n24, if v54 then v54() else p9.Head)
                end
            })

            local v56 = T + 0.35
            local v57 = "JackBats"
            local n25 = 0.7
            local n26 = 1.05
            local v58

            table.insert(t10, {
                Keep = false,
                At = v56,
                Fn = function() -- line: 166
                    -- upvalues: p9 (copy), p10 (copy), v57 (copy), n25 (copy), n26 (copy), v58 (copy)
                    p10:Play(v57, n25, n26, if v58 then v58() else p9.Head)
                end
            })
            table.insert(t10, {
                Keep = false,
                At = T + 0.3,
                Fn = function() -- line: 252
                    -- upvalues: p9 (copy), FX (copy)
                    FX.Bats(p9, 12, 1)
                    FX.Breath(p9, 6)
                end
            })
        elseif v43.Kind == "Leap" then
            local v60 = T + Duration * 0.45
            local v61 = "JackRoar"
            local n27 = 0.55
            local n28 = 1.05
            local v62

            table.insert(t10, {
                Keep = false,
                At = v60,
                Fn = function() -- line: 166
                    -- upvalues: p9 (copy), p10 (copy), v61 (copy), n27 (copy), n28 (copy), v62 (copy)
                    p10:Play(v61, n27, n28, if v62 then v62() else p9.Head)
                end
            })
            table.insert(t10, {
                Keep = false,
                At = T + Duration * 0.85,
                Fn = function() -- line: 260
                    -- upvalues: p9 (copy), p10 (copy), FX (copy)
                    local Head = p9.Head

                    if Head and not p9.Leave then
                        local v64 = Vector3.new(Head.X, p9.WaterY, Head.Z)

                        FX.Splash(p9, v64, 1.6)
                        FX.Slam(p9, v64, 0.45)
                        p10:Play("JackSurf", 0.7, 1.05, v64)
                    end
                end
            })
        elseif v43.Kind == "Dive" then
            local v65 = T + 0.2
            local v66 = "JackWhisper"
            local n29 = 0.6
            local n30 = 1

            table.insert(t10, {
                Keep = false,
                At = v65,
                Fn = function() -- line: 166
                    -- upvalues: p9 (copy), p10 (copy), v19 (copy), v66 (copy), n29 (copy), n30 (copy)
                    p10:Play(v66, n29, n30, if v19 then v19() else p9.Head)
                end
            })
        end
    end

    table.sort(t10, function(p19, p20) -- line: 273
        return p19.At < p20.At
    end)
    p9.Cues = t10
end

function t1.Prepare(p21, p22, p23, p24, p25) -- line: 281
    -- upvalues: t1 (copy), addCues (copy)
    local v68 = if p24 then p24 - p23 else 300

    p21.StartedAt = p23
    p21.EndsAt = p24

    local v69, v70 = t1.Plan(p21.Post, p21.Right, p21.ToShore, p23, v68)

    p21.Path = v69
    p21.Gestures = v70
    p21.Shore = p21.Post + p21.ToShore * 330 + Vector3.new(0, 25, 0)
    p21.Crossings = {}
    p21.PointFn = t1.Point(p21)
    addCues(p21, p22)

    while p21.Cues[1] and p21.Cues[1].At < p25 - 1.2 do
        table.remove(p21.Cues, 1)
    end
end

local function activeGesture(p26, p27) -- line: 296
    for _, v71 in ipairs(p26.Gestures) do
        if v71.T <= p27 and p27 <= v71.T + v71.Duration then
            return v71, (p27 - v71.T) / v71.Duration
        end

        if p27 < v71.T then
            break
        end
    end

    return nil, 0
end

local function leaveHeight(p28, p29) -- line: 309
    -- upvalues: Smoothstep (copy), t3 (copy)
    local Leave = p28.Leave

    if not Leave then
        return 0
    end

    local v72 = p29 - Leave.Arc

    if v72 <= 0 then
        return 0
    end

    if v72 < t3.Hold then
        return t3.Shallow * Smoothstep(v72 / t3.Hold)
    end

    return t3.Shallow + (t3.Depth - t3.Shallow) * Smoothstep((v72 - t3.Hold) / (t3.Length - t3.Hold))
end

function t1.Point(p30) -- line: 323
    -- upvalues: Path (copy), leaveHeight (copy)
    return function(p31) -- line: 324
        -- upvalues: p30 (copy), Path (copy), leaveHeight (copy)
        return Path.Point(p30.Path, p31) + Vector3.new(0, leaveHeight(p30, p31), 0)
    end
end

function t1.PoseAt(p32, p33, p34) -- line: 330
    -- upvalues: Path (copy), Smoothstep (copy), t3 (copy), t4 (copy), track (copy), activeGesture (copy)
    local WaterY = p32.WaterY
    local v75 = Path.ArcAt(p32.Path, p33)
    local v76 = Path.SpeedAt(p32.Path, p33)
    local t41 = {
        DepthFade = true,
        LookWeight = 0,
        LureSway = 0.06,
        Wave = 1,
        Fin = 1,
        Jaw = 0.04,
        Eyes = 1.1,
        Brow = 0.3,
        LureGlow = 1.15,
        PeriscopeRate = 4,
        Point = p32.PointFn,
        Arc = v75,
        Clock = p33,
        Dt = p34,
        Lift = p32.Lift or 0,
        Look = p32.Shore,
        Beat = math.clamp(0.45 + v76 / 90, 0.45, 1.3)
    }
    local t42 = {
        Embers = 1,
        Halo = 1,
        DeepGlow = 0,
        Wisps = 0,
        Fog = 0.12,
        Wake = 1,
        Bubbles = 0
    }
    local v78 = 1 + 0.14 * math.noise(p33 * 5.3, p32.Noise)

    if p33 < t4.End then
        t41.Jaw = track(t4.Jaw, p33)
        t41.Eyes = track(t4.Eyes, p33)
        t41.Brow = track(t4.Brow, p33)
        t41.Fin = track(t4.Fin, p33)
        t41.Wave = track(t4.Wave, p33)
        t41.Beat = track(t4.Beat, p33)
        t41.HeadPitch = track(t4.HeadPitch, p33)
        t41.HeadYaw = track(t4.HeadYaw, p33)
        t41.LureGlow = track(t4.LureGlow, p33) * v78
        t42.Fog = track(t4.Fog, p33)
        t42.Wisps = track(t4.Wisps, p33)

        if p33 < 1.2 then
            t41.LureLift = WaterY - 75
        elseif p33 < 3 then
            t41.LureLift = WaterY - 75 + 81 * Smoothstep((p33 - 1.2) / 1.8)
        elseif p33 < 6.6 then
            t41.LureLift = WaterY + 6 + math.sin(p33 * 2.3) * 1.4

            local v81 = Smoothstep((p33 - 3.6) / 0.6) * (1 - Smoothstep((p33 - 6.3) / 0.3))

            t41.LureSway = 0.06 + 0.16 * v81
            t41.LookWeight = v81 * (math.sin(p33 * 2.1) * 0.45 + 0.55)
            t41.LureTwist = v81 * 0.45 * math.sin(p33 * 1.35)
        elseif p33 < 7.1 then
            t41.LureLift = WaterY + 8
            t41.LureSway = 0
            t41.LookWeight = 1
        elseif p33 < 7.95 then
            t41.LureLift = WaterY + 8 - 14 * Smoothstep((p33 - 7.1) / 0.8)
            t41.LureSway = 0.02
            t41.LookWeight = 1
            t41.PeriscopeRate = 6
        else
            t41.Periscope = 0
            t41.PeriscopeRate = 2.2
        end

        if p33 > 11.4 and p33 < 12.4 then
            t41.TailKick = 0.5 * (1 - Smoothstep((p33 - 11.4) / 1))
        end
    else
        local v85, v86 = activeGesture(p32, p33)

        if not v85 or p32.Leave then
            t41.LureGlow *= v78
        else
            local Kind = v85.Kind

            if Kind == "LureDance" then
                local v87 = Smoothstep(v86 / 0.15) * (1 - Smoothstep((v86 - 0.85) / 0.15))

                t41.LureSway = 0.06 + 0.17 * v87
                t41.LookWeight = v87 * (math.sin(p33 * 2.1) * 0.45 + 0.55)
                t41.LureTwist = v87 * 0.45 * math.sin(p33 * 1.35)
                t41.LureGlow = (1.15 + 0.5 * v87 * (math.sin(p33 * 4) * 0.5 + 0.5)) * v78
                t42.Wisps = 0.8 * v87
                t41.Periscope = 0.35 * v87
            elseif Kind == "Chomp" then
                local v93 = v86 * v85.Duration

                t41.Jaw = track({
                    { 0, 0.04 },
                    { 0.25, 0.42 },
                    { 0.37, 0.02 },
                    { 0.85, 0.42 },
                    { 0.97, 0.02 },
                    { 1.8, 0.04 }
                }, v93)
                t41.Brow = 1
                t41.Eyes = 1.5
                t41.LureSway = 0.06 + 0.2 * t41.Jaw
            elseif Kind == "Cackle" then
                local v94 = Smoothstep(v86 / 0.2) * (1 - Smoothstep((v86 - 0.8) / 0.2))

                t41.HeadPitch = 0.18 * v94
                t41.Jaw = v94 * (math.sin(p33 * 44) * 0.12 + 0.32)
                t41.Eyes = 1.1 + 0.9 * v94
                t41.Brow = v94
                t41.Wave = 1 - 0.5 * v94
                t41.LureGlow = (1.15 + 0.7 * v94 * (math.sin(p33 * 23) * 0.35 + 0.65)) * v78
                t41.LureSway = 0.06 + 0.1 * v94
            elseif Kind == "Leap" then
                local v99 = math.sin(3.141592653589793 * v86)

                t41.Jaw = v99 * 0.4 * v99 + 0.04
                t41.Fin = v99 * 0.7 + 1
                t41.Eyes = v99 * 0.6 + 1.1
                t41.Brow = v99 * 0.6 + 0.3
            elseif Kind == "Dive" then
                local v100 = Smoothstep((v86 - 0.1) / 0.12) * (1 - Smoothstep((v86 - 0.82) / 0.12))

                if v100 > 0.02 then
                    t41.LureLift = WaterY + 4 + math.sin(p33 * 2.6) * 1.2
                    t41.PeriscopeRate = 3
                end

                t41.LureGlow = 1.15 * v78 * (1 + 0.3 * v100)
            end
        end
    end

    local Leave = p32.Leave

    if Leave then
        local v103 = p33 - Leave.At
        local v104 = 1 - Smoothstep((v103 - t3.Snuff) / 0.8)

        if v104 > 0 then
            local v105 = p32.PointFn(v75 + 3)
            local v106 = p32.PointFn(v75 - 3)
            local Magnitude = ((v105 - v106) * Vector3.new(1, 0, 1)).Magnitude

            t41.HeadPitch = (math.atan2(v106.Y - v105.Y, (math.max(Magnitude, 1))) + 0.1 * Smoothstep(v103)) * v104
        end

        if v103 < t3.Snuff then
            t41.LureLift = WaterY + 5
            t41.PeriscopeRate = 5
            t41.Jaw = track({
                { 0, 0.04 },
                { 0.25, 0.4 },
                { 0.4, 0.02 },
                { 1, 0.04 }
            }, v103)
        else
            t41.LureLift = nil
            t41.Periscope = 0
            t41.PeriscopeRate = 2
            t41.LureGlow = 1.15 * (1 - Smoothstep((v103 - t3.Snuff) / 0.25))
        end

        t41.Eyes = 1.1 * (1 - Smoothstep((v103 - 2) / 2))
        t42.Fog = 0
        t42.Wisps = 0
    end

    local LureWorld = p32.LureWorld
    local v109 = LureWorld ~= nil and LureWorld.Y < WaterY - 3
    local v111 = math.clamp(t41.LureGlow / 1.2, 0, 1.4)

    t42.DeepGlow = if not (v109 and t41.LureGlow > 0.3) then 0 else v111

    if v109 then
        v111 = 0
        t42.Embers = 0
    else
        t42.Embers = v111
    end

    t42.Halo = v111
    t42.Ripple = not not (LureWorld and LureWorld.Y > WaterY - 2 and LureWorld.Y < WaterY + 14) and 1 or 0

    local v112 = p32.PointFn(v75)

    t42.Bubbles = not (v112.Y < WaterY - 8 and v112.Y > WaterY - 140) and 0 or 0.6
    t42.Wake = math.clamp(v76 / Path.CruiseSpeed, 0.4, 2) * (math.abs(v112.Y - WaterY) < 22 and 1 or 0)

    return t41, t42, v112
end

function t1.Phases(p35, p36, p37) -- line: 490
    local v116 = p36.Beat or 0.6

    p35.SwimPhase = ((p35.SwimPhase or 0) + p37 * v116 * 3.141592653589793 * 2) % 6.283185307179586
    p35.FinPhase = ((p35.FinPhase or 0) + p37 * (v116 * 0.8 + 0.35) * 3.141592653589793 * 2) % 6.283185307179586
    p36.Phase = p35.SwimPhase
    p36.FinPhase = p35.FinPhase
end

local function crossing(p38, p39, p40, p41, p42, p43) -- line: 499
    -- upvalues: FX (copy)
    local v117 = p38.Crossings[p40]
    local WaterY = p38.WaterY

    if not v117 then
        p38.Crossings[p40] = {
            At = (-1e999),
            Y = p41.Y
        }

        return
    end

    local Y = v117.Y

    v117.Y = p41.Y

    if not ((Y - WaterY) * (p41.Y - WaterY) > 0 or p42 - v117.At < 0.6) then
        v117.At = p42

        local v119 = math.max(p38.LastDt or 0.016666666666666666, 0.001)
        local v122 = math.clamp(math.abs(p41.Y - Y) / v119 / 70, 0.3, 1.8) * (if p40 == "Lure" then 0.4 else 1)
        local v123 = Vector3.new(p41.X, WaterY, p41.Z)

        FX.Splash(p38, v123, v122)

        if not p43 then
            p39:Play(if v122 > 0.9 then "TravelSplash" else "WaterDrop", math.clamp(v122 * 0.4 + 0.4, 0.4, 1), v122 > 0.9 and 0.85 or 1, v123)
        end
    end
end

function t1.Step(p44, p45, p46, p47) -- line: 522
    -- upvalues: Rig (copy), FX (copy), t1 (copy), t3 (copy), t4 (copy), track (copy), crossing (copy)
    p44.LastDt = p47

    if p44.LeaveAt and not p44.Leave and p44.LeaveAt <= p46 then
        t1.Leave(p44, p45, p44.LeaveAt)
    end

    if p44.Lift and p44.Lift < 0 then
        p44.Lift = math.min(0, p44.Lift + p44.LiftRate * p47)
    end

    local v127, v128, v129 = t1.PoseAt(p44, p46, p47)

    t1.Phases(p44, v127, p47)
    Rig.Pose(p44, v127)
    p44.Head = p44.Root and p44.Root.Position or v129
    FX.Step(p44, v128, (Vector3.new(v129.X, p44.WaterY + 0.5, v129.Z)))
    p45:Grade(p44, if p46 < t4.End + 2 then track(t4.Grade, p46) else 0.45)

    local v131 = p46 > 8.3 and p46 < 12

    crossing(p44, p45, "Head", v129, p46, v131)
    crossing(p44, p45, "Tail", p44.PointFn(v127.Arc - 85), p46, v131)

    if p44.LureWorld then
        crossing(p44, p45, "Lure", p44.LureWorld, p46, v131 or p46 < 4)
    end

    while p44.Cues[1] and p44.Cues[1].At <= p46 do
        local v134 = table.remove(p44.Cues, 1)

        if v134.Keep or v134.At >= p46 - 1.2 then
            v134.Fn()
        end
    end

    local Leave = p44.Leave

    if Leave then
        local v135 = p46 - Leave.At

        if t3.Snuff <= v135 and not Leave.Snuffed then
            Leave.Snuffed = true
            FX.Emit(p44.FX.Snuff, 14, 1)
            p45:Play("JackSnuff", 1, 0.9, p44.LureWorld)
        end

        if t3.Done <= v135 then
            return true
        end
    end

    return false
end

function t1.Leave(p48, p49, p50) -- line: 572
    -- upvalues: Path (copy)
    if p48.Leave then
        return
    end

    p48.Leave = {
        At = p50,
        Arc = Path.ArcAt(p48.Path, p50)
    }

    for i = #p48.Cues, 1, -1 do
        if p50 < p48.Cues[i].At then
            table.remove(p48.Cues, i)
        end
    end

    p49:Fade(p48.MusicBox, 0.4)
    p48.MusicBox = nil
    p49:Bed(p48, false)
    p49:Play("JackChomp", 0.9, 0.95, p48.Head)
    p49:Play("JackWhisper", 0.7, 0.9, p48.LureWorld)
end

function t1.Rise(p51, p52, p53) -- line: 591
    -- upvalues: Rig (copy)
    p51.Lift = -p52
    p51.LiftRate = p52 / p53
    p51.Sim = Rig.NewSim()
    p51.Crossings = {}
end

t1.LeaveSpec = t3

return t1
