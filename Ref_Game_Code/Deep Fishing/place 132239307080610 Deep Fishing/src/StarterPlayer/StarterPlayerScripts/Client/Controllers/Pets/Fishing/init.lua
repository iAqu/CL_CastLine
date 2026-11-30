-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local RigidModel = require(ReplicatedStorage.Shared.Modules.RigidModel)
local Splash = require(script.Splash)
local Styles = require(script.Styles)
local t1 = {
    Folder = false,
    Flyers = {}
}
local v1 = RaycastParams.new()

v1.FilterType = Enum.RaycastFilterType.Exclude
v1.IgnoreWater = true
v1.RespectCanCollide = true

local n1 = -1

local function flatYaw(p1) -- line: 68
    return if not (p1.X * p1.X + p1.Z * p1.Z < 1E-06) then math.atan2(-p1.X, -p1.Z) else nil
end

local function lerpAngle(p2, p3, p4) -- line: 75
    return p2 + ((p3 - p2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * p4
end

local function flat(p5) -- line: 80
    return (Vector3.new(p5.X, 0, p5.Z))
end

local function bump(p6) -- line: 84
    if p6 <= 0 or p6 >= 1 then
        return 0
    end

    return (math.sin(3.141592653589793 * p6))
end

local t2 = {
    Linear = function(p7) -- Linear | line: 92
        return p7
    end,
    InOut = function(p8) -- InOut | line: 95
        return p8 * p8 * (3 - p8 * 2)
    end,
    In = function(p9) -- In | line: 98
        return p9 * p9
    end,
    Out = function(p10) -- Out | line: 101
        return 1 - (1 - p10) * (1 - p10)
    end,
    Brake = function(p11) -- Brake | line: 105
        return 1 - (1 - p11) ^ 3
    end
}

local function bezier(p12, p13, p14, p15, p16) -- line: 110
    local v5 = 1 - p16

    return p12 * (v5 * v5 * v5) + p13 * (v5 * 3 * v5 * p16) + p14 * (v5 * 3 * p16 * p16) + p15 * (p16 * p16 * p16)
end

local function bezierSlope(p17, p18, p19, p20, p21) -- line: 115
    local v6 = 1 - p21

    return (p18 - p17) * (v6 * 3 * v6) + (p19 - p18) * (v6 * 6 * p21) + (p20 - p19) * (p21 * 3 * p21)
end

local t3 = {}

t3.__index = t3

function t3.new(p22, p23, p24, p25) -- line: 125
    -- upvalues: Players (copy), Sea (copy), t3 (copy)
    local Pivot = p23:GetPivot()
    local v7 = setmetatable({
        Fishing = p22,
        Model = p23,
        State = p24,
        Player = p24.Player,
        Own = p24.Player == Players.LocalPlayer,
        Data = p25,
        Duration = p25.Duration or 15,
        Rng = Random.new(p25.Seed or 1),
        Size = p24.Size,
        K = p24.Size / 3.75,
        WaterY = Sea.SurfaceY(),
        Axis = Sea.CAST_AXIS,
        Right = Sea.CAST_RIGHT,
        Feet = Pivot.Position - Vector3.new(0, p24.Lift, 0),
        FallSpeed = 0,
        Velocity = Vector3.new(0, 0, 0),
        Yaw = p24.Yaw or 0,
        YawGoal = nil,
        TurnRate = p22.Config.PetConfig.Follow.TurnSpeed,
        Pitch = 0,
        PitchGoal = 0,
        PitchHard = false,
        Roll = 0,
        RollGoal = 0,
        RollHard = false,
        Rise = 0,
        OnWater = false,
        WantWalk = nil,
        AnimRate = 1,
        Beats = {},
        Starts = {},
        Ends = {},
        Index = 0,
        Bends = {},
        BendNow = {},
        Rig = nil,
        Handles = {},
        Fish = nil,
        FishRoot = nil,
        FishCenter = CFrame.identity,
        FishParts = {},
        FishHidden = false,
        Carry = false,
        CarriedFor = 0,
        Free = nil,
        Clock = 0,
        Near = true,
        PlanAt = nil,
        LastHome = nil,
        Done = false
    }, t3)

    v7.PlanAt = v7.Feet

    return v7
end

function t3.Root(p26) -- line: 183
    local Character = p26.Player.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    return if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then HumanoidRootPart else nil
end

function t3.Probe(p27, p28, p29, p30) -- line: 191
    -- upvalues: v1 (copy)
    local v9 = workspace:Raycast(Vector3.new(p28, p30 + 2.5, p29), Vector3.new(0, -52.5, 0), v1)

    if not (v9 and v9.Position.Y > p27.WaterY - 0.3) then
        return p27.WaterY, true
    end

    return v9.Position.Y, false
end

function t3.Surface(p31, p32) -- line: 201
    return p31:Probe(p32.X, p32.Z, (math.max(p31.Feet.Y, p31.WaterY + 0.5)))
end

function t3.Home(p33) -- line: 207
    local v11 = p33:Root()

    if not v11 then
        return p33.LastHome or p33.Feet
    end

    local Follow = p33.Fishing.Config.PetConfig.Follow
    local State = p33.State
    local LookVector = v11.CFrame.LookVector
    local v15 = (if not (LookVector.X * LookVector.X + LookVector.Z * LookVector.Z < 1E-06) then math.atan2(-LookVector.X, -LookVector.Z) else nil) or 0
    local v16 = Follow.SizeShareByPet[p33.Model.Name] or Follow.SizeShare
    local v19 = Vector3.new((Follow.SideGap + State.HalfWidth * v16) * (State.Side or 1), 0, Follow.BackGap + State.HalfLength * v16)
    local v20 = v11.Position + CFrame.Angles(0, v15, 0):VectorToWorldSpace(v19)
    local v21 = v11.Parent and v11.Parent:FindFirstChildOfClass("Humanoid")
    local v22 = v11.Position.Y - v11.Size.Y / 2 - (if v21 then v21.HipHeight else 2)
    local v23 = p33:Probe(v20.X, v20.Z, v22)

    p33.LastHome = Vector3.new(v20.X, v23, v20.Z)

    return p33.LastHome
end

function t3.Chest(p34) -- line: 230
    local Character = p34.Player.Character

    Character = Character and (Character:FindFirstChild("UpperTorso") or Character:FindFirstChild("Torso"))

    if Character and Character:IsA("BasePart") then
        return Character.Position
    end

    local v24 = p34:Root()

    return v24 and v24.Position
end

function t3.Survey(p35) -- line: 242
    local v25 = p35:Root()
    local From = p35.Data.From
    local v26, v27

    if From then
        v26 = From
        v27 = true
    elseif v25 then
        local Position = v25.Position

        if Position then
            v26 = Position
            v27 = true
        else
            v27 = false
        end
    else
        v27 = false
    end

    if not v27 then
        v26 = p35.Feet
    end

    local v28 = v26.Y - 2.5
    local v29 = Vector3.new(v26.X, v28, v26.Z)
    local v30

    for i = 0, 140, 1.5 do
        local v31 = v26 + p35.Axis * i
        local v32

        v28, v32 = p35:Probe(v31.X, v31.Z, v28)

        if v32 then
            v30 = Vector3.new(v31.X, p35.WaterY, v31.Z)
            break
        end

        v29 = Vector3.new(v31.X, v28, v31.Z)
        v30 = nil
    end

    p35.Shore = v29
    p35.Edge = v30 or Vector3.new(v29.X, p35.WaterY, v29.Z) + p35.Axis * 6
end

function t3.Offshore(p36, p37, p38) -- line: 264
    local v33 = p36.Rng:NextNumber(-1, 1) * p38
    local v34 = p36.Edge + p36.Axis * p37 + p36.Right * v33

    for _ = 1, 8 do
        local _, v35 = p36:Probe(v34.X, v34.Z, p36.WaterY + 2)

        if v35 then
            break
        end

        v34 += p36.Axis * 4
    end

    return (Vector3.new(v34.X, p36.WaterY, v34.Z))
end

function t3.Forward(p39) -- line: 277
    return (Vector3.new(-math.sin(p39.Yaw), 0, -math.cos(p39.Yaw)))
end

function t3.Face(p40, p41) -- line: 281
    local v38 = p41 - p40.Feet
    local v39 = if not (v38.X * v38.X + v38.Z * v38.Z < 1E-06) then math.atan2(-v38.X, -v38.Z) else nil

    if v39 then
        p40.YawGoal = v39
    end
end

function t3.Place(p42, p43, p44, p45) -- line: 290
    if p45 then
        p42.Feet = p43
        p42.FallSpeed = 0
    else
        local Y = p42.Feet.Y
        local v42

        if Y <= p43.Y then
            v42 = Y + (p43.Y - Y) * (1 - math.exp(-p44 / 0.08))
            p42.FallSpeed = 0
        else
            p42.FallSpeed += p44 * 90
            v42 = math.max(Y - p42.FallSpeed * p44, p43.Y)

            if v42 <= p43.Y then
                p42.FallSpeed = 0
            end
        end

        p42.Feet = Vector3.new(p43.X, v42, p43.Z)
    end
end

function t3.Gait(p46, p47, p48) -- line: 311
    local Follow = p46.Fishing.Config.PetConfig.Follow

    if p47 < 0.8 then
        p46.WantWalk = false
        p46.AnimRate = p48 or 1
    else
        p46.WantWalk = true
        p46.AnimRate = math.clamp(p47 / (Follow.StrideSpeed * math.sqrt(p46.Size / 3)), 0.5, 2.6) * (p48 or 1)
    end
end

function t3.Bend(p49, p50, p51, p52) -- line: 324
    if not p50 then
        return
    end

    local v48 = p49.Bends[p50]

    if not v48 then
        v48 = {}
        p49.Bends[p50] = v48
    end

    v48[p51] = (v48[p51] or 0) + p52
end

function t3.BuildRig(p53) -- line: 337
    local Model = p53.Model
    local PrimaryPart = Model.PrimaryPart
    local Mouth = PrimaryPart and PrimaryPart:FindFirstChild("Mouth")
    local t5 = {}

    for _, descendant in ipairs(Model:GetDescendants()) do
        if descendant:IsA("Bone") then
            t5[descendant.Name] = descendant
        end
    end

    local v49

    if Mouth and Mouth:IsA("Attachment") then
        local n2 = 1e999
        local v50

        for _, v51 in pairs(t5) do
            local Magnitude = (v51.WorldPosition - Mouth.WorldPosition).Magnitude

            if Magnitude < n2 then
                n2 = Magnitude
                v50 = v51
            end

            v49 = v50
        end
    end

    local t6 = {
        Bones = t5
    }

    t6.Mouth = if not (Mouth and Mouth:IsA("Attachment")) then nil else Mouth
    t6.Head = v49

    local Parent, v52

    if v49 and v49.Parent and v49.Parent:IsA("Bone") then
        local Parent2 = v49.Parent

        if Parent2 then
            Parent = Parent2
            v52 = true
        else
            v52 = false
        end
    else
        v52 = false
    end

    t6.Neck = if not v52 then nil else Parent
    t6.Rest = {}
    t6.Axes = {}
    p53.Rig = t6
end

function t3.BoneFor(p54, p55) -- line: 367
    local Rig = p54.Rig

    if p55 == "Head" then
        return Rig.Head
    end

    if p55 ~= "Neck" then
        return Rig.Bones[p55]
    end

    return Rig.Neck or Rig.Head
end

local t7 = {
    Pitch = function(p56) -- Pitch | line: 378
        return p56.RightVector
    end,
    Roll = function(p57) -- Roll | line: 381
        return p57.LookVector
    end,
    Yaw = function(p58) -- Yaw | line: 384
        return p58.UpVector
    end
}

function t3.ApplyBends(p59, p60) -- line: 391
    -- upvalues: t7 (copy)
    local Rig = p59.Rig
    local v54 = 1 - math.exp(p60 * -10)
    local t8 = {}

    for v55, _ in pairs(p59.Bends) do
        t8[v55] = true
    end

    for v56 in pairs(p59.BendNow) do
        t8[v56] = true
    end

    for v57 in pairs(t8) do
        local v58 = p59:BoneFor(v57)

        if v58 then
            local v59 = p59.BendNow[v57] or {}

            p59.BendNow[v57] = v59

            local v60 = p59.Bends[v57] or {}
            local v61 = CFrame.identity
            local v62 = false

            for v63, v64 in pairs(t7) do
                local v65 = v59[v63] or 0
                local v66 = v65 + ((v60[v63] or 0) - v65) * v54

                v59[v63] = v66

                if math.abs(v66) > 1E-04 then
                    local v67 = v57 .. "|" .. v63
                    local v68 = Rig.Axes[v67]

                    if not v68 then
                        local Parent = v58.Parent

                        v68 = (if not Parent then CFrame.identity
                            elseif Parent:IsA("Bone") then Parent.WorldCFrame
                            elseif Parent:IsA("BasePart") then Parent.CFrame
                            else CFrame.identity):VectorToObjectSpace(v64((p59.Model:GetPivot())))
                        Rig.Axes[v67] = v68
                    end

                    v61 = CFrame.fromAxisAngle(v68, v66) * v61
                    v62 = true
                end
            end

            local v69 = Rig.Rest[v58]

            if not v69 then
                v69 = v58.CFrame.Rotation
                Rig.Rest[v58] = v69
            end

            local v70 = CFrame.new(v58.CFrame.Position)

            if not v62 then
                v61 = CFrame.identity
            end

            v58.CFrame = v70 * v61 * v69

            if not v62 and not p59.Bends[v57] then
                p59.BendNow[v57] = nil
            end
        end
    end
end

function t3.MeasureAxes(p61, p62) -- line: 445
    -- upvalues: t7 (copy)
    local Rig = p61.Rig
    local Pivot = p61.Model:GetPivot()

    for _, v71 in ipairs(p62) do
        local v72 = p61:BoneFor(v71)

        if v72 then
            local Parent = v72.Parent
            local identity = if not Parent then CFrame.identity
                elseif Parent:IsA("Bone") then Parent.WorldCFrame
                elseif Parent:IsA("BasePart") then Parent.CFrame
                else CFrame.identity

            for v73, v74 in pairs(t7) do
                Rig.Axes[v71 .. "|" .. v73] = identity:VectorToObjectSpace(v74(Pivot))
            end

            Rig.Rest[v72] = Rig.Rest[v72] or v72.CFrame.Rotation
        end
    end
end

function t3.ResetBones(p63) -- line: 464
    local Rig = p63.Rig

    if Rig then
        for v75, v76 in pairs(Rig.Rest) do
            if v75.Parent then
                v75.CFrame = CFrame.new(v75.CFrame.Position) * v76
            end
        end
    end
end

function t3.MouthFrame(p64) -- line: 477
    local Rig = p64.Rig
    local v77 = Rig and Rig.Mouth

    if v77 and v77.Parent then
        local Head = Rig.Head

        if not Head then
            return v77.WorldCFrame
        end

        local v78 = Head.WorldCFrame:ToObjectSpace(v77.WorldCFrame)

        return Head.TransformedWorldCFrame * v78
    end

    return p64.Model:GetPivot() * CFrame.new(0, 0.15 * p64.Size, -0.45 * p64.Size)
end

function t3.BuildFish(p65) -- line: 491
    -- upvalues: RigidModel (copy)
    if p65.Fish then
        return p65.Fish
    end

    local Fish = p65.Data.Fish
    local v79 = type(Fish) == "table"
    local v80 = if v79 then type(Fish.Name) == "string" else nil

    if v79 and v80 then
        local Fish2 = p65.Fishing.Content.Item.Fish

        local function v81() -- line: 500
            -- upvalues: Fish (copy), Fish2 (copy)
            return Fish2:GetInstance({
                Name = Fish.Name,
                Data = {
                    Mutation = Fish.Mutation
                }
            })
        end

        local ok, result = pcall(v81)

        if ok and result and result.PrimaryPart then
            result.Parent = p65.Fishing.Folder
            p65.Fish = result

            local _, BoundingBox = result:GetBoundingBox()
            local v82 = math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z)
            local v84 = math.clamp(p65.Size * 0.52, 1.6, 4.8)

            if v82 > 0 then
                result:ScaleTo(result:GetScale() * v84 / v82)
            end

            local t9 = {}

            for _, descendant in ipairs(result:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CanCollide = false
                    descendant.CanQuery = false
                    descendant.CanTouch = false
                    descendant.CastShadow = false
                    descendant.Massless = true
                    table.insert(t9, descendant)
                end
            end

            RigidModel.Weld(result)

            local BoundingBox2 = result:GetBoundingBox()

            p65.FishCenter = result.PrimaryPart.CFrame:ToObjectSpace(BoundingBox2)

            if (p65.Fishing.Config.RarityConfig.GetOrder(Fish.Rarity or "Common") or 1) >= 5 then
                local v85 = p65.Fishing:ColorFor(Fish)
                local ParticleEmitter = Instance.new("ParticleEmitter")

                ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
                ParticleEmitter.Color = ColorSequence.new(Color3.new(1, 1, 1), v85)
                ParticleEmitter.LightEmission = 1
                ParticleEmitter.LightInfluence = 0
                ParticleEmitter.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.3, v84 * 0.45 / 2),
                    NumberSequenceKeypoint.new(1, 0)
                })
                ParticleEmitter.Lifetime = NumberRange.new(0.5, 0.8)
                ParticleEmitter.Rate = 5
                ParticleEmitter.Speed = NumberRange.new(0.3, 1)
                ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
                ParticleEmitter.Rotation = NumberRange.new(0, 360)
                ParticleEmitter.Parent = result.PrimaryPart
            end

            p65.FishRoot = result.PrimaryPart
            p65.FishParts = t9
            p65.FishHidden = false

            return result
        end

        warn(string.format("pet_fishing_no_fish_model: %s %s", tostring(Fish.Name), (tostring(result))))

        if ok and result then
            result:Destroy()
        end
    end

    return nil
end

function t3.Catch(p66) -- line: 559
    if not p66:BuildFish() then
        return
    end

    p66.Carry = true
    p66.Free = nil
    p66.CarriedFor = 0
end

function t3.FreeFish(p67, p68) -- line: 568
    if p67:BuildFish() then
        p67.Carry = false
        p67.Free = p68
    end
end

function t3.PlaceFish(p69, p70) -- line: 575
    local FishRoot = p69.FishRoot

    if not (p69.Fish and FishRoot and FishRoot.Parent) then
        return
    end

    local v86 = p69.State.Hidden == true

    if v86 ~= p69.FishHidden then
        p69.FishHidden = v86

        for _, v87 in ipairs(p69.FishParts) do
            v87.LocalTransparencyModifier = v86 and 1 or 0
        end
    end

    local v88

    if p69.Carry then
        p69.CarriedFor += p70

        local v90 = math.exp(-0.8 * p69.CarriedFor) * 0.7 + 0.3
        local v91 = p69.Clock * 13
        local v95 = v90 * 0.5235987755982988 * (math.sin(v91) + math.sin(v91 * 2.7 + 1.3) * 0.35)

        v88 = p69:MouthFrame() * CFrame.Angles(0, 1.5707963267948966, 0) * CFrame.Angles(0, v95, v95 * 0.3 + -0.24434609527920614)
    else
        if not p69.Free then
            return
        end

        v88 = p69.Free
    end

    FishRoot.CFrame = v88 * p69.FishCenter:Inverse()
end

function t3.Deliver(p71) -- line: 606
    local Fish = p71.Fish

    if not (Fish and p71.FishRoot) then
        return
    end

    local v96 = p71.FishRoot.CFrame * p71.FishCenter

    table.insert(p71.Fishing.Flyers, {
        Model = Fish,
        Root = p71.FishRoot,
        Center = p71.FishCenter,
        Parts = p71.FishParts,
        From = v96,
        Player = p71.Player,
        Own = p71.Own,
        Fish = p71.Data.Fish,
        Began = os.clock(),
        Spin = Vector3.new(p71.Rng:NextNumber(-1, 1), p71.Rng:NextNumber(-1, 1), p71.Rng:NextNumber(-1, 1)) * 6
    })
    p71.Fish = nil
    p71.FishRoot = nil
    p71.Carry = false
    p71.Free = nil
end

function t3.Sound(p72, p73, p74, p75, p76) -- line: 630
    -- upvalues: Splash (copy)
    local Sound, v99

    if p72.Near and not p72.State.Hidden then
        Sound = Splash.Sound
        v99 = p76 or p72.Feet
        Sound(p73, v99, (p74 or 1) * (p72.Own and 1 or 0.6), p75)
    end
end

function t3.FX(p77, p78, ...) -- line: 638
    -- upvalues: Splash (copy)
    if p77.Near and not p77.State.Hidden then
        local v101 = Splash[p78]
        local v100 = v101 and v101(...)

        return v100
    end

    return nil
end

function t3.Keep(p79, p80, ...) -- line: 647
    -- upvalues: Splash (copy)
    if not p79.Near then
        return nil
    end

    local v102 = Splash[p80]
    local v103 = v102 and v102(...)

    if v103 then
        table.insert(p79.Handles, v103)
    end

    return v103
end

function t3.Drop(p81, p82) -- line: 659
    if not p82 then
        return
    end

    local v104 = table.find(p81.Handles, p82)

    if v104 then
        table.remove(p81.Handles, v104)
    end

    p82.Stop()
end

function t3.Fit(p83, p84) -- line: 672
    local n3 = 0
    local n4 = 0

    for _, v105 in ipairs(p83.Beats) do
        n3 += v105.Time
        n4 += v105.Stretch or 0
    end

    if n3 < p84 and n4 > 0 then
        local v106 = p84 - n3

        for _, v107 in ipairs(p83.Beats) do
            if v107.Stretch then
                v107.Time += v106 * v107.Stretch / n4
            end
        end

        n3 = p84
    end

    local v108 = if n3 > 0 then p84 / n3 else 1
    local n5 = 0

    for v109, v110 in ipairs(p83.Beats) do
        v110.Time *= v108
        p83.Starts[v109] = n5
        n5 += v110.Time
        p83.Ends[v109] = n5
    end
end

function t3.Advance(p85, p86, p87) -- line: 697
    p85.Clock = p86

    local Beats = p85.Beats

    while p85.Index < #Beats and (p85.Index == 0 or p85.Ends[p85.Index] <= p86) do
        local v111 = Beats[p85.Index]

        if v111 and v111.Exit then
            v111.Exit(p85, p85.Ends[p85.Index] + 0.25 <= p86)
        end

        p85.Index += 1

        local v112 = Beats[p85.Index]
        local v113 = p85.Ends[p85.Index] <= p86

        if v112.Enter then
            v112.Enter(p85, v113)
        end
    end

    local v114 = Beats[p85.Index]

    if not v114 then
        return
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera ~= nil then
        p85.Near = (CurrentCamera.CFrame.Position - p85.Feet).Magnitude < 260
    else
        p85.Near = true
    end

    local Feet = p85.Feet

    p85.Rise = 0
    p85.PitchGoal = 0
    p85.RollGoal = 0
    p85.PitchHard = false
    p85.RollHard = false
    p85.WantWalk = nil
    table.clear(p85.Bends)

    local v115 = math.max(v114.Time, 0.001)
    local v117 = math.clamp((p86 - p85.Starts[p85.Index]) / v115, 0, 1)

    v114.Update(p85, v117, p87, p86 - p85.Starts[p85.Index])

    if p87 > 0 then
        p85.Velocity = (p85.Feet - Feet) / p87
    end

    if p85.YawGoal then
        local Yaw, YawGoal = p85.Yaw, p85.YawGoal
        local v119 = 1 - math.exp(-p85.TurnRate * p87)

        p85.Yaw = Yaw + ((YawGoal - Yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v119
    end

    if p85.PitchHard then
        p85.Pitch = p85.PitchGoal
    else
        p85.Pitch = p85.Pitch + (p85.PitchGoal - p85.Pitch) * (1 - math.exp(p87 * -9))
    end

    if p85.RollHard then
        p85.Roll = p85.RollGoal
    else
        p85.Roll = p85.Roll + (p85.RollGoal - p85.Roll) * (1 - math.exp(p87 * -9))
    end

    local State = p85.State
    local v124 = p85.WantWalk == true

    if v124 ~= State.Walking then
        p85.Fishing:SetWalking(State, v124)
    end

    local v125 = if v124 then State.Walk else State.Idle

    if v125 then
        v125:AdjustSpeed(p85.AnimRate)
    end

    p85.Model:PivotTo(CFrame.new(p85.Feet + Vector3.new(0, State.Lift + p85.Rise, 0)) * CFrame.Angles(0, p85.Yaw, 0) * CFrame.Angles(p85.Pitch, 0, p85.Roll))
    p85:ApplyBends(p87)
    p85:PlaceFish(p87)
end

function t3.Cleanup(p88) -- line: 766
    for _, v127 in ipairs(p88.Handles) do
        v127.Stop()
    end

    table.clear(p88.Handles)

    if p88.Fish then
        p88.Fish:Destroy()
        p88.Fish = nil
    end

    p88:ResetBones()

    local State = p88.State

    if State.Idle then
        State.Idle:AdjustSpeed(1)
    end

    if State.Walk then
        State.Walk:AdjustSpeed(1)
    end
end

local t11 = {}

local function resolve(p89, p90) -- line: 792
    if typeof(p89) == "function" then
        return p89(p90)
    end

    return p89
end

function t11.Go(p91, p92) -- line: 804
    -- upvalues: t2 (copy)
    local PlanAt = p91.PlanAt
    local To = p92.To

    if typeof(To) == "function" then
        To = To(p91)
    end

    local v128 = To - PlanAt
    local v132 = math.clamp(Vector3.new(v128.X, 0, v128.Z).Magnitude / p92.Speed, p92.MinTime or 0.3, p92.MaxTime or 1e999)

    p91.PlanAt = To

    local t12 = {
        Name = p92.Name or "Go",
        Time = v132,
        Stretch = p92.Stretch
    }
    local v133 = t2[p92.Ease or "InOut"]
    local t13 = {}

    t13[1] = PlanAt

    local n6 = 0
    local Yaw

    function t12.Enter(p93, p94) -- line: 813
        -- upvalues: p92 (copy), t13 (copy), n6 (ref), Yaw (ref)
        t13[1] = p93.Feet
        n6 = 0
        Yaw = p93.Yaw

        if p92.Enter then
            p92.Enter(p93, p94)
        end
    end

    function t12.Update(p95, p96, p97) -- line: 821
        -- upvalues: p92 (copy), v133 (copy), t13 (copy), n6 (ref), Yaw (ref)
        local To = p92.To

        if typeof(To) == "function" then
            To = To(p95)
        end

        local v134 = To - t13[1]
        local v135 = Vector3.new(v134.X, 0, v134.Z)
        local v136 = t13[1]:Lerp(To, v133(p96))

        if p92.Curve and v135.Magnitude > 0.5 then
            v136 += v135.Unit:Cross((Vector3.new(0, 1, 0))) * (p92.Curve * (if p96 <= 0 or p96 >= 1 then 0 else math.sin(3.141592653589793 * p96)))
        end

        local v140, v141 = p95:Surface(v136)

        p95.OnWater = v141

        local v142

        if p92.Hover then
            v142 = true
            v140 += p92.Hover
        else
            v142 = false

            if v141 and p92.Wade then
                v140 -= p92.Wade * p95.Size
            end
        end

        local Feet = p95.Feet

        p95:Place(Vector3.new(v136.X, v140, v136.Z), p97, v142)

        local v143 = p95.Feet - Feet
        local Magnitude = Vector3.new(v143.X, 0, v143.Z).Magnitude
        local v144 = if p97 > 0 then Magnitude / p97 else 0

        n6 += Magnitude

        local v145 = (p92.Stride or 2) * p95.K

        if p92.OnStride and math.floor(n6 / v145) > math.floor((n6 - Magnitude) / v145) then
            p92.OnStride(p95, p95.Feet, v141)
        end

        local v149 = p95.Feet - Feet
        local v150 = if not (v149.X * v149.X + v149.Z * v149.Z < 1E-06) then math.atan2(-v149.X, -v149.Z) else nil

        if v150 and Magnitude > 0.001 then
            p95.YawGoal = v150
        end

        if p92.Bank and Yaw and p97 > 0 then
            p95.RollGoal = math.clamp(((p95.Yaw - Yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) / p97 * p92.Bank, -0.5, 0.5)
        end

        Yaw = p95.Yaw

        if p92.Bob then
            p95.Rise = p95.Rise + p92.Bob * p95.Size * math.abs((math.sin(n6 / v145 * 3.141592653589793)))
        end

        if p92.Low then
            p95.Rise -= p92.Low * p95.Size
        end

        p95.PitchGoal = p92.Pitch or 0
        p95:Gait(v144, p92.RateScale)

        if p92.Each then
            p92.Each(p95, p96, p97)
        end
    end

    return t12
end

function t11.Leap(p98, p99) -- line: 873
    local To = p99.To

    if typeof(To) == "function" then
        To = To(p98)
    end

    p98.PlanAt = To

    local t14 = {
        Name = p99.Name or "Leap",
        Time = p99.Time or 0.7,
        Stretch = p99.Stretch
    }
    local v157 = To
    local To2 = To
    local n7 = 0

    function t14.Enter(p100, p101) -- line: 878
        -- upvalues: p99 (copy), v157 (ref), To2 (ref), n7 (ref)
        v157 = p100.Feet

        local To = p99.To

        if typeof(To) == "function" then
            To = To(p100)
        end

        To2 = To

        local v158 = To2 - v157

        n7 = (if not (v158.X * v158.X + v158.Z * v158.Z < 1E-06) then math.atan2(-v158.X, -v158.Z) else nil) or p100.Yaw

        if not p101 and p99.OnTakeoff then
            p99.OnTakeoff(p100)
        end
    end

    function t14.Update(p102, p103, p104) -- line: 886
        -- upvalues: p99 (copy), t14 (copy), v157 (ref), To2 (ref), n7 (ref)
        local v162 = p99.Height or 2
        local v163 = math.max(v157.Y, To2.Y) + v162
        local Y3 = v157.Y
        local v164 = 4 * v163 - v157.Y * 3 - To2.Y
        local v165 = v157.Y * 2 + To2.Y * 2 - 4 * v163
        local v166 = Y3 + v164 * p103 + v165 * p103 * p103
        local v167 = v157:Lerp(To2, p103)

        p102:Place(Vector3.new(v167.X, v166, v167.Z), p104, true)

        local v169 = (v164 + 2 * v165 * p103) / math.max(t14.Time, 0.001)
        local v170 = To2 - v157
        local v171 = Vector3.new(v170.X, 0, v170.Z).Magnitude / math.max(t14.Time, 0.001)

        if p99.NoseDive then
            p102.PitchGoal = math.clamp(math.atan2(v169, (math.max(v171, 1))) * (p99.PitchGain or 0.85), -1.2, 0.9)
            p102.PitchHard = true
        end

        local v174 = n7

        p102.YawGoal = v174 + (p99.Spin or 0) * (p103 * p103 * (3 - p103 * 2))

        if p99.Spin then
            p102.Yaw = p102.YawGoal
        end

        p102:Gait(0)
        p102.AnimRate = p99.AnimRate or 0.6

        if p99.Each then
            p99.Each(p102, p103, p104)
        end
    end

    function t14.Exit(p105, p106) -- line: 912
        -- upvalues: p99 (copy)
        if not p106 and p99.OnLand then
            p99.OnLand(p105)
        end
    end

    return t14
end

function t11.Fly(p107, p108) -- line: 923
    -- upvalues: t2 (copy)
    local PlanAt = p107.PlanAt
    local v175, v176, v177 = p108.Points(p107, PlanAt)
    local v178 = v175
    local v179 = v176
    local v180 = v177

    p107.PlanAt = v177

    local v181 = (v175 - PlanAt).Magnitude + (v176 - v175).Magnitude + (v177 - v176).Magnitude
    local Time = p108.Time

    if not Time then
        Time = math.clamp(v181 / (p108.Speed or 20), p108.MinTime or 0.5, p108.MaxTime or 1e999)
    end

    local t15 = {
        Name = p108.Name or "Fly",
        Time = Time,
        Stretch = p108.Stretch
    }
    local v185 = t2[p108.Ease or "InOut"]
    local v186 = PlanAt
    local Yaw

    function t15.Enter(p109, p110) -- line: 932
        -- upvalues: p108 (copy), v178 (ref), v179 (ref), v180 (ref), v186 (ref), Yaw (ref)
        v186 = p109.Feet
        v178, v179, v180 = p108.Points(p109, v186)
        Yaw = p109.Yaw

        if p108.Enter then
            p108.Enter(p109, p110)
        end
    end

    function t15.Update(p111, p112, p113) -- line: 940
        -- upvalues: p108 (copy), v178 (ref), v179 (ref), v180 (ref), v185 (copy), v186 (ref), Yaw (ref)
        if p108.Dynamic then
            v178, v179, v180 = p108.Points(p111, v186)
        end

        local v187 = v185(p112)
        local v188 = v186
        local v189 = v178
        local v190 = v179
        local v191 = v180
        local v192 = 1 - v187
        local v193 = v188 * (v192 * v192 * v192) + v189 * (v192 * 3 * v192 * v187) + v190 * (v192 * 3 * v187 * v187) + v191 * (v187 * v187 * v187)

        p111:Place(v193, p113, true)

        local v194 = v186
        local v195 = v178
        local v196 = v179
        local v197 = v180
        local v198 = math.clamp(v187, 0.02, 0.98)
        local v199 = 1 - v198
        local v200 = (v195 - v194) * (v199 * 3 * v199) + (v196 - v195) * (v199 * 6 * v198) + (v197 - v196) * (v198 * 3 * v198)
        local v201 = if not (v200.X * v200.X + v200.Z * v200.Z < 1E-06) then math.atan2(-v200.X, -v200.Z) else nil

        if v201 then
            p111.YawGoal = v201
        end

        local Magnitude = Vector3.new(v200.X, 0, v200.Z).Magnitude

        p111.PitchGoal = math.clamp(math.atan2(v200.Y, (math.max(Magnitude, 0.001))) * (p108.Pitch or 0.6), -1, 0.8)

        if Yaw and p113 > 0 then
            p111.RollGoal = math.clamp(((p111.Yaw - Yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) / p113 * (p108.Bank or 0.35), -0.7, 0.7)
        end

        Yaw = p111.Yaw
        p111:Gait(0)
        p111.AnimRate = p108.AnimRate or 1

        if p108.Each then
            p108.Each(p111, p112, p113, v193)
        end
    end

    if p108.Exit then
        t15.Exit = p108.Exit
    end

    return t15
end

function t11.Hold(p114, p115) -- line: 972
    local t16 = {
        Name = p115.Name or "Hold",
        Time = p115.Time or 0.5,
        Stretch = p115.Stretch,
        Enter = p115.Enter
    }

    t16.Exit = p115.Exit

    function t16.Update(p116, p117, p118, p119) -- line: 976
        -- upvalues: p115 (copy)
        p116:Gait(0)

        if p115.Update then
            p115.Update(p116, p117, p118, p119)
        end
    end

    if p115.At then
        local At = p115.At

        p114.PlanAt = if typeof(At) == "function" then At(p114) else At
    end

    return t16
end

function t11.Deliver(_, p121) -- line: 990
    local v207 = p121

    p121 = p121 or {}
    v207 = p121

    local t17 = {
        Name = "Deliver",
        Time = p121.Time or 0.9
    }
    local v209 = false

    function t17.Enter(_, _) -- line: 994
        -- upvalues: v209 (ref)
        v209 = false
    end

    function t17.Update(p124, p125, p126) -- line: 997
        -- upvalues: v207 (ref), v209 (ref)
        local v210 = p124:Home()
        local v212 = p124.Feet:Lerp(v210, 1 - math.exp(-8 * p126))
        local v213 = p124:Surface(v212)

        p124:Place(Vector3.new(v212.X, v213, v212.Z), p126)

        local v214 = p124:Root()

        if v214 then
            p124:Face(v214.Position)
        end

        local Rise = p124.Rise
        local v215 = (v207.Hop or 0.12) * p124.Size
        local v217 = math.clamp((p125 - 0.05) / 0.35, 0, 1)

        p124.Rise = Rise + v215 * (if v217 <= 0 or v217 >= 1 then 0 else math.sin(3.141592653589793 * v217))

        local v220 = v207.Pitch or 0.12
        local v222 = math.clamp((p125 - 0.05) / 0.4, 0, 1)

        p124.PitchGoal = v220 * (if v222 <= 0 or v222 >= 1 then 0 else math.sin(3.141592653589793 * v222))

        local v226 = math.clamp((p125 - 0.1) / 0.4, 0, 1)

        p124:Bend("Neck", "Pitch", (if v226 <= 0 or v226 >= 1 then 0 else math.sin(3.141592653589793 * v226)) * 0.24434609527920614)

        if not v209 and p125 >= 0.32 then
            v209 = true
            p124:Deliver()
            p124:Sound("Bright", 0.6, 1.15)
        end

        if v207.Each then
            v207.Each(p124, p125, p126)
        end
    end

    return t17
end

function t1.Setup(p127) -- line: 1023
    -- upvalues: RunService (copy), Splash (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = "PetFishing"
    Folder.Parent = workspace
    p127.Folder = Folder
    Splash.Folder = Folder
    RunService.Heartbeat:Connect(function() -- line: 1029
        -- upvalues: p127 (copy)
        if #p127.Flyers > 0 then
            p127:StepFlyers()
        end
    end)
end

function t1.ColorFor(p128, p129) -- line: 1036
    local v229 = p129 and p129.Mutation and p128.Config.MutationConfig.Get(p129.Mutation)

    if v229 and v229.SurfaceColor then
        return v229.SurfaceColor
    end

    local ThrowCinematic = p128.Controllers.ThrowCinematic

    ThrowCinematic = ThrowCinematic and ThrowCinematic.Sub and ThrowCinematic.Sub.Effects

    if not ThrowCinematic then
        return Color3.new(1, 1, 1)
    end

    return ThrowCinematic:RarityVFXColor(p129 and p129.Rarity or "Common")
end

local function refreshFilter(_) -- line: 1049
    -- upvalues: Players (copy), v1 (copy), n1 (ref)
    local elapsed = os.clock()

    if elapsed == n1 then
        return
    end

    n1 = elapsed

    local t18 = {}

    for _, v230 in ipairs({ "PetFishing", "PlayerPets", "Water" }) do
        local v231 = workspace:FindFirstChild(v230)

        if v231 then
            table.insert(t18, v231)
        end
    end

    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character then
            table.insert(t18, player.Character)
        end
    end

    v1.FilterDescendantsInstances = t18
end

function t1.Sync(p131, p132) -- line: 1072
    -- upvalues: Exact (copy)
    if not (p132 and p132.Replica) then
        return
    end

    local Trip = p132.Replica.Data.Trip
    local Model = p132.Model
    local v232 = Model and p131.Active[Model]

    if type(Trip) == "table" and v232 and v232.TripId ~= Trip.Id then
        v232.TripId = Trip.Id

        local v233 = Exact() - (Trip.Start or 0)

        if not ((Trip.Duration or 0) - 0.5 <= v233) then
            p131:Begin(Model, v232, Trip, v233)
        end
    end
end

function t1.Begin(p133, p134, p135, p136, p137) -- line: 1090
    -- upvalues: Styles (copy), t3 (copy), t11 (copy), refreshFilter (copy)
    if p135.Trip then
        p133:HandBack(p134, p135)
    end

    local v234 = p133.Config.PetFishingConfig.StyleOf(p134.Name)
    local v235 = v234 and Styles[v234.Style]

    if not v235 then
        return
    end

    refreshFilter(p133)

    local v236 = t3.new(p133, p134, p135, p136)

    if p137 > 0.4 then
        v236.Feet = v236:Home()
    end

    v236.PlanAt = v236.Feet

    local function v237() -- line: 1107
        -- upvalues: v234 (copy), v235 (copy), v236 (copy), Styles (copy), t11 (copy)
        v236:BuildRig()
        v236:Survey()
        v236.Beats = v235(v236, t11)

        if Styles.Bones[v234.Style] then
            v236:MeasureAxes(Styles.Bones[v234.Style])
        end

        v236:Fit(v236.Duration)
    end

    local ok, result = pcall(v237)

    if ok then
        p135.Trip = v236
    else
        warn(string.format("pet_fishing_act_failed: %s %s", p134.Name, (tostring(result))))
        v236:Cleanup()
    end
end

function t1.Step(p138, p139, p140, p141) -- line: 1126
    -- upvalues: Exact (copy), refreshFilter (copy)
    local Trip = p140.Trip

    if Trip then
        local v238 = Exact() - (Trip.Data.Start or 0)

        if not (Trip.Duration <= v238) and p139.Parent then
            local v239 = Trip:Root()
            local From = Trip.Data.From

            if v239 and From then
                local v240 = v239.Position - From

                if Vector3.new(v240.X, 0, v240.Z).Magnitude > 160 then
                    p138:HandBack(p139, p140)

                    return false
                end
            end

            refreshFilter(p138)

            local Advance = Trip.Advance
            local ok, result = pcall(Advance, Trip, v238, p141)

            if ok then
                return true
            end

            warn(string.format("pet_fishing_step_failed: %s %s", p139.Name, (tostring(result))))
        end

        p138:HandBack(p139, p140)
    end

    return false
end

function t1.HandBack(p142, p143, p144) -- line: 1154
    local Trip = p144.Trip

    if not Trip then
        return
    end

    if Trip.Fish then
        Trip:Deliver()
    end

    p142:Stop(p144)

    if p143.Parent then
        local Pivot = p143:GetPivot()

        p143:PivotTo(CFrame.new(Pivot.Position) * CFrame.Angles(0, Trip.Yaw, 0))
        p144.Position = Pivot.Position

        local Velocity = Trip.Velocity

        p144.Velocity = Vector3.new(Velocity.X, 0, Velocity.Z)
        p144.Yaw = Trip.Yaw
        p144.GroundY = Trip.Feet.Y
    end
end

function t1.Stop(_, p146) -- line: 1173
    local Trip = p146.Trip

    p146.Trip = nil

    if Trip then
        Trip:Cleanup()
    end
end

function t1.StepFlyers(p147) -- line: 1183
    local elapsed = os.clock()

    for i = #p147.Flyers, 1, -1 do
        local v241 = p147.Flyers[i]
        local Root = v241.Root
        local Character = v241.Player.Character

        Character = Character and (Character:FindFirstChild("UpperTorso") or Character:FindFirstChild("HumanoidRootPart"))

        local v243 = math.clamp((elapsed - v241.Began) / 0.42, 0, 1)

        if Root and Root.Parent and Character then
            local CharacterPosition = Character.Position
            local v244 = v243 * v243
            local v249 = v241.From.Position:Lerp(CharacterPosition, v244) + Vector3.new(0, (if v243 <= 0 or v243 >= 1 then 0 else math.sin(3.141592653589793 * v243)) * 2, 0)
            local v250 = v241.Spin * v243

            Root.CFrame = CFrame.new(v249) * v241.From.Rotation * CFrame.Angles(v250.X, v250.Y, v250.Z) * v241.Center:Inverse()

            if v243 > 0.55 then
                local v251 = (v243 - 0.55) / 0.45

                for _, v252 in ipairs(v241.Parts) do
                    if v252.Parent then
                        v252.Transparency = math.max(v252.Transparency, v251)
                    end
                end
            end

            if v243 >= 1 then
                v241.Model:Destroy()
                table.remove(p147.Flyers, i)

                local ThrowCinematic = p147.Controllers.ThrowCinematic

                ThrowCinematic = ThrowCinematic and ThrowCinematic.Sub and ThrowCinematic.Sub.FishCollect

                if ThrowCinematic then
                    local ThrowCinematic2 = ThrowCinematic
                    local Character2 = Character

                    local function v253() -- line: 1217
                        -- upvalues: p147 (copy), v241 (copy), CharacterPosition (copy), ThrowCinematic2 (copy), Character2 (copy)
                        ThrowCinematic2:Burst(CharacterPosition, p147:ColorFor(v241.Fish), v241.Own and 1 or 0.6, false, Character2, not v241.Own)
                    end

                    pcall(v253)
                end
            end
        else
            if v241.Model.Parent then
                v241.Model:Destroy()
            end

            table.remove(p147.Flyers, i)
        end
    end
end

return t1
