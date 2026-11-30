-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local Terrain = workspace:FindFirstChildOfClass("Terrain")
local t1 = {}
local t2 = {
    UpdateConnection = nil,
    UpdateQueue = table.create(10),
    Enabled = true
}

function t2.Init(_, p2) -- line: 13
    -- upvalues: RunService (copy), t2 (copy)
    t2.Lifetime = p2.Lifetime or 3
    t2.Direction = p2.Direction or Vector3.new(1, 0, 0)
    t2.Speed = p2.Speed or 6

    if t2.UpdateConnection then
        t2.UpdateConnection:Disconnect()
        t2.UpdateConnection = nil
    end

    for _, v1 in t2.UpdateQueue do
        v1.Attachment0:Destroy()
        v1.Attachment1:Destroy()
        v1.Trail:Destroy()
    end

    table.clear(t2.UpdateQueue)
    t2.LastSpawned = os.clock()

    local v2 = 1 / (p2.SpawnRate or 25)

    t2.UpdateConnection = RunService.Heartbeat:Connect(function() -- line: 36
        -- upvalues: v2 (copy), t2 (copy)
        local elapsed = os.clock()

        if t2.Enabled and elapsed - t2.LastSpawned > v2 then
            t2:Create()
            t2.LastSpawned = elapsed
        end

        debug.profilebegin("Wind Lines")

        for v3, v4 in t2.UpdateQueue do
            local v5 = elapsed - v4.StartClock

            if v4.Lifetime <= v5 then
                v4.Attachment0:Destroy()
                v4.Attachment1:Destroy()
                v4.Trail:Destroy()

                local v6 = #t2.UpdateQueue

                t2.UpdateQueue[v3] = t2.UpdateQueue[v6]
                t2.UpdateQueue[v6] = nil
            else
                v4.Trail.MaxLength = 20 - 20 * (v5 / v4.Lifetime)

                local v7 = (elapsed + v4.Seed) * (v4.Speed * 0.2)
                local Position = v4.Position

                v4.Attachment0.WorldPosition = (CFrame.new(Position, Position + v4.Direction) * CFrame.new(0, 0, v4.Speed * -v5)).Position + Vector3.new(math.sin(v7) * 0.5, math.sin(v7) * 0.8, math.sin(v7) * 0.5)
                v4.Attachment1.WorldPosition = v4.Attachment0.WorldPosition + Vector3.new(0, 0.1, 0)
            end
        end

        debug.profileend()
    end)
end

function t2.SetEnabled(_, p4) -- line: 89
    -- upvalues: t2 (copy)
    if t2.Enabled == p4 then
        return
    end

    t2.Enabled = p4

    if p4 then
        t2.LastSpawned = os.clock()
    else
        for _, v11 in t2.UpdateQueue do
            v11.Attachment0:Destroy()
            v11.Attachment1:Destroy()
            v11.Trail:Destroy()
        end

        table.clear(t2.UpdateQueue)
    end
end

function t2.Cleanup(_) -- line: 108
    -- upvalues: t2 (copy)
    if t2.UpdateConnection then
        t2.UpdateConnection:Disconnect()
        t2.UpdateConnection = nil
    end

    for _, v12 in t2.UpdateQueue do
        v12.Attachment0:Destroy()
        v12.Attachment1:Destroy()
        v12.Trail:Destroy()
    end

    table.clear(t2.UpdateQueue)
end

function t2.Create(_, p7) -- line: 122
    -- upvalues: Terrain (copy), t1 (copy), t2 (copy)
    debug.profilebegin("Add Wind Line")
    p7 = p7 or t1

    local v14 = p7.Lifetime or t2.Lifetime
    local Position = p7.Position

    if not Position then
        Position = workspace.CurrentCamera.CFrame * CFrame.Angles(math.rad((math.random(-30, 70))), math.rad((math.random(-80, 80))), 0) * CFrame.new(0, 0, math.random(200, 600) * -0.1).Position
    end

    local v18 = p7.Direction or t2.Direction
    local v19 = p7.Speed or t2.Speed

    if v19 <= 0 then
        return
    end

    local Attachment = Instance.new("Attachment")
    local Attachment2 = Instance.new("Attachment")
    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.WidthScale = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.3),
        NumberSequenceKeypoint.new(0.2, 1),
        NumberSequenceKeypoint.new(0.8, 1),
        NumberSequenceKeypoint.new(1, 0.3)
    })
    Trail.Transparency = NumberSequence.new(0.7)
    Trail.FaceCamera = true
    Trail.Parent = Attachment
    Attachment.WorldPosition = Position
    Attachment2.WorldPosition = Position + Vector3.new(0, 0.1, 0)

    local t3 = {
        Attachment0 = Attachment,
        Attachment1 = Attachment2,
        Trail = Trail,
        Lifetime = v14 + math.random(-10, 10) * 0.1,
        Position = Position,
        Direction = v18,
        Speed = v19 + math.random(-10, 10) * 0.1,
        StartClock = os.clock(),
        Seed = math.random(1, 1000) * 0.1
    }

    t2.UpdateQueue[#t2.UpdateQueue + 1] = t3
    Attachment.Parent = Terrain
    Attachment2.Parent = Terrain
    debug.profileend()
end

return t2
