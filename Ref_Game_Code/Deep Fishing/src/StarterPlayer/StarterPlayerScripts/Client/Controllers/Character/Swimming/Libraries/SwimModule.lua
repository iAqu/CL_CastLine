-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local t1 = {}

t1.__index = t1

if RunService:IsServer() then
    return
end

local v1, v2

local function humStates(p1, p2) -- line: 12
    -- upvalues: v1 (ref)
    local v3 = v1

    v3:SetStateEnabled(Enum.HumanoidStateType.Running, p1)

    local v4 = v1

    v4:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, p1)

    local v5 = v1

    v5:SetStateEnabled(Enum.HumanoidStateType.GettingUp, p1)

    local v6 = v1

    v6:SetStateEnabled(Enum.HumanoidStateType.Jumping, p1)

    local v7 = v1

    v7:SetStateEnabled(Enum.HumanoidStateType.Freefall, p1)

    local v8 = v1

    v8:SetStateEnabled(Enum.HumanoidStateType.FallingDown, p1)
    v1:ChangeState(p2)
end

local t2 = {}
local t3 = {}

local function antiGrav(p3) -- line: 25
    -- upvalues: v2 (ref), t2 (copy), t3 (copy)
    if p3 then
        if #t2 > 0 or #t3 > 0 then
            return
        end

        local AssemblyMass = v2.AssemblyMass
        local Attachment = Instance.new("Attachment")

        Attachment.WorldPosition = v2.Position
        Attachment.Parent = v2
        table.insert(t2, Attachment)

        local VectorForce = Instance.new("VectorForce")

        VectorForce.RelativeTo = Enum.ActuatorRelativeTo.World
        VectorForce.Force = Vector3.new(0, workspace.Gravity * AssemblyMass, 0)
        VectorForce.Attachment0 = Attachment
        VectorForce.ApplyAtCenterOfMass = true
        VectorForce.Parent = v2
        table.insert(t3, VectorForce)

        return Attachment, VectorForce
    end

    for _, v10 in t2 do
        v10:Destroy()
    end

    for _, v11 in t3 do
        v11:Destroy()
    end

    table.clear(t2)
    table.clear(t3)
end

function t1.Bind(p4, p5, p6) -- line: 58
    -- upvalues: v1 (ref), v2 (ref), t2 (copy), t3 (copy)
    if p4.RSConnection then
        p4.RSConnection:Disconnect()
        p4.RSConnection = nil
    end

    for _, v12 in t2 do
        v12:Destroy()
    end

    for _, v13 in t3 do
        v13:Destroy()
    end

    table.clear(t2)
    table.clear(t3)
    p4.Enabled = false
    v1 = p5
    v2 = p6
end

function t1.Start(p7) -- line: 68
    -- upvalues: RunService (copy), v1 (ref), v2 (ref), humStates (copy), t2 (copy), t3 (copy)
    if not RunService:IsServer() and not p7.Enabled then
        humStates(false, Enum.HumanoidStateType.Swimming)

        if not (#t2 > 0 or #t3 > 0) then
            local AssemblyMass = v2.AssemblyMass
            local Attachment = Instance.new("Attachment")

            Attachment.WorldPosition = v2.Position
            Attachment.Parent = v2
            table.insert(t2, Attachment)

            local VectorForce = Instance.new("VectorForce")

            VectorForce.RelativeTo = Enum.ActuatorRelativeTo.World
            VectorForce.Force = Vector3.new(0, workspace.Gravity * AssemblyMass, 0)
            VectorForce.Attachment0 = Attachment
            VectorForce.ApplyAtCenterOfMass = true
            VectorForce.Parent = v2
            table.insert(t3, VectorForce)
        end

        p7.Enabled = true
        p7.RSConnection = RunService.Heartbeat:Connect(function() -- line: 78
            -- upvalues: v1 (ref), v2 (ref)
            if not (v1.MoveDirection.Magnitude > 0) then
                v2.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            end
        end)
    end
end

function t1.Stop(p8) -- line: 84
    -- upvalues: RunService (copy), humStates (copy), t2 (copy), t3 (copy)
    if RunService:IsServer() or not p8.Enabled then
        return
    end

    p8.Enabled = false
    humStates(true, Enum.HumanoidStateType.Freefall)

    for _, v15 in t2 do
        v15:Destroy()
    end

    for _, v16 in t3 do
        v16:Destroy()
    end

    table.clear(t2)
    table.clear(t3)

    if p8.RSConnection then
        p8.RSConnection:Disconnect()
    end
end

function t1.ClearAntiGrav(_) -- line: 97
    -- upvalues: t2 (copy), t3 (copy)
    for _, v17 in t2 do
        v17:Destroy()
    end

    for _, v18 in t3 do
        v18:Destroy()
    end

    table.clear(t2)
    table.clear(t3)
end

function t1.CreateAntiGrav(_) -- line: 101
    -- upvalues: v2 (ref), t2 (copy), t3 (copy)
    task.delay(0.05, function() -- line: 102
        -- upvalues: v2 (ref)
        v2.AssemblyLinearVelocity = Vector3.new()
    end)

    if #t2 > 0 or #t3 > 0 then
        return
    end

    local AssemblyMass = v2.AssemblyMass
    local Attachment = Instance.new("Attachment")

    Attachment.WorldPosition = v2.Position
    Attachment.Parent = v2
    table.insert(t2, Attachment)

    local VectorForce = Instance.new("VectorForce")

    VectorForce.RelativeTo = Enum.ActuatorRelativeTo.World
    VectorForce.Force = Vector3.new(0, workspace.Gravity * AssemblyMass, 0)
    VectorForce.Attachment0 = Attachment
    VectorForce.ApplyAtCenterOfMass = true
    VectorForce.Parent = v2
    table.insert(t3, VectorForce)
end

function t1.GetOut(_) -- line: 108
    -- upvalues: humStates (copy)
    humStates(true, Enum.HumanoidStateType.Jumping)
end

function t1.ActivateStates(_) -- line: 112
    -- upvalues: humStates (copy)
    humStates(false, Enum.HumanoidStateType.Swimming)
end

return (setmetatable({
    Enabled = false
}, t1))
