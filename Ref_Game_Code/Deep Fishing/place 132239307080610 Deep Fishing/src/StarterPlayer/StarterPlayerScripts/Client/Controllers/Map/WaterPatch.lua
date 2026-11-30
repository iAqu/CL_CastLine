-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local WaitFor = require(ReplicatedStorage.Shared.Utils.Common.WaitFor)
local AnimatedWater = require(script.Parent.Parent.Tags.AnimatedWater)
local t1 = {
    "Color",
    "Reflectance",
    "Transparency",
    "Material"
}
local t2 = {
    "Color3",
    "Transparency",
    "Texture"
}
local t3 = {}

local function flatDistance(p1, p2) -- line: 30
    local v1 = p1.CFrame:PointToObjectSpace(p2)
    local v3 = math.max(math.abs(v1.X) - p1.Size.X / 2, 0)
    local v5 = math.max(math.abs(v1.Z) - p1.Size.Z / 2, 0)

    return (math.sqrt(v3 * v3 + v5 * v5))
end

function t3.BaseOffset(_, p4) -- line: 39
    -- upvalues: AnimatedWater (copy)
    local v7 = AnimatedWater.Textures[p4]

    if v7 then
        return v7.U, v7.V
    end

    return p4.OffsetStudsU, p4.OffsetStudsV
end

function t3.Build(p5, p6) -- line: 47
    local Texture = p6:FindFirstChildOfClass("Texture")
    local v8, v9

    if Texture then
        v8, v9 = p5:BaseOffset(Texture)
    else
        v8 = 0
        v9 = 0
    end

    local v12 = math.max(math.round(p6.Size.X / 128), 1)
    local v15 = math.max(math.round(p6.Size.Z / 128), 1)
    local v16 = p6.Size.X / v12
    local v17 = p6.Size.Z / v15
    local Folder = Instance.new("Folder")

    Folder.Name = p6.Name

    local t4 = {}

    for i = 0, v12 - 1 do
        for j = 0, v15 - 1 do
            local v18 = -p6.Size.X / 2 + v16 * (i + 0.5)
            local v19 = -p6.Size.Z / 2 + v17 * (j + 0.5)
            local Part = Instance.new("Part")

            Part.Name = "Tile"
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.CastShadow = false
            Part.TopSurface = p6.TopSurface
            Part.BottomSurface = p6.BottomSurface
            Part.Size = Vector3.new(v16, p6.Size.Y, v17)
            Part.CFrame = p6.CFrame * CFrame.new(v18, 0, v19)

            local clone

            if Texture then
                clone = Texture:Clone()
                clone.OffsetStudsU = (v8 - v18) % Texture.StudsPerTileU
                clone.OffsetStudsV = (v9 - v19) % Texture.StudsPerTileV
                clone.Parent = Part
            end

            if p6:HasTag("AnimatedWater") then
                Part:AddTag("AnimatedWater")
            end

            Part.Parent = Folder
            table.insert(t4, {
                Part = Part,
                Texture = clone
            })
        end
    end

    return {
        Dirty = true,
        Active = false,
        Slab = p6,
        Texture = Texture,
        Folder = Folder,
        Tiles = t4,
        CFrame = p6.CFrame,
        Size = p6.Size,
        Connections = {}
    }
end

function t3.Mirror(_, p8) -- line: 105
    -- upvalues: t1 (copy), t2 (copy)
    p8.Dirty = false

    local Slab, Texture = p8.Slab, p8.Texture

    for _, v20 in ipairs(p8.Tiles) do
        local Part = v20.Part

        for _, v21 in ipairs(t1) do
            Part[v21] = Slab[v21]
        end

        if Texture and v20.Texture then
            for _, v22 in ipairs(t2) do
                v20.Texture[v22] = Texture[v22]
            end
        end
    end
end

function t3.Activate(p9, p10) -- line: 121
    -- upvalues: t1 (copy), t2 (copy)
    if p10.Active then
        return
    end

    p10.Active = true

    local Slab, Texture = p10.Slab, p10.Texture

    local function dirty() -- line: 127
        -- upvalues: p10 (copy)
        p10.Dirty = true
    end

    local function moved() -- line: 132
        -- upvalues: p9 (copy), p10 (copy), Slab (copy)
        if p10.Active then
            p9:Deactivate(p10)
            table.insert(p9.Idle, Slab)
        end
    end

    for _, v23 in ipairs(t1) do
        table.insert(p10.Connections, Slab:GetPropertyChangedSignal(v23):Connect(dirty))
    end

    if Texture then
        for _, v24 in ipairs(t2) do
            table.insert(p10.Connections, Texture:GetPropertyChangedSignal(v24):Connect(dirty))
        end
    end

    table.insert(p10.Connections, Slab:GetPropertyChangedSignal("CFrame"):Connect(moved))
    table.insert(p10.Connections, Slab:GetPropertyChangedSignal("Size"):Connect(moved))
    table.insert(p10.Connections, Slab.AncestryChanged:Connect(moved))
    p9:Mirror(p10)
    p10.Folder.Parent = p9.Folder
    Slab.LocalTransparencyModifier = 1
end

function t3.Deactivate(_, p12) -- line: 156
    if p12.Active then
        p12.Active = false

        for _, v25 in ipairs(p12.Connections) do
            v25:Disconnect()
        end

        table.clear(p12.Connections)
        p12.Slab.LocalTransparencyModifier = 0
        p12.Folder.Parent = nil
    end
end

function t3.Drop(p13, p14) -- line: 169
    local v26 = p13.Patches[p14]

    if not v26 then
        return
    end

    p13:Deactivate(v26)
    v26.Folder:Destroy()
    p13.Patches[p14] = nil

    local v27 = table.find(p13.Idle, p14)

    if v27 then
        table.remove(p13.Idle, v27)
    end
end

function t3.Wanted(p15) -- line: 184
    -- upvalues: flatDistance (copy)
    local t6 = {}
    local t7 = {}
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera and not p15.Controllers.ThrowCinematic.Active then
        local CFramePosition = CurrentCamera.CFrame.Position
        local t8 = {}

        for _, child in ipairs(p15.Water:GetChildren()) do
            if child:IsA("BasePart") and child.Size.X > 128 then
                local v28 = flatDistance(child, CFramePosition)

                if v28 <= 512 then
                    t6[child] = true
                    t8[child] = v28
                    table.insert(t7, child)
                end
            end
        end

        table.sort(t7, function(p16, p17) -- line: 202
            -- upvalues: t8 (copy)
            return t8[p16] < t8[p17]
        end)
    end

    return t6, t7
end

local function sameSpot(p18, p19) -- line: 209
    if (p18.CFrame.Position - p19.CFrame.Position).Magnitude < 0.01 then
        return (p18.Size - p19.Size).Magnitude < 0.01
    end

    return false
end

function t3.Check(p20) -- line: 214
    local v29, v30 = p20:Wanted()

    for v31, v32 in pairs(p20.Patches) do
        if v31:IsDescendantOf(workspace) then
            if v32.Active and not v29[v31] then
                p20:Deactivate(v32)
                table.insert(p20.Idle, v31)
            end
        else
            p20:Drop(v31)
        end
    end

    local v33 = false

    for _, v34 in ipairs(v30) do
        local v35 = p20.Patches[v34]

        if v35 and not ((v35.CFrame.Position - v34.CFrame.Position).Magnitude < 0.01 and (v35.Size - v34.Size).Magnitude < 0.01) then
            v35 = nil
            p20:Drop(v34)
        end

        if v35 then
            local v36 = table.find(p20.Idle, v34)

            if v36 then
                table.remove(p20.Idle, v36)
            end

            p20:Activate(v35)
        elseif not v33 then
            v35 = p20:Build(v34)
            v33 = true
            p20.Patches[v34] = v35

            local v37 = table.find(p20.Idle, v34)

            if v37 then
                table.remove(p20.Idle, v37)
            end

            p20:Activate(v35)
        end
    end

    while #p20.Idle > 6 do
        p20:Drop(p20.Idle[1])
    end
end

function t3.Init(p21) -- line: 251
    -- upvalues: RunService (copy), WaitFor (copy)
    p21.Patches = {}
    p21.Idle = {}

    local Water = WaitFor.Child(workspace, "Water")
    local v38 = Water and WaitFor.Child(Water, "Water")

    if not v38 then
        return
    end

    p21.Water = v38

    local Folder = Instance.new("Folder")

    Folder.Name = "WaterPatch"
    Folder.Parent = workspace
    p21.Folder = Folder

    local n1 = 0.25

    RunService.Heartbeat:Connect(function(p22) -- line: 267
        -- upvalues: p21 (copy), n1 (ref)
        n1 += p22

        if n1 >= 0.25 then
            n1 = 0
            p21:Check()
        end

        for _, v39 in pairs(p21.Patches) do
            if v39.Active and v39.Dirty then
                p21:Mirror(v39)
            end
        end
    end)
end

return t3
