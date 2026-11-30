-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local FXSprites = require(ReplicatedStorage.Shared.Modules.VFX.FXSprites)
local Sequence = require(ReplicatedStorage.Shared.Modules.VFX.Procedural).Sequence
local t1 = {}
local v1 = Color3.fromRGB(226, 238, 246)
local v2 = Color3.fromRGB(255, 206, 110)
local v3 = Color3.fromRGB(255, 220, 140)

local function emitter(p1, p2) -- line: 34
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)

    for v4, v5 in pairs(p2) do
        ParticleEmitter[v4] = v5
    end

    ParticleEmitter.Parent = p1

    return ParticleEmitter
end

function t1.Init(p3) -- line: 48
    -- upvalues: ReplicatedStorage (copy)
    p3.TideWagon = false
    p3.TideInWorld = false
    p3.TideCFrame = false
    p3.TideSize = false
    p3.TidePresent = nil
    p3.TideFlipAt = 0
    task.spawn(function() -- line: 56
        -- upvalues: p3 (copy)
        while true do
            p3:PollSchedule()
            task.wait(1)
        end
    end)
    task.spawn(function() -- line: 62
        -- upvalues: p3 (copy), ReplicatedStorage (copy)
        local Assets = ReplicatedStorage:WaitForChild("Prefabs"):WaitForChild("Assets")
        local v6 = os.clock() + 120
        local v7

        repeat
            v7 = Assets:FindFirstChild("World_1_Island_Merchant") or workspace:FindFirstChild("World_1_Island_Merchant", true)

            if not v7 then
                task.wait(1)
            end
        until v7 or v6 < os.clock()

        if not (v7 and v7:IsA("Model")) then
            return
        end

        p3.TideWagon = v7
        p3.TideInWorld = v7:IsDescendantOf(workspace)

        if p3.TideInWorld then
            local BoundingBox, BoundingBox2 = v7:GetBoundingBox()

            p3.TideCFrame = BoundingBox
            p3.TideSize = BoundingBox2
        end

        v7.AncestryChanged:Connect(function() -- line: 82
            -- upvalues: p3 (copy)
            p3:OnMoved()
        end)
    end)
end

function t1.Present(p4) -- line: 88
    -- upvalues: Time (copy)
    return p4.Config.MerchantConfig.Window(Time.Now()).Present == true
end

function t1.PollSchedule(p5) -- line: 92
    local v8 = p5:Present()

    if v8 and p5.TidePresent == false then
        p5.TideFlipAt = os.clock()
    end

    p5.TidePresent = v8
end

function t1.OnMoved(p6) -- line: 102
    local TideWagon = p6.TideWagon

    if TideWagon then
        local v9 = TideWagon:IsDescendantOf(workspace)

        if v9 ~= p6.TideInWorld then
            p6.TideInWorld = v9

            if v9 then
                local BoundingBox, BoundingBox2 = TideWagon:GetBoundingBox()

                p6.TideCFrame = BoundingBox
                p6.TideSize = BoundingBox2

                local v10 = p6.TidePresent == false or os.clock() - p6.TideFlipAt < 4

                p6:PollSchedule()

                if v10 then
                    p6:Arrive(p6.TideCFrame, p6.TideSize)
                end
            elseif p6.TideCFrame and not p6:Present() then
                p6:Depart(p6.TideCFrame, p6.TideSize)
            end
        end
    end
end

function t1.Host(_, p8, p9) -- line: 126
    local Part = Instance.new("Part")

    Part.Name = "MerchantTide"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(p9.X * 1.1, math.max(p9.Y * 0.35, 1), p9.Z * 1.1)
    Part.CFrame = p8 * CFrame.new(0, -p9.Y * 0.32, 0)
    Part.Parent = workspace

    return Part
end

function t1.Mist(_, p11, p12) -- line: 143
    -- upvalues: FXSprites (copy), Sequence (copy), v1 (copy), emitter (copy)
    emitter(p11, {
        LightInfluence = 0.9,
        Acceleration = Vector3.new(0, 0.8, 0),
        Drag = 0.8,
        Texture = FXSprites.Smoke,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Color = ColorSequence.new(v1),
        Lifetime = NumberRange.new(2.4, 3.6),
        Speed = NumberRange.new(1, 3),
        SpreadAngle = Vector2.new(70, 70),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-12, 12),
        Size = Sequence({
            { 0, 7 },
            { 1, 12 }
        }),
        Transparency = Sequence({
            { 0, 0.25 },
            { 0.35, 0.45 },
            { 1, 1 }
        })
    }):Emit(p12)
end

function t1.Arrive(p13, p14, p15) -- line: 162
    -- upvalues: Debris (copy), FXSprites (copy), Sequence (copy), v2 (copy), v3 (copy), emitter (copy)
    local v15 = p13:Host(p14, p15)

    p13:Mist(v15, 26)
    p13.Modules.Sound.Play({
        Name = "MerchantBell",
        Parent = v15
    })

    local Attachment = Instance.new("Attachment")

    Attachment.CFrame = CFrame.new(0, -v15.Size.Y / 2 + 0.2, 0)
    Attachment.Parent = v15

    local v16 = math.max(p15.X, p15.Z)

    emitter(Attachment, {
        LightEmission = 0.5,
        Texture = FXSprites.Ripple,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Color = ColorSequence.new(v3),
        SpreadAngle = Vector2.new(0, 0),
        Speed = NumberRange.new(0.01),
        Lifetime = NumberRange.new(1.6),
        Rotation = NumberRange.new(0, 360),
        Size = Sequence({
            {
                0,
                v16 * 0.3
            },
            {
                0.4,
                v16 * 1.6 * 0.8
            },
            {
                1,
                v16 * 1.6
            }
        }),
        Transparency = Sequence({
            { 0, 0.3 },
            { 0.5, 0.55 },
            { 1, 1 }
        })
    }):Emit(1)

    local v17 = emitter(v15, {
        LightEmission = 1,
        ZOffset = 1,
        Texture = FXSprites.Spark,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Color = ColorSequence.new(v2),
        Lifetime = NumberRange.new(0.7, 1),
        Rotation = NumberRange.new(0, 90),
        Size = Sequence({
            { 0, 0 },
            { 0.2, 1.1 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 0.7, 0.3 },
            { 1, 1 }
        })
    })

    task.delay(0.7, function() -- line: 197
        -- upvalues: p14 (copy), p15 (copy), v15 (copy), v17 (copy)
        for _ = 1, 9 do
            if not v17.Parent then
                return
            end

            v15.Size = Vector3.new(p15.X, p15.Y * 0.8, p15.Z)
            v15.CFrame = p14
            v17:Emit(1)
            task.wait(0.09)
        end
    end)

    local Attachment2 = Instance.new("Attachment")

    Attachment2.CFrame = CFrame.new(0, p15.Y * 0.9, 0)
    Attachment2.Parent = v15
    emitter(Attachment2, {
        LightEmission = 0.2,
        Brightness = 1.6,
        Drag = 2.5,
        Acceleration = Vector3.new(0, -2.5, 0),
        Texture = FXSprites.GoldLeaf,
        Color = ColorSequence.new(Color3.fromRGB(255, 210, 90)),
        Lifetime = NumberRange.new(1.8, 2.6),
        Speed = NumberRange.new(2, 5),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-180, 180),
        Size = Sequence({
            { 0, 0.6 },
            { 1, 0.4 }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 0.75, 0.3 },
            { 1, 1 }
        })
    }):Emit(10)
    Debris:AddItem(v15, 4)
end

function t1.Depart(p16, p17, p18) -- line: 229
    -- upvalues: Debris (copy)
    local v19 = p16:Host(p17, p18)

    p16:Mist(v19, 26)
    p16.Modules.Sound.Play({
        Name = "MerchantMistOut",
        Parent = v19
    })
    Debris:AddItem(v19, 4)
end

return t1
