-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local t1 = {}

t1.__index = t1

local v1 = Color3.fromRGB(14, 14, 20)
local v2 = Color3.fromRGB(250, 246, 234)
local v3 = Color3.fromRGB(255, 204, 104)

local function ns(p1) -- line: 46
    local t2 = {}

    for v4, v5 in ipairs(p1) do
        t2[v4] = NumberSequenceKeypoint.new(v5[1], v5[2], v5[3] or 0)
    end

    return NumberSequence.new(t2)
end

local function ghostPart(p2, p3, p4) -- line: 54
    local Part = Instance.new("Part")

    Part.Name = p3
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(p4)
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Parent = p2

    return Part
end

local function emitter(p5, p6, p7) -- line: 68
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Name = p6
    ParticleEmitter.Enabled = false
    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false

    for v6, v7 in pairs(p7) do
        ParticleEmitter[v6] = v7
    end

    ParticleEmitter.Parent = p5

    return ParticleEmitter
end

local function backOut(p8) -- line: 82
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p8, 0, 1), Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

function t1:AddSwirl(p10, p11, p12) -- line: 86
    local Attachment = Instance.new("Attachment")

    Attachment.Parent = self.SwirlHost

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Parent = self.SwirlHost
    Attachment.CFrame = CFrame.fromMatrix(Vector3.new(p12 * -1.5, 0, 0), Vector3.new(1, 0, 0), (Vector3.new(0, 0, 1)))
    Attachment2.CFrame = CFrame.fromMatrix(Vector3.new(p12 * 1.5, 0, 0), Vector3.new(1, 0, 0), (Vector3.new(0, 0, 1)))

    local Beam = Instance.new("Beam")

    Beam.Attachment0 = Attachment
    Beam.Attachment1 = Attachment2
    Beam.FaceCamera = false
    Beam.Segments = 1
    Beam.Width0 = 3
    Beam.Width1 = 3
    Beam.Texture = "rbxassetid://118502807327946"
    Beam.TextureMode = Enum.TextureMode.Stretch
    Beam.TextureLength = 1
    Beam.LightEmission = p11
    Beam.LightInfluence = 0
    Beam.Color = ColorSequence.new(p10)
    Beam.Transparency = NumberSequence.new(1)
    Beam.Parent = self.SwirlHost
    table.insert(self.Swirls, {
        Beam = Beam,
        A = Attachment,
        B = Attachment2,
        Flip = p12
    })
end

function t1:StepSwirl(p14) -- line: 111
    -- upvalues: Smoothstep (copy)
    local v10 = Smoothstep(p14 / 1.2)
    local v11 = 1.5 + 5.5 * v10
    local v12 = 1 - 0.85 * Smoothstep(p14 / 0.5)
    local CurrentCamera = workspace.CurrentCamera
    local v13 = if CurrentCamera then CurrentCamera.CFrame.Position - self.Merge else Vector3.new(1, 0, 0)

    self.SwirlHost.CFrame = CFrame.lookAt(self.Merge, self.Merge + v13) * CFrame.Angles(-1.5707963267948966, p14 * 7 * (0.4 + v10), 0)

    for _, v14 in ipairs(self.Swirls) do
        v14.A.Position = Vector3.new(-v11 * v14.Flip, 0, 0)
        v14.B.Position = Vector3.new(v11 * v14.Flip, 0, 0)
        v14.Beam.Width0 = v11 * 2
        v14.Beam.Width1 = v11 * 2
        v14.Beam.Transparency = NumberSequence.new(v12)
    end
end

function t1.Pose(_, p16, p17, p18, p19, p20) -- line: 127
    local v17 = CFrame.lookAt(Vector3.new(0, 0, 0), p18) * CFrame.Angles(0, p19, 0)

    p16.Model:PivotTo(CFrame.new(p17) * v17 * CFrame.new(-p16.Offset * p20))
end

function t1:AddTrail(p22, p23, p24, p25) -- line: 132
    -- upvalues: ns (copy)
    local Folder = self.Folder
    local From = p22.From
    local Part = Instance.new("Part")

    Part.Name = "TrailHost"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(From)
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Parent = Folder

    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, 0.7, 0)
    Attachment.Parent = Part

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(-0, -0.7, -0, -0)
    Attachment2.Parent = Part

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.Lifetime = 0.5
    Trail.Texture = "rbxassetid://86231265356741"
    Trail.TextureMode = Enum.TextureMode.Stretch
    Trail.LightEmission = p25
    Trail.LightInfluence = 0
    Trail.FaceCamera = true
    Trail.MinLength = 0.05
    Trail.Color = ColorSequence.new(p23, p24)
    Trail.Transparency = ns({
        { 0, 0.05 },
        { 0.6, 0.35 },
        { 1, 1 }
    })
    Trail.WidthScale = ns({
        { 0, 1 },
        { 1, 0.15 }
    })
    Trail.Parent = Part
    p22.Ghost = Part
end

function t1:AddFlyer(p27, p28, p29, p30, p31) -- line: 157
    if not p27 then
        return
    end

    local Position = p27.Position

    if not Position then
        Position = self.Merge + Vector3.new(math.cos(p28), 0, (math.sin(p28))) * 20
    end

    local v22 = Vector3.new(Position.X - self.Merge.X, 0, Position.Z - self.Merge.Z)
    local t4 = {
        Entry = p27,
        From = Position,
        Radius = v22.Magnitude,
        Theta = if v22.Magnitude > 0.1 then math.atan2(v22.Z, v22.X) else p28,
        Turns = v22.Magnitude > 8 and 0.5 or 1.25
    }

    self:AddTrail(t4, p29, p30, p31)
    table.insert(self.Flyers, t4)
end

function t1.new(p32) -- line: 174
    -- upvalues: t1 (copy), v1 (copy), v2 (copy), v3 (copy), ns (copy)
    local self = setmetatable({}, t1)

    self.Env = p32
    self.Clock = 0
    self.Finished = false
    self.Merged = false
    self.Merge = p32.Merge
    self.Flyers = {}
    self.Swirls = {}

    local Folder = Instance.new("Folder")

    Folder.Name = "YinYangMerge"
    Folder.Parent = p32.Parent
    self.Folder = Folder
    self:AddFlyer(p32.Yin, 3.141592653589793, Color3.fromRGB(8, 8, 12), Color3.fromRGB(60, 50, 110), 0)
    self:AddFlyer(p32.Yang, 0, Color3.fromRGB(255, 250, 230), v3, 0.8)
    self.Result = p32.Result

    if self.Result then
        self.Result.Model.Parent = Folder
        self.Result.Model:PivotTo(CFrame.new(self.Merge - Vector3.new(0, 400, 0)))
    end

    local Merge = self.Merge
    local Part = Instance.new("Part")

    Part.Name = "SwirlHost"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(Merge)
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Parent = Folder
    self.SwirlHost = Part
    self:AddSwirl(v1, 0, 1)
    self:AddSwirl(v3, 0.85, -1)

    local Merge2 = self.Merge
    local Part2 = Instance.new("Part")

    Part2.Name = "BurstHost"
    Part2.Size = Vector3.new(0.2, 0.2, 0.2)
    Part2.CFrame = CFrame.new(Merge2)
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.Transparency = 1
    Part2.Parent = Folder

    local t6 = {
        Texture = "rbxassetid://6967022163",
        LightEmission = 1,
        ZOffset = 3,
        Lifetime = NumberRange.new(0.4),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(40, 60),
        Size = ns({
            { 0, 0 },
            { 0.25, 13 },
            { 1, 0 }
        }),
        Transparency = ns({
            { 0, 0 },
            { 1, 0.2 }
        }),
        Color = ColorSequence.new(v2, v3)
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Name = "Flash"
    ParticleEmitter.Enabled = false
    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false

    for v24, v25 in pairs(t6) do
        ParticleEmitter[v24] = v25
    end

    ParticleEmitter.Parent = Part2
    self.Flash = ParticleEmitter

    local t7 = {
        Texture = "rbxassetid://10176632695",
        LightEmission = 1,
        ZOffset = 2,
        Lifetime = NumberRange.new(0.6),
        Rotation = NumberRange.new(0, 360),
        Size = ns({
            { 0, 1 },
            { 1, 24 }
        }),
        Transparency = ns({
            { 0, 0 },
            { 1, 1 }
        }),
        Color = ColorSequence.new(v2, v3)
    }
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Name = "Shock"
    ParticleEmitter2.Enabled = false
    ParticleEmitter2.Rate = 0
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.LockedToPart = false

    for v26, v27 in pairs(t7) do
        ParticleEmitter2[v26] = v27
    end

    ParticleEmitter2.Parent = Part2
    self.Shock = ParticleEmitter2

    local t8 = {
        Texture = "rbxassetid://124691020584550",
        LightEmission = 0,
        FlipbookStartRandom = true,
        Drag = 3.2,
        Acceleration = Vector3.new(0, -5, 0),
        Lifetime = NumberRange.new(0.6, 1),
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
        FlipbookMode = Enum.ParticleFlipbookMode.Loop,
        FlipbookFramerate = NumberRange.new(1, 2),
        Speed = NumberRange.new(14, 30),
        SpreadAngle = Vector2.new(180, 180),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Rotation = NumberRange.new(0),
        Size = ns({
            { 0, 0.7 },
            { 0.5, 1.4, 0.3 },
            { 1, 0.3 }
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
        Color = ColorSequence.new(v1)
    }
    local ParticleEmitter3 = Instance.new("ParticleEmitter")

    ParticleEmitter3.Name = "Strokes"
    ParticleEmitter3.Enabled = false
    ParticleEmitter3.Rate = 0
    ParticleEmitter3.LightInfluence = 0
    ParticleEmitter3.LockedToPart = false

    for v28, v29 in pairs(t8) do
        ParticleEmitter3[v28] = v29
    end

    ParticleEmitter3.Parent = Part2
    self.Strokes = ParticleEmitter3

    local t9 = {
        Texture = "rbxassetid://10439119562",
        LightEmission = 1,
        Drag = 3.4,
        Acceleration = Vector3.new(0, -7, 0),
        Lifetime = NumberRange.new(0.5, 1),
        Speed = NumberRange.new(16, 36),
        SpreadAngle = Vector2.new(180, 180),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Rotation = NumberRange.new(90),
        Size = ns({
            { 0, 0.7, 0.15 },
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
        Color = ColorSequence.new(v2, v3)
    }
    local ParticleEmitter4 = Instance.new("ParticleEmitter")

    ParticleEmitter4.Name = "Sparks"
    ParticleEmitter4.Enabled = false
    ParticleEmitter4.Rate = 0
    ParticleEmitter4.LightInfluence = 0
    ParticleEmitter4.LockedToPart = false

    for v30, v31 in pairs(t9) do
        ParticleEmitter4[v30] = v31
    end

    ParticleEmitter4.Parent = Part2
    self.Sparks = ParticleEmitter4
    self:Sound("U11GenCometWhooshA", 0.9, 0.5)
    self:Sound("TravelRiser", 1, 0.5)

    return self
end

function t1:Sound(p34, p35, p36) -- line: 240
    if self.Env.Sound then
        self.Env.Sound(p34, p35, p36)
    end
end

function t1:StepFlyers(p38) -- line: 246
    -- upvalues: Smoothstep (copy)
    local v32 = Smoothstep(p38 / 1.2)

    for v33, v34 in ipairs(self.Flyers) do
        local Entry = v34.Entry
        local v36 = math.sin(v32 * 3.141592653589793)
        local v37 = v34.Radius * (1 - v32) + v36 * 3
        local v38 = v34.Theta + v34.Turns * 2 * 3.141592653589793 * v32
        local v39 = v34.From.Y + (self.Merge.Y - v34.From.Y) * v32 + v36 * 3.5
        local v42 = Vector3.new(self.Merge.X + math.cos(v38) * v37, v39, self.Merge.Z + math.sin(v38) * v37)
        local v45 = Vector3.new(-math.sin(v38), 0, (math.cos(v38)))
        local v48 = Vector3.new(-math.cos(v38), 0, -math.sin(v38))
        local v49 = 1 - 0.45 * v32

        Entry.Model:ScaleTo((math.max(Entry.Scale * v49, 0.01)))
        self:Pose(Entry, v42, (v45 + v48 * 0.35).Unit, math.sin(p38 * 11 + v33) * 0.17453292519943295, v49)
        v34.Ghost.CFrame = CFrame.new(v42)
    end
end

function t1:FireMerge() -- line: 264
    self.Merged = true

    for _, v52 in ipairs(self.Flyers) do
        v52.Entry.Model:Destroy()
        v52.Ghost:Destroy()
    end

    table.clear(self.Flyers)
    self.SwirlHost:Destroy()
    table.clear(self.Swirls)
    self.Flash:Emit(1)
    self.Shock:Emit(1)
    self.Strokes:Emit(24)
    self.Sparks:Emit(28)
    self:Sound("YinYang", 1, 0.55)
    self:Sound("YinYangBoom", 1, 0.4)
    self:Sound("YinYangChime", 0.9, 0.4)

    if self.Result then
        self.Env.Aura(self.Result.Model)
    end
end

function t1:StepResult(p41) -- line: 285
    -- upvalues: TweenService (copy), Smoothstep (copy)
    local Result = self.Result

    if Result then
        local v53 = p41 - 1.2

        if p41 < 2.4 then
            local v55 = math.max(TweenService:GetValue(math.clamp(v53 / 0.4, 0, 1), Enum.EasingStyle.Back, Enum.EasingDirection.Out), 0.02)

            if not Result.Sized then
                Result.Model:ScaleTo(Result.Scale * v55)
                Result.Sized = v53 >= 0.4
            end

            local v56 = v53 * 2.2
            local v59 = Vector3.new(math.cos(v56), 0, (math.sin(v56)))

            self:Pose(Result, self.Merge + Vector3.new(0, 1, 0) * math.sin(v53 * 2) * 0.25, v59, 0, v55)
            Result.LastHeading = v59
        else
            if not Result.DiveStarted then
                Result.DiveStarted = true
                self:Sound("U11GenCometWhooshA", 1.2, 0.4)
            end

            local v61 = self.Env.DiveTarget()
            local v62 = Smoothstep((p41 - 2.4) / 0.6)
            local v63 = self.Merge:Lerp(v61, 0.45) + Vector3.new(0, 3, 0)
            local v64 = self.Merge:Lerp(v63, v62)
            local v65 = v63:Lerp(v61, v62)
            local v66 = v65 - v64
            local v67 = if v66.Magnitude > 0.01 then v66.Unit else Result.LastHeading
            local v68 = 1 - 0.9 * Smoothstep((v62 - 0.5) / 0.5)

            Result.Model:ScaleTo((math.max(Result.Scale * v68, 0.01)))
            self:Pose(Result, v64:Lerp(v65, v62), v67, 0, v68)
        end
    end
end

function t1:Step(p43) -- line: 319
    if self.Finished then
        return
    end

    self.Clock += p43

    local Clock = self.Clock

    if Clock < 1.2 then
        self:StepFlyers(Clock)
        self:StepSwirl(Clock)
    else
        if not self.Merged then
            self:FireMerge()
        end

        if Clock >= 3 then
            self:Sound("Popping", 1, 0.8)
            self:Sound("U9Shimmer", 1, 0.4)
            self:Finish()
        else
            self:StepResult(Clock)
        end
    end
end

function t1:Finish() -- line: 342
    if self.Finished then
        return
    end

    self.Finished = true
    self.Folder:Destroy()

    for _, v70 in ipairs(self.Flyers) do
        v70.Entry.Model:Destroy()
    end

    self.Env.OnLanded()
end

return t1
