-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local t1 = {}

t1.__index = t1

local v1 = Color3.new(1, 1, 1)
local v2 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.5, 0),
    NumberSequenceKeypoint.new(0.5001, 1),
    NumberSequenceKeypoint.new(1, 1)
})
local t2 = {
    0.2, 0.55, 1.05, 1.8
}
local t3 = {
    Name = "WindWoosh",
    VolumeScale = 0.2
}
local t4 = {
    Name = "CaveSnowThud",
    VolumeScale = 0.4
}
local t5 = {
    Name = "U10GenGlassCrack",
    VolumeScale = 0.3
}
local t6 = {
    Name = "CaveIceShatter",
    VolumeScale = 0.4
}

local function clamp01(p1) -- line: 105
    return (math.clamp(p1, 0, 1))
end

local function settle(p2) -- line: 109
    return 1 - math.exp(-14 * p2) * math.cos(22 * p2)
end

local function strainAt(p3) -- line: 113
    local v7 = math.clamp(p3 / 0.42, 0, 1) * 3
    local v9 = math.min(math.floor(v7), 2)
    local v10 = 1 - (v7 - v9)

    return (v9 + 1 - v10 ^ 4) / 3
end

local function flash(p4, p5) -- line: 120
    if p4 < 0 then
        return 0
    end

    if p4 < 0.05 then
        return p5 * p4 / 0.05
    end

    return p5 * (1 - math.clamp((p4 - 0.05) / 0.25, 0, 1))
end

local function tone(p6, p7) -- line: 130
    local v12, v13, v14 = p6:ToHSV()

    return Color3.fromHSV(v12, math.min(1, v13 + p7 * 0.6), v14 * (1 - p7))
end

local function blank(p8, p9) -- line: 135
    local Frame = Instance.new("Frame")

    Frame.Name = p9
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.BorderSizePixel = 0
    Frame.Parent = p8

    return Frame
end

local function half(p10, p11) -- line: 144
    -- upvalues: v1 (copy), v2 (copy)
    local Frame = Instance.new("Frame")

    Frame.Name = p11
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.BorderSizePixel = 0
    Frame.Parent = p10
    Frame.BackgroundColor3 = v1

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Transparency = v2
    UIGradient.Parent = Frame

    return Frame, UIGradient
end

function t1.new(p12, p13) -- line: 153
    -- upvalues: t1 (copy)
    local Root = p12.Root
    local v16 = setmetatable({
        Clock = 0,
        Playing = false,
        Gui = p12,
        Root = Root,
        Plate = Root.Plate,
        ShardLayer = Root.Shards,
        CrackLayer = Root.Cracks,
        Sheen = Root.Sheen,
        SheenGradient = Root.Sheen.UIGradient,
        Flash = Root.Flash,
        Hero = Root.Hero,
        HeroScale = Root.Hero.UIScale,
        Art = Root.Hero.Art,
        HeroTilt = Root.Hero.Rotation,
        Title = Root.Title,
        TitleTilt = Root.Title.Rotation,
        TitleScale = Root.Title.UIScale,
        TitleStroke = Root.Title.UIStroke,
        Count = Root.Title.Count,
        CountStroke = Root.Title.Count.UIStroke,
        PlaySound = p13,
        Random = Random.new(),
        Shards = {},
        Cracks = {}
    }, t1)

    v16:BuildPieces()

    return v16
end

function t1.BuildPieces(p14) -- line: 185
    -- upvalues: v1 (copy), v2 (copy), t2 (copy)
    for i = 1, (#t2 - 1) * 18 + 9 do
        local ShardLayer = p14.ShardLayer
        local v17 = "Shard" .. i
        local Frame = Instance.new("Frame")

        Frame.Name = v17
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.BorderSizePixel = 0
        Frame.Parent = ShardLayer
        Frame.BackgroundTransparency = 1
        Frame.Visible = false

        local Frame2 = Instance.new("Frame")

        Frame2.Name = "Left"
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame2.BorderSizePixel = 0
        Frame2.Parent = Frame
        Frame2.BackgroundColor3 = v1

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Transparency = v2
        UIGradient.Parent = Frame2

        local Frame3 = Instance.new("Frame")

        Frame3.Name = "Right"
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame3.BorderSizePixel = 0
        Frame3.Parent = Frame
        Frame3.BackgroundColor3 = v1

        local UIGradient2 = Instance.new("UIGradient")

        UIGradient2.Transparency = v2
        UIGradient2.Parent = Frame3

        local Frame4 = Instance.new("Frame")

        Frame4.Name = "Edge"
        Frame4.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame4.BorderSizePixel = 0
        Frame4.Parent = Frame
        Frame4.BackgroundTransparency = 0.45
        Frame4.Position = UDim2.fromScale(0.5, 0)
        Frame4.ZIndex = 2
        p14.Shards[i] = {
            Frame = Frame,
            Left = Frame2,
            Right = Frame3,
            LeftGradient = UIGradient,
            RightGradient = UIGradient2,
            Edge = Frame4
        }
    end

    for i = 1, #t2 * 9 + (#t2 - 1) * 9 do
        local CrackLayer = p14.CrackLayer
        local v18 = "Crack" .. i
        local Frame = Instance.new("Frame")

        Frame.Name = v18
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.BorderSizePixel = 0
        Frame.Parent = CrackLayer
        Frame.Visible = false
        p14.Cracks[i] = {
            Frame = Frame
        }
    end
end

function t1.PlaceShard(p15, p16, p17, p18, p19, p20) -- line: 214
    -- upvalues: t2 (copy)
    local Random = p15.Random
    local Magnitude = (p18 - p17).Magnitude
    local v19, v20, v21

    if Magnitude < (p19 - p18).Magnitude then
        v20 = p18
        v19 = p19
        v21 = p17
        Magnitude = (p19 - p18).Magnitude
    else
        v20 = p17
        v19 = p18
        v21 = p19
    end

    if Magnitude < (p17 - p19).Magnitude then
        v20 = p19
        v19 = p17
        v21 = p18
        Magnitude = (p17 - p19).Magnitude
    end

    local v22 = (v19 - v20) / Magnitude
    local v23 = Vector2.new(-v22.Y, v22.X)

    if (v21 - v20):Dot(v23) < 0 then
        v22 = -v22
        v23 = -v23
    else
        v19 = v20
    end

    local v24 = (v21 - v19):Dot(v22)
    local v25 = (v21 - v19):Dot(v23)
    local v26 = v19 + v22 * Magnitude / 2 + v23 * v25 / 2 - p15.Impact

    p16.Rest = v26

    if v26.Magnitude > 0 then
        p16.Direction = v26.Unit
    else
        p16.Direction = Vector2.new(0, -1)
    end

    p16.Angle = math.deg((math.atan2(v22.Y, v22.X)))
    p16.Length = Magnitude
    p16.Height = v25
    p16.LeftWidth = v24
    p16.RightWidth = Magnitude - v24
    p16.Left.Size = UDim2.new(v24 / Magnitude, 1, 1, 0)
    p16.Left.Position = UDim2.fromScale(v24 / Magnitude / 2, 0.5)
    p16.Right.Size = UDim2.new(1 - v24 / Magnitude, 1, 1, 0)
    p16.Right.Position = UDim2.fromScale((v24 + Magnitude) / Magnitude / 2, 0.5)
    p16.Edge.Size = UDim2.new(1, 0, 0, (math.max(1, p15.Viewport.Y * 0.002)))

    local v29 = #t2 - 1

    p16.InDelay = (1 - p20 / v29) * 0.18 + Random:NextNumber(0, 0.04)
    p16.OutDelay = p20 / v29 * 0.16 + Random:NextNumber(0, 0.04)
    p16.InSpin = Random:NextNumber(-30, 30)

    local v30 = if Random:NextNumber() < 0.5 then -1 else 1

    p16.Creak = Random:NextNumber(-1.5, 1.5)
    p16.OutSpin = v30 * Random:NextNumber(40, 150)
    p16.OutPush = p15.Reach * 0.85 * Random:NextNumber(0.85, 1.15)
    p16.OutScale = Random:NextNumber(1.5, 2.1)
    p16.Tumble = Random:NextNumber(3, 8)
    p16.Dark = 0.22 + 0.28 * math.clamp(v26.Magnitude / p15.Reach, 0, 1) + Random:NextNumber(-0.08, 0.08)
    p16.Glint = Random:NextNumber() < 0.1
    p15:Tilt(p16, 1)
end

function t1.Tilt(_, p22, p23) -- line: 264
    local v32 = p22.Height * p23

    p22.LeftGradient.Rotation = 180 - math.deg((math.atan2(p22.LeftWidth, v32)))
    p22.RightGradient.Rotation = math.deg((math.atan2(p22.RightWidth, v32)))
end

function t1.PlaceCrack(p24, p25, p26, p27, p28, p29) -- line: 270
    -- upvalues: t2 (copy)
    local Magnitude = (p27 - p26).Magnitude

    p25.From = p26
    p25.Along = (p27 - p26) / Magnitude
    p25.Length = Magnitude
    p25.Start = p29
    p25.Time = 0.42 / #t2
    p25.Thick = math.max(1, p24.Viewport.Y * 0.006 * (1 - 0.18 * p28))
    p25.Frame.Rotation = math.deg((math.atan2(p25.Along.Y, p25.Along.X)))
    p25.Used = true
end

function t1.Roll(p30) -- line: 282
    -- upvalues: t2 (copy)
    local Random = p30.Random
    local ViewportSize = workspace.CurrentCamera.ViewportSize
    local v37 = ViewportSize / 2

    p30.Viewport = ViewportSize
    p30.Reach = v37.Magnitude
    p30.Impact = v37 + Vector2.new(Random:NextNumber(-0.03, 0.03) * ViewportSize.X, Random:NextNumber(-0.03, 0.03) * ViewportSize.Y)

    local t8 = {}

    for v38, v39 in ipairs(t2) do
        local t9 = {}

        for i = 1, 9 do
            local v40 = (i - 1 + Random:NextNumber(-0.28, 0.28)) / 9 * 3.141592653589793 * 2
            local v41 = v39 * (if v38 == #t2 then 1 else Random:NextNumber(0.86, 1.1400000000000001))

            t9[i] = p30.Impact + Vector2.new(math.cos(v40) * v37.X, math.sin(v40) * v37.Y) * v41
        end

        t8[v38] = t9
    end

    local n1 = 0

    local function place(p31, p32, p33, p34) -- line: 303
        -- upvalues: p30 (copy), n1 (ref)
        n1 += 1
        p30:PlaceShard(p30.Shards[n1], p31, p32, p33, p34)
    end

    for i = 1, 9 do
        local v42 = i % 9 + 1
        local Impact = p30.Impact
        local v43 = t8[1][i]
        local v44 = t8[1][v42]

        n1 += 1
        p30:PlaceShard(p30.Shards[n1], Impact, v43, v44, 0)

        for j = 1, #t2 - 1 do
            local v45 = t8[j][i]
            local v46 = t8[j][v42]
            local v47 = t8[j + 1][i]
            local v48 = t8[j + 1][v42]

            if Random:NextNumber() < 0.5 then
                n1 += 1
                p30:PlaceShard(p30.Shards[n1], v45, v46, v47, j)
                n1 += 1
                p30:PlaceShard(p30.Shards[n1], v46, v47, v48, j)
            else
                n1 += 1
                p30:PlaceShard(p30.Shards[n1], v45, v46, v48, j)
                n1 += 1
                p30:PlaceShard(p30.Shards[n1], v45, v47, v48, j)
            end
        end
    end

    local n2 = 0

    local function crack(p35, p36, p37, p38) -- line: 323
        -- upvalues: p30 (copy), n2 (ref)
        n2 += 1
        p30:PlaceCrack(p30.Cracks[n2], p35, p36, p37, p38)
    end

    for i = 1, 9 do
        local v49 = i % 9 + 1
        local v50 = Random:NextNumber(0.75, 1)
        local v51 = p30.Impact

        for j = 1, #t2 do
            local v52 = (j - 1) / #t2 * 0.42 * v50
            local v53 = t8[j][i]
            local v54 = j - 1

            n2 += 1
            p30:PlaceCrack(p30.Cracks[n2], v51, v53, v54, v52)
            v51 = t8[j][i]

            if j < #t2 and Random:NextNumber() < 0.45 then
                local v55 = t8[j][v49]
                local v56 = j / #t2 * 0.42 * v50

                n2 += 1
                p30:PlaceCrack(p30.Cracks[n2], v51, v55, j, v56)
            end
        end
    end

    for i = n2 + 1, #p30.Cracks do
        p30.Cracks[i].Used = false
        p30.Cracks[i].Frame.Visible = false
    end

    p30.Hero.Size = UDim2.fromOffset(ViewportSize.Y * 0.72, ViewportSize.Y * 0.72)
end

function t1.Paint(p39, p40) -- line: 347
    -- upvalues: v1 (copy)
    local Color = p40.Color
    local v57 = Color:Lerp(v1, 0.6)

    for _, v58 in ipairs(p39.Shards) do
        local v59 = if v58.Glint then 0.05 else v58.Dark
        local v60, v61, v62 = Color:ToHSV()
        local v64 = Color3.fromHSV(v60, math.min(1, v61 + v59 * 0.6), v62 * (1 - v59))
        local v65 = v64:Lerp(v1, 0.25)
        local v66 = ColorSequence.new({
            ColorSequenceKeypoint.new(0, v64),
            ColorSequenceKeypoint.new(0.5, v65),
            ColorSequenceKeypoint.new(1, v65)
        })

        v58.LeftGradient.Color = v66
        v58.RightGradient.Color = v66
        v58.Edge.BackgroundColor3 = v57
    end

    local v67 = Color:Lerp(v1, 0.75)

    for _, v68 in ipairs(p39.Cracks) do
        v68.Frame.BackgroundColor3 = v67
    end

    local v69, v70, v71 = Color:ToHSV()

    p39.PlateDark = Color3.fromHSV(v69, math.min(1, v70 + 0.27), v71 * 0.55)
    p39.PlateGlow = Color:Lerp(v1, 0.85)
    p39.Flash.BackgroundColor3 = Color:Lerp(v1, 0.8)
    p39.Title.Text = p40.Title
    p39.Count.Text = p40.Count
    p39.Count.TextColor3 = Color:Lerp(v1, 0.6)
    p39.Art.Image = string.format("rbxassetid://%d", p40.Art)
end

function t1.PoseShards(p41, p42) -- line: 375
    local v73 = p42 >= 0.38 and p42 < 0.5800000000000001

    if v73 and p41.Resting then
        return
    end

    p41.Resting = v73

    local Impact = p41.Impact
    local v75 = math.clamp((p42 - 0.5800000000000001) / 0.42, 0, 1) * 3
    local v77 = math.min(math.floor(v75), 2)
    local v78 = 1 - (v75 - v77)
    local v79 = (v77 + 1 - v78 ^ 4) / 3
    local v80 = 1 + 0.025 * v79

    for _, v81 in ipairs(p41.Shards) do
        local v83 = math.clamp((p42 - v81.InDelay) / 0.16, 0, 1)
        local v85 = math.clamp((p42 - 1 - v81.OutDelay) / 0.7, 0, 1)
        local Frame = v81.Frame

        if v83 > 0 then
            Frame.Visible = v85 < 1
        else
            Frame.Visible = false
        end

        if Frame.Visible then
            local v86, v87, v88, v89

            if v85 > 0 then
                local v90 = 1 - (1 - v85) * (1 - v85)
                local v91 = v85 * v85

                v88 = 1 + (v81.OutScale - 1) * v91
                v86 = (v81.Rest * v80 + v81.Direction * v81.OutPush * v90) * v88 + Vector2.new(0, p41.Viewport.Y * 0.2 * v91)
                v87 = v81.Angle + v81.Creak * v79 + v81.OutSpin * v85
                v89 = 1 - math.abs((math.sin(v85 * v81.Tumble))) * 0.6
            else
                local v94 = 1 - v83 * v83

                v88 = 1 + 0.5 * v94
                v86 = v81.Rest * v80 + v81.Direction * p41.Reach * 2 * v94
                v87 = v81.Angle + v81.Creak * v79 + v81.InSpin * v94
                v89 = 1
            end

            Frame.Position = UDim2.fromOffset(Impact.X + v86.X, Impact.Y + v86.Y)
            Frame.Rotation = v87
            Frame.Size = UDim2.fromOffset(v81.Length * v88, v81.Height * v88 * v89)
            p41:Tilt(v81, v89)
        end
    end
end

function t1.PoseCracks(p43, p44) -- line: 415
    local v95 = p44 >= 0.5800000000000001 and p44 < 1.08

    p43.CrackLayer.Visible = v95

    if not v95 then
        return
    end

    local v97 = math.clamp((p44 - 0.5800000000000001) / 0.42, 0, 1) * 3
    local v99 = math.min(math.floor(v97), 2)
    local v100 = 1 - (v97 - v99)
    local v101 = (v99 + 1 - v100 ^ 4) / 3
    local v102 = v101 * 0.42
    local v103 = 1 + 0.025 * v101
    local Impact = p43.Impact
    local v105 = math.clamp((p44 - 1) / 0.08, 0, 1)

    for _, v106 in ipairs(p43.Cracks) do
        if v106.Used then
            local v108 = math.clamp((v102 - v106.Start) / v106.Time, 0, 1)
            local Frame = v106.Frame

            Frame.Visible = v108 > 0

            local v109 = Impact + (v106.From + v106.Along * v106.Length * v108 / 2 - Impact) * v103

            Frame.Position = UDim2.fromOffset(v109.X, v109.Y)
            Frame.Size = UDim2.fromOffset(v106.Length * v108 * v103, v106.Thick * (1 + 1 * v101))
            Frame.BackgroundTransparency = v105
        end
    end
end

function t1.PoseLayers(p45, p46) -- line: 439
    local Plate = p45.Plate

    if p46 >= 0.38 then
        Plate.Visible = p46 < 1.08
    else
        Plate.Visible = false
    end

    local Plate2, PlateDark, PlateGlow = p45.Plate, p45.PlateDark, p45.PlateGlow
    local v111 = math.clamp((p46 - 0.5800000000000001) / 0.42, 0, 1) * 3
    local v113 = math.min(math.floor(v111), 2)
    local v114 = 1 - (v111 - v113)

    Plate2.BackgroundColor3 = PlateDark:Lerp(PlateGlow, (v113 + 1 - v114 ^ 4) / 3)
    p45.Plate.BackgroundTransparency = math.clamp((p46 - 1) / 0.08, 0, 1)

    local v116 = p46 - 0.38
    local v117 = if v116 < 0 then 0 elseif v116 < 0.05 then 0.25 * v116 / 0.05 else 0.25 * (1 - math.clamp((v116 - 0.05) / 0.25, 0, 1))
    local v119 = p46 - 1
    local v120 = if v119 < 0 then 0 elseif v119 < 0.05 then 0.25 * v119 / 0.05 else 0.25 * (1 - math.clamp((v119 - 0.05) / 0.25, 0, 1))
    local v122 = math.max(v117, v120)

    p45.Flash.Visible = v122 > 0
    p45.Flash.BackgroundTransparency = 1 - v122

    local v123 = (p46 - 0.38 - 0.1) / 0.5
    local Sheen = p45.Sheen

    if v123 > 0 and v123 < 1 then
        Sheen.Visible = p46 < 1
    else
        Sheen.Visible = false
    end

    p45.SheenGradient.Offset = Vector2.new(v123 * 2 - 1, 0)
end

function t1.PoseContent(p47, p48) -- line: 451
    local v124 = p48 - 0.38
    local v126 = math.clamp((p48 - 1) / 0.18, 0, 1)
    local v128 = 1 + 0.04 * math.clamp(v124 / 0.62, 0, 1)
    local v130 = math.clamp((p48 - 0.5800000000000001) / 0.42, 0, 1) * 3
    local v132 = math.min(math.floor(v130), 2)
    local v133 = 1 - (v130 - v132)
    local v134 = 1 - 0.08 * ((v132 + 1 - v133 ^ 4) / 3)
    local v135 = 1 + 0.5 * v126
    local v136 = p47.Viewport.Y * 0.18 / 100
    local v137 = math.max(v124, 0)
    local v141 = 1 - math.exp(-14 * v137) * math.cos(22 * v137)

    p47.TitleScale.Scale = v136 * (1.6 + -0.6000000000000001 * v141) * v128 * v134 * v135
    p47.Title.Rotation = p47.TitleTilt + 5 * (1 - v141)

    local v144 = math.max(1 - math.clamp(v124 / 0.06, 0, 1), v126)
    local Title = p47.Title

    if v124 >= 0 then
        Title.Visible = v126 < 1
    else
        Title.Visible = false
    end

    p47.Title.TextTransparency = v144
    p47.TitleStroke.Transparency = v144
    p47.Count.TextTransparency = v144
    p47.CountStroke.Transparency = v144

    local v145 = v124 - 0.03
    local v146 = math.max(v145, 0)
    local v150 = 1 - math.exp(-14 * v146) * math.cos(22 * v146)

    p47.HeroScale.Scale = (1.35 + -0.3500000000000001 * v150) * v128 * v134 * v135
    p47.Hero.Rotation = p47.HeroTilt - 5 * (1 - v150)

    local Hero = p47.Hero

    if v145 >= 0 then
        Hero.Visible = v126 < 1
    else
        Hero.Visible = false
    end

    p47.Art.ImageTransparency = math.max(1 - math.clamp(v145 / 0.06, 0, 1), v126)
end

function t1.Pose(p49, p50) -- line: 475
    p49:PoseShards(p50)
    p49:PoseCracks(p50)
    p49:PoseLayers(p50)
    p49:PoseContent(p50)
end

function t1.RunCovered(p51) -- line: 482
    local OnCovered = p51.OnCovered

    task.spawn(function() -- line: 484
        -- upvalues: OnCovered (copy)
        local function v153() -- line: 485
            -- upvalues: OnCovered (copy)
            OnCovered()
        end

        local ok, result = pcall(v153)

        if not ok then
            warn(string.format("ice_stage_card_failed: %s", (tostring(result))))
        end
    end)
end

function t1.Slam(p52) -- line: 494
    -- upvalues: t4 (copy)
    p52.PlaySound(t4)
    p52:RunCovered()
end

function t1.Step(p53, p54) -- line: 499
    -- upvalues: t5 (copy), t6 (copy)
    p53.Clock += math.min(p54, 0.1)

    local Clock = p53.Clock

    if not p53.Covered and Clock >= 0.38 then
        p53.Covered = true
        p53:Slam()
    end

    if not p53.Cracked and Clock >= 0.5800000000000001 then
        p53.Cracked = true
        p53.PlaySound(t5)
    end

    if not p53.Burst and Clock >= 1 then
        p53.Burst = true
        p53.PlaySound(t6)
    end

    p53:Pose(Clock)

    if Clock >= 1.9 then
        p53:Finish()
    end
end

function t1.Tick(p55, p56) -- line: 520
    local function v154() -- line: 521
        -- upvalues: p55 (copy), p56 (copy)
        p55:Step(p56)
    end

    local ok, result = pcall(v154)

    if ok then
        return
    end

    warn(string.format("ice_stage_card_failed: %s", (tostring(result))))

    if not p55.Covered then
        p55.Covered = true
        p55:RunCovered()
    end

    p55:Finish()
end

function t1.Begin(p57, p58, p59) -- line: 535
    p57.OnCovered = p59
    p57.Clock = 0
    p57.Covered = false
    p57.Cracked = false
    p57.Burst = false
    p57.Resting = false
    p57:Roll()
    p57:Paint(p58)
    p57:Pose(0)
    p57.Root.Visible = true
end

function t1.Finish(p60) -- line: 548
    p60.Playing = false

    if p60.Connection then
        p60.Connection:Disconnect()
        p60.Connection = nil
    end

    p60.Root.Visible = false

    local Pending = p60.Pending

    if Pending then
        p60.Pending = nil
        p60:Play(Pending.Card, Pending.OnCovered)
    end
end

function t1.Play(p61, p62, p63) -- line: 562
    -- upvalues: RunService (copy), t3 (copy)
    if p61.Playing then
        if p61.Clock >= 1 then
            p61.Pending = {
                Card = p62,
                OnCovered = p63
            }
        else
            p61.OnCovered = p63
            p61:Paint(p62)

            if p61.Covered then
                p61.Clock = 0.38
                p61.Cracked = false
                p61:Slam()
            end
        end
    else
        local function v155() -- line: 577
            -- upvalues: p61 (copy), p62 (copy), p63 (copy)
            p61:Begin(p62, p63)
        end

        local ok, result = pcall(v155)

        if ok then
            p61.Playing = true
            p61.PlaySound(t3)
            p61.Connection = RunService.Heartbeat:Connect(function(p64) -- line: 588
                -- upvalues: p61 (copy)
                p61:Tick(p64)
            end)
        else
            warn(string.format("ice_stage_card_failed: %s", (tostring(result))))
            p61.Root.Visible = false
            p61:RunCovered()
        end
    end
end

function t1.WillCover(p65) -- line: 593
    return p65.Playing and (not p65.Covered or p65.Pending ~= nil)
end

return t1
