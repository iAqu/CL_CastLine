-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local t1 = {
    LOAD_PER_FISH = 0.14,
    LOAD_FISH_CAP = 0.5
}

local function findTip(p1) -- line: 37
    for _, descendant in ipairs(p1:GetDescendants()) do
        if descendant:IsA("Attachment") and descendant.Name == "RodAttachment" then
            return descendant
        end
    end

    return nil
end

function t1.Bind(p2) -- line: 46
    -- upvalues: Players (copy), findTip (copy)
    local Character = Players.LocalPlayer.Character
    local Tool = Character and Character:FindFirstChildOfClass("Tool")

    if Tool then
        local Handle = Tool:FindFirstChild("Handle")

        if Handle and Handle:IsA("BasePart") then
            if p2.BoundHandle == Handle and p2.Joints then
                return true
            end

            local t2 = {}

            for _, descendant in ipairs(Tool:GetDescendants()) do
                if descendant:IsA("Motor6D") and (descendant.Part0 == Handle or descendant.Part1 == Handle) then
                    table.insert(t2, descendant)
                end
            end

            local v1 = findTip(Tool)
            local v2 = 1

            if v1 then
                local Parent = v1.Parent

                if Parent and Parent:IsA("BasePart") then
                    local v3 = Handle.CFrame:ToObjectSpace(Parent.CFrame)

                    v2 = if ((Handle.CFrame * CFrame.Angles(0.017453292519943295, 0, 0) * v3 * v1.CFrame).Position - v1.WorldPosition):Dot(Handle.CFrame.UpVector) > 0 then -1 else 1
                end
            end

            p2.Joints = t2
            p2.BoundHandle = Handle
            p2.Sign = v2

            return #t2 > 0
        end
    end

    p2.Joints = nil
    p2.BoundHandle = nil

    return false
end

function t1.Apply(p3, p4) -- line: 89
    local Joints, BoundHandle = p3.Joints, p3.BoundHandle

    if Joints and BoundHandle then
        local v4 = math.rad(p4) * (p3.Sign or 1)

        for _, v5 in ipairs(Joints) do
            if v5.Parent then
                if v5.Part1 == BoundHandle then
                    v5.Transform = v5.C1:Inverse() * CFrame.Angles(-v4, 0, 0) * v5.C1
                else
                    v5.Transform = v5.C0:Inverse() * CFrame.Angles(v4, 0, 0) * v5.C0
                end
            end
        end
    end
end

function t1.Disconnect(p5) -- line: 107
    if p5.Conn then
        p5.Conn:Disconnect()
        p5.Conn = nil
    end
end

function t1.Ensure(p6) -- line: 114
    -- upvalues: RunService (copy)
    if p6.Conn then
        return
    end

    p6.Angle = p6.Angle or 0
    p6.Velocity = p6.Velocity or 0
    p6.LastStep = os.clock()
    p6.Conn = RunService.Stepped:Connect(function() -- line: 121
        -- upvalues: p6 (copy)
        p6:Step()
    end)
end

function t1.Step(p7) -- line: 126
    local elapsed = os.clock()
    local v7 = math.clamp(elapsed - (p7.LastStep or elapsed), 1E-04, 0.05)

    p7.LastStep = elapsed

    if not p7:Bind() then
        p7:Disconnect()

        return
    end

    local v8 = p7.Angle or 0
    local v9 = p7.Velocity or 0
    local v10, v11

    if p7.Loaded then
        v10 = v8 + ((p7.Target or 0) - v8) * (1 - math.exp(v7 * -6))
        v11 = (v10 - v8) / v7
    else
        v11 = v9 + (-227.3956854010988 * v8 - 3.9207076316800618 * v9) * v7
        v10 = v8 + v11 * v7
    end

    local v14 = math.clamp(v10, -55, 55)

    p7.Angle = v14
    p7.Velocity = v11

    local v17 = (p7.Kick or 0) * math.exp(v7 * -7)

    p7.Kick = v17

    if not p7.Loaded and math.abs(v14) < 0.15 and math.abs(v11) < 3 and math.abs(v17) < 0.15 then
        p7:Apply(0)
        p7:Disconnect()
    else
        local v18 = 0

        if p7.Loaded then
            local v20 = math.clamp(math.abs(v14) / 26, 0, 1.5)

            v18 = math.sin(elapsed * 17 * 3.141592653589793 * 2) * 1.3 * v20 * v20
        end

        p7:Apply(v14 + v18 + v17)
    end
end

function t1.Nudge(p8, p9) -- line: 165
    if not p8.Released then
        p8.Kick = (p8.Kick or 0) + p9 * 4
        p8:Ensure()
    end
end

function t1.SetLoad(p10, p11) -- line: 176
    if p10.Released then
        return
    end

    p10.Loaded = true
    p10.Target = p11 * 26
    p10:Ensure()
end

function t1.Release(p12) -- line: 185
    if p12.Released then
        return
    end

    p12.Loaded = false
    p12.Released = true
    p12.Target = 0
    p12:Ensure()
end

function t1.Draw(p13, p14) -- line: 195
    if p13.Released then
        return
    end

    p13.Loaded = true
    p13.Target = -p14
    p13:Ensure()
end

function t1.Loose(p15) -- line: 204
    if p15.Released or not p15.Loaded then
        return
    end

    p15.Loaded = false
    p15.Target = 0
    p15:Ensure()
end

function t1.Whip(p16, p17) -- line: 213
    if not (p16.Released or p16.Loaded) then
        p16.Velocity = (p16.Velocity or 0) + p17 * 240
        p16:Ensure()
    end
end

function t1.Yank(p18, p19) -- line: 221
    p18.Loaded = false
    p18.Released = true
    p18.Velocity = (p18.Velocity or 0) - p19 * 380
    p18:Ensure()
end

function t1.Reset(p20) -- line: 228
    p20:Disconnect()
    p20.Loaded = false
    p20.Released = false
    p20.Target = 0
    p20.Angle = 0
    p20.Velocity = 0
    p20.Kick = 0

    if p20:Bind() then
        p20:Apply(0)
    end
end

return t1
