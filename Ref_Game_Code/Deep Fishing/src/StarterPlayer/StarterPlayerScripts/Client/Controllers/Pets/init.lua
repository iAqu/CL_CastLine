-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local PetArea = require(ReplicatedStorage.Shared.Modules.Pond.PetArea)
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local Exact = require(ReplicatedStorage.Shared.Modules.Time).Exact
local v3 = math.atan2(-Sea.CAST_AXIS.X, -Sea.CAST_AXIS.Z)

local function followerKey(p1, p2) -- line: 20
    if (p2 or 1) > 1 then
        return (string.format("%s#%d", tostring(p1), p2))
    end

    return (tostring(p1))
end

local t1 = {
    SubModules = script:GetChildren()
}

t1.Active = {}
t1.Owners = {}
t1.Ponds = {}
t1.PondActive = {}
t1.AreaFor = false
t1.AreaParts = {}
t1.Folder = false
t1.HideOwn = false
t1.HideOthers = false
t1.Hatched = false
t1.FilterDirty = true

local v4 = RaycastParams.new()

v4.FilterType = Enum.RaycastFilterType.Exclude
v4.IgnoreWater = true
v4.RespectCanCollide = true

local function flatYaw(p3) -- line: 45
    return if not (p3.X * p3.X + p3.Z * p3.Z < 1E-04) then math.atan2(-p3.X, -p3.Z) else nil
end

local function lerpAngle(p4, p5, p6) -- line: 52
    return p4 + ((p5 - p4 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * p6
end

local function smoothDamp(p7, p8, p9, p10, p11) -- line: 59
    local v7 = 2 / p10
    local v8 = v7 * p11
    local v9 = 1 / (v8 + 1 + v8 * 0.48 * v8 + v8 * 0.235 * v8 * v8)
    local v10 = p7 - p8
    local v11 = (p9 + v10 * v7) * p11

    return p8 + (v10 + v11) * v9, (p9 - v11 * v7) * v9
end

local function easeOutBack(p12) -- line: 68
    local v12 = p12 - 1

    return v12 * 2.70158 * v12 * v12 + 1 + v12 * 1.70158 * v12
end

local function ownerHidden(p13) -- line: 74
    local Head = p13:FindFirstChild("Head")

    return Head ~= nil and Head:IsA("BasePart") and Head.LocalTransparencyModifier >= 0.99
end

local function prepare(p14) -- line: 79
    for _, descendant in ipairs(p14:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanTouch = false
            descendant.CanQuery = false
            descendant.Massless = true
        end
    end
end

function t1.SizeOf(p15, p16, p17) -- line: 91
    return p15.Config.PetConfig.SizeOf(p16, p17)
end

function t1.Resize(p18, p19, p20, p21, p22, p23) -- line: 95
    local v13 = p18.Content.Item.Pet.Items[p21]

    if not (v13 and p20 and p20.Size and p20.Size > 0) then
        return
    end

    local v14 = p18:SizeOf(v13, p22) / p20.Size

    if math.abs(v14 - 1) < 0.001 then
        return
    end

    p20.Size *= v14
    p20.Lift *= v14

    if p20.HalfWidth then
        p20.HalfWidth *= v14
        p20.HalfLength *= v14
    end

    if p20.WalkRate then
        local Follow = p18.Config.PetConfig.Follow

        p20.WalkRate = math.clamp(p18.Config.PetConfig.Pond.WalkSpeed / (Follow.StrideSpeed * math.sqrt(p20.Size / 3)), Follow.WalkRateMin, Follow.WalkRateMax)
    end

    if p20.BaseScale then
        p20.BaseScale *= v14

        if p20.Grow < 1 then
            return
        end
    end

    if not (not p20.Spring or v14 > 1 and p18.Config.PolishConfig.PE02.Enabled) then
        p20.Spring.Start = (-1e999)
        p18:StepSpring(p19, p20)
    end

    local v18 = p23 and p23.Gui
    local v19, v20

    if v18 then
        v19 = v18.StudsOffsetWorldSpace
        v20 = v18.Size
    else
        v20 = v18
        v19 = v18
    end

    local v21 = p23 and p23.Income
    local v22, v23

    if v21 then
        v22 = v21.StudsOffsetWorldSpace
        v23 = v21.Size
    else
        v23 = v21
        v22 = v21
    end

    if v14 > 1 and p18.Config.PolishConfig.PE02.Enabled then
        p18:StartSpring(p19, p20, v14, p23)

        return
    end

    p19:ScaleTo(p19:GetScale() * v14)

    if v18 and v19 and v20 then
        v18.StudsOffsetWorldSpace = v19 + Vector3.new(0, p23.Top * (v14 - 1), 0)
        v18.Size = v20

        if v21 and v22 and v23 then
            v21.StudsOffsetWorldSpace = v22 + Vector3.new(0, p23.Top * (v14 - 1), 0)
            v21.Size = v23
        end

        p23.Top *= v14
    end
end

function t1.StartSpring(p24, p25, p26, p27, p28) -- line: 150
    local Spring = p26.Spring
    local v26

    if Spring then
        v26 = Spring
    else
        local v27 = p28 and p28.Gui
        local v28 = p28 and p28.Income

        v26 = {
            Base = p25:GetScale(),
            To = p25:GetScale(),
            Gui = v27
        }
        v26.GuiOffset = v27 and v27.StudsOffsetWorldSpace
        v26.GuiSize = v27 and v27.Size
        v26.Income = v28
        v26.IncomeOffset = v28 and v28.StudsOffsetWorldSpace
        v26.IncomeSize = v28 and v28.Size
        v26.Top = p28 and p28.Top
        p26.Spring = v26
    end

    v26.From = p25:GetScale()
    v26.To *= p27
    v26.Start = os.clock()

    if p28 and v26.Top then
        p28.Top = v26.Top * v26.To / v26.Base
    end

    p24:React(p26, "Hop")
end

function t1.StepSpring(p29, p30, p31) -- line: 177
    local Spring = p31.Spring
    local v30 = math.min((os.clock() - Spring.Start) / p29.Config.PolishConfig.PE02.GrowTime, 1)
    local From = Spring.From
    local v31 = Spring.To - Spring.From
    local v32 = v30 - 1
    local v33 = From + v31 * (v32 * 2.70158 * v32 * v32 + 1 + v32 * 1.70158 * v32)

    p30:ScaleTo(v33)

    local v34 = v33 / Spring.Base - 1

    if Spring.Gui and Spring.GuiOffset and Spring.GuiSize and Spring.Top then
        Spring.Gui.Size = Spring.GuiSize
        Spring.Gui.StudsOffsetWorldSpace = Spring.GuiOffset + Vector3.new(0, Spring.Top * v34, 0)

        if Spring.Income and Spring.IncomeOffset and Spring.IncomeSize then
            Spring.Income.Size = Spring.IncomeSize
            Spring.Income.StudsOffsetWorldSpace = Spring.IncomeOffset + Vector3.new(0, Spring.Top * v34, 0)
        end
    end

    if v30 >= 1 then
        p31.Spring = nil
    end
end

function t1.React(_, p33, p34) -- line: 196
    p33.React = {
        Kind = p34,
        Start = os.clock()
    }
end

function t1.Reaction(p35, p36) -- line: 200
    local React = p36.React

    if not React then
        return 0, 0
    end

    local PE01 = p35.Config.PolishConfig.PE01
    local v37 = if React.Kind == "Hop" then PE01.HopTime elseif React.Kind == "Double" then PE01.HopTime * 2 else PE01.SpinTime
    local v38 = (os.clock() - React.Start) / v37

    if v38 < 0 then
        return 0, 0
    end

    if v38 >= 1 then
        p36.React = nil

        return 0, 0
    end

    local v40 = math.clamp(p36.Size * PE01.HopShare, PE01.HopMin, PE01.HopMax)

    if React.Kind == "Double" then
        local v41 = v38 >= 0.5

        return math.sin(3.141592653589793 * (if v41 then v38 * 2 - 1 else v38 * 2)) * v40 * (if v41 then PE01.SecondHop else 1), 0
    end

    if React.Kind == "Spin" then
        return math.sin(3.141592653589793 * v38) * v40 * PE01.SpinLift, (1 - (1 - v38) ^ 3) * 2 * 3.141592653589793
    end

    return math.sin(3.141592653589793 * v38) * v40, 0
end

function t1.OnCatch(p37, p38, p39) -- line: 225
    -- upvalues: Players (copy)
    local PE01 = p37.Config.PolishConfig.PE01

    if not PE01.Enabled or type(p38) ~= "table" or type(p39) == "table" and (p39.Offline or p39.Pet) then
        return
    end

    local RarityConfig = p37.Config.RarityConfig
    local _ipairs = ipairs
    local v45 = if p38.Name then { p38 } else p38
    local n1 = 0

    for _, v46 in _ipairs(v45) do
        n1 = math.max(n1, RarityConfig.GetOrder(v46.Rarity) or 0)
    end

    if not (n1 <= 0) then
        for i = 1, 2 do
            local Owners = p37.Owners
            local UserId = Players.LocalPlayer.UserId
            local v48 = Owners[if (i or 1) > 1 then string.format("%s#%d", tostring(UserId), i) else tostring(UserId)]
            local v49 = v48 and v48.Model
            local v50 = v49 and p37.Active[v49]

            if v50 and not v50.Trip and not (v50.Grow < 1) then
                if (RarityConfig.GetOrder(PE01.SpinFrom) or 1e999) <= n1 then
                    p37:React(v50, "Spin")
                    v50.Glint = v50.Glint or p37:AddGlint(v49, false)

                    if v50.Glint and not v50.Hidden then
                        v50.Glint:Emit(PE01.SpinGlints)
                    end
                elseif (RarityConfig.GetOrder(PE01.DoubleFrom) or 1e999) <= n1 then
                    p37:React(v50, "Double")
                else
                    p37:React(v50, "Hop")
                end
            end
        end
    end
end

function t1.ExpectHatch(p40, p41, p42) -- line: 259
    local Hatched = p40.Hatched

    if Hatched then
        Hatched.Winner:Destroy()
    end

    local t2 = {
        Name = p41,
        Winner = p42
    }

    p40.Hatched = t2
    task.delay(3, function() -- line: 266
        -- upvalues: p40 (copy), p42 (copy), t2 (copy)
        if p40.Hatched == t2 then
            p40.Hatched = false
            p42:Destroy()
        end
    end)
end

function t1.TakeHatch(p43, p44) -- line: 274
    local Hatched = p43.Hatched

    if not Hatched or Hatched.Name ~= p44 then
        return false
    end

    p43.Hatched = false
    Hatched.Winner:Destroy()

    return true
end

function t1.HopPond(p45, p46) -- line: 284
    local v51 = p45.Ponds[p46]

    if not v51 then
        return
    end

    local HopStagger = p45.Config.PolishConfig.PE04.HopStagger
    local n2 = 0

    for _, v52 in pairs(v51.Models) do
        local v53 = p45.PondActive[v52]

        if v53 then
            v53.React = {
                Kind = "Hop",
                Start = os.clock() + n2 * HopStagger
            }
            n2 += 1
        end
    end
end

function t1.AddGlint(p47, p48, p49) -- line: 300
    local PE03 = p47.Config.PolishConfig.PE03
    local n3 = 0
    local descendant

    for _, descendant2 in ipairs(p48:GetDescendants()) do
        if descendant2:IsA("BasePart") and n3 < descendant2.Size.X * descendant2.Size.Y * descendant2.Size.Z then
            descendant = descendant2
            n3 = descendant2.Size.X * descendant2.Size.Y * descendant2.Size.Z
        end
    end

    if not descendant then
        return nil
    end

    local _, BoundingBox = p48:GetBoundingBox()
    local v55 = math.clamp(math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z) * PE03.SizeShare, PE03.SizeMin, PE03.SizeMax)
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Name = "PetGlint"
    ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    ParticleEmitter.LightEmission = PE03.LightEmission

    if not (p49 and PE03.Enabled) then
        ParticleEmitter.Rate = 0
    else
        ParticleEmitter.Rate = PE03.Rate
    end

    ParticleEmitter.Lifetime = NumberRange.new(PE03.LifeMin, PE03.LifeMax)
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.RotSpeed = NumberRange.new(-PE03.Spin, PE03.Spin)
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(PE03.PeakAt, v55),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Parent = descendant

    return ParticleEmitter
end

function t1.HiddenSettings(p50) -- line: 332
    local v56 = p50.PlayerData:Get()
    local v57 = type(v56) == "table"
    local v58 = if v57 then type(v56.Settings) == "table" else nil
    local v59 = if not v57 or not v58 then {} else v56.Settings

    return v59.HideOwnPets == true, v59.HidePets == true
end

function t1.Hides(p51, p52) -- line: 338
    -- upvalues: Players (copy)
    if p52 == Players.LocalPlayer then
        return p51.HideOwn
    end

    return p51.HideOthers
end

function t1.LoadTrack(_, p54, p55) -- line: 342
    if not p55 then
        return nil
    end

    local Animation = Instance.new("Animation")

    Animation.AnimationId = p55

    local function v60() -- line: 348
        -- upvalues: p54 (copy), Animation (copy)
        return p54:LoadAnimation(Animation)
    end

    local ok, result = pcall(v60)

    if ok then
        result.Looped = true

        return result
    end

    warn(string.format("pet_follow_animation_failed: %s %s", p55, (tostring(result))))

    return nil
end

function t1.Add(p56, p57, p58) -- line: 359
    local v61, v62

    if not p57:IsA("Model") or p56.Active[p57] then
        return
    else
        v61 = p57:FindFirstChildWhichIsA("Animator", true)
        v62 = p56.Config.PetConfig.Animations[p57.Name] or {}
    end

    local Pivot = p57:GetPivot()
    local BoundingBox, BoundingBox2 = p57:GetBoundingBox()
    local t3 = {}

    for _, descendant in ipairs(p57:GetDescendants()) do
        if descendant:IsA("BasePart") then
            table.insert(t3, descendant)
        end
    end

    local t4 = {
        Grow = 0,
        Position = nil,
        Velocity = Vector3.new(0, 0, 0),
        GroundY = nil,
        Walking = false,
        Hidden = false,
        Pending = 0,
        Player = p58,
        Parts = t3,
        Lift = Pivot.Y - (BoundingBox.Y - BoundingBox2.Y / 2),
        HalfWidth = BoundingBox2.X / 2,
        HalfLength = BoundingBox2.Z / 2
    }

    t4.Size = math.max(BoundingBox2.X, BoundingBox2.Y, BoundingBox2.Z)
    t4.BaseScale = p57:GetScale()

    local LookVector = Pivot.LookVector

    t4.Yaw = (if not (LookVector.X * LookVector.X + LookVector.Z * LookVector.Z < 1E-04) then math.atan2(-LookVector.X, -LookVector.Z) else nil) or 0
    t4.Idle = v61 and p56:LoadTrack(v61, v62.Idle)
    t4.Walk = v61 and p56:LoadTrack(v61, v62.Walk)

    if t4.Idle then
        t4.Idle:Play(0)
    end

    p57:ScaleTo(t4.BaseScale * 0.01)
    p56.Active[p57] = t4
end

function t1.Remove(p59, p60) -- line: 400
    local v67 = p59.Active[p60]

    if not v67 then
        return
    end

    p59.Active[p60] = nil
    p59.Fishing:Stop(v67)

    for _, v68 in ipairs({
            v67.Idle or false,
            v67.Walk or false
        }) do
        if v68 then
            v68:Stop(0)
            v68:Destroy()
        end
    end
end

function t1.Build(p61, p62, p63) -- line: 415
    -- upvalues: prepare (copy)
    local Pet = p61.Content.Item.Pet
    local v69 = Pet.Items[p63.Name]

    local function v70() -- line: 418
        -- upvalues: p63 (copy), Pet (copy)
        return Pet:GetInstance({
            Name = p63.Name,
            Data = {
                Shiny = p63.Shiny == true
            }
        })
    end

    local ok, result = pcall(v70)

    if v69 and ok and result then
        prepare(result)

        local _, BoundingBox = result:GetBoundingBox()
        local v71 = math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z)

        if v71 > 0 then
            result:ScaleTo(result:GetScale() * p61:SizeOf(v69, p63.Level) / v71)
        end

        local v72 = p62.Character and p62.Character:FindFirstChild("HumanoidRootPart")

        if v72 then
            result:PivotTo(CFrame.new(v72.Position))
        end

        result.Parent = p61.Folder

        return result
    end

    warn(string.format("pet_follow_no_model: %s (%s)", tostring(p63.Name), (tostring(result))))

    return nil
end

function t1.Drop(p64, p65) -- line: 440
    local Model = p65.Model

    p65.Model = nil
    p65.Tag = nil

    if not Model then
        return
    end

    p64:Remove(Model)

    if p64.Config.PolishConfig.PE11.Enabled and Model.Parent then
        p64:Goodbye(Model)
    else
        Model:Destroy()
    end
end

function t1.Goodbye(p66, p67) -- line: 454
    -- upvalues: Players (copy), RunService (copy)
    local PE11 = p66.Config.PolishConfig.PE11
    local Scale = p67:GetScale()
    local BoundingBox, BoundingBox2 = p67:GetBoundingBox()
    local Part = Instance.new("Part")

    Part.Name = "PetGoodbyeDust"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(BoundingBox2.X, 0.2, BoundingBox2.Z)
    Part.CFrame = CFrame.new(BoundingBox.Position - Vector3.new(0, BoundingBox2.Y / 2, 0))
    Part.Parent = p66.Folder

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxasset://textures/particles/smoke_main.dds"
    ParticleEmitter.Color = ColorSequence.new(PE11.DustColor)
    ParticleEmitter.LightEmission = 0
    ParticleEmitter.LightInfluence = 1
    ParticleEmitter.Rate = 0
    ParticleEmitter.Lifetime = NumberRange.new(PE11.DustLifeMin, PE11.DustLifeMax)
    ParticleEmitter.Speed = NumberRange.new(PE11.DustSpeedMin, PE11.DustSpeedMax)
    ParticleEmitter.SpreadAngle = Vector2.new(80, 80)
    ParticleEmitter.Drag = 3
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, BoundingBox2.Magnitude * PE11.DustShare),
        NumberSequenceKeypoint.new(1, BoundingBox2.Magnitude * PE11.DustShare * 2)
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.4),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Parent = Part

    local v74 = ({
        High = 1,
        Medium = 0.6,
        Low = 0.35
    })[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1

    ParticleEmitter:Emit((math.max(math.round(PE11.Dust * v74), 1)))
    task.delay(PE11.DustLifeMax, function() -- line: 490
        -- upvalues: Part (copy)
        Part:Destroy()
    end)
    task.spawn(function() -- line: 493
        -- upvalues: p67 (copy), PE11 (copy), Scale (copy), RunService (copy)
        local elapsed = os.clock()

        while p67.Parent do
            local v78 = math.min((os.clock() - elapsed) / PE11.GoodbyeTime, 1)

            p67:ScaleTo((math.max(Scale * (1 - (v78 * 2.70158 * v78 * v78 - v78 * 1.70158 * v78)), Scale * 0.01)))

            if v78 >= 1 then
                break
            end

            RunService.Heartbeat:Wait()
        end

        p67:Destroy()
    end)
end

function t1.Refresh(p68, p69) -- line: 508
    p68:RefreshFollower(p69)
    p68:RefreshPond(p69)
    p68.Fishing:Sync(p68.Owners[p69])
end

function t1.RefreshFollower(p70, p71) -- line: 514
    -- upvalues: Players (copy)
    local v82 = p70.Owners[p71]

    if not v82 then
        return
    end

    local PlayerByUserId = Players:GetPlayerByUserId(tonumber(string.match(p71, "^%d+")) or 0)
    local Pet = v82.Replica.Data.Pet
    local Name, v83, v84

    if PlayerByUserId and type(Pet) == "table" and not p70:Hides(PlayerByUserId) then
        Name = Pet.Name
        v83 = if Pet.Shiny then "|Shiny" else ""
        v84 = Name .. v83 .. "|" .. tostring(Pet.Stars or 0)
    end

    if v82.Shown == v84 and (v84 == nil or v82.Model ~= nil) then
        if v82.Tag and type(Pet) == "table" then
            p70.LevelTag:SetLevel(v82.Tag, Pet.Level, Pet.Progress)
        end

        if v82.Model and type(Pet) == "table" then
            p70:Resize(v82.Model, p70.Active[v82.Model], Pet.Name, Pet.Level, v82.Tag)
        end
    else
        p70:Drop(v82)
        v82.Shown = v84

        if v84 then
            local v86 = p70:Build(PlayerByUserId, Pet)

            if v86 then
                v82.Model = v86
                v82.Tag = p70.LevelTag:Attach(v86, Pet)

                local v87 = if Pet.Shiny and p70.Config.PolishConfig.PE03.Enabled then p70:AddGlint(v86, true) else nil

                p70:Add(v86, PlayerByUserId)

                local v88 = p70.Active[v86]

                if v88 then
                    v88.Tag = v82.Tag
                    v88.Glint = v87
                    v88.Side = v82.Side

                    if PlayerByUserId == Players.LocalPlayer and p70:TakeHatch(Pet.Name) then
                        v88.Grow = 1
                        v86:ScaleTo(v88.BaseScale)
                    end
                end
            end
        end
    end
end

function t1.DropPond(p72, p73) -- line: 559
    for _, v89 in pairs(p73.Models) do
        p72.PondActive[v89] = nil
        v89:Destroy()
    end

    table.clear(p73.Models)
    table.clear(p73.Tags)
end

function t1.PondArea(p74) -- line: 568
    -- upvalues: PetArea (copy)
    local v90 = p74.Modules.World.WorldFolder.Get()
    local v91 = v90 and v90:FindFirstChild(p74.Config.PetConfig.Pond.Area)

    if not v91 then
        return nil
    end

    if p74.AreaFor ~= v91 then
        p74.AreaFor = v91
        p74.AreaParts = PetArea.Parts(v91)
    end

    return p74.AreaParts
end

function t1.PondPose(_, p76, p77) -- line: 581
    local Move = p76.Move
    local v92 = Move and Move.Points

    if not v92 or #v92 == 0 then
        return nil, false, nil
    end

    if p77 <= Move.Start or #v92 == 1 then
        return v92[1], false, nil
    end

    if not (Move.Duration <= 0 or Move.Start + Move.Duration <= p77) then
        local n4 = 0

        for i = 2, #v92 do
            n4 += (v92[i] - v92[i - 1]).Magnitude
        end

        local v94 = (p77 - Move.Start) / Move.Duration * n4

        for i = 2, #v92 do
            local v95 = v92[i] - v92[i - 1]
            local Magnitude = v95.Magnitude

            if v94 <= Magnitude and Magnitude > 0 then
                return v92[i - 1] + v95 * (v94 / Magnitude), true, v95
            end

            v94 -= Magnitude
        end
    end

    return v92[#v92], false, nil
end

function t1.StepPond(p78, p79, p80, p81, p82) -- line: 609
    local v96 = p80.Record.Replica.Data.Pets[p80.GUID]

    if v96 then
        local v97, v98, v99 = p78:PondPose(v96, p81)

        if v97 then
            if v98 ~= p80.Walking then
                p78:SetWalking(p80, v98)

                if v98 and p80.Walk then
                    p80.Walk:AdjustSpeed(p80.WalkRate)
                end
            end

            local v100, v101

            if not v99 or v99.X * v99.X + v99.Z * v99.Z < 1E-04 then
                v101 = false
            else
                local v104 = math.atan2(-v99.X, -v99.Z)

                if v104 then
                    v100 = v104
                    v101 = true
                else
                    v101 = false
                end
            end

            if not v101 then
                v100 = p78:Notice(p80, v97)
            end

            if v100 then
                local Yaw = p80.Yaw
                local v106 = 1 - math.exp(-p78.Config.PetConfig.Follow.TurnSpeed * p82)

                p80.Yaw = Yaw + ((v100 - Yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v106
            end

            if p80.Spring then
                p78:StepSpring(p79, p80)
            end

            local v107, v108 = p78:Reaction(p80)

            p79:PivotTo(CFrame.new(v97 + Vector3.new(0, p80.Lift + v107, 0)) * CFrame.Angles(0, p80.Yaw + v108, 0))
        end
    end
end

function t1.Notice(p83, p84, p85) -- line: 635
    -- upvalues: Players (copy)
    local PE10 = p83.Config.PolishConfig.PE10

    if not (PE10.Enabled and p84.Owned) then
        return nil
    end

    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
        local v110 = HumanoidRootPart.Position - p85

        return if (Vector3.new(v110.X, 0, v110.Z).Magnitude <= PE10.NoticeRange or p84.GreetUntil and os.clock() < p84.GreetUntil) and not (v110.X * v110.X + v110.Z * v110.Z < 1E-04) then math.atan2(-v110.X, -v110.Z) else nil
    end

    return nil
end

function t1.RefreshPond(p86, p87) -- line: 653
    -- upvalues: Players (copy), Exact (copy)
    local v113 = p86.Ponds[p87]

    if not v113 then
        return
    end

    local v114 = tonumber(p87) or 0
    local PlayerByUserId = Players:GetPlayerByUserId(v114)
    local Pets = v113.Replica.Data.Pets
    local v115 = p86:PondArea()
    local t5 = {}
    local v116 = p86.Controllers.Islands:CurrentPond() == v114

    if PlayerByUserId and v115 and type(Pets) == "table" and v116 and not p86:Hides(PlayerByUserId) then
        for v117, v118 in pairs(Pets) do
            if v118.Move then
                table.insert(t5, {
                    GUID = v117,
                    Name = v118.Name,
                    Shiny = v118.Shiny == true,
                    Slot = v118.Slot or 0,
                    Level = v118.Level,
                    Stars = v118.Stars or 0
                })
            end
        end

        table.sort(t5, function(p88, p89) -- line: 670
            if p88.Slot == p89.Slot then
                return p88.GUID < p89.GUID
            end

            return p88.Slot < p89.Slot
        end)
    end

    local t7 = {}

    for _, v119 in ipairs(t5) do
        table.insert(t7, string.format("%s|%s|%s|%s", v119.GUID, v119.Name, tostring(v119.Shiny), (tostring(v119.Slot))))
    end

    local v122 = table.concat(t7, ",")
    local v123 = (v113.Key == nil or v113.Key == "") and v122 ~= "" and PlayerByUserId == Players.LocalPlayer

    if v113.Key == v122 then
        for v124, v125 in pairs(v113.Tags) do
            local v126 = type(Pets) == "table" and Pets[v124]

            if v126 then
                p86.LevelTag:SetLevel(v125, v126.Level, v126.Progress)
            end
        end

        for v127, v128 in pairs(v113.Models) do
            local v129 = type(Pets) == "table" and Pets[v127]

            if v129 then
                p86:Resize(v128, p86.PondActive[v128], v129.Name, v129.Level, v113.Tags[v127])
            end
        end
    else
        v113.Key = v122
        p86:DropPond(v113)

        local Animations = p86.Config.PetConfig.Animations
        local Center = p86.Config.PetConfig.Pond.Center
        local Follow = p86.Config.PetConfig.Follow
        local v130 = Exact()

        for _, v131 in ipairs(t5) do
            if v131.Slot % 1 == 0 and not (v131.Slot < 1) and not (v131.Slot > p86.Config.PetConfig.MaxPondPets) then
                local v132 = p86:Build(PlayerByUserId, v131)

                if v132 then
                    local Pivot = v132:GetPivot()
                    local BoundingBox, BoundingBox2 = v132:GetBoundingBox()
                    local v133 = v132:FindFirstChildWhichIsA("Animator", true)
                    local v134 = Animations[v132.Name] or {}
                    local v135 = p86:PondPose(Pets[v131.GUID], v130) or Pivot.Position
                    local v136 = math.max(BoundingBox2.X, BoundingBox2.Y, BoundingBox2.Z)
                    local t8 = {
                        Walking = false,
                        Record = v113,
                        GUID = v131.GUID,
                        Lift = Pivot.Y - (BoundingBox.Y - BoundingBox2.Y / 2),
                        Size = v136
                    }

                    t8.WalkRate = math.clamp(p86.Config.PetConfig.Pond.WalkSpeed / (Follow.StrideSpeed * math.sqrt(v136 / 3)), Follow.WalkRateMin, Follow.WalkRateMax)

                    local v141 = Vector3.new(Center.X - v135.X, 0, Center.Z - v135.Z)

                    t8.Yaw = (if not (v141.X * v141.X + v141.Z * v141.Z < 1E-04) then math.atan2(-v141.X, -v141.Z) else nil) or 0
                    t8.Owned = PlayerByUserId == Players.LocalPlayer
                    t8.Idle = v133 and p86:LoadTrack(v133, v134.Idle)
                    t8.Walk = v133 and p86:LoadTrack(v133, v134.Walk)

                    if t8.Idle then
                        t8.Idle:Play(0)
                    end

                    if v131.Shiny and p86.Config.PolishConfig.PE03.Enabled then
                        t8.Glint = p86:AddGlint(v132, true)
                    end

                    if PlayerByUserId == Players.LocalPlayer then
                        p86:TakeHatch(v131.Name)
                    end

                    v113.Models[v131.GUID] = v132
                    v113.Tags[v131.GUID] = p86.LevelTag:Attach(v132, Pets[v131.GUID], p86.Modules.Pond.Sim:PetBonusOf(Pets[v131.GUID].Name, Pets[v131.GUID].Shiny == true))
                    p86.PondActive[v132] = t8
                    p86:StepPond(v132, t8, v130, 0)
                end
            end
        end

        local PE10 = p86.Config.PolishConfig.PE10

        if v123 and PE10.Enabled then
            local n5 = 0

            for _, v145 in pairs(v113.Models) do
                local v146 = p86.PondActive[v145]

                if v146 then
                    v146.GreetUntil = os.clock() + PE10.GreetTime
                    v146.React = {
                        Kind = "Hop",
                        Start = os.clock() + PE10.GreetDelay + n5 * PE10.GreetStagger
                    }
                    n5 += 1
                end
            end
        end
    end
end

function t1.AttachPond(p90, p91) -- line: 764
    local v147 = tostring(p91.Data.Owner)
    local v148 = p90.Ponds[v147]

    if v148 then
        p90:DropPond(v148)
    end

    local t9 = {
        Key = nil,
        Replica = p91,
        Models = {},
        Tags = {}
    }

    p90.Ponds[v147] = t9
    p91:OnChange(function() -- line: 772
        -- upvalues: p90 (copy), v147 (copy)
        p90:RefreshPond(v147)
    end)
    p91.Maid:Add(function() -- line: 775
        -- upvalues: p90 (copy), v147 (copy), t9 (copy)
        if p90.Ponds[v147] == t9 then
            p90.Ponds[v147] = nil
        end

        p90:DropPond(t9)
    end)
    p90:RefreshPond(v147)
end

function t1.AttachReplica(p92, p93) -- line: 784
    local Owner, Slot = p93.Data.Owner, p93.Data.Slot
    local v149 = if (Slot or 1) > 1 then string.format("%s#%d", tostring(Owner), Slot) else tostring(Owner)
    local v150 = p92.Owners[v149]

    if v150 then
        p92:Drop(v150)
    end

    local t10 = {
        Model = nil,
        Shown = nil,
        Replica = p93,
        Side = (p93.Data.Slot or 1) > 1 and -1 or 1
    }

    p92.Owners[v149] = t10
    p93:OnChange(function() -- line: 792
        -- upvalues: p92 (copy), v149 (copy)
        p92:Refresh(v149)
    end)
    p93.Maid:Add(function() -- line: 795
        -- upvalues: p92 (copy), v149 (copy), t10 (copy)
        if p92.Owners[v149] == t10 then
            p92.Owners[v149] = nil
        end

        p92:Drop(t10)
    end)
    p92:Refresh(v149)
end

function t1.SetWalking(_, p95, p96) -- line: 804
    p95.Walking = p96

    local Idle, Walk = p95.Idle, p95.Walk

    if p96 then
        Idle = p95.Walk
        Walk = p95.Idle
    end

    if Idle then
        if Walk then
            Walk:Stop(0.25)
        end

        Idle:Play(0.25)
    end
end

function t1.SetHidden(_, p98, p99) -- line: 819
    if p98.Hidden == p99 then
        return
    end

    p98.Hidden = p99

    for _, v151 in ipairs(p98.Parts) do
        v151.LocalTransparencyModifier = p99 and 1 or 0
    end

    if p98.Tag then
        p98.Tag.Gui.Enabled = not p99
    end

    if p98.Glint then
        p98.Glint.Enabled = not p99
    end
end

function t1.OnLevel(p100, p101) -- line: 835
    if not (type(p101) == "table" and type(p101.Pets) == "table") then
        return
    end

    local v154 = p100.Ponds[tostring(p101.Owner)]

    for _, v155 in ipairs(p101.Pets) do
        local Follow = v155.Follow

        if Follow then
            local Owners = p100.Owners
            local Owner = p101.Owner
            local Slot = v155.Slot

            Follow = Owners[if (Slot or 1) > 1 then string.format("%s#%d", tostring(Owner), Slot) else tostring(Owner)]
        end

        local v156 = if v155.Follow then Follow and Follow.Tag else v154 and v154.Tags[v155.GUID]

        if v156 and v156.Gui.Parent then
            p100.LevelTag:SetLevel(v156, v155.Level, v155.Progress)
            p100.LevelTag:Gain(v156, v155.Amount)

            if v155.Up then
                p100.LevelTag:LevelUp(v156, v155.Max)
            end
        end
    end
end

function t1.Step(p102, p103, p104, p105, p106) -- line: 853
    -- upvalues: Players (copy), v3 (copy), v4 (copy)
    local Character = p104.Player.Character

    if Character ~= p104.Character or not p104.Root or not p104.Humanoid or not p104.Root.Parent then
        p104.Character = Character
        p104.Root = Character and Character:FindFirstChild("HumanoidRootPart")
        p104.Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    end

    local Root, Humanoid = p104.Root, p104.Humanoid
    local v157

    if p104.Grow < 1 then
        p104.Grow = math.min(p104.Grow + p105 / 0.5, 1)

        local v159 = p104.Grow - 1

        v157 = math.max(v159 * 2.70158 * v159 * v159 + 1 + v159 * 1.70158 * v159, 0.01)
        p103:ScaleTo(p104.BaseScale * v157)
    else
        v157 = 1
    end

    if p104.Spring then
        p102:StepSpring(p103, p104)
    end

    if p104.Trip and p102.Fishing:Step(p103, p104, p105) then
        if Character then
            local v161

            if p104.Player == Players.LocalPlayer then
                v161 = false
            else
                local Head = Character:FindFirstChild("Head")

                v161 = Head ~= nil and Head:IsA("BasePart") and Head.LocalTransparencyModifier >= 0.99
            end

            p102:SetHidden(p104, v161)
        end
    else
        if not (Root and Humanoid) then
            return
        end

        local LookVector = Root.CFrame.LookVector
        local v165 = (if not (LookVector.X * LookVector.X + LookVector.Z * LookVector.Z < 1E-04) then math.atan2(-LookVector.X, -LookVector.Z) else nil) or p104.Yaw
        local v166 = p106.SizeShareByPet[p103.Name] or p106.SizeShare
        local v169 = Vector3.new((p106.SideGap + p104.HalfWidth * v166) * (p104.Side or 1), 0, p106.BackGap + p104.HalfLength * v166)
        local v170 = Root.Position + CFrame.Angles(0, v165, 0):VectorToWorldSpace(v169)
        local v171

        if p104.Player == Players.LocalPlayer then
            v171 = false
        else
            local Head = Character:FindFirstChild("Head")

            v171 = Head ~= nil and Head:IsA("BasePart") and Head.LocalTransparencyModifier >= 0.99
        end

        p102:SetHidden(p104, v171)

        local v172 = Humanoid.FloorMaterial == Enum.Material.Air
        local v173 = Root.Position.Y - Root.Size.Y / 2 - Humanoid.HipHeight
        local v174 = p106.MaxRise + p106.MaxDrop + (if v172 then p106.JumpReach else 0)
        local v178 = workspace:Raycast(Vector3.new(v170.X, v173 + p106.MaxRise, v170.Z), Vector3.new(0, -v174, 0), v4)

        if v178 then
            v173 = v178.Position.Y
        elseif v172 and p104.GroundY then
            v173 = p104.GroundY
        end

        p104.GroundY = v173

        local v180 = Vector3.new(v170.X, v173 + p104.Lift * v157, v170.Z)

        if not p104.Position or (v180 - p104.Position).Magnitude > p106.SnapDistance then
            p104.Position = v180
            p104.Velocity = Vector3.new(0, 0, 0)
        else
            local Position, Velocity = p104.Position, p104.Velocity
            local v181 = 2 / p106.FollowTime
            local v182 = v181 * p105
            local v183 = 1 / (v182 + 1 + v182 * 0.48 * v182 + v182 * 0.235 * v182 * v182)
            local v184 = Position - v180
            local v185 = (Velocity + v184 * v181) * p105
            local v186 = v180 + (v184 + v185) * v183
            local v187 = (Velocity - v185 * v181) * v183

            p104.Position = v186
            p104.Velocity = v187
        end

        local v188 = Vector3.new(p104.Velocity.X, 0, p104.Velocity.Z)
        local Magnitude = v188.Magnitude

        if p104.Walking and Magnitude < p106.IdleBelow then
            p102:SetWalking(p104, false)
        elseif not p104.Walking and p106.WalkAbove < Magnitude then
            p102:SetWalking(p104, true)
        end

        if p104.Walking and p104.Walk then
            local v190 = Magnitude / (p106.StrideSpeed * math.sqrt(p104.Size / 3))

            p104.Walk:AdjustSpeed((math.clamp(v190, p106.WalkRateMin, p106.WalkRateMax)))
        end

        if p104.Walking then
            v165 = (if not (v188.X * v188.X + v188.Z * v188.Z < 1E-04) then math.atan2(-v188.X, -v188.Z) else nil) or v165
        else
            local v194 = Root.Position - p104.Position
            local v195 = if not (v194.X * v194.X + v194.Z * v194.Z < 1E-04) then math.atan2(-v194.X, -v194.Z) else nil

            if v195 then
                local IdleLookAtOwner = p106.IdleLookAtOwner

                v165 += ((v195 - v165 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * IdleLookAtOwner
            end

            if p104.Player == Players.LocalPlayer and p102.Config.PolishConfig.PE01.Enabled and p102.Controllers.ThrowCinematic.Active then
                v165 = v3
            end
        end

        local Yaw = p104.Yaw
        local v199 = 1 - math.exp(-p106.TurnSpeed * p105)

        p104.Yaw = Yaw + ((v165 - Yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v199

        local v200, v201 = p102:Reaction(p104)

        p103:PivotTo(CFrame.new(p104.Position + Vector3.new(0, v200, 0)) * CFrame.Angles(0, p104.Yaw + v201, 0))
    end
end

function t1.Init(p107) -- line: 941
    -- upvalues: Players (copy), RunService (copy), Exact (copy), v4 (copy)
    p107:InitSubModules()

    local Folder = Instance.new("Folder")

    Folder.Name = "PlayerPets"
    Folder.Parent = workspace
    p107.Folder = Folder
    p107.Fishing:Setup()
    p107.Events.Client("PetLevel"):Connect(function(p108) -- line: 950
        -- upvalues: p107 (copy)
        p107:OnLevel(p108)
    end)
    p107.Events.Client("FishesReceivedNotification"):Connect(function(p109, p110) -- line: 953
        -- upvalues: p107 (copy)
        p107:OnCatch(p109, p110)
    end)

    local v202, v203 = p107:HiddenSettings()

    p107.HideOwn = v202
    p107.HideOthers = v203
    p107.PlayerData:OnUpdate("Settings", function() -- line: 958
        -- upvalues: p107 (copy)
        local v204, v205 = p107:HiddenSettings()

        if v204 == p107.HideOwn and v205 == p107.HideOthers then
            return
        end

        p107.HideOwn = v204
        p107.HideOthers = v205

        for v206 in pairs(p107.Owners) do
            p107:Refresh(v206)
        end

        for v207 in pairs(p107.Ponds) do
            p107:RefreshPond(v207)
        end
    end)

    local function dirtyFilter() -- line: 971
        -- upvalues: p107 (copy)
        p107.FilterDirty = true
    end

    local t11 = {}

    local function watchCharacters(p111) -- line: 975
        -- upvalues: dirtyFilter (copy), t11 (copy)
        t11[p111] = {
            p111.CharacterAdded:Connect(dirtyFilter),
            p111.CharacterRemoving:Connect(dirtyFilter)
        }
    end

    for _, player in ipairs(Players:GetPlayers()) do
        t11[player] = {
            player.CharacterAdded:Connect(dirtyFilter),
            player.CharacterRemoving:Connect(dirtyFilter)
        }
    end

    Players.PlayerAdded:Connect(function(p112) -- line: 984
        -- upvalues: p107 (copy), dirtyFilter (copy), t11 (copy)
        t11[p112] = {
            p112.CharacterAdded:Connect(dirtyFilter),
            p112.CharacterRemoving:Connect(dirtyFilter)
        }
        p107:Refresh((tostring(p112.UserId)))

        local UserId2 = p112.UserId

        p107:Refresh((string.format("%s#%d", tostring(UserId2), 2)))
    end)
    Players.PlayerRemoving:Connect(function(p113) -- line: 990
        -- upvalues: p107 (copy), t11 (copy)
        p107.FilterDirty = true

        for _, v208 in t11[p113] or {} do
            v208:Disconnect()
        end

        t11[p113] = nil
    end)
    p107.Controllers.Replica.OnNew("Pet", function(p114) -- line: 997
        -- upvalues: p107 (copy)
        p107:AttachReplica(p114)
    end)
    p107.Controllers.Replica.OnNew("PondPets", function(p115) -- line: 1000
        -- upvalues: p107 (copy)
        p107:AttachPond(p115)
    end)
    p107.Controllers.Replica.RequestData()
    p107.Controllers.Islands:OnPondsChanged(function() -- line: 1004
        -- upvalues: p107 (copy)
        for v209 in pairs(p107.Ponds) do
            p107:RefreshPond(v209)
        end
    end)
    p107.Controllers.Islands:OnWorldReady(function() -- line: 1009
        -- upvalues: p107 (copy)
        for v210, v211 in pairs(p107.Ponds) do
            v211.Key = nil
            p107:RefreshPond(v210)
        end
    end)
    RunService.Heartbeat:Connect(function(p116) -- line: 1016
        -- upvalues: p107 (copy), Folder (copy), Players (copy), Exact (copy), v4 (copy)
        if p116 <= 0 then
            return
        end

        if next(p107.PondActive) then
            local v212 = Exact()

            for v213, v214 in pairs(p107.PondActive) do
                p107:StepPond(v213, v214, v212, p116)
            end
        end

        if next(p107.Active) then
            if p107.FilterDirty then
                p107.FilterDirty = false

                local t12 = {
                    Folder
                }

                for _, player in ipairs(Players:GetPlayers()) do
                    if player.Character then
                        table.insert(t12, player.Character)
                    end
                end

                v4.FilterDescendantsInstances = t12
            end

            local Follow = p107.Config.PetConfig.Follow
            local CFramePosition = workspace.CurrentCamera.CFrame.Position
            local v215 = 1 / Follow.FarRate

            for v216, v217 in pairs(p107.Active) do
                if v216:IsDescendantOf(workspace) then
                    v217.Pending += p116

                    if v217.Player == Players.LocalPlayer or v217.Root == nil or not ((v217.Root.Position - CFramePosition).Magnitude > Follow.FarDistance) or not (v217.Pending < v215) then
                        p107:Step(v216, v217, v217.Pending, Follow)
                        v217.Pending = 0
                    end
                else
                    p107:Remove(v216)
                end
            end
        end
    end)
end

return t1
