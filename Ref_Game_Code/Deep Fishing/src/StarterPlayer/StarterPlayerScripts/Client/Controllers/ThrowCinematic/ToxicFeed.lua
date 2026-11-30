-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local t1 = {
    Lead = 26,
    MinLead = 6,
    FiresOnDive = true,
    DiveZone = 12
}
local v1 = Color3.new(1, 1, 1)

local function backOut(p1) -- line: 106
    return (p1 - 1) ^ 3 * 2.70158 + 1 + (p1 - 1) ^ 2 * 1.70158
end

local function rampFor(p2) -- line: 111
    -- upvalues: v1 (copy)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, v1:Lerp(p2, 0.35)),
        ColorSequenceKeypoint.new(0.45, p2),
        ColorSequenceKeypoint.new(1, p2:Lerp(Color3.new(), 0.35))
    })
end

local function burstEmitter(p3, p4) -- line: 119
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)

    for v2, v3 in pairs(p4) do
        ParticleEmitter[v2] = v3
    end

    ParticleEmitter.Parent = p3

    return ParticleEmitter
end

function t1.Heading(_, p6) -- line: 135
    local LookVector = p6.model:GetPivot().LookVector
    local v4 = Vector3.new(LookVector.X, 0, LookVector.Z)

    if v4.Magnitude < 0.001 then
        return p6.dir or Vector3.new(0, 0, 1)
    end

    return v4.Unit
end

function t1.Mouth(_, p8, p9) -- line: 145
    local BaitAttachment = p8:FindFirstChild("BaitAttachment")

    if not (BaitAttachment and BaitAttachment:IsA("Attachment")) then
        return p8.Position + p9 * p8.Size.Z * 0.5
    end

    return BaitAttachment.WorldPosition
end

function t1.BuildBarrel(p10, p11) -- line: 153
    local MutationProps = p10.Modules.World.PrefabFolder.Get("MutationProps")
    local ToxicBarrel = MutationProps and MutationProps:FindFirstChild("ToxicBarrel")

    if ToxicBarrel and ToxicBarrel:IsA("Model") then
        local clone = ToxicBarrel:Clone()

        clone.Name = "ToxicFeedBarrel"

        for _, v5 in ipairs(clone:QueryDescendants("BasePart")) do
            v5.Anchored = true
            v5.CanCollide = false
            v5.CanQuery = false
            v5.CanTouch = false
            v5.CastShadow = false
        end

        local BoundingBox, BoundingBox2 = clone:GetBoundingBox()

        clone.WorldPivot = BoundingBox

        local v7 = math.clamp(p11 * 0.55, 1.1, 5)

        return clone, clone:GetScale() * v7 / math.max(BoundingBox2.Y, 0.001), v7
    end

    warn(string.format("toxic_feed_barrel_missing: %s.%s", "MutationProps", "ToxicBarrel"))

    return nil, 0, 0
end

function t1.SetBarrelScale(_, p13, p14) -- line: 181
    local v10 = math.max(p14, p13.fullScale * 0.02)

    if not (math.abs(v10 - p13.scale) < 1E-04) then
        p13.scale = v10
        p13.barrel:ScaleTo(v10)
    end
end

function t1.AddTrail(_, p16) -- line: 190
    -- upvalues: burstEmitter (copy)
    local n1 = 0
    local v12

    for _, v13 in ipairs(p16.barrel:QueryDescendants("BasePart")) do
        local v14 = v13.Size.X * v13.Size.Y * v13.Size.Z

        if n1 < v14 then
            n1 = v14
            v12 = v13
        end
    end

    if not v12 then
        return
    end

    local Attachment = Instance.new("Attachment")

    Attachment.Name = "ToxicTrail"
    Attachment.Parent = v12
    Attachment.WorldPosition = p16.barrel:GetPivot().Position

    local height = p16.height
    local v16 = burstEmitter(Attachment, {
        Texture = "rbxasset://textures/particles/explosion01_shockwave_main.dds",
        Drag = 1,
        ZOffset = 0.4,
        Color = ColorSequence.new(Color3.fromRGB(200, 255, 120), Color3.fromRGB(150, 255, 50)),
        Lifetime = NumberRange.new(0.6, 1),
        Speed = NumberRange.new(height * 0.4, height * 1),
        SpreadAngle = Vector2.new(25, 25),
        Acceleration = Vector3.new(0, height * 3, 0),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.25, height * 0.1),
            NumberSequenceKeypoint.new(0.85, height * 0.16),
            NumberSequenceKeypoint.new(0.92, height * 0.24),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.3),
            NumberSequenceKeypoint.new(0.85, 0.25),
            NumberSequenceKeypoint.new(1, 1)
        })
    })

    v16.Rate = 6
    v16.Enabled = true
end

function t1.PlaySound(p17, p18) -- line: 234
    p17.Modules.Sound.PlayAt({
        Name = "Eat",
        Volume = 0.3,
        PlaybackSpeed = 0.85,
        Position = p18
    })
end

function t1.Burst(_, p20, p21, p22, p23) -- line: 240
    -- upvalues: Debris (copy), v1 (copy), rampFor (copy), burstEmitter (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "ToxicGulpBurst"
    Attachment.Parent = p20
    Attachment.WorldPosition = p21
    Debris:AddItem(Attachment, 2.5)

    local v17 = math.clamp(p22, 1.5, 6)
    local v18 = v17 * 0.382
    local v19 = rampFor(p23)
    local v20 = burstEmitter(Attachment, {
        Texture = "rbxassetid://6967022163",
        ZOffset = 0.5,
        Color = v19,
        Lifetime = NumberRange.new(0.34, 0.46),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.25, v18 * 4),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.6, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Rotation = NumberRange.new(0, 360)
    })
    local v21 = burstEmitter(Attachment, {
        Texture = "rbxassetid://10176632695",
        ZOffset = -1,
        Color = v19,
        Lifetime = NumberRange.new(0.5, 0.62),
        Size = NumberSequence.new(v18 * 0.6, v18 * 6.6),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.5, 0.45),
            NumberSequenceKeypoint.new(1, 1)
        })
    })
    local v23 = burstEmitter(Attachment, {
        Texture = "rbxasset://textures/particles/explosion01_shockwave_main.dds",
        Drag = 3,
        ZOffset = 0.6,
        Color = ColorSequence.new(Color3.fromRGB(215, 255, 150), p23),
        Lifetime = NumberRange.new(0.6, 1.1),
        Speed = NumberRange.new(v17 * 1.5, v17 * 3.5),
        Acceleration = Vector3.new(0, v17 * 2.5, 0),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, v18 * 0.2),
            NumberSequenceKeypoint.new(0.8, v18 * 0.35),
            NumberSequenceKeypoint.new(0.9, v18 * 0.55),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.85, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Rotation = NumberRange.new(0, 360)
    })
    local v25 = burstEmitter(Attachment, {
        Texture = "rbxassetid://8068783649",
        Drag = 2.2,
        Color = ColorSequence.new(p23, v1),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(v17 * 2, v17 * 4.5),
        Acceleration = Vector3.new(0, -v17 * 3, 0),
        Size = NumberSequence.new(v18 * 0.45, 0),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-320, 320)
    })

    v20:Emit(1)
    v21:Emit(1)
    v23:Emit(12)
    v25:Emit(14)
    task.delay(0.09, function() -- line: 320
        -- upvalues: v20 (copy), v21 (copy)
        if v20.Parent then
            v20:Emit(1)
            v21:Emit(1)
        end
    end)
end

function t1.CatchMargin(p24) -- line: 330
    local W10Early = p24.Config.PolishConfig.W10Early

    if W10Early.Enabled then
        return W10Early.CatchMargin
    end

    return 0.25
end

function t1.CanFire(p25, p26, p27) -- line: 335
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return true
    end

    local v26 = CurrentCamera:WorldToViewportPoint(p25:Mouth(p27, p25:Heading(p26)))
    local ViewportSize = CurrentCamera.ViewportSize

    if v26.Z > 0 and v26.X >= ViewportSize.X * 0.04 and v26.X <= ViewportSize.X * 0.96 and v26.Y >= ViewportSize.Y * 0.04 then
        return v26.Y <= ViewportSize.Y * 0.96
    end

    return false
end

function t1.Fire(p28, p29, p30, p31) -- line: 350
    -- upvalues: t1 (copy)
    local pendingMutation = p29.pendingMutation
    local v27 = p29.model and p29.model.PrimaryPart

    if pendingMutation and v27 and not p29.feed and not p29.fighting then
        local v28 = math.max(v27.Size.X, v27.Size.Y)
        local v29, v30, v31 = p28:BuildBarrel(v28)

        if not v29 then
            p28.Cinematic.Sub.MutationStrike:Resolve(p29)

            return
        end

        local elapsed = os.clock()
        local t5 = {
            barrel = v29,
            mutation = pendingMutation,
            bodySize = v28,
            height = v31,
            fullScale = v30,
            scale = v29:GetScale(),
            fishScale = p29.model:GetScale(),
            pace = math.clamp(((p30 or t1.Lead) / 10 + (p31 or 0) - p28:CatchMargin()) / 0.95, 0.35, 1),
            started = elapsed,
            last = elapsed,
            heading = p28:Heading(p29),
            startGap = v31 * 0.5 + 2.5,
            contactGap = v31 * 0.4,
            spin = math.random() * 3.141592653589793 * 2
        }

        p29.feed = t5
        p28:SetBarrelScale(t5, 0)
        v29:PivotTo(CFrame.new(p28:Mouth(v27, t5.heading) + t5.heading * t5.startGap))
        v29.Parent = workspace
        p28.Cinematic.Sub.Effects:PlayPitched("BubblePop", 0.35, 0.75)
    end
end

function t1.Cancel(_, p33) -- line: 397
    local feed = p33.feed

    if not feed then
        return
    end

    p33.feed = nil
    feed.barrel:Destroy()

    if feed.swelled and p33.model and p33.model.Parent then
        p33.model:ScaleTo(feed.fishScale)
    end
end

function t1.Clear(p34, p35) -- line: 409
    for _, v33 in ipairs(p35 or {}) do
        p34:Cancel(v33)
    end
end

function t1.Complete(p36, p37, p38, p39) -- line: 415
    p37.feed = nil
    p38.barrel:Destroy()
    p37.pendingMutation = nil

    local MutationStrike = p36.Cinematic.Sub.MutationStrike

    if MutationStrike:Swap(p37, p38.mutation) then
        local PrimaryPart = p37.model.PrimaryPart

        if PrimaryPart then
            local v34 = MutationStrike:BoltColor(p38.mutation)

            MutationStrike:ShowMutatedText(PrimaryPart, v34)
            p36:PlaySound(p39)
            p36:Burst(PrimaryPart, p39, p38.bodySize, v34)
        end
    elseif p37.model and p37.model.Parent then
        p37.model:ScaleTo(p38.fishScale)
    end
end

function t1.Advance(p40, p41, p42) -- line: 438
    local model = p41.model and p41.model.Parent and p41.model.PrimaryPart

    if not model then
        p40:Cancel(p41)

        return
    end

    if p41.fighting then
        p40:Cancel(p41)
    else
        local elapsed = os.clock()
        local v35 = elapsed - p42.last

        p42.last = elapsed

        local v36 = (elapsed - p42.started) / p42.pace
        local v37 = p40:Heading(p41)
        local v39 = p42.heading:Lerp(v37, 1 - math.exp(-6 * v35 / p42.pace))

        p42.heading = if not (v39.Magnitude < 0.001) then v39.Unit else v37

        local v40 = p40:Mouth(model, p42.heading)
        local v43 = CFrame.Angles(0, p42.spin + v36 * 1.3, 0) * CFrame.Angles(math.sin(v36 * 0.9 * 3.141592653589793 * 2) * 0.15707963267948966 + 0.2792526803190927, 0, 0)

        if v36 < 0.75 then
            local v45 = (1 - math.cos(v36 / 0.75 * 3.141592653589793)) * 0.5
            local v46 = p42.startGap + (p42.contactGap - p42.startGap) * v45
            local v48 = math.sin(v36 * 1.4 * 3.141592653589793 * 2) * 0.12 * p42.height * (1 - v45)
            local v49 = 1

            if v36 < 0.3 then
                local v50 = v36 / 0.3

                v49 = (v50 - 1) ^ 3 * 2.70158 + 1 + (v50 - 1) ^ 2 * 1.70158
            end

            p40:SetBarrelScale(p42, p42.fullScale * v49)

            if v36 >= 0.3 and not p42.trail then
                p42.trail = true
                p40:AddTrail(p42)
            end

            p42.barrel:PivotTo(CFrame.new(v40 + p42.heading * v46 + Vector3.new(0, 1, 0) * v48) * v43)
        elseif v36 < 0.95 then
            local v51 = (v36 - 0.75) / 0.2

            p40:SetBarrelScale(p42, p42.fullScale * (1 - v51 * v51))
            p42.barrel:PivotTo(CFrame.new(v40 + p42.heading * (p42.contactGap * (1 - v51))) * v43)
            p42.swelled = true
            p41.model:ScaleTo(p42.fishScale * (math.sin(v51 * 3.141592653589793 * 0.5) * 0.1399999999999999 + 1))
        else
            p40:Complete(p41, p42, v40)
        end
    end
end

function t1.Step(p43, p44) -- line: 488
    for _, v53 in ipairs(p44) do
        if v53.feed then
            p43:Advance(v53, v53.feed)
        end
    end
end

return t1
