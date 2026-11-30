-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local v1 = Color3.fromRGB(90, 255, 220)
local v2 = Color3.fromRGB(255, 160, 60)
local v3 = Color3.fromRGB(255, 196, 84)
local v4 = Color3.fromRGB(14, 16, 28)
local v5 = Color3.fromRGB(255, 190, 110)
local t1 = {
    ClockTime = 0.5,
    Brightness = 1.6,
    OutdoorAmbient = Color3.fromRGB(128, 132, 186)
}
local t2 = {
    Density = 0.42,
    Offset = 0.05,
    Haze = 2.2,
    Glare = 0,
    Color = Color3.fromRGB(96, 110, 150),
    Decay = Color3.fromRGB(30, 40, 70)
}
local t3 = {
    Saturation = -0.05,
    Contrast = 0.16,
    Brightness = -0.02,
    TintColor = Color3.fromRGB(214, 224, 255)
}

return function(p1) -- line: 39
    -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), t1 (copy), t2 (copy), t3 (copy)
    local D, B, Kit, Fx = p1.D, p1.B, p1.Kit, p1.Fx
    local Poses, Set = p1.Poses, p1.Set
    local Night = B.Night
    local W = p1.W
    local OFF_W1 = Set.Places.OFF_W1

    local function P(p2, p3, p4) -- line: 44
        -- upvalues: OFF_W1 (copy)
        return Vector3.new(p2, p3, p4) + OFF_W1
    end

    local Captain = p1.Cast.Captain
    local v6 = Vector3.new(-680.3, 18.2, -290.6) + OFF_W1
    local v7 = Vector3.new(-679.6, W, -299.5) + OFF_W1
    local v8 = Vector3.new(-680, 21.5, -303) + OFF_W1
    local v9 = v6 - Vector3.new(0, 0, 30)

    local function at(p5, p6, p7) -- line: 52
        -- upvalues: p1 (copy), Night (copy)
        p1.At(Night + p5, p6, p7)
    end

    local function shot(p8, p9) -- line: 55
        -- upvalues: p1 (copy), Night (copy)
        p1.Shot(Night + p8, p9)
    end

    local Hollowjaw = Set.Hollowjaw
    local t4 = {}
    local t5 = {}
    local t6 = {}
    local t7 = {}
    local t8 = {}
    local t9 = {}
    local t10 = {}
    local v10, Every, v11, descendant

    if Hollowjaw then
        local Pivot = Hollowjaw:GetPivot()
        local PrimaryPart = Hollowjaw.PrimaryPart

        v10 = if PrimaryPart then PrimaryPart.Size else Vector3.new(33, 56, 80)

        local v12, descendant2

        for _, descendant3 in ipairs(Hollowjaw:GetDescendants()) do
            if descendant3:IsA("BasePart") then
                table.insert(t4, descendant3)
                Every = descendant3.CFrame
                table.insert(t5, Pivot:ToObjectSpace(Every))

                if descendant3.Name == "Eye" then
                    table.insert(t7, descendant3)
                elseif descendant3.Name == "Pupil" then
                    table.insert(t8, descendant3)
                    t10[#t4] = t5[#t4]
                elseif descendant3.Name == "EyeShine" then
                    table.insert(t9, descendant3)
                elseif descendant3.Name == "LanternFlame" then
                    v12 = v12 or descendant3
                elseif descendant3.Name == "Gullet" then
                    descendant2 = descendant3
                end
            end

            descendant = descendant2
            v11 = v12
        end
    else
        warn("[Cutscene] Update15: Hollowjaw model missing")
        v10 = Vector3.new(33, 56, 80)
    end

    local v13 = v10.Z / 49.78
    local v16 = v8 + Vector3.new(0, v10.Y * 0.054, -v10.Z / 2)
    local v17 = t7[1]
    local v18 = v17

    for _, v19 in ipairs(t7) do
        if Hollowjaw and Hollowjaw:GetPivot():PointToObjectSpace(v19.Position).X > 0 then
            v17 = v19
            v18 = v19
        end

        v19.Material = Enum.Material.SmoothPlastic
        v19.Color = v4
    end

    for _, v20 in ipairs(t9) do
        v20.Transparency = 1
    end

    for _, v21 in ipairs(t8) do
        v21.Transparency = 1
    end

    local v22 = v17 and Fx.Light(v17, v3, 36, 0)
    local v23 = v11 and Fx.Light(v11, v2, 46, 0)
    local v24 = descendant and Fx.Light(descendant, v1, 34, 0)
    local t11 = {}

    if Hollowjaw then
        for i = 1, 5 do
            local v25 = Fx.Part
            local Folder = D.Folder

            Every = {
                Name = "Pour",
                Transparency = 1
            }
            Every.Size = Vector3.new(v10.X / 5, 1, 3)
            Every.CFrame = Set.Park
            v25 = v25(Folder, Every)
            table.insert(t4, v25)
            table.insert(t5, CFrame.new((i - 3) * v10.X / 5, v10.Y * 0.12, -v10.Z / 2 + 2))
            table.insert(t11, Fx.Pour(D, v25, 1.6, 0, Color3.fromRGB(190, 230, 235)))
        end
    end

    local v29 = v11 and Fx.Pour(D, v11, 0.5, 0, Color3.fromRGB(255, 214, 170))

    local function placeHead(p10) -- line: 122
        -- upvalues: t4 (copy), t5 (copy), t6 (copy)
        for v30, v31 in ipairs(t5) do
            t6[v30] = p10 * v31
        end

        workspace:BulkMoveTo(t4, t6, Enum.BulkMoveMode.FireCFrameChanged)
    end

    local v32 = false
    local n1 = 0
    local n2 = 0
    local n3 = 0

    local function headFrame(p11) -- line: 132
        -- upvalues: v16 (copy), n2 (ref), n3 (ref)
        local v35 = (1 - n2) * -46 + math.sin(p11 * 0.9) * 0.5 * n3

        return CFrame.new(v16 + Vector3.new(0, 1, 0) * v35) * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.Angles(0, 0, math.sin(p11 * 0.6) * 0.012 * n3)
    end

    p1.Every(function(p12) -- line: 136
        -- upvalues: t4 (copy), t5 (copy), t6 (copy), t10 (copy), v13 (copy), v32 (ref), n1 (ref), headFrame (copy)
        if not v32 then
            return
        end

        for v38, v39 in pairs(t10) do
            t5[v38] = CFrame.new(0, 0, v13 * -0.55 * n1) * v39
        end

        local v40 = headFrame(p12)

        for v41, v42 in ipairs(t5) do
            t6[v41] = v40 * v42
        end

        workspace:BulkMoveTo(t4, t6, Enum.BulkMoveMode.FireCFrameChanged)
    end)

    local v43 = Fx.Part(D.Folder, {
        Name = "DockLantern",
        Size = Vector3.new(0.8, 1.2, 0.8),
        Transparency = 0.2,
        Color = v5,
        Material = Enum.Material.Glass,
        CFrame = CFrame.new(Vector3.new(-683.6, 18.8, -291.6) + OFF_W1)
    })
    local v44 = Fx.Light(v43, v5, 15, 0)

    v43.Parent = nil

    local v45 = Fx.Part(D.Folder, {
        Name = "SeaGlow",
        Transparency = 1,
        Size = Vector3.new(1, 1, 1),
        CFrame = CFrame.new(v7 + Vector3.new(0, 0.5, 0))
    })
    local v46 = Fx.Light(v45, v2, 40, 0)
    local v47, v48

    local function flick(p13, p14) -- line: 154
        -- upvalues: p1 (copy), D (copy), Kit (copy), Fx (copy), Poses (copy), Night (copy), Captain (copy), v7 (copy), v48 (ref)
        local function v49() -- line: 155
            -- upvalues: p1 (copy), Poses (copy), Captain (copy)
            if Captain then
                Captain:Key(Poses.SitFlick, 0.18, {
                    Zeta = 0.6
                })
            end

            p1.Sfx("WindWoosh", 0.18, 1.6)
        end

        p1.At(Night + p13, v49, nil)

        local v50 = p13 + 0.3

        local function v51() -- line: 161
            -- upvalues: Poses (copy), Captain (copy)
            if Captain then
                Captain:Key(Poses.Sit, 0.5)
            end
        end

        p1.At(Night + v50, v51, nil)

        local v52 = false

        p1.Every(function(p15) -- line: 167
            -- upvalues: p13 (copy), p14 (copy), v52 (ref), p1 (copy), D (copy), Kit (copy), Fx (copy), Night (copy), v7 (copy), v48 (ref)
            if not v48 then
                return
            end

            local v53 = (p15 - Night - p13) / (p14 - p13)

            if v53 >= 0 and v53 < 1 then
                v48.Place(v7 + Vector3.new(0, 1, 0) * (0.15 + Kit.arc(v53) * 2.4))
            elseif v53 >= 1 and not v52 then
                v52 = true
                v48.Place(v7 + Vector3.new(0, 0.15, 0))
                Fx.Plip(D, v7)
                p1.Sfx("U15Plip", 7, 1)
            end
        end)
    end

    p1.Dip(Night + 0, 0.35, 0.6)

    local function v54() -- line: 184
        -- upvalues: p1 (copy), D (copy), Poses (copy), Set (copy), Captain (copy), v6 (copy), v7 (copy), v9 (copy), v32 (ref), v43 (copy), v44 (copy), v48 (ref), t1 (copy), t2 (copy), t3 (copy)
        Set:Show({
            "Cove",
            "CoveSea"
        }, {
            "W2",
            "W2Sea"
        })

        for v55, v56 in pairs(p1.Cast) do
            if v55 ~= "Captain" then
                v56:Park()

                local BobberRig = v56.BobberRig

                if BobberRig then
                    BobberRig.Show(false)
                    BobberRig.Line(false)
                end
            end
        end

        D:SetTimeScale(1)
        D:Sky(t1)
        D:Atmosphere(t2, 0.01)
        D:Light({
            ColorCorrection = {
                TintColor = t3.TintColor,
                Saturation = t3.Saturation,
                Brightness = t3.Brightness,
                Contrast = t3.Contrast
            },
            Bloom = {
                Intensity = 0.45,
                Size = 24,
                Threshold = 1.3
            }
        }, 0.01)
        p1.Grade(t3, 0.01)
        v43.Parent = D.Folder
        v44.Brightness = 1.5
        v32 = true

        if Captain then
            Captain:StopClips(0)
            Captain:Rest(0)
            Captain:Stand(v6, v9)
            Captain:Set(Poses.Sit)
            Captain:Look(v7)
            v48 = Captain:Bobber()
            v48.Place(v7 + Vector3.new(0, 0.15, 0))
            v48.Show(true)
            v48.Line(true, 1.2)
        end
    end

    p1.At(Night + 0, v54, true)

    v54 = function() -- line: 216
        -- upvalues: p1 (copy)
        p1.PlayMusic("U15MusicNight", p1.Music * 0.9, 0, 1.2)
        p1.Bed("U15PierSwell", 0.22, 0.8)
    end

    p1.At(Night + 0, v54, nil)

    v54 = function(p16) -- line: 220
        -- upvalues: Kit (copy), OFF_W1 (copy), v6 (copy)
        local v57 = Kit.glide(p16, 2.6)
        local v61 = Vector3.new(-693 + 2 * v57, 22.5 - 0.6 * v57, -276 - 2.5 * v57) + OFF_W1

        return Kit.look(v61, v6 + Vector3.new(0, 3, 0)), 44
    end

    p1.Shot(Night + 0, v54)
    flick(0.55, 1.1)

    v54 = function() -- line: 226
        -- upvalues: Poses (copy), Captain (copy)
        if Captain then
            Captain:Key(Poses.Sit, 0.6)
            Captain.Puppet:Breathe(2.4, 2.2, 1)
        end
    end

    p1.At(Night + 1.6, v54, nil)

    v54 = function(p17) -- line: 233
        -- upvalues: Kit (copy), v6 (copy)
        local v62 = v6 + Vector3.new(0, 3, 0)
        local v63 = Kit.glide(p17, 1.9999999999999996)

        return Kit.look(v62 + Vector3.new(-3.6 + 0.6 * v63, -0.9, -9), v62 + Vector3.new(0, -0.5, 0)) * Kit.handheld(p17, 0.5), 36
    end

    p1.Shot(Night + 2.6, v54)
    flick(2.95, 3.5)

    v54 = function(p18) -- line: 240
        -- upvalues: Kit (copy), v6 (copy), v7 (copy)
        local v65 = Kit.glide(p18, 1.8000000000000007)

        return Kit.look(v7 + Vector3.new(2.2 - 0.6 * v65, 0.9, -6.5), v7:Lerp(v6 + Vector3.new(0, 3.4, 0), 0.55)) * Kit.handheld(p18, 0.6), 46
    end

    p1.Shot(Night + 4.6, v54)
    flick(4.75, 5.3)

    v54 = function() -- line: 245
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), Captain (copy), v7 (copy), v45 (copy), v46 (copy), v47 (ref), v2 (copy)
        p1.MusicTo(0, 0.6)
        p1.Sfx("U9GenHollowjawHeartbeat", 0.9, 1)
        p1.Sfx("U15Lantern", 0.6, 1)
        Fx.Tween(v46, 0.7, {
            Brightness = 1.2
        })
        Fx.Ripple(D, v7, 26, 1.6, v2, 3, 0.3)
        v47 = Fx.Glow(D, v45, v2, 16, 3)

        if Captain then
            Captain:Key(Poses.SitStare, 0.6, {
                Zeta = 0.8
            })
        end
    end

    p1.At(Night + 5.7, v54, nil)

    v54 = function() -- line: 257
        -- upvalues: p1 (copy), Fx (copy), v29 (copy), v23 (copy)
        p1.Sfx("U9WaterSurge", 0.9, 0.8)
        p1.Sfx("U15HollowjawGroan", 0.9, 0.9)
        p1.Bed("U9WaterPour", 0.5, 0.5)

        if v29 then
            v29.Rate = 26
        end

        if v23 then
            Fx.Tween(v23, 0.8, {
                Brightness = 1.4
            })
        end
    end

    p1.At(Night + 6.4, v54, nil)
    p1.Every(function(p19) -- line: 268
        -- upvalues: D (copy), Kit (copy), Night (copy), n2 (ref), n3 (ref)
        local v67 = p19 - Night

        if not (v67 < 6.4) then
            if v67 < 12.5 then
                n2 = 0.55 * Kit.smooth((v67 - 6.6 + 0.2) / 0.9) + 0.44999999999999996 * Kit.ease((v67 - 7) / 1.8000000000000007, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
                n3 = Kit.smooth((v67 - 8.8 + 0.6) / 1)

                if v67 > 7 and v67 < 8.8 then
                    D:Shake(0.012, 5)
                end
            else
                n2 = 1 - Kit.ease((v67 - 12.5) / 0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            end
        end
    end)

    v54 = function() -- line: 283
        -- upvalues: p1 (copy), D (copy), Fx (copy), W (copy), Captain (copy), v8 (copy), v18 (ref), t11 (copy), v46 (copy), v47 (ref), v24 (copy)
        for _, v68 in ipairs(t11) do
            v68.Rate = 34
        end

        Fx.Splash(D, Vector3.new(v8.X, W, v8.Z - 4), 3.2, Color3.fromRGB(170, 230, 230))
        Fx.Mist(D, Vector3.new(v8.X, W + 2, v8.Z - 4), 3, Color3.fromRGB(150, 220, 215), 8)

        if v24 then
            Fx.Tween(v24, 1.2, {
                Brightness = 1
            })
        end

        p1.Sfx("U15HollowjawReveal", 0.9, 1)
        p1.Sfx("SeaSplash", 0.7, 0.7)
        p1.Rumble(Enum.HapticEffectType.GameplayExplosion)

        if v47 then
            v47.Enabled = false
        end

        Fx.Tween(v46, 1, {
            Brightness = 0
        })

        if Captain then
            Captain:Look(v18 or v8 + Vector3.new(0, 10, 0))
        end
    end

    p1.At(Night + 7, v54, nil)

    v54 = function() -- line: 303
        -- upvalues: p1 (copy), t11 (copy), v29 (copy)
        for _, v73 in ipairs(t11) do
            v73.Rate = 8
        end

        if v29 then
            v29.Rate = 6
        end

        p1.Unbed("U9WaterPour", 1.2)
    end

    p1.At(Night + 8.8, v54, nil)

    v54 = function(p20) -- line: 312
        -- upvalues: Kit (copy), v6 (copy), v8 (copy)
        local v74 = v6 + Vector3.new(0, 3, 0)
        local v75 = Kit.glide(p20, 3)
        local v79 = v74 + Vector3.new(-3.6 + 0.5 * v75, 2.2 - 0.6 * v75, 13.5 - 1.5 * v75)

        return Kit.look(v79, v8 + Vector3.new(0, 1, 0) * (-3 + 10 * v75)) * Kit.handheld(p20, 1), 62 - 4 * v75
    end

    p1.Shot(Night + 6.4, v54)

    v54 = function(p21) -- line: 319
        -- upvalues: Kit (copy), v8 (copy), v18 (ref)
        local v80 = Kit.glide(p21, 1.799999999999999)
        local v81 = if v18 then v18.Position else v8 + Vector3.new(0, 10, 0)

        return Kit.look(v81 + Vector3.new(-25 + 3 * v80, -3, 19 - 3 * v80), v81 + Vector3.new(0, -2, 5)) * Kit.handheld(p21, 0.8), 46
    end

    p1.Shot(Night + 9.4, v54)

    v54 = function() -- line: 324
        -- upvalues: p1 (copy), Fx (copy), t7 (copy), t8 (copy), t9 (copy), v22 (copy), v3 (copy)
        p1.Sfx("U15MysterySting", 0.8, 1)
        p1.Sfx("U9GenHollowjawHeartbeat", 1, 0.9)

        for _, v84 in ipairs(t7) do
            v84.Material = Enum.Material.Neon
            Fx.Tween(v84, 0.35, {
                Color = v3
            })
        end

        for _, v85 in ipairs(t9) do
            v85.Transparency = 0
        end

        for _, v86 in ipairs(t8) do
            v86.Transparency = 0
        end

        if v22 then
            Fx.Tween(v22, 0.5, {
                Brightness = 1.1
            })
        end

        p1.Punch(0.1, 4, 0.4)
    end

    p1.At(Night + 9.7, v54, nil)
    p1.Every(function(p22) -- line: 342
        -- upvalues: Kit (copy), Night (copy), n1 (ref)
        n1 = Kit.smooth((p22 - Night - 9.7 - 0.6) / 0.35)
    end)

    v54 = function(p23) -- line: 346
        -- upvalues: Kit (copy), v6 (copy)
        local v87 = v6 + Vector3.new(0, 3, 0)

        return Kit.look(v87 + Vector3.new(-2.6, -0.7, -7.6 + 0.6 * Kit.smooth(p23 / 1.2)), v87 - Vector3.new(0, 0.3, 0)) * Kit.handheld(p23, 0.6), 36
    end

    p1.Shot(Night + 11.2, v54)
    p1.Line(Night + 11.2 + 0.25, "U15VoCaptain04")

    v54 = function() -- line: 352
        -- upvalues: p1 (copy), Fx (copy), v22 (copy), v23 (copy), v24 (copy)
        p1.Sfx("U9BubbleRush", 0.7, 1)
        p1.Sfx("U9WaterSurge", 0.9, 1.1)

        for _, v89 in ipairs({ v23, v22, v24 }) do
            Fx.Tween(v89, 0.6, {
                Brightness = 0
            })
        end
    end

    p1.At(Night + 12.5, v54, nil)

    v54 = function(p24) -- line: 359
        -- upvalues: Kit (copy), OFF_W1 (copy), v6 (copy), v8 (copy)
        local v90 = Kit.glide(p24, 3)

        return Kit.look(Vector3.new(-694 + 1.5 * v90, 20.5, -287) + OFF_W1, v6:Lerp(v8, 0.3 - 0.2 * v90) + Vector3.new(0, 3, 0)), 48 - 3 * v90
    end

    p1.Shot(Night + 12.5, v54)

    v54 = function() -- line: 363
        -- upvalues: p1 (copy), D (copy), Fx (copy), W (copy), v8 (copy)
        Fx.Splash(D, Vector3.new(v8.X, W, v8.Z + 2), 5, Color3.fromRGB(190, 232, 240))
        Fx.Ripple(D, Vector3.new(v8.X, W, v8.Z), 80, 1.6, nil, 3, 0.2)
        p1.Sfx("SeaSplash", 0.9, 0.8)
        D:Shake(0.02, 4)
    end

    p1.At(Night + 12.85, v54, nil)

    v54 = function() -- line: 369
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), Set (copy), Captain (copy), v6 (copy), Hollowjaw (copy), t4 (copy), t5 (copy), t6 (copy), v32 (ref), v48 (ref)
        Fx.Splash(D, v6 + Vector3.new(0, 1.5, 0) - Vector3.new(0, 0, 1.5), 2.6, Color3.fromRGB(200, 236, 244))
        Fx.Mist(D, v6 + Vector3.new(0, 3, 0), 2.4, Color3.fromRGB(220, 240, 250), 18)
        p1.Sfx("U15Drench", 1, 1)
        v32 = false

        if Hollowjaw then
            local Park = Set.Park

            for v93, v94 in ipairs(t5) do
                t6[v93] = Park * v94
            end

            workspace:BulkMoveTo(t4, t6, Enum.BulkMoveMode.FireCFrameChanged)
        end

        if v48 then
            v48.Show(false)
            v48.Line(false)
        end

        if Captain then
            Captain:Look(nil)
            Captain:Key(Poses.SitStare, 0.12)
            Captain:Kick("Waist", {
                -14, 0, 0
            })

            local v95 = Fx.Pour(D, Captain.Head, 0.35, 22, Color3.fromRGB(200, 236, 244))

            task.delay(2.4, function() -- line: 386
                -- upvalues: v95 (copy)
                v95.Rate = 5
            end)
        end

        p1.Rumble(Enum.HapticEffectType.GameplayCollision)
    end

    p1.At(Night + 13.2, v54, nil)

    v54 = function() -- line: 392
        -- upvalues: p1 (copy), Poses (copy), Captain (copy)
        if Captain then
            Captain:Key(Poses.Sit, 0.7, {
                Zeta = 0.9
            })
        end

        p1.PlayMusic("U15MusicNight", p1.Music * 0.6, 8, 0.8)
    end

    p1.At(Night + 13.6, v54, nil)

    v54 = function(p25) -- line: 398
        -- upvalues: Kit (copy), v6 (copy)
        local v96 = v6 + Vector3.new(0, 3, 0)

        return Kit.look(v96 + Vector3.new(-1.4, -0.5, -6.8 + 0.4 * Kit.smooth(p25 / 2)), v96 - Vector3.new(0, 0.3, 0)), 34
    end

    p1.Shot(Night + 13.649999999999999, v54)
    p1.Line(Night + 14, "U15VoCaptain05")
end
