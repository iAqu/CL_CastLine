-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Device = require(ReplicatedStorage.Shared.Modules.Interaction.Device)
local StrokeSize = require(ReplicatedStorage.Shared.Utils.Text.StrokeSize)
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local self = setmetatable({}, {
    __mode = "k"
})
local t3 = {}
local connection
local v2 = false

local function isFixed(p1) -- line: 28
    return p1.StrokeSizingMode == Enum.StrokeSizingMode.FixedSize
end

local function currentScale() -- line: 32
    -- upvalues: Device (copy)
    local CurrentCamera = workspace.CurrentCamera
    local Y = CurrentCamera and CurrentCamera.ViewportSize.Y or 0
    local v3

    if not (Y > 1) then
        v3 = 1

        return v3
    end

    v3 = math.clamp(Y / 1080, 0.6, 1.6)

    if Device:Get() == "Mobile" then
        v3 *= 0.7
    end

    return v3
end

local function guiKind(p2) -- line: 47
    local Parent = p2.Parent

    while true do
        if not Parent then
            return nil
        end

        if Parent:IsA("SurfaceGui") then
            break
        end

        if Parent:IsA("BillboardGui") then
            return "Billboard"
        end

        if Parent:IsA("ScreenGui") then
            return "Screen"
        end

        Parent = Parent.Parent
    end

    return nil
end

local function designThickness(p3) -- line: 65
    local StrokeDesignThickness = p3:GetAttribute("StrokeDesignThickness")

    if typeof(StrokeDesignThickness) == "number" then
        return StrokeDesignThickness
    end

    p3:SetAttribute("StrokeDesignThickness", p3.Thickness)

    return p3.Thickness
end

local function apply(p4, p5, p6) -- line: 77
    -- upvalues: self (copy)
    local v5 = if p4.StrokeSizingMode == Enum.StrokeSizingMode.FixedSize then p5 elseif self[p4] == "Billboard" then p6 else nil

    if not v5 then
        return
    end

    local StrokeDesignThickness = p4:GetAttribute("StrokeDesignThickness")

    if typeof(StrokeDesignThickness) ~= "number" then
        p4:SetAttribute("StrokeDesignThickness", p4.Thickness)
        StrokeDesignThickness = p4.Thickness
    end

    if not (StrokeDesignThickness <= 0) then
        p4.Thickness = StrokeDesignThickness * v5
    end
end

local function track(p7) -- line: 96
    -- upvalues: Device (copy), StrokeSize (copy), self (copy), guiKind (copy)
    if not self[p7] and not p7:GetAttribute("NoStrokeAutoScale") then
        local v6 = guiKind(p7)

        if v6 and (p7.StrokeSizingMode == Enum.StrokeSizingMode.FixedSize or v6 == "Billboard") then
            self[p7] = v6

            local CurrentCamera = workspace.CurrentCamera
            local v7 = CurrentCamera and CurrentCamera.ViewportSize.Y or 0
            local v8

            if v7 > 1 then
                v8 = math.clamp(v7 / 1080, 0.6, 1.6)

                if Device:Get() == "Mobile" then
                    v8 *= 0.7
                end
            else
                v8 = 1
            end

            local v10 = StrokeSize.BillboardFactor()

            if p7.StrokeSizingMode ~= Enum.StrokeSizingMode.FixedSize then
                v8 = if self[p7] == "Billboard" then v10 else nil
            end

            if v8 then
                local StrokeDesignThickness = p7:GetAttribute("StrokeDesignThickness")

                if typeof(StrokeDesignThickness) ~= "number" then
                    p7:SetAttribute("StrokeDesignThickness", p7.Thickness)
                    StrokeDesignThickness = p7.Thickness
                end

                if not (StrokeDesignThickness <= 0) then
                    p7.Thickness = StrokeDesignThickness * v8
                end
            end
        end
    end
end

local function rescaleAll() -- line: 112
    -- upvalues: Device (copy), StrokeSize (copy), self (copy)
    local CurrentCamera = workspace.CurrentCamera
    local Y = CurrentCamera and CurrentCamera.ViewportSize.Y or 0
    local v11

    if Y > 1 then
        v11 = math.clamp(Y / 1080, 0.6, 1.6)

        if Device:Get() == "Mobile" then
            v11 *= 0.7
        end
    else
        v11 = 1
    end

    local v13 = StrokeSize.BillboardFactor()

    for v14 in pairs(self) do
        if v14.Parent then
            local v15 = if v14.StrokeSizingMode == Enum.StrokeSizingMode.FixedSize then v11 elseif self[v14] == "Billboard" then v13 else nil

            if v15 then
                local StrokeDesignThickness = v14:GetAttribute("StrokeDesignThickness")

                if typeof(StrokeDesignThickness) ~= "number" then
                    v14:SetAttribute("StrokeDesignThickness", v14.Thickness)
                    StrokeDesignThickness = v14.Thickness
                end

                if not (StrokeDesignThickness <= 0) then
                    v14.Thickness = StrokeDesignThickness * v15
                end
            end
        end
    end
end

local function onViewportChanged() -- line: 123
    -- upvalues: v2 (ref), rescaleAll (copy)
    if not v2 then
        v2 = true
        task.delay(0.1, function() -- line: 130
            -- upvalues: v2 (ref), rescaleAll (copy)
            v2 = false
            rescaleAll()
        end)
    end
end

local function hookCamera() -- line: 136
    -- upvalues: connection (ref), onViewportChanged (copy)
    if connection then
        connection:Disconnect()
        connection = nil
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(onViewportChanged)
    end
end

local function onDescendantAdded(p8) -- line: 151
    -- upvalues: track (copy)
    if p8:IsA("UIStroke") then
        track(p8)
    end
end

local function scan(p9) -- line: 157
    -- upvalues: track (copy)
    for _, descendant in ipairs(p9:GetDescendants()) do
        if descendant:IsA("UIStroke") then
            track(descendant)
        end
    end
end

local watchChildren

local function watch(p10) -- line: 167
    -- upvalues: PlayerGui (copy), t3 (copy), onDescendantAdded (copy), scan (copy), watchChildren (ref)
    if not t3[p10] then
        if p10.Parent ~= workspace or p10.Name ~= "World" then
            if p10.Parent ~= PlayerGui or p10.Name ~= "Replication" then
                scan(p10)
                t3[p10] = { p10.DescendantAdded:Connect(onDescendantAdded) }
            end
        else
            watchChildren(p10)
        end
    end
end

local function unwatch(p11) -- line: 185
    -- upvalues: t3 (copy)
    local v16 = t3[p11]

    if v16 then
        for _, v17 in ipairs(v16) do
            v17:Disconnect()
        end

        t3[p11] = nil
    end
end

function watchChildren(p12) -- line: 199
    -- upvalues: t3 (copy), watch (copy), unwatch (copy)
    t3[p12] = {
        p12.ChildAdded:Connect(watch),
        p12.ChildRemoved:Connect(unwatch)
    }

    for _, child in ipairs(p12:GetChildren()) do
        watch(child)
    end
end

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() -- line: 210
    -- upvalues: connection (ref), rescaleAll (copy), onViewportChanged (copy)
    if connection then
        connection:Disconnect()
        connection = nil
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(onViewportChanged)
    end

    rescaleAll()
end)

if connection then
    connection:Disconnect()
    connection = nil
end

local CurrentCamera = workspace.CurrentCamera

if CurrentCamera then
    connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(onViewportChanged)
end

watchChildren(PlayerGui)
watchChildren(workspace)
