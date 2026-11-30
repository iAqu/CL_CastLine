-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Hero = 1.05,
    kkahtie = 1.4,
    JoJo = 1.75
}
local v1 = Color3.fromRGB(255, 214, 110)
local v2 = Color3.fromRGB(86, 44, 150)
local v3 = Color3.fromRGB(255, 214, 110)
local v4 = Vector2.new(0, 18.2)
local t2 = {
    ClockTime = 6.7,
    Brightness = 2.3,
    OutdoorAmbient = Color3.fromRGB(150, 132, 140)
}
local t3 = {
    Density = 0.28,
    Offset = 0.12,
    Haze = 1.5,
    Glare = 0.2,
    Color = Color3.fromRGB(255, 210, 176),
    Decay = Color3.fromRGB(190, 124, 112)
}
local t4 = {
    Saturation = 0.14,
    Contrast = 0.1,
    Brightness = 0.02,
    TintColor = Color3.fromRGB(255, 242, 226)
}

return function(p1) -- line: 35
    -- upvalues: t1 (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), t2 (copy), t3 (copy), t4 (copy)
    local D, B, Kit, Fx = p1.D, p1.B, p1.Kit, p1.Fx
    local Poses, Set, Crew = p1.Poses, p1.Set, p1.Crew
    local CrewUp = B.CrewUp
    local OFF_W1 = Set.Places.OFF_W1

    local function at(p2, p3, p4) -- line: 39
        -- upvalues: p1 (copy), CrewUp (copy)
        p1.At(CrewUp + p2, p3, p4)
    end

    local function shot(p5, p6) -- line: 42
        -- upvalues: p1 (copy), CrewUp (copy)
        p1.Shot(CrewUp + p5, p6)
    end

    local Captain, Chef = p1.Cast.Captain, p1.Cast.Chef
    local t5 = {
        JoJo = p1.Cast.JoJo,
        kkahtie = p1.Cast.kkahtie,
        mitex = p1.Cast.mitex
    }
    local v5
    local Places = Set.Places
    local v6 = Places.SHIP + OFF_W1

    local function deck(p7, p8) -- line: 52
        -- upvalues: Places (copy), v6 (copy)
        return (v6 * CFrame.new(p7, Places.SHIP_MAIN, p8)).Position
    end

    local function L(p9, p10, p11) -- line: 55
        -- upvalues: Places (copy), v6 (copy)
        local Position = (v6 * CFrame.new(p9, Places.SHIP_MAIN, p11)).Position

        return (Vector3.new(Position.X, Position.Y + p10, Position.Z))
    end

    local t6 = {
        Hero = (v6 * CFrame.new(-6.5, Places.SHIP_MAIN, 4)).Position,
        kkahtie = (v6 * CFrame.new(-2.2, Places.SHIP_MAIN, 1.8)).Position,
        JoJo = (v6 * CFrame.new(2.4, Places.SHIP_MAIN, 2.4)).Position,
        mitex = (v6 * CFrame.new(6.7, Places.SHIP_MAIN, 4.8)).Position
    }
    local Position = (v6 * CFrame.new(0, Places.SHIP_QUARTER, 13.2)).Position
    local Position2 = (v6 * CFrame.new(v4.X, 30.4, v4.Y)).Position

    local function each(p12) -- line: 68
        -- upvalues: t5 (copy), v5 (ref)
        for v8, v9 in pairs(t5) do
            if v9 then
                p12(v8, v9)
            end
        end

        if v5 then
            p12("Hero", v5)
        end
    end

    local function capHand() -- line: 78
        -- upvalues: Captain (copy), Position (copy)
        local v10 = Captain and Captain.Model:FindFirstChild("RightHand")

        if v10 then
            return v10.Position
        end

        return Position + Vector3.new(0, 4, 0)
    end

    local v11 = Fx.Part(D.Folder, {
        Name = "CrewFlag",
        Size = Vector3.new(0.05, 3.6, 0.12),
        Color = v2,
        Material = Enum.Material.Fabric,
        CFrame = CFrame.new(Position2)
    })
    local v12 = Fx.Part(D.Folder, {
        Name = "CrewFlagBand",
        Size = Vector3.new(0.05, 0.6, 0.14),
        Color = v3,
        Material = Enum.Material.Fabric,
        CFrame = CFrame.new(Position2)
    })

    p1.Props = p1.Props or {}
    p1.Props.Flag = { v11, v12 }

    local n1 = 0
    local n2 = 0

    p1.Every(function(p13) -- line: 88
        -- upvalues: Kit (copy), CrewUp (copy), v6 (copy), v11 (copy), v12 (copy), n1 (ref), n2 (ref), v4 (copy)
        local v13 = p13 - CrewUp - 5.4

        n1 = if v13 < 0 then 0 else Kit.ease(v13 / 1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        n2 = if v13 < 0 then 0 else Kit.ease((v13 - 0.45) / 0.7, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

        if v11.Parent then
            local v15 = math.max(n2 * 6, 0.05)
            local v17 = math.sin(p13 * 3.1) * 0.08 * n2
            local v18 = v6 * CFrame.new(v4.X, n1 * 7.799999999999997 + 22.6, 17.5) * CFrame.Angles(0, 3.141592653589793 + v17, 0) * CFrame.new(v15 / 2 + 0.95, 0, 0)

            v11.Size = Vector3.new(v15, 3.6, 0.12)
            v11.CFrame = v18
            v12.Size = Vector3.new(v15, 0.7, 0.16)
            v12.CFrame = v18 * CFrame.new(0, 0.7200000000000001, 0)
            v11.LocalTransparencyModifier = n1 <= 0 and 1 or 0
            v12.LocalTransparencyModifier = v11.LocalTransparencyModifier
        end
    end)

    local function v19() -- line: 107
        -- upvalues: p1 (copy), D (copy), Poses (copy), Crew (copy), Captain (copy), Chef (copy), v5 (ref), t6 (copy), Position (copy), each (copy), t2 (copy), t3 (copy), t4 (copy)
        v5 = p1.Hero()
        p1.HeroEntry = v5
        D:SetTimeScale(1)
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
                Intensity = 0.8,
                Size = 24,
                Threshold = 2
            }
        }, 0.01)
        p1.Grade(t4, 0.01)

        for _, v20 in ipairs(p1.Props.Flag) do
            v20.Parent = D.Folder
        end

        if Chef then
            Chef:Park()
        end

        if Captain then
            Captain:StopClips(0)
            Captain:Rest(0)
            Captain:Rod(nil)
            Captain:Stand(Position, t6.JoJo)
            Captain:Set(Poses.Proud)
            Captain:Look(nil)
        end

        each(function(p14, p15) -- line: 129
            -- upvalues: Poses (copy), Crew (copy), Captain (copy), t6 (copy), Position (copy)
            p15:StopClips(0)
            p15:Rest(0)

            if p14 ~= "Hero" then
                p15:Rod(nil)
            end

            p15:Stand(t6[p14], Position)
            p15:Set(Poses.Neutral)

            if Captain then
                p15:Look(Captain.Head)
            end

            Crew.Unhat(p15)
        end)

        if not (v5 and v5.RodModel) then
            return
        end

        v5.RodModel.Parent = nil
        v5:Stop("Rod Idle", 0)
    end

    p1.At(CrewUp + 0, v19, true)

    local function v22() -- line: 147
        -- upvalues: p1 (copy), D (copy)
        D:Fade(1, 0.35)
        p1.PlayMusic("U15MusicCrews", p1.Music, 0, 0.3)
        p1.Bed("U15PierSwell", 0.2, 0.5)
        p1.Sfx("U15ShipBell", 0.35, 1.1)
    end

    p1.At(CrewUp + 0, v22, nil)
    p1.Line(CrewUp + 0.45, "U16VoCaptain01")

    local function v23() -- line: 154
        -- upvalues: Poses (copy), Captain (copy)
        if Captain then
            Captain:Key(Poses.Rally, 0.35, {
                Zeta = 0.55
            })
        end
    end

    p1.At(CrewUp + 0.45, v23, nil)

    for v24, v25 in pairs(t1) do
        local v26 = v25 - 0.18

        local function v27() -- line: 160
            -- upvalues: Poses (copy), Captain (copy), t5 (copy), v5 (ref), v24 (copy)
            local v28 = if v24 == "Hero" then v5 else t5[v24]

            if not (Captain and v28) then
                return
            end

            Captain:Look(v28.Head)
            Captain:Key(Poses.Throw, 0.18, {
                Zeta = 0.6
            })
        end

        p1.At(CrewUp + v26, v27, nil)

        local function v29() -- line: 167
            -- upvalues: p1 (copy), Poses (copy), Crew (copy), Captain (copy), t5 (copy), v5 (ref), Position (copy), v24 (copy)
            local v30 = if v24 == "Hero" then v5 else t5[v24]

            if not v30 then
                return
            end

            local Toss = Crew.Toss
            local T = p1.Clock.T
            local v31 = Captain and Captain.Model:FindFirstChild("RightHand")

            Toss(v30, T, if v31 then v31.Position else Position + Vector3.new(0, 4, 0))

            if Captain then
                Captain:Key(Poses.Offer, 0.25, {
                    Zeta = 0.6
                })
            end
        end

        p1.At(CrewUp + v25, v29, nil)

        local v32 = v25 + 0.55

        local function v33() -- line: 177
            -- upvalues: Poses (copy), t5 (copy), v5 (ref), v24 (copy)
            local v34 = if v24 == "Hero" then v5 else t5[v24]

            if v34 then
                v34:Key(if v24 == "kkahtie" then Poses.Delight else Poses.HatLook, 0.25, {
                    Zeta = 0.5
                })
            end
        end

        p1.At(CrewUp + v32, v33, nil)
    end

    local function v35(p16) -- line: 184
        -- upvalues: Kit (copy), Places (copy), v6 (copy)
        local v36 = Kit.glide(p16, 2.6)
        local look = Kit.look
        local Position = (v6 * CFrame.new(2.4, Places.SHIP_MAIN, -9)).Position
        local v38 = Vector3.new(Position.X, Position.Y + 1.9, Position.Z)
        local Position2 = (v6 * CFrame.new(2.1, Places.SHIP_MAIN, -7.5)).Position
        local v40 = v38:Lerp(Vector3.new(Position2.X, Position2.Y + 2.1, Position2.Z), v36)
        local Position3 = (v6 * CFrame.new(-0.4, Places.SHIP_MAIN, 9)).Position

        return look(v40, (Vector3.new(Position3.X, Position3.Y + 5.4, Position3.Z))), 50
    end

    p1.Shot(CrewUp + 0, v35)

    local function v42() -- line: 190
        -- upvalues: Poses (copy), each (copy)
        each(function(p17, p18) -- line: 191
            -- upvalues: Poses (copy)
            if p17 ~= "mitex" then
                p18:Key(Poses.Neutral, 0.4)
            end
        end)
    end

    p1.At(CrewUp + 2.6, v42, nil)

    local function v43() -- line: 197
        -- upvalues: Poses (copy), Captain (copy), t5 (copy)
        if Captain and t5.mitex then
            Captain:Look(t5.mitex.Head)
            Captain:Key(Poses.Throw, 0.15, {
                Zeta = 0.6
            })
        end
    end

    p1.At(CrewUp + 2.6, v43, nil)

    local function v44() -- line: 203
        -- upvalues: p1 (copy), Poses (copy), Crew (copy), Captain (copy), t5 (copy), Position (copy)
        if t5.mitex then
            local Toss = Crew.Toss
            local mitex = t5.mitex
            local T = p1.Clock.T
            local v45 = Captain and Captain.Model:FindFirstChild("RightHand")

            Toss(mitex, T, if v45 then v45.Position else Position + Vector3.new(0, 4, 0), 0.35)
        end

        if Captain then
            Captain:Key(Poses.Proud, 0.3)
        end

        p1.MusicTo(p1.Music * 0.35, 0.4)
    end

    p1.At(CrewUp + 2.75, v44, nil)

    local function v46() -- line: 212
        -- upvalues: Poses (copy), t5 (copy)
        if t5.mitex then
            t5.mitex:Look(nil)
            t5.mitex:Key(Poses.LookUp, 0.5, {
                Zeta = 0.8
            })
        end
    end

    p1.At(CrewUp + 3.45, v46, nil)
    p1.Line(CrewUp + 4.05, "U16VoMitex01", 1.1)

    local function v47() -- line: 219
        -- upvalues: Poses (copy), Captain (copy), t5 (copy)
        if t5.mitex then
            t5.mitex:Key(Poses.Neutral, 0.5)

            if Captain then
                t5.mitex:Look(Captain.Head)
            end
        end
    end

    p1.At(CrewUp + 5.1, v47, nil)

    local function v48(p19) -- line: 227
        -- upvalues: Kit (copy), t5 (copy), t6 (copy), Position (copy)
        local mitex = t5.mitex
        local v49 = if mitex then mitex:Eyes() else t6.mitex + Vector3.new(0, 4.5, 0)
        local v50 = Kit.flat(Position - t6.mitex)
        local v51 = v50:Cross((Vector3.new(0, 1, 0)))
        local v52 = 4.6 - 0.25 * Kit.smooth(p19 / 2.6)

        return Kit.look(v49 + v50 * v52 - v51 * 0.45 - Vector3.new(0, 0.15, 0), v49 + Vector3.new(0, 0.3, 0)), 30
    end

    p1.Shot(CrewUp + 2.6, v48)
    p1.Whip(CrewUp + 5.4, 1, 30)

    local function v53() -- line: 237
        -- upvalues: p1 (copy), Poses (copy), Captain (copy), Position2 (copy), each (copy)
        p1.MusicTo(p1.Music * 1.1, 0.3)
        p1.Sfx("U15Flag", 0.85, 1)
        p1.Sfx("U11GenBigWhoosh", 0.35, 1.2)

        if Captain then
            Captain:Look(Position2)
            Captain:Key(Poses.Rally, 0.3, {
                Zeta = 0.5
            })
        end

        each(function(_, p21) -- line: 245
            -- upvalues: Position2 (copy)
            p21:Look(Position2)
        end)
    end

    p1.At(CrewUp + 5.4, v53, nil)

    local t7 = { "Hero", "kkahtie", "JoJo", "mitex" }

    local function v54() -- line: 250
        -- upvalues: Crew (copy), CrewUp (copy), t5 (copy), v5 (ref), t7 (copy)
        for v55, v56 in ipairs(t7) do
            local v57 = if v56 == "Hero" then v5 else t5[v56]

            if v57 then
                Crew.Tag(v57, CrewUp + 5.95 + (v55 - 1) * 0.15)
            end
        end
    end

    p1.At(CrewUp + 5.4, v54, nil)

    local function v58() -- line: 258
        -- upvalues: p1 (copy), Poses (copy), each (copy)
        p1.Sfx("U15Cheer", 0.6, 1)

        local t8 = {
            JoJo = Poses.FistPump,
            kkahtie = Poses.Cheer,
            mitex = Poses.Salute,
            Hero = Poses.FistPump
        }

        each(function(p22, p23) -- line: 261
            -- upvalues: t8 (copy)
            p23:Look(nil)
            p23:Key(t8[p22], 0.3, {
                Zeta = 0.45
            })
        end)
    end

    p1.At(CrewUp + 6.25, v58, nil)

    local v59

    local function v60() -- line: 267
        -- upvalues: p1 (copy), v59 (ref), v1 (copy)
        v59 = p1.Title("CREWS", "NEW", v1)
        p1.Sfx("U11GenSlowBoom", 0.5, 1.1)
        p1.Rumble(Enum.HapticEffectType.GameplayCollision)
    end

    p1.At(CrewUp + 6.6, v60, nil)

    local function v61() -- line: 272
        -- upvalues: v59 (ref)
        if v59 then
            v59(0.25)
        end
    end

    p1.At(CrewUp + 8.35, v61, nil)

    local function v62(p24) -- line: 277
        -- upvalues: Kit (copy), Places (copy), v6 (copy)
        local v63 = Kit.glide(p24, 3.1999999999999993)
        local v64 = Kit.ease(p24 / 1.3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
        local Position = (v6 * CFrame.new(0, Places.SHIP_MAIN, 12.6)).Position
        local v66 = Vector3.new(Position.X, Position.Y + 8.6, Position.Z)
        local Position2 = (v6 * CFrame.new(-1.6, Places.SHIP_MAIN, 15.5)).Position
        local v68 = v66:Lerp(Vector3.new(Position2.X, Position2.Y + 11.2, Position2.Z), v64)
        local look = Kit.look
        local Position3 = (v6 * CFrame.new(-3, Places.SHIP_MAIN, -11)).Position
        local v70 = Vector3.new(Position3.X, Position3.Y + 1.6, Position3.Z)
        local Position4 = (v6 * CFrame.new(-3.2, Places.SHIP_MAIN, -10.4)).Position

        return look(v70:Lerp(Vector3.new(Position4.X, Position4.Y + 2.5, Position4.Z), v63), v68), 56 - 3 * v63
    end

    p1.Shot(CrewUp + 5.4, v62)

    local function v72() -- line: 285
        -- upvalues: p1 (copy), Poses (copy), Captain (copy), t6 (copy), Position (copy), each (copy)
        p1.MusicTo(p1.Music * 0.7, 0.3)

        if Captain then
            Captain:Stand(Position, t6.JoJo)
            Captain:Look(nil)
            Captain:Key(Poses.Proud, 0.3)
        end

        each(function(_, p26) -- line: 292
            -- upvalues: Poses (copy), Captain (copy)
            p26:Key(Poses.Neutral, 0.35)

            if Captain then
                p26:Look(Captain.Head)
            end
        end)
    end

    p1.At(CrewUp + 8.6, v72, true)

    local function v73() -- line: 299
        -- upvalues: Poses (copy), Captain (copy)
        if Captain then
            Captain:Key(Poses.Point, 0.3, {
                Zeta = 0.55
            })
        end
    end

    p1.At(CrewUp + 8.950000000000001, v73, nil)
    p1.Line(CrewUp + 9.05, "U16VoCaptain02")

    local function v74() -- line: 305
        -- upvalues: p1 (copy), Poses (copy), Captain (copy), t5 (copy)
        local JoJo, kkahtie = t5.JoJo, t5.kkahtie

        if JoJo and kkahtie then
            JoJo:Look(kkahtie.Head)
            kkahtie:Look(JoJo.Head)
            kkahtie:Key(Poses.Shrug, 0.3, {
                Zeta = 0.6
            })
        end

        if Captain then
            Captain:Key(Poses.Proud, 0.4)
        end

        p1.Sfx("U15Ooh", 0.3, 1.1)
    end

    p1.At(CrewUp + 10.75, v74, nil)

    local function v75() -- line: 317
        -- upvalues: Crew (copy)
        Crew.HideTags(0.3)
    end

    p1.At(CrewUp + 11.25, v75, nil)

    local function v76(p27) -- line: 320
        -- upvalues: Kit (copy), Captain (copy), Places (copy), v6 (copy), Position (copy)
        local v77 = if Captain then Captain:Eyes() else Position + Vector3.new(0, 5, 0)
        local v78 = Kit.smooth(p27 / 3)
        local Position2 = (v6 * CFrame.new(0.8, Places.SHIP_MAIN, 6)).Position
        local v80 = Vector3.new(Position2.X, Position2.Y + 0, Position2.Z)
        local v82 = Vector3.new(v80.X, v77.Y - 2.6, v80.Z)

        return Kit.look(v82:Lerp(v77, 0.06 * v78), v77 + Vector3.new(0, 0.15, 0)) * Kit.handheld(p27, 0.5), 34 - 2 * v78
    end

    p1.Shot(CrewUp + 8.6, v76)
end
