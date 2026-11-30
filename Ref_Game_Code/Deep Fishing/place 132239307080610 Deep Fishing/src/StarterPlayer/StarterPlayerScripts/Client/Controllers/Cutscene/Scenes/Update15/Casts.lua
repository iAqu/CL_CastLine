-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local v1 = Color3.fromRGB(255, 240, 150)
local v2 = Color3.fromRGB(170, 228, 255)
local v3 = Color3.fromRGB(110, 180, 235)
local v4 = Color3.fromRGB(6, 14, 34)
local t1 = {
    Saturation = 0.12,
    Contrast = 0.1,
    Brightness = 0.02,
    TintColor = Color3.fromRGB(255, 248, 236)
}
local t2 = {
    Saturation = -0.15,
    Contrast = 0.2,
    Brightness = -0.1,
    TintColor = Color3.fromRGB(170, 190, 220)
}

return function(p1) -- line: 30
    -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy), t1 (copy), t2 (copy)
    local D, B, Kit, Fx = p1.D, p1.B, p1.Kit, p1.Fx
    local Poses, Set = p1.Poses, p1.Set
    local Casts = B.Casts
    local W = p1.W
    local OFF_W2 = Set.Places.OFF_W2

    local function P(p2, p3, p4) -- line: 35
        -- upvalues: OFF_W2 (copy)
        return Vector3.new(p2, p3, p4) + OFF_W2
    end

    local Cast = p1.Cast
    local JoJo, kkahtie, mitex, Captain = Cast.JoJo, Cast.kkahtie, Cast.mitex, Cast.Captain
    local t3 = {
        JoJo = JoJo,
        kkahtie = kkahtie,
        mitex = mitex
    }
    local t4 = {
        JoJo = Vector3.new(-1349.6, 17.6, 56) + OFF_W2,
        kkahtie = Vector3.new(-1342.6, 17.6, 56) + OFF_W2,
        mitex = Vector3.new(-1348.6, 17.6, 61.5) + OFF_W2,
        CaptainFrom = Vector3.new(-1345.4, 17.6, 61) + OFF_W2,
        Captain = Vector3.new(-1346.1, 17.6, 54.8) + OFF_W2
    }
    local v5 = Vector3.new(-1346, W, 0) + OFF_W2
    local t5 = {
        JoJo = Vector3.new(-1353, W, 12) + OFF_W2,
        kkahtie = Vector3.new(-1338, W, 22) + OFF_W2,
        mitex = Vector3.new(-1346, W, 24) + OFF_W2,
        Captain = Vector3.new(-1346.1, W, 31) + OFF_W2
    }

    p1.Places = p1.Places or {}
    p1.Places.PierSpots = t4
    p1.Places.Plip = t5.Captain

    local function at(p5, p6, p7) -- line: 58
        -- upvalues: p1 (copy), Casts (copy)
        p1.At(Casts + p5, p6, p7)
    end

    local function shot(p8, p9) -- line: 61
        -- upvalues: p1 (copy), Casts (copy)
        p1.Shot(Casts + p8, p9)
    end

    local function throw(p10, p11, p12, p13, p14, p15) -- line: 65
        -- upvalues: p1 (copy), B (copy), Kit (copy), Casts (copy)
        if not p10 then
            return
        end

        local v6
        local v7 = nil

        local function v8() -- line: 71
            -- upvalues: p10 (copy), v6 (ref), v7 (ref), p1 (copy)
            v6 = p10:Bobber()
            v7 = if p10.Tip then p10.Tip.WorldPosition else p10:Eyes() + Vector3.new(0, 3, 0)
            v6.Place(v7)
            v6.Show(true)
            v6.Line(true, 2)
            p10:Stop("Rod Throw (Hold)", 0.05)
            p10:Clip("Rod Throw (Hold To Throw)", 0.05, 1, false, Enum.AnimationPriority.Action)
            p1.Sfx("WindWoosh", 0.5, 1.2)
        end

        p1.At(Casts + p11, v8, nil)

        local v9 = false

        p1.Every(function(p16) -- line: 82
            -- upvalues: p11 (copy), p12 (copy), p13 (copy), p14 (copy), p15 (copy), v6 (ref), v7 (ref), v9 (ref), B (copy), Kit (copy), Casts (copy)
            if not v6 or not v7 or B.Night <= p16 then
                return
            end

            local v10 = (p16 - Casts - p11) / p13

            if not (v10 < 0) then
                if v10 < 1 then
                    local v11 = v7:Lerp(p12, 0.5) + Vector3.new(0, 1, 0) * p14

                    v6.Place(Kit.bezier(v7, v11, p12, v10))
                else
                    if not v9 then
                        v9 = true
                        p15(v6)
                    end

                    v6.Place(p12 + Vector3.new(0, 1, 0) * (math.sin(p16 * 3) * 0.08 + 0.15))
                end
            end
        end)
    end

    local function windup(p17, p18) -- line: 102
        -- upvalues: p1 (copy), Casts (copy)
        local function v13() -- line: 103
            -- upvalues: p17 (copy)
            if p17 then
                p17:Clip("Rod Throw (Idle To Hold)", 0.1, 1.4, false, Enum.AnimationPriority.Action)
            end
        end

        p1.At(Casts + p18, v13, nil)

        local v14 = p18 + 0.35

        local function v15() -- line: 108
            -- upvalues: p17 (copy)
            if p17 then
                p17:Clip("Rod Throw (Hold)", 0.1, 1, true, Enum.AnimationPriority.Action)
            end
        end

        p1.At(Casts + v14, v15, nil)
    end

    local function v16() -- line: 115
        -- upvalues: p1 (copy), Poses (copy), Captain (copy), t3 (copy), t4 (copy), v5 (copy), t1 (copy)
        p1.Grade(t1, 0.01)

        for v17, v18 in pairs(t3) do
            if v18 then
                v18.Model:ScaleTo(1)
                v18:StopClips(0)
                v18:Rest(0)
                v18:Set(Poses.Standing)
                v18:Stand(t4[v17], t4[v17] - Vector3.new(0, 0, 10))
                v18:Clip("Rod Idle", 0, 1, true, Enum.AnimationPriority.Idle)
                v18:Look(v5)
            end
        end

        if Captain then
            Captain:StopClips(0)
            Captain:Rest(0)
            Captain:Set(Poses.Standing)
            Captain:Stand(t4.CaptainFrom, v5)
            Captain:Clip("Rod Idle", 0, 1, true, Enum.AnimationPriority.Idle)
            Captain:Look(v5)
        end
    end

    p1.At(Casts + 0, v16, true)
    p1.Whip(Casts + 0, 1)

    v16 = function() -- line: 139
        -- upvalues: p1 (copy)
        p1.PlayMusic("U15MusicCrews", p1.Music * 1.1, 0, 0.2)
        p1.Bed("U15PierSwell", 0.25, 0.4)
    end

    p1.At(Casts + 0, v16, nil)

    local v19

    windup(JoJo, 0.1)

    local function v20() -- line: 145
        -- upvalues: p1 (copy), Fx (copy), JoJo (copy), v19 (ref)
        if JoJo then
            v19 = Fx.Charge(p1, "Thunder", JoJo)
        end

        p1.Sfx("U15OrbCharge", 0.4, 2)
    end

    p1.At(Casts + 0.15, v20, nil)

    v20 = function() -- line: 151
        -- upvalues: v19 (ref)
        if v19 then
            v19()
        end
    end

    p1.At(Casts + 0.9, v20, nil)
    throw(JoJo, 0.9, t5.JoJo, 0.6, 9, function() -- line: 156
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), t3 (copy), t5 (copy), v1 (copy)
        local JoJo = t5.JoJo

        for i = 1, 3 do
            task.delay((i - 1) * 0.07, function() -- line: 159
                -- upvalues: JoJo (copy), i (copy), D (copy), Fx (copy), v1 (copy)
                Fx.Bolt(D, JoJo + Vector3.new(math.random(-14, 14), 150, math.random(-10, 10)), JoJo, v1, 2.4 - i * 0.5, 0.45)
            end)
        end

        Fx.Splash(D, JoJo, 2.6)
        Fx.Mist(D, JoJo + Vector3.new(0, 2, 0), 2.2, Color3.new(1, 1, 1), 16)
        p1.Punch(0.5, 10, 0.4)
        D:Shake(0.02, 4)
        p1.Sfx("Thunder", 0.9, 1)
        p1.Sfx("U10GenThunder", 0.7, 1)
        p1.Sfx("SeaSplash", 0.6, 0.9)
        p1.Rumble(Enum.HapticEffectType.GameplayExplosion)

        for v22, v23 in pairs(t3) do
            if v23 and v22 ~= "JoJo" then
                v23:Key(Poses.Cheer, 0.3, {
                    Zeta = 0.5
                })
            end
        end
    end)

    v20 = function(p19) -- line: 177
        -- upvalues: Kit (copy), t4 (copy)
        local JoJo = t4.JoJo
        local v24 = Kit.glide(p19, 1.05)

        return Kit.look(JoJo + Vector3.new(-3.6 + 0.8 * v24, 1.3, -5), JoJo + Vector3.new(0, 4.2, 0)) * Kit.handheld(p19, 0.8), 48
    end

    p1.Shot(Casts + 0, v20)

    v20 = function(p20) -- line: 182
        -- upvalues: Kit (copy), OFF_W2 (copy), t4 (copy), t5 (copy)
        local v26 = Kit.punch(p20 - 0.44999999999999996, 0.05, 0.5)

        return Kit.look(Vector3.new(-1341.5, 23, 67) + OFF_W2, t5.JoJo:Lerp(t4.JoJo, 0.25) + Vector3.new(0, 7, 0)) * Kit.handheld(p20, 0.8), 60 + 7 * v26
    end

    p1.Shot(Casts + 1.05, v20)
    windup(kkahtie, 2.4)

    local v27

    local function v28() -- line: 189
        -- upvalues: p1 (copy), Fx (copy), Poses (copy), kkahtie (copy), t3 (copy), v27 (ref)
        for _, v29 in pairs(t3) do
            if v29 then
                v29:Key(Poses.Standing, 0.3)
            end
        end

        if kkahtie then
            v27 = Fx.Charge(p1, "Glacier", kkahtie)
        end
    end

    p1.At(Casts + 2.5, v28, nil)

    v28 = function() -- line: 199
        -- upvalues: v27 (ref)
        if v27 then
            v27()
        end
    end

    p1.At(Casts + 3, v28, nil)
    throw(kkahtie, 3, t5.kkahtie, 0.4999999999999999, 7, function() -- line: 204
        -- upvalues: p1 (copy), D (copy), Kit (copy), Fx (copy), Poses (copy), kkahtie (copy), t5 (copy), v2 (copy), v3 (copy)
        local kkahtie2 = t5.kkahtie
        local t6 = {}

        for i = 1, 9 do
            local v30 = i / 9 * 3.141592653589793 * 2 + math.random() * 0.4
            local v31 = if i == 1 then 0 else 3 + math.random() * 5
            local v32 = if i == 1 then 17 else 7 + math.random() * 8
            local v35 = kkahtie2 + Vector3.new(math.cos(v30) * v31, 0, math.sin(v30) * v31)
            local v36 = CFrame.Angles(math.sin(v30) * 0.28 * math.min(v31, 4) / 4, math.random() * 6, -math.cos(v30) * 0.28 * math.min(v31, 4) / 4)

            table.insert(t6, {
                Part = Fx.Part(D.Folder, {
                    Name = "IceShard",
                    Transparency = 0.12,
                    Material = Enum.Material.Ice,
                    Color = if i % 2 == 0 then v3 else v2,
                    Size = Vector3.new(v32 * 0.2, v32, v32 * 0.2),
                    CFrame = CFrame.new(v35 - Vector3.new(0, 1, 0) * v32 * 0.6) * v36
                }),
                Base = v35,
                Tilt = v36,
                Tall = v32,
                Delay = math.random() * 0.12
            })
        end

        local T = p1.Clock.T
        local v39

        v39 = p1.Every(function(p21) -- line: 225
            -- upvalues: t6 (copy), T (copy), v39 (ref), Kit (copy)
            local v40 = p21 - T

            for _, v41 in ipairs(t6) do
                local v43 = Kit.backOut((math.clamp((v40 - v41.Delay) / 0.28, 0, 1)))
                local v44 = Kit.smooth((v40 - 2.2) / 0.6)

                v41.Part.CFrame = CFrame.new(v41.Base + Vector3.new(0, 1, 0) * v41.Tall * (-0.6 + 0.95 * v43 - 1.2 * v44)) * v41.Tilt
            end

            if v40 > 3 then
                v39()

                for _, v45 in ipairs(t6) do
                    v45.Part:Destroy()
                end
            end
        end)
        Fx.Splash(D, kkahtie2, 1.6, v2)
        Fx.Mist(D, kkahtie2 + Vector3.new(0, 3, 0), 3, Color3.fromRGB(226, 244, 255), 20)
        Fx.Sparkle(D, kkahtie2 + Vector3.new(0, 8, 0), v2, 30, 2.4)
        Fx.Ripple(D, kkahtie2, 34, 1.2, v2, 2, 0.2)
        D:Shake(0.012, 4)
        p1.Sfx("U9Shimmer", 0.8, 1.4)
        p1.Sfx("U11GenSlowBoom", 0.5, 1.3)
        p1.Sfx("SeaSplash", 0.5, 1.1)

        if kkahtie then
            kkahtie:Key(Poses.Cheer, 0.3, {
                Zeta = 0.5
            })
        end
    end)

    v28 = function(p22) -- line: 251
        -- upvalues: Kit (copy), t4 (copy), t5 (copy)
        local kkahtie = t5.kkahtie
        local v46 = Kit.glide(p22, 1.9999999999999996)
        local v50 = kkahtie + Vector3.new(7 - 2 * v46, 2.2 + 1.5 * v46, -15 - 3 * v46)

        return Kit.look(v50, kkahtie:Lerp(t4.kkahtie, 0.3) + Vector3.new(0, 5, 0)) * Kit.handheld(p22, 0.8), 52
    end

    p1.Shot(Casts + 2.6, v28)
    windup(mitex, 4.199999999999999)

    local v51, v52

    local JoJo2 = function() -- line: 261
        -- upvalues: p1 (copy), D (copy), Fx (copy), mitex (copy), v51 (ref), v52 (ref)
        if mitex then
            mitex:Stop("Rod Throw (Hold)", 0.05)
            mitex:Clip("Rod Throw (Hold To Throw)", 0.05, 1, false, Enum.AnimationPriority.Action)
        end

        v51 = Fx.Part(D.Folder, {
            Name = "GiantBobber",
            Size = Vector3.new(1, 1, 1),
            Shape = Enum.PartType.Ball,
            Color = Color3.fromRGB(240, 240, 240)
        })
        v52 = Fx.Part(D.Folder, {
            Name = "GiantCap",
            Size = Vector3.new(0.92, 0.92, 0.92),
            Shape = Enum.PartType.Ball,
            Color = Color3.fromRGB(215, 45, 45)
        })
        p1.Sfx("U11GenBigWhoosh", 0.7, 0.9)
    end

    p1.At(Casts + 4.6, JoJo2, nil)

    local v53 = false

    p1.Every(function(p23) -- line: 271
        -- upvalues: p1 (copy), D (copy), Kit (copy), Fx (copy), Poses (copy), Casts (copy), t3 (copy), t4 (copy), t5 (copy), v51 (ref), v52 (ref), v53 (ref)
        local v54 = p23 - Casts - 4.6

        if not (v54 < 0) and v51 and v52 then
            local v56 = math.clamp(v54 / 0.8000000000000007, 0, 1)
            local v57 = t4.mitex + Vector3.new(0, 8, 0)
            local v58 = 1 + 8 * Kit.smooth(v56 * 1.4)
            local v59 = Kit.smooth((v54 - 0.8000000000000007 - 0.5) / 0.8)
            local v60 = Kit.bezier(v57, v57:Lerp(t5.mitex, 0.5) + Vector3.new(0, 26, 0), t5.mitex + Vector3.new(0, 1, 0) * v58 * 0.2, v56) - Vector3.new(0, 1, 0) * v59 * v58

            v51.Size = Vector3.new(1, 1, 1) * v58
            v52.Size = Vector3.new(1, 1, 1) * v58 * 0.92
            v51.CFrame = CFrame.new(v60)
            v52.CFrame = CFrame.new(v60 + Vector3.new(0, 1, 0) * v58 * 0.18)

            if not (v56 >= 1) or v53 then
                return
            end

            v53 = true

            local mitex = t5.mitex

            Fx.Splash(D, mitex, 4.5)
            Fx.Mist(D, mitex + Vector3.new(0, 4, 0), 5, Color3.new(1, 1, 1), 24)
            Fx.Ripple(D, mitex, 70, 1.6, nil, 3, 0.25)
            D:Shake(0.03, 3)
            p1.Punch(0.2, 8, 0.4)
            p1.Sfx("SeaSplash", 1, 0.7)
            p1.Sfx("U11GenSlowBoom", 0.8, 1)
            p1.Sfx("U9WaterPour", 0.6, 1)
            p1.Rumble(Enum.HapticEffectType.GameplayExplosion)

            for _, v65 in pairs(t3) do
                if v65 then
                    v65:Key(Poses.Recoil, 0.25, {
                        Zeta = 0.5
                    })
                end
            end
        end
    end)

    local kkahtie2 = function() -- line: 305
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), t3 (copy), t4 (copy)
        Fx.Mist(D, t4.Captain + Vector3.new(0, 4, -3), 2.4, Color3.new(1, 1, 1), 14)

        for _, v66 in pairs(t3) do
            if v66 then
                v66:Key(Poses.Cheer, 0.35, {
                    Zeta = 0.5
                })
            end
        end

        p1.Sfx("U15Cheer", 0.35, 1.1)
    end

    p1.At(Casts + 5.8500000000000005, kkahtie2, nil)

    kkahtie2 = function(p24) -- line: 314
        -- upvalues: Kit (copy), OFF_W2 (copy)
        local v67 = Kit.punch(p24 - 0.8000000000000007, 0.05, 0.5)
        local v68 = Kit.glide(p24, 1.6000000000000005)

        return Kit.look(Vector3.new(-1322 + 2 * v68, 20.5, 47) + OFF_W2, Vector3.new(-1346, 21 - 2 * v68, 36) + OFF_W2) * Kit.handheld(p24, 0.8), 56 + 8 * v67
    end

    p1.Shot(Casts + 4.6, kkahtie2)

    kkahtie2 = function() -- line: 320
        -- upvalues: p1 (copy), Poses (copy), Captain (copy), t3 (copy), v51 (ref), v52 (ref)
        if v51 and v52 then
            v51:Destroy()
            v52:Destroy()
        end

        p1.MusicTo(p1.Music * 0.5, 0.4)

        for _, v72 in pairs(t3) do
            if v72 then
                v72:Key(Poses.Standing, 0.4)

                local BobberRig = v72.BobberRig

                if BobberRig then
                    BobberRig.Show(false)
                    BobberRig.Line(false)
                end

                if Captain then
                    v72:Look(Captain.Head)
                end
            end
        end

        if Captain then
            Captain:Clip("rbxassetid://507777826", 0.15, 1.1, true, Enum.AnimationPriority.Movement)
        end

        p1.Sfx("U15Footsteps", 0.5, 1.1)
    end

    p1.At(Casts + 6.2, kkahtie2, nil)
    p1.Every(function(p25) -- line: 344
        -- upvalues: Kit (copy), Casts (copy), Captain (copy), t4 (copy), v5 (copy)
        local v73 = p25 - Casts - 6.2

        if v73 < 0 or v73 > 0.8 or not Captain then
            return
        end

        Captain:Stand(t4.CaptainFrom:Lerp(t4.Captain, Kit.smooth(v73 / 0.75)), v5)
    end)

    local v75

    local function v76() -- line: 352
        -- upvalues: p1 (copy), D (copy), Fx (copy), Captain (copy), t4 (copy), v5 (copy), v75 (ref)
        if Captain then
            Captain:Stop("rbxassetid://507777826", 0.15)
            Captain:Stand(t4.Captain, v5)
            Captain:Clip("Rod Throw (Idle To Hold)", 0.15, 0.9, false, Enum.AnimationPriority.Action)
            v75 = Fx.Charge(p1, "Splash", Captain)
        end

        D:RampTimeScale(0.4, 0.3)
        p1.Sfx("TravelRiser", 0.6, 1)
        p1.Sfx("U9RumbleBuild", 0.4, 1.2)
    end

    p1.At(Casts + 7, v76, nil)

    v76 = function() -- line: 363
        -- upvalues: Captain (copy)
        if Captain then
            Captain:Clip("Rod Throw (Hold)", 0.1, 1, true, Enum.AnimationPriority.Action)
        end
    end

    p1.At(Casts + 7.35, v76, nil)

    v76 = function() -- line: 368
        -- upvalues: D (copy), v75 (ref)
        D:RampTimeScale(1, 0.25)

        if v75 then
            v75()
        end
    end

    p1.At(Casts + 7.6499999999999995, v76, nil)

    local v77

    throw(Captain, 7.8, t5.Captain, 0.7999999999999998, 6, function(p26) -- line: 375
        -- upvalues: p1 (copy), D (copy), Fx (copy), t5 (copy), v77 (ref)
        v77 = p26
        Fx.Plip(D, t5.Captain)
        p1.Sfx("U15Plip", 8, 1)
        p1.MusicTo(0, 0.1)
    end)

    local function v78(p27) -- line: 381
        -- upvalues: Kit (copy), Captain (copy), t4 (copy)
        local v79 = if Captain then Captain:FeetPosition() else t4.Captain
        local v80 = Kit.glide(p27, 1.5999999999999996)

        return Kit.look(v79 + Vector3.new(2.6 - 0.8 * v80, 0.6, -5.4 + 0.6 * v80), v79 + Vector3.new(0, 4.8, 0)) * Kit.handheld(p27, 0.6), 42 - 4 * v80
    end

    p1.Shot(Casts + 6.2, v78)

    v78 = function(p28) -- line: 386
        -- upvalues: Kit (copy), t4 (copy), t5 (copy)
        local v84 = math.clamp(p28 / 0.7999999999999998, 0, 1)
        local v85 = t4.Captain + Vector3.new(0, 7, 0)
        local v86 = Kit.bezier(v85, v85:Lerp(t5.Captain, 0.5) + Vector3.new(0, 6, 0), t5.Captain, v84)

        return Kit.look(v86 + Vector3.new(4.5, 1.2, 3.5), v86), 38
    end

    p1.Shot(Casts + 7.8, v78)

    v78 = function(p29) -- line: 392
        -- upvalues: Kit (copy), OFF_W2 (copy), t4 (copy), t5 (copy)
        return Kit.look(Vector3.new(-1340.5, 21.4, 66) + OFF_W2, t5.Captain:Lerp(t4.Captain, 0.4) + Vector3.new(0, 2, 0)), 50 - 1.5 * Kit.smooth(p29 / 1.3)
    end

    p1.Shot(Casts + 8.6, v78)

    v78 = function() -- line: 395
        -- upvalues: Poses (copy), Captain (copy)
        if Captain then
            Captain:Stop("Rod Throw (Hold To Throw)", 0.3)
            Captain:Key(Poses.HoldLine, 0.4)
        end
    end

    p1.At(Casts + 8.7, v78, nil)

    v78 = function() -- line: 401
        -- upvalues: p1 (copy), D (copy), Fx (copy), t5 (copy)
        Fx.Ripple(D, t5.Captain, 3, 0.7)
        p1.Sfx("WaterDrop", 0.6, 1)
    end

    p1.At(Casts + 9.5, v78, nil)

    local v87

    local function v88() -- line: 407
        -- upvalues: p1 (copy), D (copy), Fx (copy), t5 (copy), v87 (ref), v4 (copy), t2 (copy)
        v87 = Fx.Part(D.Folder, {
            Name = "DeepShadow",
            Transparency = 1,
            Size = Vector3.new(0.05, 6, 6),
            Shape = Enum.PartType.Cylinder,
            Color = v4,
            CFrame = CFrame.new(t5.Captain + Vector3.new(0, 0.06, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)
        })
        Fx.Tween(v87, 0.5, {
            Transparency = 0.3
        })
        Fx.Tween(v87, 1.6999999999999993, {
            Size = Vector3.new(0.05, 150, 150)
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        p1.Sfx("KrakenRumble", 0.8, 0.8)
        p1.Sfx("U15HollowjawGroan", 0.5, 1.2)
        p1.Grade(t2, 1.6999999999999993)
        p1.Unbed("U15PierSwell", 0.5)
    end

    p1.At(Casts + 9.9, v88, nil)

    v88 = function() -- line: 423
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), Captain (copy), t3 (copy), t5 (copy), v77 (ref)
        if v77 then
            v77.Show(false)
        end

        Fx.Splash(D, t5.Captain, 0.8)
        p1.Sfx("Reel", 0.6, 1.3)
        p1.Sfx("U9Plop", 0.7, 0.8)

        if Captain then
            Captain:Key(Poses.Brace, 0.3, {
                Zeta = 0.5
            })
        end

        for _, v89 in pairs(t3) do
            if v89 then
                v89:Look(t5.Captain)
                v89:Key(Poses.Recoil, 0.5)
            end
        end
    end

    p1.At(Casts + 10.3, v88, nil)
    p1.Every(function(p30) -- line: 440
        -- upvalues: D (copy), Casts (copy)
        local v90 = p30 - Casts - 9.9

        if not (v90 < 0 or v90 > 1.6999999999999993) then
            D:Shake(0.003 + 0.02 * (v90 / 1.6999999999999993) ^ 2, 6)
        end
    end)

    v88 = function(p31) -- line: 447
        -- upvalues: Kit (copy), t5 (copy)
        local v91 = Kit.glide(p31, 0.7999999999999989)

        return Kit.look(t5.Captain + Vector3.new(2, 14 + 20 * v91, 9 + 6 * v91), t5.Captain), 52
    end

    p1.Shot(Casts + 9.9, v88)

    v88 = function(p32) -- line: 451
        -- upvalues: Kit (copy), Captain (copy), t4 (copy)
        local v94 = if Captain then Captain:Eyes() else t4.Captain + Vector3.new(0, 5, 0)
        local v95 = Kit.smooth(p32 / 0.9000000000000004)

        return Kit.look(v94 + Vector3.new(0.9, -0.9 - 0.3 * v95, -4.4 + 0.6 * v95), v94 + Vector3.new(0, 0.2, 0)) * Kit.handheld(p32, 1.6), 34
    end

    p1.Shot(Casts + 10.7, v88)

    v88 = function() -- line: 456
        -- upvalues: p1 (copy), Poses (copy), Captain (copy), v5 (copy)
        if Captain then
            Captain:Look(v5 + Vector3.new(0, 120, 0))
            Captain:Key(Poses.LookUp, 0.7, {
                Zeta = 0.9
            })
        end

        p1.Sfx("U9WaterSurge", 0.8, 0.9)
    end

    p1.At(Casts + 10.7, v88, nil)
end
