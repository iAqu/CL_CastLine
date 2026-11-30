-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Kit = require(script.Parent.Kit)
local v1 = Color3.fromRGB(255, 205, 70)
local v2 = Color3.fromRGB(170, 120, 255)
local t1 = {
    0.45, 0.9
}
local t2 = {
    0.3, 0.8
}
local t3 = {
    {
        Name = "Swordfish",
        Size = 1.4,
        Depth = 30,
        Side = -10,
        Out = 6,
        Speed = 30
    },
    {
        Name = "Tiger Shark",
        Size = 1.3,
        Depth = 62,
        Side = 14,
        Out = -4,
        Speed = -26
    },
    {
        Name = "Crownreef Manta",
        Size = 1.3,
        Depth = 92,
        Side = -16,
        Out = 10,
        Speed = 22
    },
    {
        Name = "Squid",
        Size = 1.2,
        Depth = 118,
        Side = 12,
        Out = 2,
        Speed = -20
    }
}
local t4 = {
    {
        Name = "Giant Squid",
        Rarity = "Legendary",
        Level = 1.2,
        Sting = "CatchVeryRare",
        Size = 1.3,
        Above = 0.15
    },
    {
        Name = "Anglerfish",
        Rarity = "Mythic",
        Level = 1.55,
        Sting = "CatchSecret",
        Size = 1.2,
        Mutation = "Gold",
        Above = 0.2
    },
    {
        Name = "Megalodon",
        Rarity = "Secret",
        Level = 1.85,
        Sting = "CatchSecret",
        Size = 0.6
    }
}
local t5 = {
    0, 1.1, 2.1
}

return function(p1) -- line: 90
    -- upvalues: Kit (copy), v1 (copy), v2 (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy)
    local D, B, Fx, Sets = p1.D, p1.B, p1.Fx, p1.Sets
    local Actor, Ui, STAND, FORWARD = p1.Actor, p1.Ui, p1.STAND, p1.FORWARD
    local RIGHT, UP, WATER_Y = p1.RIGHT, p1.UP, p1.WATER_Y
    local v3 = -FORWARD
    local v4 = Actor:Bobber()
    local v5 = CFrame.lookAt(STAND, STAND + FORWARD)

    local function handPosition() -- line: 97
        -- upvalues: Actor (copy), UP (copy)
        local v6 = Actor.Model:FindFirstChild("RightHand") or Actor.Model:FindFirstChild("Right Arm")

        if v6 then
            return v6.Position
        end

        return Actor:Eyes() - UP * 1.5
    end

    local t6

    local function fly(p2, p3) -- line: 104
        -- upvalues: p1 (copy), t6 (ref)
        t6 = {
            Index = 1,
            Legs = p2,
            Start = p1.Clock.S,
            OnLeg = p3
        }
    end

    p1.every(function(_, p5) -- line: 107
        -- upvalues: UP (copy), v4 (copy), t6 (ref)
        if not t6 then
            return
        end

        local v7 = t6.Legs[t6.Index]
        local v9 = math.clamp((p5 - t6.Start) / v7.Time, 0, 1)
        local v10 = v7.From:Lerp(v7.To, v9) + UP * (v7.Apex * 4 * v9 * (1 - v9))

        v4.Place(v10)

        if not (v9 >= 1) then
            return
        end

        local Index = t6.Index

        if t6.OnLeg then
            t6.OnLeg(Index, v7.To)
        end

        if t6 and t6.Index == Index then
            if Index < #t6.Legs then
                t6.Index += 1
                t6.Start = p5
            else
                t6 = nil
            end
        end
    end)

    local function ignite(p6, p7, p8, p9, p10) -- line: 131
        -- upvalues: p1 (copy), Fx (copy), Actor (copy), FORWARD (copy), UP (copy), v4 (copy), v5 (copy), t6 (ref), Kit (copy)
        p1.at(p6, function() -- line: 132
            -- upvalues: p7 (copy), p8 (copy), p9 (copy), p1 (copy), Fx (copy), Actor (copy), FORWARD (copy), UP (copy), v4 (copy), v5 (copy), t6 (ref)
            t6 = nil
            Actor:Place(v5)
            Actor:Idle(0.1)
            v4.Show(false)
            v4.Line(false)
            v4.Trail.Enabled = false
            Fx:PerfectFire(nil)
            p1.Counter:Hide(0.1)
            Fx:RodGlints(Actor:Rod(p7), p8)

            local v12

            if Actor.Tip then
                v12 = Actor.Tip.WorldPosition
            else
                local v13 = Actor.Model:FindFirstChild("RightHand") or Actor.Model:FindFirstChild("Right Arm")

                v12 = (if v13 then v13.Position else Actor:Eyes() - UP * 1.5) + FORWARD * 4
            end

            Actor:Look(v12)
            Actor:Kick("Waist", {
                -10, 0, 0
            })
            p1.sfx("Power_Upgrade", 0.75, p9)
            p1.sfx("BrightPop", 0.45, p9)
        end)
        p1.shot(p6, function(p11) -- line: 148
            -- upvalues: p10 (copy), Actor (copy), FORWARD (copy), UP (copy), Kit (copy)
            local v14 = Actor.Model:FindFirstChild("RightHand") or Actor.Model:FindFirstChild("Right Arm")
            local v15 = if v14 then v14.Position else Actor:Eyes() - UP * 1.5
            local v16 = p10 * (0.5 + 0.20943951023931956 * Kit.smooth(p11 / 0.7))
            local v19 = Vector3.new(math.sin(v16), 0, -math.cos(v16))
            local v20 = v15:Lerp(Actor:Eyes(), 0.35) + FORWARD * 1.8
            local v21 = v20 + v19 * 8.5 + UP * (p10 * 0.6 + 0.8)

            return Kit.look(v21, v20), 34
        end)
    end

    ignite(B.Power, "Gold Rod", v1, 1, -1)

    local v22 = Vector3.new(STAND.X, WATER_Y, STAND.Z) + FORWARD * 164
    local v23
    local t8 = {}

    t8[1] = nil
    p1.at(B.Farther - 0.4, function() -- line: 165
        -- upvalues: p1 (copy), Sets (copy), Actor (copy), UP (copy), v22 (copy), v23 (ref), t8 (copy)
        local v24 = if Actor.Tip then Actor.Tip.WorldPosition else Actor:Eyes()

        t8[1] = v24:Lerp(v24:Lerp(v22, 0.84), 0.5) + UP * 34
        v23 = Sets.Obstacle(p1, "Hot Air Balloon", CFrame.new(t8[1] - UP * 8), 1.4)
    end, true)
    p1.at(B.Farther, function() -- line: 173
        -- upvalues: Actor (copy), UP (copy), v22 (copy)
        Actor:Charge(1.4)
        Actor:Look(v22 + UP * 20)
    end)
    p1.at(B.Farther + 0.28, function() -- line: 177
        -- upvalues: p1 (copy), Fx (copy), Actor (copy), FORWARD (copy), v4 (copy), t6 (ref), v22 (copy), v23 (ref), t8 (copy)
        local v25 = Actor:Throw(1.2)

        p1.sfx("Swoosh", 0.5, 1)
        task.delay(v25, function() -- line: 180
            -- upvalues: p1 (copy), Fx (copy), Actor (copy), FORWARD (copy), v4 (copy), t6 (ref), v22 (copy), v23 (ref), t8 (copy)
            local v26 = if Actor.Tip then Actor.Tip.WorldPosition else Actor:Eyes()
            local v28 = t8[1] or v26:Lerp(v22, 0.42)

            v4.Show(true)
            v4.Line(true, 0)
            v4.Trail.Enabled = true
            Fx:PerfectFire(v4.Part, 1.2)
            p1.sfx("ThrowPerfect", 0.6, 1)
            p1.sfx("Throw", 0.5, 1)
            p1.Counter:Show("Distance")
            p1.Counter:Run(0, 164, 1.5, Enum.EasingStyle.Sine)

            local t9 = {
                {
                    Apex = 6,
                    Time = 0.55,
                    From = v26,
                    To = v28
                },
                {
                    Apex = 26,
                    Time = 0.95,
                    From = v28,
                    To = v22
                }
            }

            local function v29(p12, p13) -- line: 194
                -- upvalues: p1 (copy), Fx (copy), FORWARD (copy), v4 (copy), v23 (ref)
                if p12 == 1 then
                    p1.sfx("Magical_Pop", 0.8, 1)
                    p1.sfx("WaterPop", 0.4, 1.4)
                    p1.Counter:Pop(0.2)

                    local Effects = Fx.Effects

                    if Effects and v23 then
                        local ShatterModel = Effects.ShatterModel
                        local v30 = v23
                        local v31 = FORWARD * 30
                        local ok, result = pcall(ShatterModel, Effects, v30, v31)

                        if not ok then
                            warn(string.format("[Trailer] ShatterModel: %s", (tostring(result))))
                        end

                        local DestroyBurst = Effects.DestroyBurst

                        pcall(DestroyBurst, Effects, p13, 2)
                    end

                    if v23 then
                        v23:Destroy()
                        v23 = nil
                    end
                else
                    Fx:Splash(p13, 1.3, FORWARD, 0.24434609527920614)
                    Fx:PerfectFire(nil)
                    v4.Trail.Enabled = false
                    p1.sfx("CastImpact", 0.6, 1)
                    p1.sfx("WaterPop", 0.5, 1)
                    p1.Counter:Set(164)
                    p1.Counter:Pop(0.3)
                end
            end

            t6 = {
                Index = 1,
                Legs = t9,
                Start = p1.Clock.S,
                OnLeg = v29
            }
        end)
    end)
    p1.shot(B.Farther, function(p14) -- line: 223
        -- upvalues: STAND (copy), FORWARD (copy), RIGHT (copy), UP (copy), v3 (copy), Kit (copy)
        local v32 = STAND + RIGHT * 3.5999999046325684 + UP * 4.199999809265137 + v3 * 9.5
        local v33 = STAND + FORWARD * 40 + UP * 9 + RIGHT * -4

        return Kit.look(v32 + FORWARD * (0.6 * Kit.smooth(p14 / 0.6)), v33), 50
    end)

    local v34

    p1.shot(B.Farther + 0.28 + 0.14, function(_, p16) -- line: 230
        -- upvalues: STAND (copy), FORWARD (copy), RIGHT (copy), UP (copy), v4 (copy), v34 (ref), Kit (copy)
        local Position = v4.Position
        local v35 = STAND + FORWARD * 150 + RIGHT * 62 + UP * 12
        local v36 = Position:Lerp(STAND + UP * 8, 0.35) + FORWARD * 10

        if v34 then
            v36 = v34:Lerp(v36, 1 - math.exp(-6 * (p16 or 0.016)))
        end

        v34 = v36

        return Kit.look(v35, v34), 52
    end)
    ignite(B.Galaxy, "Galaxy Rod", v2, 1.12, 1)

    local v39 = Vector3.new(STAND.X, WATER_Y, STAND.Z) + FORWARD * 760
    local v40, v41
    local v42 = nil
    local v43 = nil
    local v44 = false

    p1.at(B.WayFarther - 0.3, function() -- line: 247
        -- upvalues: p1 (copy), Sets (copy), STAND (copy), RIGHT (copy), UP (copy), WATER_Y (copy), v39 (copy), v40 (ref), v41 (ref), v42 (ref), v43 (ref)
        local v45 = Vector3.new(STAND.X, WATER_Y, STAND.Z)

        local function arcPoint(p17) -- line: 249
            -- upvalues: v45 (copy), UP (copy), v39 (copy)
            return v45:Lerp(v39, p17) + UP * (p17 * 340 * (1 - p17) + 6)
        end

        v42 = v45:Lerp(v39, 0.36) + UP * 84.336 + RIGHT * 5 + UP * 4
        v43 = v45:Lerp(v39, 0.62) + UP * 86.104 + UP * 22 + RIGHT * -40
        v40 = Sets.Obstacle(p1, "Bird Flock", CFrame.lookAt(v42, v42 + RIGHT), 1.2)
        v41 = Sets.Obstacle(p1, "Plane", CFrame.lookAt(v43, v43 + RIGHT), 1.6)
    end, true)
    p1.at(B.WayFarther, function() -- line: 257
        -- upvalues: Actor (copy)
        Actor:Charge(1.6)
    end)
    p1.at(B.WayFarther + 0.18, function() -- line: 260
        -- upvalues: p1 (copy), Fx (copy), Actor (copy), FORWARD (copy), v4 (copy), t6 (ref), v39 (copy)
        local v46 = Actor:Throw(1.3)

        p1.sfx("Swoosh", 0.5, 1.1)
        task.delay(v46, function() -- line: 263
            -- upvalues: p1 (copy), Fx (copy), Actor (copy), FORWARD (copy), v4 (copy), t6 (ref), v39 (copy)
            local v47 = if Actor.Tip then Actor.Tip.WorldPosition else Actor:Eyes()

            v4.Show(true)
            v4.Line(true, 0)
            v4.Trail.Enabled = false
            Fx:PerfectFire(v4.Part, 1)
            p1.sfx("ThrowPerfect", 0.7, 1.05)
            p1.sfx("WindWoosh", 0.6, 1)
            p1.Counter:Show("Distance")
            p1.Counter:Run(0, 2416, 1.55, Enum.EasingStyle.Sine)

            local t10 = {
                {
                    Apex = 85,
                    Time = 1.55,
                    From = v47,
                    To = v39
                }
            }

            local function v48(_, p19) -- line: 273
                -- upvalues: p1 (copy), Fx (copy), FORWARD (copy), v4 (copy)
                Fx:Splash(p19, 1.9, FORWARD, 0.5235987755982988)
                Fx:PerfectFire(nil)
                v4.Trail.Enabled = false
                p1.sfx("CastImpact", 0.85, 0.85)
                p1.sfx("WaterPop", 0.6, 0.9)
                p1.Counter:Set(2416)
                p1.Counter:Pop(0.3)
            end

            t6 = {
                Index = 1,
                Legs = t10,
                Start = p1.Clock.S,
                OnLeg = v48
            }
        end)
    end)
    p1.every(function(p20, _, p22) -- line: 286
        -- upvalues: p1 (copy), B (copy), RIGHT (copy), UP (copy), v4 (copy), v40 (ref), v41 (ref), v42 (ref), v43 (ref), v44 (ref)
        if p20 - B.WayFarther < 0 or B.Dive < p20 then
            return
        end

        if v40 and v42 then
            if (v4.Position - v42).Magnitude < 40 and not v44 then
                v44 = true
                p1.sfx("WindWoosh", 0.5, 1.3)
            end

            if v44 then
                v42 += (UP * 0.5 + RIGHT * 0.6) * 72 * p22

                local v51 = v40

                v51:PivotTo(CFrame.lookAt(v42, v42 + RIGHT + UP * 0.3))
            end
        end

        if not (v41 and v43) then
            return
        end

        v43 += RIGHT * 144 * p22

        local v55 = v41

        v55:PivotTo(CFrame.lookAt(v43, v43 + RIGHT))
    end)

    local v57

    p1.at(B.WayFarther + 0.35, function() -- line: 308
        -- upvalues: p1 (copy), Fx (copy), v57 (ref)
        v57 = Fx:SpeedStreaks(function() -- line: 309
            return workspace.CurrentCamera.CFrame * CFrame.new(0, 0, -14)
        end, 45)
        p1.sfx("TravelWhoosh", 0.5, 1)
    end)
    p1.at(B.Dive - 0.05, function() -- line: 314
        -- upvalues: v57 (ref)
        if v57 then
            v57()
            v57 = nil
        end
    end)
    p1.shot(B.WayFarther, function(p23) -- line: 320
        -- upvalues: STAND (copy), FORWARD (copy), RIGHT (copy), UP (copy), v3 (copy), v4 (copy), Kit (copy)
        local Position = v4.Position
        local v59 = Kit.ease((p23 - 0.3) / 0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
        local v60 = STAND + RIGHT * -3 + UP * 3.5 + v3 * 7
        local v61 = Position + v3 * 15 + UP * 4.5 + RIGHT * 3.5
        local v62 = (STAND + FORWARD * 40 + UP * 10):Lerp(Position + FORWARD * 24, v59)
        local v63 = 66 + 18 * Kit.smooth((p23 - 0.4) / 1.2)

        return Kit.look(v60:Lerp(v61, v59), v62) * Kit.handheld(p23 * 3, 0.35), v63
    end)

    local t11 = {}

    p1.at(B.Dive - 0.1, function() -- line: 335
        -- upvalues: p1 (copy), Sets (copy), t11 (ref), t3 (copy)
        for _, v64 in ipairs(t3) do
            local v65 = Sets.Fish(p1, v64.Name, nil, v64.Size)

            if v65 then
                local t12 = t11

                table.insert(t12, {
                    Fish = v65,
                    Spec = v64
                })
            end
        end
    end, true)
    p1.at(B.Dive, function() -- line: 343
        -- upvalues: p1 (copy), D (copy), Fx (copy), UP (copy), v4 (copy), t6 (ref), v39 (copy)
        t6 = nil
        Fx:PerfectFire(nil)
        v4.Trail.Enabled = false
        v4.Show(true)
        v4.Line(true, 0)
        Fx:Submerge(true)
        D:Muffle(true)
        p1.sfx("U9Plunge", 0.6, 1)
        p1.sfx("U9BubbleRush", 0.45, 1)
        p1.bed("U9UnderwaterBed", 0.3, 0.2)
        p1.Counter:Show("Depth")
        p1.Counter:Run(0, 132, 1.55, Enum.EasingStyle.Quad)
        Fx:Bubbles(v39 - UP * 2, 30, 1.4, 1.2)
    end)

    for i = 1, 6 do
        p1.at(B.Dive + 0.25 + (i - 1) * 1.25 / 6, function() -- line: 359
            -- upvalues: p1 (copy), i (copy)
            p1.sfx("Tick", 0.35, i * 0.08 + 0.9)
        end)
    end

    p1.at(B.Dive + 0.08, function() -- line: 364
        -- upvalues: p1 (copy), t1 (copy)
        p1.sfx("BubblePop", t1[1], t1[2])
    end)
    p1.at(B.Dive + 1.55, function() -- line: 367
        -- upvalues: p1 (copy), t2 (copy)
        p1.sfx("BubblePop", t2[1], t2[2])
    end)
    p1.at(B.Dive + 1.55 - 0.1, function() -- line: 370
        -- upvalues: p1 (copy)
        p1.sfx("TravelWhoosh", 0.35, 0.6)
        p1.sfx("WaterDrop", 0.45, 0.6)
    end)
    p1.every(function(p24, p25) -- line: 374
        -- upvalues: B (copy), Fx (copy), FORWARD (copy), RIGHT (copy), UP (copy), v4 (copy), v39 (copy), t11 (ref), Kit (copy)
        local v66 = p24 - B.Dive

        if v66 < 0 or B.Catches < p24 then
            return
        end

        local v67 = 132 * Kit.ease(v66 / 1.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

        v4.Place(v39 - UP * v67)
        Fx:Depth(v67)

        for _, v68 in ipairs(t11) do
            local Spec = v68.Spec
            local v69 = Spec.Side + v66 * Spec.Speed
            local v70 = v39 - UP * Spec.Depth + RIGHT * v69 + FORWARD * Spec.Out

            v68.Fish.Swim(CFrame.lookAt(v70, v70 + RIGHT * math.sign(Spec.Speed)), p25, 1)
        end
    end)
    p1.shot(B.Dive, function(p26) -- line: 390
        -- upvalues: FORWARD (copy), RIGHT (copy), UP (copy), v3 (copy), v4 (copy), Kit (copy)
        local Position = v4.Position
        local v71 = Position + UP * (7 + 2 * Kit.smooth(p26 / 1.6)) + v3 * 9 + RIGHT * 4

        return Kit.look(v71, Position - UP * 9 + FORWARD * 2), 62
    end)

    local t14 = {}

    p1.at(B.Catches - 0.1, function() -- line: 398
        -- upvalues: p1 (copy), Sets (copy), t11 (ref), t14 (ref), t4 (copy)
        for v72, v73 in ipairs(t4) do
            t14[v72] = Sets.Fish(p1, v73.Name, v73.Mutation, v73.Size)
        end

        for _, v74 in ipairs(t11) do
            v74.Fish.Destroy()
        end

        t11 = {}
    end, true)

    local v75

    local function card(p27) -- line: 408
        -- upvalues: Ui (copy), v75 (ref)
        if v75 then
            v75(0.08)
        end

        v75 = Ui:Rarity(p27)
    end

    local v76 = v39 - UP * 132
    local every

    for i = 1, 2 do
        local v77 = t4[i]
        local v78 = B.Catches + t5[i]
        local v79 = if i == 1 then -1 else 1

        every = p1.at
        every(v78, function() -- line: 420
            -- upvalues: p1 (copy), D (copy), Fx (copy), v4 (copy), v76 (copy)
            p1.Counter:Hide(0.1)
            v4.Place(v76)
            Fx:Submerge(true)
            D:Muffle(true)
        end)
        every = p1.every
        every(function(p28, p29) -- line: 426
            -- upvalues: B (copy), FORWARD (copy), RIGHT (copy), UP (copy), v3 (copy), t14 (ref), v76 (copy), i (copy), v78 (copy), v79 (copy), Kit (copy), t5 (copy)
            local v80 = p28 - v78
            local v81 = t14[i]

            if not (v80 < 0) and v81 and not (B.Catches + t5[3] < p28) then
                if t5[2] - t5[1] < v80 then
                    local v83 = math.sin(p29 * 5 + i) * 0.2

                    v81.Pose(v81.HangFrame(v76 - UP * 0.5, v3, RIGHT * v83))
                else
                    local v84 = RIGHT * -v79

                    if v80 < 0.32 then
                        local v85 = Kit.ease(v80 / 0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                        local v86 = v76 - v84 * (v81.Length() * 2 + 10)

                        v81.MouthAt(v86:Lerp(v76, v85), v84, UP)
                    else
                        local v88 = math.sin(p29 * 11) * 0.25

                        v81.MouthAt(v76, (v84 + FORWARD * v88).Unit, UP)
                    end
                end
            end
        end)
        every = p1.at
        every(v78 + 0.32, function() -- line: 449
            -- upvalues: p1 (copy), D (copy), Fx (copy), Ui (copy), t14 (ref), v75 (ref), i (copy), v77 (copy)
            local v89 = t14[i]

            if v89 then
                local v90 = if v77.Mutation then Color3.fromRGB(255, 200, 40) else Fx:RarityColor(v77.Rarity)

                Fx:Hook(v89.Model, v90, v77.Level + (if v77.Mutation then 0.35 else 0), true, i)
                Fx:CatchText(v77.Name, v89.Model, v77.Mutation)
            end

            Fx:Sting(v77.Rarity)
            p1.sfx("FishBite", 0.8, 0.9)

            local Rarity = v77.Rarity

            if v75 then
                v75(0.08)
            end

            v75 = Ui:Rarity(Rarity)
            D:Punch(0.08, 4, 0.3)
        end)
        every = p1.shot
        every(v78, function(p30) -- line: 461
            -- upvalues: RIGHT (copy), UP (copy), v3 (copy), t14 (ref), v76 (copy), i (copy), v77 (copy), v79 (copy), Kit (copy)
            local v92 = t14[i]
            local v93, v94

            if v92 then
                v94 = v92.Length()
                v93 = v76 + v92.BodyOffset()
            else
                v94 = 10
                v93 = v76 - RIGHT * -v79 * (v94 * 0.5)
            end

            local v95 = v93 + v3 * (v94 * 1.35 + 6) + UP * (v94 * v77.Above + 1)
            local v96 = v93 - UP * (v94 * 0.12)

            return Kit.look(v95 + (v96 - v95).Unit * (v94 * 0.12 * Kit.smooth(p30 / 1)), v96), 44
        end)
    end

    local v97 = B.Catches + t5[3]
    local v98 = Vector3.new(STAND.X, WATER_Y, STAND.Z) + FORWARD * 70 + RIGHT * -18

    p1.at(v97, function() -- line: 477
        -- upvalues: p1 (copy), D (copy), Fx (copy), Ui (copy), t14 (ref), v75 (ref), v98 (copy), t4 (copy)
        Fx:Submerge(false)
        D:Muffle(false)

        for _, v99 in ipairs(D.Loops or {}) do
            if v99.Name == "U9UnderwaterBed" then
                D:FadeSound(v99, 0, 0.1, true)
            end
        end

        Fx:Breach(v98, 1.7, Fx:RarityColor("Secret"))
        Fx:Mist(v98, 1.2, 8)
        p1.sfx("WaterDrop", 0.8, 0.8)
        p1.sfx("SunkenQueenBreach", 0.35, 1.4)
        p1.sfx("CatchSecret", 0.75, 1)

        if v75 then
            v75(0.08)
        end

        v75 = Ui:Rarity("Secret")

        local v100 = t14[3]

        if v100 then
            Fx:Hook(v100.Model, Fx:RarityColor("Secret"), t4[3].Level, true, 3)
            Fx:Discovery(v100.Model)
        end
    end)
    p1.every(function(p31, p32) -- line: 497
        -- upvalues: B (copy), RIGHT (copy), UP (copy), v3 (copy), v4 (copy), t14 (ref), v97 (copy), v98 (copy), Kit (copy)
        local v101 = p31 - v97

        if v101 < 0 or B.Mutations < p31 then
            return
        end

        local v103 = v98 + UP * (-10 + 42 * Kit.ease(v101 / 1.1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))

        v4.Place(v103)

        local t16 = {
            t14[3],
            t14[2],
            t14[1]
        }

        for v104, v105 in ipairs(t16) do
            if v105 then
                local v106 = (v104 - 2) * 0.45
                local v108 = math.sin(p32 * 6 + v104) * 0.25

                v105.Pose(v105.HangFrame(v103 - UP * 0.75, v3, RIGHT * (v106 + v108 * 0.3)))
            end
        end
    end)
    p1.shot(v97, function(p33) -- line: 515
        -- upvalues: RIGHT (copy), UP (copy), v3 (copy), v98 (copy), Kit (copy)
        local v109 = v98 + RIGHT * 34 + UP * 4 + v3 * 30
        local v110 = v98 + UP * (12 + 8 * Kit.smooth(p33 / 1.2))

        return Kit.look(v109 - (v109 - v110).Unit * (3 * Kit.smooth(p33 / 1.4)), v110), 44
    end)
    p1.at(B.Mutations, function() -- line: 520
        -- upvalues: v4 (copy), t14 (ref), v75 (ref)
        if v75 then
            v75(0.1)
            v75 = nil
        end

        for _, v111 in ipairs(t14) do
            v111.Destroy()
        end

        t14 = {}
        v4.Show(false)
        v4.Line(false)
    end)
end
