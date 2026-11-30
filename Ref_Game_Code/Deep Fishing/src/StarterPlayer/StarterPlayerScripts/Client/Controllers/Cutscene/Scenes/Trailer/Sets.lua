-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Kit = require(script.Parent.Kit)
local Stage = require(script.Parent.Parent.Parent.Stage)
local PrefabFolder = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder)
local WorldFolder = require(ReplicatedStorage.Shared.Modules.World.WorldFolder)
local RigidModel = require(ReplicatedStorage.Shared.Modules.RigidModel)
local ParticleVFX = require(ReplicatedStorage.Shared.Modules.VFX.ParticleVFX)
local Fish = require(ReplicatedStorage.Shared.Content.Item.Fish)
local t1 = {}

local function own(p1, p2) -- line: 14
    if p1.CueAt and p1.Created then
        table.insert(p1.Created, {
            Model = p2,
            At = p1.CueAt
        })
    end
end

function t1.Fish(p3, p4, p5, p6) -- line: 29
    -- upvalues: RigidModel (copy), ParticleVFX (copy), Fish (copy)
    local v1 = if p5 then {
        Name = p4,
        Data = {
            Mutation = p5
        }
    } else p4
    local GetInstance = Fish.GetInstance
    local ok, result = pcall(GetInstance, Fish, v1)

    if ok and result and result.PrimaryPart then
        if p6 and p6 ~= 1 then
            result:ScaleTo(p6)
        end

        RigidModel.Weld(result)

        for _, descendant in ipairs(result:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
            end
        end

        result:PivotTo(CFrame.new(0, -5000, 0))
        result.Parent = p3.D.Folder

        if p3.CueAt and p3.Created then
            table.insert(p3.Created, {
                Model = result,
                At = p3.CueAt
            })
        end

        if p5 then
            ParticleVFX.Wear(result.PrimaryPart, ParticleVFX.Mutation(p5))
        end

        local PrimaryPart = result.PrimaryPart
        local v2 = result:GetPivot():ToObjectSpace(PrimaryPart.CFrame)
        local v3 = Fish:Get(p4, true)
        local v4 = Vector3.new(0, 0, 0)
        local n1 = 1

        local function measure() -- line: 59
            -- upvalues: result (copy), PrimaryPart (copy), v4 (ref), n1 (ref)
            local BoundingBox, BoundingBox2 = result:GetBoundingBox()

            v4 = PrimaryPart.CFrame:PointToObjectSpace(BoundingBox.Position)
            n1 = math.max(BoundingBox2.X, BoundingBox2.Y, BoundingBox2.Z)
        end

        local BoundingBox, BoundingBox2 = result:GetBoundingBox()

        v4 = PrimaryPart.CFrame:PointToObjectSpace(BoundingBox.Position)
        n1 = math.max(BoundingBox2.X, BoundingBox2.Y, BoundingBox2.Z)

        local t4 = {
            Model = result,
            Name = p4,
            Mutation = p5,
            Rarity = v3 and v3.Rarity or "Common",
            Primary = PrimaryPart,
            Mouth = PrimaryPart:FindFirstChild("BaitAttachment"),
            Size = PrimaryPart.Size,
            Phase = math.random() * 6.28
        }

        function t4.Pose(p7) -- line: 75
            -- upvalues: PrimaryPart (copy), v2 (ref)
            PrimaryPart.CFrame = p7 * v2
        end

        function t4.Swim(p8, p9, p10) -- line: 78
            -- upvalues: t4 (copy)
            p10 = p10 or 1

            local v7 = math.sin((p9 + t4.Phase) * 2.2 * 2 * 3.141592653589793) * 0.10471975511965978 * p10
            local v9 = math.sin((p9 + t4.Phase) * 1.3) * 0.25 * p10
            local v11 = math.sin((p9 + t4.Phase) * 0.9) * 0.08 * p10

            t4.Pose(p8 * CFrame.new(0, v9, 0) * CFrame.Angles(0, v7, v11))
        end

        function t4.Frame() -- line: 86
            -- upvalues: PrimaryPart (copy), v2 (ref)
            return PrimaryPart.CFrame * v2:Inverse()
        end

        function t4.MouthFrame(p11, p12, p13) -- line: 90
            -- upvalues: t4 (copy)
            local v12 = CFrame.lookAt(Vector3.new(0, 0, 0), p12, p13 or Vector3.new(0, 1, 0))
            local v13 = if t4.Mouth then t4.Mouth.Position else Vector3.new(0, 0, -t4.Size.Z / 2)

            return CFrame.new(p11) * v12 * CFrame.new(-v13)
        end

        function t4.MouthAt(p14, p15, p16) -- line: 95
            -- upvalues: t4 (copy)
            t4.Pose(t4.MouthFrame(p14, p15, p16))
        end

        function t4.HangFrame(p17, p18, p19) -- line: 100
            -- upvalues: v4 (ref), t4 (copy)
            local v15 = if t4.Mouth then t4.Mouth.Position else Vector3.new(0, 0, -t4.Size.Z / 2)
            local v17 = v4 - v15

            if v17.Magnitude < 0.001 then
                v17 = Vector3.new(0, 0, 1)
            end

            local Unit = (Vector3.new(0, -1, 0) + (p19 or Vector3.new(0, 0, 0))).Unit
            local v18 = CFrame.fromRotationBetweenVectors(v17.Unit, Unit)
            local v19 = v18:VectorToWorldSpace((Vector3.new(1, 0, 0)))
            local v20 = Vector3.new(v19.X, 0, v19.Z)
            local v21 = Vector3.new(p18.X, 0, p18.Z)

            if v20.Magnitude > 0.001 and v21.Magnitude > 0.001 then
                local Unit2 = v20.Unit
                local Unit3 = v21.Unit
                local v23 = math.atan2(Unit2:Cross(Unit3).Y, (Unit2:Dot(Unit3)))

                v18 = CFrame.fromAxisAngle(-Unit, v23) * v18
            end

            return CFrame.new(p17) * v18 * CFrame.new(-v15)
        end

        function t4.Length() -- line: 118
            -- upvalues: n1 (ref)
            return n1
        end

        function t4.BodyOffset() -- line: 122
            -- upvalues: PrimaryPart (copy), v4 (ref), t4 (copy)
            local v24 = if t4.Mouth then t4.Mouth.Position else Vector3.new(0, 0, -t4.Size.Z / 2)

            return PrimaryPart.CFrame:VectorToWorldSpace(v4 - v24)
        end

        function t4.Scale(p20) -- line: 127
            -- upvalues: result (copy), PrimaryPart (copy), v2 (ref), v4 (ref), n1 (ref), t4 (copy)
            result:ScaleTo(p20)
            v2 = result:GetPivot():ToObjectSpace(PrimaryPart.CFrame)
            t4.Size = PrimaryPart.Size

            local BoundingBox, BoundingBox2 = result:GetBoundingBox()

            v4 = PrimaryPart.CFrame:PointToObjectSpace(BoundingBox.Position)
            n1 = math.max(BoundingBox2.X, BoundingBox2.Y, BoundingBox2.Z)
        end

        function t4.Destroy() -- line: 133
            -- upvalues: result (copy), PrimaryPart (copy), ParticleVFX (copy)
            local Unwear = ParticleVFX.Unwear

            pcall(Unwear, PrimaryPart)
            result:Destroy()
        end

        p3.D:Track(function() -- line: 137
            -- upvalues: PrimaryPart (copy), ParticleVFX (copy)
            local Unwear = ParticleVFX.Unwear

            pcall(Unwear, PrimaryPart)
        end)

        return t4
    end

    warn(string.format("[Trailer] fish %s could not be built", (tostring(p4))))

    return nil
end

local function rigid(p21, p22) -- line: 143
    local t5 = {}
    local t6 = {}
    local CFrame = p22.CFrame

    for _, descendant in ipairs(p21:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            table.insert(t5, descendant)
            table.insert(t6, CFrame:ToObjectSpace(descendant.CFrame))
        end
    end

    return t5, t6
end

function t1.King(p23, p24) -- line: 161
    -- upvalues: PrefabFolder (copy), rigid (copy)
    local BossEvents = PrefabFolder.Get("BossEvents")
    local SunkenKingModel = BossEvents and BossEvents:FindFirstChild("SunkenKingModel")

    if SunkenKingModel then
        local clone = SunkenKingModel:Clone()

        clone:ScaleTo(p24)

        local Hitbox = clone:FindFirstChild("Hitbox")

        Hitbox.Transparency = 1

        local v26, v27 = rigid(clone, Hitbox)
        local Jaw = clone:FindFirstChild("Jaw")
        local Hinge = Jaw and Jaw:FindFirstChild("Hinge")
        local v28, Position

        if Hinge then
            Position = Hinge.Position
            v28 = Position
        end

        if not Hinge or not Position then
            v28 = Vector3.new(0, 0, 0)
        end

        local v29 = table.find(v26, Jaw)
        local t7 = {}

        for _, child in ipairs(clone:GetChildren()) do
            if child:IsA("BasePart") and (child.Name == "Eye" or child.Name == "EyeFront" or child.Name == "CrownGem" or child.Name == "EyeShine") then
                table.insert(t7, child)
            end
        end

        local Head = clone:FindFirstChild("Head")
        local v30, v31

        if Head then
            v31 = Hitbox.CFrame:ToObjectSpace(Head.CFrame)
            v30 = v31
        end

        if not Head or not v31 then
            v31 = CFrame.identity
            v30 = v31
        end

        clone:PivotTo(CFrame.new(0, -6000, 0))
        clone.Parent = p23.D.Folder

        if p23.CueAt and p23.Created then
            table.insert(p23.Created, {
                Model = clone,
                At = p23.CueAt
            })
        end

        local t9 = {
            Jaw = 1,
            Model = clone,
            Root = Hitbox,
            Head = Head,
            Eyes = t7,
            Size = clone:GetExtentsSize(),
            CFrame = Hitbox.CFrame
        }
        local v32 = table.create(#v26)

        function t9.Pose(p25, p26) -- line: 190
            -- upvalues: v28 (ref), v26 (copy), v27 (copy), v29 (copy), t9 (copy), v32 (copy)
            t9.CFrame = p25
            t9.Jaw = p26 or t9.Jaw

            local v33 = if t9.Jaw <= 1 then 0.33161255787892263 * (1 - t9.Jaw) else -0.22689280275926285 * (t9.Jaw - 1) / 0.7

            for v34, _ in ipairs(v26) do
                local v35 = p25 * v27[v34]

                if v34 == v29 then
                    v35 *= CFrame.new(v28) * CFrame.Angles(v33, 0, 0) * CFrame.new(-v28)
                end

                v32[v34] = v35
            end

            workspace:BulkMoveTo(v26, v32, Enum.BulkMoveMode.FireCFrameChanged)
        end

        local v36 = Vector3.new(v31.Position.X, 0, v31.Position.Z)
        local v37 = if v36.Magnitude > 0.001 then v36.Unit else Vector3.new(0, 0, -1)
        local v38 = CFrame.lookAt(Vector3.new(0, 0, 0), v37, (Vector3.new(0, 1, 0)))

        function t9.Face(p27, p28, p29, p30) -- line: 208
            -- upvalues: v30 (ref), t9 (copy), v38 (copy)
            local v39 = p28 - p27

            if v39.Magnitude < 0.001 then
                v39 = Vector3.new(0, 0, -1)
            end

            local v40 = CFrame.lookAt(Vector3.new(0, 0, 0), v39.Unit, (Vector3.new(0, 1, 0))) * CFrame.Angles(0, 0, p30 or 0) * v38:Inverse()

            t9.Pose(CFrame.new(p27) * v40 * CFrame.new(-v30.Position), p29)
        end

        function t9.HeadPosition() -- line: 217
            -- upvalues: v30 (ref), t9 (copy)
            return (t9.CFrame * v30).Position
        end

        function t9.Rescale(p31) -- line: 222
            -- upvalues: v28 (ref), v30 (ref), clone (copy), v27 (copy)
            local Scale = clone:GetScale()

            if math.abs(p31 - Scale) < Scale * 0.02 then
                return
            end

            clone:ScaleTo(p31)

            local v42 = clone:GetScale() / Scale

            for v43, v44 in ipairs(v27) do
                v27[v43] = v44.Rotation + v44.Position * v42
            end

            v28 *= v42
            v30 = v30.Rotation + v30.Position * v42
        end

        function t9.EyeGlow(p32) -- line: 235
            -- upvalues: t7 (copy)
            for _, v45 in ipairs(t7) do
                v45.Transparency = p32
            end
        end

        return t9
    end

    warn("[Trailer] SunkenKingModel not found")

    return nil
end

function t1.Leviathan(p33, p34) -- line: 245
    -- upvalues: PrefabFolder (copy)
    local AdminAbuse = PrefabFolder.Get("AdminAbuse")
    local Models = AdminAbuse and AdminAbuse:FindFirstChild("Models")
    local CrownbreakerLeviathanModel = Models and Models:FindFirstChild("CrownbreakerLeviathanModel")

    if CrownbreakerLeviathanModel then
        local clone = CrownbreakerLeviathanModel:Clone()

        clone:ScaleTo(p34)

        local Hitbox = clone:FindFirstChild("Hitbox")
        local _CFrame = Hitbox.CFrame
        local t10 = {}
        local n2 = 1e999
        local n3 = (-1e999)

        for _, descendant in ipairs(clone:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false

                if descendant ~= Hitbox then
                    local v46 = _CFrame:ToObjectSpace(descendant.CFrame)

                    table.insert(t10, {
                        Part = descendant,
                        Relative = v46
                    })
                    n2 = math.min(n2, v46.Z)
                    n3 = math.max(n3, v46.Z)
                end
            end
        end

        Hitbox.Transparency = 1

        local t12 = {}
        local t13 = {}
        local t14 = {}

        for v47, v48 in ipairs(t10) do
            t12[v47] = v48.Part
            t14[v47] = v48.Relative.Z - n2
            t13[v47] = CFrame.new(v48.Relative.X, v48.Relative.Y, 0) * v48.Relative.Rotation
        end

        clone:PivotTo(CFrame.new(0, -7000, 0))
        clone.Parent = p33.D.Folder

        if p33.CueAt and p33.Created then
            table.insert(p33.Created, {
                Model = clone,
                At = p33.CueAt
            })
        end

        return {
            Model = clone,
            Length = n3 - n2,
            Head = clone:FindFirstChild("Head"),
            Pose = function(p35, p36, p37) -- Pose | line: 285
                -- upvalues: Hitbox (copy), t12 (copy), t13 (copy), t14 (copy)
                local v49 = table.create(#t12)
                local t17 = {}

                for v50, v51 in ipairs(t14) do
                    local v52 = p36 - v51
                    local v54 = math.floor(v52 * 2)
                    local v55 = t17[v54]

                    if not v55 then
                        local v56 = p35.At(v52)
                        local v57 = p35.At(v52 + 2) - p35.At(v52 - 2)

                        if v57.Magnitude < 0.001 then
                            v57 = Vector3.new(0, 0, -1)
                        end

                        local Unit = v57.Unit
                        local v58 = Unit:Cross(p37)

                        if v58.Magnitude < 0.001 then
                            v58 = Vector3.new(1, 0, 0)
                        end

                        v55 = CFrame.fromMatrix(v56, v58.Unit, v58.Unit:Cross(Unit), -Unit)
                        t17[v54] = v55
                    end

                    v49[v50] = v55 * t13[v50]
                end

                workspace:BulkMoveTo(t12, v49, Enum.BulkMoveMode.FireCFrameChanged)
                Hitbox.CFrame = v49[1] or Hitbox.CFrame
            end
        }
    end

    warn("[Trailer] CrownbreakerLeviathanModel not found")

    return nil
end

function t1.Obstacle(p38, p39, p40, p41) -- line: 314
    -- upvalues: Kit (copy), PrefabFolder (copy)
    local Obstacle = PrefabFolder.Get("Obstacle")
    local v59 = Obstacle and Obstacle:FindFirstChild(p39)

    if v59 then
        local v60 = Kit.prop(v59, nil)

        if p41 and p41 ~= 1 and v60:IsA("Model") then
            v60:ScaleTo(p41)
        end

        for _, descendant in ipairs(v60:GetDescendants()) do
            if descendant:IsA("BasePart") and (descendant.Name == "Bounce" or descendant.Name == "Knock" or descendant.Name == "Hitbox") then
                descendant.Transparency = 1
            end
        end

        v60:PivotTo(p40)
        v60.Parent = p38.D.Folder

        if p38.CueAt and p38.Created then
            table.insert(p38.Created, {
                Model = v60,
                At = p38.CueAt
            })
        end

        return v60
    end

    warn(string.format("[Trailer] obstacle %s not found", p39))

    return nil
end

function t1.World(p42, p43, p44) -- line: 337
    -- upvalues: Stage (copy), WorldFolder (copy)
    local v61 = WorldFolder.Prefab(p43)
    local Map = v61 and v61:FindFirstChild("Map")

    if Map then
        local v62 = Stage.Build(Map, p44, p42.D.Folder)
        local v63 = Stage.SeaLevel() or 15.55

        return v62, (Stage.Sea(Vector3.new(p44.X + -1297, v63, p44.Z + -400), v62))
    end

    warn(string.format("[Trailer] world %s has no Map", p43))

    return nil
end

function t1.WideSea(p45, p46) -- line: 361
    -- upvalues: RunService (copy), Stage (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = "WideSea"
    Folder.Parent = p45.D.Folder
    task.spawn(function() -- line: 365
        -- upvalues: p46 (copy), Folder (copy), RunService (copy), Stage (copy)
        local n4 = 0

        for i = 2048, p46, -2048 do
            for j = -12, 12 do
                if j ~= 0 then
                    if not Folder.Parent then
                        return
                    end

                    Stage.Sea(Vector3.new(j * 2048 + -1297, 0, i), Folder)
                    n4 += 1

                    if n4 % 12 == 0 then
                        RunService.Heartbeat:Wait()
                    end
                end
            end
        end
    end)

    return Folder
end

return t1
