-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local v1 = Color3.fromRGB(255, 150, 60)
local t1 = {
    JoJo = "Galaxy Rod",
    kkahtie = "Crystal Rod",
    mitex = "Emerald Rod"
}
local t2 = {
    ClockTime = 16.2,
    Brightness = 2.4,
    OutdoorAmbient = Color3.fromRGB(160, 130, 110)
}
local t3 = {
    Density = 0.26,
    Offset = 0.1,
    Haze = 1.4,
    Glare = 0.15,
    Color = Color3.fromRGB(255, 200, 150),
    Decay = Color3.fromRGB(200, 120, 80)
}
local t4 = {
    Saturation = 0.18,
    Contrast = 0.1,
    Brightness = 0.02,
    TintColor = Color3.fromRGB(255, 236, 214)
}

return function(p1) -- line: 22
    -- upvalues: v1 (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy)
    local D, B, Kit, Fx = p1.D, p1.B, p1.Kit, p1.Fx
    local Poses, Set, Crew = p1.Poses, p1.Set, p1.Crew
    local Cook = B.Cook
    local Places = Set.Places
    local OFF_W1, ISLAND_OUT, ISLAND_RIGHT = Places.OFF_W1, Places.ISLAND_OUT, Places.ISLAND_RIGHT
    local v2 = Places.ISLAND_DOCK + OFF_W1

    local function F(p2, p3, p4) -- line: 29
        -- upvalues: OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v2 (copy)
        local v3 = v2 + ISLAND_OUT * p2 + ISLAND_RIGHT * p3

        return (Vector3.new(v3.X, p4 + OFF_W1.Y, v3.Z))
    end

    local function at(p5, p6, p7) -- line: 33
        -- upvalues: p1 (copy), Cook (copy)
        p1.At(Cook + p5, p6, p7)
    end

    local function shot(p8, p9) -- line: 36
        -- upvalues: p1 (copy), Cook (copy)
        p1.Shot(Cook + p8, p9)
    end

    local Captain, Chef = p1.Cast.Captain, p1.Cast.Chef
    local t5 = {
        JoJo = p1.Cast.JoJo,
        kkahtie = p1.Cast.kkahtie,
        mitex = p1.Cast.mitex
    }
    local v5 = Places.HEARTH + OFF_W1
    local v8 = Vector3.new(v5.X - 3.5, Places.PLATEAU, v5.Z) + Vector3.new(0, OFF_W1.Y, 0)
    local flat = Kit.flat
    local v9 = v2 + ISLAND_OUT * -2 + ISLAND_RIGHT * 0
    local v11 = flat(Vector3.new(v9.X, 0 + OFF_W1.Y, v9.Z) - v8)
    local v12 = p1.Spots or {}

    p1.Spots = v12
    v12.Dock = v2
    v12.F = F
    v12.Chef = v8

    local v13 = v2 + ISLAND_OUT * 3.4 + ISLAND_RIGHT * -1.3

    v12.Katie = Vector3.new(v13.X, 16.95 + OFF_W1.Y, v13.Z)

    local v15 = v2 + ISLAND_OUT * 3.4 + ISLAND_RIGHT * 1.3

    v12.JoJo = Vector3.new(v15.X, 16.95 + OFF_W1.Y, v15.Z)

    local v17 = v2 + ISLAND_OUT * 1.2 + ISLAND_RIGHT * -1.7

    v12.Hero = Vector3.new(v17.X, 16.95 + OFF_W1.Y, v17.Z)

    local v19 = v2 + ISLAND_OUT * 1 + ISLAND_RIGHT * 1.8

    v12.mitex = Vector3.new(v19.X, 16.95 + OFF_W1.Y, v19.Z)

    local v21 = v2 + ISLAND_OUT * 0.2 + ISLAND_RIGHT * 0.3

    v12.CapBack = Vector3.new(v21.X, 16.95 + OFF_W1.Y, v21.Z)

    local BEACH = Places.BEACH
    local v23 = v2 + ISLAND_OUT * -5.4 + ISLAND_RIGHT * -2.6

    v12.ChefHome = Vector3.new(v23.X, BEACH + OFF_W1.Y, v23.Z)

    local v25 = v2 + ISLAND_OUT * 40 + ISLAND_RIGHT * 0

    v12.Sea = Vector3.new(v25.X, 16.95 + OFF_W1.Y, v25.Z)

    local v27 = Chef and Crew.Pan(Chef)

    if v27 then
        v27.Hidden = true
    end

    p1.Props = p1.Props or {}
    p1.Props.Pan = v27

    local v28 = Crew.Fish("Maple Leaf Flounder", true)
    local t6 = {}

    local function flip(p10) -- line: 66
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), Cook (copy), Chef (copy), v27 (copy), t6 (copy), v1 (copy)
        table.insert(t6, Cook + p10)

        local function v30() -- line: 68
            -- upvalues: p1 (copy), Poses (copy), Chef (copy)
            if Chef then
                Chef:Key(Poses.PanUp, 0.15, {
                    Zeta = 0.5
                })
            end

            p1.Sfx("WindWoosh", 0.25, 1.6)
        end

        p1.At(Cook + p10, v30, nil)

        local v31 = p10 + 0.2

        local function v32() -- line: 74
            -- upvalues: Poses (copy), Chef (copy)
            if Chef then
                Chef:Key(Poses.PanFlip, 0.3, {
                    Zeta = 0.6
                })
            end
        end

        p1.At(Cook + v31, v32, nil)

        local v33 = p10 + 0.55

        local function v34() -- line: 79
            -- upvalues: p1 (copy), D (copy), Fx (copy), v27 (copy), v1 (copy)
            p1.Sfx("U16PanClang", 0.25, 1.4)

            if v27 then
                Fx.Sparkle(D, v27.Center() + Vector3.new(0, 0.4, 0), v1, 6, 0.4)
            end
        end

        p1.At(Cook + v33, v34, nil)
    end

    p1.Every(function(p11) -- line: 86
        -- upvalues: Kit (copy), v27 (copy), v28 (copy), t6 (copy)
        if v27 and v27.Carry == v28 then
            local n1 = 0.45
            local n2 = 0

            for _, v35 in ipairs(t6) do
                local v36 = (p11 - v35) / 0.55

                if v36 >= 0 and v36 <= 1 then
                    n1 = 0.45 + Kit.hop(v36, 1.6)
                    n2 = v36 * 3.141592653589793 * 2
                end
            end

            v27.CarryHeight = n1
            v27.Spin = n2
        end
    end)
    p1.Whip(Cook + 0, -1)

    local function v37() -- line: 103
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), Crew (copy), Captain (copy), Chef (copy), t5 (copy), v5 (copy), v8 (copy), v12 (copy), v27 (copy), v28 (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy)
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

        for _, v38 in ipairs(p1.Props.Flag or {}) do
            v38.Parent = nil
        end

        Crew.HideTags(0.01)

        if Chef then
            Chef:StopClips(0)
            Chef:Rest(0)
            Chef:Stand(v8, v5)
            Chef:Set(Poses.PanFlip)
            Chef:Look(v5 + Vector3.new(0, 0.5, 0))
        end

        if v27 then
            v27.Hidden = false
            v27.Hold(v28, 0.45)
        end

        if Captain then
            Captain:Park()
        end

        local HeroEntry = p1.HeroEntry

        for v39, v40 in pairs(t5) do
            if v40 then
                v40:StopClips(0)
                v40:Rest(0)
                v40:Rod(t1[v39])
                v40:Stand(v12[if v39 == "kkahtie" then "Katie" else v39], v12.Sea)
                v40:Set(Poses.Standing)
                v40:Clip("Rod Idle", 0, 1, true, Enum.AnimationPriority.Idle)
                v40:Look(nil)
                Crew.Wear(v40, v39 == "mitex" and 0.35 or 1)
            end
        end

        if HeroEntry then
            if HeroEntry.RodModel then
                HeroEntry.RodModel.Parent = HeroEntry.Model
            end

            HeroEntry:StopClips(0)
            HeroEntry:Rest(0)
            HeroEntry:Stand(v12.Hero, v12.Sea)
            HeroEntry:Set(Poses.Standing)
            HeroEntry:Clip("Rod Idle", 0, 1, true, Enum.AnimationPriority.Idle)
            Crew.Wear(HeroEntry)
        end

        local v42 = Fx.Host(D, v5 + Vector3.new(0, 1.6, 0), 40)

        Crew.Steam(v42, 7, 1.1)
    end

    p1.At(Cook + 0, v37, true)

    local function v43() -- line: 153
        -- upvalues: p1 (copy)
        p1.Unbed("U15PierSwell", 0.3)
        p1.PlayMusic("U16MusicFeast", p1.Music, 0, 0.25)
        p1.Bed("U16Sizzle", 0.16, 0.4)
        p1.Bed("HollowBrewBubbles", 0.22, 0.4)
    end

    p1.At(Cook + 0, v43, nil)
    flip(0.9)
    flip(3.1)

    local function v44(p12) -- line: 161
        -- upvalues: Kit (copy), OFF_W1 (copy), v8 (copy)
        local v45 = Kit.glide(p12, 2.4)
        local v46 = Vector3.new(-1206, 44, 4) + OFF_W1
        local v47 = v8 + Vector3.new(-8.6, 4.4, -7.4)
        local v48 = (Vector3.new(-1178, 20, 29) + OFF_W1):Lerp(v8 + Vector3.new(0, 2.6, 0) + Vector3.new(1.4, 0, 0), v45)

        return Kit.look(v46:Lerp(v47, v45), v48), 50
    end

    p1.Shot(Cook + 0, v44)

    local v49

    local function v50() -- line: 169
        -- upvalues: p1 (copy), v49 (ref), v1 (copy)
        v49 = p1.Title("THANKSGIVING EVENT", "NOV 22 TO 29", v1)
    end

    p1.At(Cook + 1.9, v50, nil)

    local function v51() -- line: 172
        -- upvalues: v49 (ref)
        if v49 then
            v49(0.3)
        end
    end

    p1.At(Cook + 4.3, v51, nil)

    local function v52(p13) -- line: 177
        -- upvalues: Kit (copy), v8 (copy)
        local v54 = math.rad(-58 + 14 * p13)
        local v55 = v8 + Vector3.new(0, 2.8, 0) + Vector3.new(1.3, 0, 0)

        return Kit.look(v55 + Vector3.new(math.sin(v54) * 8, 0.6, -math.cos(v54) * 8), v55), 42
    end

    p1.Shot(Cook + 2.4, v52)

    local v58 = v8 + v11 * 5.2

    local function v59() -- line: 184
        -- upvalues: p1 (copy), Poses (copy), Chef (copy), v8 (copy), v11 (copy)
        if Chef then
            Chef:Stand(v8, v8 + v11 * 10)
            Chef:Look(nil)
            Chef:Key(Poses.PanUp, 0.25, {
                Zeta = 0.5
            })
        end

        p1.Sfx("Swoosh", 0.3, 1.2)
    end

    p1.At(Cook + 4.6, v59, true)
    p1.Line(Cook + 4.85, "U16VoChef01")

    local function v60() -- line: 193
        -- upvalues: Poses (copy), Chef (copy)
        if Chef then
            Chef:Key(Poses.Point, 0.3, {
                Zeta = 0.6
            })
        end
    end

    p1.At(Cook + 5.85, v60, nil)

    local function v61() -- line: 198
        -- upvalues: Poses (copy), Chef (copy)
        if Chef then
            Chef:Key(Poses.PanUp, 0.15, {
                Zeta = 0.5
            })
        end
    end

    p1.At(Cook + 6.3999999999999995, v61, nil)

    local function v62() -- line: 203
        -- upvalues: p1 (copy)
        p1.Sfx("U16PanClang", 0.5, 1)
        p1.Punch(0.05, 3, 0.25)
    end

    p1.At(Cook + 6.55, v62, nil)

    local function v63(p14) -- line: 207
        -- upvalues: Kit (copy), Chef (copy), v8 (copy), v58 (copy)
        local v64 = if Chef then Chef:Eyes() else v8 + Vector3.new(0, 4.5, 0)
        local v65 = Kit.smooth(p14 / 2.2)
        local v67 = Vector3.new(v58.X, v64.Y - 0.3, v58.Z)

        return Kit.look(v67:Lerp(v64, 0.12 * v65), v64 + Vector3.new(0, 0.1, 0)) * Kit.handheld(p14, 0.4), 32
    end

    p1.Shot(Cook + 4.6, v63)

    local function v68() -- line: 214
        -- upvalues: Poses (copy), Chef (copy), t5 (copy)
        local JoJo, kkahtie = t5.JoJo, t5.kkahtie

        if JoJo and kkahtie then
            JoJo:Look(kkahtie.Head)
            kkahtie:Look(JoJo.Head)
            kkahtie:Key(Poses.Delight, 0.3, {
                Zeta = 0.5
            })
        end

        if t5.mitex then
            t5.mitex:Look(Chef and Chef.Head)
        end
    end

    p1.At(Cook + 6.8, v68, nil)

    local function v69() -- line: 225
        -- upvalues: p1 (copy), Poses (copy), t5 (copy)
        if t5.JoJo then
            t5.JoJo:Key(Poses.FistPump, 0.3, {
                Zeta = 0.45
            })
        end

        p1.Sfx("U15Ooh", 0.3, 1.2)
    end

    p1.At(Cook + 7.1499999999999995, v69, nil)

    local function v70(p15) -- line: 231
        -- upvalues: Kit (copy), OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v2 (copy)
        local v71 = Kit.glide(p15, 1.6000000000000005)
        local look = Kit.look
        local v72 = v2 + ISLAND_OUT * -1.2 + ISLAND_RIGHT * -4.6
        local v74 = Vector3.new(v72.X, 20.6 + OFF_W1.Y, v72.Z) + ISLAND_OUT * 0.6 * v71
        local v75 = v2 + ISLAND_OUT * 3.4 + ISLAND_RIGHT * 0

        return look(v74, (Vector3.new(v75.X, 20.1 + OFF_W1.Y, v75.Z))), 44
    end

    p1.Shot(Cook + 6.8, v70)
end
