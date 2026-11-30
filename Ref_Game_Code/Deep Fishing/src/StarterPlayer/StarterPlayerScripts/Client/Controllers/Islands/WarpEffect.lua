-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local v1 = Color3.fromRGB(90, 225, 255)
local v2 = Color3.new(1, 1, 1)
local v3 = UDim2.fromScale(7, 1.4)
local t1 = {
    Tokens = {}
}

local function ramp() -- line: 50
    -- upvalues: v1 (copy), v2 (copy)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, v2:Lerp(v1, 0.35)),
        ColorSequenceKeypoint.new(0.45, v1),
        ColorSequenceKeypoint.new(1, v1:Lerp(Color3.new(), 0.35))
    })
end

local function ghost(p1, p2, p3) -- line: 58
    local Part = Instance.new("Part")

    Part.Name = p1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = p3
    Part.CFrame = p2
    Part.Parent = workspace

    return Part
end

local function emitter(p4, p5) -- line: 73
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)

    for v4, v5 in pairs(p5) do
        ParticleEmitter[v4] = v5
    end

    ParticleEmitter.Parent = p4

    return ParticleEmitter
end

local function beam(p6, p7, p8, p9, p10, p11) -- line: 89
    -- upvalues: v1 (copy)
    local Beam = Instance.new("Beam")

    Beam.Attachment0 = p6
    Beam.Attachment1 = p7
    Beam.Texture = p8
    Beam.TextureMode = Enum.TextureMode.Wrap
    Beam.TextureLength = p9
    Beam.TextureSpeed = p10
    Beam.FaceCamera = true
    Beam.LightEmission = 1
    Beam.LightInfluence = 0
    Beam.Color = ColorSequence.new(v1)
    Beam.Transparency = NumberSequence.new(p11)
    Beam.Width0 = 0
    Beam.Width1 = 0
    Beam.Parent = p6.Parent

    return Beam
end

local function playAt(p12, p13, p14, p15) -- line: 108
    -- upvalues: Debris (copy), SoundService (copy)
    local v6 = SoundService:FindFirstChild(p12, true)

    if v6 and v6:IsA("Sound") then
        local clone = v6:Clone()

        clone.PlaybackSpeed = p14
        clone.Volume = p15
        clone.RollOffMode = Enum.RollOffMode.InverseTapered
        clone.RollOffMinDistance = 10
        clone.RollOffMaxDistance = 120
        clone.Parent = p13
        clone:Play()
        Debris:AddItem(clone, 4)
    end
end

local function measure(p16) -- line: 124
    local HumanoidRootPart = p16:FindFirstChild("HumanoidRootPart")
    local Humanoid = p16:FindFirstChildOfClass("Humanoid")
    local Head = p16:FindFirstChild("Head")
    local v7 = if not Humanoid or Humanoid.RigType ~= Enum.HumanoidRigType.R15 then 2 else Humanoid.HipHeight
    local v8 = HumanoidRootPart.Position.Y - HumanoidRootPart.Size.Y / 2 - v7
    local v9 = if not (Head and Head:IsA("BasePart")) then v8 + 5 else Head.Position.Y + Head.Size.Y / 2
    local UpperTorso = p16:FindFirstChild("UpperTorso") or p16:FindFirstChild("Torso") or HumanoidRootPart

    return {
        Root = HumanoidRootPart,
        Feet = v8,
        Height = math.max(v9 - v8, 2),
        Chest = UpperTorso.Position
    }
end

local function collect(p17) -- line: 140
    local t3 = {}
    local t4 = {}

    for _, descendant in ipairs(p17:GetDescendants()) do
        if descendant:IsA("BasePart") then
            if descendant.Name ~= "HumanoidRootPart" then
                table.insert(t3, descendant)
            end
        elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
            table.insert(t4, {
                Instance = descendant,
                Original = descendant.Transparency
            })
        end
    end

    return t3, t4
end

local function paint(p18, p19, p20) -- line: 156
    for _, v11 in ipairs(p18) do
        v11.LocalTransparencyModifier = p20[v11] or 0
    end

    for _, v12 in ipairs(p19) do
        local v13 = p20[v12.Instance.Parent] or 0

        v12.Instance.Transparency = v12.Original + (1 - v12.Original) * v13
    end
end

function t1.Near(_, p22) -- line: 166
    local CurrentCamera = workspace.CurrentCamera
    local HumanoidRootPart = p22:FindFirstChild("HumanoidRootPart")

    if not (CurrentCamera and HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
        return false
    end

    return (CurrentCamera.CFrame.Position - HumanoidRootPart.Position).Magnitude <= 250
end

function t1.Stage(_, p24) -- line: 177
    -- upvalues: Debris (copy), v1 (copy), v2 (copy), v3 (copy), ramp (copy), emitter (copy), beam (copy), measure (copy)
    local v14 = measure(p24)
    local Root = v14.Root
    local v15 = CFrame.new(Root.Position.X, v14.Feet + v14.Height / 2, Root.Position.Z)
    local v16 = Vector3.new(2.4, v14.Height, 1.2)
    local Part = Instance.new("Part")

    Part.Name = "WarpEffect"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = v16
    Part.CFrame = v15
    Part.Parent = workspace

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part
    Attachment.WorldPosition = v14.Chest

    local v17 = emitter(Attachment, {
        Texture = "rbxassetid://6967022163",
        ZOffset = 0.5,
        Color = ramp(),
        Lifetime = NumberRange.new(0.34, 0.46),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.25, v14.Height * 0.9),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.6, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(0)
    })
    local Attachment2 = Instance.new("Attachment")

    Attachment2.Parent = Part

    local v18 = emitter(Attachment2, {
        Texture = "rbxassetid://8068783649",
        LockedToPart = false,
        Drag = 1.5,
        Acceleration = Vector3.new(0, 6, 0),
        Color = ColorSequence.new(v1, v2),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(1, 3),
        Size = NumberSequence.new(0.35, 0),
        Transparency = NumberSequence.new(0.1, 1),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-320, 320)
    })
    local v19 = emitter(Part, {
        Texture = "rbxassetid://122774206578249",
        LockedToPart = false,
        Acceleration = Vector3.new(0, 4, 0),
        Color = ColorSequence.new(v2, v1),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Lifetime = NumberRange.new(0.6, 1.1),
        Speed = NumberRange.new(0.5, 1.5),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.3, 0.55),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new(0.3, 1),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-60, 60)
    })
    local Attachment3 = Instance.new("Attachment")

    Attachment3.Parent = Part

    local Attachment4 = Instance.new("Attachment")

    Attachment4.Parent = Part

    local v20 = beam(Attachment3, Attachment4, "rbxassetid://5310883966", 3, 4, 0.1)
    local Highlight = Instance.new("Highlight")

    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.FillColor = v1
    Highlight.OutlineColor = v1
    Highlight.FillTransparency = 1
    Highlight.OutlineTransparency = 1
    Highlight.Adornee = p24
    Highlight.Parent = Part

    local t6 = {
        Body = v14,
        Host = Part,
        Highlight = Highlight,
        Flash = function(p25) -- Flash | line: 262
            -- upvalues: v17 (copy)
            v17:Emit(p25)
            task.delay(0.09, function() -- line: 265
                -- upvalues: v17 (copy)
                if v17.Parent then
                    v17:Emit(1)
                end
            end)
        end
    }

    function t6.Bits(p26, p27) -- line: 272
        -- upvalues: Attachment2 (copy), v18 (copy)
        Attachment2.WorldPosition = p26
        v18:Emit(p27)
    end

    function t6.Glints(p28) -- line: 277
        -- upvalues: v19 (copy)
        v19:Emit(p28)
    end

    function t6.Scan(p29) -- line: 281
        -- upvalues: Root (copy), Attachment3 (copy), Attachment4 (copy), v20 (copy)
        if not p29 then
            v20.Width0 = 0
            v20.Width1 = 0

            return
        end

        local CurrentCamera = workspace.CurrentCamera
        local v21 = if CurrentCamera then CurrentCamera.CFrame.RightVector * Vector3.new(1, 0, 1) else Vector3.new(1, 0, 0)
        local v22 = if v21.Magnitude > 0.01 then v21.Unit else Vector3.new(1, 0, 0)
        local v23 = Vector3.new(Root.Position.X, p29, Root.Position.Z)

        Attachment3.WorldPosition = v23 - v22 * 1.6
        Attachment4.WorldPosition = v23 + v22 * 1.6
        v20.Width0 = 0.3
        v20.Width1 = 0.3
    end

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "WarpLabel"
    BillboardGui.Size = v3
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = 250
    BillboardGui.Enabled = false
    BillboardGui.Adornee = Part
    BillboardGui.Parent = Part

    local TextLabel = Instance.new("TextLabel")

    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.FontFace = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy)
    TextLabel.Text = "Teleporting"
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = v2:Lerp(v1, 0.25)
    TextLabel.TextTransparency = 1
    TextLabel.Parent = BillboardGui

    local UIStroke = Instance.new("UIStroke")

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Thickness = 0.1
    UIStroke.Color = Color3.new()
    UIStroke.Transparency = 1
    UIStroke.Parent = TextLabel

    function t6.Label(p30, p31) -- line: 324
        -- upvalues: v14 (copy), BillboardGui (copy), TextLabel (copy), UIStroke (copy)
        BillboardGui.Enabled = p31 > 0
        BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, v14.Height / 2 + 1.2 + p30 * 2.2, 0)
        TextLabel.TextTransparency = 1 - p31
        UIStroke.Transparency = 1 - p31
    end

    function t6.Destroy() -- line: 332
        -- upvalues: Part (copy), v20 (copy), Highlight (copy), t6 (copy), BillboardGui (copy), Debris (copy)
        if t6.Connection then
            t6.Connection:Disconnect()
        end

        Highlight:Destroy()
        v20:Destroy()
        BillboardGui:Destroy()
        Debris:AddItem(Part, 2.5)
    end

    return t6
end

function t1.Cancel(p32, p33) -- line: 345
    local v25 = p32.Tokens[p33]

    if not v25 then
        return
    end

    p32.Tokens[p33] = nil
    v25.Cancelled = true

    if v25.Restore then
        v25.Restore()
    end
end

function t1.Depart(p34, p35, p36) -- line: 358
    -- upvalues: RunService (copy), playAt (copy), collect (copy), paint (copy)
    p34:Cancel(p35)

    local Character = p35.Character

    if not Character or not Character:FindFirstChild("HumanoidRootPart") or not p34:Near(Character) then
        p36()

        return
    end

    local t7 = {}

    p34.Tokens[p35] = t7

    local v26 = p34:Stage(Character)
    local Body = v26.Body
    local v27, v28 = collect(Character)
    local t8 = {}
    local t9 = {}
    local t10 = {}

    t7.Restore = function() -- line: 375
        -- upvalues: v26 (copy), v27 (copy), v28 (copy), t8 (copy), paint (copy)
        v26.Destroy()
        table.clear(t8)
        paint(v27, v28, t8)
    end

    playAt("TravelWhoosh", v26.Host, 1.15, 0.45)
    v26.Flash(1)

    local elapsed = os.clock()

    v26.Connection = RunService.Heartbeat:Connect(function() -- line: 385
        -- upvalues: p34 (copy), p35 (copy), p36 (copy), t7 (copy), v26 (copy), Body (copy), v27 (copy), v28 (copy), t8 (copy), t9 (copy), t10 (copy), elapsed (copy), paint (copy)
        if t7.Cancelled then
            return
        end

        local v29 = os.clock() - elapsed

        if v29 >= 1.25 then
            p34.Tokens[p35] = nil
            t7.Restore()
            p36()
        else
            local v30 = if math.random() < 0.12 then 0.3 else 0
            local v32 = math.clamp(v29 / 0.15, 0, 1) * 0.5
            local v33 = (v29 - 0.5) / 0.6

            for _, v34 in ipairs(v27) do
                if (v34.Position.Y - Body.Feet) / Body.Height <= v33 then
                    t8[v34] = 1

                    if not t9[v34] then
                        t9[v34] = true
                        v26.Bits(v34.Position, 3)
                    end
                else
                    t8[v34] = math.min(v32 + v30, 0.95)
                end
            end

            paint(v27, v28, t8)

            local v37 = math.clamp(v29 / 1.25, 0, 1)

            v26.Label(1 - (1 - v37) ^ 2, (math.clamp(math.min(v29 / 0.15, (1.25 - v29) / 0.3), 0, 1)))

            local v42 = (v29 - 0.1) / 0.45

            v26.Scan(if not (v42 >= 0 and v42 <= 1) then nil else Body.Feet + Body.Height * (1 - v42))

            local v44 = math.clamp((1.25 - v29) / 0.3, 0, 1)
            local v45 = if v29 < 0.12 then 0.25 else v30 + 0.65

            v26.Highlight.FillTransparency = 1 - (1 - math.min(v45, 1)) * v44
            v26.Highlight.OutlineTransparency = 1 - v44 * 0.85

            if v29 >= 0.5 and not t10.Shred then
                t10.Shred = true
                v26.Flash(1)
                v26.Glints(14)
            end
        end
    end)
end

function t1.Arrive(p37, p38, p39) -- line: 434
    p37:Cancel(p38)

    local Character = p38.Character

    if Character then
        local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
            local t11 = {}

            p37.Tokens[p38] = t11
            task.spawn(function() -- line: 445
                -- upvalues: p37 (copy), p38 (copy), p39 (copy), Character (copy), t11 (copy), HumanoidRootPart (copy)
                local Position = HumanoidRootPart.Position
                local v46 = os.clock() + 15

                while true do
                    if os.clock() < v46 then
                        task.wait(0.1)

                        if t11.Cancelled then
                            return
                        end

                        if p38.Character == Character and HumanoidRootPart.Parent then
                            if (HumanoidRootPart.Position - Position).Magnitude > 12 then
                                task.wait(0.2)
                                break
                            end

                            continue
                        end
                    end

                    break
                end

                if t11.Cancelled then
                    return
                end

                p39()

                if p38.Character == Character and HumanoidRootPart.Parent and p37:Near(Character) then
                    p37:PlayArrive(p38, Character, t11)
                else
                    p37.Tokens[p38] = nil
                end
            end)

            return
        end
    end

    p39()
end

function t1.PlayArrive(p40, p41, p42, p43) -- line: 474
    -- upvalues: RunService (copy), collect (copy), paint (copy)
    local v47 = p40:Stage(p42)
    local Body = v47.Body
    local v48, v49 = collect(p42)
    local t12 = {}
    local t13 = {}

    p43.Restore = function() -- line: 481
        -- upvalues: v47 (copy), v48 (copy), v49 (copy), t12 (copy), paint (copy)
        v47.Destroy()
        table.clear(t12)
        paint(v48, v49, t12)
    end

    for _, v50 in ipairs(v48) do
        t12[v50] = 1
    end

    paint(v48, v49, t12)
    v47.Flash(1)
    v47.Glints(10)

    local elapsed = os.clock()

    v47.Connection = RunService.Heartbeat:Connect(function() -- line: 497
        -- upvalues: p40 (copy), p41 (copy), p43 (copy), v47 (copy), Body (copy), v48 (copy), v49 (copy), t12 (copy), t13 (copy), elapsed (copy), paint (copy)
        if p43.Cancelled then
            return
        end

        local v51 = os.clock() - elapsed

        if v51 >= 1.15 then
            if p40.Tokens[p41] == p43 then
                p40.Tokens[p41] = nil
            end

            p43.Restore()
        else
            local v52 = if math.random() < 0.12 then 0.3 else 0
            local v53 = (v51 - 0.1) / 0.75
            local v55 = math.clamp((v51 - 0.85) / 0.29999999999999993, 0, 1)

            for _, v56 in ipairs(v48) do
                if (v56.Position.Y - Body.Feet) / Body.Height <= v53 then
                    if not t13[v56] then
                        t13[v56] = true
                        v47.Bits(v56.Position, 2)
                    end

                    t12[v56] = if v55 > 0 then (1 - v55) * 0.5 else math.min(v52 + 0.5, 0.95)
                else
                    t12[v56] = 1
                end
            end

            paint(v48, v49, t12)
            v47.Scan(if not (v53 >= 0 and v53 <= 1) then nil else Body.Feet + Body.Height * v53)

            local v59 = if v55 > 0 then v55 * 0.35 + 0.65 else v52 + 0.65

            v47.Highlight.FillTransparency = math.min(v59, 1)
            v47.Highlight.OutlineTransparency = v55 * 0.85 + 0.15
        end
    end)
end

return t1
