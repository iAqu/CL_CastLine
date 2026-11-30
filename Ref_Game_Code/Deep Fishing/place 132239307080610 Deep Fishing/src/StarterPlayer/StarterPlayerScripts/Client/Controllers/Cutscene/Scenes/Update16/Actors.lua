-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")

require(script.Parent.Kit)

local Puppet = require(script.Parent.Parent.Parent.Puppet)
local PrefabFolder = require((ReplicatedStorage.Shared:FindFirstChild("PrefabFolder", true)))
local t1 = {}
local v1 = Color3.fromRGB(240, 240, 240)
local v2 = Color3.fromRGB(215, 45, 45)
local v3 = Color3.fromRGB(240, 240, 240)

local function rootHeight(p1, p2, p3) -- line: 19
    local LeftFoot = p1:FindFirstChild("LeftFoot")

    if LeftFoot and LeftFoot:IsA("BasePart") then
        return p2.Position.Y - (LeftFoot.Position.Y - LeftFoot.Size.Y / 2)
    end

    return (p3 and p3.HipHeight or 2) + p2.Size.Y / 2
end

local t2 = {}

local function jointFrames(p4) -- line: 30
    if p4 then
        if p4:IsA("Motor6D") then
            return p4.C0, p4.C1
        end

        if p4:IsA("AnimationConstraint") and p4.Attachment0 and p4.Attachment1 then
            return p4.Attachment0.CFrame, p4.Attachment1.CFrame
        end
    end

    return nil, nil
end

local function torsoSpace(p5, p6, p7) -- line: 42
    if p6 == "UpperTorso" then
        return p7
    end

    local v4 = p5:FindFirstChild("Neck", true)
    local v5, v6

    if v4 then
        if v4:IsA("Motor6D") then
            v5 = v4.C0
            v6 = v4.C1
        elseif v4:IsA("AnimationConstraint") and v4.Attachment0 and v4.Attachment1 then
            v5 = v4.Attachment0.CFrame
            v6 = v4.Attachment1.CFrame
        end
    end

    if not v5 or not v6 then
        return nil
    end

    return (v5 * v6:Inverse()):PointToWorldSpace(p7)
end

local function solveReach(p8, p9, p10) -- line: 53
    local v7 = p8:FindFirstChild(p9 .. "Shoulder", true)
    local v8, v9

    if v7 then
        if v7:IsA("Motor6D") then
            v8 = v7.C0
            v9 = v7.C1
        elseif v7:IsA("AnimationConstraint") and v7.Attachment0 and v7.Attachment1 then
            v8 = v7.Attachment0.CFrame
            v9 = v7.Attachment1.CFrame
        end
    end

    local v10 = p8:FindFirstChild(p9 .. "Elbow", true)
    local v11, v12

    if v10 then
        if v10:IsA("Motor6D") then
            v11 = v10.C0
            v12 = v10.C1
        elseif v10:IsA("AnimationConstraint") and v10.Attachment0 and v10.Attachment1 then
            v11 = v10.Attachment0.CFrame
            v12 = v10.Attachment1.CFrame
        end
    end

    local v13 = p8:FindFirstChild(p9 .. "Wrist", true)
    local v14, v15

    if v13 then
        if v13:IsA("Motor6D") then
            v14 = v13.C0
            v15 = v13.C1
        elseif v13:IsA("AnimationConstraint") and v13.Attachment0 and v13.Attachment1 then
            v14 = v13.Attachment0.CFrame
            v15 = v13.Attachment1.CFrame
        end
    end

    local v16 = p10.Part or "UpperTorso"
    local Offset = p10.Offset

    if v16 ~= "UpperTorso" then
        local v17 = p8:FindFirstChild("Neck", true)
        local v18, v19

        if v17 then
            if v17:IsA("Motor6D") then
                v18 = v17.C0
                v19 = v17.C1
            elseif v17:IsA("AnimationConstraint") and v17.Attachment0 and v17.Attachment1 then
                v18 = v17.Attachment0.CFrame
                v19 = v17.Attachment1.CFrame
            end
        end

        Offset = if not v18 or not v19 then nil else (v18 * v19:Inverse()):PointToWorldSpace(Offset)
    end

    local Elbow = p10.Elbow

    if not (v8 and v9 and v11 and v12 and v14 and v15 and Offset) then
        return nil
    end

    local v20 = v9:Inverse()
    local v21 = v12:Inverse()
    local Position = (v14 * v15:Inverse()).Position
    local t3 = {
        { -60, 180 },
        { -90, 90 },
        { -90, 90 },
        { 0, 150 }
    }
    local v22 = 1e999
    local v23 = { 0, 0, 0, 0 }

    for _, v24 in ipairs({ 15, 5, 1.5 }) do
        local t4 = {}
        local t5 = {}

        for i = 1, 4 do
            if v24 == 15 then
                local v25 = t3[i][1]
                local v26 = t3[i][2]

                t4[i] = v25
                t5[i] = v26
            else
                t4[i] = math.max(v23[i] - v24 * 3, t3[i][1])
                t5[i] = math.min(v23[i] + v24 * 3, t3[i][2])
            end
        end

        local t6 = {}

        for j = t4[4], t5[4], v24 do
            table.insert(t6, {
                j,
                (CFrame.fromEulerAnglesYXZ(j * 0.017453292519943295, 0, 0) * v21):PointToWorldSpace(Position)
            })
        end

        for k = t4[1], t5[1], v24 do
            for n = t4[2], t5[2], v24 do
                for n2 = t4[3], t5[3], v24 do
                    local v31 = v8 * CFrame.fromEulerAnglesYXZ(k * 0.017453292519943295, n * 0.017453292519943295, n2 * 0.017453292519943295) * v20 * v11
                    local v32 = if Elbow then 0.25 * (v31.Position - Elbow).Magnitude else 0

                    if v32 < v22 then
                        for _, v35 in ipairs(t6) do
                            local v36 = v32 + (v31:PointToWorldSpace(v35[2]) - Offset).Magnitude

                            if v36 < v22 then
                                v22 = v36
                                v23 = {
                                    k,
                                    n,
                                    n2,
                                    v35[1]
                                }
                            end
                        end
                    end
                end
            end
        end
    end

    return {
        Shoulder = {
            v23[1],
            v23[2],
            v23[3]
        },
        Elbow = {
            v23[4],
            0, 0
        },
        Miss = v22
    }
end

local t8 = {}

t8.__index = t8

function t8.Resolve(p11, p12) -- line: 105
    -- upvalues: t2 (copy), solveReach (copy)
    if type(p12) ~= "table" or not p12.Reach then
        return p12
    end

    local Name = p11.Model.Name

    t2[Name] = t2[Name] or {}

    local v38 = t2[Name][p12]

    if v38 then
        return v38
    end

    local t9 = {}

    for v39, v40 in pairs(p12) do
        if v39 ~= "Reach" then
            t9[v39] = v40
        end
    end

    for v41, v42 in pairs(p12.Reach) do
        local v43 = solveReach(p11.Model, v41, v42)

        if v43 then
            t9[v41 .. "Shoulder"] = v43.Shoulder
            t9[v41 .. "Elbow"] = v43.Elbow
        end
    end

    t2[Name][p12] = t9

    return t9
end

local function newCast(p13, p14, p15, p16, p17) -- line: 132
    -- upvalues: Puppet (copy), rootHeight (copy), t8 (copy)
    local Humanoid = p15:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = p15:FindFirstChild("HumanoidRootPart")

    if not (Humanoid and HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
        return nil
    end

    local Animator = Humanoid:FindFirstChildOfClass("Animator")

    if not Animator then
        Animator = Instance.new("Animator")
        Animator.Parent = Humanoid
    end

    local v44 = setmetatable({
        S = p13,
        D = p13.D,
        Name = p14,
        Model = p15,
        Root = HumanoidRootPart,
        Head = p15:FindFirstChild("Head"),
        Humanoid = Humanoid,
        Animator = Animator,
        Tracks = {},
        Stopping = {}
    }, t8)

    v44.Height = rootHeight(p15, HumanoidRootPart, Humanoid)
    v44.Puppet = Puppet.new(p15, {
        Mode = p16,
        Speed = p13.Speed
    })
    p13.D:Track(function() -- line: 157
        -- upvalues: v44 (copy)
        v44.Puppet:Destroy()
    end)

    if p17 then
        v44:Clip("rbxassetid://507766388", 0, 1, true, Enum.AnimationPriority.Core)
    end

    return v44
end

function t1.Cast(p18, p19, p20) -- line: 166
    -- upvalues: newCast (copy)
    return (newCast(p18, p19, p20, "Layer", true))
end

function t1.Hero(p21, p22) -- line: 170
    -- upvalues: Puppet (copy), t8 (copy)
    local D = p21.D
    local v45 = D:CloneRig(p22 or p21.Set.Park)

    if not v45 then
        return nil
    end

    for _, descendant in ipairs(v45.Model:GetDescendants()) do
        if descendant:IsA("Model") and descendant.Name == "RodBack" then
            descendant:Destroy()
        end
    end

    local v46 = setmetatable({
        Name = "Hero",
        S = p21,
        D = D,
        Model = v45.Model,
        Root = v45.Root,
        Head = v45.Head,
        Humanoid = v45.Humanoid,
        Animator = v45.Animator,
        Tracks = {},
        Stopping = {},
        IsR15 = v45.IsR15
    }, t8)

    v46.Height = v45.Root.Position.Y - (p22 or p21.Set.Park).Position.Y

    local v47, v48 = D:AttachRod(v45)

    v46.RodModel = v47
    v46.Tip = v48
    v46:Clip("Rod Idle", 0.2, 1, true, Enum.AnimationPriority.Idle)
    v46.Puppet = Puppet.new(v45.Model, {
        Mode = "Layer",
        Speed = p21.Speed
    })
    D:Track(function() -- line: 198
        -- upvalues: v46 (copy)
        v46.Puppet:Destroy()
    end)

    return v46
end

function t8.Place(p23, p24) -- line: 204
    p23.Feet = p24
    p23.Root.CFrame = p24 * CFrame.new(0, p23.Height, 0)
end

function t8.Stand(p25, p26, p27) -- line: 209
    local v49 = Vector3.new(p27.X, p26.Y, p27.Z)

    if (v49 - p26).Magnitude < 0.001 then
        v49 = p26 + Vector3.new(0, 0, -1)
    end

    p25:Place(CFrame.lookAt(p26, v49))
end

function t8.FeetPosition(p28) -- line: 217
    return (p28.Root.CFrame * CFrame.new(0, -p28.Height, 0)).Position
end

function t8.Eyes(p29) -- line: 221
    if p29.Head then
        return p29.Head.Position
    end

    return p29.Root.Position + Vector3.new(0, 1.5, 0)
end

function t8.HeadTop(p30) -- line: 225
    local Head = p30.Head

    if not Head then
        return p30.Root.Position + Vector3.new(0, 3, 0)
    end

    local v50 = Head.Position.Y + Head.Size.Y / 2

    for _, descendant in ipairs(p30.Model:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 and descendant ~= Head and Vector3.new(descendant.Position.X - Head.Position.X, 0, descendant.Position.Z - Head.Position.Z).Magnitude < 1.2 and descendant.Position.Y > Head.Position.Y then
            local _, Size = descendant.CFrame, descendant.Size

            v50 = math.max(v50, descendant.Position.Y + math.min(Size.Y, 1.6) / 2)
        end
    end

    return (Vector3.new(Head.Position.X, v50, Head.Position.Z))
end

function t8.Clip(p31, p32, p33, p34, p35, p36) -- line: 243
    local v54 = p31.Tracks[p32]

    if not v54 then
        v54 = p31.D:LoadAnim(p31.Animator, p32)
        p31.Tracks[p32] = v54
    end

    if not v54 then
        return nil
    end

    if p35 and v54.IsPlaying and v54.Looped and not p31.Stopping[p32] then
        v54:AdjustWeight(1, p33 or 0.2)
        p31.D.Tracks[v54] = p34 or 1
        v54:AdjustSpeed((p34 or 1) * p31.D.TimeScale)

        return v54
    end

    p31.Stopping[p32] = nil

    return p31.D:Play(v54, p33 or 0.2, p34 or 1, p35, p36)
end

function t8.Stop(p37, p38, p39) -- line: 262
    local v55 = p37.Tracks[p38]

    if v55 and v55.IsPlaying then
        p37.Stopping[p38] = true
        v55:Stop(p39 or 0.2)
    end
end

function t8.StopClips(p40, p41) -- line: 270
    for v56 in pairs(p40.Tracks) do
        if v56 ~= "rbxassetid://507766388" then
            p40:Stop(v56, p41)
        end
    end
end

function t8.Key(p42, p43, p44, p45) -- line: 278
    p42.Puppet:Key(p42:Resolve(p43), p44, p45)
end

function t8.Set(p46, p47) -- line: 282
    p46.Puppet:Set(p46:Resolve(p47))
end

function t8.Kick(p48, p49, p50) -- line: 286
    p48.Puppet:Kick(p49, p50)
end

function t8.Look(p51, p52) -- line: 290
    p51.Puppet:LookAt(p52)
end

function t8.Hold(p53, p54, p55, p56) -- line: 294
    p53.Puppet:Hold(p53:Resolve(p54), p55, p56)
end

function t8.Release(p57, p58, p59) -- line: 298
    local Puppet = p57.Puppet

    for _, v57 in ipairs(p58) do
        local v58 = Puppet.Holds and Puppet.Holds[v57]

        if v58 then
            v58.From = v58.W
            v58.Goal = 0
            v58.Start = Puppet.Clock
            v58.Time = math.max(p59, 0.01)
        end
    end
end

function t8.Rest(p60, p61) -- line: 311
    local t12 = {}

    for v59 in pairs(p60.Puppet.Joints) do
        t12[v59] = { 0, 0, 0, 0, 0, 0 }
    end

    if (p61 or 0) <= 0 then
        p60.Puppet:Set(t12)
    else
        p60.Puppet:Key(t12, p61)
    end
end

function t8.Park(p62) -- line: 323
    p62.S.Park(p62.Model)
end

function t8.Rod(p63, p64, p65) -- line: 327
    -- upvalues: PrefabFolder (copy)
    if p63.RodModel then
        p63.RodModel:Destroy()
        p63.RodModel = nil
        p63.Tip = nil
    end

    if p64 then
        local Rod = PrefabFolder.Get("Rod")
        local v60 = if p65 then p65:FindFirstChild(p64) else Rod and Rod:FindFirstChild(p64)

        if not (v60 and v60:IsA("Tool")) then
            warn(string.format("[Cutscene] Update16: rod %s not found", p64))
        else
            local clone = v60:Clone()
            local Grip = clone.Grip
            local Model = Instance.new("Model")

            Model.Name = "CutsceneRod"

            for _, child in ipairs(clone:GetChildren()) do
                child.Parent = Model
            end

            clone:Destroy()

            for _, descendant in ipairs(Model:GetDescendants()) do
                if descendant:IsA("LuaSourceContainer") or descendant:IsA("BillboardGui") then
                    descendant:Destroy()
                elseif descendant:IsA("BasePart") then
                    descendant.Anchored = false
                    descendant.CanCollide = false
                    descendant.CanQuery = false
                    descendant.CanTouch = false
                    descendant.Massless = true
                elseif descendant:IsA("ParticleEmitter") then
                    table.insert(p63.D.Emitters, descendant)
                    descendant.TimeScale = p63.D.TimeScale
                end
            end

            local Handle = Model:FindFirstChild("Handle")
            local v61 = p63.Model:FindFirstChild("RightHand") or p63.Model:FindFirstChild("Right Arm")

            if Handle and v61 then
                local RightGripAttachment = v61:FindFirstChild("RightGripAttachment")
                local Weld = Instance.new("Weld")

                Weld.Name = "RightGrip"
                Weld.Part0 = v61
                Weld.Part1 = Handle

                if RightGripAttachment then
                    Weld.C0 = RightGripAttachment.CFrame
                else
                    Weld.C0 = CFrame.new(0, -1, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)
                end

                Weld.C1 = Grip
                Weld.Parent = v61
                Model.Parent = p63.Model
                p63.RodModel = Model

                if not p65 then
                    p63.RodName = p64
                end

                p63.Tip = Model:FindFirstChild("RodAttachment", true)

                if p63.BobberRig then
                    p63.BobberRig.Beam.Attachment0 = p63.Tip
                end

                return Model, p63.Tip
            end

            Model:Destroy()
        end
    end

    return nil, nil
end

function t8.Bobber(p66) -- line: 390
    -- upvalues: v1 (copy), v2 (copy), v3 (copy)
    if p66.BobberRig then
        return p66.BobberRig
    end

    local D = p66.D
    local Part = Instance.new("Part")

    Part.Name = "CutsceneBait"
    Part.Shape = Enum.PartType.Ball
    Part.Size = Vector3.new(1, 1, 1)
    Part.Color = v1
    Part.Material = Enum.Material.SmoothPlastic
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false

    local clone = Part:Clone()

    clone.Name = "Cap"
    clone.Size = Vector3.new(0.92, 0.92, 0.92)
    clone.Color = v2
    clone.Parent = Part
    Part.Parent = D.Folder

    local Attachment = Instance.new("Attachment")

    Attachment.Name = "BaitAttachment"
    Attachment.Parent = Part

    local Beam = Instance.new("Beam")

    Beam.Name = "Line"
    Beam.Attachment0 = p66.Tip
    Beam.Attachment1 = Attachment
    Beam.Width0 = 0.06
    Beam.Width1 = 0.06
    Beam.FaceCamera = true
    Beam.Segments = 12
    Beam.Color = ColorSequence.new(v3)
    Beam.Transparency = NumberSequence.new(0.1)
    Beam.LightEmission = 0.3
    Beam.Enabled = false
    Beam.Parent = D.Folder

    local t13 = {
        Part = Part,
        Cap = clone,
        Attachment = Attachment,
        Beam = Beam,
        Position = Part.Position
    }

    function t13.Place(p67) -- line: 429
        -- upvalues: Part (copy), clone (copy), t13 (copy)
        t13.Position = p67
        Part.CFrame = CFrame.new(p67)
        clone.CFrame = CFrame.new(p67 + Vector3.new(0, 0.18, 0))
    end

    function t13.Show(p68) -- line: 434
        -- upvalues: Part (copy), clone (copy)
        Part.Transparency = p68 and 0 or 1
        clone.Transparency = p68 and 0 or 1
    end

    function t13.Line(p69, p70) -- line: 438
        -- upvalues: Beam (copy)
        Beam.Enabled = p69
        Beam.CurveSize0 = -(p70 or 0)
        Beam.CurveSize1 = 0
    end

    t13.Show(false)
    p66.BobberRig = t13

    return t13
end

return t1
