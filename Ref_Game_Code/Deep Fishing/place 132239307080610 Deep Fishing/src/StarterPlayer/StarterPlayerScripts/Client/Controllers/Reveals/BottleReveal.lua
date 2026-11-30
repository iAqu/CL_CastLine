-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local SoundService = game:GetService("SoundService")
local UserInputService = game:GetService("UserInputService")
local StrokeSize = require(ReplicatedStorage.Shared.Utils.Text.StrokeSize)
local LocalPlayer = Players.LocalPlayer
local t1 = {
    Color3.fromRGB(90, 200, 255),
    Color3.fromRGB(80, 255, 170),
    Color3.fromRGB(190, 90, 255),
    Color3.fromRGB(255, 70, 90),
    Color3.fromRGB(255, 205, 60)
}
local v1 = Color3.fromRGB(240, 250, 255)

Color3.fromRGB(60, 170, 255)

local v2 = Color3.fromRGB(255, 205, 60)
local t2 = {}

local function numberSeq(...) -- line: 70
    local t3 = { ... }
    local t4 = {}

    for i = 1, #t3, 2 do
        table.insert(t4, NumberSequenceKeypoint.new(t3[i], t3[i + 1]))
    end

    return NumberSequence.new(t4)
end

local function anchorAll(p1) -- line: 79
    for _, descendant in ipairs(p1:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanTouch = false
            descendant.CanQuery = false
            descendant.CastShadow = false
        elseif descendant:IsA("JointInstance")
            or descendant:IsA("WeldConstraint")
            or descendant:IsA("Constraint")
            or descendant:IsA("ProximityPrompt")
            or descendant:IsA("LuaSourceContainer")
            or descendant:IsA("BillboardGui") then
            descendant:Destroy()
        elseif descendant:IsA("Seat") or descendant:IsA("VehicleSeat") then
            descendant.Disabled = true
        end
    end
end

local function host(p2, p3) -- line: 95
    local Part = Instance.new("Part")

    Part.Name = "FxHost"
    Part.Size = Vector3.new(1, 1, 1)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.CFrame = p3
    Part.Parent = p2

    return Part
end

function t2.Clock(p4) -- line: 113
    return os.clock() / p4.TimeScale
end

function t2.Tween(p5, p6, p7, p8, p9, p10) -- line: 117
    -- upvalues: TweenService (copy)
    local tween = TweenService:Create(p6, TweenInfo.new(p7 * p5.TimeScale, p9 or Enum.EasingStyle.Quad, p10 or Enum.EasingDirection.Out), p8)

    tween:Play()

    return tween
end

function t2.Animate(p11, p12, p13) -- line: 124
    -- upvalues: RunService (copy)
    local v5 = p11:Clock()

    while true do
        local v7 = math.clamp((p11:Clock() - v5) / p12, 0, 1)

        p13(v7)

        if v7 >= 1 then
            break
        end

        RunService.RenderStepped:Wait()
    end
end

function t2.Emitter(p14, p15, p16) -- line: 140
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 0.6

    for v8, v9 in pairs(p16) do
        ParticleEmitter[v8] = v9
    end

    if p16.Rate then
        ParticleEmitter.Rate = p16.Rate * p14.FxScale
    end

    ParticleEmitter.Parent = p15

    return ParticleEmitter
end

function t2.Burst(p17, p18, p19) -- line: 154
    p18:Emit((math.max(1, (math.floor(p19 * p17.FxScale + 0.5)))))
end

function t2.SoundAt(p20, p21, p22, p23, p24) -- line: 159
    -- upvalues: Debris (copy)
    local v12 = p20.SoundIndex[p21]

    if not v12 then
        return
    end

    local clone = v12:Clone()

    clone.Volume = (p23 or 1) * v12.Volume
    clone.PlaybackSpeed = (p24 or v12.PlaybackSpeed) / p20.TimeScale
    clone.RollOffMode = Enum.RollOffMode.InverseTapered
    clone.RollOffMinDistance = 40
    clone.RollOffMaxDistance = 120
    clone.Parent = p22
    clone:Play()
    Debris:AddItem(clone, clone.TimeLength / math.max(clone.PlaybackSpeed, 0.05) + 1)
end

function t2.NewStage(_, p26) -- line: 176
    local Model = Instance.new("Model")

    Model.Name = "BottleReveal"
    Model:SetAttribute("_BottleRevealClone", true)
    Model.Parent = workspace

    local v13 = CFrame.new(p26)
    local Part = Instance.new("Part")

    Part.Name = "FxHost"
    Part.Size = Vector3.new(1, 1, 1)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.CFrame = v13
    Part.Parent = Model
    Model.PrimaryPart = Part

    return Model
end

function t2.BuildBottle(p27, p28, p29) -- line: 185
    -- upvalues: anchorAll (copy)
    local function v14() -- line: 186
        -- upvalues: p27 (copy), p28 (copy)
        return p27.Content.Item.Chest:GetInstance(p28)
    end

    local ok, result = pcall(v14)

    if ok and result then
        anchorAll(result)

        local v15 = result.PrimaryPart and result.PrimaryPart:FindFirstChild("Reveal")

        if v15 then
            v15:Destroy()
        end

        result.Parent = p29

        return result
    end

    warn(string.format("bottle_reveal_no_model: %s", (tostring(p28))))

    return nil
end

function t2.BuildBoat(p30, p31, p32) -- line: 202
    -- upvalues: anchorAll (copy)
    local function v16() -- line: 203
        -- upvalues: p30 (copy), p31 (copy)
        return p30.Content.Item.Boat:GetInstance(p31)
    end

    local ok, result = pcall(v16)

    if ok and result then
        anchorAll(result)

        local _, BoundingBox = result:GetBoundingBox()
        local v17 = math.max(BoundingBox.X, BoundingBox.Z)

        if v17 > 34 then
            result:ScaleTo(result:GetScale() * 34 / v17)
        end

        result.Parent = p32

        return result
    end

    warn(string.format("bottle_reveal_no_boat: %s", (tostring(p31))))

    return nil
end

function t2.LandingSpot(p33, p34, p35, p36) -- line: 222
    local LookVector = p35.CFrame.LookVector
    local v18 = Vector3.new(LookVector.X, 0, LookVector.Z)
    local v19 = if v18.Magnitude > 0.001 then v18.Unit else Vector3.new(0, 0, 1)
    local v20 = p35.Position + v19 * p36
    local v21 = RaycastParams.new()

    v21.FilterType = Enum.RaycastFilterType.Exclude
    v21.FilterDescendantsInstances = {
        p34,
        workspace:FindFirstChild("Water")
    }
    v21.RespectCanCollide = true

    local v22 = workspace:Raycast(p35.Position + Vector3.new(0, 2, 0), Vector3.new(0, -60, 0), v21)
    local v23 = if v22 then v22.Position.Y else p35.Position.Y - 3
    local v24 = p33.Modules.World.Sea.SurfaceAt(v20)

    if v24 then
        local v25 = workspace:Raycast(v20 + Vector3.new(0, 30, 0), Vector3.new(0, -90, 0), v21)

        if not v25 or v25.Position.Y <= v24 + 0.5 then
            return Vector3.new(v20.X, v24, v20.Z), true
        end
    end

    local v26 = workspace:Raycast(v20 + Vector3.new(0, 30, 0), Vector3.new(0, -90, 0), v21)
    local v27 = if v26 then v26.Position.Y else v23

    if not (v23 + 6 < v27) then
        v23 = v27
    end

    return Vector3.new(v20.X, v23, v20.Z), false
end

function t2.StartShake(p37, p38) -- line: 253
    -- upvalues: RunService (copy)
    local Humanoid = p38 and p38:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return
    end

    p37.Shake = 0
    p37.ShakeHumanoid = Humanoid

    local CameraOffset = Humanoid.CameraOffset

    p37.ShakeBase = CameraOffset
    RunService:BindToRenderStep("BottleRevealShake", Enum.RenderPriority.Camera.Value - 1, function() -- line: 262
        -- upvalues: p37 (copy), Humanoid (copy), CameraOffset (copy)
        if Humanoid.Parent then
            local Shake = p37.Shake

            if not (Shake > 0) then
                Humanoid.CameraOffset = CameraOffset

                return
            end

            Humanoid.CameraOffset = CameraOffset + Vector3.new((math.random() - 0.5) * Shake, (math.random() - 0.5) * Shake, 0)
            p37.Shake = math.max(0, Shake - 0.04)
        end
    end)
end

function t2.StopShake(p39) -- line: 276
    -- upvalues: RunService (copy)
    RunService:UnbindFromRenderStep("BottleRevealShake")

    local ShakeHumanoid = p39.ShakeHumanoid

    if ShakeHumanoid and ShakeHumanoid.Parent and p39.ShakeBase then
        ShakeHumanoid.CameraOffset = p39.ShakeBase
    end

    p39.ShakeHumanoid = nil
    p39.ShakeBase = nil
    p39.Shake = 0
end

function t2.Puff(p40, p41, p42, p43, p44) -- line: 288
    -- upvalues: Debris (copy), v1 (copy), numberSeq (copy)
    local Part = Instance.new("Part")

    Part.Name = "FxHost"
    Part.Size = Vector3.new(1, 1, 1)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.CFrame = p42
    Part.Parent = p41
    p40:Burst(p40:Emitter(Part, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0,
        Color = ColorSequence.new(v1),
        Size = numberSeq(0, p44 * 0.6, 1, p44 * 2.2),
        Transparency = numberSeq(0, 0.35, 1, 1),
        Lifetime = NumberRange.new(0.4, 0.7),
        Speed = NumberRange.new(1, 3),
        SpreadAngle = Vector2.new(180, 180)
    }), p44 * 8)
    p40:Burst(p40:Emitter(Part, {
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        Drag = 3,
        Color = ColorSequence.new(p43, Color3.new(1, 1, 1)),
        Size = numberSeq(0, p44 * 0.5, 1, 0),
        Lifetime = NumberRange.new(0.4, 0.7),
        Speed = NumberRange.new(p44 * 4, p44 * 8),
        SpreadAngle = Vector2.new(180, 180)
    }), p44 * 12)
    Debris:AddItem(Part, 1.5 * p40.TimeScale)
end

function t2.NameLabel(p45, p46, p47, p48, p49, p50, p51) -- line: 307
    -- upvalues: StrokeSize (copy), v2 (copy)
    local v32 = CFrame.new(p49)
    local Part = Instance.new("Part")

    Part.Name = "FxHost"
    Part.Size = Vector3.new(1, 1, 1)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.CFrame = v32
    Part.Parent = p46

    local v34 = math.max(8, p50 * 0.55)
    local v35 = v34 * 0.2
    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "BoatName"
    BillboardGui.Size = UDim2.fromScale(v34, v35 * (p51 and 1.45 or 1))
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    BillboardGui.Adornee = Part
    BillboardGui.Parent = Part

    local function v36() -- line: 318
        -- upvalues: p45 (copy), p48 (copy)
        return p45.Content.Colors:RarityToColor3(p48)
    end

    local ok, result = pcall(v36)

    local function line(p52, p53, p54, p55) -- line: 321
        -- upvalues: p45 (copy), BillboardGui (copy), StrokeSize (copy)
        local TextLabel = Instance.new("TextLabel")

        TextLabel.BackgroundTransparency = 1
        TextLabel.Position = UDim2.fromScale(0, p53)
        TextLabel.Size = UDim2.fromScale(1, p54)
        TextLabel.Font = Enum.Font.FredokaOne
        TextLabel.TextScaled = true
        TextLabel.TextColor3 = p55
        TextLabel.Text = p52
        TextLabel.TextTransparency = 1

        local UIStroke = Instance.new("UIStroke")

        StrokeSize.Apply(UIStroke, 2)
        UIStroke.Color = Color3.new(0, 0, 0)
        UIStroke.Transparency = 1
        UIStroke.Parent = TextLabel
        TextLabel.Parent = BillboardGui
        p45:Tween(TextLabel, 0.35, {
            TextTransparency = 0
        })
        p45:Tween(UIStroke, 0.35, {
            Transparency = 0
        })
    end

    local Size = BillboardGui.Size

    BillboardGui.Size = UDim2.fromScale(Size.X.Scale * 0.4, Size.Y.Scale * 0.4)
    p45:Tween(BillboardGui, 0.45, {
        Size = Size
    }, Enum.EasingStyle.Back)

    local v37 = if p51 then 0.69 else 1

    if not ok or typeof(result) ~= "Color3" then
        result = v2
    end

    line(p47, 0, v37, result)

    if p51 then
        line(p51, v37, 1 - v37, Color3.new(1, 1, 1))
    end

    return BillboardGui
end

function t2.HideName(p56, p57) -- line: 353
    if not (p57 and p57.Parent) then
        return
    end

    local Size = p57.Size

    p56:Tween(p57, 0.45, {
        StudsOffsetWorldSpace = Vector3.new(0, 3, 0),
        Size = UDim2.fromScale(Size.X.Scale * 0.6, Size.Y.Scale * 0.6)
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

    for _, descendant in ipairs(p57:GetDescendants()) do
        if descendant:IsA("TextLabel") then
            p56:Tween(descendant, 0.4, {
                TextTransparency = 1
            })
        elseif descendant:IsA("UIStroke") then
            p56:Tween(descendant, 0.4, {
                Transparency = 1
            })
        end
    end
end

function t2.Throw(p58, p59, p60, p61, p62, p63) -- line: 372
    -- upvalues: v1 (copy), numberSeq (copy)
    local Magnitude = (p62 - p61).Magnitude
    local v40 = (p61 + p62) / 2 + Vector3.new(0, 9 + Magnitude * 0.15, 0)
    local PrimaryPart = p60.PrimaryPart
    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, 0.5, 0)
    Attachment.Parent = PrimaryPart

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, -0.5, 0)
    Attachment2.Parent = PrimaryPart

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.Lifetime = 0.25 * p58.TimeScale
    Trail.FaceCamera = true
    Trail.Color = ColorSequence.new(v1)
    Trail.Transparency = numberSeq(0, 0.5, 1, 1)
    Trail.WidthScale = numberSeq(0, 1, 1, 0)
    Trail.Parent = PrimaryPart
    p58:Animate(math.clamp(Magnitude / 10, 1, 1.8) * 0.75, function(p64) -- line: 392
        -- upvalues: p60 (copy), p61 (copy), p62 (copy), v40 (copy)
        local v42 = 1 - p64

        p60:PivotTo(CFrame.new(p61 * v42 * v42 + v40 * 2 * v42 * p64 + p62 * p64 * p64) * CFrame.Angles(p64 * 3.141592653589793 * 6, 0, p64 * 3.141592653589793 * 1.5))
    end)
    Trail.Enabled = false

    local v44 = p62 + Vector3.new(0, if p63 then 0.6 else 2.1, 0)

    p60:PivotTo(CFrame.new(v44) * CFrame.Angles(0, 0, -0.3490658503988659))
    p58:SoundAt(p63 and "TravelSplash" or "WaterDrop", p59.PrimaryPart, 0.8)

    return v44
end

function t2.Wisps(p65, p66, p67, p68) -- line: 406
    -- upvalues: Debris (copy), numberSeq (copy)
    local t5 = {}

    for i = 1, p68 do
        local v45 = CFrame.new()
        local Part = Instance.new("Part")

        Part.Name = "FxHost"
        Part.Size = Vector3.new(1, 1, 1)
        Part.Transparency = 1
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanTouch = false
        Part.CanQuery = false
        Part.CFrame = v45
        Part.Parent = p66
        Part.Name = "Wisp"

        local Attachment = Instance.new("Attachment")

        Attachment.Position = Vector3.new(0, 0.18, 0)
        Attachment.Parent = Part

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Position = Vector3.new(0, -0.18, 0)
        Attachment2.Parent = Part

        local Trail = Instance.new("Trail")

        Trail.Attachment0 = Attachment
        Trail.Attachment1 = Attachment2
        Trail.Lifetime = 0.35 * p65.TimeScale
        Trail.FaceCamera = true
        Trail.LightEmission = 1
        Trail.Color = ColorSequence.new(Color3.new(1, 1, 1), p67)
        Trail.Transparency = numberSeq(0, 0.1, 1, 1)
        Trail.WidthScale = numberSeq(0, 1, 1, 0)
        Trail.Parent = Part
        p65:Emitter(Part, {
            Texture = "rbxasset://textures/particles/sparkles_main.dds",
            Rate = 18,
            LightEmission = 1,
            Color = ColorSequence.new(Color3.new(1, 1, 1), p67),
            Size = numberSeq(0, 0.35, 1, 0),
            Lifetime = NumberRange.new(0.25, 0.45),
            Speed = NumberRange.new(0.2, 0.8),
            SpreadAngle = Vector2.new(180, 180)
        }).Enabled = true
        table.insert(t5, {
            Part = Part,
            Phase = (i - 1) / p68 * 3.141592653589793 * 2,
            Tilt = i % 2 == 0 and 0.45 or -0.35
        })
    end

    return {
        update = function(p69, p70, p71, p72) -- update | line: 435
            -- upvalues: t5 (copy)
            for _, v46 in ipairs(t5) do
                local v47 = p72 + v46.Phase
                local v49 = math.sin(v47 * 2 + v46.Phase) * p71 * 0.5 + math.cos(v47) * v46.Tilt * p70 * 0.4

                v46.Part.CFrame = CFrame.new(p69 + Vector3.new(math.cos(v47) * p70, v49, math.sin(v47) * p70))
            end
        end,
        fling = function(p73, p74) -- fling | line: 442
            -- upvalues: p65 (copy), t5 (copy), Debris (copy)
            for _, v52 in ipairs(t5) do
                local PartPosition = v52.Part.Position
                local v55 = Vector3.new(PartPosition.X - p73.X, 0.6, PartPosition.Z - p73.Z)
                local v56 = if v55.Magnitude > 0.001 then v55.Unit else Vector3.new(0, 1, 0)

                p65:Tween(v52.Part, 0.45, {
                    CFrame = CFrame.new(PartPosition + v56 * p74)
                })

                local ParticleEmitter = v52.Part:FindFirstChildOfClass("ParticleEmitter")

                if ParticleEmitter then
                    ParticleEmitter.Enabled = false
                end

                Debris:AddItem(v52.Part, 0.9 * p65.TimeScale)
            end
        end,
        destroy = function() -- destroy | line: 455
            -- upvalues: t5 (copy)
            for _, v57 in ipairs(t5) do
                v57.Part:Destroy()
            end
        end
    }
end

function t2.Shockwave(p75, p76, p77, p78, p79, p80) -- line: 464
    -- upvalues: Debris (copy)
    local Part = Instance.new("Part")

    Part.Name = "Shockwave"
    Part.Shape = Enum.PartType.Cylinder
    Part.Material = Enum.Material.Neon
    Part.Color = p78
    Part.Transparency = 0.35
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.CastShadow = false
    Part.Size = Vector3.new(0.08, 0.5, 0.5)
    Part.CFrame = CFrame.new(p77) * CFrame.Angles(0, 0, 1.5707963267948966)
    Part.Parent = p76
    p75:Tween(Part, p80, {
        Transparency = 1,
        Size = Vector3.new(0.02, p79, p79)
    }, Enum.EasingStyle.Quint)
    Debris:AddItem(Part, (p80 + 0.1) * p75.TimeScale)
end

local function neckFrame(p81, p82) -- line: 483
    local Pivot = p81:GetPivot()
    local Neck = p81:FindFirstChild("Neck")
    local CollarLip = p81:FindFirstChild("CollarLip") or p81:FindFirstChild("Collar") or Neck
    local v58

    if p82 and Neck and Neck:IsA("BasePart") then
        local v59 = Pivot:VectorToObjectSpace(p82:GetPivot().Position - Neck.Position)

        v58 = if v59.Magnitude > 0.001 then v59.Unit else Vector3.new(0, 1, 0)
    else
        v58 = Vector3.new(0, 1, 0)
    end

    return {
        Axis = v58,
        Upright = CFrame.fromRotationBetweenVectors(v58, (Vector3.new(0, 1, 0))),
        Lip = CollarLip,
        CorkLocal = if p82 then Pivot:ToObjectSpace(p82:GetPivot()) else nil
    }
end

local function rimTop(p83, p84) -- line: 503
    local Lip = p84.Lip

    if Lip and Lip:IsA("BasePart") and Lip.Parent then
        return Lip.Position + Vector3.new(0, 0.3, 0)
    end

    local BoundingBox, BoundingBox2 = p83:GetBoundingBox()

    return BoundingBox.Position + Vector3.new(0, BoundingBox2.Y / 2, 0)
end

local function corkHover(p85, p86, p87, p88, p89) -- line: 513
    local Lip = p86.Lip
    local v61

    if Lip and Lip:IsA("BasePart") and Lip.Parent then
        v61 = Lip.Position + Vector3.new(0, 0.3, 0)
    else
        local BoundingBox, BoundingBox2 = p85:GetBoundingBox()

        v61 = BoundingBox.Position + Vector3.new(0, BoundingBox2.Y / 2, 0)
    end

    local v64 = v61 + Vector3.new(0, p87 + 1.1, 0)
    local v65 = if p86.CorkLocal then p86.Upright * p86.CorkLocal.Rotation else CFrame.identity

    return CFrame.new(v64) * CFrame.Angles(math.sin(p88 * 0.7) * p89, p88, math.cos(p88 * 0.9) * p89) * v65
end

function t2.Open(p90, p91, p92, p93, p94, p95) -- line: 522
    -- upvalues: numberSeq (copy), neckFrame (copy), corkHover (copy)
    local PrimaryPart = p92.PrimaryPart
    local v70 = p90:Emitter(PrimaryPart, {
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        Rate = 12,
        Color = ColorSequence.new(p94, Color3.new(1, 1, 1)),
        Size = numberSeq(0, 0.5, 1, 0),
        Lifetime = NumberRange.new(0.4, 0.7),
        Speed = NumberRange.new(2, 4),
        SpreadAngle = Vector2.new(180, 180),
        RotSpeed = NumberRange.new(-200, 200),
        Shape = Enum.ParticleEmitterShape.Sphere
    })

    v70.Enabled = true

    local v71 = p90:Emitter(PrimaryPart, {
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        Acceleration = Vector3.new(0, 4, 0),
        Rate = 10,
        LightEmission = 1,
        Color = ColorSequence.new(Color3.new(1, 1, 1), p94),
        Size = numberSeq(0, 0.3, 0.5, 0.4, 1, 0),
        Lifetime = NumberRange.new(0.6, 0.9),
        Speed = NumberRange.new(1.5, 2.5),
        Shape = Enum.ParticleEmitterShape.Cylinder,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
        RotSpeed = NumberRange.new(-300, 300)
    })

    v71.Enabled = true

    local PointLight = Instance.new("PointLight")

    PointLight.Color = p94
    PointLight.Range = 9
    PointLight.Brightness = 0
    PointLight.Shadows = false
    PointLight.Parent = PrimaryPart

    local v72 = p90:Wisps(p91, p94, 3)

    p90:SoundAt("Magical_Shield", p91.PrimaryPart, 0.5, 1.3)

    local Cork = p92:FindFirstChild("Cork")
    local v73 = neckFrame(p92, Cork)
    local v74 = CFrame.Angles(0, 0, -0.3490658503988659)
    local v75 = false
    local t10 = {
        Spin = 0,
        Orbit = 0,
        Cork = Cork,
        Neck = v73,
        Last = p90:Clock(),
        Wisps = v72,
        Glow = PointLight,
        Swirl = v71
    }
    local n1 = 0
    local v76 = p90:Clock()
    local v77 = v76

    p90:Animate(1.5, function(p96) -- line: 560
        -- upvalues: p90 (copy), p91 (copy), p92 (copy), p93 (copy), p94 (copy), p95 (copy), v70 (copy), v71 (copy), PointLight (copy), v72 (copy), Cork (copy), v73 (copy), v74 (copy), v75 (ref), t10 (copy), n1 (ref), v76 (copy), v77 (ref), corkHover (copy)
        local v78 = p90:Clock()
        local v79 = v78 - v77

        v77 = v78

        local v80 = v78 - v76
        local v81 = if p96 < 0.9 then (p96 / 0.9) ^ 2 else math.max(0, 1 - (p96 - 0.9) / 0.09999999999999998 * 1.5)

        v70.Rate = (12 + v81 * 50) * p90.FxScale
        v71.Rate = (10 + p96 * 40) * p90.FxScale
        PointLight.Brightness = 0.3 + p96 * 0.9

        local v83 = 0.03 + v81 * 0.32
        local v84 = CFrame.Angles((math.random() - 0.5) * v83 * 2, (math.random() - 0.5) * v83, (math.random() - 0.5) * v83 * 2)
        local n2 = 0

        for v85, v86 in ipairs({ 0.25, 0.48, 0.68 }) do
            local v87 = (p96 - v86) / 0.1

            if v87 > 0 and v87 < 1 then
                n2 = math.sin(v87 * 3.141592653589793) * (0.35 + v85 * 0.25)
            end
        end

        local v90 = math.clamp(p96 / 0.3, 0, 1)
        local v91 = v90 * v90 * (3 - v90 * 2)
        local v98 = p93 + Vector3.new(math.random() - 0.5, 0, math.random() - 0.5) * v81 * 0.25 + Vector3.new(0, n2 + math.sin(v80 * 3) * 0.1 + v91 * 0.6, 0)
        local v99 = CFrame.new(v98) * CFrame.Angles(0, v80 * (1 + v81 * 6), 0) * v74:Lerp(v73.Upright, v91) * v84

        p92:PivotTo(v99)
        t10.Orbit += v79 * (3 + p96 * 9)
        v72.update(v98, 2.6 - p96 * 0.6, 1.6, t10.Orbit)

        if not v75 and Cork and v73.CorkLocal and p96 >= 0.45 then
            local v101 = math.clamp((p96 - 0.45) / 0.45, 0, 1)
            local v102 = v101 * v101 * (3 - v101 * 2)
            local v104 = math.sin(v80 * 40) * 0.04 * v101

            Cork:PivotTo(v99 * CFrame.new(v73.Axis * (v102 * 0.9 + v104) + v73.CorkLocal.Position) * CFrame.fromAxisAngle(v73.Axis, v102 * 3.141592653589793 * 2) * v73.CorkLocal.Rotation)
        end

        if p96 * 1.5 >= n1 and p96 < 0.9 then
            n1 = p96 * 1.5 + 0.22 - v81 * 0.12
            p90:SoundAt("Popping", p91.PrimaryPart, 0.35 + v81 * 0.4, 1.2 + v81 * 0.6)
        end

        if p95 then
            p90.Shake = math.max(p90.Shake, v81 * 0.12)
        end

        if not v75 and p96 >= 0.9 then
            v75 = true
            p90:SoundAt("Magical_Pop", p91.PrimaryPart, 1.2)

            if p95 then
                p90.Shake = 0.5
            end

            local Lip = v73.Lip
            local v106

            if Lip and Lip:IsA("BasePart") and Lip.Parent then
                v106 = Lip.Position + Vector3.new(0, 0.3, 0)
            else
                local BoundingBox, BoundingBox2 = p92:GetBoundingBox()

                v106 = BoundingBox.Position + Vector3.new(0, BoundingBox2.Y / 2, 0)
            end

            p90:Shockwave(p91, v106, p94, 7, 0.45)
            p90:Burst(v70, 25)

            if Cork then
                Cork.Parent = p91
                p90:Puff(p91, Cork:GetPivot(), p94, 0.9)
            end
        end

        if v75 and Cork and Cork.Parent then
            t10.Spin += v79 * 10
            Cork:PivotTo(Cork:GetPivot():Lerp(corkHover(p92, v73, 0, t10.Spin, 0.12), (math.min(1, v79 * 14))))
        end

        t10.Last = v78
    end)
    v70.Enabled = false

    return t10
end

function t2.Swell(p97, p98, p99, p100, p101, p102, p103) -- line: 634
    -- upvalues: numberSeq (copy), corkHover (copy)
    local Scale = p99:GetScale()
    local Neck = p103.Neck
    local v110 = p97:Emitter(p99.PrimaryPart, {
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        Rate = 20,
        Color = ColorSequence.new(p101, Color3.new(1, 1, 1)),
        Size = numberSeq(0, 0.6, 1, 0),
        Lifetime = NumberRange.new(0.4, 0.8),
        Speed = NumberRange.new(2, 5),
        SpreadAngle = Vector2.new(180, 180),
        RotSpeed = NumberRange.new(-200, 200),
        Shape = Enum.ParticleEmitterShape.Sphere
    })

    v110.Enabled = true
    p97:SoundAt("Magical_Shield", p98.PrimaryPart, 0.6, 0.9)

    local v111 = p97:Clock()
    local v112 = v111
    local n3 = 0
    local n4 = 0.25

    p97:Animate(2.2, function(p104) -- line: 648
        -- upvalues: p97 (copy), p98 (copy), p99 (copy), p100 (copy), p101 (copy), p102 (copy), p103 (copy), Scale (copy), Neck (copy), v110 (copy), v111 (copy), v112 (ref), n3 (ref), n4 (ref), corkHover (copy)
        local v113 = p97:Clock()
        local v114 = v113 - v112

        v112 = v113

        local v115 = v113 - v111
        local v117 = math.sin(v115 * (8 + p104 * 18)) * 0.03 * p104

        p99:ScaleTo(Scale * (1 + 0.7 * p104 + v117))
        v110.Rate = (20 + p104 * 70) * p97.FxScale

        if p103.Swirl.Parent then
            p103.Swirl.Rate = (50 + p104 * 60) * p97.FxScale
        end

        if p103.Glow.Parent then
            p103.Glow.Brightness = 1.2 + p104 * 0.8
            p103.Glow.Range = 9 + p104 * 5
        end

        local v118 = 0.04 + p104 * 0.2
        local v119 = CFrame.Angles((math.random() - 0.5) * v118, (math.random() - 0.5) * v118 * 0.5, (math.random() - 0.5) * v118)
        local v122 = 0.6 + p104 * 1.5 + math.sin(v115 * 3) * 0.1

        n3 += v114 * (2 + p104 * 10)

        local v124 = p100 + Vector3.new(0, v122, 0)

        p99:PivotTo(CFrame.new(v124) * CFrame.Angles(0, n3, 0) * Neck.Upright * v119)
        p103.Orbit += v114 * (12 + p104 * 16)
        p103.Wisps.update(v124, (2 - p104 * 0.8) * (1 + 0.7 * p104), 1.6 + p104, p103.Orbit)

        if n4 <= p104 then
            n4 = p104 + 0.3 - p104 * 0.15

            local Lip = Neck.Lip
            local v125

            if Lip and Lip:IsA("BasePart") and Lip.Parent then
                v125 = Lip.Position + Vector3.new(0, 0.3, 0)
            else
                local BoundingBox, BoundingBox2 = p99:GetBoundingBox()

                v125 = BoundingBox.Position + Vector3.new(0, BoundingBox2.Y / 2, 0)
            end

            p97:Shockwave(p98, v125, p101, 4 + p104 * 4, 0.35)
        end

        if p102 then
            p97.Shake = math.max(p97.Shake, p104 * 0.15)
        end

        local Cork = p103.Cork

        if Cork and Cork.Parent == p98 then
            p103.Spin += v114 * (10 + p104 * 25)
            Cork:PivotTo(Cork:GetPivot():Lerp(corkHover(p99, Neck, p104 * 1.4, p103.Spin, 0.12 + p104 * 0.2), (math.min(1, v114 * 14))))
        end
    end)
    v110.Enabled = false
end

function t2.Play(p105, p106, p107, p108) -- line: 693
    for _, v130 in ipairs(p108) do
        local function v131() -- line: 695
            -- upvalues: p105 (copy), p106 (copy), p107 (copy), v130 (copy)
            p105:PlayOne(p106, p107, v130)
        end

        local ok, result = pcall(v131)

        if not ok then
            warn(string.format("bottle_reveal_error: %s", (tostring(result))))
        end
    end
end

function t2.PlayOne(p109, p110, p111, p112) -- line: 704
    -- upvalues: RunService (copy), UserInputService (copy), LocalPlayer (copy), t1 (copy), numberSeq (copy)
    local Character = p110.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
        return
    end

    local v132 = p110 == LocalPlayer
    local v133 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

    p109.FxScale = (v132 and 1 or 0.5) * (v133 and 0.6 or 1)
    p109.TimeScale = math.clamp((if RunService:IsStudio() then tonumber(workspace:GetAttribute("BottleRevealTimeScale")) else nil) or 1, 0.25, 10)

    local v138 = t1[p109.Config.BoatBottleConfig.Tier(p111, p112)] or t1[1]
    local v139 = p109.Content.Item.Boat.Items[p112]
    local UIName = v139 and v139.UIName or p112
    local v140

    if v132 then
        local v141 = p109.Content.Item.Boat:Copies(p109.PlayerData:Get())[p112] or 0

        v140 = if v141 == 0 then "NEW!" else string.format("Owned x%d", v141 + 1)
    end

    local v142, v143 = p109:LandingSpot(Character, HumanoidRootPart, 10)
    local v144 = p109:NewStage(v142)

    local function v145() -- line: 732
        -- upvalues: p109 (copy), p111 (copy), p112 (copy), Character (copy), HumanoidRootPart (copy), v139 (copy), UIName (copy), v140 (ref), v142 (copy), v143 (copy), v144 (copy), v132 (copy), v138 (copy), RunService (copy), numberSeq (copy)
        local v146 = p109:BuildBottle(p111, v144)

        if not v146 then
            return
        end

        local v147 = (Character:FindFirstChild("RightHand") or Character:FindFirstChild("Right Arm") or HumanoidRootPart).Position + Vector3.new(0, 1, 0)

        v146:PivotTo(CFrame.new(v147))

        if v132 then
            p109:StartShake(Character)
        end

        p109:SoundAt("Throw", v144.PrimaryPart, 1)

        local v148 = p109:Throw(v144, v146, v147, v142, v143)
        local v149 = p109:Open(v144, v146, v148, v138, v132)

        p109:Swell(v144, v146, v148, v138, v132, v149)

        local v150 = p109:BuildBoat(p112, v144)
        local Pivot = v146:GetPivot()

        v146:Destroy()

        local Cork = v149.Cork

        if Cork and Cork.Parent then
            p109:Puff(v144, Cork:GetPivot(), v138, 0.8)
            Cork:Destroy()
        end

        v149.Wisps.fling(Pivot.Position, 9)
        p109:Shockwave(v144, Pivot.Position, v138, 22, 0.6)
        p109:Shockwave(v144, Pivot.Position + Vector3.new(0, 0.4, 0), Color3.new(1, 1, 1), 14, 0.45)
        p109:Puff(v144, Pivot, v138, 2.4)
        p109:SoundAt("Magic_Explosion", v144.PrimaryPart, 0.8)
        p109:SoundAt("Magic_Logo", v144.PrimaryPart, 0.9)

        if v132 then
            p109.Shake = 0.8
        end

        if not v150 then
            return
        end

        local v153 = Vector3.new(HumanoidRootPart.Position.X - v142.X, 0, HumanoidRootPart.Position.Z - v142.Z)
        local v154 = if v153.Magnitude > 0.001 then v153.Unit else Vector3.new(0, 0, 1)
        local Unit = (Vector3.new(-v154.Z, 0, v154.X) + v154 * 0.45).Unit
        local PrimaryPart = v150.PrimaryPart
        local Depth = PrimaryPart and PrimaryPart:FindFirstChild("Depth")
        local Scale = v150:GetScale()
        local v156 = if not (Depth and Depth:IsA("Attachment")) then 0 else -Depth.Position.Y
        local BoundingBox, BoundingBox2 = v150:GetBoundingBox()
        local v157 = v150:GetPivot().Position.Y - (BoundingBox.Position.Y - BoundingBox2.Y / 2)
        local v158 = if not v143 or not Depth then v142.Y + v157 + 2 else v142.Y + v156
        local v160 = CFrame.lookAt(Vector3.new(v142.X, v158, v142.Z), Vector3.new(v142.X, v158, v142.Z) + Unit)
        local v161 = math.max(BoundingBox2.X, BoundingBox2.Z)

        v150:ScaleTo(Scale * 0.05)
        v150:PivotTo(v160)
        p109:Animate(0.55, function(p113) -- line: 787
            -- upvalues: v150 (copy), Scale (copy), BoundingBox2 (copy), v160 (copy)
            local v162 = 1 + 2.70158 * (p113 - 1) ^ 3 + 1.70158 * (p113 - 1) ^ 2

            v150:ScaleTo((math.max(Scale * 0.05, Scale * v162)))
            v150:PivotTo(v160 * CFrame.new(0, math.sin(p113 * 3.141592653589793) * BoundingBox2.Y * 0.35, 0) * CFrame.Angles(0, (1 - p113) * 3.141592653589793 * 0.5, 0))
        end)
        v150:ScaleTo(Scale)
        v150:PivotTo(v160)

        local Position = if PrimaryPart then PrimaryPart.Position else v150:GetBoundingBox().Position
        local v166 = p109:NameLabel(v144, UIName, v139 and v139.Rarity or "Exclusive", Position, v161, v140)
        local v167 = PrimaryPart and p109:Emitter(PrimaryPart, {
            Texture = "rbxasset://textures/particles/sparkles_main.dds",
            Rate = 6,
            LightEmission = 1,
            Color = ColorSequence.new(Color3.new(1, 1, 1), v138),
            Size = numberSeq(0, 0, 0.3, 0.8, 1, 0),
            Lifetime = NumberRange.new(0.5, 0.8),
            Speed = NumberRange.new(0, 0.3),
            Shape = Enum.ParticleEmitterShape.Box,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
        })

        if v167 then
            v167.Enabled = true
        end

        local v168 = p109:Clock()

        while p109:Clock() - v168 < 3.2 do
            local v169 = p109:Clock() - v168
            local v171 = math.max(0.35, 1 - v169 / 3.2)

            v150:PivotTo(v160 * CFrame.new(0, math.sin(v169 * 3.2) * 0.45 * v171, 0) * CFrame.Angles(math.sin(v169 * 2.6) * 0.05 * v171, 0, math.sin(v169 * 2.1) * 0.07 * v171))
            RunService.RenderStepped:Wait()
        end

        p109:HideName(v166)

        if v167 then
            v167.Enabled = false
        end

        p109:SoundAt("WaterPop", v144.PrimaryPart, 0.8)
        p109:Animate(0.7, function(p114) -- line: 823
            -- upvalues: v150 (copy), Scale (copy), BoundingBox2 (copy), v160 (copy), v143 (copy)
            local v177 = p114 * p114

            if v143 then
                v150:PivotTo(v160 * CFrame.new(0, -(BoundingBox2.Y + 2) * v177, 0))
            else
                v150:ScaleTo((math.max(Scale * 0.02, Scale * (1 - v177))))
                v150:PivotTo(v160)
            end
        end)
    end

    local ok, result = pcall(v145)

    if not ok then
        warn(string.format("bottle_reveal_play_error: %s", (tostring(result))))
    end

    if v132 then
        p109:StopShake()
    end

    task.delay(0.5, function() -- line: 839
        -- upvalues: v144 (copy)
        v144:Destroy()
    end)
end

function t2.Init(p115) -- line: 844
    -- upvalues: SoundService (copy)
    p115.Shake = 0
    p115.FxScale = 1
    p115.TimeScale = 1
    p115.SoundIndex = {}

    for _, descendant in ipairs(SoundService:GetDescendants()) do
        if descendant:IsA("Sound") and not p115.SoundIndex[descendant.Name] then
            p115.SoundIndex[descendant.Name] = descendant
        end
    end

    for _, child in ipairs(workspace:GetChildren()) do
        if child:GetAttribute("_BottleRevealClone") then
            child:Destroy()
        end
    end
end

return t2
