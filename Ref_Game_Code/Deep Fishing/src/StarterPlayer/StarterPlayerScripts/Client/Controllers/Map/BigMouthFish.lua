-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local Debris = game:GetService("Debris")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local v1 = Color3.fromRGB(255, 200, 0)
local v2 = Color3.fromRGB(255, 236, 190)
local v3 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 248, 214)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 214, 92)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 148, 40))
})

local function burstEmitter(p1, p2) -- line: 129
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = p2.Texture
    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.Lifetime = p2.Lifetime
    ParticleEmitter.Speed = p2.Speed or NumberRange.new(0)
    ParticleEmitter.SpreadAngle = p2.Spread or Vector2.new(180, 180)
    ParticleEmitter.Size = p2.Size
    ParticleEmitter.Transparency = p2.Transparency or NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.05),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Color = p2.Color or ColorSequence.new(Color3.fromRGB(255, 255, 255))
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Drag = p2.Drag or 0
    ParticleEmitter.Acceleration = p2.Acceleration or Vector3.new()
    ParticleEmitter.ZOffset = p2.ZOffset or 0

    if p2.Rotation then
        ParticleEmitter.Rotation = p2.Rotation
        ParticleEmitter.RotSpeed = p2.RotSpeed or NumberRange.new(0)
    end

    if p2.Orientation then
        ParticleEmitter.Orientation = p2.Orientation
    end

    ParticleEmitter.Parent = p1

    return ParticleEmitter
end

local function rampFor(p3) -- line: 162
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1):Lerp(p3, 0.35)),
        ColorSequenceKeypoint.new(0.5, p3),
        ColorSequenceKeypoint.new(1, p3:Lerp(Color3.new(0, 0, 0), 0.35))
    })
end

local LocalPlayer = Players.LocalPlayer
local t1 = {}

local function formatKg(p4) -- line: 177
    if p4 >= 100 then
        return string.format("%d", (math.floor(p4 + 0.5)))
    end

    if p4 >= 10 then
        return (string.gsub(string.format("%.1f", p4), "%.0$", ""))
    end

    local v5 = string.format("%.2f", p4)
    local v6 = string.gsub(v5, "0+$", "")

    return (string.gsub(v6, "%.$", ""))
end

local function formatClock(p5) -- line: 191
    local v8 = math.max(math.floor(p5), 0)

    return string.format("%dh %02dm %02ds", v8 // 3600, v8 % 3600 // 60, v8 % 60)
end

function t1.State(p6) -- line: 205
    local v9 = p6.PlayerData:Get()
    local v10 = v9 and v9.BigMouth

    return if type(v10) == "table" then v10 else nil
end

function t1.Remaining(p7) -- line: 214
    -- upvalues: Time (copy)
    local v11 = p7:State()

    if not v11 then
        return 0
    end

    return (math.max((v11.ReadyAt or 0) - Time.Now(), 0))
end

function t1.IsFull(p8) -- line: 222
    return p8:Remaining() > 0
end

function t1.Refuse(p9, p10) -- line: 226
    p9.Utils.Messaging.Notification({
        Style = "Error",
        Duration = 4,
        Sound = "Error",
        Text = p10
    })
end

function t1.HoldingFish(p11) -- line: 235
    -- upvalues: LocalPlayer (copy)
    local EquippedItemData, EquippedItemData2 = p11.Services.Backpack:GetEquippedItemData()

    if not EquippedItemData or not EquippedItemData2 then
        return false
    end

    return (p11.Services.Backpack:CanUseItem(LocalPlayer, EquippedItemData2, {
        ExpectedType = "Fish"
    }))
end

function t1.Resolve(p12, p13) -- line: 245
    local Interactable = p13 and p13:FindFirstChild("Interactable") or p12.Modules.World.WorldFolder.Interactable()
    local BigMouthFish = Interactable and Interactable:FindFirstChild("BigMouthFish")

    if BigMouthFish and BigMouthFish:IsA("Model") then
        local ProximityAttachment = BigMouthFish:FindFirstChild("ProximityAttachment")

        if not (ProximityAttachment and ProximityAttachment:IsA("Attachment")) then
            return nil, BigMouthFish
        end

        return ProximityAttachment, BigMouthFish
    end

    return nil, nil
end

function t1.MouthPosition(p14) -- line: 261
    if not p14.Mesh then
        return nil
    end

    local v13 = Vector3.new(0, 0, 0)
    local n1 = 0

    for _, v14 in ipairs(p14.Teeth or {}) do
        if v14.Parent then
            v13 += v14.WorldPosition
            n1 += 1
        end
    end

    if n1 ~= 0 then
        return v13 / n1
    end

    return p14.Model and p14.Model:GetPivot().Position
end

function t1.MouthHost(p15) -- line: 286
    -- upvalues: v1 (copy)
    if not (p15.Model and p15.Model.Parent) then
        return nil
    end

    local FXHost = p15.FXHost

    if not FXHost or not FXHost.Parent then
        FXHost = Instance.new("Part")
        FXHost.Name = "BigMouthFXHost"
        FXHost.Size = Vector3.new(1, 1, 1)
        FXHost.Transparency = 1
        FXHost.Anchored = true
        FXHost.CanCollide = false
        FXHost.CanQuery = false
        FXHost.CanTouch = false
        FXHost.CastShadow = false
        FXHost.Parent = p15.Model
        p15.FXHost = FXHost

        local PointLight = Instance.new("PointLight")

        PointLight.Name = "BigMouthGlow"
        PointLight.Color = v1
        PointLight.Range = 26
        PointLight.Brightness = 0
        PointLight.Shadows = false
        PointLight.Parent = FXHost
        p15.FXLight = PointLight
    end

    local v15 = p15:MouthPosition()

    if v15 then
        FXHost.CFrame = CFrame.new(v15)
    end

    return FXHost
end

function t1.BurstHeight(p16) -- line: 322
    local Model = p16.Model

    if Model and Model.Parent then
        local _, BoundingBox = Model:GetBoundingBox()

        return (math.clamp(BoundingBox.Y * 0.5, 4, 9))
    end

    return 4
end

function t1.Burst(p17, p18, p19, p20) -- line: 335
    -- upvalues: Debris (copy), burstEmitter (copy)
    local Model = p17.Model

    if not (Model and Model.Parent) then
        return
    end

    local v17 = if p20 then Model:GetBoundingBox().Position else p17:MouthPosition() or Model:GetPivot().Position
    local v18 = p17:BurstHeight()
    local Part = Instance.new("Part")

    Part.Name = "BigMouthBurst"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.CFrame = CFrame.new(v17)
    Part.Parent = Model

    local v19 = p18 >= 2
    local v20 = v18 * (p18 * 0.21 + 0.13)
    local v21 = p18 * 3 + 3
    local v24 = math.max(10, (math.round((p18 - 1) * 56 + 34)))
    local v27 = math.max(4, (math.round((p18 - 1) * 16 + 10)))
    local v28 = if v19 then 3 elseif p18 >= 1.3 then 2 else 1
    local v30 = math.min(1, p18 * 0.275 + 0.45)
    local v31 = burstEmitter(Part, {
        Texture = "rbxassetid://6967022163",
        Lifetime = NumberRange.new(0.34, 0.46),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.25, v20 * 5),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Color = p19,
        Rotation = NumberRange.new(0, 360)
    })
    local v32 = burstEmitter(Part, {
        Texture = "rbxassetid://10176632695",
        ZOffset = -1,
        Lifetime = NumberRange.new(0.5, 0.62),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, v20 * 0.6),
            NumberSequenceKeypoint.new(1, v20 * v21)
        }),
        Color = p19
    })
    local v34 = burstEmitter(Part, {
        Texture = "rbxassetid://8068783649",
        Drag = 2.2,
        Lifetime = NumberRange.new(0.6, 1.15),
        Speed = NumberRange.new(v18 * 2.2 * v30, v18 * 5 * v30),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, v20 * 0.5),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Color = p19,
        Acceleration = Vector3.new(0, -v18 * 3, 0),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-320, 320)
    })
    local v35 = burstEmitter(Part, {
        Texture = "rbxassetid://10439119562",
        Drag = 3,
        Lifetime = NumberRange.new(0.4, 0.7),
        Speed = NumberRange.new(v18 * 4 * v30, v18 * 8 * v30),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, v20 * 0.9),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Color = p19,
        Orientation = Enum.ParticleOrientation.VelocityParallel
    })

    v31:Emit(v28)
    v32:Emit(1)
    v34:Emit(v24)
    v35:Emit(v27)

    if v19 then
        task.delay(0.09, function() -- line: 425
            -- upvalues: Part (copy), v31 (copy), v32 (copy)
            if Part.Parent then
                v31:Emit(2)
                v32:Emit(1)
            end
        end)
    end

    Debris:AddItem(Part, 3)
end

function t1.MouthFlash(p21, p22, p23) -- line: 438
    -- upvalues: TweenService (copy), v1 (copy)
    p21:MouthHost()

    local FXLight = p21.FXLight

    if not (FXLight and FXLight.Parent) then
        return
    end

    FXLight.Color = p23 or v1
    FXLight.Brightness = p22
    TweenService:Create(FXLight, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play()
end

function t1.Glow(p24, p25, p26, p27) -- line: 453
    -- upvalues: TweenService (copy)
    if not (p24.Model and p24.Model.Parent) then
        return
    end

    if p24.GlowHighlight then
        p24.GlowHighlight:Destroy()
        p24.GlowHighlight = nil
    end

    local Highlight = Instance.new("Highlight")

    Highlight.Name = "BigMouthFlash"
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.FillColor = p25
    Highlight.FillTransparency = p27
    Highlight.OutlineColor = p25
    Highlight.OutlineTransparency = 0
    Highlight.Adornee = p24.Model
    Highlight.Parent = p24.Model
    p24.GlowHighlight = Highlight
    TweenService:Create(Highlight, TweenInfo.new(p26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FillTransparency = 1,
        OutlineTransparency = 1
    }):Play()
    task.delay(p26 + 0.15, function() -- line: 479
        -- upvalues: p24 (copy), Highlight (copy)
        if p24.GlowHighlight == Highlight then
            p24.GlowHighlight = nil
        end

        Highlight:Destroy()
    end)
end

function t1.Clear(p28) -- line: 489
    -- upvalues: Lighting (copy)
    if p28.Prompt then
        p28.Prompt.Clear()
        p28.Prompt = nil
    end

    p28.Stepping = nil

    if p28.StepConn then
        p28.StepConn:Disconnect()
        p28.StepConn = nil
    end

    if p28.PromptConn then
        p28.PromptConn:Disconnect()
        p28.PromptConn = nil
    end

    if p28.FXHost then
        p28.FXHost:Destroy()
        p28.FXHost = nil
        p28.FXLight = nil
    end

    if p28.GlowHighlight then
        p28.GlowHighlight:Destroy()
        p28.GlowHighlight = nil
    end

    p28.CeremonyToken = nil
    p28.HoldToken = nil
    p28.ShineToken = nil
    p28.LuckCountToken = nil
    p28.Ceremonial = nil
    p28.Hold = 0
    p28:RestoreLuckGradient()
    p28.LuckGradient = nil

    local BigMouthCeremonyGrade = Lighting:FindFirstChild("BigMouthCeremonyGrade")

    if BigMouthCeremonyGrade then
        BigMouthCeremonyGrade:Destroy()
    end

    if p28.LuckLabel and p28.LuckStrokeColor then
        local UIStroke = p28.LuckLabel:FindFirstChildOfClass("UIStroke")

        if UIStroke then
            UIStroke.Color = p28.LuckStrokeColor
        end
    end

    p28.LuckStrokeColor = nil
    p28.NoticedAt = nil

    if p28.Model and p28.Model.Parent and p28.BaseScale then
        p28.Model:ScaleTo(p28.BaseScale)
    end

    if p28.Mesh and p28.Mesh.Parent and p28.AuthoredColor then
        p28.Mesh.Color = p28.AuthoredColor
    end

    if p28.Surface and p28.Surface.Parent and p28.AuthoredSurface then
        p28.Surface.Color = p28.AuthoredSurface
    end

    p28.Model = nil
    p28.Mesh = nil
    p28.Surface = nil
    p28.Teeth = nil
    p28.BaseScale = nil
    p28.AuthoredColor = nil
    p28.AuthoredSurface = nil
    p28.Billboard = nil
    p28.LuckLabel = nil
    p28.WeightLabel = nil
    p28.InfoLabel = nil
    p28.CooldownShown = nil
    p28.HeldText = nil
    p28.ShownProgress = nil
    p28.FlightProgress = nil
    p28.CountToken = nil
end

function t1.Bind(p29, p30) -- line: 566
    p29:Clear()

    local v36, v37 = p29:Resolve(p30)

    if not (v36 and v37) then
        return
    end

    p29.Model = v37
    p29.Mesh = v37:FindFirstChild("BigMouthFish")
    p29.Surface = p29.Mesh and p29.Mesh:FindFirstChildOfClass("SurfaceAppearance")
    p29.BaseScale = v37:GetScale()
    p29.AuthoredColor = p29.Mesh and p29.Mesh.Color
    p29.AuthoredSurface = p29.Surface and p29.Surface.Color
    p29.Teeth = {}

    if p29.Mesh then
        for _, descendant in ipairs(p29.Mesh:GetDescendants()) do
            if descendant:IsA("Bone") and string.match(descendant.Name, "^Tooth") then
                table.insert(p29.Teeth, descendant)
            end
        end
    end

    local Attachment = v37:FindFirstChild("Attachment")

    p29.Billboard = Attachment and Attachment:FindFirstChildOfClass("BillboardGui")

    if p29.Billboard then
        p29.LuckLabel = p29.Billboard:FindFirstChild("Luck")
        p29.WeightLabel = p29.Billboard:FindFirstChild("Weight")
        p29.InfoLabel = p29.Billboard:FindFirstChild("InfoText")
        p29:CaptureFade(p29.InfoLabel)
        p29:CaptureFade(p29.WeightLabel)
    end

    if not (p29.LuckLabel and p29.WeightLabel and p29.InfoLabel) then
        warn("big_mouth_billboard_missing: expected Luck / Weight / InfoText under Attachment.Billboard")
    end

    p29.ScaleCurrent = p29.Config.BigMouthConfig.GrowthScale(p29.Config.BigMouthConfig.LuckFor(p29.PlayerData:Get()))
    p29.Punch = 0
    p29:ApplyScale()
    p29.Prompt = p29.Modules.Interaction.Proximity.Create(function() -- line: 613
        -- upvalues: p29 (copy)
        p29:Trigger()
    end, {
        Name = "BigMouthProximity",
        MaxActivationDistance = 10,
        ActionText = "Feed",
        ObjectText = "Big Mouth",
        Parent = v36,
        HighlightParent = v37
    })
    p29.PromptConn = p29.Prompt.Instance.PromptShown:Connect(function() -- line: 628
        -- upvalues: p29 (copy)
        if not p29:IsFull() and p29:HoldingFish() then
            local elapsed = os.clock()

            if not (elapsed - (p29.NoticedAt or (-1e999)) < 8) then
                p29.NoticedAt = elapsed
                p29:Bite(0.03)
                p29:MouthFlash(0.9900000000000001)
                p29.Modules.Sound.Play({
                    Name = "BubblePop",
                    Parent = p29.Model
                })
            end
        end
    end)
    p29:Render()
end

function t1.ApplyScale(p31) -- line: 650
    if not (p31.Model and p31.Model.Parent and p31.BaseScale) then
        return
    end

    p31.Model:ScaleTo(p31.BaseScale * (p31.ScaleCurrent or 1) * (1 + (p31.Punch or 0) + (p31.Hold or 0)))

    local v39 = p31.Prompt and p31.Prompt.Instance

    if v39 and v39.MaxActivationDistance ~= 10 then
        v39.MaxActivationDistance = 10
    end
end

function t1.EnsureStepper(p32) -- line: 668
    -- upvalues: RunService (copy)
    if not p32.StepConn then
        p32.StepConn = RunService.Heartbeat:Connect(function(p33) -- line: 672
            -- upvalues: p32 (copy)
            local ScaleTarget = p32.ScaleTarget or p32.ScaleCurrent or 1
            local v40 = p32.ScaleCurrent or 1
            local v43 = v40 + (ScaleTarget - v40) * math.min(p33 * 2.5, 1)

            if math.abs(ScaleTarget - v43) < 5E-04 then
                v43 = ScaleTarget
            end

            p32.ScaleCurrent = v43

            local v45 = p32.Punch or 0
            local v47 = v45 - v45 * math.min(p33 * 7, 1)

            if math.abs(v47) < 0.001 then
                v47 = 0
            end

            p32.Punch = v47
            p32:ApplyScale()

            if v43 == ScaleTarget and v47 == 0 and (p32.Hold or 0) == 0 then
                p32.StepConn:Disconnect()
                p32.StepConn = nil
            end
        end)
    end
end

function t1.GrowTo(p34, p35, p36) -- line: 701
    local v48 = p34.Config.BigMouthConfig.GrowthScale(p35)
    local ScaleTarget = p34.ScaleTarget

    p34.ScaleTarget = v48

    if p34.ScaleCurrent then
        if p36 and ScaleTarget and ScaleTarget + 1E-04 < v48 then
            p34:Bite(0.06)
        end
    else
        p34.ScaleCurrent = v48
    end

    p34:EnsureStepper()
end

function t1.Squeeze(p37, p38, p39) -- line: 717
    local t3 = {}

    p37.HoldToken = t3
    p37.Hold = p38
    p37:EnsureStepper()
    task.delay(p39, function() -- line: 722
        -- upvalues: p37 (copy), t3 (copy)
        if p37.HoldToken ~= t3 then
            return
        end

        p37.HoldToken = nil
        p37.Hold = 0
        p37:EnsureStepper()
    end)
end

function t1.Bite(p40, p41) -- line: 733
    local v49 = p40.Punch or 0

    if math.abs(p41) > math.abs(v49) then
        p40.Punch = p41
    end

    p40:EnsureStepper()
end

function t1.ApplyTint(p42, p43, p44) -- line: 748
    -- upvalues: TweenService (copy)
    local v50 = p42.Config.BigMouthConfig.TintFor(p43)
    local v51 = TweenInfo.new(p44, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    if p42.Mesh and p42.Mesh.Parent and p42.AuthoredColor then
        local v52 = Color3.new(p42.AuthoredColor.R * v50, p42.AuthoredColor.G * v50, p42.AuthoredColor.B * v50)

        if p44 <= 0 then
            p42.Mesh.Color = v52
        else
            TweenService:Create(p42.Mesh, v51, {
                Color = v52
            }):Play()
        end
    end

    if p42.Surface and p42.Surface.Parent and p42.AuthoredSurface then
        local v53 = Color3.new(p42.AuthoredSurface.R * v50, p42.AuthoredSurface.G * v50, p42.AuthoredSurface.B * v50)

        if p44 <= 0 then
            p42.Surface.Color = v53
        else
            TweenService:Create(p42.Surface, v51, {
                Color = v53
            }):Play()
        end
    end
end

function t1.SetWeightText(p45, p46) -- line: 783
    if p45.WeightLabel then
        p45.WeightLabel.Text = p46
    end
end

function t1.PaintCooldown(p47, p48) -- line: 795
    -- upvalues: formatClock (copy)
    if p47.Ceremonial or p47.HeldText then
        return
    end

    local v54 = p48 > 0
    local v55 = v54 and not p47.CooldownShown
    local v56 = p47.CooldownShown and not v54

    p47.CooldownShown = v54

    if p47.InfoLabel then
        if v54 then
            p47.InfoLabel.Text = "Hungry Again in"
        end

        if v55 then
            p47.InfoLabel.Visible = true
            p47:FadeLabel(p47.InfoLabel, true, 0)
            p47:FadeLabel(p47.InfoLabel, false, 0.34)
        elseif v56 then
            p47:FadeLabel(p47.InfoLabel, true, 0.18)
            task.delay(0.18, function() -- line: 815
                -- upvalues: p47 (copy)
                if p47.InfoLabel and p47:Remaining() <= 0 then
                    p47.InfoLabel.Visible = false
                end
            end)
        end
    end

    if v54 then
        local v57 = string.format("<font color=\"%s\">%s</font>", "#FFC800", formatClock(p48))

        if v55 then
            p47:SwapText(p47.WeightLabel, v57)
        elseif not p47.SwapTokens[p47.WeightLabel] then
            p47:SetWeightText(v57)
        end
    end
end

function t1.HoldWeight(p49, p50, p51) -- line: 841
    p49:CancelSwap(p49.WeightLabel)

    local t4 = {}

    p49.HeldToken = t4
    p49.HeldText = p50
    p49:SetWeightText(p50)
    task.delay(p51, function() -- line: 847
        -- upvalues: p49 (copy), t4 (copy)
        if p49.HeldToken ~= t4 then
            return
        end

        p49.HeldToken = nil
        p49.HeldText = nil
        p49.Ceremonial = nil
        p49:Render()
    end)
end

t1.LabelSizes = setmetatable({}, {
    __mode = "k"
})
t1.LabelFades = setmetatable({}, {
    __mode = "k"
})
t1.SwapTokens = setmetatable({}, {
    __mode = "k"
})

function t1.CaptureFade(p52, p53) -- line: 864
    local LabelFades, t11, v58

    if not p53 or not p53:IsA("TextLabel") or p52.LabelFades[p53] then
        return
    else
        local UIStroke = p53:FindFirstChildOfClass("UIStroke")

        LabelFades = p52.LabelFades
        t11 = {
            Text = p53.TextTransparency
        }
        v58 = if UIStroke then UIStroke.Transparency else 0
    end

    t11.Stroke = v58
    LabelFades[p53] = t11
end

function t1.FadeLabel(p54, p55, p56, p57) -- line: 880
    -- upvalues: TweenService (copy)
    if not (p55 and p55:IsA("TextLabel")) then
        return
    end

    p54:CaptureFade(p55)

    local v60 = p54.LabelFades[p55]
    local v61 = if p56 then 1 else v60.Text
    local v62 = if p56 then 1 else v60.Stroke
    local UIStroke = p55:FindFirstChildOfClass("UIStroke")

    if p57 <= 0 then
        p55.TextTransparency = v61

        if UIStroke then
            UIStroke.Transparency = v62
        end
    else
        local v63 = TweenInfo.new(p57, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

        TweenService:Create(p55, v63, {
            TextTransparency = v61
        }):Play()

        if UIStroke then
            TweenService:Create(UIStroke, v63, {
                Transparency = v62
            }):Play()
        end
    end
end

function t1.SwapText(p58, p59, p60) -- line: 907
    if not (p59 and p59:IsA("TextLabel")) then
        return
    end

    local t12 = {}

    p58.SwapTokens[p59] = t12
    p58:FadeLabel(p59, true, 0.18)
    task.delay(0.18, function() -- line: 914
        -- upvalues: p58 (copy), p59 (copy), p60 (copy), t12 (copy)
        if p58.SwapTokens[p59] ~= t12 or not p59.Parent then
            return
        end

        p58.SwapTokens[p59] = nil
        p59.Text = p60
        p58:FadeLabel(p59, false, 0.34)
    end)
end

function t1.CancelSwap(p61, p62) -- line: 926
    if p62 and p62:IsA("TextLabel") then
        p61.SwapTokens[p62] = nil
        p61:FadeLabel(p62, false, 0)
    end
end

function t1.Pop(p63, p64, p65) -- line: 934
    -- upvalues: TweenService (copy)
    if not (p64 and p64:IsA("TextLabel")) then
        return
    end

    local v64 = p63.LabelSizes[p64]

    if not v64 then
        v64 = p64.Size
        p63.LabelSizes[p64] = v64
    end

    p64.Size = UDim2.new(v64.X.Scale * p65, v64.X.Offset, v64.Y.Scale * p65, v64.Y.Offset)
    TweenService:Create(p64, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = v64
    }):Play()
end

function t1.Render(p66) -- line: 947
    -- upvalues: formatKg (copy)
    local v65 = p66:State()

    if not v65 then
        return
    end

    local BigMouthConfig = p66.Config.BigMouthConfig
    local v66 = BigMouthConfig.LuckFor(p66.PlayerData:Get())
    local v67 = BigMouthConfig.LuckCap <= v66
    local LuckLabel, v68

    if p66.LuckLabel and not p66.LuckCountToken then
        LuckLabel = p66.LuckLabel
        v68 = if v67 then string.format("Luck: %s MAX", BigMouthConfig.Percent(v66)) else string.format("Luck: %s", BigMouthConfig.Percent(v66))
        LuckLabel.Text = v68
    end

    p66:GrowTo(v66)

    local v69 = p66:Remaining()
    local v70 = v69 > 0

    p66:PaintCooldown(v69)

    if p66.Prompt and p66.Prompt.Instance then
        local v71 = if v67 then "Feed (Bonus)" else "Feed"

        if v70 then
            v71 = if p66:CanSkip() then "Skip Timer" else "Full"
        end

        p66.Prompt.Instance.ActionText = v71
    end

    if p66.HeldText or p66.Ceremonial or v70 or p66.CountToken then
        return
    end

    local v72 = v65.Goal or 0
    local v75 = math.min(v65.Progress or 0, if v72 > 0 then v72 else 1e999)
    local v76 = p66.FlightProgress or v75

    p66.ShownProgress = v76

    if v72 <= 0 then
        p66:SetWeightText(string.format("<font color=\"%s\">HUNGRY</font>", "#78EB78"))
    else
        p66:SetWeightText(string.format("Feed: <font color=\"%s\">%s</font>/%s KG", "#FFC800", formatKg(v76), formatKg(v72)))
    end
end

function t1.CountProgress(p67, p68, p69, p70) -- line: 1019
    -- upvalues: RunService (copy), formatKg (copy)
    local t13 = {}

    p67.CountToken = t13
    p67.FlightProgress = nil

    local elapsed = os.clock()

    task.spawn(function() -- line: 1027
        -- upvalues: p67 (copy), p68 (copy), p69 (copy), p70 (copy), t13 (copy), elapsed (copy), RunService (copy), formatKg (copy)
        while p67.CountToken == t13 do
            local v78 = math.clamp((os.clock() - elapsed) / 0.45, 0, 1)
            local v79 = p68 + (p69 - p68) * (1 - (1 - v78) ^ 3)

            p67.ShownProgress = v79
            p67:SetWeightText(string.format("Feed: <font color=\"%s\">%s</font>/%s KG", "#FFC800", formatKg(v79), formatKg(p70)))

            if v78 >= 1 then
                break
            end

            RunService.Heartbeat:Wait()
        end

        if p67.CountToken ~= t13 then
            return
        end

        p67.CountToken = nil
        p67.ShownProgress = p69
        p67:Pop(p67.WeightLabel, 1.18)
    end)
end

function t1.HandPosition(p71) -- line: 1061
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character
    local Tool = Character and Character:FindFirstChildOfClass("Tool")
    local Handle = Tool and Tool:FindFirstChild("Handle")

    if Handle and Handle:IsA("BasePart") then
        return Handle.Position
    end

    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
        return HumanoidRootPart.Position + HumanoidRootPart.CFrame.UpVector * 2 + HumanoidRootPart.CFrame.LookVector * 1.5
    end

    return p71.Model and p71.Model:GetPivot().Position or Vector3.new(0, 0, 0)
end

function t1.TrailColor(p72, p73) -- line: 1078
    if p73.Mutation then
        local v81 = p72.Config.MutationConfig.Get(p73.Mutation)

        if v81 and v81.SurfaceColor then
            return v81.SurfaceColor
        end
    end

    local v82 = p72.Content.Item.Fish:Get(p73.Name, true)

    local function v83() -- line: 1086
        -- upvalues: p72 (copy), v82 (copy)
        return p72.Content.Colors:RarityToColor3(v82 and v82.Rarity or "Common")
    end

    local ok, result = pcall(v83)

    if not ok or typeof(result) ~= "Color3" then
        return (Color3.fromRGB(220, 220, 220))
    end

    return result
end

function t1.AttachTrail(_, p75, p76) -- line: 1092
    local v84 = p75.PrimaryPart or p75:FindFirstChildWhichIsA("BasePart", true)

    if not v84 then
        return
    end

    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, 0.35, 0)
    Attachment.Parent = v84

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, -0.35, 0)
    Attachment2.Parent = v84

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.Lifetime = 0.32
    Trail.MinLength = 0
    Trail.FaceCamera = true
    Trail.LightEmission = 0.55
    Trail.Color = ColorSequence.new(p76)
    Trail.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.25),
        NumberSequenceKeypoint.new(1, 1)
    })
    Trail.WidthScale = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(1, 0.1)
    })
    Trail.Parent = v84
end

function t1.FlyFish(p77, p78, p79) -- line: 1124
    -- upvalues: RunService (copy)
    if not p77:MouthPosition() then
        p79()

        return
    end

    local function v85() -- line: 1130
        -- upvalues: p77 (copy), p78 (copy)
        return p77.Content.Item.Fish:GetInstance({
            Type = "Fish",
            Name = p78.Name,
            Data = {
                Size = p78.Size,
                Mutation = p78.Mutation
            }
        })
    end

    local ok, result = pcall(v85)

    if not ok or not result then
        p79()
    else
        for _, descendant in ipairs(result:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
                descendant.Massless = true
            end
        end

        p77:AttachTrail(result, (p77:TrailColor(p78)))

        local Scale = result:GetScale()
        local v86 = p77:HandPosition()
        local v87 = p77:MouthPosition()
        local v88 = v87
        local v90 = math.max((v87 - v86).Magnitude * 0.35, 4)

        result:PivotTo(CFrame.new(v86))
        result.Parent = workspace
        p77.Modules.Sound.Play({
            Name = "Swoosh",
            Parent = p77.Model
        })
        task.spawn(function() -- line: 1171
            -- upvalues: p77 (copy), p79 (copy), result (copy), Scale (copy), v86 (copy), v88 (ref), v90 (copy), RunService (copy)
            local elapsed = os.clock()
            local v91 = false

            while result.Parent do
                local v93 = math.clamp((os.clock() - elapsed) / 0.6, 0, 1)

                v88 = p77:MouthPosition() or v88

                local v94 = (v86 + v88) / 2 + Vector3.new(0, v90, 0)
                local v95 = v93 * v93
                local v96 = v86:Lerp(v94, v95):Lerp(v94:Lerp(v88, v95), v95)

                result:ScaleTo(Scale * math.max(if v93 > 0.78 then 1 - (v93 - 0.78) / 0.21999999999999997 * 0.75 else 1, 0.05))
                result:PivotTo(CFrame.new(v96) * CFrame.Angles(0, v95 * 3.141592653589793 * 2.4, 0) * CFrame.Angles(math.rad(v95 * -30), 0, (math.rad(v95 * 18))))

                if not v91 and 0.6 - (os.clock() - elapsed) <= 0.13 then
                    v91 = true
                    p77:Bite(-0.045)
                end

                if v93 >= 1 then
                    result:Destroy()
                    p79()

                    return
                end

                RunService.Heartbeat:Wait()
            end
        end)
    end
end

function t1.Chomp(p80, p81, p82) -- line: 1225
    -- upvalues: rampFor (copy)
    p80:Bite(0.075)
    p80:MouthFlash(p81 and 3.08 or 2.2, p82)
    p80:Burst(0.5, rampFor(p82))
    p80.Modules.Sound.Play({
        Name = "Eat",
        Parent = p80.Model
    })
    p80.Modules.Sound.Play({
        Name = "WaterPop",
        Parent = p80.Model
    })
    p80.Modules.Sound.Play({
        Name = "CastImpact",
        Parent = p80.Model
    })
end

function t1.OnSkipped(p83, _) -- line: 1239
    -- upvalues: v1 (copy), v3 (copy)
    p83.OfferedAt = nil

    if p83.Model then
        p83:Bite(0.075)
        p83:MouthFlash(2.2, v1)
        p83:Burst(1.5, v3, true)
        p83:Glow(v1, 0.8, 0.62)
        p83.Modules.Sound.Play({
            Name = "Magic_Logo",
            Parent = p83.Model
        })
        p83.Utils.Messaging.Notification({
            Duration = 5,
            Text = string.format("The Big Mouth is <font color=\"%s\">HUNGRY</font> again!", "#78EB78")
        })
        task.spawn(function() -- line: 1260
            -- upvalues: p83 (copy)
            local v102 = os.clock() + 3

            while p83:IsFull() and os.clock() < v102 do
                task.wait()
            end

            if not p83:IsFull() and p83.Model then
                p83:ApplyTint(0, 0.45)
                p83:Render()
            end
        end)
    end
end

function t1.OnDenied(p85, p86) -- line: 1274
    if p86 == "Fish" then
        p85:Refuse(string.format("Hold a <font color=\"%s\">fish</font> to feed the Big Mouth", "#FFC800"))
    elseif p86 == "Full" then
        p85:Refuse(string.format("Big Mouth is <font color=\"%s\">FULL</font>! Come back later", "#FFC800"))
    elseif p86 == "Range" then
        p85:Refuse("Get closer to the Big Mouth")
    elseif p86 == "Ice" then
        p85:Refuse("Ice fish sell for Ice Shards on the Ice Fishing island")
    end
end

function t1.OnResult(p87, p88) -- line: 1286
    if type(p88) ~= "table" then
        return
    end

    local v103 = p87.ShownProgress or 0

    p87.Pending = true
    p87.FlightProgress = v103

    local v104 = p88.LuckGained or 0

    if p88.Completed and v104 > 0 then
        p87:HoldLuck((p88.Luck or 0) - v104)
    end

    if p88.Completed then
        p87.Ceremonial = true
    end

    local v105 = p87:TrailColor(p88)

    p87:FlyFish(p88, function() -- line: 1319
        -- upvalues: p87 (copy), p88 (copy), v103 (copy), v105 (copy)
        p87.Pending = nil
        p87:Chomp(p88.Completed == true, v105)

        if not p88.Completed then
            p87:CountProgress(v103, p88.Progress or 0, p88.Goal or 1)

            return
        end

        local Filled = p88.Filled or p88.Goal or 1

        p87:CountProgress(v103, Filled, Filled)
        p87:Complete(p88)
    end)
end

function t1.CelebrateMilestone(p89, p90) -- line: 1343
    p89:HoldWeight(string.format("<font color=\"%s\">BIG MOUTH FISH!</font>", "#FFC800"), 6)
    p89:Pop(p89.WeightLabel, 1.6)
    p89.Modules.Sound.Play({
        Name = "CatchSecret",
        Parent = p89.Model
    })
    p89.Utils.Messaging.Notification({
        Duration = 7,
        Sound = "Magic_Explosion",
        Confetti = true,
        Text = string.format("<rainbow>LUCK MAXED!</rainbow> You got <font color=\"%s\">%s</font>", "#FFC800", (tostring(p90)))
    })
end

function t1.HoldLuck(p91, p92) -- line: 1371
    local LuckLabel = p91.LuckLabel

    if LuckLabel then
        p91.LuckCountToken = {}
        LuckLabel.Text = string.format("Luck: %s", p91.Config.BigMouthConfig.Percent(p92))
    end
end

function t1.CountLuck(p93, p94, p95, p96) -- line: 1383
    -- upvalues: RunService (copy)
    local LuckLabel = p93.LuckLabel

    if not LuckLabel then
        return
    end

    local BigMouthConfig = p93.Config.BigMouthConfig
    local t14 = {}

    p93.LuckCountToken = t14

    local elapsed = os.clock()

    task.spawn(function() -- line: 1393
        -- upvalues: p93 (copy), p94 (copy), p95 (copy), p96 (copy), LuckLabel (copy), BigMouthConfig (copy), t14 (copy), elapsed (copy), RunService (copy)
        while p93.LuckCountToken == t14 do
            local v108 = math.clamp((os.clock() - elapsed) / p96, 0, 1)
            local v109 = p94 + (p95 - p94) * (1 - (1 - v108) ^ 3)

            LuckLabel.Text = string.format("Luck: %s", BigMouthConfig.Percent(v109))

            if v108 >= 1 then
                break
            end

            RunService.Heartbeat:Wait()
        end

        if p93.LuckCountToken ~= t14 then
            return
        end

        p93.LuckCountToken = nil
        p93:Pop(LuckLabel, 1.32)
        p93:Render()
    end)
end

function t1.ShineLuck(p97, p98) -- line: 1418
    -- upvalues: RunService (copy), v1 (copy)
    local LuckLabel = p97.LuckLabel
    local UIGradient = LuckLabel and LuckLabel:FindFirstChildOfClass("UIGradient")

    if not UIGradient then
        return
    end

    p97.LuckGradient = p97.LuckGradient or {
        Color = UIGradient.Color,
        Rotation = UIGradient.Rotation,
        Offset = UIGradient.Offset
    }

    local _ = p97.LuckGradient
    local t15 = {}

    p97.ShineToken = t15
    UIGradient.Rotation = 18
    UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, v1),
        ColorSequenceKeypoint.new(0.42, v1),
        ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
        ColorSequenceKeypoint.new(0.58, v1),
        ColorSequenceKeypoint.new(1, v1)
    })
    task.spawn(function() -- line: 1443
        -- upvalues: p97 (copy), p98 (copy), UIGradient (copy), t15 (copy), RunService (copy)
        local elapsed = os.clock()

        while p97.ShineToken == t15 do
            local v111 = math.clamp((os.clock() - elapsed) / p98, 0, 1)

            UIGradient.Offset = Vector2.new(v111 * 2 + -1, 0)

            if v111 >= 1 then
                break
            end

            RunService.Heartbeat:Wait()
        end

        if p97.ShineToken == t15 then
            p97.ShineToken = nil
            p97:RestoreLuckGradient()
        end
    end)
end

function t1.RestoreLuckGradient(p99) -- line: 1460
    local LuckGradient, LuckLabel = p99.LuckGradient, p99.LuckLabel
    local UIGradient = LuckLabel and LuckLabel:FindFirstChildOfClass("UIGradient")

    if not (LuckGradient and UIGradient) then
        return
    end

    UIGradient.Color = LuckGradient.Color
    UIGradient.Rotation = LuckGradient.Rotation
    UIGradient.Offset = LuckGradient.Offset
end

function t1.FlashLuckStroke(p100) -- line: 1472
    -- upvalues: TweenService (copy), v1 (copy)
    local LuckLabel = p100.LuckLabel
    local UIStroke = LuckLabel and LuckLabel:FindFirstChildOfClass("UIStroke")

    if not UIStroke then
        return
    end

    p100.LuckStrokeColor = p100.LuckStrokeColor or UIStroke.Color
    UIStroke.Color = v1
    TweenService:Create(UIStroke, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Color = p100.LuckStrokeColor
    }):Play()
end

function t1.Twinkle(p101, p102) -- line: 1485
    for i = 1, p102 do
        local Play = p101.Modules.Sound.Play
        local t16 = {
            Name = "Twinkle"
        }
        local v112 = p102 - 1

        t16.PlaybackSpeed = (i - 1) / math.max(v112, 1) * 0.85 + 0.85
        t16.Delay = (i - 1) * 0.085
        Play(t16)
    end
end

function t1.Grade(_, p104, p105) -- line: 1499
    -- upvalues: Debris (copy), Lighting (copy), TweenService (copy), v2 (copy)
    local BigMouthCeremonyGrade = Lighting:FindFirstChild("BigMouthCeremonyGrade")

    if BigMouthCeremonyGrade then
        BigMouthCeremonyGrade:Destroy()
    end

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

    ColorCorrectionEffect.Name = "BigMouthCeremonyGrade"
    ColorCorrectionEffect.Brightness = p104 * 0.02
    ColorCorrectionEffect.Contrast = p104 * 0.03
    ColorCorrectionEffect.Saturation = p104 * 0.09
    ColorCorrectionEffect.TintColor = Color3.new(1, 1, 1):Lerp(v2, (math.clamp(p104, 0, 1)))
    ColorCorrectionEffect.Parent = Lighting
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(p105, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0,
        Contrast = 0,
        Saturation = 0,
        TintColor = Color3.new(1, 1, 1)
    }):Play()
    Debris:AddItem(ColorCorrectionEffect, p105 + 0.25)
end

function t1.Ceremony(p106, p107, p108) -- line: 1527
    -- upvalues: v1 (copy), v3 (copy)
    local t17 = {}

    p106.CeremonyToken = t17

    local v114 = math.clamp((p107 - 1) / 1, 0, 1)

    p106:Squeeze((v114 * 0.4 + 0.8) * -0.075, 0.42)
    p106:MouthFlash(0.05)
    task.delay(0.42, function() -- line: 1538
        -- upvalues: p106 (copy), p107 (copy), p108 (copy), t17 (copy), v114 (copy), v1 (copy), v3 (copy)
        if p106.CeremonyToken ~= t17 then
            return
        end

        p106:Bite((v114 * 0.7 + 0.9) * 0.2)
        p106:MouthFlash((v114 * 0.6 + 0.8) * 5.5, v1)
        p106:Burst(p107, v3, true)
        p106:Glow(v1, v114 * 1.05 + 0.85, 0.86 - v114 * 0.26)
        p106:Twinkle((math.floor(v114 * 3 + 3 + 0.5)))

        if p107 >= 2 then
            p106:Grade(1, 1.5)
        end

        if p108 then
            p108()
        end
    end)
end

function t1.Complete(p109, p110) -- line: 1559
    local v117 = p110.Milestone ~= nil or (p110.Reward and p110.Reward.Jackpot) == true
    local v118 = (p110.Reward and p110.Reward.Rare) == true
    local v119 = if v117 then 2 elseif v118 then 1.5 else 1
    local v120 = p110.LuckGained or 0

    if v120 > 0 then
        p109:HoldLuck((p110.Luck or 0) - v120)
    end

    p109:Ceremony(v119, function() -- line: 1577
        -- upvalues: p109 (copy), p110 (copy), v120 (copy)
        p109.CountToken = nil
        p109:FlashLuckStroke()

        if v120 > 0 then
            p109:CountLuck((p110.Luck or 0) - v120, p110.Luck or 0, 0.75)
            p109:ShineLuck(0.7)
        else
            p109:ShineLuck(0.7)
            p109:Pop(p109.LuckLabel, 1.2)
        end

        p109:Announce(p110)
    end)
end

function t1.Announce(p111, p112) -- line: 1597
    local LuckGained = p112.LuckGained

    if LuckGained and LuckGained > 0 then
        local v122 = string.format("+%d%% PERMANENT LUCK", (math.round(LuckGained * 100)))

        p111:HoldWeight(string.format("<font color=\"%s\">%s</font>", "#FFC800", v122), 4)
        p111:Pop(p111.WeightLabel, 1.45)
        p111.Modules.Sound.Play({
            Name = "Power_Upgrade",
            Parent = p111.Model
        })
        p111.Utils.Messaging.Notification({
            Style = "Success",
            Duration = 7,
            Sound = "Magic_Logo",
            Confetti = true,
            Text = string.format("Full! <font color=\"%s\">%s</font>", "#FFC800", v122)
        })

        if p112.Milestone then
            task.delay(3.5, function() -- line: 1616
                -- upvalues: p111 (copy), p112 (copy)
                p111:CelebrateMilestone(p112.Milestone.Label)
            end)
        elseif (p112.Luck or 0) >= p111.Config.BigMouthConfig.LuckCap then
            task.delay(4, function() -- line: 1620
                -- upvalues: p111 (copy)
                p111.Utils.Messaging.Notification({
                    Duration = 7,
                    Sound = "Magic_Explosion",
                    Text = string.format("<rainbow>LUCK MAXED!</rainbow> Every feed now pays a <font color=\"%s\">BONUS REWARD</font>", "#FFC800")
                })
            end)
        end
    elseif p112.Milestone then
        p111:CelebrateMilestone(p112.Milestone.Label)
    elseif p112.Reward then
        if p112.Reward.Jackpot then
            p111:CelebrateMilestone(p112.Reward.Label)
        else
            local v123 = p112.Reward.Rare == true

            p111:HoldWeight(string.format("<font color=\"%s\">BONUS REWARD!</font>", "#FFC800"), 4)
            p111:Pop(p111.WeightLabel, 1.45)
            p111.Modules.Sound.Play({
                Name = v123 and "CatchSecret" or "Magical_Pop",
                Parent = p111.Model
            })
            p111.Utils.Messaging.Notification({
                Style = "Success",
                Duration = 7,
                Text = string.format("Full! You got <font color=\"%s\">%s</font>", "#FFC800", (tostring(p112.Reward.Label))),
                Sound = v123 and "Magic_Explosion" or "Magic_Logo",
                Confetti = v123
            })
        end
    end

    p111:ApplyTint(1, 0.8)
    p111:GrowTo(p112.Luck or 0, true)
    p111:Render()
end

function t1.CanSkip(p113) -- line: 1670
    local SkipProduct = p113.Config.BigMouthConfig.SkipProduct
    local v124 = SkipProduct and p113.Services.Monetization:Get(SkipProduct)

    return v124 ~= nil and v124.Id ~= 0
end

function t1.OfferSkip(p114) -- line: 1676
    if not p114:CanSkip() then
        return false
    end

    if not (os.clock() - (p114.OfferedAt or (-1e999)) < 6) then
        p114.OfferedAt = os.clock()
        p114.Services.Monetization:Prompt({
            Name = p114.Config.BigMouthConfig.SkipProduct
        })
    end

    return true
end

function t1.Trigger(p115) -- line: 1691
    if p115.Pending then
        return
    end

    if p115:IsFull() then
        local v125 = p115:OfferSkip()
        local format = string.format
        local v128 = math.max(math.floor((p115:Remaining())), 0)

        p115:Refuse(format("Big Mouth is <font color=\"%s\">FULL</font>! Hungry in %s.%s", "#FFC800", string.format("%dh %02dm %02ds", v128 // 3600, v128 % 3600 // 60, v128 % 60), v125 and " Skip the wait?" or ""))
    elseif p115:HoldingFish() then
        p115.Events.Client("BigMouth"):Fire(true, "Feed")
    else
        p115:Refuse(string.format("Hold a <font color=\"%s\">fish</font> to feed the Big Mouth", "#FFC800"))
    end
end

function t1.Refresh(p116) -- line: 1724
    if p116.Model then
        local v129 = p116:Remaining()

        p116:ApplyTint(p116.Config.BigMouthConfig.FullnessAt(v129), 1)

        local v130 = v129 > 0

        p116:PaintCooldown(v129)

        if v130 then
            p116.Asked = nil
            p116.WasFull = true
        else
            local v131 = p116:State()

            if v131 and (v131.Goal or 0) <= 0 and not p116.Asked then
                p116.Asked = true
                p116.Events.Client("BigMouth"):Fire(true, "Open")
            end

            if p116.WasFull then
                p116.WasFull = false
                p116:Render()
            end
        end
    end
end

function t1.WatchHunger(p117) -- line: 1759
    -- upvalues: Time (copy)
    local PE13 = p117.Config.PolishConfig.PE13
    local v132 = p117:State()

    if not (PE13.Enabled and v132 and (v132.Feeds or 0) >= 1) then
        return
    end

    local v133 = v132.ReadyAt or 0
    local v134 = Time.Now()

    if p117.HungerFor ~= nil then
        if not (v133 <= 0) and not (v134 < v133) and p117.HungerFor ~= v133 then
            p117.HungerFor = v133
            p117.Utils.Messaging.Notification({
                Text = string.format(PE13.Format, "#78EB78"),
                Duration = PE13.Duration
            })
        end
    elseif v134 < v133 then
        p117.HungerFor = false
    else
        p117.HungerFor = v133
    end
end

function t1.Init(p118) -- line: 1781
    p118.Controllers.Map:OnWorldReady(function(p119) -- line: 1782
        -- upvalues: p118 (copy)
        p118:Bind(p119)
    end)
    p118.PlayerData:OnUpdate("BigMouth", function() -- line: 1788
        -- upvalues: p118 (copy)
        p118.Asked = nil
        p118:Render()
    end)
    task.spawn(function() -- line: 1793
        -- upvalues: p118 (copy)
        while true do
            task.wait(1)

            local function v135() -- line: 1796
                -- upvalues: p118 (copy)
                p118:Refresh()
                p118:WatchHunger()
            end

            local ok, result = pcall(v135)

            if not ok then
                warn(string.format("big_mouth_refresh_failed: %s", (tostring(result))))
            end
        end
    end)
end

return t1
