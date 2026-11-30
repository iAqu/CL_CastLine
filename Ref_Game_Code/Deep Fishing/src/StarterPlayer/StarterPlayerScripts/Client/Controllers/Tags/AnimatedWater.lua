-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local RunService = game:GetService("RunService")
local v1 = Vector2.new(1, 0)
local t1 = {}

t1.Textures = {}

local function resolveRate(p1) -- line: 16
    -- upvalues: v1 (copy)
    local FlowDirection = p1:GetAttribute("FlowDirection")

    if typeof(FlowDirection) ~= "Vector2" or FlowDirection.Magnitude < 1E-04 then
        FlowDirection = v1
    end

    local FlowSpeed = p1:GetAttribute("FlowSpeed")

    if type(FlowSpeed) ~= "number" then
        FlowSpeed = 1
    end

    return FlowDirection.Unit * FlowSpeed
end

local function resolveTextures(p2) -- line: 28
    if p2:IsA("Texture") then
        return { p2 }
    end

    local t2 = {}

    for _, child in ipairs(p2:GetChildren()) do
        if child:IsA("Texture") then
            table.insert(t2, child)
        end
    end

    return t2
end

function t1.Track(p3, p4) -- line: 42
    -- upvalues: v1 (copy)
    if p3.Textures[p4] then
        return
    end

    local t3 = {
        U = p4.OffsetStudsU,
        V = p4.OffsetStudsV
    }
    local FlowDirection = p4:GetAttribute("FlowDirection")

    if typeof(FlowDirection) ~= "Vector2" or FlowDirection.Magnitude < 1E-04 then
        FlowDirection = v1
    end

    local FlowSpeed = p4:GetAttribute("FlowSpeed")

    if type(FlowSpeed) ~= "number" then
        FlowSpeed = 1
    end

    t3.Rate = FlowDirection.Unit * FlowSpeed
    p3:Measure(p4, t3)
    t3.Connection = p4.AttributeChanged:Connect(function(p5) -- line: 53
        -- upvalues: p4 (copy), t3 (copy), v1 (copy)
        if p5 ~= "FlowDirection" and p5 ~= "FlowSpeed" then
            return
        end

        local FlowDirection = p4:GetAttribute("FlowDirection")

        if typeof(FlowDirection) ~= "Vector2" or FlowDirection.Magnitude < 1E-04 then
            FlowDirection = v1
        end

        local FlowSpeed = p4:GetAttribute("FlowSpeed")

        if type(FlowSpeed) ~= "number" then
            FlowSpeed = 1
        end

        t3.Rate = FlowDirection.Unit * FlowSpeed
    end)
    p3.Textures[p4] = t3
end

function t1.Forget(p6, p7) -- line: 61
    local v2 = p6.Textures[p7]

    if not v2 then
        return
    end

    p6.Textures[p7] = nil
    v2.Connection:Disconnect()

    if p7.Parent then
        p7.OffsetStudsU = v2.U
        p7.OffsetStudsV = v2.V
    end
end

function t1.OnAdded(p8, p9) -- line: 74
    -- upvalues: resolveTextures (copy)
    for _, v3 in ipairs((resolveTextures(p9))) do
        p8:Track(v3)
    end
end

function t1.OnRemoved(p10, p11) -- line: 80
    -- upvalues: resolveTextures (copy)
    for _, v4 in ipairs((resolveTextures(p11))) do
        p10:Forget(v4)
    end
end

function t1.Measure(_, p13, p14) -- line: 86
    if p13.StudsPerTileU > 0 then
        p14.TileU = p13.StudsPerTileU
    else
        p14.TileU = 1
    end

    if p13.StudsPerTileV > 0 then
        p14.TileV = p13.StudsPerTileV
    else
        p14.TileV = 1
    end

    local Parent = p13.Parent

    if not (Parent and Parent:IsA("BasePart")) then
        p14.Position = nil
        p14.Reach = 0
    else
        p14.Position = Parent.Position
        p14.Reach = Parent.Size.Magnitude / 2
    end
end

function t1.Refresh(p15) -- line: 99
    for v5, v6 in pairs(p15.Textures) do
        if v5.Parent then
            p15:Measure(v5, v6)
        else
            v6.Connection:Disconnect()
            p15.Textures[v5] = nil
        end
    end
end

function t1.Step(p16, p17, p18) -- line: 110
    -- upvalues: Exact (copy)
    local v7 = Exact()
    local CurrentCamera = workspace.CurrentCamera
    local v8 = CurrentCamera and CurrentCamera.CFrame.Position

    for v9, v10 in pairs(p16.Textures) do
        if not (v8 and v10.Position) or (v10.Position - v8).Magnitude <= 400 + v10.Reach then
            if p17 then
                v9.OffsetStudsU = v10.U + v7 * v10.Rate.X % v10.TileU
                v9.OffsetStudsV = v10.V + v7 * v10.Rate.Y % v10.TileV
            end
        elseif p18 then
            v9.OffsetStudsU = v10.U + v7 * v10.Rate.X % v10.TileU
            v9.OffsetStudsV = v10.V + v7 * v10.Rate.Y % v10.TileV
        end
    end
end

function t1.Init(p19) -- line: 124
    -- upvalues: RunService (copy)
    local n1 = 0
    local n2 = 0
    local n3 = 0

    RunService.Heartbeat:Connect(function(p20) -- line: 127
        -- upvalues: p19 (copy), n1 (ref), n2 (ref), n3 (ref)
        n3 += p20

        if n3 >= 2 then
            n3 = 0
            p19:Refresh()
        end

        n1 += p20
        n2 += p20

        local v11 = n2 >= 0.2

        if v11 then
            n2 = 0
        end

        local v12 = not p19.Controllers.ThrowCinematic.Active and n1 + 0.002 >= 0.03333333333333333

        if v12 then
            n1 = 0
        elseif not v11 then
            return
        end

        p19:Step(v12, v11)
    end)
    RunService.RenderStepped:Connect(function() -- line: 150
        -- upvalues: p19 (copy)
        if p19.Controllers.ThrowCinematic.Active then
            p19:Step(true, false)
        end
    end)
end

return t1
