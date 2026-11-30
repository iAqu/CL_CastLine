-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local BossEventConfig = require(ReplicatedStorage.Shared.Config.BossEventConfig)
local Path = require(script.Parent:WaitForChild("Path"))
local Rig = require(script.Parent:WaitForChild("Rig"))
local FX = require(script.Parent:WaitForChild("FX"))
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local _ = {
    Out = 360,
    Up = 25
}
local t2 = {
    First = 30,
    Gap = { 6, 10 },
    Weights = {
        { "Requiem", 0.26 },
        { "Spyhop", 0.2 },
        { "Roll", 0.2 },
        { "Spout", 0.2 },
        { "Veil", 0.14 }
    },
    Requiem = {
        Time = 4.6,
        Lift = 18,
        Pitch = 0.16
    },
    Spout = {
        Time = 3.2
    },
    Roll = {
        Time = 6.4
    },
    Veil = {
        Length = 320,
        Height = -125,
        Ramp = 0.28,
        Boost = 6
    },
    Spyhop = {
        Length = 240,
        Height = 18,
        Boost = -6,
        Pitch = 0.42
    }
}
local t3 = {
    Depth = -175,
    Length = 230,
    Done = 9,
    Clear = 6,
    Dark = { 1.2, 4.6 }
}
local t4 = {
    Lead = 0.8,
    Hold = 2.8,
    Fade = 0.6,
    Swing = 0.4,
    Period = 1.6,
    Decay = 0.7
}
local t5 = {
    Toll = 13.05,
    End = 21,
    Jaw = {
        { 0, 0 },
        { 10.6, 0 },
        { 11.6, 0.16 },
        { 12.6, 0.3 },
        { 13.05, 0.44 },
        { 13.7, 0.34 },
        { 14.8, 0.06 },
        { 17.2, 0.05 },
        { 17.7, 0.3 },
        { 18.9, 0.3 },
        { 19.5, 0.04 }
    },
    Eyes = {
        { 0, 0 },
        { 9.8, 0 },
        { 10.5, 1.6 },
        { 12.4, 1.3 },
        { 13, 2 },
        { 13.9, 1.4 },
        { 17.4, 1.85 },
        { 19.2, 1.15 }
    },
    Windows = {
        { 0, 0.3 },
        { 6, 0.6 },
        { 9, 1 },
        { 12.6, 1.1 },
        { 13, 2 },
        { 13.6, 1.6 },
        { 15.2, 1.15 }
    },
    Lanterns = {
        { 0, 0 },
        { 9.4, 0 },
        { 10.4, 1 },
        { 13, 1.8 },
        { 13.9, 1.1 }
    },
    Wave = {
        { 0, 0.6 },
        { 8, 0.4 },
        { 12.4, 0.25 },
        { 13.6, 0.3 },
        { 15.2, 1.35 },
        { 17, 1 }
    },
    Beat = {
        { 0, 0.34 },
        { 8, 0.3 },
        { 13.4, 0.3 },
        { 15.2, 0.62 },
        { 17, 0.42 }
    },
    Fin = {
        { 0, 0.6 },
        { 8, 0.4 },
        { 12.6, 0.6 },
        { 15.2, 1.4 },
        { 17, 1 }
    },
    HeadPitch = {
        { 0, 0 },
        { 8, 0.04 },
        { 11.4, 0.09 },
        { 12.8, 0.05 },
        { 13.05, 0.12 },
        { 13.7, 0.04 },
        { 15, 0 }
    },
    HeadYaw = {
        { 16.8, 0 },
        { 17.6, -0.17 },
        { 19, -0.17 },
        { 19.8, 0 }
    },
    TailKick = {
        { 14.6, 0 },
        { 15.1, 0.34 },
        { 15.7, -0.22 },
        { 16.4, 0 }
    },
    Grade = {
        { 0, 0 },
        { 2.5, 1 },
        { 14, 1 },
        { 21, 0.55 }
    },
    Fog = {
        { 0, 0 },
        { 0.5, 1 },
        { 12, 1 },
        { 16, 0.4 },
        { 22, 0.15 }
    },
    Shadow = {
        { 0, 0 },
        { 1, 0.6 },
        { 3, 1 },
        { 7.4, 1 },
        { 9.4, 0 }
    },
    DeepGlow = {
        { 0, 0 },
        { 2.4, 0 },
        { 4, 1 },
        { 8.4, 1 },
        { 10.4, 0 }
    },
    Spirits = {
        { 0, 0 },
        { 3, 0.35 },
        { 8, 0.6 },
        { 13, 1 },
        { 16, 0.5 }
    },
    Pour = {
        { 0, 0 },
        { 8.2, 0 },
        { 9, 1 },
        { 12.6, 1 },
        { 14.4, 0.25 },
        { 16, 0 }
    },
    Ghost = {
        { 0, 0 },
        { 1, 0 }
    },
    Rim = {
        { 0, 0 },
        { 7.6, 0 },
        { 8.6, 1 },
        { 12.6, 0.9 },
        { 13.6, 0.5 },
        { 16, 0 }
    }
}
local t1 = {}

t1.Entrance = t5

local t6 = {
    Floor = 0.35,
    From = 12.4,
    Ramp = 2,
    Above = { -30, -10 }
}

local function track(p1, p2) -- line: 88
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

local function pick(p3) -- line: 104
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

function t1.Tolls(p4) -- line: 120
    -- upvalues: BossEventConfig (copy), t5 (copy)
    local Wraithwhale = BossEventConfig.Events.Wraithwhale
    local v8 = Wraithwhale and Wraithwhale.Bells
    local t7 = {
        t5.Toll
    }

    if v8 then
        local v9 = v8.First

        while v9 <= p4 - v8.LeaveClear + 0.001 do
            table.insert(t7, v9)
            v9 += v8.Every
        end
    end

    return t7
end

function t1.Plan(p5, p6, p7, p8, p9) -- line: 136
    -- upvalues: Path (copy), t2 (copy), t3 (copy), pick (copy)
    local v10 = Random.new(math.floor(p8) + 9137)
    local t8 = {}
    local v11 = t2.First

    while v11 < p9 + 60 do
        local v12 = pick(v10)
        local t9 = {
            Kind = v12,
            NominalT = v11,
            Seed = v10:NextInteger(1, 1E+06)
        }
        local v13 = t2[v12]
        local v14

        if v13.Length then
            t9.Bump = {
                Start = (v11 - Path.JoinTime) * Path.CruiseSpeed,
                Length = v13.Length,
                Shape = v12 == "Spyhop" and "Arch" or "Dive",
                Height = v13.Height,
                Ramp = v13.Ramp,
                Boost = v13.Boost
            }
            v14 = v13.Length / Path.CruiseSpeed
        else
            v14 = v13.Time
        end

        table.insert(t8, t9)
        v11 += v14 + v10:NextNumber(t2.Gap[1], t2.Gap[2])
    end

    local v15 = p9 - t3.Done - t3.Clear
    local v16

    while true do
        local t11 = {}

        for _, v17 in ipairs(t8) do
            if v17.Bump then
                table.insert(t11, v17.Bump)
            end
        end

        v16 = Path.Build(p5, p6, p7, t11, (p9 + 60 - Path.JoinTime) * Path.CruiseSpeed)

        local n2 = 0

        for _, v18 in ipairs(t8) do
            if v18.Bump then
                n2 = v18.Bump.T - v18.NominalT
                v18.T = v18.Bump.T
                v18.Duration = v18.Bump.Duration
            else
                v18.T = v18.NominalT + n2
                v18.Duration = t2[v18.Kind].Time
            end
        end

        local t12 = {}

        for _, v19 in ipairs(t8) do
            if p9 <= v19.T or v19.T + v19.Duration <= v15 then
                table.insert(t12, v19)
            end
        end

        if #t12 == #t8 then
            break
        end

        t8 = t12
    end

    return v16, t8
end

local function bellWorld(p10) -- line: 195
    -- upvalues: Rig (copy)
    local Bell = Rig.WorldPoint(p10, "Bell")

    if not Bell then
        return nil, nil
    end

    return Bell, (Vector3.new(Bell.X, p10.WaterY, Bell.Z))
end

local function ring(p11, p12, p13) -- line: 204
    -- upvalues: Rig (copy), FX (copy)
    local Bell = Rig.WorldPoint(p11, "Bell")
    local v20

    if Bell then
        v20 = Vector3.new(Bell.X, p11.WaterY, Bell.Z)
    else
        Bell = nil
    end

    if not Bell then
        return
    end

    local v21 = Bell.Y < p11.WaterY - 6

    FX.Toll(p11, v20, if v21 then p13 * 0.6 else p13)

    if v21 then
        p12:Play("WraithToll", p13 * 0.75, 0.62, v20, 5)
        p12:Play("WraithWhomp", p13 * 0.45, 0.7, v20, 4)
    else
        p12:Play("WraithToll", p13, 0.92, Bell, 6)
        p12:Play("WraithWhomp", p13 * 0.55, 0.85, Bell, 5)
    end

    p11.TollFlash = p11.Clock
    p12:Impact(p11, p13 * 0.4)
end

local function addCues(p14, p15) -- line: 222
    -- upvalues: Rig (copy), FX (copy), t5 (copy), ring (copy)
    local t13 = {}

    local function cue(p16, p17, p18) -- line: 224
        -- upvalues: t13 (copy)
        table.insert(t13, {
            At = p16,
            Fn = p17,
            Keep = p18 == true
        })
    end

    local function sound(p19, p20, p21, p22, p23, p24) -- line: 227
        -- upvalues: p14 (copy), p15 (copy), t13 (copy)
        table.insert(t13, {
            Keep = false,
            At = p19,
            Fn = function() -- line: 228
                -- upvalues: p20 (copy), p21 (copy), p22 (copy), p23 (copy), p24 (copy), p14 (copy), p15 (copy)
                p15:Play(p20, p21, p22, if p23 then p23() else p14.Head, p24)
            end
        })
    end

    local function v23() -- line: 232
        -- upvalues: p14 (copy)
        return p14.Post
    end

    local v24 = "WraithToll"
    local n3 = 0.55
    local n4 = 0.55
    local n5 = 6

    table.insert(t13, {
        At = 0,
        Keep = false,
        Fn = function() -- line: 228
            -- upvalues: p14 (copy), p15 (copy), v23 (copy), v24 (copy), n3 (copy), n4 (copy), n5 (copy)
            p15:Play(v24, n3, n4, if v23 then v23() else p14.Head, n5)
        end
    })

    local v26 = "WraithWind"
    local n6 = 0.8
    local n7 = 1
    local n8 = 14

    table.insert(t13, {
        At = 0,
        Keep = false,
        Fn = function() -- line: 228
            -- upvalues: p14 (copy), p15 (copy), v23 (copy), v26 (copy), n6 (copy), n7 (copy), n8 (copy)
            p15:Play(v26, n6, n7, if v23 then v23() else p14.Head, n8)
        end
    })
    table.insert(t13, {
        At = 0.6,
        Keep = false,
        Fn = function() -- line: 242
            -- upvalues: p14 (copy), p15 (copy)
            p15:Bed(p14, true)
        end
    })

    local v28 = "WraithPresence"
    local n9 = 0.9
    local n10 = 1
    local n11 = 8

    table.insert(t13, {
        At = 3.6,
        Keep = false,
        Fn = function() -- line: 228
            -- upvalues: p14 (copy), p15 (copy), v23 (copy), v28 (copy), n9 (copy), n10 (copy), n11 (copy)
            p15:Play(v28, n9, n10, if v23 then v23() else p14.Head, n11)
        end
    })

    local v30 = "WraithToll"
    local n12 = 0.8
    local n13 = 0.7
    local n14 = 5

    table.insert(t13, {
        At = 4.2,
        Keep = false,
        Fn = function() -- line: 228
            -- upvalues: p14 (copy), p15 (copy), v23 (copy), v30 (copy), n12 (copy), n13 (copy), n14 (copy)
            p15:Play(v30, n12, n13, if v23 then v23() else p14.Head, n14)
        end
    })

    local v32 = "U9RumbleBuild"
    local n15 = 0.9
    local n16 = 1
    local n17 = 2.3

    table.insert(t13, {
        At = 6.6,
        Keep = false,
        Fn = function() -- line: 228
            -- upvalues: p14 (copy), p15 (copy), v23 (copy), v32 (copy), n15 (copy), n16 (copy), n17 (copy)
            p15:Play(v32, n15, n16, if v23 then v23() else p14.Head, n17)
        end
    })
    table.insert(t13, {
        At = 8,
        Keep = false,
        Fn = function() -- line: 248
            -- upvalues: p14 (copy), p15 (copy), Rig (copy), FX (copy)
            local v34 = Rig.WorldPoint(p14, "Spire1") or p14.Head

            if v34 then
                FX.Splash(p14, Vector3.new(v34.X, p14.WaterY, v34.Z), 0.5)
            end

            p15:Play("WaterDrop", 0.9, 0.7, v34)
        end
    })

    local v35 = "WraithMoan"
    local n18 = 0.85
    local n19 = 0.55
    local v36
    local n20 = 7

    table.insert(t13, {
        At = 9,
        Keep = false,
        Fn = function() -- line: 228
            -- upvalues: p14 (copy), p15 (copy), v35 (copy), n18 (copy), n19 (copy), v36 (copy), n20 (copy)
            p15:Play(v35, n18, n19, if v36 then v36() else p14.Head, n20)
        end
    })

    local v38 = "U11GenGhostRise"
    local n21 = 0.7
    local n22 = 0.9
    local v39, v40

    table.insert(t13, {
        At = 10.2,
        Keep = false,
        Fn = function() -- line: 228
            -- upvalues: p14 (copy), p15 (copy), v38 (copy), n21 (copy), n22 (copy), v39 (copy), v40 (copy)
            p15:Play(v38, n21, n22, if v39 then v39() else p14.Head, v40)
        end
    })
    table.insert(t13, {
        At = 12.4,
        Keep = false,
        Fn = function() -- line: 257
            -- upvalues: p14 (copy), p15 (copy), FX (copy)
            local Head = p14.Head

            if Head then
                FX.Splash(p14, Vector3.new(Head.X, p14.WaterY, Head.Z), 1.6)
            end

            p15:Play("TravelSplash", 0.9, 0.8, Head)
        end
    })
    table.insert(t13, {
        At = 12.5,
        Keep = false,
        Fn = function() -- line: 265
            -- upvalues: p15 (copy)
            p15:Duck(0.2, 0.25)
        end
    })
    table.insert(t13, {
        Keep = true,
        At = t5.Toll,
        Fn = function() -- line: 268
            -- upvalues: p14 (copy), p15 (copy), ring (copy)
            ring(p14, p15, 1)
            p15:Play("WraithGong", 0.6, 0.7, p14.Head, 6)
            p15:Duck(1, 0.8)
        end
    })
    table.insert(t13, {
        At = 15.1,
        Keep = false,
        Fn = function() -- line: 273
            -- upvalues: p14 (copy), p15 (copy), FX (copy)
            local v42 = p14.TailRoot and p14.TailRoot.Position

            if v42 then
                FX.Splash(p14, Vector3.new(v42.X, p14.WaterY, v42.Z), 1.3)
            end

            p15:Play("TravelSplash", 0.8, 0.7, v42)
        end
    })

    local v43 = "WraithOrgan"
    local n23 = 0.8
    local n24 = 0.75
    local v44
    local n25 = 7

    table.insert(t13, {
        At = 17.4,
        Keep = false,
        Fn = function() -- line: 228
            -- upvalues: p14 (copy), p15 (copy), v43 (copy), n23 (copy), n24 (copy), v44 (copy), n25 (copy)
            p15:Play(v43, n23, n24, if v44 then v44() else p14.Head, n25)
        end
    })
    table.insert(t13, {
        At = 20,
        Keep = true,
        Fn = function() -- line: 281
            -- upvalues: p14 (copy), p15 (copy)
            p15:Bed(p14, false)
        end
    })

    for v46, v47 in ipairs(p14.Tolls) do
        if v46 > 1 then
            table.insert(t13, {
                Keep = false,
                At = v47,
                Fn = function() -- line: 288
                    -- upvalues: p14 (copy), p15 (copy), ring (copy)
                    ring(p14, p15, 1)
                end
            })
        end
    end

    for _, v48 in ipairs(p14.Gestures) do
        local T, Duration = v48.T, v48.Duration

        if v48.Kind == "Requiem" then
            local v49 = T + 0.3
            local v50 = "WraithOrgan"
            local n26 = 0.75
            local n27 = 0.75
            local v51
            local n28 = 6

            table.insert(t13, {
                Keep = false,
                At = v49,
                Fn = function() -- line: 228
                    -- upvalues: p14 (copy), p15 (copy), v50 (copy), n26 (copy), n27 (copy), v51 (copy), n28 (copy)
                    p15:Play(v50, n26, n27, if v51 then v51() else p14.Head, n28)
                end
            })

            local v53 = T + 0.5
            local v54 = "WraithMoan"
            local n29 = 0.6
            local n30 = 0.5
            local v55
            local n31 = 5

            table.insert(t13, {
                Keep = false,
                At = v53,
                Fn = function() -- line: 228
                    -- upvalues: p14 (copy), p15 (copy), v54 (copy), n29 (copy), n30 (copy), v55 (copy), n31 (copy)
                    p15:Play(v54, n29, n30, if v55 then v55() else p14.Head, n31)
                end
            })
            table.insert(t13, {
                Keep = false,
                At = T + 0.45,
                Fn = function() -- line: 301
                    -- upvalues: p14 (copy), p15 (copy), FX (copy)
                    local Head = p14.Head

                    if not Head or p14.Leave then
                        return
                    end

                    FX.Splash(p14, Vector3.new(Head.X, p14.WaterY, Head.Z), 1.1)
                    p15:Play("TravelSplash", 0.6, 0.85, Head)
                end
            })
        elseif v48.Kind == "Spout" then
            table.insert(t13, {
                Keep = false,
                At = T + 0.4,
                Fn = function() -- line: 309
                    -- upvalues: p14 (copy), p15 (copy), FX (copy)
                    FX.Spout(p14, 26)
                    p15:Play("U11GenGhostRise", 0.75, 1.1, p14.Head)
                    p15:Play("TravelWhoosh", 0.6, 0.7, p14.Head)
                end
            })
            table.insert(t13, {
                Keep = false,
                At = T + 0.95,
                Fn = function() -- line: 314
                    -- upvalues: p14 (copy), FX (copy)
                    FX.Spout(p14, 16)
                end
            })
        elseif v48.Kind == "Roll" then
            local v57 = T + 0.6
            local v58 = "WraithMoan"
            local n32 = 0.45
            local n33 = 0.62
            local v59
            local n34 = 5

            table.insert(t13, {
                Keep = false,
                At = v57,
                Fn = function() -- line: 228
                    -- upvalues: p14 (copy), p15 (copy), v58 (copy), n32 (copy), n33 (copy), v59 (copy), n34 (copy)
                    p15:Play(v58, n32, n33, if v59 then v59() else p14.Head, n34)
                end
            })
        elseif v48.Kind == "Veil" then
            local v61 = T + 0.2
            local v62 = "WraithPresence"
            local n35 = 0.7
            local n36 = 1.05
            local v63
            local n37 = 6

            table.insert(t13, {
                Keep = false,
                At = v61,
                Fn = function() -- line: 228
                    -- upvalues: p14 (copy), p15 (copy), v62 (copy), n35 (copy), n36 (copy), v63 (copy), n37 (copy)
                    p15:Play(v62, n35, n36, if v63 then v63() else p14.Head, n37)
                end
            })

            local v65 = T + Duration * 0.78
            local v66 = "WraithPass"
            local n38 = 0.6
            local n39 = 0.9
            local v67
            local n40 = 4

            table.insert(t13, {
                Keep = false,
                At = v65,
                Fn = function() -- line: 228
                    -- upvalues: p14 (copy), p15 (copy), v66 (copy), n38 (copy), n39 (copy), v67 (copy), n40 (copy)
                    p15:Play(v66, n38, n39, if v67 then v67() else p14.Head, n40)
                end
            })
        elseif v48.Kind == "Spyhop" then
            local v69 = T + Duration * 0.45
            local v70 = "WraithMoan"
            local n41 = 0.7
            local n42 = 0.58
            local v71
            local n43 = 6

            table.insert(t13, {
                Keep = false,
                At = v69,
                Fn = function() -- line: 228
                    -- upvalues: p14 (copy), p15 (copy), v70 (copy), n41 (copy), n42 (copy), v71 (copy), n43 (copy)
                    p15:Play(v70, n41, n42, if v71 then v71() else p14.Head, n43)
                end
            })
            table.insert(t13, {
                Keep = false,
                At = T + Duration * 0.9,
                Fn = function() -- line: 324
                    -- upvalues: p14 (copy), p15 (copy), FX (copy)
                    local Head = p14.Head

                    if not Head or p14.Leave then
                        return
                    end

                    FX.Splash(p14, Vector3.new(Head.X, p14.WaterY, Head.Z), 1.5)
                    p15:Play("TravelSplash", 0.75, 0.8, Head)
                end
            })
        end
    end

    table.sort(t13, function(p25, p26) -- line: 333
        return p25.At < p26.At
    end)
    p14.Cues = t13
end

function t1.Prepare(p27, p28, p29, p30, p31) -- line: 339
    -- upvalues: t1 (copy), addCues (copy)
    local v73 = if p30 then p30 - p29 else 360

    p27.StartedAt = p29
    p27.EndsAt = p30

    local v74, v75 = t1.Plan(p27.Post, p27.Right, p27.ToShore, p29, v73)

    p27.Path = v74
    p27.Gestures = v75
    p27.Tolls = t1.Tolls(v73)
    p27.Shore = p27.Post + p27.ToShore * 360 + Vector3.new(0, 25, 0)
    p27.Crossings = {}
    p27.FlameLit = {}
    p27.PointFn = t1.Point(p27)
    addCues(p27, p28)

    while p27.Cues[1] and p27.Cues[1].At < p31 - 1.2 do
        table.remove(p27.Cues, 1)
    end
end

local function activeGesture(p32, p33) -- line: 355
    for _, v76 in ipairs(p32.Gestures) do
        if v76.T <= p33 and p33 <= v76.T + v76.Duration then
            return v76, (p33 - v76.T) / v76.Duration
        end

        if p33 < v76.T then
            break
        end
    end

    return nil, 0
end

local function activeToll(p34, p35) -- line: 368
    -- upvalues: t4 (copy)
    for _, v77 in ipairs(p34.Tolls) do
        if v77 - t4.Lead <= p35 and p35 <= v77 + t4.Hold + t4.Fade then
            return v77
        end

        if p35 + t4.Lead < v77 then
            break
        end
    end

    return nil
end

local function leaveHeight(p36, p37) -- line: 380
    -- upvalues: Path (copy), Smoothstep (copy), t3 (copy)
    local Leave = p36.Leave

    if not Leave then
        return 0
    end

    local v78 = p37 - Leave.Arc

    if v78 <= 0 then
        return 0
    end

    return (t3.Depth - Path.Cruise) * Smoothstep(v78 / t3.Length)
end

function t1.Point(p38) -- line: 392
    -- upvalues: Path (copy), Smoothstep (copy), t3 (copy)
    return function(p39) -- line: 393
        -- upvalues: p38 (copy), Path (copy), Smoothstep (copy), t3 (copy)
        local v79 = Path.Point(p38.Path, p39)
        local Leave = p38.Leave
        local v80 = 0

        if Leave then
            local v81 = p39 - Leave.Arc

            v80 = if v81 <= 0 then 0 else (t3.Depth - Path.Cruise) * Smoothstep(v81 / t3.Length)
        end

        return v79 + Vector3.new(0, v80, 0)
    end
end

local function shoreSide(p40, p41) -- line: 400
    local v82 = p40.PointFn(p41 + 4)
    local v83 = (v82 - p40.PointFn(p41 - 4)) * Vector3.new(1, 0, 1)
    local v84 = (p40.Shore - v82) * Vector3.new(1, 0, 1)

    if v83.Magnitude < 0.001 or v84.Magnitude < 0.001 then
        return 0
    end

    return (math.clamp(v83.Unit:Cross((Vector3.new(0, 1, 0))):Dot(v84.Unit) * 2.5, -1, 1))
end

function t1.PoseAt(p42, p43, p44) -- line: 412
    -- upvalues: Path (copy), Smoothstep (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), track (copy), activeGesture (copy), activeToll (copy), shoreSide (copy)
    local WaterY = p42.WaterY
    local v86 = Path.ArcAt(p42.Path, p43)
    local v87 = Path.SpeedAt(p42.Path, p43)
    local v88 = 1 + 0.07 * math.noise(p43 * 3.1, p42.Noise)
    local t42 = {
        DepthFade = true,
        Wave = 1,
        Fin = 1,
        Jaw = 0.03,
        Eyes = 1.15,
        Ghost = 0,
        Point = p42.PointFn,
        Arc = v86,
        Clock = p43,
        Dt = p44,
        Lift = p42.Lift or 0,
        Beat = math.clamp(0.34 + v87 / 140, 0.34, 0.75),
        Windows = 1.1 * v88,
        Lanterns = 1.1 * (1 + 0.12 * math.noise(p43 * 6.3, p42.Noise + 7))
    }
    local t43 = {
        Spirits = 0.35,
        Shadow = 0,
        DeepGlow = 0,
        Pour = 0,
        Fog = 0.12,
        Wake = 1,
        Bubbles = 0,
        Lantern = 1,
        Breath = 0,
        Flames = 1
    }
    local t44 = {
        Shown = 0,
        Angle = 0,
        Glow = 1
    }

    if p43 < t5.End then
        t42.Jaw = track(t5.Jaw, p43)
        t42.Eyes = track(t5.Eyes, p43)
        t42.Windows = track(t5.Windows, p43) * v88
        t42.Lanterns = track(t5.Lanterns, p43)
        t42.Wave = track(t5.Wave, p43)
        t42.Beat = track(t5.Beat, p43)
        t42.Fin = track(t5.Fin, p43)
        t42.HeadPitch = track(t5.HeadPitch, p43)
        t42.HeadYaw = track(t5.HeadYaw, p43)
        t42.TailKick = track(t5.TailKick, p43)
        t42.PitchFollow = if p43 < 13 then 0.08 else 0.08 + 0.24 * Smoothstep((p43 - 13) / 3)
        t43.Fog = track(t5.Fog, p43)
        t43.Shadow = track(t5.Shadow, p43)
        t43.DeepGlow = track(t5.DeepGlow, p43)
        t43.Spirits = track(t5.Spirits, p43)
        t43.Pour = track(t5.Pour, p43)
        t42.Ghost = track(t5.Ghost, p43)
        t43.Rim = track(t5.Rim, p43)
    else
        local v90, v91 = activeGesture(p42, p43)

        if v90 and not p42.Leave then
            local Kind = v90.Kind
            local Duration = v90.Duration

            if Kind == "Requiem" then
                local v92 = Smoothstep(v91 / 0.15) * (1 - Smoothstep((v91 - 0.8) / 0.2))

                t42.Jaw = 0.03 + 0.4 * v92
                t42.Eyes = 1.15 + 0.8 * v92
                t42.Windows = (1.1 + 0.5 * v92) * v88
                t42.HeadPitch = t2.Requiem.Pitch * v92
                t42.Lift = t2.Requiem.Lift * v92
                t42.HeadYaw = -0.15 * v92 * shoreSide(p42, v86)
                t42.Wave = 1 - 0.5 * v92
                t43.Breath = v91 > 0.15 and v91 < 0.78 and 1 or 0
                t43.Spirits = 0.35 + 0.5 * v92
            elseif Kind == "Spout" then
                local v93 = Smoothstep(v91 / 0.2) * (1 - Smoothstep((v91 - 0.6) / 0.4))

                t42.HeadPitch = 0.06 * v93
                t42.Bank = 0.04 * v93 * math.sin(p43 * 3)
                t42.Eyes = 1.15 + 0.4 * v93
            elseif Kind == "Roll" then
                local v96 = Smoothstep(v91 / 0.12) * (1 - Smoothstep((v91 - 0.88) / 0.12))

                t42.Bank = 0.2 * v96 * math.sin(v91 * 3.141592653589793 * 2)
                t42.Windows = (1.1 + 0.25 * v96) * v88
            elseif Kind == "Veil" then
                local v99 = Smoothstep((v91 - 0.04) / 0.14) * (1 - Smoothstep((v91 - 0.82) / 0.14))

                t42.Ghost = v99
                t42.Windows = (1.1 + 0.5 * v99) * v88
                t42.Eyes = 1.15 + 0.5 * v99
                t42.PitchFollow = 0.22
                t43.Shadow = Smoothstep((v91 - 0.18) / 0.1) * (1 - Smoothstep((v91 - 0.76) / 0.1))
                t43.DeepGlow = t43.Shadow
                t43.Spirits = 0.35 * (1 - v99)
            elseif Kind == "Spyhop" then
                local v101 = math.sin(3.141592653589793 * v91)
                local v102 = v101 * v101

                t42.HeadPitch = t2.Spyhop.Pitch * v102
                t42.PitchFollow = 0.12
                t42.Jaw = v102 * 0.22 + 0.03
                t42.Eyes = v102 * 0.7 + 1.15
                t42.Windows = (v102 * 0.3 + 1.1) * v88
                t42.Fin = v102 * 0.6 + 1
                t42.HeadYaw = v102 * -0.12 * shoreSide(p42, v86)
            end

            if Duration <= 0 then
                t42.Jaw = 0.03
            end
        end
    end

    local v103 = activeToll(p42, p43)
    local v104, v105

    if v103 and not p42.Leave then
        v104 = p43 - v103
        t44.Shown = Smoothstep((v104 + t4.Lead) / 0.5) * (1 - Smoothstep((v104 - t4.Hold) / t4.Fade))

        local v106 = v104 + t4.Period / 4

        t44.Angle = t4.Swing * math.sin(6.283185307179586 * v106 / t4.Period) * math.exp(-math.max(v104, 0) * t4.Decay) * Smoothstep((v104 + t4.Lead) / 0.6)
        v105 = if v104 >= 0 then math.exp(-v104 * 2.2) else 0

        local v111 = if v104 < 0 then 0 elseif v104 < 0.15 then Smoothstep(v104 / 0.15) else math.exp(-(v104 - 0.15) * 2.2)

        t44.Glow = v105 * 1.6 + 0.6
        t42.Windows = math.max(t42.Windows, v105 * 0.9 + 1.1)
        t42.Eyes = math.max(t42.Eyes, v105 * 0.8 + 1.15)
        t42.HeadPitch = (t42.HeadPitch or 0) + 0.035 * v111
        t42.Jaw = math.max(t42.Jaw, 0.03 + 0.12 * v111)
        t43.Spirits = math.max(t43.Spirits, v105 * 0.6 + 0.35)
    end

    local Leave = p42.Leave

    if Leave then
        local v117 = p43 - Leave.At

        t42.Windows = 0.15 + 0.95 * (1 - Smoothstep((v117 - t3.Dark[1]) / (t3.Dark[2] - t3.Dark[1])))
        t42.Eyes = 1.15 * (1 - Smoothstep((v117 - 2) / 3))
        t42.Lanterns = 1.1 * (1 - Smoothstep((v117 - 3) / 0.6))
        t42.PitchFollow = 0.1
        t42.HeadPitch = 0.04 * Smoothstep(v117 / 1.5)
        t42.Jaw = track({
            { 0, 0.03 },
            { 0.5, 0.2 },
            { 1.6, 0.04 }
        }, v117)
        t44.Shown = Smoothstep(v117 / 0.4) * (1 - Smoothstep((v117 - 2.4) / 0.8))
        t44.Angle = math.sin(6.283185307179586 * (v117 + 0.4) / 1.8) * 0.26 * math.exp(-v117 * 0.8)
        t44.Glow = 0.7
        t43.Spirits = 0.35 + 0.8 * Smoothstep(v117 / 1) * (1 - Smoothstep((v117 - 5) / 2))
        t43.Fog = 0.25
        t43.Lantern = 1 - Smoothstep((v117 - 3) / 0.6)
    end

    local v121 = p42.PointFn(v86)

    t43.Bubbles = not (v121.Y < WaterY - 8 and v121.Y > WaterY - 190) and 0 or 0.6
    t43.Wake = math.clamp(v87 / Path.CruiseSpeed, 0.4, 2) * (math.abs(v121.Y - WaterY) < 26 and 1 or 0)
    t43.Ghost = t42.Ghost

    local v125 = t6.Floor * Smoothstep((p43 - t6.From) / t6.Ramp) * Smoothstep((v121.Y - WaterY - t6.Above[1]) / (t6.Above[2] - t6.Above[1]))

    if Leave then
        v125 *= 1 - Smoothstep((p43 - Leave.At - t3.Dark[1]) / (t3.Dark[2] - t3.Dark[1]))
    end

    t43.Rim = math.max(t43.Rim or 0, t42.Ghost, v125)

    return t42, t43, v121, t44
end

function t1.Phases(p45, p46, p47) -- line: 559
    local v127 = p46.Beat or 0.4

    p45.SwimPhase = ((p45.SwimPhase or 0) + p47 * v127 * 3.141592653589793 * 2) % 6.283185307179586
    p45.FinPhase = ((p45.FinPhase or 0) + p47 * (v127 * 0.7 + 0.2) * 3.141592653589793 * 2) % 6.283185307179586
    p46.Phase = p45.SwimPhase
    p46.FinPhase = p45.FinPhase
end

local function crossing(p48, p49, p50, p51, p52, p53) -- line: 568
    -- upvalues: FX (copy)
    local v128 = p48.Crossings[p50]
    local WaterY = p48.WaterY

    if not v128 then
        p48.Crossings[p50] = {
            At = (-1e999),
            Y = p51.Y
        }

        return
    end

    local Y = v128.Y

    v128.Y = p51.Y

    if not ((Y - WaterY) * (p51.Y - WaterY) > 0 or p52 - v128.At < 0.8) then
        v128.At = p52

        local v130 = math.max(p48.LastDt or 0.016666666666666666, 0.001)
        local v133 = math.clamp(math.abs(p51.Y - Y) / v130 / 50, 0.4, 1.8)
        local v134 = Vector3.new(p51.X, WaterY, p51.Z)

        FX.Splash(p48, v134, v133)

        if not p53 then
            p49:Play(if v133 > 0.9 then "TravelSplash" else "WaterDrop", math.clamp(v133 * 0.4 + 0.4, 0.4, 1), v133 > 0.9 and 0.8 or 0.9, v134)
        end
    end
end

local function stepFlames(p54, p55, p56) -- line: 592
    -- upvalues: Rig (copy)
    local FlameLit = p54.FlameLit
    local t45 = {}

    for i = 1, 6 do
        local v137 = Rig.WorldPoint(p54, "Spire" .. i)
        local v138 = if not (v137 and v137.Y > p54.WaterY + 1.5) then 0 else p56
        local v139 = FlameLit[i] or 0
        local v140 = if v139 < v138 then 2.5 else 6
        local v143 = v139 + (v138 - v139) * (1 - math.exp(-v140 * p55))

        FlameLit[i] = v143
        t45[i] = v143
    end

    return t45
end

function t1.Step(p57, p58, p59, p60) -- line: 607
    -- upvalues: Rig (copy), FX (copy), t1 (copy), t3 (copy), t5 (copy), track (copy), crossing (copy), stepFlames (copy)
    p57.LastDt = p60

    if p57.LeaveAt and not p57.Leave and p57.LeaveAt <= p59 then
        t1.Leave(p57, p58, p57.LeaveAt)
    end

    if p57.Lift and p57.Lift < 0 then
        p57.Lift = math.min(0, p57.Lift + p57.LiftRate * p60)
    end

    local v145, v146, v147, v148 = t1.PoseAt(p57, p59, p60)

    t1.Phases(p57, v145, p60)
    Rig.Pose(p57, v145)
    p57.Neck = v147
    p57.Head = p57.Root and p57.Root * (p57.Rig.Points.Mouth or Vector3.new(0, 0, 0)) or v147
    v146.Flames = stepFlames(p57, p60, if p57.Leave then 1 - math.clamp((p59 - p57.Leave.At - 5) / 1.5, 0, 1) else 1)
    FX.Step(p57, v146, (Vector3.new(v147.X, p57.WaterY + 0.5, v147.Z)))
    FX.PoseBell(p57, v148.Shown, v148.Angle, v148.Glow)
    p58:Grade(p57, if p59 < t5.End + 2 then track(t5.Grade, p59) else 0.55)

    local v152 = p59 < 16

    crossing(p57, p58, "Head", v147, p59, v152)

    if p57.TailRoot then
        crossing(p57, p58, "Tail", p57.TailRoot * (p57.Rig.Joints[5] * (p57.ModelScale or 1)), p59, v152)
    end

    while p57.Cues[1] and p57.Cues[1].At <= p59 do
        local v153 = table.remove(p57.Cues, 1)

        if v153.Keep or v153.At >= p59 - 1.2 then
            v153.Fn()
        end
    end

    local Leave = p57.Leave

    return Leave and p59 - Leave.At >= t3.Done
end

function t1.Leave(p61, p62, p63) -- line: 649
    -- upvalues: Path (copy)
    if p61.Leave then
        return
    end

    p61.Leave = {
        At = p63,
        Arc = Path.ArcAt(p61.Path, p63)
    }

    for i = #p61.Cues, 1, -1 do
        if p63 < p61.Cues[i].At then
            table.remove(p61.Cues, i)
        end
    end

    p62:Bed(p61, false)
    p62:Play("WraithToll", 0.7, 0.78, p61.Head, 6)
    p62:Play("WraithPresence", 0.6, 0.85, p61.Head, 7)
    task.delay(4, function() -- line: 662
        -- upvalues: p61 (copy), p62 (copy)
        if p61.Leave and p61.Model.Parent then
            p62:Play("WraithMoan", 0.5, 0.48, p61.Head, 5)
        end
    end)
end

function t1.Rise(p64, p65, p66) -- line: 670
    -- upvalues: Rig (copy)
    p64.Lift = -p65
    p64.LiftRate = p65 / p66
    p64.Sim = Rig.NewSim()
    p64.Crossings = {}
end

t1.LeaveSpec = t3
t1.BellSpec = t4

return t1
