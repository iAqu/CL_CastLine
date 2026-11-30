-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PrefabFolder = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder)
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local Sequence = require(ReplicatedStorage.Shared.Modules.VFX.Procedural).Sequence
local t1 = {
    (Vector3.new(-70, -220, -30)),
    (Vector3.new(-30, -70, -8)),
    (Vector3.new(0, 0, 0)),
    (Vector3.new(18, 50, 6)),
    (Vector3.new(55, 82, 12)),
    (Vector3.new(100, 60, 8)),
    (Vector3.new(130, 0, -4)),
    (Vector3.new(150, -80, -14)),
    (Vector3.new(165, -220, -26))
}
local v1 = Color3.fromRGB(214, 244, 255)
local v2 = Color3.fromRGB(236, 250, 255)

local function toWorld(p1, p2) -- line: 65
    return p1 + Vector3.new(1, 0, 0) * p2.X + Vector3.new(0, 1, 0) * p2.Y - Vector3.new(0, 0, -1) * p2.Z
end

local function catmull(p3, p4, p5, p6, p7) -- line: 69
    local v3 = p7 * p7
    local v4 = p7 * p7 * p7

    return (p4 * 2 + (p5 - p3) * p7 + (p3 * 2 - p4 * 5 + p5 * 4 - p6) * v3 + (p4 * 3 - p3 - p5 * 3 + p6) * v4) * 0.5
end

local function buildPath(p8) -- line: 74
    local t2 = {
        p8[1]
    }
    local t3 = {
        0
    }

    for i = 1, #p8 - 1 do
        local v5 = p8[math.max(i - 1, 1)]
        local v6 = p8[i]
        local v7 = p8[i + 1]
        local v8 = #p8
        local v9 = p8[math.min(i + 2, v8)]

        for j = 1, 60 do
            local v10 = j / 60
            local v11 = v10 * v10
            local v12 = v10 * v10 * v10
            local v13 = (v6 * 2 + (v7 - v5) * v10 + (v5 * 2 - v6 * 5 + v7 * 4 - v9) * v11 + (v6 * 3 - v5 - v7 * 3 + v9) * v12) * 0.5

            table.insert(t3, t3[#t3] + (v13 - t2[#t2]).Magnitude)
            table.insert(t2, v13)
        end
    end

    local t4 = {
        Samples = t2,
        Lengths = t3,
        Total = t3[#t3]
    }

    function t4.At(p9) -- line: 90
        -- upvalues: t2 (copy), t3 (copy), t4 (copy)
        local v15 = math.clamp(p9, 0, t4.Total)
        local v16 = 1
        local v17 = #t3

        while v17 - v16 > 1 do
            local v18 = (v16 + v17) // 2

            if t3[v18] <= v15 then
                v16 = v18
            else
                v17 = v18
            end
        end

        local v19 = t3[v17] - t3[v16]
        local v20 = if v19 > 0 then (v15 - t3[v16]) / v19 else 0

        return t2[v16]:Lerp(t2[v17], v20)
    end

    return t4
end

local function buildFish(p10) -- line: 111
    -- upvalues: PrefabFolder (copy)
    local AdminAbuse = PrefabFolder.Get("AdminAbuse")
    local Models = AdminAbuse and AdminAbuse:FindFirstChild("Models")
    local CrownbreakerLeviathanModel = Models and Models:FindFirstChild("CrownbreakerLeviathanModel")

    if CrownbreakerLeviathanModel then
        local clone = CrownbreakerLeviathanModel:Clone()

        clone:ScaleTo(1.6)

        local Hitbox = clone:FindFirstChild("Hitbox")
        local _CFrame = Hitbox.CFrame
        local t5 = {}
        local n1 = 1e999
        local n2 = (-1e999)

        for _, descendant in ipairs(clone:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false

                if descendant ~= Hitbox then
                    local v21 = _CFrame:ToObjectSpace(descendant.CFrame)

                    table.insert(t5, {
                        Part = descendant,
                        Relative = v21
                    })
                    n1 = math.min(n1, v21.Z)
                    n2 = math.max(n2, v21.Z)
                end
            end
        end

        Hitbox.Transparency = 1

        local t7 = {}
        local t8 = {}
        local t9 = {}

        for v22, v23 in ipairs(t5) do
            local Relative = v23.Relative

            t7[v22] = v23.Part
            t9[v22] = Relative.Z - n1
            t8[v22] = CFrame.new(Relative.X, Relative.Y, 0) * Relative.Rotation
        end

        local Head = clone:FindFirstChild("Head")
        local Attachment = Instance.new("Attachment")

        Attachment.Name = "Mouth"

        if Head then
            Attachment.Position = Vector3.new(0, 0, -Head.Size.Z * 0.45)
            Attachment.Parent = Head
        end

        clone.Parent = p10.Folder

        return {
            Model = clone,
            Hitbox = Hitbox,
            Parts = t7,
            Offsets = t8,
            Behinds = t9,
            Length = n2 - n1,
            Head = Head,
            Mouth = Attachment
        }
    end

    warn("[Cutscene] CrownbreakerLeviathanModel not found")

    return nil
end

local function poseFish(p11, p12, p13, p14) -- line: 172
    local v25 = table.create(#p11.Parts)
    local t10 = {}

    for v26, v27 in ipairs(p11.Behinds) do
        local v28 = p14 - v27
        local v30 = math.floor(v28 * 2)
        local v31 = t10[v30]

        if not v31 then
            local v32 = p12.At(v28)
            local v33 = p12.At(v28 + 2) - p12.At(v28 - 2)

            if v33.Magnitude < 0.001 then
                v33 = Vector3.new(1, 0, 0)
            end

            local Unit = v33.Unit

            v31 = CFrame.lookAt(v32, v32 + Unit, p13:Cross(Unit))
            t10[v30] = v31
        end

        v25[v26] = v31 * p11.Offsets[v26]
    end

    workspace:BulkMoveTo(p11.Parts, v25, Enum.BulkMoveMode.FireCFrameChanged)
    p11.Hitbox.CFrame = v25[1] or p11.Hitbox.CFrame
end

local function splash(p15, p16, p17) -- line: 195
    -- upvalues: Sequence (copy), v1 (copy), v2 (copy)
    local v34 = p15:Anchor(p16, 6)
    local v36 = p15:Emitter(v34, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.25,
        Drag = 0.6,
        Color = ColorSequence.new(v2, v1),
        Lifetime = NumberRange.new(1.1, 1.9),
        Speed = NumberRange.new(p17 * 40, p17 * 75),
        SpreadAngle = Vector2.new(14, 14),
        Acceleration = Vector3.new(0, p17 * -45, 0),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-40, 40),
        Size = Sequence({
            {
                0,
                p17 * 5
            },
            {
                1,
                p17 * 15
            }
        }),
        Transparency = Sequence({
            { 0, 0.35 },
            { 0.7, 0.6 },
            { 1, 1 }
        })
    })
    local v38 = p15:Emitter(v34, {
        Texture = "rbxassetid://16865903588",
        LightEmission = 0.3,
        Color = ColorSequence.new(Color3.new(1, 1, 1), v1),
        Lifetime = NumberRange.new(1.3, 2.3),
        Speed = NumberRange.new(p17 * 40, p17 * 90),
        SpreadAngle = Vector2.new(38, 38),
        Acceleration = Vector3.new(0, p17 * -90, 0),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            {
                0,
                p17 * 1.3
            },
            {
                1,
                p17 * 0.5
            }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 0.8, 0.3 },
            { 1, 1 }
        })
    })
    local v39 = p15:Emitter(v34, {
        Texture = "rbxassetid://10176632695",
        Color = ColorSequence.new(v2),
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Lifetime = NumberRange.new(1.6),
        Size = Sequence({
            {
                0,
                p17 * 6
            },
            {
                1,
                p17 * 55
            }
        }),
        Transparency = Sequence({
            { 0, 0.15 },
            { 1, 1 }
        })
    })
    local v40 = p15:Emitter(v34, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        Drag = 1,
        Color = ColorSequence.new(v2),
        Lifetime = NumberRange.new(2.5, 3.6),
        Speed = NumberRange.new(p17 * 6, p17 * 14),
        SpreadAngle = Vector2.new(180, 180),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            {
                0,
                p17 * 16
            },
            {
                1,
                p17 * 40
            }
        }),
        Transparency = Sequence({
            { 0, 0.55 },
            { 1, 1 }
        })
    })

    v36:Emit((math.max(4, (math.floor(p17 * 34)))))
    v38:Emit((math.max(8, (math.floor(p17 * 110)))))
    v39:Emit(1)
    v40:Emit((math.max(2, (math.floor(p17 * 9)))))
    task.delay(0.14, function() -- line: 248
        -- upvalues: p17 (copy), v36 (copy), v39 (copy)
        if v39.Parent then
            v39:Emit(1)
            v36:Emit((math.max(2, (math.floor(p17 * 16)))))
        end
    end)
end

local function ripple(p18, p19, p20) -- line: 256
    -- upvalues: Sequence (copy), v2 (copy)
    p18:Emitter(p18:Anchor(p19 + Vector3.new(0, 0.05, 0), 3), {
        Texture = "rbxassetid://10176632695",
        Color = ColorSequence.new(v2),
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Lifetime = NumberRange.new(1.1),
        Size = Sequence({
            {
                0,
                p20 * 0.6
            },
            {
                1,
                p20 * 6
            }
        }),
        Transparency = Sequence({
            { 0, 0.3 },
            { 1, 1 }
        })
    }):Emit(1)
end

local function makeBobber(p21) -- line: 271
    local function ball(p22, p23) -- line: 272
        -- upvalues: p21 (copy)
        local Part = Instance.new("Part")

        Part.Shape = Enum.PartType.Ball
        Part.Size = Vector3.new(1, 1, 1) * p23
        Part.Color = p22
        Part.Material = Enum.Material.SmoothPlastic
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Parent = p21.Folder

        return Part
    end

    local v49 = Color3.fromRGB(226, 44, 44)
    local Part = Instance.new("Part")

    Part.Shape = Enum.PartType.Ball
    Part.Size = Vector3.new(0.9, 0.9, 0.9)
    Part.Color = v49
    Part.Material = Enum.Material.SmoothPlastic
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Parent = p21.Folder

    local v50 = Color3.fromRGB(245, 245, 245)
    local Part2 = Instance.new("Part")

    Part2.Shape = Enum.PartType.Ball
    Part2.Size = Vector3.new(0.86, 0.86, 0.86)
    Part2.Color = v50
    Part2.Material = Enum.Material.SmoothPlastic
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Transparency = 1
    Part2.Parent = p21.Folder

    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, 0.35, 0)
    Attachment.Parent = Part

    local t13 = {
        Position = Vector3.new(0, 0, 0),
        Attachment = Attachment
    }

    function t13.Place(p24) -- line: 294
        -- upvalues: Part (copy), Part2 (copy), t13 (copy)
        t13.Position = p24
        Part.CFrame = CFrame.new(p24)
        Part2.CFrame = CFrame.new(p24 - Vector3.new(0, 0.32, 0))
    end

    function t13.Show(p25) -- line: 299
        -- upvalues: Part (copy), Part2 (copy)
        Part.Transparency = p25 and 0 or 1
        Part2.Transparency = p25 and 0 or 1
    end

    return t13
end

local function lerpShot(p26, p27, p28, p29, p30, p31, p32) -- line: 306
    -- upvalues: Smoothstep (copy)
    return function(p33) -- line: 307
        -- upvalues: p26 (copy), p27 (copy), p28 (copy), p29 (copy), p30 (copy), p31 (copy), p32 (copy), Smoothstep (copy)
        local v51 = Smoothstep(p33 / p30)

        return CFrame.lookAt(p26:Lerp(p27, v51), p28:Lerp(p29, v51)), p31 + (p32 - p31) * v51
    end
end

return function(p34) -- line: 313
    -- upvalues: PrefabFolder (copy), Smoothstep (copy), Sequence (copy), t1 (copy), v1 (copy), v2 (copy), buildPath (copy), buildFish (copy), poseFish (copy), splash (copy), ripple (copy), makeBobber (copy)
    local v52 = p34:CloneRig(CFrame.lookAt(Vector3.new(-1244, 17.29, 89), (Vector3.new(-1244, 17.29, 88))))

    if not v52 then
        warn("[Cutscene] could not clone the player's character")

        return
    end

    local Rod = PrefabFolder.Get("Rod")

    Rod = Rod and (Rod:FindFirstChild("Bronze Rod") or Rod:FindFirstChildWhichIsA("Tool"))

    local _, v53 = p34:AttachRod(v52, Rod)

    if not v53 then
        local Attachment = Instance.new("Attachment")

        v53 = Attachment
        Attachment.Parent = v52.Model:FindFirstChild("RightHand") or v52.Root
    end

    local function anim(p35) -- line: 328
        -- upvalues: p34 (copy), v52 (copy)
        return p34:LoadAnim(v52.Animator, p35)
    end

    local v54 = p34:LoadAnim(v52.Animator, "Rod Idle")
    local v55 = p34:LoadAnim(v52.Animator, "Rod Throw (Idle To Hold)")
    local v56 = p34:LoadAnim(v52.Animator, "Rod Throw (Hold)")
    local v57 = p34:LoadAnim(v52.Animator, "Rod Throw (Hold To Throw)")

    local function head(p36, p37, p38, p39, p40) -- line: 336
        -- upvalues: p34 (copy), v52 (copy)
        p34:Pose(v52.Neck, p36, p37, p38, p39, p40)
    end

    local function waist(p41, p42, p43, p44, p45) -- line: 339
        -- upvalues: p34 (copy), v52 (copy)
        p34:Pose(v52.Waist, p41, p42, p43, p44, p45)
    end

    local v58 = makeBobber(p34)

    v58.Place(v53.WorldPosition)

    local Beam = Instance.new("Beam")

    Beam.Attachment0 = v53
    Beam.Attachment1 = v58.Attachment
    Beam.Width0 = 0.07
    Beam.Width1 = 0.07
    Beam.FaceCamera = true
    Beam.Segments = 2
    Beam.Color = ColorSequence.new(Color3.fromRGB(240, 240, 240))
    Beam.Transparency = NumberSequence.new(0.15)
    Beam.LightEmission = 0.2
    Beam.Enabled = false
    Beam.Parent = p34.Folder

    local v59 = "Hidden"
    local n3 = 0
    local v60 = Vector3.new(0, 0, 0)
    local n4 = 0

    p34:OnStep(function() -- line: 362
        -- upvalues: v58 (copy), v59 (ref), n3 (ref), v60 (ref), n4 (ref)
        local elapsed = os.clock()

        if v59 == "Flight" then
            local v62 = math.clamp((elapsed - n3) / 1.15, 0, 1)

            v58.Place(v60:Lerp(Vector3.new(-1244, 15.57, 43), v62) + Vector3.new(0, 1, 0) * (v62 * 56 * (1 - v62) + v62 * 0.12))
        elseif v59 == "Float" then
            v58.Place(Vector3.new(-1244, 15.57, 43) + Vector3.new(0, 1, 0) * (math.sin(elapsed * 2.4) * 0.1 + 0.12))
        elseif v59 == "Bite" then
            local v64 = elapsed - n4
            local n5 = 0

            for _, v65 in ipairs({
                    { 0.35, 0.3, 0.28 },
                    { 0.9, 0.25, 0.22 },
                    { 1.4, 0.55, 0.3 }
                }) do
                local v66 = (v64 - v65[1]) / v65[3]

                if v66 > 0 and v66 < 1 then
                    n5 -= v65[2] * math.sin(v66 * 3.141592653589793)
                end
            end

            if v64 > 1.95 then
                n5 -= math.min((v64 - 1.95) * 7, 3)
            end

            local v73 = Vector3.new(1, 0, 0) * math.sin(v64 * 31) * 0.06 * math.clamp(-n5, 0, 1)

            v58.Place(Vector3.new(-1244, 15.57, 43) + Vector3.new(0, 1, 0) * (n5 + 0.12 + math.sin(elapsed * 2.4) * 0.05) + v73)
        end
    end)
    p34.FadeFrame.BackgroundTransparency = 0
    p34:Letterbox(true, 0.01)
    p34:Play(v54, 0, 1, true)

    local n6 = 3.2
    local v76 = Vector3.new(-1268, 22.29, 59)
    local v77 = Vector3.new(-1260, 21.29, 67)
    local v78 = Vector3.new(-1244, 20.29, 89)
    local v79 = Vector3.new(-1244, 20.79, 89)
    local n7 = 45
    local n8 = 42

    p34:Shot(function(p46) -- line: 307
        -- upvalues: n6 (copy), v76 (copy), v77 (copy), v78 (copy), v79 (copy), n7 (copy), n8 (copy), Smoothstep (copy)
        local v80 = Smoothstep(p46 / n6)

        return CFrame.lookAt(v76:Lerp(v77, v80), v78:Lerp(v79, v80)), n7 + (n8 - n7) * v80
    end)
    p34:Fade(1, 1.2)
    p34:Wait(3.2)

    local v81 = Vector3.new(-1244, 20.29, 64)

    p34:Shot(function(p47, p48) -- line: 404
        -- upvalues: v52 (copy), v58 (copy), v59 (ref), v81 (ref), Smoothstep (copy)
        local v82 = if v59 == "Hidden" then Vector3.new(-1244, 20.29, 64) else v58.Position

        v81 = v81:Lerp(v82, 1 - math.exp(-3.5 * p48))

        local v85 = v52.Root.Position + Vector3.new(4, 0, 0) + Vector3.new(0, 2.6, 0) - Vector3.new(0, 0, -11)

        return CFrame.lookAt(v85, v81), 55 - 5 * Smoothstep(p47 / 3)
    end)

    local v86 = true
    local v87 = p34:Play(v55, 0.12, 1, false)

    if v87 then
        v87.Stopped:Once(function() -- line: 413
            -- upvalues: p34 (copy), v56 (copy), v86 (ref)
            if v86 then
                p34:Play(v56, 0.15, 1, true)
            end
        end)
    end

    p34:Wait(1.1)
    v86 = false

    if v56 then
        v56:Stop(0.08)
    end

    p34:Play(v57, 0.08, 1, false)
    p34:Sound("Throw", 1, nil)
    task.delay(1.3333, function() -- line: 426
        -- upvalues: p34 (copy), v54 (copy)
        p34:Play(v54, 0.25, 1, true)
    end)
    p34:Wait(0.1833)
    v60 = v53.WorldPosition
    n3 = os.clock()
    v59 = "Flight"
    v58.Show(true)
    Beam.Enabled = true
    p34:Wait(1.15)
    v59 = "Float"
    splash(p34, Vector3.new(-1244, 15.57, 43), 0.1)
    ripple(p34, Vector3.new(-1244, 15.57, 43), 1.2)
    p34:Sound("CastImpact", 1.1, nil)
    p34:Wait(0.35)

    local n9 = 3
    local v88 = Vector3.new(-1258, 20.29, 91)
    local v89 = Vector3.new(-1258, 20.69, 87)
    local v90 = Vector3.new(-1244, 19.29, 75)
    local v91 = Vector3.new(-1244, 19.29, 73)
    local n10 = 50
    local n11 = 47

    p34:Shot(function(p49) -- line: 307
        -- upvalues: n9 (copy), v88 (copy), v89 (copy), v90 (copy), v91 (copy), n10 (copy), n11 (copy), Smoothstep (copy)
        local v92 = Smoothstep(p49 / n9)

        return CFrame.lookAt(v88:Lerp(v89, v92), v90:Lerp(v91, v92)), n10 + (n11 - n10) * v92
    end)
    task.delay(1.4, function() -- line: 452
        -- upvalues: p34 (copy), ripple (copy)
        ripple(p34, Vector3.new(-1244, 15.57, 43), 0.8)
    end)
    p34:Wait(3)
    p34:Shot(function(p50) -- line: 458
        -- upvalues: v52 (copy), Smoothstep (copy)
        local Position = v52.Head and v52.Head.Position or v52.Root.Position + Vector3.new(0, 1.5, 0)
        local v93 = Position + (Vector3.new(0, 0, -1) * (8 - 1.2 * Smoothstep(p50 / 2.8)) + Vector3.new(-3.2, -0, -0, -0) + Vector3.new(-0, -0.6, -0, -0))

        return CFrame.lookAt(v93, Position + Vector3.new(-0, -0.2, -0, -0)), 40
    end)
    p34:Pose(v52.Neck, 0.05, 0.75, 0, 0.9, nil)
    task.delay(0.95, function() -- line: 466
        -- upvalues: p34 (copy), v52 (copy)
        p34:Pose(v52.Neck, 0, -0.6, 0.05, 1, nil)
    end)
    task.delay(2, function() -- line: 469
        -- upvalues: p34 (copy), v52 (copy)
        p34:Pose(v52.Neck, 0.35, 0, 0.1, 0.6, nil)
        p34:Pose(v52.Waist, 0.1, 0, 0, 0.6, nil)
    end)
    p34:Wait(2.8)
    p34:Pose(v52.Neck, -0.4, 0.15, 0.22, 0.9, nil)
    p34:Pose(v52.Waist, -0.12, 0, 0, 0.9, nil)

    local v94 = Vector3.new(-1244, 15.57, 43)

    p34:Shot(function(p51, p52) -- line: 479
        -- upvalues: v58 (copy), v94 (ref), Smoothstep (copy)
        v94 = v94:Lerp(v58.Position, 1 - math.exp(-8 * p52))

        return CFrame.lookAt(Vector3.new(-1247.5, 16.97, 49), v94 + Vector3.new(0, 0.3, 0)), 38 - 5 * Smoothstep(p51 / 2.4)
    end)

    local v97 = p34:Emitter(p34:Anchor((Vector3.new(-1244, 15.2699995, 43))), {
        Texture = "rbxassetid://77024587778878",
        Rate = 14,
        Color = ColorSequence.new(v2),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(2, 5),
        SpreadAngle = Vector2.new(35, 35),
        Size = NumberSequence.new(0.35),
        Transparency = Sequence({
            { 0, 0.2 },
            { 1, 1 }
        })
    })

    v59 = "Bite"
    n4 = os.clock()
    v97.Enabled = true
    p34:Sound("KrakenRumble", 1, nil)

    for _, v98 in ipairs({ 0.35, 0.9, 1.4, 1.95 }) do
        task.delay(v98, function() -- line: 500
            -- upvalues: p34 (copy), v98 (copy), ripple (copy)
            ripple(p34, Vector3.new(-1244, 15.57, 43), 1 + v98 * 0.4)
            p34:Shake(0.004 + v98 * 0.002, 4)
        end)
    end

    p34:Wait(2.4)
    v58.Show(false)
    p34:Shot(function(p53) -- line: 509
        -- upvalues: v52 (copy), Smoothstep (copy)
        local Position = v52.Head and v52.Head.Position or v52.Root.Position + Vector3.new(0, 1.5, 0)
        local v99 = Position + Vector3.new(0, 0, -1) * (3.2 - 0.7 * Smoothstep(p53 / 0.75)) + Vector3.new(0, 0.1, 0)

        return CFrame.lookAt(v99, Position), 32
    end)

    local Back = Enum.EasingStyle.Back

    p34:Pose(v52.Neck, -0.12, 0, 0, 0.14, Back)
    p34:Pose(v52.Waist, 0, 0, 0, 0.2, nil)
    p34:Punch(0.08, 6, 0.4)
    p34:Wait(0.75)

    local n12 = 1
    local v100 = Vector3.new(-1254, 21.29, 86)
    local v101 = Vector3.new(-1255.5, 20.890001, 87)
    local v102 = Vector3.new(-1244, 21.29, 79)
    local v103 = Vector3.new(-1244, 23.29, 75)
    local n13 = 55
    local n14 = 60

    p34:Shot(function(p54) -- line: 307
        -- upvalues: n12 (copy), v100 (copy), v101 (copy), v102 (copy), v103 (copy), n13 (copy), n14 (copy), Smoothstep (copy)
        local v104 = Smoothstep(p54 / n12)

        return CFrame.lookAt(v100:Lerp(v101, v104), v102:Lerp(v103, v104)), n13 + (n14 - n13) * v104
    end)

    local v105 = p34:Play(v55, 0.06, 1.7, false)

    if v105 then
        v105.Stopped:Once(function() -- line: 531
            -- upvalues: p34 (copy), v56 (copy)
            p34:Play(v56, 0.12, 1, true)
        end)
    end

    local Back2 = Enum.EasingStyle.Back

    p34:Pose(v52.Waist, 0.22, 0, 0, 0.35, Back2)
    p34:Pose(v52.Neck, 0.05, 0, 0, 0.35, nil)
    p34:Sound("Reel", 1, nil)
    v97.Rate = 90
    v97.Speed = NumberRange.new(6, 14)
    v97.Size = NumberSequence.new(0.9)
    p34:Shake(0.012, 1.5)
    task.delay(0.2, function() -- line: 542
        -- upvalues: p34 (copy), ripple (copy)
        ripple(p34, Vector3.new(-1244, 15.57, 43), 4)
    end)
    task.delay(0.55, function() -- line: 545
        -- upvalues: p34 (copy), ripple (copy)
        ripple(p34, Vector3.new(-1244, 15.57, 43), 7)
    end)

    local v106 = buildFish(p34)

    if not v106 then
        p34:Wait(1)

        return
    end

    local t14 = {}

    for v107, v108 in ipairs(t1) do
        t14[v107] = Vector3.new(-1244, 15.57, 43) + Vector3.new(1, 0, 0) * v108.X + Vector3.new(0, 1, 0) * v108.Y - Vector3.new(0, 0, -1) * v108.Z
    end

    local v109 = buildPath(t14)
    local Unit = (Vector3.new(1, 0, 0)):Cross((Vector3.new(0, 1, 0))).Unit
    local n15 = 0
    local n16 = (-1e999)
    local v111, v112
    local n17 = (-1e999)

    for i = 2, #v109.Samples do
        local v113 = v109.Samples[i - 1]
        local v114 = v109.Samples[i]

        if not v111 and v113.Y < 15.57 and v114.Y >= 15.57 then
            v111 = v109.Lengths[i]
        elseif v111 and not v112 and v113.Y >= 15.57 and v114.Y < 15.57 then
            v112 = v109.Lengths[i]
        end

        if n17 < v114.Y then
            local Y = v114.Y

            n17 = Y
            n16 = Y
            n15 = v109.Lengths[i]
        end
    end

    local v115 = v111 or 0
    local v116 = v112 or v109.Total
    local v117 = v115 - 55
    local v118 = v117

    poseFish(v106, v109, Unit, v117)
    p34:Wait(1)

    local v119 = false
    local v120 = false
    local v121 = false
    local n18 = 0
    local v122 = Vector3.new(-1244, 35.57, 43)
    local elapsed = os.clock()
    local t15 = {}

    for _, v123 in ipairs({ v115, v116 }) do
        table.insert(t15, {
            Distance = v123,
            Emitter = p34:Emitter(p34:Anchor(v109.At(v123)), {
                Texture = "rbxasset://textures/particles/smoke_main.dds",
                LightEmission = 0.2,
                Acceleration = Vector3.new(0, -30, 0),
                Rate = 60,
                Color = ColorSequence.new(v2, v1),
                Lifetime = NumberRange.new(0.8, 1.4),
                Speed = NumberRange.new(14, 30),
                SpreadAngle = Vector2.new(50, 50),
                Rotation = NumberRange.new(0, 360),
                Size = Sequence({
                    { 0, 5 },
                    { 1, 12 }
                }),
                Transparency = Sequence({
                    { 0, 0.45 },
                    { 1, 1 }
                })
            })
        })
    end

    local v124

    p34:OnStep(function(_, p56) -- line: 610
        -- upvalues: p34 (copy), v52 (copy), Beam (copy), v97 (copy), v106 (copy), v109 (copy), Unit (copy), n15 (ref), n16 (ref), v115 (copy), v116 (copy), v118 (ref), v119 (ref), v120 (ref), v121 (ref), n18 (ref), t15 (copy), v124 (ref), poseFish (copy), splash (copy)
        local v126 = math.clamp((v109.At(v118).Y - 15.57) / (n16 - 15.57), 0, 1)
        local v127 = (1 - v126 * 0.65 * v126) * 150
        local v129 = v118

        v118 = math.min(v129 + v127 * p56, v109.Total + v106.Length)
        poseFish(v106, v109, Unit, v118)

        for _, v131 in ipairs(t15) do
            local Emitter = v131.Emitter

            if v118 >= v131.Distance then
                Emitter.Enabled = v118 - v106.Length <= v131.Distance
            else
                Emitter.Enabled = false
            end
        end

        if not v119 and v118 >= v115 then
            v119 = true
            Beam.Attachment1 = v106.Mouth
            v97.Enabled = false
            splash(p34, Vector3.new(-1244, 15.57, 43), 1)
            p34:Shake(0.035, 1.6)
            p34:Punch(0.25, 14, 0.8)
            p34:Sound("KrakenBreach", 1, nil)
            p34:Sound("CastImpact", 0.42, 2.6)
            p34:Pose(v52.Neck, 0.45, 0, 0, 1.2, nil)
            p34:Pose(v52.Waist, 0.3, 0, 0, 1.2, nil)
        end

        local v134 = not v120

        v134 = v134 and v118 >= n15 - 35

        if v134 then
            v120 = true
            p34:RampTimeScale(0.1, 0.35)
            p34:Sound("KrakenFar", 0.66, 1.15)
            v124 = p34:Title("CROWNBREAKER LEVIATHAN", "EXCLUSIVE CATCH", nil, {
                Slam = true
            })
            task.delay(2.95, function() -- line: 639
                -- upvalues: p34 (copy)
                p34:RampTimeScale(1, 0.5)
            end)
        end

        if v121 or not (v118 >= v116) then
            return
        end

        v121 = true
        n18 = os.clock()
        splash(p34, v109.At(v116), 1.3)
        p34:Shake(0.03, 1.4)
        p34:Punch(0.15, 10, 0.7)
        p34:Sound("CastImpact", 0.4, 2.8)
        Beam.Enabled = false

        if v124 then
            v124(0.8)
        end
    end)
    p34:Shot(function(p57, p58) -- line: 658
        -- upvalues: v52 (copy), v106 (copy), v109 (copy), v118 (ref), v119 (ref), v120 (ref), v122 (ref), elapsed (copy), Smoothstep (copy)
        local Position = v106.Head and v106.Head.Position or v109.At(v118)
        local Position2 = v52.Head and v52.Head.Position or v52.Root.Position
        local v136 = if v119 then Position2:Lerp(Position, 0.6) else Vector3.new(-1244, 27.57, 43)

        v122 = v122:Lerp(v136, 1 - math.exp(-3 * p58))

        local v139 = Smoothstep((os.clock() - elapsed) / 6)
        local v140 = Vector3.new(-1244, 17.29, 89) + Vector3.new(1, 0, 0) * (-14 + 6 * v139) + Vector3.new(0, 1, 0) * (18 + 4 * v139) - Vector3.new(0, 0, -32)
        local v141 = 66 - (if v120 then 8 * Smoothstep(p57 / 4) else 0)

        return CFrame.lookAt(v140, v122), v141
    end)

    local v142 = os.clock() + 20

    while not v121 and os.clock() < v142 do
        task.wait()
    end

    p34:Wait(1.6 - (os.clock() - n18))
    p34:Fade(0, 0.9).Completed:Wait()
    p34:Wait(0.3)
end
