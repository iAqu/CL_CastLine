-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local v1 = Color3.fromRGB(255, 214, 110)
local v2 = Color3.fromRGB(20, 14, 8)
local v3 = UDim2.new(4.4, 0, 0.8, 0)
local v4 = Color3.fromRGB(46, 46, 52)
local v5 = Color3.fromRGB(110, 70, 42)
local v6 = Color3.fromRGB(120, 104, 92)
local v7 = Color3.fromRGB(255, 150, 60)
local v8 = Color3.fromRGB(235, 228, 218)
local v9 = Color3.fromRGB(245, 242, 236)
local v10 = Color3.fromRGB(150, 89, 48)

return function(p1) -- line: 25
    -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy), v9 (copy), v10 (copy)
    local D, Kit, Fx, Set = p1.D, p1.Kit, p1.Fx, p1.Set
    local t1 = {}
    local t2 = {}
    local t3 = {}
    local t4 = {}

    local function strip(p2) -- line: 32
        for _, descendant in ipairs(p2:GetDescendants()) do
            if descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") or descendant:IsA("Constraint") or descendant:IsA("LuaSourceContainer") then
                descendant:Destroy()
            elseif descendant:IsA("BasePart") then
                descendant.Anchored = true
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
                descendant.Massless = true
                descendant.CastShadow = false
            end
        end
    end

    local function headLift(p3) -- line: 48
        local Head = p3.Head

        return (math.clamp((p3:HeadTop().Y - (Head.Position.Y + Head.Size.Y / 2)) * 0.75, 0, 1.4))
    end

    function t1.Hat(p4, p5) -- line: 54
        -- upvalues: D (copy), Set (copy), t2 (copy), strip (copy)
        if t2[p4] then
            return t2[p4]
        end

        local HatSource = Set.HatSource

        if not (HatSource and p4 and p4.Head) then
            return nil
        end

        local clone = HatSource:Clone()
        local Handle = clone:FindFirstChild("Handle")

        if Handle and Handle:IsA("BasePart") then
            local v12 = p5 or 1
            local HatAttachment = Handle:FindFirstChild("HatAttachment")
            local Model = Instance.new("Model")

            Model.Name = "CrewHat"
            Handle.Parent = Model
            clone:Destroy()
            strip(Model)

            if v12 ~= 1 then
                Handle.Size *= v12

                local SpecialMesh = Handle:FindFirstChildOfClass("SpecialMesh")

                if SpecialMesh then
                    SpecialMesh.Scale *= v12
                    SpecialMesh.Offset *= v12
                end
            end

            local Head = p4.Head
            local HatAttachment2 = Head:FindFirstChild("HatAttachment")
            local v13 = if not (HatAttachment2 and HatAttachment2:IsA("Attachment")) then CFrame.new(0, Head.Size.Y / 2, 0) else HatAttachment2.CFrame
            local v14 = if not (HatAttachment and HatAttachment:IsA("Attachment")) then CFrame.new() else CFrame.new(HatAttachment.Position * v12) * HatAttachment.CFrame.Rotation
            local t5 = {
                Mode = "Hidden",
                Part = Handle,
                Model = Model,
                Entry = p4,
                Scale = v12
            }
            local new = CFrame.new
            local Head2 = p4.Head

            t5.Offset = v13 * new(0, math.clamp((p4:HeadTop().Y - (Head2.Position.Y + Head2.Size.Y / 2)) * 0.75, 0, 1.4), 0) * v14:Inverse()
            Handle.LocalTransparencyModifier = 1
            Model.Parent = D.Folder
            t2[p4] = t5

            return t5
        end

        clone:Destroy()

        return nil
    end

    local function weld(p6) -- line: 101
        if p6.Weld then
            return
        end

        local Weld = Instance.new("Weld")

        Weld.Part0 = p6.Entry.Head
        Weld.Part1 = p6.Part
        Weld.C0 = p6.Offset
        Weld.Parent = p6.Part
        p6.Part.Anchored = false
        p6.Weld = Weld
    end

    local function unweld(p7) -- line: 113
        if p7.Weld then
            p7.Weld:Destroy()
            p7.Weld = nil
        end

        p7.Part.Anchored = true
    end

    function t1.Wear(p8, p9) -- line: 121
        -- upvalues: t1 (copy)
        local v16 = t1.Hat(p8, p9)

        if not v16 then
            return
        end

        v16.Mode = "Worn"
        v16.Landed = nil
        v16.Part.LocalTransparencyModifier = 0

        if not v16.Weld then
            local Weld = Instance.new("Weld")

            Weld.Part0 = v16.Entry.Head
            Weld.Part1 = v16.Part
            Weld.C0 = v16.Offset
            Weld.Parent = v16.Part
            v16.Part.Anchored = false
            v16.Weld = Weld
        end

        if v16.Weld then
            v16.Weld.C0 = v16.Offset
        end
    end

    function t1.Unhat(p10) -- line: 134
        -- upvalues: t2 (copy)
        local v17 = t2[p10]

        if not v17 then
            return
        end

        if v17.Weld then
            v17.Weld:Destroy()
            v17.Weld = nil
        end

        v17.Part.Anchored = true
        v17.Mode = "Hidden"
        v17.Part.LocalTransparencyModifier = 1
    end

    function t1.Toss(p11, p12, p13, p14) -- line: 142
        -- upvalues: p1 (copy), D (copy), Fx (copy), t1 (copy), t2 (copy), v8 (copy)
        p1.At(p12, function() -- line: 143
            -- upvalues: p11 (copy), p13 (copy), p14 (copy), p1 (copy), t1 (copy)
            local v18 = t1.Hat(p11, p14)

            if not v18 then
                return
            end

            if v18.Weld then
                v18.Weld:Destroy()
                v18.Weld = nil
            end

            v18.Part.Anchored = true
            v18.Mode = "Toss"
            v18.At = p1.Clock.T

            if type(p13) == "function" then
                v18.From = p13()
            else
                v18.From = p13
            end

            p1.Sfx("Swoosh", 0.25, 1.5)
        end)
        p1.At(p12 + 0.5, function() -- line: 154
            -- upvalues: p11 (copy), p14 (copy), p1 (copy), D (copy), Fx (copy), t2 (copy), v8 (copy)
            local v19 = t2[p11]

            if not v19 or v19.Mode ~= "Toss" then
                return
            end

            v19.Mode = "Worn"
            v19.Landed = p1.Clock.T

            if not v19.Weld then
                local Weld = Instance.new("Weld")

                Weld.Part0 = v19.Entry.Head
                Weld.Part1 = v19.Part
                Weld.C0 = v19.Offset
                Weld.Parent = v19.Part
                v19.Part.Anchored = false
                v19.Weld = Weld
            end

            p1.Sfx("U16Pop", 0.5, (p14 or 1) < 1 and 1.7 or 1)
            Fx.Mist(D, p11.Head.Position + Vector3.new(0, 1.2, 0), 0.22, v8, 6)
        end)
    end

    p1.Every(function(p15) -- line: 165
        -- upvalues: Kit (copy), t2 (copy), t4 (copy)
        for v20, v21 in pairs(t2) do
            local Head = v20.Head

            if v21.Mode == "Hidden" then
                v21.Part.LocalTransparencyModifier = 1
            elseif Head and Head.Parent then
                if v21.Mode == "Toss" then
                    local v22 = (p15 - v21.At) / 0.5
                    local v23 = Head.CFrame * v21.Offset

                    if v22 >= 0 then
                        local v24 = v21.From or v23.Position + Vector3.new(0, 4, 0)
                        local v25 = math.min(v22, 1)
                        local v26 = Kit.bezier(v24, v24:Lerp(v23.Position, 0.5) + Vector3.new(0, 2.6, 0), v23.Position, v25)

                        v21.Part.CFrame = CFrame.new(v26) * v23.Rotation * CFrame.Angles((1 - v25) * 0.5, (1 - v25) * 3.141592653589793 * 3, 0)
                        v21.Part.LocalTransparencyModifier = 1 - Kit.smooth(v25 / 0.15)
                    end
                elseif v21.Mode == "Worn" then
                    v21.Part.LocalTransparencyModifier = 0

                    if v21.Landed and v21.Weld then
                        local v27 = p15 - v21.Landed

                        if v27 < 0.6 then
                            v21.Weld.C0 = v21.Offset * CFrame.new(0, -0.14 * v21.Scale * Kit.wobble(v27, 4, 7), 0) * CFrame.Angles(0.12 * Kit.wobble(v27, 3, 6), 0, 0)
                        else
                            v21.Weld.C0 = v21.Offset
                            v21.Landed = nil
                        end
                    end
                elseif v21.Mode == "Free" and v21.CFrame then
                    v21.Part.LocalTransparencyModifier = 0
                    v21.Part.CFrame = v21.CFrame
                end
            else
                v21.Part.LocalTransparencyModifier = 1
            end
        end

        for v28, v29 in pairs(t4) do
            if v28.Parent and v29.Entry.Root then
                v28:PivotTo(v29.Entry.Root.CFrame * v29.Offset)
            end
        end
    end)

    function t1.Tag(p16, p17) -- line: 203
        -- upvalues: p1 (copy), D (copy), Fx (copy), t2 (copy), t3 (ref), v1 (copy), v2 (copy), v3 (copy)
        p1.At(p17, function() -- line: 204
            -- upvalues: p16 (copy), p1 (copy), D (copy), Fx (copy), t2 (copy), t3 (ref), v1 (copy), v2 (copy), v3 (copy)
            local BillboardGui, v30, v31

            if not p16 or not p16.Head or p1.Skipped() then
                return
            else
                local v33 = t2[p16]

                BillboardGui = Instance.new("BillboardGui")
                BillboardGui.Name = "CrewTag"
                BillboardGui.Adornee = p16.Head
                BillboardGui.Size = v3

                local Head = p16.Head

                v30 = math.clamp((p16:HeadTop().Y - (Head.Position.Y + Head.Size.Y / 2)) * 0.75, 0, 1.4) + 2.6
                v31 = if v33 then 0.2 else 0
            end

            BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, v30 + v31, 0)
            BillboardGui.LightInfluence = 0
            BillboardGui.MaxDistance = 250

            local Frame = Instance.new("Frame")

            Frame.AnchorPoint = Vector2.new(0.5, 0.5)
            Frame.Position = UDim2.fromScale(0.5, 0.5)
            Frame.Size = UDim2.fromScale(1, 1)
            Frame.BackgroundColor3 = v2
            Frame.BackgroundTransparency = 1
            Frame.Parent = BillboardGui

            local UICorner = Instance.new("UICorner")

            UICorner.CornerRadius = UDim.new(0.5, 0)
            UICorner.Parent = Frame

            local UIStroke = Instance.new("UIStroke")

            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            UIStroke.Color = v1
            UIStroke.Thickness = 2
            UIStroke.Transparency = 1
            UIStroke.Parent = Frame

            local TextLabel = Instance.new("TextLabel")

            TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            TextLabel.Position = UDim2.fromScale(0.5, 0.5)
            TextLabel.Size = UDim2.fromScale(0.86, 0.72)
            TextLabel.BackgroundTransparency = 1
            TextLabel.Font = Enum.Font.FredokaOne
            TextLabel.TextScaled = true
            TextLabel.Text = "FATHOM'S CREW"
            TextLabel.TextColor3 = v1
            TextLabel.TextTransparency = 1
            TextLabel.Parent = Frame

            local UIScale = Instance.new("UIScale")

            UIScale.Scale = 0.3
            UIScale.Parent = Frame
            BillboardGui.Parent = D.Folder
            Fx.Tween(UIScale, 0.35, {
                Scale = 1
            }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            Fx.Tween(Frame, 0.2, {
                BackgroundTransparency = 0.25
            })
            Fx.Tween(UIStroke, 0.2, {
                Transparency = 0.1
            })
            Fx.Tween(TextLabel, 0.2, {
                TextTransparency = 0
            })

            local t6 = t3

            table.insert(t6, {
                Gui = BillboardGui,
                Pill = Frame,
                Edge = UIStroke,
                Label = TextLabel
            })
            p1.Sfx("U16Pop", 0.25, 1.35)
        end)
    end

    function t1.HideTags(p18) -- line: 255
        -- upvalues: Fx (copy), t3 (ref)
        for _, v36 in ipairs(t3) do
            Fx.Tween(v36.Pill, p18, {
                BackgroundTransparency = 1
            })
            Fx.Tween(v36.Edge, p18, {
                Transparency = 1
            })
            Fx.Tween(v36.Label, p18, {
                TextTransparency = 1
            })
            task.delay(p18 + 0.05, function() -- line: 260
                -- upvalues: v36 (copy)
                v36.Gui:Destroy()
            end)
        end

        t3 = {}
    end

    function t1.Pan(p19) -- line: 267
        -- upvalues: p1 (copy), D (copy), Kit (copy), Fx (copy), v4 (copy), v5 (copy)
        local Model = Instance.new("Model")

        Model.Name = "ChefPan"
        Model.Parent = D.Folder

        local v37 = Fx.Part(Model, {
            Name = "Pan",
            Size = Vector3.new(0.24, 2.2, 2.2),
            Shape = Enum.PartType.Cylinder,
            Color = v4,
            Material = Enum.Material.Metal
        })
        local v38 = Fx.Part(Model, {
            Name = "Lip",
            Size = Vector3.new(0.4, 2.36, 2.36),
            Transparency = 0.6,
            Shape = Enum.PartType.Cylinder,
            Color = v4,
            Material = Enum.Material.Metal
        })
        local v39 = Fx.Part(Model, {
            Name = "PanHandle",
            Size = Vector3.new(1.4, 0.24, 0.24),
            Shape = Enum.PartType.Cylinder,
            Color = v5,
            Material = Enum.Material.Wood
        })
        local t8 = {
            Tilt = 0,
            Lift = 0,
            Hidden = false,
            Spin = 0,
            Model = Model
        }

        function t8.Hold(p20, p21) -- line: 275
            -- upvalues: t8 (copy)
            t8.Carry = p20
            t8.CarryHeight = p21 or 0.5
        end

        function t8.Center() -- line: 279
            -- upvalues: p19 (copy), t8 (copy)
            if t8.Frame then
                return t8.Frame.Position
            end

            return p19.Root.Position
        end

        p1.Every(function(_) -- line: 282
            -- upvalues: p19 (copy), v37 (copy), v38 (copy), v39 (copy), t8 (copy), Kit (copy)
            local RightHand = p19.Model:FindFirstChild("RightHand")

            if RightHand and p19.Root then
                local v40 = Kit.flat(p19.Root.CFrame.LookVector)
                local RightHandPosition = RightHand.Position
                local v41 = RightHandPosition + v40 * 1.6 + Vector3.new(0, 1, 0) * (0.1 + t8.Lift)
                local v42 = v41 - v40 * 1.1
                local v43 = v42 - RightHandPosition

                v39.Size = Vector3.new(math.max(v43.Magnitude, 0.4), 0.24, 0.24)

                if v43.Magnitude > 0.05 then
                    v39.CFrame = CFrame.lookAt(RightHandPosition:Lerp(v42, 0.5), v42) * CFrame.Angles(0, 1.5707963267948966, 0)
                end

                local v45 = CFrame.lookAt(v41, v41 + v40) * CFrame.Angles(t8.Tilt, 0, 0)

                v37.CFrame = v45 * CFrame.Angles(0, 0, 1.5707963267948966)
                v38.CFrame = v45 * CFrame.new(0, 0.08, 0) * CFrame.Angles(0, 0, 1.5707963267948966)
                t8.Frame = v45

                local v46 = if t8.Hidden then 1 else 0

                v37.LocalTransparencyModifier = v46
                v38.LocalTransparencyModifier = v46
                v39.LocalTransparencyModifier = v46

                local Carry = t8.Carry

                if Carry and Carry.Parent then
                    Carry:PivotTo(v45 * CFrame.new(0, t8.CarryHeight, 0) * CFrame.Angles(0, t8.Spin, 0))
                end
            end
        end)

        return t8
    end

    function t1.Zip(p23, p24, p25, p26, p27) -- line: 312
        -- upvalues: p1 (copy), D (copy), Kit (copy), Fx (copy), v8 (copy)
        local v47 = p27 or 0.14
        local t9 = {}

        t9[1] = nil

        local v48 = false

        p1.At(p24, function() -- line: 316
            -- upvalues: p23 (copy), t9 (copy), v48 (ref), p1 (copy), D (copy), Fx (copy), v8 (copy)
            if not p23 then
                return
            end

            t9[1] = p23:FeetPosition()
            v48 = false
            Fx.Mist(D, t9[1] + Vector3.new(0, 2, 0), 0.45, v8, 9)
            p1.Sfx("Swoosh", 0.5, 1.6)
        end)
        p1.Every(function(p28) -- line: 325
            -- upvalues: p23 (copy), p24 (copy), p25 (copy), p26 (copy), v47 (copy), t9 (copy), v48 (ref), D (copy), Kit (copy), Fx (copy), v8 (copy)
            if t9[1] and not v48 then
                local v50 = (p28 - p24) / v47

                if v50 >= 1 then
                    v48 = true
                    p23:Stand(p25, p26)
                    Fx.Mist(D, p25 + Vector3.new(0, 2, 0), 0.45, v8, 9)
                else
                    p23:Stand(t9[1]:Lerp(p25, Kit.smooth((math.max(v50, 0)))), p26)
                end
            end
        end)
    end

    function t1.Roast(p29, p30) -- line: 340
        -- upvalues: p1 (copy), D (copy), Fx (copy), v6 (copy), v7 (copy)
        local v52 = if p30 then 1.3 else 0.75

        Fx.Mist(D, p29, v52, v6, p30 and 22 or 14)
        Fx.Sparkle(D, p29, v7, p30 and 22 or 12, v52 * 0.55)

        local v53 = p1.Sfx("U16Sizzle", if p30 then 0.7 else 0.5, 1, 2)

        if v53 then
            task.delay(0.9, function() -- line: 346
                -- upvalues: v53 (copy), D (copy)
                if v53.Parent then
                    D:FadeSound(v53, 0, 0.5, true)
                end
            end)
        end

        p1.Sfx("U16Steam", 0.3, 1.25)
        p1.Punch(0.06, 0, 0.3)
    end

    function t1.Steam(p31, p32, p33) -- line: 356
        -- upvalues: D (copy), Fx (copy), v9 (copy)
        p33 = p33 or 1

        local v56 = Fx.Stream(D, p31, {
            LightEmission = 0.1,
            LightInfluence = 0.7,
            Texture = Fx.TEX.Soft,
            Color = ColorSequence.new(v9),
            Rate = p32,
            Lifetime = NumberRange.new(1.4, 2.4),
            Speed = NumberRange.new(1.2 * p33, 2.6 * p33),
            SpreadAngle = Vector2.new(14, 14),
            EmissionDirection = Enum.NormalId.Top,
            Acceleration = Vector3.new(0.4, 1.2 * p33, 0),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-30, 30),
            Size = Fx.AK.Seq({
                {
                    0,
                    0.5 * p33
                },
                {
                    1,
                    2.4 * p33
                }
            }),
            Transparency = Fx.AK.Seq({
                { 0, 1 },
                { 0.2, 0.62 },
                { 1, 1 }
            })
        })

        v56.Enabled = true

        return v56
    end

    function t1.Fish(p34, p35) -- line: 378
        -- upvalues: Set (copy)
        local v57 = Set.Fish and Set.Fish[p34]
        local Roast

        if v57 then
            if p35 then
                Roast = v57.Roast

                if not Roast then
                    return v57.Raw
                end
            else
                Roast = v57.Raw
            end
        else
            Roast = v57
        end

        return Roast
    end

    function t1.Carry(p36, p37, p38) -- line: 382
        -- upvalues: t4 (copy)
        if p36 and p37 then
            t4[p36] = {
                Entry = p37,
                Offset = p38
            }
        end
    end

    function t1.Drop(p39) -- line: 387
        -- upvalues: t4 (copy)
        if p39 then
            t4[p39] = nil
        end
    end

    function t1.Park(p40) -- line: 392
        -- upvalues: Set (copy), t4 (copy)
        if p40 then
            t4[p40] = nil
            p40:PivotTo(Set.Park)
        end
    end

    function t1.Free(p41, p42) -- line: 398
        -- upvalues: t2 (copy)
        local v58 = t2[p41]

        if not v58 then
            return
        end

        if v58.Weld then
            v58.Weld:Destroy()
            v58.Weld = nil
        end

        v58.Part.Anchored = true
        v58.Mode = "Free"
        v58.CFrame = p42
    end

    function t1.HatOf(p43) -- line: 406
        -- upvalues: t2 (copy)
        return t2[p43]
    end

    function t1.Tint(p44, p45) -- line: 409
        for _, descendant in ipairs(p44:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Color = p45

                local SpecialMesh = descendant:FindFirstChildOfClass("SpecialMesh")

                if SpecialMesh then
                    SpecialMesh.VertexColor = Vector3.new(p45.R, p45.G, p45.B) * 1.4
                end
            elseif descendant:IsA("SurfaceAppearance") then
                descendant.Color = p45
            end
        end

        if not p44:IsA("BasePart") then
            return
        end

        p44.Color = p45

        local SpecialMesh = p44:FindFirstChildOfClass("SpecialMesh")

        if not SpecialMesh then
            return
        end

        SpecialMesh.VertexColor = Vector3.new(p45.R, p45.G, p45.B) * 1.4
    end

    t1.ROAST_COLOR = v10
    t1.HAT_TOSS = 0.5

    return t1
end
