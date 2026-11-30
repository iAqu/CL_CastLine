-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local t1 = {
    AnimationId = "",
    Pose = {
        Waist = -0.45,
        Head = -0.45,
        ShoulderPitch = 3.2,
        ShoulderRoll = -0.15,
        ElbowPitch = 0,
        ElbowRoll = -0.25,
        Breath = 0.03,
        LoopSeconds = 2
    },
    Seat = CFrame.new(-0.754, 0.14, -0.205) * CFrame.fromEulerAnglesXYZ(3.1414, -1.1709, -1.8368),
    SeatTorsoWidth = 1.8154,
    SeatGap = -0.35,
    MinLength = 12
}

function t1.IsOverhead(p1) -- line: 47
    -- upvalues: t1 (copy)
    return math.max(p1.X, p1.Y, p1.Z) >= t1.MinLength
end

function t1.Enabled() -- line: 51
    -- upvalues: RunService (copy), t1 (copy)
    if t1.AnimationId == "" then
        return (RunService:IsStudio())
    end

    return true
end

function t1.SeatFor(p2, p3, p4) -- line: 56
    -- upvalues: t1 (copy)
    local Seat = t1.Seat
    local v1 = (p4 or t1.SeatTorsoWidth) / t1.SeatTorsoWidth

    return CFrame.new(Seat.Position * v1) * Seat.Rotation * CFrame.new(Vector3.new(0, t1.SeatGap + p2.Y / 2, 0) - p3)
end

local function keyframe(p5, p6) -- line: 63
    -- upvalues: t1 (copy)
    local Pose = t1.Pose
    local Keyframe = Instance.new("Keyframe")

    Keyframe.Time = p5

    local function add(p7, p8, p9, p10) -- line: 68
        local Pose = Instance.new("Pose")

        Pose.Name = p7
        Pose.CFrame = p8 or CFrame.new()
        Pose.Weight = p10 or 1
        Pose.Parent = p9

        return Pose
    end

    local Pose2 = Instance.new("Pose")

    Pose2.Name = "HumanoidRootPart"
    Pose2.CFrame = CFrame.new()
    Pose2.Weight = 0
    Pose2.Parent = Keyframe

    local Pose3 = Instance.new("Pose")

    Pose3.Name = "LowerTorso"
    Pose3.CFrame = CFrame.new()
    Pose3.Weight = 0
    Pose3.Parent = Pose2

    local v4 = CFrame.Angles(Pose.Waist - p6, 0, 0)
    local Pose4 = Instance.new("Pose")

    Pose4.Name = "UpperTorso"
    Pose4.CFrame = v4 or CFrame.new()
    Pose4.Weight = 1
    Pose4.Parent = Pose3

    local v5 = CFrame.Angles(Pose.Head, 0, 0)
    local Pose5 = Instance.new("Pose")

    Pose5.Name = "Head"
    Pose5.CFrame = v5 or CFrame.new()
    Pose5.Weight = 1
    Pose5.Parent = Pose4

    for _, v6 in ipairs({
            { "Right", 1 },
            { "Left", -1 }
        }) do
        local v7 = v6[1]
        local v8 = v6[2]
        local v9 = v7 .. "UpperArm"
        local v10 = CFrame.Angles(Pose.ShoulderPitch + p6, 0, Pose.ShoulderRoll * v8)
        local Pose2 = Instance.new("Pose")

        Pose2.Name = v9
        Pose2.CFrame = v10 or CFrame.new()
        Pose2.Weight = 1
        Pose2.Parent = Pose4

        local v11 = v7 .. "LowerArm"
        local v12 = CFrame.Angles(Pose.ElbowPitch, 0, Pose.ElbowRoll * v8)
        local Pose3 = Instance.new("Pose")

        Pose3.Name = v11
        Pose3.CFrame = v12 or CFrame.new()
        Pose3.Weight = 1
        Pose3.Parent = Pose2

        local v13 = v7 .. "Hand"
        local Pose5 = Instance.new("Pose")

        Pose5.Name = v13
        Pose5.CFrame = CFrame.new()
        Pose5.Weight = 1
        Pose5.Parent = Pose3
    end

    return Keyframe
end

function t1.BuildClip() -- line: 92
    -- upvalues: t1 (copy), keyframe (copy)
    local Pose = t1.Pose
    local KeyframeSequence = Instance.new("KeyframeSequence")

    KeyframeSequence.Name = "Clip"
    KeyframeSequence.Loop = true
    KeyframeSequence.Priority = Enum.AnimationPriority.Movement
    keyframe(0, 0).Parent = KeyframeSequence
    keyframe(Pose.LoopSeconds / 2, Pose.Breath).Parent = KeyframeSequence
    keyframe(Pose.LoopSeconds, 0).Parent = KeyframeSequence

    return KeyframeSequence
end

function t1.ResolveAnimationId() -- line: 104
    -- upvalues: RunService (copy), t1 (copy)
    if t1.AnimationId ~= "" then
        return t1.AnimationId
    end

    if not RunService:IsStudio() then
        return nil
    end

    if t1.PreviewId == nil then
        local function v14() -- line: 113
            -- upvalues: t1 (copy)
            return game:GetService("AnimationClipProvider"):RegisterAnimationClip(t1.BuildClip())
        end

        local ok, result = pcall(v14)

        t1.PreviewId = if ok then result else false

        if not ok then
            warn(string.format("[OverheadHold] Studio preview failed: %s", (tostring(result))))
        end
    end

    return t1.PreviewId or nil
end

return t1
