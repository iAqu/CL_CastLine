-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Lighting = game:GetService("Lighting")
local Kit = require(script.Parent.Kit)
local v1 = Color3.fromRGB(165, 95, 255)
local t1 = {
    ColorCorrection = {
        TintColor = Color3.fromRGB(255, 232, 206)
    }
}
local v2 = Color3.fromRGB(38, 196, 212)
local t2 = {
    Density = 0.24,
    Offset = 0,
    Haze = 0,
    Glare = 0,
    Color = Color3.fromRGB(120, 220, 228),
    Decay = Color3.fromRGB(60, 190, 210)
}
local t3 = {
    {
        Name = "Hot Air Balloon",
        Share = 0.18,
        Side = 26,
        Up = 10,
        Scale = 1.4
    },
    {
        Name = "Bird Flock",
        Share = 0.34,
        Side = -22,
        Up = 4,
        Scale = 1.3
    },
    {
        Name = "Plane",
        Share = 0.5,
        Side = 30,
        Up = 18,
        Scale = 1.8
    },
    {
        Name = "Kite",
        Share = 0.66,
        Side = -26,
        Up = 12,
        Scale = 1.5
    },
    {
        Name = "Hot Air Balloon",
        Share = 0.8,
        Side = -30,
        Up = 6,
        Scale = 1.6
    }
}
local t4 = {
    0.45, 0.9
}
local t5 = {
    0.3, 0.8
}
local v3 = Color3.new(1, 1, 1)

return function(p1) -- line: 118
    -- upvalues: Lighting (copy), Kit (copy), v1 (copy), t1 (copy), v2 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), v3 (copy)
    local D, B, Fx, Sets = p1.D, p1.B, p1.Fx, p1.Sets
    local Actor, Ui, STAND, FORWARD = p1.Actor, p1.Ui, p1.STAND, p1.FORWARD
    local RIGHT, UP, WATER_Y = p1.RIGHT, p1.UP, p1.WATER_Y
    local v4 = -FORWARD
    local v5 = CFrame.lookAt(STAND, STAND + FORWARD)
    local v6 = Actor:Bobber()
    local Exclusive = Fx:RarityColor("Exclusive")
    local v7 = false

    p1.every(function() -- line: 128
        -- upvalues: v7 (ref), Lighting (copy)
        if v7 then
            Lighting.ClockTime = 16.4
        end
    end)

    local v8

    p1.at(B.Events + 0.6, function() -- line: 138
        -- upvalues: p1 (copy), Sets (copy), v8 (ref)
        v8 = Sets.WideSea(p1, -40960)
    end, true)

    local t6 = {}

    local function solidSea(p2) -- line: 142
        -- upvalues: v8 (ref), t6 (ref), v2 (copy)
        if p2 then
            local Water = workspace:FindFirstChild("Water")
            local Water2 = Water and Water:FindFirstChild("Water")

            for _, v9 in ipairs({ Water2, v8 }) do
                local _ipairs = ipairs
                local v10 = if v9 then v9:GetChildren() else {}

                for _, v11 in _ipairs(v10) do
                    if v11:IsA("BasePart") and not t6[v11] then
                        local t7 = t6

                        t7[v11] = {
                            v11.Transparency,
                            v11.Color,
                            v11.Material
                        }
                        v11.Transparency = 0
                        v11.Color = v2
                        v11.Material = Enum.Material.SmoothPlastic
                    end
                end
            end
        else
            for v12, v13 in pairs(t6) do
                if v12.Parent then
                    local v14 = v13[1]
                    local v15 = v13[2]
                    local v16 = v13[3]

                    v12.Transparency = v14
                    v12.Color = v15
                    v12.Material = v16
                end
            end

            t6 = {}
        end
    end

    D:Track(function() -- line: 165
        -- upvalues: t6 (ref)
        for v17, v18 in pairs(t6) do
            if v17.Parent then
                local v19 = v18[1]
                local v20 = v18[2]
                local v21 = v18[3]

                v17.Transparency = v19
                v17.Color = v20
                v17.Material = v21
            end
        end

        t6 = {}
    end)
    p1.at(B.Mega, function() -- line: 168
        -- upvalues: D (copy), solidSea (copy), t2 (copy)
        solidSea(true)
        D:Atmosphere(t2, 0)
    end, true)
    p1.at(B.Deep, function() -- line: 172
        -- upvalues: D (copy), t6 (ref)
        for v22, v23 in pairs(t6) do
            if v22.Parent then
                local v24 = v23[1]
                local v25 = v23[2]
                local v26 = v23[3]

                v22.Transparency = v24
                v22.Color = v25
                v22.Material = v26
            end
        end

        t6 = {}
        D:Atmosphere(nil, 0)
    end, true)
    p1.at(B.Return, function() -- line: 176
        -- upvalues: p1 (copy), D (copy), Fx (copy), Actor (copy), STAND (copy), FORWARD (copy), UP (copy), v5 (copy), v6 (copy), v7 (ref), v1 (copy), t1 (copy)
        v7 = true
        D:Light(t1, 0)
        Actor:Place(v5)
        Actor:Rod("Voidreaper Rod", true)
        Actor:BodyVFX("Voidreaper Rod")
        Actor:Idle(0)
        Actor:Look(STAND + FORWARD * 60 + UP * 4)
        v6.Show(false)
        v6.Line(false)
        p1.Counter:Hide(0.05)
        Fx:RodGlints(Actor.RodModel, v1)
        p1.sfx("Power_Upgrade", 0.6, 0.85)
        p1.bed("Wind", 0.25, 0.4)
    end)
    p1.shot(B.Return, function(p3) -- line: 191
        -- upvalues: Actor (copy), FORWARD (copy), RIGHT (copy), UP (copy), Kit (copy)
        local v27 = Actor.Model:FindFirstChild("RightHand") or Actor.Model:FindFirstChild("Right Arm")
        local v28 = Actor:Eyes()
        local v29 = if v27 then v28:Lerp(v27.Position, 0.4) else v28 - UP * 0.8
        local v30 = v29 + (RIGHT * -0.8191520442889918 + FORWARD * 0.5735764363510462) * (11 - 1.4 * Kit.smooth(p3 / 1.4)) - UP * 1.3

        return Kit.look(v30, v29 + UP * 0.2), 42
    end)

    local GlobalWind = workspace.GlobalWind

    D:Track(function() -- line: 202
        -- upvalues: GlobalWind (copy)
        workspace.GlobalWind = GlobalWind
    end)
    p1.at(B.Mega, function() -- line: 205
        -- upvalues: p1 (copy), Actor (copy), STAND (copy), FORWARD (copy), UP (copy)
        Actor:Charge(1.2)
        Actor:Look(STAND + FORWARD * 80 + UP * 30)
        p1.sfx("Tick", 0.5, 1)
        p1.sfx("U9RumbleBuild", 0.5, 1.3)
    end)
    p1.span(B.Mega, 0.6, function(p4) -- line: 211
        -- upvalues: GlobalWind (copy)
        workspace.GlobalWind = GlobalWind:Lerp(Vector3.new(0, 0, 48), p4 * p4)
    end)
    p1.shot(B.Mega, function(p5) -- line: 214
        -- upvalues: Actor (copy), STAND (copy), FORWARD (copy), RIGHT (copy), UP (copy), Kit (copy)
        local v31 = Kit.smooth(p5 / 0.6)
        local v32 = STAND + RIGHT * (11 - 1.5 * v31) + UP * 2 + FORWARD * 1.5

        return Kit.look(v32, Actor:Eyes() + UP * 0.6 + FORWARD * 1.5) * Kit.handheld(p5 * 4, 0.3), 42 - 3 * v31
    end)

    local v33 = Vector3.new(STAND.X, WATER_Y, STAND.Z) + FORWARD * 2600
    local t8
    local t9 = {}

    p1.at(B.Mega - 0.2, function() -- line: 223
        -- upvalues: p1 (copy), Sets (copy), STAND (copy), RIGHT (copy), UP (copy), WATER_Y (copy), v33 (copy), t9 (ref), t3 (copy)
        local v34 = Vector3.new(STAND.X, WATER_Y, STAND.Z)

        for _, v35 in ipairs(t3) do
            local v36 = v34:Lerp(v33, v35.Share) + UP * (1040 * v35.Share * (1 - v35.Share) + v35.Up) + RIGHT * v35.Side
            local v37 = Sets.Obstacle(p1, v35.Name, CFrame.lookAt(v36, v36 + RIGHT), v35.Scale)
            local t10 = t9

            table.insert(t10, {
                Passed = false,
                Model = v37,
                At = v36
            })
        end
    end, true)

    local v38 = B.Mega + 0.6

    p1.at(v38, function() -- line: 232
        -- upvalues: p1 (copy), D (copy), Fx (copy), Actor (copy), v6 (copy), GlobalWind (copy), t8 (ref)
        local v39 = Actor:Throw(1.4)

        p1.sfx("Swoosh", 0.6, 1.1)
        task.delay(v39, function() -- line: 235
            -- upvalues: p1 (copy), D (copy), Fx (copy), Actor (copy), v6 (copy), GlobalWind (copy), t8 (ref)
            local v40 = if Actor.Tip then Actor.Tip.WorldPosition else Actor:Eyes()

            v6.Show(true)
            v6.Line(true, 0)
            v6.Trail.Enabled = false
            Fx:PerfectFire(v6.Part, 1.2)
            Actor:ThrowVFX("Voidreaper Rod")
            t8 = {
                From = v40,
                Start = p1.Clock.S
            }
            p1.sfx("ThrowPerfect", 0.8, 1)
            p1.sfx("U9ShockwaveWhoosh", 0.7, 1)
            p1.sfx("WindWoosh", 0.6, 0.9)
            p1.Counter:Show("Distance")
            p1.Counter:Run(0, 33094, 2.1, Enum.EasingStyle.Quint)
            D:Punch(0.15, 6, 0.4)
            workspace.GlobalWind = GlobalWind
        end)
    end)
    p1.every(function(_, p7) -- line: 252
        -- upvalues: p1 (copy), Fx (copy), FORWARD (copy), UP (copy), v6 (copy), v33 (copy), t8 (ref), t9 (ref), Kit (copy)
        if not t8 then
            return
        end

        local v42 = math.clamp((p7 - t8.Start) / 2.1, 0, 1)
        local v43 = Kit.ease(v42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

        v6.Place(t8.From:Lerp(v33, v43) + UP * (1040 * v43 * (1 - v43)))

        for _, v44 in ipairs(t9) do
            if not v44.Passed and (v6.Position - v44.At).Magnitude < 70 then
                v44.Passed = true
                p1.sfx("WindWoosh", 0.45, 1.2 + math.random() * 0.2)
            end
        end

        if not (v42 >= 1) then
            return
        end

        t8 = nil
        Fx:Splash(v33, 1.9, FORWARD, 0.4886921905584123)
        Fx:Breach(v33, 2.2)
        Fx:PerfectFire(nil)
        p1.Counter:Set(33094)
        p1.Counter:Pop(0.35)
        p1.sfx("CastImpact", 0.9, 0.8)
        p1.sfx("WaterPop", 0.6, 0.85)
    end)

    local v45

    p1.at(v38 + 0.25, function() -- line: 278
        -- upvalues: Fx (copy), v45 (ref)
        v45 = Fx:SpeedStreaks(function() -- line: 279
            return workspace.CurrentCamera.CFrame * CFrame.new(0, 0, -16)
        end, 70)
    end)
    p1.shot(v38 + 0.12, function(p8) -- line: 283
        -- upvalues: FORWARD (copy), RIGHT (copy), UP (copy), v4 (copy), v6 (copy), Kit (copy)
        local Position = v6.Position
        local v47 = Position + v4 * 22 + UP * 6 + RIGHT * 4
        local v48 = 70 + 20 * Kit.smooth(p8 / 0.6)

        return Kit.look(v47, Position + FORWARD * 30) * Kit.handheld(p8 * 4, 0.4), v48
    end)

    local shot = v38 + 0.12 + 2.1 - 0.55

    p1.at(shot, function() -- line: 292
        -- upvalues: v45 (ref)
        if v45 then
            v45()
            v45 = nil
        end
    end)
    p1.shot(shot, function(_) -- line: 298
        -- upvalues: RIGHT (copy), UP (copy), v4 (copy), v33 (copy), Kit (copy)
        local v49 = v33 + v4 * 150 + RIGHT * 120 + UP * 90

        return Kit.look(v49, v33 + v4 * 40 - UP * 20), 50
    end)

    local v50 = v33 - UP * 230
    local v51

    p1.at(B.Deep - 0.2, function() -- line: 308
        -- upvalues: p1 (copy), Sets (copy), v51 (ref)
        v51 = Sets.King(p1, 0.3)

        if v51 then
            v51.EyeGlow(1)
        end
    end, true)
    p1.at(B.Deep, function() -- line: 315
        -- upvalues: p1 (copy), D (copy), Fx (copy), v7 (ref), Kit (copy)
        Fx:Submerge(true)
        D:Muffle(true)
        v7 = false
        p1.bed("U9UnderwaterBed", 0.3, 0.1)
        p1.sfx("U9Plunge", 0.6, 0.9)
        p1.sfx("U9BubbleRush", 0.5, 0.9)
        p1.Counter:Show("Depth")
        p1.Counter:Run(0, 230, 0.75, Enum.EasingStyle.Quad)

        if D.GradeFx then
            Kit.tween(D.GradeFx, 0.5, {
                Brightness = -0.14,
                Saturation = -0.35,
                Contrast = 0.14
            }, Enum.EasingStyle.Sine)
        end
    end)
    p1.every(function(p10, _) -- line: 328
        -- upvalues: B (copy), Fx (copy), FORWARD (copy), RIGHT (copy), UP (copy), v6 (copy), v33 (copy), v50 (copy), v51 (ref), Kit (copy)
        local v52 = p10 - B.Deep

        if not (v52 < 0) and not (B.Hold < p10) then
            local v53 = Kit.ease(v52 / 0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            local Jaw = if v51 and v52 >= 1.15 then v51.Model:FindFirstChild("Jaw") else nil

            v6.Place(if Jaw then Jaw.Position else v33:Lerp(v50, v53))
            Fx:Depth(150)

            if not v51 then
                return
            end

            local v55 = (Vector3.new(-2, -38, 70)):Lerp(Vector3.new(-0.5, -3, 15), (math.clamp(Kit.ease((v52 - 0.45) / 0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In), 0, 1)))
            local v56 = v50 + RIGHT * v55.X + UP * v55.Y + FORWARD * v55.Z
            local v57 = if v52 < 1.15 then 0.4 + 1.3 * Kit.smooth((v52 - 0.6) / 0.5) else math.max(1.7 - (v52 - 1.15) * 12, 0)

            v51.Face(v56, v50 + UP * 2, v57, 0)
            v51.EyeGlow(1 - math.clamp((v52 - 0.4) / 0.2, 0, 1))
        end
    end)
    p1.at(B.Deep + 0.08, function() -- line: 350
        -- upvalues: p1 (copy), t4 (copy)
        p1.sfx("BubblePop", t4[1], t4[2])
    end)
    p1.at(B.Deep + 0.45, function() -- line: 353
        -- upvalues: p1 (copy), D (copy)
        local v60 = p1.sfx("Thunder", 0.7, 0.33)

        if v60 then
            task.delay(0.45, function() -- line: 356
                -- upvalues: v60 (copy), D (copy)
                D:FadeSound(v60, 0, 0.15, true)
            end)
        end
    end)
    p1.at(B.Deep + 0.75, function() -- line: 363
        -- upvalues: p1 (copy), t5 (copy)
        p1.Counter:Set(230)
        p1.Counter:Pop(0.25)
        p1.sfx("BubblePop", t5[1], t5[2])
    end)
    p1.at(B.Deep + 0.75 + 0.22, function() -- line: 368
        -- upvalues: p1 (copy)
        p1.Counter:Hide(0.15)
    end)
    p1.at(B.Deep + 1.15, function() -- line: 371
        -- upvalues: p1 (copy), D (copy), Fx (copy), v6 (copy), Exclusive (copy), v50 (copy), v51 (ref)
        v6.Show(false)

        if v51 then
            Fx:Hook(v51.Model, Exclusive, 2.1, true, 1)
        end

        Fx:Bubbles(v50, 40, 2, 1.4)
        D:Punch(0.3, 8, 0.4)
        D:Shake(0.02, 3)
        p1.sfx("SunkenBreach", 0.7, 1.1)
        p1.sfx("FishBite", 0.9, 0.7)
        p1.sfx("CastImpact", 0.7, 0.5)
    end)
    p1.shot(B.Deep, function(p12) -- line: 383
        -- upvalues: FORWARD (copy), RIGHT (copy), UP (copy), v4 (copy), v50 (copy), Kit (copy)
        local v61 = v50 + RIGHT * 5 + UP * 3 + v4 * 16
        local v62 = v50 + FORWARD * 10 - UP * 6

        return Kit.look(v61 + (v62 - v61).Unit * (1.2 * Kit.smooth(p12 / 1.6)), v62) * Kit.handheld(p12, 0.5), 54
    end)

    local v63 = Vector3.new(STAND.X, WATER_Y, STAND.Z) + FORWARD * 75 + RIGHT * -12

    p1.at(B.Hold, function() -- line: 392
        -- upvalues: p1 (copy), D (copy), Fx (copy), Actor (copy), v5 (copy), v6 (copy), v7 (ref), t9 (ref), v51 (ref), v63 (copy)
        Fx:Submerge(false)
        D:Muffle(false)
        v7 = true

        for _, v64 in ipairs(D.Loops or {}) do
            if v64.Name == "U9UnderwaterBed" then
                D:FadeSound(v64, 0, 0.1, true)
            end
        end

        if D.GradeFx then
            D.GradeFx.Brightness = 0
            D.GradeFx.Saturation = 0.05
            D.GradeFx.Contrast = 0.1
        end

        if v51 then
            v51.Model:Destroy()
            v51 = nil
        end

        for _, v65 in ipairs(t9) do
            if v65.Model then
                v65.Model:Destroy()
            end
        end

        t9 = {}
        v6.Place(v63)
        v6.Show(false)
        v6.Line(true, 0)
        Actor:Place(v5)
        Actor:Idle(0.1)
        Actor:Look(v63)
        Actor:Hold({
            Root = { 10, 0, 0 },
            Waist = { 16, 0, 0 }
        }, 1, 0.25)

        local v66 = p1.sfx("Reel", 0.8, 1.45)

        if v66 then
            task.delay(1, function() -- line: 427
                -- upvalues: v66 (copy), D (copy)
                D:FadeSound(v66, 0, 0.2, true)
            end)
        end

        Fx:Splash(v63, 1.4)
        D:Shake(0.008, 1.5)
    end)
    p1.every(function(p13, p14) -- line: 434
        -- upvalues: B (copy), RIGHT (copy), UP (copy), v6 (copy), v63 (copy)
        if not (p13 - B.Hold < 0) and not (B.King < p13) then
            v6.Place(v63 + RIGHT * math.sin(p14 * 9) * 1.5 - UP * 0.4)
        end
    end)
    p1.shot(B.Hold, function(p15) -- line: 442
        -- upvalues: Actor (copy), STAND (copy), FORWARD (copy), RIGHT (copy), UP (copy), Kit (copy)
        local v68 = STAND + RIGHT * -5.5 + UP * 2.2 + FORWARD * 4.5

        return Kit.look(v68, Actor:Eyes() + FORWARD * 3 - UP * 0.4) * Kit.handheld(p15 * 6, 0.5), 40
    end)

    local v69, v70
    local t12 = {}
    local v71, v72

    p1.at(B.King - 0.3, function() -- line: 453
        -- upvalues: p1 (copy), Sets (copy), UP (copy), v63 (copy), v69 (ref)
        v69 = Sets.King(p1, 0.42)

        if v69 then
            v69.Face(v63 + UP * -20, v63 + UP * -10, 1, 0)
        end
    end, true)
    p1.at(B.King, function() -- line: 461
        -- upvalues: p1 (copy), D (copy), Actor (copy), UP (copy), v6 (copy), Exclusive (copy), v63 (copy), v71 (ref), v72 (ref), Kit (copy), v3 (copy)
        v6.Place(v63)
        Actor:Look(v63 + UP * 20)

        if D.GradeFx then
            Kit.tween(D.GradeFx, 0.45, {
                Brightness = -0.46,
                Contrast = 0.28,
                Saturation = -0.3,
                TintColor = Color3.fromRGB(205, 192, 255)
            }, Enum.EasingStyle.Quad)
        end

        D:Atmosphere({
            Density = 0.42,
            Offset = 0.2,
            Haze = 1.4,
            Glare = 0,
            Color = Color3.fromRGB(40, 30, 80),
            Decay = Color3.fromRGB(16, 10, 40)
        }, 0.45)

        local v73 = D:Anchor(v63 + UP * 0.15)

        v71 = D:Emitter(v73, {
            Texture = "rbxassetid://5076152048",
            LightEmission = 1,
            LightInfluence = 0,
            Brightness = 5,
            Color = ColorSequence.new(Exclusive),
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            EmissionDirection = Enum.NormalId.Top,
            Speed = NumberRange.new(0.05),
            Lifetime = NumberRange.new(5),
            Size = Kit.seq({
                { 0, 10 },
                { 0.12, 80 },
                { 1, 95 }
            }),
            Transparency = Kit.seq({
                { 0, 1 },
                { 0.08, 0.1 },
                { 1, 0.4 }
            })
        })
        v71:Emit(2)
        D:Emitter(v73, {
            Texture = "rbxassetid://5076152048",
            LightEmission = 1,
            LightInfluence = 0,
            Brightness = 5,
            Color = ColorSequence.new(Exclusive:Lerp(v3, 0.3)),
            Speed = NumberRange.new(0),
            Lifetime = NumberRange.new(5),
            Size = Kit.seq({
                { 0, 0 },
                { 0.1, 60 },
                { 1, 70 }
            }),
            Transparency = Kit.seq({
                { 0, 1 },
                { 0.1, 0.2 },
                { 1, 0.6 }
            })
        }):Emit(1)
        v72 = D:Emitter(v73, {
            Texture = "rbxassetid://10176632695",
            LightEmission = 1,
            LightInfluence = 0,
            Brightness = 3,
            Rate = 3,
            Enabled = true,
            Color = ColorSequence.new(Exclusive:Lerp(v3, 0.3)),
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            EmissionDirection = Enum.NormalId.Top,
            Speed = NumberRange.new(0.05),
            Lifetime = NumberRange.new(0.7),
            Size = Kit.seq({
                { 0, 110 },
                { 1, 8 }
            }),
            Transparency = Kit.seq({
                { 0, 1 },
                { 0.3, 0.25 },
                { 1, 1 }
            })
        })

        for i = 1, 6 do
            local v74 = i / 6 * 3.141592653589793 * 2 + math.random() * 0.6
            local v75 = 14 + math.random() * 22
            local v78 = v63 + Vector3.new(math.cos(v74), 0, (math.sin(v74))) * v75
            local v79 = v78 + UP * (60 + math.random() * 60)
            local v80 = D:Anchor(v78)
            local v81 = D:Anchor(v79)
            local Beam = Instance.new("Beam")

            Beam.Attachment0 = v80
            Beam.Attachment1 = v81
            Beam.Color = ColorSequence.new(Exclusive:Lerp(v3, 0.25))
            Beam.LightEmission = 1
            Beam.LightInfluence = 0
            Beam.FaceCamera = true
            Beam.Transparency = Kit.seq({
                { 0, 0.2 },
                { 1, 1 }
            })
            Beam.Brightness = 4
            Beam.Width0 = 0
            Beam.Width1 = 0
            Beam.Parent = v80.Parent

            local v82 = 4 + math.random() * 4

            task.delay(i * 0.08 + 0.1, function() -- line: 534
                -- upvalues: Beam (copy), v82 (copy), Kit (copy)
                if Beam.Parent then
                    Kit.tween(Beam, 0.3, {
                        Width0 = v82,
                        Width1 = v82 * 0.25
                    }, Enum.EasingStyle.Sine)
                end
            end)
            task.delay(0.75, function() -- line: 539
                -- upvalues: Beam (copy), Kit (copy)
                if Beam.Parent then
                    Kit.tween(Beam, 0.2, {
                        Width0 = 0,
                        Width1 = 0
                    })
                end
            end)
        end

        local v83 = p1.sfx("KrakenRumble", 0.55, 0.8)

        if v83 then
            task.delay(0.8, function() -- line: 547
                -- upvalues: v83 (copy), D (copy)
                D:FadeSound(v83, 0, 0.3, true)
            end)
        end
    end)

    for _, v84 in ipairs({ 0.2, 0.62 }) do
        p1.at(B.King + v84, function() -- line: 553
            -- upvalues: p1 (copy), D (copy), v71 (ref)
            local v85 = p1.sfx("Thunder", 0.75, 0.33)

            if v85 then
                task.delay(0.45, function() -- line: 556
                    -- upvalues: v85 (copy), D (copy)
                    D:FadeSound(v85, 0, 0.15, true)
                end)
            end

            if v71 then
                v71:Emit(1)
            end

            D:Punch(0.06, 0, 0.25)
        end)
    end

    p1.shot(B.King, function(p16) -- line: 566
        -- upvalues: STAND (copy), RIGHT (copy), UP (copy), v4 (copy), v63 (copy), Kit (copy)
        local v86 = STAND + RIGHT * 4 + UP * 4.5 + v4 * 10
        local v87 = v63 + UP * 6

        return Kit.look(v86 + (v87 - v86).Unit * (3 * Kit.smooth(p16 / 0.8)), v87), 46
    end)

    local v88 = B.King + 0.8

    p1.at(v88, function() -- line: 574
        -- upvalues: p1 (copy), D (copy), Fx (copy), Actor (copy), UP (copy), Exclusive (copy), v63 (copy), v69 (ref), t12 (copy), v72 (ref), v88 (copy), Kit (copy), v3 (copy)
        if v72 then
            v72.Enabled = false
        end

        Actor:Release({
            "Root",
            "Waist"
        }, 0.5)
        Actor:Kick("Waist", {
            -18, 0, 0
        })
        Actor:Look(v63 + UP * 95)

        local v89 = D:Anchor(v63 - UP * 0.5)
        local v90 = D:Anchor(v63 + UP * 1400)

        for v91, v92 in ipairs({
                {
                    "rbxassetid://5310883966",
                    0.3,
                    Exclusive:Lerp(v3, 0.55),
                    1
                },
                { "rbxassetid://10171855090", 0.62, Exclusive, 1.8 }
            }) do
            local Beam = Instance.new("Beam")

            Beam.Attachment0 = v89
            Beam.Attachment1 = v90
            Beam.Texture = v92[1]
            Beam.TextureSpeed = 1.2
            Beam.TextureLength = 40
            Beam.Color = ColorSequence.new(v92[3])
            Beam.LightEmission = 1
            Beam.LightInfluence = 0
            Beam.FaceCamera = true
            Beam.Brightness = v91 == 1 and 4 or 2.5

            if v91 == 1 then
                Beam.Transparency = Kit.seq({
                    { 0, 0.3 },
                    { 0.25, 0.42 },
                    { 0.7, 0.8 },
                    { 1, 1 }
                })
            else
                Beam.Transparency = Kit.seq({
                    { 0, 0.62 },
                    { 0.4, 0.8 },
                    { 1, 1 }
                })
            end

            Beam.Width0 = 0
            Beam.Width1 = 0
            Beam.Parent = v89.Parent
            table.insert(t12, {
                Beam = Beam,
                Share = v92[4]
            })
        end

        p1.span(v88, 0.4, function(p17) -- line: 603
            -- upvalues: t12 (copy), Kit (copy)
            local v93 = 48.199999999999996 * (if p17 < 0.2 then p17 / 0.2 * 1.5 else 1.5 - 0.5 * Kit.smooth((p17 - 0.2) / 0.8))

            for _, v94 in ipairs(t12) do
                v94.Beam.Width0 = v93 * v94.Share
                v94.Beam.Width1 = v93 * v94.Share
            end
        end)

        local v96 = D:Emitter(D:Anchor(v63 + UP * 0.2, 4), {
            Texture = "rbxassetid://10176632695",
            LightEmission = 1,
            LightInfluence = 0,
            Color = ColorSequence.new(v3, Exclusive),
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            EmissionDirection = Enum.NormalId.Top,
            Speed = NumberRange.new(0.05),
            Lifetime = NumberRange.new(1.3),
            Size = Kit.seq({
                { 0, 30 },
                { 1, 360 }
            }),
            Transparency = Kit.seq({
                { 0, 0.2 },
                { 1, 1 }
            })
        })

        v96:Emit(1)
        task.delay(0.12, function() -- line: 624
            -- upvalues: v96 (copy)
            v96:Emit(1)
        end)
        Fx:Breach(v63, 3.2, Exclusive)
        Fx:Splash(v63, 1.9)
        Fx:Mist(v63, 3.5, 14)
        D:Punch(0.45, 10, 0.35)
        D:Fade(0.5, 0.03, Exclusive:Lerp(v3, 0.6))
        task.delay(0.05, function() -- line: 632
            -- upvalues: D (copy)
            D:Fade(1, 0.3)
        end)
        D:Shake(0.022, 2.5)
        p1.sfx("Magic_Explosion", 1, 1)
        p1.sfx("Thunder", 0.9, 0.9)
        p1.sfx("SunkenBreach", 0.8, 1)
        task.delay(0.2, function() -- line: 639
            -- upvalues: p1 (copy)
            p1.sfx("Cosmic", 0.35, 1)
        end)

        if D.GradeFx then
            Kit.tween(D.GradeFx, 0.4, {
                Brightness = -0.16,
                Contrast = 0.18,
                Saturation = -0.2
            }, Enum.EasingStyle.Quad)
        end

        if v69 then
            for _, v97 in ipairs({ v69.Head }) do
                if v97 then
                    Fx:Pour(v97, 6, 70)
                end
            end
        end
    end)

    local n1 = 0
    local v98 = v88 + 1.6 + 1.3

    local function hookToJaw() -- line: 656
        -- upvalues: v6 (copy), v69 (ref)
        local v99 = v69 and v69.Model:FindFirstChild("Jaw")

        if v99 then
            v6.Place(v99.Position)
        end
    end

    p1.every(function(p18, p19, p20) -- line: 662
        -- upvalues: p1 (copy), RIGHT (copy), UP (copy), v4 (copy), v6 (copy), v63 (copy), v69 (ref), v88 (copy), n1 (ref), v98 (copy), Kit (copy)
        if not (p18 - v88 < -0.05) and not (v98 <= p18) and v69 then
            local v102 = math.clamp((p19 - (p1.SlamS or p19)) / 1.6, 0, 1)
            local v103 = Kit.ease(v102, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

            n1 += p20 * 3.9269908169872414 * (1 - v102 * 0.6)

            local v105 = v63 + UP * (-20 + 115 * v103)
            local v106 = Kit.smooth((v102 - 0.55) / 0.45)
            local v107 = UP * (1 - v106) + (v4 + RIGHT * 0.15).Unit * v106
            local v112 = v105 + Vector3.new(math.sin(n1), 0, (math.cos(n1))) * (1 - v106) * 0.6 + v107.Unit * 10

            v69.Face(v105, v112, 1 + 0.6 * v106, 0)

            local v100 = v69 and v69.Model:FindFirstChild("Jaw")

            if v100 then
                v6.Place(v100.Position)
            end
        end
    end)
    p1.at(v88, function() -- line: 678
        -- upvalues: p1 (copy)
        p1.SlamS = p1.Clock.S
    end)
    p1.shot(v88, function(p21) -- line: 681
        -- upvalues: RIGHT (copy), UP (copy), v4 (copy), v63 (copy), v69 (ref), Kit (copy)
        local v113 = Kit.smooth(p21 / 1.6)
        local v114 = v63 + v4 * 40 + RIGHT * 36 + UP * 3
        local v115 = v63 + v4 * 150 + RIGHT * 70 + UP * 60
        local v116 = if not (v69 and v69.Head) then v63 + UP * 50 else v69.Head.Position

        return Kit.look(v114:Lerp(v115, v113), v116:Lerp(v63 + UP * 40, 0.25)), 62 - 8 * v113
    end)

    local every = v88 + 1.6

    p1.at(every, function() -- line: 691
        -- upvalues: p1 (copy), D (copy), Ui (copy), Exclusive (copy), v69 (ref), v70 (ref), Kit (copy), v3 (copy)
        D:RampTimeScale(0.04, 0.12)

        local v117 = v69 and v69.Head

        if v117 then
            local Attachment = Instance.new("Attachment")

            Attachment.Parent = v117

            local v118 = D:Emitter(Attachment, {
                Texture = "rbxassetid://6967022163",
                LightEmission = 1,
                LightInfluence = 0,
                LockedToPart = true,
                ZOffset = -40,
                Color = ColorSequence.new(v3, Exclusive),
                Speed = NumberRange.new(0),
                Lifetime = NumberRange.new(1.4),
                Rotation = NumberRange.new(0, 360),
                Size = Kit.seq({
                    { 0, 0 },
                    { 0.15, 110 },
                    { 1, 90 }
                }),
                Transparency = Kit.seq({
                    { 0, 0.2 },
                    { 0.5, 0.5 },
                    { 1, 1 }
                })
            })

            v118.TimeScale = 1

            local v119 = table.find(D.Emitters, v118)

            if v119 then
                table.remove(D.Emitters, v119)
            end

            v118:Emit(1)
        end

        v70 = Ui:ExclusiveCard("Sunken King", Exclusive)
        D:Punch(0.3, 0, 0.3)
        D:Fade(0.6, 0.02, v3)
        task.delay(0.04, function() -- line: 721
            -- upvalues: D (copy)
            D:Fade(1, 0.15)
        end)
        p1.sfx("Magic_Logo", 0.9, 1)
        p1.sfx("Bell", 0.7, 0.75)
        p1.sfx("CatchSecret", 0.6, 0.85)
    end)

    local function freezeFrom(p22, p23) -- line: 728
        -- upvalues: UP (copy), Kit (copy)
        local v121 = math.rad(-30 + 16 * Kit.smooth(p23 / 1.3))

        return p22 + Vector3.new(math.sin(v121), 0, (math.cos(v121))) * 125 - UP * 12
    end

    p1.shot(every, function(p24) -- line: 732
        -- upvalues: UP (copy), v63 (copy), v69 (ref), Kit (copy)
        local v124 = if not (v69 and v69.Head) then v63 + UP * 95 else v69.Head.Position
        local look = Kit.look
        local v126 = math.rad(-30 + 16 * Kit.smooth(p24 / 1.3))

        return look(v124 + Vector3.new(math.sin(v126), 0, (math.cos(v126))) * 125 - UP * 12, v124 - UP * 18), 50 - 3 * Kit.smooth(p24 / 1.3)
    end)

    local t14

    p1.at(v98, function() -- line: 739
        -- upvalues: p1 (copy), D (copy), Actor (copy), UP (copy), Exclusive (copy), v63 (copy), v69 (ref), v70 (ref), t12 (copy), t14 (ref), Kit (copy), v3 (copy)
        if v69 and v69.Head then
            local HeadPosition = v69.Head.Position
            local t15 = {
                Start = p1.Clock.T,
                From = HeadPosition
            }
            local v130 = math.rad(-30 + 16 * Kit.smooth(1))

            t15.Camera = HeadPosition + Vector3.new(math.sin(v130), 0, (math.cos(v130))) * 125 - UP * 12
            t14 = t15
        end

        Actor:Kick("Waist", {
            22, 0, 0
        })
        D:SetTimeScale(1)
        D:Atmosphere(nil, 0.4)

        if v70 then
            v70(0.25)
            v70 = nil
        end

        for _, v133 in ipairs(t12) do
            Kit.tween(v133.Beam, 0.35, {
                Width0 = 0,
                Width1 = 0
            })
        end

        local v134 = v69 and v69.Head
        local v136 = D:Anchor(if v134 then v134.Position else v63 + UP * 95, 2)

        D:Emitter(v136, {
            Texture = "rbxassetid://10176632695",
            LightEmission = 1,
            LightInfluence = 0,
            Color = ColorSequence.new(v3, Exclusive),
            Speed = NumberRange.new(0),
            Lifetime = NumberRange.new(0.5),
            Size = Kit.seq({
                { 0, 40 },
                { 1, 260 }
            }),
            Transparency = Kit.seq({
                { 0, 0.2 },
                { 0.5, 0.5 },
                { 1, 1 }
            })
        }):Emit(1)
        D:Emitter(v136, {
            Texture = "rbxassetid://122774206578249",
            LightEmission = 1,
            LightInfluence = 0,
            Drag = 1.5,
            Color = ColorSequence.new(v3, Exclusive),
            SpreadAngle = Vector2.new(180, 180),
            Lifetime = NumberRange.new(0.7, 1.2),
            Speed = NumberRange.new(60, 140),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-200, 200),
            Size = Kit.seq({
                { 0, 0 },
                { 0.2, 3 },
                { 1, 0 }
            })
        }):Emit(70)
        D:Punch(0.35, 6, 0.35)
        D:Shake(0.014, 3)
        p1.sfx("Magic_Explosion", 0.9, 1)
        p1.sfx("WindWoosh", 0.9, 1)
        p1.sfx("CastImpact", 0.6, 0.7)

        if D.GradeFx then
            Kit.tween(D.GradeFx, 0.5, {
                Brightness = 0,
                Contrast = 0.1,
                Saturation = 0.05,
                TintColor = Color3.fromRGB(255, 250, 240)
            }, Enum.EasingStyle.Quad)
        end
    end)

    local Unit = (v4 + RIGHT * 0.15).Unit
    local v137 = false

    p1.every(function(p25) -- line: 799
        -- upvalues: p1 (copy), D (copy), Fx (copy), Actor (copy), FORWARD (copy), UP (copy), v6 (copy), v69 (ref), t14 (ref), Unit (copy), v137 (ref), Kit (copy)
        if not t14 or v137 then
            return
        end

        local v138 = p25 - t14.Start
        local v140 = math.clamp(v138 / 1.1, 0, 1)
        local v141 = Actor:Eyes() - UP * 1.5

        if v140 >= 1 then
            v137 = true

            if v69 then
                v69.Model:Destroy()
                v69 = nil
            end

            v6.Line(false)
            Fx:CatchTextAt("Sunken King", v141, D.Folder)

            local Effects = Fx.Effects

            if Effects then
                local ArrivalBurst = Effects.ArrivalBurst

                pcall(ArrivalBurst, Effects, v141, 2)
            end

            Actor:Cheer(0.9)
            Actor:Kick("Root", {
                0, 0, 0, 0, -6, 0
            })
            p1.sfx("CatchSecret", 0.7, 1)
            p1.sfx("Collect", 0.6, 1)
            task.delay(0.6, function() -- line: 822
                -- upvalues: Actor (copy)
                Actor:Look(workspace.CurrentCamera.CFrame.Position)
            end)
        else
            local v142 = v141 + FORWARD * 45 + UP * 25
            local v143 = v140 ^ 1.6
            local v144 = t14.From * (1 - v143) ^ 2 + v142 * (v143 * 2 * (1 - v143)) + v141 * (v143 * v143)
            local v145 = (v142 - t14.From) * ((1 - v143) * 2) + (v141 - v142) * (v143 * 2)

            if v145.Magnitude < 0.001 then
                v145 = v141 - v144
            end

            local v146 = Unit:Lerp(v145.Unit, Kit.smooth(v138 / 0.2))

            if v69 then
                v69.Rescale((1 - v140) ^ 2 * 0.416 + 0.004)
                v69.Face(v144, v144 + v146 * 10, 1.6 - v140 * 0.8, v138 * v138 * 7)

                local v147 = v69 and v69.Model:FindFirstChild("Jaw")

                if v147 then
                    v6.Place(v147.Position)
                end
            end

            Actor:Look(v144)
        end
    end)
    p1.shot(v98, function(p26) -- line: 842
        -- upvalues: Actor (copy), STAND (copy), FORWARD (copy), RIGHT (copy), UP (copy), v69 (ref), t14 (ref), Kit (copy)
        local v148 = STAND + RIGHT * 14 + UP * 2.4000000953674316 + FORWARD * 3
        local v149

        if t14 then
            v149 = t14.Camera
        elseif not (v69 and v69.Head) then
            v149 = v148
        else
            local HeadPosition = v69.Head.Position
            local v151 = math.rad(-30 + 16 * Kit.smooth(1))

            v149 = HeadPosition + Vector3.new(math.sin(v151), 0, (math.cos(v151))) * 125 - UP * 12
        end

        local v154 = Kit.ease(p26 / 1.45, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        local v155 = v149:Lerp(v148, v154)
        local v156 = if not (v69 and v69.Head) then Actor:Eyes() else v69.Head.Position
        local v157 = if v69 then v69.Model:GetScale() / 0.42 else 0
        local v158 = Kit.smooth((p26 - 0.75) / 0.4)
        local v159 = Actor:Eyes() + FORWARD * 2 + UP * 0.8
        local v160 = (v156 - UP * 18 * v157 * (1 - v158)):Lerp(v159, v158)
        local v161 = v155 + (v160 - v155).Unit * (1.5 * Kit.smooth((p26 - 1.45) / 1.4))

        return Kit.look(v161, v160), 47 - v154
    end)
end
