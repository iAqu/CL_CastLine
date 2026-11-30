-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local t1 = {
    JoJo = "Galaxy Rod",
    kkahtie = "Crystal Rod"
}
local v1 = Color3.fromRGB(150, 120, 255)
local v2 = Color3.fromRGB(255, 214, 110)
local v3 = Color3.fromRGB(255, 236, 120)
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
    ClockTime = 17.6,
    Brightness = 1.5,
    OutdoorAmbient = Color3.fromRGB(110, 120, 160)
}
local t6 = {
    Density = 0.3,
    Offset = 0.1,
    Haze = 1.8,
    Glare = 0,
    Color = Color3.fromRGB(130, 150, 200),
    Decay = Color3.fromRGB(60, 70, 120)
}
local t7 = {
    Saturation = 0.04,
    Contrast = 0.16,
    Brightness = -0.02,
    TintColor = Color3.fromRGB(222, 230, 255)
}

return function(p1) -- line: 29
    -- upvalues: ReplicatedStorage (copy), t1 (copy), v1 (copy), v2 (copy), v3 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), t7 (copy)
    local D, B, Kit, Fx = p1.D, p1.B, p1.Kit, p1.Fx
    local Poses, Set = p1.Poses, p1.Set
    local Also = B.Also
    local OFF_W1 = Set.Places.OFF_W1
    local v4 = Set.Places.ICE_CENTER + Set.Places.OFF_ICE

    local function P(p2, p3, p4) -- line: 34
        -- upvalues: OFF_W1 (copy)
        return Vector3.new(p2, p3, p4) + OFF_W1
    end

    local function I(p5, p6, p7) -- line: 37
        -- upvalues: v4 (copy)
        return (Vector3.new(v4.X + p5, p6, v4.Z + p7))
    end

    local function at(p8, p9, p10) -- line: 40
        -- upvalues: p1 (copy), Also (copy)
        p1.At(Also + p8, p9, p10)
    end

    local function shot(p11, p12) -- line: 43
        -- upvalues: p1 (copy), Also (copy)
        p1.Shot(Also + p11, p12)
    end

    local Captain, JoJo, kkahtie, mitex = p1.Cast.Captain, p1.Cast.JoJo, p1.Cast.kkahtie, p1.Cast.mitex
    local RodSkins = ReplicatedStorage.Prefabs.Items:FindFirstChild("RodSkins")
    local v7 = Set.Ice ~= nil
    local v8 = Vector3.new(-680.3, 20.4, -295) + OFF_W1
    local v9 = Vector3.new(-678.8, 18.2, -287) + OFF_W1
    local v10 = Vector3.new(-683.4, 18.2, -287) + OFF_W1
    local v13 = Vector3.new(v4.X + 5, 18, v4.Z + 33)
    local v16 = Vector3.new(v4.X + 0, 18, v4.Z + 0)
    local v19 = Vector3.new(v4.X + 38, 62, v4.Z + 72)
    local v22 = Vector3.new(v4.X + -1, 80, v4.Z + 72)
    local v25 = Vector3.new(v4.X + 28, 18, v4.Z + 47)
    local t8 = {}

    local function clearGlows() -- line: 61
        -- upvalues: t8 (copy)
        for _, v26 in ipairs(t8) do
            if v26.Parent then
                v26:Destroy()
            end
        end

        table.clear(t8)
    end

    p1.Whip(Also + 0, 1, 50)

    local function v27() -- line: 71
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), Set (copy), JoJo (copy), kkahtie (copy), RodSkins (copy), v8 (copy), v9 (copy), v10 (copy), t8 (copy), v1 (copy), v2 (copy), t2 (copy), t3 (copy), t4 (copy)
        Set:Show({
            "Cove",
            "CoveSea"
        }, {
            "W2",
            "W2Sea"
        })
        D:SetTimeScale(1)
        D:Sky(t2)
        D:Atmosphere(t3, 0.01)
        p1.Grade(t4, 0.01)

        for v28, v29 in pairs(p1.Cast) do
            v29:StopClips(0)
            v29:Rest(0)
            v29:Look(nil)

            local BobberRig = v29.BobberRig

            if BobberRig then
                BobberRig.Show(false)
                BobberRig.Line(false)
            end

            if v28 == "Captain" or v28 == "mitex" then
                v29:Park()
            end
        end

        if JoJo then
            JoJo:Stand(v9, v8)
            JoJo:Set(Poses.RodReady)
            JoJo:Look(v8)

            if RodSkins then
                local _, v30 = JoJo:Rod("Yin Moonfang Rod", RodSkins)

                if v30 then
                    table.insert(t8, Fx.Glow(D, v30, v1, 0.9, 10))
                end
            end
        end

        if kkahtie then
            kkahtie:Stand(v10, v8)
            kkahtie:Set(Poses.RodReady)
            kkahtie:Look(v8)

            if RodSkins then
                local _, v31 = kkahtie:Rod("Yang Sunflare Rod", RodSkins)

                if v31 then
                    table.insert(t8, Fx.Glow(D, v31, v2, 0.9, 10))
                end
            end
        end
    end

    p1.At(Also + 0, v27, true)

    local function v32() -- line: 113
        -- upvalues: p1 (copy)
        p1.Unbed("U15PierSwell", 0.2)
        p1.PlayMusic("U15MusicShrine", p1.Music, 9, 0.25)
        p1.Sfx("RodEquipShing", 0.7, 1.05)
    end

    p1.At(Also + 0, v32, nil)

    local function v33(p13) -- line: 118
        -- upvalues: Kit (copy), OFF_W1 (copy)
        local v34 = Kit.glide(p13, 3.1)

        return Kit.look(Vector3.new(-684.4 + 0.3 * v34, 19.6 + 0.2 * v34, -297.8 + 1.2 * v34) + OFF_W1, Vector3.new(-681.2, 24.2, -287) + OFF_W1), 56 - 3 * v34
    end

    p1.Shot(Also + 0, v33)

    local function v38() -- line: 122
        -- upvalues: p1 (copy), D (copy), Fx (copy), JoJo (copy), kkahtie (copy), v1 (copy), v2 (copy)
        p1.Sfx("U9Shimmer", 0.7, 1.1)
        p1.Sfx("RodEquipShing", 0.6, 0.9)

        if JoJo then
            JoJo:Kick("Waist", {
                -12, 0, 0
            })

            if JoJo.Tip then
                Fx.Sparkle(D, JoJo.Tip.WorldPosition, v1, 26, 1.6)
            end
        end

        if kkahtie then
            kkahtie:Kick("Waist", {
                -12, 0, 0
            })

            if kkahtie.Tip then
                Fx.Sparkle(D, kkahtie.Tip.WorldPosition, v2, 26, 1.6)
            end
        end
    end

    p1.At(Also + 0.9, v38, nil)

    local v39

    local function v40() -- line: 139
        -- upvalues: p1 (copy), v39 (ref), v2 (copy)
        v39 = p1.Title("YIN & YANG RODS", "2 NEW EXCLUSIVE RODS", v2)
    end

    p1.At(Also + 1.05, v40, nil)

    local function v41() -- line: 142
        -- upvalues: v39 (ref)
        if v39 then
            v39(0.2)
        end
    end

    p1.At(Also + 2.85, v41, nil)

    if v7 then
        p1.Whip(Also + 3.1, -1, 50)

        local function v42() -- line: 152
            -- upvalues: p1 (copy), D (copy), Poses (copy), Set (copy), JoJo (copy), kkahtie (copy), mitex (copy), v13 (copy), v16 (copy), clearGlows (copy), t5 (copy), t6 (copy), t7 (copy)
            clearGlows()
            Set:Show({
                "Ice"
            }, {
                "Cove",
                "CoveSea"
            })
            D:Sky(t5)
            D:Atmosphere(t6, 0.01)
            p1.Grade(t7, 0.01)

            if JoJo then
                JoJo:Park()
            end

            if kkahtie then
                kkahtie:Park()
            end

            if mitex then
                mitex:StopClips(0)
                mitex:Rest(0)
                mitex:Stand(v13, v16)
                mitex:Set(Poses.RodReady)
                mitex:Look(v16)
            end
        end

        p1.At(Also + 3.1, v42, true)

        local function v43() -- line: 172
            -- upvalues: p1 (copy)
            p1.Bed("Wind", 0.3, 0.3)
            p1.Sfx("WindWoosh", 0.6, 0.9)
        end

        p1.At(Also + 3.1, v43, nil)

        local function v44(p14) -- line: 176
            -- upvalues: Kit (copy), v4 (copy)
            local v45 = Kit.glide(p14, 0.8999999999999999)
            local look = Kit.look
            local v46 = -7 + 1.5 * v45
            local v47 = 17 + 2 * v45
            local v50 = Vector3.new(v4.X + v46, 19.6, v4.Z + v47)
            local v51 = 27 - 1.5 * v45

            return look(v50, (Vector3.new(v4.X + 3, v51, v4.Z + 40))) * Kit.handheld(p14, 0.6), 62 - 3 * v45
        end

        p1.Shot(Also + 3.1, v44)

        local function v54() -- line: 180
            -- upvalues: p1 (copy), Poses (copy), mitex (copy), v22 (copy)
            p1.Sfx("U9RumbleBuild", 0.6, 1.3)

            if mitex then
                mitex:Key(Poses.LookUp, 0.3, {
                    Zeta = 0.7
                })
                mitex:Look(v22)
            end
        end

        p1.At(Also + 3.7, v54, nil)
        p1.Flash(Also + 4, Color3.fromRGB(255, 250, 220), 0.05, 0.3)

        local function v55() -- line: 188
            -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), mitex (copy), v19 (copy), v22 (copy), v25 (copy), v3 (copy)
            p1.Sfx("U10GenThunder", 0.95, 1.05)
            p1.Sfx("Thunder", 0.7, 1)
            p1.Rumble(Enum.HapticEffectType.GameplayExplosion)
            Fx.Bolt(D, v22, v19, v3, 2.2, 0.5)
            Fx.Bolt(D, v22 + Vector3.new(14, 0, -20), v25, v3, 0.8, 0.45)
            Fx.Sparkle(D, v25 + Vector3.new(0, 1, 0), v3, 34, 2.2)
            Fx.Mist(D, v25, 1.4, Color3.fromRGB(230, 240, 255), 10)

            if mitex then
                mitex:Key(Poses.Recoil, 0.16, {
                    Zeta = 0.45
                })
                mitex:Look(v25)
            end
        end

        p1.At(Also + 4, v55, nil)

        local function v56(p15) -- line: 201
            -- upvalues: Kit (copy), v13 (copy)
            local v57 = v13 + Vector3.new(0, 4.6, 0)
            local v58 = Kit.glide(p15, 2.4000000000000004)
            local v59 = Kit.wobble(p15, 9, 5) * 0.25

            return Kit.look(v57 + Vector3.new(-4.4 + 0.4 * v58, -3.3 + v59, -10.5 + 0.8 * v58), v57 + Vector3.new(5, 2.4, 3)), 54 - 3 * v58
        end

        p1.Shot(Also + 4, v56)

        local v63

        local function v64() -- line: 208
            -- upvalues: p1 (copy), v63 (ref), v3 (copy)
            v63 = p1.Title("STORM STAGE", "NEW IN ICE FISHING", v3)
        end

        p1.At(Also + 4.2, v64, nil)

        local function v65() -- line: 211
            -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), mitex (copy), v3 (copy)
            if mitex then
                mitex:Key(Poses.Shrug, 0.4, {
                    Zeta = 0.5
                })
                mitex:Look(p1.Camera.CFrame.Position)
                Fx.Sparkle(D, mitex:HeadTop() + Vector3.new(0, 0.4, 0), v3, 10, 0.8)
                p1.Sfx("U15Fizzle", 0.6, 1.2)
            end
        end

        p1.At(Also + 4.9, v65, nil)

        local function v66() -- line: 219
            -- upvalues: p1 (copy), v63 (ref)
            if v63 then
                v63(0.2)
            end

            p1.Unbed("Wind", 0.3)
            p1.MusicTo(0, 0.3)
        end

        p1.At(Also + 6.1000000000000005, v66, nil)
    else
        warn("[Cutscene] Update15: Ice Fishing set missing, Storm beat skipped")
    end

    local function v67() -- line: 228
        -- upvalues: p1 (copy), Set (copy), Captain (copy), clearGlows (copy), t1 (copy)
        clearGlows()
        Set:Show({}, {
            "Ice"
        })

        for v68, v69 in pairs(t1) do
            local v70 = p1.Cast[v68]

            if v70 then
                v70:Rod(v70.RodName or v69)
            end
        end

        if Captain then
            Captain:Look(nil)
        end
    end

    p1.At(Also + 6.4, v67, true)
end
