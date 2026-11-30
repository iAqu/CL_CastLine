-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

game:GetService("Lighting")

local v1 = Color3.fromRGB(240, 246, 255)
local v2 = Color3.fromRGB(200, 40, 50)
local v3 = Color3.fromRGB(255, 210, 90)
local t1 = {
    ClockTime = 2.6,
    Brightness = 1.5,
    OutdoorAmbient = Color3.fromRGB(125, 135, 180)
}
local t2 = {
    Density = 0.22,
    Offset = 0.1,
    Haze = 1.2,
    Glare = 0,
    Color = Color3.fromRGB(110, 130, 180),
    Decay = Color3.fromRGB(60, 70, 110)
}
local t3 = {
    Saturation = -0.05,
    Contrast = 0.1,
    Brightness = 0.03,
    TintColor = Color3.fromRGB(205, 218, 255)
}
local t4 = {
    Saturation = 0,
    Contrast = 0,
    Brightness = 0,
    TintColor = Color3.new(1, 1, 1)
}

return function(p1) -- line: 48
    -- upvalues: v1 (copy), v2 (copy), v3 (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy)
    local D, B, Kit, Fx = p1.D, p1.B, p1.Kit, p1.Fx
    local Poses, Set, Crew = p1.Poses, p1.Set, p1.Crew
    local Night = B.Night
    local Places = Set.Places
    local OFF_W1 = Places.OFF_W1
    local v4 = Places.SHIP + OFF_W1

    local function deck(p2, p3) -- line: 54
        -- upvalues: Places (copy), v4 (copy)
        return (v4 * CFrame.new(p2, Places.SHIP_MAIN, p3)).Position
    end

    local function L(p4, p5, p6) -- line: 57
        -- upvalues: Places (copy), v4 (copy)
        local Position = (v4 * CFrame.new(p4, Places.SHIP_MAIN, p6)).Position

        return (Vector3.new(Position.X, Position.Y + p5, Position.Z))
    end

    local function at(p7, p8, p9) -- line: 61
        -- upvalues: p1 (copy), Night (copy)
        p1.At(Night + p7, p8, p9)
    end

    local function shot(p10, p11) -- line: 64
        -- upvalues: p1 (copy), Night (copy)
        p1.Shot(Night + p10, p11)
    end

    local Captain, Chef = p1.Cast.Captain, p1.Cast.Chef
    local t5 = {
        JoJo = p1.Cast.JoJo,
        kkahtie = p1.Cast.kkahtie,
        mitex = p1.Cast.mitex
    }
    local mitex = t5.mitex
    local t6 = {
        mitex = {
            (v4 * CFrame.new(-5.8, Places.SHIP_MAIN, 2.8)).Position,
            (v4 * CFrame.new(0, Places.SHIP_MAIN, 2.8)).Position
        },
        JoJo = {
            (v4 * CFrame.new(5.4, Places.SHIP_MAIN, -2.5)).Position,
            (v4 * CFrame.new(0, Places.SHIP_MAIN, -2.5)).Position
        },
        kkahtie = {
            (v4 * CFrame.new(-5.4, Places.SHIP_MAIN, -12.5)).Position,
            (v4 * CFrame.new(0, Places.SHIP_MAIN, -12.5)).Position
        },
        Chef = {
            (v4 * CFrame.new(3.6, Places.SHIP_MAIN, -14)).Position,
            (v4 * CFrame.new(0, Places.SHIP_MAIN, -14)).Position
        },
        Captain = {
            (v4 * CFrame.new(1, Places.SHIP_MAIN, -5.5)).Position,
            (v4 * CFrame.new(4, Places.SHIP_MAIN, -5.5)).Position
        }
    }
    local v6 = t6.Captain[1]
    local Position = (v4 * CFrame.new(8.4, Places.SHIP_MAIN, -8)).Position
    local Position2 = (v4 * CFrame.new(20, Places.SHIP_MAIN, -8)).Position
    local v7 = p1.W or (v4 * CFrame.new(19, 7, -8)).Position.Y
    local Position3 = (v4 * CFrame.new(19, Places.SHIP_MAIN, -8)).Position
    local X3 = Vector3.new(Position3.X, Position3.Y + 0, Position3.Z).X
    local X = (v4 * CFrame.new(19, Places.SHIP_MAIN, -8)).Position
    local X2 = X.X
    local v9 = X.Y + 0
    local Z = X.Z
    local v10 = Vector3.new(X3, v7, Vector3.new(X2, v9, Z).Z)

    X3 = (v4 * CFrame.new(11.3, Places.SHIP_MAIN, -8)).Position

    local v11 = Vector3.new(X3.X, X3.Y + 3.3, X3.Z)
    local v12 = Kit.flat(t6.mitex[2] - t6.mitex[1])
    local t7 = {}
    local X4 = Set.Cove and Set.Cove:FindFirstChild("SunkenDutchman", true)

    if X4 then
        for _, descendant in ipairs(X4:GetDescendants()) do
            if descendant:IsA("PointLight") then
                table.insert(t7, {
                    Light = descendant,
                    Brightness = descendant.Brightness,
                    Range = descendant.Range
                })
            end
        end
    end

    local function warmLanterns(p12) -- line: 100
        -- upvalues: t7 (copy)
        for _, v13 in ipairs(t7) do
            if v13.Light.Parent then
                local Light = v13.Light

                if p12 then
                    Light.Brightness = 1.6
                else
                    Light.Brightness = v13.Brightness
                end

                local Light2 = v13.Light

                if p12 then
                    Light2.Range = 16
                else
                    Light2.Range = v13.Range
                end
            end
        end
    end

    local v14 = Fx.Part(D.Folder, {
        Name = "Snowfall",
        Size = Vector3.new(60, 1, 60),
        Transparency = 1,
        CFrame = v4 * CFrame.new(0, 45, -3)
    })
    local v15 = Fx.Stream(D, v14, {
        LightEmission = 0.35,
        LightInfluence = 0.6,
        Acceleration = Vector3.new(0.5, -0.4, 0.3),
        Rate = 140,
        Texture = Fx.TEX.Soft,
        Color = ColorSequence.new(v1),
        EmissionDirection = Enum.NormalId.Bottom,
        SpreadAngle = Vector2.new(18, 18),
        Lifetime = NumberRange.new(7, 9),
        Speed = NumberRange.new(3.5, 5),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-40, 40),
        Size = NumberSequence.new(0.22),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.1, 0.1),
            NumberSequenceKeypoint.new(0.85, 0.1),
            NumberSequenceKeypoint.new(1, 1)
        })
    })

    v15.Enabled = false
    v14.Parent = nil

    local v16 = Fx.Part(D.Folder, {
        Name = "Snowflake",
        Size = Vector3.new(0.2, 0.2, 0.2),
        Transparency = 0.1,
        Shape = Enum.PartType.Ball,
        Color = v1,
        Material = Enum.Material.Neon
    })

    v16.Parent = nil

    local Model = Instance.new("Model")

    Model.Name = "Present"

    local v17 = Fx.Part(Model, {
        Name = "Box",
        Size = Vector3.new(1.6, 1.3, 1.6),
        Color = v2
    })
    local t9 = {
        Fx.Part(Model, {
            Name = "RibbonX",
            Size = Vector3.new(1.65, 1.35, 0.3),
            Color = v3
        }),
        Fx.Part(Model, {
            Name = "RibbonZ",
            Size = Vector3.new(0.3, 1.35, 1.65),
            Color = v3
        })
    }
    local v18 = Fx.Part(Model, {
        Name = "Frost",
        Size = Vector3.new(1.62, 0.1, 1.62),
        Color = v1,
        Material = Enum.Material.Snow
    })
    local t10 = {
        Fx.Part(Model, {
            Name = "BowL",
            Size = Vector3.new(0.45, 0.45, 0.45),
            Shape = Enum.PartType.Ball,
            Color = v3
        }),
        Fx.Part(Model, {
            Name = "BowR",
            Size = Vector3.new(0.45, 0.45, 0.45),
            Shape = Enum.PartType.Ball,
            Color = v3
        })
    }

    Model.PrimaryPart = v17

    local function placePresent(p13) -- line: 148
        -- upvalues: v17 (copy), t9 (copy), v18 (copy), t10 (copy)
        v17.CFrame = p13

        for _, v19 in ipairs(t9) do
            v19.CFrame = p13
        end

        v18.CFrame = p13 * CFrame.new(0, 0.66, 0)
        t10[1].CFrame = p13 * CFrame.new(-0.22, 0.8, 0)
        t10[2].CFrame = p13 * CFrame.new(0.22, 0.8, 0)
    end

    Model.Parent = nil

    local Part = Fx.Part
    local Folder = D.Folder
    local t11 = {
        Name = "PresentGlow",
        Size = Vector3.new(0.2, 0.2, 0.2),
        Transparency = 1
    }
    local new = CFrame.new
    local Position4 = (v4 * CFrame.new(12.6, Places.SHIP_MAIN, -11)).Position
    local Every = Position4.X

    t11.CFrame = new((Vector3.new(Every, Position4.Y + 4.4, Position4.Z)))

    local v21 = Part(Folder, t11)

    Folder = Instance.new("PointLight")
    Folder.Color = Color3.fromRGB(255, 225, 180)
    Folder.Brightness = 1.2
    Folder.Range = 8
    Folder.Parent = v21
    v21.Parent = nil

    local t12 = {}

    local function bell(p14, p15) -- line: 168
        -- upvalues: p1 (copy), t12 (copy)
        local v22 = p1.Sfx("U16SleighBells", p14, p15)

        if v22 then
            table.insert(t12, v22)
        end
    end

    local function hushBells(p16) -- line: 174
        -- upvalues: Fx (copy), t12 (copy)
        for _, v23 in ipairs(t12) do
            if v23.Parent then
                Fx.Tween(v23, p16, {
                    Volume = 0
                })
            end
        end

        table.clear(t12)
    end

    local t13 = {
        On = false,
        DipAt = nil
    }

    local function setLine(p17, p18) -- line: 185
        -- upvalues: p1 (copy), t13 (copy)
        local HeroEntry = p1.HeroEntry

        HeroEntry = HeroEntry and HeroEntry.Tip and HeroEntry:Bobber()
        t13.On = p17
        t13.DipAt = nil

        if not HeroEntry then
            return
        end

        HeroEntry.Show(p17 and (p18 or 0) > 0)
        HeroEntry.Line(p17, p18)
    end

    local function presentAt(p19) -- line: 196
        -- upvalues: Kit (copy), Position (copy), Position2 (copy), v10 (copy), v11 (copy)
        if p19 < 5.6 then
            local v24 = Kit.ease((p19 - 4.75) / 0.8499999999999996, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            local v25 = v10 - Vector3.new(0, 0.6, 0)
            local v26 = Kit.bezier(v25, v25:Lerp(v11, 0.5) + Vector3.new(0, 5, 0), v11, v24)

            return CFrame.new(v26) * CFrame.Angles((1 - v24) * 1.2, (1 - v24) * 4, (1 - v24) * 0.6)
        end

        local v27 = p19 - 5.6
        local v31 = math.exp(-v27 * 1.3) * 0.35 * math.sin(v27 * 5.2)
        local v32 = p19 - 6.6
        local v33 = if not (v32 > 0 and v32 < 0.55) then 0 else math.sin(v32 * 46) * 0.22 * (1 - v32 / 0.55)
        local v35 = if not (v32 > 0 and v32 < 0.55) then 0 else math.sin(v32 / 0.55 * 3.141592653589793) * 0.12
        local v37 = Kit.flat(Position2 - Position):Cross((Vector3.new(0, 1, 0)))

        return CFrame.new(v11 + v37 * v31 + Vector3.new(0, 1, 0) * v35) * CFrame.Angles(v33 * 0.4, v27 * 0.35 + 0.5, v31 * 0.5 + v33)
    end

    p1.Every(function(p20) -- line: 212
        -- upvalues: p1 (copy), Kit (copy), Night (copy), mitex (copy), v10 (copy), v16 (copy), Model (copy), placePresent (copy), t13 (copy), presentAt (copy)
        local v38 = p20 - Night

        if v16.Parent and mitex then
            local v40 = math.clamp((v38 - 2) / 1, 0, 1)
            local v41 = mitex:HeadTop()
            local v46 = Vector3.new(math.sin(v38 * 4) * 0.35, 0, math.cos(v38 * 3) * 0.2) * (1 - v40)

            v16.CFrame = CFrame.new(v41 + Vector3.new(0, 1, 0) * (0.08 + 2.2 * (1 - Kit.ease(v40, Enum.EasingStyle.Sine, Enum.EasingDirection.Out))) + v46)
        end

        local HeroEntry = p1.HeroEntry
        local v47 = HeroEntry and HeroEntry.BobberRig

        if Model.Parent then
            local v48 = presentAt(v38)

            placePresent(v48)

            if v47 and t13.On then
                v47.Place((v48 * CFrame.new(0, 0.95, 0)).Position)
            end
        elseif v47 and t13.On then
            local v49 = 0

            if t13.DipAt and t13.DipAt < p20 then
                local v50 = p20 - t13.DipAt

                v49 = math.exp(-v50 * 2.5) * -0.45 * math.abs((math.sin(v50 * 13)))
            end

            v47.Place(v10 + Vector3.new(0, 1, 0) * (math.sin(p20 * 3) * 0.08 + 0.15 + v49))
        end
    end)

    local function sleep(p21, p22, p23) -- line: 238
        -- upvalues: Poses (copy)
        if p21 then
            p21:StopClips(0)
            p21:Rest(0)
            p21:Rod(nil)
            p21:Stand(p22[1], p22[2])
            p21:Set(p23 or Poses.SitSleep)
            p21:Look(nil)

            local BobberRig = p21.BobberRig

            if BobberRig then
                BobberRig.Show(false)
                BobberRig.Line(false)
            end
        end
    end

    p1.Dip(Night + 0, 0.35, 0.6)

    local v20 = function() -- line: 256
        -- upvalues: p1 (copy), D (copy), Poses (copy), Set (copy), Crew (copy), Captain (copy), Chef (copy), t5 (copy), t6 (copy), Position (copy), Position2 (copy), v10 (copy), t7 (copy), v14 (copy), v15 (copy), v16 (copy), Model (copy), v21 (copy), t12 (copy), t13 (copy), sleep (copy), t1 (copy), t2 (copy), t3 (copy)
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
                Intensity = 0.8,
                Size = 24,
                Threshold = 1.4
            }
        }, 0.01)
        p1.Grade(t3, 0.01)

        for _, v56 in ipairs(t7) do
            if v56.Light.Parent then
                v56.Light.Brightness = 1.6
                v56.Light.Range = 16
            end
        end

        local v57 = p1.Props and p1.Props.Pan

        if v57 then
            v57.Hold(nil)
            v57.Hidden = true
        end

        for _, v58 in ipairs({
                Crew.Fish("Cranberry Bog Bass", true),
                Crew.Fish("Golden Gobbler", true),
                Crew.Fish("Harvest Moon Leviathan"),
                Crew.Fish("Maple Leaf Flounder", true)
            }) do
            Crew.Park(v58)
        end

        for _, v59 in ipairs({
                Set.Egg,
                Set.Apple,
                Set.Token
            }) do
            p1.Park(v59)
        end

        local Folder = D.Folder
        local v60 = D.Gui and D.Gui:FindFirstChild("TokenGrid")

        if v60 then
            v60:Destroy()
        end

        for v61, v62 in pairs(t5) do
            sleep(v62, t6[v61])
            Crew.Wear(v62, v61 == "mitex" and 0.35 or 1)
        end

        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            HeroEntry:StopClips(0)
            HeroEntry:Rest(0)

            if HeroEntry.RodModel then
                HeroEntry.RodModel.Parent = HeroEntry.Model
            end

            HeroEntry:Stand(Position, Position2)
            HeroEntry:Set(Poses.Standing)
            HeroEntry:Clip("Rod Idle", 0, 1, true, Enum.AnimationPriority.Idle)
            HeroEntry:Look(v10)
            Crew.Wear(HeroEntry)
        end

        local HeroEntry2 = p1.HeroEntry

        HeroEntry2 = HeroEntry2 and HeroEntry2.Tip and HeroEntry2:Bobber()
        t13.On = true
        t13.DipAt = nil

        if HeroEntry2 then
            HeroEntry2.Show(true)
            HeroEntry2.Line(true, 1.5)
        end

        sleep(Chef, t6.Chef)
        sleep(Captain, t6.Captain)

        if p1.CapHat then
            p1.CapHat(false)
        end

        v16.Parent = nil
        Model.Parent = nil
        v21.Parent = nil
        v14.Parent = Folder
        v15.Enabled = false
        v15:Clear()
        table.clear(t12)
    end

    p1.At(Night + 0, v20, true)

    v20 = function() -- line: 311
        -- upvalues: p1 (copy)
        p1.Unbed("U16Sizzle", 0.3)
        p1.Unbed("HollowBrewBubbles", 0.3)
        p1.Unbed("U15PierSwell", 0.3)
        p1.MusicTail(0.8)
        p1.Bed("U15PierSwell", 0.16, 0.6)
        p1.Sfx("WindWoosh", 0.15, 0.6)
    end

    p1.At(Night + 0, v20, nil)

    v20 = function(p24) -- line: 319
        -- upvalues: Kit (copy), Places (copy), v4 (copy)
        local v63 = Kit.glide(p24, 2)
        local Position = (v4 * CFrame.new(0.6, Places.SHIP_MAIN, 13.5)).Position
        local v65 = Vector3.new(Position.X, Position.Y + 13.5, Position.Z)
        local Position2 = (v4 * CFrame.new(0.4, Places.SHIP_MAIN, 12.4)).Position
        local v67 = v65:Lerp(Vector3.new(Position2.X, Position2.Y + 12, Position2.Z), v63)
        local look = Kit.look
        local Position3 = (v4 * CFrame.new(0, Places.SHIP_MAIN, -5)).Position

        return look(v67, (Vector3.new(Position3.X, Position3.Y + 1, Position3.Z))), 52 - 3 * v63
    end

    p1.Shot(Night + 0, v20)

    v20 = function() -- line: 326
        -- upvalues: D (copy), v16 (copy)
        v16.Parent = D.Folder
    end

    p1.At(Night + 2, v20, true)

    v20 = function() -- line: 329
        -- upvalues: p1 (copy), D (copy), Fx (copy), mitex (copy), v1 (copy)
        p1.Sfx("U16Pop", 0.12, 1.7)

        if mitex then
            Fx.Sparkle(D, mitex:HeadTop() + Vector3.new(0, 0.1, 0), v1, 4, 0.25)
        end
    end

    p1.At(Night + 3, v20, nil)

    v20 = function() -- line: 335
        -- upvalues: Poses (copy), mitex (copy)
        if mitex then
            mitex:Key(Poses.Sit, 0.5, {
                Zeta = 0.8
            })
        end
    end

    p1.At(Night + 3.2, v20, nil)

    v20 = function(p25) -- line: 340
        -- upvalues: Kit (copy), mitex (copy), t6 (copy), v12 (copy)
        local v69 = if mitex then mitex:HeadTop() else t6.mitex[1] + Vector3.new(0, 3, 0)
        local v70 = v12:Cross((Vector3.new(0, 1, 0)))
        local v71 = v69 + v12 * (3.4 - 0.2 * Kit.smooth(p25 / 1.6)) + v70 * 0.5 - Vector3.new(0, 0.5, 0)

        return Kit.look(v71, v69 - Vector3.new(0, 0.5, 0)), 34
    end

    p1.Shot(Night + 2, v20)

    v20 = function() -- line: 348
        -- upvalues: Poses (copy), mitex (copy), v15 (copy), v16 (copy)
        v16.Parent = nil

        if mitex then
            mitex:Set(Poses.SitSleep)
        end

        v15.Enabled = true
    end

    p1.At(Night + 3.6, v20, true)

    v20 = function() -- line: 355
        -- upvalues: p1 (copy)
        p1.Sfx("WindWoosh", 0.25, 0.8)
    end

    p1.At(Night + 3.6, v20, nil)

    v20 = function() -- line: 358
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), v10 (copy), t13 (copy)
        t13.DipAt = p1.Clock.T
        Fx.Ripple(D, v10, 2, 1, nil, 3, 0.12)
        p1.Sfx("WaterDrop", 0.5, 1)
        p1.Sfx("Reel", 0.35, 1.1)

        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            HeroEntry:Key(Poses.HoldLine, 0.15, {
                Zeta = 0.5
            })
        end
    end

    p1.At(Night + 4.3, v20, nil)

    v20 = function() -- line: 369
        -- upvalues: p1 (copy), D (copy), Kit (copy), v10 (copy), v11 (copy), Model (copy), placePresent (copy), v21 (copy), t13 (copy)
        Model.Parent = D.Folder
        v21.Parent = D.Folder

        local v72 = Kit.ease(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local v73 = v10 - Vector3.new(0, 0.6, 0)
        local v74 = Kit.bezier(v73, v73:Lerp(v11, 0.5) + Vector3.new(0, 5, 0), v11, v72)

        placePresent(CFrame.new(v74) * CFrame.Angles((1 - v72) * 1.2, (1 - v72) * 4, (1 - v72) * 0.6))

        local HeroEntry = p1.HeroEntry

        HeroEntry = HeroEntry and HeroEntry.Tip and HeroEntry:Bobber()
        t13.On = true
        t13.DipAt = nil

        if HeroEntry then
            HeroEntry.Show(false)
            HeroEntry.Line(true, 0)
        end
    end

    p1.At(Night + 4.75, v20, true)

    v20 = function() -- line: 375
        -- upvalues: p1 (copy), D (copy), Fx (copy), Poses (copy), v10 (copy), v17 (copy), v1 (copy)
        Fx.Splash(D, v10, 0.9, v1)
        p1.Sfx("SeaSplash", 0.45, 1.25)
        p1.Sfx("WindWoosh", 0.3, 1.3)

        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            HeroEntry:Key(Poses.Recoil, 0.2, {
                Zeta = 0.5
            })
            HeroEntry:Look(v17)
        end
    end

    p1.At(Night + 4.75, v20, nil)

    v20 = function(p26) -- line: 385
        -- upvalues: p1 (copy), Kit (copy), Places (copy), v4 (copy), Position (copy), v10 (copy), Model (copy), v17 (copy)
        local v75 = Kit.smooth(p26 / 1.9999999999999996)
        local Position2 = (v4 * CFrame.new(16, Places.SHIP_MAIN, -25)).Position
        local v77 = Vector3.new(Position2.X, Position2.Y + 3, Position2.Z)
        local Position3 = (v4 * CFrame.new(15.6, Places.SHIP_MAIN, -24)).Position
        local v79 = v77:Lerp(Vector3.new(Position3.X, Position3.Y + 3.6, Position3.Z), v75)
        local v80 = if p1.HeroEntry then p1.HeroEntry:Eyes() else Position + Vector3.new(0, 4.5, 0)
        local v81 = if not (3.6 + p26 >= 4.75 and Model.Parent) then v10 else v17.Position

        return Kit.look(v79, v80:Lerp(v81, 0.5)), 48
    end

    p1.Shot(Night + 3.6, v20)

    v20 = function() -- line: 395
        -- upvalues: p1 (copy), D (copy), Fx (copy), v11 (copy), v1 (copy)
        Fx.Sparkle(D, v11 + Vector3.new(0, 0.4, 0), v1, 8, 0.5)
        p1.Sfx("U16Pop", 0.25, 0.8)
    end

    p1.At(Night + 5.6, v20, nil)

    v20 = function() -- line: 399
        -- upvalues: p1 (copy), Poses (copy), v17 (copy)
        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            HeroEntry:Key(Poses.HoldLine, 0.35, {
                Zeta = 0.6
            })
            HeroEntry:Look(v17)
        end
    end

    p1.At(Night + 5.85, v20, nil)

    v20 = function() -- line: 406
        -- upvalues: p1 (copy)
        p1.Sfx("U16Pop", 0.15, 1.5)
    end

    p1.At(Night + 6.6, v20, nil)

    v20 = function() -- line: 409
        -- upvalues: p1 (copy), D (copy), Fx (copy), v11 (copy), t12 (copy), v3 (copy)
        local v82 = p1.Sfx("U16SleighBells", 0.3, 1)

        if v82 then
            table.insert(t12, v82)
        end

        Fx.Sparkle(D, v11 + Vector3.new(0, 0.9, 0), v3, 5, 0.35)
    end

    p1.At(Night + 6.65, v20, nil)

    v20 = function() -- line: 413
        -- upvalues: p1 (copy), Poses (copy)
        local HeroEntry = p1.HeroEntry

        if HeroEntry then
            HeroEntry:Key(Poses.Recoil, 0.18, {
                Zeta = 0.5
            })
        end
    end

    p1.At(Night + 6.9, v20, nil)

    v20 = function(p27) -- line: 419
        -- upvalues: p1 (copy), Kit (copy), Places (copy), v4 (copy), Position (copy), v11 (copy)
        local v83 = Kit.smooth(p27 / 2)
        local v84 = if p1.HeroEntry then p1.HeroEntry:Eyes() else Position + Vector3.new(0, 4.5, 0)
        local look = Kit.look
        local Position2 = (v4 * CFrame.new(14.5, Places.SHIP_MAIN, -15.5)).Position
        local v86 = Vector3.new(Position2.X, Position2.Y + 3.8, Position2.Z)
        local Position3 = (v4 * CFrame.new(14.2, Places.SHIP_MAIN, -14.8)).Position

        return look(v86:Lerp(Vector3.new(Position3.X, Position3.Y + 3.7, Position3.Z), v83), v11:Lerp(v84, 0.45)), 40 - 3 * v83
    end

    p1.Shot(Night + 5.6, v20)

    v20 = function() -- line: 427
        -- upvalues: p1 (copy), Poses (copy), Captain (copy), t6 (copy), v6 (copy), v17 (copy)
        if Captain then
            Captain:Stand(v6, t6.Captain[2])
            Captain:Key(Poses.Standing, 0.5, {
                Zeta = 0.7
            })
            Captain:Look(v17)
        end

        p1.Sfx("U9BootThud", 0.3, 1.1)
    end

    p1.At(Night + 7.1, v20, nil)
    p1.Line(Night + 7.75, "U16VoCaptain04")

    v20 = function() -- line: 436
        -- upvalues: hushBells (copy)
        hushBells(0.5)
    end

    p1.At(Night + 7.75, v20, nil)

    v20 = function() -- line: 439
        -- upvalues: Places (copy), v4 (copy), Captain (copy)
        if not Captain then
            return
        end

        local Position = (v4 * CFrame.new(6, Places.SHIP_MAIN, -2)).Position

        Captain:Look((Vector3.new(Position.X, Position.Y + 3.6, Position.Z)))
    end

    p1.At(Night + 8.6, v20, nil)

    v20 = function(p28) -- line: 444
        -- upvalues: Kit (copy), Places (copy), v4 (copy), Captain (copy), v6 (copy)
        local v89 = if Captain then Captain:Eyes() else v6 + Vector3.new(0, 4.6, 0)
        local v90 = Kit.smooth(p28 / 2)
        local look = Kit.look
        local Position = (v4 * CFrame.new(6, Places.SHIP_MAIN, -10)).Position
        local v92 = Vector3.new(Position.X, Position.Y + 3.8, Position.Z)
        local Position2 = (v4 * CFrame.new(5.6, Places.SHIP_MAIN, -9.6)).Position

        return look(v92:Lerp(Vector3.new(Position2.X, Position2.Y + 3.8, Position2.Z), v90), v89 - Vector3.new(0, 0.4, 0)), 38
    end

    p1.Shot(Night + 7.6, v20)

    v20 = function() -- line: 452
        -- upvalues: p1 (copy)
        p1.Sfx("WindWoosh", 0.2, 0.7)
    end

    p1.At(Night + 9.6, v20, nil)

    v20 = function() -- line: 455
        -- upvalues: p1 (copy)
        p1.TimeCard("NEXT WEEK...", 0, 1)
    end

    p1.At(Night + 9.75, v20, nil)

    v20 = function(p29) -- line: 458
        -- upvalues: Kit (copy), Places (copy), v4 (copy)
        local v94 = Kit.glide(p29, 1.3000000000000007)
        local look = Kit.look
        local Position = (v4 * CFrame.new(14, Places.SHIP_MAIN, 3)).Position
        local v96 = Vector3.new(Position.X, Position.Y + 5, Position.Z)
        local Position2 = (v4 * CFrame.new(19, Places.SHIP_MAIN, 7)).Position
        local v98 = v96:Lerp(Vector3.new(Position2.X, Position2.Y + 13, Position2.Z), v94)
        local Position3 = (v4 * CFrame.new(6, Places.SHIP_MAIN, -6)).Position

        return look(v98, (Vector3.new(Position3.X, Position3.Y + 2, Position3.Z))), 50
    end

    p1.Shot(Night + 9.6, v20)

    v20 = function() -- line: 463
        -- upvalues: p1 (copy), D (copy), hushBells (copy)
        D:Fade(0, 0.3, Color3.new(0, 0, 0))
        p1.Tail("U15PierSwell", 1)
        hushBells(0.4)
    end

    p1.At(Night + 10.9, v20, nil)

    v20 = function() -- line: 468
        -- upvalues: p1 (copy), D (copy), t7 (copy), v14 (copy), v15 (copy), v16 (copy), Model (copy), v21 (copy), t13 (copy), t4 (copy)
        D:Atmosphere(nil)
        D:Light(nil)
        D:Sky(nil)
        p1.Grade(t4, 0.01)

        for _, v100 in ipairs(t7) do
            if v100.Light.Parent then
                v100.Light.Brightness = v100.Brightness
                v100.Light.Range = v100.Range
            end
        end

        v15.Enabled = false
        v14.Parent = nil
        Model.Parent = nil
        v21.Parent = nil
        v16.Parent = nil

        local HeroEntry = p1.HeroEntry

        HeroEntry = HeroEntry and HeroEntry.Tip and HeroEntry:Bobber()
        t13.On = false
        t13.DipAt = nil

        if HeroEntry then
            HeroEntry.Show(false)
            HeroEntry.Line(false, nil)
        end
    end

    p1.At(Night + 11.25, v20, nil)

    v20 = function() -- line: 481
        -- upvalues: p1 (copy)
        return p1.Home, nil
    end

    p1.Shot(Night + 11.25, v20)

    v20 = function() -- line: 484
        -- upvalues: D (copy)
        D:Fade(1, 0.7)
    end

    p1.At(Night + 11.3, v20, nil)
end
