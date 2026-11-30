-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local v1 = Color3.new(1, 1, 1)
local v2 = CFrame.new(0, -1000, 0)
local v3 = Random.new()

local function ramp(p1) -- line: 17
    -- upvalues: v1 (copy)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, v1:Lerp(p1, 0.35)),
        ColorSequenceKeypoint.new(0.45, p1),
        ColorSequenceKeypoint.new(1, p1:Lerp(Color3.new(), 0.35))
    })
end

local function emitter(p2, p3) -- line: 25
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.6, 0.2),
        NumberSequenceKeypoint.new(1, 1)
    })

    for v4, v5 in pairs(p3) do
        ParticleEmitter[v4] = v5
    end

    ParticleEmitter.Parent = p2

    return ParticleEmitter
end

local function makeBurst(p4, p5, p6) -- line: 45
    -- upvalues: v1 (copy), ramp (copy), emitter (copy)
    return {
        Star = emitter(p4, {
            Texture = "rbxassetid://6967022163",
            ZOffset = 0.5,
            Color = ramp(p5),
            Lifetime = NumberRange.new(0.34, 0.46),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.25, p6),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(0)
        }),
        Ring = emitter(p4, {
            Texture = "rbxassetid://10176632695",
            ZOffset = -1,
            Color = ramp(p5),
            Lifetime = NumberRange.new(0.5, 0.62),
            Size = NumberSequence.new(p6 * 0.15, p6 * 1.3),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.5, 0.45),
                NumberSequenceKeypoint.new(1, 1)
            })
        }),
        Sparks = emitter(p4, {
            Texture = "rbxassetid://8068783649",
            Drag = 1.6,
            Color = ColorSequence.new(p5, v1),
            Lifetime = NumberRange.new(0.8, 1.4),
            Speed = NumberRange.new(p6, p6 * 2.4),
            Size = NumberSequence.new(p6 * 0.09, 0),
            Acceleration = Vector3.new(0, -p6 * 1.6, 0),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-320, 320)
        }),
        Streaks = emitter(p4, {
            Texture = "rbxassetid://10439119562",
            Drag = 3,
            Color = ramp(p5),
            Lifetime = NumberRange.new(0.4, 0.7),
            Speed = NumberRange.new(p6 * 1.8, p6 * 3.6),
            Size = NumberSequence.new(p6 * 0.2, 0),
            Orientation = Enum.ParticleOrientation.VelocityParallel
        })
    }
end

local function burst(p7, p8, p9) -- line: 95
    p7.Star:Emit((math.clamp(math.round(p8), 1, 3)))
    p7.Ring:Emit(1)
    p7.Sparks:Emit((math.round(p8 * 22 + 18)))
    p7.Streaks:Emit((math.round(p8 * 8 + 6)))

    if p9 then
        task.delay(0.09, function() -- line: 101
            -- upvalues: p7 (copy)
            if p7.Star.Parent then
                p7.Star:Emit(2)
                p7.Ring:Emit(1)
            end
        end)
    end
end

local function ghost(p10, p11, p12, p13) -- line: 110
    local Part = Instance.new("Part")

    Part.Name = p10
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = p12
    Part.CFrame = p11
    Part.Parent = p13

    return Part
end

local t3 = {
    World = false,
    Bar = false,
    Bucket = false,
    BarShown = false,
    BucketShown = false,
    Parked = false,
    Celebrating = false,
    ThrowHold = false,
    HitId = false,
    Hit = {},
    LastDrip = 0,
    LastLandSound = 0,
    LastCount = false,
    Settings = function(p14) -- Settings | line: 141
        return p14.Config.GiantBucketConfig
    end,
    Attribute = function(p15, p16) -- Attribute | line: 145
        return workspace:GetAttribute(p15:Settings().Attributes[p16])
    end
}

function t3.GetBar(p17) -- line: 149
    -- upvalues: Players (copy), v1 (copy)
    local Bar = p17.Bar

    if Bar and Bar.Frame:IsDescendantOf(game) then
        return Bar
    end

    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local HUD = PlayerGui and PlayerGui:FindFirstChild("HUD")
    local Header = HUD and HUD:FindFirstChild("Header")
    local Container = Header and Header:FindFirstChild("Container")
    local BucketFishBar = Container and Container:FindFirstChild("BucketFishBar")
    local v10 = BucketFishBar and BucketFishBar:FindFirstChild("Container")
    local Fill2 = v10 and v10:FindFirstChild("Fill")
    local Info2 = v10 and v10:FindFirstChild("Info")

    if not (Fill2 and Info2) then
        return nil
    end

    local t4 = {
        Shine = false,
        Pop = false,
        PopToken = false,
        FillTween = false,
        SizeTween = false,
        ShineTween = false,
        UrgentTween = false,
        PopScaleTween = false,
        PopMoveTween = false,
        PopFadeTween = false,
        PopStrokeTween = false,
        Frame = BucketFishBar,
        Fill = Fill2,
        Info = Info2,
        Size = BucketFishBar.Size,
        FillColor = Fill2.BackgroundColor3
    }
    local Shine = Fill2:FindFirstChild("Shine")

    if not Shine then
        Shine = Instance.new("Frame")
        Shine.Name = "Shine"
        Shine.BackgroundColor3 = v1
        Shine.BorderSizePixel = 0
        Shine.Size = UDim2.fromScale(0.3, 1)
        Shine.ZIndex = Fill2.ZIndex + 1
        Shine.Visible = false

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.5, 0.55),
            NumberSequenceKeypoint.new(1, 1)
        })
        UIGradient.Parent = Shine
        Shine.Parent = Fill2
    end

    Fill2.ClipsDescendants = true
    t4.Shine = Shine
    p17.Bar = t4

    return t4
end

local function play(p18, p19, p20, p21, p22) -- line: 211
    -- upvalues: TweenService (copy)
    if p18[p19] then
        p18[p19]:Cancel()
    end

    local tween = TweenService:Create(p20, p21, p22)

    p18[p19] = tween
    tween:Play()

    return tween
end

function t3.RenderSign(p23, p24, p25) -- line: 221
    local Bucket = p23.Bucket

    if Bucket then
        if Bucket.Info then
            Bucket.Info.Text = p24
        end

        if Bucket.Amount then
            Bucket.Amount.Text = p25
        end
    end
end

function t3.Render(p26, p27) -- line: 234
    -- upvalues: TweenService (copy)
    local Bar = p26:GetBar()
    local Count = p26:Attribute("Count")
    local Goal = p26:Attribute("Goal")
    local v12, Visual, v13, v14

    if not Bar or type(Count) ~= "number" or type(Goal) ~= "number" or p26.Celebrating then
        return
    else
        v12 = p26:Settings()
        Visual = v12.Visual
        v13 = math.clamp(Count / math.max(Goal, 1), 0, 1)
        v14 = if p26:Attribute("Global") then "Global" else "Server"
    end

    p26:RenderSign(v14 .. " Fish Caught:", string.format("%s/%s", v12.Format(Count), v12.Format(Goal)))

    local v17 = UDim2.fromScale(math.max(v13, Visual.MinFill), 1)

    Bar.Info.Text = string.format("%s Fish Caught: %s/%s (%d%%)", v14, v12.Format(Count), v12.Format(Goal), (math.floor(v13 * 100)))
    p26:PaintSeam(v13)
    p26:PaintHeap(v13, p27)
    p26:SetUrgent(Visual.UrgentFrom <= v13)

    local v21 = p26:CrossMilestone(v13)
    local LastCount = p26.LastCount

    p26.LastCount = Count

    if p27 then
        local Fill = Bar.Fill
        local v22 = TweenInfo.new(Visual.FillTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local t5 = {
            Size = v17
        }

        if Bar.FillTween then
            Bar.FillTween:Cancel()
        end

        local tween = TweenService:Create(Fill, v22, t5)

        Bar.FillTween = tween
        tween:Play()
        p26:NudgeBucket()

        if type(LastCount) == "number" and LastCount < Count then
            p26:LeapFish(Count - LastCount)
        end

        if v21 and v13 < 1 then
            p26:Milestone(v21)
        end
    else
        if Bar.FillTween then
            Bar.FillTween:Cancel()
            Bar.FillTween = false
        end

        Bar.Fill.Size = v17
    end
end

function t3.ShowBar(p28) -- line: 282
    -- upvalues: TweenService (copy)
    local Bar = p28:GetBar()
    local Frame, v23, t6

    if not Bar or p28.BarShown then
        return
    else
        p28.BarShown = true

        local Visual = p28:Settings().Visual

        Bar.Fill.BackgroundColor3 = Bar.FillColor
        Bar.Frame.Size = UDim2.new(Bar.Size.X, UDim.new(0, 0))
        Bar.Frame.Visible = not p28.ThrowHold
        p28:Render(false)
        p28:SetShine(true)
        Frame = Bar.Frame
        v23 = TweenInfo.new(Visual.BarOpenTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        t6 = {
            Size = Bar.Size
        }

        if Bar.SizeTween then
            Bar.SizeTween:Cancel()
        end
    end

    local tween = TweenService:Create(Frame, v23, t6)

    Bar.SizeTween = tween
    tween:Play()
end

function t3.HideBar(p29) -- line: 298
    -- upvalues: TweenService (copy)
    local Bar = p29:GetBar()

    if not (Bar and p29.BarShown) then
        return
    end

    p29.BarShown = false
    p29:SetUrgent(false)
    p29:SetShine(false)

    local Visual = p29:Settings().Visual
    local Frame = Bar.Frame
    local v25 = TweenInfo.new(Visual.BarCloseTime, Enum.EasingStyle.Back, Enum.EasingDirection.In)
    local t7 = {
        Size = UDim2.new(Bar.Size.X, UDim.new(0, 0))
    }

    if Bar.SizeTween then
        Bar.SizeTween:Cancel()
    end

    local tween = TweenService:Create(Frame, v25, t7)

    Bar.SizeTween = tween
    tween:Play()
    tween.Completed:Once(function(p30) -- line: 311
        -- upvalues: p29 (copy), Bar (copy)
        if p30 ~= Enum.PlaybackState.Completed or p29.BarShown then
            return
        end

        Bar.Frame.Visible = false
        Bar.Frame.Size = Bar.Size
        Bar.Fill.BackgroundColor3 = Bar.FillColor
    end)
end

function t3.SetThrowHold(p31, p32) -- line: 320
    if p31.ThrowHold == p32 then
        return
    end

    p31.ThrowHold = p32

    local Bar = p31:GetBar()

    if Bar then
        Bar.Frame.Visible = p31.BarShown and not p32
    end
end

function t3.SetShine(p33, p34) -- line: 333
    -- upvalues: TweenService (copy)
    local Bar = p33:GetBar()

    if not Bar then
        return
    end

    if Bar.ShineTween then
        Bar.ShineTween:Cancel()
        Bar.ShineTween = false
    end

    Bar.Shine.Visible = p34

    if not p34 then
        return
    end

    local Visual = p33:Settings().Visual

    Bar.Shine.Position = UDim2.fromScale(-0.4, 0)
    Bar.ShineTween = TweenService:Create(Bar.Shine, TweenInfo.new(Visual.ShineTime, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, false, Visual.ShineGap), {
        Position = UDim2.fromScale(1.1, 0)
    })
    Bar.ShineTween:Play()
end

function t3.SetUrgent(p35, p36) -- line: 357
    -- upvalues: TweenService (copy)
    local Bar = p35:GetBar()

    if Bar then
        if p36 then
            if p35.BarShown and not Bar.UrgentTween then
                local Visual = p35:Settings().Visual

                Bar.UrgentTween = TweenService:Create(Bar.Fill, TweenInfo.new(Visual.UrgentPeriod / 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                    BackgroundColor3 = Visual.UrgentColor
                })
                Bar.UrgentTween:Play()
            end
        elseif Bar.UrgentTween then
            Bar.UrgentTween:Cancel()
            Bar.UrgentTween = false
            Bar.Fill.BackgroundColor3 = Bar.FillColor
        end
    end
end

function t3.CrossMilestone(p37, p38) -- line: 377
    local Id = p37:Attribute("Id")

    if p37.HitId ~= Id then
        p37.HitId = Id
        p37.Hit = {}
    end

    local v26

    for _, v27 in ipairs(p37:Settings().Visual.Milestones) do
        if v27 <= p38 and not p37.Hit[v27] then
            v26 = v27
            p37.Hit[v27] = true
        end
    end

    return v26
end

function t3.PopLabel(p39, p40) -- line: 394
    -- upvalues: TweenService (copy)
    local Bar = p39:GetBar()

    if not (Bar and p39.BarShown) then
        return
    end

    local Visual = p39:Settings().Visual
    local Pop = Bar.Pop

    if not Pop then
        Pop = Bar.Info:Clone()
        Pop.Name = "MilestonePop"
        Pop.AnchorPoint = Vector2.new(0.5, 0.5)
        Pop.Size = UDim2.fromScale(0.7, 1.6)
        Pop.TextColor3 = Visual.Gold
        Pop.ZIndex = Bar.Info.ZIndex + 5
        Pop.Visible = false
        Instance.new("UIScale").Parent = Pop
        Pop.Parent = Bar.Frame
        Bar.Pop = Pop
    end

    local UIScale = Pop:FindFirstChildOfClass("UIScale")
    local UIStroke = Pop:FindFirstChildOfClass("UIStroke")
    local t8 = {}

    Bar.PopToken = t8
    Pop.Text = p40
    Pop.Position = UDim2.fromScale(0.5, Visual.PopFromY)
    Pop.TextTransparency = 0

    if UIStroke then
        UIStroke.Transparency = 0
    end

    if Bar.PopFadeTween then
        Bar.PopFadeTween:Cancel()
    end

    if Bar.PopStrokeTween then
        Bar.PopStrokeTween:Cancel()
    end

    UIScale.Scale = 0
    Pop.Visible = true

    local v28 = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    local t9 = {
        Scale = 1
    }

    if Bar.PopScaleTween then
        Bar.PopScaleTween:Cancel()
    end

    local tween = TweenService:Create(UIScale, v28, t9)

    Bar.PopScaleTween = tween
    tween:Play()

    local v29 = TweenInfo.new(Visual.PopTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local t10 = {
        Position = UDim2.fromScale(0.5, Visual.PopToY)
    }

    if Bar.PopMoveTween then
        Bar.PopMoveTween:Cancel()
    end

    local tween2 = TweenService:Create(Pop, v29, t10)

    Bar.PopMoveTween = tween2
    tween2:Play()

    local v30 = TweenInfo.new(Visual.PopTime * 0.45)

    task.delay(Visual.PopTime * 0.55, function() -- line: 439
        -- upvalues: Bar (copy), Pop (ref), UIStroke (copy), t8 (copy), v30 (copy), TweenService (copy)
        if Bar.PopToken ~= t8 then
            return
        end

        local Pop2 = Pop
        local t11 = {
            TextTransparency = 1
        }

        if Bar.PopFadeTween then
            Bar.PopFadeTween:Cancel()
        end

        local tween = TweenService:Create(Pop2, v30, t11)

        Bar.PopFadeTween = tween
        tween:Play()

        if UIStroke then
            local t12 = {
                Transparency = 1
            }

            if Bar.PopStrokeTween then
                Bar.PopStrokeTween:Cancel()
            end

            local tween = TweenService:Create(UIStroke, v30, t12)

            Bar.PopStrokeTween = tween
            tween:Play()
        end

        task.delay(v30.Time, function() -- line: 447
            -- upvalues: Bar (copy), Pop (ref), t8 (copy)
            if Bar.PopToken == t8 then
                Pop.Visible = false
            end
        end)
    end)
end

function t3.Milestone(p41, p42) -- line: 455
    -- upvalues: TweenService (copy), burst (copy)
    local Visual = p41:Settings().Visual

    p41.Modules.Sound.Play(Visual.MilestoneSound)
    p41:PopLabel(string.format(Visual.MilestoneText, (math.round(p42 * 100))))

    local Bar = p41:GetBar()

    if Bar and p41.BarShown then
        Bar.Frame.Size = UDim2.new(Bar.Size.X.Scale * Visual.MilestonePunch, 0, Bar.Size.Y.Scale * Visual.MilestonePunch, 0)

        local Frame = Bar.Frame
        local v32 = TweenInfo.new(Visual.BarPunchTime, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out)
        local t13 = {
            Size = Bar.Size
        }

        if Bar.SizeTween then
            Bar.SizeTween:Cancel()
        end

        local tween = TweenService:Create(Frame, v32, t13)

        Bar.SizeTween = tween
        tween:Play()
    end

    local Bucket = p41.Bucket

    if not (Bucket and p41.BucketShown) then
        return
    end

    burst(Bucket.Rim, 1 + Visual.MilestoneEscalation * p42, Visual.MilestoneEchoFrom <= p42)
    p41:FlashSeam(Visual.SeamFlashTime)
end

function t3.PaintSeam(p43, p44) -- line: 473
    local Bucket = p43.Bucket

    if not Bucket then
        return
    end

    local v36 = math.floor(p44 * 20)

    if v36 == Bucket.SeamStep then
        return
    end

    Bucket.SeamStep = v36

    local Visual = p43:Settings().Visual

    Bucket.SeamColor = Visual.SeamDim:Lerp(Visual.SeamFull, v36 / 20)

    if not Bucket.SeamFlashing then
        for _, v37 in ipairs(Bucket.Seam) do
            v37.Color = Bucket.SeamColor
        end
    end
end

function t3.FlashSeam(p45, p46) -- line: 494
    local Bucket = p45.Bucket

    if not Bucket then
        return
    end

    local t14 = {}

    Bucket.SeamFlashing = t14

    local SeamFlash = p45:Settings().Visual.SeamFlash

    for _, v38 in ipairs(Bucket.Seam) do
        v38.Color = SeamFlash
    end

    task.delay(p46, function() -- line: 505
        -- upvalues: Bucket (copy), t14 (copy)
        if Bucket.SeamFlashing ~= t14 then
            return
        end

        Bucket.SeamFlashing = false

        for _, v39 in ipairs(Bucket.Seam) do
            v39.Color = Bucket.SeamColor
        end
    end)
end

function t3.PaintHeap(p47, p48, p49) -- line: 516
    local Bucket = p47.Bucket

    if Bucket and #Bucket.Heap ~= 0 then
        local v41 = math.floor(p48 * #Bucket.Heap + 1E-06)

        if v41 == Bucket.HeapShown then
            return
        end

        local Visual = p47:Settings().Visual

        for v42, v43 in ipairs(Bucket.Heap) do
            local v44 = v42 <= v41

            if v44 ~= v43.Visible then
                v43.Visible = v44

                for v45, v46 in pairs(v43.Parts) do
                    if v44 then
                        v45.Transparency = v46
                    else
                        v45.Transparency = 1
                    end
                end

                if v44 and p49 and p47.BucketShown then
                    Bucket.HeapPop.Anchor.Position = v43.Body.Position
                    Bucket.HeapPop.Sparks:Emit(Visual.HeapPopSparks)
                    Bucket.HeapPop.Star:Emit(1)
                end
            end
        end

        Bucket.HeapShown = v41
    end
end

function t3.BuildFx(p50, p51) -- line: 545
    -- upvalues: v1 (copy), v2 (copy), emitter (copy), makeBurst (copy)
    local Visual = p50:Settings().Visual
    local Model, Root = p51.Model, p51.Root
    local Hype_Details = Model:FindFirstChild("Hype_Details")
    local v47 = Hype_Details and Hype_Details:FindFirstChild("Glow seam")
    local t15 = {}
    local v48 = Vector3.new(0, 0, 0)

    if v47 then
        for _, child in ipairs(v47:GetChildren()) do
            if child:IsA("BasePart") then
                table.insert(t15, child)
                v48 += child.Position
            end
        end
    else
        warn(string.format("giant_bucket_fx_missing: %s has no Hype_Details.Glow seam", "GiantBucket"))
    end

    local v50 = if #t15 > 0 then v48 / #t15 else p51.Home.Position

    p51.Seam = t15
    p51.SeamStep = -1
    p51.SeamColor = Visual.SeamDim
    p51.SeamFlashing = false
    p51.RimLocal = Root.CFrame:PointToObjectSpace(v50 + Vector3.new(0, Visual.RimFxHeight, 0))
    p51.FxToken = {}

    local v51 = Hype_Details and Hype_Details:FindFirstChild("Fish heap")
    local t16 = {}

    if v51 then
        for _, child in ipairs(v51:GetChildren()) do
            local Body = child:FindFirstChild("Body")

            if Body and Body:IsA("BasePart") then
                local t17 = {}

                for _, descendant in ipairs(child:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        t17[descendant] = descendant.Transparency
                        descendant.Transparency = 1
                    end
                end

                local v52 = Body.Position - v50
                local v53 = Vector3.new(v52.X, 0, v52.Z).Magnitude > Visual.HeapRimRadius

                table.insert(t16, {
                    Visible = false,
                    Body = Body,
                    Parts = t17,
                    Order = v52.Y + (v53 and 1000 or 0)
                })
            end
        end
    end

    table.sort(t16, function(p52, p53) -- line: 598
        return p52.Order < p53.Order
    end)
    p51.Heap = t16
    p51.HeapShown = 0

    local Attachment = Instance.new("Attachment")

    Attachment.Name = "RimFx"
    Attachment.Position = p51.RimLocal
    Attachment.Parent = Root
    p51.Rim = makeBurst(Attachment, Visual.Gold, Visual.RimBurstSize)
    p51.Drip = emitter(Attachment, {
        Texture = "rbxassetid://8068783649",
        Acceleration = Vector3.new(0, -60, 0),
        Color = ColorSequence.new(Visual.SplashColor, v1),
        Lifetime = NumberRange.new(0.7, 1.1),
        Speed = NumberRange.new(18, 34),
        SpreadAngle = Vector2.new(35, 35),
        Size = NumberSequence.new(2.2, 0)
    })

    local v54 = CFrame.new(v50.X, Visual.WaterY, v50.Z)
    local v55 = Vector3.new(Visual.SplashSize, 0.2, Visual.SplashSize)
    local Part = Instance.new("Part")

    Part.Name = "SplashFx"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = v55
    Part.CFrame = v54
    Part.Parent = Model

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Parent = Part
    p51.Splash = {
        Ring = emitter(Attachment2, {
            Texture = "rbxassetid://10176632695",
            Color = ColorSequence.new(Visual.SplashColor),
            Lifetime = NumberRange.new(1.1, 1.3),
            Speed = NumberRange.new(0.25),
            SpreadAngle = Vector2.new(0, 0),
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Size = NumberSequence.new(Visual.SplashSize * 0.5, Visual.SplashSize * 1.5),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.2),
                NumberSequenceKeypoint.new(0.6, 0.55),
                NumberSequenceKeypoint.new(1, 1)
            })
        }),
        Drops = emitter(Part, {
            Texture = "rbxassetid://8068783649",
            Drag = 0.6,
            Acceleration = Vector3.new(0, -90, 0),
            Color = ColorSequence.new(v1, Visual.SplashColor),
            Shape = Enum.ParticleEmitterShape.Disc,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
            Lifetime = NumberRange.new(1.1, 1.7),
            Speed = NumberRange.new(45, 85),
            SpreadAngle = Vector2.new(22, 22),
            Size = NumberSequence.new(3.5, 0),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-200, 200)
        }),
        Spray = emitter(Part, {
            Texture = "rbxassetid://10439119562",
            Drag = 2,
            Color = ColorSequence.new(v1, Visual.SplashColor),
            Shape = Enum.ParticleEmitterShape.Disc,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
            Lifetime = NumberRange.new(0.6, 0.9),
            Speed = NumberRange.new(70, 120),
            SpreadAngle = Vector2.new(12, 12),
            Size = NumberSequence.new(7, 0),
            Orientation = Enum.ParticleOrientation.VelocityParallel
        })
    }
    p51.WaterCentre = Vector3.new(v50.X, Visual.WaterY, v50.Z)

    local v56 = CFrame.new(p51.WaterCentre)
    local Part2 = Instance.new("Part")

    Part2.Name = "LeapFx"
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Transparency = 1
    Part2.Size = Vector3.new(0.2, 0.2, 0.2)
    Part2.CFrame = v56
    Part2.Parent = Model
    p51.Leap = {
        Anchor = Part2,
        Ring = emitter(Part2, {
            Texture = "rbxassetid://10176632695",
            Color = ColorSequence.new(Visual.SplashColor),
            Lifetime = NumberRange.new(0.7, 0.9),
            Speed = NumberRange.new(0.25),
            SpreadAngle = Vector2.new(0, 0),
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Size = NumberSequence.new(3, 14),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.2),
                NumberSequenceKeypoint.new(0.6, 0.55),
                NumberSequenceKeypoint.new(1, 1)
            })
        }),
        Drops = emitter(Part2, {
            Texture = "rbxassetid://8068783649",
            Acceleration = Vector3.new(0, -60, 0),
            Color = ColorSequence.new(v1, Visual.SplashColor),
            Lifetime = NumberRange.new(0.6, 1),
            Speed = NumberRange.new(18, 32),
            SpreadAngle = Vector2.new(25, 25),
            Size = NumberSequence.new(1.8, 0)
        })
    }

    local v57 = CFrame.new(v50)
    local Part3 = Instance.new("Part")

    Part3.Name = "HeapPopFx"
    Part3.Anchored = true
    Part3.CanCollide = false
    Part3.CanQuery = false
    Part3.CanTouch = false
    Part3.CastShadow = false
    Part3.Transparency = 1
    Part3.Size = Vector3.new(0.2, 0.2, 0.2)
    Part3.CFrame = v57
    Part3.Parent = Model
    p51.HeapPop = makeBurst(Part3, Visual.Gold, Visual.HeapPopSize)
    p51.HeapPop.Anchor = Part3
    p51.Fireworks = {}

    for _, v58 in ipairs(Visual.FireworkColors) do
        local v59 = CFrame.new(v50)
        local Part = Instance.new("Part")

        Part.Name = "FireworkFx"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.CFrame = v59
        Part.Parent = Model

        local v60 = makeBurst(Part, v58, Visual.FireworkSize)

        v60.Anchor = Part
        table.insert(p51.Fireworks, v60)
    end

    local Folder = Instance.new("Folder")

    Folder.Name = "Flyers"
    Folder.Parent = Model
    p51.Flyers = {}
    p51.Flying = 0

    local FlyLength = Visual.FlyLength

    for i = 1, Visual.FlyPool do
        local v61 = Visual.FlyColors[(i - 1) % #Visual.FlyColors + 1]
        local v64 = Vector3.new(FlyLength, FlyLength * 0.45, FlyLength * 0.3)
        local Part = Instance.new("Part")

        Part.Name = "FlyerBody"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = v64
        Part.CFrame = v2
        Part.Parent = Folder

        local v68 = Vector3.new(FlyLength * 0.35, FlyLength * 0.4, FlyLength * 0.12)
        local Part2 = Instance.new("Part")

        Part2.Name = "FlyerTail"
        Part2.Anchored = true
        Part2.CanCollide = false
        Part2.CanQuery = false
        Part2.CanTouch = false
        Part2.CastShadow = false
        Part2.Transparency = 1
        Part2.Size = v68
        Part2.CFrame = v2
        Part2.Parent = Folder

        for _, v69 in ipairs({ Part, Part2 }) do
            v69.Transparency = 0
            v69.Material = Enum.Material.SmoothPlastic
        end

        Part.Color = v61
        Part2.Color = v61:Lerp(Color3.new(), 0.25)
        table.insert(p51.Flyers, {
            Active = false,
            T = 0,
            From = Vector3.new(0, 0, 0),
            Jitter = Vector3.new(0, 0, 0),
            Spin = 0,
            Body = Part,
            Tail = Part2
        })
    end
end

function t3.GetBucket(p54) -- line: 734
    if p54.Bucket then
        return p54.Bucket
    end

    local AdminAbuse = p54.Modules.World.PrefabFolder.Get("AdminAbuse")
    local Models = AdminAbuse and AdminAbuse:FindFirstChild("Models")
    local GiantBucket = Models and Models:FindFirstChild("GiantBucket")

    if not (GiantBucket and GiantBucket:IsA("Model")) then
        warn(string.format("giant_bucket_model_missing: Prefabs AdminAbuse.Models.%s", "GiantBucket"))
    else
        local clone = GiantBucket:Clone()
        local PrimaryPart = clone.PrimaryPart

        if PrimaryPart then
            for _, descendant in ipairs(clone:GetDescendants()) do
                if descendant:IsA("BasePart") and descendant ~= PrimaryPart then
                    local WeldConstraint = Instance.new("WeldConstraint")

                    WeldConstraint.Part0 = PrimaryPart
                    WeldConstraint.Part1 = descendant
                    WeldConstraint.Parent = descendant
                    descendant.Anchored = false
                end
            end

            PrimaryPart.Anchored = true

            local Attachment = clone:FindFirstChild("Attachment")
            local v70 = Attachment

            if Attachment then
                v70 = Attachment:FindFirstChildWhichIsA("BillboardGui")

                if Attachment:IsA("Attachment") then
                    local WorldCFrame = Attachment.WorldCFrame

                    Attachment.Parent = PrimaryPart
                    Attachment.WorldCFrame = WorldCFrame
                end
            end

            local Visual = p54:Settings().Visual
            local Pivot = clone:GetPivot()
            local _, BoundingBox = clone:GetBoundingBox()
            local t20 = {
                OffsetTween = false,
                AngleTween = false,
                NudgeTween = false,
                Connection = false,
                Phase = 0,
                HoverHeight = 0,
                Model = clone,
                Root = PrimaryPart,
                Info = v70 and v70:FindFirstChild("Info") or false,
                Amount = v70 and v70:FindFirstChild("Amount") or false,
                Home = Pivot,
                RootOffset = Pivot:ToObjectSpace(PrimaryPart.CFrame),
                Depth = BoundingBox.Y + Visual.BucketSinkMargin,
                Offset = Instance.new("NumberValue"),
                Angle = Instance.new("NumberValue"),
                Nudge = Instance.new("NumberValue"),
                HoverPeriod = Visual.HoverPeriod
            }

            p54:BuildFx(t20)
            p54.Bucket = t20

            return t20
        end

        warn(string.format("giant_bucket_model_missing: %s has no PrimaryPart", "GiantBucket"))
    end

    return nil
end

function t3.StepBucket(p55, p56) -- line: 800
    local Bucket = p55.Bucket
    local Visual = p55:Settings().Visual
    local v72 = math.min(p56 * Visual.HoverBlend, 1)
    local v73 = if p55.Celebrating then Visual.CelebrateHoverHeight else Visual.HoverHeight
    local v74 = if p55.Celebrating then Visual.CelebrateHoverPeriod else Visual.HoverPeriod

    Bucket.HoverHeight += (v73 - Bucket.HoverHeight) * v72
    Bucket.HoverPeriod += (v74 - Bucket.HoverPeriod) * v72
    Bucket.Phase = (Bucket.Phase + p56 * 2 * 3.141592653589793 / Bucket.HoverPeriod) % 6.283185307179586

    local v76 = math.clamp(1 + Bucket.Offset.Value / Bucket.Depth, 0, 1)
    local v78 = Bucket.Offset.Value + Bucket.Nudge.Value + math.sin(Bucket.Phase) * Bucket.HoverHeight * v76

    Bucket.Root.CFrame = Bucket.Home * CFrame.new(0, v78, 0) * CFrame.Angles(0, Bucket.Angle.Value, 0) * Bucket.RootOffset

    if Bucket.Flying > 0 then
        p55:StepFlyers(p56)
    end
end

function t3.StepFlyers(p57, p58) -- line: 821
    -- upvalues: v2 (copy)
    local Bucket = p57.Bucket
    local Visual = p57:Settings().Visual
    local v79 = Bucket.Root.CFrame:PointToWorldSpace(Bucket.RimLocal)

    for _, v80 in ipairs(Bucket.Flyers) do
        if v80.Active then
            v80.T += p58 / Visual.FlyTime

            if v80.T >= 1 then
                v80.Active = false
                Bucket.Flying -= 1
                v80.Body.CFrame = v2
                v80.Tail.CFrame = v2
                Bucket.Drip:Emit(Visual.DripCount)

                local elapsed = os.clock()

                if elapsed - p57.LastLandSound >= Visual.LandSoundGap then
                    p57.LastLandSound = elapsed
                    p57.Modules.Sound.Play(Visual.FlySound)
                end
            else
                local T = v80.T
                local v81 = v79 + v80.Jitter
                local v84 = v80.From:Lerp(v81, T) + Vector3.new(0, Visual.FlyArc * 4 * T * (1 - T), 0)
                local v87 = v81 - v80.From + Vector3.new(0, Visual.FlyArc * 4 * (1 - 2 * T), 0)
                local v88 = CFrame.lookAt(v84, v84 + v87) * CFrame.Angles(0, 1.5707963267948966, 0) * CFrame.Angles(T * v80.Spin, 0, 0)

                v80.Body.CFrame = v88
                v80.Tail.CFrame = v88 * CFrame.new(-Visual.FlyLength * 0.6, 0, 0) * CFrame.Angles(0, math.sin(T * Visual.FlyWag) * 0.6, 0)
            end
        end
    end
end

function t3.LeapFish(p59, p60) -- line: 854
    local Bucket = p59.Bucket

    if not (Bucket and p59.BucketShown) then
        return
    end

    local Visual = p59:Settings().Visual
    local FxToken = Bucket.FxToken

    for i = 1, math.min(p60, Visual.LeapPerStep) do
        task.delay((i - 1) * Visual.LeapStagger, function() -- line: 862
            -- upvalues: p59 (copy), Bucket (copy), FxToken (copy)
            if Bucket.FxToken == FxToken and p59.BucketShown then
                p59:LaunchFish()
            end
        end)
    end
end

function t3.LaunchFish(p61) -- line: 870
    -- upvalues: v3 (copy)
    local Bucket = p61.Bucket
    local Visual = p61:Settings().Visual

    for _, v91 in ipairs(Bucket.Flyers) do
        if not v91.Active then
            local v93 = math.rad(Visual.LeapAzimuth + v3:NextNumber(-Visual.LeapSpread, Visual.LeapSpread))
            local v94 = v3:NextNumber(Visual.LeapRadius[1], Visual.LeapRadius[2])
            local v97 = Bucket.WaterCentre + Vector3.new(math.cos(v93) * v94, 0, math.sin(v93) * v94)

            Bucket.Leap.Anchor.Position = v97
            Bucket.Leap.Ring:Emit(1)
            Bucket.Leap.Drops:Emit(Visual.LeapDrops)

            local v98 = v3:NextNumber(0, 6.283185307179586)
            local v99 = v3:NextNumber(0, Visual.FlyLandRadius)

            v91.Active = true
            v91.T = 0
            v91.From = v97 - Vector3.new(0, Visual.LeapDepth, 0)
            v91.Jitter = Vector3.new(math.cos(v98) * v99, 0, math.sin(v98) * v99)
            v91.Spin = v3:NextNumber(-1, 1) * Visual.FlySpin
            Bucket.Flying += 1

            return
        end
    end
end

function t3.Arrive(p62, p63) -- line: 896
    local Visual = p62:Settings().Visual
    local t21 = {}

    p63.FxToken = t21
    p62.Modules.Sound.Play(Visual.ArriveSound)
    p62.Controllers.Hud.MapNotifications:Event(Visual.ArriveBanner, Visual.Gold)

    for _, v102 in ipairs(Visual.SplashBeats) do
        task.delay(v102.At, function() -- line: 905
            -- upvalues: p62 (copy), p63 (copy), t21 (copy), v102 (copy)
            if p63.FxToken ~= t21 or not p62.BucketShown then
                return
            end

            p63.Splash.Ring:Emit(1)
            p63.Splash.Drops:Emit(v102.Drops)
            p63.Splash.Spray:Emit(v102.Spray)
        end)
    end
end

function t3.Fireworks(p64, p65) -- line: 916
    -- upvalues: v3 (copy), burst (copy)
    local Visual = p64:Settings().Visual
    local FxToken = p65.FxToken

    for i = 1, Visual.Fireworks do
        local v103 = (i - 1) * Visual.FireworkSpan / Visual.Fireworks + v3:NextNumber(0, 0.15)

        if i % 2 == 1 then
            task.delay(v103, function() -- line: 922
                -- upvalues: p64 (copy), p65 (copy), Visual (copy), FxToken (copy)
                if p65.FxToken == FxToken and p64.BucketShown then
                    p64.Modules.Sound.Play({
                        Name = Visual.FireworkLaunchSound,
                        Volume = Visual.FireworkLaunchVolume,
                        Parent = p65.Root
                    })
                end
            end)
        end

        task.delay(v103 + Visual.FireworkLaunchLead, function() -- line: 928
            -- upvalues: p64 (copy), p65 (copy), Visual (copy), FxToken (copy), i (copy), v3 (copy), burst (copy)
            if p65.FxToken ~= FxToken or not p64.BucketShown then
                return
            end

            local v104 = p65.Fireworks[(i - 1) % #p65.Fireworks + 1]
            local v105 = v3:NextNumber(0, 6.283185307179586)
            local v106 = v3:NextNumber(0.3, 1) * Visual.FireworkRadius

            v104.Anchor.Position = p65.Root.CFrame:PointToWorldSpace(p65.RimLocal) + Vector3.new(math.cos(v105) * v106, v3:NextNumber(Visual.FireworkHeight[1], Visual.FireworkHeight[2]), math.sin(v105) * v106)
            burst(v104, v3:NextNumber(1.1, 1.8), i == Visual.Fireworks)

            local FireworkSounds = Visual.FireworkSounds

            p64.Modules.Sound.Play({
                Name = FireworkSounds[(i - 1) % #FireworkSounds + 1],
                Volume = Visual.FireworkVolume,
                Parent = v104.Anchor
            })
        end)
    end
end

function t3.ShowBucket(p66) -- line: 944
    -- upvalues: RunService (copy), TweenService (copy)
    local Bucket = p66:GetBucket()
    local Visual, Parked, v113

    if not Bucket or p66.BucketShown then
        return
    else
        p66.BucketShown = true
        Visual = p66:Settings().Visual
        Parked = p66.Parked
        p66.Parked = false
        v113 = not Bucket.Model.Parent and not Parked
    end

    if v113 then
        Bucket.Offset.Value = -Bucket.Depth
        Bucket.Angle.Value = 0
        Bucket.Nudge.Value = 0
    end

    if not Bucket.Connection then
        Bucket.Connection = RunService.Heartbeat:Connect(function(p67) -- line: 961
            -- upvalues: p66 (copy)
            p66:StepBucket(p67)
        end)
    end

    Bucket.Model.Parent = workspace

    if Parked then
        Bucket.Offset.Value = 0
    end

    p66:StepBucket(0)
    p66:Render(false)

    if not Parked then
        local Offset = Bucket.Offset
        local v115 = TweenInfo.new(Visual.BucketRiseTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        local t22 = {
            Value = 0
        }

        if Bucket.OffsetTween then
            Bucket.OffsetTween:Cancel()
        end

        local tween = TweenService:Create(Offset, v115, t22)

        Bucket.OffsetTween = tween
        tween:Play()
    end

    if v113 then
        p66:Arrive(Bucket)
    end
end

function t3.ParkBucket(p68) -- line: 979
    local Bucket = p68.Bucket

    if not (Bucket and Bucket.Model.Parent) then
        return
    end

    p68.BucketShown = false
    p68.Parked = true
    Bucket.FxToken = {}

    if Bucket.OffsetTween then
        Bucket.OffsetTween:Cancel()
    end

    if Bucket.Connection then
        Bucket.Connection:Disconnect()
        Bucket.Connection = false
    end

    Bucket.Model.Parent = nil
end

function t3.HideBucket(p69) -- line: 997
    -- upvalues: TweenService (copy)
    local Bucket = p69.Bucket

    if not (Bucket and p69.BucketShown) then
        return
    end

    p69.BucketShown = false
    Bucket.FxToken = {}

    local Visual = p69:Settings().Visual
    local Offset = Bucket.Offset
    local v116 = TweenInfo.new(Visual.BucketSinkTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    local t23 = {
        Value = -Bucket.Depth
    }

    if Bucket.OffsetTween then
        Bucket.OffsetTween:Cancel()
    end

    local tween = TweenService:Create(Offset, v116, t23)

    Bucket.OffsetTween = tween
    tween:Play()

    local FxToken = Bucket.FxToken

    task.delay(Visual.BucketSinkTime * 0.65, function() -- line: 1010
        -- upvalues: Bucket (copy), FxToken (copy)
        if Bucket.FxToken == FxToken and Bucket.Model.Parent then
            Bucket.Splash.Ring:Emit(1)
            Bucket.Splash.Drops:Emit(40)
        end
    end)
    tween.Completed:Once(function(p70) -- line: 1016
        -- upvalues: p69 (copy), Bucket (copy)
        if p70 == Enum.PlaybackState.Completed and not p69.BucketShown then
            if Bucket.Connection then
                Bucket.Connection:Disconnect()
                Bucket.Connection = false
            end

            Bucket.Model.Parent = nil
        end
    end)
end

function t3.NudgeBucket(p71) -- line: 1028
    -- upvalues: TweenService (copy)
    local Bucket = p71.Bucket

    if not (Bucket and p71.BucketShown) then
        return
    end

    local Visual = p71:Settings().Visual
    local elapsed = os.clock()

    if elapsed - p71.LastDrip >= Visual.DripGap then
        p71.LastDrip = elapsed
        Bucket.Drip:Emit(Visual.DripCount)
    end

    if Bucket.NudgeTween and Bucket.NudgeTween.PlaybackState == Enum.PlaybackState.Playing then
        return
    end

    Bucket.Nudge.Value = Visual.BucketNudgeHeight

    local Nudge = Bucket.Nudge
    local v117 = TweenInfo.new(Visual.BucketNudgeTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    local t24 = {
        Value = 0
    }

    if Bucket.NudgeTween then
        Bucket.NudgeTween:Cancel()
    end

    local tween = TweenService:Create(Nudge, v117, t24)

    Bucket.NudgeTween = tween
    tween:Play()
end

function t3.Celebrate(p72) -- line: 1047
    -- upvalues: TweenService (copy), burst (copy)
    local Bar = p72:GetBar()
    local Visual, Goal

    if not Bar or not p72.BarShown or p72.Celebrating then
        return
    else
        p72.Celebrating = true
        p72:SetUrgent(false)
        Visual = p72:Settings().Visual
        Goal = p72:Attribute("Goal")
        p72.Modules.Sound.Play(Visual.FillSound)

        if p72.Bucket and p72.BucketShown then
            p72.Modules.Sound.Play({
                Name = Visual.FillConfettiSound,
                Volume = Visual.FillConfettiVolume,
                Parent = p72.Bucket.Root
            })
        end
    end

    local MapNotifications = p72.Controllers.Hud.MapNotifications
    local v119 = MapNotifications.Banners and MapNotifications.Banners.Event

    if v119 then
        MapNotifications:Push(v119, Visual.FillBanner, Visual.Gold)
    end

    local Fill = Bar.Fill
    local v120 = TweenInfo.new(Visual.FillTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    local t25 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Visual.FullColor
    }

    if Bar.FillTween then
        Bar.FillTween:Cancel()
    end

    local tween = TweenService:Create(Fill, v120, t25)

    Bar.FillTween = tween
    tween:Play()

    local Info = Bar.Info

    if type(Goal) == "number" then
        Info.Text = string.format("Bucket filled! %s/%s", p72:Settings().Format(Goal), p72:Settings().Format(Goal))
    else
        Info.Text = "Bucket filled!"
    end

    if type(Goal) == "number" then
        p72:RenderSign("Bucket filled!", string.format("%s/%s", p72:Settings().Format(Goal), p72:Settings().Format(Goal)))
    end

    local v121 = UDim2.new(Bar.Size.X.Scale * Visual.BarPunchScale, 0, Bar.Size.Y.Scale * Visual.BarPunchScale, 0)

    task.spawn(function() -- line: 1081
        -- upvalues: p72 (copy), Bar (copy), Visual (ref), v121 (copy), TweenService (copy)
        for _ = 1, Visual.BarPulses do
            if not p72.BarShown then
                break
            end

            Bar.Frame.Size = v121

            local Frame = Bar.Frame
            local v122 = TweenInfo.new(Visual.BarPunchTime, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out)
            local t26 = {
                Size = Bar.Size
            }

            if Bar.SizeTween then
                Bar.SizeTween:Cancel()
            end

            local tween = TweenService:Create(Frame, v122, t26)

            Bar.SizeTween = tween
            tween:Play()
            task.wait(Visual.BarPulseGap)
        end
    end)

    local Bucket = p72.Bucket

    if not (Bucket and p72.BucketShown) then
        return
    end

    Bucket.FxToken = {}
    burst(Bucket.Rim, Visual.FillBurstLevel, true)
    Bucket.Splash.Ring:Emit(1)
    Bucket.Splash.Drops:Emit(80)
    p72:FlashSeam(p72:Settings().CelebrateSeconds)
    p72:Fireworks(Bucket)
    task.spawn(function() -- line: 1101
        -- upvalues: p72 (copy), Visual (ref), Bucket (copy), TweenService (copy)
        local v123 = TweenInfo.new(Visual.BucketSpinTime, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)

        for i = 1, Visual.BucketSpins do
            if not p72.BucketShown or not p72.Celebrating then
                break
            end

            local Angle = Bucket.Angle
            local t27 = {
                Value = i * 2 * 3.141592653589793
            }

            if Bucket.AngleTween then
                Bucket.AngleTween:Cancel()
            end

            local tween = TweenService:Create(Angle, v123, t27)

            Bucket.AngleTween = tween
            tween:Play()
            tween.Completed:Wait()
            task.wait(Visual.BucketSpinPause)
        end

        if not Bucket.AngleTween or Bucket.AngleTween.PlaybackState ~= Enum.PlaybackState.Playing then
            Bucket.Angle.Value = 0
        end
    end)
end

function t3.Refresh(p73) -- line: 1117
    local v124 = p73:Attribute("Id") ~= nil

    if v124 then
        p73:ShowBar()
    else
        p73.Celebrating = false
        p73:HideBar()
    end

    if not v124 or p73.World ~= "Pond" then
        local World = if v124 then p73.World else nil

        if not v124 or not World then
            p73.Parked = false
            p73:HideBucket()
        else
            p73:ShowBucket()
        end
    else
        p73:ParkBucket()
    end
end

function t3.Init(p74) -- line: 1137
    -- upvalues: Players (copy)
    local Attributes = p74:Settings().Attributes

    p74.Controllers.Map:OnWorldReady(function(p75) -- line: 1140
        -- upvalues: p74 (copy)
        p74.World = p75.Name
        p74:Refresh()
    end)
    workspace:GetAttributeChangedSignal(Attributes.Id):Connect(function() -- line: 1145
        -- upvalues: p74 (copy)
        p74.Celebrating = false
        p74.Parked = false
        p74:Refresh()
        p74:Render(false)
    end)
    workspace:GetAttributeChangedSignal(Attributes.Count):Connect(function() -- line: 1151
        -- upvalues: p74 (copy)
        p74:Render(true)
    end)
    workspace:GetAttributeChangedSignal(Attributes.Goal):Connect(function() -- line: 1154
        -- upvalues: p74 (copy)
        p74:Render(false)
    end)
    workspace:GetAttributeChangedSignal(Attributes.Done):Connect(function() -- line: 1157
        -- upvalues: p74 (copy)
        if p74:Attribute("Done") == p74:Attribute("Id") then
            p74:Celebrate()
        end
    end)
    task.spawn(function() -- line: 1163
        -- upvalues: p74 (copy), Players (copy)
        Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("HUD"):WaitForChild("Header"):WaitForChild("Container"):WaitForChild("BucketFishBar")

        local AdminAbuse = p74.Modules.World.PrefabFolder.Get("AdminAbuse")
        local v125 = AdminAbuse and AdminAbuse:WaitForChild("Models", 30)

        if v125 then
            v125:WaitForChild("GiantBucket", 30)
        end

        p74:Refresh()
    end)
end

return t3
