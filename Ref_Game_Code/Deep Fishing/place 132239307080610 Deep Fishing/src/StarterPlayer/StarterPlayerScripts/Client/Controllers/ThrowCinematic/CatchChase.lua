-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CatchChaseConfig = require(ReplicatedStorage.Shared.Config.CatchChaseConfig)
local PrefabFolder = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder)
local StrokeSize = require(ReplicatedStorage.Shared.Utils.Text.StrokeSize)
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local t1 = {}
local v1 = Color3.fromRGB(255, 34, 34)
local v2 = Color3.fromRGB(255, 70, 60)
local v3 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy)
local v4 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Bold)
local v5 = Color3.fromRGB(255, 56, 50)
local v6 = Color3.fromRGB(40, 6, 10)
local v7 = TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v8 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local v9 = Random.new()

local function backOut(p1) -- line: 154
    local v10 = math.clamp(p1, 0, 1)

    return (v10 - 1) ^ 3 * 2.70158 + 1 + (v10 - 1) ^ 2 * 1.70158
end

local function backIn(p2) -- line: 160
    local v11 = math.clamp(p2, 0, 1)

    return v11 ^ 3 * 2.70158 - v11 ^ 2 * 1.70158
end

local function approach(p3, p4, p5, p6) -- line: 166
    return p3 + (p4 - p3) * (1 - math.exp(-p5 * p6))
end

local function flat(p7, p8) -- line: 170
    local v14 = Vector3.new(p7.X, 0, p7.Z)

    if v14.Magnitude < 0.001 then
        return p8
    end

    return v14.Unit
end

local function pickCreature() -- line: 178
    -- upvalues: CatchChaseConfig (copy), v9 (copy)
    local n1 = 0

    for _, v15 in ipairs(CatchChaseConfig.Creatures) do
        n1 += v15.Weight
    end

    local v16 = v9:NextNumber(0, n1)

    for _, v17 in ipairs(CatchChaseConfig.Creatures) do
        v16 -= v17.Weight

        if v16 <= 0 then
            return v17
        end
    end

    return CatchChaseConfig.Creatures[1]
end

function t1.IsTarget(p9, p10) -- line: 193
    -- upvalues: CatchChaseConfig (copy)
    if p10.caught and p10.special and p10.model and p10.model.Parent then
        if CatchChaseConfig.Targets.Egg and p9.Content.Item.Egg.Items[p10.name] then
            return true
        end

        local spotlight = p10.spotlight

        return p9.Config.PolishConfig.C17.Enabled and spotlight ~= nil and spotlight.Tier == p9.Sub.Spotlight.JACKPOT
    end

    return false
end

function t1.LowTier(p11) -- line: 205
    local Map = p11.Controllers.Map
    local v18 = Map and Map.EventPerformanceManager

    return v18 ~= nil and v18:TierName() == "Low"
end

local function shellRadius(p12, p13) -- line: 212
    local v19 = p12.eggRot:VectorToObjectSpace(p13)
    local eggHalf = p12.eggHalf

    return 1 / math.sqrt((math.max((v19.X / eggHalf.X) ^ 2 + (v19.Y / eggHalf.Y) ^ 2 + (v19.Z / eggHalf.Z) ^ 2, 1E-06)))
end

function t1.Begin(p14, p15) -- line: 219
    -- upvalues: PrefabFolder (copy), v1 (copy), v2 (copy), v9 (copy), pickCreature (copy)
    local Creatures = PrefabFolder.Get("Creatures")
    local v22 = pickCreature()
    local v23 = Creatures and Creatures:FindFirstChild(v22.Model)

    if v23 then
        local ActiveLanding = p14.Cinematic.ActiveLanding

        if ActiveLanding then
            local clone = v23:Clone()
            local v24 = v22.Level or 0

            clone:ScaleTo(1 + 0.18 * v24)

            local Body = clone:FindFirstChild("Body")
            local Jaw = clone:FindFirstChild("Jaw")
            local JawJoint = Jaw and Jaw:FindFirstChild("JawJoint")

            if Body then
                local Mouth = Body:FindFirstChild("Mouth")
                local Head = Body:FindFirstChild("Head")

                if JawJoint and Mouth and Head then
                    local t2 = {}

                    for _, descendant in ipairs(clone:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            table.insert(t2, descendant)
                            descendant.Transparency = 1
                        end
                    end

                    local Attachment = Instance.new("Attachment")

                    Attachment.Name = "Tail"
                    Attachment.Position = Vector3.new(0, 0, Body.Size.Z * 0.4)
                    Attachment.Parent = Body

                    local ParticleEmitter = Instance.new("ParticleEmitter")

                    ParticleEmitter.Name = "Trail"
                    ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
                    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(205, 235, 255))
                    ParticleEmitter.LightEmission = 0.3
                    ParticleEmitter.Lifetime = NumberRange.new(0.5, 0.9)
                    ParticleEmitter.Speed = NumberRange.new(0.5, 1.5)
                    ParticleEmitter.SpreadAngle = Vector2.new(40, 40)
                    ParticleEmitter.Acceleration = Vector3.new(0, 9, 0)
                    ParticleEmitter.Size = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.18),
                        NumberSequenceKeypoint.new(1, 0)
                    })
                    ParticleEmitter.Rate = 0
                    ParticleEmitter.Parent = Attachment

                    local clone2 = ParticleEmitter:Clone()

                    clone2.Name = "Burst"
                    clone2.Speed = NumberRange.new(2, 4.5)
                    clone2.SpreadAngle = Vector2.new(180, 180)
                    clone2.Acceleration = Vector3.new(0, 12, 0)
                    clone2.Size = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.26),
                        NumberSequenceKeypoint.new(1, 0)
                    })
                    clone2.Parent = Mouth

                    local Highlight = Instance.new("Highlight")

                    Highlight.Name = "Danger"
                    Highlight.FillColor = v1
                    Highlight.OutlineColor = v2
                    Highlight.FillTransparency = 1
                    Highlight.OutlineTransparency = 1
                    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
                    Highlight.Enabled = false
                    Highlight.Adornee = clone
                    Highlight.Parent = clone

                    local v26, v27, v28, v29, v30 = p14:BuildBang(Head, v22, v24)
                    local model = p15.model
                    local BoundingBox, BoundingBox2 = model:GetBoundingBox()
                    local t3 = {
                        creature = v22,
                        level = v24,
                        model = clone,
                        body = Body,
                        joint = JawJoint,
                        restC0 = JawJoint.C0,
                        parts = t2,
                        mouthOff = Mouth.Position,
                        bodyHalf = Body.Size / 2,
                        trail = ParticleEmitter,
                        burst = clone2,
                        highlight = Highlight,
                        billboard = v26,
                        bang = v27,
                        bangScale = v28,
                        bangStroke = v30,
                        tag = v29,
                        egg = model,
                        eggCenterOff = model:GetPivot():ToObjectSpace(BoundingBox),
                        eggHalf = BoundingBox2 / 2 * 0.92,
                        eggRot = BoundingBox.Rotation,
                        eggPos = BoundingBox.Position,
                        eggVel = Vector3.new(0, 0, 0),
                        waterY = ActiveLanding.Y,
                        mode = "emerge",
                        t = 0,
                        modeT = 0,
                        side = v9:NextNumber() < 0.5 and -1 or 1,
                        angle = 0,
                        angleFrom = 0,
                        angleTo = 0,
                        strikes = 0,
                        gap = 5.3,
                        jawOpen = 0,
                        jawTarget = 0,
                        jawRate = 11,
                        wiggle = 0,
                        flick = 0,
                        bank = 0,
                        alpha = 0,
                        fadeFrom = 1,
                        fadeTime = 0.8,
                        lowTier = p14:LowTier()
                    }

                    t3.angle = t3.side > 0 and 0.5585053606381855 or 2.5830872929516078
                    t3.hover = 2.3 + -0.6999999999999997 * v24
                    t3.strikeGap = 0.55 + -0.27 * v24

                    local Cinematic = p14.Cinematic
                    local v31 = if Cinematic.Returning or Cinematic.ReelRequested or Cinematic:CaughtFishCount() >= Cinematic:GetHookCapacity() then 40 else 10
                    local v32 = (t3.waterY - t3.eggPos.Y) / v31
                    local v34 = math.clamp(v32 / 2.5, 0, 1)

                    t3.emergeTime = v34 * 0.19999999999999998 + 0.1
                    t3.noticeAt = v34 * 0.13 + 0.05
                    t3.noticeHold = v34 * 0.25 + 0.05

                    local v35 = v34 * 27 + 7
                    local v36 = v34 * 2 + 1

                    t3.spawnGap = v35
                    t3.sprintSpeed = math.clamp(v35 / math.max(v32 * 0.5, 0.12), 75, 170)
                    t3.sprintAccel = math.max(260, t3.sprintSpeed / 0.2)

                    local angle = t3.angle

                    t3.angle = t3.side > 0 and 0.20943951023931956 or 2.9321531433504737

                    local v40 = p14:HuntDir(t3, 0)

                    t3.angle = angle

                    local eggPos = t3.eggPos
                    local v41 = t3.eggRot:VectorToObjectSpace(v40)
                    local eggHalf = t3.eggHalf
                    local v44 = eggPos + v40 * (1 / math.sqrt((math.max((v41.X / eggHalf.X) ^ 2 + (v41.Y / eggHalf.Y) ^ 2 + (v41.Z / eggHalf.Z) ^ 2, 1E-06))) + v35) + Vector3.new(0, -1, 0) * v36
                    local v47 = Vector3.new(v44.X, math.min(v44.Y, t3.waterY - t3.bodyHalf.Y - 1), v44.Z)
                    local Unit = (t3.eggPos - v47).Unit

                    t3.pos = v47
                    t3.vel = Unit * 8

                    local lookAt = CFrame.lookAt
                    local v48 = Vector3.new(Unit.X, 0, Unit.Z)

                    t3.rot = lookAt(Vector3.new(0, 0, 0), if v48.Magnitude < 0.001 then Vector3.new(0, 0, 1) else v48.Unit).Rotation
                    t3.lastFwd = t3.rot.LookVector
                    Body.CFrame = CFrame.new(v47) * t3.rot
                    clone.Parent = workspace
                    p14.E = t3

                    return
                end
            end

            warn(string.format("catch_chase_bad_rig: %s", v22.Model))
            clone:Destroy()
        end
    else
        warn(string.format("catch_chase_missing_creature: %s", (tostring(v22.Model))))
    end
end

function t1.BuildBang(p16, p17, p18, p19) -- line: 375
    -- upvalues: StrokeSize (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy)
    local v49 = p19 * 0.18 + 1
    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "Alert"
    BillboardGui.Size = UDim2.fromScale(v49 * 5.5, v49 * 3.4)
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, v49 * 1.5, 0)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = 160
    BillboardGui.Enabled = false
    BillboardGui.Adornee = p17
    BillboardGui.Parent = p17.Parent.Parent

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "Bang"
    TextLabel.AnchorPoint = Vector2.new(0.5, 1)
    TextLabel.Position = UDim2.fromScale(0.5, 0.74)
    TextLabel.Size = UDim2.fromScale(1, 0.74)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v3
    TextLabel.Text = "!"
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = v5
    TextLabel.Parent = BillboardGui

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = v6
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    StrokeSize.Apply(UIStroke, 4)
    UIStroke.Parent = TextLabel

    local UIScale = Instance.new("UIScale")

    UIScale.Scale = 0
    UIScale.Parent = TextLabel

    local TextLabel2 = Instance.new("TextLabel")

    TextLabel2.Name = "Name"
    TextLabel2.AnchorPoint = Vector2.new(0.5, 0)
    TextLabel2.Position = UDim2.fromScale(0.5, 0.74)
    TextLabel2.Size = UDim2.fromScale(1, 0.26)
    TextLabel2.BackgroundTransparency = 1
    TextLabel2.FontFace = v4
    TextLabel2.Text = string.upper(p18.Model)
    TextLabel2.TextScaled = true
    TextLabel2.TextColor3 = Color3.new(1, 1, 1)
    TextLabel2.TextTransparency = 1
    TextLabel2.Parent = BillboardGui

    local UIStroke2 = Instance.new("UIStroke")

    UIStroke2.Color = Color3.fromRGB(20, 22, 30)
    UIStroke2.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke2.Transparency = 1
    StrokeSize.Apply(UIStroke2, 3)
    UIStroke2.Parent = TextLabel2

    local v51 = p18.Rarity or "Common"

    if p16.Utils.Text.Visuals.HasRamp(v51) then
        p16.Utils.Text.Visuals.PaintRarity(TextLabel2, v51)
    else
        local UIGradient = Instance.new("UIGradient")

        UIGradient.Color = p16.Content.Colors:RarityToGradient(v51)
        UIGradient.Rotation = 90
        UIGradient.Parent = TextLabel2
    end

    return BillboardGui, TextLabel, UIScale, TextLabel2, UIStroke
end

function t1.HuntDir(_, p21, p22) -- line: 441
    local CurrentCamera = workspace.CurrentCamera
    local RightVector = CurrentCamera.CFrame.RightVector
    local v52 = Vector3.new(RightVector.X, 0, RightVector.Z)
    local v53 = if v52.Magnitude < 0.001 then Vector3.new(1, 0, 0) else v52.Unit
    local LookVector = CurrentCamera.CFrame.LookVector
    local v54 = Vector3.new(LookVector.X, 0, LookVector.Z)
    local v55 = if v54.Magnitude < 0.001 then Vector3.new(0, 0, 1) else v54.Unit

    return (v53 * math.cos(p21.angle) + Vector3.new(0, -1, 0) * math.sin(p21.angle) + v55 * (math.sin(p22 * 0.9) * 0.18)).Unit
end

function t1.Notice(p23, p24) -- line: 449
    -- upvalues: TweenService (copy), v7 (copy), v8 (copy)
    p24.billboard.Enabled = true
    p24.noticeAt = p24.t

    local UIStroke = p24.tag:FindFirstChildOfClass("UIStroke")

    TweenService:Create(p24.tag, v7, {
        TextTransparency = 0
    }):Play()

    if UIStroke then
        TweenService:Create(UIStroke, v7, {
            Transparency = 0
        }):Play()
    end

    task.delay(2.1, function() -- line: 457
        -- upvalues: p24 (copy), UIStroke (copy), TweenService (copy), v8 (copy)
        if p24.tag.Parent then
            TweenService:Create(p24.tag, v8, {
                TextTransparency = 1
            }):Play()

            if UIStroke then
                TweenService:Create(UIStroke, v8, {
                    Transparency = 1
                }):Play()
            end
        end
    end)
    p24.highlight.Enabled = true
    p24.flashFill = 0.35
    p24.flashAt = p24.t
    p24.flick = 1
    p23.Sub.Effects:PlayPitched("FishBite", 0.4, 0.62 - 0.08 * p24.level)
end

function t1.Snap(p25, p26) -- line: 472
    -- upvalues: v9 (copy)
    p26.jawTarget = 0
    p26.jawRate = 48
    p26.burst:Emit(p26.lowTier and 3 or 8)
    p26.flashFill = 0.6
    p26.flashAt = p26.t
    p26.pulseAt = p26.t

    local v59 = 0.92 + -0.18000000000000005 * p26.level

    p25.Sub.Effects:PlayPitched("FishBite", 0.5, v59 * v9:NextNumber(0.94, 1.06))
end

function t1.SetMode(_, p28, p29, p30) -- line: 483
    p28.mode = p29
    p28.modeT = 0
    p28.modeLen = p30 or 0
end

function t1.Plan(p31, p32) -- line: 490
    -- upvalues: Smoothstep (copy), v9 (copy)
    local mode, modeT = p32.mode, p32.modeT
    local v60, v61, v62, v63

    if mode == "emerge" then
        p32.gap = p32.spawnGap

        if p32.t >= p32.noticeAt then
            p31:Notice(p32)
            p31:SetMode(p32, "notice", p32.noticeHold)

            return 1, 130, 24, 8
        end

        v62 = 1
        v61 = 130
        v60 = 24
        v63 = 8
    elseif mode == "notice" then
        p32.gap = p32.spawnGap
        p32.jawTarget = 0.35
        p32.jawRate = 11

        if p32.modeLen <= modeT then
            p32.flick = 1
            p31.Sub.Effects:PlayPitched("Swoosh", 0.3, v9:NextNumber(0.55, 0.65))
            p31:SetMode(p32, "sprint")

            return 1.5, 130, 24, 8
        end

        v62 = 1.5
        v61 = 130
        v60 = 24
        v63 = 8
    elseif mode == "sprint" then
        p32.gap = p32.hover
        p32.jawTarget = 0.4

        local sprintAccel = p32.sprintAccel

        v60 = math.max(p32.sprintSpeed, p32.urgent or 0)
        v61 = math.max(sprintAccel, v60 / 0.2)

        local v66 = p32.pos + p32.rot:VectorToWorldSpace(p32.mouthOff) - p32.eggPos
        local Magnitude = v66.Magnitude
        local v67 = v66.Magnitude > 0.001 and v66.Unit or Vector3.new(0, 1, 0)
        local v68 = p32.eggRot:VectorToObjectSpace(v67)
        local eggHalf = p32.eggHalf

        if Magnitude - 1 / math.sqrt((math.max((v68.X / eggHalf.X) ^ 2 + (v68.Y / eggHalf.Y) ^ 2 + (v68.Z / eggHalf.Z) ^ 2, 1E-06))) - p32.hover < 1.2 or modeT >= 2.5 then
            p31:SetMode(p32, "wait", v9:NextNumber(0.3, 0.75) * 0.5)

            return 5, v61, v60, 12
        end

        v62 = 5
        v63 = 12
    elseif mode == "wait" then
        p32.gap = p32.hover
        p32.jawTarget = (math.sin(p32.t * 17) + 1) * 0.12
        p32.jawRate = 11

        if p32.modeLen <= modeT then
            p31:SetMode(p32, "windup", 0.26)

            return 8, 130, 24, 8
        end

        v62 = 8
        v61 = 130
        v60 = 24
        v63 = 8
    elseif mode == "windup" then
        p32.gap = p32.hover + 0.6 * Smoothstep(modeT / 0.26)
        p32.jawTarget = 0.6
        p32.jawRate = 11

        if p32.modeLen <= modeT then
            p31:SetMode(p32, "dash", 0.2)
            p31.Sub.Effects:PlayPitched("Swoosh", 0.22, v9:NextNumber(0.62, 0.74))

            return 8, 130, 24, 8
        end

        v62 = 8
        v61 = 130
        v60 = 24
        v63 = 8
    elseif mode == "dash" then
        p32.gap = p32.strikeGap * v9:NextNumber(0.95, 1.1)
        p32.jawTarget = 1

        if p32.modeLen <= modeT then
            p31:Snap(p32)
            p31:SetMode(p32, "recoil", 0.5)

            return 24, 460, 60, 15
        end

        v62 = 24
        v61 = 460
        v60 = 60
        v63 = 15
    elseif mode == "recoil" then
        p32.gap = p32.hover + 1.2 * (1 - Smoothstep(modeT / 0.5))

        if p32.modeLen <= modeT then
            p32.strikes += 1

            if p32.strikes % 2 == 0 then
                p32.side = -p32.side
                p32.angleFrom = p32.angle
                p32.angleTo = p32.side > 0 and 0.5585053606381855 or 2.5830872929516078
                p31:SetMode(p32, "switch", 0.75)
            else
                p31:SetMode(p32, "wait", v9:NextNumber(0.3, 0.75) * (1 - 0.30000000000000004 * p32.level))
            end

            return 5, 130, 24, 8
        end

        v62 = 5
        v61 = 130
        v60 = 24
        v63 = 8
    elseif mode == "switch" then
        p32.gap = p32.hover + 0.4
        p32.angle = p32.angleFrom + (p32.angleTo - p32.angleFrom) * Smoothstep(modeT / 0.75)
        p32.jawTarget = 0.12
        p32.jawRate = 11

        if p32.modeLen <= modeT then
            p31:SetMode(p32, "windup", 0.26)

            return 8, 130, 24, 8
        end

        v62 = 8
        v61 = 130
        v60 = 24
        v63 = 8
    elseif mode == "lunge" then
        p32.gap = p32.strikeGap
        p32.jawTarget = 1
        p32.jawRate = 16.5
        v60 = math.max(60, p32.sprintSpeed, p32.urgent or 0)
        v61 = math.max(460, p32.sprintAccel, v60 / 0.2)

        if modeT >= 1.2 then
            p31:SetMode(p32, "recoil", 0.5)
        end

        v62 = 24
        v63 = 15
    else
        v62 = 8
        v61 = 130
        v60 = 24
        v63 = 8
    end

    return v62, v61, v60, v63
end

function t1.Leave(p33, p34, p35) -- line: 584
    if p34.mode == "leave" then
        p34.fadeTime = math.min(p34.fadeTime, p35)
    else
        p34.fadeFrom = p34.alpha
        p34.fadeTime = p35
        p33:SetMode(p34, "leave", p35)
        p34.shrinkFrom = p34.bangScale.Scale
        p34.trail.Rate = 0
    end
end

function t1.Step(p36, p37, p38, p39) -- line: 597
    -- upvalues: Smoothstep (copy)
    if p38 <= 0 then
        return true
    end

    local v74 = math.min(p38, 0.05)

    p37.t += v74
    p37.modeT += v74

    local v75, v76, v77

    if not (p39 and p37.egg.Parent) then
        if p37.mode ~= "leave" then
            p36:Leave(p37, 0.3)
        end
    else
        v76 = p37.egg:GetPivot() * p37.eggCenterOff

        local v78 = (v76.Position - p37.eggPos) / math.max(v74, 0.001)

        v77 = p37.eggVel
        v75 = v74 * -30
        p37.eggVel = v77:Lerp(v78, 1 - math.exp(v75))
        p37.eggPos = v76.Position
        p37.eggRot = v76.Rotation
    end

    local v79

    if p37.mode ~= "leave" then
        v76 = p37.waterY - p37.eggHalf.Y * 0.4 - p37.eggPos.Y

        if v76 <= 0 then
            if p37.alpha > 0.5 and p37.mode ~= "emerge" then
                p36:Snap(p37)
            end

            p36:Leave(p37, 0.8)
        elseif p37.mode ~= "lunge" then
            v79 = p37.eggVel.Y

            if v76 / math.max(v79, 6) < 0.45 then
                if p37.mode == "emerge" then
                    v77 = p37.emergeTime
                    v79 = p37.t + 0.12
                    p37.emergeTime = math.min(v77, v79)
                    p36:Notice(p37)
                end

                if p37.mode == "notice" or p37.mode == "emerge" then
                    p37.flick = 1
                end

                p36:SetMode(p37, "lunge")
            end
        end
    end

    p37.urgent = nil

    local v80, eggHalf, v81, v82, v83, v84

    if p37.mode == "sprint" or p37.mode == "lunge" then
        v76 = p37.waterY - p37.eggPos.Y
        v79 = p37.eggVel.Y
        v80 = v76 / math.max(v79, 6)
        v77 = p37.pos + p37.rot:VectorToWorldSpace(p37.mouthOff) - p37.eggPos
        v84 = v77.Magnitude

        local Magnitude = v77.Magnitude

        if Magnitude > 0.001 then
            Magnitude = v77.Unit
            v75 = p37.eggRot:VectorToObjectSpace(Magnitude)
            eggHalf = p37.eggHalf
            v82 = (v75.X / eggHalf.X) ^ 2 + (v75.Y / eggHalf.Y) ^ 2 + (v75.Z / eggHalf.Z) ^ 2
            v81 = math.max(v82, 1E-06)
            v83 = 1 / math.sqrt(v81)
        else
            v83 = 0
        end

        v76 = v84 - v83 - p37.strikeGap

        if v76 > 0 then
            Magnitude = v80 * 0.6
            v84 = v76 / math.max(Magnitude, 0.08)
            p37.urgent = math.min(v84, 170)
        end
    end

    v76, v80, v77, v79 = p36:Plan(p37)
    v84 = p37.pos + p37.rot:VectorToWorldSpace(p37.mouthOff)

    local X, Y, Y2, v85, eggHalf2, v86, v87

    if p37.mode == "leave" then
        v83 = p37.pos - p37.eggPos
        v82 = if v83.Magnitude > 0.001 then v83.Unit else Vector3.new(0, 0, 0)
        v86 = (Vector3.new(0, -0.8, 0) + v82 * 0.6).Unit * 18 - p37.vel
        v83 = v74 * 130

        if v83 < v86.Magnitude then
            v86 = v86.Unit * v83
        end

        p37.vel += v86
        p37.pos += p37.vel * v74
        p37.alpha = p37.fadeFrom * (1 - Smoothstep(p37.modeT / p37.fadeTime))
    else
        v83 = p36:HuntDir(p37, p37.t)
        v87 = p37.eggPos
        v81 = p37.eggRot:VectorToObjectSpace(v83)
        eggHalf2 = p37.eggHalf
        X = (v81.X / eggHalf2.X) ^ 2 + (v81.Y / eggHalf2.Y) ^ 2 + (v81.Z / eggHalf2.Z) ^ 2
        Y2 = math.max(X, 1E-06)
        v83 = v87 + v83 * (1 / math.sqrt(Y2) + p37.gap) - p37.rot:VectorToWorldSpace(p37.mouthOff)
        v86 = p37.vel - p37.eggVel
        v87 = (v83 - p37.pos) * v76

        if v77 < v87.Magnitude then
            v87 = v87.Unit * v77
        end

        v83 = v87 - v86
        v87 = v80 * v74

        if v87 < v83.Magnitude then
            v83 = v83.Unit * v87
        end

        p37.vel = p37.eggVel + v86 + v83
        p37.pos += p37.vel * v74
        p37.alpha = Smoothstep(p37.t / p37.emergeTime)
        v84 = p37.pos + p37.rot:VectorToWorldSpace(p37.mouthOff)
        v87 = v84 - p37.eggPos
        v86 = v87.Magnitude

        if v86 > 0.001 then
            v83 = v87 / v86
            v85 = p37.eggRot:VectorToObjectSpace(v83)
            v81 = p37.eggHalf
            eggHalf2 = (v85.X / v81.X) ^ 2 + (v85.Y / v81.Y) ^ 2 + (v85.Z / v81.Z) ^ 2
            Y = math.max(eggHalf2, 1E-06)
            eggHalf = 1 / math.sqrt(Y) + 0.3

            if v86 < eggHalf then
                p37.pos += v83 * (eggHalf - v86)
                v82 = -p37.vel:Dot(v83)

                if v82 > 0 then
                    p37.vel += v83 * v82
                end
            end
        end

        v87 = p37.pos - p37.eggPos
        v86 = v87.Magnitude

        if v86 > 0.001 then
            eggHalf = v87 / v86
            v81 = p37.eggRot:VectorToObjectSpace(eggHalf)
            eggHalf2 = p37.eggHalf
            X = (v81.X / eggHalf2.X) ^ 2 + (v81.Y / eggHalf2.Y) ^ 2 + (v81.Z / eggHalf2.Z) ^ 2
            Y2 = math.max(X, 1E-06)
            v82 = 1 / math.sqrt(Y2) + p37.bodyHalf.X

            if v86 < v82 then
                p37.pos += eggHalf * (v82 - v86)
            end
        end
    end

    v77 = p37.waterY - p37.bodyHalf.Y * 0.8 - 0.6

    if v77 < p37.pos.Y then
        v86 = p37.pos.X
        eggHalf = p37.pos.Z
        p37.pos = Vector3.new(v86, v77, eggHalf)

        if p37.vel.Y > 0 then
            v86 = p37.vel.X
            eggHalf = p37.vel.Z
            p37.vel = Vector3.new(v86, 0, eggHalf)
        end

        if p37.mode == "lunge" and v77 < p37.eggPos.Y then
            p36:Snap(p37)
            p36:Leave(p37, 0.8)
        end
    end

    local v88

    if p37.mode == "leave" or p37.mode == "emerge" then
        v88 = if p37.vel.Magnitude > 1 then p37.vel.Unit else p37.rot.LookVector

        if p37.mode == "emerge" then
            v88 = v88:Lerp((p37.eggPos - v84).Unit, Smoothstep(p37.t / p37.noticeAt))
        end
    else
        v88 = p37.eggPos - v84
        v88 = if v88.Magnitude > 0.001 then v88.Unit else p37.rot.LookVector
    end

    eggHalf = p37.rot.LookVector
    v82 = Vector3.new(eggHalf.X, 0, eggHalf.Z)
    v84 = if v82.Magnitude < 0.001 then Vector3.new(0, 0, 1) else v82.Unit
    eggHalf = Vector3.new(v88.X, 0, v88.Z)

    if not (eggHalf.Magnitude < 0.001) then
        v84 = eggHalf.Unit
    end

    v86 = math.clamp(math.asin((math.clamp(v88.Y, -1, 1))), -0.9599310885968813, 0.9599310885968813)
    v88 = v84 * math.cos(v86) + Vector3.new(0, 1, 0) * math.sin(v86)
    v86 = p37.lastFwd
    v87 = Vector3.new(v86.X, 0, v86.Z)
    v76 = if v87.Magnitude < 0.001 then v84 else v87.Unit
    v86 = math.atan2(v76:Cross(v84).Y, (v76:Dot(v84))) / v74
    p37.lastFwd = v88
    eggHalf = p37.bank
    p37.bank = eggHalf + (math.clamp(-v86 * 0.16, -0.4886921905584123, 0.4886921905584123) - eggHalf) * (1 - math.exp(v74 * -6))
    v86 = CFrame.lookAt(Vector3.new(0, 0, 0), v88) * CFrame.Angles(0, 0, p37.bank)
    v87 = p37.rot
    eggHalf2 = -v79 * v74
    p37.rot = v87:Lerp(v86, 1 - math.exp(eggHalf2))
    v86 = math.clamp(p37.vel.Magnitude / 40, 0, 1)
    v88 = v86 * 5.1 + 2.4
    v84 = v86 * 7 + 4
    eggHalf = p37.flick
    v81 = 0 - eggHalf
    p37.flick = eggHalf + v81 * (1 - math.exp(v74 * -4))
    p37.wiggle += v88 * v74 * 2 * 3.141592653589793
    v86 = math.rad(v84 + 14 * p37.flick) * math.sin(p37.wiggle)
    v88 = p37.mouthOff * 0.55
    v84 = CFrame.new(v88) * CFrame.Angles(0, v86, 0) * CFrame.new(-v88)
    p37.body.CFrame = CFrame.new(p37.pos) * p37.rot * v84
    eggHalf = p37.jawOpen
    v82 = p37.jawTarget
    v85 = p37.jawRate
    p37.jawOpen = eggHalf + (v82 - eggHalf) * (1 - math.exp(-v85 * v74))
    v87 = p37.joint
    v82 = p37.restC0
    v85 = CFrame.Angles
    v87.C0 = v82 * v85(-math.rad(30 * p37.jawOpen), 0, 0)

    for _, v90 in ipairs(p37.parts) do
        v90.Transparency = 1 - p37.alpha
    end

    if p37.highlight.Enabled then
        v86 = Smoothstep((p37.t - (p37.flashAt or -10)) / 0.4)
        v88 = p37.flashFill + (0.84 - p37.flashFill) * v86
        p37.highlight.FillTransparency = 1 - (1 - v88) * p37.alpha
        p37.highlight.OutlineTransparency = 1 - p37.alpha
    end

    local v91

    if p37.billboard.Enabled then
        if p37.mode == "leave" then
            eggHalf = p37.shrinkFrom or 1
            v81 = p37.modeT / 0.25
            eggHalf2 = math.clamp(v81, 0, 1)
            v91 = eggHalf * (1 - (eggHalf2 ^ 3 * 2.70158 - eggHalf2 ^ 2 * 1.70158))
            v91 = math.max(v91, 0)
        else
            eggHalf = (p37.t - p37.noticeAt) / 0.42
            v82 = math.clamp(eggHalf, 0, 1)
            v84 = (v82 - 1) ^ 3 * 2.70158 + 1 + (v82 - 1) ^ 2 * 1.70158
            v85 = -7 * (p37.t - (p37.pulseAt or -10))
            v79 = math.exp(v85) * 0.3 + 1
            v85 = p37.t * 2.6 * 2 * 3.141592653589793
            v74 = math.sin(v85) * 0.06 + 1
            v91 = v84 * v79 * v74
        end

        p37.bangScale.Scale = v91
        eggHalf = p37.bang
        v81 = p37.t * 2.6 * 3.141592653589793
        eggHalf.Rotation = math.sin(v81) * 7
        p37.bang.TextTransparency = 1 - p37.alpha
        p37.bangStroke.Transparency = 1 - p37.alpha
    end

    if not p37.lowTier and p37.mode ~= "leave" then
        v91 = p37.trail
        v85 = p37.vel.Magnitude / 35
        v91.Rate = math.clamp(v85, 0, 1) * 14
    end

    if p37.mode ~= "leave" or not (p37.modeT >= p37.fadeTime) then
        return true
    end

    p37.model:Destroy()

    return false
end

function t1.Update(p40, p41) -- line: 797
    local E = p40.E

    if E then
        if not p40:Step(E, p41, true) then
            p40.E = nil
        end
    elseif not p40.UsedThisCast then
        local Fish = p40.Sub.FishSchool.Fish

        if Fish then
            for _, v92 in ipairs(Fish) do
                if p40:IsTarget(v92) then
                    p40.UsedThisCast = true
                    p40:Begin(v92)

                    if p40.E then
                        p40:Step(p40.E, p41, true)
                    end

                    return
                end
            end
        end
    end
end

function t1.Stop(p42) -- line: 827
    -- upvalues: RunService (copy)
    p42.UsedThisCast = false

    local E = p42.E

    p42.E = nil

    if not E then
        return
    end

    p42:Leave(E, 0.3)

    local connection

    connection = RunService.RenderStepped:Connect(function(p43) -- line: 836
        -- upvalues: p42 (copy), E (copy), connection (ref)
        local Step = p42.Step
        local ok, result = pcall(Step, p42, E, p43, false)

        if ok and result then
            return
        end

        connection:Disconnect()

        if E.model.Parent then
            E.model:Destroy()
        end

        if not ok then
            warn(string.format("catch_chase_exit_failed: %s", (tostring(result))))
        end
    end)
end

return t1
