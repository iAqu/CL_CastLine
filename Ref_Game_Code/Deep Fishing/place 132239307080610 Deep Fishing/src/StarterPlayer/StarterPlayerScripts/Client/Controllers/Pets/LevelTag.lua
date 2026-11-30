-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local FXSprites = require(ReplicatedStorage.Shared.Modules.VFX.FXSprites)
local Sequence = require(ReplicatedStorage.Shared.Modules.VFX.Procedural).Sequence
local v1 = Color3.fromRGB(255, 255, 255)
local v2 = Color3.fromRGB(25, 25, 30)
local v3 = Color3.fromRGB(255, 215, 80)
local v4 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v5 = Color3.fromRGB(140, 235, 255)
local v6 = Color3.fromRGB(120, 235, 120)
local v7 = Color3.fromRGB(120, 235, 120)
local t1 = {}

local function textLabel(p1, p2, p3, p4, p5) -- line: 70
    -- upvalues: v1 (copy), v2 (copy)
    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = p1
    TextLabel.BackgroundTransparency = 1
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.fromScale(p3.X, p3.Y)
    TextLabel.Size = UDim2.fromScale(p4.X, p4.Y)
    TextLabel.Font = Enum.Font.FredokaOne
    TextLabel.TextScaled = true
    TextLabel.Text = p2
    TextLabel.TextColor3 = v1
    TextLabel.Parent = p5

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = v2
    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.Thickness = 0.08
    UIStroke.Parent = TextLabel

    return TextLabel
end

local function billboard(p6, p7, p8, p9, p10, p11) -- line: 90
    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = p6
    BillboardGui.Adornee = p7
    BillboardGui.Size = UDim2.fromScale(p8, p9)
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, p10, 0)
    BillboardGui.MaxDistance = 60
    BillboardGui.LightInfluence = 0
    BillboardGui.ResetOnSpawn = false
    BillboardGui.Parent = p11

    return BillboardGui
end

local function floatAway(p12, p13, p14, p15) -- line: 104
    -- upvalues: TweenService (copy), Debris (copy)
    TweenService:Create(p12, TweenInfo.new(p15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        StudsOffsetWorldSpace = p12.StudsOffsetWorldSpace + Vector3.new(0, p14, 0)
    }):Play()

    local v9 = TweenInfo.new(p15 / 2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, p15 / 2)

    TweenService:Create(p13, v9, {
        TextTransparency = 1
    }):Play()

    local UIStroke = p13:FindFirstChildOfClass("UIStroke")

    if UIStroke then
        TweenService:Create(UIStroke, v9, {
            Transparency = 1
        }):Play()
    end

    Debris:AddItem(p12, p15 + 0.1)
end

function t1.Attach(p16, p17, p18, p19) -- line: 119
    -- upvalues: v2 (copy), v7 (copy), textLabel (copy)
    local v10 = p17.PrimaryPart or p17:FindFirstChildWhichIsA("BasePart", true)

    if not v10 or type(p18) ~= "table" then
        return nil
    end

    local BoundingBox, BoundingBox2 = p17:GetBoundingBox()
    local v11 = BoundingBox.Position.Y + BoundingBox2.Y / 2 - v10.Position.Y
    local v12 = v11 + 0.7
    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "PetLevel"
    BillboardGui.Adornee = v10
    BillboardGui.Size = UDim2.fromScale(3.2, 1.1)
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, v12, 0)
    BillboardGui.MaxDistance = 60
    BillboardGui.LightInfluence = 0
    BillboardGui.ResetOnSpawn = false
    BillboardGui.Parent = p17

    local v13 = textLabel("Level", "", Vector2.new(0.5, 0.31), Vector2.new(1, 0.62), BillboardGui)

    v13.RichText = true
    v13:FindFirstChildOfClass("UIStroke").Thickness = 0.11

    local Frame = Instance.new("Frame")

    Frame.Name = "Bar"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.88)
    Frame.Size = UDim2.fromScale(0.86, 0.24)
    Frame.BackgroundColor3 = v2
    Frame.BackgroundTransparency = 0.2
    Frame.BorderSizePixel = 0
    Frame.Parent = BillboardGui

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(0.5, 0)
    UICorner.Parent = Frame

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = v2
    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.Thickness = 0.16
    UIStroke.Parent = Frame

    local Frame2 = Instance.new("Frame")

    Frame2.Name = "Fill"
    Frame2.AnchorPoint = Vector2.new(0, 0.5)
    Frame2.Position = UDim2.fromScale(0, 0.5)
    Frame2.Size = UDim2.fromScale(0, 1)
    Frame2.BorderSizePixel = 0
    Frame2.Parent = Frame

    local UICorner2 = Instance.new("UICorner")

    UICorner2.CornerRadius = UDim.new(0.5, 0)
    UICorner2.Parent = Frame2

    local v14 = p16.Content.Item.Pet.Items[p18.Name]
    local t2 = {
        Level = nil,
        Progress = nil,
        ShownMax = nil,
        Income = nil,
        Lift = 0,
        Gui = BillboardGui,
        Text = v13,
        Fill = Frame2,
        Part = v10,
        Top = v11,
        Rarity = v14 and v14.Rarity or "Common",
        MaxLevel = p16.Config.PetConfig.MaxLevel(v14, p18.Shiny == true, p18.Stars or 0),
        Stars = p18.Stars or 0
    }

    if p19 and p19 > 0 then
        local v15 = v11 + 0.7 + 0.95
        local BillboardGui = Instance.new("BillboardGui")

        BillboardGui.Name = "PetPondIncome"
        BillboardGui.Adornee = v10
        BillboardGui.Size = UDim2.fromScale(3.4, 0.75)
        BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, v15, 0)
        BillboardGui.MaxDistance = 60
        BillboardGui.LightInfluence = 0
        BillboardGui.ResetOnSpawn = false
        BillboardGui.Parent = p17
        t2.Income = BillboardGui
        textLabel("Income", string.format("+%s Pond Cash", p16.Modules.Pond.Sim.FormatPercent(p19)), Vector2.new(0.5, 0.5), Vector2.one, t2.Income).TextColor3 = v7
        t2.Lift = 1.325
    end

    p16:SetLevel(t2, p18.Level, p18.Progress)

    return t2
end

function t1.SetLevel(p20, p21, p22, p23) -- line: 187
    -- upvalues: TweenService (copy), v1 (copy), v3 (copy), v4 (copy)
    local v18 = math.max(1, (math.floor(tonumber(p22) or 1)))
    local v20 = math.clamp(tonumber(p23) or 0, 0, 1)

    if p21.Level == v18 and p21.Progress == v20 then
        return
    end

    local v21 = p21.MaxLevel <= v18
    local v22 = if p21.Stars > 0 then p20.Utils.Stars.Rich(p21.Stars) .. " " else ""

    p21.Text.Text = v22 .. (if v21 then string.format("Lv %d MAX", v18) else string.format("Lv %d", v18))

    if v21 ~= p21.ShownMax then
        p21.ShownMax = v21

        if v21 then
            p20.Utils.Text.Visuals.Clear(p21.Fill)
            p21.Fill.BackgroundColor3 = v3
            p21.Text.TextColor3 = v3
        else
            p20.Utils.Text.Visuals.PaintRarity(p21.Fill, p21.Rarity)
            p21.Text.TextColor3 = v1
        end
    end

    if p21.Level and p21.Level < v18 and not v21 then
        p21.Fill.Size = UDim2.fromScale(0, 1)
    end

    local v23 = if v21 then 1 else v20

    if p21.Level ~= nil then
        TweenService:Create(p21.Fill, v4, {
            Size = UDim2.fromScale(v23, 1)
        }):Play()
    else
        p21.Fill.Size = UDim2.fromScale(v23, 1)
    end

    p21.Level = v18
    p21.Progress = v20
end

function t1.Gain(_, p25, p26) -- line: 220
    -- upvalues: v5 (copy), textLabel (copy), floatAway (copy)
    if not p25.Gui.Parent or not p25.Gui.Enabled or (tonumber(p26) or 0) <= 0 then
        return
    end

    local Part = p25.Part
    local v24 = p25.Top + 0.7 + p25.Lift + 0.8
    local GuiParent = p25.Gui.Parent
    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "PetXPGain"
    BillboardGui.Adornee = Part
    BillboardGui.Size = UDim2.fromScale(2.8, 0.8)
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, v24, 0)
    BillboardGui.MaxDistance = 60
    BillboardGui.LightInfluence = 0
    BillboardGui.ResetOnSpawn = false
    BillboardGui.Parent = GuiParent

    local v25 = textLabel("Gain", string.format("+%d XP", (math.floor(p26))), Vector2.new(0.5, 0.5), Vector2.one, BillboardGui)

    v25.TextColor3 = v5
    floatAway(BillboardGui, v25, 1.6, 1.3)
end

local function emitter(p27, p28) -- line: 230
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.SpreadAngle = Vector2.new(0, 0)

    for v26, v27 in pairs(p28) do
        ParticleEmitter[v26] = v27
    end

    ParticleEmitter.Parent = p27

    return ParticleEmitter
end

function t1.LevelBurst(_, p30, p31) -- line: 243
    -- upvalues: Debris (copy), FXSprites (copy), Sequence (copy), v3 (copy), v6 (copy), emitter (copy)
    local GuiParent = p30.Gui.Parent
    local Part = p30.Part

    if GuiParent and GuiParent:IsA("Model") and Part.Parent then
        local BoundingBox, BoundingBox2 = GuiParent:GetBoundingBox()
        local v29 = math.clamp(math.max(BoundingBox2.X, BoundingBox2.Z) * 0.55, 0.6, 4)
        local v30 = math.clamp(BoundingBox2.Y, 0.8, 8)
        local v31 = if p31 then v3 else v6
        local v32 = Color3.new(1, 1, 1):Lerp(v31, 0.45)
        local v33 = (v30 + 0.6) / 0.55
        local Attachment = Instance.new("Attachment")

        Attachment.Name = "PetLevelBurst"
        Attachment.Parent = Part
        Attachment.WorldCFrame = CFrame.new(BoundingBox.Position.X, BoundingBox.Position.Y - BoundingBox2.Y / 2 + 0.1, BoundingBox.Position.Z)

        local v34 = emitter(Attachment, {
            LockedToPart = true,
            Texture = FXSprites.Ripple,
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            EmissionDirection = Enum.NormalId.Top,
            Color = ColorSequence.new(v32, v31),
            Speed = NumberRange.new(v33),
            Lifetime = NumberRange.new(0.55),
            Rotation = NumberRange.new(0, 360),
            Size = Sequence({
                {
                    0,
                    v29 * 1.9
                },
                {
                    0.6,
                    v29 * 2.3
                },
                {
                    1,
                    v29 * 1.3
                }
            }),
            Transparency = Sequence({
                { 0, 0.7 },
                { 0.15, 0.15 },
                { 0.8, 0.3 },
                { 1, 1 }
            })
        })

        v34:Emit(1)

        if p31 then
            task.delay(0.14, function() -- line: 275
                -- upvalues: v34 (copy)
                if v34.Parent then
                    v34:Emit(1)
                end
            end)
        end

        emitter(Attachment, {
            Texture = FXSprites.Spark,
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(35, 35),
            Color = ColorSequence.new(v32),
            Speed = NumberRange.new(v33 * 0.4, v33 * 0.9),
            Lifetime = NumberRange.new(0.5, 0.8),
            Rotation = NumberRange.new(0, 90),
            Size = Sequence({
                { 0, 0 },
                {
                    0.3,
                    v29 * 0.22
                },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0.1 },
                { 0.7, 0.3 },
                { 1, 1 }
            })
        }):Emit(p31 and 18 or 10)

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Name = "PetLevelTop"
        Attachment2.Parent = Part
        Attachment2.WorldCFrame = Attachment.WorldCFrame + Vector3.new(0, v30 + 0.6, 0)

        local v36 = emitter(Attachment2, {
            LockedToPart = true,
            Texture = FXSprites.SoftBall,
            Color = ColorSequence.new(v32),
            Lifetime = NumberRange.new(0.25),
            Size = Sequence({
                {
                    0,
                    v29 * 0.6
                },
                {
                    1,
                    v29 * 1.8
                }
            }),
            Transparency = Sequence({
                { 0, 0.35 },
                { 1, 1 }
            })
        })
        local v37 = emitter(Attachment2, {
            Drag = 4,
            Texture = FXSprites.Spark,
            Color = ColorSequence.new(v32, v31),
            SpreadAngle = Vector2.new(180, 180),
            Speed = NumberRange.new(3, 6),
            Lifetime = NumberRange.new(0.4, 0.65),
            Rotation = NumberRange.new(0, 90),
            Size = Sequence({
                {
                    0,
                    v29 * 0.35
                },
                { 1, 0 }
            }),
            Transparency = Sequence({
                { 0, 0 },
                { 1, 0.6 }
            })
        })

        task.delay(0.49500000000000005, function() -- line: 318
            -- upvalues: p31 (copy), Attachment2 (copy), v36 (copy), v37 (copy)
            if Attachment2.Parent then
                v36:Emit(1)
                v37:Emit(p31 and 12 or 7)
            end
        end)
        Debris:AddItem(Attachment, 2)
        Debris:AddItem(Attachment2, 2)
    end
end

function t1.LevelUp(p32, p33, p34) -- line: 329
    -- upvalues: TweenService (copy), v3 (copy), v6 (copy), textLabel (copy), floatAway (copy)
    if not (p33.Gui.Parent and p33.Gui.Enabled) then
        return
    end

    p32:LevelBurst(p33, p34 == true)

    local Part = p33.Part
    local v39 = p33.Top + 0.7 + p33.Lift + 1.6
    local GuiParent = p33.Gui.Parent
    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "PetLevelUp"
    BillboardGui.Adornee = Part
    BillboardGui.Size = UDim2.fromScale(4.4, 1.2)
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, v39, 0)
    BillboardGui.MaxDistance = 60
    BillboardGui.LightInfluence = 0
    BillboardGui.ResetOnSpawn = false
    BillboardGui.Parent = GuiParent

    local v41 = textLabel("LevelUp", if p34 then "MAX LEVEL!" else "Level Up!", Vector2.new(0.5, 0.5), Vector2.one, BillboardGui)

    if p34 then
        v41.TextColor3 = v3
    else
        v41.TextColor3 = v6
    end

    local UIScale = Instance.new("UIScale")

    UIScale.Scale = 0
    UIScale.Parent = v41
    TweenService:Create(UIScale, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play()
    floatAway(BillboardGui, v41, 1.8, 1.8)
    p32.Modules.Sound.Play({
        Name = p34 and "PetLevelMax" or "PetLevelUp",
        Parent = p33.Part
    })
end

return t1
