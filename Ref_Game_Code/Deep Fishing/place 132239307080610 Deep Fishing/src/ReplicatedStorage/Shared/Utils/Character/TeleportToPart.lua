-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

game:GetService("ReplicatedStorage")

local SetCameraStraight = require(script.Parent.SetCameraStraight)

local function standingCFrame(p1, p2, p3) -- line: 13
    local Humanoid = p1:FindFirstChildOfClass("Humanoid")
    local v1 = if Humanoid and Humanoid.RigType == Enum.HumanoidRigType.R15 then Humanoid.HipHeight else 2
    local v2 = p3.CFrame * CFrame.new(0, p3.Size.Y / 2, 0)
    local _, v3 = p3.CFrame:ToEulerAnglesYXZ()

    return CFrame.new(v2.Position + Vector3.new(0, v1 + p2.Size.Y / 2 + 0.1, 0)) * CFrame.Angles(0, v3, 0)
end

return function(p4, p5) -- line: 24
    -- upvalues: SetCameraStraight (copy), standingCFrame (copy)
    local Character = p4.Character

    if Character then
        local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart then
            local v5 = standingCFrame(Character, HumanoidRootPart, p5)

            HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
            HumanoidRootPart.CFrame = v5
            SetCameraStraight(p4)

            return v5
        end
    end

    return nil
end
