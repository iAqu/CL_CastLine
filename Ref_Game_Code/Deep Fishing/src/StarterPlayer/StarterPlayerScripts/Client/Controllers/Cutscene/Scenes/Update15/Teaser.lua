-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local v1 = Color3.fromRGB(255, 214, 110)
local v2 = Color3.fromRGB(86, 44, 150)
local v3 = Color3.fromRGB(255, 214, 110)
local v4 = Color3.fromRGB(110, 76, 50)
local t1 = {
    ClockTime = 6.5,
    Brightness = 2.2,
    OutdoorAmbient = Color3.fromRGB(150, 130, 140)
}
local t2 = {
    Density = 0.3,
    Offset = 0.12,
    Haze = 1.6,
    Glare = 0.2,
    Color = Color3.fromRGB(255, 206, 170),
    Decay = Color3.fromRGB(190, 120, 110)
}
local t3 = {
    Saturation = 0.14,
    Contrast = 0.1,
    Brightness = 0.02,
    TintColor = Color3.fromRGB(255, 240, 224)
}

return function(p1) -- line: 29
    -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy), t1 (copy), t2 (copy), t3 (copy)
    local D, B, Kit, Fx = p1.D, p1.B, p1.Kit, p1.Fx
    local Poses, Set = p1.Poses, p1.Set
    local Teaser = B.Teaser
    local OFF_W1 = Set.Places.OFF_W1

    local function P(p2, p3, p4) -- line: 33
        -- upvalues: OFF_W1 (copy)
        return Vector3.new(p2, p3, p4) + OFF_W1
    end

    local function at(p5, p6, p7) -- line: 36
        -- upvalues: p1 (copy), Teaser (copy)
        p1.At(Teaser + p5, p6, p7)
    end

    local function shot(p8, p9) -- line: 39
        -- upvalues: p1 (copy), Teaser (copy)
        p1.Shot(Teaser + p8, p9)
    end

    local Captain = p1.Cast.Captain
    local t4 = {
        JoJo = p1.Cast.JoJo,
        kkahtie = p1.Cast.kkahtie,
        mitex = p1.Cast.mitex
    }
    local v5
    local v6 = Vector3.new(-680.3, 18.2, -340) + OFF_W1
    local v7 = Vector3.new(-680.3, 18.2, -250) + OFF_W1
    local v8 = Vector3.new(-680.3, 18.2, -291) + OFF_W1
    local t5 = {
        JoJo = Vector3.new(-677.2, 18.2, -254) + OFF_W1,
        kkahtie = Vector3.new(-683.9, 18.2, -251.5) + OFF_W1,
        mitex = Vector3.new(-679.4, 18.2, -248) + OFF_W1,
        Hero = Vector3.new(-681.9, 18.2, -257) + OFF_W1
    }
    local t6 = {
        JoJo = Vector3.new(-677.1, 18.2, -283.6) + OFF_W1,
        kkahtie = Vector3.new(-684, 18.2, -283) + OFF_W1,
        mitex = Vector3.new(-679.2, 18.2, -280.6) + OFF_W1,
        Hero = Vector3.new(-681.6, 18.2, -284.4) + OFF_W1
    }
    local t7 = {
        Captain = Vector3.new(-677.2, 18.2, -291.4) + OFF_W1,
        mitex = Vector3.new(-679, 18.2, -292.2) + OFF_W1,
        JoJo = Vector3.new(-680.8, 18.2, -291.6) + OFF_W1,
        kkahtie = Vector3.new(-682.6, 18.2, -290.2) + OFF_W1,
        Hero = Vector3.new(-684.4, 18.2, -291.4) + OFF_W1
    }
    local v9 = Vector3.new(-675.9, 18.2, -290.9) + OFF_W1
    local v10 = Vector3.new(-682.2, 18.2, -291.6) + OFF_W1
    local v11 = Fx.Part(D.Folder, {
        Name = "CrewPole",
        Size = Vector3.new(11, 0.5, 0.5),
        Shape = Enum.PartType.Cylinder,
        Color = v4,
        Material = Enum.Material.Wood,
        CFrame = CFrame.new(v9 + Vector3.new(0, 5.5, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)
    })
    local v12 = Fx.Part(D.Folder, {
        Name = "CrewPoleKnob",
        Size = Vector3.new(0.9, 0.9, 0.9),
        Shape = Enum.PartType.Ball,
        Color = v3,
        Material = Enum.Material.SmoothPlastic,
        CFrame = CFrame.new(v9 + Vector3.new(0, 11, 0))
    })
    local v13 = Fx.Part(D.Folder, {
        Name = "CrewFlag",
        Size = Vector3.new(0.05, 4.4, 0.12),
        Color = v2,
        Material = Enum.Material.Fabric,
        CFrame = CFrame.new(v9)
    })
    local v14 = Fx.Part(D.Folder, {
        Name = "CrewFlagBand",
        Size = Vector3.new(0.05, 0.7, 0.14),
        Color = v3,
        Material = Enum.Material.Fabric,
        CFrame = CFrame.new(v9)
    })

    v11.Parent = nil
    v12.Parent = nil
    v13.Parent = nil
    v14.Parent = nil

    local n1 = 0
    local n2 = 0

    p1.Every(function(p10) -- line: 78
        -- upvalues: v9 (copy), v13 (copy), v14 (copy), n1 (ref), n2 (ref)
        if v13.Parent then
            local v16 = math.max(n1 * 7, 0.05)
            local v17 = v9 + Vector3.new(0, 1, 0) * (n2 * 5.3999999999999995 + 3)
            local v19 = math.sin(p10 * 3.1) * 0.1 * n1
            local v20 = CFrame.new(v17) * CFrame.Angles(0, v19 + 3.490658503988659, 0) * CFrame.new(v16 / 2 + 0.25, 0, 0)

            v13.Size = Vector3.new(v16, 4.4, 0.12)
            v13.CFrame = v20
            v14.Size = Vector3.new(v16, 0.7, 0.16)
            v14.CFrame = v20 * CFrame.new(0, 0.8800000000000001, 0)
        end
    end)

    local function each(p11) -- line: 92
        -- upvalues: t4 (copy), v5 (ref)
        for v21, v22 in pairs(t4) do
            if v22 then
                p11(v21, v22)
            end
        end

        if v5 then
            p11("Hero", v5)
        end
    end

    p1.Dip(Teaser + 0, 0.4, 0.7)

    local function v23() -- line: 104
        -- upvalues: p1 (copy), D (copy), Poses (copy), Captain (copy), v5 (ref), v6 (copy), v8 (copy), t5 (copy), v11 (copy), v12 (copy), each (copy), t1 (copy), t2 (copy), t3 (copy)
        v5 = p1.Hero()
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
                Intensity = 0.9,
                Size = 24,
                Threshold = 1.1
            }
        }, 0.01)
        p1.Grade(t3, 0.01)

        local DockLantern = D.Folder:FindFirstChild("DockLantern")

        if DockLantern then
            DockLantern:Destroy()
        end

        local Folder, Folder2 = D.Folder, D.Folder

        v11.Parent = Folder
        v12.Parent = Folder2

        if Captain then
            Captain:StopClips(0)
            Captain:Rest(0)
            Captain:Look(nil)
            Captain:Stand(v8, v6)
            Captain:Set(Poses.Proud)
            Captain:Clip("Rod Idle", 0, 1, true, Enum.AnimationPriority.Idle)

            local BobberRig = Captain.BobberRig

            if BobberRig then
                BobberRig.Show(false)
                BobberRig.Line(false)
            end
        end

        each(function(p12, p13) -- line: 129
            -- upvalues: Poses (copy), v8 (copy), t5 (copy)
            p13:StopClips(0)
            p13:Rest(0)
            p13:Look(nil)
            p13:Stand(t5[p12], v8)
            p13:Set(Poses.RodReady)
            p13:Clip("Rod Idle", 0, 1, true, Enum.AnimationPriority.Idle)
        end)
    end

    p1.At(Teaser + 0, v23, true)

    local function v25() -- line: 138
        -- upvalues: p1 (copy)
        p1.Unbed("U9WaterPour", 0.2)
        p1.PlayMusic("U15MusicCrews", p1.Music, 0, 0.8)
        p1.Bed("U15PierSwell", 0.2, 0.6)
    end

    p1.At(Teaser + 0, v25, nil)

    local function v26() -- line: 143
        -- upvalues: p1 (copy)
        p1.TimeCard("NEXT WEEK...", 0, 1.5)
        p1.Sfx("U10GenShipHorn", 0.6, 1)
        p1.Sfx("U15SailFill", 0.5, 1)
    end

    p1.At(Teaser + 0.4, v26, nil)

    local function v27() -- line: 148
        -- upvalues: p1 (copy), Poses (copy), Captain (copy)
        if Captain then
            Captain:Key(Poses.HatLook, 0.5, {
                Zeta = 0.7
            })
        end

        p1.Sfx("U15ShipBell", 0.5, 1)
    end

    p1.At(Teaser + 1.5, v27, nil)

    local function v28(p14) -- line: 154
        -- upvalues: Kit (copy), OFF_W1 (copy)
        local v29 = Kit.glide(p14, 2.4)

        return Kit.look(Vector3.new(-684.6 + 1.2 * v29, 21.2 + 0.5 * v29, -279.5 - 2.5 * v29) + OFF_W1, Vector3.new(-679.6, 22.2, -300) + OFF_W1), 50 - 4 * v29
    end

    p1.Shot(Teaser + 0, v28)

    local function v33() -- line: 159
        -- upvalues: p1 (copy), Poses (copy), Captain (copy), v7 (copy), v8 (copy)
        if Captain then
            Captain:Stand(v8, v7)
            Captain:Key(Poses.Rally, 0.3, {
                Zeta = 0.55
            })
        end

        p1.Sfx("U15Whistle", 0.8, 1)
    end

    p1.At(Teaser + 2.4, v33, nil)

    local function v34() -- line: 166
        -- upvalues: p1 (copy), Poses (copy), each (copy)
        p1.Sfx("U15Footsteps", 0.7, 1.25)
        each(function(_, p16) -- line: 168
            -- upvalues: Poses (copy)
            p16:Clip("rbxassetid://507777826", 0.1, 1.7, true, Enum.AnimationPriority.Movement)
            p16:Key(Poses.RodReady, 0.2)
        end)
    end

    p1.At(Teaser + 2.5, v34, nil)

    local t8 = {
        JoJo = 0,
        kkahtie = 0.18,
        mitex = 0.42,
        Hero = 0.1
    }

    p1.Every(function(p17) -- line: 174
        -- upvalues: p1 (copy), Kit (copy), Poses (copy), Teaser (copy), Captain (copy), v8 (copy), t5 (copy), t6 (copy), each (copy), t8 (copy)
        local v35 = p17 - Teaser - 2.5

        if not (v35 < 0 or v35 > 2.6) then
            each(function(p18, p19) -- line: 179
                -- upvalues: p17 (copy), v35 (copy), p1 (copy), Kit (copy), Poses (copy), Captain (copy), v8 (copy), t5 (copy), t6 (copy), t8 (copy)
                local v36 = Kit.window(v35 - t8[p18], 0, 2)

                if v36 < 1 then
                    p19:Stand(t5[p18]:Lerp(t6[p18], v36) + Vector3.new(0, 1, 0) * math.abs((math.sin(p17 * 11 + t8[p18] * 9))) * 0.12, t6[p18] - Vector3.new(0, 0, 4))
                elseif not p19.Arrived then
                    p19.Arrived = true
                    p19:Stop("rbxassetid://507777826", 0.15)
                    p19:Stand(t6[p18], v8)
                    p19:Key(Poses.RodReady, 0.3, {
                        Zeta = 0.6
                    })

                    if Captain then
                        p19:Look(Captain.Head)
                    end

                    p1.Sfx("U9BootThud", 0.35, 1.1)
                end
            end)
        end
    end)

    local function v41(p20) -- line: 196
        -- upvalues: Kit (copy), OFF_W1 (copy)
        local v42 = Kit.glide(p20, 2.4)

        return Kit.look(Vector3.new(-681.6, 19.3 + 0.4 * v42, -288.2 + 0.8 * v42) + OFF_W1, Vector3.new(-680.4, 21.4, -270) + OFF_W1) * Kit.handheld(p20, 0.8), 52
    end

    p1.Shot(Teaser + 2.4, v41)

    local function v45() -- line: 201
        -- upvalues: D (copy), Poses (copy), Captain (copy), v13 (copy), v14 (copy)
        if Captain then
            Captain:Stop("Rod Idle", 0.15)
            Captain:Look(nil)
            Captain:Key(Poses.Shout, 0.3, {
                Zeta = 0.6
            })
        end

        local Folder, Folder2 = D.Folder, D.Folder

        v13.Parent = Folder
        v14.Parent = Folder2
    end

    p1.At(Teaser + 4.8, v45, nil)
    p1.Line(Teaser + 4.8 + 0.2, "U15VoCaptain06")

    local function v46() -- line: 210
        -- upvalues: Poses (copy), Captain (copy)
        if Captain then
            Captain:Key(Poses.Rally, 0.35, {
                Zeta = 0.5
            })
        end
    end

    p1.At(Teaser + 5.5, v46, nil)

    local function v47() -- line: 215
        -- upvalues: p1 (copy)
        p1.Sfx("U15Flag", 0.9, 1)
        p1.Sfx("U11GenBigWhoosh", 0.4, 1.2)
    end

    p1.At(Teaser + 5.7, v47, nil)
    p1.Every(function(p21) -- line: 219
        -- upvalues: Kit (copy), Teaser (copy), n1 (ref), n2 (ref)
        local v48 = p21 - Teaser - 5.7

        n2 = Kit.ease(v48 / 1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        n1 = Kit.ease((v48 - 0.5) / 0.7, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

        if v48 < 0 then
            n2 = 0
            n1 = 0
        end
    end)

    local function v49(p22) -- line: 227
        -- upvalues: Kit (copy), OFF_W1 (copy), v8 (copy), v9 (copy)
        local v50 = Kit.glide(p22, 2.8)
        local v51 = v8 + Vector3.new(0, 4.6, 0)

        return Kit.look(Vector3.new(-678.4 - 0.4 * v50, 21.5 - 1.4 * v50, -285.4 + 0.4 * v50) + OFF_W1, v51:Lerp(v9 + Vector3.new(0, 12, 0), 0.5 * Kit.smooth((p22 - 0.9) / 1.2))) * Kit.handheld(p22, 0.6), 44 + 8 * Kit.smooth((p22 - 0.9) / 1.2)
    end

    p1.Shot(Teaser + 4.8, v49)

    local function v55() -- line: 233
        -- upvalues: Poses (copy), Captain (copy), v6 (copy), t7 (copy), each (copy)
        if Captain then
            Captain:Look(nil)
            Captain:Stand(t7.Captain, v6)
            Captain:Key(Poses.Rally, 0.2)
        end

        each(function(p23, p24) -- line: 239
            -- upvalues: v6 (copy), t7 (copy)
            p24:Look(nil)
            p24:Stand(t7[p23], v6)
        end)
    end

    p1.At(Teaser + 7.6, v55, true)

    local function v57() -- line: 244
        -- upvalues: p1 (copy), Poses (copy), each (copy), t8 (copy)
        p1.Sfx("U15Cheer", 0.7, 1)

        local t9 = {
            JoJo = Poses.FistPump,
            kkahtie = Poses.Cheer,
            mitex = Poses.Salute,
            Hero = Poses.FistPump
        }

        each(function(p25, p26) -- line: 247
            -- upvalues: t9 (copy), p1 (copy), t8 (copy)
            task.delay(t8[p25] * 0.6, function() -- line: 248
                -- upvalues: p25 (copy), p26 (copy), t9 (copy), p1 (copy)
                if not p1.Skipped() then
                    p26:Key(t9[p25], 0.3, {
                        Zeta = 0.45
                    })
                end
            end)
        end)
    end

    p1.At(Teaser + 7.699999999999999, v57, nil)

    local v58

    local function v59() -- line: 256
        -- upvalues: p1 (copy), v58 (ref), v1 (copy)
        v58 = p1.Title("CREWS · NEXT WEEK", "COMING IN NEXT WEEK'S UPDATE", v1)
        p1.Sfx("U11GenSlowBoom", 0.6, 1)
        p1.Sfx("U15ShipBell", 0.5, 1.1)
        p1.Rumble(Enum.HapticEffectType.GameplayCollision)
    end

    p1.At(Teaser + 8, v59, nil)

    local function v60(p27) -- line: 262
        -- upvalues: Kit (copy), OFF_W1 (copy)
        local v61 = Kit.glide(p27, 2.5)

        return Kit.look(Vector3.new(-680.4 - 0.8 * v61, 20.4 + 1.3 * v61, -304.5 + 2.2 * v61) + OFF_W1, Vector3.new(-680.2, 23.2 + 0.4 * v61, -289) + OFF_W1), 50 - 3 * v61
    end

    p1.Shot(Teaser + 7.6, v60)

    local function v67() -- line: 267
        -- upvalues: v58 (ref)
        if v58 then
            v58(0.25)
        end
    end

    p1.At(Teaser + 9.85, v67, nil)

    local function v68() -- line: 272
        -- upvalues: p1 (copy), Poses (copy), Captain (copy), t4 (copy), v6 (copy), v10 (copy), each (copy)
        local mitex = t4.mitex

        each(function(_, p29) -- line: 274
            p29:Rod(nil)
        end)

        if t4.JoJo then
            t4.JoJo:Stand(v10, v6)
        end

        if Captain then
            Captain:Rod(nil)
        end

        if mitex then
            mitex:Key(Poses.Neutral, 0.4, {
                Zeta = 0.7
            })

            if Captain then
                mitex:Look(Captain.Head)
                Captain:Key(Poses.Neutral, 0.4, {
                    Zeta = 0.7
                })
                Captain:Look(mitex.Head)
            end
        end

        p1.MusicTo(p1.Music * 0.55, 0.3)
    end

    p1.At(Teaser + 10.1, v68, nil)

    local function v69() -- line: 293
        -- upvalues: p1 (copy), Poses (copy), Captain (copy)
        if Captain then
            Captain:Key(Poses.HatLook, 0.22, {
                Zeta = 0.5
            })
            p1.Sfx("WindWoosh", 0.3, 1.5)
        end
    end

    p1.At(Teaser + 11.35, v69, nil)

    local function v70(p30) -- line: 299
        -- upvalues: Kit (copy), OFF_W1 (copy)
        local v71 = Kit.smooth(p30 / 1.6)

        return Kit.look(Vector3.new(-678.1, 22.3, -300.6 + 0.6 * v71) + OFF_W1, Vector3.new(-678.1, 22.4, -291.8) + OFF_W1), 30 - v71
    end

    p1.Shot(Teaser + 10.1, v70)
    p1.Line(Teaser + 10.1 + 0.25, "U15VoMitex03", 1.2)

    local function v73() -- line: 304
        -- upvalues: p1 (copy)
        p1.MusicTo(p1.Music, 0.3)
    end

    p1.At(Teaser + 11.6, v73, nil)
end
