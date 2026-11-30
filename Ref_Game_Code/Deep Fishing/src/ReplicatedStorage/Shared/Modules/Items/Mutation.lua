-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local MutationConfig = require(ReplicatedStorage.Shared.Config.MutationConfig)
local v1 = Color3.fromRGB(255, 255, 255)
local v2 = Color3.fromRGB(190, 190, 190)
local t1 = {
    {
        Normal = Vector3.new(-0, -0, -1),
        Right = Vector3.new(-1, -0, -0),
        Up = Vector3.new(0, 1, 0),
        Face = Enum.NormalId.Front
    },
    {
        Normal = Vector3.new(0, 0, 1),
        Right = Vector3.new(1, 0, 0),
        Up = Vector3.new(0, 1, 0),
        Face = Enum.NormalId.Back
    },
    {
        Normal = Vector3.new(1, 0, 0),
        Right = Vector3.new(-0, -0, -1),
        Up = Vector3.new(0, 1, 0),
        Face = Enum.NormalId.Right
    },
    {
        Normal = Vector3.new(-1, -0, -0),
        Right = Vector3.new(0, 0, 1),
        Up = Vector3.new(0, 1, 0),
        Face = Enum.NormalId.Left
    },
    {
        Normal = Vector3.new(0, 1, 0),
        Right = Vector3.new(-1, -0, -0),
        Up = Vector3.new(0, 0, 1),
        Face = Enum.NormalId.Top
    },
    {
        Normal = Vector3.new(-0, -1, -0),
        Right = Vector3.new(1, 0, 0),
        Up = Vector3.new(0, 0, 1),
        Face = Enum.NormalId.Bottom
    }
}
local t2 = {}

local function matches(p1, p2) -- line: 30
    if math.abs(p1.R - p2.R) <= 0.00196078431372549 then
        if not (math.abs(p1.G - p2.G) <= 0.00196078431372549) then
            return false
        end

        return math.abs(p1.B - p2.B) <= 0.00196078431372549
    end

    return false
end

local function tint(p3, p4) -- line: 36
    p3.Color = p4

    local SurfaceAppearance = p3:FindFirstChildOfClass("SurfaceAppearance")

    if SurfaceAppearance then
        SurfaceAppearance.Color = p4
    end
end

local function inkFor(p5, p6) -- line: 44
    local v6 = p5.Normal:Dot(p6)

    if v6 > 0.7 then
        return "rbxassetid://111414010068251"
    end

    if v6 < -0.7 then
        return nil
    end

    local v7 = p5.Right:Dot(p6)
    local v8 = p5.Up:Dot(p6)

    if math.abs(v7) >= math.abs(v8) then
        if v7 > 0 then
            return "rbxassetid://97089148847117"
        end

        return "rbxassetid://111453981185870"
    end

    if v8 < 0 then
        return "rbxassetid://85032793146558"
    end

    return "rbxassetid://75362276139772"
end

local function paintSplit(p7, p8) -- line: 59
    -- upvalues: v1 (copy), v2 (copy), t1 (copy), inkFor (copy)
    local v9 = p7:FindFirstChild("Hitbox") or p7.PrimaryPart

    if not (v9 and v9:IsA("BasePart")) then
        return
    end

    local v10 = if v9.Size.Y > v9.Size.Z and v9.Size.Y > v9.Size.X then Vector3.new(-0, -1, -0) elseif v9.Size.X > v9.Size.Z then Vector3.new(1, 0, 0) else Vector3.new(0, 0, 1)
    local v11 = v9.CFrame:VectorToWorldSpace(v10)
    local t3 = {}
    local n1 = 1e999
    local n2 = (-1e999)

    for _, v12 in ipairs(p7:QueryDescendants("BasePart")) do
        if v12 ~= v9 and not (v12.Transparency >= 1) then
            local v13

            if v12:FindFirstChildOfClass("SurfaceAppearance") ~= nil then
                v13 = true
            else
                local Color = v12.Color

                v13 = false

                if math.abs(Color.R - v1.R) <= 0.00196078431372549 and math.abs(Color.G - v1.G) <= 0.00196078431372549 then
                    v13 = math.abs(Color.B - v1.B) <= 0.00196078431372549
                end

                if not v13 then
                    local Color = v12.Color

                    v13 = false

                    if math.abs(Color.R - v2.R) <= 0.00196078431372549 and math.abs(Color.G - v2.G) <= 0.00196078431372549 then
                        v13 = math.abs(Color.B - v2.B) <= 0.00196078431372549
                    end
                end
            end

            local v20 = v12.Position:Dot(v11)
            local CFrame = v12.CFrame
            local v26 = math.abs((CFrame.RightVector:Dot(v11))) * v12.Size.X / 2 + math.abs((CFrame.UpVector:Dot(v11))) * v12.Size.Y / 2 + math.abs((CFrame.LookVector:Dot(v11))) * v12.Size.Z / 2

            n1 = math.min(n1, v20 - v26)
            n2 = math.max(n2, v20 + v26)

            if v13 then
                table.insert(t3, {
                    Part = v12,
                    From = v20 - v26,
                    To = v20 + v26
                })
            end
        end
    end

    local v29 = (n1 + n2) / 2

    for _, v30 in ipairs(t3) do
        local Part = v30.Part

        if v30.To <= v29 then
            local PrimaryColor = p8.PrimaryColor

            Part.Color = PrimaryColor

            local SurfaceAppearance = Part:FindFirstChildOfClass("SurfaceAppearance")

            if SurfaceAppearance then
                SurfaceAppearance.Color = PrimaryColor
            end
        elseif v29 <= v30.From then
            local SecondaryColor = p8.SecondaryColor

            Part.Color = SecondaryColor

            local SurfaceAppearance = Part:FindFirstChildOfClass("SurfaceAppearance")

            if SurfaceAppearance then
                SurfaceAppearance.Color = SecondaryColor
            end
        else
            local PrimaryColor = p8.PrimaryColor

            Part.Color = PrimaryColor

            local SurfaceAppearance = Part:FindFirstChildOfClass("SurfaceAppearance")

            if SurfaceAppearance then
                SurfaceAppearance.Color = PrimaryColor
            end

            local v31 = Part.CFrame:VectorToObjectSpace(v11)

            for _, v32 in ipairs(t1) do
                local v33 = inkFor(v32, v31)

                if v33 then
                    local Decal = Instance.new("Decal")

                    Decal.Name = "SplitInk"
                    Decal.Texture = v33
                    Decal.Face = v32.Face
                    Decal.Parent = Part
                end
            end
        end
    end
end

function t2.Apply(p9, p10) -- line: 118
    -- upvalues: MutationConfig (copy), v1 (copy), v2 (copy), paintSplit (copy)
    local v34 = MutationConfig.Get(p10)

    if v34 then
        if v34.Split then
            paintSplit(p9, v34)
        else
            local SurfaceAppearance = p9:QueryDescendants("SurfaceAppearance")

            if #SurfaceAppearance > 0 then
                for _, v35 in ipairs(SurfaceAppearance) do
                    v35.Color = v34.SkinColor or v34.SurfaceColor

                    local Parent = v35.Parent

                    if Parent and Parent:IsA("BasePart") then
                        Parent.Color = v34.SkinColor or v34.SurfaceColor
                    end
                end
            else
                for _, v36 in ipairs(p9:QueryDescendants("BasePart")) do
                    local Color = v36.Color
                    local v37 = Color.R - v1.R

                    if math.abs(v37) <= 0.00196078431372549 and math.abs(Color.G - v1.G) <= 0.00196078431372549 and math.abs(Color.B - v1.B) <= 0.00196078431372549 then
                        v36.Color = v34.PrimaryColor
                    else
                        local Color = v36.Color

                        if math.abs(Color.R - v2.R) <= 0.00196078431372549 and math.abs(Color.G - v2.G) <= 0.00196078431372549 and math.abs(Color.B - v2.B) <= 0.00196078431372549 then
                            v36.Color = v34.SecondaryColor
                        end
                    end
                end
            end
        end

        return true
    end

    warn("mutation_unknown:", p10)

    return false
end

return t2
