-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local t1 = {}
local t2 = {
    20, 0.9
}
local t3 = {
    { 0.56, 0.75 },
    { 0.8, 0.9 },
    { 1.02, 1 }
}
local t4 = {
    0.62, 0.22
}
local t5 = {
    0.6, 2.6
}
local t6 = {
    0.3, 0.8
}
local t7 = {
    0.14, 0.36, 0.54, 0.68, 0.79, 0.88
}
local t8 = {
    0.003490658503988659, 0.020943951023931952
}
local t9 = {
    24, 0.42
}
local t10 = {
    15, 0.2
}
local t11 = {
    28, 0.5
}
local t12 = {
    26, 1
}
local t13 = {
    0, 0.36, 0.68
}
local t14 = {
    0.36, 0.7, 1
}
local t15 = {
    0.016, 0.018
}
local t16 = {
    0.1, 0.05
}
local t17 = {
    0.012, 0.02
}
local t18 = {
    0.6, 2.4
}
local t19 = {
    3.5, 3.5
}
local v1 = Color3.fromRGB(255, 176, 60)
local v2 = Color3.fromRGB(235, 220, 170)
local t20 = {
    "rbxassetid://9113959343",
    "rbxassetid://9113959332",
    "rbxassetid://9113959737",
    "rbxassetid://9113958797",
    "rbxassetid://9113958649"
}
local t21 = {
    Shake = "rbxassetid://117945572498547",
    Knock = "rbxassetid://156286438",
    Grow = "rbxassetid://90061558264096",
    Heartbeat = "rbxassetid://156286438",
    Strain = "rbxassetid://117945572498547",
    Explosion = "rbxassetid://89509387558646",
    Crack = t20,
    Lurch = t20,
    BurstCrack = t20
}
local t22 = {
    Enum.RollOffMode.Inverse,
    40, 100
}
local t23 = {
    Enum.RollOffMode.InverseTapered,
    10, 10000
}
local t24 = {
    Crack = true,
    Lurch = true,
    BurstCrack = true
}
local _ = {
    Soft = "rbxassetid://6490035152",
    Streak = "rbxassetid://10439119562",
    Speck = "rbxassetid://8068783649",
    Starburst = "rbxassetid://6967022163",
    Starburst2 = "rbxassetid://2850138336",
    Ring = "rbxassetid://10176632695"
}
local v3 = Color3.new(1, 1, 1)

local function stepSpring(p1, p2, p3, p4, p5) -- line: 209
    local v4 = p4[1]
    local v5 = p4[2]
    local v8 = math.max(1, (math.ceil(p5 * 240)))
    local v9 = p5 / v8
    local v10 = p1
    local v11 = p2

    for _ = 1, v8 do
        v11 += (v4 * v4 * (p3 - v10) - 2 * v5 * v4 * v11) * v9
        v10 += v11 * v9
    end

    return v10, v11
end

local function noise(p6, p7) -- line: 220
    return math.sin(p6 + p7) * 0.5 + math.sin(p6 * 1.73 + p7 * 2.1) * 0.3 + math.sin(p6 * 2.61 + p7 * 3.7) * 0.2
end

local function ease(p8, p9, p10) -- line: 224
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p8, 0, 1), p9, p10)
end

local function flattenSnapshot(p11, p12) -- line: 230
    local t25 = {}

    for _, descendant in ipairs(p11:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            t25[descendant] = {
                Rel = p12:ToObjectSpace(descendant.CFrame),
                Size = descendant.Size
            }
        end
    end

    return t25
end

local function applySpread(p13, p14, p15) -- line: 244
    local function axisScale(p16) -- line: 245
        -- upvalues: p15 (copy)
        return (math.sqrt((p16.X * p15.X) ^ 2 + (p16.Y * p15.Y) ^ 2 + (p16.Z * p15.Z) ^ 2))
    end

    for v18, v19 in pairs(p13) do
        if v18.Parent then
            local Rel = v19.Rel
            local v20 = Rel - Rel.Position
            local RelPosition = Rel.Position
            local X = v19.Size.X
            local RightVector = v20.RightVector
            local v22 = X * math.sqrt((RightVector.X * p15.X) ^ 2 + (RightVector.Y * p15.Y) ^ 2 + (RightVector.Z * p15.Z) ^ 2)
            local Y = v19.Size.Y
            local UpVector = v20.UpVector
            local v24 = Y * math.sqrt((UpVector.X * p15.X) ^ 2 + (UpVector.Y * p15.Y) ^ 2 + (UpVector.Z * p15.Z) ^ 2)
            local Z = v19.Size.Z
            local LookVector = v20.LookVector

            v18.Size = Vector3.new(v22, v24, Z * math.sqrt((LookVector.X * p15.X) ^ 2 + (LookVector.Y * p15.Y) ^ 2 + (LookVector.Z * p15.Z) ^ 2))
            v18.CFrame = p14 * (v20 + Vector3.new(RelPosition.X * p15.X, RelPosition.Y * p15.Y, RelPosition.Z * p15.Z))
        end
    end
end

local function measureInFrame(p17, p18) -- line: 266
    local v30
    local v31 = nil

    local function include(p19) -- line: 268
        -- upvalues: p18 (copy), v30 (ref), v31 (ref)
        local v32 = p18:ToObjectSpace(p19.CFrame)
        local v33 = p19.Size * 0.5
        local RightVector, UpVector, LookVector = v32.RightVector, v32.UpVector, v32.LookVector
        local v43 = Vector3.new(math.abs(RightVector.X) * v33.X + math.abs(UpVector.X) * v33.Y + math.abs(LookVector.X) * v33.Z, math.abs(RightVector.Y) * v33.X + math.abs(UpVector.Y) * v33.Y + math.abs(LookVector.Y) * v33.Z, math.abs(RightVector.Z) * v33.X + math.abs(UpVector.Z) * v33.Y + math.abs(LookVector.Z) * v33.Z)
        local v44 = v32.Position - v43
        local v45 = v32.Position + v43

        v44 = v30 and v30:Min(v44) or v44
        v30 = v44
        v45 = v31 and v31:Max(v45) or v45
        v31 = v45
    end

    local Descendants = p17:GetDescendants()

    for _, v46 in ipairs(Descendants) do
        if v46:IsA("BasePart") and v46.Transparency < 1 then
            include(v46)
        end
    end

    if not v30 then
        for _, v47 in ipairs(Descendants) do
            if v47:IsA("BasePart") then
                include(v47)
            end
        end
    end

    return v30 and v31 - v30 or nil
end

local function makeAnchorPart(p20, p21) -- line: 302
    local Part = Instance.new("Part")

    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(p21)
    Part.Parent = p20

    return Part
end

local function styleEmitter(p22, p23) -- line: 315
    -- upvalues: v3 (copy)
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = p23.Texture or "rbxassetid://6490035152"

    if p23.Orientation then
        ParticleEmitter.Orientation = p23.Orientation
    end

    if p23.Squash then
        ParticleEmitter.Squash = p23.Squash
    end

    ParticleEmitter.Rate = p23.Rate or 0
    ParticleEmitter.Lifetime = p23.Lifetime or NumberRange.new(0.5, 0.9)
    ParticleEmitter.Speed = p23.Speed or NumberRange.new(10, 20)
    ParticleEmitter.SpreadAngle = p23.Spread or Vector2.new(180, 180)
    ParticleEmitter.Size = p23.Size or NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.6),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.Transparency = p23.Transparency or NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.15),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.LightEmission = p23.LightEmission or 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Color = p23.Color or ColorSequence.new(v3)

    if p23.Acceleration then
        ParticleEmitter.Acceleration = p23.Acceleration
    end

    if p23.Drag then
        ParticleEmitter.Drag = p23.Drag
    end

    if p23.Rotation then
        ParticleEmitter.Rotation = p23.Rotation
        ParticleEmitter.RotSpeed = p23.RotSpeed or NumberRange.new(0)
    end

    ParticleEmitter.Parent = p22

    return ParticleEmitter
end

local function shellColorOf(p24) -- line: 354
    -- upvalues: v2 (copy)
    local descendant, v48

    for _, descendant2 in ipairs(p24:GetDescendants()) do
        if descendant2:IsA("BasePart") and descendant2.Transparency < 1 then
            local v49 = descendant2.Size.X * descendant2.Size.Y * descendant2.Size.Z

            if not v48 or v48 < v49 then
                v48 = v49
                descendant = descendant2
            end
        end
    end

    return descendant and descendant.Color or v2
end

local function shellSurfacePoint(p25, p26, p27) -- line: 369
    local v50 = math.random() * 3.141592653589793 * 2
    local v51 = 0.3 + math.random() * 0.45
    local v52 = (v51 - 0.5) * 2
    local v56 = math.max(p26.X, p26.Z) * 0.5 * math.sqrt((math.max(1 - v52 * v52, 0.2)))
    local v59 = Vector3.new(math.cos(v50), 0, (math.sin(v50)))

    return p25:PointToWorldSpace(Vector3.new(v59.X * v56, v51 * p26.Y, v59.Z * v56) * p27), p25:VectorToWorldSpace(v59).Unit
end

local function groundPulse(p28, p29, p30, p31, p32, p33) -- line: 381
    -- upvalues: Debris (copy), TweenService (copy)
    local Part = Instance.new("Part")

    Part.Name = "GroundPulse"
    Part.Shape = Enum.PartType.Cylinder
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.Neon
    Part.Color = p31
    Part.Transparency = p33
    Part.Size = Vector3.new(0.02, p30 * 0.15, p30 * 0.15)
    Part.CFrame = CFrame.new(p29 + Vector3.new(0, 0.02, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)
    Part.Parent = p28
    TweenService:Create(Part, TweenInfo.new(p32, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Transparency = 1,
        Size = Vector3.new(0.02, p30, p30)
    }):Play()
    Debris:AddItem(Part, p32 + 0.1)
end

local function houseBurst(p34, p35, p36, p37, p38, p39) -- line: 410
    -- upvalues: Debris (copy), v3 (copy), styleEmitter (copy)
    local Part = Instance.new("Part")

    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(p35)
    Part.Parent = p34

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part
    Debris:AddItem(Part, 2.5)

    local v65 = p36 * (0.13 + 0.21 * p37)
    local v67 = math.min(1, 0.45 + 0.275 * p37)
    local v68 = ColorSequence.new({
        ColorSequenceKeypoint.new(0, v3:Lerp(p38, 0.35)),
        ColorSequenceKeypoint.new(0.45, p38),
        ColorSequenceKeypoint.new(1, p38:Lerp(Color3.new(), 0.35))
    })

    local function flashStar(p40) -- line: 424
        -- upvalues: Attachment (copy), v65 (copy), v68 (copy), styleEmitter (copy)
        return (styleEmitter(Attachment, {
            Texture = p40,
            Lifetime = NumberRange.new(0.34, 0.46),
            Speed = NumberRange.new(0),
            Rotation = NumberRange.new(0, 360),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.25, v65 * 5),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.6, 0.2),
                NumberSequenceKeypoint.new(1, 1)
            }),
            Color = v68
        }))
    end

    local v69 = flashStar("rbxassetid://6967022163")
    local v70 = flashStar("rbxassetid://2850138336")
    local v71 = styleEmitter(Attachment, {
        Texture = "rbxassetid://10176632695",
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Lifetime = NumberRange.new(0.5, 0.62),
        Speed = NumberRange.new(0),
        Rotation = NumberRange.new(0, 360),
        Size = NumberSequence.new(v65 * 0.6, v65 * (3 + 3 * p37)),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.5, 0.45),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Color = v68
    })
    local v73 = styleEmitter(Attachment, {
        Texture = "rbxassetid://8068783649",
        Drag = 2.2,
        Lifetime = NumberRange.new(0.6, 1.15),
        Speed = NumberRange.new(p36 * 2.2 * v67, p36 * 5 * v67),
        Acceleration = Vector3.new(0, -p36 * 3, 0),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-320, 320),
        Size = NumberSequence.new(v65 * 0.5, 0),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Color = ColorSequence.new(p38, v3)
    })
    local v74 = styleEmitter(Attachment, {
        Texture = "rbxassetid://10439119562",
        Drag = 3,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Lifetime = NumberRange.new(0.4, 0.7),
        Speed = NumberRange.new(p36 * 4 * v67, p36 * 8 * v67),
        Size = NumberSequence.new(v65 * 0.9, 0),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Color = v68
    })

    v69:Emit(p37 >= 1.3 and 2 or 1)
    v71:Emit(1)
    v73:Emit((math.max(10, (math.round(34 + 56 * (p37 - 1))))))
    v74:Emit((math.max(4, (math.round(10 + 16 * (p37 - 1))))))
    task.delay(0.06, function() -- line: 495
        -- upvalues: v70 (copy)
        if v70.Parent then
            v70:Emit(1)
        end
    end)

    if p37 >= 0.95 or p39 then
        task.delay(0.09, function() -- line: 501
            -- upvalues: v69 (copy), v71 (copy)
            if v69.Parent then
                v69:Emit(1)
                v71:Emit(1)
            end
        end)
    end
end

local function snapshotModelParts(p41, p42, p43) -- line: 511
    local t27 = {}

    for _, descendant in ipairs(p41:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
            table.insert(t27, descendant)
        end
    end

    for i = #t27, 2, -1 do
        local v79 = math.random(i)
        local v80 = t27[v79]
        local v81 = t27[i]

        t27[i] = v80
        t27[v79] = v81
    end

    local t28 = {}

    for i = 1, math.min(p43, #t27) do
        local v83 = t27[i]

        table.insert(t28, {
            Offset = v83.Position - p42,
            Rotation = v83.CFrame - v83.Position,
            Size = v83.Size,
            Color = v83.Color,
            Material = v83.Material,
            Reflectance = v83.Reflectance
        })
    end

    return t28
end

local function burstModelShards(p44, p45, p46, p47) -- line: 540
    -- upvalues: RunService (copy)
    local t30 = {}

    for _, v84 in ipairs(p45) do
        local v85 = p46 + v84.Offset
        local Offset = v84.Offset

        if Offset.Magnitude < 0.1 then
            Offset = Vector3.new(math.random() - 0.5, math.random(), math.random() - 0.5)
        end

        local Unit2 = (Offset.Unit + Vector3.new((math.random() - 0.5) * 1.2, 0.2 + math.random() * 0.4, (math.random() - 0.5) * 1.2)).Unit
        local Part = Instance.new("Part")

        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Material = v84.Material
        Part.Color = v84.Color
        Part.Reflectance = v84.Reflectance
        Part.Size = Vector3.new(math.max(v84.Size.X * (0.3 + math.random() * 0.45), 0.1), math.max(v84.Size.Y * (0.3 + math.random() * 0.45), 0.1), (math.max(v84.Size.Z * (0.3 + math.random() * 0.45), 0.1)))
        Part.CFrame = CFrame.new(v85) * v84.Rotation
        Part.Parent = p44
        table.insert(t30, {
            Part = Part,
            Origin = v85,
            Rotation = v84.Rotation,
            Velocity = Unit2 * (11 + math.random() * 14) * math.sqrt(p47),
            Spin = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5).Unit * (7 + math.random() * 12),
            Life = 0.85 + math.random() * 0.5
        })
    end

    if #t30 == 0 then
        return
    end

    local n1 = 0
    local connection

    connection = RunService.Heartbeat:Connect(function(p48) -- line: 589
        -- upvalues: t30 (copy), n1 (ref), connection (ref)
        n1 += p48

        local v101 = false

        for _, v102 in ipairs(t30) do
            local Part = v102.Part

            if Part.Parent then
                if n1 >= v102.Life then
                    Part:Destroy()
                else
                    local v104 = n1
                    local v107 = v102.Origin + v102.Velocity * v104 - Vector3.new(0, v104 * 31 * v104, 0)

                    Part.CFrame = CFrame.new(v107) * CFrame.Angles(v102.Spin.X * v104, v102.Spin.Y * v104, v102.Spin.Z * v104) * v102.Rotation

                    local v108 = (v104 / v102.Life - 0.5) * 2

                    v101 = true
                    Part.Transparency = math.max(v108, 0)
                end
            end
        end

        if not v101 then
            connection:Disconnect()
        end
    end)
end

local self = setmetatable({}, {
    __mode = "k"
})

local function drawFromBag(p49) -- line: 621
    -- upvalues: self (copy)
    if #p49 == 0 then
        return nil
    end

    local v110 = self[p49]

    if not v110 then
        v110 = {
            Last = nil,
            Left = {}
        }
        self[p49] = v110
    end

    if #v110.Left == 0 then
        table.move(p49, 1, #p49, 1, v110.Left)
    end

    local v111 = math.random(1, #v110.Left)

    if v110.Left[v111] == v110.Last and #v110.Left > 1 then
        v111 = v111 % #v110.Left + 1
    end

    v110.Last = table.remove(v110.Left, v111)

    return v110.Last
end

local function resolveSound(p50) -- line: 642
    -- upvalues: SoundService (copy)
    if typeof(p50) == "Instance" then
        return if p50:IsA("Sound") and p50 then p50 else nil
    end

    if type(p50) ~= "string" or p50 == "" then
        return nil
    end

    if string.sub(p50, 1, 8) == "rbxasset" then
        return p50
    end

    local v112 = SoundService

    for _, v113 in ipairs(string.split(p50, ".")) do
        v112 = v112 and v112:FindFirstChild(v113)
    end

    return if v112 and v112:IsA("Sound") then v112 else nil
end

local function playRole(p51, p52, p53, p54, p55) -- line: 662
    -- upvalues: Debris (copy), SoundService (copy), t21 (copy), t22 (copy), t23 (copy), t24 (copy), drawFromBag (copy), resolveSound (copy)
    local v114 = p51.Sounds[p52]

    if v114 == nil then
        v114 = t21[p52]
    end

    if type(v114) == "table" then
        v114 = drawFromBag(v114)
    end

    local v115 = resolveSound(v114)

    if not v115 then
        return nil
    end

    local SoundParent = p51.SoundParent
    local Part = Instance.new("Part")

    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(p53)
    Part.Parent = SoundParent
    Part.Name = "CrackSound"
    Part.CastShadow = false

    local v116

    if typeof(v115) == "Instance" then
        v116 = v115:Clone()
        v116.Volume = v115.Volume * p54
        v116.PlaybackSpeed = v115.PlaybackSpeed * p55
    else
        v116 = Instance.new("Sound")
        v116.SoundId = v115
        v116.SoundGroup = SoundService:FindFirstChild("SFX")
        v116.Volume = p54 * 0.6 * 2
        v116.PlaybackSpeed = p55

        local v117 = t24[p52] and t23 or t22

        v116.RollOffMode = v117[1]
        v116.RollOffMinDistance = v117[2]
        v116.RollOffMaxDistance = v117[3]
    end

    v116.Looped = false
    v116.Parent = Part
    v116:Play()
    v116.Ended:Once(function() -- line: 698
        -- upvalues: Part (copy)
        Part:Destroy()
    end)
    Debris:AddItem(Part, 12)

    return v116
end

local function partVolume(p56) -- line: 709
    return p56.Size.X * p56.Size.Y * p56.Size.Z
end

local function collectShellPieces(p57, p58, p59) -- line: 716
    local t34 = {}
    local t35 = {}
    local t36 = {}

    for _, descendant in ipairs(p57:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 and descendant.Parent then
            table.insert(t34, descendant)

            if string.match(descendant.Name, "^Shell%d+$") then
                table.insert(t35, descendant)
            else
                table.insert(t36, descendant)
            end
        end
    end

    if #t35 == 0 then
        local t37 = {}

        for _, v118 in ipairs(t34) do
            local v121 = math.clamp(math.floor(p58:PointToObjectSpace(v118.Position).Y / math.max(p59, 0.01) * 7), 0, 6)
            local v122 = t37[v121]

            if not v122 or v118.Size.X * v118.Size.Y * v118.Size.Z > v122.Size.X * v122.Size.Y * v122.Size.Z then
                t37[v121] = v118
            end
        end

        local t38 = {}

        for _, v123 in pairs(t37) do
            t38[v123] = true
        end

        t35 = {}
        t36 = {}

        for _, v124 in ipairs(t34) do
            table.insert(t38[v124] and t35 or t36, v124)
        end
    end

    table.sort(t35, function(p60, p61) -- line: 749
        return p60.Position.Y < p61.Position.Y
    end)

    local t39 = {}

    for _, v126 in ipairs(t35) do
        table.insert(t39, {
            Parts = { v126 },
            Radius = math.max(v126.Size.X, v126.Size.Z) * 0.5,
            Thickness = v126.Size.Y
        })
    end

    if #t39 ~= 0 then
        for _, v127 in ipairs(t36) do
            local v128, v129

            for _, v130 in ipairs(t39) do
                local v132 = math.abs(v127.Position.Y - v130.Parts[1].Position.Y)

                if not v129 or v132 < v129 then
                    v129 = v132
                    v128 = v130
                end
            end

            table.insert(v128.Parts, v127)
        end
    end

    return t39
end

local function playShellFracture(p62, p63, p64, p65, p66, p67) -- line: 779
    -- upvalues: Debris (copy), TweenService (copy), t13 (copy), t14 (copy), t15 (copy), t16 (copy), t17 (copy), t18 (copy), t19 (copy), v1 (copy), v3 (copy), styleEmitter (copy), playRole (copy)
    local v133 = #p63

    if v133 == 0 then
        return
    end

    local Egg, Base = p62.Egg, p62.Base
    local v134 = p64.Y * p65

    for _, v135 in ipairs(p63) do
        v135.Local = {}

        for _, v136 in ipairs(v135.Parts) do
            table.insert(v135.Local, {
                Part = v136,
                CF = Base:ToObjectSpace(v136.CFrame)
            })
        end

        v135.CentreY = Base:ToObjectSpace(v135.Parts[1].CFrame).Position.Y

        local v137 = math.random() * 3.141592653589793 * 2

        v135.Slide = Vector3.new(math.cos(v137), 0, (math.sin(v137)))
        v135.SlideBy = (t17[1] + math.random() * t17[2]) * v134
        v135.TiltAxis = Vector3.new(-v135.Slide.Z, 0, v135.Slide.X)
        v135.Tilt = math.rad(t18[1] + math.random() * t18[2])
    end

    local v145 = math.clamp(v133 - math.random(1, 3), 1, (math.max(v133 - 1, 1)))
    local t42 = {}

    for i = 1, v133 - 1 do
        t42[i] = (t15[1] + math.random() * t15[2]) * v134
    end

    if v133 > 1 then
        t42[v145] = (t16[1] + math.random() * t16[2]) * v134
    end

    for v146, v147 in ipairs(p63) do
        v147.Cap = v145 < v146
    end

    local v148 = v145 - 1
    local n2 = 0

    for i = 1, v148 do
        n2 += t42[i]
    end

    local v149 = math.random() * 3.141592653589793 * 2
    local v152 = Vector3.new(math.cos(v149), 0, (math.sin(v149)))
    local v154 = math.rad(t19[1] + math.random() * t19[2])
    local v155 = if v133 > 1 then (p63[v145].CentreY + p63[math.min(v145 + 1, v133)].CentreY) * 0.5 or p63[1].CentreY else p63[1].CentreY
    local Folder = p62.Folder
    local v157 = Base:PointToWorldSpace((Vector3.new(0, v155, 0)))
    local Part = Instance.new("Part")

    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(v157)
    Part.Parent = Folder

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local v158 = styleEmitter(Attachment, {
        Texture = "rbxassetid://10439119562",
        Drag = 5,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Lifetime = NumberRange.new(0.25, 0.45),
        Speed = NumberRange.new(6 * p65, 13 * p65),
        Spread = Vector2.new(24, 24),
        Squash = NumberSequence.new(-0.3, 2),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.3, 0.26 * v134),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Color = ColorSequence.new(v1, v3)
    })

    playRole(p62, "Strain", p62.RestMid, 0.55, 0.5)

    local elapsed = os.clock()
    local v159 = math.random() * 100
    local n3 = 0

    while Egg.Parent do
        local v160 = (os.clock() - elapsed) / p62.TimeScale

        if v160 >= 0.6900000000000001 then
            break
        end

        local v161, v162

        if v160 < 0.52 then
            local v163 = #t13
            local n4 = 1

            for i = v163, 1, -1 do
                if t13[i] * 0.52 <= v160 then
                    n4 = i
                    break
                end
            end

            if n3 < n4 then
                n3 = n4

                local v164 = n4 == 1 and math.random(1, (math.max(v133 - 1, 1))) or v145
                local v166 = Base:PointToWorldSpace((Vector3.new(0, p63[v164].CentreY, 0)))
                local v167 = math.random() * 3.141592653589793 * 2
                local v170 = Vector3.new(math.cos(v167), 0, (math.sin(v167)))

                p67.WorldCFrame = CFrame.fromMatrix(v166 + v170 * p63[v164].Radius, v170:Cross((Vector3.new(0, 1, 0))).Unit, v170)
                p66:Emit(n4 * 4 + 7)
                playRole(p62, "Lurch", v166, 0.7, 0.98 - n4 * 0.06)
                Part.CFrame = CFrame.new(Base:PointToWorldSpace((Vector3.new(0, v155 + n2, 0))))
                v158:Emit(n4 * 3 + 3)
            end

            local v172 = if n4 == 1 then 0 else t14[n4 - 1]
            local v173 = (v160 - t13[n4] * 0.52) / 0.14
            local v174 = t14[n4] - v172
            local Back = Enum.EasingStyle.Back
            local Out = Enum.EasingDirection.Out

            v162 = v172 + v174 * TweenService:GetValue(math.clamp(v173, 0, 1), Back, Out)
            v161 = 0.004 + 0.013 * v162
        else
            local v175 = (v160 - 0.52) / 0.17
            local Quad = Enum.EasingStyle.Quad
            local In = Enum.EasingDirection.In

            v162 = 1 - 0.22 * TweenService:GetValue(math.clamp(v175, 0, 1), Quad, In)
            v161 = math.clamp(v175, 0, 1) * 0.022 + 0.017
        end

        local Angles = CFrame.Angles
        local v176 = 0.5 * v161
        local v177 = v160 * 70
        local v183 = v176 * (math.sin(v177 + v159) * 0.5 + math.sin(v177 * 1.73 + v159 * 2.1) * 0.3 + math.sin(v177 * 2.61 + v159 * 3.7) * 0.2)
        local v184 = 0.2 * v161
        local v185 = v160 * 60
        local v186 = v159 + 5
        local v192 = v184 * (math.sin(v185 + v186) * 0.5 + math.sin(v185 * 1.73 + v186 * 2.1) * 0.3 + math.sin(v185 * 2.61 + v186 * 3.7) * 0.2)
        local v193 = 0.5 * v161
        local v194 = v160 * 79
        local v195 = v159 + 11
        local v201 = Base * Angles(v183, v192, v193 * (math.sin(v194 + v195) * 0.5 + math.sin(v194 * 1.73 + v195 * 2.1) * 0.3 + math.sin(v194 * 2.61 + v195 * 3.7) * 0.2))
        local n5 = 0

        for v202, v203 in ipairs(p63) do
            local v204 = CFrame.new(0, v203.CentreY, 0)
            local v207 = CFrame.new(v203.Slide * (v203.SlideBy * v162) + Vector3.new(0, n5 * v162, 0)) * v204 * CFrame.fromAxisAngle(v203.TiltAxis, v203.Tilt * v162) * v204:Inverse()

            if v145 < v202 then
                local v208 = CFrame.new(0, v155, 0)

                v207 = v208 * CFrame.fromAxisAngle(v152, v154 * v162) * v208:Inverse() * v207
            end

            for _, v209 in ipairs(v203.Local) do
                v209.Part.CFrame = v201 * v207 * v209.CF
            end

            if v202 <= v133 - 1 then
                n5 += t42[v202]
            end
        end

        task.wait()
    end

    Debris:AddItem(Part, 1.2)
end

local function burstShellPieces(p68, p69, p70, p71, p72) -- line: 927
    -- upvalues: RunService (copy)
    local t43 = {}

    for _, v210 in ipairs(p69) do
        local v211 = v210.Parts[1]

        if v211.Parent then
            local Position = v211.Position
            local v212 = CFrame.new(Position)
            local t44 = {}

            for _, v213 in ipairs(v210.Parts) do
                if v213.Parent then
                    table.insert(t44, {
                        Part = v213,
                        CF = v212:ToObjectSpace(v213.CFrame),
                        Base = v213.Transparency
                    })
                    v213.CanCollide = false
                    v213.CanQuery = false
                    v213.CanTouch = false
                    v213.Parent = p68
                end
            end

            local v215 = math.clamp((Position.Y - p70) / math.max(p71, 0.1), 0, 1)
            local v216 = if v210.Cap then 1 else 0

            table.insert(t43, {
                Bounces = 0,
                Settle = nil,
                Rel = t44,
                Position = Position,
                Velocity = ((v210.Slide or Vector3.new(1, 0, 0)) * (0.8 + math.random() * 0.5 - 0.3 * v216) + Vector3.new(0, v215 * 1.3 + -0.2 + 0.9 * v216, 0)).Unit * (5 + math.random() * 4.2) * (1 + 0.3 * v216) * 2.2 * math.sqrt(p72),
                Spin = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5).Unit * (3 + math.random() * 6 + 5 * v216),
                Rotation = CFrame.new(),
                RestY = p70 + v210.Thickness * 0.5,
                Life = 0.62 + math.random() * 0.34
            })
        end
    end

    if #t43 == 0 then
        return
    end

    local n6 = 0
    local connection

    connection = RunService.Heartbeat:Connect(function(p73) -- line: 972
        -- upvalues: t43 (copy), n6 (ref), connection (ref)
        local v222 = math.min(p73, 0.05)

        n6 += v222

        local v223 = false

        for _, v224 in ipairs(t43) do
            if v224.Rel[1].Part.Parent then
                if n6 >= v224.Life then
                    for _, v226 in ipairs(v224.Rel) do
                        v226.Part:Destroy()
                    end
                else
                    local Settle = v224.Settle

                    if Settle then
                        local v228 = n6
                        local v229 = math.min((v228 - Settle.Start) / 0.16, 1)

                        v224.Position += Settle.Slide * v222 * (1 - v229)
                        v224.Rotation = Settle.From:Lerp(Settle.To, 1 - (1 - v229) ^ 3)
                    else
                        v224.Velocity = v224.Velocity - Vector3.new(0, 62 * v222, 0)
                        v224.Position += v224.Velocity * v222

                        local Magnitude = v224.Spin.Magnitude

                        if Magnitude > 0.001 then
                            v224.Rotation = CFrame.fromAxisAngle(v224.Spin / Magnitude, Magnitude * v222) * v224.Rotation
                        end

                        if v224.Position.Y <= v224.RestY and v224.Velocity.Y < 0 then
                            v224.Position = Vector3.new(v224.Position.X, v224.RestY, v224.Position.Z)
                            v224.Bounces += 1

                            if v224.Bounces >= 2 or v224.Velocity.Y > -4 then
                                local LookVector = v224.Rotation.LookVector
                                local v233 = math.atan2(-LookVector.X, -LookVector.Z)

                                v224.Settle = {
                                    Start = n6,
                                    From = v224.Rotation,
                                    To = CFrame.Angles(0, v233, 0),
                                    Slide = Vector3.new(v224.Velocity.X, 0, v224.Velocity.Z) * 0.35
                                }
                            else
                                v224.Velocity = Vector3.new(v224.Velocity.X * 0.55, -v224.Velocity.Y * 0.3, v224.Velocity.Z * 0.55)
                                v224.Spin *= 0.4
                            end
                        end
                    end

                    local v238 = CFrame.new(v224.Position) * v224.Rotation
                    local v240 = n6
                    local v241 = math.max((v240 / v224.Life - 0.55) / 0.45, 0)

                    v223 = true

                    for _, v242 in ipairs(v224.Rel) do
                        v242.Part.CFrame = v238 * v242.CF
                        v242.Part.Transparency = v242.Base + (1 - v242.Base) * v241
                    end
                end
            end
        end

        if not v223 then
            connection:Disconnect()
        end
    end)
end

local function playSequence(p74) -- line: 1035
    -- upvalues: Debris (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), t7 (copy), t8 (copy), t9 (copy), t10 (copy), t11 (copy), t12 (copy), v1 (copy), v3 (copy), stepSpring (copy), flattenSnapshot (copy), applySpread (copy), styleEmitter (copy), shellColorOf (copy), shellSurfacePoint (copy), groundPulse (copy), houseBurst (copy), snapshotModelParts (copy), burstModelShards (copy), playRole (copy), collectShellPieces (copy), playShellFracture (copy), burstShellPieces (copy)
    local Egg, Base, TimeScale, Folder = p74.Egg, p74.Base, p74.TimeScale, p74.Folder
    local Box = p74.Box
    local BasePosition = Base.Position
    local v244 = math.max(Box.Y / 2.6, 0.05)
    local v245 = shellColorOf(Egg)
    local v246 = p74.Tint or v245
    local v247 = flattenSnapshot(Egg, Base)

    playRole(p74, "Shake", p74.RestMid, 1, 1)

    local Part = Instance.new("Part")

    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(BasePosition)
    Part.Parent = Folder

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local v248 = styleEmitter(Attachment, {
        Texture = "rbxassetid://8068783649",
        Drag = 2,
        Acceleration = Vector3.new(0, -14, 0),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(2.5, 5.5),
        Spread = Vector2.new(55, 55),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-240, 240),
        Size = NumberSequence.new(math.sqrt(v244) * 0.18, 0),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.3),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Color = ColorSequence.new(v245:Lerp(v3, 0.25))
    })
    local v249 = styleEmitter(Attachment, {
        Lifetime = NumberRange.new(0.36),
        Speed = NumberRange.new(0),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.5 * Box.Y),
            NumberSequenceKeypoint.new(0.4, 0.95 * Box.Y),
            NumberSequenceKeypoint.new(1, 0.6 * Box.Y)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.62),
            NumberSequenceKeypoint.new(0.5, 0.7),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Color = ColorSequence.new(v1)
    })

    v249.ZOffset = 0.3

    local v250 = BasePosition + Vector3.new(0, 0.08, 0)
    local Part2 = Instance.new("Part")

    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.Transparency = 1
    Part2.Size = Vector3.new(0.2, 0.2, 0.2)
    Part2.CFrame = CFrame.new(v250)
    Part2.Parent = Folder

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Parent = Part2

    local v251 = math.max(Box.X, Box.Z)
    local v252 = styleEmitter(Attachment2, {
        Texture = "rbxassetid://10176632695",
        LightEmission = 0.8,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Lifetime = NumberRange.new(0.5),
        Speed = NumberRange.new(0),
        Rotation = NumberRange.new(0, 360),
        Size = NumberSequence.new(v251 * 1.5, v251 * 2.4),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.72),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Color = ColorSequence.new(v1)
    })

    v252.ZOffset = -1

    local v253 = styleEmitter(Attachment2, {
        Texture = "rbxassetid://8068783649",
        Drag = 2,
        Acceleration = Vector3.new(0, -12, 0),
        Lifetime = NumberRange.new(0.4, 0.7),
        Speed = NumberRange.new(2, 4.5),
        Spread = Vector2.new(85, 85),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-200, 200),
        Size = NumberSequence.new(math.sqrt(v244) * 0.14, 0),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.35),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Color = ColorSequence.new(v245:Lerp(v3, 0.2))
    })
    local v254 = math.random() * 100
    local v255 = math.random() * 3.141592653589793 * 2
    local elapsed = os.clock()
    local n7 = 0
    local n8 = 0
    local n9 = 0
    local n10 = 0
    local n11 = 0
    local n12 = 0
    local n13 = 0
    local n14 = 0
    local n15 = 0
    local n16 = 1
    local n17 = 1
    local n18 = 0
    local v256 = false
    local v257 = false
    local n19 = 1
    local elapsed2 = elapsed

    while Egg.Parent do
        local elapsed3 = os.clock()
        local v258 = (elapsed3 - elapsed) / TimeScale

        if v258 >= 3.4299999999999997 then
            break
        end

        local v259 = elapsed3 - elapsed2

        elapsed2 = elapsed3

        local v260 = math.min(v259, 0.05) / TimeScale
        local t48 = t9
        local v263
        local v261 = v256
        local v262 = n8

        if v258 < 0.2 then
            v263 = -0.13
            t48 = t2
        else
            if not v256 then
                v262 = n8 + 4.5
                v261 = true
            end

            v263 = 0
        end

        local v264 = t3[n16]
        local v265

        if v264 and v264[1] <= v258 then
            v255 += 3.141592653589793 + (math.random() - 0.5) * 1.2
            n11 += math.cos(v255) * 2 * v264[2]
            n12 += math.sin(v255) * 2 * v264[2]
            v265 = v262 - 1.8 * v264[2]
            playRole(p74, "Knock", p74.RestMid, 0.5, n16 * 0.08 + 0.42)
            n16 += 1
        else
            v265 = v262
        end

        if not v257 and v258 >= 0.8799999999999999 then
            v257 = true
            playRole(p74, "Grow", p74.RestMid, 1, 1)
        end

        local t49, v269, v271, v272
        local v266 = v265
        local v267 = v263
        local v268 = n14
        local v270 = n18

        if v258 >= 1.18 then
            local v273 = (v258 - 1.18) / 2.25
            local v274 = v273 ^ 1.3

            v272 = v274 * 0.5 * v274 * (3 - v274 * 2) + 1

            if v258 >= 3.2699999999999996 then
                v267 = -0.03
                t49 = t12
                v269 = 70
            else
                local v275 = n18 + v260

                if t4[1] + (t4[2] - t4[1]) * v273 <= v275 then
                    local v276 = n14 + (t5[1] + t5[2] * v273)
                    local v277 = v265 - (t6[1] + t6[2] * v273)

                    if v273 > 0.3 then
                        v252:Emit(1)
                    end

                    if n17 > 2 then
                        v249:Emit(1)
                    end

                    if v273 > 0.62 then
                        v253:Emit(math.floor(v273 * 4) + 3)
                        playRole(p74, "Heartbeat", p74.RestMid, 0.32, 0.5)
                    end

                    v266 = v277
                    v268 = v276
                    v270 = 0
                else
                    v270 = v275
                end

                t49 = t10
                v269 = 45
            end

            v271 = v273
        else
            v272 = n19
            v271 = 0
            t49 = t10
            v269 = 45
        end

        n7, n8 = stepSpring(n7, v266, v267, t48, v260)
        n9, n11 = stepSpring(n9, n11, 0, t49, v260)
        n10, n12 = stepSpring(n10, n12, 0, t49, v260)
        n13, n14 = stepSpring(n13, v268, 0, t11, v260)
        n15 += v260 * v269

        local v279 = if v258 >= 3.2699999999999996 then 0.006108652381980153 else t8[1] * math.min(v258 / 1.18, 1) + t8[2] * v271 * v271
        local Angles = CFrame.Angles
        local v287 = n9 + v279 * (math.sin(n15 + v254) * 0.5 + math.sin(n15 * 1.73 + v254 * 2.1) * 0.3 + math.sin(n15 * 2.61 + v254 * 3.7) * 0.2)
        local v288 = n15 * 1.13
        local v289 = v254 + 17
        local v295 = Base * Angles(v287, 0, n10 + v279 * (math.sin(v288 + v289) * 0.5 + math.sin(v288 * 1.73 + v289 * 2.1) * 0.3 + math.sin(v288 * 2.61 + v289 * 3.7) * 0.2))
        local v296 = v272 * (n13 + 1)
        local v298 = 1 / math.sqrt(n7 + 1)

        applySpread(v247, v295, Vector3.new(v298, n7 + 1, v298) * v296)

        if n17 <= #t7 and t7[n17] <= v271 then
            local v300, v301 = shellSurfacePoint(v295, Box, v296)

            Attachment.WorldCFrame = CFrame.fromMatrix(v300, v301:Cross((Vector3.new(0, 1, 0))).Unit, v301)
            v248:Emit(n17 + 4)
            v249:Emit(1)
            playRole(p74, "Crack", v300, 0.55, n17 * 0.05 + 0.92)

            local v302 = Base:VectorToObjectSpace(v301)

            n11 += v302.Z * 1
            n12 -= v302.X * 1
            n8 -= 0.6
            n14 += t5[1]
            n17 += 1
        end

        task.wait()
        n18 = v270
        v256 = v261
        n19 = v272
    end

    local v303 = collectShellPieces(Egg, Base, Box.Y)

    playShellFracture(p74, v303, Box, n19, v248, Attachment)

    local v304 = Box.Y * n19
    local v306 = BasePosition + Vector3.new(0, v304 * 0.5, 0)

    p74.Burst = v306

    local v307 = snapshotModelParts(Egg, v306, 12)

    playRole(p74, "Explosion", v306, 1, 1)
    playRole(p74, "BurstCrack", v306, 0.8, 0.85)
    houseBurst(Folder, v306, v304, 1.2, v246, true)
    burstModelShards(Folder, v307, v306, v244)
    groundPulse(Folder, BasePosition, v244 * 3 + 5, v246, 0.5, 0.3)
    styleEmitter(Attachment2, {
        Acceleration = Vector3.new(0, 2.5, 0),
        Drag = 1,
        LightEmission = 0.3,
        Lifetime = NumberRange.new(0.9, 1.4),
        Speed = NumberRange.new(1.5, 3),
        Spread = Vector2.new(40, 40),
        Size = NumberSequence.new(v244 * 0.7, v244 * 2),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.74),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Color = ColorSequence.new(v246:Lerp(v3, 0.5))
    }):Emit(8)
    Debris:AddItem(Part, 1.2)
    Debris:AddItem(Part2, 1.8)

    for _, descendant in ipairs(Egg:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false
        end
    end

    burstShellPieces(Folder, v303, BasePosition.Y, v304, v244)
    Debris:AddItem(Egg, 0.5)

    return v306
end

function t1.Play(p75, p76, p77) -- line: 1299
    -- upvalues: Debris (copy), measureInFrame (copy), playSequence (copy)
    local v308 = if type(p77) ~= "table" or not p77 then {} else p77
    local v309 = typeof(p75) == "Instance" and p75:IsA("Model")
    local v310

    if typeof(p76) == "CFrame" then
        v310 = p76
    else
        if not v309 then
            return (Vector3.new(0, 0, 0))
        end

        v310 = p75:GetPivot()
    end

    if not (v309 and p75.Parent) then
        return v310.Position
    end

    local v311 = measureInFrame(p75, v310)

    if not v311 then
        return v310.Position
    end

    local v312 = tonumber(v308.TimeScale) or 1

    if v312 <= 0 then
        v312 = 1
    end

    local Parent2 = typeof(v308.Parent) == "Instance" and v308.Parent or workspace
    local Folder = Instance.new("Folder")

    Folder.Name = "CrackFX"
    Folder.Parent = Parent2

    local t50 = {
        Burst = nil,
        Egg = p75,
        Base = v310,
        Box = v311,
        RestMid = v310.Position + Vector3.new(0, v311.Y * 0.5, 0),
        TimeScale = v312,
        Folder = Folder,
        SoundParent = Parent2,
        Sounds = type(v308.Sounds) == "table" and v308.Sounds or {},
        Tint = typeof(v308.Tint) == "Color3" and v308.Tint or nil
    }
    local ok, result = pcall(playSequence, t50)

    Debris:AddItem(Folder, 3)

    if ok then
        return result
    end

    warn(string.format("[CrackSequence] %s", (tostring(result))))

    return t50.Burst or t50.RestMid
end

return t1
