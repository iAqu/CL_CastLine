-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local EventPerformanceManager = require(script.Parent.Parent.Parent.Parent.Map.EventPerformanceManager)
local t1 = {}

t1.__index = t1

local v1 = Color3.fromRGB(44, 100, 148)
local v2 = Color3.fromRGB(235, 250, 255)
local v3 = Color3.fromRGB(232, 246, 255)
local v4 = Random.new()

local function turned(p1, p2) -- line: 44
    return CFrame.Angles(0, math.rad(p2), 0):VectorToWorldSpace(p1)
end

function t1.new(p3, p4) -- line: 48
    -- upvalues: EventPerformanceManager (copy), t1 (copy), v1 (copy), v2 (copy)
    local self = setmetatable({}, t1)

    self.Center = Vector3.new(p4.X, 0, p4.Z)
    self.Folder = Instance.new("Folder")
    self.Folder.Name = "LakeCracks"
    self.Folder.Parent = p3
    self.Capacity = math.floor(math.clamp((EventPerformanceManager.Quality - 0.25) / 0.75, 0, 1) * 66 + 54)
    self.Parts = {}
    self.Fresh = v2
    self.Settled = v1
    self.Token = 0
    self.Goal = 0
    self.Speed = 42
    self:BuildDust()

    for i = 1, self.Capacity do
        local Part = Instance.new("Part")

        Part.Name = "Crack"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Material = Enum.Material.SmoothPlastic
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        Part.Color = v1
        Part.Transparency = 1
        Part.Size = Vector3.new(0.2, 0.06, 0.2)
        Part.Position = self.Center
        Part.Parent = self.Folder
        self.Parts[i] = Part
    end

    self:Seed()

    return self
end

function t1:BuildDust() -- line: 84
    -- upvalues: v3 (copy)
    self.DustPart = Instance.new("Part")
    self.DustPart.Name = "CrackDust"
    self.DustPart.Anchored = true
    self.DustPart.CanCollide = false
    self.DustPart.CanQuery = false
    self.DustPart.CanTouch = false
    self.DustPart.CastShadow = false
    self.DustPart.Transparency = 1
    self.DustPart.Size = Vector3.new(0.5, 0.1, 0.5)
    self.DustPart.Position = self.Center
    self.DustPart.Parent = self.Folder
    self.Dust = Instance.new("ParticleEmitter")
    self.Dust.Texture = "rbxasset://textures/particles/smoke_main.dds"
    self.Dust.Rate = 0
    self.Dust.Enabled = false
    self.Dust.EmissionDirection = Enum.NormalId.Top
    self.Dust.LightInfluence = 0.5
    self.Dust.Color = ColorSequence.new(v3)
    self.Dust.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.9),
        NumberSequenceKeypoint.new(1, 3.6)
    })
    self.Dust.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.62),
        NumberSequenceKeypoint.new(1, 1)
    })
    self.Dust.Lifetime = NumberRange.new(0.5, 0.95)
    self.Dust.Speed = NumberRange.new(1.5, 4.5)
    self.Dust.SpreadAngle = Vector2.new(46, 46)
    self.Dust.Rotation = NumberRange.new(0, 360)
    self.Dust.Parent = self.DustPart
end

function t1:Grow(p7, p8, p9, p10, p11, p12) -- line: 112
    -- upvalues: v4 (copy)
    local v9 = p8
    local v10 = p9
    local v11 = p10
    local v12 = p12
    local n1 = 0

    while true do
        if #self.Segments < self.Capacity and v12 > 0 then
            local Unit = v9:Lerp(Vector3.new(p7.X - self.Center.X, 0, p7.Z - self.Center.Z).Unit, 0.2).Unit
            local v15 = v4:NextNumber(-32, 32)

            v9 = CFrame.Angles(0, math.rad(v15), 0):VectorToWorldSpace(Unit)

            local v16 = v4:NextNumber(2.4, 6.2)
            local v17 = p7 + v9 * v16
            local Magnitude = Vector3.new(v17.X - self.Center.X, 0, v17.Z - self.Center.Z).Magnitude

            if Magnitude > 63 or Magnitude < 20 then
                break
            end

            local v20 = (p7 + v17) / 2
            local Magnitude2 = Vector3.new(v20.X - self.Center.X, 0, v20.Z - self.Center.Z).Magnitude

            table.insert(self.Segments, {
                Start = Vector3.new(p7.X, if Magnitude2 < 25.2 then 17.78 else 18.07, p7.Z),
                Direction = v9,
                Length = v16,
                From = v10,
                To = v10 + v16,
                Width = math.max(v11, 0.14)
            })
            self.MaxArc = math.max(self.MaxArc, v10 + v16)
            v10 += v16
            v11 *= 0.94
            v12 -= 1
            n1 += 1

            if not (p11 and n1 >= 5) then
                if not p11 and v4:NextNumber() < 0.32 then
                    local v25 = if v4:NextInteger(0, 1) == 0 then -1 else 1
                    local v26 = v25 * v4:NextNumber(24, 62)

                    self:Grow(v17, CFrame.Angles(0, math.rad(v26), 0):VectorToWorldSpace(v9), v10, v11 * 0.6, true, 5)
                end

                p7 = v17
                continue
            end
        end

        return
    end
end

function t1:Seed() -- line: 150
    -- upvalues: v4 (copy)
    self.Segments = {}
    self.MaxArc = 1
    self.Front = 0

    local v27 = v4:NextInteger(6, 9)
    local v28 = v4:NextNumber(0, 6.283185307179586)
    local v31 = math.max(math.floor(self.Capacity / v27), 3)

    for i = 1, v27 do
        local v32 = v28 + (i + v4:NextNumber(-0.36, 0.36)) / v27 * 3.141592653589793 * 2
        local v35 = Vector3.new(math.cos(v32), 0, (math.sin(v32)))

        self:Grow(self.Center + v35 * 20.1, v35, 0, 0.66 * v4:NextNumber(0.7, 1.2), false, v31)
    end

    for v36, v37 in ipairs(self.Parts) do
        local v38 = self.Segments[v36]

        if v38 then
            v38.Part = v37
        end

        v37.Transparency = 1
    end
end

function t1:FrontFor(p15) -- line: 171
    if not p15 or p15 <= 1 then
        return 0
    end

    return ((p15 - 1) / 9) ^ 0.8 * self.MaxArc
end

function t1:SetAccent(p17) -- line: 178
    -- upvalues: v1 (copy), v2 (copy)
    self.Fresh = v2:Lerp(p17, 0.25)
    self.Settled = v1:Lerp(p17:Lerp(Color3.new(0, 0, 0), 0.5), 0.6)
end

function t1:SetFront(p19, p20) -- line: 183
    if p19 <= self.Goal then
        return false
    end

    self.Goal = p19
    self.Speed = p20 or 42

    return true
end

function t1:Show(p22) -- line: 192
    -- upvalues: TweenService (copy), EventPerformanceManager (copy), v4 (copy)
    p22.Shown = true

    local Part = p22.Part

    Part.Transparency = 0
    Part.Color = self.Fresh
    TweenService:Create(Part, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Color = self.Settled
    }):Play()

    if v4:NextNumber() < 0.55 * EventPerformanceManager.Quality then
        self.DustPart.Position = p22.Start
        self.Dust:Emit(1)
    end
end

function t1:Step(p24) -- line: 204
    if self.Front >= self.Goal then
        return
    end

    self.Front = math.min(self.Front + self.Speed * p24 * (math.abs((math.sin(os.clock() * 17))) * 1.1 + 0.45), self.Goal)

    for _, v43 in ipairs(self.Segments) do
        if not v43.Done and v43.Part and v43.From < self.Front then
            if not v43.Shown then
                self:Show(v43)
            end

            local v46 = math.max(v43.Length * math.min((self.Front - v43.From) / v43.Length, 1), 0.05)

            v43.Part.Size = Vector3.new(v43.Width, 0.06, v46)
            v43.Part.CFrame = CFrame.lookAt(v43.Start + v43.Direction * v46 / 2, v43.Start + v43.Direction * v46)
            v43.Done = self.Front >= v43.To
        end
    end
end

function t1:Pulse(p26) -- line: 222
    -- upvalues: TweenService (copy)
    for _, v47 in ipairs(self.Segments) do
        if v47.Shown then
            v47.Part.Color = p26 or self.Fresh
            TweenService:Create(v47.Part, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Color = self.Settled
            }):Play()
        end
    end
end

function t1:Heal() -- line: 231
    -- upvalues: TweenService (copy)
    local v48 = false

    for _, v49 in ipairs(self.Segments) do
        if v49.Shown then
            v48 = true
            TweenService:Create(v49.Part, TweenInfo.new(0.7, Enum.EasingStyle.Sine), {
                Transparency = 1
            }):Play()
        end
    end

    self.Goal = 0
    self.Front = 0

    if not v48 then
        return
    end

    self.Segments = {}
    self.Token += 1

    local Token = self.Token

    task.delay(0.7, function() -- line: 247
        -- upvalues: self (copy), Token (copy)
        if Token == self.Token and self.Folder.Parent then
            self:Seed()
        end
    end)
end

return t1
