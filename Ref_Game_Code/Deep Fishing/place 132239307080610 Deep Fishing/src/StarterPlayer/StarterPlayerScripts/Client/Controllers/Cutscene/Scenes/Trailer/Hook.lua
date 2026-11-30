-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Kit
local _ = {
    Name = "Great White Shark",
    Size = 1.5,
    Depth = -2.5,
    Out = 15,
    From = -34,
    Speed = 85
}
local t1 = {
    Brightness = -0.12,
    Saturation = -0.3,
    Contrast = 0.12
}
local t2 = {
    0.45, 0.9
}
local t3 = {
    0.3, 0.8
}
local t4 = {
    {
        Name = "Sardine",
        Radius = 2.6,
        Height = 0.6,
        Speed = 1.3,
        Phase = 0
    },
    {
        Name = "Sardine",
        Radius = 3.4,
        Height = -1.2,
        Speed = -1,
        Phase = 2.1
    },
    {
        Name = "Clownfish",
        Radius = 3.9,
        Height = 1.2,
        Speed = 0.8,
        Phase = 4
    },
    {
        Name = "Sardine",
        Radius = 4.3,
        Height = -2.2,
        Speed = 1.1,
        Phase = 1
    },
    {
        Name = "Clownfish",
        Radius = 3,
        Height = -0.4,
        Speed = -1.4,
        Phase = 3.2
    }
}

return function(p1) -- line: 75
    -- upvalues: Kit (ref), t1 (copy), t2 (copy), t3 (copy), t4 (copy)
    Kit = p1.Kit

    local D, B, Fx, Sets = p1.D, p1.B, p1.Fx, p1.Sets
    local Actor, STAND, FORWARD, RIGHT = p1.Actor, p1.STAND, p1.FORWARD, p1.RIGHT
    local UP, WATER_Y = p1.UP, p1.WATER_Y
    local v1 = -FORWARD
    local v2 = Vector3.new(STAND.X, WATER_Y, STAND.Z) + FORWARD * 12 + RIGHT * 0.6
    local v3 = v2 - UP * 9

    Actor:Rod("Wooden Rod")

    local v4 = Actor:Bobber()
    local Highlight = Instance.new("Highlight")

    Highlight.FillColor = Color3.new(1, 1, 1)
    Highlight.FillTransparency = 0.7
    Highlight.OutlineColor = Color3.new(1, 1, 1)
    Highlight.OutlineTransparency = 0
    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    Highlight.Enabled = false
    Highlight.Adornee = v4.Part
    Highlight.Parent = D.Folder

    local v5 = "Rest"
    local n1 = 0
    local v6 = Vector3.new(0, 0, 0)

    local function setMode(p2) -- line: 99
        -- upvalues: p1 (copy), v5 (ref), n1 (ref)
        v5 = p2
        n1 = p1.Clock.S
    end

    local v7

    p1.every(function(p3, p4) -- line: 104
        -- upvalues: p1 (copy), B (copy), Actor (copy), FORWARD (copy), RIGHT (copy), UP (copy), v2 (copy), v3 (copy), v4 (copy), v5 (ref), n1 (ref), v6 (ref), v7 (ref), Kit (ref)
        if B.Power <= p3 then
            return
        end

        local v8 = if Actor.Tip then Actor.Tip.WorldPosition else Actor:Eyes()
        local v9 = p4 - n1

        if v5 == "Rest" then
            v4.Place(v8 - UP * 0.8)
        elseif v5 == "Flight" then
            local v11 = math.clamp(v9 / 0.7, 0, 1)

            v4.Place(v6:Lerp(v2, v11) + UP * (v11 * 12 * (1 - v11)))

            if v11 >= 1 then
                v5 = "Float"
                n1 = p1.Clock.S
            end
        elseif v5 == "Float" then
            v4.Place(v2 + UP * (math.sin(p4 * 3) * 0.08 + 0.15))
        elseif v5 == "Sink" then
            local v14 = Kit.ease(math.clamp((v9 - 0.12) / 1.25, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

            v4.Place(v2:Lerp(v3, v14) + RIGHT * (math.sin(p4 * 2.1) * 0.15))
        elseif v5 == "Home" then
            local v18 = math.clamp(v9 / 0.42, 0, 1)
            local v19 = Kit.ease(v18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

            v4.Place(v2:Lerp(v8 - UP * 1.2, v19) + UP * (14 * v19 * (1 - v19)))
        end

        if not (v7 and v7.Hooked) then
            return
        end

        local v21 = math.sin(p4 * 9) * 0.45
        local v22 = v7.Fish.MouthFrame(v4.Position - UP * 0.75, (UP + RIGHT * v21 * 0.4).Unit, FORWARD)
        local v23 = Kit.smooth((p3 - v7.HookedAt) / 0.18)
        local Pose = v7.Fish.Pose

        if v23 < 1 then
            v22 = v7.HookFrom:Lerp(v22, v23)
        end

        Pose(v22)
    end)

    local n2 = 0

    p1.at(B.Flop, function() -- line: 141
        -- upvalues: p1 (copy), Actor (copy), UP (copy), v2 (copy), v4 (copy), v5 (ref), n1 (ref), v6 (ref), n2 (ref)
        Actor:Idle(0)
        n2 = Actor:Throw(1.05)
        Actor:Look(v2 + UP * 2)
        p1.sfx("Error", 0.45, 1)
        task.delay(n2, function() -- line: 146
            -- upvalues: p1 (copy), Actor (copy), v4 (copy), v5 (ref), n1 (ref), v6 (ref)
            v6 = if Actor.Tip then Actor.Tip.WorldPosition else Actor:Eyes()
            v4.Show(true)
            v4.Line(true, 0.6)
            v5 = "Flight"
            n1 = p1.Clock.S
            p1.sfx("Throw", 0.5, 1.15)
        end)
    end, true)
    p1.at(B.Flop + 0.17428571428571427 + 0.7, function() -- line: 154
        -- upvalues: p1 (copy), Fx (copy), Actor (copy), v2 (copy)
        Fx:Splash(v2, 0.55)
        p1.sfx("WaterDrop", 0.7, 1.25)
        p1.sfx("CastImpact", 0.3, 1.35)
        p1.Counter:Show("Distance")
        p1.Counter:Set(12)
        Actor:Look(v2)
    end)
    p1.at(B.Flop + 1.15, function() -- line: 162
        -- upvalues: p1 (copy), Actor (copy)
        p1.Counter:Droop()
        Actor:Kick("Neck", {
            0, 0, -40
        })
    end)
    p1.shot(B.Flop, function(p5) -- line: 166
        -- upvalues: STAND (copy), FORWARD (copy), RIGHT (copy), UP (copy), Kit (ref)
        local v24 = Kit.smooth(p5 / 1.5)
        local v25 = STAND + FORWARD * 12 * 0.5
        local v26 = v25 + RIGHT * (-15.5 + 1.2 * v24) + UP * 2.5999999046325684 + FORWARD * 4.099999904632568

        return Kit.look(v26, v25 + UP * 1.3) * Kit.handheld(p5, 0.4), 42 - 2 * v24
    end)

    local t5 = {}

    p1.at(B.Follow - 0.05, function() -- line: 175
        -- upvalues: p1 (copy), Sets (copy), v7 (ref), t5 (copy), t4 (copy)
        for _, v27 in ipairs(t4) do
            local v28 = Sets.Fish(p1, v27.Name, nil, 1)

            if v28 then
                table.insert(t5, {
                    Fish = v28,
                    Spec = v27
                })
            end
        end

        v7 = t5[1]
    end, true)
    p1.at(B.Follow, function() -- line: 184
        -- upvalues: p1 (copy), Actor (copy), v3 (copy), v5 (ref), n1 (ref)
        p1.Counter:Hide(0.15)
        v5 = "Sink"
        n1 = p1.Clock.S
        Actor:Look(v3)
    end)

    local v29 = false

    p1.shot(B.Follow, function(p6) -- line: 190
        -- upvalues: p1 (copy), D (copy), Fx (copy), FORWARD (copy), RIGHT (copy), UP (copy), WATER_Y (copy), v1 (copy), v4 (copy), Highlight (copy), v29 (ref), Kit (ref)
        local v31 = Kit.ease(math.clamp(p6 / 1.3, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        local Position = v4.Position
        local v32 = (Vector3.new(6.5, 3, 3.5)):Lerp(Vector3.new(8.5, 0.6, 3.5), v31)
        local v33 = Position + RIGHT * v32.X + UP * v32.Y + v1 * v32.Z
        local v35 = Kit.ease(math.clamp(p6 / 0.42, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        local v37 = Vector3.new(v33.X, v33.Y - v35 * 3.2, v33.Z)

        if not v29 and v37.Y < WATER_Y then
            v29 = true
            Fx:Submerge(true)
            D:Muffle(true)
            Highlight.Enabled = true
            Fx:Bubbles(v37 + FORWARD * 2.5 - UP * 0.5, 34, 1.2, 1.1)
            p1.sfx("WaterPop", 0.7, 0.9)
            p1.sfx("U9Plunge", 0.45, 1.1)
        end

        return Kit.look(v37, Position - UP * 0.6), 54
    end)
    p1.at(B.Follow + 0.25, function() -- line: 209
        -- upvalues: p1 (copy)
        p1.bed("U9UnderwaterBed", 0.35, 0.4)
    end)
    p1.at(B.Follow + 0.12, function() -- line: 212
        -- upvalues: p1 (copy), t2 (copy)
        p1.sfx("BubblePop", t2[1], t2[2])
    end)
    p1.at(B.Follow + 0.12 + 1.0625, function() -- line: 215
        -- upvalues: p1 (copy), t3 (copy)
        p1.sfx("BubblePop", t3[1], t3[2])
    end)

    local function turnTo(p7, p8, p9) -- line: 219
        local v38 = p7:Lerp(p8, p9)

        if v38.Magnitude > 0.001 then
            return v38.Unit
        end

        return p8
    end

    p1.every(function(p10, p11) -- line: 223
        -- upvalues: B (copy), UP (copy), v3 (copy), v4 (copy), t5 (copy), Kit (ref)
        if not (p10 < B.Follow - 0.05) and not (B.Pop < p10) then
            for v39, v40 in ipairs(t5) do
                local Fish, Spec = v40.Fish, v40.Spec

                if not v40.Hooked then
                    local v41 = Spec.Phase + p11 * Spec.Speed
                    local v44 = Vector3.new(math.cos(v41), 0, (math.sin(v41))) * Spec.Radius
                    local v45 = v3 + Vector3.new(-4.5, 0, -4.5) + v44 + UP * (Spec.Height + 2)
                    local v49 = Vector3.new(-math.sin(v41), 0, (math.cos(v41))) * math.sign(Spec.Speed)
                    local v50 = p10 - B.Deeper
                    local Unit = v49

                    if v50 > 0 then
                        Unit = Vector3.new(math.cos(v41), 0.15, (math.sin(v41))).Unit
                        v45 += Unit * (if v50 < 0.25 then v50 * v50 / 0.5 else v50 - 0.125) * 26

                        local v53 = v49:Lerp(Unit, (Kit.smooth(v50 / 0.12)))

                        if v53.Magnitude > 0.001 then
                            Unit = v53.Unit
                        end
                    end

                    local v54 = p10 - (B.Follow + 1.05)
                    local Unit2 = Unit

                    if v39 == 1 and v54 > -0.22 then
                        local v56 = math.clamp((v54 + 0.22) / 0.22, 0, 1)

                        v45 = v45:Lerp(v4.Position, Kit.ease(v56, Enum.EasingStyle.Quad, Enum.EasingDirection.In))

                        local v57 = v4.Position - v45

                        if v57.Magnitude > 0.1 then
                            Unit2 = v57.Unit

                            local v58 = Unit:Lerp(Unit2, (Kit.smooth(v56 / 0.4)))

                            if v58.Magnitude > 0.001 then
                                Unit2 = v58.Unit
                            end
                        end
                    end

                    Fish.Swim(CFrame.lookAt(v45, v45 + Unit2), p11, 1.3)
                end
            end
        end
    end)
    p1.at(B.Follow + 1.05, function() -- line: 255
        -- upvalues: p1 (copy), Fx (copy), v7 (ref)
        if not v7 then
            return
        end

        v7.Hooked = true
        v7.HookedAt = p1.Clock.T
        v7.HookFrom = v7.Fish.Frame()
        Fx:Hook(v7.Fish.Model, Color3.fromRGB(225, 245, 255), 0, false, 1)
        p1.sfx("FishBite", 0.8, 1.1)
    end)

    local v61, v62

    p1.at(B.Deeper - 0.3, function() -- line: 267
        -- upvalues: p1 (copy), Sets (copy), FORWARD (copy), RIGHT (copy), UP (copy), v3 (copy), v61 (ref), v62 (ref)
        v61 = Sets.Fish(p1, "Great White Shark", nil, 1.5)
        v62 = Sets.King(p1, 0.3)

        if not v62 then
            return
        end

        local v63 = v3 + RIGHT * -3 + UP * -10 + FORWARD * 175

        v62.Face(v63, v3, 0.8)
        v62.Model.Parent = nil
    end, true)
    p1.shot(B.Deeper, function(p12) -- line: 276
        -- upvalues: RIGHT (copy), UP (copy), v1 (copy), v3 (copy), Kit (ref)
        local v64 = Kit.ease(p12 / 1.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut) * 1.2
        local v65 = v3 + RIGHT * -1.5 + UP * -2.5 + v1 * -22
        local v66 = v3 + RIGHT * 2.4000000953674316 + UP * -1 + v1 * 5.800000190734863
        local v67 = v66 + (v65 - v66).Unit * v64

        return Kit.look(v67, v65) * Kit.handheld(p12 + 3, 0.5), 52
    end)
    p1.at(B.Deeper, function() -- line: 283
        -- upvalues: p1 (copy), D (copy), Fx (copy), Kit (ref), t1 (copy)
        Fx:Depth(150)

        if D.GradeFx then
            Kit.tween(D.GradeFx, 0.6, t1, Enum.EasingStyle.Sine)
        end

        p1.sfx("TravelWhoosh", 0.4, 0.8)
        p1.sfx("SunkenRumble", 0.55, 0.85)
    end)
    p1.every(function(p13, p14) -- line: 291
        -- upvalues: D (copy), B (copy), FORWARD (copy), RIGHT (copy), UP (copy), v3 (copy), v61 (ref), v62 (ref), Kit (ref)
        local v68 = p13 - B.Deeper

        if v68 < 0 or B.Pop < p13 then
            return
        end

        if v61 then
            local v69 = -34 + v68 * 85
            local v70 = v3 + UP * -2.5 + RIGHT * v69 + FORWARD * 15

            v61.Swim(CFrame.lookAt(v70, v70 + RIGHT), p14, 1)
        end

        if not v62 then
            return
        end

        if not v62.Model.Parent then
            v62.Model.Parent = D.Folder
        end

        local v71 = (Vector3.new(-3, -10, 175)):Lerp(Vector3.new(-1.2, -4.5, 34), (Kit.ease((v68 - 0.15) / 1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)))
        local v74 = v3 + RIGHT * v71.X + UP * (v71.Y + math.sin(v68 * 0.9) * 0.4) + FORWARD * v71.Z
        local v75 = 0.7 + 0.8 * Kit.smooth((v68 - 0.9) / 0.6)

        v62.Face(v74, v3 + UP * 1, v75, math.sin(v68 * 1.1) * 0.04)
    end)

    for _, v78 in ipairs({ 0.62, 1.05 }) do
        p1.at(B.Deeper + v78, function() -- line: 314
            -- upvalues: p1 (copy), D (copy)
            local v79 = p1.sfx("Thunder", 0.7, 0.33)

            if v79 then
                task.delay(0.45, function() -- line: 317
                    -- upvalues: v79 (copy), D (copy)
                    D:FadeSound(v79, 0, 0.15, true)
                end)
            end

            D:Punch(-0.04, 0, 0.3)
        end)
    end

    p1.at(B.Pop, function() -- line: 326
        -- upvalues: p1 (copy), D (copy), Fx (copy), Actor (copy), UP (copy), v2 (copy), v4 (copy), Highlight (copy), v5 (ref), n1 (ref), t5 (copy), v61 (ref), v62 (ref)
        Fx:Submerge(false)
        D:Muffle(false)
        Highlight.Enabled = false

        if D.GradeFx then
            D.GradeFx.Brightness = 0
            D.GradeFx.Saturation = 0.05
            D.GradeFx.Contrast = 0.1
        end

        for _, v80 in ipairs(D.Loops or {}) do
            if v80.Name == "U9UnderwaterBed" then
                D:FadeSound(v80, 0, 0.1, true)
            end
        end

        if v61 then
            v61.Destroy()
            v61 = nil
        end

        if v62 then
            v62.Model:Destroy()
            v62 = nil
        end

        for i = #t5, 2, -1 do
            t5[i].Fish.Destroy()
            table.remove(t5, i)
        end

        v4.Place(v2)
        v5 = "Home"
        n1 = p1.Clock.S
        Fx:Breach(v2, 0.45)
        p1.sfx("WaterDrop", 0.6, 1.1)
        p1.sfx("WaterPop", 0.6, 1.2)
        Actor:Kick("Waist", {
            14, 0, 0
        })
        Actor:Look(v2 + UP * 3)
    end)
    p1.at(B.Pop + 0.42, function() -- line: 360
        -- upvalues: p1 (copy), Fx (copy), Actor (copy), v4 (copy), v7 (ref)
        if v7 then
            Fx:CatchText("Sardine", v7.Fish.Model)
        end

        p1.sfx("CatchCommon", 0.7, 1)
        Actor:Look(v4.Part)
        Actor:Kick("Neck", {
            -10, 0, 30
        })
    end)

    local v81 = nil

    p1.shot(B.Pop, function(p15) -- line: 371
        -- upvalues: Actor (copy), FORWARD (copy), RIGHT (copy), UP (copy), v1 (copy), v81 (ref), Kit (ref)
        if not v81 then
            local v82 = if Actor.Tip then Actor.Tip.WorldPosition else Actor:Eyes() + FORWARD * 3

            v81 = Actor:Eyes():Lerp(v82 - UP * 1.6, 0.55)
        end

        local v83 = v81 + RIGHT * -8.5 + UP * 0.4000000059604645 + v1 * -7

        return Kit.look(v83 + FORWARD * (0.5 * Kit.smooth(p15 / 0.9)), v81), 44
    end)
    p1.at(B.Power, function() -- line: 379
        -- upvalues: p1 (copy), v4 (copy), Highlight (copy), v5 (ref), n1 (ref), v7 (ref)
        if v7 then
            v7.Fish.Destroy()
            v7 = nil
        end

        v4.Show(false)
        v4.Line(false)
        v5 = "Rest"
        n1 = p1.Clock.S
        Highlight:Destroy()
    end)
end
