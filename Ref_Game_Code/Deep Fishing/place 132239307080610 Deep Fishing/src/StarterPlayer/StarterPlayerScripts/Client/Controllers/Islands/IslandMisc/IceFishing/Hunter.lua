-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Hole = require(script.Parent.Hole)
local t1 = {}

t1.__index = t1

local v1 = Color3.fromRGB(5, 13, 24)

local function strip(p1) -- line: 16
    -- upvalues: v1 (copy)
    for _, descendant in ipairs(p1:GetDescendants()) do
        if descendant:IsA("BasePart") then
            if descendant.Transparency >= 1 then
                descendant:Destroy()
            else
                descendant.Anchored = true
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
                descendant.CastShadow = false
                descendant.Material = Enum.Material.SmoothPlastic
                descendant.Reflectance = 0
                descendant.Color = v1
                descendant.Transparency = 0

                if descendant:IsA("MeshPart") then
                    descendant.TextureID = ""
                end
            end
        elseif descendant:IsA("SpecialMesh") then
            descendant.TextureId = ""
        elseif not descendant:IsA("BasePart") then
            descendant:Destroy()
        end
    end
end

function t1.new(p2, p3, p4, p5) -- line: 43
    -- upvalues: t1 (copy), strip (copy)
    local function v2() -- line: 44
        -- upvalues: p2 (copy), p4 (copy)
        return p2:GetInstance({
            Name = p4,
            Data = {}
        })
    end

    local ok, result = pcall(v2)

    if not ok or not result then
        return nil
    end

    local self = setmetatable({}, t1)

    result:PivotTo(CFrame.lookAt(Vector3.new(0, 0, 0), (Vector3.new(1, 0, 0))))

    local _, BoundingBox = result:GetBoundingBox()

    strip(result)
    result.PrimaryPart = nil
    result.WorldPivot = CFrame.lookAt(Vector3.new(0, 0, 0), (Vector3.new(1, 0, 0)))
    result:ScaleTo(p5 / BoundingBox.Z)
    result.Parent = p3
    self.Model = result
    self.Length = p5
    self.Reach = math.max(BoundingBox.X, BoundingBox.Y) * p5 / BoundingBox.Z / 2
    self.Phase = 0
    self.Speed = 0
    self.LastAt = os.clock()

    return self
end

function t1:Pose(p7, p8) -- line: 67
    -- upvalues: Hole (copy)
    local elapsed = os.clock()
    local v5 = math.min(elapsed - self.LastAt, 0.1)

    self.LastAt = elapsed

    if self.Position and v5 > 0 then
        local v6 = (p7 - self.Position).Magnitude / v5

        self.Speed = self.Speed + (v6 - self.Speed) * (1 - math.exp(v5 * -8))
    end

    self.Phase += v5 * (4.5 + self.Speed * 0.42)

    local v10 = math.min(self.Speed / 28, 1) * 7 + 4
    local v11 = math.sin(self.Phase) * math.rad(v10)

    self.Position = p7
    self.Heading = p8
    self.Model:PivotTo(Hole.SwimFrame(p7, p8, 0.8, workspace.CurrentCamera.CFrame.Position, v11))
end

function t1:Destroy() -- line: 83
    self.Model:Destroy()
end

return t1
