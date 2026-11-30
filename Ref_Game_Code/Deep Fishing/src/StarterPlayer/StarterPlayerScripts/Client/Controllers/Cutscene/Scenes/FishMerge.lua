-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local Puppet = require(script.Parent.Parent:WaitForChild("Puppet"))
local lerp = math.lerp
local t1 = {
    { 0, 0 },
    { 2.4, 0.8 },
    { 4.800000000000001, 1.6 },
    { 6.4, 7 },
    { 7.5, 16 },
    { 8.2, 34 }
}
local t2 = {
    { 0, 0 },
    { 4.800000000000001, 0 },
    { 6.4, 1 },
    { 7.5, 5 },
    { 8.2, 14 },
    { 8.899999999999999, 1 },
    { 12.499999999999998, 1 },
    { 13.999999999999998, 6 },
    { 14.599999999999998, 22 }
}
local t3 = {
    { 0, 1 },
    { 8.2, 1 },
    { 8.899999999999999, 0.1 },
    { 12.499999999999998, 0.2 },
    { 13.999999999999998, 1 },
    { 17.599999999999998, 1 },
    { 19.2, 0 }
}
local t4 = {
    { 0, 0 },
    { 8.2, 0 },
    { 9.499999999999998, 1 },
    { 17.599999999999998, 1 },
    { 19.2, 0 }
}
local t5 = {
    ColorCorrection = {
        Saturation = -0.1,
        Brightness = -0.06,
        Contrast = 0.12,
        TintColor = Color3.fromRGB(205, 215, 245)
    },
    Bloom = {
        Intensity = 1,
        Size = 32,
        Threshold = 1.2
    }
}
local t6 = {
    JungleTree = true,
    WatchTree = true,
    DeckTree = true,
    GiantTree = true
}
local t7 = {
    Leaves = true,
    VineLeaf = true
}
local v1 = Color3.fromRGB(90, 255, 170)
local v2 = Color3.fromRGB(150, 235, 110)
local t8 = {
    Waist = { -7, 0, 0 }
}
local t9 = {
    Waist = { 9, 0, 0 },
    Neck = { 6, 0, 0 }
}
local t10 = {
    Waist = { 0, 0, 0 },
    Neck = { 0, 0, 0 }
}

local function flat(p1) -- line: 225
    local v3 = Vector3.new(p1.X, 0, p1.Z)

    if v3.Magnitude > 0.001 then
        return v3.Unit
    end

    return (Vector3.new(0, 0, 1))
end

local function window(p2, p3, p4) -- line: 230
    return (math.clamp((p2 - p3) / p4, 0, 1))
end

local function bezier(p5, p6, p7, p8) -- line: 234
    return p5:Lerp(p6, p8):Lerp(p6:Lerp(p7, p8), p8), (p6 - p5):Lerp(p7 - p6, p8)
end

local function keyed(p9, p10) -- line: 239
    -- upvalues: lerp (copy)
    for i = 2, #p9 do
        if p10 < p9[i][1] then
            local v5 = p9[i - 1]
            local v6 = p9[i]
            local v7 = v5[2]
            local v8 = v6[2]
            local v9 = v5[1]
            local v10 = v6[1] - v5[1]

            return (lerp(v7, v8, (math.clamp((p10 - v9) / v10, 0, 1))))
        end
    end

    return p9[#p9][2]
end

local function backOut(p11) -- line: 249
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p11, 0, 1), Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

local function newSkipButton(p12) -- line: 253
    -- upvalues: UserInputService (copy)
    local v13 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
    local TextButton = Instance.new("TextButton")

    TextButton.Name = "Skip"
    TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
    TextButton.Position = UDim2.fromScale(0.915, 0.05)
    TextButton.Size = UDim2.fromScale(0.3, 0.05)
    TextButton.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
    TextButton.BackgroundTransparency = 0.45
    TextButton.AutoButtonColor = false
    TextButton.Font = Enum.Font.FredokaOne
    TextButton.TextScaled = true
    TextButton.Text = v13 and "Tap to Skip" or "Click to Skip"
    TextButton.TextColor3 = Color3.new(1, 1, 1)
    TextButton.TextTransparency = 0.1
    TextButton.Modal = true
    TextButton.Visible = false
    TextButton.ZIndex = 20

    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")

    UIAspectRatioConstraint.AspectRatio = 3.6
    UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height
    UIAspectRatioConstraint.Parent = TextButton

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(0.5, 0)
    UICorner.Parent = TextButton

    local UIPadding = Instance.new("UIPadding")

    UIPadding.PaddingTop = UDim.new(0.2, 0)
    UIPadding.PaddingBottom = UDim.new(0.2, 0)
    UIPadding.PaddingLeft = UDim.new(0.1, 0)
    UIPadding.PaddingRight = UDim.new(0.1, 0)
    UIPadding.Parent = TextButton

    local UIStroke = Instance.new("UIStroke")

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Thickness = 0.04
    UIStroke.Color = Color3.new(1, 1, 1)
    UIStroke.Transparency = 0.7
    UIStroke.Parent = TextButton
    TextButton.Parent = p12

    return TextButton
end

return function(p13, p14) -- line: 295
    -- upvalues: Lighting (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), UserInputService (copy), Smoothstep (copy), Puppet (copy), lerp (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), t7 (copy), v1 (copy), v2 (copy), t8 (copy), t9 (copy), t10 (copy), keyed (copy), backOut (copy), newSkipButton (copy)
    if not p13.Player.Character then
        error("fish_merge_no_character")
    end

    p13.FadeFrame.BackgroundTransparency = 0
    p13:Letterbox(true, 0.01)
    p14.ClearAltars()

    local Axis, Centre = p14.Axis, p14.Centre
    local LookVector, RightVector = Axis.LookVector, Axis.RightVector
    local v14 = p14.MyAltar - Centre
    local X = v14.X
    local v16 = Vector3.new(X, 0, v14.Z)
    local v17 = if v16.Magnitude > 0.001 then v16.Unit else Vector3.new(0, 0, 1)
    local v18 = RaycastParams.new()

    v18.FilterType = Enum.RaycastFilterType.Exclude
    v16 = {
        p13.Folder
    }

    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character then
            table.insert(v16, player.Character)
        end
    end

    v18.FilterDescendantsInstances = v16

    local function floorAt(p15) -- line: 319
        -- upvalues: v18 (copy)
        local v19 = workspace:Raycast(p15 + Vector3.new(0, 4, 0), Vector3.new(-0, -30, -0, -0), v18)

        if v19 then
            return v19.Position
        end

        return p15
    end

    local v20 = Centre + LookVector * 7.5
    local v15 = workspace:Raycast(v20 + Vector3.new(0, 4, 0), Vector3.new(-0, -30, -0, -0), v18)

    if v15 then
        v20 = v15.Position
    end

    local function rigAt(p16, p17) -- line: 325
        -- upvalues: p13 (copy), Centre (copy), LookVector (copy), v18 (copy), Puppet (copy)
        local v21 = Centre + p16 * 7 + LookVector * 7.5
        local v22 = workspace:Raycast(v21 + Vector3.new(0, 4, 0), Vector3.new(-0, -30, -0, -0), v18)

        if v22 then
            v21 = v22.Position
        end

        local lookAt = CFrame.lookAt
        local v23 = Centre - v21
        local v24 = Vector3.new(v23.X, 0, v23.Z)
        local v26 = p13:CloneRig(lookAt(v21, v21 + (if v24.Magnitude > 0.001 then v24.Unit else Vector3.new(0, 0, 1))), p17)

        if not v26 then
            return nil
        end

        local RodBack = v26.Model:FindFirstChild("RodBack")

        if RodBack then
            RodBack:Destroy()
        end

        v26.Base = v26.Root.CFrame

        if v26.IsR15 then
            v26.Puppet = Puppet.new(v26.Model, {
                Mode = "Layer",
                Speed = function() -- Speed | line: 339
                    -- upvalues: p13 (copy)
                    return p13.TimeScale
                end
            })
            p13:Track(function() -- line: 343
                -- upvalues: v26 (copy)
                v26.Puppet:Destroy()
            end)
        end

        return v26
    end

    local v27 = rigAt(v17, nil)

    if not v27 then
        error("fish_merge_no_rig")
    end

    local v28 = if p14.Partner then rigAt(-v17, p14.Partner) else nil
    local t11 = {
        v27
    }

    if v28 then
        table.insert(t11, v28)
    end

    p13:HideOthers()
    p13:HoldDaylight()

    local Station = p14.Station and p14.Station:FindFirstChild("NameAttachment")
    local BillboardGui = Station and Station:FindFirstChildOfClass("BillboardGui")

    if BillboardGui and BillboardGui.Enabled then
        BillboardGui.Enabled = false
        p13:Track(function() -- line: 366
            -- upvalues: BillboardGui (copy)
            BillboardGui.Enabled = true
        end)
    end

    local function lookAll(p18) -- line: 371
        -- upvalues: t11 (copy)
        for _, v29 in ipairs(t11) do
            if v29.Puppet then
                v29.Puppet:LookAt(p18)
            end
        end
    end

    local function holdAll(p19, p20, p21) -- line: 378
        -- upvalues: t11 (copy)
        for _, v30 in ipairs(t11) do
            if v30.Puppet then
                v30.Puppet:Hold(p19, p21 or 1, p20)
            end
        end
    end

    local function cut(p22) -- line: 385
        -- upvalues: p13 (copy)
        p13:Shot(p22)
        p13:Punch(0, 8, 0.25)
    end

    local v31 = Centre - Vector3.new(0, 500, 0)
    local Sprite, Colors = p14.Sprite, p14.Colors

    local function newRider(p23, p24, p25, p26) -- line: 394
        -- upvalues: p13 (copy), p14 (copy), Centre (copy), Sprite (copy), Colors (copy)
        local v32 = p14.BuildFish({
            Name = p23.Name,
            Mutation = p23.Mutation
        }, 6)

        if not v32 then
            return nil
        end

        local v33 = p14.RestFor(v32, p24, Centre, 1.4)

        v32:PivotTo(v33)
        v32.Parent = p13.Folder
        p14.Aura(v32, p23.Mutation)

        local v34 = p13:Anchor(v33.Position)
        local Parent = v34.Parent
        local Attachment = Instance.new("Attachment")

        Attachment.Position = Vector3.new(0, 0.5, 0)
        Attachment.Parent = Parent

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Position = Vector3.new(-0, -0.5, -0, -0)
        Attachment2.Parent = Parent

        local Trail = Instance.new("Trail")

        Trail.Attachment0 = Attachment
        Trail.Attachment1 = Attachment2
        Trail.Lifetime = 0.25
        Trail.LightEmission = 1
        Trail.LightInfluence = 0
        Trail.FaceCamera = true
        Trail.Color = ColorSequence.new(Colors.Water, Colors.Jade)
        Trail.Transparency = NumberSequence.new(0.5, 1)
        Trail.WidthScale = NumberSequence.new(1, 0)
        Trail.Enabled = false
        Trail.Parent = Parent

        local v35 = p13:Emitter(v34, {
            LightEmission = 1,
            LightInfluence = 0,
            Acceleration = Vector3.new(0, -40, 0),
            Rate = 24,
            Texture = Sprite.Droplet,
            Color = ColorSequence.new(Colors.Drop, Colors.Water),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.35),
                NumberSequenceKeypoint.new(1, 0.2)
            }),
            Transparency = NumberSequence.new(0.1, 1),
            Lifetime = NumberRange.new(0.5, 0.8),
            Speed = NumberRange.new(0, 1),
            SpreadAngle = Vector2.new(180, 180)
        })

        return {
            Model = v32,
            Rest = v33,
            Scale = v32:GetScale(),
            Follow = Parent,
            Trail = Trail,
            Drips = v35,
            Takeoff = p25,
            Phase = p26,
            WigglePhase = math.random() * 6.283185307179586,
            Last = v33.Position
        }
    end

    local t12 = {}

    for _, v36 in ipairs({
            {
                p14.Mine,
                p14.MyAltar,
                2.8, 0
            },
            {
                p14.Theirs,
                p14.TheirAltar,
                4.1000000000000005, 3.141592653589793
            }
        }) do
        local v37 = v36[1] and newRider(v36[1], v36[2], v36[3], v36[4])

        if v37 then
            table.insert(t12, v37)
        end
    end

    local function streamEnd(p27) -- line: 461
        -- upvalues: p13 (copy)
        local v38 = p13:Anchor(p27)

        v38.CFrame = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(0, 1, 0), (Vector3.new(0, 0, 1)))

        return v38
    end

    local v39 = p13:Anchor(Centre)

    v39.CFrame = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(0, 1, 0), (Vector3.new(0, 0, 1)))

    local t13 = {}

    for _, v40 in ipairs({
            p14.MyAltar,
            p14.TheirAltar
        }) do
        local _ipairs = ipairs
        local Stream = p14.Stream
        local v41 = p13:Anchor(v40 + Vector3.new(0, 3.4, 0))

        v41.CFrame = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(0, 1, 0), (Vector3.new(0, 0, 1)))

        for _, v42 in _ipairs(Stream(v41, v39, p13.Folder)) do
            v42.Width0 = v42.Beam.Width0
            v42.Width1 = v42.Beam.Width1
            table.insert(t13, v42)
        end
    end

    local function buildBig(p28, p29) -- line: 476
        -- upvalues: p13 (copy), p14 (copy), LookVector (copy), v31 (copy)
        local v43 = p14.BuildFish({
            Name = p14.Result,
            Mutation = p28 and p28.Mutation
        }, p29)

        if not v43 then
            return nil
        end

        local Scale = v43:GetScale()
        local v44 = CFrame.lookAt(Vector3.new(0, 0, 0), LookVector)
        local v45 = p14.CentreOffset(v43, v44)

        v43:PivotTo(CFrame.new(v31))
        v43.Parent = p13.Folder
        p14.Aura(v43, p28 and p28.Mutation)

        return {
            Model = v43,
            Scale = Scale,
            Offset = v45,
            Length = p29
        }
    end

    local v46 = buildBig(p14.Mine, 24)
    local v47 = if v28 then buildBig(p14.Theirs or p14.Mine, 8) else nil
    local Parent = p13:Anchor(v31).Parent
    local v48 = p13:Emitter(Parent:FindFirstChildOfClass("Attachment"), {
        LightEmission = 1,
        LightInfluence = 0,
        Acceleration = Vector3.new(0, -50, 0),
        Rate = 70,
        Texture = Sprite.Droplet,
        Color = ColorSequence.new(Colors.Drop, Colors.Water),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(1, 0.4)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1),
            NumberSequenceKeypoint.new(0.7, 0.25),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Lifetime = NumberRange.new(1, 1.5),
        Speed = NumberRange.new(3, 9),
        SpreadAngle = Vector2.new(180, 180)
    })
    local v49 = p14.Burst(p13.Folder, Centre, LookVector)
    local v50 = p13:Emitter(p13:Anchor(Centre + LookVector * 2.5), {
        LightEmission = 1,
        LightInfluence = 0,
        Rate = 8,
        Texture = Sprite.Glow,
        Color = ColorSequence.new(Colors.Jade),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1.5),
            NumberSequenceKeypoint.new(1, 4)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Lifetime = NumberRange.new(0.5),
        Speed = NumberRange.new(0)
    })
    local v51 = p13:Emitter(p13:Anchor(v20 + Vector3.new(0, 18, 0)), {
        LightEmission = 1,
        LightInfluence = 0,
        Acceleration = Vector3.new(0, -3, 0),
        Drag = 1,
        Rate = 26,
        Texture = Sprite.Mote,
        Color = ColorSequence.new(Colors.Jade, Colors.LeafLight),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.2, 0.5),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new(0.2, 1),
        Lifetime = NumberRange.new(2, 3),
        Speed = NumberRange.new(2, 5),
        SpreadAngle = Vector2.new(180, 180)
    })
    local v52 = p14.SaveRing()
    local t15 = {}
    local v53, v54

    for v55, v56 in ipairs(v52.Glow) do
        v53 = Axis:PointToObjectSpace(v56.Position)

        local Y = v53.Y

        v54 = v53.X
        t15[v55] = 0.3 + 1.7 * ((math.atan2(Y, v54) + 6.283185307179586) % 6.283185307179586) / 6.283185307179586 + math.random() * 0.08
    end

    local t16 = {}
    local Station2 = p14.Station and p14.Station.Parent and p14.Station.Parent.Parent
    local Map = Station2 and Station2:FindFirstChild("Map")

    v53 = ipairs

    local Descendants = Map and Map:GetDescendants() or {}
    local n1 = 1
    local v57 = Centre
    local v58 = Centre
    local v59, t17, v60

    for _, v61 in v53(Descendants) do
        if v61:IsA("Model") and t6[v61.Name] then
            local BoundingBox

            v54, BoundingBox = v61:GetBoundingBox()

            local t18 = {}

            for _, descendant in ipairs(v61:GetDescendants()) do
                if descendant:IsA("BasePart") and t7[descendant.Name] then
                    v59 = (descendant.Position.Y - v54.Position.Y) / BoundingBox.Y + 0.5
                    t17 = {
                        Part = descendant,
                        Color = descendant.Color,
                        Material = descendant.Material,
                        Delay = v59 * 0.5
                    }
                    table.insert(t18, t17)
                end
            end

            local Magnitude = (v54.Position - Centre).Magnitude

            n1 = math.max(n1, Magnitude)
            v57 = v57:Min(v54.Position)
            v58 = v58:Max(v54.Position)
            v60 = {
                Name = v61.Name,
                Leaves = t18,
                Distance = Magnitude,
                Crown = v54.Position + Vector3.new(0, 1, 0) * BoundingBox.Y * 0.3
            }
            table.insert(t16, v60)
        end
    end

    local v62 = (v57 + v58) / 2

    table.sort(t16, function(p30, p31) -- line: 563
        return p30.Distance > p31.Distance
    end)

    for _, v63 in ipairs(t16) do
        local v64 = 0.8 + 1.6 * (1 - v63.Distance / n1) + math.random() * 0.15

        v63.Delay = if v63.Name == "GiantTree" then 2.1 else v64
    end

    local v65 = false

    local function restoreTrees() -- line: 572
        -- upvalues: t16 (copy), v65 (ref)
        if v65 then
            return
        end

        v65 = true

        for _, v66 in ipairs(t16) do
            for _, v67 in ipairs(v66.Leaves) do
                v67.Part.Color = v67.Color
                v67.Part.Material = v67.Material
            end
        end
    end

    p13:Track(restoreTrees)

    local function lightTrees(p32) -- line: 586
        -- upvalues: t16 (copy), v1 (copy)
        local v68 = true

        for _, v69 in ipairs(t16) do
            if not v69.Lit then
                local v70 = p32 - v69.Delay

                if v70 < 0 then
                    v68 = false
                else
                    local v71 = true

                    for _, v72 in ipairs(v69.Leaves) do
                        local v74 = math.clamp((v70 - v72.Delay) / 0.4, 0, 1)

                        if v74 > 0 then
                            if not v72.Neon then
                                v72.Neon = true
                                v72.Part.Material = Enum.Material.Neon
                            end

                            v72.Part.Color = v72.Color:Lerp(v1, v74 * 0.85)
                        end

                        if v74 < 1 then
                            v71 = false
                        end
                    end

                    v69.Lit = v71
                    v68 = v68 and v71
                end
            end
        end

        return v68
    end

    local n2 = 0

    local function dimTrees(p33) -- line: 618
        -- upvalues: t16 (copy), restoreTrees (copy), n2 (ref), v1 (copy)
        if p33 >= 1 then
            restoreTrees()
        else
            n2 += 1

            for v75, v76 in ipairs(t16) do
                if (v75 + n2) % 3 == 0 then
                    for _, v77 in ipairs(v76.Leaves) do
                        v77.Part.Color = v77.Color:Lerp(v1, (1 - p33) * 0.85)
                    end
                end
            end
        end
    end

    local t19 = {}
    local v78 = false

    v54 = 0

    for _, v79 in ipairs(t16) do
        v60 = v79.Name == "GiantTree"

        if v79.Name == "JungleTree" then
            v54 += 1

            if v54 % 3 == 0 then
                local v80 = p13:Anchor(v79.Crown)

                v80.CFrame = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(0, 1, 0), (Vector3.new(0, 0, 1)))
                v59 = if v60 then 10 else 5

                local Beam = Instance.new("Beam")

                Beam.Attachment0 = v80
                Beam.Attachment1 = v39
                Beam.Texture = Sprite.Water
                Beam.TextureMode = Enum.TextureMode.Wrap
                Beam.TextureLength = 40
                Beam.TextureSpeed = 3
                Beam.Width0 = v59
                Beam.Width1 = v59 * 0.5
                Beam.CurveSize0 = v79.Distance * 0.3 * (0.8 + math.random() * 0.4)
                Beam.CurveSize1 = -v79.Distance * 0.1
                Beam.FaceCamera = true
                Beam.LightEmission = 1
                Beam.LightInfluence = 0
                Beam.Color = ColorSequence.new(v1, Colors.Jade)
                Beam.Transparency = NumberSequence.new(1)
                Beam.Segments = 40
                Beam.Enabled = false
                Beam.Parent = p13.Folder
                t17 = {
                    LightEmission = 1,
                    LightInfluence = 0,
                    Drag = 1,
                    Rate = 0
                }
                t17.Texture = Sprite.Mote
                t17.Color = ColorSequence.new(v1, Colors.Jade)
                t17.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.2, 3),
                    NumberSequenceKeypoint.new(1, 0)
                })
                t17.Transparency = NumberSequence.new(0.2, 1)
                t17.Lifetime = NumberRange.new(1, 1.5)
                t17.Speed = NumberRange.new(6, 16)
                t17.SpreadAngle = Vector2.new(180, 180)
                t17 = {
                    Beam = Beam,
                    Puff = p13:Emitter(v80, t17)
                }
                t17.Delay = v79.Delay + 0.5
                table.insert(t19, t17)
            end
        else
            local v81 = p13:Anchor(v79.Crown)

            v81.CFrame = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(0, 1, 0), (Vector3.new(0, 0, 1)))
            v59 = if v60 then 10 else 5

            local Beam = Instance.new("Beam")

            Beam.Attachment0 = v81
            Beam.Attachment1 = v39
            Beam.Texture = Sprite.Water
            Beam.TextureMode = Enum.TextureMode.Wrap
            Beam.TextureLength = 40
            Beam.TextureSpeed = 3
            Beam.Width0 = v59
            Beam.Width1 = v59 * 0.5
            Beam.CurveSize0 = v79.Distance * 0.3 * (0.8 + math.random() * 0.4)
            Beam.CurveSize1 = -v79.Distance * 0.1
            Beam.FaceCamera = true
            Beam.LightEmission = 1
            Beam.LightInfluence = 0
            Beam.Color = ColorSequence.new(v1, Colors.Jade)
            Beam.Transparency = NumberSequence.new(1)
            Beam.Segments = 40
            Beam.Enabled = false
            Beam.Parent = p13.Folder
            t17 = {
                LightEmission = 1,
                LightInfluence = 0,
                Drag = 1,
                Rate = 0
            }
            t17.Texture = Sprite.Mote
            t17.Color = ColorSequence.new(v1, Colors.Jade)
            t17.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.2, 3),
                NumberSequenceKeypoint.new(1, 0)
            })
            t17.Transparency = NumberSequence.new(0.2, 1)
            t17.Lifetime = NumberRange.new(1, 1.5)
            t17.Speed = NumberRange.new(6, 16)
            t17.SpreadAngle = Vector2.new(180, 180)
            t17 = {
                Beam = Beam,
                Puff = p13:Emitter(v81, t17)
            }
            t17.Delay = v79.Delay + 0.5
            table.insert(t19, t17)
        end
    end

    local function powerFront(p34) -- line: 681
        local v82 = math.clamp(p34, 0.03, 0.97)

        return NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.35),
            NumberSequenceKeypoint.new(v82 - 0.02, 0.35),
            NumberSequenceKeypoint.new(v82, 0),
            NumberSequenceKeypoint.new(v82 + 0.02, 1),
            NumberSequenceKeypoint.new(1, 1)
        })
    end

    local function updatePower(p35) -- line: 692
        -- upvalues: t19 (copy), v78 (ref), powerFront (copy), lerp (copy)
        if v78 then
            return
        end

        for _, v83 in ipairs(t19) do
            if not v83.Done then
                local v85 = math.clamp((p35 - 8.899999999999999 - v83.Delay) / 0.9, 0, 1)

                if v85 > 0 then
                    if not v83.Fired then
                        v83.Fired = true
                        v83.Beam.Enabled = true
                        v83.Puff:Emit(14)
                    end

                    v83.Done = v85 >= 1

                    local Beam = v83.Beam

                    if v83.Done then
                        Beam.Transparency = NumberSequence.new(0.35)
                    else
                        Beam.Transparency = powerFront(v85)
                    end
                end
            end
        end

        if not (p35 < 14.599999999999998) then
            local v87 = math.clamp((p35 - 14.599999999999998) / 0.4, 0, 1)

            v78 = v87 >= 1

            for _, v88 in ipairs(t19) do
                if v78 then
                    v88.Beam:Destroy()
                else
                    v88.Beam.Transparency = NumberSequence.new((lerp(0.35, 1, v87)))
                end
            end
        end
    end

    local ClockTime, Brightness
    local n3 = 0
    local v89 = false
    local n4 = 0
    local n5 = 0
    local n6 = 0
    local v90, v91
    local v92 = false
    local v93 = p13:OnStep(function(p36) -- line: 733
        -- upvalues: p13 (copy), p14 (copy), Axis (copy), Centre (copy), LookVector (copy), RightVector (copy), Colors (copy), t12 (copy), t13 (copy), v52 (copy), t15 (copy), lightTrees (copy), dimTrees (copy), updatePower (copy), ClockTime (ref), Brightness (ref), n3 (ref), v89 (ref), n4 (ref), n5 (ref), n6 (ref), v90 (ref), v91 (ref), v92 (ref), Lighting (copy), Smoothstep (copy), lerp (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy), keyed (copy)
        n4 += p36
        n5 += keyed(t1, n4) * p36

        if n4 < 14.599999999999998 then
            n6 += keyed(t2, n4) * p36
        else
            if not v90 then
                v90 = n6
                v91 = (math.ceil(n6 / 6.283185307179586) + 1) * 6.283185307179586
            end

            local v98 = math.clamp((n4 - 14.599999999999998) / 0.8, 0, 1)

            n6 = lerp(v90, v91, 1 - (1 - v98) ^ 2)
        end

        if not (not (n6 > 0) or v90 and n4 > 15.499999999999998) then
            local v102 = Axis * CFrame.Angles(0, 0, n6) * Axis:Inverse()
            local v103 = table.create(#v52.Spin)

            for v104 in ipairs(v52.Spin) do
                v103[v104] = v102 * v52.Frames[v104]
            end

            workspace:BulkMoveTo(v52.Spin, v103, Enum.BulkMoveMode.FireCFrameChanged)
        end

        local v105 = keyed(t3, n4)

        for v106, v107 in ipairs(v52.Glow) do
            local v108 = v52.Colors[v107]
            local GlowLit = Colors.GlowLit
            local v110 = n4

            v107.Color = v108:Lerp(GlowLit, math.clamp((v110 - t15[v106]) / 0.25, 0, 1) * v105)
        end

        for _, v111 in ipairs(v52.Water) do
            v111.Color = v52.Colors[v111]:Lerp(Colors.WaterLit, math.clamp((n4 - 0) / 0.6, 0, 1) * v105)
        end

        if n4 <= 8.399999999999999 then
            local v117 = math.clamp((n4 - 0.3) / 0.6, 0, 1) * (1 - math.clamp((n4 - 7.999999999999999) / 0.3, 0, 1))
            local v120 = lerp(1, 1.8, (math.clamp((n4 - 6.4) / 1.1, 0, 1)))

            p14.SetBeams(t13, v117)

            for _, v121 in ipairs(t13) do
                v121.Beam.Width0 = v121.Width0 * v120
                v121.Beam.Width1 = v121.Width1 * v120
            end
        end

        local v122 = keyed(t4, n4)

        if v122 ~= n3 then
            n3 = v122

            if not ClockTime then
                ClockTime = Lighting.ClockTime
                Brightness = Lighting.Brightness
            end

            if v122 <= 0 then
                p13:Sky(nil)
            else
                p13:Sky({
                    ClockTime = lerp(ClockTime, 18.4, v122),
                    Brightness = lerp(Brightness, 1.4, v122)
                })
            end
        end

        if n4 >= 8.899999999999999 and n4 < 17.599999999999998 and not v89 then
            v89 = lightTrees(n4 - 8.899999999999999)
        end

        if n4 >= 17.599999999999998 then
            dimTrees((math.clamp((n4 - 17.599999999999998) / 1.6, 0, 1)))
        end

        updatePower(n4)

        if not v92 then
            if n4 >= 8.2 then
                v92 = true

                for _, v124 in ipairs(t12) do
                    v124.Trail.Enabled = false
                    v124.Drips.Enabled = false
                    v124.Model:Destroy()
                end
            else
                local v127 = lerp(7.5, 0.5, Smoothstep((math.clamp((n4 - 7.5) / 0.7, 0, 1))))

                for _, v128 in ipairs(t12) do
                    local v130 = v128.Rest + Vector3.new(0, 2, 0) * Smoothstep((math.clamp((n4 - 0) / 1.44, 0, 1)))

                    if n4 < v128.Takeoff then
                        local v135 = math.sin(n4 * 9 + v128.WigglePhase) * 0.17453292519943295 * math.clamp((n4 - 0) / 2.4, 0, 1)

                        v128.Model:PivotTo(v130 * CFrame.Angles(0, v135, 0))
                        v128.Last = v130.Position
                        v128.Follow.CFrame = CFrame.new(v130.Position)
                    else
                        if not v128.Trail.Enabled then
                            v128.Trail.Enabled = true
                            v128.Drips.Enabled = true
                            v128.From = v128.Last
                        end

                        local v136 = n5 + v128.Phase
                        local v138 = RightVector * math.cos(v136) + Vector3.new(0, 1, 0) * math.sin(v136)
                        local v139 = Centre + LookVector * 2.5 + v138 * v127
                        local v141 = n4
                        local v142 = Smoothstep((math.clamp((v141 - v128.Takeoff) / 0.9, 0, 1)))
                        local From = v128.From
                        local v143 = v128.From:Lerp(v139, 0.5) + Vector3.new(0, 5, 0)
                        local v144 = From:Lerp(v143, v142):Lerp(v143:Lerp(v139, v142), v142);

                        (v143 - From):Lerp(v139 - v143, v142)

                        local v145 = v144 - v128.Last

                        if v145.Magnitude > 0.01 then
                            v128.Model:PivotTo(CFrame.lookAt(v144, v144 + v145, (Vector3.new(0, 1, 0)):Lerp(v138, v142)))
                        else
                            v128.Model:PivotTo(CFrame.new(v144) * v128.Model:GetPivot().Rotation)
                        end

                        v128.Last = v144
                        v128.Follow.CFrame = CFrame.new(v144)

                        if n4 >= 7.5 then
                            local v147 = math.clamp((n4 - 7.5) / 0.7, 0, 1)

                            v128.Model:ScaleTo(v128.Scale * lerp(1, 0.15, v147))
                            v128.Trail.Lifetime = lerp(0.25, 0.2, v147)
                        end
                    end
                end
            end
        end
    end)
    local t21 = {}

    local function onStep(p37) -- line: 844
        -- upvalues: p13 (copy), t21 (copy)
        local v148 = p13:OnStep(p37)

        table.insert(t21, v148)

        return v148
    end

    local function faceHover(p38) -- line: 850
        -- upvalues: t11 (copy)
        for _, v149 in ipairs(t11) do
            local RootPosition = v149.Root.Position
            local Model = v149.Model
            local lookAt = CFrame.lookAt
            local v150 = p38 - RootPosition
            local v151 = Vector3.new(v150.X, 0, v150.Z)

            Model:PivotTo(lookAt(RootPosition, RootPosition + (if v151.Magnitude > 0.001 then v151.Unit else Vector3.new(0, 0, 1))))
        end
    end

    local v152 = v20 + Vector3.new(0, 8.5, 0)
    local v153 = v20 + v17 * 15 + LookVector * 5 + Vector3.new(0, 6, 0)
    local v154 = v152 - v17 * 1

    local function buttonShot() -- line: 860
        -- upvalues: v153 (copy), v154 (copy)
        return CFrame.lookAt(v153, v154), 50
    end

    local v155 = p13:Loop("PortalHum", 0.2, 1)
    local v156 = false
    local v157 = false
    local v158, v159
    local v160 = p13:Track((newSkipButton(p13.Gui)))

    local function skip() -- line: 870
        -- upvalues: p13 (copy), v156 (ref), v157 (ref), v158 (ref), v160 (copy)
        if v156 or not v157 then
            return
        end

        v156 = true
        p13.Skipped = true
        v160.Visible = false

        if v158 then
            task.cancel(v158)
        end
    end

    p13:Track(v160.Activated:Connect(skip))
    p13:Track(UserInputService.InputBegan:Connect(function(p39, p40) -- line: 882
        -- upvalues: p13 (copy), v156 (ref), v157 (ref), v158 (ref), v160 (copy)
        if p40 or p39.KeyCode ~= Enum.KeyCode.ButtonB and p39.KeyCode ~= Enum.KeyCode.Backspace or v156 or not v157 then
            return
        end

        v156 = true
        p13.Skipped = true
        v160.Visible = false

        if v158 then
            task.cancel(v158)
        end
    end))

    local function run() -- line: 888
        -- upvalues: p13 (copy), p14 (copy), Centre (copy), LookVector (copy), RightVector (copy), v20 (ref), v27 (copy), v28 (copy), lookAll (copy), holdAll (copy), v31 (copy), t12 (copy), v46 (copy), Parent (copy), v48 (copy), v49 (copy), v50 (copy), v51 (copy), v62 (copy), t21 (copy), faceHover (copy), v152 (copy), v153 (copy), v154 (copy), v155 (copy), v157 (ref), v159 (ref), v160 (copy), v17 (copy), v47 (copy), ReplicatedStorage (copy), TweenService (copy), Smoothstep (copy), lerp (copy), t5 (copy), v2 (copy), t8 (copy), t9 (copy), t10 (copy), backOut (copy)
        local v161 = Centre + LookVector * 30 + Vector3.new(0, 1, 0) * (v20.Y - Centre.Y + 5)
        local v162 = Centre - Vector3.new(0, 1, 0)

        p13:Shot(function(p41) -- line: 891
            -- upvalues: v161 (copy), v162 (copy), Smoothstep (copy)
            return CFrame.lookAt(v161:Lerp(v162, 0.08 * Smoothstep(p41 / 2.4)), v162), 50
        end)
        p13:Fade(1, 0.25)
        p13:Sound("U9WaterRush", 1, 0.5)
        lookAll(Centre)
        v157 = true
        v160.Visible = true
        p13:Wait(2.4)

        local function shoulderShot(p42, p43, p44) -- line: 901
            -- upvalues: Centre (copy), v20 (ref)
            local v163 = if not (p42 and p42.Head) then v20 + p44 * 7 + Vector3.new(0, 5, 0) else p42.Head.Position
            local v164 = p43:Lerp(Centre, 0.4) + Vector3.new(0, 2, 0)
            local v165 = v163 + (v163 - v164).Unit * 8 + Vector3.new(0, 0.8, 0) + p44 * 5

            return CFrame.lookAt(v165, v164), 45
        end

        local v166, v167 = shoulderShot(v27, p14.MyAltar, v17)

        p13:Shot(function() -- line: 908
            -- upvalues: v166 (copy), v167 (copy)
            return v166, v167
        end)
        p13:Punch(0, 8, 0.25)
        p13:Sound("U11GenCometWhooshA", 1, 0.45)

        if t12[1] then
            lookAll(t12[1].Follow)
        end

        if v27.Puppet then
            v27.Puppet:Hold(t8, 1, 0.4)
        end

        p13:Wait(1.3)

        local v169, v170 = shoulderShot(v28, p14.TheirAltar, -v17)

        p13:Shot(function() -- line: 921
            -- upvalues: v169 (copy), v170 (copy)
            return v169, v170
        end)
        p13:Punch(0, 8, 0.25)
        p13:Sound("U11GenCometWhooshA", 1.12, 0.45)

        if t12[2] then
            lookAll(t12[2].Follow)
        end

        if v28 and v28.Puppet then
            v28.Puppet:Hold(t8, 1, 0.4)
        end

        p13:Wait(1.1)

        local v172 = Centre + Vector3.new(-0, -2.5, -0, -0)

        p13:Shot(function(p45) -- line: 934
            -- upvalues: v172 (copy), Centre (copy), LookVector (copy), Smoothstep (copy), lerp (copy)
            local v173 = Smoothstep(p45 / 1.6)

            return CFrame.lookAt(Centre + LookVector * lerp(30, 25, v173) + Vector3.new(-0, -2.5, -0, -0), v172), 45
        end)
        p13:Punch(0, 8, 0.25)
        p13:Sound("TravelRiser", 0.7, 0.4)
        lookAll(Centre)
        p13:Wait(1.6)

        local _CFrame = workspace.CurrentCamera.CFrame
        local v174 = Centre + LookVector * 21 + Vector3.new(0, 1, 0) * (v20.Y - Centre.Y + 1.5)
        local v175 = CFrame.lookAt(v174, Centre)

        p13:Shot(function(p46) -- line: 945
            -- upvalues: _CFrame (copy), v175 (copy), Smoothstep (copy)
            return _CFrame:Lerp(v175, Smoothstep(p46 / 0.2)), 55
        end)
        p13:Sound("U11GenCometWhooshB", 1.1, 0.45)
        p13:Sound("U9WaterSurge", 1, 0.45)
        p13:FadeSound(v155, 0.35, 1.1)
        p13:Wait(1.1)
        p13:Shot(function(p47) -- line: 953
            -- upvalues: v175 (copy), lerp (copy), backOut (copy)
            return v175, (lerp(55, 35, backOut(p47 / 0.25)))
        end)
        p13:Sound("TravelRiser", 1.6, 0.5)
        p13:Wait(0.7)
        p13:Shot(function(p48) -- line: 959
            -- upvalues: Centre (copy), LookVector (copy), v20 (ref), Smoothstep (copy), lerp (copy)
            local v179 = Centre + LookVector * lerp(26, 24, (Smoothstep(p48 / 0.7))) + Vector3.new(0, 1, 0) * (v20.Y - Centre.Y + 4)

            return CFrame.lookAt(v179, Centre), 45
        end)
        p13:Punch(0, 8, 0.25)
        p13:FadeSound(v155, 0.05, 0.2)
        p13:Sound("KrakenRumble", 1.2, 0.3)
        p13:Light(t5, 1.2999999999999998)
        holdAll(t9, 0.5)
        lookAll(Centre + LookVector * 2.5)
        p13:Wait(0.7)

        local CFramePosition = workspace.CurrentCamera.CFrame.Position
        local v180 = v62 + Vector3.new(0, 20, 0)

        p13:Shot(function(p49) -- line: 973
            -- upvalues: CFramePosition (copy), v180 (copy), Centre (copy), LookVector (copy), RightVector (copy), v62 (copy), Smoothstep (copy), lerp (copy)
            local v182 = 1 - (1 - math.clamp((p49 - 0) / 1.2, 0, 1)) ^ 3
            local v184 = lerp(-70, -30, Smoothstep(p49 / 3.6))
            local v185 = v62 + LookVector * 430 + Vector3.new(0, 190, 0) + RightVector * v184

            return CFrame.lookAt(CFramePosition:Lerp(v185, v182), Centre:Lerp(v180, v182)), (lerp(45, 50, v182))
        end)
        p13:Sound("U11GenCometWhooshB", 0.8, 0.6)
        p13:Sound("U9Shimmer", 0.8, 0.4)
        p13:Sound("TravelRiser", 0.6, 0.45)
        p13:FadeSound(v155, 0.4, 3.6)
        lookAll(Centre)
        p13:Wait(3.6)
        p13:Shot(function(p50) -- line: 986
            -- upvalues: Centre (copy), LookVector (copy), v20 (ref), Smoothstep (copy), lerp (copy)
            local v188 = Centre + LookVector * lerp(30, 24, (Smoothstep(p50 / 1.5))) + Vector3.new(0, 1, 0) * (v20.Y - Centre.Y + 2)

            return CFrame.lookAt(v188, Centre + Vector3.new(0, 4, 0)), 55
        end)
        p13:Punch(0, 8, 0.25)
        p13:Sound("U9WaterSurge", 1, 0.5)
        p13:Sound("TravelRiser", 1.6, 0.5)
        lookAll(Centre + LookVector * 2.5)
        p13:Wait(1.5)
        p13:Shot(function(p51) -- line: 996
            -- upvalues: Centre (copy), LookVector (copy), Smoothstep (copy), lerp (copy)
            local v189 = Smoothstep(p51 / 0.6)

            return CFrame.lookAt(Centre + LookVector * lerp(14, 11, v189), Centre), 40
        end)
        p13:Punch(0, 8, 0.25)
        v50.Enabled = true
        p13:FadeSound(v155, 0.05, 0.2)
        p13:Sound("KrakenRumble", 1.2, 0.3)
        p13:Wait(0.6)
        v50.Enabled = false

        local v190 = Centre + LookVector * 40 + Vector3.new(0, 1, 0) * (v20.Y - Centre.Y + 3)
        local v191 = Centre + Vector3.new(0, 3, 0)

        p13:Shot(function(p52) -- line: 1008
            -- upvalues: v190 (copy), v191 (copy), LookVector (copy), Smoothstep (copy)
            local v193 = math.max(1 - p52 / 0.35, 0)
            local v194 = v190 - LookVector * 2 * Smoothstep(p52 / 3)

            return CFrame.lookAt(v194, v191), v193 * 8 * v193 + 60
        end)
        p13:Punch(0.2, 14, 0.5)
        v49()
        p13:Sound("U9GenJumpSplash", 1, 0.9)
        p13:Sound("U11GenSlowBoom", 1, 0.5)
        p13:FadeSound(v155, 0.15, 0.5)

        local v195

        if v46 then
            local v196 = Centre + LookVector * 2.5
            local Unit = (v190 + Vector3.new(0, 4, 0) - v196).Unit
            local v197 = v190 + Vector3.new(0, 26, 0) + LookVector * 10
            local v198, v199
            local n7 = 0
            local v200 = false
            local v201

            v195 = function(p53) -- line: 1030
                -- upvalues: v196 (copy), Unit (copy), v197 (copy), v198 (ref), v199 (ref), n7 (ref), v200 (ref), v201 (ref), p13 (copy), v31 (copy), v46 (copy), Parent (copy), v48 (copy), TweenService (copy), Smoothstep (copy)
                n7 += p53

                local v203 = math.max(TweenService:GetValue(math.clamp(n7 / 0.7, 0, 1), Enum.EasingStyle.Back, Enum.EasingDirection.Out), 0.02)

                if not v200 then
                    v46.Model:ScaleTo(v46.Scale * v203)
                    v200 = n7 >= 0.7
                end

                local v204 = v196 + Unit * 3 * Smoothstep(n7 / 2.3)
                local v205 = v204 + Unit * 24 * 0.5 * v203
                local Unit2 = Unit

                if n7 >= 2.3 then
                    if not v198 then
                        v198 = v205
                        v199 = v205 + Unit * 6 + Vector3.new(0, 10, 0)
                        v48.Enabled = false
                        p13:Sound("U11GenCometWhooshB", 1, 0.5)
                    end

                    local v207 = math.clamp((n7 - 2.3) / 0.7, 0, 1)
                    local v208 = v198
                    local v209 = v199
                    local v210 = Smoothstep(v207)

                    v204 = v208:Lerp(v209, v210):Lerp(v209:Lerp(v197, v210), v210)
                    v205 = v204

                    local v211 = (v209 - v208):Lerp(v197 - v209, v210)

                    if v211.Magnitude > 0.01 then
                        Unit2 = Unit:Lerp(v211.Unit, (math.min(v207 * 2.5, 1))).Unit
                    end
                else
                    v48.Enabled = true
                end

                local v217 = CFrame.lookAt(Vector3.new(0, 0, 0), Unit2) * CFrame.Angles(math.sin(n7 * 2) * 0.06981317007977318, math.cos(n7 * 1.4) * 0.06981317007977318, 0)

                v46.Model:PivotTo(CFrame.new(v205) * v217 * CFrame.new(-v46.Offset * v203))
                Parent.CFrame = CFrame.new(v204)

                if not (n7 >= 3) then
                    return
                end

                v201()
                v46.Model:PivotTo(CFrame.new(v31))
            end

            local v218 = p13:OnStep(v195)

            table.insert(t21, v218)
            v201 = v218
            p14.Flash(v46.Model)
        end

        lookAll(Parent)
        p13:RampTimeScale(0.3, 0.25)
        p13:Wait(0.25)
        v159 = p13:Title(p14.Result, nil, v2, {
            Slam = true
        })

        local Title = p13.Gui:FindFirstChild("Title")
        local TextLabel = Title and Title:FindFirstChildOfClass("TextLabel")
        local ok, result

        if TextLabel then
            result = function() -- line: 1075
                -- upvalues: TextLabel (copy), ReplicatedStorage (copy)
                local UIGradient = TextLabel:FindFirstChildOfClass("UIGradient")

                if UIGradient then
                    UIGradient:Destroy()
                end

                require(ReplicatedStorage.Shared.Utils.Text.Visuals).PaintRarity(TextLabel, "Divine")
            end

            ok, result = pcall(result)

            if not ok then
                warn(string.format("fish_merge_title_paint_failed: %s", (tostring(result))))
            end
        end

        p13:Sound("U10GenShinySting", 1, 0.6)
        p13:Wait(1.8)
        v159(0.4)
        v159 = nil
        p13:Wait(0.19999999999999996)
        p13:RampTimeScale(1, 0.7)
        p13:Wait(0.75)
        p13:SetTimeScale(1)
        v48.Enabled = false
        v51.Enabled = true
        holdAll(t10, 0.3, 0)
        faceHover(v152)
        p13:PlaceCharacter(v27.Root.CFrame)
        p13:Light(nil, 1.6)
        p13:Shot(function(p54) -- line: 1101
            -- upvalues: v153 (copy), v154 (copy), Smoothstep (copy)
            return CFrame.lookAt(v153, v154 + Vector3.new(0, 10, 0) * (1 - Smoothstep(p54 / 2))), 50
        end)
        p13:Punch(0, 8, 0.25)
        p13:Sound("U11GenCometWhooshA", 0.9, 0.6)
        p13:Sound("U9Shimmer", 1, 0.35)
        p13:FadeSound(v155, 0, 2.6, true)
        Title = v152 - v17 * 70 + LookVector * 20 + Vector3.new(0, 40, 0)
        ok = v152 - v17 * 6 + Vector3.new(0, 14, 0)
        result = v27.Root.Position + Vector3.new(0, 1, 0)

        local t22 = {}
        local v219

        if v46 then
            v219 = {
                Start = 0,
                Time = 2,
                Mine = true,
                Big = v46,
                Rig = v27,
                A = Title,
                B = ok,
                C = result
            }
            table.insert(t22, v219)
            v46.Model:ScaleTo(v46.Scale * 20 / 24)
        end

        if v46 and v47 and v28 then
            local v220 = Smoothstep(0.5)

            v219 = Title:Lerp(ok, v220):Lerp(ok:Lerp(result, v220), v220);
            (ok - Title):Lerp(result - ok, v220)
            v220 = v28.Root.Position + Vector3.new(0, 1, 0)
            v195 = {
                Start = 1,
                Time = 1,
                Big = v47,
                Rig = v28,
                A = v219,
                B = v219:Lerp(v220, 0.5) + Vector3.new(0, 3, 0),
                C = v220
            }
            table.insert(t22, v195)
        end

        local n8 = 0
        local v221
        local v244 = p13:OnStep(function(p55) -- line: 1130
            -- upvalues: t22 (copy), n8 (ref), v221 (ref), p13 (copy), p14 (copy), Parent (copy), v48 (copy), Smoothstep (copy), lerp (copy)
            n8 += p55

            local v224 = math.clamp((n8 - 0) / 2, 0, 1)
            local v229 = lerp(20, 8, Smoothstep((math.clamp((v224 - 0) / 0.6, 0, 1)))) * (1 - 0.9 * Smoothstep((math.clamp((v224 - 0.7) / 0.30000000000000004, 0, 1))))
            local v230 = false

            for v231, v232 in ipairs(t22) do
                local v233 = v232.Done

                if not v233 then
                    v233 = n8 < v232.Start
                end

                if v233 then
                    v230 = v230 or not v232.Done
                else
                    if not v232.Shown then
                        v232.Shown = true
                        p14.Flash(v232.Big.Model)

                        if not v232.Mine then
                            p13:Sound("Twinkle", 1, 0.45)
                        end
                    end

                    local v235 = n8
                    local Start, Time = v232.Start, v232.Time
                    local v237 = math.clamp((v235 - Start) / Time, 0, 1)
                    local A, B, C = v232.A, v232.B, v232.C
                    local v238 = Smoothstep(v237)
                    local v239 = A:Lerp(B, v238):Lerp(B:Lerp(C, v238), v238)
                    local v240 = (B - A):Lerp(C - B, v238)
                    local v241 = v229 / v232.Big.Length
                    local v242 = if v240.Magnitude > 0.01 then CFrame.lookAt(Vector3.new(0, 0, 0), v240) else v232.Big.Model:GetPivot().Rotation

                    v232.Big.Model:ScaleTo((math.max(v232.Big.Scale * v241, 0.01)))
                    v232.Big.Model:PivotTo(CFrame.new(v239) * v242 * CFrame.new(-v232.Big.Offset * v241))

                    if v232.Mine then
                        Parent.CFrame = CFrame.new(v239)
                        v48.Enabled = v224 < 0.85
                    end

                    if v237 >= 1 then
                        v232.Done = true
                        v232.Big.Model:Destroy()
                        p14.Sparkle(p13.Folder, v232.C)
                        p13:Sound("Popping", 1 + (v231 - 1) * 0.08, 0.5)

                        if v232.Rig.Puppet then
                            v232.Rig.Puppet:Kick("Waist", {
                                -40, 0, 0
                            })
                        end

                        if v232.Mine then
                            p13:Sound("U9Shimmer", 0.6, 0.3)
                            p13:Punch(0.08, 0, 0.3)
                        end
                    end

                    v230 = true
                end
            end

            if not v230 then
                v221()
            end
        end)

        table.insert(t21, v244)
        v221 = v244

        if v46 then
            lookAll(Parent)
        end

        p13:Wait(2)
        v51.Enabled = false
        v48.Enabled = false
        lookAll(result)
        p13:Wait(0.6)
    end

    local function clearStage() -- line: 1187
        -- upvalues: p13 (copy), p14 (copy), t12 (copy), t13 (copy), v46 (copy), v48 (copy), v50 (copy), v51 (copy), restoreTrees (copy), t19 (copy), v78 (ref), t21 (copy), v47 (copy)
        for _, v245 in ipairs(t21) do
            v245()
        end

        for _, v246 in ipairs(t12) do
            v246.Trail.Enabled = false
            v246.Drips.Enabled = false
            v246.Model:Destroy()
        end

        for _, v247 in ipairs({ v46, v47 }) do
            v247.Model:Destroy()
        end

        p14.SetBeams(t13, 0)
        v48.Enabled = false
        v50.Enabled = false
        v51.Enabled = false
        v78 = true

        for _, v248 in ipairs(t19) do
            v248.Beam:Destroy()
        end

        restoreTrees()
        p13:Sky(nil)
        p13:Light(nil)
    end

    local v249 = false
    local result

    v158 = task.spawn(function() -- line: 1214
        -- upvalues: run (copy), v249 (ref), result (ref)
        local ok, result2 = pcall(run)

        if ok then
            result2 = nil
        end

        result = result2
        v249 = true
    end)

    while not v249 and not v156 do
        task.wait()
    end

    if result then
        error(result, 0)
    end

    v157 = false
    v160.Visible = false

    if v156 then
        p13:Fade(0, 0.2)
        p13:FadeSound(v155, 0, 0.2, true)

        if v159 then
            v159(0.2)
        end

        p13:Wait(0.2)
        p13:SetTimeScale(1)
        v93()
        clearStage()
        faceHover(v152)
        p13:Shot(buttonShot)
    end

    v93()
    p14.RestoreRing()
    p13:PlaceCharacter(v27.Root.CFrame)
    p13:GlideBack(1.1)
end
