-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

t1.__index = t1

local v1 = Color3.fromRGB(8, 30, 56)
local v2 = Random.new()

function t1.new(p1, p2) -- line: 33
    -- upvalues: t1 (copy), v1 (copy), v2 (copy)
    local self = setmetatable({}, t1)

    self.Center = p2
    self.Part = Instance.new("Part")
    self.Part.Name = "GiantShadow"
    self.Part.Anchored = true
    self.Part.CanCollide = false
    self.Part.CanQuery = false
    self.Part.CanTouch = false
    self.Part.CastShadow = false
    self.Part.Transparency = 1
    self.Part.Size = Vector3.new(46, 0.02, 17.25)
    self.Part.Position = Vector3.new(p2.X, 18.05, p2.Z)
    self.Part.Parent = p1
    self.Decal = Instance.new("Decal")
    self.Decal.Face = Enum.NormalId.Top
    self.Decal.Texture = "rbxassetid://125830800252829"
    self.Decal.Color3 = v1
    self.Decal.Transparency = 1
    self.Decal.Parent = self.Part
    self.Alpha = 0
    self.Goal = 0
    self.Fade = 0.9
    self.Live = false
    self.Angle = 0
    self.Direction = 1
    self.PassAt = os.clock() + v2:NextNumber(13.5, 55)

    return self
end

function t1:Summon(p4) -- line: 63
    -- upvalues: v2 (copy)
    self.Heat = p4

    local v4 = 46 + 38 * p4

    self.Part.Size = Vector3.new(v4, 0.02, v4 * 0.375)
    self.Radius = 34 + 4 * p4
    self.Turn = 0.36 + 0.14 * p4
    self.Goal = 0.42 + 0.3 * p4
    self.Fade = 0.9
    self.Once = false

    if self.Live then
        return
    end

    self.Live = true
    self:Enter(v2:NextInteger(0, 1) == 0 and -1 or 1)
    self.Angle += self.Direction * 1.7 * 0.25
    self.Alpha = 0
end

function t1:Enter(p6) -- line: 80
    self.Direction = p6
    self.Angle = 1.5707963267948966 - p6 * 1.7
end

function t1:Hide() -- line: 85
    self.Live = false
    self.Goal = 0
    self.Alpha = 0
    self.Decal.Transparency = 1
end

function t1:Dismiss(p9) -- line: 92
    self.Goal = 0
    self.Fade = p9 and 5 or 1.8
end

function t1:WantsPass() -- line: 97
    return not self.Live and os.clock() >= self.PassAt
end

function t1:Pass() -- line: 101
    -- upvalues: v2 (copy)
    self.PassAt = os.clock() + v2:NextNumber(45, 110)
    self:Summon(0.3)
    self.Once = true
end

function t1:Step(p13) -- line: 107
    if self.Live then
        self.Alpha = self.Alpha + (self.Goal - self.Alpha) * (1 - math.exp(-self.Fade * p13))

        if self.Goal <= 0 and self.Alpha < 0.01 then
            self:Hide()

            return
        end

        self.Angle += self.Direction * self.Turn * p13

        local v8 = (self.Angle - 1.5707963267948966) * self.Direction

        if v8 >= 1.7 then
            if self.Once then
                self:Hide()

                return
            end

            v8 = -1.7
            self:Enter(-self.Direction)
        end

        local v12 = math.clamp((v8 + 1.7) / 0.5, 0, 1) * math.clamp((1.7 - v8) / 0.5, 0, 1)
        local elapsed = os.clock()
        local v14 = self.Radius + math.sin(elapsed * 0.45) * 2
        local v17 = Vector3.new(self.Center.X + math.cos(self.Angle) * v14, 18.05, self.Center.Z + math.sin(self.Angle) * v14)
        local v20 = Vector3.new(-math.sin(self.Angle), 0, (math.cos(self.Angle))) * self.Direction
        local v23 = -CFrame.Angles(0, math.rad(math.sin(elapsed * 1.1) * 4), 0):VectorToWorldSpace(v20)

        self.Part.CFrame = CFrame.fromMatrix(v17, v23, Vector3.new(0, 1, 0), v23:Cross((Vector3.new(0, 1, 0))))
        self.Decal.Transparency = 1 - self.Alpha * v12
    end
end

return t1
