-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Workspace = game:GetService("Workspace")
local t1 = {
    CAST_AXIS = Vector3.new(0, 0, -1),
    CAST_RIGHT = Vector3.new(1, 0, 0)
}
local v1 = RaycastParams.new()

v1.FilterType = Enum.RaycastFilterType.Include

local function waterSheet() -- line: 25
    -- upvalues: Workspace (copy)
    local Water = Workspace:FindFirstChild("Water")
    local Water2 = Water and Water:FindFirstChild("Water")

    return if Water2 and Water2:IsA("Model") then Water2 else nil
end

function t1.SurfaceAt(p1) -- line: 33
    -- upvalues: Workspace (copy), v1 (copy)
    local Water = Workspace:FindFirstChild("Water")
    local Water2 = Water and Water:FindFirstChild("Water")

    if not (Water2 and Water2:IsA("Model")) then
        Water2 = nil
    end

    if Water2 then
        v1.FilterDescendantsInstances = { Water2 }

        local v2 = Workspace:Raycast(p1 + Vector3.new(0, 60, 0), Vector3.new(0, -200, 0), v1)

        if v2 then
            return v2.Position.Y
        end
    end

    return nil
end

function t1.SurfaceY() -- line: 48
    -- upvalues: Workspace (copy)
    local Water = Workspace:FindFirstChild("Water")
    local Water2 = Water and Water:FindFirstChild("Water")

    if not (Water2 and Water2:IsA("Model")) then
        Water2 = nil
    end

    local BasePart = Water2 and Water2:FindFirstChildWhichIsA("BasePart")

    if BasePart then
        return BasePart.Position.Y + BasePart.Size.Y / 2
    end

    return 15.55
end

return t1
