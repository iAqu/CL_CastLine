-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local WorldFolder = require(game:GetService("ReplicatedStorage").Shared.Modules.World.WorldFolder)
local t1 = {}
local t2 = {
    "Water",
    "Water"
}

local function countParts(p1) -- line: 11
    local v1 = if p1:IsA("BasePart") then 1 else 0

    for _, descendant in ipairs(p1:GetDescendants()) do
        if descendant:IsA("BasePart") then
            v1 += 1
        end
    end

    return v1
end

local function isActor(p2) -- line: 21
    return p2:IsA("Model") and p2:FindFirstChildOfClass("Humanoid") ~= nil
end

local function chunk(p3, p4) -- line: 25
    -- upvalues: countParts (copy), chunk (copy)
    for _, child in ipairs(p3:GetChildren()) do
        if not child:IsA("LuaSourceContainer") and (not child:IsA("Model") or child:FindFirstChildOfClass("Humanoid") == nil) then
            local v2 = countParts(child)

            if v2 ~= 0 then
                if v2 <= 350 or child:IsA("BasePart") then
                    table.insert(p4, child)
                else
                    chunk(child, p4)
                end
            end
        end
    end
end

local function scrub(p5, p6) -- line: 42
    -- upvalues: CollectionService (copy)
    local Descendants = p5:GetDescendants()

    table.insert(Descendants, p5)

    for _, v3 in ipairs(Descendants) do
        if v3:IsA("LuaSourceContainer") or v3:IsA("ProximityPrompt") or v3:IsA("ClickDetector") or v3:IsA("Sound") or v3:IsA("Model") and v3:FindFirstChildOfClass("Humanoid") ~= nil then
            v3:Destroy()
        else
            for _, v4 in ipairs(CollectionService:GetTags(v3)) do
                CollectionService:RemoveTag(v3, v4)
            end

            if v3:IsA("BasePart") then
                v3.Anchored = true
                v3.CanCollide = false
                v3.CanTouch = false
                v3.CanQuery = false
                table.insert(p6, v3)
            end
        end
    end
end

function t1.Build(p7, p8, p9, p10) -- line: 67
    -- upvalues: RunService (copy), WorldFolder (copy), chunk (copy), scrub (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = p7.Name .. "Stage"
    Folder.Parent = p9

    local t3 = {}

    chunk(p7, t3)

    local n1 = 0

    for _, v5 in ipairs(t3) do
        if not p10 or p10(v5) then
            if not Folder.Parent then
                break
            end

            local Archivable = v5.Archivable

            v5.Archivable = true

            local clone = v5:Clone()

            v5.Archivable = Archivable

            if clone then
                local t5 = {}

                scrub(clone, t5)

                local v9 = table.create(#t5)

                for v10, v11 in ipairs(t5) do
                    v9[v10] = v11.CFrame + p8
                end

                workspace:BulkMoveTo(t5, v9, Enum.BulkMoveMode.FireCFrameChanged)
                clone.Parent = Folder
                n1 += #t5

                if n1 >= 350 then
                    n1 = 0
                    RunService.Heartbeat:Wait()
                end
            end
        end
    end

    WorldFolder.Lend(p7, Folder, p8)

    return Folder
end

function t1.Sea(p11, p12) -- line: 107
    -- upvalues: t2 (copy)
    local v12 = workspace

    for _, v13 in ipairs(t2) do
        v12 = v12 and v12:FindFirstChild(v13)
    end

    local BasePart = v12 and v12:FindFirstChildWhichIsA("BasePart")

    if not BasePart then
        return nil
    end

    local clone = BasePart:Clone()

    clone.Anchored = true
    clone.CanCollide = false
    clone.CanTouch = false
    clone.CanQuery = false
    clone.CFrame = CFrame.new(p11.X, BasePart.Position.Y, p11.Z)
    clone.Parent = p12

    return clone
end

function t1.SeaLevel() -- line: 126
    -- upvalues: t2 (copy)
    local v14 = workspace

    for _, v15 in ipairs(t2) do
        v14 = v14 and v14:FindFirstChild(v15)
    end

    local BasePart = v14 and v14:FindFirstChildWhichIsA("BasePart")

    return BasePart and BasePart.Position.Y + BasePart.Size.Y / 2
end

return t1
