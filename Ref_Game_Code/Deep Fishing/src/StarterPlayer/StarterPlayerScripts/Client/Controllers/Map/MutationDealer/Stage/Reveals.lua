-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local TweenService = game:GetService("TweenService")
local Sequence = require(game:GetService("ReplicatedStorage").Shared.Modules.VFX.Procedural).Sequence
local v1 = Color3.new(1, 1, 1)
local v2 = Color3.fromRGB(235, 250, 255)
local v3 = Color3.fromRGB(40, 50, 72)
local v4 = Color3.fromRGB(18, 14, 42)
local v5 = Color3.fromRGB(58, 8, 14)
local v6 = Color3.fromRGB(38, 70, 24)
local t1 = {
    Color3.fromRGB(178, 122, 255),
    Color3.fromRGB(110, 150, 255),
    Color3.fromRGB(110, 226, 255),
    Color3.fromRGB(190, 255, 236),
    Color3.fromRGB(255, 250, 210),
    Color3.fromRGB(255, 214, 236)
}

return function(p1) -- line: 34
    -- upvalues: Debris (copy), TweenService (copy), Sequence (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), t1 (copy)
    local burstEmitter, ghostPart, fxPart, bolt = p1.burstEmitter, p1.ghostPart, p1.fxPart, p1.bolt
    local flashAway, smooth, quadOut, FX = p1.flashAway, p1.smooth, p1.quadOut, p1.FX

    local function rolled(p2, p3) -- line: 44
        return p2 + math.random() * (p3 - p2)
    end

    local function tween(p4, p5, p6, p7, p8) -- line: 48
        -- upvalues: TweenService (copy)
        local tween = TweenService:Create(p4, TweenInfo.new(p5, p7 or Enum.EasingStyle.Quad, p8 or Enum.EasingDirection.Out), p6)

        tween:Play()

        return tween
    end

    local function waterRing(p9, p10, p11, p12, p13, p14, p15) -- line: 55
        -- upvalues: burstEmitter (copy), ghostPart (copy), FX (copy), Debris (copy), Sequence (copy)
        local v8 = ghostPart("Ring", Vector3.new(p10.X, p9.WaterY + 0.12, p10.Z), p9.Folder)
        local Attachment = Instance.new("Attachment")

        Attachment.Parent = v8

        local v9 = burstEmitter(Attachment, {
            Texture = FX.Ring,
            Color = p14,
            Lifetime = NumberRange.new(p13),
            Speed = NumberRange.new(0.25),
            SpreadAngle = Vector2.new(0, 0),
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Rotation = NumberRange.new(0, 360),
            Size = NumberSequence.new(p11, p12),
            Transparency = Sequence({
                {
                    0,
                    p15 or 0.25
                },
                { 0.6, 0.55 },
                { 1, 1 }
            })
        })

        v9:Emit(1)
        Debris:AddItem(v8, p13 + 0.3)

        return v9
    end

    local function throwProps(p16, p17, p18, p19) -- line: 78
        -- upvalues: waterRing (copy)
        local WaterY = p16.WaterY

        p16.Loop(function(p20) -- line: 80
            -- upvalues: p16 (copy), p17 (copy), p18 (copy), p19 (copy), WaterY (copy), waterRing (copy)
            local v10 = false

            for _, v11 in ipairs(p17) do
                local Part = v11.Part

                if Part.Parent then
                    if v11.Life <= p20 then
                        Part:Destroy()
                    else
                        if v11.ReturnAt and v11.ReturnAt <= p20 and v11.Rest then
                            local v12 = if v11.ReturnTo then v11.ReturnTo() else p18
                            local v14 = math.min((p20 - v11.ReturnAt) / 0.22, 1)
                            local RestPosition = v11.Rest.Position

                            Part.CFrame = CFrame.new(RestPosition:Lerp(v12, v14 * v14) + Vector3.new(0, math.sin(v14 * 3.141592653589793) * 1.1, 0)) * CFrame.Angles(v11.Spin.X * p20, v11.Spin.Y * p20, v11.Spin.Z * p20)
                            Part.Transparency = 0

                            if v14 >= 1 then
                                if v11.OnReturn then
                                    v11.OnReturn(v11)
                                end

                                Part:Destroy()
                            end
                        else
                            local v20 = (v11.Origin or p18) + v11.Velocity * p20 - Vector3.new(0, 0.5 * p19 * p20 * p20, 0)

                            if v20.Y <= WaterY + v11.Radius then
                                if not v11.Rest then
                                    v11.Rest = CFrame.new(v20.X, WaterY + v11.Radius * (v11.RestLift or 0.3), v20.Z) * (v11.Flat or CFrame.Angles(0, math.random() * 3.141592653589793, 0))
                                    waterRing(p16, v20, 0.4, 1.6 + v11.Radius * 3, 0.42, p16.Glow, 0.4)

                                    if v11.OnRest then
                                        v11.OnRest(v11)
                                    end
                                end

                                v11.RestAt = v11.RestAt or p20

                                if v11.Sink then
                                    Part.CFrame = v11.Rest - Vector3.new(0, (p20 - v11.RestAt) * 2.5, 0)
                                else
                                    Part.CFrame = v11.Rest
                                end
                            else
                                Part.CFrame = CFrame.new(v20) * CFrame.Angles(v11.Spin.X * p20, v11.Spin.Y * p20, v11.Spin.Z * p20)
                            end

                            if not v11.ReturnAt then
                                Part.Transparency = math.max((p20 / v11.Life - 0.7) * 3.4, 0)
                            end
                        end

                        v10 = true
                    end
                end
            end

            return v10
        end)
    end

    local function wipe(p21, p22) -- line: 139
        -- upvalues: burstEmitter (copy), ghostPart (copy), smooth (copy), FX (copy), Debris (copy), TweenService (copy), Sequence (copy), v1 (copy)
        local Stage, Fish = p21.Stage, p21.Fish

        if Fish and Fish.Parent then
            local v24 = p22.Direction or "Nose"
            local v25 = v24 == "Nose" or v24 == "Tail"
            local v26 = p22.Duration or 0.35
            local v27 = p22.Color or p21.Glow
            local Pivot = Fish:GetPivot()
            local LookVector, RightVector = Pivot.LookVector, Pivot.RightVector
            local v28 = if v25 then p21.Length * 0.55 else p21.Height * 0.62
            local v29, v30, v31

            if v24 == "Nose" then
                v29 = Pivot.Position - LookVector * v28
                v30 = v29
                v31 = Pivot.Position + LookVector * v28
            elseif v24 == "Tail" then
                v29 = Pivot.Position + LookVector * v28
                v30 = v29
                v31 = Pivot.Position - LookVector * v28
            elseif v24 == "Down" then
                v29 = Pivot.Position + Vector3.new(0, v28, 0)
                v30 = v29
                v31 = Pivot.Position - Vector3.new(0, v28, 0)
            else
                v29 = Pivot.Position - Vector3.new(0, v28, 0)
                v30 = v29
                v31 = Pivot.Position + Vector3.new(0, v28, 0)
            end

            local v32 = ghostPart("Wipe", v29, p21.Folder)
            local Attachment = Instance.new("Attachment")

            Attachment.Parent = v32

            local Attachment2 = Instance.new("Attachment")

            Attachment2.Parent = v32

            local v33 = if v25 then Vector3.new(0, p21.Height * 0.7, 0) else RightVector * (p21.Length * 0.62)
            local Beam = Instance.new("Beam")

            Beam.Attachment0 = Attachment
            Beam.Attachment1 = Attachment2
            Beam.Texture = FX.BeamCore
            Beam.TextureMode = Enum.TextureMode.Wrap
            Beam.TextureLength = 3
            Beam.TextureSpeed = 3
            Beam.FaceCamera = true
            Beam.LightEmission = 1
            Beam.LightInfluence = 0
            Beam.Brightness = 2.2
            Beam.Color = ColorSequence.new(v27)
            Beam.Width0 = (p22.Thickness or 0.36) * math.sqrt(p21.S)
            Beam.Width1 = Beam.Width0
            Beam.Transparency = Sequence({
                { 0, 0.05 },
                { 0.5, 0.15 },
                { 1, 0.6 }
            })
            Beam.Parent = v32

            local Attachment3 = Instance.new("Attachment")

            Attachment3.Parent = v32

            local v36 = burstEmitter(Attachment3, {
                Texture = FX.Speck,
                Color = p22.SparkColor or v27,
                Lifetime = NumberRange.new(0.25, 0.5),
                Speed = NumberRange.new(2, 5),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-400, 400),
                Size = NumberSequence.new(0.17 * p21.S, 0)
            })
            local v37 = burstEmitter(Attachment3, {
                Texture = FX.Glint,
                Color = v1:Lerp(v27, 0.3),
                Lifetime = NumberRange.new(0.3, 0.5),
                Speed = NumberRange.new(0.5, 1.5),
                Size = Sequence({
                    { 0, 0 },
                    {
                        0.3,
                        0.55 * p21.S
                    },
                    { 1, 0 }
                })
            })
            local Shell = p21.Shell
            local elapsed = os.clock()

            p21.Loop(function() -- line: 210
                -- upvalues: p21 (copy), p22 (copy), Stage (copy), v26 (copy), v30 (ref), v31 (ref), v32 (copy), Attachment (copy), Attachment2 (copy), Beam (copy), Attachment3 (copy), v36 (copy), v37 (copy), Shell (copy), elapsed (copy), v33 (copy), smooth (copy), Debris (copy), TweenService (copy)
                local v39 = math.min((os.clock() - elapsed) / v26, 1)
                local v40 = if p22.Ease then p22.Ease(v39) else smooth(v39)
                local v41 = v30:Lerp(v31, v40)

                Attachment.WorldPosition = v41 - v33 * 0.5
                Attachment2.WorldPosition = v41 + v33 * 0.5
                Attachment3.WorldPosition = v41
                v36:Emit(2)

                if math.random() < 0.5 then
                    v37:Emit(1)
                end

                if Shell and Shell.Parent then
                    Shell.FillTransparency = v40
                end

                if not (v39 >= 1) then
                    return true
                end

                if Shell and Shell.Parent then
                    Shell:Destroy()
                end

                if p21.Shell == Shell then
                    p21.Shell = nil
                    Stage.Silhouette = nil
                end

                local t2 = {
                    Width0 = 0,
                    Width1 = 0
                }

                TweenService:Create(Beam, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t2):Play()
                Debris:AddItem(v32, 0.8)

                if p22.OnDone then
                    p22.OnDone()
                end

                return false
            end)
        elseif p22.OnDone then
            p22.OnDone()
        end
    end

    local function ghostFish(p23, p24) -- line: 244
        local Fish = p23.Fish

        if not (Fish and Fish.Parent) then
            return nil
        end

        local clone = Fish:Clone()

        for _, descendant in ipairs(clone:GetDescendants()) do
            if descendant:IsA("Highlight") or descendant:IsA("ParticleEmitter") or descendant:IsA("Attachment") or descendant:IsA("BillboardGui") or descendant:IsA("Light") then
                descendant:Destroy()
            elseif descendant:IsA("BasePart") then
                if descendant.Transparency < 1 then
                    descendant.Material = Enum.Material.Glass

                    if descendant:IsA("PartOperation") then
                        descendant.UsePartColor = true
                    end

                    descendant.Color = p24
                    descendant.Reflectance = 0.5
                    descendant.Transparency = 1
                end

                descendant.CastShadow = false
            end
        end

        clone.Name = "FacetGhost"
        clone.Parent = p23.Folder

        return clone
    end

    local function setGhostTransparency(p25, p26, p27) -- line: 272
        -- upvalues: TweenService (copy)
        for _, descendant in ipairs(p25:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Material == Enum.Material.Glass then
                if p27 and p27 > 0 then
                    local t3 = {
                        Transparency = p26
                    }

                    TweenService:Create(descendant, TweenInfo.new(p27, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t3):Play()
                else
                    descendant.Transparency = p26
                end
            end
        end
    end

    local function lightBar(p28, p29, p30, p31, p32, p33) -- line: 285
        -- upvalues: burstEmitter (copy), ghostPart (copy), FX (copy), Debris (copy), Sequence (copy)
        local v42 = Vector3.new(p30.X, 0, p30.Z)

        if v42.Magnitude < 0.01 then
            v42 = Vector3.new(1, 0, 0)
        end

        local v44 = ghostPart("Bar", Vector3.new(p29.X, p28.WaterY + 0.2, p29.Z), p28.Folder)
        local Attachment = Instance.new("Attachment")

        Attachment.Parent = v44

        local Unit = v42.Unit
        local v45 = Unit:Cross((Vector3.new(0, 1, 0)))

        Attachment.WorldCFrame = CFrame.fromMatrix(v44.Position, v45.Unit, Unit)
        burstEmitter(Attachment, {
            Drag = 4,
            Texture = FX.Streak,
            Color = p31,
            Lifetime = NumberRange.new(0.35, 0.6),
            Speed = NumberRange.new(p33 or 18, (p33 or 18) * 1.7),
            SpreadAngle = Vector2.new(9, 9),
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Squash = Sequence({
                { 0, 0.6 },
                { 1, 3 }
            }),
            Size = Sequence({
                {
                    0, 0.25
                },
                {
                    0.3,
                    math.sqrt(p28.S) * 1.3
                },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0.1 },
                { 1, 1 }
            })
        }):Emit(p32 or 8)
        Debris:AddItem(v44, 1)
    end

    local function puff(p34, p35, p36, p37, p38) -- line: 313
        -- upvalues: burstEmitter (copy), ghostPart (copy), Debris (copy)
        local v46 = ghostPart("Puff", p35, p34.Folder)
        local Attachment = Instance.new("Attachment")

        Attachment.Parent = v46

        local v47 = burstEmitter(Attachment, p36)

        v47:Emit(p37)
        Debris:AddItem(v46, (p38 or 1.5) + 0.3)

        return v47, v46
    end

    local function bodyEmitter(p39, p40) -- line: 324
        -- upvalues: burstEmitter (copy)
        local Fish = p39.Fish
        local v48 = Fish and Fish.PrimaryPart

        if not v48 then
            return nil
        end

        local Attachment = Instance.new("Attachment")

        Attachment.Name = "RevealBody"
        Attachment.Parent = v48

        return burstEmitter(Attachment, p40), Attachment
    end

    local function stars(p41, p42, p43, p44) -- line: 337
        -- upvalues: burstEmitter (copy), fxPart (copy), FX (copy), Sequence (copy)
        local t6 = {}

        for i = 1, p42 do
            local v49 = (i - 1) * (6.283185307179586 / p42) + (-0.35 + math.random() * 0.7)
            local v50 = p43 * (0.75 + math.random() * 0.5)
            local v51 = (-0.6 + math.random() * 1.5) * p41.Height + 0.6
            local v54 = p41.Centre + Vector3.new(math.cos(v49) * v50, v51, math.sin(v49) * v50)
            local v55 = fxPart(p41.Folder, {
                Transparency = 1,
                Size = Vector3.new(0.14, 0.14, 0.14),
                Color = p44,
                CFrame = CFrame.new(v54)
            })
            local Attachment = Instance.new("Attachment")

            Attachment.Parent = v55

            local v56 = burstEmitter(Attachment, {
                Texture = FX.Starburst,
                Color = p41.Glow,
                Lifetime = NumberRange.new(0.45, 0.65),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-40, 40),
                Size = Sequence({
                    {
                        0, 0
                    },
                    {
                        0.3,
                        math.sqrt(p41.S) * 0.75
                    },
                    { 1, 0 }
                }),
                Transparency = Sequence({
                    { 0, 0.2 },
                    { 1, 1 }
                })
            })
            local Attachment2 = Instance.new("Attachment")

            Attachment2.Parent = v55
            table.insert(t6, {
                Part = v55,
                Attach = Attachment2,
                Twinkle = v56,
                Home = v54
            })
        end

        return t6
    end

    local t10 = {
        Styles = {}
    }
    local Styles = t10.Styles

    Styles.Default = function(p45) -- line: 375
        p45.ShellTo(p45.Color, 0.12, 0.4)
        p45.Attach()
        p45.Motion({
            Kind = "Reveal",
            Duration = 0.7
        })
        p45.Flood(0)
        p45.Burst(p45.Level, p45.Color)
        p45.Shafts(true, 1.5)
        p45.Ripple(true, 2)
        p45.Stage:Splash(0.6)
        p45.Answer()
        p45.Sound("Magic_Logo", 1, 0.8)
        p45.Sound("Twinkle", 1, 0.6)

        if p45.Rare then
            p45.Sound("CatchSecret", 1, 0.8)
        end
    end

    Styles.Gold = function(p46) -- line: 396
        -- upvalues: fxPart (copy), FX (copy), waterRing (copy), wipe (copy), puff (copy), Sequence (copy), v1 (copy)
        local S = p46.S
        local t11 = {}
        local v58 = Vector3.new(p46.Centre.X, p46.WaterY + 0.2, p46.Centre.Z)

        local function bodyTarget() -- line: 400
            -- upvalues: p46 (copy)
            local Fish = p46.Fish

            if not (Fish and Fish.Parent) then
                return p46.Centre
            end

            return Fish:GetPivot().Position
        end

        for i = 1, 14 do
            local v60 = math.max(0.5, p46.Length * (0.08 + math.random() * 0.05))
            local v62 = fxPart(p46.Folder, {
                Shape = Enum.PartType.Cylinder,
                Material = Enum.Material.Metal,
                Color = if i % 4 == 0 then p46.Glow else p46.Info.PrimaryColor,
                Size = Vector3.new(v60 * 0.14, v60, v60),
                CFrame = CFrame.new(v58)
            })

            v62.Reflectance = 0.45

            local v63 = math.random() * 3.141592653589793 * 2
            local v64 = (2.5 + math.random() * 3.5) * math.sqrt(S)
            local v65 = (0.3 + math.random() * 0.25000000000000006) * p46.Length

            table.insert(t11, {
                RestLift = 0.2,
                Life = 2.2,
                Part = v62,
                Origin = v58 + Vector3.new(math.cos(v63) * v65, 0, math.sin(v63) * v65),
                Radius = v60 * 0.5,
                Flat = CFrame.Angles(0, math.random() * 3.141592653589793, 1.5707963267948966),
                Velocity = Vector3.new(math.cos(v63) * v64, (11 + math.random() * 8) * math.sqrt(S), math.sin(v63) * v64),
                Spin = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5).Unit * (8 + math.random() * 8),
                ReturnAt = i * 0.03 + 0.62,
                ReturnTo = bodyTarget,
                OnRest = function() -- OnRest | line: 431
                    -- upvalues: p46 (copy)
                    p46.Sound("Tick", 1.5 + math.random() * 0.7000000000000002, 0.22)
                end,
                OnReturn = function() -- OnReturn | line: 434
                    -- upvalues: p46 (copy), i (copy)
                    p46.Sound("Tick", i * 0.06 + 1.4, 0.28)
                    p46.Flash(p46.Glow, 0.55, 0.14)
                end
            })
        end

        local WaterY, Loop = p46.WaterY, p46.Loop
        local n1 = 40

        Loop(function(p47) -- line: 80
            -- upvalues: p46 (copy), t11 (copy), v58 (copy), WaterY (copy), n1 (copy), waterRing (copy)
            local v74 = false

            for _, v75 in ipairs(t11) do
                local Part = v75.Part

                if Part.Parent then
                    if v75.Life <= p47 then
                        Part:Destroy()
                    else
                        if v75.ReturnAt and v75.ReturnAt <= p47 and v75.Rest then
                            local v76 = if v75.ReturnTo then v75.ReturnTo() else v58
                            local v78 = math.min((p47 - v75.ReturnAt) / 0.22, 1)
                            local RestPosition = v75.Rest.Position

                            Part.CFrame = CFrame.new(RestPosition:Lerp(v76, v78 * v78) + Vector3.new(0, math.sin(v78 * 3.141592653589793) * 1.1, 0)) * CFrame.Angles(v75.Spin.X * p47, v75.Spin.Y * p47, v75.Spin.Z * p47)
                            Part.Transparency = 0

                            if v78 >= 1 then
                                if v75.OnReturn then
                                    v75.OnReturn(v75)
                                end

                                Part:Destroy()
                            end
                        else
                            local v84 = (v75.Origin or v58) + v75.Velocity * p47 - Vector3.new(0, 0.5 * n1 * p47 * p47, 0)

                            if v84.Y <= WaterY + v75.Radius then
                                if not v75.Rest then
                                    v75.Rest = CFrame.new(v84.X, WaterY + v75.Radius * (v75.RestLift or 0.3), v84.Z) * (v75.Flat or CFrame.Angles(0, math.random() * 3.141592653589793, 0))
                                    waterRing(p46, v84, 0.4, 1.6 + v75.Radius * 3, 0.42, p46.Glow, 0.4)

                                    if v75.OnRest then
                                        v75.OnRest(v75)
                                    end
                                end

                                v75.RestAt = v75.RestAt or p47

                                if v75.Sink then
                                    Part.CFrame = v75.Rest - Vector3.new(0, (p47 - v75.RestAt) * 2.5, 0)
                                else
                                    Part.CFrame = v75.Rest
                                end
                            else
                                Part.CFrame = CFrame.new(v84) * CFrame.Angles(v75.Spin.X * p47, v75.Spin.Y * p47, v75.Spin.Z * p47)
                            end

                            if not v75.ReturnAt then
                                Part.Transparency = math.max((p47 / v75.Life - 0.7) * 3.4, 0)
                            end
                        end

                        v74 = true
                    end
                end
            end

            return v74
        end)
        p46.Sound("Bell", 1.6, 0.6)
        p46.Sound("Growth", 1.5, 0.35)
        p46.Stage:Splash(0.9)
        p46.Ripple(false, 2)
        p46.ShellTint(p46.Color, 0.1)
        p46.After(0.1, function() -- line: 447
            -- upvalues: p46 (copy), S (copy), wipe (copy), v1 (copy)
            wipe(p46, {
                Direction = "Nose",
                Duration = 0.36,
                Color = Color3.fromRGB(255, 246, 200),
                SparkColor = p46.Glow,
                OnDone = function() -- OnDone | line: 453
                    -- upvalues: p46 (copy), S (copy), v1 (copy)
                    p46.Attach()
                    p46.Flash(v1:Lerp(p46.Color, 0.4), 0.15, 0.3)
                    p46.Motion({
                        Kind = "Reveal",
                        Duration = 0.62,
                        Punch = 0.28,
                        Hop = 0.8 * S
                    })
                    p46.Burst(p46.Level, p46.Color, {
                        SparkAccel = Vector3.new(0, -30, 0),
                        StreakSpeed = 0.8
                    })
                    p46.Shafts(true, 1.4)
                    p46.Ripple(true, 1)
                    p46.Flood(0)
                    p46.Answer()
                    p46.Sound("Magic_Logo", 1.05, 0.7)
                    p46.Sound("Bell", 1, 0.55)
                end
            })
        end)
        p46.After(1.1, function() -- line: 467
            -- upvalues: p46 (copy), S (copy), FX (copy), puff (copy), Sequence (copy)
            p46.Sound("CashCollect", 1.1, 0.6)

            local Fish = p46.Fish

            puff(p46, (if not (Fish and Fish.Parent) then p46.Centre else Fish:GetPivot().Position) + Vector3.new(0, p46.Height * 0.4, 0), {
                ZOffset = 0.5,
                Texture = FX.Starburst,
                Color = Color3.fromRGB(255, 250, 220),
                Lifetime = NumberRange.new(0.35),
                Rotation = NumberRange.new(0, 360),
                Size = Sequence({
                    { 0, 0 },
                    {
                        0.25,
                        2.6 * S
                    },
                    { 1, 0 }
                }),
                Transparency = Sequence({
                    { 0, 0 },
                    { 1, 1 }
                })
            }, 1, 0.5)
        end)
    end

    Styles.Wet = function(p48) -- line: 485
        -- upvalues: burstEmitter (copy), ghostPart (copy), FX (copy), wipe (copy), Debris (copy), Sequence (copy), v1 (copy)
        local S = p48.S
        local v91 = p48.Centre + Vector3.new(0, p48.Height * 0.5 + 7 + 2 * S, 0)
        local v92 = ghostPart("Cloud", v91, p48.Folder)
        local Attachment = Instance.new("Attachment")

        Attachment.Parent = v92

        local v93 = burstEmitter(Attachment, {
            Rate = 34,
            Enabled = true,
            LightEmission = 0,
            LightInfluence = 0.4,
            Texture = FX.Smoke,
            Color = Color3.fromRGB(150, 172, 200),
            Lifetime = NumberRange.new(0.9, 1.4),
            Speed = NumberRange.new(0.5, 1.5),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-15, 15),
            Size = Sequence({
                {
                    0,
                    3.5 * S
                },
                {
                    0.5,
                    5.5 * S
                },
                {
                    1,
                    2.5 * S
                }
            }),
            Transparency = Sequence({
                { 0, 0.6 },
                { 1, 1 }
            })
        })
        local v94 = ghostPart("Rain", v91 - Vector3.new(0, 1.5, 0), p48.Folder)

        v94.Size = Vector3.new(p48.Length * 1.5 + 4, 0.2, p48.Length * 1.1 + 4)

        local v97 = burstEmitter(v94, {
            Rate = 170,
            Enabled = false,
            Acceleration = Vector3.new(1.5, -12, 0),
            Texture = FX.Streak,
            Color = Color3.fromRGB(205, 225, 245),
            Lifetime = NumberRange.new(0.5, 0.65),
            Speed = NumberRange.new(30, 38),
            SpreadAngle = Vector2.new(5, 5),
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Squash = NumberSequence.new(2.6),
            Size = NumberSequence.new(0.22),
            Transparency = Sequence({
                { 0, 0.5 },
                { 0.8, 0.5 },
                { 1, 1 }
            })
        })

        v97.EmissionDirection = Enum.NormalId.Bottom
        v97.Shape = Enum.ParticleEmitterShape.Box

        local v99 = ghostPart("RainRings", Vector3.new(p48.Centre.X, p48.WaterY + 0.1, p48.Centre.Z), p48.Folder)

        v99.Size = Vector3.new(15, 0.05, 18)

        local v100 = burstEmitter(v99, {
            Rate = 55,
            Enabled = false,
            Texture = FX.Ring,
            Color = p48.Glow,
            Lifetime = NumberRange.new(0.4, 0.55),
            Speed = NumberRange.new(0.25),
            SpreadAngle = Vector2.new(0, 0),
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Size = NumberSequence.new(0.25, 1.4),
            Transparency = Sequence({
                { 0, 0.35 },
                { 0.6, 0.6 },
                { 1, 1 }
            })
        })

        v100.Shape = Enum.ParticleEmitterShape.Box
        v100.EmissionDirection = Enum.NormalId.Top

        local v101 = burstEmitter(v99, {
            Rate = 40,
            Enabled = false,
            Acceleration = Vector3.new(0, -40, 0),
            Texture = FX.Droplet,
            Color = p48.Glow:Lerp(v1, 0.3),
            Lifetime = NumberRange.new(0.3, 0.5),
            Speed = NumberRange.new(6, 11),
            SpreadAngle = Vector2.new(25, 25),
            Size = NumberSequence.new(0.3, 0.1),
            Transparency = Sequence({
                { 0, 0.2 },
                { 1, 1 }
            })
        })

        v101.Shape = Enum.ParticleEmitterShape.Box
        v101.EmissionDirection = Enum.NormalId.Top
        p48.Sound("Wind", 1.1, 0.35)
        p48.ShellTint(Color3.fromRGB(215, 235, 255), 0.2)
        p48.After(0.12, function() -- line: 556
            -- upvalues: p48 (copy), v97 (copy), v100 (copy), v101 (copy)
            v97.Enabled = true
            v100.Enabled = true
            v101.Enabled = true
            p48.Sound("Rain", 1, 0.9)
            p48.Stage.MistTarget = 8
        end)
        p48.After(0.3, function() -- line: 563
            -- upvalues: p48 (copy), wipe (copy)
            wipe(p48, {
                Direction = "Down",
                Duration = 0.32,
                Thickness = 0.3,
                Color = Color3.fromRGB(200, 232, 255),
                SparkColor = p48.Color,
                OnDone = function() -- OnDone | line: 570
                    -- upvalues: p48 (copy)
                    p48.Attach()
                end
            })
        end)
        p48.After(0.66, function() -- line: 575
            -- upvalues: p48 (copy), S (copy), burstEmitter (copy), FX (copy), Debris (copy), Sequence (copy), v1 (copy)
            p48.Answer()
            p48.Motion({
                Kind = "Custom",
                Duration = 0.55,
                Fn = function(p49) -- Fn | line: 580
                    -- upvalues: S (copy)
                    local v102 = (1 - p49) * (1 - p49)
                    local v104 = math.sin(p49 * 3.141592653589793 * 2 * 3.6) * 0.4188790204786391 * v102

                    return math.sin(math.min(p49 / 0.5, 1) * 3.141592653589793) * 0.5 * S, 0, 0, 0.06 * v102, v104
                end
            })

            local t14 = {
                Acceleration = Vector3.new(0, -38, 0),
                Drag = 1,
                Texture = FX.Droplet,
                Color = p48.Glow:Lerp(v1, 0.4),
                Lifetime = NumberRange.new(0.45, 0.8),
                Speed = NumberRange.new(7, 15),
                SpreadAngle = Vector2.new(180, 180),
                Size = NumberSequence.new(math.sqrt(S) * 0.45, 0.12),
                Transparency = Sequence({
                    { 0, 0.05 },
                    { 1, 1 }
                })
            }
            local Fish = p48.Fish
            local v107 = Fish and Fish.PrimaryPart
            local v108

            if v107 then
                local Attachment = Instance.new("Attachment")

                Attachment.Name = "RevealBody"
                Attachment.Parent = v107
                v108 = burstEmitter(Attachment, t14)
            end

            if v108 then
                v108:Emit(46)

                local After = p48.After
                local v109 = v108

                After(0.16, function() -- line: 600
                    -- upvalues: v109 (copy)
                    if v109.Parent then
                        v109:Emit(22)
                    end
                end)
                Debris:AddItem(v108, 1.2)
            end

            p48.Flash(Color3.fromRGB(200, 235, 255), 0.25, 0.28)
            p48.Burst(p48.Level, p48.Color, {
                SparkAccel = Vector3.new(0, -34, 0),
                StarColor = Color3.fromRGB(220, 240, 255)
            })
            p48.Ripple(true, 2)
            p48.Stage:Splash(1.2)
            p48.Shafts(true, 1.3)
            p48.Flood(0)
            p48.Sound("WaterDrop", 1, 0.9)
            p48.Sound("WaterPop", 0.9, 0.9)
            p48.Sound("Twinkle", 1.05, 0.45)
        end)
        p48.After(0.95, function() -- line: 617
            -- upvalues: p48 (copy), v93 (copy), v97 (copy), v100 (copy), v101 (copy)
            v93.Enabled = false
            v97.Enabled = false
            v100.Enabled = false
            v101.Enabled = false
            p48.Stage.MistTarget = 4
        end)
    end

    Styles.Frozen = function(p50) -- line: 630
        -- upvalues: burstEmitter (copy), fxPart (copy), quadOut (copy), FX (copy), waterRing (copy), puff (copy), Debris (copy), TweenService (copy), Sequence (copy), v1 (copy), v2 (copy)
        local S, Fish = p50.S, p50.Fish
        local v110 = if Fish then Fish:GetPivot() else CFrame.new(p50.Centre)

        puff(p50, v110.Position + v110.LookVector * p50.Length * 0.45, {
            Drag = 2,
            LightEmission = 0.35,
            Texture = FX.Smoke,
            Color = Color3.fromRGB(225, 242, 255),
            Lifetime = NumberRange.new(0.6, 0.9),
            Speed = NumberRange.new(2.5, 4),
            SpreadAngle = Vector2.new(25, 25),
            Size = Sequence({
                {
                    0,
                    0.3 * S
                },
                {
                    1,
                    1.2 * S
                }
            }),
            Transparency = Sequence({
                { 0, 0.5 },
                { 1, 1 }
            })
        }, 7, 1)
        p50.Sound("Tick", 2.3, 0.35)
        p50.Sound("Wind", 1.3, 0.25)
        p50.Sound("Growth", 1.7, 0.5)
        p50.ShellTint(Color3.fromRGB(200, 235, 255), 0.25)

        local v112 = p50.Length * 1.7 + 2
        local v113 = fxPart(p50.Folder, {
            Transparency = 0.9,
            Size = Vector3.new(0.05, 0.5, 0.5),
            Shape = Enum.PartType.Cylinder,
            Material = Enum.Material.Glass,
            Color = Color3.fromRGB(210, 235, 255),
            CFrame = CFrame.new(p50.Centre.X, p50.WaterY + 0.06, p50.Centre.Z) * CFrame.Angles(0, 0, 1.5707963267948966)
        })

        v113.Reflectance = 0.35

        local t15 = {
            Transparency = 0.55,
            Size = Vector3.new(0.05, v112, v112)
        }
        local Quart = Enum.EasingStyle.Quart

        TweenService:Create(v113, TweenInfo.new(0.5, Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t15):Play()
        waterRing(p50, p50.Centre, 0.5, v112 * 1.05, 0.5, v2, 0.2)

        local t16 = {}

        for i = 1, 9 do
            p50.After(i * 0.045 + 0.04, function() -- line: 666
                -- upvalues: p50 (copy), S (copy), v112 (copy), t16 (copy), i (copy), fxPart (copy), TweenService (copy)
                local v114 = math.random() * 3.141592653589793 * 2
                local v115 = i / 9 * v112 * 0.5 * (0.7 + math.random() * 0.30000000000000004)
                local v116 = (0.14 + math.random() * 0.18) * math.sqrt(S)
                local v118 = fxPart(p50.Folder, {
                    Transparency = 1,
                    Material = Enum.Material.Glass,
                    Color = Color3.fromRGB(215, 242, 255),
                    Size = Vector3.new(v116, v116 * (1.4 + math.random() * 1), v116),
                    CFrame = CFrame.new(p50.Centre.X + math.cos(v114) * v115, p50.WaterY + v116 * 0.7, p50.Centre.Z + math.sin(v114) * v115) * CFrame.Angles(math.random() * 0.5, math.random() * 3.141592653589793, math.random() * 0.5)
                })

                v118.Reflectance = 0.5

                local t18 = {
                    Transparency = 0.3
                }
                local Back = Enum.EasingStyle.Back

                TweenService:Create(v118, TweenInfo.new(0.2, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t18):Play()
                table.insert(t16, v118)
                p50.Sound("Tick", 2.4 + math.random() * 0.6000000000000001, 0.18)
            end)
        end

        local v120 = puff(p50, p50.Centre + Vector3.new(0, p50.Height * 0.5 + 6, 0), {
            Rate = 30,
            Enabled = true,
            Acceleration = Vector3.new(0, -6, 0),
            Texture = FX.Sparkle,
            Color = v2,
            Lifetime = NumberRange.new(1.2, 1.8),
            Speed = NumberRange.new(1, 3),
            Size = NumberSequence.new(0.3, 0.1),
            Transparency = Sequence({
                { 0, 0.3 },
                { 1, 1 }
            })
        }, 0, 2.6)

        p50.Motion({
            Kind = "Custom",
            Duration = 2.5,
            Fn = function() -- Fn | line: 696
                return 0, 0, 0, 0, 0
            end
        })

        local v121 = p50.Length * 1.12
        local v122 = p50.Height * 1.3
        local v125 = math.max(p50.Width * 1.6, p50.Height * 0.9)
        local t19 = {}

        p50.After(0.3, function() -- line: 704
            -- upvalues: p50 (copy), v110 (copy), v120 (copy), v121 (copy), v122 (copy), v125 (copy), t19 (copy), fxPart (copy), TweenService (copy), v2 (copy)
            local LookVector = v110.LookVector
            local v129 = fxPart(p50.Folder, {
                Transparency = 1,
                Material = Enum.Material.Ice,
                Color = Color3.fromRGB(190, 232, 255),
                Size = Vector3.new(v125 * 0.5, v122 * 0.5, v121 * 0.5),
                CFrame = CFrame.lookAt(v110.Position, v110.Position + LookVector)
            })

            v129.Reflectance = 0.2
            table.insert(t19, v129)

            local t21 = {
                Transparency = 0.5,
                Size = Vector3.new(v125, v122, v121)
            }
            local Back = Enum.EasingStyle.Back

            TweenService:Create(v129, TweenInfo.new(0.26, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t21):Play()
            p50.ShellTo(Color3.fromRGB(200, 235, 255), 0.1, 0.25)
            p50.Attach()
            p50.Answer()

            for _ = 1, 5 do
                local v130 = (-0.45 + math.random() * 0.9) * v121
                local v131 = (if math.random() < 0.5 then -1 else 1) * v125 * 0.5
                local v135 = fxPart(p50.Folder, {
                    Transparency = 1,
                    Material = Enum.Material.Ice,
                    Color = Color3.fromRGB(215, 242, 255),
                    Size = Vector3.new(v125 * 0.12, v122 * 0.3, v121 * 0.08),
                    CFrame = CFrame.lookAt(v110.Position, v110.Position + LookVector) * CFrame.new(v131, -v122 * 0.15, v130) * CFrame.Angles(-0.4 + math.random() * 0.8, 0, v131 > 0 and -0.4 or 0.4)
                })

                table.insert(t19, v135)

                local t23 = {
                    Transparency = 0.3,
                    Size = Vector3.new(v125 * (0.16 + math.random() * 0.07999999999999999), v122 * (0.5 + math.random() * 0.30000000000000004), v121 * (0.1 + math.random() * 0.06))
                }
                local Back = Enum.EasingStyle.Back

                TweenService:Create(v135, TweenInfo.new(0.3, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t23):Play()
            end

            p50.Flash(v2, 0.35, 0.4)
            p50.Stage.BubbleTarget = 0
            p50.Stage.DripTarget = 0
            p50.Stage.MistTarget = 0
            p50.Stage.ShaftTarget = 0
            p50.Stage.GlowTarget = 0.5
            v120.Enabled = false
        end)
        p50.After(0.68, function() -- line: 746
            -- upvalues: p50 (copy), S (copy), v110 (copy), FX (copy), puff (copy), Sequence (copy), v2 (copy)
            puff(p50, v110.Position + Vector3.new(0, p50.Height * 0.3, 0), {
                Texture = FX.Glint,
                Color = v2,
                Lifetime = NumberRange.new(0.3, 0.5),
                Speed = NumberRange.new(1, 2),
                Size = Sequence({
                    { 0, 0 },
                    {
                        0.3,
                        0.6 * S
                    },
                    { 1, 0 }
                })
            }, 5, 0.8)
            p50.Sound("Tick", 2.2, 0.4)
        end)
        p50.After(0.9, function() -- line: 756
            -- upvalues: p50 (copy), S (copy), v110 (copy), v113 (copy), t16 (copy), v121 (copy), v122 (copy), v125 (copy), t19 (copy), fxPart (copy), quadOut (copy), FX (copy), waterRing (copy), puff (copy), Debris (copy), TweenService (copy), Sequence (copy), v1 (copy), v2 (copy)
            p50.Flash(v1, 0.1, 0.3)

            for _, v140 in ipairs(t16) do
                table.insert(t19, v140)
            end

            for _, v141 in ipairs(t19) do
                if v141.Parent then
                    local v142 = v141.Position - v110.Position
                    local v143 = (if v142.Magnitude > 0.1 then v142.Unit else Vector3.new(0, 1, 0)) * (3 + math.random() * 3) * math.sqrt(S) + Vector3.new(0, 2.5, 0)
                    local t24 = {
                        Transparency = 1,
                        CFrame = v141.CFrame * CFrame.Angles(-1 + math.random() * 2, -1 + math.random() * 2, -1 + math.random() * 2) + v143
                    }

                    TweenService:Create(v141, TweenInfo.new(0.36, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t24):Play()
                    Debris:AddItem(v141, 0.4)
                end
            end

            for _ = 1, 3 do
                local v144 = math.sqrt(S) * 0.15
                local v149 = fxPart(p50.Folder, {
                    Transparency = 0.25,
                    Material = Enum.Material.Glass,
                    Color = Color3.fromRGB(215, 245, 255),
                    Size = Vector3.new(v144, v144 * 4, v144),
                    CFrame = CFrame.new(v110.Position + Vector3.new((-0.5 + math.random() * 1) * v125, v122 * 0.4, (-0.5 + math.random() * 1) * v121))
                })
                local t26 = {
                    Transparency = 1,
                    CFrame = v149.CFrame - Vector3.new(0, 2.5, 0)
                }
                local Quad = Enum.EasingStyle.Quad
                local In = Enum.EasingDirection.In

                TweenService:Create(v149, TweenInfo.new(0.4, Quad or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t26):Play()
                Debris:AddItem(v149, 0.45)
            end

            local t27 = {}

            for _ = 1, 6 do
                local v150 = (0.25 + math.random() * 0.25) * math.sqrt(S)
                local v153 = fxPart(p50.Folder, {
                    Transparency = 0.25,
                    Material = Enum.Material.Glass,
                    Color = Color3.fromRGB(210, 240, 255),
                    Size = Vector3.new(v150, v150 * (1.2 + math.random() * 1.0000000000000002), v150 * 0.5),
                    CFrame = CFrame.new(v110.Position)
                })

                v153.Reflectance = 0.5

                local v154 = math.random() * 3.141592653589793 * 2
                local v155 = 4 + math.random() * 5

                table.insert(t27, {
                    RestLift = 0.5,
                    Life = 1.5,
                    Sink = true,
                    Part = v153,
                    Radius = v150 * 0.4,
                    Velocity = Vector3.new(math.cos(v154) * v155, 5 + math.random() * 6, math.sin(v154) * v155),
                    Spin = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5).Unit * (5 + math.random() * 6),
                    Flat = CFrame.Angles(1.5707963267948966, math.random() * 3.141592653589793, 0)
                })
            end

            local Position = v110.Position
            local WaterY, Loop = p50.WaterY, p50.Loop
            local n2 = 55

            Loop(function(p51) -- line: 80
                -- upvalues: t27 (copy), Position (copy), WaterY (copy), n2 (copy), p50 (copy), waterRing (copy)
                local v162 = false

                for _, v163 in ipairs(t27) do
                    local Part = v163.Part

                    if Part.Parent then
                        if v163.Life <= p51 then
                            Part:Destroy()
                        else
                            if v163.ReturnAt and v163.ReturnAt <= p51 and v163.Rest then
                                local v164 = if v163.ReturnTo then v163.ReturnTo() else Position
                                local v166 = math.min((p51 - v163.ReturnAt) / 0.22, 1)
                                local RestPosition = v163.Rest.Position

                                Part.CFrame = CFrame.new(RestPosition:Lerp(v164, v166 * v166) + Vector3.new(0, math.sin(v166 * 3.141592653589793) * 1.1, 0)) * CFrame.Angles(v163.Spin.X * p51, v163.Spin.Y * p51, v163.Spin.Z * p51)
                                Part.Transparency = 0

                                if v166 >= 1 then
                                    if v163.OnReturn then
                                        v163.OnReturn(v163)
                                    end

                                    Part:Destroy()
                                end
                            else
                                local v172 = (v163.Origin or Position) + v163.Velocity * p51 - Vector3.new(0, 0.5 * n2 * p51 * p51, 0)

                                if v172.Y <= WaterY + v163.Radius then
                                    if not v163.Rest then
                                        v163.Rest = CFrame.new(v172.X, WaterY + v163.Radius * (v163.RestLift or 0.3), v172.Z) * (v163.Flat or CFrame.Angles(0, math.random() * 3.141592653589793, 0))
                                        waterRing(p50, v172, 0.4, 1.6 + v163.Radius * 3, 0.42, p50.Glow, 0.4)

                                        if v163.OnRest then
                                            v163.OnRest(v163)
                                        end
                                    end

                                    v163.RestAt = v163.RestAt or p51

                                    if v163.Sink then
                                        Part.CFrame = v163.Rest - Vector3.new(0, (p51 - v163.RestAt) * 2.5, 0)
                                    else
                                        Part.CFrame = v163.Rest
                                    end
                                else
                                    Part.CFrame = CFrame.new(v172) * CFrame.Angles(v163.Spin.X * p51, v163.Spin.Y * p51, v163.Spin.Z * p51)
                                end

                                if not v163.ReturnAt then
                                    Part.Transparency = math.max((p51 / v163.Life - 0.7) * 3.4, 0)
                                end
                            end

                            v162 = true
                        end
                    end
                end

                return v162
            end)
            p50.Burst(p50.Level, p50.Color, {
                SparkAccel = Vector3.new(0, -28, 0),
                SparkDrag = 1.5,
                SparkSpin = 300,
                StreakSpeed = 0.9,
                StarColor = v2
            })
            p50.Shafts(true, 1.5)
            p50.Ripple(true, 2)
            p50.Stage:Splash(1.1)
            p50.Flood(0)
            p50.Stage.BubbleTarget = 30
            p50.Stage.MistTarget = 8
            p50.Stage.GlowTarget = 1.3
            p50.Sound("Magic_Explosion", 1.35, 0.9)
            p50.Sound("Bell", 1.9, 0.5)
            p50.Sound("Tick", 0.55, 0.9)

            if p50.Rare then
                p50.Sound("CatchSecret", 1, 0.8)
            end

            p50.Motion({
                Kind = "Custom",
                Duration = 0.6,
                Fn = function(p52) -- Fn | line: 826
                    -- upvalues: quadOut (copy)
                    local v177 = (1 - math.min(p52 / 0.24, 1)) * -0.06

                    return 0, 0, 6.283185307179586 * quadOut((math.clamp((p52 - 0.1) / 0.9, 0, 1))), v177, 0
                end
            })
            puff(p50, Vector3.new(p50.Centre.X, p50.WaterY + 0.3, p50.Centre.Z), {
                Drag = 4,
                Acceleration = Vector3.new(0, -2, 0),
                LightEmission = 0.35,
                Texture = FX.Smoke,
                Color = Color3.fromRGB(215, 240, 255),
                Lifetime = NumberRange.new(0.9, 1.4),
                Speed = NumberRange.new(5, 9),
                SpreadAngle = Vector2.new(12, 12),
                Size = Sequence({
                    {
                        0,
                        0.6 * S
                    },
                    {
                        0.5,
                        1.8 * S
                    },
                    {
                        1,
                        1.2 * S
                    }
                }),
                Transparency = Sequence({
                    { 0, 0.55 },
                    { 1, 1 }
                })
            }, 16, 1.6)

            local t30 = {
                Transparency = 1
            }
            local Sine = Enum.EasingStyle.Sine
            local In = Enum.EasingDirection.In

            TweenService:Create(v113, TweenInfo.new(1.4, Sine or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t30):Play()
            Debris:AddItem(v113, 1.5)
        end)
        p50.After(1.15, function() -- line: 849
            -- upvalues: p50 (copy), S (copy), burstEmitter (copy), FX (copy), Debris (copy), Sequence (copy)
            local t31 = {
                Acceleration = Vector3.new(0, -9, 0),
                Drag = 1.5,
                Texture = FX.Sparkle,
                Color = Color3.fromRGB(230, 248, 255),
                Lifetime = NumberRange.new(0.5, 0.9),
                Speed = NumberRange.new(3, 6),
                Size = NumberSequence.new(0.2 * S, 0.05),
                Transparency = Sequence({
                    { 0, 0.15 },
                    { 1, 1 }
                })
            }
            local Fish = p50.Fish
            local v180 = Fish and Fish.PrimaryPart
            local v181

            if v180 then
                local Attachment = Instance.new("Attachment")

                Attachment.Name = "RevealBody"
                Attachment.Parent = v180
                v181 = burstEmitter(Attachment, t31)
            end

            if v181 then
                v181:Emit(22)
                Debris:AddItem(v181, 1.2)
            end
        end)
    end

    Styles.Toxic = function(p53) -- line: 872
        -- upvalues: burstEmitter (copy), ghostPart (copy), smooth (copy), quadOut (copy), FX (copy), waterRing (copy), puff (copy), Debris (copy), Sequence (copy), v6 (copy)
        local S, Stage = p53.S, p53.Stage

        local function backOut(p54) -- line: 889
            return 1 + 2.70158 * (p54 - 1) ^ 3 + 1.70158 * (p54 - 1) ^ 2
        end

        local FishBase = rawget(Stage, "FishBase")
        local v182 = if typeof(FishBase) == "CFrame" then FishBase.LookVector elseif not (p53.Fish and p53.Fish.Parent) then Vector3.new(1, 0, 0) else p53.Fish:GetPivot().LookVector
        local v183 = Vector3.new(v182.X, 0, v182.Z)
        local v184 = if v183.Magnitude > 0.01 then v183.Unit else Vector3.new(1, 0, 0)

        local function mouth() -- line: 902
            -- upvalues: p53 (copy), v184 (copy)
            local Fish = p53.Fish

            Fish = Fish and Fish.Parent and Fish.PrimaryPart

            local BaitAttachment = Fish and Fish:FindFirstChild("BaitAttachment")

            if BaitAttachment and BaitAttachment:IsA("Attachment") then
                return BaitAttachment.WorldPosition
            end

            return p53.Centre + v184 * p53.Length * 0.5
        end

        Stage:Tween(Stage.Tint, 0.25, {
            Value = v6
        })
        Stage:ShadowTo(Color3.new(0, 0, 0), 0.5, 0.2)
        p53.ShellTint(p53.Glow, 0.35)
        p53.Sound("Popping", 0.7, 0.35)

        for i = 1, 9 do
            p53.After(0 + math.random() * 0.7, function() -- line: 919
                -- upvalues: p53 (copy), S (copy), i (copy), FX (copy), waterRing (copy), puff (copy), Sequence (copy)
                local v185 = math.random() * 3.141592653589793 * 2
                local v186 = (0.4 + math.random() * 0.7000000000000001) * (p53.Length * 0.5 + 1.5)
                local v190 = Vector3.new(p53.Centre.X + math.cos(v185) * v186, p53.WaterY + 0.15, p53.Centre.Z + math.sin(v185) * v186)

                puff(p53, v190, {
                    Acceleration = Vector3.new(0, 4, 0),
                    Texture = FX.Bubble,
                    Color = p53.Glow,
                    Lifetime = NumberRange.new(0.4, 0.7),
                    Speed = NumberRange.new(1.5 * S, 3 * S),
                    SpreadAngle = Vector2.new(20, 20),
                    Rotation = NumberRange.new(0, 360),
                    Size = Sequence({
                        {
                            0,
                            0.15 * S
                        },
                        {
                            0.8,
                            0.35 * S
                        },
                        {
                            0.9,
                            0.55 * S
                        },
                        { 1, 0 }
                    }),
                    Transparency = Sequence({
                        { 0, 0.2 },
                        { 0.85, 0.25 },
                        { 1, 1 }
                    })
                }, math.random(2, 4), 0.8)
                waterRing(p53, v190, 0.2 * S, (1.2 + math.random() * 0.8) * S, 0.4, p53.Glow, 0.45)

                if i % 3 == 0 then
                    p53.Sound("BubblePop", 0.8 + math.random() * 0.34999999999999987, 0.3)
                end
            end)
        end

        local clone, v191, v192
        local MutationProps = Stage.Modules.World.PrefabFolder.Get("MutationProps")
        local ToxicBarrel = MutationProps and MutationProps:FindFirstChild("ToxicBarrel")

        if not (ToxicBarrel and ToxicBarrel:IsA("Model")) then
            warn("mutation_reveal_barrel_missing: MutationProps.ToxicBarrel")
        else
            local clone2 = ToxicBarrel:Clone()

            clone = clone2
            clone2.Name = "RevealBarrel"

            for _, v193 in ipairs(clone2:QueryDescendants("BasePart")) do
                v193.Anchored = true
                v193.CanCollide = false
                v193.CanQuery = false
                v193.CanTouch = false
                v193.CastShadow = false
            end

            local BoundingBox, BoundingBox2 = clone2:GetBoundingBox()

            clone2.WorldPivot = BoundingBox

            local v197 = math.clamp(p53.Height * 0.55, 1.1 * S, 2.4 * S)

            v192 = v197

            local v199 = clone2:GetScale() * v197 / math.max(BoundingBox2.Y, 0.001)

            v191 = v199
            clone2:ScaleTo(v199 * 0.3)
            clone2:PivotTo(CFrame.new(p53.WaterPos or p53.Centre) - Vector3.new(0, 50, 0))
            clone2.Parent = p53.Folder
        end

        p53.After(0.1, function() -- line: 967
            -- upvalues: p53 (copy), S (copy), v184 (copy), clone (ref), v191 (ref), v192 (ref), quadOut (copy), FX (copy), waterRing (copy), puff (copy), Sequence (copy)
            if not clone then
                return
            end

            local Fish = p53.Fish

            Fish = Fish and Fish.Parent and Fish.PrimaryPart

            local BaitAttachment = Fish and Fish:FindFirstChild("BaitAttachment")
            local v200 = (if not (BaitAttachment and BaitAttachment:IsA("Attachment")) then p53.Centre + v184 * p53.Length * 0.5 else BaitAttachment.WorldPosition) + v184 * (v192 * 0.5 + 0.7 * S)
            local v201 = Vector3.new(v200.X, p53.WaterY, v200.Z)

            waterRing(p53, v201, 0.3 * S, 2.4 * S, 0.5, p53.Glow, 0.3)
            puff(p53, v201 + Vector3.new(0, 0.2, 0), {
                Acceleration = Vector3.new(0, -40, 0),
                Texture = FX.Droplet,
                Color = p53.Glow,
                Lifetime = NumberRange.new(0.35, 0.6),
                Speed = NumberRange.new(5, 9),
                SpreadAngle = Vector2.new(35, 35),
                Size = NumberSequence.new(math.sqrt(S) * 0.3, 0.1),
                Transparency = Sequence({
                    { 0, 0.1 },
                    { 1, 1 }
                })
            }, 14, 0.7)
            p53.Sound("WaterPop", 0.8, 0.7)

            local v203 = math.random() * 3.141592653589793 * 2
            local v204 = v191 * 0.3

            local function setScale(p55) -- line: 988
                -- upvalues: v204 (ref), clone (ref), v191 (ref)
                local v206 = math.max(p55, v191 * 0.02)

                if not (math.abs(v206 - v204) > v191 * 0.004) then
                    return
                end

                v204 = v206
                clone:ScaleTo(v206)
            end

            p53.Loop(function(p56) -- line: 996
                -- upvalues: v203 (copy), v204 (ref), p53 (copy), S (copy), v184 (copy), clone (ref), v191 (ref), v192 (ref), quadOut (copy)
                if not clone.Parent then
                    return false
                end

                local Fish = p53.Fish

                Fish = Fish and Fish.Parent and Fish.PrimaryPart

                local BaitAttachment = Fish and Fish:FindFirstChild("BaitAttachment")
                local v208 = if not (BaitAttachment and BaitAttachment:IsA("Attachment")) then p53.Centre + v184 * p53.Length * 0.5 else BaitAttachment.WorldPosition
                local v209 = v208 + v184 * (v192 * 0.5 + 0.7 * S)
                local v212 = CFrame.Angles(0, v203 + p56 * 1.6, 0) * CFrame.Angles(math.sin(p56 * 5.5) * 0.13962634015954636 + 0.24434609527920614, 0, 0)

                if p56 < 0.34 then
                    local v213 = p56 / 0.34
                    local v215 = Vector3.new(v209.X, p53.WaterY - v192 * 0.6, v209.Z)
                    local v218 = math.max(v191 * (0.3 + 0.7 * quadOut(v213)), v191 * 0.02)

                    if math.abs(v218 - v204) > v191 * 0.004 then
                        v204 = v218
                        clone:ScaleTo(v218)
                    end

                    clone:PivotTo(CFrame.new(v215:Lerp(v209, 1 + 2.70158 * (v213 - 1) ^ 3 + 1.70158 * (v213 - 1) ^ 2)) * v212)
                elseif p56 < 0.45000000000000007 then
                    local v220 = v191
                    local v222 = math.max(v220, v191 * 0.02)

                    if math.abs(v222 - v204) > v191 * 0.004 then
                        v204 = v222
                        clone:ScaleTo(v222)
                    end

                    clone:PivotTo(CFrame.new(v209 + Vector3.new(0, math.sin((p56 - 0.34) * 9) * 0.12 * S, 0)) * v212)
                else
                    if not (p56 < 0.6000000000000001) then
                        clone:Destroy()

                        return false
                    end

                    local v226 = (p56 - 0.45000000000000007) / 0.15
                    local v229 = math.max(v191 * (1 - 0.95 * v226 * v226), v191 * 0.02)

                    if math.abs(v229 - v204) > v191 * 0.004 then
                        v204 = v229
                        clone:ScaleTo(v229)
                    end

                    clone:PivotTo(CFrame.new(v209:Lerp(v208, v226 * v226)) * v212 * CFrame.Angles(0, v226 * 4, 0))
                end

                return true
            end)
        end)
        p53.After(0.1, function() -- line: 1025
            -- upvalues: p53 (copy), S (copy), smooth (copy)
            p53.Motion({
                Kind = "Custom",
                Duration = 0.6,
                Fn = function(_, p58) -- Fn | line: 1029
                    -- upvalues: S (copy), smooth (copy)
                    local v231 = smooth(p58 / 0.4)

                    return math.sin(p58 * 3.141592653589793 * 2 * 1.6) * 0.1 * S * (1 - v231), 0, 0, -0.05 * v231, 0
                end
            })
        end)
        p53.After(0.55, function() -- line: 1038
            -- upvalues: p53 (copy), smooth (copy), quadOut (copy)
            p53.Sound("Swoosh", 0.75, 0.5)
            p53.After(0.08, function() -- line: 1040
                -- upvalues: p53 (copy)
                p53.Sound("Eat", 0.85, 0.9)
            end)
            p53.Motion({
                Kind = "Custom",
                Duration = 1,
                Fn = function(_, p60) -- Fn | line: 1048
                    -- upvalues: smooth (copy), quadOut (copy)
                    if p60 < 0.07 then
                        return 0, 0, 0, -0.05 - 0.04 * smooth(p60 / 0.07), 0
                    end

                    if p60 < 0.22 then
                        local v233 = quadOut((p60 - 0.07) / 0.15)

                        return 0, 0.12 * v233, 0, -0.09 + 0.25 * v233, 0
                    end

                    local v234 = p60 - 0.22
                    local v236 = math.exp(-v234 * 4.2)
                    local v238 = math.cos(v234 * 3.141592653589793 * 2 * 4.2) * 0.16 * v236

                    return 0, v236 * 0.12, 0, v238, 0
                end
            })
        end)
        p53.After(0.77, function() -- line: 1064
            -- upvalues: p53 (copy), S (copy), Stage (copy), v184 (copy), burstEmitter (copy), ghostPart (copy), FX (copy), Debris (copy), Sequence (copy)
            p53.ShellTo(p53.Glow, 0.04, 0.3)
            p53.Attach()
            p53.Answer()
            p53.Flash(p53.Color, 0.35, 0.35)
            p53.Burst(p53.Level, p53.Color, {
                SparkAccel = Vector3.new(0, -30, 0),
                StarColor = Color3.fromRGB(225, 255, 170)
            })
            p53.Shafts(true, 1.4)
            p53.Ripple(true, 2)
            Stage:Splash(0.8)
            Stage:ShadowTo(Color3.new(0, 0, 0), 0.65, 0.3)
            p53.Flood(0.05)
            p53.Sound("Magical_Pop", 0.9, 0.8)
            p53.Sound("BubblePop", 0.7, 0.8)

            if p53.Rare then
                p53.Sound("CatchSecret", 1, 0.8)
            end

            local Fish = p53.Fish

            Fish = Fish and Fish.Parent and Fish.PrimaryPart

            local BaitAttachment = Fish and Fish:FindFirstChild("BaitAttachment")
            local v239 = if not (BaitAttachment and BaitAttachment:IsA("Attachment")) then p53.Centre + v184 * p53.Length * 0.5 else BaitAttachment.WorldPosition
            local v240 = ghostPart("Belch", v239, p53.Folder)
            local Attachment = Instance.new("Attachment")

            Attachment.Parent = v240

            local Unit = (v184 + Vector3.new(0, 1.3, 0)).Unit
            local v241 = Unit:Cross((Vector3.new(0, 1, 0)))

            Attachment.WorldCFrame = CFrame.fromMatrix(v239, if v241.Magnitude > 0.01 then v241.Unit else Vector3.new(1, 0, 0), Unit)
            burstEmitter(Attachment, {
                Drag = 3,
                Texture = FX.Bubble,
                Color = ColorSequence.new(Color3.fromRGB(225, 255, 170), p53.Color),
                Lifetime = NumberRange.new(0.7, 1.2),
                Speed = NumberRange.new(5 * S, 10 * S),
                SpreadAngle = Vector2.new(28, 28),
                Acceleration = Vector3.new(0, 6 * S, 0),
                Rotation = NumberRange.new(0, 360),
                Size = Sequence({
                    {
                        0,
                        0.25 * S
                    },
                    {
                        0.8,
                        0.5 * S
                    },
                    {
                        0.9,
                        0.8 * S
                    },
                    { 1, 0 }
                }),
                Transparency = Sequence({
                    { 0, 0.1 },
                    { 0.85, 0.2 },
                    { 1, 1 }
                })
            }):Emit(22)
            Debris:AddItem(v240, 1.6)

            local t34 = {
                Acceleration = Vector3.new(0, -26, 0),
                Drag = 0.5,
                Texture = FX.Droplet,
                Color = p53.Color,
                Lifetime = NumberRange.new(0.5, 0.9),
                Speed = NumberRange.new(0.5, 2),
                Size = Sequence({
                    {
                        0,
                        math.sqrt(S) * 0.2
                    },
                    {
                        0.3,
                        math.sqrt(S) * 0.38
                    },
                    { 1, 0.1 }
                }),
                Transparency = Sequence({
                    { 0, 0.05 },
                    { 1, 1 }
                })
            }
            local Fish2 = p53.Fish
            local v243 = Fish2 and Fish2.PrimaryPart
            local Attachment2, v244

            if v243 then
                Attachment2 = Instance.new("Attachment")
                Attachment2.Name = "RevealBody"
                Attachment2.Parent = v243
                v244 = burstEmitter(Attachment2, t34)
            end

            if v244 then
                v244:Emit(24)

                local After = p53.After
                local v245 = v244

                After(0.18, function() -- line: 1116
                    -- upvalues: v245 (copy)
                    if v245.Parent then
                        v245:Emit(14)
                    end
                end)
                p53.After(0.4, function() -- line: 1121
                    -- upvalues: v245 (copy)
                    if v245.Parent then
                        v245:Emit(8)
                    end
                end)
                Debris:AddItem(Attachment2, 1.6)
            end

            p53.After(0.45, function() -- line: 1128
                -- upvalues: p53 (copy)
                p53.Sound("WaterDrop", 1.1, 0.5)
                p53.Ripple(false, 1)
            end)
        end)
    end

    Styles.Electro = function(p61) -- line: 1139
        -- upvalues: burstEmitter (copy), ghostPart (copy), bolt (copy), flashAway (copy), smooth (copy), quadOut (copy), FX (copy), Debris (copy), Sequence (copy), v1 (copy), v3 (copy)
        local S, Stage = p61.S, p61.Stage
        local v247 = p61.Centre + Vector3.new(0, p61.Height * 0.5, 0)
        local v249 = p61.Centre + Vector3.new(0, p61.Height * 0.5 + 5.5 + S, 0)

        Stage:Tween(Stage.Tint, 0.2, {
            Value = v3
        })
        Stage:ShadowTo(Color3.new(0, 0, 0), 0.5, 0.2)

        local v250 = ghostPart("Cloud", v249, p61.Folder)
        local Attachment = Instance.new("Attachment")

        Attachment.Parent = v250

        local v251 = burstEmitter(Attachment, {
            Rate = 40,
            Enabled = true,
            LightEmission = 0,
            LightInfluence = 0.5,
            Texture = FX.Smoke,
            Color = Color3.fromRGB(62, 68, 86),
            Lifetime = NumberRange.new(0.9, 1.3),
            Speed = NumberRange.new(0.5, 1.5),
            Rotation = NumberRange.new(0, 360),
            Size = Sequence({
                {
                    0,
                    4 * S
                },
                {
                    0.5,
                    6 * S
                },
                {
                    1,
                    3 * S
                }
            }),
            Transparency = Sequence({
                { 0, 0.5 },
                { 1, 1 }
            })
        })
        local PointLight = Instance.new("PointLight")

        PointLight.Color = p61.Glow
        PointLight.Brightness = 0
        PointLight.Range = 14
        PointLight.Shadows = false
        PointLight.Parent = v250
        p61.Sound("Wind", 0.8, 0.3)
        p61.After(0.02, function() -- line: 1172
            -- upvalues: p61 (copy)
            p61.Sound("Zap", 0.95, 0.9)
        end)

        local function crackle(p62, p63, p64, p65, p66) -- line: 1176
            -- upvalues: p61 (copy), S (copy), bolt (copy), flashAway (copy)
            local v255 = Vector3.new(math.random() - 0.5, math.random() * 0.6, math.random() - 0.5)
            local v256 = if v255.Magnitude > 0.05 then v255.Unit else Vector3.new(0, 1, 0)

            flashAway(bolt(p61.Folder, p62, p62 + v256 * p63, p64, p66 or math.sqrt(S) * 0.08, 0.35, 4), p65 or 0.05)
        end

        local function bodyPoint() -- line: 1181
            -- upvalues: p61 (copy)
            local Fish = p61.Fish
            local BoundingBox, BoundingBox2

            if not (Fish and Fish.Parent) then
                BoundingBox = CFrame.new(p61.Centre)
                BoundingBox2 = Vector3.new(p61.Length, p61.Height, p61.Width)
            else
                BoundingBox, BoundingBox2 = Fish:GetBoundingBox()
            end

            return BoundingBox.Position + Vector3.new((-0.5 + math.random() * 1) * BoundingBox2.X, (-0.5 + math.random() * 1) * BoundingBox2.Y, (-0.5 + math.random() * 1) * BoundingBox2.Z)
        end

        for i = 0, 3 do
            p61.After(i * 0.085, function() -- line: 1192
                -- upvalues: p61 (copy), S (copy), PointLight (copy), crackle (copy), bodyPoint (copy), i (copy), v1 (copy)
                crackle(bodyPoint(), (0.6 + math.random() * 0.7000000000000001) * S, p61.Glow, 0.05)
                p61.Sound("Tick", 1.6 + math.random() * 0.7999999999999998, 0.3)

                if math.random() < 0.6 then
                    PointLight.Brightness = 0.5 + math.random() * 0.4
                else
                    PointLight.Brightness = 0
                end

                p61.ShellTint(if i % 2 == 0 then p61.Glow else v1, 0.05)
            end)
        end

        local t36 = {}
        local v264 = v249 + Vector3.new(-2 + math.random() * 4, -1, -2 + math.random() * 4)
        local v265 = v247 + Vector3.new(0, 0.6, 0)

        p61.After(0.14, function() -- line: 1203
            -- upvalues: p61 (copy), S (copy), v247 (copy), t36 (copy), v264 (copy), v265 (copy), bolt (copy), v1 (copy)
            local t37 = {}

            t37[1] = v264

            for i = 1, 5 do
                p61.After((i - 1) * 0.045, function() -- line: 1206
                    -- upvalues: t37 (copy), i (copy), p61 (copy), S (copy), v247 (copy), t36 (copy), v265 (copy), bolt (copy), v1 (copy)
                    local v269 = t37[1]:Lerp(v265, i / 5) + Vector3.new(-1.1 + math.random() * 2.2, 0, -1.1 + math.random() * 2.2)

                    if i == 5 then
                        v269 = v265
                    end

                    local v272 = bolt(p61.Folder, t37[1], v269, p61.Glow:Lerp(Color3.new(), 0.3), math.sqrt(S) * 0.12, 0.35, 3)

                    for _, child in ipairs(v272:GetChildren()) do
                        child.Transparency = 0.35
                    end

                    table.insert(t36, v272)
                    p61.Sound("Tick", i * 0.12 + 0.9, 0.32)
                    t37[1] = v269

                    if i ~= 5 then
                        return
                    end

                    table.insert(t36, bolt(p61.Folder, v247 - Vector3.new(0, p61.Height * 0.1, 0), v265, v1, math.sqrt(S) * 0.08, 0.2, 2))
                end)
            end
        end)
        p61.After(0.4, function() -- line: 1225
            -- upvalues: p61 (copy), S (copy), Stage (copy), v251 (copy), PointLight (copy), crackle (copy), bodyPoint (copy), t36 (copy), v264 (copy), burstEmitter (copy), bolt (copy), flashAway (copy), smooth (copy), quadOut (copy), FX (copy), Debris (copy), Sequence (copy), v1 (copy)
            for _, v276 in ipairs(t36) do
                for _, child in ipairs(v276:GetChildren()) do
                    if child:IsA("BasePart") then
                        child.Color = v1
                        child.Transparency = 0
                    end
                end

                flashAway(v276, 0.05)
            end

            flashAway(bolt(p61.Folder, v264, p61.Centre, p61.Glow, math.sqrt(S) * 0.55, 1.2, 7), 0.09)

            local v277 = v264:Lerp(p61.Centre, 0.45)

            flashAway(bolt(p61.Folder, v277, v277 + Vector3.new((if math.random() < 0.5 then -1 else 1) * (4 + math.random() * 3), -6, -2 + math.random() * 4), p61.Glow, math.sqrt(S) * 0.2, 0.7, 5), 0.05)
            p61.After(0.13, function() -- line: 1238
                -- upvalues: p61 (copy), S (copy), v264 (copy), bolt (copy), flashAway (copy), v1 (copy)
                flashAway(bolt(p61.Folder, v264, p61.Centre, v1, math.sqrt(S) * 0.26, 0.9, 7), 0.05)
            end)
            PointLight.Brightness = 1.2
            PointLight.Range = 16
            p61.Loop(function(p67) -- line: 1243
                -- upvalues: PointLight (copy)
                if p67 > 0.42 then
                    PointLight.Brightness = 0

                    return false
                end

                PointLight.Brightness = if math.random() < 0.55 then 1.2 - p67 * 2.2 else 0

                return true
            end)
            v251.Enabled = false
            p61.ShellTo(v1, 0.05, 0.16)
            p61.Attach()
            p61.Answer()
            p61.Flash(v1, 0, 0.3)
            p61.Motion({
                Kind = "Custom",
                Duration = 0.62,
                Fn = function(_, p69) -- Fn | line: 1260
                    -- upvalues: smooth (copy), quadOut (copy)
                    local v282 = if p69 < 0.045 then -0.08 * smooth((math.min(p69 / 0.03, 1))) elseif p69 < 0.09 then -0.08 + 0.14 * smooth((p69 - 0.045) / 0.045) else 0.06 * (1 - quadOut((math.min((p69 - 0.09) / 0.16, 1))))

                    return 0, 0, 6.283185307179586 * quadOut((math.clamp((p69 - 0.2) / 0.4, 0, 1))), v282, 0
                end
            })
            p61.Burst(p61.Level, p61.Color, {
                SparkSpin = 1100,
                SparkDrag = 4,
                StreakSpeed = 1.35,
                StarColor = v1
            })
            p61.Shafts(true, 1.6)
            p61.Ripple(true, 1)
            p61.After(0.16, function() -- line: 1280
                -- upvalues: p61 (copy)
                p61.Ripple(true, 1)
            end)
            p61.Stage:Splash(0.9)
            Stage:ShadowTo(Color3.new(0, 0, 0), 0.65, 0.3)
            p61.Sound("Magic_Explosion", 1.6, 0.6)

            if p61.Rare then
                p61.Sound("CatchSecret", 1, 0.8)
            end

            p61.After(0.06, function() -- line: 1289
                -- upvalues: p61 (copy)
                p61.Sound("Thunder", 1.35, 0.5)
            end)
            p61.Flood(0.12)

            for i = 1, 7 do
                p61.After(0.08 + i * (0.05 + math.random() * 0.039999999999999994), function() -- line: 1295
                    -- upvalues: i (copy), p61 (copy), S (copy), crackle (copy), bodyPoint (copy), v1 (copy)
                    crackle(bodyPoint(), (0.7 + math.random() * 0.7) * S, if math.random() < 0.5 then v1 else p61.Glow, 0.04)

                    if i % 3 == 0 then
                        p61.Sound("Tick", 2.2 + math.random() * 0.5999999999999996, 0.2)
                    end
                end)
            end

            p61.After(0.3, function() -- line: 1302
                -- upvalues: p61 (copy), S (copy), burstEmitter (copy), FX (copy), Debris (copy), Sequence (copy)
                local t38 = {
                    Acceleration = Vector3.new(0, 3, 0),
                    Drag = 1,
                    LightEmission = 0,
                    LightInfluence = 0.4,
                    Texture = FX.Smoke,
                    Color = Color3.fromRGB(205, 210, 222),
                    Lifetime = NumberRange.new(0.8, 1.3),
                    Speed = NumberRange.new(1.5, 3),
                    SpreadAngle = Vector2.new(40, 40),
                    Size = Sequence({
                        {
                            0,
                            0.4 * S
                        },
                        {
                            1,
                            1.5 * S
                        }
                    }),
                    Transparency = Sequence({
                        { 0, 0.55 },
                        { 1, 1 }
                    })
                }
                local Fish = p61.Fish
                local v289 = Fish and Fish.PrimaryPart
                local v290

                if v289 then
                    local Attachment = Instance.new("Attachment")

                    Attachment.Name = "RevealBody"
                    Attachment.Parent = v289
                    v290 = burstEmitter(Attachment, t38)
                end

                if v290 then
                    v290:Emit(14)
                    p61.After(0.3, function() -- line: 1318
                        -- upvalues: v290 (ref)
                        if v290.Parent then
                            v290:Emit(7)
                        end
                    end)
                    Debris:AddItem(v290, 1.8)
                end
            end)
        end)
    end

    Styles.Diamond = function(p70) -- line: 1334
        -- upvalues: smooth (copy), quadOut (copy), FX (copy), wipe (copy), ghostFish (copy), setGhostTransparency (copy), lightBar (copy), puff (copy), Sequence (copy), v1 (copy), t1 (copy)
        local S, Fish = p70.S, p70.Fish
        local v291 = if Fish then Fish:GetPivot() else CFrame.new(p70.Centre)

        puff(p70, v291.Position + v291.LookVector * p70.Length * 0.38 + Vector3.new(0, p70.Height * 0.25, 0), {
            ZOffset = 0.5,
            Texture = FX.Starburst2,
            Color = v1,
            Lifetime = NumberRange.new(0.4),
            Rotation = NumberRange.new(0, 360),
            Size = Sequence({
                { 0, 0 },
                {
                    0.25,
                    2.4 * S
                },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0 },
                { 1, 1 }
            })
        }, 1, 0.5)
        p70.Sound("Bell", 2.1, 0.5)
        p70.ShellTint(v1, 0.05)
        p70.Sound("Growth", 1.1, 0.35)

        local t39 = {}
        local v295 = p70.Length * 0.6 + 1.2

        for i = 1, 4 do
            local v296 = ghostFish(p70, p70.Glow)

            if v296 then
                v296:ScaleTo(v296:GetScale() * (0.8 + math.random() * 0.1499999999999999))

                local v297 = (i - 1) * 1.5707963267948966 + (-0.35 + math.random() * 0.7)

                table.insert(t39, {
                    Draw = 1,
                    Alive = true,
                    Model = v296,
                    Angle = v297,
                    Radius = v295 * (0.9 + math.random() * 0.29999999999999993),
                    Height = (-0.4 + math.random() * 1.2000000000000002) * p70.Height,
                    Yaw = math.random() * 3.141592653589793 * 2,
                    Roll = -0.25 + math.random() * 0.5
                })
                p70.After(i * 0.07 + 0.04, function() -- line: 1370
                    -- upvalues: p70 (copy), v296 (copy), v297 (copy), i (copy), setGhostTransparency (copy), lightBar (copy)
                    setGhostTransparency(v296, 0.55, 0.22)
                    p70.Sound("Tick", i * 0.13 + 2, 0.3)
                    lightBar(p70, p70.Centre, Vector3.new(math.cos(v297), 0, (math.sin(v297))), p70.Glow, 6, 14)
                end)
            end
        end

        local n3 = 0.9
        local n4 = 0

        p70.Loop(function(p71) -- line: 1379
            -- upvalues: p70 (copy), t39 (copy), n3 (ref), n4 (ref)
            local v300 = p71 * n3
            local v301 = false

            for _, v302 in ipairs(t39) do
                if v302.Alive and v302.Model.Parent then
                    local v303 = v302.Angle + v300
                    local v304 = v302.Radius * n4 * v302.Draw
                    local v308 = p70.Centre + Vector3.new(math.cos(v303) * v304, v302.Height * n4 * v302.Draw, math.sin(v303) * v304)

                    v301 = true
                    v302.Model:PivotTo(CFrame.new(v308) * CFrame.Angles(0, v302.Yaw + v300 * 0.7, v302.Roll))
                end
            end

            return v301
        end)
        p70.Loop(function(p72) -- line: 1393
            -- upvalues: n4 (ref), smooth (copy)
            n4 = smooth((math.min(p72 / 0.32, 1)))

            return p72 < 0.32
        end)
        p70.Motion({
            Kind = "Custom",
            Duration = 0.9,
            Fn = function(_, p74) -- Fn | line: 1401
                return 0, 0, 0, math.sin(p74 * 3.141592653589793 * 9) * 0.02 * math.min(p74 / 0.5, 1), 0
            end
        })
        p70.After(0.44, function() -- line: 1408
            -- upvalues: p70 (copy), S (copy), t39 (copy), n3 (ref), FX (copy), lightBar (copy), puff (copy), Sequence (copy), v1 (copy), t1 (copy)
            n3 = 0.4

            for v313, v314 in ipairs(t39) do
                p70.After((v313 - 1) * 0.07, function() -- line: 1411
                    -- upvalues: v313 (copy), v314 (copy), p70 (copy), S (copy), FX (copy), lightBar (copy), puff (copy), Sequence (copy), v1 (copy), t1 (copy)
                    local elapsed = os.clock()

                    p70.Loop(function() -- line: 1413
                        -- upvalues: elapsed (copy), v313 (copy), v314 (copy), p70 (copy), S (copy), FX (copy), lightBar (copy), puff (copy), Sequence (copy), v1 (copy), t1 (copy)
                        local v316 = math.min((os.clock() - elapsed) / 0.12, 1)

                        v314.Draw = 1 - v316 * v316

                        if v316 >= 1 then
                            v314.Alive = false

                            if v314.Model.Parent then
                                local v317 = v314.Model:GetPivot().Position - p70.Centre
                                local v318 = Vector3.new(v317.X, 0, v317.Z)
                                local v319 = if v318.Magnitude > 0.05 then v318.Unit else Vector3.new(1, 0, 0)

                                v314.Model:Destroy()
                                puff(p70, p70.Centre + Vector3.new(0, p70.Height * 0.2, 0), {
                                    ZOffset = 0.6,
                                    Texture = FX.Starburst2,
                                    Color = v1,
                                    Lifetime = NumberRange.new(0.3),
                                    Rotation = NumberRange.new(0, 360),
                                    Size = Sequence({
                                        { 0, 0 },
                                        {
                                            0.2,
                                            3 + 1.5 * S
                                        },
                                        { 1, 0 }
                                    }),
                                    Transparency = Sequence({
                                        { 0, 0 },
                                        { 1, 1 }
                                    })
                                }, 1, 0.4)
                                p70.ShellTint(t1[v313], 0.05)
                                lightBar(p70, p70.Centre, v319, t1[v313], 9, 20)
                                p70.Sound("Tick", 2.3 + v313 * 0.12, 0.4)
                            end

                            return false
                        end

                        return true
                    end)
                end)
            end
        end)
        p70.After(0.8, function() -- line: 1444
            -- upvalues: p70 (copy), S (copy), quadOut (copy), FX (copy), wipe (copy), lightBar (copy), puff (copy), Sequence (copy), v1 (copy), t1 (copy)
            wipe(p70, {
                Direction = "Down",
                Duration = 0.2,
                Thickness = 0.22,
                Color = v1,
                SparkColor = p70.Glow,
                Ease = function(p75) -- Ease | line: 1451
                    return p75
                end,
                OnDone = function() -- OnDone | line: 1454
                    -- upvalues: p70 (copy)
                    p70.Attach()
                end
            })
            p70.Answer()
            p70.Flash(v1, 0.1, 0.3)
            p70.Burst(p70.Level, p70.Color, {
                SparkSpin = 900,
                SparkDrag = 4,
                StreakSpeed = 1.25,
                StarColor = v1
            })

            for _, v321 in ipairs({
                    t1[1],
                    t1[3],
                    t1[5]
                }) do
                puff(p70, p70.Centre, {
                    Drag = 4,
                    Texture = FX.Streak,
                    Color = v321,
                    Lifetime = NumberRange.new(0.5, 0.8),
                    Speed = NumberRange.new(16, 30),
                    SpreadAngle = Vector2.new(70, 70),
                    Orientation = Enum.ParticleOrientation.VelocityParallel,
                    Squash = Sequence({
                        { 0, 0.5 },
                        { 1, 3 }
                    }),
                    Size = Sequence({
                        {
                            0, 0.2
                        },
                        {
                            0.3,
                            math.sqrt(S) * 1.4
                        },
                        { 1, 0 }
                    }),
                    Transparency = Sequence({
                        { 0, 0.1 },
                        { 1, 1 }
                    })
                }, 9, 1)
            end

            lightBar(p70, p70.Centre, Vector3.new(math.random() - 0.5, 0, math.random() - 0.5), t1[6], 8, 18)
            p70.Shafts(true, 1.6)
            p70.Ripple(true, 2)
            p70.Stage:Splash(0.8)
            p70.Flood(0)
            p70.Sound("Magic_Explosion", 1.5, 0.8)
            p70.Sound("Bell", 1.5, 0.55)

            if p70.Rare then
                p70.Sound("CatchSecret", 1, 0.8)
            end

            p70.Motion({
                Kind = "Custom",
                Duration = 0.55,
                Fn = function(p76) -- Fn | line: 1488
                    -- upvalues: quadOut (copy)
                    local v325 = 0.1 * (1 - quadOut((math.min(p76 / 0.5, 1))))

                    return 0, 0, 6.283185307179586 * quadOut(p76), v325, 0
                end
            })
        end)

        for i = 1, 3 do
            p70.After((i - 1) * 0.16 + 1.02, function() -- line: 1496
                -- upvalues: p70 (copy), S (copy), i (copy), FX (copy), puff (copy), Sequence (copy), v1 (copy)
                puff(p70, p70.Centre + Vector3.new(0, p70.Height * 0.55 * ((i - 2) * 0.6), 0), {
                    ZOffset = 0.8,
                    Texture = FX.Glint,
                    Color = v1,
                    Lifetime = NumberRange.new(0.4, 0.6),
                    Speed = NumberRange.new(0.3, 1.2),
                    Size = Sequence({
                        {
                            0, 0
                        },
                        {
                            0.3,
                            math.sqrt(S) * 0.9
                        },
                        { 1, 0 }
                    })
                }, 4, 0.8)
                p70.Sound("Bell", i * 0.25 + 1.6, 0.4)
            end)
        end
    end

    Styles.Bloodlit = function(p77) -- line: 1515
        -- upvalues: burstEmitter (copy), ghostPart (copy), fxPart (copy), smooth (copy), FX (copy), waterRing (copy), Debris (copy), TweenService (copy), Sequence (copy), v1 (copy), v5 (copy)
        local S, Stage = p77.S, p77.Stage
        local Dealer = Stage.Dealer
        local v328 = Color3.fromRGB(214, 60, 60)
        local v329 = 1.6 * S + 0.6

        p77.Sound("Magic_Explosion", 0.32, 0.55)
        p77.After(0.2, function() -- line: 1523
            -- upvalues: p77 (copy)
            p77.Sound("Bloodmoon", 1, 0.5)
        end)
        p77.ShellTint(v328, 0.1)
        p77.After(0.1, function() -- line: 1527
            -- upvalues: p77 (copy), v1 (copy)
            p77.ShellTint(v1, 0.3)
        end)
        Stage:Tween(Stage.Tint, 0.6, {
            Value = v5
        }, Enum.EasingStyle.Sine)
        Dealer:Grade({
            Saturation = -0.1,
            Brightness = 0,
            TintColor = Color3.fromRGB(255, 180, 174)
        }, 0.5)

        local v330 = Dealer:CameraAnchor()
        local v331 = if v330 then -(v330.Position - p77.Centre) else Vector3.new(0, 0, 1)
        local v332 = Vector3.new(v331.X, 0, v331.Z)
        local v333 = if v332.Magnitude > 0.01 then v332.Unit else Vector3.new(0, 0, 1)
        local v334 = 6.5 + 1.6 * S
        local v337 = p77.Centre + v333 * 15 + Vector3.new(0, 9 + 1.5 * S + p77.Height * 0.5, 0)
        local v338 = ghostPart("Moon", v337 - Vector3.new(0, 4, 0), p77.Folder)
        local Attachment = Instance.new("Attachment")

        Attachment.Parent = v338

        local v339 = burstEmitter(Attachment, {
            Rate = 10,
            Enabled = true,
            LockedToPart = true,
            Color = Color3.fromRGB(200, 28, 30),
            Lifetime = NumberRange.new(0.9, 1.1),
            Size = NumberSequence.new(v334),
            Transparency = Sequence({
                { 0, 1 },
                { 0.2, 0.42 },
                { 0.8, 0.42 },
                { 1, 1 }
            })
        })
        local v340 = burstEmitter(Attachment, {
            Rate = 10,
            Enabled = true,
            LightEmission = 0,
            ZOffset = 0.3,
            LockedToPart = true,
            Color = Color3.fromRGB(70, 8, 14),
            Lifetime = NumberRange.new(0.9, 1.1),
            Size = NumberSequence.new(v334 * 0.62),
            Transparency = Sequence({
                { 0, 1 },
                { 0.2, 0.55 },
                { 0.8, 0.55 },
                { 1, 1 }
            })
        })
        local v341 = burstEmitter(Attachment, {
            Rate = 4,
            Enabled = true,
            ZOffset = -0.5,
            LockedToPart = true,
            Texture = FX.Ring,
            Color = p77.Glow,
            Lifetime = NumberRange.new(1.2),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-12, 12),
            Size = NumberSequence.new(v334 * 1.35),
            Transparency = Sequence({
                { 0, 1 },
                { 0.3, 0.75 },
                { 1, 1 }
            })
        })
        local t45 = {
            Position = v337
        }
        local Sine = Enum.EasingStyle.Sine

        TweenService:Create(v338, TweenInfo.new(0.6, Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t45):Play()

        local v343 = ghostPart("Rite", Vector3.new(p77.Centre.X, p77.WaterY + 0.15, p77.Centre.Z), p77.Folder)
        local Attachment2 = Instance.new("Attachment")

        Attachment2.Parent = v343

        local t46 = {
            burstEmitter(Attachment2, {
                Rate = 4,
                Enabled = true,
                Texture = FX.Ring,
                Color = v328,
                Lifetime = NumberRange.new(1),
                Speed = NumberRange.new(0.25),
                SpreadAngle = Vector2.new(0, 0),
                Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(30, 30),
                Size = NumberSequence.new(p77.Length * 1.1 + 2),
                Transparency = Sequence({
                    { 0, 1 },
                    { 0.25, 0.45 },
                    { 0.75, 0.45 },
                    { 1, 1 }
                })
            }),
            burstEmitter(Attachment2, {
                Rate = 4,
                Enabled = true,
                Texture = FX.Ring,
                Color = p77.Info.SecondaryColor,
                Lifetime = NumberRange.new(1),
                Speed = NumberRange.new(0.25),
                SpreadAngle = Vector2.new(0, 0),
                Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-22, -22),
                Size = NumberSequence.new(p77.Length * 1.6 + 3),
                Transparency = Sequence({
                    { 0, 1 },
                    { 0.25, 0.62 },
                    { 0.75, 0.62 },
                    { 1, 1 }
                })
            }),
            (burstEmitter(Attachment2, {
                Rate = 16,
                Enabled = true,
                Acceleration = Vector3.new(0, 4, 0),
                LightEmission = 0.6,
                Color = ColorSequence.new(p77.Info.PrimaryColor, v328),
                Lifetime = NumberRange.new(1, 1.5),
                Speed = NumberRange.new(2, 4),
                SpreadAngle = Vector2.new(60, 60),
                Size = NumberSequence.new(0.22 * S, 0.05),
                Transparency = Sequence({
                    { 0, 0.2 },
                    { 1, 1 }
                })
            }))
        }
        local n5 = -1

        local function beat(p78) -- line: 1623
            -- upvalues: p77 (copy), v328 (copy), v339 (copy), v341 (copy), n5 (ref), waterRing (copy), v1 (copy)
            n5 = os.clock()
            p77.ShellTint(v328, 0.08)
            p77.After(0.08, function() -- line: 1626
                -- upvalues: p77 (copy), v1 (copy)
                p77.ShellTint(v1, 0.3)
            end)
            p77.Flash(v328, 0.35, 0.35)
            waterRing(p77, p77.Centre, p77.Length * 0.4, (p77.Length * 1.3 + 3) * p78, 0.45, v328, 0.35)
            v339:Emit(3)
            v341:Emit(1)
            p77.Sound("Magic_Explosion", 0.34, 0.4 + 0.15 * p78)
        end

        for v344, v345 in ipairs({ 0.08, 0.36, 0.58 }) do
            p77.After(v345, function() -- line: 1636
                -- upvalues: beat (copy), v344 (copy)
                beat(0.9 + v344 * 0.1)
            end)
        end

        for i = 1, 3 do
            p77.After((i - 1) * 0.08 + 0.68, function() -- line: 1641
                -- upvalues: beat (copy)
                beat(0.7)
            end)
        end

        local elapsed = os.clock()

        local function tremor() -- line: 1649
            -- upvalues: elapsed (copy)
            local v346 = os.clock() - elapsed

            return (math.sin(v346 * 21) + math.sin(v346 * 33.7)) * 0.014
        end

        p77.Motion({
            Kind = "Custom",
            Duration = 0.95,
            Fn = function(p79) -- Fn | line: 1656
                -- upvalues: v329 (copy), n5 (ref), elapsed (copy), smooth (copy)
                local v350 = os.clock() - n5
                local v351 = if v350 < 0.04 then smooth(v350 / 0.04) else math.max(0, 1 - (v350 - 0.04) / 0.26)
                local v354 = smooth((math.min(p79 / 0.9, 1))) * v329
                local v355 = os.clock() - elapsed

                return v354 + (math.sin(v355 * 21) + math.sin(v355 * 33.7)) * 0.014, 0, 0, v351 * v351 * 0.09, 0
            end
        })
        p77.After(0.92, function() -- line: 1667
            -- upvalues: p77 (copy), Stage (copy), Dealer (copy), v329 (copy), v339 (copy), v340 (copy), v341 (copy), t46 (copy), elapsed (copy), Sequence (copy)
            v339.Rate = 0
            v340.Rate = 0
            v341.Color = ColorSequence.new(Color3.fromRGB(255, 200, 190))
            v341.Transparency = Sequence({
                { 0, 1 },
                { 0.15, 0.2 },
                { 0.8, 0.3 },
                { 1, 1 }
            })
            v341.Rate = 8
            v341:Emit(2)

            for _, v359 in ipairs(t46) do
                v359.Enabled = false
            end

            Dealer:Grade({
                Saturation = -0.3,
                Brightness = -0.06,
                TintColor = Color3.fromRGB(225, 150, 150)
            }, 0.2)
            p77.ShellTint(Color3.fromRGB(40, 0, 6), 0.15)
            Stage.BubbleTarget = 0
            Stage.DripTarget = 0
            Stage.MistTarget = 0
            Stage.ShaftTarget = 0
            Stage.GlowTarget = 0.3
            p77.Motion({
                Kind = "Custom",
                Duration = 0.45,
                Fn = function() -- Fn | line: 1689
                    -- upvalues: v329 (copy), elapsed (copy)
                    local v360 = os.clock() - elapsed

                    return v329 + (math.sin(v360 * 21) + math.sin(v360 * 33.7)) * 0.014, 0, 0, 0, 0
                end
            })
        end)
        p77.After(1.22, function() -- line: 1694
            -- upvalues: p77 (copy), S (copy), Stage (copy), Dealer (copy), v328 (copy), v329 (copy), v338 (copy), v341 (copy), fxPart (copy), smooth (copy), waterRing (copy), Debris (copy), TweenService (copy), v1 (copy)
            p77.ShellTo(v328, 0.06, 0.2)
            p77.Attach()
            p77.Motion({
                Kind = "Custom",
                Duration = 0.62,
                Fn = function(_, p81) -- Fn | line: 1700
                    -- upvalues: v329 (copy), smooth (copy)
                    if p81 < 0.13 then
                        local v364 = (p81 / 0.13) ^ 2

                        return v329 * (1 - v364), -0.24434609527920614 * v364, 0, 0.04, 0
                    end

                    local v365 = (p81 - 0.13) / 0.49
                    local v367 = smooth((math.min((p81 - 0.13) / 0.05, 1)))

                    return 0, -0.24434609527920614 * (1 - smooth((math.min((p81 - 0.13) / 0.16, 1)))), 0, 0.04 + (-0.12 * (1 - v365) * (1 - v365) + math.sin(math.min(v365 * 1.4, 1) * 3.141592653589793) * 0.05 - 0.04) * v367, 0
                end,
                OnDone = function() -- OnDone | line: 1716
                    -- upvalues: p77 (copy)
                    p77.Flood(0)
                end
            })
            p77.After(0.13, function() -- line: 1720
                -- upvalues: p77 (copy), S (copy), Stage (copy), Dealer (copy), v328 (copy), fxPart (copy), waterRing (copy), v1 (copy)
                p77.Answer()
                p77.Burst(p77.Level, v328, {
                    SparkAccel = Vector3.new(0, -40, 0),
                    SparkDrag = 1.2,
                    SparkSpin = 200,
                    StreakSpeed = 0.9,
                    StreakAccel = Vector3.new(0, -25, 0),
                    StarColor = Color3.fromRGB(255, 120, 110)
                })
                p77.Shafts(true, 1.7)
                p77.Ripple(true, 3)
                p77.Stage:Splash(1.6)
                p77.Flash(v328, 0.2, 0.4)
                Stage.BubbleTarget = 40
                Stage.MistTarget = 10
                Stage.GlowTarget = 1.4
                p77.Sound("Magic_Explosion", 0.7, 1)
                p77.Sound("CastImpact", 0.8, 1)

                if p77.Rare then
                    p77.Sound("CatchSecret", 1, 0.9)
                end

                Dealer:Grade({
                    Saturation = 0.12,
                    Brightness = 0.02,
                    TintColor = v1:Lerp(v328, 0.14)
                }, 0.5)
                Stage:Tween(Stage.Tint, 0.5, {
                    Value = Stage:WaterColorFor(p77.Result.To)
                })

                local t48 = {}
                local v374 = Vector3.new(p77.Centre.X, p77.WaterY + 0.3, p77.Centre.Z)

                for i = 1, 9 do
                    local v375 = (0.22 + math.random() * 0.26) * math.sqrt(S)
                    local v376 = fxPart(p77.Folder, {
                        Shape = Enum.PartType.Ball,
                        Material = Enum.Material.SmoothPlastic,
                        Color = if i % 3 == 0 then v328 else p77.Info.PrimaryColor,
                        Size = Vector3.new(v375, v375, v375),
                        CFrame = CFrame.new(v374)
                    })
                    local v377 = math.random() * 3.141592653589793 * 2
                    local v378 = 4 + math.random() * 7

                    table.insert(t48, {
                        RestLift = 0.35,
                        Part = v376,
                        Radius = v375 * 0.5,
                        Velocity = Vector3.new(math.cos(v377) * v378, 6 + math.random() * 7, math.sin(v377) * v378),
                        Spin = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5).Unit * 6,
                        Life = 1.3 + math.random() * 0.3999999999999999,
                        OnRest = function(p82) -- OnRest | line: 1757
                            -- upvalues: v375 (copy)
                            p82.Part.Size = Vector3.new(v375 * 1.6, v375 * 0.3, v375 * 1.6)
                        end
                    })
                end

                local WaterY, Loop = p77.WaterY, p77.Loop
                local n6 = 70

                Loop(function(p83) -- line: 80
                    -- upvalues: t48 (copy), v374 (copy), WaterY (copy), n6 (copy), p77 (copy), waterRing (copy)
                    local v388 = false

                    for _, v389 in ipairs(t48) do
                        local Part = v389.Part

                        if Part.Parent then
                            if v389.Life <= p83 then
                                Part:Destroy()
                            else
                                if v389.ReturnAt and v389.ReturnAt <= p83 and v389.Rest then
                                    local v390 = if v389.ReturnTo then v389.ReturnTo() else v374
                                    local v392 = math.min((p83 - v389.ReturnAt) / 0.22, 1)
                                    local RestPosition = v389.Rest.Position

                                    Part.CFrame = CFrame.new(RestPosition:Lerp(v390, v392 * v392) + Vector3.new(0, math.sin(v392 * 3.141592653589793) * 1.1, 0)) * CFrame.Angles(v389.Spin.X * p83, v389.Spin.Y * p83, v389.Spin.Z * p83)
                                    Part.Transparency = 0

                                    if v392 >= 1 then
                                        if v389.OnReturn then
                                            v389.OnReturn(v389)
                                        end

                                        Part:Destroy()
                                    end
                                else
                                    local v398 = (v389.Origin or v374) + v389.Velocity * p83 - Vector3.new(0, 0.5 * n6 * p83 * p83, 0)

                                    if v398.Y <= WaterY + v389.Radius then
                                        if not v389.Rest then
                                            v389.Rest = CFrame.new(v398.X, WaterY + v389.Radius * (v389.RestLift or 0.3), v398.Z) * (v389.Flat or CFrame.Angles(0, math.random() * 3.141592653589793, 0))
                                            waterRing(p77, v398, 0.4, 1.6 + v389.Radius * 3, 0.42, p77.Glow, 0.4)

                                            if v389.OnRest then
                                                v389.OnRest(v389)
                                            end
                                        end

                                        v389.RestAt = v389.RestAt or p83

                                        if v389.Sink then
                                            Part.CFrame = v389.Rest - Vector3.new(0, (p83 - v389.RestAt) * 2.5, 0)
                                        else
                                            Part.CFrame = v389.Rest
                                        end
                                    else
                                        Part.CFrame = CFrame.new(v398) * CFrame.Angles(v389.Spin.X * p83, v389.Spin.Y * p83, v389.Spin.Z * p83)
                                    end

                                    if not v389.ReturnAt then
                                        Part.Transparency = math.max((p83 / v389.Life - 0.7) * 3.4, 0)
                                    end
                                end

                                v388 = true
                            end
                        end
                    end

                    return v388
                end)
            end)
            p77.After(0.5, function() -- line: 1764
                -- upvalues: p77 (copy), S (copy), v328 (copy), v338 (copy), v341 (copy), fxPart (copy), waterRing (copy), Debris (copy), TweenService (copy)
                for i = 1, 5 do
                    p77.After((i - 1) * 0.13 + math.random() * 0.08, function() -- line: 1766
                        -- upvalues: p77 (copy), S (copy), v328 (copy), fxPart (copy), waterRing (copy), TweenService (copy)
                        local Fish = p77.Fish

                        if Fish and Fish.Parent then
                            local BoundingBox, BoundingBox2 = Fish:GetBoundingBox()
                            local v405 = BoundingBox.Position + Vector3.new((-0.5 + math.random() * 1) * BoundingBox2.X, -BoundingBox2.Y * 0.25, (-0.5 + math.random() * 1) * BoundingBox2.Z)
                            local v406 = fxPart(p77.Folder, {
                                Shape = Enum.PartType.Ball,
                                Material = Enum.Material.SmoothPlastic,
                                Color = p77.Info.PrimaryColor,
                                Size = Vector3.new(0.16, 0.24, 0.16) * math.sqrt(S),
                                CFrame = CFrame.new(v405)
                            })
                            local v408 = math.max(v405.Y - p77.WaterY, 0.2) * 0.04 + 0.2
                            local t52 = {
                                CFrame = CFrame.new(v405.X, p77.WaterY, v405.Z)
                            }
                            local Quad = Enum.EasingStyle.Quad
                            local In = Enum.EasingDirection.In

                            TweenService:Create(v406, TweenInfo.new(v408, Quad or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t52):Play()
                            p77.After(v408, function() -- line: 1783
                                -- upvalues: v405 (copy), v406 (copy), p77 (copy), v328 (copy), waterRing (copy)
                                if v406.Parent then
                                    v406:Destroy()
                                    waterRing(p77, Vector3.new(v405.X, p77.WaterY, v405.Z), 0.3, 1.4, 0.35, v328, 0.4)
                                    p77.Sound("Tick", 0.5 + math.random() * 0.19999999999999996, 0.2)
                                end
                            end)
                        end
                    end)
                end

                v341.Rate = 0

                local t53 = {
                    Position = v338.Position - Vector3.new(0, 3, 0)
                }
                local Quad = Enum.EasingStyle.Quad
                local In = Enum.EasingDirection.In

                TweenService:Create(v338, TweenInfo.new(0.9, Quad or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t53):Play()
                Debris:AddItem(v338, 1.5)
            end)
        end)
    end

    Styles.Cosmic = function(p84) -- line: 1804
        -- upvalues: burstEmitter (copy), ghostPart (copy), fxPart (copy), smooth (copy), FX (copy), puff (copy), stars (copy), Debris (copy), TweenService (copy), Sequence (copy), v4 (copy)
        local S, Stage = p84.S, p84.Stage
        local Dealer = Stage.Dealer
        local v410 = Color3.fromRGB(235, 240, 255)

        Stage:Tween(Stage.Tint, 0.35, {
            Value = v4
        }, Enum.EasingStyle.Sine)
        Dealer:Grade({
            Saturation = 0.1,
            Brightness = -0.02,
            TintColor = Color3.fromRGB(205, 215, 255)
        }, 0.5)
        puff(p84, p84.Centre + Vector3.new(0.4, p84.Height * 0.5 + 3, -0.3), {
            Texture = FX.Glint,
            Color = v410,
            Lifetime = NumberRange.new(0.6),
            Size = Sequence({
                { 0, 0 },
                {
                    0.3,
                    math.sqrt(S) * 1.2
                },
                { 1, 0 }
            })
        }, 1, 0.8)
        p84.Sound("Twinkle", 1.3, 0.55)
        p84.ShellTint(Color3.fromRGB(225, 220, 255), 0.4)

        local v412 = stars(p84, 7, p84.Length * 0.55 + 1.6, v410)
        local t54 = {}
        local v413 = ghostPart("Lines", p84.Centre, p84.Folder)

        for v414, v415 in ipairs(v412) do
            p84.After(0.05 + (v414 - 1) * 0.06, function() -- line: 1824
                -- upvalues: p84 (copy), v414 (copy), v415 (copy), TweenService (copy)
                local Part = v415.Part
                local t55 = {
                    Transparency = 0
                }
                local Back = Enum.EasingStyle.Back

                TweenService:Create(Part, TweenInfo.new(0.2, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t55):Play()
                v415.Twinkle:Emit(1)
                p84.Sound("Twinkle", 1.2 + v414 * 0.08, 0.3)
            end)

            local v416 = v412[v414 % #v412 + 1]
            local Beam = Instance.new("Beam")

            Beam.Attachment0 = v415.Attach
            Beam.Attachment1 = v416.Attach
            Beam.FaceCamera = true
            Beam.LightEmission = 1
            Beam.LightInfluence = 0
            Beam.Color = ColorSequence.new(Color3.fromRGB(200, 215, 255))
            Beam.Transparency = NumberSequence.new(0.6)
            Beam.Width0 = 0
            Beam.Width1 = 0
            Beam.Segments = 1
            Beam.Parent = v413
            table.insert(t54, Beam)
            p84.After(0.05 + v414 * 0.06 + 0.08, function() -- line: 1843
                -- upvalues: Beam (copy), TweenService (copy)
                local t56 = {
                    Width0 = 0.07,
                    Width1 = 0.07
                }

                TweenService:Create(Beam, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t56):Play()
            end)
        end

        local v417 = puff(p84, p84.Centre, {
            Rate = 14,
            Enabled = true,
            Acceleration = Vector3.new(0, 1.2, 0),
            Color = v410,
            Lifetime = NumberRange.new(0.9, 1.4),
            Speed = NumberRange.new(0.8, 1.6),
            Size = NumberSequence.new(0.25 * S, 0)
        }, 0, 2.5)

        p84.Sound("Growth", 1.15, 0.5)

        local v418 = 1.1 * S + 0.4

        p84.Motion({
            Kind = "Custom",
            Duration = 0.72,
            Fn = function(_, p86) -- Fn | line: 1869
                -- upvalues: v418 (copy), smooth (copy)
                local v420 = math.min(p86 / 0.62, 1)

                return smooth(v420) * v418 + math.sin(v420 * 3.141592653589793 * 2) * 0.08, 0, v420 * 0.35, 0, math.sin(v420 * 3.141592653589793) * 0.06981317007977318
            end
        })
        p84.After(0.5, function() -- line: 1876
            -- upvalues: p84 (copy), v412 (copy), t54 (copy), TweenService (copy)
            for v426, v427 in ipairs(t54) do
                p84.After((v426 - 1) * 0.03, function() -- line: 1878
                    -- upvalues: v427 (copy)
                    v427.Transparency = NumberSequence.new(0.1)
                    v427.Width0 = 0.12
                    v427.Width1 = 0.12
                end)
            end

            for v428, v429 in ipairs(v412) do
                p84.After((v428 - 1) * 0.03, function() -- line: 1885
                    -- upvalues: v428 (copy), v429 (copy), p84 (copy), TweenService (copy)
                    v429.Twinkle:Emit(2)

                    local Part = v429.Part
                    local t58 = {
                        Size = Vector3.new(0.32, 0.32, 0.32)
                    }

                    TweenService:Create(Part, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t58):Play()
                    p84.Sound("Tick", 1.6 + v428 * 0.12, 0.3)
                end)
            end
        end)

        local v431 = p84.Centre + Vector3.new(0, p84.Height * 0.5 + 1.6 + v418, 0)
        local v432

        p84.After(0.66, function() -- line: 1895
            -- upvalues: p84 (copy), v412 (copy), v413 (copy), v417 (copy), v418 (copy), v431 (copy)
            v417.Enabled = false
            p84.Sound("SwishReverse", 1.2, 0.5)

            local t59 = {}

            for v433, v434 in ipairs(v412) do
                t59[v433] = v434.Part.Position
            end

            local elapsed = os.clock()

            p84.Motion({
                Kind = "Custom",
                Duration = 0.34,
                Fn = function(_, p88) -- Fn | line: 1906
                    -- upvalues: p84 (copy), v418 (copy), v431 (copy)
                    local v436 = math.min(p88 / 0.3, 1)
                    local v437 = v436 * v436

                    return v418 + (v431.Y - p84.Centre.Y - v418) * v437, 0, v437 * v437 * 10 + 0.35, v437 * -0.96, 0
                end
            })
            p84.Loop(function() -- line: 1912
                -- upvalues: t59 (copy), elapsed (copy), v412 (copy), v413 (copy), v431 (copy)
                local v439 = math.min((os.clock() - elapsed) / 0.3, 1)
                local v440 = v439 * v439

                for v441, v442 in ipairs(v412) do
                    if v442.Part.Parent then
                        v442.Part.Position = t59[v441]:Lerp(v431, v440)
                    end
                end

                if v439 >= 1 then
                    for _, v443 in ipairs(v412) do
                        v443.Part:Destroy()
                    end

                    v413:Destroy()

                    return false
                end

                return true
            end)
        end)
        p84.After(0.96, function() -- line: 1930
            -- upvalues: p84 (copy), Stage (copy), v431 (copy), v432 (ref), burstEmitter (copy), fxPart (copy), Sequence (copy)
            v432 = fxPart(p84.Folder, {
                Size = Vector3.new(0.35, 0.35, 0.35),
                Color = Color3.fromRGB(245, 248, 255),
                CFrame = CFrame.new(v431)
            })

            local Attachment = Instance.new("Attachment")

            Attachment.Parent = v432
            burstEmitter(Attachment, {
                Rate = 12,
                Enabled = true,
                LockedToPart = true,
                Color = p84.Glow,
                Lifetime = NumberRange.new(0.5),
                Size = NumberSequence.new(0.6, 1.6),
                Transparency = Sequence({
                    { 0, 0.3 },
                    { 1, 1 }
                })
            })
            Stage.BubbleTarget = 0
            Stage.DripTarget = 0
            Stage.MistTarget = 0
            Stage.ShaftTarget = 0
            Stage.GlowTarget = 0.4
            p84.Motion({
                Kind = "Custom",
                Duration = 0.34,
                Fn = function() -- Fn | line: 1955
                    -- upvalues: p84 (copy), v431 (copy)
                    return v431.Y - p84.Centre.Y, 0, 10.35, -0.96, 0
                end
            })
            p84.Loop(function(p89) -- line: 1959
                -- upvalues: v432 (ref)
                if not v432.Parent or p89 > 0.32 then
                    return false
                end

                local v445 = math.sin(p89 * 30) * 0.06 + 0.35

                v432.Size = Vector3.new(v445, v445, v445)

                return true
            end)
        end)
        p84.After(1.26, function() -- line: 1969
            -- upvalues: p84 (copy), S (copy), Stage (copy), Dealer (copy), v410 (copy), v431 (copy), v432 (ref), burstEmitter (copy), fxPart (copy), FX (copy), puff (copy), Debris (copy), TweenService (copy), Sequence (copy)
            if v432 then
                v432:Destroy()
            end

            p84.ShellTo(p84.Glow, 0.06, 0.2)
            p84.Attach()
            p84.Answer()
            p84.Burst(p84.Level, p84.Color, {
                StreakSpeed = 1.2,
                StreakAccel = Vector3.new(0, 10, 0),
                SparkAccel = Vector3.new(0, 2, 0),
                SparkDrag = 2.5,
                SparkSpin = 400,
                Position = v431,
                StarColor = Color3.fromRGB(240, 245, 255)
            })
            puff(p84, v431, {
                Drag = 1.5,
                LightEmission = 0.7,
                Color = ColorSequence.new(Color3.fromRGB(150, 110, 235), Color3.fromRGB(95, 140, 255)),
                Lifetime = NumberRange.new(1.1, 1.8),
                Speed = NumberRange.new(9, 18),
                Size = Sequence({
                    {
                        0,
                        1.2 * S
                    },
                    {
                        0.5,
                        3 * S
                    },
                    {
                        1,
                        1 * S
                    }
                }),
                Transparency = Sequence({
                    { 0, 0.35 },
                    { 0.6, 0.6 },
                    { 1, 1 }
                })
            }, 40, 2)

            local v447 = puff(p84, v431, {
                Texture = FX.Ring,
                Color = v410,
                Lifetime = NumberRange.new(0.6),
                Rotation = NumberRange.new(0, 360),
                Size = NumberSequence.new(1, 18 + 5 * S),
                Transparency = Sequence({
                    { 0, 0.1 },
                    { 1, 1 }
                })
            }, 1, 0.9)

            p84.After(0.12, function() -- line: 2002
                -- upvalues: v447 (copy)
                if v447.Parent then
                    v447:Emit(1)
                end
            end)
            puff(p84, v431, {
                Drag = 3,
                Texture = FX.Starburst,
                Color = v410,
                Lifetime = NumberRange.new(1.1, 1.6),
                Speed = NumberRange.new(3, 7),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-30, 30),
                Size = Sequence({
                    {
                        0, 0
                    },
                    {
                        0.2,
                        math.sqrt(S) * 0.8
                    },
                    {
                        0.7,
                        math.sqrt(S) * 0.5
                    },
                    { 1, 0 }
                }),
                Transparency = Sequence({
                    { 0, 0.1 },
                    { 1, 1 }
                })
            }, 18, 1.8)
            Stage.ColumnTarget = 4.5
            p84.After(0.35, function() -- line: 2019
                -- upvalues: Stage (copy)
                Stage.ColumnTarget = 0
            end)
            p84.Shafts(true, 1.8)
            p84.Ripple(true, 2)
            Stage.BubbleTarget = 40
            Stage.MistTarget = 8
            Stage.GlowTarget = 1.5
            p84.Flood(0)
            p84.Sound("Magic_Logo", 0.95, 0.8)
            p84.Sound("Magic_Explosion", 1.1, 0.7)

            if p84.Rare then
                p84.Sound("CatchSecret", 1, 0.9)
            end

            p84.Motion({
                Kind = "Custom",
                Duration = 0.62,
                Fn = function(p90) -- Fn | line: 2037
                    -- upvalues: p84 (copy), v431 (copy)
                    local v448 = 1 - (1 - p90) ^ 2
                    local v449 = 10.35 * (1 - p90) ^ 2
                    local v451 = 1 - (1 - math.min(p90 / 0.4, 1)) ^ 3

                    return (v431.Y - p84.Centre.Y) * (1 - v448), 0, v449, v451 * 0.98 + -0.92, 0
                end,
                OnDone = function() -- OnDone | line: 2046
                    -- upvalues: p84 (copy), S (copy), Dealer (copy), v410 (copy), burstEmitter (copy), fxPart (copy), FX (copy), puff (copy), Debris (copy), TweenService (copy), Sequence (copy)
                    p84.Motion({
                        Kind = "Custom",
                        Duration = 0.5,
                        Fn = function(p91) -- Fn | line: 2050
                            return 0, 0, 0, math.cos(p91 * 3.141592653589793 * 3) * 0.06 * (1 - p91), 0
                        end
                    })
                    p84.Ripple(true, 1)
                    p84.Sound("Twinkle", 0.9, 0.6)
                    p84.Stage:Splash(0.7)

                    local v453 = Dealer:CameraAnchor()
                    local v454 = if v453 then v453.CFrame.RightVector else Vector3.new(1, 0, 0)
                    local v455 = Vector3.new(v454.X, 0, v454.Z)
                    local v456 = if v455.Magnitude > 0.01 then v455.Unit else Vector3.new(1, 0, 0)
                    local v459 = p84.Centre - v456 * 12 + Vector3.new(0, p84.Height * 0.5 + 6, 0)
                    local v462 = p84.Centre + v456 * 12 + Vector3.new(0, p84.Height * 0.5 + 8.5, 0)
                    local v463 = fxPart(p84.Folder, {
                        Size = Vector3.new(0.3, 0.3, 1.3),
                        Color = v410,
                        CFrame = CFrame.lookAt(v459, v462)
                    })
                    local Attachment = Instance.new("Attachment")

                    Attachment.Parent = v463
                    burstEmitter(Attachment, {
                        Rate = 60,
                        Enabled = true,
                        Color = Color3.fromRGB(200, 215, 255),
                        Lifetime = NumberRange.new(0.4, 0.7),
                        Speed = NumberRange.new(0.5, 1),
                        Size = NumberSequence.new(0.35, 0)
                    })

                    local t63 = {
                        Transparency = 0.4,
                        CFrame = CFrame.lookAt(v462, v462 + (v462 - v459))
                    }
                    local Linear = Enum.EasingStyle.Linear

                    TweenService:Create(v463, TweenInfo.new(0.55, Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t63):Play()
                    Debris:AddItem(v463, 1.3)
                    p84.Sound("Tick", 2.4, 0.3)

                    for i = 1, 6 do
                        local v464 = i / 6 * 3.141592653589793 * 2 + math.random() * 0.5

                        p84.After(i * 0.08, function() -- line: 2085
                            -- upvalues: i (copy), v464 (copy), p84 (copy), S (copy), v410 (copy), FX (copy), puff (copy), Sequence (copy)
                            puff(p84, p84.Centre + Vector3.new(math.cos(v464) * (p84.Length * 0.5 + 1), p84.Height * 0.3 + i % 2 * 0.9, math.sin(v464) * (p84.Length * 0.5 + 1)), {
                                Texture = FX.Glint,
                                Color = v410,
                                Lifetime = NumberRange.new(0.5),
                                Size = Sequence({
                                    {
                                        0, 0
                                    },
                                    {
                                        0.3,
                                        math.sqrt(S) * 0.7
                                    },
                                    { 1, 0 }
                                })
                            }, 1, 0.7)
                        end)
                    end
                end
            })
        end)
    end

    Styles.Lava = function(p92) -- line: 2104
        -- upvalues: burstEmitter (copy), ghostPart (copy), fxPart (copy), smooth (copy), quadOut (copy), FX (copy), waterRing (copy), wipe (copy), puff (copy), Debris (copy), Sequence (copy)
        local S, Stage = p92.S, p92.Stage
        local Dealer = Stage.Dealer
        local v469 = Color3.fromRGB(255, 110, 30)
        local v470 = Color3.fromRGB(255, 200, 90)
        local v472 = Vector3.new(p92.Centre.X, p92.WaterY + 0.15, p92.Centre.Z)

        p92.Sound("Volcano", 1.1, 0.35)
        p92.ShellTint(Color3.fromRGB(255, 220, 190), 0.25)
        Stage:Tween(Stage.Tint, 0.5, {
            Value = Color3.fromRGB(120, 44, 18)
        }, Enum.EasingStyle.Sine)
        Dealer:Grade({
            Saturation = 0.05,
            Brightness = 0,
            TintColor = Color3.fromRGB(255, 226, 205)
        }, 0.5)

        local v473 = ghostPart("LavaPool", v472, p92.Folder)

        v473.Size = Vector3.new(p92.Length * 1.1 + 2, 0.05, p92.Length * 0.9 + 2)

        local v476 = burstEmitter(v473, {
            Rate = 5,
            Enabled = true,
            Texture = FX.Ring,
            Color = v469,
            Lifetime = NumberRange.new(0.8),
            Speed = NumberRange.new(0.25),
            SpreadAngle = Vector2.new(0, 0),
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Rotation = NumberRange.new(0, 360),
            Size = Sequence({
                {
                    0,
                    p92.Length * 0.4
                },
                {
                    1,
                    p92.Length * 1.3 + 2
                }
            }),
            Transparency = Sequence({
                { 0, 1 },
                { 0.3, 0.45 },
                { 1, 1 }
            })
        })

        v476.EmissionDirection = Enum.NormalId.Top

        local v477 = burstEmitter(v473, {
            Rate = 36,
            Enabled = true,
            Texture = FX.Ring,
            Color = v470,
            Lifetime = NumberRange.new(0.3, 0.5),
            Speed = NumberRange.new(1, 2.5),
            SpreadAngle = Vector2.new(10, 10),
            Size = Sequence({
                { 0, 0.1 },
                {
                    0.8,
                    math.sqrt(S) * 0.45
                },
                {
                    1,
                    math.sqrt(S) * 0.6
                }
            }),
            Transparency = Sequence({
                { 0, 0.3 },
                { 0.8, 0.4 },
                { 1, 1 }
            })
        })

        v477.Shape = Enum.ParticleEmitterShape.Box
        v477.EmissionDirection = Enum.NormalId.Top
        p92.After(0.3, function() -- line: 2148
            -- upvalues: p92 (copy), v469 (copy), v470 (copy), wipe (copy)
            wipe(p92, {
                Direction = "Up",
                Duration = 0.34,
                Thickness = 0.34,
                Color = v470,
                SparkColor = v469,
                OnDone = function() -- OnDone | line: 2155
                    -- upvalues: p92 (copy)
                    p92.Attach()
                end
            })
            p92.Sound("Magic_Explosion", 0.7, 0.3)
        end)
        p92.After(0.68, function() -- line: 2162
            -- upvalues: p92 (copy), S (copy), Stage (copy), v469 (copy), v470 (copy), v472 (copy), v476 (copy), v477 (copy), burstEmitter (copy), fxPart (copy), smooth (copy), quadOut (copy), FX (copy), waterRing (copy), puff (copy), Debris (copy), Sequence (copy)
            p92.Answer()
            v476.Enabled = false
            v477.Enabled = false
            p92.Motion({
                Kind = "Custom",
                Duration = 0.6,
                Fn = function(p93) -- Fn | line: 2169
                    -- upvalues: S (copy), smooth (copy), quadOut (copy)
                    local v478 = if p93 < 0.22 then quadOut(p93 / 0.22) else 1 - smooth((p93 - 0.22) / 0.78)
                    local v480 = math.sin(p93 * 3.141592653589793 * 5) * (1 - p93) * 0.10471975511965978

                    return v478 * (0.9 * S + 0.4), 0, 0, 0.08 * (1 - p93), v480
                end
            })

            local t66 = {}

            for i = 1, 9 do
                local v481 = i / 9 * 3.141592653589793 * 2 + (-0.3 + math.random() * 0.6)
                local v482 = (0.35 + math.random() * 0.35) * math.sqrt(S)
                local v483 = fxPart(p92.Folder, {
                    Name = "LavaBlob",
                    Shape = Enum.PartType.Ball,
                    Material = Enum.Material.Neon,
                    Color = if i % 3 == 0 then v470 else v469,
                    Size = Vector3.new(v482, v482, v482),
                    CFrame = CFrame.new(v472 + Vector3.new(0, 0.5, 0))
                })
                local v484 = (3 + math.random() * 3) * math.sqrt(S)

                table.insert(t66, {
                    Life = 1.6,
                    Spin = Vector3.new(0, 0, 0),
                    Sink = true,
                    Part = v483,
                    Velocity = Vector3.new(math.cos(v481) * v484, (13 + math.random() * 6) * math.sqrt(S), math.sin(v481) * v484),
                    Radius = v482 * 0.5,
                    OnRest = function(p94) -- OnRest | line: 2198
                        -- upvalues: p92 (copy), S (copy), FX (copy), puff (copy), Sequence (copy)
                        puff(p92, p94.Part.Position, {
                            LightEmission = 0,
                            LightInfluence = 1,
                            Texture = FX.Smoke,
                            Color = Color3.fromRGB(235, 230, 226),
                            Lifetime = NumberRange.new(0.5, 0.8),
                            Speed = NumberRange.new(1.5, 3),
                            SpreadAngle = Vector2.new(20, 20),
                            Size = Sequence({
                                {
                                    0,
                                    math.sqrt(S) * 0.4
                                },
                                {
                                    1,
                                    math.sqrt(S) * 1.4
                                }
                            }),
                            Transparency = Sequence({
                                { 0, 0.45 },
                                { 1, 1 }
                            })
                        }, 3, 0.8)
                    end
                })
            end

            local v488 = v472 + Vector3.new(0, 0.5, 0)
            local WaterY, Loop = p92.WaterY, p92.Loop
            local n7 = 38

            Loop(function(p95) -- line: 80
                -- upvalues: t66 (copy), v488 (copy), WaterY (copy), n7 (copy), p92 (copy), waterRing (copy)
                local v489 = false

                for _, v490 in ipairs(t66) do
                    local Part = v490.Part

                    if Part.Parent then
                        if v490.Life <= p95 then
                            Part:Destroy()
                        else
                            if v490.ReturnAt and v490.ReturnAt <= p95 and v490.Rest then
                                local v491 = if v490.ReturnTo then v490.ReturnTo() else v488
                                local v493 = math.min((p95 - v490.ReturnAt) / 0.22, 1)
                                local RestPosition = v490.Rest.Position

                                Part.CFrame = CFrame.new(RestPosition:Lerp(v491, v493 * v493) + Vector3.new(0, math.sin(v493 * 3.141592653589793) * 1.1, 0)) * CFrame.Angles(v490.Spin.X * p95, v490.Spin.Y * p95, v490.Spin.Z * p95)
                                Part.Transparency = 0

                                if v493 >= 1 then
                                    if v490.OnReturn then
                                        v490.OnReturn(v490)
                                    end

                                    Part:Destroy()
                                end
                            else
                                local v499 = (v490.Origin or v488) + v490.Velocity * p95 - Vector3.new(0, 0.5 * n7 * p95 * p95, 0)

                                if v499.Y <= WaterY + v490.Radius then
                                    if not v490.Rest then
                                        v490.Rest = CFrame.new(v499.X, WaterY + v490.Radius * (v490.RestLift or 0.3), v499.Z) * (v490.Flat or CFrame.Angles(0, math.random() * 3.141592653589793, 0))
                                        waterRing(p92, v499, 0.4, 1.6 + v490.Radius * 3, 0.42, p92.Glow, 0.4)

                                        if v490.OnRest then
                                            v490.OnRest(v490)
                                        end
                                    end

                                    v490.RestAt = v490.RestAt or p95

                                    if v490.Sink then
                                        Part.CFrame = v490.Rest - Vector3.new(0, (p95 - v490.RestAt) * 2.5, 0)
                                    else
                                        Part.CFrame = v490.Rest
                                    end
                                else
                                    Part.CFrame = CFrame.new(v499) * CFrame.Angles(v490.Spin.X * p95, v490.Spin.Y * p95, v490.Spin.Z * p95)
                                end

                                if not v490.ReturnAt then
                                    Part.Transparency = math.max((p95 / v490.Life - 0.7) * 3.4, 0)
                                end
                            end

                            v489 = true
                        end
                    end
                end

                return v489
            end)
            puff(p92, p92.Centre + Vector3.new(0, p92.Height * 0.4, 0), {
                Acceleration = Vector3.new(0, 3, 0),
                Drag = 1.5,
                LightEmission = 0,
                LightInfluence = 1,
                Texture = FX.Smoke,
                Color = Color3.fromRGB(70, 62, 60),
                Lifetime = NumberRange.new(0.9, 1.3),
                Speed = NumberRange.new(3, 6),
                SpreadAngle = Vector2.new(35, 35),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-20, 20),
                Size = Sequence({
                    {
                        0,
                        1.2 * S
                    },
                    {
                        1,
                        3.6 * S
                    }
                }),
                Transparency = Sequence({
                    { 0, 0.4 },
                    { 1, 1 }
                })
            }, 7, 1.3)

            local t71 = {
                Acceleration = Vector3.new(0, 6, 0),
                Drag = 1.2,
                Texture = FX.Speck,
                Color = ColorSequence.new(v470, v469),
                Lifetime = NumberRange.new(0.8, 1.3),
                Speed = NumberRange.new(4, 9),
                SpreadAngle = Vector2.new(40, 40),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-300, 300),
                Size = NumberSequence.new(math.sqrt(S) * 0.2, 0)
            }
            local Fish = p92.Fish
            local v504 = Fish and Fish.PrimaryPart
            local v505

            if v504 then
                local Attachment = Instance.new("Attachment")

                Attachment.Name = "RevealBody"
                Attachment.Parent = v504
                v505 = burstEmitter(Attachment, t71)
            end

            if v505 then
                v505.EmissionDirection = Enum.NormalId.Top
                v505:Emit(34)

                local After = p92.After
                local v506 = v505

                After(0.12, function() -- line: 2246
                    -- upvalues: v506 (copy)
                    if v506.Parent then
                        v506:Emit(18)
                    end
                end)
                Debris:AddItem(v505, 1.6)
            end

            p92.Flash(v470, 0.3, 0.3)
            p92.Burst(p92.Level, p92.Color, {
                SparkAccel = Vector3.new(0, -30, 0),
                StarColor = v470
            })
            p92.Ripple(true, 2)
            Stage:Splash(1)
            p92.Shafts(true, 1.4)
            p92.Flood(0)
            p92.Sound("Magic_Logo", 0.85, 0.7)
            p92.Sound("Twinkle", 0.9, 0.45)

            if p92.Rare then
                p92.Sound("CatchSecret", 1, 0.8)
            end
        end)
    end

    Styles.Cursed = function(p96) -- line: 2274
        -- upvalues: burstEmitter (copy), ghostPart (copy), smooth (copy), quadOut (copy), FX (copy), waterRing (copy), wipe (copy), ghostFish (copy), puff (copy), Debris (copy), TweenService (copy), Sequence (copy)
        local S, Stage = p96.S, p96.Stage
        local Dealer = Stage.Dealer
        local v507 = Color3.fromRGB(255, 80, 200)
        local v508 = Color3.fromRGB(255, 165, 225)
        local v509 = Color3.fromRGB(40, 14, 34)

        p96.Sound("CursedWraith", 0.95, 0.28)
        p96.ShellTint(Color3.fromRGB(150, 90, 130), 0.25)
        Stage:Tween(Stage.Tint, 0.45, {
            Value = Color3.fromRGB(40, 14, 34)
        }, Enum.EasingStyle.Sine)
        Dealer:Grade({
            Saturation = -0.1,
            Brightness = -0.02,
            TintColor = Color3.fromRGB(250, 216, 238)
        }, 0.45)

        local v510 = ghostPart("CurseSeize", p96.Centre, p96.Folder)

        v510.Shape = Enum.PartType.Ball
        v510.Size = Vector3.new(1, 1, 1) * (p96.Length * 1.4 + 2)

        local v511 = v510.Size.X * 0.5
        local v512 = burstEmitter(v510, {
            Rate = 46,
            LightEmission = 0,
            Texture = FX.Smoke,
            Color = v509,
            Lifetime = NumberRange.new(0.4, 0.55),
            Speed = NumberRange.new(v511 * 1.3, v511 * 1.7),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-90, 90),
            Size = Sequence({
                {
                    0,
                    math.sqrt(S) * 0.9
                },
                {
                    1,
                    math.sqrt(S) * 0.3
                }
            }),
            Transparency = Sequence({
                { 0, 1 },
                { 0.3, 0.3 },
                { 1, 0.6 }
            })
        })
        local v513 = burstEmitter(v510, {
            Rate = 30,
            Texture = FX.Sparkle,
            Color = ColorSequence.new(v507, v508),
            Lifetime = NumberRange.new(0.35, 0.5),
            Speed = NumberRange.new(v511 * 1.5, v511 * 2),
            Size = Sequence({
                {
                    0,
                    math.sqrt(S) * 0.25
                },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0.2 },
                { 1, 0.6 }
            })
        })

        for _, v514 in ipairs({ v512, v513 }) do
            v514.Shape = Enum.ParticleEmitterShape.Sphere
            v514.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
            v514.ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward
            v514.Enabled = true
        end

        p96.Motion({
            Kind = "Custom",
            Duration = 0.6,
            Fn = function(p97, p98) -- Fn | line: 2323
                -- upvalues: S (copy), smooth (copy)
                local v515 = p97 * p97

                return 0.15 * S * smooth(p97), math.sin(p98 * 47) * 0.08726646259971647 * v515, math.sin(p98 * 39 + 1) * 0.12217304763960307 * v515, -0.05 * v515, math.sin(p98 * 53 + 2) * 0.10471975511965978 * v515
            end
        })
        p96.After(0.55, function() -- line: 2333
            -- upvalues: p96 (copy), S (copy), v507 (copy), v508 (copy), v512 (copy), v513 (copy), quadOut (copy), wipe (copy), ghostFish (copy), TweenService (copy)
            v512.Enabled = false
            v513.Enabled = false

            local v523 = ghostFish(p96, v507)

            if v523 then
                local Pivot = v523:GetPivot()

                for _, descendant in ipairs(v523:GetDescendants()) do
                    if descendant:IsA("BasePart") and descendant.Material == Enum.Material.Glass then
                        descendant.Material = Enum.Material.ForceField
                        descendant.Reflectance = 0
                        descendant.Transparency = 0

                        local t73 = {
                            Transparency = 1
                        }
                        local Quad = Enum.EasingStyle.Quad
                        local In = Enum.EasingDirection.In

                        TweenService:Create(descendant, TweenInfo.new(0.8, Quad or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t73):Play()
                    end
                end

                local elapsed = os.clock()

                p96.Loop(function() -- line: 2351
                    -- upvalues: v523 (copy), Pivot (copy), elapsed (copy), p96 (copy), S (copy), quadOut (copy)
                    if not v523.Parent then
                        return false
                    end

                    local v525 = math.min((os.clock() - elapsed) / 0.8, 1)

                    v523:PivotTo(Pivot * CFrame.new(math.sin(v525 * 9) * 0.25 * S, quadOut(v525) * (p96.Height * 2.2 + 1.5), 0) * CFrame.Angles(0, 0, math.sin(v525 * 7) * 0.15))

                    if v525 >= 1 then
                        v523:Destroy()

                        return false
                    end

                    return true
                end)
            end

            p96.Sound("CursedHex", 0.82, 0.45)
            wipe(p96, {
                Direction = "Down",
                Duration = 0.36,
                Thickness = 0.32,
                Color = v507,
                SparkColor = v508,
                OnDone = function() -- OnDone | line: 2371
                    -- upvalues: p96 (copy)
                    p96.Attach()
                end
            })
        end)
        p96.After(0.95, function() -- line: 2377
            -- upvalues: p96 (copy), S (copy), Stage (copy), v507 (copy), v508 (copy), v509 (copy), burstEmitter (copy), FX (copy), waterRing (copy), puff (copy), Debris (copy), Sequence (copy)
            p96.Answer()

            local t74 = {
                Texture = "rbxasset://textures/particles/fire_main.dds",
                Acceleration = Vector3.new(0, 5, 0),
                Color = ColorSequence.new(v507, Color3.fromRGB(150, 20, 110)),
                Lifetime = NumberRange.new(0.5, 0.8),
                Speed = NumberRange.new(3, 6),
                SpreadAngle = Vector2.new(30, 30),
                Rotation = NumberRange.new(-20, 20),
                Size = Sequence({
                    {
                        0,
                        math.sqrt(S) * 0.5
                    },
                    {
                        0.3,
                        math.sqrt(S) * 1.1
                    },
                    { 1, 0 }
                }),
                Transparency = Sequence({
                    { 0, 0.1 },
                    { 1, 1 }
                })
            }
            local Fish = p96.Fish
            local v529 = Fish and Fish.PrimaryPart
            local v530

            if v529 then
                local Attachment = Instance.new("Attachment")

                Attachment.Name = "RevealBody"
                Attachment.Parent = v529
                v530 = burstEmitter(Attachment, t74)
            end

            if v530 then
                v530.EmissionDirection = Enum.NormalId.Top
                v530:Emit(22)
                Debris:AddItem(v530, 1.2)
            end

            puff(p96, p96.Centre, {
                Drag = 2.5,
                LightEmission = 0,
                Texture = FX.Smoke,
                Color = v509,
                Lifetime = NumberRange.new(0.7, 1),
                Speed = NumberRange.new(4, 7),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-30, 30),
                Size = Sequence({
                    {
                        0,
                        0.9 * S
                    },
                    {
                        1,
                        2.8 * S
                    }
                }),
                Transparency = Sequence({
                    { 0, 0.3 },
                    { 1, 1 }
                })
            }, 10, 1)
            waterRing(p96, p96.Centre, 1, p96.Length * 1.6 + 3, 0.7, v507, 0.2)
            p96.After(0.12, function() -- line: 2408
                -- upvalues: p96 (copy), v508 (copy), waterRing (copy)
                waterRing(p96, p96.Centre, 1, p96.Length * 1.2 + 2, 0.6, v508, 0.35)
            end)
            p96.Flash(v507, 0.3, 0.35)
            p96.Burst(p96.Level, v507, {
                StarColor = v508
            })
            p96.Ripple(true, 2)
            Stage:Splash(0.6)
            p96.Shafts(true, 1.4)
            p96.Flood(0)
            p96.Sound("Magic_Logo", 0.8, 0.6)

            if p96.Rare then
                p96.Sound("CatchSecret", 1, 0.8)
            end
        end)
    end

    Styles.Yang = function(p99) -- line: 2424
        -- upvalues: burstEmitter (copy), ghostPart (copy), smooth (copy), FX (copy), waterRing (copy), wipe (copy), Debris (copy), Sequence (copy)
        local S, Stage = p99.S, p99.Stage
        local Dealer = Stage.Dealer
        local v531 = Color3.fromRGB(255, 206, 110)
        local v532 = Color3.fromRGB(255, 246, 222)

        p99.Sound("DivineBell", 1.05, 0.5)
        p99.ShellTint(Color3.fromRGB(255, 232, 180), 0.25)
        Stage:Tween(Stage.Tint, 0.45, {
            Value = Color3.fromRGB(255, 226, 170)
        }, Enum.EasingStyle.Sine)
        Dealer:Grade({
            Saturation = 0.05,
            Brightness = 0.04,
            TintColor = Color3.fromRGB(255, 244, 222)
        }, 0.45)

        local v533 = ghostPart("YangGather", p99.Centre, p99.Folder)

        v533.Shape = Enum.PartType.Ball
        v533.Size = Vector3.new(1, 1, 1) * (p99.Length * 1.4 + 2)

        local v534 = v533.Size.X * 0.5
        local v535 = burstEmitter(v533, {
            Rate = 54,
            LightEmission = 0.7,
            Texture = FX.Sparkle,
            Color = ColorSequence.new(v532, v531),
            Lifetime = NumberRange.new(0.38, 0.52),
            Speed = NumberRange.new(v534 * 1.5, v534 * 2),
            Size = Sequence({
                {
                    0,
                    math.sqrt(S) * 0.34
                },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0.15 },
                { 1, 0.55 }
            })
        })

        v535.Shape = Enum.ParticleEmitterShape.Sphere
        v535.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
        v535.ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward
        v535.Enabled = true
        p99.Motion({
            Kind = "Custom",
            Duration = 0.6,
            Fn = function(p100, p101) -- Fn | line: 2458
                -- upvalues: S (copy), smooth (copy)
                local v536 = p100 * p100

                return 0.34 * S * smooth(p100), math.sin(p101 * 9) * 0.05235987755982989 * v536, 0.4537856055185257 * v536, 0.04 * v536, 0
            end
        })
        p99.After(0.55, function() -- line: 2468
            -- upvalues: p99 (copy), v531 (copy), v532 (copy), v535 (copy), wipe (copy)
            v535.Enabled = false
            p99.Sound("GoldenCastShimmer", 1, 0.5)
            wipe(p99, {
                Direction = "Up",
                Duration = 0.34,
                Thickness = 0.32,
                Color = v531,
                SparkColor = v532,
                OnDone = function() -- OnDone | line: 2477
                    -- upvalues: p99 (copy)
                    p99.Attach()
                end
            })
        end)
        p99.After(0.92, function() -- line: 2483
            -- upvalues: p99 (copy), S (copy), Stage (copy), v531 (copy), v532 (copy), burstEmitter (copy), waterRing (copy), Debris (copy), Sequence (copy)
            p99.Answer()

            local t77 = {
                Texture = "rbxassetid://10439119562",
                Drag = 4,
                LightEmission = 0.55,
                Color = ColorSequence.new(v532, v531),
                Lifetime = NumberRange.new(0.5, 0.9),
                Speed = NumberRange.new(math.sqrt(S) * 14, math.sqrt(S) * 28),
                Rotation = NumberRange.new(90),
                Size = Sequence({
                    {
                        0,
                        math.sqrt(S) * 2.2
                    },
                    { 1, 0 }
                }),
                Transparency = Sequence({
                    { 0, 0 },
                    { 1, 0.4 }
                })
            }
            local Fish = p99.Fish
            local v539 = Fish and Fish.PrimaryPart
            local v540

            if v539 then
                local Attachment = Instance.new("Attachment")

                Attachment.Name = "RevealBody"
                Attachment.Parent = v539
                v540 = burstEmitter(Attachment, t77)
            end

            if v540 then
                v540.Orientation = Enum.ParticleOrientation.VelocityParallel
                v540.Shape = Enum.ParticleEmitterShape.Sphere
                v540:Emit(26)
                Debris:AddItem(v540, 1.2)
            end

            waterRing(p99, p99.Centre, 1, p99.Length * 1.8 + 3, 0.75, v531, 0.15)
            p99.After(0.14, function() -- line: 2503
                -- upvalues: p99 (copy), v532 (copy), waterRing (copy)
                waterRing(p99, p99.Centre, 1, p99.Length * 1.3 + 2, 0.6, v532, 0.3)
            end)
            p99.Flash(v532, 0.4, 0.35)
            p99.Burst(p99.Level, v531, {
                StarColor = v532
            })
            p99.Ripple(true, 2)
            Stage:Splash(0.6)
            p99.Shafts(true, 1.6)
            p99.Flood(0)
            p99.Sound("Magic_Logo", 1.05, 0.6)

            if p99.Rare then
                p99.Sound("CatchSecret", 1, 0.8)
            end
        end)
    end

    Styles.Yin = function(p102) -- line: 2519
        -- upvalues: burstEmitter (copy), ghostPart (copy), smooth (copy), waterRing (copy), wipe (copy), Debris (copy), Sequence (copy)
        local S, Stage = p102.S, p102.Stage
        local Dealer = Stage.Dealer
        local v541 = Color3.fromRGB(14, 14, 20)
        local v542 = Color3.fromRGB(226, 228, 245)
        local v543 = Color3.fromRGB(96, 98, 142)

        p102.Sound("YinYang", 0.8, 0.4)
        p102.ShellTint(Color3.fromRGB(70, 70, 92), 0.25)
        Stage:Tween(Stage.Tint, 0.5, {
            Value = Color3.fromRGB(16, 16, 24)
        }, Enum.EasingStyle.Sine)
        Dealer:Grade({
            Saturation = -0.4,
            Brightness = -0.03,
            Contrast = 0.1,
            TintColor = Color3.fromRGB(226, 228, 248)
        }, 0.5)

        local v544 = ghostPart("YinSeize", p102.Centre, p102.Folder)

        v544.Shape = Enum.PartType.Ball
        v544.Size = Vector3.new(1, 1, 1) * (p102.Length * 1.4 + 2)

        local v545 = v544.Size.X * 0.5
        local v546 = burstEmitter(v544, {
            Texture = "rbxassetid://124691020584550",
            Rate = 50,
            LightEmission = 0,
            Color = v541,
            Lifetime = NumberRange.new(0.4, 0.56),
            Speed = NumberRange.new(v545 * 1.3, v545 * 1.8),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-120, 120),
            Size = Sequence({
                {
                    0,
                    math.sqrt(S) * 0.85
                },
                {
                    1,
                    math.sqrt(S) * 0.2
                }
            }),
            Transparency = Sequence({
                { 0, 0.8 },
                { 0.3, 0.1 },
                { 1, 0.4 }
            })
        })

        v546.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2
        v546.FlipbookMode = Enum.ParticleFlipbookMode.Loop
        v546.FlipbookFramerate = NumberRange.new(2, 4)
        v546.FlipbookStartRandom = true
        v546.Shape = Enum.ParticleEmitterShape.Sphere
        v546.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
        v546.ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward
        v546.Enabled = true
        p102.Motion({
            Kind = "Custom",
            Duration = 0.65,
            Fn = function(p103, p104) -- Fn | line: 2561
                -- upvalues: S (copy), smooth (copy)
                local v547 = p103 * p103

                return -0.12 * S * smooth(p103), math.sin(p104 * 6) * 0.05235987755982989 * v547, -0.3839724354387525 * v547, -0.04 * v547, 0
            end
        })
        p102.After(0.6, function() -- line: 2571
            -- upvalues: p102 (copy), v542 (copy), v546 (copy), wipe (copy)
            v546.Enabled = false
            p102.Sound("Magical_Shield", 0.8, 0.45)
            wipe(p102, {
                Direction = "Down",
                Duration = 0.38,
                Thickness = 0.3,
                Color = v542,
                SparkColor = v542,
                OnDone = function() -- OnDone | line: 2580
                    -- upvalues: p102 (copy)
                    p102.Attach()
                end
            })
        end)
        p102.After(1, function() -- line: 2586
            -- upvalues: p102 (copy), S (copy), Stage (copy), v541 (copy), v542 (copy), v543 (copy), burstEmitter (copy), waterRing (copy), Debris (copy), Sequence (copy)
            p102.Answer()

            local t79 = {
                Texture = "rbxassetid://124691020584550",
                Drag = 3,
                LightEmission = 0,
                Color = ColorSequence.new(v541),
                Lifetime = NumberRange.new(0.7, 1.1),
                Speed = NumberRange.new(math.sqrt(S) * 9, math.sqrt(S) * 20),
                Acceleration = Vector3.new(0, math.sqrt(S) * -14, 0),
                Size = Sequence({
                    {
                        0,
                        math.sqrt(S) * 1.1
                    },
                    {
                        1,
                        math.sqrt(S) * 0.35
                    }
                }),
                Transparency = Sequence({
                    { 0, 0 },
                    { 0.7, 0.2 },
                    { 1, 1 }
                })
            }
            local Fish = p102.Fish
            local v551 = Fish and Fish.PrimaryPart
            local v552

            if v551 then
                local Attachment = Instance.new("Attachment")

                Attachment.Name = "RevealBody"
                Attachment.Parent = v551
                v552 = burstEmitter(Attachment, t79)
            end

            if v552 then
                v552.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2
                v552.FlipbookMode = Enum.ParticleFlipbookMode.Loop
                v552.FlipbookFramerate = NumberRange.new(2, 4)
                v552.FlipbookStartRandom = true
                v552.Shape = Enum.ParticleEmitterShape.Sphere
                v552.Orientation = Enum.ParticleOrientation.VelocityParallel
                v552.Squash = Sequence({
                    { 0, -1.2 },
                    { 1, -0.5 }
                })
                v552:Emit(30)
                Debris:AddItem(v552, 1.4)
            end

            waterRing(p102, p102.Centre, 1, p102.Length * 1.7 + 3, 0.8, v541, 0.1)
            p102.After(0.16, function() -- line: 2611
                -- upvalues: p102 (copy), v542 (copy), waterRing (copy)
                waterRing(p102, p102.Centre, 1, p102.Length * 1.25 + 2, 0.65, v542, 0.35)
            end)
            p102.Flash(v542, 0.12, 0.3)
            p102.Burst(p102.Level * 0.85, v543, {
                StarColor = v543
            })
            p102.Ripple(true, 2)
            Stage:Splash(0.6)
            p102.Shafts(true, 1.3)
            p102.Flood(0)
            p102.Sound("Magic_Explosion", 0.8, 0.45)

            if p102.Rare then
                p102.Sound("CatchSecret", 1, 0.8)
            end
        end)
    end

    Styles.None = function(p105) -- line: 2630
        -- upvalues: burstEmitter (copy), smooth (copy), quadOut (copy), FX (copy), Debris (copy), Sequence (copy), v1 (copy)
        local S = p105.S
        local v553 = p105.Stage.SizeRatio or 1

        p105.ShellTo(Color3.fromRGB(150, 205, 235), 0.12, 0.3)
        p105.Attach()
        p105.Answer()
        p105.Ripple(false, 1)
        p105.Sound("Twinkle", 1, 0.5)
        p105.Sound("WaterDrop", 1, 0.7)

        if v553 >= 1.004 then
            p105.After(0.18, function() -- line: 2640
                -- upvalues: p105 (copy), S (copy), smooth (copy), quadOut (copy), v1 (copy)
                p105.Motion({
                    Kind = "Custom",
                    Duration = 0.8,
                    Fn = function(_, p107) -- Fn | line: 2644
                        -- upvalues: S (copy), smooth (copy), quadOut (copy)
                        local v554 = if p107 < 0.14 then 0.18 * quadOut(p107 / 0.14)
                            elseif p107 < 0.36 then 0.18 - 0.12 * smooth((p107 - 0.14) / 0.22)
                            elseif p107 < 0.5 then 0.06 + 0.24 * quadOut((p107 - 0.36) / 0.14)
                            else 0.3 * (1 - smooth((p107 - 0.5) / 0.3))

                        return math.sin(math.clamp((p107 - 0.36) / 0.4, 0, 1) * 3.141592653589793) * 0.5 * S, 0, 0, v554, 0
                    end
                })
                p105.Ripple(false, 1)
                p105.Sound("Popping", 1.2, 0.5)
                p105.Burst(0.65, Color3.fromRGB(210, 235, 255), {
                    StarColor = v1
                })
                p105.After(0.36, function() -- line: 2662
                    -- upvalues: p105 (copy), v1 (copy)
                    p105.Ripple(true, 1)
                    p105.Sound("Popping", 1.45, 0.55)
                    p105.Sound("Growth", 1.3, 0.3)
                    p105.Burst(0.85, Color3.fromRGB(210, 235, 255), {
                        StarColor = v1
                    })
                    p105.Flash(v1, 0.4, 0.3)
                    p105.Stage:Splash(0.5)
                end)
            end)
        else
            p105.After(0.18, function() -- line: 2672
                -- upvalues: p105 (copy), S (copy), burstEmitter (copy), smooth (copy), FX (copy), Debris (copy), Sequence (copy)
                p105.Motion({
                    Kind = "Custom",
                    Duration = 0.75,
                    Fn = function(p108, p109) -- Fn | line: 2676
                        -- upvalues: S (copy), smooth (copy)
                        local v558 = -0.1 * smooth((math.min(p109 / 0.25, 1)))
                        local v559 = if p109 > 0.35 then 0.1 * smooth((math.min((p109 - 0.35) / 0.35, 1))) else 0
                        local v564 = math.sin(p109 * 3.141592653589793 * 2 * 3) * 0.13962634015954636 * math.clamp((p109 - 0.3) / 0.2, 0, 1) * (1 - p108)

                        return -0.3 * S * math.sin(math.min(p109 / 0.5, 1) * 3.141592653589793), 0, 0, v558 + v559, v564
                    end
                })
                p105.Sound("BubblePop", 0.6, 0.5)

                local t81 = {
                    Acceleration = Vector3.new(0, -34, 0),
                    Texture = FX.Droplet,
                    Color = Color3.fromRGB(180, 215, 240),
                    Lifetime = NumberRange.new(0.4, 0.7),
                    Speed = NumberRange.new(1, 3),
                    SpreadAngle = Vector2.new(180, 180),
                    Size = NumberSequence.new(math.sqrt(S) * 0.3, 0.1),
                    Transparency = Sequence({
                        { 0, 0.15 },
                        { 1, 1 }
                    })
                }
                local Fish = p105.Fish
                local v568 = Fish and Fish.PrimaryPart
                local v569

                if v568 then
                    local Attachment = Instance.new("Attachment")

                    Attachment.Name = "RevealBody"
                    Attachment.Parent = v568
                    v569 = burstEmitter(Attachment, t81)
                end

                if v569 then
                    v569:Emit(12)
                    Debris:AddItem(v569, 1)
                end

                p105.After(0.4, function() -- line: 2698
                    -- upvalues: p105 (copy)
                    p105.Ripple(false, 1)
                    p105.Sound("WaterPop", 0.9, 0.6)
                end)
            end)
        end
    end

    Styles.Removed = function(p110) -- line: 2709
        -- upvalues: burstEmitter (copy), ghostPart (copy), smooth (copy), FX (copy), Debris (copy), Sequence (copy)
        local S = p110.S
        local v570 = Color3.fromRGB(120, 130, 142)

        p110.ShellTo(v570, 0.14, 0.35)
        p110.Attach()
        p110.Answer()
        p110.Stage.ShaftTarget = 0.5
        p110.Stage.GlowTarget = 0.4
        p110.Flood(0)

        local v572 = ghostPart("Drain", Vector3.new(p110.Centre.X, p110.WaterY + 0.12, p110.Centre.Z), p110.Folder)
        local Attachment = Instance.new("Attachment")

        Attachment.Parent = v572
        burstEmitter(Attachment, {
            Texture = FX.Ring,
            Color = v570,
            Lifetime = NumberRange.new(0.6),
            Speed = NumberRange.new(0.25),
            SpreadAngle = Vector2.new(0, 0),
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Rotation = NumberRange.new(0, 360),
            Size = NumberSequence.new(p110.Length * 1.8 + 3, p110.Length * 0.4),
            Transparency = Sequence({
                { 0, 1 },
                { 0.2, 0.5 },
                { 1, 1 }
            })
        }):Emit(1)
        Debris:AddItem(v572, 1)
        p110.Sound("Magic_Explosion", 0.5, 0.55)
        p110.Motion({
            Kind = "Custom",
            Duration = 0.85,
            Fn = function(p111, p112) -- Fn | line: 2738
                -- upvalues: S (copy), smooth (copy)
                local v576 = -0.08 * smooth((math.min(p112 / 0.2, 1))) * (1 - smooth((math.clamp((p112 - 0.45) / 0.35, 0, 1))))
                local v580 = math.sin(p112 * 3.141592653589793 * 2 * 3.2) * 0.17453292519943295 * math.clamp((p112 - 0.25) / 0.15, 0, 1) * (1 - p111)

                return math.sin(math.clamp((p112 - 0.45) / 0.4, 0, 1) * 3.141592653589793) * 0.45 * S, 0, 0, v576, v580
            end
        })
        p110.After(0.3, function() -- line: 2745
            -- upvalues: p110 (copy), S (copy), burstEmitter (copy), FX (copy), Debris (copy), Sequence (copy)
            local t83 = {
                Acceleration = Vector3.new(0, -34, 0),
                Texture = FX.Droplet,
                Color = Color3.fromRGB(170, 190, 210),
                Lifetime = NumberRange.new(0.45, 0.75),
                Speed = NumberRange.new(2, 6),
                SpreadAngle = Vector2.new(180, 180),
                Size = NumberSequence.new(math.sqrt(S) * 0.35, 0.1),
                Transparency = Sequence({
                    { 0, 0.15 },
                    { 1, 1 }
                })
            }
            local Fish = p110.Fish
            local v583 = Fish and Fish.PrimaryPart
            local v584

            if v583 then
                local Attachment = Instance.new("Attachment")

                Attachment.Name = "RevealBody"
                Attachment.Parent = v583
                v584 = burstEmitter(Attachment, t83)
            end

            if v584 then
                v584:Emit(26)
                Debris:AddItem(v584, 1)
            end

            p110.Ripple(false, 1)
        end)
        p110.After(0.55, function() -- line: 2762
            -- upvalues: p110 (copy)
            p110.Sound("WaterPop", 0.85, 0.6)
            p110.Ripple(true, 1)
            p110.Stage:Splash(0.4)
        end)
    end

    function t10.For(p113, p114) -- line: 2771
        -- upvalues: Styles (copy)
        if p113 then
            local v585 = Styles[p113]

            if v585 then
                return v585, p113
            end

            return Styles.Default, "Default"
        end

        if p114 == "Removed" then
            return Styles.Removed, "Removed"
        end

        return Styles.None, "None"
    end

    return t10
end
