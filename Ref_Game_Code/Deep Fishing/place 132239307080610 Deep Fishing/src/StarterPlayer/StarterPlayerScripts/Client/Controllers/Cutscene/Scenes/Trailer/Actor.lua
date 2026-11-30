-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Kit = require(script.Parent.Kit)
local Puppet = require(script.Parent.Parent.Parent.Puppet)
local PrefabFolder = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder)
local RodBodyVFX = require(ReplicatedStorage.Shared.Modules.VFX.RodBodyVFX)
local RodThrowVFX = require(ReplicatedStorage.Shared.Modules.VFX.RodThrowVFX)
local t1 = {}

t1.__index = t1

local v1 = Color3.fromRGB(240, 240, 240)
local v2 = Color3.fromRGB(215, 45, 45)
local v3 = Color3.fromRGB(240, 240, 240)

function t1.new(p1, p2) -- line: 25
    -- upvalues: Puppet (copy), t1 (copy)
    local D = p1.D
    local v4 = D:CloneRig(p2)

    if not v4 then
        return nil
    end

    for _, descendant in ipairs(v4.Model:GetDescendants()) do
        if descendant:IsA("Model") and descendant.Name == "RodBack" then
            descendant:Destroy()
        end
    end

    local v5 = setmetatable({
        Stopping = {}
    }, t1)

    v5.T = p1
    v5.D = D
    v5.Rig = v4
    v5.Model = v4.Model
    v5.Root = v4.Root
    v5.Head = v4.Head
    v5.Feet = p2
    v5.RootHeight = v4.Root.Position.Y - p2.Position.Y
    v5.Puppet = Puppet.new(v4.Model, {
        Mode = "Layer",
        Speed = function() -- Speed | line: 48
            -- upvalues: D (copy)
            return D.TimeScale
        end
    })
    D:Track(function() -- line: 52
        -- upvalues: v5 (copy)
        v5.Puppet:Destroy()
    end)

    local Animator = v4.Animator

    v5.Anims = {
        Idle = D:LoadAnim(Animator, "Rod Idle"),
        ToHold = D:LoadAnim(Animator, "Rod Throw (Idle To Hold)"),
        Hold = D:LoadAnim(Animator, "Rod Throw (Hold)"),
        Throw = D:LoadAnim(Animator, "Rod Throw (Hold To Throw)"),
        Sit = D:LoadAnim(Animator, "SitAnim"),
        Cheer = D:LoadAnim(Animator, "rbxassetid://507770677")
    }

    return v5
end

function t1.Place(p3, p4) -- line: 67
    p3.Feet = p4
    p3.Model:PivotTo(p4 + Vector3.new(0, p3.RootHeight, 0))
end

function t1.Rod(p5, p6, p7) -- line: 75
    -- upvalues: PrefabFolder (copy)
    if p5.RodModel then
        p5.RodModel:Destroy()
        p5.RodModel = nil
    end

    local v6 = PrefabFolder.Get(if p7 then "RodSkins" else "Rod")
    local v7 = v6 and v6:FindFirstChild(p6)

    if v7 and v7:IsA("Tool") then
        local clone = v7:Clone()
        local Grip = clone.Grip
        local Model = Instance.new("Model")

        Model.Name = "TrailerRod"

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
            end
        end

        local Handle = Model:FindFirstChild("Handle")
        local v8 = p5.Model:FindFirstChild("RightHand") or p5.Model:FindFirstChild("Right Arm")

        if Handle and v8 then
            local RightGripAttachment = v8:FindFirstChild("RightGripAttachment")
            local Weld = Instance.new("Weld")

            Weld.Name = "RightGrip"
            Weld.Part0 = v8
            Weld.Part1 = Handle

            if RightGripAttachment then
                Weld.C0 = RightGripAttachment.CFrame
            else
                Weld.C0 = CFrame.new(0, -1, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)
            end

            Weld.C1 = Grip
            Weld.Parent = v8
            Model.Parent = p5.Model

            for _, descendant in ipairs(Model:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    table.insert(p5.D.Emitters, descendant)
                    descendant.TimeScale = p5.D.TimeScale
                end
            end

            p5.RodModel = Model
            p5.Tip = Model:FindFirstChild("RodAttachment", true)

            if p5.BobberRig then
                p5.BobberRig.Beam.Attachment0 = p5.Tip
            end

            return Model, p5.Tip
        end

        Model:Destroy()

        return nil, nil
    end

    warn(string.format("[Trailer] rod %s not found", p6))

    return nil, nil
end

function t1.BodyVFX(p8, p9) -- line: 136
    -- upvalues: RodBodyVFX (copy)
    local function v9() -- line: 137
        -- upvalues: p8 (copy), p9 (copy), RodBodyVFX (copy)
        if p9 then
            RodBodyVFX.Apply(p8.Model, p9)
        else
            RodBodyVFX.Clear(p8.Model)
        end
    end

    local ok, result = pcall(v9)

    if not ok then
        warn(string.format("[Trailer] RodBodyVFX: %s", (tostring(result))))

        return
    end

    for _, descendant in ipairs(p8.Model:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and not table.find(p8.D.Emitters, descendant) then
            table.insert(p8.D.Emitters, descendant)
            descendant.TimeScale = p8.D.TimeScale
        end
    end
end

function t1.ThrowVFX(p10, p11) -- line: 157
    -- upvalues: RodThrowVFX (copy)
    local Play = RodThrowVFX.Play
    local Model = p10.Model
    local ok, result = pcall(Play, Model, p11)

    if not ok then
        warn(string.format("[Trailer] RodThrowVFX: %s", (tostring(result))))
    end
end

function t1.Play(p12, p13, p14, p15, p16, p17) -- line: 164
    local v10 = p12.Anims[p13]

    if not v10 then
        return nil
    end

    if p16 and v10.IsPlaying and v10.Looped and not p12.Stopping[p13] then
        v10:AdjustWeight(1, p14 or 0.15)
        v10:AdjustSpeed((p15 or 1) * p12.D.TimeScale)

        return v10
    end

    p12.Stopping[p13] = nil

    return p12.D:Play(v10, p14, p15, p16, p17)
end

function t1.Stop(p18, p19, p20) -- line: 180
    local v11 = p18.Anims[p19]

    if v11 and v11.IsPlaying then
        p18.Stopping[p19] = true
        v11:Stop(p20 or 0.15)
    end
end

function t1.Idle(p21, p22) -- line: 189
    p21.Charging = false

    for _, v12 in ipairs({ "ToHold", "Hold", "Throw", "Sit", "Cheer" }) do
        p21:Stop(v12, p22)
    end

    return p21:Play("Idle", p22 or 0.2, 1, true, Enum.AnimationPriority.Idle)
end

function t1.Charge(p23, p24) -- line: 198
    p23.Charging = true

    local v13 = p23:Play("ToHold", 0.1, p24 or 1, false)

    if v13 then
        v13.Stopped:Once(function() -- line: 202
            -- upvalues: p23 (copy)
            if p23.Charging then
                p23:Play("Hold", 0.12, 1, true)
            end
        end)
    end
end

function t1.Throw(p25, p26) -- line: 211
    p26 = p26 or 1
    p25.Charging = false
    p25:Stop("ToHold", 0.1)
    p25:Stop("Hold", 0.1)
    p25:Play("Throw", 0.1, p26, false)

    local t4 = {}

    p25.ThrowToken = t4
    task.delay(1.3333 / p26, function() -- line: 220
        -- upvalues: p25 (copy), t4 (copy)
        if p25.ThrowToken == t4 and not p25.Charging then
            p25:Play("Idle", 0.25, 1, true, Enum.AnimationPriority.Idle)
        end
    end)

    return 0.1833 / p26
end

function t1.Cheer(p27, p28) -- line: 228
    p27.ThrowToken = nil

    return p27:Play("Cheer", 0.15, p28 or 0.9, false, Enum.AnimationPriority.Action2)
end

function t1.Look(p29, p30) -- line: 233
    p29.Puppet:LookAt(p30)
end

function t1.Hold(p31, p32, p33, p34) -- line: 237
    p31.Puppet:Hold(p32, p33, p34)
end

function t1.Release(p35, p36, p37) -- line: 244
    local Puppet = p35.Puppet

    for _, v15 in ipairs(p36) do
        local v16 = Puppet.Holds and Puppet.Holds[v15]

        if v16 then
            v16.From = v16.W
            v16.Goal = 0
            v16.Start = Puppet.Clock
            v16.Time = math.max(p37, 0.01)
        end
    end
end

function t1.Key(p38, p39, p40, p41) -- line: 257
    p38.Puppet:Key(p39, p40, p41)
end

function t1.Kick(p42, p43, p44) -- line: 261
    p42.Puppet:Kick(p43, p44)
end

function t1.Eyes(p45) -- line: 266
    if p45.Head then
        return p45.Head.Position
    end

    return p45.Root.Position + Vector3.new(0, 1.5, 0)
end

function t1.Bobber(p46) -- line: 271
    -- upvalues: Kit (copy), v1 (copy), v2 (copy), v3 (copy)
    if p46.BobberRig then
        return p46.BobberRig
    end

    local D = p46.D
    local Part = Instance.new("Part")

    Part.Name = "TrailerBait"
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
    Beam.Attachment0 = p46.Tip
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

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0.3, 0, 0)
    Attachment2.Parent = Part

    local Attachment3 = Instance.new("Attachment")

    Attachment3.Position = Vector3.new(-0.3, 0, 0)
    Attachment3.Parent = Part

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment2
    Trail.Attachment1 = Attachment3
    Trail.Lifetime = 0.3
    Trail.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(160, 220, 255))
    Trail.Transparency = Kit.seq({
        { 0, 0.2 },
        { 1, 1 }
    })
    Trail.LightEmission = 0.6
    Trail.FaceCamera = true
    Trail.Enabled = false
    Trail.Parent = Part

    local t5 = {
        Part = Part,
        Cap = clone,
        Attachment = Attachment,
        Beam = Beam,
        Trail = Trail,
        Position = Part.Position
    }

    function t5.Place(p47) -- line: 327
        -- upvalues: Part (copy), clone (copy), t5 (copy)
        t5.Position = p47
        Part.CFrame = CFrame.new(p47)
        clone.CFrame = CFrame.new(p47 + Vector3.new(0, 0.18, 0))
    end

    function t5.Show(p48) -- line: 332
        -- upvalues: Part (copy), clone (copy)
        Part.Transparency = p48 and 0 or 1
        clone.Transparency = p48 and 0 or 1
    end

    function t5.Line(p49, p50) -- line: 336
        -- upvalues: Beam (copy)
        Beam.Enabled = p49
        Beam.CurveSize0 = -(p50 or 0)
        Beam.CurveSize1 = 0
    end

    t5.Show(false)
    p46.BobberRig = t5

    return t5
end

return t1
