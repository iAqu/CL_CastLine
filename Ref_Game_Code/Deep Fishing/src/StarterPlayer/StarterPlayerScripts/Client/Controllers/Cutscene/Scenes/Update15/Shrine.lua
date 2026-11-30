-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    JoJo = "Galaxy Rod",
    kkahtie = "Crystal Rod",
    mitex = "Emerald Rod",
    Captain = "Wooden Rod"
}
local v1 = Color3.fromRGB(70, 200, 255)
local v2 = Color3.fromRGB(255, 236, 120)
local v3 = Color3.fromRGB(170, 232, 255)
local v4 = Color3.fromRGB(120, 235, 120)
local v5 = Color3.fromRGB(190, 120, 255)
local v6 = Color3.fromRGB(200, 205, 210)
local t2 = {
    ClockTime = 14,
    Brightness = 2.4
}
local t3 = {
    Density = 0.24,
    Offset = 0.1,
    Haze = 1.2,
    Glare = 0,
    Color = Color3.fromRGB(226, 210, 190),
    Decay = Color3.fromRGB(150, 120, 100)
}
local t4 = {
    Saturation = 0.12,
    Contrast = 0.1,
    Brightness = 0.02,
    TintColor = Color3.fromRGB(255, 248, 236)
}
local t5 = {
    Density = 0.3,
    Offset = 0,
    Haze = 2,
    Glare = 0,
    Color = Color3.fromRGB(36, 26, 64),
    Decay = Color3.fromRGB(20, 12, 40)
}
local t6 = {
    Saturation = -0.1,
    Contrast = 0.28,
    Brightness = -0.14,
    TintColor = Color3.fromRGB(196, 170, 255)
}

return function(p1) -- line: 37
    -- upvalues: t1 (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy)
    local D, B, Kit, Fx = p1.D, p1.B, p1.Kit, p1.Fx
    local Poses, Set = p1.Poses, p1.Set
    local Shrine = B.Shrine
    local OFF_W2 = Set.Places.OFF_W2

    local function P(p2, p3, p4) -- line: 41
        -- upvalues: OFF_W2 (copy)
        return Vector3.new(p2, p3, p4) + OFF_W2
    end

    local Cast = p1.Cast
    local JoJo, kkahtie, mitex, Captain = Cast.JoJo, Cast.kkahtie, Cast.mitex, Cast.Captain
    local v7 = Vector3.new(-1354.46, 25.4, 178.46) + OFF_W2
    local t7 = {
        JoJo = Vector3.new(-1352, 16.82, 167.8) + OFF_W2,
        kkahtie = Vector3.new(-1347.2, 16.82, 166.6) + OFF_W2,
        mitex = Vector3.new(-1358.8, 16.82, 167) + OFF_W2,
        CaptainFrom = Vector3.new(-1337, 16.82, 155) + OFF_W2,
        CaptainMid = Vector3.new(-1354.8, 16.82, 161) + OFF_W2,
        Captain = Vector3.new(-1355, 16.82, 169.2) + OFF_W2
    }
    local t8 = {
        JoJo = JoJo,
        kkahtie = kkahtie,
        mitex = mitex
    }

    local function at(p5, p6, p7) -- line: 56
        -- upvalues: p1 (copy), Shrine (copy)
        p1.At(Shrine + p5, p6, p7)
    end

    local function shot(p8, p9) -- line: 59
        -- upvalues: p1 (copy), Shrine (copy)
        p1.Shot(Shrine + p8, p9)
    end

    local v8 = Set.W2 and Set.W2:FindFirstChild("SpiritOrb", true)

    Set = if not (v8 and v8:IsA("BasePart")) then nil else v8.CFrame

    local v9 = Fx.Part(D.Folder, {
        Name = "OrbHost",
        Transparency = 1,
        Size = Vector3.new(1, 1, 1),
        CFrame = CFrame.new(v7)
    })
    local v10 = Fx.Light(v9, v1, 26, 1.2)
    local v11 = Fx.Glow(D, v9, v1, 9, 3)
    local n1 = 0
    local n2 = 1

    p1.Every(function(p10) -- line: 70
        -- upvalues: Set (ref), v8 (copy), n1 (ref), n2 (ref)
        if not (v8 and Set and v8.Parent) then
            return
        end

        local v15 = Vector3.new(math.noise(p10 * 31, 1), math.noise(p10 * 29, 5), math.noise(p10 * 33, 9)) * n1

        v8.CFrame = (Set + v15 + Vector3.new(0, 1, 0) * math.sin(p10 * 1.8) * 0.25) * CFrame.Angles(0, p10 * 0.9 * n2, 0)
    end)

    local function orbFlare(p11, p12) -- line: 76
        -- upvalues: p1 (copy), D (copy), Fx (copy), v7 (copy), v10 (copy), v11 (copy)
        v10.Color = p11
        v10.Brightness = 6
        Fx.Tween(v10, 0.9, {
            Brightness = 1.2
        })
        v11.Color = ColorSequence.new(p11)
        Fx.Sparkle(D, v7, p11, 26, p12)
        Fx.Emit(D, v7, {
            Texture = Fx.TEX.Starburst,
            Color = ColorSequence.new(p11),
            Lifetime = NumberRange.new(0.35),
            Rotation = NumberRange.new(0, 360),
            Size = Fx.AK.Seq({
                { 0, 2 },
                {
                    1,
                    p12 * 14
                }
            }),
            Transparency = Fx.AK.Seq({
                { 0, 0.1 },
                { 1, 1 }
            })
        }, 1, 2)
        p1.Punch(0.12, 5, 0.35)
    end

    local TextLabel

    local function showTag(p13, p14, p15) -- line: 94
        -- upvalues: p1 (copy), D (copy), Fx (copy), TextLabel (ref)
        if not D.Gui or p1.Skipped() then
            return
        elseif TextLabel then
            TextLabel:Destroy()
        end

        local TextLabel2 = Instance.new("TextLabel")

        TextLabel2.Name = "AbilityTag"
        TextLabel2.BackgroundTransparency = 1
        TextLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
        TextLabel2.Position = UDim2.fromScale(0.5, 0.74)
        TextLabel2.Size = UDim2.fromScale(0.5, 0.075)
        TextLabel2.Font = Enum.Font.FredokaOne
        TextLabel2.TextScaled = true
        TextLabel2.Text = p13
        TextLabel2.TextColor3 = p14
        TextLabel2.ZIndex = 7
        TextLabel2.Parent = D.Gui
        D:Track(TextLabel2)

        local UIStroke = Instance.new("UIStroke")

        UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
        UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
        UIStroke.Thickness = 0.09
        UIStroke.Color = Color3.fromRGB(8, 8, 12)
        UIStroke.Parent = TextLabel2

        local UIScale = Instance.new("UIScale")

        UIScale.Scale = 1.5
        UIScale.Parent = TextLabel2
        Fx.Tween(UIScale, 0.22, {
            Scale = 1
        }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        TextLabel = TextLabel2
        task.delay(p15, function() -- line: 125
            -- upvalues: TextLabel2 (copy), UIStroke (copy), Fx (copy)
            if TextLabel2.Parent then
                Fx.Tween(TextLabel2, 0.3, {
                    TextTransparency = 1
                })
                Fx.Tween(UIStroke, 0.3, {
                    Transparency = 1
                })
                task.delay(0.35, function() -- line: 129
                    -- upvalues: TextLabel2 (copy)
                    TextLabel2:Destroy()
                end)
            end
        end)
    end

    local function v19() -- line: 136
        -- upvalues: p1 (copy), D (copy), Poses (copy), Captain (copy), v7 (copy), t7 (copy), t8 (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy)
        D:Sky(t2)
        D:Atmosphere(t3, 0.01)
        D:Light({
            ColorCorrection = {
                TintColor = t4.TintColor,
                Saturation = t4.Saturation,
                Brightness = t4.Brightness,
                Contrast = t4.Contrast
            },
            Bloom = {
                Intensity = 0.6,
                Size = 24,
                Threshold = 2
            }
        }, 0.01)
        p1.Grade(t4, 0.01)

        for v20, v21 in pairs(t8) do
            if v21 then
                v21:Stand(t7[v20], v7)
                v21:Rod(t1[v20])
                v21:Clip("Rod Idle", 0, 1, true, Enum.AnimationPriority.Idle)
                v21:Set(Poses.Standing)
                v21:Look(v7)
            end
        end

        if Captain then
            Captain:Stand(t7.CaptainFrom, t7.CaptainMid)
            Captain:Rod("Wooden Rod")
            Captain:Clip("Rod Idle", 0, 1, true, Enum.AnimationPriority.Idle)
        end
    end

    p1.At(Shrine + 0, v19, true)

    v19 = function() -- line: 157
        -- upvalues: p1 (copy), D (copy), Poses (copy), JoJo (copy)
        D:Fade(1, 0.3)
        p1.PlayMusic("U15MusicShrine", p1.Music, 0, 0.2)
        p1.Sfx("U15OrbCharge", 0.5, 1.5)
        p1.Sfx("U9Shimmer", 0.5, 1)

        if JoJo then
            JoJo:Key(Poses.Offer, 0.5, {
                Zeta = 0.7
            })
        end
    end

    p1.At(Shrine + 0, v19, nil)

    v19 = function(p16) -- line: 166
        -- upvalues: Kit (copy), JoJo (copy), v7 (copy), t7 (copy)
        local v23 = Kit.glide(p16, 1.3)
        local v24 = JoJo and JoJo:Eyes() or t7.JoJo + Vector3.new(0, 4.5, 0)
        local v25 = v24 + Vector3.new(2.2, 0.6, -4.5)

        return Kit.look(v25:Lerp(v25 + Vector3.new(-0.8, 0.3, 2.2), v23), v7:Lerp(v24, 0.25)) * Kit.handheld(p16, 0.6), 46 - 4 * v23
    end

    p1.Shot(Shrine + 0, v19)

    local function roll(p17, _, p19, p20, p21, p22, p23) -- line: 173
        -- upvalues: p1 (copy), Fx (copy), Poses (copy), Shrine (copy), v7 (copy), orbFlare (copy), showTag (copy)
        local function v26() -- line: 174
            -- upvalues: p17 (copy), p1 (copy), Poses (copy), v7 (copy)
            if p17 then
                p17:Key(Poses.Offer, 0.3, {
                    Zeta = 0.7
                })
                p17:Look(v7)
            end

            p1.Sfx("RodEquipShing", 0.4, 1.1)
        end

        p1.At(Shrine + p19, v26, nil)

        local v27 = p19 + 0.3

        local function v28() -- line: 181
            -- upvalues: p21 (copy), p1 (copy), orbFlare (copy)
            orbFlare(p21, 1)
            p1.Sfx("Magical_Pop", 0.6, 1)
            p1.Sfx("BrightPop", 0.5, 0.9)
        end

        p1.At(Shrine + v27, v28, nil)

        local v29 = p19 + 0.55

        local function v30() -- line: 186
            -- upvalues: p17 (copy), p20 (copy), p21 (copy), p22 (copy), p23 (copy), p1 (copy), Fx (copy), showTag (copy)
            if p17 then
                Fx.Reveal(p1, p20, p17, {
                    Level = 4
                })
                p23(p17)
            end

            showTag(p22, p21, 1.7)
            p1.Rumble(Enum.HapticEffectType.GameplayExplosion)
        end

        p1.At(Shrine + v29, v30, nil)
    end

    roll(JoJo, "JoJo", 0.75, "Thunder", v2, "THUNDER", function(p24) -- line: 196
        -- upvalues: p1 (copy), D (copy), Poses (copy)
        p24:Key(Poses.FistPump, 0.28, {
            Zeta = 0.5
        })
        D:Shake(0.012, 4)
        p1.Sfx("U10GenThunder", 0.6, 1.1)
    end)

    local function v31(p25) -- line: 201
        -- upvalues: Kit (copy), t7 (copy)
        local JoJo = t7.JoJo
        local v32 = Kit.glide(p25, 2.4000000000000004)
        local v35 = JoJo + Vector3.new(3.4 - 1.2 * v32, 2.2, 5.6 - 0.8 * v32)

        return Kit.look(v35, JoJo + Vector3.new(0, 4.4, 0)) * Kit.handheld(p25, 0.8), 52 + 6 * Kit.punch(p25, 0.06, 0.4)
    end

    p1.Shot(Shrine + 1.3, v31)
    p1.Line(Shrine + 1.3 + 0.5, "U15VoJojo01", 0.8)

    v31 = function() -- line: 208
        -- upvalues: Poses (copy), JoJo (copy)
        if JoJo then
            JoJo:Key(Poses.Cheer, 0.3, {
                Zeta = 0.5
            })
        end
    end

    p1.At(Shrine + 2.5, v31, nil)

    local v36

    local function v37() -- line: 215
        -- upvalues: p1 (copy), Poses (copy), t8 (copy), v36 (ref), v1 (copy)
        v36 = p1.Title("ROD ABILITIES", "NEW", v1)

        for _, v38 in pairs(t8) do
            if v38 then
                v38:Key(Poses.RodReady, 0.5)
            end
        end
    end

    p1.At(Shrine + 3.7, v37, nil)

    v37 = function(p26) -- line: 223
        -- upvalues: Kit (copy), OFF_W2 (copy), v7 (copy)
        local v39 = Kit.glide(p26, 2.5)
        local v40 = Vector3.new(-1353, 21.82, 170) + OFF_W2
        local v44 = Vector3.new(-1344 - 5 * v39, 19.42 + 2.2 * v39, 149 + 2 * v39) + OFF_W2

        return Kit.look(v44, v40:Lerp(v7, 0.35)), 54
    end

    p1.Shot(Shrine + 3.7, v37)

    v37 = function() -- line: 229
        -- upvalues: v36 (ref)
        if v36 then
            v36(0.3)
        end
    end

    p1.At(Shrine + 5.9, v37, nil)
    roll(kkahtie, "kkahtie", 6.1000000000000005, "Glacier", v3, "GLACIER", function(p27) -- line: 235
        -- upvalues: p1 (copy), Poses (copy)
        p27:Key(Poses.Shiver, 0.25, {
            Zeta = 0.5
        })
        p1.Sfx("U9Shimmer", 0.6, 1.3)
    end)

    v37 = function(p28) -- line: 239
        -- upvalues: Kit (copy), t7 (copy)
        local kkahtie = t7.kkahtie
        local v45 = -0.5 + 0.35 * Kit.glide(p28, 2.3999999999999995)
        local v48 = kkahtie + Vector3.new(math.sin(v45) * 6.4, 2.4, math.cos(v45) * 6.4)

        return Kit.look(v48, kkahtie + Vector3.new(0, 4.2, 0)) * Kit.handheld(p28, 0.6), 48
    end

    p1.Shot(Shrine + 6.2, v37)
    p1.Line(Shrine + 6.2 + 0.9, "U15VoKatie01")

    v37 = function() -- line: 246
        -- upvalues: Poses (copy), kkahtie (copy)
        if kkahtie then
            kkahtie:Key(Poses.Cheer, 0.3, {
                Zeta = 0.5
            })
        end
    end

    p1.At(Shrine + 7.2, v37, nil)

    local n3 = 1
    local n4 = 1
    local n5 = 1
    local n6 = 0
    local n7 = 1

    p1.Every(function(p29) -- line: 257
        -- upvalues: Kit (copy), mitex (copy), t7 (copy), n3 (ref), n4 (ref), n5 (ref), n6 (ref), n7 (ref)
        if not mitex then
            return
        end

        local v50 = math.clamp((p29 - n6) / n7, 0, 1)
        local v52 = n4 + (n5 - n4) * (if n5 > n4 then Kit.backOut(v50) else Kit.smooth(v50))

        if not (math.abs(v52 - n3) > 0.001) then
            return
        end

        n3 = v52
        mitex.Model:ScaleTo(n3)

        local v55 = mitex.Feet or CFrame.new(t7.mitex)

        mitex.Root.CFrame = v55 * CFrame.new(0, mitex.Height * n3, 0)
    end)

    local function Every() -- line: 270
        -- upvalues: p1 (copy), Poses (copy), mitex (copy)
        if mitex then
            mitex:Key(Poses.Offer, 0.3, {
                Zeta = 0.7
            })
        end

        p1.Sfx("RodEquipShing", 0.4, 1)
    end

    p1.At(Shrine + 8.5, Every, nil)

    Every = function() -- line: 276
        -- upvalues: p1 (copy), orbFlare (copy), v4 (copy)
        orbFlare(v4, 1)
        p1.Sfx("Magical_Pop", 0.6, 0.9)
    end

    p1.At(Shrine + 8.799999999999999, Every, nil)

    Every = function() -- line: 280
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), mitex (copy), t7 (copy), t8 (copy), showTag (copy), n3 (ref), n4 (ref), n5 (ref), n6 (ref), n7 (ref), v4 (copy)
        local v56 = n3
        local T = p1.Clock.T

        n4 = v56
        n5 = 2.2
        n6 = T
        n7 = 0.7
        showTag("GIANT", v4, 1.7)
        p1.Sfx("U11GenBigWhoosh", 0.6, 0.8)
        p1.Sfx("U9WoodCreak", 0.5, 0.7)
        Fx.Ripple(D, t7.mitex, 16, 0.7, v4)
        Fx.Mist(D, t7.mitex + Vector3.new(0, 1, 0), 1.4, Color3.fromRGB(226, 200, 170), 12)

        if mitex then
            mitex:Key(Poses.Giant, 0.5, {
                Zeta = 0.5
            })
        end

        for v57, v58 in pairs(t8) do
            if v58 and v57 ~= "mitex" and mitex then
                v58:Look(mitex.Head)
                v58:Key(Poses.LookUp, 0.4)
            end
        end
    end

    p1.At(Shrine + 9.1, Every, nil)

    Every = function() -- line: 297
        -- upvalues: p1 (copy), D (copy), Poses (copy), mitex (copy)
        D:Shake(0.014, 3)
        p1.Sfx("U11GenThud", 0.7, 0.8)

        if mitex then
            mitex:Key(Poses.LookHands, 0.6)
        end
    end

    p1.At(Shrine + 9.799999999999999, Every, nil)

    Every = function(p30) -- line: 304
        -- upvalues: Kit (copy), OFF_W2 (copy), t7 (copy)
        local mitex = t7.mitex
        local v59 = Kit.smooth((p30 - 0.5) / 1.2)
        local v62 = Vector3.new(-1345.4 + 0.8 * v59, 20.22 - 0.6 * v59, 175.5) + OFF_W2

        return Kit.look(v62, mitex + Vector3.new(3.5 - 2 * v59, 4.2 + 4.4 * v59, 0)) * Kit.handheld(p30, 0.6), 46 + 8 * v59
    end

    p1.Shot(Shrine + 8.6, Every)
    p1.Line(Shrine + 8.6 + 1.7, "U15VoMitex01")

    Every = function() -- line: 312
        -- upvalues: p1 (copy), Poses (copy), Captain (copy), v7 (copy), t8 (copy)
        p1.MusicTo(p1.Music * 0.6, 0.4)
        p1.Sfx("U15Footsteps", 0.6, 1)

        if Captain then
            Captain:Clip("rbxassetid://507777826", 0.15, 1.15, true, Enum.AnimationPriority.Movement)
            Captain:Key(Poses.Proud, 0.4)
            Captain:Look(v7)
        end

        for _, v65 in pairs(t8) do
            if v65 and Captain then
                v65:Look(Captain.Head)
                v65:Key(Poses.RodReady, 0.4)
            end
        end
    end

    p1.At(Shrine + 12, Every, nil)

    local t9 = {
        JoJo = Vector3.new(1.6, 0, -0.4),
        mitex = Vector3.new(-1.4, 0, -0.4)
    }

    p1.Every(function(p31) -- line: 328
        -- upvalues: Kit (copy), Shrine (copy), Captain (copy), v7 (copy), t7 (copy), t8 (copy), n3 (ref), t9 (copy)
        local v66 = p31 - Shrine - 12
        local v67, v68, v69

        if v66 < 0 or v66 > 3 then
            v69 = true
        elseif Captain then
            if v66 < 1.4 then
                v67 = t7.CaptainFrom:Lerp(t7.CaptainMid, Kit.window(v66, 0, 1.4))
                v68 = t7.CaptainMid
            else
                v67 = t7.CaptainMid:Lerp(t7.Captain, Kit.smooth((v66 - 1.4) / 1.1))
                v68 = v7
            end

            v69 = false
        else
            v69 = true
        end

        if v69 then
            return
        end

        if v66 < 2.5 then
            Captain:Stand(v67, if (v68 - v67).Magnitude > 0.5 then v68 else v7)
        end

        local v71 = Kit.smooth((v66 - 1.2) / 0.5)

        for v72, v73 in pairs(t9) do
            local v74 = t8[v72]

            if v74 and v66 < 2 then
                v74:Stand(t7[v72] + v73 * v71, v7)

                if v72 == "mitex" and n3 > 1.001 and v74.Feet then
                    v74.Root.CFrame = v74.Feet * CFrame.new(0, v74.Height * n3, 0)
                end
            end
        end
    end)

    local function Every2() -- line: 355
        -- upvalues: p1 (copy), Poses (copy), mitex (copy), n3 (ref), n4 (ref), n5 (ref), n6 (ref), n7 (ref)
        local v75 = n3
        local T = p1.Clock.T

        n4 = v75
        n5 = 1
        n6 = T
        n7 = 0.4
        p1.Sfx("Popping", 0.5, 1.2)

        if mitex then
            mitex:Key(Poses.RodReady, 0.4)
        end
    end

    p1.At(Shrine + 12.9, Every2, nil)

    Every2 = function() -- line: 362
        -- upvalues: p1 (copy), Poses (copy), Captain (copy), v7 (copy), t7 (copy)
        if Captain then
            Captain:Stop("rbxassetid://507777826", 0.2)
            Captain:Stand(t7.Captain, v7)
            Captain:Key(Poses.Halt, 0.35, {
                Zeta = 0.6
            })
        end

        p1.Sfx("U9BootThud", 0.6, 0.9)
    end

    p1.At(Shrine + 14.5, Every2, nil)

    Every2 = function(p32) -- line: 370
        -- upvalues: Kit (copy), OFF_W2 (copy), Captain (copy), t7 (copy)
        local v76 = if Captain then Captain:FeetPosition() else t7.CaptainMid
        local v77 = Kit.glide(p32, 2.5999999999999996)
        local v80 = Vector3.new(-1358.6 + 0.8 * v77, 20.22, 174.6 - 0.6 * v77) + OFF_W2

        return Kit.look(v80, v76 + Vector3.new(0, 4.4, 0)) * Kit.handheld(p32, 0.7), 46 - 6 * v77
    end

    p1.Shot(Shrine + 12, Every2)
    p1.Line(Shrine + 12 + 0.3, "U15VoCaptain01")

    local v81, v82

    local function Every3() -- line: 380
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), Captain (copy), v7 (copy), t8 (copy), v10 (copy), v11 (copy), n2 (ref), v81 (ref), v82 (ref), v5 (copy), t5 (copy), t6 (copy)
        p1.MusicTo(0, 0.5)
        v82 = p1.Sfx("U15OrbCharge", 0.9, 1)
        p1.Sfx("U9RumbleBuild", 0.7, 1)
        p1.Bed("Wind", 0.5, 0.6)
        D:Atmosphere(t5, 2.2)
        p1.Grade(t6, 2.2)
        v10.Color = v5
        v11.Color = ColorSequence.new(v5)
        Fx.Tween(v10, 2.6, {
            Brightness = 3,
            Range = 34
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        n2 = 6

        if Captain then
            Captain:Key(Poses.Rally, 0.6, {
                Zeta = 0.6
            })
            v81 = Fx.Charge(p1, "Celestial", Captain)
        end

        for _, v83 in pairs(t8) do
            if v83 then
                v83:Look(v7)
                v83:Key(Poses.Recoil, 0.8)
            end
        end
    end

    p1.At(Shrine + 14.6, Every3, nil)
    p1.Every(function(p33, _, p35) -- line: 402
        -- upvalues: D (copy), Fx (copy), Shrine (copy), v7 (copy), n1 (ref), v5 (copy)
        local v84 = p33 - Shrine - 14.6

        if v84 < 0 or v84 > 3.0000000000000018 then
            return
        end

        local v85 = v84 / 3.0000000000000018

        n1 = 0.5 * v85 * v85
        D:Shake(0.004 + 0.018 * v85 * v85, 6)

        if not (math.random() < p35 * (4 + 14 * v85)) then
            return
        end

        local v86 = math.random() * 3.141592653589793 * 2
        local v90 = v7 + Vector3.new(math.cos(v86) * 9, math.random() * 6 - 2, math.sin(v86) * 9)

        Fx.Bolt(D, v90, v7, v5, 0.25 + 0.3 * v85, 0.2)
    end)

    Every3 = function(p36) -- line: 416
        -- upvalues: Kit (copy), v7 (copy), t7 (copy)
        local Captain = t7.Captain
        local v91 = Kit.ease(p36 / 1.5999999999999996, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        local v94 = Captain + Vector3.new(1.5, 2.2 + 0.3 * v91, -12 + 3 * v91)

        return Kit.look(v94, Captain:Lerp(v7, 0.5 + 0.1 * v91) + Vector3.new(0, 1.5, 0)), 54 - 6 * v91
    end

    p1.Shot(Shrine + 14.6, Every3)

    Every3 = function() -- line: 422
        -- upvalues: p1 (copy)
        p1.Sfx("DivineChoir", 0.5, 1)
        p1.Sfx("U10GenThunder", 0.5, 0.8)
    end

    p1.At(Shrine + 15.5, Every3, nil)

    Every3 = function(p37) -- line: 426
        -- upvalues: Kit (copy), t7 (copy)
        local v95 = (t7.JoJo + t7.kkahtie) / 2 + Vector3.new(0, 4.3, 0)
        local v96 = Kit.glide(p37, 0.8000000000000007)

        return Kit.look(v95 + Vector3.new(-1.5 + v96, 0.2, 7.5 - v96), v95) * Kit.handheld(p37, 1.4), 40 - 3 * v96
    end

    p1.Shot(Shrine + 16.2, Every3)

    Every3 = function() -- line: 431
        -- upvalues: p1 (copy)
        p1.Sfx("U15Ooh", 0.5, 1)
    end

    p1.At(Shrine + 16.2, Every3, nil)

    Every3 = function(p38) -- line: 434
        -- upvalues: Kit (copy), v7 (copy)
        local v99 = p38 / 0.6000000000000014

        return Kit.look(v7 + Vector3.new(3 - v99, 1.6, -14.5 + 3 * v99), v7) * Kit.handheld(p38, 2.5), 40 - 8 * v99
    end

    p1.Shot(Shrine + 17, Every3)

    Every3 = function() -- line: 438
        -- upvalues: p1 (copy)
        p1.Sfx("TravelRiser", 0.6, 1.4)
    end

    p1.At(Shrine + 17, Every3, nil)
    p1.Flash(Shrine + 17.6, Color3.new(1, 1, 1), 0.08, 0.35)

    Every3 = function() -- line: 443
        -- upvalues: p1 (copy), D (copy), Poses (copy), t8 (copy), v10 (copy), v11 (copy), n1 (ref), n2 (ref), v81 (ref), v82 (ref), v1 (copy), t3 (copy), t4 (copy)
        if v81 then
            v81(false)
        end

        if v82 then
            v82:Stop()
        end

        p1.Unbed("Wind", 0.05)

        for _, v102 in ipairs({ "U9RumbleBuild", "DivineChoir", "TravelRiser" }) do
            local v103 = game:GetService("SoundService"):FindFirstChild(v102)

            if v103 and v103:IsA("Sound") and v103:GetAttribute(p1.SceneSound) then
                v103:Stop()
            end
        end

        D:Atmosphere(t3, 0.01)
        p1.Grade(t4, 0.01)
        n1 = 0
        n2 = 0.4
        v10.Color = v1
        v10.Brightness = 1
        v10.Range = 26
        v11.Color = ColorSequence.new(v1)

        for _, v104 in pairs(t8) do
            if v104 then
                v104:Key(Poses.RodReady, 0.5)
            end
        end
    end

    p1.At(Shrine + 17.6, Every3, true)

    Every3 = function(_) -- line: 471
        -- upvalues: Kit (copy), v7 (copy), t7 (copy)
        local Captain = t7.Captain

        return Kit.look(Captain + Vector3.new(5.5, 2.2, -10.5), Captain:Lerp(v7, 0.4) + Vector3.new(0, 2.4, 0)), 46
    end

    p1.Shot(Shrine + 17.6, Every3)

    Every3 = function() -- line: 475
        -- upvalues: p1 (copy), D (copy), Fx (copy), OFF_W2 (copy), v7 (copy)
        local v105 = v7 - Vector3.new(0, 1.6, 0)

        Fx.Plip(D, Vector3.new(-1354.46, 21.5, 178.46) + OFF_W2)
        Fx.Emit(D, v105, Fx.AK.With(Fx.AK.Drop(Color3.fromRGB(200, 236, 255)), {
            Acceleration = Vector3.new(0, -30, 0),
            Lifetime = NumberRange.new(0.4),
            Size = Fx.AK.Seq({
                { 0, 0.45 },
                { 1, 0.3 }
            })
        }), 1, 2)
        p1.Sfx("U15Plip", 8, 1)
    end

    p1.At(Shrine + 18.2, Every3, nil)

    Every3 = function() -- line: 485
        -- upvalues: p1 (copy), showTag (copy), v6 (copy)
        showTag("SPLASH  ·  Common", v6, 2.2)
        p1.Sfx("U15Fizzle", 0.7, 1)
    end

    p1.At(Shrine + 18.65, Every3, nil)

    Every3 = function() -- line: 489
        -- upvalues: Poses (copy), Captain (copy)
        if Captain then
            Captain:Key(Poses.Shrug, 0.7, {
                Zeta = 0.8
            })
        end
    end

    p1.At(Shrine + 18.7, Every3, nil)

    Every3 = function(p40) -- line: 494
        -- upvalues: Kit (copy), t7 (copy)
        local v106 = t7.Captain + Vector3.new(0, 5, 0)

        return Kit.look(v106 + Vector3.new(3.8, 0.4, 7.6), v106 - Vector3.new(0, 0.5, 0)), 34 - 2 * Kit.smooth(p40 / 1.4)
    end

    p1.Shot(Shrine + 19, Every3)
    p1.Line(Shrine + 19.2 + 0.15, "U15VoCaptain02")

    Every3 = function() -- line: 499
        -- upvalues: Captain (copy), v7 (copy)
        if Captain then
            Captain:Look(v7)
        end
    end

    p1.At(Shrine + 19.2, Every3, nil)

    Every3 = function(_) -- line: 504
        -- upvalues: Kit (copy), t7 (copy), t9 (copy)
        local v107 = t7.mitex + t9.mitex + Vector3.new(0, 4.6, 0)

        return Kit.look(v107 + Vector3.new(-1.2, 0.2, 5.2), v107), 34
    end

    p1.Shot(Shrine + 20.35, Every3)

    Every3 = function() -- line: 508
        -- upvalues: p1 (copy), Poses (copy), mitex (copy), Captain (copy), t7 (copy), t9 (copy)
        if mitex then
            mitex:Key(Poses.Neutral, 0.4, {
                Zeta = 0.6
            })

            local v108 = t7.mitex + t9.mitex + Vector3.new(0, 4.6, 0) + Vector3.new(-1.2, 0.2, 5.2)

            if Captain then
                v108 = v108:Lerp(Captain.Head.Position, 0.3)
            end

            mitex:Look(v108)
        end

        p1.PlayMusic("U15MusicShrine", p1.Music * 0.8, 20, 0.4)
    end

    p1.At(Shrine + 20.35, Every3, nil)
    p1.Line(Shrine + 20.5 + 0.1, "U15VoMitex02", 1.3)
end
