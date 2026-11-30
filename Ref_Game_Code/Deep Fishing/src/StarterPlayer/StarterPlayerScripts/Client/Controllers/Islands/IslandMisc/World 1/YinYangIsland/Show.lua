-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local t1 = {}

t1.__index = t1
t1.Times = {
    Yin = 1.6,
    Yang = 3.3,
    Fly = 5,
    Dance = 7.4,
    Breath = 10,
    Merge = 10.6,
    Dive = 14,
    End = 15.2,
    Done = 16.7
}

local t2 = {
    { 5, 20 },
    { 7.4, 8 },
    { 8.700000000000001, 6 },
    { 9.600000000000001, 3.4 },
    { 10, 1.3 },
    { 10.6, 0.3 }
}
local t3 = {
    { 5, 0.75 },
    { 7.4, 1.5 },
    { 8.700000000000001, 3.2 },
    { 9.600000000000001, 6.5 },
    { 10, 10 },
    { 10.6, 1.4 }
}
local t4 = {
    { 5, 0 },
    { 7.4, 0.18 },
    { 8.700000000000001, 0.42 },
    { 10, 1 },
    { 10.6, 1 }
}
local t5 = {
    { 0, 0.12 },
    { 5, 0.3 },
    { 7.4, 1.4 },
    { 10, 7 },
    { 10.6, 7 },
    { 11.1, 1.1 },
    { 14, 0.5 },
    { 16.7, 0.12 }
}
local t6 = {
    { 0, -0.18 },
    { 7.4, -1.6 },
    { 10, -9 },
    { 11.1, -1.2 },
    { 14, -0.6 },
    { 16.7, -0.18 }
}
local v1 = Color3.fromRGB(118, 104, 220)
local v2 = Color3.fromRGB(196, 132, 48)
local t7 = {
    { 0, 1 },
    { 1.6, 0.72 },
    { 7.4, 0.3 },
    { 10.6, 0 },
    { 12.1, 0.45 },
    { 14.6, 1 }
}
local t8 = {
    { 0, 0.3 },
    { 7.4, 1.2 },
    { 10.6, 9 },
    { 11.2, 0.7 }
}
local t9 = {
    { 6, 1 },
    { 7.4, 0.55 },
    { 10, 0.1 },
    { 10.6, 0 },
    { 10.9, 1 }
}
local t10 = {
    { 6, 7.5 },
    { 7.4, 11 },
    { 10, 14 },
    { 10.6, 8.5 }
}
local t11 = {
    { 6, 1.5 },
    { 7.4, 3 },
    { 10, 11 },
    { 10.6, 16 }
}
local t12 = {
    Swirl = "rbxassetid://118502807327946",
    Ribbon = "rbxassetid://86231265356741",
    Floor = "rbxassetid://100407420578907",
    Wave = "rbxassetid://131956525958276",
    Ink = "rbxassetid://124691020584550",
    Burst = "rbxassetid://6967022163",
    Burst2 = "rbxassetid://2850138336",
    Ring = "rbxassetid://10176632695",
    Streak = "rbxassetid://10439119562",
    Sparkle = "rbxassetid://6490035152",
    Drop = "rbxassetid://16865903588",
    Rays = "rbxassetid://14050983225"
}

function t1.Sprites() -- line: 153
    -- upvalues: t12 (copy)
    local t13 = {}

    for _, v3 in pairs(t12) do
        table.insert(t13, v3)
    end

    return t13
end

local v4 = Color3.fromRGB(14, 14, 20)
local v5 = Color3.fromRGB(250, 246, 234)
local v6 = Color3.fromRGB(255, 204, 104)
local v7 = Color3.fromRGB(176, 166, 255)

local function keyed(p1, p2) -- line: 166
    -- upvalues: Smoothstep (copy)
    if p2 <= p1[1][1] then
        return p1[1][2]
    end

    for i = 2, #p1 do
        local v8 = p1[i - 1]
        local v9 = p1[i]

        if p2 < v9[1] then
            return v8[2] + (v9[2] - v8[2]) * Smoothstep((p2 - v8[1]) / (v9[1] - v8[1]))
        end
    end

    return p1[#p1][2]
end

local function backOut(p3) -- line: 179
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p3, 0, 1), Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

local function ghostPart(p4, p5, p6) -- line: 183
    local Part = Instance.new("Part")

    Part.Name = p5
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(p6)
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Parent = p4

    return Part
end

local function ns(p7) -- line: 197
    local t14 = {}

    for v10, v11 in ipairs(p7) do
        t14[v10] = NumberSequenceKeypoint.new(v11[1], v11[2], v11[3] or 0)
    end

    return NumberSequence.new(t14)
end

function t1:Emitter(p9, p10, p11) -- line: 205
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Name = p10
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false

    for v12, v13 in pairs(p11) do
        ParticleEmitter[v12] = v13
    end

    ParticleEmitter.Parent = p9

    if self.Env.AddEmitter then
        self.Env.AddEmitter(ParticleEmitter)
    end

    return ParticleEmitter
end

function t1.FlatBeam(_, p13, p14, p15, p16, p17) -- line: 221
    local Attachment = Instance.new("Attachment")

    Attachment.CFrame = CFrame.fromMatrix(Vector3.new(-p17, 0, 0), Vector3.new(1, 0, 0), (Vector3.new(0, 0, 1)))
    Attachment.Parent = p13

    local Attachment2 = Instance.new("Attachment")

    Attachment2.CFrame = CFrame.fromMatrix(Vector3.new(p17, 0, 0), Vector3.new(1, 0, 0), (Vector3.new(0, 0, 1)))
    Attachment2.Parent = p13

    local Beam = Instance.new("Beam")

    Beam.Attachment0 = Attachment
    Beam.Attachment1 = Attachment2
    Beam.FaceCamera = false
    Beam.Segments = 1
    Beam.Width0 = p17 * 2
    Beam.Width1 = p17 * 2
    Beam.Texture = p14
    Beam.TextureMode = Enum.TextureMode.Stretch
    Beam.TextureLength = 1
    Beam.LightEmission = p16
    Beam.LightInfluence = 0
    Beam.Color = ColorSequence.new(p15)
    Beam.Transparency = NumberSequence.new(1)
    Beam.Parent = p13

    return Beam, Attachment, Attachment2
end

local function setRadius(p18, p19, p20, p21) -- line: 246
    p19.Position = Vector3.new(-p21, 0, 0)
    p20.Position = Vector3.new(p21, 0, 0)
    p18.Width0 = math.abs(p21) * 2
    p18.Width1 = math.abs(p21) * 2
end

function t1:BuildFish(p23, p24) -- line: 253
    local v16 = self.Env.Build(p23, p24)

    if not v16 then
        return nil
    end

    local BoundingBox = v16:GetBoundingBox()
    local t15 = {
        Model = v16,
        Offset = v16:GetPivot():ToObjectSpace(BoundingBox).Position,
        Scale = v16:GetScale()
    }

    v16.Parent = self.Folder

    return t15
end

function t1.PoseFish(_, p26, p27, p28, p29, p30, p31) -- line: 268
    local v17 = CFrame.lookAt(Vector3.new(0, 0, 0), p28) * CFrame.Angles(0, p30, p29)

    p31 = p31 or 1
    p26.Model:PivotTo(CFrame.new(p27) * v17 * CFrame.new(-p26.Offset * p31))
end

function t1:AddTrail(p33, p34, p35, p36) -- line: 274
    -- upvalues: t12 (copy), ns (copy)
    local Folder = self.Folder
    local Position = p33.Model:GetPivot().Position
    local Part = Instance.new("Part")

    Part.Name = "TrailHost"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(Position)
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Parent = Folder

    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, 1, 0)
    Attachment.Parent = Part

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(-0, -1, -0, -0)
    Attachment2.Parent = Part

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.Lifetime = 1.1
    Trail.Texture = t12.Ribbon
    Trail.TextureMode = Enum.TextureMode.Stretch
    Trail.LightEmission = p36
    Trail.LightInfluence = 0
    Trail.FaceCamera = true
    Trail.MinLength = 0.05
    Trail.Color = ColorSequence.new(p34, p35)
    Trail.Transparency = ns({
        { 0, 0.05 },
        { 0.6, 0.35 },
        { 1, 1 }
    })
    Trail.WidthScale = ns({
        { 0, 1 },
        { 1, 0.15 }
    })
    Trail.Enabled = false
    Trail.Parent = Part
    p33.Ghost = Part
    p33.Trail = Trail
end

function t1:CollectIsland() -- line: 301
    -- upvalues: v1 (copy), v2 (copy)
    local Island = self.Env.Island
    local Plaza = Island:FindFirstChild("Plaza")

    self.DiscCentre = self.Env.DiscCentre
    self.DiscBase = CFrame.new(self.DiscCentre) * self.Env.Turn
    self.Cells = {}

    for _, v19 in ipairs(self.Env.Cells) do
        local Home = v19.Home
        local v20 = Vector3.new(0, Home.Position.Y, Home.Position.Z)

        table.insert(self.Cells, {
            Part = v19.Part,
            Home = Home,
            Direction = if v20.Magnitude > 0.2 then v20.Unit else Vector3.new(0, 0, 1),
            Reach = 12 + math.random() * 3,
            Depth = (math.random() - 0.5) * 3.5
        })
    end

    self.Teeth = self.Env.Teeth
    self.Inlays = {}

    for _, v21 in ipairs({ "TuskYin", "TuskYang" }) do
        local v22 = Plaza:FindFirstChild(v21)
        local t17 = {}

        for _, child in ipairs(v22:GetChildren()) do
            if child.Name == "Inlay" then
                table.insert(t17, child)
            end
        end

        table.sort(t17, function(p38, p39) -- line: 328
            return p38.Position.Y < p39.Position.Y
        end)

        for v23, v24 in ipairs(t17) do
            table.insert(self.Inlays, {
                On = false,
                Part = v24,
                At = 7.4 + (v23 - 1) / math.max(#t17 - 1, 1) * 3.1999999999999993,
                Color = v24.Color,
                Material = v24.Material,
                Lit = if v21 == "TuskYin" then v1 else v2
            })
        end
    end

    self.Seams = {}

    local SeamRoot = Island:FindFirstChild("FX"):FindFirstChild("SeamRoot")

    for _, v27 in ipairs({ "YangFlow", "YinFlow" }) do
        local v28 = SeamRoot:FindFirstChild(v27)
        local n1 = 0

        for _, child in ipairs(v28:GetChildren()) do
            if child:IsA("Beam") then
                n1 += 1
            end
        end

        for i = 1, n1 do
            local v29 = v28:FindFirstChild("B" .. i)

            if v29 then
                local Seams = self.Seams
                local t19 = {
                    On = false,
                    Beam = v29
                }
                local v30 = n1 - 1

                t19.At = (i - 1) / math.max(v30, 1) * 1.5
                t19.Width = v29.Width0
                t19.Speed = v29.TextureSpeed
                t19.Transparency = v29.Transparency
                table.insert(Seams, t19)
            end
        end
    end
end

function t1.new(p40) -- line: 368
    -- upvalues: t1 (copy), t12 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), ns (copy)
    local self = setmetatable({}, t1)

    self.Env = p40
    self.Clock = 0
    self.Finished = false
    self.Fired = {}
    self.Waves = {}
    self.Pillars = {}
    self:CollectIsland()

    local Folder = Instance.new("Folder")

    Folder.Name = "YinYangShow"
    Folder.Parent = p40.Parent or workspace
    self.Folder = Folder
    self.Centre = p40.Centre
    self.Merge = self.DiscCentre
    self.YinEye = p40.YinEye
    self.YangEye = p40.YangEye
    self.DiscAngle = p40.DiscAngle or 0
    self.RimAngle = p40.RimAngle or 0
    self.Theta = math.atan2(self.YinEye.Z - self.Centre.Z, self.YinEye.X - self.Centre.X)
    self.Yin = self:BuildFish(p40.Yin, 6)
    self.Yang = self:BuildFish(p40.Yang, 6)
    self.Result = self:BuildFish(p40.Result, 10)

    local v34 = CFrame.new(self.Centre - Vector3.new(0, 400, 0))

    for _, v35 in ipairs({
            self.Yin,
            self.Yang,
            self.Result
        }) do
        if v35 then
            v35.Model:PivotTo(v34)
        end
    end

    if self.Yin then
        p40.Aura(self.Yin.Model, p40.Yin.Data and p40.Yin.Data.Mutation)
        self:AddTrail(self.Yin, Color3.fromRGB(8, 8, 12), Color3.fromRGB(60, 50, 110), 0)
    end

    if self.Yang then
        p40.Aura(self.Yang.Model, p40.Yang.Data and p40.Yang.Data.Mutation)
        self:AddTrail(self.Yang, Color3.fromRGB(255, 250, 230), v6, 0.8)
    end

    local v36 = self.Centre + Vector3.new(0, 0.35, 0)
    local Part = Instance.new("Part")

    Part.Name = "Seal"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(v36)
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Parent = Folder
    self.SealHost = Part
    self.Seal = self:FlatBeam(Part, t12.Floor, Color3.new(1, 1, 1), 0, 8.2)
    self.SealAngle = 0

    local Merge = self.Merge
    local Part2 = Instance.new("Part")

    Part2.Name = "Swirl"
    Part2.Size = Vector3.new(0.2, 0.2, 0.2)
    Part2.CFrame = CFrame.new(Merge)
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.Transparency = 1
    Part2.Parent = Folder
    self.SwirlHost = Part2
    self.SwirlAngle = 0
    self.Swirls = {}

    for i = 1, 2 do
        local v37 = i == 1
        local Swirl = t12.Swirl
        local v39 = if v37 then v4 else v6
        local v38 = if v37 then 0 else 0.85
        local v40, v41, v42 = self:FlatBeam(Part2, Swirl, v39, v38, 8)

        table.insert(self.Swirls, {
            Beam = v40,
            A = v41,
            B = v42
        })
    end

    local Merge2 = self.Merge
    local Part3 = Instance.new("Part")

    Part3.Name = "MergeHost"
    Part3.Size = Vector3.new(0.2, 0.2, 0.2)
    Part3.CFrame = CFrame.new(Merge2)
    Part3.Anchored = true
    Part3.CanCollide = false
    Part3.CanQuery = false
    Part3.CanTouch = false
    Part3.Transparency = 1
    Part3.Parent = Folder
    Part3.Size = Vector3.new(4, 4, 4)
    self.MergeHost = Part3
    self.GatherInk = self:Emitter(Part3, "GatherInk", {
        LightEmission = 0,
        Rate = 50,
        FlipbookStartRandom = true,
        Texture = t12.Ink,
        Lifetime = NumberRange.new(0.8, 1.1),
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
        FlipbookMode = Enum.ParticleFlipbookMode.Loop,
        FlipbookFramerate = NumberRange.new(1, 2),
        Speed = NumberRange.new(11, 14),
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Rotation = NumberRange.new(0),
        Size = ns({
            { 0, 0.6 },
            { 0.6, 1.1, 0.25 },
            { 1, 0.1 }
        }),
        Squash = ns({
            { 0, -1 },
            { 1, -0.4 }
        }),
        Transparency = ns({
            { 0, 1 },
            { 0.2, 0.1 },
            { 1, 0.6 }
        }),
        Color = ColorSequence.new(v4)
    })
    self.GatherGold = self:Emitter(Part3, "GatherGold", {
        LightEmission = 1,
        Rate = 50,
        Texture = t12.Streak,
        Lifetime = NumberRange.new(0.8, 1.1),
        Speed = NumberRange.new(12, 15),
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Rotation = NumberRange.new(90),
        Size = ns({
            { 0, 0.15 },
            { 0.5, 0.9, 0.2 },
            { 1, 0 }
        }),
        Squash = ns({
            { 0, 1.6 },
            { 1, 1.6 }
        }),
        Transparency = ns({
            { 0, 1 },
            { 0.2, 0 },
            { 1, 0.4 }
        }),
        Color = ColorSequence.new(v5, v6)
    })
    Part3.Size = Vector3.new(18, 18, 18)

    local Merge3 = self.Merge
    local Part4 = Instance.new("Part")

    Part4.Name = "BurstHost"
    Part4.Size = Vector3.new(0.2, 0.2, 0.2)
    Part4.CFrame = CFrame.new(Merge3)
    Part4.Anchored = true
    Part4.CanCollide = false
    Part4.CanQuery = false
    Part4.CanTouch = false
    Part4.Transparency = 1
    Part4.Parent = Folder
    self.Flash1 = self:Emitter(Part4, "Flash1", {
        LightEmission = 1,
        Rate = 0,
        ZOffset = 4,
        Texture = t12.Burst,
        Lifetime = NumberRange.new(0.5),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(40, 60),
        Size = ns({
            { 0, 0 },
            { 0.2, 38 },
            { 1, 0 }
        }),
        Transparency = ns({
            { 0, 0 },
            { 1, 0.2 }
        }),
        Color = ColorSequence.new(v5, v6)
    })
    self.Flash2 = self:Emitter(Part4, "Flash2", {
        LightEmission = 0,
        Rate = 0,
        ZOffset = 3,
        Texture = t12.Burst2,
        Lifetime = NumberRange.new(0.45),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-50, -30),
        Size = ns({
            { 0, 0 },
            { 0.3, 27 },
            { 1, 13 }
        }),
        Transparency = ns({
            { 0, 0.25 },
            { 1, 1 }
        }),
        Color = ColorSequence.new(v4)
    })
    self.Shock = self:Emitter(Part4, "Shock", {
        LightEmission = 1,
        Rate = 0,
        ZOffset = 2,
        Texture = t12.Ring,
        Lifetime = NumberRange.new(0.8),
        Rotation = NumberRange.new(0, 360),
        Size = ns({
            { 0, 3 },
            { 1, 64 }
        }),
        Transparency = ns({
            { 0, 0 },
            { 1, 1 }
        }),
        Color = ColorSequence.new(v5, v6)
    })
    self.Strokes = self:Emitter(Part4, "Strokes", {
        LightEmission = 0,
        Rate = 0,
        FlipbookStartRandom = true,
        Drag = 3.2,
        Acceleration = Vector3.new(0, -7, 0),
        Texture = t12.Ink,
        Lifetime = NumberRange.new(0.8, 1.3),
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
        FlipbookMode = Enum.ParticleFlipbookMode.Loop,
        FlipbookFramerate = NumberRange.new(1, 2),
        Speed = NumberRange.new(24, 52),
        SpreadAngle = Vector2.new(180, 180),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Rotation = NumberRange.new(0),
        Size = ns({
            { 0, 1.3 },
            { 0.5, 2.4, 0.5 },
            { 1, 0.5 }
        }),
        Squash = ns({
            { 0, -1.2 },
            { 1, -0.5 }
        }),
        Transparency = ns({
            { 0, 0 },
            { 0.7, 0.15 },
            { 1, 1 }
        }),
        Color = ColorSequence.new(v4)
    })
    self.Sparks = self:Emitter(Part4, "Sparks", {
        LightEmission = 1,
        Rate = 0,
        Drag = 3.4,
        Acceleration = Vector3.new(0, -9, 0),
        Texture = t12.Streak,
        Lifetime = NumberRange.new(0.7, 1.4),
        Speed = NumberRange.new(30, 64),
        SpreadAngle = Vector2.new(180, 180),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Rotation = NumberRange.new(90),
        Size = ns({
            { 0, 1.1, 0.25 },
            { 1, 0 }
        }),
        Squash = ns({
            { 0, 1.4 },
            { 1, 1.4 }
        }),
        Transparency = ns({
            { 0, 0 },
            { 1, 0.5 }
        }),
        Color = ColorSequence.new(v5, v6)
    })
    self.Linger = self:Emitter(Part4, "Linger", {
        LightEmission = 0.8,
        Rate = 26,
        Drag = 1.6,
        Acceleration = Vector3.new(0, 1, 0),
        Texture = t12.Sparkle,
        Lifetime = NumberRange.new(1.4, 2.4),
        Speed = NumberRange.new(3, 7),
        SpreadAngle = Vector2.new(180, 180),
        Rotation = NumberRange.new(0, 360),
        Size = ns({
            { 0, 0 },
            { 0.2, 0.45, 0.1 },
            { 1, 0 }
        }),
        Transparency = ns({
            { 0, 0.1 },
            { 1, 0.5 }
        }),
        Color = ColorSequence.new(v5, v6)
    })
    self.YinSplash = self:Splash(self.YinEye, v5, v7)
    self.YangSplash = self:Splash(self.YangEye, v4, v6)

    return self
end

function t1:Splash(p42, p43, p44) -- line: 499
    -- upvalues: t12 (copy), ns (copy)
    local Folder = self.Folder
    local v43 = p42 + Vector3.new(0, 0.3, 0)
    local Part = Instance.new("Part")

    Part.Name = "Splash"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(v43)
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Parent = Folder

    local v44 = self:Emitter(Part, "Droplets", {
        LightEmission = 0,
        Rate = 0,
        Acceleration = Vector3.new(0, -22, 0),
        Texture = t12.Drop,
        Lifetime = NumberRange.new(0.7, 1.2),
        Speed = NumberRange.new(8, 15),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(28, 28),
        Rotation = NumberRange.new(0, 360),
        Size = ns({
            { 0, 0.55, 0.15 },
            { 1, 0.25 }
        }),
        Transparency = ns({
            { 0, 0 },
            { 1, 0.3 }
        }),
        Color = ColorSequence.new(p43)
    })
    local v45 = self:Emitter(Part, "Ring", {
        LightEmission = 0.7,
        Rate = 0,
        Texture = t12.Ring,
        Lifetime = NumberRange.new(0.7),
        Speed = NumberRange.new(0),
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Size = ns({
            { 0, 1 },
            { 1, 11 }
        }),
        Transparency = ns({
            { 0, 0.1 },
            { 1, 1 }
        }),
        Color = ColorSequence.new(p44)
    })

    v45.Speed = NumberRange.new(0.01)

    return {
        Droplets = v44,
        Ring = v45,
        Sparks = self:Emitter(Part, "Sparks", {
            LightEmission = 0.8,
            Rate = 0,
            Drag = 1.5,
            Texture = t12.Sparkle,
            Lifetime = NumberRange.new(0.8, 1.5),
            Speed = NumberRange.new(4, 10),
            SpreadAngle = Vector2.new(50, 50),
            EmissionDirection = Enum.NormalId.Top,
            Rotation = NumberRange.new(0, 360),
            Size = ns({
                { 0, 0.4, 0.1 },
                { 1, 0 }
            }),
            Transparency = ns({
                { 0, 0 },
                { 1, 0.4 }
            }),
            Color = ColorSequence.new(p44)
        })
    }
end

function t1.FireSplash(_, p46) -- line: 525
    p46.Droplets:Emit(30)
    p46.Ring:Emit(2)
    p46.Sparks:Emit(20)
end

function t1:SpawnPillar(p48, p49, p50) -- line: 531
    -- upvalues: t12 (copy), v6 (copy), v7 (copy), ns (copy)
    local Folder = self.Folder
    local Part = Instance.new("Part")

    Part.Name = "Pillar"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(p48)
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Parent = Folder

    local Attachment = Instance.new("Attachment")

    Attachment.CFrame = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(0, 1, 0), (Vector3.new(1, 0, 0)))
    Attachment.Parent = Part

    local Attachment2 = Instance.new("Attachment")

    Attachment2.CFrame = CFrame.fromMatrix(Vector3.new(0, 80, 0), Vector3.new(0, 1, 0), (Vector3.new(1, 0, 0)))
    Attachment2.Parent = Part

    local Beam = Instance.new("Beam")

    Beam.Attachment0 = Attachment
    Beam.Attachment1 = Attachment2
    Beam.FaceCamera = true
    Beam.Segments = 1
    Beam.Width0 = 0
    Beam.Width1 = 0
    Beam.Texture = t12.Rays
    Beam.TextureMode = Enum.TextureMode.Stretch
    Beam.TextureLength = 1
    Beam.TextureSpeed = 0
    Beam.LightEmission = 1
    Beam.LightInfluence = 0
    Beam.Color = ColorSequence.new(if p49 then v7 else v6)
    Beam.Transparency = ns({
        { 0, 0.05 },
        { 0.75, 0.2 },
        { 1, 1 }
    })
    Beam.Parent = Part
    table.insert(self.Pillars, {
        Beam = Beam,
        Born = self.Clock,
        Width = p50
    })
end

function t1:SpawnWave(p52, p53, p54) -- line: 558
    -- upvalues: t12 (copy)
    local Folder = self.Folder
    local v47 = Vector3.new(self.Centre.X, self.Env.SeaLevel + 0.4, self.Centre.Z)
    local Part = Instance.new("Part")

    Part.Name = "Wave"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(v47)
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Parent = Folder

    local v48, v49, v50 = self:FlatBeam(Part, t12.Wave, p52, p53, 34)

    v48.LightInfluence = 0
    table.insert(self.Waves, {
        Beam = v48,
        A = v49,
        B = v50,
        Born = self.Clock + p54
    })
end

function t1:Once(p56, p57) -- line: 565
    if not (p57 <= self.Clock) or self.Fired[p56] then
        return false
    end

    self.Fired[p56] = true

    return true
end

function t1:Sound(p59, p60, p61) -- line: 573
    if self.Env.Sound then
        self.Env.Sound(p59, p60, p61)
    end
end

function t1:StepRising(p63, p64, p65, p66) -- line: 579
    -- upvalues: TweenService (copy)
    local v51, v52, v53

    if not p63 or p66 < p65 or p66 >= 5 then
        return
    else
        v51 = (p66 - p65) / 1.5
        v52 = TweenService:GetValue(math.clamp(v51, 0, 1), Enum.EasingStyle.Back, Enum.EasingDirection.Out) * 9 + -4
        v53 = if v51 >= 1 then math.sin((p66 - p65) * 1.5) * 0.3 else 0
    end

    local v56 = p64 + Vector3.new(0, 1, 0) * (v52 + v53)
    local Unit = Vector3.new(p64.X - self.Centre.X, 0, p64.Z - self.Centre.Z).Unit

    self:PoseFish(p63, v56, (Vector3.new(-Unit.Z, 0, Unit.X) + Vector3.new(0, 1, 0) * math.max(1 - v51 * 1.2, 0) * 2.2).Unit, 0, math.sin(p66 * 9) * 0.19198621771937624 * math.max(1 - v51, 0.25))

    if p63.Ghost then
        p63.Ghost.CFrame = CFrame.new(v56)
    end
end

function t1:StepOrbit(p68, p69, p70) -- line: 597
    -- upvalues: t2 (copy), t3 (copy), t4 (copy), keyed (copy)
    if not p68 then
        return
    end

    local v65 = self.Theta + p69
    local v66 = keyed(t2, p70)
    local v67 = keyed(t4, p70)
    local v68 = self.YinEye.Y + 5
    local v69 = v68 + (self.Merge.Y - v68) * v67
    local v72 = Vector3.new(self.Centre.X + math.cos(v65) * v66, v69, self.Centre.Z + math.sin(v65) * v66)

    self:PoseFish(p68, v72, (Vector3.new(-math.sin(v65), 0, (math.cos(v65))) + Vector3.new(-math.cos(v65), 0, -math.sin(v65)) * 0.35).Unit, math.clamp(keyed(t3, p70) / 3, 0, 1) * 0.3839724354387525, math.sin(p70 * 9 * 1.3 + p69) * 0.19198621771937624)

    if p68.Ghost then
        p68.Ghost.CFrame = CFrame.new(v72)
    end
end

function t1:StepMonument(p72, p73) -- line: 617
    -- upvalues: Smoothstep (copy), t5 (copy), t6 (copy), keyed (copy)
    self.DiscAngle += keyed(t5, p72) * p73
    self.RimAngle += keyed(t6, p72) * p73

    local DiscBase = self.DiscBase
    local v81 = Smoothstep((p72 - 8.5) / 1.5)
    local v82 = if p72 >= 10.6 then 1 - (1 - math.clamp((p72 - 10.6) / 0.55, 0, 1)) ^ 3 else 0
    local v84 = Smoothstep((p72 - 14 - 0.3) / 2.2)
    local v85 = CFrame.Angles(self.DiscAngle, 0, 0)
    local v86 = CFrame.Angles(self.RimAngle, 0, 0)
    local t24 = {}
    local t25 = {}

    for _, v87 in ipairs(self.Cells) do
        local Home = v87.Home
        local v88 = v87.Direction * 3.6 * v81
        local v91 = (Home.Position + v88):Lerp(v87.Direction * v87.Reach + Vector3.new(v87.Depth, 0, 0), v82):Lerp(Home.Position, v84)

        table.insert(t24, v87.Part)
        table.insert(t25, DiscBase * v85 * CFrame.new(v91) * Home.Rotation)
    end

    local v93 = 1 + v82 * 0.75 * (1 - v84)

    for _, v94 in ipairs(self.Teeth) do
        table.insert(t24, v94.Part)
        table.insert(t25, DiscBase * v86 * CFrame.new(v94.Home.Position * v93) * v94.Home.Rotation)
    end

    workspace:BulkMoveTo(t24, t25, Enum.BulkMoveMode.FireCFrameChanged)
end

function t1:StepIsland(p75, p76) -- line: 647
    -- upvalues: Smoothstep (copy), t7 (copy), t8 (copy), t9 (copy), t10 (copy), t11 (copy), keyed (copy)
    for _, v96 in ipairs(self.Seams) do
        if not v96.On and v96.At <= p75 then
            v96.On = true
            v96.Beam.Enabled = true
            v96.Beam.Width0 = 2.4
            v96.Beam.Width1 = 2.4
            v96.Beam.TextureSpeed = 2.2
            v96.Beam.Transparency = NumberSequence.new(0)
        end
    end

    for _, v97 in ipairs(self.Inlays) do
        if v97.On then
            if v97.On and p75 >= 14.3 then
                v97.On = false
                v97.Part.Material = v97.Material
                v97.Part.Color = v97.Color
            end
        elseif v97.At <= p75 and p75 < 14 then
            v97.On = true
            v97.Part.Material = Enum.Material.Neon
            v97.Part.Color = v97.Lit
        elseif v97.On and p75 >= 14.3 then
            v97.On = false
            v97.Part.Material = v97.Material
            v97.Part.Color = v97.Color
        end
    end

    self.SealAngle += keyed(t8, p75) * p76
    self.SealHost.CFrame = CFrame.new(self.Centre + Vector3.new(0, 0.35, 0)) * CFrame.Angles(0, self.SealAngle, 0)
    self.Seal.Transparency = NumberSequence.new((keyed(t7, p75)))
    self.SwirlAngle += keyed(t11, p75) * p76
    self.SwirlHost.CFrame = CFrame.new(self.Merge) * CFrame.Angles(0.17453292519943295, self.SwirlAngle, 0)

    local v98 = keyed(t9, p75)
    local v99 = keyed(t10, p75)

    for v100, v101 in ipairs(self.Swirls) do
        v101.Beam.Transparency = NumberSequence.new(v98)

        local v102 = v99 * (if v100 == 1 then 1 else 0.86)
        local Beam, A, B = v101.Beam, v101.A, v101.B

        if v100 ~= 1 then
            v102 = -v102
        end

        A.Position = Vector3.new(-v102, 0, 0)
        B.Position = Vector3.new(v102, 0, 0)
        Beam.Width0 = math.abs(v102) * 2
        Beam.Width1 = math.abs(v102) * 2
    end

    for i = #self.Pillars, 1, -1 do
        local v104 = self.Pillars[i]
        local v105 = p75 - v104.Born
        local v106 = v104.Width * Smoothstep(v105 / 0.5) * (1 - Smoothstep((v105 - 0.5 - 0.9) / 0.9))

        v104.Beam.Width0 = v106 * 0.7
        v104.Beam.Width1 = v106

        if v105 > 2.3 then
            v104.Beam.Parent:Destroy()
            table.remove(self.Pillars, i)
        end
    end

    for i = #self.Waves, 1, -1 do
        local v107 = self.Waves[i]
        local v108 = p75 - v107.Born

        if not (v108 < 0) then
            local v110 = math.clamp(v108 / 5, 0, 1)
            local v111 = (1 - (1 - v110) ^ 2) * 386 + 34
            local Beam, A, B = v107.Beam, v107.A, v107.B

            A.Position = Vector3.new(-v111, 0, 0)
            B.Position = Vector3.new(v111, 0, 0)
            Beam.Width0 = math.abs(v111) * 2
            Beam.Width1 = math.abs(v111) * 2

            local v114 = math.clamp(v110 / 0.08, 0, 1)

            v107.Beam.Transparency = NumberSequence.new(1 - v114 * (1 - v110) ^ 0.7)

            if v110 >= 1 then
                v107.Beam.Parent:Destroy()
                table.remove(self.Waves, i)
            end
        end
    end
end

function t1:StepBeats(_) -- line: 714
    if self:Once("YinRise", 1.7000000000000002) then
        self:FireSplash(self.YinSplash)
        self:SpawnPillar(self.YinEye, true, 5.5)

        if self.Yin and self.Yin.Trail then
            self.Yin.Trail.Enabled = true
        end
    end

    if self:Once("YangRise", 3.4) then
        self:FireSplash(self.YangSplash)
        self:SpawnPillar(self.YangEye, false, 5.5)

        if self.Yang and self.Yang.Trail then
            self.Yang.Trail.Enabled = true
        end
    end

    if self:Once("Gather", 7.7) then
        self.GatherInk.Enabled = true
        self.GatherGold.Enabled = true
    end

    if self:Once("GatherOff", 10) then
        self.GatherInk.Enabled = false
        self.GatherGold.Enabled = false
    end

    if self:Once("Merge", 10.6) then
        self:FireMerge()
    end

    if self:Once("LingerOff", 14) then
        self.Linger.Enabled = false
    end
end

function t1:FireMerge() -- line: 745
    -- upvalues: TweenService (copy), v4 (copy), v5 (copy)
    for _, v115 in ipairs({
            self.Yin,
            self.Yang
        }) do
        if v115 then
            v115.Model:Destroy()

            if v115.Trail then
                v115.Trail.Enabled = false
            end
        end
    end

    self.Yin = nil
    self.Yang = nil
    self.Flash1:Emit(1)
    self.Flash2:Emit(1)
    self.Shock:Emit(2)
    self.Strokes:Emit(50)
    self.Sparks:Emit(60)
    self.Linger.Enabled = true
    self:SpawnPillar(self.YinEye, true, 12)
    self:SpawnPillar(self.YangEye, false, 12)
    self:SpawnPillar(self.Merge - Vector3.new(0, 20, 0), false, 9.600000000000001)
    self:SpawnWave(v4, 0, 0)
    self:SpawnWave(v5, 0.6, 0.5)

    if self.Result then
        self.Env.Aura(self.Result.Model, self.Env.Result.Data.Mutation)

        local Highlight = Instance.new("Highlight")

        Highlight.FillColor = Color3.new(1, 1, 1)
        Highlight.FillTransparency = 0
        Highlight.OutlineTransparency = 1
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
        Highlight.Parent = self.Result.Model
        TweenService:Create(Highlight, TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FillTransparency = 1
        }):Play()
        task.delay(1.2, function() -- line: 777
            -- upvalues: Highlight (copy)
            Highlight:Destroy()
        end)
    end
end

function t1:StepResult(p81) -- line: 783
    -- upvalues: TweenService (copy), Smoothstep (copy)
    local Result = self.Result

    if Result and not (p81 < 10.6) then
        if p81 >= 15.2 then
            if not self.ResultGone then
                self.ResultGone = true
                Result.Model:Destroy()
                self.Result = nil
            end
        else
            local v116 = p81 - 10.6

            if p81 < 14 then
                local v118 = math.max(TweenService:GetValue(math.clamp(v116 / 0.8, 0, 1), Enum.EasingStyle.Back, Enum.EasingDirection.Out), 0.02)

                if not Result.Sized then
                    Result.Model:ScaleTo(Result.Scale * v118)
                    Result.Sized = v116 >= 0.8
                end

                local v120 = math.sin(v116 * 1.5) * 0.3
                local v121 = (self.Env.FacePoint and self.Env.FacePoint() or self.Merge + Vector3.new(13, -4, 0)) - self.Merge
                local v122 = if v121.Magnitude > 0.1 then v121.Unit else Vector3.new(1, 0, 0)
                local v123 = (1 - Smoothstep(v116 / 1.6)) * 6.283185307179586 * 1.5
                local v125 = Vector3.new(-v122.Z, 0, v122.X)
                local Unit = (v122 * math.cos(v123) + v125 * math.sin(v123)).Unit
                local v126 = 1.0821041362364843 * Smoothstep(v116 / 1.8)
                local Unit2 = (Unit * math.cos(v126) + v125 * math.sin(v126)).Unit

                self:PoseFish(Result, self.Merge + Vector3.new(0, 1, 0) * v120, Unit2, 0, math.sin(v116 * 2.2) * 0.08726646259971647, v118)
                Result.LastHeading = Unit2
            else
                if not Result.DiveFrom then
                    Result.DiveFrom = self.Merge
                    self:Sound("U11GenCometWhooshA", 0.9, 0.6)
                end

                local v129 = self.Env.DiveTarget and self.Env.DiveTarget() or self.Centre
                local v130 = Smoothstep((p81 - 14) / 1.2)
                local v131 = Result.DiveFrom:Lerp(v129, 0.45) + Vector3.new(0, 4, 0)
                local v132 = Result.DiveFrom:Lerp(v131, v130)
                local v133 = v131:Lerp(v129, v130)
                local v134 = v132:Lerp(v133, v130)
                local v135 = v133 - v132
                local v136 = if v135.Magnitude > 0.01 then v135.Unit else Result.LastHeading or Vector3.new(1, 0, 0)
                local v137 = 1 - 0.9 * Smoothstep((v130 - 0.55) / 0.45)

                Result.Model:ScaleTo((math.max(Result.Scale * v137, 0.01)))
                self:PoseFish(Result, v134, v136, 0, math.sin(p81 * 12) * 0.13962634015954636, v137)
            end
        end
    end
end

function t1:Step(p83) -- line: 833
    -- upvalues: t3 (copy), keyed (copy)
    if self.Finished then
        return
    end

    local Clock = self.Clock

    self.Clock += p83

    local Clock2 = self.Clock

    self:StepBeats(Clock2)
    self:StepRising(self.Yin, self.YinEye, 1.6, Clock2)
    self:StepRising(self.Yang, self.YangEye, 3.3, Clock2)

    if Clock2 >= 5 and Clock2 < 10.6 then
        self.Theta += keyed(t3, Clock2) * p83
        self:StepOrbit(self.Yin, 0, Clock2)
        self:StepOrbit(self.Yang, 3.141592653589793, Clock2)
    end

    self:StepResult(Clock2)
    self:StepMonument(Clock2, p83)
    self:StepIsland(Clock2, p83)

    if Clock < 16.7 and Clock2 >= 16.7 then
        self:Finish()
    end
end

function t1:Finish() -- line: 857
    if self.Finished then
        return
    end

    self.Finished = true

    local DiscBase = self.DiscBase
    local v140 = CFrame.Angles(self.DiscAngle, 0, 0)
    local v141 = CFrame.Angles(self.RimAngle, 0, 0)
    local t26 = {}
    local t27 = {}

    for _, v142 in ipairs(self.Cells) do
        table.insert(t26, v142.Part)
        table.insert(t27, DiscBase * v140 * v142.Home)
    end

    for _, v144 in ipairs(self.Teeth) do
        table.insert(t26, v144.Part)
        table.insert(t27, DiscBase * v141 * v144.Home)
    end

    workspace:BulkMoveTo(t26, t27, Enum.BulkMoveMode.FireCFrameChanged)

    for _, v146 in ipairs(self.Seams) do
        v146.Beam.Width0 = v146.Width
        v146.Beam.Width1 = v146.Width
        v146.Beam.TextureSpeed = v146.Speed
        v146.Beam.Transparency = v146.Transparency
    end

    for _, v147 in ipairs(self.Inlays) do
        v147.Part.Material = v147.Material
        v147.Part.Color = v147.Color
    end

    self.Folder:Destroy()

    if self.Env.OnFinished then
        self.Env.OnFinished(self.DiscAngle, self.RimAngle)
    end
end

return t1
