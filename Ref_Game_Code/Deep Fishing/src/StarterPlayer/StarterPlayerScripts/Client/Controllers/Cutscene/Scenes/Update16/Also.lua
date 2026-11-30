-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local t1 = {
    13.35, 13.62, 13.86, 14.06, 14.22, 14.34
}
local Unit = (Vector3.new(0.17, 0, -0.98)).Unit
local v1 = Color3.fromRGB(255, 150, 70)
local v2 = Color3.fromRGB(255, 206, 90)
local v3 = Color3.fromRGB(255, 170, 90)
local v4 = Color3.fromRGB(230, 150, 70)
local v5 = Color3.fromRGB(255, 214, 110)
local t2 = {
    ClockTime = 16.6,
    Brightness = 2.3,
    OutdoorAmbient = Color3.fromRGB(160, 128, 110)
}
local t3 = {
    Density = 0.26,
    Offset = 0.1,
    Haze = 1.4,
    Glare = 0.15,
    Color = Color3.fromRGB(255, 196, 146),
    Decay = Color3.fromRGB(200, 116, 78)
}
local t4 = {
    Saturation = 0.18,
    Contrast = 0.1,
    Brightness = 0.02,
    TintColor = Color3.fromRGB(255, 234, 210)
}
local t5 = {
    ClockTime = 17.5,
    Brightness = 2.2,
    OutdoorAmbient = Color3.fromRGB(170, 130, 100)
}
local t6 = {
    Density = 0.3,
    Offset = 0.1,
    Haze = 1.8,
    Glare = 0.4,
    Color = Color3.fromRGB(255, 190, 130),
    Decay = Color3.fromRGB(210, 110, 70)
}
local t7 = {
    Saturation = 0.22,
    Contrast = 0.14,
    Brightness = 0,
    TintColor = Color3.fromRGB(255, 226, 196)
}

return function(p1) -- line: 75
    -- upvalues: ReplicatedStorage (copy), t1 (copy), Unit (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), t7 (copy)
    local D, B, Kit, Fx = p1.D, p1.B, p1.Kit, p1.Fx
    local Poses, Set, Crew = p1.Poses, p1.Set, p1.Crew
    local Also = B.Also
    local W = p1.W
    local Places = Set.Places
    local OFF_W1, ISLAND_OUT, ISLAND_RIGHT, BEACH = Places.OFF_W1, Places.ISLAND_OUT, Places.ISLAND_RIGHT, Places.BEACH
    local PLATEAU = Places.PLATEAU
    local v6 = Places.ISLAND_DOCK + OFF_W1

    local function F(p2, p3, p4) -- line: 84
        -- upvalues: OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v6 (copy)
        local v7 = v6 + ISLAND_OUT * p2 + ISLAND_RIGHT * p3

        return (Vector3.new(v7.X, p4 + OFF_W1.Y, v7.Z))
    end

    local function P(p5, p6, p7) -- line: 88
        -- upvalues: OFF_W1 (copy)
        return Vector3.new(p5, p6, p7) + OFF_W1
    end

    local function at(p8, p9, p10) -- line: 91
        -- upvalues: p1 (copy), Also (copy)
        p1.At(Also + p8, p9, p10)
    end

    local function shot(p11, p12) -- line: 94
        -- upvalues: p1 (copy), Also (copy)
        p1.Shot(Also + p11, p12)
    end

    local v9, _, JoJo, kkahtie = p1.Cast.Captain, p1.Cast.Chef, p1.Cast.JoJo, p1.Cast.kkahtie
    local _ = p1.Cast.mitex
    local RodSkins = ReplicatedStorage.Prefabs.Items:FindFirstChild("RodSkins")
    local Egg, Apple, Token = Set.Egg, Set.Apple, Set.Token

    v9 = v6 + ISLAND_OUT * -5 + ISLAND_RIGHT * -4.4

    local v12 = Vector3.new(v9.X, BEACH + OFF_W1.Y, v9.Z)
    local X = v6 + ISLAND_OUT * -5 + ISLAND_RIGHT * 4.4
    local v14 = Vector3.new(X.X, BEACH + OFF_W1.Y, X.Z)

    X = v6 + ISLAND_OUT * 4.5 + ISLAND_RIGHT * 0

    local v15 = Vector3.new(X.X, 19.9 + OFF_W1.Y, X.Z)
    local v10 = v6 + ISLAND_OUT * -11.5 + ISLAND_RIGHT * 2.5
    local v16 = Vector3.new(v10.X, PLATEAU + OFF_W1.Y, v10.Z)

    v10 = v6 + ISLAND_OUT * 3.2 + ISLAND_RIGHT * -1.2

    local v17 = Vector3.new(v10.X, 16.95 + OFF_W1.Y, v10.Z)
    local v11 = v6 + ISLAND_OUT * 10.5 + ISLAND_RIGHT * 2.2
    local v19 = Vector3.new(v11.X, W + OFF_W1.Y, v11.Z)
    local v13 = v6 + ISLAND_OUT * -1 + ISLAND_RIGHT * 1.3
    local v21 = Vector3.new(v13.X, 16.95 + OFF_W1.Y, v13.Z)
    local v22 = Vector3.new(-680.3, 18.2, -289.2) + OFF_W1
    local v23 = Vector3.new(-680, W, -300.5) + OFF_W1
    local v24 = v23 + Vector3.new(0, 5, 0)
    local v25 = Vector3.new(-687.5, W - 0.5, -318) + OFF_W1
    local v27 = Vector3.new(-676, W - 0.5, -310) + OFF_W1
    local v28 = Vector3.new(-676.4, 20.6, -294.2) + OFF_W1

    local function rest(p13, p14, p15) -- line: 118
        if not p13 then
            return nil
        end

        local BoundingBox, BoundingBox2 = p13:GetBoundingBox()
        local v29 = p13:GetPivot().Position.Y - (BoundingBox.Position.Y - BoundingBox2.Y / 2)

        return CFrame.new(p14 + Vector3.new(0, 1, 0) * v29) * CFrame.Angles(0, math.rad(p15), 0)
    end

    local v30 = rest(Egg, v16, 200)
    local v31 = rest(Apple, v21, 150)
    local v32 = if v31 then v31.Position.Y - v21.Y else 1.3
    local t8 = {}

    local function keep(p16) -- line: 131
        -- upvalues: t8 (copy)
        if p16 then
            table.insert(t8, p16)
        end
    end

    local function clearGlows() -- line: 136
        -- upvalues: t8 (copy)
        for _, v33 in ipairs(t8) do
            if v33.Parent then
                v33:Destroy()
            end
        end

        table.clear(t8)
    end

    local function skin(p17, p18, p19) -- line: 144
        -- upvalues: D (copy), Fx (copy), RodSkins (copy), t8 (copy)
        if p17 and RodSkins and RodSkins:FindFirstChild(p18) then
            local _, v34 = p17:Rod(p18, RodSkins)

            if v34 then
                local v35 = Fx.Glow(D, v34, p19, 0.8, 8)

                if v35 then
                    table.insert(t8, v35)
                end
            end
        end
    end

    local function heroRod(p20, p21) -- line: 153
        if not (p20 and p20.RodModel) then
            return
        end

        local RodModel = p20.RodModel

        if p21 then
            RodModel.Parent = p20.Model
        else
            RodModel.Parent = nil
        end
    end

    local function handOf(p22) -- line: 158
        -- upvalues: v22 (copy)
        local v36 = p22 and p22.Model:FindFirstChild("RightHand")

        if v36 then
            return v36.Position + Vector3.new(0, 0.55, 0)
        end

        return v22 + Vector3.new(0, 7, 0)
    end

    local t9 = {
        On = false,
        DipAt = nil,
        Follow = nil,
        Pos = v19
    }

    local function setFloat(p23, p24) -- line: 168
        -- upvalues: t9 (copy)
        local v37 = p23 and p23:Bobber()

        t9.On = p24 ~= nil
        t9.Pos = p24 or t9.Pos
        t9.DipAt = nil
        t9.Follow = nil

        if v37 then
            v37.Show(t9.On)
            v37.Line(t9.On, 1.5)
        end
    end

    local v38 = Fx.Part(D.Folder, {
        Name = "TokenStreak",
        Size = Vector3.new(0.4, 0.4, 0.4),
        Transparency = 1
    })

    Fx.Glow(D, v38, v5, 3.2, 10)

    local v39 = Fx.Light(v38, v5, 10, 0)

    v38.Parent = nil

    local function streakAt(p25) -- line: 185
        -- upvalues: Kit (copy), v23 (copy), v25 (copy), v27 (copy)
        local v40 = Kit.ease((p25 - 7.6) / 1.200000000000001, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

        return Kit.bezier(v25, v27, v23 - Vector3.new(0, 0.6, 0), v40)
    end

    local function tokenAt(p26, p27) -- line: 191
        -- upvalues: Kit (copy), v23 (copy), v24 (copy)
        local v41 = v24 + Vector3.new(0, 0.6, 0)

        if p26 < 10.2 then
            local v42 = Kit.ease((p26 - 9.8) / 0.3999999999999986, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

            return (v23 - Vector3.new(0, 0.6, 0)):Lerp(v24, v42)
        end

        if p26 < 11.35 then
            local v43 = (p26 - 10.2) / 1.1500000000000004

            return v24 + Vector3.new(0, 1, 0) * (0.6 * Kit.smooth(v43))
        end

        if p26 < 11.95 then
            local v44 = Kit.ease((p26 - 11.35) / 0.5999999999999996, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

            return Kit.bezier(v41, v41:Lerp(p27, 0.5) + Vector3.new(0, 1.6, 0), p27, v44)
        end

        return p27
    end

    local function spinRate(p28) -- line: 205
        if p28 < 10.2 then
            return 14
        end

        if p28 < 11.35 then
            return 2.2
        end

        if p28 < 11.95 then
            return 8
        end

        return 1.5
    end

    local t10 = {}

    for v45, v46 in ipairs(Set.Loot or {}) do
        t10[v45] = {
            Scale = 1,
            Model = v46,
            Base = v46:GetScale()
        }
    end

    local function lootScale(p29, p30) -- line: 221
        local v47 = math.max(p30, 0.05)

        if math.abs(p29.Scale - v47) > 0.01 then
            p29.Scale = v47
            p29.Model:ScaleTo(p29.Base * v47)
        end
    end

    local function parkLoot() -- line: 228
        -- upvalues: p1 (copy), t10 (copy)
        for _, v49 in ipairs(t10) do
            local v50 = math.max(1, 0.05)

            if math.abs(v49.Scale - v50) > 0.01 then
                v49.Scale = v50
                v49.Model:ScaleTo(v49.Base * v50)
            end

            p1.Park(v49.Model)
        end
    end

    local function lootAt(p31, p32, p33) -- line: 235
        -- upvalues: Kit (copy), v22 (copy), t10 (copy), t1 (copy), Unit (copy)
        local v52 = t1[p31]

        if not v52 or p32 < v52 then
            return nil, 0
        end

        local v53 = p32 - v52
        local v56 = (p31 - 1) / math.max(#t10, 1) * 3.141592653589793 * 2 + 1.6 * (p32 - t1[1])
        local v59 = Vector3.new(math.cos(v56), 0, (math.sin(v56)))
        local v62 = 3.4 - 1.8 * v59:Dot(Unit) + math.sin(p32 * 2.4 + p31) * 0.2
        local v63 = v22 + v59 * 2.9 + Vector3.new(0, 1, 0) * v62
        local v65 = Kit.ease(math.min(v53 / 0.5, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local v68 = p33:Lerp(v63, v65) + Vector3.new(0, 1, 0) * (math.sin(v65 * 3.141592653589793) * 1.2)
        local v70 = Kit.ease(math.min(v53 / 0.35, 1), Enum.EasingStyle.Back, Enum.EasingDirection.Out)

        return CFrame.new(v68) * CFrame.Angles(math.sin(p32 * 1.7 + p31) * 0.25, p32 * 1.8 + p31, 0), v70
    end

    local v73
    local n1 = 0

    p1.Every(function(p34) -- line: 254
        -- upvalues: p1 (copy), Kit (copy), Also (copy), Egg (copy), Apple (copy), Token (copy), v19 (copy), v22 (copy), v23 (copy), v25 (copy), v27 (copy), v30 (copy), v31 (copy), t9 (copy), v38 (copy), tokenAt (copy), t10 (copy), lootAt (copy), v73 (ref), n1 (ref), v32 (copy), t1 (copy)
        local v74 = p34 - Also
        local v75 = if v73 then math.clamp(p34 - v73, 0, 0.1) else 0

        v73 = p34

        local HeroEntry = p1.HeroEntry

        if Egg and v30 and v74 >= 2.6 and v74 < 4.7 then
            local v77 = v74 - 2.6
            local v81 = math.sin(v77 * 22) * 0.08 * math.min(v77 / 0.6, 1)
            local n2 = 0

            for _, v82 in ipairs({ 3.3, 3.95 }) do
                local v83 = (v74 - v82) / 0.32

                if v83 >= 0 and v83 <= 1 then
                    n2 = Kit.hop(v83, 0.5)
                end
            end

            Egg:PivotTo(v30 * CFrame.new(0, n2, 0) * CFrame.Angles(v81 * 0.6, 0, v81))
        end

        if Apple and v31 and v74 >= 5.15 and v74 < 7.6 then
            if v74 < 5.95 then
                local v84 = (v74 - 5.15) / 0.7999999999999998
                local v85 = v19 + Vector3.new(0, 1, 0) * v32 * 0.4
                local Position = v31.Position
                local v86 = Kit.bezier(v85, v85:Lerp(Position, 0.5) + Vector3.new(0, 13, 0), Position, v84)

                Apple:PivotTo(CFrame.new(v86) * CFrame.Angles(v84 * 5, v84 * 3, 0))
                t9.Follow = v86
            else
                local v87 = v74 - 6.9
                local v88 = if v87 > 0 then Kit.wobble(v87, 2.4, 3) * 0.12 else 0

                Apple:PivotTo(v31 * CFrame.Angles(v88, 0, v88 * 0.6))
            end
        end

        local v89 = HeroEntry and HeroEntry.BobberRig

        if v89 and t9.On then
            if t9.Follow then
                v89.Place(t9.Follow)
            else
                local v90 = 0

                if t9.DipAt and t9.DipAt < p34 then
                    local v91 = p34 - t9.DipAt

                    v90 = math.exp(-v91 * 2.5) * -0.45 * math.abs((math.sin(v91 * 13)))
                end

                v89.Place(t9.Pos + Vector3.new(0, 1, 0) * (math.sin(p34 * 3) * 0.08 + 0.15 + v90))
            end
        end

        if v38.Parent then
            local new = CFrame.new
            local v97

            if v74 < 8.8 then
                local v98 = Kit.ease((v74 - 7.6) / 1.200000000000001, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

                v97 = Kit.bezier(v25, v27, v23 - Vector3.new(0, 0.6, 0), v98)
            else
                v97 = v23 - Vector3.new(0, 0.6, 0)
            end

            v38.CFrame = new(v97)
        end

        if Token and v74 >= 9.8 and v74 < 17 then
            n1 += (if v74 < 10.2 then 14
                elseif v74 < 11.35 then 2.2
                elseif v74 < 11.95 then 8
                else 1.5) * v75

            local new = CFrame.new
            local v100 = HeroEntry and HeroEntry.Model:FindFirstChild("RightHand")

            Token:PivotTo(new(tokenAt(v74, if v100 then v100.Position + Vector3.new(0, 0.55, 0) else v22 + Vector3.new(0, 7, 0))) * CFrame.Angles(0, n1, 0))
        end

        if not (#t10 > 0 and t1[1] <= v74 and v74 < 17) then
            return
        end

        local v102 = HeroEntry and HeroEntry.Model:FindFirstChild("RightHand")
        local v103 = if v102 then v102.Position + Vector3.new(0, 0.55, 0) else v22 + Vector3.new(0, 7, 0)

        for v104, v105 in ipairs(t10) do
            local v106, v107 = lootAt(v104, v74, v103)

            if v106 then
                local v108 = math.max(v107, 0.05)

                if math.abs(v105.Scale - v108) > 0.01 then
                    v105.Scale = v108
                    v105.Model:ScaleTo(v105.Base * v108)
                end

                v105.Model:PivotTo(v106)
            end
        end
    end)
    p1.Whip(Also + 0, 1, 40)

    local Every = function() -- line: 319
        -- upvalues: p1 (copy), D (copy), Poses (copy), Crew (copy), JoJo (copy), kkahtie (copy), Egg (copy), Apple (copy), Token (copy), v12 (copy), v14 (copy), v15 (copy), clearGlows (copy), skin (copy), t9 (copy), v38 (copy), v39 (copy), parkLoot (copy), v1 (copy), v2 (copy), t2 (copy), t3 (copy), t4 (copy)
        D:SetTimeScale(1)
        D:Sky(t2)
        D:Atmosphere(t3, 0.01)
        p1.Grade(t4, 0.01)
        clearGlows()
        parkLoot()
        v38.Parent = nil
        v39.Brightness = 0

        for v110, v111 in pairs(p1.Cast) do
            v111:StopClips(0)
            v111:Rest(0)
            v111:Look(nil)

            local BobberRig = v111.BobberRig

            if BobberRig then
                BobberRig.Show(false)
                BobberRig.Line(false)
            end

            if v110 ~= "JoJo" and v110 ~= "kkahtie" then
                v111:Park()
            end
        end

        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            HeroEntry:StopClips(0)
            HeroEntry:Rest(0)
            HeroEntry:Look(nil)
            HeroEntry:Park()

            local v112 = HeroEntry:Bobber()

            t9.On = false
            t9.Pos = t9.Pos
            t9.DipAt = nil
            t9.Follow = nil

            if v112 then
                v112.Show(t9.On)
                v112.Line(t9.On, 1.5)
            end
        end

        for _, v113 in ipairs({
                Crew.Fish("Cranberry Bog Bass", true),
                Crew.Fish("Golden Gobbler", true),
                Crew.Fish("Harvest Moon Leviathan"),
                Crew.Fish("Maple Leaf Flounder", true)
            }) do
            Crew.Park(v113)
        end

        local v114 = p1.Props and p1.Props.Pan

        if v114 then
            v114.Hold(nil)
            v114.Hidden = true
        end

        local v115 = D.Folder and D.Folder:FindFirstChild("RoastHat")

        if v115 then
            v115:Destroy()
        end

        for _, v116 in ipairs({ JoJo, kkahtie }) do
            Crew.Wear(v116, 1)
        end

        if kkahtie then
            kkahtie:Stand(v12, v15)
            kkahtie:Set(Poses.RodReady)
            kkahtie:Look(v15)
            skin(kkahtie, "Turkey Plume Rod", v1)
        end

        if JoJo then
            JoJo:Stand(v14, v15)
            JoJo:Set(Poses.RodReady)
            JoJo:Look(v15)
            skin(JoJo, "Cornucopia Rod", v2)
        end

        for _, v117 in ipairs({ Egg, Apple, Token }) do
            p1.Park(v117)
        end
    end

    p1.At(Also + 0, Every, true)

    Every = function() -- line: 381
        -- upvalues: p1 (copy)
        p1.Unbed("U15PierSwell", 0.3)
        p1.MusicTo(p1.Music, 0.3)
        p1.Sfx("RodEquipShing", 0.7, 1.05)
    end

    p1.At(Also + 0, Every, nil)

    Every = function() -- line: 386
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), JoJo (copy), kkahtie (copy), v1 (copy), v2 (copy)
        p1.Sfx("RodEquipShing", 0.6, 0.9)

        for _, v118 in ipairs({
                { JoJo, v2 },
                { kkahtie, v1 }
            }) do
            local v119 = v118[1]
            local v120 = v118[2]

            if v119 then
                v119:Key(Poses.Rally, 0.3, {
                    Zeta = 0.5
                })

                if v119.Tip then
                    Fx.Sparkle(D, v119.Tip.WorldPosition, v120, 20, 1.2)
                end
            end
        end
    end

    p1.At(Also + 0.6, Every, nil)

    local v121

    local function v122() -- line: 399
        -- upvalues: p1 (copy), v121 (ref), v1 (copy)
        v121 = p1.Title("THANKSGIVING RODS", "NEW SKINS", v1)
    end

    p1.At(Also + 0.6, v122, nil)

    v122 = function() -- line: 402
        -- upvalues: v121 (ref)
        if v121 then
            v121(0.25)
        end
    end

    p1.At(Also + 2.4, v122, nil)

    v122 = function(p35) -- line: 407
        -- upvalues: Kit (copy), OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v6 (copy), v15 (copy)
        local v123 = Kit.glide(p35, 2.6)
        local look = Kit.look
        local v124 = v6 + ISLAND_OUT * 3.3 + ISLAND_RIGHT * 0
        local v126 = v15:Lerp(Vector3.new(v124.X, 20.1 + OFF_W1.Y, v124.Z), v123)
        local v127 = v6 + ISLAND_OUT * -5 + ISLAND_RIGHT * 0

        return look(v126, (Vector3.new(v127.X, 20.4 + OFF_W1.Y, v127.Z))), 46 - 3 * v123
    end

    p1.Shot(Also + 0, v122)

    v122 = function() -- line: 413
        -- upvalues: JoJo (copy), kkahtie (copy), Egg (copy), v30 (copy)
        for _, v129 in ipairs({ JoJo, kkahtie }) do
            if v129 then
                v129:StopClips(0)
                v129:Rod(nil)
                v129:Park()
            end
        end

        if Egg and v30 then
            Egg:PivotTo(v30)
        end
    end

    p1.At(Also + 2.6, v122, true)

    v122 = function() -- line: 425
        -- upvalues: p1 (copy), D (copy), Fx (copy), Egg (copy), t8 (copy), v3 (copy)
        if Egg and Egg.PrimaryPart then
            local v130 = Fx.Glow(D, Egg.PrimaryPart, v3, 2.4, 6)

            if v130 then
                table.insert(t8, v130)
            end
        end

        p1.Sfx("HollowBrewBubbles", 0.25, 1.4)
    end

    p1.At(Also + 2.6, v122, nil)

    local v131

    local function v132() -- line: 432
        -- upvalues: p1 (copy), v131 (ref), v3 (copy)
        v131 = p1.Title("ROAST TURKEY EGG", "NEW EGG", v3)
    end

    p1.At(Also + 2.9, v132, nil)

    local v133

    for _, v134 in ipairs({ 3.3, 3.95 }) do
        local function v135() -- line: 436
            -- upvalues: p1 (copy)
            p1.Sfx("U16Pop", 0.35, 0.8)
        end

        p1.At(Also + v134, v135, nil)
        v135 = v134 + 0.32

        v133 = function() -- line: 439
            -- upvalues: p1 (copy), D (copy), Fx (copy), v30 (copy)
            p1.Sfx("U9BootThud", 0.3, 1.5)

            if v30 then
                Fx.Mist(D, v30.Position, 0.25, nil, 5)
            end
        end

        p1.At(Also + v135, v133, nil)
    end

    v132 = function() -- line: 446
        -- upvalues: v131 (ref)
        if v131 then
            v131(0.25)
        end
    end

    p1.At(Also + 4.5, v132, nil)

    v132 = function(p36) -- line: 451
        -- upvalues: Kit (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v16 (copy)
        local v136 = v16 + Vector3.new(0, 1.3, 0)
        local v138 = math.rad(-40 + 24 * p36)
        local v139 = v136 - Kit.flat(ISLAND_OUT) * (math.cos(v138) * 6) + Kit.flat(ISLAND_RIGHT) * (math.sin(v138) * 6) + Vector3.new(0, 1, 0)

        return Kit.look(v139, v136 + Vector3.new(0, 0.1, 0)), 40
    end

    p1.Shot(Also + 2.6, v132)

    v132 = function() -- line: 459
        -- upvalues: p1 (copy), Poses (copy), Crew (copy), Egg (copy), Apple (copy), v17 (copy), v19 (copy), t9 (copy)
        if Egg then
            p1.Park(Egg)
        end

        if Apple then
            p1.Park(Apple)
        end

        local HeroEntry = p1.HeroEntry

        if not HeroEntry then
            return
        end

        if HeroEntry.RodModel then
            HeroEntry.RodModel.Parent = HeroEntry.Model
        end

        HeroEntry:StopClips(0)
        HeroEntry:Rest(0)
        HeroEntry:Stand(v17, v19)
        HeroEntry:Set(Poses.Standing)
        HeroEntry:Clip("Rod Idle", 0, 1, true, Enum.AnimationPriority.Idle)
        HeroEntry:Look(v19)
        Crew.Wear(HeroEntry)

        local v140 = HeroEntry and HeroEntry:Bobber()

        t9.On = v19 ~= nil
        t9.Pos = v19 or t9.Pos
        t9.DipAt = nil
        t9.Follow = nil

        if v140 then
            v140.Show(t9.On)
            v140.Line(t9.On, 1.5)
        end
    end

    p1.At(Also + 4.7, v132, true)

    v132 = function() -- line: 479
        -- upvalues: p1 (copy)
        p1.Sfx("WindWoosh", 0.2, 0.9)
    end

    p1.At(Also + 4.7, v132, nil)

    v132 = function() -- line: 482
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), v19 (copy), t9 (copy)
        t9.DipAt = p1.Clock.T
        Fx.Ripple(D, v19, 2, 1, nil, 3, 0.12)
        p1.Sfx("WaterDrop", 0.5, 1)
        p1.Sfx("Reel", 0.35, 1.2)

        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            HeroEntry:Key(Poses.HoldLine, 0.15, {
                Zeta = 0.5
            })
        end
    end

    p1.At(Also + 4.85, v132, nil)

    v132 = function() -- line: 492
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), Apple (copy), v19 (copy), v21 (copy), t8 (copy), v4 (copy)
        Fx.Splash(D, v19, 0.9, v4)
        p1.Sfx("SeaSplash", 0.5, 1.2)
        p1.Sfx("WindWoosh", 0.35, 1.3)

        if Apple and Apple.PrimaryPart then
            local v141 = Fx.Glow(D, Apple.PrimaryPart, v4, 2.4, 6)

            if v141 then
                table.insert(t8, v141)
            end
        end

        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            HeroEntry:Key(Poses.Recoil, 0.2, {
                Zeta = 0.5
            })
            HeroEntry:Look(Apple and Apple.PrimaryPart or v21)
        end
    end

    p1.At(Also + 5.15, v132, nil)

    local v142

    local function v143() -- line: 506
        -- upvalues: p1 (copy), v142 (ref), v4 (copy)
        v142 = p1.Title("CARAMEL APPLE EGG", "FREE FIND", v4)
    end

    p1.At(Also + 5.4, v143, nil)

    v143 = function() -- line: 509
        -- upvalues: p1 (copy), D (copy), Fx (copy), v21 (copy), t9 (copy)
        local HeroEntry = p1.HeroEntry
        local v144 = HeroEntry and HeroEntry:Bobber()

        t9.On = false
        t9.Pos = t9.Pos
        t9.DipAt = nil
        t9.Follow = nil

        if v144 then
            v144.Show(t9.On)
            v144.Line(t9.On, 1.5)
        end

        Fx.Mist(D, v21, 0.5, nil, 8)
        p1.Sfx("U9BootThud", 0.5, 1.1)
        p1.Sfx("U9Plop", 0.3, 0.9)
    end

    p1.At(Also + 5.95, v143, nil)

    v143 = function() -- line: 516
        -- upvalues: p1 (copy), Poses (copy), v21 (copy), v32 (copy)
        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            HeroEntry:Key(Poses.Delight, 0.3, {
                Zeta = 0.55
            })
            HeroEntry:Look(v21 + Vector3.new(0, 1, 0) * v32)
        end
    end

    p1.At(Also + 6.15, v143, nil)

    v143 = function() -- line: 523
        -- upvalues: p1 (copy), D (copy), Fx (copy), v31 (copy), v4 (copy)
        p1.Sfx("U16Pop", 0.3, 1.1)

        if v31 then
            Fx.Sparkle(D, v31.Position + Vector3.new(0, 0.6, 0), v4, 10, 0.7)
        end
    end

    p1.At(Also + 6.9, v143, nil)

    v143 = function() -- line: 529
        -- upvalues: v142 (ref)
        if v142 then
            v142(0.2)
        end
    end

    p1.At(Also + 7.199999999999999, v143, nil)

    v143 = function(p37) -- line: 534
        -- upvalues: Kit (copy), OFF_W1 (copy), ISLAND_OUT (copy), ISLAND_RIGHT (copy), v6 (copy), Apple (copy), v21 (copy), v32 (copy)
        local v145 = p37 + 4.7
        local v146 = v6 + ISLAND_OUT * 2 + ISLAND_RIGHT * -12
        local v148 = Vector3.new(v146.X, 19.6 + OFF_W1.Y, v146.Z)
        local v149 = v6 + ISLAND_OUT * 5.5 + ISLAND_RIGHT * 0.5
        local v151 = Vector3.new(v149.X, 18.6 + OFF_W1.Y, v149.Z)

        if v145 >= 5.15 and v145 < 5.95 and Apple then
            local v152 = Kit.smooth((v145 - 5.15) / 0.35)

            v151 = v151:Lerp(Apple:GetPivot().Position, 0.75 * v152)
        elseif v145 >= 5.95 then
            local v153 = Kit.ease((v145 - 6.3) / 1.2999999999999998, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
            local v154 = Kit.smooth((v145 - 5.95) / 0.3)
            local v155 = v6 + ISLAND_OUT * 0.2 + ISLAND_RIGHT * -6.5

            v148 = v148:Lerp(Vector3.new(v155.X, 19 + OFF_W1.Y, v155.Z), v153)
            v151 = v151:Lerp(v21 + Vector3.new(0, 1, 0) * v32, 0.75 + 0.25 * v154)
        end

        return Kit.look(v148, v151), 48 - 6 * Kit.smooth((v145 - 6.3) / 1.2999999999999998)
    end

    p1.Shot(Also + 4.7, v143)
    p1.Dip(Also + 7.6, 0.3, 0.45)

    v143 = function() -- line: 552
        -- upvalues: p1 (copy), D (copy), Poses (copy), Apple (copy), Token (copy), v22 (copy), v23 (copy), t9 (copy), v38 (copy), v39 (copy), n1 (ref), t5 (copy), t6 (copy), t7 (copy)
        D:SetTimeScale(1)
        D:Sky(t5)
        D:Atmosphere(t6, 0.01)
        p1.Grade(t7, 0.01)

        if Apple then
            p1.Park(Apple)
        end

        if Token then
            p1.Park(Token)
        end

        n1 = 0

        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            if HeroEntry.RodModel then
                HeroEntry.RodModel.Parent = HeroEntry.Model
            end

            HeroEntry:StopClips(0)
            HeroEntry:Rest(0)
            HeroEntry:Stand(v22, v23)
            HeroEntry:Set(Poses.Standing)
            HeroEntry:Clip("Rod Idle", 0, 1, true, Enum.AnimationPriority.Idle)
            HeroEntry:Look(v23)

            local v157 = HeroEntry and HeroEntry:Bobber()

            t9.On = v23 ~= nil
            t9.Pos = v23 or t9.Pos
            t9.DipAt = nil
            t9.Follow = nil

            if v157 then
                v157.Show(t9.On)
                v157.Line(t9.On, 1.5)
            end
        end

        v38.Parent = D.Folder
        v39.Brightness = 1.5
        v39.Range = 10
    end

    p1.At(Also + 7.6, v143, true)

    v143 = function() -- line: 579
        -- upvalues: p1 (copy)
        p1.MusicTo(p1.Music * 0.45, 0.5)
        p1.Bed("U15PierSwell", 0.16, 0.6)
        p1.Sfx("HollowBrewBubbles", 0.2, 0.7)
    end

    p1.At(Also + 7.6, v143, nil)

    for _, v158 in ipairs({ 7.85, 8.15, 8.45 }) do
        v133 = function() -- line: 585
            -- upvalues: D (copy), Fx (copy), W (copy), v38 (copy), v5 (copy)
            Fx.Ripple(D, Vector3.new(v38.Position.X, W, v38.Position.Z), 1.4, 0.9, v5, 1, 0.1)
        end

        p1.At(Also + v158, v133, nil)
    end

    v143 = function() -- line: 589
        -- upvalues: p1 (copy)
        p1.Sfx("WaterDrop", 0.3, 0.8)
    end

    p1.At(Also + 8.2, v143, nil)

    v143 = function(p38) -- line: 592
        -- upvalues: Kit (copy), W (copy), OFF_W1 (copy)
        local v159 = Kit.glide(p38, 1.200000000000001)
        local v163 = (Vector3.new(-666, W + 3, -294.5) + OFF_W1):Lerp(Vector3.new(-667, W + 3.1, -295) + OFF_W1, v159)

        return Kit.look(v163, Vector3.new(-680.2, W + 3.7, -295) + OFF_W1), 50
    end

    p1.Shot(Also + 7.6, v143)

    v143 = function() -- line: 601
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), v23 (copy), t9 (copy), v39 (copy), v5 (copy)
        t9.DipAt = p1.Clock.T
        Fx.Ripple(D, v23, 2.4, 1.2, v5, 3, 0.12)
        Fx.Tween(v39, 0.9, {
            Brightness = 4,
            Range = 16
        })
        p1.Sfx("WaterDrop", 0.55, 0.9)
        p1.Sfx("Reel", 0.45, 1)
        p1.Rumble(Enum.HapticEffectType.UIHover)

        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            HeroEntry:Key(Poses.HoldLine, 0.15, {
                Zeta = 0.5
            })
        end
    end

    p1.At(Also + 8.8, v143, nil)

    v143 = function() -- line: 613
        -- upvalues: p1 (copy)
        p1.MusicTo(p1.Music * 0.12, 0.25)
        p1.Sfx("HollowBrewBubbles", 0.3, 0.6)
    end

    p1.At(Also + 9.5, v143, nil)

    v143 = function(p39) -- line: 617
        -- upvalues: Kit (copy), v22 (copy), v23 (copy)
        local v165 = v22 + Vector3.new(0, 4.6, 0) + Vector3.new(2.2, 0.5, 3.2)
        local v166 = Kit.smooth((p39 - 0.6999999999999993) / 0.3000000000000007)
        local v167 = v165:Lerp(v23 + Vector3.new(0, 3, 0), 0.08 * v166)
        local v168 = Kit.ease(p39 / 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

        return Kit.look(v167, v23 + Vector3.new(0, 0.4, 0)), 38 - 9 * v168
    end

    p1.Shot(Also + 8.8, v143)

    v143 = function() -- line: 627
        -- upvalues: p1 (copy), D (copy), Fx (copy), Token (copy), v23 (copy), t8 (copy), t9 (copy), v38 (copy), v5 (copy)
        local HeroEntry = p1.HeroEntry
        local v169 = HeroEntry and HeroEntry:Bobber()

        t9.On = false
        t9.Pos = t9.Pos
        t9.DipAt = nil
        t9.Follow = nil

        if v169 then
            v169.Show(t9.On)
            v169.Line(t9.On, 1.5)
        end

        v38.Parent = nil
        Fx.Splash(D, v23, 1.3, v5)
        Fx.Ripple(D, v23, 3, 1.6, v5, 3, 0.14)
        Fx.Sparkle(D, v23 + Vector3.new(0, 0.5, 0), v5, 24, 1)
        p1.Sfx("SeaSplash", 0.7, 1.1)
        p1.Sfx("U11GenSlowBoom", 0.5, 1)
        p1.Sfx("U11GenBigWhoosh", 0.4, 1.2)
        p1.MusicTo(p1.Music * 1.1, 0.3)
        p1.Rumble(Enum.HapticEffectType.GameplayCollision)

        if Token and Token.PrimaryPart then
            local v170 = Fx.Glow(D, Token.PrimaryPart, v5, 2.6, 8)

            if v170 then
                table.insert(t8, v170)
            end

            local v171 = Fx.Light(Token.PrimaryPart, v5, 12, 2.5)

            if v171 then
                table.insert(t8, v171)
            end
        end
    end

    p1.At(Also + 9.8, v143, nil)

    v143 = function() -- line: 644
        -- upvalues: p1 (copy), Poses (copy), Token (copy), v24 (copy)
        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            HeroEntry:Key(Poses.Recoil, 0.22, {
                Zeta = 0.5
            })
            HeroEntry:Look(Token and Token.PrimaryPart or v24)
        end
    end

    p1.At(Also + 9.950000000000001, v143, nil)

    v143 = function() -- line: 651
        -- upvalues: D (copy)
        D:RampTimeScale(0.25, 0.2)
    end

    p1.At(Also + 9.85, v143, nil)

    local v172

    local function v173() -- line: 655
        -- upvalues: p1 (copy), v172 (ref), v5 (copy)
        v172 = p1.Title("SUNKEN TOKEN", "1 IN A MILLION", v5)
    end

    p1.At(Also + 10.05, v173, nil)

    v173 = function() -- line: 658
        -- upvalues: D (copy), Fx (copy), Token (copy), v5 (copy)
        if Token then
            Fx.Sparkle(D, Token:GetPivot().Position, v5, 10, 0.6)
        end
    end

    p1.At(Also + 10.7, v173, nil)

    v173 = function() -- line: 663
        -- upvalues: D (copy)
        D:RampTimeScale(1, 0.4)
    end

    p1.At(Also + 11.3, v173, nil)

    v173 = function() -- line: 666
        -- upvalues: p1 (copy), Poses (copy)
        p1.Sfx("WindWoosh", 0.35, 1.4)

        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            HeroEntry:StopClips(0.15)

            if HeroEntry.RodModel then
                HeroEntry.RodModel.Parent = nil
            end

            HeroEntry:Key(Poses.Rally, 0.35, {
                Zeta = 0.6
            })
        end
    end

    p1.At(Also + 11.35, v173, nil)

    v173 = function(p40) -- line: 675
        -- upvalues: Kit (copy), Token (copy), v22 (copy), v24 (copy)
        local v174 = p40 + 9.8
        local v175 = if Token then Token:GetPivot().Position else v24
        local v178 = math.rad(math.min(v174 - 9.8, 1.549999999999999) * 26 + -49)
        local v181 = v24 + Vector3.new(math.cos(v178) * 4.6, 0.6, math.sin(v178) * 4.6)

        if v174 >= 11.35 then
            local v182 = Kit.smooth((v174 - 11.35) / 0.5999999999999996)

            v175 = v175:Lerp(v22 + Vector3.new(0, 4.4, 0), 0.5 * v182)
        end

        return Kit.look(v181, v175), 30 + 8 * Kit.smooth((v174 - 11.35) / 0.5999999999999996)
    end

    p1.Shot(Also + 9.8, v173)

    v173 = function() -- line: 690
        -- upvalues: p1 (copy), D (copy), Fx (copy), Token (copy), v5 (copy)
        p1.Sfx("RodEquipShing", 0.6, 1.2)
        p1.Sfx("U9BootThud", 0.4, 1.3)
        p1.Punch(0.06, 0, 0.35)
        p1.Rumble(Enum.HapticEffectType.UIHover)

        if Token then
            Fx.Sparkle(D, Token:GetPivot().Position, v5, 18, 0.8)
        end
    end

    p1.At(Also + 11.95, v173, nil)

    v173 = function() -- line: 699
        -- upvalues: v172 (ref)
        if v172 then
            v172(0.3)
        end
    end

    p1.At(Also + 12.25, v173, nil)

    v173 = function() -- line: 704
        -- upvalues: p1 (copy), v28 (copy)
        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            HeroEntry:Look(v28)
        end
    end

    p1.At(Also + 12.35, v173, nil)

    v173 = function() -- line: 710
        -- upvalues: p1 (copy), Token (copy)
        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            HeroEntry:Look(Token and Token.PrimaryPart or nil)
        end
    end

    p1.At(Also + 13, v173, nil)

    v173 = function(p41) -- line: 716
        -- upvalues: Kit (copy), v22 (copy), v28 (copy)
        local v183 = Kit.punch(p41, 0.06, 0.4)

        return Kit.look(v28:Lerp(v22 + Vector3.new(0, 5, 0), 0.06 * Kit.smooth(p41 / 1.2)), v22 + Vector3.new(0, 5.6, 0)), 40 + 4 * v183
    end

    p1.Shot(Also + 11.95, v173)
    p1.Flash(Also + 13.2, v5, 0.1, 0.4)

    v173 = function() -- line: 723
        -- upvalues: p1 (copy), D (copy), Fx (copy), Token (copy), v5 (copy)
        p1.Sfx("U11GenBigWhoosh", 0.35, 1.4)
        p1.MusicTo(p1.Music * 1.2, 0.3)

        if Token then
            Fx.Sparkle(D, Token:GetPivot().Position, v5, 14, 0.7)
        end
    end

    p1.At(Also + 13.2, v173, nil)

    for v184, v185 in ipairs(t1) do
        local function v186() -- line: 731
            -- upvalues: p1 (copy), D (copy), Fx (copy), Token (copy), v184 (copy), t1 (copy), v5 (copy)
            p1.Sfx("U16Pop", 0.45, 0.95 + 0.07 * v184)

            if Token then
                Fx.Sparkle(D, Token:GetPivot().Position, v5, 6, 0.4)
            end

            if v184 == #t1 then
                p1.Sfx("RodEquipShing", 0.45, 1.3)
            end
        end

        p1.At(Also + v185, v186, nil)
    end

    local v187

    local function v188() -- line: 742
        -- upvalues: p1 (copy), v187 (ref), v5 (copy)
        v187 = p1.Title("WHOLE SHOP FOR FREE", nil, v5)
    end

    p1.At(Also + 14.55, v188, nil)

    v188 = function(p42) -- line: 745
        -- upvalues: Kit (copy), v22 (copy)
        local v190 = math.rad(14 - 4 * p42)
        local v194 = v22 + Vector3.new(0, 1.2, 0) + Vector3.new(math.sin(v190) * 8, 0, -math.cos(v190) * 8)

        return Kit.look(v194, v22 + Vector3.new(0, 3.8, 0)), 46
    end

    p1.Shot(Also + 13.2, v188)

    v188 = function() -- line: 753
        -- upvalues: parkLoot (copy)
        parkLoot()
    end

    p1.At(Also + 17, v188, true)

    v188 = function() -- line: 756
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), Token (copy), v5 (copy)
        p1.Sfx("RodEquipShing", 0.4, 1.1)

        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            HeroEntry:Key(Poses.Cheer, 0.3, {
                Zeta = 0.5
            })
            HeroEntry:Look(nil)
        end

        if Token then
            Fx.Sparkle(D, Token:GetPivot().Position, v5, 16, 0.8)
        end
    end

    p1.At(Also + 15.8, v188, nil)

    v188 = function() -- line: 767
        -- upvalues: v187 (ref)
        if v187 then
            v187(0.25)
        end
    end

    p1.At(Also + 16.6, v188, nil)

    v188 = function(p43) -- line: 772
        -- upvalues: Kit (copy), OFF_W1 (copy), v22 (copy)
        local v195 = Kit.glide(p43, 1.1999999999999993)
        local v196 = (Vector3.new(-676.5, 19.4, -294.5) + OFF_W1):Lerp(Vector3.new(-674.2, 22.8, -298) + OFF_W1, v195)

        return Kit.look(v196, v22 + Vector3.new(0, 1, 0) * (3.6 + 0.6 * v195)), 40 + 4 * v195
    end

    p1.Shot(Also + 15.8, v188)
end
