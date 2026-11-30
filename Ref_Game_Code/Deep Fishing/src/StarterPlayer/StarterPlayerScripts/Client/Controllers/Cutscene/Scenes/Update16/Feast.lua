-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    0.05, 0.8, 1.55
}
local _ = {
    JoJo = "Galaxy Rod",
    kkahtie = "Crystal Rod",
    mitex = "Emerald Rod"
}
local v1 = Color3.fromRGB(214, 120, 60)
local v2 = Color3.fromRGB(226, 206, 170)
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

return function(p1) -- line: 78
    -- upvalues: t1 (copy), v1 (copy), v2 (copy), t2 (copy), t3 (copy), t4 (copy)
    local D, B, Kit, Fx = p1.D, p1.B, p1.Kit, p1.Fx
    local Poses, Set, Crew = p1.Poses, p1.Set, p1.Crew
    local Feast = B.Feast
    local W = p1.W
    local Places = Set.Places
    local OFF_W1, ISLAND_OUT, ISLAND_RIGHT = Places.OFF_W1, Places.ISLAND_OUT, Places.ISLAND_RIGHT
    local v3 = Places.ISLAND_DOCK + OFF_W1
    local BEACH = Places.BEACH

    local function F(p2, p3, p4) -- line: 87
        -- upvalues: OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v3 (copy)
        local v4 = v3 + ISLAND_OUT * p2 + ISLAND_RIGHT * p3

        return (Vector3.new(v4.X, p4 + OFF_W1.Y, v4.Z))
    end

    local function at(p5, p6, p7) -- line: 91
        -- upvalues: p1 (copy), Feast (copy)
        p1.At(Feast + p5, p6, p7)
    end

    local function shot(p8, p9) -- line: 94
        -- upvalues: p1 (copy), Feast (copy)
        p1.Shot(Feast + p8, p9)
    end

    local function clamp01(p10) -- line: 97
        return (math.clamp(p10, 0, 1))
    end

    local Captain, Chef, kkahtie, JoJo = p1.Cast.Captain, p1.Cast.Chef, p1.Cast.kkahtie, p1.Cast.JoJo
    local mitex = p1.Cast.mitex
    local v6 = p1.Props and p1.Props.Pan
    local v7 = Vector2.new(-7.1, -4)
    local v8 = Vector2.new(-7.1, 4)
    local v9 = BEACH - 16.95

    local function K(p11, p12, p13) -- line: 109
        -- upvalues: OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v3 (copy), v7 (copy), v9 (copy)
        local v10 = p11 + v7.X
        local v11 = p12 + v7.Y
        local v12 = p13 + v9
        local v13 = v3 + ISLAND_OUT * v10 + ISLAND_RIGHT * v11

        return (Vector3.new(v13.X, v12 + OFF_W1.Y, v13.Z))
    end

    local function J(p14, p15, p16) -- line: 112
        -- upvalues: OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v3 (copy), v8 (copy), v9 (copy)
        local v15 = p14 + v8.X
        local v16 = p15 + v8.Y
        local v17 = p16 + v9
        local v18 = v3 + ISLAND_OUT * v15 + ISLAND_RIGHT * v16

        return (Vector3.new(v18.X, v17 + OFF_W1.Y, v18.Z))
    end

    local v20 = 2.6 + v7.X
    local v21 = -2 + v7.Y
    local v22 = 16.95 + v9
    local X = v3 + ISLAND_OUT * v20 + ISLAND_RIGHT * v21
    local t5 = {}

    t5.Katie = Vector3.new(X.X, v22 + OFF_W1.Y, X.Z)
    v20 = 2.6 + v8.X
    v21 = 2 + v8.Y
    v22 = 16.95 + v9
    X = v3 + ISLAND_OUT * v20 + ISLAND_RIGHT * v21
    t5.JoJo = Vector3.new(X.X, v22 + OFF_W1.Y, X.Z)
    v20 = v3 + ISLAND_OUT * 0 + ISLAND_RIGHT * 0
    t5.CapBack = Vector3.new(v20.X, 16.95 + OFF_W1.Y, v20.Z)
    v20 = v3 + ISLAND_OUT * 3.4 + ISLAND_RIGHT * 0
    t5.CapCast = Vector3.new(v20.X, 16.95 + OFF_W1.Y, v20.Z)
    v20 = v3 + ISLAND_OUT * -6 + ISLAND_RIGHT * -1
    t5.ChefHome = Vector3.new(v20.X, BEACH + OFF_W1.Y, v20.Z)
    v20 = 4.1 + v7.X
    v21 = -2 + v7.Y
    v22 = 16.95 + v9
    X = v3 + ISLAND_OUT * v20 + ISLAND_RIGHT * v21
    t5.KCatch = Vector3.new(X.X, v22 + OFF_W1.Y, X.Z)
    v20 = 4.1 + v8.X
    v21 = 2 + v8.Y
    v22 = 16.95 + v9
    X = v3 + ISLAND_OUT * v20 + ISLAND_RIGHT * v21
    t5.JCatch = Vector3.new(X.X, v22 + OFF_W1.Y, X.Z)
    v20 = Places.PLATEAU
    v21 = v3 + ISLAND_OUT * -11 + ISLAND_RIGHT * -3
    t5.Hero = Vector3.new(v21.X, v20 + OFF_W1.Y, v21.Z)
    v20 = Places.PLATEAU
    v21 = v3 + ISLAND_OUT * -11 + ISLAND_RIGHT * 3
    t5.Mitex = Vector3.new(v21.X, v20 + OFF_W1.Y, v21.Z)
    v20 = v3 + ISLAND_OUT * -2.2 + ISLAND_RIGHT * 1.2
    t5.CapHug = Vector3.new(v20.X, 16.95 + OFF_W1.Y, v20.Z)
    v20 = v3 + ISLAND_OUT * -4.4 + ISLAND_RIGHT * -1.2
    t5.ChefUp = Vector3.new(v20.X, 16.95 + OFF_W1.Y, v20.Z)
    v20 = v3 + ISLAND_OUT * -8 + ISLAND_RIGHT * -9
    t5.KatieAfter = Vector3.new(v20.X, BEACH + OFF_W1.Y, v20.Z)
    v20 = 2.6 + v8.X
    v21 = 2 + v8.Y
    v22 = 16.95 + v9
    X = v3 + ISLAND_OUT * v20 + ISLAND_RIGHT * v21
    t5.JoJoAfter = Vector3.new(X.X, v22 + OFF_W1.Y, X.Z)
    v20 = Places.PLATEAU
    v21 = v3 + ISLAND_OUT * -11 + ISLAND_RIGHT * -3
    t5.HeroAfter = Vector3.new(v21.X, v20 + OFF_W1.Y, v21.Z)
    v20 = Places.PLATEAU
    v21 = v3 + ISLAND_OUT * -11 + ISLAND_RIGHT * 3
    t5.MitexAfter = Vector3.new(v21.X, v20 + OFF_W1.Y, v21.Z)
    Places = v3 + ISLAND_OUT * 40 + ISLAND_RIGHT * 0

    local v25 = Vector3.new(Places.X, 16.95 + OFF_W1.Y, Places.Z)

    v20 = v3 + ISLAND_OUT * -30 + ISLAND_RIGHT * 0
    Vector3.new(v20.X, 16.95 + OFF_W1.Y, v20.Z)
    v20 = W - v9
    v21 = 14 + v7.X
    v22 = -3.5 + v7.Y
    X = v20 + v9

    local v24 = v3 + ISLAND_OUT * v21 + ISLAND_RIGHT * v22
    local v27 = Vector3.new(v24.X, X + OFF_W1.Y, v24.Z)

    v21 = W - v9
    v22 = 13 + v8.X
    X = 3.5 + v8.Y
    v24 = v21 + v9

    local X2 = v3 + ISLAND_OUT * v22 + ISLAND_RIGHT * X
    local X3 = X2.X
    local v26 = v24 + OFF_W1.Y
    local BoundingBox = X2.Z
    local v28 = Vector3.new(X3, v26, BoundingBox)

    v22 = v3 + ISLAND_OUT * 22 + ISLAND_RIGHT * 0.6

    local v29 = Vector3.new(v22.X, W + OFF_W1.Y, v22.Z)
    local v30 = Crew.Fish("Cranberry Bog Bass")
    local v31 = Crew.Fish("Cranberry Bog Bass", true)
    local v32 = Crew.Fish("Golden Gobbler")
    local v33 = Crew.Fish("Golden Gobbler", true)
    local v34 = Crew.Fish("Harvest Moon Leviathan")
    local v35 = Crew.Fish("Maple Leaf Flounder", true)
    local v36

    if v34 then
        BoundingBox, v36 = v34:GetBoundingBox()
        v26 = v36.Y / 2
    else
        v26 = 3.65
    end

    v36 = v26 + 16.95

    local v37 = v3 + ISLAND_OUT * 9.5 + ISLAND_RIGHT * 1.2
    local v39 = Vector3.new(v37.X, v36 + OFF_W1.Y, v37.Z)
    local v40 = CFrame.lookAt(v39, v39 + -ISLAND_OUT)
    local Handle

    if Captain then
        v37 = Captain.Model:FindFirstChild("Captain_Hat")

        local Handle2 = v37 and v37:FindFirstChild("Handle")

        if Handle2 and Handle2:IsA("BasePart") then
            Handle = Handle2
        end
    end

    local v41 = false
    local v42

    p1.CapHat = function(p17) -- line: 163
        -- upvalues: v41 (ref)
        v41 = not p17
    end

    local function makeRoastHat() -- line: 166
        -- upvalues: D (copy), Handle (ref)
        if not Handle then
            return nil
        end

        local Model = Instance.new("Model")

        Model.Name = "RoastHat"

        local clone = Handle:Clone()

        for _, descendant in ipairs(clone:GetDescendants()) do
            if descendant:IsA("JointInstance") then
                descendant:Destroy()
            elseif descendant:IsA("WeldConstraint") then
                descendant:Destroy()
            elseif descendant:IsA("Constraint") then
                descendant:Destroy()
            elseif descendant:IsA("Attachment") then
                descendant:Destroy()
            end
        end

        clone.Anchored = true
        clone.CanCollide = false
        clone.CanQuery = false
        clone.CanTouch = false
        clone.LocalTransparencyModifier = 0
        clone.CFrame = Handle.CFrame
        clone.Parent = Model
        Model.PrimaryPart = clone
        Model.Parent = D.Folder

        return Model
    end

    local t6 = {}

    local function float(p18, p19) -- line: 192
        -- upvalues: t6 (copy)
        if not p18 then
            return
        end

        local v43 = p18:Bobber()

        if p19 then
            t6[p18] = {
                Pos = p19
            }
            v43.Show(true)
            v43.Line(true, 1.5)
        else
            t6[p18] = nil
            v43.Show(false)
            v43.Line(false)
        end
    end

    p1.Every(function(p20) -- line: 207
        -- upvalues: t6 (copy)
        for v44, v45 in pairs(t6) do
            local BobberRig = v44.BobberRig

            if BobberRig then
                if v45.Follow and v45.Follow.Parent then
                    BobberRig.Place(v45.Follow:GetPivot().Position)
                elseif v45.Pos then
                    local v46 = 0

                    if v45.DipAt and v45.DipAt < p20 then
                        local v47 = p20 - v45.DipAt

                        v46 = math.exp(-v47 * 2.5) * -0.45 * math.abs((math.sin(v47 * 13)))
                    end

                    BobberRig.Place(v45.Pos + Vector3.new(0, 1, 0) * (math.sin(p20 * 3) * 0.08 + 0.15 + v46))
                end
            end
        end
    end)

    local function bite(p21, p22, p23) -- line: 224
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), Feast (copy), t6 (copy)
        local function v53() -- line: 225
            -- upvalues: p21 (copy), p23 (copy), p1 (copy), D (copy), Fx (copy), Poses (copy), t6 (copy)
            local v54 = p21 and t6[p21]

            if v54 then
                v54.DipAt = p1.Clock.T
            end

            Fx.Ripple(D, p23, 2.2, 1.2, nil, 3, 0.12)
            p1.Sfx("WaterDrop", 0.5, 0.9)
            p1.Sfx("Reel", 0.35, 1.2)

            if p21 then
                p21:Key(Poses.HoldLine, 0.15, {
                    Zeta = 0.5
                })
            end
        end

        p1.At(Feast + p22, v53, nil)
    end

    local function cast(p24, p25, p26, p27, p28, p29) -- line: 238
        -- upvalues: p1 (copy), D (copy), Kit (copy), Fx (copy), Feast (copy), t6 (copy), float (copy)
        if not p24 then
            return
        end

        local v55 = nil

        local function v56() -- line: 243
            -- upvalues: p24 (copy)
            p24:Clip("Rod Throw (Idle To Hold)", 0.1, 1.4, false, Enum.AnimationPriority.Action)
        end

        p1.At(Feast + p25, v56, nil)

        local v57 = p25 + 0.3

        local function v58() -- line: 246
            -- upvalues: p24 (copy)
            p24:Clip("Rod Throw (Hold)", 0.1, 1, true, Enum.AnimationPriority.Action)
        end

        p1.At(Feast + v57, v58, nil)

        local function v59() -- line: 249
            -- upvalues: p24 (copy), v55 (ref), p1 (copy), t6 (copy)
            local v60 = p24:Bobber()

            v55 = if p24.Tip then p24.Tip.WorldPosition else p24:Eyes() + Vector3.new(0, 3, 0)
            t6[p24] = nil
            v60.Place(v55)
            v60.Show(true)
            v60.Line(true, 2)
            p24:Stop("Rod Throw (Hold)", 0.05)
            p24:Clip("Rod Throw (Hold To Throw)", 0.05, 1, false, Enum.AnimationPriority.Action)
            p1.Sfx("WindWoosh", 0.45, 1.2)
        end

        p1.At(Feast + p26, v59, nil)
        p1.Every(function(p30) -- line: 260
            -- upvalues: p24 (copy), p26 (copy), p27 (copy), p28 (copy), p29 (copy), v55 (ref), Kit (copy), Feast (copy), t6 (copy)
            if v55 then
                local v61 = (p30 - Feast - p26) / p28

                if v61 >= 0 and v61 < 1 and not t6[p24] then
                    p24:Bobber().Place(Kit.bezier(v55, v55:Lerp(p27, 0.5) + Vector3.new(0, 1, 0) * p29, p27, v61))
                end
            end
        end)

        local v62 = p26 + p28

        local function v63() -- line: 269
            -- upvalues: p24 (copy), p27 (copy), p1 (copy), D (copy), Fx (copy), float (copy)
            float(p24, p27)
            Fx.Plip(D, p27)
            p1.Sfx("U9Plop", 0.4, 1.1)
        end

        p1.At(Feast + v62, v63, nil)
    end

    local t7 = {}

    local function arc(p31, p32, p33, p34, p35, p36, p37, p38, p39) -- line: 278
        -- upvalues: Feast (copy), t7 (copy)
        if p31 then
            table.insert(t7, {
                Model = p31,
                Start = Feast + p32,
                Dur = p33,
                From = p34,
                Apex = p35,
                To = p36,
                OnLand = p37,
                Final = p38,
                Warp = p39
            })
        end
    end

    local t9 = {
        [0] = 0
    }
    local n1 = 0
    local n2 = 0
    local v64, smooth, v65, v66

    for i = 1, 120 do
        v66 = (i - 0.5) * 2.0999999999999996 / 120 + 13.9
        v64 = Kit.smooth((clamp01((v66 - 14.25) / 0.3)))
        smooth = Kit.smooth
        v65 = (v66 - 15.45) / 0.4
        n2 += 1 - 0.7 * (v64 * (1 - smooth((clamp01(v65)))))
        n1 = n2
        t9[i] = n2
    end

    local function slowWarp(p40) -- line: 293
        -- upvalues: t9 (copy), n1 (ref)
        local v68 = math.clamp(p40, 0, 1) * 120
        local v69 = math.floor(v68)

        if v69 >= 120 then
            return 1
        end

        local v70 = t9[v69]

        return (v70 + (t9[v69 + 1] - v70) * (v68 - v69)) / n1
    end

    p1.Every(function(p41) -- line: 302
        -- upvalues: Kit (copy), t7 (copy)
        for _, v71 in ipairs(t7) do
            local v72 = (p41 - v71.Start) / v71.Dur

            if not v71.Done and v72 >= 0 then
                local v73 = if type(v71.To) == "function" then v71.To() else v71.To

                if v72 >= 1 then
                    v71.Done = true

                    if v71.Seen and v71.OnLand then
                        v71.OnLand()
                    end
                else
                    v71.Seen = true

                    if v71.Warp then
                        v72 = v71.Warp(v72)
                    end

                    local v74 = v71.Apex * 2 - (v71.From + v73) / 2
                    local v75 = Kit.bezier(v71.From, v74, v73, v72)
                    local v77 = Kit.bezier(v71.From, v74, v73, (math.min(v72 + 0.02, 1))) - v75
                    local v78 = CFrame.new(v75)

                    if v77.Magnitude > 0.001 and math.abs(v77.Unit.Y) < 0.98 then
                        v78 = CFrame.lookAt(v75, v75 + v77)
                    end

                    if v71.Final then
                        v78 = v78:Lerp(v71.Final, Kit.smooth((math.clamp((v72 - 0.7) / 0.3, 0, 1))))
                    end

                    v71.Model:PivotTo(v78 * CFrame.Angles(0, 0, math.sin(v72 * 14) * 0.25 * (1 - v72)))
                end
            end
        end
    end)

    local function walk(p42, p43, p44, p45, p46, p47) -- line: 334
        -- upvalues: p1 (copy), Kit (copy), Feast (copy)
        if not p42 then
            return
        end

        local v81 = false

        local function v82() -- line: 339
            -- upvalues: p42 (copy), v81 (ref), p1 (copy)
            v81 = true
            p42:Clip("rbxassetid://507777826", 0.1, 1.5, true, Enum.AnimationPriority.Movement)
            p1.Sfx("U15Footsteps", 0.25, 1.2)
        end

        p1.At(Feast + p43, v82, nil)

        local function v83() -- line: 344
            -- upvalues: p42 (copy), p46 (copy), p47 (copy), v81 (ref)
            v81 = false
            p42:Stop("rbxassetid://507777826", 0.15)
            p42:Stand(p46, p47)
        end

        p1.At(Feast + p44, v83, nil)
        p1.Every(function(p48) -- line: 349
            -- upvalues: p42 (copy), p43 (copy), p44 (copy), p45 (copy), p46 (copy), v81 (ref), Kit (copy), Feast (copy)
            if not v81 then
                return
            end

            local v85 = math.clamp((p48 - Feast - p43) / (p44 - p43), 0, 1)

            p42:Stand(p45:Lerp(p46, Kit.smooth(v85)), p46 + Kit.flat(p46 - p45) * 10)
        end)
    end

    local function plant(p49, p50, p51, p52, p53) -- line: 357
        -- upvalues: Poses (copy)
        if p49 then
            p49:StopClips(0)
            p49:Rest(0)

            if p52 then
                p49:Rod(p52)
            end

            p49:Stand(p50, p51)
            p49:Set(p53 or Poses.Standing)

            if p52 then
                p49:Clip("Rod Idle", 0, 1, true, Enum.AnimationPriority.Idle)
            end

            p49:Look(nil)
        end
    end

    v66 = function() -- line: 375
        -- upvalues: p1 (copy), D (copy), Poses (copy), Crew (copy), Captain (copy), Chef (copy), kkahtie (copy), JoJo (copy), mitex (copy), t5 (copy), v25 (copy), v28 (copy), v30 (copy), v31 (copy), v32 (copy), v33 (copy), v34 (copy), v35 (copy), v42 (ref), t6 (copy), float (copy), plant (copy), v6 (copy), t2 (copy), t3 (copy), t4 (copy)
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
                Intensity = 0.6,
                Size = 24,
                Threshold = 2
            }
        }, 0.01)
        p1.Grade(t4, 0.01)

        for _, v86 in ipairs(p1.Props and p1.Props.Flag or {}) do
            v86.Parent = nil
        end

        Crew.HideTags(0.01)

        for _, v87 in ipairs({ v30, v31, v32, v33, v34, v35 }) do
            Crew.Park(v87)
        end

        if v42 then
            v42:Destroy()
            v42 = nil
        end

        p1.CapHat(true)
        plant(kkahtie, t5.Katie, v25, "Crystal Rod")
        plant(JoJo, t5.JoJo, v25, "Galaxy Rod")
        plant(mitex, t5.Mitex, v25, "Emerald Rod", Poses.Sit)

        if mitex then
            mitex:StopClips(0)
            mitex:Set(Poses.Sit)
        end

        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            if HeroEntry.RodModel then
                HeroEntry.RodModel.Parent = HeroEntry.Model
            end

            local Hero = t5.Hero

            HeroEntry:StopClips(0)
            HeroEntry:Rest(0)
            HeroEntry:Stand(Hero, v25)
            HeroEntry:Set(Poses.Standing)
            HeroEntry:Look(nil)
            HeroEntry:Clip("Rod Idle", 0, 1, true, Enum.AnimationPriority.Idle)
            Crew.Wear(HeroEntry)
        end

        for v88, v89 in pairs({
                JoJo = JoJo,
                kkahtie = kkahtie,
                mitex = mitex
            }) do
            if v89 then
                Crew.Wear(v89, v88 == "mitex" and 0.35 or 1)

                local v90 = v89:Bobber()

                t6[v89] = nil
                v90.Show(false)
                v90.Line(false)
            end
        end

        plant(Captain, t5.CapBack, v25, "Wooden Rod")

        if Captain then
            local v91 = Captain:Bobber()

            t6[Captain] = nil
            v91.Show(false)
            v91.Line(false)
        end

        float(JoJo, v28)

        if JoJo then
            JoJo:Key(Poses.RodReady, 0.01)
        end

        if Chef then
            Chef:StopClips(0)
            Chef:Rest(0)
            Chef:Stand(t5.ChefHome, t5.Katie)
            Chef:Set(Poses.Proud)
            Chef:Look(nil)
        end

        if not v6 then
            return
        end

        v6.Hidden = false
        v6.Lift = 0
        v6.Spin = 0
        v6.Hold(nil)
    end

    p1.At(Feast + 0, v66, true)
    p1.Every(function() -- line: 437
        -- upvalues: Handle (ref), v41 (ref)
        if not Handle then
            return
        end

        Handle.LocalTransparencyModifier = v41 and 1 or 0
    end)

    v66 = function() -- line: 442
        -- upvalues: p1 (copy)
        p1.Unbed("U16Sizzle", 0.6)
        p1.Unbed("HollowBrewBubbles", 0.6)
        p1.Bed("U15PierSwell", 0.16, 0.6)
        p1.MusicTo(p1.Music, 0.3)
    end

    p1.At(Feast + 0, v66, nil)
    cast(kkahtie, 0.05, 0.45, v27, 0.7, 4)

    v66 = function() -- line: 225
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), kkahtie (copy), v27 (copy), t6 (copy)
        local v92 = kkahtie and t6[kkahtie]

        if v92 then
            v92.DipAt = p1.Clock.T
        end

        Fx.Ripple(D, v27, 2.2, 1.2, nil, 3, 0.12)
        p1.Sfx("WaterDrop", 0.5, 0.9)
        p1.Sfx("Reel", 0.35, 1.2)

        if kkahtie then
            kkahtie:Key(Poses.HoldLine, 0.15, {
                Zeta = 0.5
            })
        end
    end

    p1.At(Feast + 1.7, v66, nil)

    v66 = function() -- line: 452
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), kkahtie (copy), v27 (copy), v30 (copy), t6 (copy)
        if kkahtie then
            kkahtie:Key(Poses.Brace, 0.15, {
                Zeta = 0.5
            })
        end

        local v93 = kkahtie and t6[kkahtie]

        if v93 then
            v93.Follow = v30
        end

        Fx.Splash(D, v27, 1.2)
        p1.Sfx("SeaSplash", 0.45, 1.3)
    end

    p1.At(Feast + 2.3, v66, nil)
    v66 = v27 - Vector3.new(0, 0.6, 0)
    v64 = 9 + v7.X

    local v94 = -2 + v7.Y

    smooth = 22.45 + v9

    local v95 = v3 + ISLAND_OUT * v64 + ISLAND_RIGHT * v94

    v65 = Vector3.new(v95.X, smooth + OFF_W1.Y, v95.Z)

    v64 = function() -- line: 463
        -- upvalues: t5 (copy), v6 (copy)
        if v6 then
            return v6.Center() + Vector3.new(0, 0.5, 0)
        end

        return t5.KCatch + Vector3.new(0, 4, 0)
    end

    v94 = function() -- line: 465
        -- upvalues: p1 (copy), kkahtie (copy), v30 (copy), t6 (copy), v6 (copy)
        if v6 then
            v6.Hold(v30, 0.45)
        end

        if kkahtie then
            local v97 = kkahtie:Bobber()

            t6[kkahtie] = nil
            v97.Show(false)
            v97.Line(false)
        end

        p1.Sfx("U16PanClang", 0.35, 1.3)
    end

    if v30 then
        v65 = {
            Dur = 0.7000000000000002,
            Final = nil,
            Warp = nil,
            Model = v30,
            Start = Feast + 2.3,
            From = v66,
            Apex = v65,
            To = v64,
            OnLand = v94
        }
        table.insert(t7, v65)
    end

    Crew.Zip(Chef, Feast + 2.75, t5.KCatch, v25)

    v66 = function() -- line: 473
        -- upvalues: Poses (copy), Chef (copy), v6 (copy)
        if Chef then
            Chef:Key(Poses.PanUp, 0.1, {
                Zeta = 0.5
            })
        end

        if v6 then
            v6.Lift = 0.6
        end
    end

    p1.At(Feast + 2.75, v66, nil)
    Crew.Zip(Chef, Feast + 3.3, t5.ChefHome, t5.Katie)

    v66 = function() -- line: 482
        -- upvalues: Poses (copy), kkahtie (copy), v6 (copy)
        if kkahtie then
            kkahtie:Stop("Rod Throw (Hold To Throw)", 0.1)
            kkahtie:Key(Poses.LookHands, 0.25, {
                Zeta = 0.7
            })
        end

        if v6 then
            v6.Lift = 0
        end
    end

    p1.At(Feast + 3.4, v66, nil)

    v66 = function() -- line: 491
        -- upvalues: Crew (copy), v30 (copy), v31 (copy), v6 (copy)
        Crew.Park(v30)

        if v6 then
            v6.Hold(v31, 0.45)
            Crew.Roast(v6.Center() + Vector3.new(0, 0.6, 0), false)
        end
    end

    p1.At(Feast + 3.7, v66, nil)

    local v98 = CFrame.new(0, -0.5, -1.5) * CFrame.Angles(0, 1.5707963267948966, 0)

    local function v99() -- line: 501
        -- upvalues: p1 (copy), Poses (copy), Crew (copy), Feast (copy), Chef (copy), kkahtie (copy), v31 (copy), t7 (copy), v98 (copy), v6 (copy)
        if not (v6 and kkahtie and kkahtie.Root and v31) then
            return
        end

        local v100 = v6.Center() + Vector3.new(0, 0.45, 0)
        local v101 = kkahtie.Root.CFrame * v98

        v6.Hold(nil)

        if Chef then
            Chef:Key(Poses.PanUp, 0.08, {
                Zeta = 0.5
            })
        end

        p1.Sfx("U11GenBigWhoosh", 0.25, 1.7)

        local v102 = v100:Lerp(v101.Position, 0.5) + Vector3.new(0, 2.6, 0)
        local Position = v101.Position

        local function v103() -- line: 512
            -- upvalues: p1 (copy), Poses (copy), Crew (copy), Chef (copy), kkahtie (copy), v31 (copy), v98 (copy)
            Crew.Carry(v31, kkahtie, v98)
            kkahtie:Look(nil)
            kkahtie:Key(Poses.LookHands, 0.15, {
                Zeta = 0.4
            })
            p1.Sfx("U16Pop", 0.5, 0.9)

            if Chef then
                Chef:Key(Poses.Proud, 0.2)
            end
        end

        if v31 then
            table.insert(t7, {
                Dur = 0.39999999999999947,
                Warp = nil,
                Model = v31,
                Start = Feast + 4.4,
                From = v100,
                Apex = v102,
                To = Position,
                OnLand = v103,
                Final = v101
            })
        end
    end

    p1.At(Feast + 4.4, v99, nil)
    p1.Line(Feast + 4.9, "U16VoKatie01")

    v99 = function() -- line: 523
        -- upvalues: Poses (copy), Chef (copy), kkahtie (copy)
        if kkahtie then
            kkahtie:Key(Poses.Shout, 0.2, {
                Zeta = 0.5
            })

            if Chef then
                kkahtie:Look(Chef.Head)
            end
        end
    end

    p1.At(Feast + 4.95, v99, nil)

    local v104

    v64 = function() -- line: 532
        -- upvalues: p1 (copy), Poses (copy), kkahtie (copy), v104 (ref), v1 (copy)
        v104 = p1.Title("ROASTED", "NEW MUTATION", v1)

        if kkahtie then
            kkahtie:Look(nil)
            kkahtie:Key(Poses.LookHands, 0.4)
        end
    end

    p1.At(Feast + 6.6, v64, nil)

    v64 = function() -- line: 539
        -- upvalues: v104 (ref)
        if v104 then
            v104(0.25)
        end
    end

    p1.At(Feast + 8.35, v64, nil)

    v64 = function(p54) -- line: 545
        -- upvalues: Kit (copy), OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v3 (copy), v7 (copy), v9 (copy)
        local v105 = Kit.glide(p54, 1.7)
        local look = Kit.look
        local v106 = 1.2 + 0.5 * v105 + v7.X
        local v107 = -6.2 + v7.Y
        local v108 = 20.8 + v9
        local v109 = v3 + ISLAND_OUT * v106 + ISLAND_RIGHT * v107
        local v111 = Vector3.new(v109.X, v108 + OFF_W1.Y, v109.Z)
        local v112 = 6.5 + v7.X
        local v113 = -1.6 + v7.Y
        local v114 = 19.8 + v9
        local v115 = v3 + ISLAND_OUT * v112 + ISLAND_RIGHT * v113

        return look(v111, (Vector3.new(v115.X, v114 + OFF_W1.Y, v115.Z))), 50
    end

    p1.Shot(Feast + 0, v64)

    v64 = function(p55) -- line: 549
        -- upvalues: Kit (copy), OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v3 (copy), v7 (copy), v9 (copy)
        local v117 = Kit.glide(p55, 1.7)
        local look = Kit.look
        local v118 = -15 + 1.2 * v117
        local v119 = 23 - 0.4 * v117
        local v120 = 5.2 + v7.X
        local v121 = v118 + v7.Y
        local v122 = v119 + v9
        local v123 = v3 + ISLAND_OUT * v120 + ISLAND_RIGHT * v121
        local v125 = Vector3.new(v123.X, v122 + OFF_W1.Y, v123.Z)
        local v126 = 7.2 + v7.X
        local v127 = -1.5 + v7.Y
        local v128 = 19.4 + v9
        local v129 = v3 + ISLAND_OUT * v126 + ISLAND_RIGHT * v127

        return look(v125, (Vector3.new(v129.X, v128 + OFF_W1.Y, v129.Z))), 48 - 2 * v117
    end

    p1.Shot(Feast + 1.7, v64)

    v64 = function() -- line: 553
        -- upvalues: Kit (copy), OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v3 (copy), kkahtie (copy), v7 (copy), v9 (copy), t5 (copy)
        local v131 = if kkahtie then kkahtie:Eyes() else t5.Katie + Vector3.new(0, 4.5, 0)
        local look = Kit.look
        local v132 = v131.Y - 0.2 - OFF_W1.Y - v9
        local v133 = 5.8 + v7.X
        local v134 = -2.1 + v7.Y
        local v135 = v132 + v9
        local v136 = v3 + ISLAND_OUT * v133 + ISLAND_RIGHT * v134

        return look(Vector3.new(v136.X, v135 + OFF_W1.Y, v136.Z), v131), 32
    end

    p1.Shot(Feast + 3.4, v64)

    v64 = function(p56) -- line: 557
        -- upvalues: Kit (copy), OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v3 (copy)
        local v138 = Kit.glide(p56, 2)
        local look = Kit.look
        local v140 = v3 + ISLAND_OUT * (2.6 - 0.6 * v138) + ISLAND_RIGHT * -4.8
        local v142 = Vector3.new(v140.X, 21.4 + OFF_W1.Y, v140.Z)
        local v143 = v3 + ISLAND_OUT * -5.2 + ISLAND_RIGHT * -3.6

        return look(v142, (Vector3.new(v143.X, 19.9 + OFF_W1.Y, v143.Z))), 46 - 2 * v138
    end

    p1.Shot(Feast + 4.4, v64)

    v64 = function(p57) -- line: 562
        -- upvalues: Kit (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), kkahtie (copy), t5 (copy), v98 (copy)
        local v145 = if not (kkahtie and kkahtie.Root) then t5.Katie + Vector3.new(0, 3, 0) else (kkahtie.Root.CFrame * v98).Position
        local v147 = math.rad(-30 + 24 * p57)
        local v148 = Kit.flat(ISLAND_OUT)
        local v149 = Kit.flat(ISLAND_RIGHT)
        local v150 = (v148 * math.cos(v147) + v149 * math.sin(v147)) * 4.2

        return Kit.look(v145 + v150 + Vector3.new(0, 0.9, 0), v145), 36
    end

    p1.Shot(Feast + 6.4, v64)

    v64 = function() -- line: 225
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), JoJo (copy), v28 (copy), t6 (copy)
        local v151 = JoJo and t6[JoJo]

        if v151 then
            v151.DipAt = p1.Clock.T
        end

        Fx.Ripple(D, v28, 2.2, 1.2, nil, 3, 0.12)
        p1.Sfx("WaterDrop", 0.5, 0.9)
        p1.Sfx("Reel", 0.35, 1.2)

        if JoJo then
            JoJo:Key(Poses.HoldLine, 0.15, {
                Zeta = 0.5
            })
        end
    end

    p1.At(Feast + 8.6, v64, nil)

    v64 = function() -- line: 573
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), JoJo (copy), v28 (copy), v32 (copy), t6 (copy)
        if JoJo then
            JoJo:Key(Poses.Brace, 0.12, {
                Zeta = 0.5
            })
        end

        local v152 = JoJo and t6[JoJo]

        if v152 then
            v152.Follow = v32
        end

        Fx.Splash(D, v28, 1.8)
        p1.Sfx("SeaSplash", 0.5, 1.15)
    end

    p1.At(Feast + 8.85, v64, nil)
    v64 = v28 - Vector3.new(0, 1, 0)
    smooth = 8.5 + v8.X
    v95 = 2 + v8.Y
    v65 = 22.95 + v9

    local Every = v3 + ISLAND_OUT * smooth + ISLAND_RIGHT * v95
    local v96 = Every.X
    local Z2 = v65 + OFF_W1.Y
    local X5 = Vector3.new(v96, Z2, Every.Z)

    smooth = function() -- line: 584
        -- upvalues: t5 (copy), v6 (copy)
        if v6 then
            return v6.Center() + Vector3.new(0, 0.8, 0)
        end

        return t5.JCatch + Vector3.new(0, 4, 0)
    end

    v95 = function() -- line: 586
        -- upvalues: p1 (copy), JoJo (copy), v32 (copy), t6 (copy), v6 (copy)
        if v6 then
            v6.Hold(v32, 0.8)
        end

        if JoJo then
            local v153 = JoJo:Bobber()

            t6[JoJo] = nil
            v153.Show(false)
            v153.Line(false)
        end

        p1.Sfx("U16PanClang", 0.4, 1.15)
    end

    if v32 then
        v96 = {
            Dur = 0.5,
            Final = nil,
            Warp = nil,
            Model = v32,
            Start = Feast + 8.85,
            From = v64,
            Apex = X5,
            To = smooth,
            OnLand = v95
        }
        table.insert(t7, v96)
    end

    Crew.Zip(Chef, Feast + 9.05, t5.JCatch, v25, 0.1)

    v64 = function() -- line: 594
        -- upvalues: Poses (copy), Chef (copy), v6 (copy)
        if Chef then
            Chef:Key(Poses.PanUp, 0.08, {
                Zeta = 0.5
            })
        end

        if v6 then
            v6.Lift = 0.6
        end
    end

    p1.At(Feast + 9.05, v64, nil)
    Crew.Zip(Chef, Feast + 9.5, t5.ChefHome, t5.JoJo, 0.1)

    v64 = function() -- line: 603
        -- upvalues: Poses (copy), Crew (copy), JoJo (copy), v32 (copy), v33 (copy), v6 (copy)
        Crew.Park(v32)

        if v6 then
            v6.Lift = 0
            v6.Hold(v33, 0.8)
            Crew.Roast(v6.Center() + Vector3.new(0, 0.8, 0), false)
        end

        if JoJo then
            JoJo:Stop("Rod Throw (Hold)", 0.1)
            JoJo:Key(Poses.LookHands, 0.2, {
                Zeta = 0.7
            })
        end
    end

    p1.At(Feast + 9.62, v64, nil)

    local v154 = CFrame.new(2.6, 0.3, -0.6)

    v94 = function() -- line: 618
        -- upvalues: p1 (copy), Poses (copy), Crew (copy), Feast (copy), Chef (copy), JoJo (copy), v33 (copy), t7 (copy), v154 (copy), v6 (copy)
        if not (v6 and JoJo and JoJo.Root and v33) then
            return
        end

        local v155 = v6.Center() + Vector3.new(0, 0.8, 0)
        local v156 = JoJo.Root.CFrame * v154

        v6.Hold(nil)

        if Chef then
            Chef:Key(Poses.PanUp, 0.06, {
                Zeta = 0.5
            })
        end

        p1.Sfx("U11GenBigWhoosh", 0.25, 1.9)

        local v157 = v155:Lerp(v156.Position, 0.5) + Vector3.new(0, 2.4, 0)
        local Position = v156.Position

        local function v158() -- line: 629
            -- upvalues: p1 (copy), Poses (copy), Crew (copy), JoJo (copy), v33 (copy), v154 (copy)
            Crew.Carry(v33, JoJo, v154)
            JoJo:Key(Poses.LookHands, 0.12, {
                Zeta = 0.4
            })
            p1.Sfx("U16Pop", 0.5, 0.8)
            p1.Sfx("U9BootThud", 0.3, 1.3)
        end

        if v33 then
            table.insert(t7, {
                Dur = 0.25,
                Warp = nil,
                Model = v33,
                Start = Feast + 9.8,
                From = v155,
                Apex = v157,
                To = Position,
                OnLand = v158,
                Final = v156
            })
        end
    end

    p1.At(Feast + 9.8, v94, nil)
    p1.Line(Feast + 10.1, "U16VoJojo01")

    v94 = function() -- line: 637
        -- upvalues: Poses (copy), Chef (copy), JoJo (copy)
        if JoJo then
            JoJo:Key(Poses.Shout, 0.18, {
                Zeta = 0.5
            })

            if Chef then
                JoJo:Look(Chef.Head)
            end
        end
    end

    p1.At(Feast + 10.15, v94, nil)

    v94 = function() -- line: 645
        -- upvalues: Poses (copy), Chef (copy), t5 (copy)
        if Chef then
            Chef:Stand(t5.ChefHome, t5.CapCast)
            Chef:Key(Poses.Proud, 0.3)
        end
    end

    p1.At(Feast + 10.6, v94, nil)

    v94 = function(p58) -- line: 652
        -- upvalues: Kit (copy), OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v3 (copy), v8 (copy), v9 (copy)
        local v159 = Kit.glide(p58, 1)
        local look = Kit.look
        local v160 = 15 - 1 * v159
        local v161 = 5.2 + v8.X
        local v162 = v160 + v8.Y
        local v163 = 23 + v9
        local v164 = v3 + ISLAND_OUT * v161 + ISLAND_RIGHT * v162
        local v166 = Vector3.new(v164.X, v163 + OFF_W1.Y, v164.Z)
        local v167 = 7.2 + v8.X
        local v168 = 1.5 + v8.Y
        local v169 = 19.4 + v9
        local v170 = v3 + ISLAND_OUT * v167 + ISLAND_RIGHT * v168

        return look(v166, (Vector3.new(v170.X, v169 + OFF_W1.Y, v170.Z))), 48
    end

    p1.Shot(Feast + 8.6, v94)

    v94 = function(p59) -- line: 656
        -- upvalues: Kit (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), JoJo (copy), t5 (copy)
        local v172 = if JoJo then JoJo:Eyes() else t5.JoJo + Vector3.new(0, 4.5, 0)
        local v173 = Kit.glide(p59, 2)
        local v174 = v172 + Kit.flat(ISLAND_OUT) * (5 - 0.4 * v173) + Kit.flat(ISLAND_RIGHT) * 0.4 + Vector3.new(0, 0.4, 0)

        return Kit.look(v174, v172 - Kit.flat(ISLAND_RIGHT) * 0.2 - Vector3.new(0, 0.7, 0)), 48 - 3 * v173
    end

    p1.Shot(Feast + 9.6, v94)

    v94 = function() -- line: 666
        -- upvalues: Poses (copy), Captain (copy), kkahtie (copy), JoJo (copy)
        for _, v175 in ipairs({ kkahtie, JoJo }) do
            if v175 and Captain then
                v175:Look(Captain.Head)
                v175:Key(Poses.LookHands, 0.4)
            end
        end
    end

    p1.At(Feast + 11.6, v94, nil)
    walk(Captain, 11.6, 12.3, t5.CapBack, t5.CapCast, v25)
    cast(Captain, 12.3, 12.65, v29, 0.55, 5)

    v94 = function() -- line: 676
        -- upvalues: p1 (copy)
        p1.MusicTo(p1.Music * 0.3, 0.4)
    end

    p1.At(Feast + 12.9, v94, nil)

    v94 = function() -- line: 679
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), Captain (copy), v29 (copy), t6 (copy)
        local v176 = Captain and t6[Captain]

        if v176 then
            v176.DipAt = p1.Clock.T
        end

        Fx.Ripple(D, v29, 6, 1.6, nil, 4, 0.15)
        p1.Sfx("HollowBrewBubbles", 0.5, 0.6)
        p1.Sfx("Reel", 0.5, 0.9)
        p1.Rumble(Enum.HapticEffectType.GameplayCollision)
        D:Shake(0.006, 6)

        if Captain then
            Captain:Key(Poses.Brace, 0.2, {
                Zeta = 0.5
            })
        end
    end

    p1.At(Feast + 13.6, v94, nil)

    v94 = function() -- line: 693
        -- upvalues: p1 (copy), D (copy), Fx (copy), Captain (copy), kkahtie (copy), JoJo (copy), v29 (copy), v34 (copy), t6 (copy)
        local v177 = Captain and t6[Captain]

        if v177 then
            v177.Follow = v34
        end

        Fx.Splash(D, v29, 4.5)
        Fx.Mist(D, v29 + Vector3.new(0, 2, 0), 1.4, nil, 18)
        p1.Sfx("SeaSplash", 0.9, 0.8)
        p1.Sfx("U11GenBigWhoosh", 0.5, 0.8)
        p1.MusicTo(p1.Music * 1.15, 0.2)

        for _, v178 in ipairs({ kkahtie, JoJo, Captain }) do
            if v178 then
                v178:Look(v34 and v34.PrimaryPart or nil)
            end
        end
    end

    p1.At(Feast + 13.9, v94, nil)
    v94 = v29 - Vector3.new(0, 6, 0)

    local v179 = v3 + ISLAND_OUT * 15 + ISLAND_RIGHT * 1.2

    smooth = Vector3.new(v179.X, 35.95 + OFF_W1.Y, v179.Z)

    v95 = function() -- line: 709
        -- upvalues: Captain (copy), t6 (copy)
        if not Captain then
            return
        end

        local v180 = Captain:Bobber()

        t6[Captain] = nil
        v180.Show(false)
        v180.Line(false)
    end

    if v34 then
        v96 = {
            Dur = 2.0999999999999996,
            Model = v34,
            Start = Feast + 13.9,
            From = v94,
            Apex = smooth,
            To = v39,
            OnLand = v95,
            Final = v40,
            Warp = slowWarp
        }
        table.insert(t7, v96)
    end

    v94 = function() -- line: 712
        -- upvalues: p1 (copy), D (copy)
        D:RampTimeScale(0.3, 0.3)
        p1.MusicTo(p1.Music * 0.6, 0.3)
    end

    p1.At(Feast + 14.25, v94, nil)

    v94 = function() -- line: 716
        -- upvalues: p1 (copy), D (copy)
        D:RampTimeScale(1, 0.4)
        p1.MusicTo(p1.Music * 1.1, 0.4)
    end

    p1.At(Feast + 15.45, v94, nil)

    v94 = function() -- line: 720
        -- upvalues: p1 (copy), D (copy), Poses (copy), Crew (copy), Captain (copy), Chef (copy), kkahtie (copy), JoJo (copy), mitex (copy), t5 (copy), v34 (copy), v39 (copy), v40 (copy), t6 (copy), v6 (copy)
        if v34 then
            Crew.Park(v34)
            v34:PivotTo(v40)
        end

        if Captain then
            local v181 = Captain:Bobber()

            t6[Captain] = nil
            v181.Show(false)
            v181.Line(false)
        end

        local CapHug = t5.CapHug
        local Recoil = Poses.Recoil

        if Captain then
            Captain:StopClips(0)
            Captain:Rest(0)
            Captain:Stand(CapHug, v39)
            Captain:Set(Recoil or Poses.Standing)
            Captain:Look(nil)
        end

        if Captain then
            Captain:Rod(nil)
        end

        local KatieAfter, CapHug2 = t5.KatieAfter, t5.CapHug
        local Recoil2 = Poses.Recoil

        if kkahtie then
            kkahtie:StopClips(0)
            kkahtie:Rest(0)
            kkahtie:Stand(KatieAfter, CapHug2)
            kkahtie:Set(Recoil2 or Poses.Standing)
            kkahtie:Look(nil)
        end

        local JoJoAfter, CapHug3 = t5.JoJoAfter, t5.CapHug
        local Recoil3 = Poses.Recoil

        if JoJo then
            JoJo:StopClips(0)
            JoJo:Rest(0)
            JoJo:Stand(JoJoAfter, CapHug3)
            JoJo:Set(Recoil3 or Poses.Standing)
            JoJo:Look(nil)
        end

        local MitexAfter, CapHug4 = t5.MitexAfter, t5.CapHug
        local Sit = Poses.Sit

        if mitex then
            mitex:StopClips(0)
            mitex:Rest(0)
            mitex:Stand(MitexAfter, CapHug4)
            mitex:Set(Sit or Poses.Standing)
            mitex:Look(nil)
        end

        local HeroEntry = p1.HeroEntry
        local HeroAfter, CapHug5 = t5.HeroAfter, t5.CapHug
        local Cheer = Poses.Cheer

        if HeroEntry then
            HeroEntry:StopClips(0)
            HeroEntry:Rest(0)
            HeroEntry:Stand(HeroAfter, CapHug5)
            HeroEntry:Set(Cheer or Poses.Standing)
            HeroEntry:Look(nil)
        end

        if Chef then
            Chef:Stand(t5.ChefHome, t5.CapHug)
            Chef:Set(Poses.Neutral)
            Chef:Look(v34 and v34.PrimaryPart or nil)
        end

        if v6 then
            v6.Hold(nil)
            v6.Lift = 0
        end

        D:SetTimeScale(1)
    end

    p1.At(Feast + 16, v94, true)

    v94 = function() -- line: 746
        -- upvalues: p1 (copy), D (copy), Fx (copy), W (copy), OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v3 (copy), v2 (copy)
        local Splash = Fx.Splash
        local v187 = v3 + ISLAND_OUT * 9 + ISLAND_RIGHT * 1.2

        Splash(D, Vector3.new(v187.X, W + OFF_W1.Y, v187.Z), 4)

        local Mist = Fx.Mist
        local v189 = v3 + ISLAND_OUT * 0.5 + ISLAND_RIGHT * 1.2

        Mist(D, Vector3.new(v189.X, 17.45 + OFF_W1.Y, v189.Z), 1.2, v2, 16)
        p1.Sfx("SeaSplash", 0.8, 0.7)
        p1.Sfx("U9BootThud", 0.8, 0.55)
        p1.Sfx("U11GenSlowBoom", 0.6, 0.9)
        p1.Punch(0.08, 6, 0.4)
        D:Shake(0.02, 4)
        p1.Rumble(Enum.HapticEffectType.GameplayCollision)
    end

    p1.At(Feast + 16, v94, nil)

    v94 = function() -- line: 756
        -- upvalues: p1 (copy), Poses (copy), kkahtie (copy), JoJo (copy)
        p1.Sfx("U15Cheer", 0.55, 1)

        for _, v191 in ipairs({ kkahtie, JoJo }) do
            if v191 then
                v191:Key(Poses.Cheer, 0.3, {
                    Zeta = 0.45
                })
            end
        end
    end

    p1.At(Feast + 16.25, v94, nil)

    v94 = function() -- line: 764
        -- upvalues: p1 (copy), Poses (copy), Captain (copy), v34 (copy)
        if Captain then
            Captain:Key(Poses.Hug, 0.3, {
                Zeta = 0.55
            })
            Captain:Look(v34 and v34.PrimaryPart or nil)
        end

        p1.Sfx("U16Pop", 0.25, 0.7)
    end

    p1.At(Feast + 16.3, v94, nil)
    walk(Chef, 16.35, 17, t5.ChefHome, t5.ChefUp, t5.CapHug)

    v94 = function() -- line: 772
        -- upvalues: Poses (copy), Captain (copy), Chef (copy), v6 (copy)
        if Chef then
            Chef:Key(Poses.PanUp, 0.3, {
                Zeta = 0.6
            })

            if Captain then
                Chef:Look(Captain.Head)
            end
        end

        if v6 then
            v6.Lift = 0.3
        end
    end

    p1.At(Feast + 17, v94, nil)

    v94 = function() -- line: 783
        -- upvalues: p1 (copy), Poses (copy), Captain (copy), Chef (copy), t5 (copy)
        if Captain then
            Captain:Stand(t5.CapHug, t5.ChefUp)
            Captain:Key(Poses.Halt, 0.2, {
                Zeta = 0.5
            })
            Captain:Look(Chef and Chef.Head or nil)
        end

        p1.Sfx("Swoosh", 0.3, 0.9)
        p1.MusicTo(p1.Music * 0.45, 0.3)
    end

    p1.At(Feast + 17, v94, nil)
    p1.Line(Feast + 17.25, "U16VoCaptain03")

    for v194, v195 in ipairs(t1) do
        v96 = 17.25 + v195

        Z2 = function() -- line: 794
            -- upvalues: p1 (copy), Poses (copy), Captain (copy), v194 (copy)
            if Captain then
                Captain:Key(if v194 % 2 == 1 then Poses.Glare else Poses.Halt, 0.12, {
                    Zeta = 0.5
                })
            end

            p1.Sfx("U9BootThud", 0.2, 1.4 + v194 * 0.1)
        end

        p1.At(Feast + v96, Z2, nil)
    end

    v94 = function() -- line: 801
        -- upvalues: p1 (copy), Poses (copy), Chef (copy)
        if Chef then
            Chef:Key(Poses.Shrug, 0.3, {
                Zeta = 0.6
            })
        end

        p1.MusicTo(p1.Music * 0.6, 0.3)
    end

    p1.At(Feast + 19.7, v94, nil)

    v94 = function() -- line: 807
        -- upvalues: Poses (copy), Chef (copy)
        if Chef then
            Chef:Key(Poses.PanUp, 0.12, {
                Zeta = 0.5
            })
        end
    end

    p1.At(Feast + 20.08, v94, nil)

    v94 = function() -- line: 812
        -- upvalues: p1 (copy), Crew (copy), Feast (copy), Handle (ref), v42 (ref), makeRoastHat (copy), t7 (copy), v6 (copy)
        if p1.Skipped() then
            return
        end

        v42 = makeRoastHat()
        p1.CapHat(false)
        p1.Sfx("Swoosh", 0.45, 1.5)

        if not (v42 and Handle) then
            return
        end

        local Position = Handle.Position
        local v197 = v42
        local v199 = Position:Lerp(v6 and v6.Center() or Position, 0.5) + Vector3.new(0, 2.2, 0)

        local function v200() -- line: 822
            -- upvalues: Position (copy), v6 (copy)
            if v6 then
                return v6.Center() + Vector3.new(0, 0.5, 0)
            end

            return Position
        end

        local function v201() -- line: 824
            -- upvalues: v197 (copy), Crew (copy), v6 (copy)
            if v6 then
                v6.Hold(v197, 0.5)
                Crew.Roast(v6.Center() + Vector3.new(0, 0.6, 0), true)
                Crew.Tint(v197, Crew.ROAST_COLOR)

                if v197.PrimaryPart then
                    Crew.Steam(v197.PrimaryPart, 6, 0.5)
                end
            end
        end

        if v197 then
            table.insert(t7, {
                Dur = 0.35,
                Final = nil,
                Warp = nil,
                Model = v197,
                Start = Feast + 20.2,
                From = Position,
                Apex = v199,
                To = v200,
                OnLand = v201
            })
        end
    end

    p1.At(Feast + 20.2, v94, nil)

    v94 = function() -- line: 836
        -- upvalues: p1 (copy), Poses (copy), Captain (copy)
        if Captain then
            Captain:Key(Poses.HatLook, 0.25, {
                Zeta = 0.6
            })
        end

        p1.MusicTo(p1.Music * 0.25, 0.3)
    end

    p1.At(Feast + 20.8, v94, nil)

    v94 = function() -- line: 842
        -- upvalues: Poses (copy), Chef (copy)
        if Chef then
            Chef:Look(nil)
            Chef:Key(Poses.Sniff, 0.3, {
                Zeta = 0.6
            })
        end
    end

    p1.At(Feast + 21.2, v94, nil)
    p1.Line(Feast + 21.3, "U16VoChef02")

    v94 = function() -- line: 849
        -- upvalues: p1 (copy)
        p1.CapHat(false)
    end

    p1.At(Feast + 23, v94, true)

    v94 = function() -- line: 852
        -- upvalues: p1 (copy), Poses (copy), Captain (copy), kkahtie (copy), JoJo (copy)
        if Captain then
            Captain:Look(nil)
            Captain:Key(Poses.Slump, 0.5)
        end

        p1.Sfx("U15Ooh", 0.3, 1.45)

        for _, v202 in ipairs({ kkahtie, JoJo }) do
            if v202 and Captain then
                v202:Look(Captain.Head)
                v202:Key(Poses.Delight, 0.3, {
                    Zeta = 0.5
                })
            end
        end

        p1.MusicTo(p1.Music * 0.8, 0.6)
    end

    p1.At(Feast + 23, v94, nil)

    v94 = function(p60) -- line: 867
        -- upvalues: Kit (copy), OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v3 (copy)
        local v204 = Kit.smooth((math.clamp(p60 / 2.3000000000000007, 0, 1)))
        local look = Kit.look
        local v205 = -2.6 + 2.4 * v204
        local v206 = 21.6 + 0.3 * v204
        local v207 = v3 + ISLAND_OUT * v205 + ISLAND_RIGHT * 0.8
        local v209 = Vector3.new(v207.X, v206 + OFF_W1.Y, v207.Z)
        local v210 = v3 + ISLAND_OUT * 14 + ISLAND_RIGHT * 0

        return look(v209, (Vector3.new(v210.X, 19 + OFF_W1.Y, v210.Z))), 44 - 6 * v204
    end

    p1.Shot(Feast + 11.6, v94)

    v94 = function(p61) -- line: 871
        -- upvalues: Kit (copy), OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v3 (copy)
        local v212 = Kit.glide(p61, 2.0999999999999996)
        local look = Kit.look
        local v214 = v3 + ISLAND_OUT * (8 - 1.5 * v212) + ISLAND_RIGHT * -34
        local v216 = Vector3.new(v214.X, 30 + OFF_W1.Y, v214.Z)
        local v217 = 28 - 3 * v212
        local v218 = v3 + ISLAND_OUT * 11 + ISLAND_RIGHT * 1.2

        return look(v216, (Vector3.new(v218.X, v217 + OFF_W1.Y, v218.Z))), 54
    end

    p1.Shot(Feast + 13.9, v94)

    v94 = function(p62) -- line: 875
        -- upvalues: Kit (copy), OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v3 (copy)
        local v220 = Kit.punch(p62, 0.05, 0.4)
        local look = Kit.look
        local v221 = v3 + ISLAND_OUT * -4.5 + ISLAND_RIGHT * -6.5
        local v223 = Vector3.new(v221.X, 18 + OFF_W1.Y, v221.Z)
        local v224 = v3 + ISLAND_OUT * 3 + ISLAND_RIGHT * 1.2

        return look(v223, (Vector3.new(v224.X, 20.4 + OFF_W1.Y, v224.Z))), 52 + 8 * v220
    end

    p1.Shot(Feast + 16, v94)

    v94 = function(p63) -- line: 880
        -- upvalues: Kit (copy), OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v3 (copy), Captain (copy), t5 (copy), t1 (copy)
        local v226 = if Captain then Captain:Eyes() else t5.CapHug + Vector3.new(0, 4.6, 0)
        local n3 = 0

        for _, v227 in ipairs(t1) do
            local v228 = p63 - (0.1999999999999993 + v227)

            if v228 > 0 then
                n3 += Kit.ease(math.clamp(v228 / 0.12, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            end
        end

        local look = Kit.look
        local v230 = v226.Y - 0.3 - OFF_W1.Y
        local v231 = v3 + ISLAND_OUT * -6 + ISLAND_RIGHT * 1.6

        return look(Vector3.new(v231.X, v230 + OFF_W1.Y, v231.Z), v226), 40 - n3 * 4
    end

    p1.Shot(Feast + 17.05, v94)

    v94 = function(p64) -- line: 891
        -- upvalues: Kit (copy), OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v3 (copy)
        local v233 = Kit.glide(p64, 1.6000000000000014)
        local look = Kit.look
        local v235 = v3 + ISLAND_OUT * (-4 - 0.4 * v233) + ISLAND_RIGHT * -7
        local v237 = Vector3.new(v235.X, 20.2 + OFF_W1.Y, v235.Z)
        local v238 = v3 + ISLAND_OUT * -3.2 + ISLAND_RIGHT * 0.2

        return look(v237, (Vector3.new(v238.X, 20 + OFF_W1.Y, v238.Z))), 42
    end

    p1.Shot(Feast + 19.7, v94)

    v94 = function(p65) -- line: 895
        -- upvalues: Kit (copy), ISLAND_OUT (copy), Captain (copy), Chef (copy), t5 (copy), v6 (copy)
        local v240 = if Chef then Chef:Eyes() else t5.ChefUp + Vector3.new(0, 4.6, 0)
        local v241 = if not (Chef and Chef.Root) then ISLAND_OUT else Kit.flat(Chef.Root.CFrame.LookVector)
        local v243 = Kit.smooth((math.clamp(p65 / 1.6999999999999993, 0, 1)))
        local v244 = if not (Captain and Captain.Head) then v240 + v241 * 2.5 else Captain.Head.Position
        local v245 = if not (v6 and v6.Frame) then v244 else v6.Center() + Vector3.new(0, 0.5, 0)
        local v246 = (v240 + v244 + v245) / 3
        local v247 = v241 * 0.5000000000000001 + v241:Cross((Vector3.new(0, 1, 0))) * 0.8660254037844386

        return Kit.look(v246 + v247 * (7 - 0.4 * v243) - Vector3.new(0, 0.2, 0), v246 - Vector3.new(0, 0.3, 0)), 40
    end

    p1.Shot(Feast + 21.3, v94)

    v94 = function() -- line: 907
        -- upvalues: Kit (copy), OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v3 (copy), Captain (copy), t5 (copy)
        local v248 = if Captain then Captain:Eyes() else t5.CapHug + Vector3.new(0, 4.6, 0)
        local look = Kit.look
        local v249 = v248.Y - 0.2 - OFF_W1.Y
        local v250 = v3 + ISLAND_OUT * -7 + ISLAND_RIGHT * 0.4

        return look(Vector3.new(v250.X, v249 + OFF_W1.Y, v250.Z), v248), 34
    end

    p1.Shot(Feast + 23, v94)
end
