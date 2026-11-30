-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local IceFishingConfig = require(ReplicatedStorage.Shared.Config.IceFishingConfig)
local Cracks = require(script.Parent.Cracks)
local Eye = require(script.Parent.Eye)
local Giant = require(script.Parent.Giant)
local Hole = require(script.Parent.Hole)
local Hunter = require(script.Parent.Hunter)
local EventPerformanceManager = require(script.Parent.Parent.Parent.Parent.Map.EventPerformanceManager)
local t1 = {}

t1.__index = t1

local t2 = {
    3.5, 5.5, 8, 11, 16, 18, 26, 34,
    46, 72
}
local t3 = {
    7, 12, 18
}
local v1 = Color3.fromRGB(255, 221, 87)
local v2 = Color3.fromRGB(16, 32, 48)
local v3 = Color3.fromRGB(255, 255, 255)
local v4 = Color3.fromRGB(110, 255, 130)
local v5 = Color3.fromRGB(255, 80, 83)
local v6 = Color3.fromRGB(222, 240, 250)
local v7 = Color3.new(1, 1, 1)
local v8 = Random.new()

local function ghost(p1, p2, p3, p4) -- line: 185
    local Part = Instance.new("Part")

    Part.Name = p1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = p4 or Vector3.new(1, 0.05, 1)
    Part.CFrame = p3
    Part.Parent = p2

    return Part
end

local function flat(p5, p6, p7, p8) -- line: 200
    local CylinderHandleAdornment = Instance.new("CylinderHandleAdornment")

    CylinderHandleAdornment.Name = p5
    CylinderHandleAdornment.Adornee = p6
    CylinderHandleAdornment.Height = 0.06
    CylinderHandleAdornment.Radius = 1
    CylinderHandleAdornment.CFrame = CFrame.Angles(1.5707963267948966, 0, 0)
    CylinderHandleAdornment.Color3 = p7
    CylinderHandleAdornment.Transparency = p8
    CylinderHandleAdornment.Visible = false
    CylinderHandleAdornment.Parent = p6

    return CylinderHandleAdornment
end

local function ease(p9, p10, p11) -- line: 214
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(p9, p10, p11)
end

t1.PerfectRatio = 0.3

function t1.ShadowLength(p12) -- line: 220
    -- upvalues: t2 (copy)
    return math.sqrt((t2[p12] - t2[1]) / (t2[#t2] - t2[1])) * 15 + 12
end

function t1.Growth(p13) -- line: 224
    -- upvalues: t1 (copy)
    if p13 then
        return (t1.ShadowLength(p13) - 12) / 15
    end

    return 0
end

function t1:Frame(p15) -- line: 231
    p15:PivotTo(CFrame.lookAt(Vector3.new(0, 0, 0), (Vector3.new(-1, 0, 0))))

    local BoundingBox, BoundingBox2 = p15:GetBoundingBox()
    local v10 = math.max(BoundingBox2.Z, BoundingBox2.Y)

    self.FieldOfView = 20

    local v11 = v10 / 2 / 0.17632698070846498 * 1.08 + BoundingBox2.X / 2

    self.CFrame = CFrame.lookAt(BoundingBox.Position + Vector3.new(0, 0, v11), BoundingBox.Position)
end

function t1.new(p16, p17, p18) -- line: 240
    -- upvalues: RunService (copy), Cracks (copy), Eye (copy), Giant (copy), Hole (copy), t1 (copy)
    local self = setmetatable({}, t1)

    self.Fish = p16
    self.World = p17
    self.PlaySound = p18
    self.Center = p17.Map.Center.Position

    local Water = p17.Map.Hole.Water

    self.WaterY = Water.Position.Y + Water.Size.Y / 2
    self.Token = 0
    self.Chunks = {}
    self.Folder = Instance.new("Folder")
    self.Folder.Name = "IceFishingScene"
    self.Folder.Parent = workspace
    self.Hole = Hole.new(p17, self.Center, self.WaterY)

    self.Hole.OnSurface = function(p19) -- line: 254
        -- upvalues: self (copy)
        self:LeapSplash(p19)
    end

    self.CrackNet = Cracks.new(self.Folder, self.Center)
    self.Giant = Giant.new(self.Folder, self.Center)
    self.Eye = Eye.new(self.Folder, self.Center, self.WaterY)
    self.ChunkScale = 1
    self.RingBump = 0
    self.Walking = true
    self:BuildProps()
    self:CollectIce()
    self.Connection = RunService.Heartbeat:Connect(function(p20) -- line: 265
        -- upvalues: self (copy)
        self:Step(p20)
    end)

    return self
end

function t1:BuildProps() -- line: 271
    -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy)
    local v13 = CFrame.new(self.Center.X, self.WaterY + 0.1, self.Center.Z)
    local Folder = self.Folder
    local Part = Instance.new("Part")

    Part.Name = "Stage"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 0.05, 1)
    Part.CFrame = v13
    Part.Parent = Folder
    self.Stage = Part

    local Stage = self.Stage
    local CylinderHandleAdornment = Instance.new("CylinderHandleAdornment")

    CylinderHandleAdornment.Name = "RingDark"
    CylinderHandleAdornment.Adornee = Stage
    CylinderHandleAdornment.Height = 0.06
    CylinderHandleAdornment.Radius = 1
    CylinderHandleAdornment.CFrame = CFrame.Angles(1.5707963267948966, 0, 0)
    CylinderHandleAdornment.Color3 = v2
    CylinderHandleAdornment.Transparency = 0.35
    CylinderHandleAdornment.Visible = false
    CylinderHandleAdornment.Parent = Stage
    self.RingDark = CylinderHandleAdornment

    local Stage2 = self.Stage
    local CylinderHandleAdornment2 = Instance.new("CylinderHandleAdornment")

    CylinderHandleAdornment2.Name = "RingLight"
    CylinderHandleAdornment2.Adornee = Stage2
    CylinderHandleAdornment2.Height = 0.06
    CylinderHandleAdornment2.Radius = 1
    CylinderHandleAdornment2.CFrame = CFrame.Angles(1.5707963267948966, 0, 0)
    CylinderHandleAdornment2.Color3 = v3
    CylinderHandleAdornment2.Transparency = 0
    CylinderHandleAdornment2.Visible = false
    CylinderHandleAdornment2.Parent = Stage2
    self.RingLight = CylinderHandleAdornment2
    self.RingLight.CFrame = CFrame.new(0, 0.08, 0) * CFrame.Angles(1.5707963267948966, 0, 0)

    local Stage3 = self.Stage
    local CylinderHandleAdornment3 = Instance.new("CylinderHandleAdornment")

    CylinderHandleAdornment3.Name = "RingFill"
    CylinderHandleAdornment3.Adornee = Stage3
    CylinderHandleAdornment3.Height = 0.06
    CylinderHandleAdornment3.Radius = 1
    CylinderHandleAdornment3.CFrame = CFrame.Angles(1.5707963267948966, 0, 0)
    CylinderHandleAdornment3.Color3 = v4
    CylinderHandleAdornment3.Transparency = 0.68
    CylinderHandleAdornment3.Visible = false
    CylinderHandleAdornment3.Parent = Stage3
    self.RingFill = CylinderHandleAdornment3

    local Stage4 = self.Stage
    local CylinderHandleAdornment4 = Instance.new("CylinderHandleAdornment")

    CylinderHandleAdornment4.Name = "DotDark"
    CylinderHandleAdornment4.Adornee = Stage4
    CylinderHandleAdornment4.Height = 0.06
    CylinderHandleAdornment4.Radius = 1
    CylinderHandleAdornment4.CFrame = CFrame.Angles(1.5707963267948966, 0, 0)
    CylinderHandleAdornment4.Color3 = v2
    CylinderHandleAdornment4.Transparency = 0.2
    CylinderHandleAdornment4.Visible = false
    CylinderHandleAdornment4.Parent = Stage4
    self.DotDark = CylinderHandleAdornment4
    self.DotDark.Radius = 1.3

    local Stage5 = self.Stage
    local CylinderHandleAdornment5 = Instance.new("CylinderHandleAdornment")

    CylinderHandleAdornment5.Name = "DotLight"
    CylinderHandleAdornment5.Adornee = Stage5
    CylinderHandleAdornment5.Height = 0.06
    CylinderHandleAdornment5.Radius = 1
    CylinderHandleAdornment5.CFrame = CFrame.Angles(1.5707963267948966, 0, 0)
    CylinderHandleAdornment5.Color3 = v3
    CylinderHandleAdornment5.Transparency = 0
    CylinderHandleAdornment5.Visible = false
    CylinderHandleAdornment5.Parent = Stage5
    self.DotLight = CylinderHandleAdornment5
    self.DotLight.Radius = 0.9

    local Stage6 = self.Stage
    local CylinderHandleAdornment6 = Instance.new("CylinderHandleAdornment")

    CylinderHandleAdornment6.Name = "RingPerfect"
    CylinderHandleAdornment6.Adornee = Stage6
    CylinderHandleAdornment6.Height = 0.06
    CylinderHandleAdornment6.Radius = 1
    CylinderHandleAdornment6.CFrame = CFrame.Angles(1.5707963267948966, 0, 0)
    CylinderHandleAdornment6.Color3 = v1
    CylinderHandleAdornment6.Transparency = 0.15
    CylinderHandleAdornment6.Visible = false
    CylinderHandleAdornment6.Parent = Stage6
    self.RingPerfect = CylinderHandleAdornment6
    self.RingPerfect.CFrame = CFrame.new(0, 0.04, 0) * CFrame.Angles(1.5707963267948966, 0, 0)

    local Folder2 = self.Folder
    local v14, v15 = CFrame.new(self.Center.X, self.WaterY + 60, self.Center.Z)
    local Part2 = Instance.new("Part")

    Part2.Name = "LineTop"
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Transparency = 1
    Part2.Size = v15 or Vector3.new(1, 0.05, 1)
    Part2.CFrame = v14
    Part2.Parent = Folder2
    self.LineTop = Part2

    local Folder3 = self.Folder
    local Part3 = Instance.new("Part")

    Part3.Name = "LineEnd"
    Part3.Anchored = true
    Part3.CanCollide = false
    Part3.CanQuery = false
    Part3.CanTouch = false
    Part3.CastShadow = false
    Part3.Transparency = 1
    Part3.Size = Vector3.new(1, 0.05, 1)
    Part3.CFrame = v13
    Part3.Parent = Folder3
    self.LineEnd = Part3

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = self.LineTop

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Parent = self.LineEnd
    self.Line = Instance.new("Beam")
    self.Line.Attachment0 = Attachment
    self.Line.Attachment1 = Attachment2
    self.Line.Width0 = 0.16
    self.Line.Width1 = 0.16
    self.Line.FaceCamera = true
    self.Line.LightInfluence = 0
    self.Line.Color = ColorSequence.new(Color3.fromRGB(235, 245, 250))
    self.Line.Transparency = NumberSequence.new(0.1)
    self.Line.Enabled = false
    self.Line.Parent = self.LineTop

    local Folder4 = self.Folder
    local Part4 = Instance.new("Part")

    Part4.Name = "Spray"
    Part4.Anchored = true
    Part4.CanCollide = false
    Part4.CanQuery = false
    Part4.CanTouch = false
    Part4.CastShadow = false
    Part4.Transparency = 1
    Part4.Size = Vector3.new(1, 0.05, 1)
    Part4.CFrame = v13
    Part4.Parent = Folder4
    self.Spray = Part4
    self.Droplets = Instance.new("ParticleEmitter")
    self.Droplets.Texture = "rbxassetid://16865903588"
    self.Droplets.Rate = 0
    self.Droplets.Enabled = false
    self.Droplets.EmissionDirection = Enum.NormalId.Top
    self.Droplets.LightInfluence = 0.35
    self.Droplets.LightEmission = 0.15
    self.Droplets.Color = ColorSequence.new(Color3.fromRGB(235, 248, 255), Color3.fromRGB(150, 215, 240))
    self.Droplets.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.95),
        NumberSequenceKeypoint.new(1, 0.25)
    })
    self.Droplets.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.05),
        NumberSequenceKeypoint.new(0.75, 0.15),
        NumberSequenceKeypoint.new(1, 1)
    })
    self.Droplets.Lifetime = NumberRange.new(0.5, 0.9)
    self.Droplets.Speed = NumberRange.new(16, 34)
    self.Droplets.SpreadAngle = Vector2.new(34, 34)
    self.Droplets.Acceleration = Vector3.new(0, -90, 0)
    self.Droplets.Rotation = NumberRange.new(0, 360)
    self.Droplets.Parent = self.Spray
    self.Column = self.Droplets:Clone()
    self.Column.Name = "Column"
    self.Column.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1.15),
        NumberSequenceKeypoint.new(1, 0.3)
    })
    self.Column.Lifetime = NumberRange.new(0.7, 1.15)
    self.Column.Speed = NumberRange.new(30, 62)
    self.Column.SpreadAngle = Vector2.new(9, 9)
    self.Column.Parent = self.Spray
    self.Mist = Instance.new("ParticleEmitter")
    self.Mist.Name = "Mist"
    self.Mist.Texture = "rbxassetid://5076152048"
    self.Mist.Rate = 0
    self.Mist.Enabled = false
    self.Mist.EmissionDirection = Enum.NormalId.Top
    self.Mist.LightInfluence = 0
    self.Mist.LightEmission = 0.3
    self.Mist.Color = ColorSequence.new(Color3.fromRGB(235, 248, 255))
    self.Mist.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 3),
        NumberSequenceKeypoint.new(1, 11)
    })
    self.Mist.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.62),
        NumberSequenceKeypoint.new(1, 1)
    })
    self.Mist.Lifetime = NumberRange.new(0.55, 0.95)
    self.Mist.Speed = NumberRange.new(5, 14)
    self.Mist.SpreadAngle = Vector2.new(50, 50)
    self.Mist.Rotation = NumberRange.new(0, 360)
    self.Mist.Parent = self.Spray

    local Folder5 = self.Folder
    local Part5 = Instance.new("Part")

    Part5.Name = "GlintPart"
    Part5.Anchored = true
    Part5.CanCollide = false
    Part5.CanQuery = false
    Part5.CanTouch = false
    Part5.CastShadow = false
    Part5.Transparency = 1
    Part5.Size = Vector3.new(1, 0.05, 1)
    Part5.CFrame = v13
    Part5.Parent = Folder5
    self.GlintPart = Part5
    self.Glints = Instance.new("ParticleEmitter")
    self.Glints.Name = "Glints"
    self.Glints.Texture = "rbxassetid://8068783649"
    self.Glints.Rate = 0
    self.Glints.Enabled = false
    self.Glints.LightInfluence = 0
    self.Glints.LightEmission = 1
    self.Glints.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(0.3, 0.9),
        NumberSequenceKeypoint.new(1, 0)
    })
    self.Glints.Lifetime = NumberRange.new(0.9, 1.7)
    self.Glints.Speed = NumberRange.new(9, 30)
    self.Glints.SpreadAngle = Vector2.new(180, 180)
    self.Glints.Drag = 3.5
    self.Glints.Acceleration = Vector3.new(0, 2.5, 0)
    self.Glints.Rotation = NumberRange.new(0, 360)
    self.Glints.Parent = self.GlintPart

    local Folder6 = self.Folder
    local Part6 = Instance.new("Part")

    Part6.Name = "DripPart"
    Part6.Anchored = true
    Part6.CanCollide = false
    Part6.CanQuery = false
    Part6.CanTouch = false
    Part6.CastShadow = false
    Part6.Transparency = 1
    Part6.Size = Vector3.new(1, 0.05, 1)
    Part6.CFrame = v13
    Part6.Parent = Folder6
    self.DripPart = Part6
    self.Drip = Instance.new("ParticleEmitter")
    self.Drip.Name = "Drip"
    self.Drip.Texture = "rbxassetid://16865903588"
    self.Drip.Rate = 0
    self.Drip.Enabled = false
    self.Drip.EmissionDirection = Enum.NormalId.Bottom
    self.Drip.LightInfluence = 0.35
    self.Drip.LightEmission = 0.15
    self.Drip.Color = self.Droplets.Color
    self.Drip.Size = NumberSequence.new(0.42, 0.2)
    self.Drip.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(0.8, 0.2),
        NumberSequenceKeypoint.new(1, 1)
    })
    self.Drip.Lifetime = NumberRange.new(0.55, 0.8)
    self.Drip.Speed = NumberRange.new(0, 2)
    self.Drip.Acceleration = Vector3.new(0, -63, 0)
    self.Drip.Parent = self.DripPart
end

function t1:CollectIce() -- line: 381
    self.Floes = {}

    for _, descendant in ipairs(self.World.Map.Hole.Floes:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Texture") then
            table.insert(self.Floes, {
                Item = descendant,
                Shown = descendant.Transparency
            })
        end
    end

    self.Cracks = {}

    for _, descendant in ipairs(self.World.Map.Cracks:GetDescendants()) do
        if descendant:IsA("BasePart") then
            table.insert(self.Cracks, {
                Item = descendant,
                Shown = descendant.Transparency
            })
            descendant.Transparency = 1
        end
    end
end

function t1:SetFloes(p24) -- line: 397
    -- upvalues: TweenService (copy)
    local v16 = TweenInfo.new(0.35, Enum.EasingStyle.Sine)

    for _, v17 in ipairs(self.Floes) do
        TweenService:Create(v17.Item, v16, {
            Transparency = if p24 then v17.Shown else 1
        }):Play()
    end
end

function t1:SetCracks(p26) -- line: 404
    if p26 and not (p26 <= 0) then
        return self.CrackNet:SetFront(self.CrackNet:FrontFor(p26))
    end

    self.CrackNet:Heal()

    return false
end

function t1:CreepCracks(p28, p29) -- line: 412
    -- upvalues: v8 (copy)
    local CrackNet = self.CrackNet

    if not CrackNet:SetFront(CrackNet.Goal + (CrackNet:FrontFor(p28) - CrackNet.Goal) * 0.34, 14) then
        return
    end

    self.PlaySound({
        Name = v8:NextInteger(0, 1) == 0 and "IceLakeCrackA" or "IceLakeCrackB",
        VolumeScale = 0.25 + 0.55 * p29,
        PlaybackSpeed = v8:NextNumber(0.85, 1.15)
    })
end

function t1:StepAmbience() -- line: 424
    -- upvalues: v8 (copy)
    if self.Walking then
        return
    end

    local elapsed = os.clock()

    if not (elapsed < (self.CreakAt or 0)) then
        local v18 = not self.CreakAt

        self.CreakAt = elapsed + v8:NextNumber(7, 17)

        if not v18 then
            self.PlaySound({
                VolumeScale = 0.16,
                Name = v8:NextInteger(0, 1) == 0 and "IceLakeCrackA" or "IceLakeCrackB",
                PlaybackSpeed = v8:NextNumber(0.75, 1.05)
            })
        end
    end
end

function t1:RingBurst(p32) -- line: 443
    -- upvalues: t3 (copy), v8 (copy)
    local v19 = Vector3.new(self.Center.X, self.WaterY, self.Center.Z)

    for v20, v21 in ipairs(t3) do
        task.delay((v20 - 1) * 0.08, function() -- line: 446
            -- upvalues: self (copy), p32 (copy), v19 (copy), v21 (copy), v8 (copy)
            if self.Folder.Parent then
                self:Ripple(v19, v21 * v8:NextNumber(0.9, 1.1), p32)
            end
        end)
    end
end

function t1.PerfectBurst(p33) -- line: 454
    -- upvalues: v1 (copy)
    p33:RingBurst(v1)
end

function t1:Payoff(p35) -- line: 458
    -- upvalues: v1 (copy)
    if not (p35 >= 5) then
        return
    end

    self.CrackNet:Pulse(v1)
    self:RingBurst(v1)
end

function t1:Finale(p37) -- line: 465
    self.CrackNet:Pulse(p37)
    self:RingBurst(p37)
    task.delay(0.35, function() -- line: 468
        -- upvalues: self (copy), p37 (copy)
        if self.Folder.Parent then
            self:Pillar(p37, 34, 0.4)
        end
    end)
end

function t1:SetAccent(p39) -- line: 475
    self.CrackNet:SetAccent(p39)
end

function t1:SetWalking(p41) -- line: 479
    self.Walking = p41
end

function t1:SetIdle(p43) -- line: 483
    self.Idle = p43
end

function t1:SetMenace(p45, p46) -- line: 487
    if not (p45 < 4) then
        self.Giant:Summon(p46)

        if p45 >= 5 then
            self.PlaySound({
                Name = "IceLeviathanMoan",
                PlaybackSpeed = 0.72,
                VolumeScale = 0.35 + 0.55 * p46
            })
        end
    end
end

function t1:Calm(p48) -- line: 501
    self.Giant:Dismiss(p48)
end

function t1:StepPass() -- line: 505
    if not ((self.Walking or self.Idle) and self.Giant:WantsPass()) then
        return
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera and (CurrentCamera.CFrame.Position - self.Center).Magnitude <= 170 then
        self.Giant:Pass()
        self.PlaySound({
            Name = "IceLeviathanMoan",
            PlaybackSpeed = 0.612,
            VolumeScale = 0.22
        })
    end
end

function t1:LeapSplash(p51) -- line: 516
    -- upvalues: v8 (copy)
    if self.Walking then
        return
    end

    local v23 = Vector3.new(p51.X, self.WaterY, p51.Z)

    self:Ripple(v23, 3 * v8:NextNumber(0.85, 1.25))
    self.Spray.Position = v23
    self.Droplets:Emit(5)
    self.PlaySound({
        Name = "FishLeapPlop",
        VolumeScale = 0.35,
        PlaybackSpeed = v8:NextNumber(0.95, 1.25)
    })
end

function t1:Glint(p53, p54) -- line: 527
    -- upvalues: EventPerformanceManager (copy), v7 (copy)
    if self.Hero then
        self.GlintPart.Position = self.Hero.Position
        self.Glints.Color = ColorSequence.new(v7:Lerp(p53, 0.35), p53)
        self.Glints:Emit((math.floor(p54 * EventPerformanceManager.Quality)))
    end
end

function t1:SetTimeScale(p56) -- line: 536
    self.ChunkScale = p56
    self.Glints.TimeScale = p56
    self.Droplets.TimeScale = p56
    self.Column.TimeScale = p56
    self.Mist.TimeScale = p56
end

function t1:Pillar(p58, p59, p60) -- line: 544
    -- upvalues: RunService (copy), v7 (copy)
    local Folder = self.Folder
    local v25, v26 = CFrame.new(self.Center.X, self.WaterY, self.Center.Z)
    local Part = Instance.new("Part")

    Part.Name = "Pillar"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = v26 or Vector3.new(1, 0.05, 1)
    Part.CFrame = v25
    Part.Parent = Folder

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, 90, 0)
    Attachment2.Parent = Part

    local t10 = {}

    for i = 1, 2 do
        local Beam = Instance.new("Beam")

        Beam.Attachment0 = Attachment
        Beam.Attachment1 = Attachment2
        Beam.Texture = "rbxassetid://14050983225"
        Beam.TextureMode = Enum.TextureMode.Stretch
        Beam.FaceCamera = true
        Beam.LightInfluence = 0
        Beam.LightEmission = 1
        Beam.Width0 = p59 * (i == 1 and 1 or 2.6)
        Beam.Width1 = p59 * (i == 1 and 0.5 or 1.5)
        Beam.Color = ColorSequence.new(if i == 1 then v7:Lerp(p58, 0.45) else p58)
        Beam.Transparency = NumberSequence.new(1)
        Beam.Parent = Part
        t10[i] = Beam
    end

    local elapsed = os.clock()
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 570
        -- upvalues: p60 (copy), Part (copy), t10 (copy), elapsed (copy), connection (ref)
        local v27 = os.clock() - elapsed
        local v28 = if v27 < 0.14 then v27 / 0.14 else 1 - (v27 - 0.14) / 1.1

        if v28 <= 0 or not Part.Parent then
            connection:Disconnect()
            Part:Destroy()
        else
            local v29 = 1 - v28 * p60

            for _, v30 in ipairs(t10) do
                v30.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, v29),
                    NumberSequenceKeypoint.new(0.55, v29 + (1 - v29) * 0.4),
                    NumberSequenceKeypoint.new(1, 1)
                })
            end
        end
    end)
end

function t1.SlowOf(p61) -- line: 585
    -- upvalues: IceFishingConfig (copy)
    return (math.clamp((p61 - 7 + 1) / (IceFishingConfig.MaxLevel - 7 + 1), 0, 1))
end

function t1:RestoreIce() -- line: 589
    for _, v32 in ipairs(self.Floes) do
        v32.Item.Transparency = v32.Shown
    end

    for _, v33 in ipairs(self.Cracks) do
        v33.Item.Transparency = v33.Shown
    end

    self:SetTimeScale(1)
end

function t1:Run(p64, p65) -- line: 599
    -- upvalues: RunService (copy)
    local Token = self.Token
    local elapsed = os.clock()

    while true do
        if Token ~= self.Token then
            return false
        end

        local v35 = math.clamp((os.clock() - elapsed) / p64, 0, 1)

        p65(v35)

        if v35 >= 1 then
            break
        end

        RunService.Heartbeat:Wait()
    end

    return true
end

function t1:Wait(p67) -- line: 613
    return self:Run(p67, function() -- line: 614
    end)
end

function t1:Cancel() -- line: 617
    self.Token += 1
end

function t1:MakeFish(p70, p71) -- line: 621
    local Instance = self.Fish:GetInstance({
        Name = p70.Name,
        Data = {
            Mutation = p70.Mutation or nil
        }
    })

    Instance:PivotTo(CFrame.lookAt(Vector3.new(0, 0, 0), (Vector3.new(1, 0, 0))))

    local _, BoundingBox = Instance:GetBoundingBox()

    for _, descendant in ipairs(Instance:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            descendant.CastShadow = false
        end
    end

    local t11 = {
        Model = Instance,
        Extent = BoundingBox.Z,
        Length = p71,
        Level = p70.Level
    }

    Instance:ScaleTo(p71 / t11.Extent)
    Instance.Parent = self.Folder

    return t11
end

function t1.SetLength(_, p73, p74) -- line: 640
    p73.Length = p74
    p73.Model:ScaleTo(p74 / p73.Extent)
end

function t1:PlaceHero(p76, p77) -- line: 645
    local Hero = self.Hero

    if not Hero then
        return
    end

    local v36 = math.rad(p77)
    local v39 = Vector3.new(math.cos(v36), math.sin(v36), 0)
    local v42 = Vector3.new(-math.sin(v36), math.cos(v36), 0)

    Hero.Model:PivotTo(CFrame.lookAt(p76, p76 + v39, v42))
    Hero.Position = p76
    Hero.Pitch = p77
    Hero.Look = v39

    if not Hero.Cut then
        self.LineEnd.CFrame = CFrame.new(p76 + v39 * Hero.Length * 0.46)
    end
end

function t1.RestDrift(_, p79) -- line: 662
    return 0.20791169081775945 * p79 * 0.46
end

function t1:HurtHero() -- line: 666
    -- upvalues: TweenService (copy)
    local Hero = self.Hero

    if Hero and not Hero.Model:FindFirstChild("Hurt") then
        local v43 = self.Fish:AddHurt(Hero.Model)
        local FillTransparency = v43.FillTransparency

        v43.FillTransparency = 1
        TweenService:Create(v43, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FillTransparency = FillTransparency
        }):Play()
    end
end

function t1:Rehook() -- line: 677
    local Hero = self.Hero

    if not (Hero and Hero.Look) then
        return true
    end

    local v44 = Hero.Position + Hero.Look * Hero.Length * 0.46
    local v46 = Vector3.new(v44.X, self.WaterY + 60, v44.Z)

    self.LineTop.Position = v46
    self.LineEnd.CFrame = CFrame.new(v46)
    self.Line.Enabled = true
    self.PlaySound("Swoosh")

    if not self:Run(0.3, function(p82) -- line: 688
        -- upvalues: self (copy), v44 (copy), v46 (copy)
        self.LineEnd.CFrame = CFrame.new(v46:Lerp(v44, p82 * p82))
    end) then
        return false
    end

    Hero.Cut = false
    self:Ripple(Vector3.new(v44.X, self.WaterY, v44.Z), 2.2)
    self.PlaySound({
        Name = "WaterPop",
        VolumeScale = 0.6
    })

    return self:Wait(0.15)
end

function t1:ClearHero() -- line: 700
    if self.Hero then
        self.Hero.Model:Destroy()
        self.Hero = nil
    end

    self.Line.Enabled = false
    self.Pose = nil
end

function t1:HoldY(p85) -- line: 709
    local v47 = (p85 - 12) / 15

    return self.WaterY + 5 + -3.5 * v47 + p85 / 2
end

function t1:StartHold(p87) -- line: 714
    -- upvalues: v8 (copy)
    if self.Hero ~= p87 then
        return
    end

    local elapsed = os.clock()

    p87.HoldAt = elapsed
    p87.ThrashNext = elapsed + v8:NextNumber(1.3, 2.8)
    p87.ThrashStart = 0
    p87.DripNext = elapsed
    self.Pose = "Hold"
end

function t1:Cast() -- line: 726
    self:ClearHero()
    self.CastToken = (self.CastToken or 0) + 1

    local CastToken = self.CastToken

    self.CastUntil = os.clock() + 0.14 + 0.2

    local v48 = Vector3.new(self.Center.X, self.WaterY, self.Center.Z)

    self.LineTop.Position = v48 + Vector3.new(0, 60, 0)
    self.LineEnd.CFrame = self.LineTop.CFrame
    self.Line.Enabled = true
    self.PlaySound("Swoosh")
    task.spawn(function() -- line: 736
        -- upvalues: self (copy), CastToken (copy), v48 (copy)
        local LineTopPosition = self.LineTop.Position

        self:Run(0.14, function(p89) -- line: 738
            -- upvalues: LineTopPosition (copy), self (copy), CastToken (copy), v48 (copy)
            if CastToken == self.CastToken then
                self.LineEnd.CFrame = CFrame.new(LineTopPosition:Lerp(v48, p89 * p89))
            end
        end)

        if CastToken ~= self.CastToken then
            return
        end

        self.PlaySound("WaterDrop")
        self:Ripple(v48, 3.3000000000000003)
        self.Hole:BubbleBurst(v48 - Vector3.new(0, 1, 0), 3)
        self:Run(0.2, function(p90) -- line: 749
            -- upvalues: self (copy), CastToken (copy), v48 (copy)
            if CastToken ~= self.CastToken then
                return
            end

            local v51 = math.abs((math.sin(p90 * 3.141592653589793 * 2))) * 0.8

            self.LineEnd.CFrame = CFrame.new(v48 - Vector3.new(0, v51, 0))
        end)

        if CastToken == self.CastToken then
            self:Ripple(v48, 2.2)
            self.PlaySound({
                Name = "WaterPop",
                VolumeScale = 0.6
            })
        end
    end)
end

function t1:Rise(p92) -- line: 762
    -- upvalues: TweenService (copy), t1 (copy)
    local v52 = (self.CastUntil or 0) - os.clock()

    if v52 > 0 and not self:Wait(v52) then
        return false
    end

    self.CastToken = (self.CastToken or 0) + 1

    if self.OnHook then
        self.OnHook()
    end

    self:ClearHero()

    local v53 = t1.ShadowLength(p92.Level)

    self.Hero = self:MakeFish(p92, v53)

    local Hero = self.Hero

    Hero.HoldY = self:HoldY(v53)
    self.LineTop.Position = Vector3.new(self.Center.X + self:RestDrift(v53), self.WaterY + 60, self.Center.Z)

    local v56 = self.WaterY - math.max(v53, 11)

    self:PlaceHero(Vector3.new(self.Center.X, v56, self.Center.Z), 78)
    self.Line.Enabled = true
    self:SetCracks(p92.Level)
    self:SetFloes(false)
    self:Splash(0, 0.6 + p92.Level * 0.05)
    self.PlaySound("HarpoonReel")

    local v57 = self:Run(0.7, function(p93) -- line: 784
        -- upvalues: self (copy), Hero (copy), v56 (copy), TweenService (copy)
        local v59 = v56 + (Hero.HoldY - v56) * TweenService:GetValue(p93, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

        self:PlaceHero(Vector3.new(self.Center.X, v59, self.Center.Z), 78)
    end)

    if v57 then
        self:StartHold(Hero)
    end

    return v57
end

function t1:Breach(p95, p96, p97) -- line: 794
    -- upvalues: TweenService (copy), t1 (copy)
    self:ClearHero()

    local v60 = t1.ShadowLength(p95.Level)

    self.Hero = self:MakeFish(p95, v60)

    local Hero = self.Hero

    Hero.HoldY = self:HoldY(v60)
    Hero.Cut = true
    self.LineTop.Position = Vector3.new(self.Center.X + self:RestDrift(v60), self.WaterY + 60, self.Center.Z)

    local v63 = self.WaterY - math.max(v60, 14)
    local v64 = t1.Growth(p95.Level)
    local v65 = t1.SlowOf(p95.Level)
    local v66 = Hero.HoldY + 4 + 6 * v64

    self:PlaceHero(Vector3.new(self.Center.X, v63, self.Center.Z), 78)

    local v67 = self:SetCracks(p95.Level)

    self:SetFloes(false)
    self:Splash(0, p97 * 1.45)
    self.PlaySound("U9GenJumpSplash")

    if p95.Level >= 8 then
        self:ThrowPlates(p97, v65)
        self.PlaySound({
            Name = "U9WaterSurge",
            VolumeScale = 0.6 + v65 * 0.4
        })
    end

    if p95.Level >= 8 then
        local v68 = self.PlaySound({
            Name = "U9GenEruptionBoom",
            VolumeScale = 0.5 + v65 * 0.5
        })

        if v68 then
            v68.TimePosition = 1.2
        end
    end

    if v67 then
        self.PlaySound({
            Name = "U10GenGlassCrack",
            PlaybackSpeed = 1.2 + -0.44999999999999996 * v64
        })
    end

    if not self:Run(0.4 + v65 * 0.14, function(p98) -- line: 824
        -- upvalues: self (copy), v63 (copy), v66 (ref), TweenService (copy)
        local v71 = v63 + (v66 - v63) * TweenService:GetValue(p98, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

        self:PlaceHero(Vector3.new(self.Center.X, v71, self.Center.Z), 78 - (1 - p98) * 26)
    end) then
        return false
    end

    Hero.Cut = false
    self.Line.Enabled = true
    self.CrackNet:Pulse()
    self.Hole:SetGlow(nil, 0)
    p96()

    if v65 > 0 then
        self:SetTimeScale(0.4 + -0.30000000000000004 * v65)

        local v73 = self:Run(0.32 + 0.73 * v65, function(p99) -- line: 838
            -- upvalues: self (copy), v66 (ref)
            local v76 = v66 + math.sin(p99 * 3.141592653589793 / 2) * 1.6

            self:PlaceHero(Vector3.new(self.Center.X, v76, self.Center.Z), math.sin(p99 * 3.141592653589793) * 7 + 78)
        end)

        self:SetTimeScale(1)

        if not v73 then
            return false
        end

        v66 += 1.6
    end

    local v79 = self:Run(0.45, function(p100) -- line: 848
        -- upvalues: self (copy), Hero (copy), v66 (ref), TweenService (copy)
        local v82 = v66 + (Hero.HoldY - v66) * TweenService:GetValue(p100, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        local v84 = math.sin(p100 * 3.141592653589793 * 3) * 16 * (1 - p100)

        self:PlaceHero(Vector3.new(self.Center.X, v82, self.Center.Z), 78 + v84)
    end)

    if v79 then
        self:StartHold(Hero)
    end

    return v79
end

function t1:ShowHero(p102) -- line: 859
    -- upvalues: t1 (copy)
    self:ClearHero()

    local v85 = t1.ShadowLength(p102.Level)

    self.Hero = self:MakeFish(p102, v85)
    self.Hero.HoldY = self:HoldY(v85)
    self.LineTop.Position = Vector3.new(self.Center.X + self:RestDrift(v85), self.WaterY + 60, self.Center.Z)
    self:PlaceHero(Vector3.new(self.Center.X, self.Hero.HoldY, self.Center.Z), 78)
    self.Line.Enabled = true
    self:SetCracks(p102.Level)
    self:SetFloes(false)
    self:StartHold(self.Hero)
end

function t1:Reel() -- line: 872
    -- upvalues: TweenService (copy)
    local Hero = self.Hero

    if not Hero then
        return true
    end

    self.Pose = nil
    self.PlaySound("HarpoonReel")

    local HeroPosition = Hero.Position
    local v88 = self:Run(0.45, function(p104) -- line: 880
        -- upvalues: self (copy), HeroPosition (copy), TweenService (copy)
        local v90 = HeroPosition.Y + (self.WaterY + 60 - HeroPosition.Y) * TweenService:GetValue(p104, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

        self:PlaceHero(Vector3.new(HeroPosition.X, v90, HeroPosition.Z), 78)
    end)

    self:ClearHero()

    return v88
end

function t1:ResetRun() -- line: 888
    self:ClearHero()
    self:HideRing()
    self:HideShadow()
    self:SetFloes(true)
    self:SetCracks(0)
    self.Hole:SetFear(0)
    self.Hole:SetGlow(nil, 0)
    self.Eye:Hide()
    self.Hole:OpenDeep(false)
end

function t1:ShowRing(p107) -- line: 900
    -- upvalues: TweenService (copy), v3 (copy)
    self.RingRadius = p107
    self.RingToken = (self.RingToken or 0) + 1
    self.RingLight.Color3 = v3
    self.RingLight.Transparency = 0
    self.RingDark.Transparency = 0.35

    for _, v91 in ipairs({
            self.RingDark,
            self.RingLight
        }) do
        v91.Visible = true
    end

    self.RingPerfect.Visible = true
    self.RingBump = 0
    self:SetRing(0)
    task.spawn(function() -- line: 912
        -- upvalues: self (copy), p107 (copy), TweenService (copy)
        self:Run(0.3, function(p108) -- line: 913
            -- upvalues: self (copy), p107 (copy), TweenService (copy)
            self:SetRing(p107 * TweenService:GetValue(p108, Enum.EasingStyle.Back, Enum.EasingDirection.Out))
        end)
    end)
end

function t1:SetRing(p110) -- line: 919
    -- upvalues: t1 (copy)
    local v92 = math.max(p110, 0.8)

    self.RingDark.Radius = v92 + 0.42
    self.RingDark.InnerRadius = math.max(v92 - 0.62, 0)
    self.RingLight.Radius = v92 + 0.14
    self.RingLight.InnerRadius = math.max(v92 - 0.34, 0)
    self.RingFill.Radius = math.max(v92 - 0.3, 0.1)

    local v97 = math.max(v92 * t1.PerfectRatio, 0.5)

    self.RingPerfect.Radius = v97 + 0.1
    self.RingPerfect.InnerRadius = math.max(v97 - 0.1, 0)
end

function t1:HideRing() -- line: 931
    -- upvalues: v3 (copy)
    self.RingToken = (self.RingToken or 0) + 1
    self.Inside = false
    self.RingDark.Visible = false
    self.RingLight.Visible = false
    self.RingFill.Visible = false
    self.RingPerfect.Visible = false
    self.DotDark.Visible = false
    self.DotLight.Visible = false
    self.DotLight.Color3 = v3
end

function t1:SetInside(p113) -- line: 943
    -- upvalues: v3 (copy), v4 (copy)
    if (self.Inside or false) == p113 then
        return
    end

    self.Inside = p113

    local v99 = if p113 then v4 else v3

    self.RingLight.Color3 = v99
    self.DotLight.Color3 = v99
    self.RingFill.Color3 = v4
    self.RingFill.Transparency = 0.68
    self.RingFill.Visible = p113

    if self.OnInside then
        self.OnInside(p113)
    end
end

function t1:Verdict(p115) -- line: 959
    -- upvalues: v4 (copy), v5 (copy)
    local v100 = if p115 then v4 else v5
    local v101 = self.RingRadius or 1

    self.RingToken = (self.RingToken or 0) + 1

    local RingToken = self.RingToken

    self.RingLight.Color3 = v100
    self.RingFill.Color3 = v100
    self.RingFill.Visible = true
    self.RingPerfect.Visible = false
    task.spawn(function() -- line: 968
        -- upvalues: self (copy), v101 (copy), RingToken (copy)
        self:Run(0.45, function(p116) -- line: 969
            -- upvalues: self (copy), v101 (copy)
            self:SetRing(v101 * (1 + p116 * 0.5))
            self.RingLight.Transparency = p116
            self.RingDark.Transparency = 0.35 + 0.65 * p116
            self.RingFill.Transparency = 0.72 + 0.28 * p116
        end)

        if RingToken == self.RingToken then
            self:HideRing()
        end
    end)
end

function t1:Suck(p118) -- line: 981
    -- upvalues: TweenService (copy), v3 (copy), v8 (copy)
    local StagePosition = self.Stage.Position
    local v104 = Vector3.new(self.Center.X - StagePosition.X, 0, self.Center.Z - StagePosition.Z)
    local delay = task.delay
    local n1 = 1

    delay(0, function() -- line: 985
        -- upvalues: self (copy), p118 (copy), v104 (copy), n1 (copy), TweenService (copy), v3 (copy), v8 (copy)
        if self.Stage.Parent then
            local Stage = self.Stage
            local CylinderHandleAdornment = Instance.new("CylinderHandleAdornment")

            CylinderHandleAdornment.Name = "Suck"
            CylinderHandleAdornment.Adornee = Stage
            CylinderHandleAdornment.Height = 0.06
            CylinderHandleAdornment.Radius = 1
            CylinderHandleAdornment.CFrame = CFrame.Angles(1.5707963267948966, 0, 0)
            CylinderHandleAdornment.Color3 = v3
            CylinderHandleAdornment.Transparency = 1
            CylinderHandleAdornment.Visible = false
            CylinderHandleAdornment.Parent = Stage
            CylinderHandleAdornment.CFrame = CFrame.new(v104) * CFrame.Angles(1.5707963267948966, 0, 0)
            CylinderHandleAdornment.Radius = 13 * v8:NextNumber(0.85, 1.15)
            CylinderHandleAdornment.InnerRadius = CylinderHandleAdornment.Radius - 0.3
            CylinderHandleAdornment.Visible = true

            local v106 = math.max(p118 - (n1 - 1) * 0.09, 0.1)

            TweenService:Create(CylinderHandleAdornment, TweenInfo.new(v106, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Radius = 0.6,
                InnerRadius = 0.2,
                Transparency = 0.15
            }):Play()
            task.delay(v106, function() -- line: 1000
                -- upvalues: CylinderHandleAdornment (copy)
                CylinderHandleAdornment:Destroy()
            end)
        end
    end)

    local delay2 = task.delay
    local n2 = 2

    delay2(0.09, function() -- line: 985
        -- upvalues: self (copy), p118 (copy), v104 (copy), n2 (copy), TweenService (copy), v3 (copy), v8 (copy)
        if self.Stage.Parent then
            local Stage = self.Stage
            local CylinderHandleAdornment = Instance.new("CylinderHandleAdornment")

            CylinderHandleAdornment.Name = "Suck"
            CylinderHandleAdornment.Adornee = Stage
            CylinderHandleAdornment.Height = 0.06
            CylinderHandleAdornment.Radius = 1
            CylinderHandleAdornment.CFrame = CFrame.Angles(1.5707963267948966, 0, 0)
            CylinderHandleAdornment.Color3 = v3
            CylinderHandleAdornment.Transparency = 1
            CylinderHandleAdornment.Visible = false
            CylinderHandleAdornment.Parent = Stage
            CylinderHandleAdornment.CFrame = CFrame.new(v104) * CFrame.Angles(1.5707963267948966, 0, 0)
            CylinderHandleAdornment.Radius = 13 * v8:NextNumber(0.85, 1.15)
            CylinderHandleAdornment.InnerRadius = CylinderHandleAdornment.Radius - 0.3
            CylinderHandleAdornment.Visible = true

            local v108 = math.max(p118 - (n2 - 1) * 0.09, 0.1)

            TweenService:Create(CylinderHandleAdornment, TweenInfo.new(v108, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Radius = 0.6,
                InnerRadius = 0.2,
                Transparency = 0.15
            }):Play()
            task.delay(v108, function() -- line: 1000
                -- upvalues: CylinderHandleAdornment (copy)
                CylinderHandleAdornment:Destroy()
            end)
        end
    end)
end

function t1:SetDot(p120) -- line: 1007
    local v109 = -p120 * 20
    local v110 = CFrame.Angles(1.5707963267948966, 0, 0)

    self.DotDark.CFrame = CFrame.new(v109, 0.03, 0) * v110
    self.DotLight.CFrame = CFrame.new(v109, 0.11, 0) * v110
end

function t1:BeginSwing(p122, p123, p124) -- line: 1014
    -- upvalues: IceFishingConfig (copy), t1 (copy)
    local Hero = self.Hero

    if not Hero then
        return
    end

    self.SwingAt = os.clock()
    self.SwingLevel = p122
    self.SwingDir = p124
    self.SwingFromLength = Hero.Length
    self.SwingToLength = t1.ShadowLength(p122) * 0.62
    self.SwingFromY = Hero.Position.Y
    self.LandOffset = 0
    self.Offset = 0
    self.RingPercent = IceFishingConfig.RingSize(p122, p123)
    self.PassSign = nil
    self:ShowRing(self.RingPercent / 100 * 20)
    self.DotDark.Visible = true
    self.DotLight.Visible = true
    self:SetDot(0)
    self.Pose = "Swing"
end

function t1:StepSwing() -- line: 1036
    -- upvalues: TweenService (copy), IceFishingConfig (copy), v8 (copy)
    local v111 = os.clock() - self.SwingAt
    local v112 = IceFishingConfig.SwingOffset(v111, self.SwingLevel, self.SwingDir)

    self.Offset = v112
    self.LandOffset = v112

    local Value = TweenService:GetValue(math.clamp(v111 / 0.3, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
    local v115 = self.SwingFromLength + (self.SwingToLength - self.SwingFromLength) * Value

    if Value < 1 or self.Hero.Length ~= self.SwingToLength then
        self:SetLength(self.Hero, v115)
    end

    local v116 = v112 * 20
    local v119 = math.asin((math.clamp(v116 / 48, -1, 1)))
    local v120 = self.WaterY + 60 - math.cos(v119) * 48
    local v121 = self.SwingFromY + (v120 - self.SwingFromY) * Value
    local v122 = v112 / IceFishingConfig.Drop.SwingWidth * 16

    self:PlaceHero(Vector3.new(self.Center.X - v116, v121, self.Center.Z), 78 - v122)
    self:SetDot(v112)

    local v124 = IceFishingConfig.Drop.SwingIn <= v111

    self:SetInside(v124 and math.abs(v112) * 100 <= self.RingPercent)

    if self.RingBump > 0.001 then
        self.RingBump = self.RingBump * math.exp(-9 * (self.LastDt or 0))
        self:SetRing((self.RingRadius or 1) * (1 + self.RingBump * 0.14))
    end

    local v126 = v112 >= 0

    if v124 and self.PassSign ~= nil and v126 ~= self.PassSign then
        self.RingBump = 1
        self:Ripple(Vector3.new(self.Center.X, self.WaterY, self.Center.Z), 2.2 * v8:NextNumber(0.85, 1.2))

        if self.OnPass then
            self.OnPass()
        end
    end

    self.PassSign = v126
end

function t1:StepDrip(p127, p128) -- line: 1070
    -- upvalues: v8 (copy)
    if p128 < (p127.DripNext or 0) or not p127.Look then
        return
    end

    p127.DripNext = p128 + v8:NextNumber(0.22, 0.6)
    self.DripPart.Position = p127.Position - p127.Look * p127.Length * v8:NextNumber(0.2, 0.46)
    self.Drip:Emit(1)
end

function t1:StepThrash(p130, p131) -- line: 1079
    -- upvalues: t1 (copy), v8 (copy)
    if p130.ThrashNext <= p131 then
        p130.ThrashStart = p131
        p130.ThrashNext = p131 + v8:NextNumber(1.3, 2.8)

        if p130.Level >= 5 then
            self.PlaySound({
                Name = "FightCreak",
                VolumeScale = 0.7
            })
        end
    end

    local v127 = p131 - p130.ThrashStart

    if v127 >= 0.38 then
        return 0
    end

    return math.sin(v127 * 30) * 9 * t1.Growth(p130.Level) * (1 - v127 / 0.38)
end

function t1:Step(p133) -- line: 1094
    -- upvalues: t1 (copy)
    self.LastDt = p133
    self:StepChunks(p133)
    self.Hole:Step(p133)
    self.CrackNet:Step(p133)
    self.Giant:Step(p133)
    self:StepPass()
    self:StepAmbience()

    local Hero = self.Hero

    if Hero then
        if self.Pose == "Hold" then
            local elapsed = os.clock()
            local v130 = math.min((elapsed - Hero.HoldAt) / 0.4, 1)
            local v131 = 3 * (1 + t1.Growth(Hero.Level) * 1.6)
            local v133 = 78 + math.sin(elapsed * 1.7) * v131 * v130 + self:StepThrash(Hero, elapsed)
            local v135 = Hero.HoldY + math.sin(elapsed * 1.7 * 0.8) * 0.35 * v130

            self:PlaceHero(Vector3.new(self.Center.X, v135, self.Center.Z), v133)
            self:StepDrip(Hero, elapsed)
        elseif self.Pose == "Swing" then
            self:StepSwing()
            self:StepDrip(Hero, os.clock())
        elseif self.Pose == "Float" then
            local v137 = Hero.SinkY + math.sin(os.clock() * 2.4) * 0.18

            self:PlaceHero(Vector3.new(Hero.Position.X, v137, self.Center.Z), Hero.Pitch)
        end
    end
end

function t1:CutLine(p135) -- line: 1123
    -- upvalues: TweenService (copy)
    p135.Cut = true
    TweenService:Create(self.LineEnd, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        CFrame = self.LineTop.CFrame
    }):Play()
    task.delay(0.22, function() -- line: 1126
        -- upvalues: self (copy), p135 (copy)
        if self.Hero == p135 and p135.Cut then
            self.Line.Enabled = false
        end
    end)
end

function t1:Drop(p137, p138) -- line: 1133
    -- upvalues: TweenService (copy)
    local Hero = self.Hero

    if not Hero then
        return false
    end

    self.Pose = nil
    self:SetInside(false)
    self.DotDark.Visible = false
    self.DotLight.Visible = false

    if Hero.Length ~= self.SwingToLength then
        self:SetLength(Hero, self.SwingToLength)
    end

    self.PlaySound("Swoosh")

    if not self:Wait(0.06) then
        return false
    end

    self:CutLine(Hero)

    if p138 >= 0.35 then
        self.PlaySound({
            Name = "WindWoosh",
            VolumeScale = 0.7
        })
    end

    local HeroPosition, Pitch = Hero.Position, Hero.Pitch

    if not self:Run(0.3 + 0.2 * p138, function(p139) -- line: 1155
        -- upvalues: self (copy), HeroPosition (copy), Pitch (copy), TweenService (copy)
        local Value = TweenService:GetValue(p139, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

        self:PlaceHero(Vector3.new(HeroPosition.X + (self.Center.X - self.LandOffset * 20 - HeroPosition.X) * p139, HeroPosition.Y + (self.WaterY - HeroPosition.Y) * Value, self.Center.Z), Pitch + (-70 - Pitch) * p139)
    end) or self.Hero ~= Hero then
        return false
    end

    self:Splash(self.LandOffset, p137)
    self.PlaySound("SeaSplash")
    self.PlaySound("FishLeapPlop")
    self.Hole:SetFear(1)

    local HeroPosition2 = self.Hero.Position
    local v141 = self.WaterY - 1.4 - Hero.Length * 0.18

    Hero.SinkGoal = v141
    self.Hole:BubbleBurst(Vector3.new(HeroPosition2.X, self.WaterY - 1, self.Center.Z), 6)
    task.spawn(function() -- line: 1175
        -- upvalues: self (copy), Hero (copy), v141 (copy), TweenService (copy)
        self:Run(0.7, function(p140) -- line: 1176
            -- upvalues: self (copy), Hero (copy), v141 (copy), TweenService (copy)
            if self.Hero ~= Hero or self.Pose ~= "Float" then
                return
            end

            Hero.SinkY = self.WaterY + (v141 - self.WaterY) * TweenService:GetValue(p140, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        end)
    end)
    Hero.SinkY = self.WaterY
    self.Pose = "Float"

    return (self:Run(0.3, function(p141) -- line: 1184
        -- upvalues: Hero (copy), TweenService (copy)
        Hero.Pitch = -70 * (1 - TweenService:GetValue(p141, Enum.EasingStyle.Back, Enum.EasingDirection.Out))
    end))
end

function t1:HideShadow() -- line: 1191
    if self.Hunter then
        self.Hunter:Destroy()
        self.Hunter = nil
    end
end

function t1:Hunt(p144, p145, p146) -- line: 1198
    -- upvalues: TweenService (copy), Hunter (copy), t1 (copy), v8 (copy)
    local v144 = t1.ShadowLength(p145)

    self:HideShadow()
    self.Hunter = Hunter.new(self.Fish, self.Folder, p144, v144)

    local Hunter2 = self.Hunter

    if Hunter2 then
        local Position = self.Hero and self.Hero.Position or self.Center
        local v146 = math.min(20 - v144 / 2 - 1, 11)
        local v147 = v8:NextNumber(0, 6.283185307179586)
        local v148 = if v8:NextInteger(0, 1) == 0 then -1 else 1
        local v149 = Vector3.new(self.Center.X, self.WaterY, self.Center.Z)
        local v151 = math.max(3.6, Hunter2.Reach + 0.5)
        local v153 = math.min(self.Hero and self.Hero.SinkGoal or self.WaterY, self.WaterY - v151)

        local function spiral(p147, p148) -- line: 1213
            -- upvalues: v146 (copy), v149 (copy), v151 (copy), TweenService (copy)
            local v155 = 24 + (v146 * 0.75 - 24) * TweenService:GetValue(p148, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
            local v157 = 12 + (v151 - 12) * TweenService:GetValue(p148, Enum.EasingStyle.Sine, Enum.EasingDirection.In)

            return v149 + Vector3.new(math.cos(p147) * v155, -v157, math.sin(p147) * v155)
        end

        Hunter2:Pose(spiral(v147, 0), Vector3.new(-math.sin(v147), 0, (math.cos(v147))) * v148)

        if p146.Glow then
            self.Hole:SetGlow(p146.Glow, p146.GlowStrength)
        end

        if p146.Eye then
            self.Eye:Open(p146.EyeColor, (self.Center.X - Position.X) / 20, p146.Eye)
            self.Hole:OpenDeep(true)
            self.PlaySound({
                Name = "IceLeviathanMoan",
                PlaybackSpeed = 0.55,
                VolumeScale = 0.7 * (0.5 + 0.5 * p146.Eye)
            })
        end

        local elapsed = os.clock()

        if not self:Run(p146.Circle, function(p149) -- line: 1228
            -- upvalues: self (copy), p146 (copy), Hunter2 (copy), v147 (copy), spiral (copy), elapsed (ref), v148 (copy), v8 (copy)
            local v164 = v147 + v148 * 1.3 * p146.Circle * p149
            local v165 = spiral(v164, p149)

            Hunter2:Pose(v165, Vector3.new(-math.sin(v164), 0, (math.cos(v164))) * v148)
            self.Eye:Track((self.Center.X - v165.X) / 20)

            if not (os.clock() >= elapsed and self.WaterY - v165.Y <= 6) then
                return
            end

            elapsed = os.clock() + 0.16 * v8:NextNumber(0.8, 1.3)
            self:Ripple(Vector3.new(v165.X, self.WaterY, v165.Z), 2.6 * v8:NextNumber(0.7, 1.3))
        end) then
            return false
        end

        local HunterPosition, Heading = Hunter2.Position, Hunter2.Heading
        local v170 = Vector3.new(Position.X - HunterPosition.X, 0, Position.Z - HunterPosition.Z)
        local v171 = if v170.Magnitude > 0.1 then v170.Unit else Heading
        local v173 = Vector3.new(Position.X, v153 - 0.4, Position.Z) - v171 * (v144 / 2 + 1.2)

        if not self:Run(p146.Approach, function(p150) -- line: 1246
            -- upvalues: self (copy), Hunter2 (copy), Position (copy), HunterPosition (copy), Heading (copy), v171 (copy), v173 (copy), TweenService (copy)
            local Value = TweenService:GetValue(p150, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

            Hunter2:Pose(HunterPosition:Lerp(v173, Value), Heading:Lerp(v171, Value))
            self.Eye:Track((self.Center.X - Position.X) / 20)
        end) then
            return false
        end

        if p146.OnSniff then
            p146.OnSniff()
        end

        for _ = 1, p146.Sniffs do
            self.PlaySound({
                Name = "WaterPop",
                VolumeScale = 0.6
            })
            self.PlaySound({
                Name = "IceBubblesSmall",
                PlaybackSpeed = v8:NextNumber(0.9, 1.15)
            })
            self:Ripple(Vector3.new(Position.X, self.WaterY, Position.Z), 3.2 * v8:NextNumber(0.8, 1.2))

            if p146.Creep then
                self:CreepCracks(p145, p146.Creep)
            end

            self.Eye:Dilate()
            self.Hole:BubbleBurst(Vector3.new(Position.X, v153, Position.Z) - v171 * v144 * 0.1, 3)

            if not (self:Run(p146.Sniff, function(p151) -- line: 1266
                -- upvalues: Hunter2 (copy), v171 (copy), v173 (copy)
                Hunter2:Pose(v173 + v171 * (math.sin(p151 * 3.141592653589793 * 2) * 1.2 * 0.5), v171)
            end) and self:Wait(0.08)) then
                return false
            end
        end

        self.ShadowApproach = v171
    end

    return true
end

function t1:Eat(p153) -- line: 1278
    -- upvalues: ease (copy)
    local Hero, Hunter = self.Hero, self.Hunter

    if not Hero then
        return false
    end

    local HeroPosition = Hero.Position

    if Hunter then
        local HunterPosition = Hunter.Position
        local v178 = self.ShadowApproach or Hunter.Heading

        if not self:Run(0.11, function(p154) -- line: 1288
            -- upvalues: Hunter (copy), HeroPosition (copy), HunterPosition (copy), v178 (copy), ease (copy)
            Hunter:Pose(HunterPosition:Lerp(HeroPosition - v178 * Hunter.Length * 0.3, ease(p154, Enum.EasingStyle.Quad, Enum.EasingDirection.In)), v178)
        end) then
            return false
        end
    end

    local v180 = (self.Center.X - HeroPosition.X) / 20

    self.PlaySound("FishBite")
    self.PlaySound("HollowChomp")
    self.PlaySound("IceBubblesBurst")
    self:ClearHero()
    self:Verdict(true)
    self:Splash(v180, p153)
    self.Hole:BubbleBurst(HeroPosition, 26)
    self.Hole:SetGlow(nil, 1)
    self.Eye:Shut(true)
    self.Hole:OpenDeep(false)
    self:Calm(true)

    return true
end

function t1:Dive(p156) -- line: 1310
    -- upvalues: TweenService (copy)
    local Hunter = self.Hunter

    if not Hunter then
        return
    end

    local HunterPosition = Hunter.Position
    local v182 = Vector3.new(self.Center.X, self.WaterY - 14, self.Center.Z)
    local Heading = Hunter.Heading
    local v183 = v182 - HunterPosition
    local v184 = if v183.Magnitude > 0.1 then (v183.Unit + Vector3.new(0, 0.3, 0)).Unit else Heading

    task.spawn(function() -- line: 1320
        -- upvalues: self (copy), p156 (copy), Hunter (copy), HunterPosition (copy), v182 (copy), Heading (copy), v184 (copy), TweenService (copy)
        self:Run(p156, function(p157) -- line: 1321
            -- upvalues: self (copy), Hunter (copy), HunterPosition (copy), v182 (copy), Heading (copy), v184 (copy), TweenService (copy)
            if self.Hunter ~= Hunter then
                return
            end

            Hunter:Pose(HunterPosition:Lerp(v182, (TweenService:GetValue(p157, Enum.EasingStyle.Quad, Enum.EasingDirection.In))), Heading:Lerp(v184, (math.min(p157 * 3, 1))))
        end)
    end)
end

function t1:KeepHero() -- line: 1330
    local v187 = self:Rehook() and self:Reel()

    if not v187 then
        self:ClearHero()
    end

    return v187
end

function t1:TurnAway(p160) -- line: 1338
    -- upvalues: TweenService (copy)
    local Hero, Hunter = self.Hero, self.Hunter

    if Hunter then
        local HunterPosition = Hunter.Position
        local v188 = self.ShadowApproach or Hunter.Heading
        local v189 = -v188

        self:Verdict(false)
        self:Calm()
        self.Eye:Shut(false)
        self.Hole:OpenDeep(false)
        self.Hole:SetGlow(nil, 0)
        self.PlaySound({
            Name = "IceBubblesBurst",
            VolumeScale = 0.6
        })
        self.Hole:BubbleBurst(HunterPosition, 6)

        local v190 = Hero and Hero.Position
        local v191 = if v190 then Vector3.new(v190.X - self.Center.X, 0, 0) else Vector3.new(0, 0, 0)
        local v193 = if v191.Magnitude > 0.5 then v191.Unit else Vector3.new(1, 0, 0)

        self.Pose = nil

        local v194 = self:Run(0.55, function(p161) -- line: 1362
            -- upvalues: self (copy), p160 (copy), Hero (copy), Hunter (copy), HunterPosition (copy), v188 (copy), v189 (copy), v190 (copy), v193 (copy), TweenService (copy)
            local v196 = math.clamp(p161 / 0.25, 0, 1)
            local Value = TweenService:GetValue(p161, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

            Hunter:Pose(HunterPosition + v189 * Value * 11 - Vector3.new(0, Value * 12, 0), v188:Lerp(v189, v196))

            if not v190 or p160 then
                return
            end

            self:PlaceHero(v190 + v193 * Value * 4 - Vector3.new(0, Value * Hero.Length, 0), Hero.Pitch)
        end)

        if p160 and v194 then
            return self:KeepHero()
        end

        self:ClearHero()

        return v194
    end

    if p160 then
        return self:KeepHero()
    end

    self:ClearHero()

    return true
end

function t1:Splash(p163, p164) -- line: 1378
    -- upvalues: EventPerformanceManager (copy), v8 (copy)
    local v205 = Vector3.new(self.Center.X - p163 * 20, self.WaterY + 0.1, self.Center.Z)

    self.Spray.Position = v205
    self.Hole:Shove(v205, p164 * 0.5)

    local Quality = EventPerformanceManager.Quality

    self.Droplets:Emit((math.floor((10 + p164 * 14) * Quality)))
    self.Column:Emit((math.floor((6 + p164 * 9) * Quality)))
    self.Mist:Emit((math.floor((2 + p164 * 3) * Quality)))

    for i = 1, 3 do
        task.delay((i - 1) * 0.09 * v8:NextNumber(0.8, 1.3), function() -- line: 1388
            -- upvalues: self (copy), p164 (copy), v205 (copy), i (copy), v8 (copy)
            self:Ripple(v205, (i * 2.6 + 4) * p164 * v8:NextNumber(0.85, 1.2))
        end)
    end

    for _ = 1, math.floor((3 + p164 * 5) * Quality) do
        self:ThrowChunk(v205, p164)
    end
end

function t1:Ripple(p166, p167, p168) -- line: 1397
    -- upvalues: TweenService (copy), v3 (copy), v8 (copy)
    if self.Stage.Parent then
        local StagePosition = self.Stage.Position
        local v212 = Vector3.new(p166.X - StagePosition.X, 0, p166.Z - StagePosition.Z)
        local Stage = self.Stage
        local v213 = p168 or v3
        local CylinderHandleAdornment = Instance.new("CylinderHandleAdornment")

        CylinderHandleAdornment.Name = "Ripple"
        CylinderHandleAdornment.Adornee = Stage
        CylinderHandleAdornment.Height = 0.06
        CylinderHandleAdornment.Radius = 1
        CylinderHandleAdornment.CFrame = CFrame.Angles(1.5707963267948966, 0, 0)
        CylinderHandleAdornment.Color3 = v213
        CylinderHandleAdornment.Transparency = 0.2
        CylinderHandleAdornment.Visible = false
        CylinderHandleAdornment.Parent = Stage
        CylinderHandleAdornment.CFrame = CFrame.new(v212) * CFrame.Angles(1.5707963267948966, 0, 0)
        CylinderHandleAdornment.Radius = 0.9
        CylinderHandleAdornment.InnerRadius = 0.5
        CylinderHandleAdornment.Visible = true

        local v214 = 0.75 * v8:NextNumber(0.85, 1.15)

        TweenService:Create(CylinderHandleAdornment, TweenInfo.new(v214, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 1,
            Radius = p167,
            InnerRadius = p167 - 0.28
        }):Play()
        task.delay(v214, function() -- line: 1414
            -- upvalues: CylinderHandleAdornment (copy)
            CylinderHandleAdornment:Destroy()
        end)
    end
end

function t1:ThrowPlates(p170, p171) -- line: 1419
    -- upvalues: EventPerformanceManager (copy), v8 (copy)
    for _ = 1, math.max(math.floor((5 + 6 * p171) * EventPerformanceManager.Quality + 0.5), 3) do
        local v217 = v8:NextNumber(0, 6.283185307179586)

        self:ThrowChunk(Vector3.new(self.Center.X + math.cos(v217) * 20 * 0.6, self.WaterY + 0.1, self.Center.Z + math.sin(v217) * 20 * 0.6), p170, v8:NextNumber(2.2, 5.5))
    end
end

function t1:ThrowChunk(p173, p174, p175) -- line: 1428
    -- upvalues: v6 (copy), v8 (copy)
    local Part = Instance.new("Part")

    Part.Name = "Chunk"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.SmoothPlastic
    Part.Color = v6

    if p175 then
        Part.Size = Vector3.new(p175 * v8:NextNumber(0.8, 1.2), p175 * v8:NextNumber(0.12, 0.2), p175 * v8:NextNumber(0.7, 1.1))
    else
        Part.Size = Vector3.new(v8:NextNumber(0.4, 1.2), v8:NextNumber(0.25, 0.6), v8:NextNumber(0.4, 1.1)) * (0.7 + p174 * 0.4)
    end

    Part.Position = p173
    Part.Parent = self.Folder

    local v226 = v8:NextNumber(0, 6.283185307179586)
    local v227 = v8:NextNumber(6, 16) * p174

    if p175 then
        local v230 = Vector3.new(p173.X - self.Center.X, 0, p173.Z - self.Center.Z)

        v226 = math.atan2(v230.Z, v230.X) + v8:NextNumber(-0.5, 0.5)
        v227 *= 1.5
    end

    table.insert(self.Chunks, {
        Age = 0,
        Part = Part,
        Velocity = Vector3.new(math.cos(v226) * v227, v8:NextNumber(18, 34) * math.sqrt(p174), math.sin(v226) * v227),
        Spin = Vector3.new(v8:NextNumber(-8, 8), v8:NextNumber(-8, 8), v8:NextNumber(-8, 8))
    })
end

function t1:StepChunks(p177) -- line: 1460
    local v236 = p177 * self.ChunkScale

    for i = #self.Chunks, 1, -1 do
        local v237 = self.Chunks[i]

        v237.Age += v236
        v237.Velocity = v237.Velocity + Vector3.new(0, -90 * v236, 0)

        local v239 = v237.Spin * v236

        v237.Part.CFrame = (v237.Part.CFrame + v237.Velocity * v236) * CFrame.Angles(v239.X, v239.Y, v239.Z)

        local PartPosition = v237.Part.Position

        if (if Vector3.new(PartPosition.X - self.Center.X, 0, PartPosition.Z - self.Center.Z).Magnitude > 20 then 17.7 else self.WaterY - 1) > PartPosition.Y or v237.Age > 1.4 then
            v237.Part:Destroy()
            table.remove(self.Chunks, i)
        end
    end
end

function t1:HeroScreenPoint() -- line: 1478
    local CurrentCamera = workspace.CurrentCamera

    if not self.Hero then
        return CurrentCamera.ViewportSize / 2
    end

    local v242 = CurrentCamera:WorldToScreenPoint(self.Hero.Position)

    return Vector2.new(v242.X, v242.Y)
end

function t1:SetDecor(p180, p181) -- line: 1487
    -- upvalues: ReplicatedStorage (copy)
    local StageDecor = self.World:FindFirstChild("StageDecor")
    local IceFishingStages = ReplicatedStorage.Prefabs.Assets:FindFirstChild("IceFishingStages")

    if StageDecor and IceFishingStages then
        local v243 = string.format("Stage %02d %s", p180, p181)
        local v244 = IceFishingStages:FindFirstChild(v243)

        if not v244 or StageDecor:FindFirstChild(v243) then
            return
        end

        StageDecor:ClearAllChildren()

        local clone = v244:Clone()

        clone:PivotTo(self.World.Map.Center.CFrame)
        clone.Parent = StageDecor
    end
end

function t1:SetSchool(p183) -- line: 1504
    self.Hole:BuildSchool(self.Fish, p183)
end

function t1:Destroy() -- line: 1508
    self:Cancel()

    if self.Connection then
        self.Connection:Disconnect()
        self.Connection = nil
    end

    self:RestoreIce()
    self.Hole:Destroy()
    self.Folder:Destroy()

    local StageDecor = self.World:FindFirstChild("StageDecor")

    if StageDecor then
        StageDecor:ClearAllChildren()
    end
end

return t1
