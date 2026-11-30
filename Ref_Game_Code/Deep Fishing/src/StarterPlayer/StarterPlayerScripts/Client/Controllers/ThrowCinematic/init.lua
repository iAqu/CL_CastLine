-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local UserInputService = game:GetService("UserInputService")
local Arc = require(game.ReplicatedStorage.Shared.Modules.Fishing.Arc)
local CatchFight = require(game.ReplicatedStorage.Shared.Modules.Fishing.CatchFight)
local RodThrowVFX = require(game.ReplicatedStorage.Shared.Modules.VFX.RodThrowVFX)
local Sea = require(game.ReplicatedStorage.Shared.Modules.World.Sea)
local Trail = require(game.ReplicatedStorage.Shared.Modules.Items.Trail)
local TrailFX = require(game.ReplicatedStorage.Shared.Modules.Items.TrailFX)
local t1 = {
    Perfect = 0.6,
    Good = 0.45,
    Bad = 0.3
}
local t2 = {
    "ArcStart",
    "BounceStart",
    "DiveStart",
    "HoldStart",
    "PullStart",
    "ReturnStart",
    "LastFishAboveAt"
}
local t3 = {
    "ArcStart",
    "BounceStart"
}
local t4 = {
    [Enum.KeyCode.A] = -1,
    [Enum.KeyCode.Left] = -1,
    [Enum.KeyCode.D] = 1,
    [Enum.KeyCode.Right] = 1
}

local function isGamepad(p1) -- line: 58
    return string.sub(p1.Name, 1, 7) == "Gamepad"
end

local v1 = Color3.fromRGB(225, 240, 250)
local t5 = {
    Perfect = 1.25,
    Good = 1,
    Bad = 0.7
}
local t6 = {}
local Tool, descendant

local function getRodAttachment() -- line: 119
    -- upvalues: Players (copy), Tool (ref), descendant (ref)
    local Character = Players.LocalPlayer.Character
    local Tool2 = Character and Character:FindFirstChildOfClass("Tool")

    if not Tool2 then
        return nil
    end

    if Tool2 == Tool and descendant and descendant:IsDescendantOf(Tool2) then
        return descendant
    end

    Tool = Tool2
    descendant = nil

    for _, descendant2 in ipairs(Tool2:GetDescendants()) do
        if descendant2:IsA("Attachment") and descendant2.Name == "RodAttachment" then
            descendant = descendant2
            break
        end
    end

    return descendant
end

function t6.CloseInterfaces(p2) -- line: 138
    local v2 = p2.UI and p2.UI.Manager
    local v3 = v2 and v2.Opened and v2.Opened.Frames

    if v3 then
        for i = #v3, 1, -1 do
            local v4 = v3[i]
            local v5 = v4 and v2:Get(v4.Name)

            if v5 and v5.Close then
                v5:Close()
            end
        end
    end
end

function t6.RefreshSimple(p3) -- line: 153
    local v6 = p3.PlayerData:Get()
    local v7 = v6 and v6.Experiments
    local v8 = type(v7) == "table" and v7.SimpleCast == true

    p3.Simple = v8
    p3.Sub.Effects.Simple = v8
    p3.Sub.ThrowCamera.Calm = v8
end

function t6.BeginCharge(p4) -- line: 162
    -- upvalues: Players (copy)
    if p4.Active then
        return
    end

    local Character = Players.LocalPlayer.Character

    if not Character then
        p4.Modules.Fishing.ThrowCodes.Report("client", "no_character")

        return
    end

    p4.OutroToken = nil
    p4.Active = true
    p4.Sub.FightFX:Wake()
    p4:RefreshSimple()
    p4.AwaitingServer = false
    p4.ThrowFired = false
    p4.ReleaseToken = nil

    local v9 = p4.PlayerData:Get()

    p4.RecordToBeat = p4.Config.WorldsConfig.ThrowRecord(v9)

    local Fishing = rawget(p4.Controllers, "Fishing")
    local v10 = Fishing and rawget(Fishing, "FishesReceivedNotification")

    if v10 then
        v10:SnapshotIndex(v9)
    end

    p4:CloseInterfaces()
    p4.Sub.CharacterLock:Lock()
    p4.Sub.HUDVisibility:Hide()
    p4.Controllers.Boat:SetCasting(true)
    p4.LookConn = p4:StartLaneLook(Character)
    p4.Sub.RodFlex:Reset()
    p4.ChargeStart = os.clock()
    p4.Sub.RodAnimations:PlayCharge()
    p4.Sub.ThrowCamera:BeginCharge()

    if not rawget(p4, "Simple") then
        p4.Sub.ChargeFX:Begin()
    end
end

function t6.UpdateCharge(p5, p6, p7) -- line: 203
    if p5.Active then
        p5.Sub.ThrowCamera:UpdateCharge(p6, p7)
        p5.Sub.ChargeFX:Update(p6)
        p5:DrawRod()
    end
end

function t6.DrawsRod(p8) -- line: 212
    local CastFeel = p8.Config.PolishConfig.CastFeel

    return CastFeel.Enabled and CastFeel.Draw and not rawget(p8, "Simple") and p8.Sub.RodAnimations.Charging == true
end

function t6.DrawRod(p9) -- line: 217
    if p9:DrawsRod() then
        local CastFeel = p9.Config.PolishConfig.CastFeel
        local v12 = math.clamp((os.clock() - (p9.ChargeStart or os.clock())) / CastFeel.DrawRamp, 0, 1)

        p9.Sub.RodFlex:Draw(CastFeel.DrawDeg * v12 * (2 - v12))
    end
end

function t6.ChargeBeat(p10) -- line: 226
    if p10.Active then
        p10.Sub.ChargeFX:Beat()

        if p10:DrawsRod() then
            p10.Sub.RodFlex:Nudge(-p10.Config.PolishConfig.CastFeel.DrawFlick)
        end
    end
end

function t6.StartLaneLook(_, p12) -- line: 236
    -- upvalues: RunService (copy), Sea (copy)
    local PrimaryPart = p12.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local Humanoid = p12:FindFirstChildOfClass("Humanoid")

    if Humanoid and Humanoid.SeatPart then
        return nil
    end

    return RunService.RenderStepped:Connect(function(p13) -- line: 245
        -- upvalues: PrimaryPart (copy), Sea (copy)
        local v13 = CFrame.lookAt(PrimaryPart.Position, PrimaryPart.Position + Sea.CAST_AXIS)

        PrimaryPart.CFrame = PrimaryPart.CFrame:Lerp(v13, (math.clamp(p13 * 10, 0, 1)))
    end)
end

function t6.ReleaseCharge(p14, p15) -- line: 251
    -- upvalues: t1 (copy)
    if p14.Active then
        if p14.Sub.RodAnimations.Charging then
            p14.PendingHookPower = p15 or 0
            p14.Sub.RodAnimations.Charging = false
            p14.Sub.ChargeFX:End()
            p14.Sub.RodFlex:Loose()

            local ThrowTier = p14.Controllers.Fishing.ThrowTier

            p14.Sub.ThrowCamera:Release(ThrowTier)
            p14.Modules.Sound.Play({
                Name = "WindWoosh",
                Volume = t1[ThrowTier or "Bad"] or 0.3
            })
            p14:FireThrow()

            local CastFeel = p14.Config.PolishConfig.CastFeel

            if CastFeel.Enabled and CastFeel.EarlySwing and p14.AwaitingServer then
                p14.Sub.RodAnimations:PlayThrow(false, (rawget(p14, "ReplyTime")))
            end
        else
            p14.Modules.Fishing.ThrowCodes.Report("client", "not_charging")

            if not p14.ThrowFired then
                p14:EndImmediate()
            end
        end
    end
end

function t6.PlayRelease(p16) -- line: 279
    local ThrowFiredAt = rawget(p16, "ThrowFiredAt")

    if ThrowFiredAt then
        local CastFeel = p16.Config.PolishConfig.CastFeel
        local v16 = math.min(os.clock() - ThrowFiredAt, CastFeel.ReplyMax)
        local ReplyTime = rawget(p16, "ReplyTime")

        p16.ReplyTime = if ReplyTime then ReplyTime + (v16 - ReplyTime) * CastFeel.ReplyBlend else v16
        p16.ThrowFiredAt = nil
    end

    p16.Sub.RodAnimations:ServerReady()
end

local v17

function t6.GetHookCapacity(p17) -- line: 293
    if p17.CollectAll then
        return 1e999
    end

    local v18 = p17.PlayerData:Get()
    local v19 = p17.Config.UpgradesConfig.KeyForData(v18)
    local v20 = p17.Config.UpgradesConfig.LevelOf(v18, "Capacity", v19)
    local v21 = p17.Config.WorldsConfig.ForPlayerData(v18).UpgradeEffect or 1

    return p17.Config.UpgradesConfig.CapacityValue(v20, v21, v19) + p17.Modules.Items.Enchant.Add(v18, "HookSlots") + (p17.CapBonus or 0) + (p17.PotionCap or 0)
end

function t6.GetBagRoom(p18) -- line: 306
    -- upvalues: v17 (ref)
    if p18.CollectAll then
        return 1e999
    end

    if v17 == nil then
        local function v22() -- line: 311
            -- upvalues: p18 (copy)
            return p18.Services.Backpack:GetCap()
        end

        local ok, result = pcall(v22)

        if not ok or not result then
            return p18:GetHookCapacity()
        end

        v17 = math.max(result.Cap - result.Count, 0)
    end

    return v17
end

function t6.GetBaitCapacity(p19) -- line: 322
    return (math.min(p19:GetHookCapacity(), p19:GetBagRoom()))
end

function t6.CaughtFishCount(p20) -- line: 326
    return #(p20.CaughtNames or {}) - (p20.CaughtFinds or 0)
end

function t6.CaughtRoomCount(p21) -- line: 330
    return p21:CaughtFishCount() - (p21.CaughtBypass or 0)
end

function t6.ClearObstacles(p22) -- line: 334
    for _, v24 in ipairs(p22.Obstacles or {}) do
        if v24.Parent then
            v24:Destroy()
        end
    end

    p22.Obstacles = nil
    p22.ObstacleBounds = nil
end

function t6.SetupObstacles(p23, p24) -- line: 344
    p23.Obstacles = {}
    p23.ObstacleBounds = {}

    for _, v25 in ipairs(p24 or {}) do
        local v26 = p23.Content.Item.Obstacle:Build(v25.Name, v25.CFrame, v25.Scale)

        if v26 then
            v26.Parent = workspace
            table.insert(p23.Obstacles, v26)

            local BoundingBox, BoundingBox2 = v26:GetBoundingBox()

            p23.ObstacleBounds[v26] = {
                Centre = BoundingBox.Position,
                Radius = BoundingBox2.Magnitude / 2
            }
        end
    end
end

function t6.NearestObstacleScale(p25, p26) -- line: 360
    local v27, Magnitude

    for _, v28 in ipairs(p25.Obstacles or {}) do
        if v28.Parent then
            local Magnitude2 = (v28:GetPivot().Position - p26).Magnitude

            if not Magnitude or Magnitude2 < Magnitude then
                Magnitude = Magnitude2
                v27 = v28
            end
        end
    end

    if v27 and Magnitude and Magnitude <= 120 then
        local GetScale = v27.GetScale
        local ok, result = pcall(GetScale, v27)

        if ok and typeof(result) == "number" then
            return result
        end
    end

    return 1
end

function t6.RegisterObstacleHit(p27) -- line: 384
    p27.ObstacleHits = (p27.ObstacleHits or 0) + 1

    if p27.ObstacleHits < 2 then
        return
    end

    p27.Sub.ThrowCamera:Shake((math.min(1.4 + (p27.ObstacleHits - 2) * 0.5, 3)))
end

function t6.ResetObstacleHits(p28) -- line: 396
    p28.ObstacleHits = 0
end

local t7 = { "Bounce1", "Bounce2", "Bounce2Enable" }

function t6.SetupBounceVFX(p29, p30) -- line: 412
    -- upvalues: t7 (copy)
    local EmitModule = p29.Vendors.EmitModule

    if not EmitModule.setup then
        EmitModule.init()
    end

    p29:ClearBounceVFX()

    local Attachments = p29.Prefabs:FindFirstChild("Attachments")
    local Bounce = Attachments and Attachments:FindFirstChild("Bounce")

    if not Bounce then
        warn("bounce_vfx_prefabs_missing: Prefabs.Attachments.Bounce")

        return
    end

    local t8 = {}

    for _, v30 in ipairs(t7) do
        local v31 = Bounce:FindFirstChild(v30)

        if v31 then
            local clone = v31:Clone()

            clone.Parent = p30
            t8[v30] = clone
        else
            warn("bounce_vfx_prefab_missing:", v30)
        end
    end

    p29.BounceVFX = t8
end

function t6.PlayBounceContact(p31, p32) -- line: 439
    local BounceVFX = rawget(p31, "BounceVFX")

    if BounceVFX then
        p31.BounceEmits = (rawget(p31, "BounceEmits") or 0) + 1

        if p31.BounceEmits == 1 then
            if BounceVFX.Bounce1 and not rawget(p31, "Simple") then
                p31.Vendors.EmitModule.emit(BounceVFX.Bounce1)
            end
        else
            if BounceVFX.Bounce2 and not rawget(p31, "Simple") then
                p31.Vendors.EmitModule.emit(BounceVFX.Bounce2)
            end

            if not (p32 and p32 >= 1.15) then
                local v32 = if p32 then p32 <= 0.6 else nil

                if not p32 or not v32 then
                    p31.Modules.Sound.Play("Ringing_Jump")
                else
                    p31.Sub.Effects:PlayPitched("Ringing_Jump", nil, 0.8)
                end
            else
                p31.Sub.Effects:PlayPitched("Ringing_Jump", nil, math.min(p32 - 1, 2) * 0.12 + 1)
            end

            p31:SetBounceTrail(true)
        end
    end
end

function t6.SetBounceTrail(p33, p34) -- line: 464
    if rawget(p33, "BounceTrailOn") == p34 then
        return
    end

    p33.BounceTrailOn = p34

    local BounceVFX = rawget(p33, "BounceVFX")
    local v34 = BounceVFX and BounceVFX.Bounce2Enable

    p33:SetBounceSound(if p34 then v34 else nil)

    if not (not v34 or p34 and rawget(p33, "Simple")) then
        for _, descendant in ipairs(v34:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = p34
            end
        end
    end
end

function t6.SetBounceSound(p35, p36) -- line: 482
    -- upvalues: SoundService (copy)
    local BounceSound = rawget(p35, "BounceSound")

    if BounceSound then
        BounceSound:Stop()
        BounceSound:Destroy()
        p35.BounceSound = nil
    end

    if p36 then
        local v35 = SoundService:FindFirstChild("Sizzle", true)

        if not (v35 and v35:IsA("Sound")) then
            warn("bounce_vfx_sound_missing:", "Sizzle")
        else
            local clone = v35:Clone()

            clone.Looped = true
            clone.PlayOnRemove = false
            clone.Parent = p36
            p35.BounceSound = clone
            clone:Play()
        end
    end
end

function t6.ClearBounceVFX(p37) -- line: 505
    p37:SetBounceTrail(false)
    p37.BounceVFX = nil
    p37.BounceEmits = 0
end

function t6.HideDestroyedObstacle(p38, p39) -- line: 511
    local v36, Magnitude

    for _, v37 in ipairs(p38.Obstacles or {}) do
        if v37.Parent then
            local Magnitude2 = (v37:GetPivot().Position - p39).Magnitude

            if not Magnitude or Magnitude2 < Magnitude then
                Magnitude = Magnitude2
                v36 = v37
            end
        end
    end

    if v36 and Magnitude and Magnitude <= 120 then
        if not rawget(p38, "Simple") then
            p38.Sub.Effects:ShatterModel(v36, (Vector3.new(0, 0, -1)))
        end

        v36:Destroy()
    end
end

function t6.ObstacleAt(p40, p41) -- line: 529
    local BoundsCache = rawget(p40, "BoundsCache")

    if not BoundsCache then
        BoundsCache = {}
        p40.BoundsCache = BoundsCache
    end

    for _, v38 in ipairs(BoundsCache) do
        if v38.Point == p41 then
            if v38.Model and v38.Model.Parent then
                return v38.Model, v38.Centre, v38.Radius
            end

            return nil, nil, nil
        end
    end

    local v39, Magnitude

    for _, v40 in ipairs(p40.Obstacles or {}) do
        if v40.Parent then
            local Magnitude2 = (v40:GetPivot().Position - p41).Magnitude

            if not Magnitude or Magnitude2 < Magnitude then
                Magnitude = Magnitude2
                v39 = v40
            end
        end
    end

    local t9 = {
        Point = p41
    }

    if v39 and Magnitude and Magnitude <= 120 then
        local ObstacleBounds = rawget(p40, "ObstacleBounds")
        local v41 = ObstacleBounds and ObstacleBounds[v39]

        if v41 then
            local Centre, Radius = v41.Centre, v41.Radius

            t9.Model = v39
            t9.Centre = Centre
            t9.Radius = Radius
        else
            local BoundingBox, BoundingBox2 = v39:GetBoundingBox()
            local BoundingBoxPosition = BoundingBox.Position
            local v42 = BoundingBox2.Magnitude / 2

            t9.Model = v39
            t9.Centre = BoundingBoxPosition
            t9.Radius = v42
        end
    end

    table.insert(BoundsCache, t9)

    return t9.Model, t9.Centre, t9.Radius
end

function t6.FramedBounds(p42, p43) -- line: 572
    local v43, v44, v45 = p42:ObstacleAt(p43)

    if v43 and v44 and v45 then
        local v46 = p42.Content.Item.Obstacle.Items[v43.Name]

        if not v46 or v46.Air then
            return v44, v45, false
        end

        return p43, v45, true
    end

    return nil, nil, false
end

function t6.HoldFrame(p44, p45) -- line: 584
    p44.FrameHold = {
        Point = p45,
        Until = os.clock() + 0.7
    }
end

function t6.FrameTarget(p46) -- line: 588
    local ApproachPoint = rawget(p46, "ApproachPoint")
    local v47, v48, v49, v50

    if ApproachPoint and p46.ContactRemaining then
        v47, v48, v49 = p46:FramedBounds(ApproachPoint)

        if v47 then
            local v52 = math.clamp(1 - p46.ContactRemaining / p46:CastSpeed() / 1, 0, 1)

            v50 = v52 * v52 * (3 - v52 * 2)
        else
            v47 = nil
            v48 = nil
            v50 = 0
            v49 = false
        end
    else
        v50 = 0
        v49 = false
    end

    local FrameHold = rawget(p46, "FrameHold")
    local v53 = not rawget(p46, "ImpactApproach") and (rawget(p46, "ApproachAlpha") or 0) > 0
    local v54 = v49 and v50 > 0
    local v55, v56, v57, v61, v63
    local v58 = v47
    local v59 = v48
    local v60 = v50
    local v62 = v49

    if not FrameHold or not (os.clock() < FrameHold.Until) or not (v50 < 1) or v53 or v54 then
        v61 = false
    else
        v55, v56, v57 = p46:FramedBounds(FrameHold.Point)

        local ContactRemaining = rawget(p46, "ContactRemaining")

        if not ContactRemaining or rawget(p46, "ImpactApproach") then
            v63 = 1
        else
            local v65 = math.clamp((ContactRemaining / p46:CastSpeed() - 1.2) / 0.35, 0, 1)

            v63 = v65 * v65 * (3 - v65 * 2)
        end

        if v55 and v63 > 0 then
            v62 = v57
            v58 = v55
            v59 = v56
            v60 = v63
            v61 = true
        else
            v61 = false
        end
    end

    return v58, v59, v60, v61, v62
end

local t10 = {
    "Ringing_Jump",
    "WindWoosh"
}

local function legLaunch(p47, p48, p49, p50) -- line: 619
    local v66 = math.max(p49, 0.001)

    return (p48 - p47) / v66 + Vector3.new(0, p50 * 4 / v66, 0)
end

function t6.HopBeat(p51, p52, p53, p54) -- line: 624
    local Position = p53.Position
    local v69 = p53.Duration or 0.3
    local v70 = p53.Height or 0
    local v71 = math.max(v69, 0.001)
    local v74 = (Position - p52) / v71 + Vector3.new(0, v70 * 4 / v71, 0)
    local v76 = (rawget(p51, "ArcVelocity") or Vector3.new(0, 0, 0)).Magnitude / math.max(p51:CastSpeed(), 0.001)
    local v77 = if v76 > 1 then v74.Magnitude / v76 else 1

    if p54 and v77 >= 1.15 then
        p51.Sub.Effects:PlayPitched("WindWoosh", nil, (math.min(1 + (v77 - 1) * 0.18, 1.5)))
    end

    return v77
end

function t6.StickAt(p55, p56, p57, p58, p59, p60, p61) -- line: 634
    -- upvalues: GuiService (copy)
    p55.Stick = nil

    local CastFeel = p55.Config.PolishConfig.CastFeel
    local v79, v80

    if not CastFeel.Enabled or not CastFeel.ContactHold or rawget(p55, "Simple") or GuiService.ReducedMotionEnabled then
        v80 = true
    else
        v79 = if p58 then CastFeel.HoldSuper
            elseif p59 then CastFeel.HoldDestroy
            elseif p60 and p61 >= 1.15 then CastFeel.HoldBurst
            else 0
        v80 = false
    end

    if not v80 and not (v79 <= 0) then
        local v82 = math.max(p57.Duration or 0.3, 0.001)
        local v84 = math.max(p55:CastSpeed(), 0.001)
        local Position = p57.Position
        local v85 = p57.Height or 0
        local v86 = math.max(v82, 0.001)
        local v89 = ((Position - p56) / v86 + Vector3.new(0, v85 * 4 / v86, 0)).Magnitude * v84
        local v92 = math.min(v79, CastFeel.HoldMaxStuds * math.max(p55.Sub.ThrowCamera.ZoomScale or 1, 1) / math.max(v89, 0.001))
        local v94 = math.min(CastFeel.HoldRejoin, v82 / v84 * CastFeel.HoldHopShare)

        if not (v94 <= v92 * 2) then
            p55.Stick = {
                Hold = v92,
                Rejoin = v94
            }
        end
    end
end

function t6.StickLag(p62, p63, p64) -- line: 659
    local Stick = rawget(p62, "Stick")

    if not (Stick and p62.BounceStart and p62.BounceFrom) then
        return nil
    end

    local v96 = math.max(p62:CastSpeed(), 0.001)
    local v98 = math.max(os.clock() - p62.BounceStart, 0) / v96

    if Stick.Rejoin <= v98 then
        p62.Stick = nil

        return nil
    end

    local v99 = 0

    if Stick.Hold < v98 then
        local v100 = Stick.Rejoin - Stick.Hold

        v99 = Stick.Rejoin * ((v98 - Stick.Hold) / v100) ^ (v100 / Stick.Rejoin)
    end

    local v103 = v99 * v96 / math.max(p63.Duration or 0.3, 0.001)

    return p62.BounceFrom:Lerp(p63.Position, v103) + Vector3.new(0, 4 * (p63.Height or 1) * v103 * (1 - v103), 0) - p64
end

function t6.SuperBounce(p65) -- line: 680
    -- upvalues: t10 (copy)
    for v106, v107 in ipairs(t10) do
        p65.Modules.Sound.Play({
            Name = v107,
            PlaybackSpeed = if v106 == 1 then 0.78 else nil
        })
    end

    p65.Sub.ThrowCamera:Punch("Perfect")
end

function t6.BumpCombo(p66, p67, p68, p69) -- line: 687
    local FishingHUD = p66.FishingHUD

    if FishingHUD then
        FishingHUD:AddCombo(p69 or p66:BounceGain(p67), p68)
    end
end

function t6.BounceGain(p70, p71) -- line: 695
    if p71 and p70.BounceBase and p70.ThrowOrigin then
        local Magnitude = ((p70.BounceBase - p70.ThrowOrigin) * Vector3.new(1, 0, 1)).Magnitude

        return ((p71 - p70.ThrowOrigin) * Vector3.new(1, 0, 1)).Magnitude - Magnitude
    end

    return 0
end

function t6.RequestReel(p72, p73) -- line: 705
    if p72.ReelRequested then
        return
    end

    p72.ReelRequested = true
    p72.CatchWindowOver = true
    p72.AimLocked = true

    if p72.LeftHUD then
        p72.LeftHUD:SetEndRunVisible(false)
    end

    p72.Events.Client("ReelBait"):Fire(true, p73 == true)
end

function t6.DoubleSpeedOffered(p74) -- line: 718
    local Moments = rawget(p74.Controllers, "Moments")

    return not (Moments and Moments:IsCalm()) or p74.EndRunOffered == true
end

function t6.SetFishingProdsPhase(p75, p76) -- line: 723
    if p75.LeftHUD then
        p75.LeftHUD:SetFishingProdsPhase(p76)
        p75.LeftHUD:SetDoubleSpeedVisible(p76 == "Throwing" and p75:DoubleSpeedOffered())
    end
end

local t12 = {
    ["More Fish"] = Color3.fromRGB(86, 232, 205),
    ["Mutation Luck"] = Color3.fromRGB(205, 112, 255),
    ["Freeze Fish"] = Color3.fromRGB(170, 228, 255),
    ["Collect All"] = Color3.fromRGB(255, 214, 92)
}
local v108 = Color3.fromRGB(255, 140, 60)
local v109 = Color3.fromRGB(126, 255, 128)

function t6.ResumeDoubleSpeed(p77) -- line: 767
    local v110 = p77.Utils.Common.Resume(p77.PlayerData:Get())
    local v111 = v110 ~= nil and v110.DoubleSpeed == true

    task.spawn(function() -- line: 770
        -- upvalues: p77 (copy), v111 (copy)
        task.wait(5)

        local v112 = p77.PlayerData:Get()

        if not (v112 and v112.IsInGroup) then
            return
        end

        local v113 = type(v112.Settings) == "table" and v112.Settings.DoubleSpeed == true

        if (v111 or v113) and not p77:DoubleSpeedEnabled() then
            p77:SetDoubleSpeed(true)
        end
    end)
end

function t6.ProductActivated(p78, p79, p80, p81) -- line: 784
    -- upvalues: t12 (copy)
    local v114 = t12[p79] or Color3.new(1, 1, 1)

    if p78.LeftHUD then
        p78.LeftHUD:ProdsPunch(p79)
    end

    p78.Sub.Effects:PlayPitched("Power_Upgrade", 0.7, 1)
    p78.Sub.Effects:ProductPulse(v114, nil, p81)
    p78.Sub.Effects:ProductBanner(p80, v114, p78.ActiveBait)
end

function t6.QueueDivePayoff(p82, p83) -- line: 794
    if p82.DiveStart or rawget(p82, "DiveBegun") then
        p83()

        return
    end

    local v115 = rawget(p82, "DivePayoffs") or {}

    p82.DivePayoffs = v115
    table.insert(v115, p83)
end

function t6.FlushDivePayoffs(p84) -- line: 804
    p84.DiveBegun = true

    local DivePayoffs = rawget(p84, "DivePayoffs")

    if not (DivePayoffs and #DivePayoffs > 0) then
        return
    end

    p84.DivePayoffs = {}

    local ThrowId = p84.ThrowId

    task.delay(0.45, function() -- line: 812
        -- upvalues: p84 (copy), DivePayoffs (copy), ThrowId (copy)
        if p84.Active and p84.ThrowId == ThrowId then
            for _, v116 in ipairs(DivePayoffs) do
                v116()
            end
        end
    end)
end

function t6.OnMoreFish(p85, p86) -- line: 822
    -- upvalues: CatchFight (copy)
    local FishSchool = p85.Sub.FishSchool
    local v117 = FishSchool:SpawnExtra(p86, true)

    if v117 <= 0 then
        return
    end

    p85.CapBonus = (p85.CapBonus or 0) + v117

    local v118 = FishSchool.Fish or {}
    local t13 = {}

    for i = #v118 - v117 + 1, #v118 do
        table.insert(t13, v118[i])
    end

    if not p85.WatchFightSlacked then
        for _, v120 in ipairs(t13) do
            if CatchFight.Required(p85.Content.Item.Fish:Get(v120.name, true)) then
                p85.WatchFightSlacked = true
                p85.WatchExtra = (p85.WatchExtra or 0) + 90
                break
            end
        end
    end

    local FishingHUD = p85.FishingHUD

    if FishingHUD then
        FishingHUD:SetMarkerCap(#v118)
        FishingHUD:AddSchoolTotal(v117)
    end

    p85:ProductActivated("More Fish", string.format("+%d MORE FISH!", v117))
    p85:QueueDivePayoff(function() -- line: 849
        -- upvalues: p85 (copy), t13 (copy)
        p85:RevealExtras(t13)
    end)
end

function t6.RevealExtras(p87, p88) -- line: 854
    -- upvalues: t12 (copy)
    local FishSchool = p87.Sub.FishSchool
    local ThrowId = p87.ThrowId
    local v121 = t12["More Fish"]

    task.spawn(function() -- line: 858
        -- upvalues: p87 (copy), p88 (copy), FishSchool (copy), ThrowId (copy), v121 (copy)
        for v122, v123 in ipairs(p88) do
            if not p87.Active or p87.ThrowId ~= ThrowId or not FishSchool.Fish then
                return
            end

            local v124 = FishSchool:RevealExtra(v123)

            if v124 then
                p87.Sub.Effects:ArrivalPuff(v124, v121)
                p87.Sub.Effects:ScaleIn(v123.model, v123.size or 1)
                p87.Sub.Effects:PullTrail(v123.model, v121, 0.9)
                p87.Sub.Effects:PlayPitched("BubblePop", 0.45, math.min(v122, 12) * 0.05 + 0.85)
                task.wait(0.09)
            end
        end
    end)
end

function t6.OnCollectAll(p89, p90) -- line: 875
    -- upvalues: t12 (copy)
    p89.CollectAll = true

    local FishSchool = p89.Sub.FishSchool
    local ThrowId = p89.ThrowId
    local v125 = t12["Collect All"]
    local v126 = p89.HangPoint or Vector3.new(0, 0, 0)
    local t14 = {}

    for _, v127 in ipairs(FishSchool.Fish or {}) do
        local model = v127.model and v127.model.Parent and v127.model.PrimaryPart

        if model and not v127.caught and not v127.boss and not v127.escaped then
            table.insert(t14, {
                v127,
                (model.Position - v126).Magnitude
            })
        end
    end

    table.sort(t14, function(p91, p92) -- line: 888
        return p91[2] < p92[2]
    end)

    if not p90 then
        p89:ProductActivated("Collect All", "COLLECT ALL!")
    end

    p89.Sub.Effects:PlayPitched("SwishReverse", 0.8, 0.9)
    p89.Sub.Effects:ProductWave(v125, 50)
    p89.Sub.ThrowCamera:Dolly(0.1)

    if #t14 == 0 then
        return
    end

    local v129 = math.clamp(1.1 / #t14, 0.035, 0.07)

    task.spawn(function() -- line: 901
        -- upvalues: p89 (copy), p90 (copy), FishSchool (copy), ThrowId (copy), v125 (copy), t14 (copy), v129 (copy)
        for _, v130 in ipairs(t14) do
            if not p89.Active or p89.ThrowId ~= ThrowId then
                return
            end

            local v131 = v130[1]

            if not v131.caught and not v131.escaped and v131.model.Parent then
                if p90 then
                    p89.Sub.AbilityFX:Grab(v131)
                end

                p89.Sub.Effects:PullTrail(v131.model, v125, 0.4)

                if v131.fighting then
                    p89.Sub.CatchMinigame:Finish(true)
                else
                    FishSchool:CompleteGrab(v131)
                end

                task.wait(v129)
            end
        end
    end)
end

function t6.OnMutationLuck(p93, p94) -- line: 923
    local FishSchool = p93.Sub.FishSchool
    local t16 = {}

    for _, v132 in ipairs(p94) do
        if type(v132) == "table" and FishSchool:ApplyMutation(v132[1], v132[2], false) then
            table.insert(t16, v132[1])
        end
    end

    local v134 = #t16

    p93:ProductActivated("Mutation Luck", if v134 == 1 then "+1 MUTATION!" elseif v134 > 1 then string.format("+%d MUTATIONS!", v134) else "MUTATION LUCK!")

    if v134 ~= 0 then
        p93:QueueDivePayoff(function() -- line: 937
            -- upvalues: p93 (copy), t16 (copy)
            p93:MutationSurge(t16)
        end)
    end
end

function t6.MutationSurge(p95, p96) -- line: 942
    -- upvalues: t12 (copy)
    local FishSchool = p95.Sub.FishSchool
    local ThrowId = p95.ThrowId

    task.spawn(function() -- line: 945
        -- upvalues: p95 (copy), p96 (copy), FishSchool (copy), ThrowId (copy), t12 (copy)
        task.wait(0.35)

        if not p95.Active or p95.ThrowId ~= ThrowId then
            return
        end

        p95.Sub.Effects:ProductPulse(t12["Mutation Luck"], 0.6)

        local n1 = 0

        for _, v136 in ipairs(p96) do
            if not p95.Active or p95.ThrowId ~= ThrowId then
                return
            end

            local v137 = FishSchool:FindByIndex(v136)

            if v137 and FishSchool:StrikePending(v137, n1 % 2 == 1) then
                n1 += 1
                task.wait(0.16)
            end
        end
    end)
end

function t6.OnFreezeFish(p97, p98) -- line: 965
    -- upvalues: t12 (copy)
    local FishSchool = p97.Sub.FishSchool

    FishSchool:Freeze()

    local v138 = t12["Freeze Fish"]

    if not p98 then
        p97:ProductActivated("Freeze Fish", "FROZEN!", 0.86)
    end

    p97.Sub.Effects:PlayPitched("Blizzard", 0.7, 1.05)
    p97.Sub.Effects:ProductWave(v138, 46, {
        frost = true,
        ringTime = 0.9
    })
    p97.Sub.ThrowCamera:Dolly(0.1)

    local v139 = p97.HangPoint or Vector3.new(0, 0, 0)
    local ThrowId = p97.ThrowId

    for _, v140 in ipairs(FishSchool.Fish or {}) do
        local model = v140.model and v140.model.Parent and v140.model.PrimaryPart

        if model and not v140.caught and not v140.special and not v140.fleeing and not v140.escaped then
            task.delay((model.Position - v139).Magnitude / 40, function() -- line: 980
                -- upvalues: p97 (copy), v138 (copy), ThrowId (copy), v140 (copy)
                if p97.Active and p97.ThrowId == ThrowId then
                    p97.Sub.Effects:FrostFish(v140, v138)
                end
            end)
        end
    end
end

function t6.PurchasePaused(p99, p100) -- line: 989
    -- upvalues: Players (copy)
    if Players.LocalPlayer:GetAttribute("PendingPurchase") ~= true then
        return false
    end

    local v142 = p99.PurchaseHeld or 0

    if v142 >= 60 then
        return false
    end

    p99.PurchaseHeld = v142 + p100

    return true
end

function t6.CastSpeed(p101) -- line: 1001
    return p101.Config.DoubleSpeedConfig.Scale(p101.DoubleSpeedState)
end

function t6.DoubleSpeedEnabled(p102) -- line: 1005
    local DoubleSpeedState = p102.DoubleSpeedState

    return DoubleSpeedState ~= nil and DoubleSpeedState.Enabled == true
end

function t6.SetDoubleSpeed(p103, p104) -- line: 1010
    -- upvalues: v109 (copy)
    local DoubleSpeedConfig = p103.Config.DoubleSpeedConfig
    local DoubleSpeedState = p103.DoubleSpeedState

    if not DoubleSpeedState then
        DoubleSpeedState = DoubleSpeedConfig.New()
        p103.DoubleSpeedState = DoubleSpeedState
    end

    local v143 = p104 == true

    if v143 == DoubleSpeedState.Enabled then
        return
    end

    DoubleSpeedConfig.Flip(DoubleSpeedState, v143)
    p103.Events.Client("DoubleSpeed"):Fire(true, v143)

    if not (v143 and p103.Active) then
        return
    end

    p103.Sub.Effects:ProductPulse(v109, 0.72)
    p103.Sub.ThrowCamera:Dolly(0.1)
    p103.Sub.Effects:PlayPitched("Power_Upgrade", 0.6, 1.25)
end

function t6.EndRunPressed(p105) -- line: 1030
    if p105.Active and not p105.AwaitingServer and p105.ActiveBait and not p105.CatchWindowOver and not p105.ReturnStart and not p105.ReelRequested and not p105.HoldStart then
        if not (p105.Catchable or p105.DiveStart or p105.PullStart) then
            if p105.ArcStart or p105.BounceStart then
                p105.Events.Client("CancelThrow"):Fire(true)
                p105:EndImmediate()
            end
        else
            p105.EarlyOutPending = true

            if p105.LeftHUD then
                p105.LeftHUD:SetEndRunVisible(false)
            end
        end
    end
end

function t6.FireThrow(p106) -- line: 1053
    if p106.ThrowFired then
        return
    end

    p106.ThrowFired = true
    p106.AwaitingServer = true
    p106.ThrowFiredAt = os.clock()

    local t17 = {}

    p106.ReleaseToken = t17
    p106.RequestId = (rawget(p106, "RequestId") or 0) + 1
    p106.Events.Client("ThrowRod"):Fire(true, p106.PendingHookPower or 0, p106.RequestId)
    task.delay(10, function() -- line: 1064
        -- upvalues: p106 (copy), t17 (copy)
        if p106.Active and p106.AwaitingServer and p106.ReleaseToken == t17 then
            p106.Modules.Fishing.ThrowCodes.Report("client", "server_timeout")
            p106.Events.Client("CancelThrow"):Fire(true)
            p106:EndImmediate()
        end
    end)
end

function t6.BeginFlight(p107) -- line: 1073
    -- upvalues: Players (copy), RodThrowVFX (copy), Trail (copy), TrailFX (copy), t5 (copy), getRodAttachment (copy)
    if p107.Active and p107.ActiveBait then
        p107.Modules.Sound.Play("Throw")
        p107.Modules.Sound.Play(p107.Controllers.Fishing.ThrowTier == "Perfect" and "ThrowPerfect" or "ThrowNormal")

        local v144 = getRodAttachment()

        if v144 then
            p107.ArcFrom = v144.WorldPosition
        end

        p107.Sub.RodFlex:Whip(t5[p107.Controllers.Fishing.ThrowTier or "Bad"] or 0.7)

        if p107.ArcFrom and p107.ActiveLanding and p107.ArcDuration then
            p107.ArcStart = os.clock()
        else
            p107.ArcStart = nil
        end

        if p107.Controllers.Fishing.ThrowTier == "Perfect" and not rawget(p107, "Simple") then
            p107.Sub.Effects:StartPerfectFire(p107.ActiveBait)

            local Character = Players.LocalPlayer.Character
            local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

            if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
                p107.Modules.VFX.ParticleVFX.Play(HumanoidRootPart, p107.Modules.VFX.ParticleVFX.Effect("Boost"), 0.6)
            end
        end

        RodThrowVFX.Play(Players.LocalPlayer.Character, p107.Content.Item.Skin:GetShown(p107.PlayerData:Get()))
        p107:StopTrailFX()

        local v145 = Trail.Equipped(p107.PlayerData:Get())

        if v145 then
            p107.TrailFX = TrailFX.Attach(p107.ActiveBait, v145)
        else
            p107.TrailFX = nil
        end

        if p107.TrailFX then
            if p107.ArcFrom and p107.ActiveLanding then
                p107.TrailFX:Step(p107.ActiveLanding - p107.ArcFrom, (math.max(p107.Sub.ThrowCamera.ZoomScale or 1, 1)))
            end

            p107.TrailFX:Launch()
            p107.TrailFXLast = nil
        end

        p107:StartAim()
        p107.Sub.ThrowCamera:Begin(p107.ActiveBait)
        p107.Sub.ThrowCamera:Punch(p107.Controllers.Fishing.ThrowTier)
    end
end

function t6.ArcPosition(p108, p109) -- line: 1109
    p108.ImpactApproach = false
    p108.ContactRemaining = nil
    p108.ApproachPoint = false
    p108.StickOffset = nil

    if p108.ArcStart and p108.ArcFrom and p108.ArcTo and p108.ArcDuration then
        local v148 = (os.clock() - p108.ArcStart) / p108.ArcDuration

        if v148 < 1 then
            p108.ImpactApproach = p108.ArcImpact == true

            if p108.ImpactApproach then
                p108.ApproachPoint = p108.ArcTo
                p108.ApproachSuper = p108.ArcSuper == true
            end

            p108.ContactRemaining = (1 - v148) * p108.ArcDuration

            return p108.ArcFrom:Lerp(p108.ArcTo, v148) + Vector3.new(0, 4 * (p108.ArcHeight or 0) * v148 * (1 - v148), 0)
        end

        local v151 = p108.ArcStart + p108.ArcDuration

        p108.ArcStart = nil

        if p108.BounceList and #p108.BounceList > 0 then
            local v152 = p108:HopBeat(p108.ArcTo, p108.BounceList[1], p108.ArcImpact == true and not p108.ArcDestroy)

            p108:StickAt(p108.ArcTo, p108.BounceList[1], p108.ArcSuper, p108.ArcDestroy, p108.ArcImpact, v152)

            if p108.ArcDestroy then
                p108:HoldFrame(p108.ArcTo)

                if p108.ArcSuper then
                    p108:SuperBounce()
                end

                p108.Sub.Effects:DestroyBurst(p108.ArcTo, p108:NearestObstacleScale(p108.ArcTo))
                p108:HideDestroyedObstacle(p108.ArcTo)
                p108:RegisterObstacleHit()
            elseif p108.ArcImpact then
                p108.Sub.Scenery:React(p108.ArcTo, p108.ArcNormal, p108.ArcVelocity, p108.ArcSuper, v152)
                p108:HoldFrame(p108.ArcTo)

                if p108.ArcSuper then
                    p108:SuperBounce()
                end

                p108.Sub.Effects:BounceImpact(p108.ArcTo, p108:NearestObstacleScale(p108.ArcTo))
                p108:RegisterObstacleHit()
                p108:PlayBounceContact(v152)
            else
                p108.Modules.Sound.Play("WaterDrop")
                p108:PlayBounceContact()
            end

            p108.BounceBase = p108.ArcTo
            p108:BumpCombo(p108.BounceList[1].Position, p108.BounceList[1].Duration, p108.BounceList[1].Gain)
            p108.BounceIndex = 1
            p108.BounceFrom = p108.ArcTo
            p108.BounceStart = v151
        elseif p108.DiveTo and p108.DiveDuration then
            p108.DiveStart = v151
            p108:SetFishingProdsPhase("Fishing")
            p108:FlushDivePayoffs()
        end
    end

    if p108.BounceStart and p108.BounceList then
        local v153 = p108.BounceList[p108.BounceIndex or 1]

        if v153 then
            local v156 = (os.clock() - p108.BounceStart) / math.max(v153.Duration or 0.3, 0.001)

            if not (v156 < 1) then
                local v158 = p108.BounceStart + math.max(v153.Duration or 0.3, 0.001)

                p108.BounceFrom = v153.Position
                p108.BounceIndex = (p108.BounceIndex or 1) + 1

                if p108.BounceList[p108.BounceIndex] then
                    local v159 = p108:HopBeat(v153.Position, p108.BounceList[p108.BounceIndex], v153.Impact == true and not v153.Destroy)

                    p108:StickAt(v153.Position, p108.BounceList[p108.BounceIndex], v153.Super, v153.Destroy, v153.Impact, v159)

                    if v153.Destroy then
                        p108:HoldFrame(v153.Position)

                        if v153.Super then
                            p108:SuperBounce()
                        end

                        p108.Sub.Effects:DestroyBurst(v153.Position, p108:NearestObstacleScale(v153.Position))
                        p108:HideDestroyedObstacle(v153.Position)
                        p108:RegisterObstacleHit()
                    elseif v153.Impact then
                        p108.Sub.Scenery:React(v153.Position, v153.Normal, p108.ArcVelocity, v153.Super, v159)
                        p108:HoldFrame(v153.Position)

                        if v153.Super then
                            p108:SuperBounce()
                        end

                        p108.Sub.Effects:BounceImpact(v153.Position, p108:NearestObstacleScale(v153.Position))
                        p108:RegisterObstacleHit()
                        p108:PlayBounceContact(v159)
                    else
                        p108.Modules.Sound.Play("WaterDrop")
                        p108:PlayBounceContact()
                    end

                    p108:BumpCombo(p108.BounceList[p108.BounceIndex].Position, p108.BounceList[p108.BounceIndex].Duration, p108.BounceList[p108.BounceIndex].Gain)
                    p108.BounceStart = v158
                else
                    p108:SetBounceTrail(false)
                    p108.BounceStart = nil
                    p108.Stick = nil
                    p108.ArcTo = v153.Position

                    if p108.DiveTo and p108.DiveDuration then
                        p108.DiveStart = v158
                        p108:SetFishingProdsPhase("Fishing")
                        p108:FlushDivePayoffs()
                    end
                end

                return v153.Position
            end

            p108.ImpactApproach = v153.Impact == true

            if p108.ImpactApproach then
                p108.ApproachPoint = v153.Position
                p108.ApproachSuper = v153.Super == true
            end

            p108.ContactRemaining = (1 - math.max(v156, 0)) * math.max(v153.Duration or 0.3, 0.001)

            local v162 = math.max(v156, 0)
            local v165 = p108.BounceFrom:Lerp(v153.Position, v162) + Vector3.new(0, 4 * (v153.Height or 1) * v162 * (1 - v162), 0)

            p108.StickOffset = p108:StickLag(v153, v165)

            return v165
        end

        p108.BounceStart = nil
    end

    if p108.DiveStart and p108.ArcTo and p108.DiveTo and p108.DiveDuration then
        local v166 = (os.clock() - p108.DiveStart) / p108.DiveDuration

        if v166 < 1 then
            if not p108.DiveEntryRatio then
                p108.DiveEntryRatio = math.clamp(math.abs((p108.ArcVelocity or Vector3.new(0, 0, 0)).Y) / math.max((p108.ArcTo.Y - p108.DiveTo.Y) / p108.DiveDuration, 0.001), 0, 3)
                p108.DiveCarry = math.clamp((p108.ArcVelocity or Vector3.new(0, 0, 0)):Dot(p109), -30, 30)
                p108.EntryVelocity = p108.ArcVelocity
            end

            local v171 = p108.DiveEntryRatio * (v166 * v166 * v166 - 2 * v166 * v166 + v166) + (3 * v166 * v166 - 2 * v166 * v166 * v166) + 0.15 * (v166 * v166 * v166 - v166 * v166)

            return p108.ArcTo:Lerp(p108.DiveTo, v171) + p109 * p108:DiveLaneOffset(v166)
        end

        local v172 = p108.DiveStart + p108.DiveDuration

        p108.DiveStart = nil

        if p108.PullUpDuration then
            p108:BaitTug((Vector3.new(0, -math.clamp(math.abs((p108.ArcVelocity or Vector3.new(0, 0, 0)).Y) * 0.8, 10, 22), 0)))
            p108.Sub.Effects:SettlePuff(p108.DiveTo + p109 * p108.AimOffset)

            if (p108.HoldDuration or 0) > 0 then
                p108.HoldStart = v172
                p108.EarlyOutPending = false

                if p108.LeftHUD then
                    p108.LeftHUD:SetEndRunVisible(false)
                end
            else
                p108.PullStart = v172
            end
        end
    end

    if p108.HoldStart and p108.DiveTo then
        if os.clock() - p108.HoldStart < (p108.HoldDuration or 0) then
            return p108.DiveTo + p109 * p108.AimOffset
        end

        local v175 = p108.HoldStart + (p108.HoldDuration or 0)

        p108.HoldStart = nil
        p108.PullStart = v175

        if p108.LeftHUD and p108.EndRunOffered and not p108.CatchWindowOver and not p108.ReelRequested and not p108.EarlyOutPending then
            p108.LeftHUD:SetEndRunVisible(true)
        end
    end

    if p108.PullStart and p108.ArcTo and p108.DiveTo and p108.PullUpDuration then
        if not p108.Catchable then
            p108.PullStart = os.clock()
        end

        local v177 = math.min((os.clock() - p108.PullStart) / p108.PullUpDuration, 1)

        return p108.DiveTo:Lerp(p108.ArcTo, v177) + p109 * p108.AimOffset
    end

    return nil
end

function t6.DiveLaneOffset(p110, p111) -- line: 1280
    return (p110.DiveCarry or 0) * (p110.DiveDuration or 0) * (p111 * p111 * p111 - p111 * 2 * p111 + p111) + p110.AimOffset * (p111 * 3 * p111 - p111 * 2 * p111 * p111)
end

function t6.UpdateBaitScale(p112, p113) -- line: 1291
    local v179 = math.max(p112.Sub.ThrowCamera.ZoomScale or 1, 1)
    local Beam = p113:FindFirstChildOfClass("Beam")

    if Beam then
        local v180 = if p112.LineSnapAt then os.clock() - p112.LineSnapAt else 1e999
        local v182 = math.clamp(1 - v180 / 0.3, 0, 1) * 1.4 + 1
        local v183 = v179 * 0.28 * v182

        Beam.Width0 = v183
        Beam.Width1 = v183

        local UnderLine = p112.UnderLine

        if UnderLine then
            UnderLine.Width0 = v183
            UnderLine.Width1 = v183
        end

        local v184 = if p112.BiteTwangAt then os.clock() - p112.BiteTwangAt else 1e999
        local v185 = math.min(v180, v184)

        if v185 < 0.4 then
            local Magnitude = (p113.Position - (p112.ReturnTargetLast or p113.Position)).Magnitude
            local v186 = if v180 <= v184 then 1 else 0.5
            local v188 = math.max(Magnitude * 0.012, 0.35) * (1 - v185 / 0.4) * v186

            Beam.CurveSize0 = math.sin(v185 * 15 * 3.141592653589793 * 2) * v188
            p112.TwangCurve = Beam.CurveSize0
            p112.TwangLive = true
        elseif p112.TwangLive then
            p112.TwangLive = false
            p112.TwangCurve = 0
            Beam.CurveSize0 = 0
        end
    end

    local TrailA = p113:FindFirstChild("TrailA")

    if TrailA and TrailA:IsA("Attachment") then
        TrailA.Position = Vector3.new(v179 * 0.3, 0, 0)
    end

    local TrailB = p113:FindFirstChild("TrailB")

    if TrailB and TrailB:IsA("Attachment") then
        TrailB.Position = Vector3.new(v179 * -0.3, 0, 0)
    end

    local BaitHalo = p113:FindFirstChild("BaitHalo")

    if BaitHalo and BaitHalo:IsA("BasePart") then
        local v192 = p113.Size * math.clamp(v179, 1, 16)
        local v194 = 1 - math.clamp((v179 - 1.35) / 0.8, 0, 1) * 0.55

        if p112.HaloPart ~= BaitHalo then
            p112.HaloPart = BaitHalo
            p112.HaloSize = nil
            p112.HaloTransparency = nil
        end

        if p112.HaloSize ~= v192 then
            p112.HaloSize = v192
            BaitHalo.Size = v192
        end

        if p112.HaloTransparency ~= v194 then
            p112.HaloTransparency = v194
            BaitHalo.Transparency = v194
        end
    end

    p112.Sub.Effects:ScalePerfectFire(v179)
    p112:StepTrailFX(p113, v179)
end

function t6.StepTrailFX(p114, p115, p116) -- line: 1351
    local TrailFX = p114.TrailFX

    if not TrailFX then
        return
    end

    local elapsed = os.clock()
    local TrailFXLast = p114.TrailFXLast
    local v195 = if TrailFXLast and TrailFXLast.At < elapsed then (p115.Position - TrailFXLast.Position) / (elapsed - TrailFXLast.At) else Vector3.new(0, 0, 0)

    p114.TrailFXLast = {
        Position = p115.Position,
        At = elapsed
    }
    TrailFX:Step(v195, p116)
end

function t6.StopTrailFX(p117) -- line: 1366
    if p117.TrailFX then
        p117.TrailFX:Stop()
        p117.TrailFX = nil
    end

    p117.TrailFXLast = nil
end

function t6.UpdateFlight(p118, p119, p120) -- line: 1374
    local v196, v197, v198

    if p118.ReturnStart then
        v197 = true
        v198 = 0
        v196 = "return"
    elseif p118.ArcStart or p118.BounceStart then
        v197 = true
        v198 = 0.6
        v196 = "arc"
    else
        if p120 and p118.HangPoint and p118.HangPoint.Y < p120.Y - 0.5 then
            v198 = 0
            v196 = "under"
        else
            v198 = 0.6
            v196 = "surface"
        end

        v197 = false
    end

    if v196 == p118.FlightKey then
        return
    end

    p118.FlightKey = v196

    if v196 ~= "arc" then
        p118:StopTrailFX()
    end

    local BaitTrail = p119:FindFirstChild("BaitTrail")

    if BaitTrail and BaitTrail:IsA("Trail") then
        BaitTrail.Enabled = v197
    end

    local Beam = p119:FindFirstChildOfClass("Beam")

    if Beam then
        Beam.CurveSize1 = v198
    end
end

function t6.ReturnPosition(p121) -- line: 1402
    -- upvalues: Arc (copy), getRodAttachment (copy)
    if not (p121.ReturnStart and p121.ReturnFrom and p121.ReturnDuration) then
        return nil
    end

    if p121.ShowcaseHold then
        return p121.Sub.RareShowcase:BaitPosition()
    end

    local v199 = os.clock() - p121.ReturnStart
    local v200 = p121.ClimbDuration or 0
    local SurfaceTo = p121.SurfaceTo

    if SurfaceTo and v199 < v200 then
        return p121.ReturnFrom:Lerp(SurfaceTo, Arc.ReelSurfaceProgress(v199 / v200, p121.SurfaceEntryRatio, p121.BreachExitRatio))
    end

    local v201 = getRodAttachment()
    local v202 = if v201 then v201.WorldPosition else p121.ReturnTargetLast

    if v202 then
        p121.ReturnTargetLast = v202

        local v203 = p121.FlightDuration or 0
        local v204 = v199 - v200

        if not (v203 <= 0 or v203 <= v204) then
            local v205 = Arc.ReelFlight(SurfaceTo or p121.ReturnFrom, v202, p121.BreachSpeed or 0, v203, v204, p121.ReturnArcHeight)

            if not p121.SnapFired and v203 * 0.16 <= v204 then
                p121.SnapFired = true
                p121:OnLineSnap(v205, v202)
            end

            return v205
        end

        p121.ReturnStart = nil
        p121:OnBaitHome(v202)
    end

    return nil
end

function t6.BaitCFrame(p122, p123, p124) -- line: 1446
    local BaitAxisFrom = p122.BaitAxisFrom

    p122.BaitAxisFrom = p123

    local v206

    if BaitAxisFrom then
        local v207 = (p123 - BaitAxisFrom) / math.max(p124, 1E-04)
        local Magnitude = v207.Magnitude

        v206 = if Magnitude > 0.001 then (Vector3.new(0, 1, 0)):Lerp(v207 / Magnitude, math.clamp(Magnitude / 120, 0, 1) * 0.7) else Vector3.new(0, 1, 0)
    else
        v206 = Vector3.new(0, 1, 0)
    end

    local v210 = if v206.Magnitude > 0.001 then v206.Unit else Vector3.new(0, 1, 0)
    local v213 = (p122.BaitAxis or v210):Lerp(v210, (math.clamp(p124 * 12, 0, 1)))

    if v213.Magnitude > 0.001 then
        v210 = v213.Unit
    end

    p122.BaitAxis = v210

    local v214 = (if math.abs(v210.Y) > 0.99 then Vector3.new(0, 0, 1) else Vector3.new(0, 1, 0)):Cross(v210)
    local v215 = if v214.Magnitude > 1E-04 then v214.Unit else Vector3.new(1, 0, 0)

    return CFrame.fromMatrix(p123, v215, v210)
end

function t6.HaulScale(p125) -- line: 1467
    local n2 = 0
    local n3 = 0

    for _, v216 in ipairs(p125.Sub.FishSchool.Fish or {}) do
        if v216.caught then
            n2 += 1
            n3 = math.max(n3, v216.markerScore or 0)
        end
    end

    return (math.clamp(n2 * 0.1 + 0.7 + n3 * 0.06, 0.7, 1.8))
end

function t6.SnapDelay(p126) -- line: 1478
    return (p126.FlightDuration or 0) * 0.16
end

function t6.OnLineSnap(p127, p128, p129) -- line: 1482
    p127.LineSnapAt = os.clock()
    p127.Sub.Effects:LineSnap(p128, p129, p127:HaulScale())
end

function t6.OnBaitHome(p130, p131) -- line: 1487
    if p130.HomeFired then
        return
    end

    p130.HomeFired = true

    local v219 = p130:HaulScale()

    p130.Sub.RodFlex:Yank(v219)
    p130.Sub.Effects:ArrivalBurst(p131, v219)

    if p130.LandedPending then
        p130.LandedPending = false
        task.defer(function() -- line: 1498
            -- upvalues: p130 (copy)
            p130:OnServerLanded()
        end)
    end
end

function t6.BaitTug(p132, p133) -- line: 1504
    p132.TugVel = (p132.TugVel or Vector3.new(0, 0, 0)) + p133
end

function t6.ResetTug(p134) -- line: 1508
    p134.TugOffset = Vector3.new(0, 0, 0)
    p134.TugVel = Vector3.new(0, 0, 0)
end

function t6.StepTug(p135, p136) -- line: 1513
    local v220 = p135.TugOffset or Vector3.new(0, 0, 0)
    local v221 = p135.TugVel or Vector3.new(0, 0, 0)
    local v222 = math.clamp(p136, 1E-04, 0.03333333333333333)
    local v223 = v221 + (-v220 * 150 - v221 * 13) * v222
    local v224 = v220 + v223 * v222

    if v224.Magnitude > 2.5 then
        v224 = v224.Unit * 2.5
    end

    p135.TugOffset = v224
    p135.TugVel = v223

    return v224
end

local function bezierPoint(p137, p138, p139, p140, p141) -- line: 1526
    local v225 = 1 - p141

    return p137 * (v225 * v225 * v225) + p138 * (v225 * 3 * v225 * p141) + p139 * (v225 * 3 * p141 * p141) + p140 * (p141 * p141 * p141)
end

function t6.EnsureUnderLineTrace(p142) -- line: 1531
    -- upvalues: v1 (copy)
    local UnderTrace = p142.UnderTrace

    if UnderTrace then
        return UnderTrace
    end

    local Model = Instance.new("Model")

    Model.Name = "UnderLineTrace"

    local v226 = table.create(16)

    for i = 1, 16 do
        local Part = Instance.new("Part")

        Part.Shape = Enum.PartType.Cylinder
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Material = Enum.Material.SmoothPlastic
        Part.Color = Color3.new(1, 1, 1)
        Part.Parent = Model
        v226[i] = Part
    end

    local Highlight = Instance.new("Highlight")

    Highlight.FillColor = v1
    Highlight.FillTransparency = 0.4
    Highlight.OutlineTransparency = 1
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.Parent = Model

    local t18 = {
        Shown = false,
        Model = Model,
        Parts = v226,
        CFrames = table.create(16)
    }

    p142.UnderTrace = t18

    return t18
end

function t6.TraceUnderLine(p143, p144, p145) -- line: 1563
    local v227 = p143.Sub.Effects.Submerged == true
    local v228 = p143:EnsureUnderLineTrace()

    if v228.Shown ~= v227 then
        v228.Shown = v227

        local Model = v228.Model

        if v227 then
            Model.Parent = p145
        else
            Model.Parent = nil
        end

        p144.Enabled = not v227
    end

    if not v227 then
        return
    end

    local Attachment0, Attachment1 = p144.Attachment0, p144.Attachment1

    if not Attachment0 or not Attachment1 then
        return
    end

    local WorldPosition = Attachment0.WorldPosition
    local WorldPosition2 = Attachment1.WorldPosition
    local v229 = WorldPosition + Attachment0.WorldAxis * p144.CurveSize0
    local v230 = WorldPosition2 - Attachment1.WorldAxis * p144.CurveSize1
    local Width0 = p144.Width0
    local Parts, CFrames = v228.Parts, v228.CFrames
    local v231 = WorldPosition

    for i = 1, 16 do
        local v232 = i / 16
        local v233 = 1 - v232
        local v234 = WorldPosition * (v233 * v233 * v233) + v229 * (v233 * 3 * v233 * v232) + v230 * (v233 * 3 * v232 * v232) + WorldPosition2 * (v232 * v232 * v232)
        local Magnitude = (v234 - v231).Magnitude

        Parts[i].Size = Vector3.new(Magnitude + Width0, Width0, Width0)

        local v237 = (v231 + v234) / 2

        v231 = v234

        if Magnitude > 1E-04 then
            CFrames[i] = CFrame.lookAt(v237, v234) * CFrame.Angles(0, 1.5707963267948966, 0)
        else
            CFrames[i] = CFrame.new(v237)
        end
    end

    workspace:BulkMoveTo(Parts, CFrames, Enum.BulkMoveMode.FireCFrameChanged)
end

function t6.UpdateUnderLine(p146, p147, p148) -- line: 1597
    local HangPoint = p146.HangPoint

    if p148 ~= nil and HangPoint ~= nil and HangPoint.Y < p148.Y - 0.5 and not p146.ShowcaseHold then
        local Beam = p147:FindFirstChildOfClass("Beam")

        if Beam then
            local UnderAnchor = p146.UnderAnchor

            if not UnderAnchor then
                local Attachment1 = Beam.Attachment1

                if not Attachment1 then
                    return
                end

                p146.UnderBaitAttachment = Attachment1
                UnderAnchor = Instance.new("Part")
                UnderAnchor.Name = "UnderLineAnchor"
                UnderAnchor.Anchored = true
                UnderAnchor.CanCollide = false
                UnderAnchor.CanQuery = false
                UnderAnchor.CanTouch = false
                UnderAnchor.CastShadow = false
                UnderAnchor.Transparency = 1
                UnderAnchor.Size = Vector3.new(0.2, 0.2, 0.2)

                local Attachment = Instance.new("Attachment")

                Attachment.Name = "SurfaceAttachment"
                Attachment.Parent = UnderAnchor

                local Beam2 = Instance.new("Beam")

                Beam2.Name = "UnderLine"
                Beam2.Attachment0 = Attachment
                Beam2.Attachment1 = Attachment1
                Beam2.Width0 = Beam.Width0
                Beam2.Width1 = Beam.Width1
                Beam2.Color = Beam.Color
                Beam2.Transparency = Beam.Transparency
                Beam2.LightEmission = Beam.LightEmission
                Beam2.FaceCamera = true
                Beam2.Segments = 16
                Beam2.Parent = UnderAnchor
                UnderAnchor.Parent = p147
                Beam.Attachment1 = Attachment
                Beam.Segments = 32
                p146.UnderAnchor = UnderAnchor
                p146.UnderLine = Beam2
                p146.UnderSurfaceAttachment = Attachment

                local Attachment0 = Beam.Attachment0

                if Attachment0 then
                    p146.UnderRodOrientation = Attachment0.Orientation
                else
                    p146.UnderRodOrientation = nil
                end
            end

            local v238 = p146.RenderPoint or HangPoint
            local v240 = math.max(p148.Y - v238.Y, 0)
            local Attachment0 = Beam.Attachment0
            local v241 = if Attachment0 then Attachment0.WorldPosition else Vector3.new(v238.X, p148.Y + 1, v238.Z)
            local v243 = (v241 - v238) * Vector3.new(1, 0, 1)
            local v244 = if v243.Magnitude > 0.001 then v243.Unit else Vector3.new(0, 0, 0)
            local v246 = math.min(v240 * 0.5, 35)
            local v247 = Vector3.new(v238.X, p148.Y, v238.Z) + v244 * v246

            UnderAnchor.CFrame = CFrame.new(v247)

            local v248 = v247 - v241
            local v249 = (if v248.Magnitude > 0.001 then v248.Unit else Vector3.new(-0, -1, -0, -0)) * 0.4 - Vector3.new(0, 0.6, 0)
            local v250 = if v249.Magnitude > 0.001 then v249.Unit else Vector3.new(-0, -1, -0, -0)
            local UnderSurfaceAttachment, UnderBaitAttachment, UnderLine = p146.UnderSurfaceAttachment, p146.UnderBaitAttachment, p146.UnderLine

            if UnderSurfaceAttachment and UnderBaitAttachment and UnderLine and Attachment0 then
                UnderSurfaceAttachment.WorldAxis = v250
                UnderBaitAttachment.WorldAxis = Vector3.new(0, 1, 0)

                local v251 = (v247 - v238).Magnitude * 0.6

                UnderLine.CurveSize0 = v251
                UnderLine.CurveSize1 = -v251

                local v253 = math.max(v241.Y - p148.Y, 0.5)

                Beam.CurveSize1 = math.max(math.min(v248.Magnitude * 0.3, 80, v253 * 0.9 / math.max(-v250.Y, 0.2)), 1)
                Attachment0.WorldAxis = Vector3.new(-0, -1, -0, -0)
                Beam.CurveSize0 = (p146.TwangCurve or 0) + math.min(v248.Magnitude * 0.15, 40, v253 * 0.8)
                p146:TraceUnderLine(UnderLine, UnderAnchor)
            end
        end
    elseif p146.UnderAnchor then
        p146:ClearUnderLine(p147)
    end
end

function t6.ClearUnderLine(p149, p150) -- line: 1686
    local UnderBaitAttachment = p149.UnderBaitAttachment
    local v262 = p150 and p150.Parent and p150:FindFirstChildOfClass("Beam")

    if v262 and UnderBaitAttachment and UnderBaitAttachment.Parent then
        v262.Attachment1 = UnderBaitAttachment
        UnderBaitAttachment.Orientation = Vector3.new(-90, 0, 0)
        v262.Segments = 10
        v262.CurveSize1 = 0

        local Attachment0 = v262.Attachment0

        if Attachment0 and p149.UnderRodOrientation then
            Attachment0.Orientation = p149.UnderRodOrientation
        end

        v262.CurveSize0 = p149.TwangCurve or 0
    end

    p149.UnderRodOrientation = nil

    local UnderTrace = p149.UnderTrace

    if UnderTrace then
        UnderTrace.Model:Destroy()
    end

    p149.UnderTrace = nil

    local UnderAnchor = p149.UnderAnchor

    if UnderAnchor then
        UnderAnchor:Destroy()
    end

    p149.UnderAnchor = nil
    p149.UnderLine = nil
    p149.UnderBaitAttachment = nil
    p149.UnderSurfaceAttachment = nil
end

function t6.UpdateRodLoad(p151) -- line: 1716
    local RodFlex = p151.Sub.RodFlex
    local v264 = math.min(p151:CaughtFishCount() * RodFlex.LOAD_PER_FISH, RodFlex.LOAD_FISH_CAP)
    local n4 = 0

    if p151.ReturnStart then
        local v265 = p151.SurfaceDuration or 0

        n4 = if v265 > 0 then math.clamp((os.clock() - p151.ReturnStart) / v265, 0, 1) else 1
    elseif p151.PullStart and p151.PullUpDuration and p151.PullUpDuration > 0 then
        n4 = math.clamp((os.clock() - p151.PullStart) / p151.PullUpDuration, 0, 1)
    elseif not p151.Catchable then
        return
    end

    RodFlex:SetLoad((v264 + (1 - v264) * n4) * p151:HaulScale())
end

function t6.AimKeyAxis(_) -- line: 1735
    -- upvalues: UserInputService (copy), t4 (copy)
    if UserInputService:GetFocusedTextBox() then
        return 0
    end

    local n5 = 0

    for v268, v269 in pairs(t4) do
        if UserInputService:IsKeyDown(v268) then
            n5 += v269
        end
    end

    return (math.clamp(n5, -1, 1))
end

function t6.StartAim(p153) -- line: 1750
    -- upvalues: RunService (copy), UserInputService (copy), Sea (copy), t2 (copy), t3 (copy), v108 (copy)
    p153:StopAim()
    p153.AimPointer = 0
    p153.AimMouseLast = nil
    p153.AimConn = RunService.RenderStepped:Connect(function(p154) -- line: 1754
        -- upvalues: p153 (copy), UserInputService (copy), Sea (copy), t2 (copy), t3 (copy), v108 (copy)
        local CurrentCamera = workspace.CurrentCamera
        local ViewportSize = CurrentCamera.ViewportSize

        if not (ViewportSize.X <= 0) and not (ViewportSize.Y <= 0) then
            local v270 = p153:PurchasePaused(p154)
            local v271

            if v270 then
                for _, v272 in ipairs(t2) do
                    if p153[v272] then
                        p153[v272] += p154
                    end
                end

                local FishSchool = p153.Sub.FishSchool

                if FishSchool.FishStart then
                    FishSchool.FishStart += p154
                end

                v271 = 1
            else
                v271 = p153:CastSpeed()
            end

            if v271 > 1 then
                local v273 = p154 * (v271 - 1)

                for _, v274 in ipairs(t3) do
                    if p153[v274] then
                        p153[v274] -= v273
                    end
                end
            end

            if not v270 and p153.PullStart and p153.Sub.CatchMinigame:IsActive() and (p153.FightHeld or 0) < 90 then
                p153.FightHeld = (p153.FightHeld or 0) + p154

                local v275 = p153.Sub.CatchMinigame:HoldRise()

                if v275 and p153.PullUpDuration and p153.PullUpDuration > 0 then
                    local v276 = (os.clock() - p153.PullStart) / p153.PullUpDuration
                    local v279 = v276 + (v275 - v276) * math.clamp(p154 * 6, 0, 1)

                    p153.PullStart = os.clock() - v279 * p153.PullUpDuration
                else
                    p153.PullStart += p154
                end
            end

            local CAST_AXIS = Sea.CAST_AXIS
            local SIDE_DISTANCE = p153.Sub.ThrowCamera.SIDE_DISTANCE
            local v280 = p153:AimKeyAxis()
            local Name = UserInputService:GetLastInputType().Name
            local v281

            if string.sub(Name, 1, 7) == "Gamepad" then
                local v282 = p153.AimStickX or 0
                local v283 = if math.abs(v282) < 0.15 then 0 else (v282 - math.sign(v282) * 0.15) / 0.85

                v281 = math.clamp((p153.AimPointer or 0) + v283 * 1.8 * p154, -1, 1)
            elseif v280 == 0 then
                local MouseLocation = UserInputService:GetMouseLocation()

                v281 = if p153.AimMouseLast and (MouseLocation - p153.AimMouseLast).Magnitude <= 2 then p153.AimPointer or 0 else math.clamp(MouseLocation.X / ViewportSize.X * 2 - 1, -1, 1)
                p153.AimMouseLast = MouseLocation
            else
                v281 = math.clamp((p153.AimPointer or 0) + v280 * 1.8 * p154, -1, 1)
            end

            p153.AimPointer = v281

            local v288 = math.tan(math.rad(CurrentCamera.FieldOfView) / 2) * SIDE_DISTANCE * (ViewportSize.X / ViewportSize.Y)
            local v289 = if CAST_AXIS:Dot(CurrentCamera.CFrame.RightVector) >= 0 then 1 else -1
            local v291 = math.clamp(v281 * v288 * v289, -50, 50)

            if not p153.AimLocked and not v270 then
                p153.AimOffset = p153.AimOffset + (v291 - p153.AimOffset) * math.clamp(p154 * 18, 0, 1)
            end

            local ActiveBait, ActiveLanding = p153.ActiveBait, p153.ActiveLanding

            if ActiveBait and ActiveBait.Parent then
                local v294 = p153:ArcPosition(CAST_AXIS) or p153:ReturnPosition()

                if v294 then
                    p153.ArcVelocity = if p153.LastArcPos then (v294 - p153.LastArcPos) / math.max(p154, 1E-04) else Vector3.new(0, 0, 0)
                    p153.LastArcPos = v294
                    p153.BaitTarget = v294
                    p153.HangPoint = v294

                    local v296 = v294 + p153:StepTug(p154) + (rawget(p153, "StickOffset") or Vector3.new(0, 0, 0))

                    if p153.PullStart or p153.DiveStart then
                        local v297 = os.clock() * 0.35 * 6.2832

                        v296 += CAST_AXIS * (math.sin(v297) * 0.14) + Vector3.new(0, math.sin(v297 * 1.7 + 1) * 0.07, 0)
                    end

                    p153.RenderPoint = v296
                    ActiveBait.CFrame = p153:BaitCFrame(v296, p154)
                    p153.LastBaitWrite = v296
                else
                    local ActiveBaitPosition = ActiveBait.Position

                    if not p153.BaitTarget or (ActiveBaitPosition - p153.LastBaitWrite).Magnitude > 0.001 then
                        p153.BaitTarget = ActiveBaitPosition
                    end

                    local BaitTarget = p153.BaitTarget

                    if ActiveLanding and p153.BaitTarget.Y < ActiveLanding.Y - 0.5 then
                        BaitTarget = Vector3.new(ActiveLanding.X, p153.BaitTarget.Y, ActiveLanding.Z) + CAST_AXIS * p153.AimOffset
                    end

                    p153.HangPoint = (p153.HangPoint or BaitTarget):Lerp(BaitTarget, (math.clamp(p154 * 25, 0, 1)))

                    local HangPoint = p153.HangPoint

                    if ActiveLanding and p153.BaitTarget.Y < ActiveLanding.Y - 0.5 then
                        HangPoint += Vector3.new(0, math.sin(os.clock() * 2.2) * 0.2, 0)
                    end

                    p153.RenderPoint = HangPoint
                    ActiveBait.CFrame = p153:BaitCFrame(HangPoint, p154)
                    p153.LastBaitWrite = HangPoint
                end

                p153.Modules.Fishing.BaitVisual.Show(ActiveBait)
                p153:UpdateFlight(ActiveBait, ActiveLanding)

                if p153.ImpactApproach then
                    p153.ApproachAlpha = 1
                elseif p153.ContactRemaining then
                    p153.ApproachAlpha = math.clamp(1 - p153.ContactRemaining / (0.5 / v271), 0, 1)
                else
                    p153.ApproachAlpha = 0
                end

                p153.Sub.ThrowCamera:Update(ActiveBait, p154)

                if not v270 then
                    p153.Sub.RareShowcase:Step(p154)
                end

                p153:UpdateBaitScale(ActiveBait)
                p153:UpdateRodLoad()
                p153:UpdateUnderLine(ActiveBait, ActiveLanding)
                p153.Sub.Scenery:Update(p154)
                p153.Sub.Effects:SetWindRush(p153.ApproachAlpha)
                p153.Sub.Effects:UpdateSpeedLines()
                p153.Sub.Effects:UpdateAltitudeBand(p153.HangPoint, ActiveLanding, p153.FlightKey == "arc" or p153.FlightKey == "return")
            end

            p153.Sub.Effects:CheckEntrySplash(p153.HangPoint, ActiveLanding)

            if ActiveLanding then
                p153.Sub.Effects:SetSubmerged(CurrentCamera.CFrame.Position.Y < ActiveLanding.Y)

                if p153.HangPoint then
                    p153.Sub.Effects:UpdateDepthLook((math.max(ActiveLanding.Y - p153.HangPoint.Y, 0)))
                end
            end

            local FishingHUD = p153.FishingHUD

            if FishingHUD and p153.HangPoint then
                if ActiveLanding and not p153.DivePhaseShown and p153.HangPoint.Y < ActiveLanding.Y then
                    p153.DivePhaseShown = true
                    FishingHUD:SetPhase(true)
                    FishingHUD:ResetCombo()
                    p153:ResetObstacleHits()
                    p153:SetBounceTrail(false)
                    p153.Sub.FishTag:Reveal()
                end

                if ActiveLanding then
                    local v308 = math.max(ActiveLanding.Y - p153.HangPoint.Y, 0)

                    FishingHUD:SetDepth(v308, p153.MaxDepth or 50)

                    if v308 > 1 then
                        p153.DepthMeterArmed = true
                    end

                    if p153.DepthMeterArmed and not p153.DepthMeterDone and v308 <= 0.1 then
                        p153.DepthMeterDone = true
                        FishingHUD:HideDepthDisplay()
                    end
                end

                if p153.ThrowOrigin and not p153.DistanceLocked then
                    local Magnitude = ((p153.HangPoint - p153.ThrowOrigin) * Vector3.new(1, 0, 1)).Magnitude

                    if ActiveLanding and p153.HangPoint.Y < ActiveLanding.Y then
                        local Magnitude = ((ActiveLanding - p153.ThrowOrigin) * Vector3.new(1, 0, 1)).Magnitude

                        FishingHUD:SetDistance(Magnitude, p153.ThrowDistance)
                        p153.Sub.WaterZones:SetDistance(Magnitude)

                        if p153.HeaderHUD then
                            p153.HeaderHUD:SetThrowDistance((p153.ThrowSkip or 0) + Magnitude, true, p153.ThrowMaxed)
                        end

                        if (p153.ThrowSkip or 0) + Magnitude > (p153.RecordToBeat or 0) then
                            FishingHUD:ShowNewBest()
                        end

                        p153.DistanceLocked = true
                    else
                        FishingHUD:SetDistance(Magnitude, p153.ThrowDistance)
                        p153.Sub.WaterZones:SetDistance(Magnitude)

                        if p153.HeaderHUD then
                            p153.HeaderHUD:SetThrowDistance((p153.ThrowSkip or 0) + Magnitude)
                        end
                    end
                end

                if ActiveLanding and p153.Sub.FishSchool.Fish then
                    local v309 = if p153.CatchWindowOver then {} else p153.Sub.FishSchool:CollectMarkers(p153.HangPoint, ActiveLanding)

                    FishingHUD:SetFishMarkers(v309, p153.MaxDepth or 50)
                    p153.Sub.FishTag:Sync(v309)
                end
            end

            local v310

            if ActiveBait and ActiveBait.Parent and p153.RenderPoint then
                local Beam = ActiveBait:FindFirstChildOfClass("Beam")
                local v311 = Beam and Beam.Attachment0

                if v311 then
                    local v312 = v311.WorldPosition - p153.RenderPoint

                    v310 = if v312.Magnitude > 0.001 then v312.Unit else Vector3.new(0, 1, 0)
                else
                    v310 = Vector3.new(0, 1, 0)
                end
            else
                v310 = Vector3.new(0, 1, 0)
            end

            if not v270 then
                p153.Sub.FishSchool:Update(p154, p153.RenderPoint or p153.HangPoint or Vector3.new(0, 0, 0), v310)

                if rawget(p153, "AbilityRarest") and p153.Catchable and p153.PullStart then
                    p153.AbilityRarest = nil

                    local v313 = p153.Sub.FishSchool:SummonRarest()

                    if v313 then
                        p153.Sub.Effects:PullTrail(v313.model, v108, 0.4)
                        p153.Sub.AbilityFX:Rarest(v313)
                    end
                end

                p153.Sub.FishSchool:TryGrab(p153.HangPoint or Vector3.new(0, 0, 0))
                p153.Sub.CatchChase:Update(p154)
            end

            if p153.Catchable and not v270 and not p153.ReelRequested and not p153.Sub.CatchMinigame:IsActive() then
                local v314 = p153:CaughtFishCount()
                local HookCapacity = p153:GetHookCapacity()
                local BagRoom = p153:GetBagRoom()
                local v315 = math.min(HookCapacity, BagRoom)

                p153.CapCache = v315

                if p153.EarlyOutPending then
                    p153:RequestReel(true)
                elseif v315 > 0 and (HookCapacity <= v314 or BagRoom <= p153:CaughtRoomCount()) then
                    local Y = (p153.HangPoint or Vector3.new(0, 0, 0)).Y

                    if not (v314 < HookCapacity and p153.Sub.FishSchool:HasBypassAbove(Y) or p153.FindsPastCapacity and p153.Sub.FishSchool:HasFindAbove(Y)) then
                        p153:RequestReel()
                    end
                elseif not p153.PullStart or p153.Sub.FishSchool:HasUncaughtAbove((p153.HangPoint or Vector3.new(0, 0, 0)).Y) then
                    p153.LastFishAboveAt = os.clock()
                elseif os.clock() - (p153.LastFishAboveAt or os.clock()) >= 1.2 then
                    p153:RequestReel()
                end
            end
        end
    end)
end

function t6.StopAim(p155) -- line: 1995
    if p155.AimConn then
        p155.AimConn:Disconnect()
        p155.AimConn = nil
    end
end

function t6.OnServerStarted(p156, p157) -- line: 2002
    -- upvalues: CatchFight (copy)
    if not p156.Active or not p156.AwaitingServer or type(p157) ~= "table" or p157.request ~= rawget(p156, "RequestId") then
        return
    end

    if p157.bait then
        p156.PotionCap = tonumber(p157.potionCap) or 0

        if p156:GetBaitCapacity() <= 0 then
            p156.Utils.Messaging.Notification({
                Text = "Backpack full! Sell some fish",
                Style = "Error",
                Duration = 4
            })
        end

        p156.AwaitingServer = false
        p156.ReleaseToken = nil
        p156.ActiveBait = p157.bait
        p156:RefreshSimple()
        p156:SetupBounceVFX(p157.bait)
        p156.ActiveLanding = p157.landing
        p156.Returning = false
        p156.Catchable = false
        p156.CaughtNames = {}
        p156.CaughtIndices = {}
        p156.CaughtFinds = 0
        p156.CaughtBypass = 0
        p156.FindsPastCapacity = false
        p156.ThrowId = p157.throwId
        p156.BossIndex = p157.boss
        p156.AimOffset = 0
        p156.AimLocked = false
        p156.HangPoint = p157.bait.Parent and p157.bait.Position or p157.landing or Vector3.new(0, 0, 0)
        p156.BaitTarget = nil
        p156.LastBaitWrite = nil
        p156.OutroToken = nil
        p156.ReelRequested = false
        p156.EarlyOutPending = false
        p156.CatchWindowOver = false
        p156.FightHeld = 0
        p156.LastFishAboveAt = nil
        p156.DistanceLocked = false
        p156.DivePhaseShown = false
        p156.DepthMeterArmed = false
        p156.DepthMeterDone = false
        p156.ArcVelocity = nil
        p156.LastArcPos = nil
        p156.DiveEntryRatio = nil
        p156.EntryVelocity = nil
        p156.ContactRemaining = nil
        p156.ApproachAlpha = 0
        p156.ArcFrom = p157.start
        p156.ArcTo = p157.firstLanding or p157.landing
        p156.BounceList = p157.bounces
        p156.BounceIndex = nil
        p156.BounceFrom = nil
        p156.BounceStart = nil
        p156.Stick = nil
        p156.ArcDuration = p157.arcDuration
        p156.ArcHeight = p157.arcHeight
        p156.ArcImpact = p157.arcImpact
        p156.ArcDestroy = p157.arcDestroy
        p156.ArcNormal = p157.arcNormal
        p156.ArcSuper = p157.arcSuper == true
        p156.ApproachPoint = false
        p156.ApproachSuper = false
        p156.FrameHold = false
        p156.BoundsCache = {}
        p156.ArcStart = nil

        local v316

        p156.DiveTo = if p157.landing and p157.depth then p157.landing - Vector3.new(0, p157.depth, 0) else v316
        p156.DiveDuration = p157.diveDuration
        p156.DiveStart = nil
        p156.HoldDuration = p157.holdDuration
        p156.HoldStart = nil
        p156.ReturnDuration = p157.returnDuration
        p156.ReturnArcHeight = p157.returnArcHeight
        p156.ReturnStart = nil
        p156.ReturnTargetLast = nil
        p156.SurfaceDuration = nil
        p156.SurfaceTo = nil
        p156.SurfaceEntryRatio = nil
        p156.BreachExitRatio = nil
        p156.BreachSpeed = nil
        p156.ClimbDuration = nil
        p156.FlightDuration = nil
        p156.BaitAxis = nil
        p156.BaitAxisFrom = nil
        p156.SnapFired = false
        p156.HomeFired = false
        p156.LineSnapAt = nil
        p156.TwangLive = false
        p156.PullUpDuration = p157.pullUpDuration
        p156.PullStart = nil
        p156.FlightKey = nil
        p156:ClearUnderLine(nil)
        p156.CapCache = nil
        p156.BiteTwangAt = nil
        p156.RenderPoint = nil
        p156:ResetTug()
        p156:ClearObstacles()
        p156:SetupObstacles(p157.obstacles)

        if rawget(p156, "Simple") then
            p156.Sub.Scenery:Clear()
        else
            p156.Sub.Scenery:Begin(p157, p157.world)
        end

        local Part = Instance.new("Part")

        Part.Name = "BaitHalo"
        Part.Shape = Enum.PartType.Ball
        Part.Size = p157.bait.Size
        Part.Color = Color3.fromRGB(255, 120, 90)
        Part.Material = Enum.Material.Neon
        Part.Transparency = 1
        Part.CanCollide = false
        Part.CanQuery = false
        Part.Anchored = false
        Part.Massless = true
        Part.CastShadow = false

        local Weld = Instance.new("Weld")

        Weld.Part0 = p157.bait
        Weld.Part1 = Part
        Weld.Parent = Part
        Part.Parent = p157.bait
        p156.Sub.Effects:ResetThrow()
        task.spawn(p156.Sub.GoldenCast.Begin, p156.Sub.GoldenCast, p157)
        task.spawn(p156.Sub.PatienceCast.Begin, p156.Sub.PatienceCast, p157)
        task.spawn(p156.Sub.AbilityFX.Begin, p156.Sub.AbilityFX, p157)
        p156.Sub.Effects:StartWaterWall()
        p156.Sub.Effects:StartWaterFollow()
        p156.Sub.WaterZones:Start()
        p156.Sub.Effects:StartWind()

        local Fishing = p156.UI:Get("Fishing")

        p156.FishingHUD = Fishing
        Fishing:SetMarkerCap(#(p157.school or {}) + #(p157.specials or {}))
        p156.Sub.FishSchool:Spawn(p157)
        p156.MaxDepth = p157.depth or 50
        p156.ThrowOrigin = p157.bait.Position
        p156.ThrowDistance = ((p157.landing - p156.ThrowOrigin) * Vector3.new(1, 0, 1)).Magnitude
        Fishing:ResetCombo()
        p156:ResetObstacleHits()
        p156.ThrowSkip = tonumber(p157.skip) or 0
        p156.ThrowMaxed = p157.maxed == true
        p156.HeaderHUD = p156.UI:Get("Header")

        if p156.HeaderHUD then
            p156.HeaderHUD:SetThrowBoat((tonumber(p157.boat)))
            p156.HeaderHUD:SetThrowDistance(p156.ThrowSkip, true)
        end

        local n6 = 0

        for _, v317 in ipairs(p157.bounces or {}) do
            n6 += v317.Duration or 0
        end

        local v318 = (p157.arcDuration or 0) + n6 + (p157.diveDuration or 0) + (p157.holdDuration or 0) + (p157.pullUpDuration or 0) + (p157.returnDuration or 0)

        p156.LeftHUD = p156.UI:Get("Left")

        if p156.LeftHUD then
            p156.LeftHUD:SetThrowActive(true)
            p156.EndRunOffered = v318 >= 15
            p156.LeftHUD:SetEndRunVisible(p156.EndRunOffered)

            if not p156:DoubleSpeedOffered() then
                p156.LeftHUD:SetDoubleSpeedVisible(false)
            end

            p156.LeftHUD:SetFishingProdsPhase("Throwing")
        end

        local n7 = 0

        for v320, v321 in ipairs(p157.school or {}) do
            local v322 = if p157.boss == v320 then CatchFight.Boss else p156.Content.Item.Fish:Get(v321, true)

            if CatchFight.Required(v322) then
                n7 = 90 + p156.Config.RareShowcaseConfig.MaxHold
                break
            end
        end

        local t19 = {}

        p156.RunToken = t19
        p156.PurchaseHeld = 0
        p156.PurchaseSwept = 0
        p156.WatchExtra = 0
        p156.WatchFightSlacked = n7 > 0
        p156.CollectAll = nil
        p156.CapBonus = if type(p157.abilityHooks) == "number" then p157.abilityHooks else 0
        p156.DivePayoffs = {}
        p156.DiveBegun = nil

        local v324 = p156.Config.AbilityConfig.Get(p157.ability)

        p156.AbilityRarest = not not (v324 and v324.RarestFirst) or nil

        if v324 then
            if v324.Pull then
                p156.Sub.FishSchool.CatchBandScale = math.max(p156.Sub.FishSchool.CatchBandScale or 1, 3)
            end

            if v324.Freeze then
                p156:QueueDivePayoff(function() -- line: 2199
                    -- upvalues: p156 (copy)
                    p156:OnFreezeFish(true)
                end)
            end

            if v324.GrabAll then
                p156:QueueDivePayoff(function() -- line: 2204
                    -- upvalues: p156 (copy)
                    p156:OnCollectAll(true)
                end)
            end

            p156:QueueDivePayoff(function() -- line: 2209
                -- upvalues: p156 (copy)
                p156.Sub.AbilityFX:Payoff()
            end)
        end

        local function armRunWatch(p158, p159) -- line: 2213
            -- upvalues: p156 (copy), t19 (copy), armRunWatch (copy)
            local v327 = os.clock() + p158

            task.delay(p158, function() -- line: 2215
                -- upvalues: p159 (copy), v327 (copy), p156 (copy), t19 (copy), armRunWatch (copy)
                if p156.Active and rawget(p156, "RunToken") == t19 then
                    local v328 = (p156.PurchaseHeld or 0) + (p156.WatchExtra or 0) - (p156.PurchaseSwept or 0)

                    if v328 > 0 then
                        p156.PurchaseSwept = (p156.PurchaseSwept or 0) + v328
                        armRunWatch(v328)
                    elseif p159 or not (os.clock() - v327 > 5) then
                        warn("[ThrowCinematic] no Landed from the server -- ending the cast locally")
                        p156:EndImmediate()
                    else
                        armRunWatch(20, true)
                    end
                end
            end)
        end

        local v329 = v318 + n7 + 20
        local v330 = os.clock() + v329
        local delay = task.delay
        local v331

        delay(v329, function() -- line: 2215
            -- upvalues: p156 (copy), t19 (copy), armRunWatch (copy), v330 (copy), v331 (copy)
            if p156.Active and rawget(p156, "RunToken") == t19 then
                local v332 = (p156.PurchaseHeld or 0) + (p156.WatchExtra or 0) - (p156.PurchaseSwept or 0)

                if v332 > 0 then
                    p156.PurchaseSwept = (p156.PurchaseSwept or 0) + v332
                    armRunWatch(v332)
                elseif v331 or not (os.clock() - v330 > 5) then
                    warn("[ThrowCinematic] no Landed from the server -- ending the cast locally")
                    p156:EndImmediate()
                else
                    armRunWatch(20, true)
                end
            end
        end)

        local n8 = 0
        local n9 = 0

        for _, v333 in ipairs(p156.Sub.FishSchool.Fish or {}) do
            if not v333.special then
                n9 += 1

                if p156.Sub.FishSchool:BypassesBagRoom(v333) then
                    n8 += 1
                end
            end
        end

        local v334 = math.min(n9, p156:GetHookCapacity())
        local v335 = p156:GetBagRoom() + n8

        Fishing:ShowThrowDisplays(math.min(v334, v335), (math.max((p156.RecordToBeat or 0) - (p156.ThrowSkip or 0), 0)))

        if v335 < v334 then
            p156.Controllers.Fishing:WarnBagLow()
        end

        p156:PlayRelease()
    else
        p156.Modules.Fishing.ThrowCodes.Report("client", "started_no_bait")
        p156.Events.Client("CancelThrow"):Fire(true)
        p156:EndImmediate()
    end
end

function t6.Cleanup(p160) -- line: 2254
    p160.Sub.CatchMinigame:Stop()
    p160.Sub.RareShowcase:Stop()
    p160:StopTrailFX()
    p160.Sub.ChargeFX:End()
    p160.Sub.AbilityFX:Finish()
    p160.Sub.ThrowCamera:EndCharge()
    p160:ClearObstacles()
    p160.Sub.Scenery:Clear()
    p160:ClearUnderLine(p160.ActiveBait)

    if p160.LookConn then
        p160.LookConn:Disconnect()
        p160.LookConn = nil
    end

    p160.Sub.ThrowCamera:StopFollow()
    p160:StopAim()
    p160.Sub.CatchChase:Stop()
    p160.Sub.FishSchool:Despawn()
    p160.Catchable = false
    p160.EarlyOutPending = false
    p160.HangPoint = nil
    p160.RenderPoint = nil
    p160.Sub.RodAnimations:Stop()
    p160.Sub.RodFlex:Release()
    p160.Sub.Effects:SetSubmerged(false)
    p160:ResetObstacleHits()
    p160:ClearBounceVFX()
    p160.Sub.Effects:StopWaterWall()
    p160.Sub.Effects:StopWaterFollow()
    p160.Sub.WaterZones:Release()
    p160.Sub.Effects:StopReelLoop()
    p160.Sub.Effects:SetAboveClouds(false)
    p160.Sub.Effects:StopWind()
    p160.Sub.Effects:StopSpeedLines()

    if p160.FishingHUD then
        p160.FishingHUD:HideThrowDisplays()
        p160.FishingHUD = nil
    end

    if p160.LeftHUD then
        p160.LeftHUD:SetEndRunVisible(false)
        p160.LeftHUD:SetThrowActive(false)
    end

    p160:SetFishingProdsPhase(nil)
    p160.Sub.Effects:ClearProductFX()
    p160.DivePayoffs = nil
    p160.DiveBegun = nil
    p160.LeftHUD = nil
    p160.HeaderHUD = nil
    p160.Sub.HUDVisibility:Show()
    p160.ArcStart = nil
    p160.DiveStart = nil
    p160.HoldStart = nil
    p160.PullStart = nil
    p160.BounceStart = nil
    p160.ReturnStart = nil
    p160.ShowcaseHold = false
    p160.LandedPending = false
    p160.LandedPendingToken = nil
    p160.ActiveBait = nil
    p160.ActiveLanding = nil
    p160.BossIndex = nil
    p160.PotionCap = 0
    p160.CollectAll = nil
    p160.CapBonus = 0
    p160.AwaitingServer = false
    p160.ReleaseToken = nil
    p160.RunToken = nil
    p160.Controllers.Boat:SetCasting(false)
end

function t6.EndImmediate(p161) -- line: 2324
    if p161.Active then
        p161.Active = false
        p161:Cleanup()
        p161.Sub.ThrowCamera:Restore()
    end
end

function t6.OnServerLanded(p162) -- line: 2333
    -- upvalues: getRodAttachment (copy)
    if p162.Active then
        p162.Active = false

        if p162.ThrowId and p162.CaughtIndices and #p162.CaughtIndices > 0 then
            local Controllers = p162.Controllers

            Controllers = Controllers and rawget(p162.Controllers.Fishing, "AutoFishing")
            p162.Events.Client("FishCaught"):Fire(true, p162.ThrowId, p162.CaughtIndices, Controllers ~= nil and Controllers.On == true)
        end

        local v338 = getRodAttachment()
        local v339 = if v338 then v338.WorldPosition else p162.ReturnTargetLast

        if v339 and p162.ReturnFrom then
            p162:OnBaitHome(v339)
        end

        local v340 = p162.Sub.FishSchool:TakeCaught()

        p162:Cleanup()
        p162.Sub.FishCollect:Play(v340)

        local t20 = {}

        p162.OutroToken = t20
        task.delay(0.35, function() -- line: 2354
            -- upvalues: p162 (copy), t20 (copy)
            if p162.OutroToken == t20 then
                p162.OutroToken = nil
                p162.Sub.ThrowCamera:Restore()
            end
        end)
    end
end

function t6.Init(p163) -- line: 2363
    -- upvalues: Players (copy), UserInputService (copy), Arc (copy), v17 (ref)
    p163.PlayerData:OnUpdate("Inventory", function() -- line: 2364
        -- upvalues: v17 (ref)
        v17 = nil
    end)
    p163.Sub = {}

    for _, child in ipairs(script:GetChildren()) do
        if child:IsA("ModuleScript") then
            local v341 = require(child)

            v341.Cinematic = p163
            setmetatable(v341, {
                __index = p163
            })
            p163.Sub[child.Name] = v341
        end
    end

    for _, v342 in pairs(p163.Sub) do
        if rawget(v342, "Init") then
            task.spawn(v342.Init, v342)
        end
    end

    task.spawn(function() -- line: 2383
        -- upvalues: p163 (copy)
        p163.Content.Item.Obstacle:Preload()
    end)
    p163.Active = false
    p163.AwaitingServer = false
    p163.CaughtNames = {}
    p163.CaughtIndices = {}
    p163.CaughtFinds = 0
    p163.CaughtBypass = 0
    p163.FindsPastCapacity = false
    p163.DoubleSpeedState = p163.Config.DoubleSpeedConfig.New()
    p163:ResumeDoubleSpeed()
    p163.Events.Client("ThrowRod"):Connect(function(p164, ...) -- line: 2397
        -- upvalues: p163 (copy), Arc (copy), v17 (ref)
        if p164 == "Started" then
            p163:OnServerStarted(p163.Modules.Fishing.ThrowPacket.Unpack(...))
        elseif p164 == "Refused" then
            local v343, v344 = ...

            if type(v343) == "string" then
                p163.Modules.Fishing.ThrowCodes.Report("server", v343)
            end

            if v343 == "bag_full" then
                v17 = nil
                p163.Controllers.Fishing:WarnBagFull()
            end

            if p163.Active and p163.AwaitingServer and v344 == rawget(p163, "RequestId") then
                p163:EndImmediate()
            end
        elseif p164 == "Unhooked" then
            local v345 = ...

            if p163.Active and type(v345) == "number" then
                p163.Sub.FishSchool:Unhook(v345)
            end
        elseif p164 == "MoreFish" then
            local v346 = ...

            if p163.Active and type(v346) == "table" then
                p163:OnMoreFish(v346)
            end
        elseif p164 == "CollectAll" then
            if p163.Active then
                p163:OnCollectAll()
            end
        elseif p164 == "FreezeFish" then
            if p163.Active then
                p163:OnFreezeFish()
            end
        elseif p164 == "Mutations" then
            local v347 = ...

            if p163.Active and type(v347) == "table" then
                p163:OnMutationLuck(v347)
            end
        elseif p164 == "Catch" then
            if p163.Active then
                local v348, v349 = ...

                p163.Catchable = not not v348
                p163.Returning = not v348

                if v348 then
                    p163.LastFishAboveAt = os.clock()
                    p163.ReturnStart = nil
                else
                    p163.CatchWindowOver = true

                    if p163.LeftHUD then
                        p163.LeftHUD:SetEndRunVisible(false)
                    end

                    p163:SetFishingProdsPhase(nil)
                    p163.Sub.Effects:ClearProductFX()
                    p163.Sub.WaterZones:Release()
                    p163.ArcStart = nil
                    p163.DiveStart = nil
                    p163.BounceStart = nil
                    p163.PullStart = nil
                    p163.HoldStart = nil
                    p163:ResetTug()
                    p163.ReturnFrom = p163.HangPoint
                    p163.SurfaceDuration = v349 or 0
                    p163.SurfaceTo = nil

                    local ActiveLanding = p163.ActiveLanding

                    if p163.ReturnFrom and ActiveLanding then
                        p163.SurfaceTo = Vector3.new(p163.ReturnFrom.X, math.max(ActiveLanding.Y, p163.ReturnFrom.Y), p163.ReturnFrom.Z)
                    end

                    p163.BreachSpeed = Arc.BREACH_RISE * p163:HaulScale()

                    local v352 = math.abs((p163.ArcVelocity or Vector3.new(0, 0, 0)).Y)
                    local SurfaceDuration = p163.SurfaceDuration

                    if SurfaceDuration <= 0 and p163.ReturnFrom then
                        SurfaceDuration = math.min(0.18, (p163.ReturnDuration or 0) * 0.25)

                        local ReturnFrom = p163.ReturnFrom
                        local v354 = p163.BreachSpeed * SurfaceDuration * 0.5

                        v352 = 0
                        p163.SurfaceTo = ReturnFrom + Vector3.new(0, v354, 0)
                    end

                    p163.ClimbDuration = SurfaceDuration
                    p163.FlightDuration = math.max((p163.ReturnDuration or 0) - (SurfaceDuration - p163.SurfaceDuration), 0)
                    p163.SurfaceEntryRatio = 0
                    p163.BreachExitRatio = nil

                    if p163.SurfaceTo and p163.ReturnFrom and SurfaceDuration > 0 then
                        local v356 = (p163.SurfaceTo - p163.ReturnFrom).Magnitude / SurfaceDuration

                        if v356 > 0.001 then
                            p163.SurfaceEntryRatio = v352 / v356
                            p163.BreachExitRatio = math.min(p163.BreachSpeed / v356, Arc.REEL_EXIT_MAX)
                            p163.BreachSpeed = p163.BreachExitRatio * v356
                        end
                    end

                    p163.ReturnStart = if not (p163.ReturnFrom and p163.ReturnDuration) then nil else os.clock()
                    p163.SnapFired = false
                    p163.HomeFired = false
                    p163.LineSnapAt = nil

                    local RareShowcase = p163.Sub.RareShowcase

                    RareShowcase:Prime()

                    if p163.BreachExitRatio and SurfaceDuration > 0 and p163.SurfaceTo and p163.ReturnFrom and RareShowcase:IsPrimed() then
                        p163.BreachExitRatio = math.min(p163.BreachExitRatio, RareShowcase.BreachExit)
                        p163.BreachSpeed = p163.BreachExitRatio * ((p163.SurfaceTo - p163.ReturnFrom).Magnitude / SurfaceDuration)
                    end
                end

                p163.Sub.Effects:OnCatchWindow(not not v348, v349)
            end
        elseif p164 == "Landed" then
            if p163.ShowcaseHold then
                p163.LandedPending = true

                local t22 = {}

                p163.LandedPendingToken = t22
                task.delay(5, function() -- line: 2506
                    -- upvalues: t22 (copy), p163 (copy)
                    if p163.LandedPendingToken == t22 and p163.LandedPending and p163.Active then
                        warn("throw_landed_pending_timeout: showcase never handed the bait back")
                        p163.LandedPending = false

                        local function v358() -- line: 2512
                            -- upvalues: p163 (copy)
                            p163.Sub.RareShowcase:Stop()
                        end

                        pcall(v358)
                        p163.ShowcaseHold = false
                        p163:OnServerLanded()
                    end
                end)
            else
                p163:OnServerLanded()
            end
        end
    end)
    UserInputService.InputChanged:Connect(function(p165) -- line: 2524
        -- upvalues: p163 (copy)
        if p165.KeyCode == Enum.KeyCode.Thumbstick1 then
            p163.AimStickX = p165.Position.X
        end
    end)
    Players.LocalPlayer.CharacterAdded:Connect(function() -- line: 2530
        -- upvalues: p163 (copy)
        if p163.Active then
            p163:EndImmediate()
        end

        p163.Sub.RodFlex:Reset()
        p163.Sub.HUDVisibility:Show()
    end)
end

return t6
