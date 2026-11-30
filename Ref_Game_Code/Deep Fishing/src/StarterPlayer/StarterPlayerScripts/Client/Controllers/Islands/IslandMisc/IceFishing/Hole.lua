-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local ParentParent = script.Parent.Parent.Parent.Parent
local AnimatedWater = require(ParentParent.Tags.AnimatedWater)
local EventPerformanceManager = require(ParentParent.Map.EventPerformanceManager)
local t1 = {}

t1.__index = t1

local t2 = {
    "Color",
    "Reflectance",
    "Transparency",
    "Material"
}
local t3 = {
    "Color3",
    "Transparency",
    "Texture"
}
local v1 = Vector2.new(1.3, 0.7)
local v2 = Vector2.new(-0.9, 1.2)
local v3 = Vector2.new(0.8, -1.1)
local v4 = Color3.fromRGB(120, 215, 255)
local t4 = {
    {
        Depth = 3.5,
        Alpha = 0.96
    },
    {
        Depth = 7.5,
        Alpha = 0.9
    },
    {
        Depth = 12,
        Alpha = 0.45
    }
}
local v5 = Color3.fromRGB(32, 122, 182)
local t5 = {
    {
        X = -9,
        Z = 6,
        Width = 9,
        Alpha = 0.8,
        Rate = 0.21
    },
    {
        X = 5,
        Z = 9,
        Width = 13,
        Alpha = 0.84,
        Rate = 0.16
    },
    {
        X = 11,
        Z = 1,
        Width = 7,
        Alpha = 0.86,
        Rate = 0.27
    }
}
local v6 = Color3.fromRGB(170, 230, 255)
local v7 = Color3.fromRGB(5, 12, 26)
local v8 = Random.new()

local function plate(p1, p2, p3, p4, p5, p6) -- line: 109
    local Part = Instance.new("Part")

    Part.Name = p1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.SmoothPlastic
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.Color = p5
    Part.Transparency = p6
    Part.Size = p4
    Part.Position = p3
    Part.Parent = p2

    return Part
end

local function eyeRoll(p7, p8, p9, p10) -- line: 128
    local Unit = (p9 - p8).Unit
    local v9 = Unit:Dot(p7.RightVector)

    return math.atan2(Unit:Dot(p7.UpVector), (math.abs(v9))) * math.sign(v9) * math.min(math.abs(v9) / 0.35, 1) * p10
end

function t1.SwimFrame(p11, p12, p13, p14, p15) -- line: 135
    local v14 = if p12.Magnitude > 0.001 then p12.Unit else Vector3.new(1, 0, 0)
    local v15 = CFrame.lookAt(p11, p11 + v14)
    local Angles = CFrame.Angles
    local Unit = (p14 - p11).Unit
    local v16 = Unit:Dot(v15.RightVector)

    return v15 * Angles(0, 0, math.atan2(Unit:Dot(v15.UpVector), (math.abs(v16))) * math.sign(v16) * math.min(math.abs(v16) / 0.35, 1) * p13) * CFrame.Angles(0, p15, 0)
end

function t1.new(p16, p17, p18) -- line: 141
    -- upvalues: t1 (copy)
    local self = setmetatable({}, t1)

    self.World = p16
    self.Center = p17
    self.WaterY = p18
    self.Folder = Instance.new("Folder")
    self.Folder.Name = "IceFishingHole"
    self.Folder.Parent = workspace
    self.Hidden = {}
    self.Flipped = {}
    self.Frame = {}
    self.School = {}
    self.Fear = 0
    self.FearGoal = 0
    self.SeaTimer = 0
    self:BuildWater()
    self:BuildRays()
    self:BuildGlow()
    self:BuildAbyss()
    self:BuildBubbles()
    self:CollectFloes()
    self:WatchSea()

    return self
end

function t1:BuildWater() -- line: 166
    -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy), t4 (copy), v5 (copy), plate (copy)
    local Hole = self.World.Map.Hole

    self.Water = Hole.Water
    self.WaterHome = {
        Transparency = self.Water.Transparency
    }
    self.Water.Transparency = 0.82
    self.Caustics = {}

    local Texture = self.Water:FindFirstChildOfClass("Texture")

    if Texture then
        self.SurfaceTexture = Texture
        self.SurfaceHome = Texture.Transparency
        Texture.Transparency = 0.76
        table.insert(self.Caustics, {
            Texture = Texture,
            Flow = v1
        })

        local clone = Texture:Clone()

        clone.Name = "Sheen"
        clone.Transparency = 0.88
        clone.StudsPerTileU = 27
        clone.StudsPerTileV = 27
        clone.Parent = self.Water
        self.Sheen = clone
        table.insert(self.Caustics, {
            Texture = clone,
            Flow = v2
        })
    end

    self.Floor = Hole.Floor

    local Texture2 = Instance.new("Texture")

    Texture2.Name = "Caustic"
    Texture2.Face = Enum.NormalId.Top
    Texture2.Texture = "rbxassetid://107043091666878"
    Texture2.Color3 = v4
    Texture2.Transparency = 0.9
    Texture2.StudsPerTileU = 19
    Texture2.StudsPerTileV = 19
    Texture2.Parent = self.Floor
    self.FloorTexture = Texture2
    table.insert(self.Caustics, {
        Texture = Texture2,
        Flow = v3
    })
    self.Veils = {}

    for v22, v23 in ipairs(t4) do
        local v25 = Vector3.new(self.Center.X, self.WaterY - v23.Depth, self.Center.Z)

        self.Veils[v22] = plate("HoleVeil", self.Folder, v25, Vector3.new(62, 0.05, 62), v5, v23.Alpha)
    end
end

function t1:ThemeParts() -- line: 206
    local t10 = {
        self.Floor
    }

    for _, v26 in ipairs(self.Veils) do
        table.insert(t10, v26)
    end

    return t10
end

function t1:BuildRays() -- line: 214
    -- upvalues: v5 (copy), t5 (copy), v6 (copy), v8 (copy), plate (copy)
    self.RayHolder = plate("Rays", self.Folder, Vector3.new(self.Center.X, self.WaterY, self.Center.Z), Vector3.new(1, 1, 1), v5, 1)
    self.Rays = {}

    for v27, v28 in ipairs(t5) do
        local Attachment = Instance.new("Attachment")

        Attachment.Position = Vector3.new(v28.X, -0.4, v28.Z)
        Attachment.Parent = self.RayHolder

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Position = Vector3.new(v28.X, 2 - self.WaterY, v28.Z)
        Attachment2.Parent = self.RayHolder

        local Beam = Instance.new("Beam")

        Beam.Attachment0 = Attachment
        Beam.Attachment1 = Attachment2
        Beam.Texture = "rbxassetid://14050983225"
        Beam.TextureMode = Enum.TextureMode.Stretch
        Beam.FaceCamera = true
        Beam.LightInfluence = 0
        Beam.LightEmission = 0.6
        Beam.Width0 = v28.Width
        Beam.Width1 = v28.Width * 1.5
        Beam.Color = ColorSequence.new(v6)
        Beam.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, v28.Alpha),
            NumberSequenceKeypoint.new(0.75, 0.93),
            NumberSequenceKeypoint.new(1, 1)
        })
        Beam.Parent = self.RayHolder
        self.Rays[v27] = {
            Beam = Beam,
            Bottom = Attachment2,
            Home = Attachment2.Position,
            Rate = v28.Rate,
            Phase = v8:NextNumber(0, 6.283185307179586)
        }
    end
end

function t1:BuildGlow() -- line: 241
    -- upvalues: v5 (copy), plate (copy)
    local v31 = plate("HoleGlow", self.Folder, Vector3.new(self.Center.X, self.WaterY - 11.6, self.Center.Z), Vector3.new(64, 0.05, 64), v5, 1)

    self.GlowDecal = Instance.new("Decal")
    self.GlowDecal.Face = Enum.NormalId.Top
    self.GlowDecal.Texture = "rbxassetid://5076152048"
    self.GlowDecal.Transparency = 1
    self.GlowDecal.Parent = v31
end

function t1:BuildAbyss() -- line: 250
    -- upvalues: v7 (copy), plate (copy)
    self.DeepTweens = {}
    plate("Abyss", self.Folder, self.Center, Vector3.new(150, 0.05, 120), v7, 0).CFrame = CFrame.new(self.Center.X, self.WaterY - 48.6, self.Center.Z + 39) * CFrame.Angles(-0.7068583470577035, 0, 0)

    local Terrain = self.World:FindFirstChild("Terrain")
    local Lake = Terrain and Terrain:FindFirstChild("Lake")

    self.Wall = Lake and Lake:FindFirstChild("HoleWall")
    self.WallHome = self.Wall and self.Wall.Transparency
    self.FloorHome = self.Floor.Transparency
end

function t1:BuildBubbles() -- line: 261
    -- upvalues: EventPerformanceManager (copy), v5 (copy), plate (copy)
    self.BubblePart = plate("Bubbles", self.Folder, Vector3.new(self.Center.X, 2, self.Center.Z), Vector3.new(36, 0.5, 36), v5, 1)

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Name = "Ambient"
    ParticleEmitter.Texture = "rbxassetid://77024587778878"
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top
    ParticleEmitter.LightInfluence = 0.5
    ParticleEmitter.LightEmission = 0.4
    ParticleEmitter.Rate = 1.8 * EventPerformanceManager.Quality
    ParticleEmitter.Lifetime = NumberRange.new(2.8, 3.9)
    ParticleEmitter.Speed = NumberRange.new(3.2, 5)
    ParticleEmitter.SpreadAngle = Vector2.new(7, 7)
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.28),
        NumberSequenceKeypoint.new(1, 0.55)
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.4),
        NumberSequenceKeypoint.new(0.85, 0.5),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Parent = self.BubblePart
    self.Ambient = ParticleEmitter
    self.BurstPart = plate("Burst", self.Folder, self.BubblePart.Position, Vector3.new(3, 1, 3), v5, 1)

    local clone = ParticleEmitter:Clone()

    clone.Name = "Burst"
    clone.Rate = 0
    clone.Enabled = false
    clone.Lifetime = NumberRange.new(0.7, 1.4)
    clone.Speed = NumberRange.new(6, 15)
    clone.SpreadAngle = Vector2.new(46, 46)
    clone.Acceleration = Vector3.new(0, 7, 0)
    clone.Drag = 1.5
    clone.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.5),
        NumberSequenceKeypoint.new(1, 1.05)
    })
    clone.Parent = self.BurstPart
    self.Burst = clone
end

function t1:BubbleBurst(p26, p27) -- line: 292
    -- upvalues: EventPerformanceManager (copy)
    self.BurstPart.Position = p26
    self.Burst:Emit((math.max(math.floor(p27 * EventPerformanceManager.Quality + 0.5), 1)))
end

function t1:CollectFloes() -- line: 297
    -- upvalues: v8 (copy)
    self.FloeBodies = {}

    for _, descendant in ipairs(self.World.Map.Hole.Floes:GetDescendants()) do
        if descendant:IsA("BasePart") then
            table.insert(self.FloeBodies, {
                Offset = Vector3.new(0, 0, 0),
                Velocity = Vector3.new(0, 0, 0),
                Part = descendant,
                Home = descendant.CFrame,
                Phase = v8:NextNumber(0, 6.283185307179586)
            })
        end
    end
end

function t1:Shove(p30, p31) -- line: 312
    for _, v34 in ipairs(self.FloeBodies) do
        local v35 = v34.Home.Position - p30
        local v36 = Vector3.new(v35.X, 0, v35.Z)

        if v36.Magnitude > 0.1 then
            v34.Velocity = v34.Velocity + v36.Unit * 26 * p31 * math.clamp(1 - v36.Magnitude / 44, 0.25, 1)
        end
    end
end

function t1:StepFloes(p33, p34) -- line: 322
    local v39 = math.min(p33, 0.03333333333333333)

    for _, v40 in ipairs(self.FloeBodies) do
        v40.Velocity += (-5 * v40.Offset - 2.4 * v40.Velocity) * v39
        v40.Offset += v40.Velocity * v39

        local v42 = math.sin(p34 * 0.9 + v40.Phase)
        local v44 = math.cos(p34 * 0.9 * 0.8 + v40.Phase) * 0.027925268031909273

        v40.Part.CFrame = (v40.Home + v40.Offset + Vector3.new(0, v42 * 0.14, 0)) * CFrame.Angles(v44, 0, v44 * 0.6)
    end
end

function t1:SetFear(p36) -- line: 333
    self.FearGoal = p36
end

function t1:ClearSchool() -- line: 337
    for _, v47 in ipairs(self.School) do
        v47.Model:Destroy()
    end

    self.School = {}
end

function t1:BuildSchool(p39, p40) -- line: 344
    -- upvalues: EventPerformanceManager (copy), v8 (copy)
    self:ClearSchool()

    for _ = 1, math.floor(3 + 4 * EventPerformanceManager.Quality + 0.5) do
        local v49 = p40[v8:NextInteger(1, #p40)]

        local function v50() -- line: 349
            -- upvalues: p39 (copy), v49 (copy)
            return p39:GetInstance({
                Name = v49,
                Data = {}
            })
        end

        local ok, result = pcall(v50)

        if ok and result then
            result:PivotTo(CFrame.lookAt(Vector3.new(0, 0, 0), (Vector3.new(1, 0, 0))))

            local _, BoundingBox = result:GetBoundingBox()

            for _, descendant in ipairs(result:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = true
                    descendant.CanCollide = false
                    descendant.CanQuery = false
                    descendant.CanTouch = false
                    descendant.CastShadow = false
                end
            end

            result:ScaleTo(v8:NextNumber(4.4, 7.5) / BoundingBox.Z)
            result.Parent = self.Folder
            table.insert(self.School, {
                Model = result,
                Angle = v8:NextNumber(0, 6.283185307179586),
                Radius = v8:NextNumber(8, 18),
                Depth = v8:NextNumber(3.5, 10),
                Speed = v8:NextNumber(0.28, 0.55) * (v8:NextInteger(0, 1) == 0 and -1 or 1),
                Phase = v8:NextNumber(0, 6.283185307179586)
            })
        end
    end
end

function t1:StepSchool(p42, p43, p44) -- line: 378
    local v51 = if self.FearGoal > self.Fear then 4 else 0.35

    self.Fear = self.Fear + (self.FearGoal - self.Fear) * (1 - math.exp(-v51 * p42))

    local Fear2 = self.Fear
    local v54 = self.SchoolHide or 27
    local v57 = v54 + ((if self.DeepOpen then 46 else 27) - v54) * (1 - math.exp(-1.5 * p42))

    self.SchoolHide = v57

    local v59 = 1 - math.exp(-5 * p42)
    local v61 = 1 - math.exp(-1.2 * p42)

    for _, v62 in ipairs(self.School) do
        v62.Angle += v62.Speed * (1 + Fear2 * 3.5) * p42

        local v64 = v62.Radius + math.sin(p43 * 0.4 + v62.Phase) * 1.6
        local v65 = v64 + (v57 - v64) * Fear2
        local v67 = v62.Depth + math.sin(p43 * 0.55 + v62.Phase * 2) * 0.8
        local v71 = Vector3.new(self.Center.X + math.cos(v62.Angle) * v65, self.WaterY - v67, self.Center.Z + math.sin(v62.Angle) * v65)
        local v72 = if v62.Speed >= 0 then 1 else -1
        local v75 = Vector3.new(-math.sin(v62.Angle), 0, (math.cos(v62.Angle))) * v72
        local v76 = if v62.Position then v71 - v62.Position else Vector3.new(0, 0, 0)

        v62.Position = v71

        if v76.Magnitude > 0.001 then
            v75 = v76.Unit
        end

        if v62.LeapAt then
            local v77 = (p43 - v62.LeapAt) / 0.85

            if v77 >= 1 then
                v62.LeapAt = nil
            else
                v71 += Vector3.new(0, 1, 0) * (v67 + 5.5) * math.sin(v77 * 3.141592653589793)
                v75 += Vector3.new(0, 1.3, 0) * math.cos(v77 * 3.141592653589793)

                local v81 = v71.Y > self.WaterY

                if v81 ~= v62.Above then
                    v62.Above = v81

                    if self.OnSurface then
                        self.OnSurface(v71, v81)
                    end
                end
            end
        end

        local v82 = if v62.Look then v62.Look:Lerp(v75.Unit, v59) else v75.Unit

        v62.Look = v82

        local v83 = CFrame.lookAt(v71, v71 + v82)
        local Unit = (p44 - v71).Unit
        local v84 = Unit:Dot(v83.RightVector)
        local v89 = math.atan2(Unit:Dot(v83.UpVector), (math.abs(v84))) * math.sign(v84) * math.min(math.abs(v84) / 0.35, 1) * 0.55

        v62.Roll = if v62.Roll then v62.Roll + (v89 - v62.Roll) * v61 else v89
        v62.Model:PivotTo(v83 * CFrame.Angles(0, 0, v62.Roll))
    end
end

function t1:StepLeap(p46) -- line: 425
    -- upvalues: EventPerformanceManager (copy), v8 (copy)
    if #self.School == 0 or self.Fear > 0.08 or self.FearGoal > 0 or EventPerformanceManager.Quality < 0.45 then
        return
    end

    if not self.LeapNext then
        self.LeapNext = p46 + v8:NextNumber(6, 15)
    end

    if not (self.LeapNext <= p46) then
        return
    end

    self.LeapNext = p46 + v8:NextNumber(6, 15)

    local v90 = self.School[v8:NextInteger(1, #self.School)]

    v90.LeapAt = p46
    v90.Above = false
end

function t1:WatchSea() -- line: 440
    self:CutSea()

    local WaterPatch = workspace:FindFirstChild("WaterPatch")

    if WaterPatch then
        self.SeaConnection = WaterPatch.ChildAdded:Connect(function() -- line: 444
            -- upvalues: self (copy)
            self.SeaTimer = 2
        end)
    end
end

function t1:FlipTexture(p49) -- line: 450
    local Texture = p49:FindFirstChildOfClass("Texture")

    if Texture and not self.Flipped[Texture] then
        self.Flipped[Texture] = Texture.Face
        Texture.Face = Enum.NormalId.Bottom
    end
end

function t1:FlipSlab() -- line: 458
    local Water = workspace:FindFirstChild("Water")
    local Water2 = Water and Water:FindFirstChild("Water")

    if Water2 then
        for _, child in ipairs(Water2:GetChildren()) do
            if child:IsA("BasePart") and math.abs(child.Position.X - self.Center.X) < child.Size.X / 2 and math.abs(child.Position.Z - self.Center.Z) < child.Size.Z / 2 then
                self:FlipTexture(child)
            end
        end
    end
end

function t1:CutSea() -- line: 471
    local WaterPatch = workspace:FindFirstChild("WaterPatch")

    if not WaterPatch then
        return
    end

    self:FlipSlab()

    local v93 = self.Water.Size.X / 2
    local v94 = self.Center.X - v93
    local v95 = self.Center.X + v93
    local v96 = self.Center.Z - v93
    local v97 = self.Center.Z + v93

    for _, child in ipairs(WaterPatch:GetChildren()) do
        for _, child in ipairs(child:GetChildren()) do
            local Position, Size = child.Position, child.Size

            if v94 < Position.X + Size.X / 2 and Position.X - Size.X / 2 < v95 and v96 < Position.Z + Size.Z / 2 and Position.Z - Size.Z / 2 < v97 then
                self.Hidden[child] = true
                child.LocalTransparencyModifier = 1
                self:FlipTexture(child)
            end
        end
    end

    self:BuildFrame()
    self:MirrorFrame()
end

function t1:BuildFrame() -- line: 494
    -- upvalues: AnimatedWater (copy), plate (copy)
    if #self.Frame > 0 then
        return
    end

    local v98 = next(self.Hidden)

    if v98 then
        local n1 = 1e999
        local n2 = (-1e999)
        local n3 = 1e999
        local n4 = (-1e999)

        for v99 in pairs(self.Hidden) do
            n1 = math.min(n1, v99.Position.X - v99.Size.X / 2)
            n2 = math.max(n2, v99.Position.X + v99.Size.X / 2)
            n3 = math.min(n3, v99.Position.Z - v99.Size.Z / 2)
            n4 = math.max(n4, v99.Position.Z + v99.Size.Z / 2)
        end

        local v104 = self.Center.X - 88
        local v105 = self.Center.X + 88
        local v106 = self.Center.Z - 88
        local v107 = self.Center.Z + 88
        local t13 = {
            { n1, n2, n3, v106 },
            { n1, n2, v107, n4 },
            { n1, v104, v106, v107 },
            { v105, n2, v106, v107 }
        }
        local Texture = v98:FindFirstChildOfClass("Texture")
        local v108 = Texture and AnimatedWater.Textures[Texture]
        local v109, v110

        if v108 then
            v110 = v108.U
            v109 = v108.V
        else
            v110 = if Texture then Texture.OffsetStudsU else 0
            v109 = if Texture then Texture.OffsetStudsV else 0
        end

        for _, v111 in ipairs(t13) do
            local v112 = v111[2] - v111[1]
            local v113 = v111[4] - v111[3]

            if v112 > 0 and v113 > 0 then
                local v114 = (v111[1] + v111[2]) / 2
                local v115 = (v111[3] + v111[4]) / 2
                local v117 = plate("SeaFrame", nil, Vector3.new(v114, v98.Position.Y, v115), Vector3.new(v112, v98.Size.Y, v113), v98.Color, v98.Transparency)

                if Texture then
                    local clone = Texture:Clone()

                    clone.OffsetStudsU = (v110 - (v114 - v98.Position.X)) % Texture.StudsPerTileU
                    clone.OffsetStudsV = (v109 - (v115 - v98.Position.Z)) % Texture.StudsPerTileV
                    clone.Parent = v117
                    v117:AddTag("AnimatedWater")
                end

                v117.Parent = self.Folder
                table.insert(self.Frame, v117)
            end
        end
    end
end

function t1:MirrorFrame() -- line: 539
    -- upvalues: t2 (copy), t3 (copy)
    local v118 = next(self.Hidden)

    if v118 then
        local Texture = v118:FindFirstChildOfClass("Texture")

        for _, v119 in ipairs(self.Frame) do
            for _, v120 in ipairs(t2) do
                v119[v120] = v118[v120]
            end

            local Texture2 = v119:FindFirstChildOfClass("Texture")

            if Texture2 and Texture then
                for _, v121 in ipairs(t3) do
                    Texture2[v121] = Texture[v121]
                end
            end
        end
    end
end

function t1:StepCaustics(p55) -- line: 558
    for _, v122 in ipairs(self.Caustics) do
        local Texture = v122.Texture

        Texture.OffsetStudsU = p55 * v122.Flow.X % Texture.StudsPerTileU
        Texture.OffsetStudsV = p55 * v122.Flow.Y % Texture.StudsPerTileV
    end
end

function t1:StepRays(p57) -- line: 566
    for _, v123 in ipairs(self.Rays) do
        v123.Bottom.Position = v123.Home + Vector3.new(math.sin(p57 * v123.Rate + v123.Phase) * 5, 0, math.cos(p57 * v123.Rate * 0.7 + v123.Phase) * 5)
    end
end

function t1:SetGlow(p59, p60) -- line: 572
    -- upvalues: EventPerformanceManager (copy)
    if p59 then
        self.GlowColor = p59
    end

    self.GlowGoal = p60
    self.Ambient.Rate = 1.8 * EventPerformanceManager.Quality * (1 + p60 * 6)
end

function t1:OpenDeep(p62) -- line: 580
    -- upvalues: t4 (copy)
    if self.Destroyed or (self.DeepOpen or false) == p62 then
        return
    end

    self.DeepOpen = p62

    local v128 = TweenInfo.new(if p62 then 0.7 else 1.1, Enum.EasingStyle.Sine)

    self:DeepTween(self.Veils[#self.Veils], v128, if p62 then 1 else t4[#t4].Alpha)
    self:DeepTween(self.Floor, v128, if p62 then 1 else self.FloorHome)
    self:DeepTween(self.FloorTexture, v128, p62 and 1 or 0.9)

    if self.Wall then
        self:DeepTween(self.Wall, v128, if p62 then 1 else self.WallHome)
    end
end

function t1:DeepTween(p64, p65, p66) -- line: 594
    -- upvalues: TweenService (copy)
    if self.DeepTweens[p64] then
        self.DeepTweens[p64]:Cancel()
    end

    self.DeepTweens[p64] = TweenService:Create(p64, p65, {
        Transparency = p66
    })
    self.DeepTweens[p64]:Play()
end

function t1:StepGlow(p68, p69) -- line: 602
    -- upvalues: Lighting (copy), v6 (copy)
    local v129 = self.GlowGoal or 0
    local v130 = self.GlowLevel or 0
    local v133 = v130 + (v129 - v130) * (1 - math.exp(-2.2 * p69))

    if v129 <= 0 and v133 < 0.01 then
        v133 = 0
    end

    self.GlowLevel = v133

    local v136 = math.clamp((math.abs(Lighting.ClockTime - 12.5) - 5) / 2.5, 0, 1)

    self.GlowScale = (self.GlowScale or 1) + ((if self.DeepOpen then 0.3 else 1) - (self.GlowScale or 1)) * (1 - math.exp(-4.4 * p69))

    local v140 = (v136 * 0.35000000000000003 + 0.2) * self.GlowScale
    local v142 = v133 * (math.sin(p68 * 3.1) * 0.26 + 0.74)
    local Color = self.Veils[1].Color
    local v143 = Color3.new(Color.R * 2.1, Color.G * 2.1, Color.B * 2.1)

    if v133 > 0 then
        local GlowColor = self.GlowColor
        local v144 = v136 * 1.2 + 1

        v143 = v143:Lerp(Color3.new(GlowColor.R * v144, GlowColor.G * v144, GlowColor.B * v144), (math.min(v142 * 2, 1)))
    end

    self.GlowDecal.Color3 = v143
    self.GlowDecal.Transparency = 1 - math.max(v140, v142 * 0.92 * self.GlowScale)

    if not (v133 > 0 or self.RaysTinted) then
        return
    end

    self.RaysTinted = v133 > 0

    local v148 = ColorSequence.new(v6:Lerp(self.GlowColor, v142 * 0.7))

    for _, v149 in ipairs(self.Rays) do
        v149.Beam.Color = v148
    end
end

function t1:Step(p71) -- line: 632
    self.SeaTimer += p71

    if self.SeaTimer >= 2 then
        self.SeaTimer = 0
        self:CutSea()
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        local CFramePosition = CurrentCamera.CFrame.Position

        if not ((CFramePosition - self.Center).Magnitude > 260) then
            local elapsed = os.clock()

            self.SlowStep = (self.SlowStep or 0) + p71

            if self.SlowStep >= 0.05 then
                local SlowStep = self.SlowStep

                self.SlowStep = 0
                self:StepCaustics(elapsed)
                self:StepRays(elapsed)
                self:StepGlow(elapsed, SlowStep)
            end

            self:StepFloes(p71, elapsed)
            self:StepLeap(elapsed)
            self:StepSchool(p71, elapsed, CFramePosition)
        end
    end
end

function t1:Destroy() -- line: 660
    self.Destroyed = true

    if self.SeaConnection then
        self.SeaConnection:Disconnect()
        self.SeaConnection = nil
    end

    for v150 in pairs(self.Hidden) do
        v150.LocalTransparencyModifier = 0
    end

    self.Hidden = {}

    for v151, v152 in pairs(self.Flipped) do
        v151.Face = v152
    end

    self.Flipped = {}

    for _, v153 in pairs(self.DeepTweens) do
        v153:Cancel()
    end

    self.DeepTweens = {}
    self.Floor.Transparency = self.FloorHome

    if self.Wall then
        self.Wall.Transparency = self.WallHome
    end

    self.Water.Transparency = self.WaterHome.Transparency

    if self.SurfaceTexture then
        self.SurfaceTexture.Transparency = self.SurfaceHome
    end

    if self.Sheen then
        self.Sheen:Destroy()
    end

    self.FloorTexture:Destroy()

    for _, v154 in ipairs(self.FloeBodies) do
        v154.Part.CFrame = v154.Home
    end

    self.Folder:Destroy()
end

return t1
