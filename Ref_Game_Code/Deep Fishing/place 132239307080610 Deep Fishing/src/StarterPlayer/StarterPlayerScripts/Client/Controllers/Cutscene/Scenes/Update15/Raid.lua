-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local v1 = Color3.fromRGB(214, 240, 248)
local v2 = Color3.fromRGB(90, 220, 255)
local v3 = Color3.fromRGB(220, 250, 255)
local t1 = {
    Color3.fromRGB(255, 170, 70),
    Color3.fromRGB(120, 220, 255),
    Color3.fromRGB(255, 110, 150),
    Color3.fromRGB(170, 255, 130)
}
local t2 = {
    ClockTime = 17.4,
    Brightness = 1.3,
    OutdoorAmbient = Color3.fromRGB(96, 110, 140)
}
local t3 = {
    Density = 0.28,
    Offset = 0.1,
    Haze = 2,
    Glare = 0,
    Color = Color3.fromRGB(120, 150, 180),
    Decay = Color3.fromRGB(50, 70, 110)
}
local t4 = {
    Saturation = -0.04,
    Contrast = 0.18,
    Brightness = -0.04,
    TintColor = Color3.fromRGB(214, 232, 255)
}
local t5 = {
    ClockTime = 14,
    Brightness = 2.4
}
local t6 = {
    Density = 0.24,
    Offset = 0.1,
    Haze = 1.2,
    Glare = 0,
    Color = Color3.fromRGB(226, 210, 190),
    Decay = Color3.fromRGB(150, 120, 100)
}
local t7 = {
    Saturation = 0.12,
    Contrast = 0.1,
    Brightness = 0.02,
    TintColor = Color3.fromRGB(255, 248, 236)
}

return function(p1) -- line: 30
    -- upvalues: v1 (copy), v2 (copy), v3 (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), t7 (copy)
    local D, B, Kit, Fx = p1.D, p1.B, p1.Kit, p1.Fx
    local Poses, Set = p1.Poses, p1.Set
    local Raid = B.Raid
    local W = p1.W
    local OFF_W2 = Set.Places.OFF_W2

    local function P(p2, p3, p4) -- line: 35
        -- upvalues: OFF_W2 (copy)
        return Vector3.new(p2, p3, p4) + OFF_W2
    end

    local function at(p5, p6, p7) -- line: 38
        -- upvalues: p1 (copy), Raid (copy)
        p1.At(Raid + p5, p6, p7)
    end

    local function shot(p8, p9) -- line: 41
        -- upvalues: p1 (copy), Raid (copy)
        p1.Shot(Raid + p8, p9)
    end

    local Captain = p1.Cast.Captain
    local t8 = {
        JoJo = p1.Cast.JoJo,
        kkahtie = p1.Cast.kkahtie,
        mitex = p1.Cast.mitex
    }
    local PierSpots = p1.Places and p1.Places.PierSpots or {
        JoJo = Vector3.new(-1349.6, 17.6, 56) + OFF_W2,
        kkahtie = Vector3.new(-1342.6, 17.6, 56) + OFF_W2,
        mitex = Vector3.new(-1348.6, 17.6, 61.5) + OFF_W2,
        Captain = Vector3.new(-1346.1, 17.6, 54.8) + OFF_W2
    }
    local v4 = Vector3.new(-1346.1, 17.6, 53) + OFF_W2
    local v5 = Vector3.new(-1346.1, W, -262) + OFF_W2
    local v6 = Vector3.new(-1346.1, W, -120) + OFF_W2
    local clone, v7
    local v8 = false

    if Set.BossPrefab then
        local function result() -- line: 60
            -- upvalues: Set (copy), clone (ref), v7 (ref), v8 (ref)
            local Rig = require(game:GetService("Players").LocalPlayer.PlayerScripts.Client.Controllers.Map.RaidEvent.Rig)

            clone = Set.BossPrefab:Clone()

            for _, descendant in ipairs(clone:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = true
                    descendant.CanCollide = false
                    descendant.CanQuery = false
                    descendant.CanTouch = false
                elseif descendant:IsA("LuaSourceContainer") then
                    descendant:Destroy()
                elseif descendant:IsA("Sound") then
                    descendant:Destroy()
                elseif descendant:IsA("ProximityPrompt") then
                    descendant:Destroy()
                elseif descendant:IsA("BillboardGui") then
                    descendant:Destroy()
                end
            end

            v7 = Rig.new(clone)
            v8 = true
        end

        local ok

        ok, result = pcall(result)

        if not ok then
            warn("[Cutscene] Update15 raid rig: " .. tostring(result))
        end
    else
        warn("[Cutscene] Update15: raid boss prefab missing")
    end

    if clone then
        D:Track(clone)
    end

    local t9 = {
        Lift = -150,
        Rear = 0,
        Jaw = 0,
        Swim = 0.4,
        Spin = 0,
        Shake = 0,
        Yaw = 0,
        Bend = 0,
        Stroke = 1,
        Turn = 0,
        Forward = 0
    }
    local t10 = {
        Jaw = 0,
        Yaw = 0,
        Pitch = 0,
        Rear = 0,
        Spin = 0,
        Swim = 1,
        TailLift = -22
    }
    local lookAt = CFrame.lookAt
    local v9 = v5 + Vector3.new(-0, -150, -0, -0)
    local X = v4.X
    local v10 = v5.Y + -150
    local v11 = lookAt(v9, (Vector3.new(X, v10, v4.Z)))

    local function mouth() -- line: 89
        -- upvalues: v7 (ref), v8 (ref), v11 (ref)
        if not v7 or not v8 then
            return v11 * Vector3.new(0, -43, -151)
        end

        local Mouth = v7.Mouth
        local v12 = v7
        local v13 = v11
        local ok, result = pcall(Mouth, v12, v13)

        if ok and typeof(result) == "Vector3" then
            return result
        end

        return v11 * Vector3.new(0, -43, -151)
    end

    local function stepBoss(p10, p11) -- line: 98
        -- upvalues: v4 (copy), v5 (copy), clone (ref), v7 (ref), v8 (ref), t9 (copy), t10 (copy), v11 (ref)
        if not (clone and clone.Parent) then
            return
        end

        local v14 = v5 + Vector3.new(0, 1, 0) * t9.Lift + Vector3.new(0, 0, 1) * t9.Forward

        v11 = CFrame.lookAt(v14, (Vector3.new(v4.X, v14.Y, v4.Z))) * CFrame.Angles(0, math.rad(t9.Turn), 0)

        local Jaw, Rear, Spin, Swim = t9.Jaw, t9.Rear, t9.Spin, t9.Swim
        local Shake, Yaw, Bend, Stroke = t9.Shake, t9.Yaw, t9.Bend, t9.Stroke

        t10.Jaw = Jaw
        t10.Rear = Rear
        t10.Spin = Spin
        t10.Swim = Swim
        t10.Shake = Shake
        t10.Yaw = Yaw
        t10.Bend = Bend
        t10.Stroke = Stroke

        if v7 and v8 then
            local Step = v7.Step
            local v16 = v7
            local v17 = v11
            local ok, result = pcall(Step, v16, p10, v17, p11, t10)

            if not ok then
                v8 = false
                warn("[Cutscene] Update15 raid step: " .. tostring(result))
            end
        end

        if v8 then
            return
        end

        local clone2 = clone

        clone2:PivotTo(v11)
    end

    local function spray(p12, p13, p14, p15) -- line: 117
        -- upvalues: D (copy), Fx (copy), W (copy), v1 (copy)
        for i = 1, p15 do
            local v19 = i / p15 * 3.141592653589793 * 2 + math.random()
            local v22 = Vector3.new(math.cos(v19), 0, (math.sin(v19))) * p13 * (0.3 + math.random() * 0.7)

            Fx.Splash(D, Vector3.new(p12.X, W, p12.Z) + v22, p14 * (0.7 + math.random() * 0.6), v1)
        end

        Fx.Mist(D, Vector3.new(p12.X, W + p14 * 2, p12.Z), p14 * 1.6, v1, 26)
        Fx.Ripple(D, Vector3.new(p12.X, W + 0.1, p12.Z), p13 * 3.2, 2.2, nil, 3, 0.25)
    end

    local function everyone(p16) -- line: 127
        -- upvalues: Captain (copy), t8 (copy)
        for v25, v26 in pairs(t8) do
            if v26 then
                p16(v25, v26)
            end
        end

        if Captain then
            p16("Captain", Captain)
        end
    end

    local Every = function() -- line: 138
        -- upvalues: D (copy), Raid (copy), clone (ref), stepBoss (copy)
        if clone then
            clone.Parent = D.Folder
            stepBoss(0, Raid)
        end

        D:SetTimeScale(1)
    end

    p1.At(Raid + 0, Every, true)

    Every = function() -- line: 145
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), v6 (copy), spray (copy), everyone (copy), t2 (copy), t3 (copy), t4 (copy)
        p1.PlayMusic("U15MusicRaid", p1.Music, 0, 0.5)
        p1.Sfx("U9RumbleBuild", 0.8, 0.9)
        p1.Sfx("U9WaterSurge", 0.9, 0.7)
        p1.Bed("Wind", 0.4, 1)
        p1.Bed("U9WaterPour", 0.6, 1)
        D:Sky(t2)
        D:Atmosphere(t3, 1.4)
        p1.Grade(t4, 1.4)

        local DeepShadow = D.Folder:FindFirstChild("DeepShadow")

        if DeepShadow and DeepShadow:IsA("BasePart") then
            Fx.Tween(DeepShadow, 0.8, {
                Transparency = 1
            })
        end

        spray(v6 + Vector3.new(-0, -0, -30, -0), 60, 5, 6)
        everyone(function(_, p18) -- line: 159
            -- upvalues: Poses (copy), v6 (copy)
            p18:Look(v6 + Vector3.new(0, 90, 0))
            p18:Key(Poses.LookUp, 0.6, {
                Zeta = 0.8
            })
        end)
    end

    p1.At(Raid + 0, Every, nil)
    p1.Every(function(p19, _, p21) -- line: 164
        -- upvalues: D (copy), Kit (copy), Raid (copy), clone (ref), t9 (copy), stepBoss (copy)
        local v27 = p19 - Raid

        if not (v27 < 0) and clone and clone.Parent then
            local v28 = Kit.ease((v27 - 0.3) / 2.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            local v29 = Kit.ease((v27 - 11.1) / 2.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

            t9.Lift = -150 + 196 * v28 - 210 * v29

            local v30 = Kit.smooth((v27 - 2.7) / 0.35) * (1 - Kit.smooth((v27 - 2.7 - 1.6) / 0.6))
            local v31 = Kit.smooth((v27 - 7.2 - 0.2) / 0.4) * (1 - Kit.smooth((v27 - 8.9 + 0.5) / 0.4))
            local v32 = Kit.smooth((v27 - 8.9) / 1.299999999999999)
            local v33 = Kit.smooth((v27 - 10.2) / 0.12)
            local v34 = Kit.smooth((v27 - 11.1 + 0.2) / 0.5)

            t9.Jaw = math.max(26 * v30, 14 * v31, 30 * v32 * (1 - v34))
            t9.Rear = math.sin(3.141592653589793 * math.clamp((v27 - 0.3) / 3.4, 0, 1)) * 16 + 10 * v28 + 8 * v30 + 8 * v32 * (1 - v33) - 5 * v33 * (1 - v34) - 26 * v29
            t9.Spin = 80 + 620 * v32 * (1 - v34)
            t9.Shake = 2.4 * v32 * (1 - v34)
            t9.Swim = 0.5 + 0.5 * Kit.smooth((v27 - 5.5 + 0.5) / 1) - 0.3 * v32 * (1 - v34)
            t9.Stroke = 1 + 0.4 * v29
            t9.Turn = 0
            t9.Bend = 6 * v29
            t9.Forward = 0
            stepBoss(p21, p19)

            if v27 > 0.4 and v27 < 3.2 then
                D:Shake(math.sin(3.141592653589793 * math.clamp((v27 - 0.4) / 2.8, 0, 1)) * 0.012 + 0.006, 5)
            end
        end
    end)

    Every = function() -- line: 191
        -- upvalues: p1 (copy), Poses (copy), v7 (ref), v8 (ref), v11 (ref), spray (copy), everyone (copy)
        p1.Sfx("U15WhaleRise", 1, 1)
        p1.Sfx("SeaSplash", 1, 0.6)
        p1.Sfx("KrakenRumble", 0.7, 0.9)

        local result
        local v42 = false

        if v7 and v8 then
            local Mouth = v7.Mouth
            local v43 = v7
            local v44 = v11
            local ok

            ok, result = pcall(Mouth, v43, v44)

            if ok then
                v42 = typeof(result) == "Vector3"
            end
        end

        if not v42 then
            result = v11 * Vector3.new(0, -43, -151)
        end

        spray(result, 90, 9, 9)
        p1.Rumble(Enum.HapticEffectType.GameplayExplosion)
        everyone(function(_, p23) -- line: 197
            -- upvalues: Poses (copy)
            p23:Key(Poses.Recoil, 0.45, {
                Zeta = 0.55
            })
        end)
    end

    p1.At(Raid + 1.1, Every, nil)

    Every = function() -- line: 201
        -- upvalues: p1 (copy), v7 (ref), v8 (ref), v11 (ref), spray (copy)
        local result
        local v45 = false

        if v7 and v8 then
            local Mouth = v7.Mouth
            local v46 = v7
            local v47 = v11
            local ok

            ok, result = pcall(Mouth, v46, v47)

            if ok then
                v45 = typeof(result) == "Vector3"
            end
        end

        if not v45 then
            result = v11 * Vector3.new(0, -43, -151)
        end

        spray(result + Vector3.new(-0, -0, -60, -0), 110, 8, 8)
        p1.Sfx("SeaSplash", 0.8, 0.8)
    end

    p1.At(Raid + 1.8, Every, nil)

    Every = function(p24) -- line: 205
        -- upvalues: Kit (copy), OFF_W2 (copy), v6 (copy)
        local v48 = Kit.glide(p24, 3.2)
        local v49 = v6 + Vector3.new(0, 1, 0) * (10 + 105 * Kit.smooth((p24 - 0.5) / 2.2)) + Vector3.new(-0, -0, -40, -0)

        return Kit.look(Vector3.new(-1341.5 - 1.5 * v48, 19.4 + 0.3 * v48, 70 - 2 * v48) + OFF_W2, v49) * Kit.handheld(p24, 1.2), 62
    end

    p1.Shot(Raid + 0, Every)

    Every = function() -- line: 211
        -- upvalues: p1 (copy), D (copy)
        p1.Sfx("U15WhaleRise", 0.9, 0.8, 1.2)
        p1.Sfx("U10GenThunder", 0.7, 0.8)
        D:Shake(0.02, 2.5)
        p1.Punch(0.08, 6, 0.5)
        p1.Rumble(Enum.HapticEffectType.GameplayExplosion)
    end

    p1.At(Raid + 2.7, Every, nil)

    local v53

    local function v54() -- line: 219
        -- upvalues: p1 (copy), v53 (ref), v2 (copy)
        v53 = p1.Title("RIPTIDE SOVEREIGN", "NEW RAID BOSS", v2)
        p1.Sfx("U11GenSlowBoom", 0.7, 1)
    end

    p1.At(Raid + 3.2, v54, nil)

    v54 = function(p25) -- line: 223
        -- upvalues: Kit (copy), OFF_W2 (copy), v7 (ref), v8 (ref), v11 (ref)
        local v55 = Kit.glide(p25, 2.3)
        local result
        local v56 = false

        if v7 and v8 then
            local Mouth = v7.Mouth
            local v57 = v7
            local v58 = v11
            local ok

            ok, result = pcall(Mouth, v57, v58)

            if ok then
                v56 = typeof(result) == "Vector3"
            end
        end

        if not v56 then
            result = v11 * Vector3.new(0, -43, -151)
        end

        local v59 = result + Vector3.new(0, 30, 0)

        return Kit.look(Vector3.new(-1262 - 8 * v55, 17.2 + 0.6 * v55, 38) + OFF_W2, v59) * Kit.handheld(p25, 0.8), 58 - 3 * v55
    end

    p1.Shot(Raid + 3.2, v54)

    v54 = function() -- line: 229
        -- upvalues: v53 (ref)
        if v53 then
            v53(0.3)
        end
    end

    p1.At(Raid + 5.2, v54, nil)
    p1.Whip(Raid + 5.5, 1, 50)

    v54 = function() -- line: 235
        -- upvalues: p1 (copy), v11 (ref), spray (copy)
        p1.Sfx("U11GenBigWhoosh", 0.6, 0.8)
        p1.Sfx("U9WaterSurge", 0.7, 0.9)
        spray(v11.Position, 120, 7, 7)
    end

    p1.At(Raid + 5.5, v54, nil)

    v54 = function(p26) -- line: 240
        -- upvalues: Kit (copy), W (copy), v5 (copy)
        local v62 = Kit.glide(p26, 1.7000000000000002)
        local v65 = Vector3.new(v5.X, W + 55, v5.Z + 30)

        return Kit.look(v65 + Vector3.new(430 - 40 * v62, 30 + 20 * v62, 150 - 30 * v62), v65), 46
    end

    p1.Shot(Raid + 5.5, v54)

    local n1 = 0

    local function throwFish(p27, p28) -- line: 247
        -- upvalues: p1 (copy), D (copy), Kit (copy), Fx (copy), v7 (ref), v8 (ref), v11 (ref), n1 (ref), t1 (copy)
        n1 += 1

        local v70 = n1
        local v69 = t1[v70 % #t1 + 1]
        local v71 = Fx.Part(D.Folder, {
            Name = "FeedFish",
            Size = Vector3.new(13, 7, 7),
            Transparency = 1,
            Shape = Enum.PartType.Ball,
            Color = v69,
            Material = Enum.Material.SmoothPlastic,
            CFrame = CFrame.new(p27)
        })
        local SpecialMesh = Instance.new("SpecialMesh")

        SpecialMesh.MeshType = Enum.MeshType.Sphere
        SpecialMesh.Parent = v71

        local v72 = Fx.Glow(D, v71, v69, 14, 8)
        local v73 = p1.Clock.T + p28
        local v74

        v74 = p1.Every(function(p29) -- line: 258
            -- upvalues: p27 (copy), v71 (copy), v72 (copy), v73 (copy), v74 (ref), Kit (copy), v7 (ref), v8 (ref), v11 (ref)
            local v75 = (p29 - v73) / 1.15

            if not (v75 < 0) then
                if v75 >= 1 then
                    v74()
                    v72.Enabled = false
                    v71:Destroy()
                else
                    v71.Transparency = 0

                    local result
                    local v76 = false

                    if v7 and v8 then
                        local Mouth = v7.Mouth
                        local v77 = v7
                        local v78 = v11
                        local ok

                        ok, result = pcall(Mouth, v77, v78)

                        if ok then
                            v76 = typeof(result) == "Vector3"
                        end
                    end

                    if not v76 then
                        result = v11 * Vector3.new(0, -43, -151)
                    end

                    local v79 = p27:Lerp(result, v75) + Vector3.new(0, 1, 0) * Kit.arc(v75) * 30

                    v71.Size = (Vector3.new(1.4, 1.8, 3.4)):Lerp(Vector3.new(5, 6.5, 12), v75)
                    v71.CFrame = CFrame.lookAt(v79, v79 + (result - p27)) * CFrame.Angles(0, 0, v75 * 9)
                end
            end
        end)
    end

    local t11 = {
        "JoJo",
        "kkahtie",
        "mitex",
        "JoJo",
        "mitex",
        "kkahtie"
    }

    for v80, v81 in ipairs(t11) do
        local v82 = 7.3 + (v80 - 1) * 0.22

        local function Every() -- line: 278
            -- upvalues: p1 (copy), Poses (copy), t8 (copy), throwFish (copy), v80 (copy), v81 (copy)
            local v83 = t8[v81]

            if v83 then
                v83:Key(Poses.Feed, 0.16, {
                    Zeta = 0.5
                })
                p1.Sfx("WindWoosh", 0.3, 1.3 + v80 * 0.05)
                throwFish(v83:HeadTop() + Vector3.new(0, 1.5, 0), 0.1)
                task.delay(0.35, function() -- line: 286
                    -- upvalues: v83 (copy), p1 (copy), Poses (copy)
                    if not p1.Skipped() then
                        v83:Key(Poses.RodReady, 0.4)
                    end
                end)
            end
        end

        p1.At(Raid + v82, Every, nil)
    end

    local function v84() -- line: 293
        -- upvalues: p1 (copy), Poses (copy), Captain (copy)
        if Captain then
            Captain:Key(Poses.Halt, 0.4, {
                Zeta = 0.6
            })
        end

        p1.MusicTo(p1.Music * 0.8, 0.3)
    end

    p1.At(Raid + 7.2, v84, nil)

    v84 = function() -- line: 299
        -- upvalues: p1 (copy)
        p1.Sfx("U9Plop", 0.7, 0.7)
        p1.Sfx("CatchLegendary", 0.4, 1)
    end

    p1.At(Raid + 8.5, v84, nil)

    v84 = function(p30) -- line: 303
        -- upvalues: Kit (copy), OFF_W2 (copy), PierSpots (copy), v7 (ref), v8 (ref), v11 (ref)
        local v85 = Kit.glide(p30, 1.7000000000000002)
        local look = Kit.look
        local v89 = Vector3.new(-1354.5 + 1.5 * v85, 23.6 + 0.6 * v85, 67 - 1.5 * v85) + OFF_W2
        local result
        local v90 = false

        if v7 and v8 then
            local Mouth = v7.Mouth
            local v91 = v7
            local v92 = v11
            local ok

            ok, result = pcall(Mouth, v91, v92)

            if ok then
                v90 = typeof(result) == "Vector3"
            end
        end

        if not v90 then
            result = v11 * Vector3.new(0, -43, -151)
        end

        return look(v89, result:Lerp(PierSpots.Captain, 0.3) + Vector3.new(0, 22, 0)) * Kit.handheld(p30, 0.8), 56
    end

    p1.Shot(Raid + 7.2, v84)

    local v93 = Fx.Part(D.Folder, {
        Name = "TideCore",
        Size = Vector3.new(1, 1, 1),
        Transparency = 1,
        Shape = Enum.PartType.Ball,
        Color = v3,
        Material = Enum.Material.Neon,
        CFrame = CFrame.new(v5)
    })
    local v94 = Fx.Light(v93, v2, 260, 0)
    local v95 = Fx.Part(D.Folder, {
        Name = "TideSurge",
        Size = Vector3.new(1, 1, 1),
        Transparency = 1,
        Shape = Enum.PartType.Cylinder,
        Color = v2,
        Material = Enum.Material.Neon,
        CFrame = CFrame.new(v5)
    })
    local v96 = Fx.Part(D.Folder, {
        Name = "TideSurgeCore",
        Size = Vector3.new(1, 1, 1),
        Transparency = 1,
        Shape = Enum.PartType.Cylinder,
        Color = v3,
        Material = Enum.Material.Neon,
        CFrame = CFrame.new(v5)
    })
    local n2 = 0
    local n3 = 0
    local v97 = Vector3.new(-1326, 150, 320) + OFF_W2

    p1.Every(function(p31) -- line: 315
        -- upvalues: Raid (copy), v7 (ref), v8 (ref), v11 (ref), v93 (copy), v95 (copy), v96 (copy), n2 (ref), n3 (ref), v97 (copy)
        local v98 = p31 - Raid

        if v98 < 8.8 or v98 > 11.9 then
            return
        end

        local result

        if v7 and v8 then
            local Mouth = v7.Mouth
            local v99 = v7
            local v100 = v11
            local ok

            ok, result = pcall(Mouth, v99, v100)

            if not ok or typeof(result) ~= "Vector3" then
                result = v11 * Vector3.new(0, -43, -151)
            end
        else
            result = v11 * Vector3.new(0, -43, -151)
        end

        v93.CFrame = CFrame.new(result)

        local v104 = n3

        v93.Size = Vector3.new(1, 1, 1) * math.max(v104 * (math.sin(p31 * 40) * 0.08 + 1), 0.1)
        v93.Transparency = n3 > 0.5 and 0.1 or 1

        if not (n2 > 0.1) then
            v95.Transparency = 1
            v96.Transparency = 1

            return
        end

        local Magnitude = (v97 - result).Magnitude
        local v107 = CFrame.lookAt(result:Lerp(v97, 0.5), v97) * CFrame.Angles(0, 1.5707963267948966, 0)
        local v109 = math.sin(p31 * 55) * 0.06 + 1

        v95.Size = Vector3.new(Magnitude, n2 * v109, n2 * v109)
        v95.CFrame = v107
        v95.Transparency = 0.35
        v96.Size = Vector3.new(Magnitude, n2 * 0.5, n2 * 0.5)
        v96.CFrame = v107
        v96.Transparency = 0
    end)

    local function tweenNumber(p32, p33, p34, p35, p36) -- line: 339
        -- upvalues: p1 (copy), Kit (copy)
        local T = p1.Clock.T
        local v114

        v114 = p1.Every(function(p37) -- line: 342
            -- upvalues: p32 (copy), p33 (copy), p34 (copy), p35 (copy), p36 (copy), T (copy), v114 (ref), Kit (copy)
            local v116 = math.clamp((p37 - T) / p32, 0, 1)

            p35(p33 + (p34 - p33) * Kit.ease(v116, p36 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out))

            if v116 >= 1 then
                v114()
            end
        end)
    end

    local function v118() -- line: 350
        -- upvalues: p1 (copy), Kit (copy), Fx (copy), Poses (copy), everyone (copy), v94 (copy), n3 (ref)
        p1.MusicTo(p1.Music * 0.5, 0.4)
        p1.Sfx("TravelRiser", 0.8, 1.1)
        p1.Sfx("U15OrbCharge", 0.7, 0.8)
        Fx.Tween(v94, 1.299999999999999, {
            Brightness = 6
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

        local function v119(p38) -- line: 355
            -- upvalues: n3 (ref)
            n3 = p38
        end

        local Sine = Enum.EasingStyle.Sine
        local T = p1.Clock.T
        local v120
        local n4 = 1.299999999999999
        local n5 = 0
        local n6 = 34

        v120 = p1.Every(function(p39) -- line: 342
            -- upvalues: v119 (copy), Sine (copy), T (copy), v120 (ref), n4 (copy), n5 (copy), n6 (copy), Kit (copy)
            local v122 = math.clamp((p39 - T) / n4, 0, 1)

            v119(n5 + (n6 - n5) * Kit.ease(v122, Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out))

            if v122 >= 1 then
                v120()
            end
        end)
        everyone(function(_, p41) -- line: 358
            -- upvalues: Poses (copy)
            p41:Key(Poses.Recoil, 0.6, {
                Zeta = 0.7
            })
        end)
    end

    p1.At(Raid + 8.9, v118, nil)

    v118 = function(p42) -- line: 362
        -- upvalues: Kit (copy), v7 (ref), v8 (ref), v11 (ref)
        local v124 = Kit.ease(p42 / 1.299999999999999, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        local result
        local v125 = false

        if v7 and v8 then
            local Mouth = v7.Mouth
            local v126 = v7
            local v127 = v11
            local ok

            ok, result = pcall(Mouth, v126, v127)

            if ok then
                v125 = typeof(result) == "Vector3"
            end
        end

        if not v125 then
            result = v11 * Vector3.new(0, -43, -151)
        end

        return Kit.look(result + Vector3.new(70 - 20 * v124, -14 + 4 * v124, 190 - 60 * v124), result + Vector3.new(0, 6, 0)) * Kit.handheld(p42, 0.8 + 0.8 * v124), 44 - 6 * v124
    end

    p1.Shot(Raid + 8.9, v118)
    p1.Flash(Raid + 10.2, v3, 0.06, 0.3)

    v118 = function() -- line: 369
        -- upvalues: p1 (copy), D (copy), Kit (copy), Fx (copy), Poses (copy), v4 (copy), everyone (copy), n2 (ref), v1 (copy)
        p1.Sfx("U10GenThunder", 0.9, 1.1)
        p1.Sfx("U11GenBigWhoosh", 0.9, 0.7)
        p1.Sfx("U9WaterSurge", 1, 1.2)
        p1.Bed("U9WaterPour", 0.8, 0.2)
        D:Shake(0.02, 1.6)
        p1.Rumble(Enum.HapticEffectType.GameplayExplosion)

        local function v131(p43) -- line: 376
            -- upvalues: n2 (ref)
            n2 = p43
        end

        local T = p1.Clock.T
        local v132
        local n7 = 0.12
        local n8 = 0
        local n9 = 24
        local v133

        v132 = p1.Every(function(p44) -- line: 342
            -- upvalues: v131 (copy), T (copy), v132 (ref), n7 (copy), n8 (copy), n9 (copy), v133 (copy), Kit (copy)
            local v135 = math.clamp((p44 - T) / n7, 0, 1)

            v131(n8 + (n9 - n8) * Kit.ease(v135, v133 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out))

            if v135 >= 1 then
                v132()
            end
        end)
        everyone(function(_, p46) -- line: 379
            -- upvalues: Poses (copy)
            p46:Look(nil)
            p46:Key(Poses.Brace, 0.14, {
                Zeta = 0.5
            })
        end)

        for i = 1, 5 do
            task.delay(i * 0.12, function() -- line: 384
                -- upvalues: p1 (copy), D (copy), Fx (copy), v4 (copy), v1 (copy)
                if p1.Skipped() then
                    return
                end

                local v138 = v4 + Vector3.new(math.random(-6, 6), 2, math.random(0, 14))

                Fx.Mist(D, v138, 2.6, v1, 14)
                Fx.Splash(D, v138 - Vector3.new(0, 2, 0), 2.2, v1)
            end)
        end
    end

    p1.At(Raid + 10.2, v118, nil)

    v118 = function() -- line: 394
        -- upvalues: p1 (copy)
        p1.Sfx("U15Drench", 0.9, 1)
    end

    p1.At(Raid + 10.45, v118, nil)

    v118 = function() -- line: 397
        -- upvalues: p1 (copy), Kit (copy), Fx (copy), v94 (copy), n2 (ref), n3 (ref)
        local function v139(p47) -- line: 398
            -- upvalues: n2 (ref)
            n2 = p47
        end

        local T = p1.Clock.T
        local v140
        local n10 = 0.25
        local n11 = 24
        local n12 = 0
        local v141

        v140 = p1.Every(function(p48) -- line: 342
            -- upvalues: v139 (copy), T (copy), v140 (ref), n10 (copy), n11 (copy), n12 (copy), v141 (copy), Kit (copy)
            local v143 = math.clamp((p48 - T) / n10, 0, 1)

            v139(n11 + (n12 - n11) * Kit.ease(v143, v141 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out))

            if v143 >= 1 then
                v140()
            end
        end)

        local function v145(p49) -- line: 401
            -- upvalues: n3 (ref)
            n3 = p49
        end

        local T2 = p1.Clock.T
        local v146
        local n13 = 0.3
        local n14 = 34
        local n15 = 0
        local v147

        v146 = p1.Every(function(p50) -- line: 342
            -- upvalues: v145 (copy), T2 (copy), v146 (ref), n13 (copy), n14 (copy), n15 (copy), v147 (copy), Kit (copy)
            local v149 = math.clamp((p50 - T2) / n13, 0, 1)

            v145(n14 + (n15 - n14) * Kit.ease(v149, v147 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out))

            if v149 >= 1 then
                v146()
            end
        end)
        Fx.Tween(v94, 0.3, {
            Brightness = 0
        })
    end

    p1.At(Raid + 10.85, v118, nil)

    v118 = function(p51) -- line: 406
        -- upvalues: Kit (copy), OFF_W2 (copy)
        local v151 = Kit.glide(p51, 0.9000000000000004)

        return Kit.look(Vector3.new(-1322 + 2 * v151, 20.4, 79 - 2 * v151) + OFF_W2, Vector3.new(-1346, 30 + 4 * v151, 34) + OFF_W2) * Kit.handheld(p51, 2), 64
    end

    p1.Shot(Raid + 10.2, v118)

    v118 = function() -- line: 411
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), v11 (ref), spray (copy), everyone (copy), v1 (copy), t5 (copy), t6 (copy), t7 (copy)
        p1.MusicTo(p1.Music * 0.35, 1)
        p1.Sfx("U9BubbleRush", 0.8, 0.8)
        p1.Sfx("SeaSplash", 0.9, 0.6)
        p1.Sfx("U15WhaleRise", 0.5, 0.7, 2)
        p1.Unbed("Wind", 1.2)
        spray(v11.Position + Vector3.new(0, 0, 80), 110, 8, 8)
        D:Sky(t5)
        D:Atmosphere(t6, 1.6)
        p1.Grade(t7, 1.6)
        everyone(function(_, p53) -- line: 421
            -- upvalues: D (copy), Fx (copy), Poses (copy), v1 (copy)
            p53:Key(Poses.Drenched, 0.6, {
                Zeta = 0.8
            })

            local v156 = Fx.Pour(D, p53.Head, 0.3, 18, v1)

            task.delay(2.4, function() -- line: 424
                -- upvalues: v156 (copy)
                v156.Rate = 0
            end)
        end)
    end

    p1.At(Raid + 11.1, v118, nil)

    v118 = function(p54) -- line: 429
        -- upvalues: Kit (copy), OFF_W2 (copy), v6 (copy)
        local v157 = Kit.glide(p54, 0.8000000000000007)

        return Kit.look(Vector3.new(-1340.5, 20 + 0.4 * v157, 71) + OFF_W2, v6 + Vector3.new(0, 1, 0) * (60 - 40 * v157)) * Kit.handheld(p54, 0.8), 60
    end

    p1.Shot(Raid + 11.1, v118)

    v118 = function() -- line: 434
        -- upvalues: p1 (copy), D (copy), Fx (copy), Captain (copy), t8 (copy), v6 (copy)
        p1.Unbed("U9WaterPour", 0.8)
        p1.Bed("U15PierSwell", 0.25, 1)
        Fx.Ripple(D, v6, 240, 3, nil, 4, 0.4)

        for _, v159 in pairs(t8) do
            if v159 and Captain then
                v159:Look(Captain.Head)
            end
        end

        if Captain then
            Captain:Look(nil)
        end
    end

    p1.At(Raid + 11.9, v118, nil)

    v118 = function() -- line: 447
        -- upvalues: Poses (copy), Captain (copy)
        if Captain then
            Captain:Key(Poses.Proud, 0.5, {
                Zeta = 0.6
            })
        end
    end

    p1.At(Raid + 12.4, v118, nil)

    v118 = function(p55) -- line: 452
        -- upvalues: Kit (copy), PierSpots (copy)
        local v160 = PierSpots.Captain + Vector3.new(0, 4.9, 0)
        local v161 = Kit.glide(p55, 2.1)

        return Kit.look(v160 + Vector3.new(-1.5 + 0.3 * v161, -0.5, -5.6 + 0.4 * v161), v160 - Vector3.new(0, 0.9, 0)), 38 - 2 * v161
    end

    p1.Shot(Raid + 11.9, v118)
    p1.Line(Raid + 11.9 + 0.2, "U15VoCaptain03")

    v118 = function() -- line: 458
        -- upvalues: p1 (copy), clone (ref)
        if clone then
            clone.Parent = nil
        end

        p1.MusicTo(0, 0.6)
    end

    p1.At(Raid + 13.5, v118, nil)
end
