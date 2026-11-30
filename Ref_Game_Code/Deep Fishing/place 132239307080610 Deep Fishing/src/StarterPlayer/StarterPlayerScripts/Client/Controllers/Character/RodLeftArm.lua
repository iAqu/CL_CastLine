-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local RodAnimations = require(script.Parent.Parent.ThrowCinematic.RodAnimations)
local t1 = {}
local t2 = {
    ["Rod Throw (Idle To Hold)"] = 0.25
}
local t3 = {
    LeftShoulder = "LeftUpperArm",
    LeftElbow = "LeftLowerArm",
    LeftWrist = "LeftHand",
    RightShoulder = "RightUpperArm",
    RightElbow = "RightLowerArm",
    RightWrist = "RightHand"
}

local function assetId(p1) -- line: 26
    return string.match(p1, "%d+")
end

local function rotOnly(p2) -- line: 30
    return p2 - p2.Position
end

local function link(p3) -- line: 34
    return p3.C0 * p3.Joint.Transform * p3.C1:Inverse()
end

local function wristAt(p4, p5) -- line: 38
    return p4.LeftElbow.C0 * CFrame.Angles(p5, 0, 0) * p4.LeftElbow.C1:Inverse() * p4.LeftWrist.C0.Position
end

local function reachAt(p6, p7) -- line: 42
    return (p6.LeftElbow.C0 * CFrame.Angles(p7, 0, 0) * p6.LeftElbow.C1:Inverse() * p6.LeftWrist.C0.Position - p6.LeftShoulder.C1.Position).Magnitude
end

local function bendFor(p8, p9) -- line: 46
    if p8.Straight <= p9 then
        return 0
    end

    if p9 <= p8.Folded then
        return 2.443460952792061
    end

    local n1 = 0
    local n2 = 2.443460952792061

    for _ = 1, 20 do
        local v1 = (n1 + n2) / 2

        if p9 < (p8.LeftElbow.C0 * CFrame.Angles(v1, 0, 0) * p8.LeftElbow.C1:Inverse() * p8.LeftWrist.C0.Position - p8.LeftShoulder.C1.Position).Magnitude then
            n1 = v1
        else
            n2 = v1
        end
    end

    return (n1 + n2) / 2
end

local function minRot(p10, p11) -- line: 65
    local Unit = p10.Unit
    local Unit2 = p11.Unit
    local v2 = Unit:Cross(Unit2)
    local v4 = math.clamp(Unit:Dot(Unit2), -1, 1)

    if v2.Magnitude < 1E-07 then
        if v4 > 0 then
            return CFrame.identity
        end

        local v5 = if math.abs(Unit.X) < 0.9 then Vector3.new(1, 0, 0) else Vector3.new(0, 1, 0)

        return CFrame.fromAxisAngle(Unit:Cross(v5).Unit, 3.141592653589793)
    end

    return CFrame.fromAxisAngle(v2.Unit, (math.acos(v4)))
end

function t1.Solve(p12, p13, p14, p15) -- line: 79
    -- upvalues: bendFor (copy), minRot (copy)
    local LeftShoulder, LeftElbow, LeftWrist, RightShoulder = p12.LeftShoulder, p12.LeftElbow, p12.LeftWrist, p12.RightShoulder
    local C0Position = LeftShoulder.C0.Position
    local C0Position2 = RightShoulder.C0.Position
    local v6 = RightShoulder.C0 * RightShoulder.Joint.Transform * RightShoulder.C1:Inverse()
    local RightElbow = p12.RightElbow
    local v7 = RightElbow.C0 * RightElbow.Joint.Transform * RightElbow.C1:Inverse()
    local RightWrist = p12.RightWrist
    local v8 = v7 * (RightWrist.C0 * RightWrist.Joint.Transform * RightWrist.C1:Inverse())
    local v9 = v6 * v8 * p13
    local v10 = LeftShoulder.C0 * LeftShoulder.Joint.Transform * LeftShoulder.C1:Inverse() * (LeftElbow.C0 * LeftElbow.Joint.Transform * LeftElbow.C1:Inverse()) * (LeftWrist.C0 * LeftWrist.Joint.Transform * LeftWrist.C1:Inverse())
    local v11 = v10 - v10.Position
    local v12 = CFrame.new(v9 * Vector3.new(0, p14, 0)) * minRot(v11.LookVector, v9.UpVector) * v11
    local v13 = (v6 * v8):Inverse() * v12
    local v14 = v8 * v13 * LeftWrist.C1
    local v15 = p12.Folded + 0.03
    local v16 = p12.Straight - 0.03
    local v17 = CFrame.identity
    local v18 = false

    for _ = 1, 12 do
        local Position = (CFrame.new(C0Position2) * v17 * CFrame.new(-C0Position2) * v6 * v14).Position
        local v19 = Position - C0Position
        local Magnitude = v19.Magnitude
        local v20 = if Magnitude < v15 then v15 - Magnitude elseif v16 < Magnitude then v16 - Magnitude else 0

        if v20 == 0 then
            break
        end

        local v21 = Position - C0Position2

        v17 = minRot(v21, v21 + v19.Unit * v20) * v17
        v18 = true
    end

    if v18 then
        v6 = CFrame.new(C0Position2) * v17 * CFrame.new(-C0Position2) * v6

        local Joint = RightShoulder.Joint
        local Transform = RightShoulder.Joint.Transform
        local v22 = Transform - Transform.Position
        local v23 = RightShoulder.C0:Inverse() * v6 * RightShoulder.C1

        Joint.Transform = v22:Lerp(v23 - v23.Position, p15)
    end

    local v24 = v6 * v8 * v13
    local v25 = LeftShoulder.C0 * LeftShoulder.Joint.Transform * LeftShoulder.C1:Inverse()
    local v26 = (v24 * LeftWrist.C1).Position - C0Position
    local v27 = bendFor(p12, v26.Magnitude)
    local v28 = v25 - v25.Position
    local v29 = minRot(v28 * (p12.LeftElbow.C0 * CFrame.Angles(v27, 0, 0) * p12.LeftElbow.C1:Inverse() * p12.LeftWrist.C0.Position - LeftShoulder.C1.Position), v26) * v28
    local v30 = CFrame.new(C0Position - v29 * LeftShoulder.C1.Position) * v29
    local v31 = v30 * LeftElbow.C0 * CFrame.Angles(v27, 0, 0) * LeftElbow.C1:Inverse()
    local v32 = v24 - v24.Position
    local v33 = CFrame.new(v31 * LeftWrist.C0.Position - v32 * LeftWrist.C1.Position) * v32
    local Joint = LeftShoulder.Joint
    local Transform = LeftShoulder.Joint.Transform
    local v34 = Transform - Transform.Position
    local v35 = LeftShoulder.C0:Inverse() * v30 * LeftShoulder.C1

    Joint.Transform = v34:Lerp(v35 - v35.Position, p15)

    local Joint2 = LeftElbow.Joint
    local Transform2 = LeftElbow.Joint.Transform

    Joint2.Transform = (Transform2 - Transform2.Position):Lerp(CFrame.Angles(v27, 0, 0), p15)

    local Joint3 = LeftWrist.Joint
    local Transform3 = LeftWrist.Joint.Transform
    local v36 = Transform3 - Transform3.Position
    local v37 = LeftWrist.C0:Inverse() * v31:Inverse() * v33 * LeftWrist.C1

    Joint3.Transform = v36:Lerp(v37 - v37.Position, p15)
end

function t1.Engage(p16, p17) -- line: 126
    -- upvalues: t3 (copy)
    p17.Joints = nil
    p17.Written = nil

    local Character = p17.Character
    local Tool = Character:FindFirstChildOfClass("Tool")
    local Handle = Tool and Tool:FindFirstChild("Handle")
    local LeftHand = Character:FindFirstChild("LeftHand")
    local RightHand = Character:FindFirstChild("RightHand")
    local UpperTorso = Character:FindFirstChild("UpperTorso")

    if not (Handle and Handle:IsA("BasePart") and LeftHand and RightHand and UpperTorso) then
        return
    end

    local t4 = {}

    for v38, v39 in pairs(t3) do
        local v40 = Character:FindFirstChild(v39)
        local v41 = v40 and v40:FindFirstChild(v38)

        if not v41 or not v41:IsA("AnimationConstraint") or not v41.Attachment0 or not v41.Attachment1 then
            return
        end

        t4[v38] = {
            Joint = v41,
            C0 = v41.Attachment0.CFrame,
            C1 = v41.Attachment1.CFrame
        }
    end

    t4.Straight = (t4.LeftElbow.C0 * CFrame.Angles(0, 0, 0) * t4.LeftElbow.C1:Inverse() * t4.LeftWrist.C0.Position - t4.LeftShoulder.C1.Position).Magnitude
    t4.Folded = (t4.LeftElbow.C0 * CFrame.Angles(2.443460952792061, 0, 0) * t4.LeftElbow.C1:Inverse() * t4.LeftWrist.C0.Position - t4.LeftShoulder.C1.Position).Magnitude

    local Rod = p16.Content.Item.Rod
    local v42, v43 = Rod.HoldHeights(Handle, LeftHand.Size, RightHand.Size)

    p17.HandleOffset = Rod.HandOnShaft(v43, Rod.HoldRoll.Right):Inverse()
    p17.LeftHeight = v42
    p17.Torso = UpperTorso
    p17.Joints = t4
end

function t1.Step(p18) -- line: 159
    -- upvalues: Players (copy), t1 (copy)
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local CFramePosition, LookVector = CurrentCamera.CFrame.Position, CurrentCamera.CFrame.LookVector
    local Character = Players.LocalPlayer.Character
    local Islands = p18.Controllers.Islands

    for v44 in pairs(p18.Active) do
        if not v44.Joints then
            p18:Engage(v44)
        end

        if v44.Joints then
            local v45 = v44.Torso.Position - CFramePosition
            local Magnitude = v45.Magnitude

            if not (Magnitude > 150) then
                if v44.Character == Character then
                    local n3 = 0

                    for v46, v47 in pairs(v44.Tracks) do
                        local WeightCurrent = v46.WeightCurrent

                        if v47 then
                            local v49 = math.clamp(v46.TimePosition / v47, 0, 1)

                            WeightCurrent *= v49 * v49 * (3 - v49 * 2)
                        end

                        n3 += WeightCurrent
                    end

                    local v50 = math.min(n3, 1)
                    local Joint = v44.Joints.LeftShoulder.Joint

                    if v50 > 0 and Joint.Transform ~= v44.Written then
                        t1.Solve(v44.Joints, v44.HandleOffset, v44.LeftHeight, v50)
                        v44.Written = Joint.Transform
                    end
                elseif (not (Magnitude > 12) or not (v45.Unit:Dot(LookVector) < 0.3)) and (not v44.Player or Islands:SharesWorld(v44.Player)) then
                    local n7 = 0

                    for v66, v67 in pairs(v44.Tracks) do
                        local WeightCurrent = v66.WeightCurrent

                        if v67 then
                            local v69 = math.clamp(v66.TimePosition / v67, 0, 1)

                            WeightCurrent *= v69 * v69 * (3 - v69 * 2)
                        end

                        n7 += WeightCurrent
                    end

                    local v70 = math.min(n7, 1)
                    local Joint = v44.Joints.LeftShoulder.Joint

                    if v70 > 0 and Joint.Transform ~= v44.Written then
                        t1.Solve(v44.Joints, v44.HandleOffset, v44.LeftHeight, v70)
                        v44.Written = Joint.Transform
                    end
                end
            end
        end
    end
end

function t1.SetActive(p19, p20, p21) -- line: 206
    -- upvalues: RunService (copy)
    if p21 then
        p19.Active[p20] = true

        if not p19.StepConnection then
            p19.StepConnection = RunService.PreSimulation:Connect(function() -- line: 210
                -- upvalues: p19 (copy)
                p19:Step()
            end)
        end
    else
        p19.Active[p20] = nil

        if next(p19.Active) == nil and p19.StepConnection then
            p19.StepConnection:Disconnect()
            p19.StepConnection = nil
        end
    end
end

function t1.OnTrack(p22, p23, p24) -- line: 224
    -- upvalues: t2 (copy)
    local Animation = p24.Animation

    if Animation then
        local AnimationId = p24.Animation.AnimationId

        Animation = string.match(AnimationId, "%d+")
    end

    local v71 = Animation and p22.CastNames[Animation]

    if not v71 or p23.Tracks[p24] ~= nil then
        return
    end

    if next(p23.Tracks) == nil then
        p22:Engage(p23)
    end

    p23.Tracks[p24] = t2[v71] or false
    p22:SetActive(p23, true)
    p24.Ended:Once(function() -- line: 236
        -- upvalues: p22 (copy), p23 (copy), p24 (copy)
        p23.Tracks[p24] = nil

        if next(p23.Tracks) == nil then
            p22:SetActive(p23, false)
        end
    end)
end

function t1.Drop(p25, p26) -- line: 244
    local v72 = p25.Characters[p26]

    if not v72 then
        return
    end

    p25.Characters[p26] = nil

    for _, v73 in ipairs(v72.Connections) do
        v73:Disconnect()
    end

    table.clear(v72.Tracks)
    p25:SetActive(v72, false)
end

function t1.Track(p27, p28) -- line: 257
    -- upvalues: Players (copy)
    if p27.Characters[p28] then
        return
    end

    local v74 = p28:WaitForChild("Humanoid", 10)
    local v75 = v74 and v74:WaitForChild("Animator", 10)
    local v76 = os.clock() + 10

    while v75 and p28.Parent and not p28:IsDescendantOf(workspace) and os.clock() < v76 do
        task.wait(0.1)
    end

    if not v75 or not p28:IsDescendantOf(workspace) or p27.Characters[p28] then
        return
    end

    local t5 = {
        Character = p28,
        Player = Players:GetPlayerFromCharacter(p28),
        Tracks = {},
        Connections = {}
    }

    p27.Characters[p28] = t5
    table.insert(t5.Connections, v75.AnimationPlayed:Connect(function(p29) -- line: 273
        -- upvalues: p27 (copy), t5 (copy)
        p27:OnTrack(t5, p29)
    end))
    table.insert(t5.Connections, v74.Died:Connect(function() -- line: 276
        -- upvalues: p27 (copy), p28 (copy)
        p27:Drop(p28)
    end))
    table.insert(t5.Connections, p28.AncestryChanged:Connect(function() -- line: 279
        -- upvalues: p27 (copy), p28 (copy)
        if not p28:IsDescendantOf(game) then
            p27:Drop(p28)
        end
    end))

    for _, v80 in ipairs(v75:GetPlayingAnimationTracks()) do
        p27:OnTrack(t5, v80)
    end
end

function t1.Watch(p30, p31) -- line: 289
    p30.PlayerConnections[p31] = p31.CharacterAdded:Connect(function(p32) -- line: 290
        -- upvalues: p30 (copy)
        p30:Track(p32)
    end)

    if p31.Character then
        task.spawn(p30.Track, p30, p31.Character)
    end
end

function t1.Init(p33) -- line: 298
    -- upvalues: Players (copy), RodAnimations (copy)
    p33.Characters = {}
    p33.PlayerConnections = {}
    p33.Active = {}
    p33.CastNames = {}
    task.spawn(function() -- line: 303
        -- upvalues: p33 (copy), Players (copy), RodAnimations (copy)
        local Animations = p33.Modules.World.PrefabFolder.Get("Animations")

        for _, v81 in ipairs(RodAnimations.CastAnims) do
            local v82 = Animations and Animations:FindFirstChild(v81)
            local Animation = v82

            if v82 then
                Animation = v82:IsA("Animation")

                if Animation then
                    local AnimationId = v82.AnimationId

                    Animation = string.match(AnimationId, "%d+")
                end
            end

            if Animation then
                p33.CastNames[Animation] = v81
            else
                warn(string.format("[RodLeftArm] missing cast animation %s", v81))
            end
        end

        Players.PlayerAdded:Connect(function(p34) -- line: 315
            -- upvalues: p33 (copy)
            p33:Watch(p34)
        end)
        Players.PlayerRemoving:Connect(function(p35) -- line: 318
            -- upvalues: p33 (copy)
            local v83 = p33.PlayerConnections[p35]

            if v83 then
                v83:Disconnect()
                p33.PlayerConnections[p35] = nil
            end
        end)

        for _, player in ipairs(Players:GetPlayers()) do
            p33:Watch(player)
        end
    end)
end

return t1
