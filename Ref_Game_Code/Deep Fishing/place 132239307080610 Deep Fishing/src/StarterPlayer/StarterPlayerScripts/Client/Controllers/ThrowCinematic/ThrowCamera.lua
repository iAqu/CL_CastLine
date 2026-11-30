-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Sea = require(game.ReplicatedStorage.Shared.Modules.World.Sea)
local t1 = {
    SIDE_DISTANCE = 20
}
local v1 = t1.SIDE_DISTANCE + 14 + 280
local t2 = {
    290, 290, 440, 440, 550, 550, 650, 700,
    750, 800
}
local t3 = {
    Perfect = 9,
    Good = 4.5,
    Bad = 2
}
local t4 = {
    Perfect = 5,
    Good = 2.5,
    Bad = 1
}
local t5 = {
    Perfect = 1.6,
    Good = 1,
    Bad = 0.5
}

local function springStep(p1, p2, p3, p4, p5) -- line: 267
    local v2 = p5 * 2 * p4 + 1
    local v3 = p5 * p4 * p4
    local v4 = p5 * v3
    local v5 = 1 / (v2 + v4)

    return (p1 * v2 + p2 * p5 + p3 * v4) * v5, (p2 + (p3 - p1) * v3) * v5
end

local function springStep1(p6, p7, p8, p9, p10) -- line: 276
    local v6 = p10 * 2 * p9 + 1
    local v7 = p10 * p9 * p9
    local v8 = p10 * v7
    local v9 = 1 / (v6 + v8)

    return (p6 * v6 + p7 * p10 + p8 * v8) * v9, (p7 + (p8 - p6) * v7) * v9
end

local function liveSubject(p11) -- line: 284
    -- upvalues: Players (copy)
    if p11 and p11:IsDescendantOf(workspace) then
        return p11
    end

    local Character = Players.LocalPlayer.Character

    return Character and Character:FindFirstChildOfClass("Humanoid")
end

function t1.DrawBudget(_) -- line: 293
    -- upvalues: UserInputService (copy), t2 (copy)
    local function v10() -- line: 294
        return UserSettings():GetService("UserGameSettings").SavedQualityLevel
    end

    local ok, result = pcall(v10)

    if ok and result and result ~= Enum.SavedQualitySetting.Automatic then
        local v11 = tonumber(string.match(result.Name, "%d+"))

        if v11 then
            return t2[math.clamp(v11, 1, #t2)]
        end
    end

    if UserInputService.TouchEnabled then
        return 290
    end

    return 440
end

function t1.ComputeSideOffset(_) -- line: 306
    -- upvalues: Sea (copy), t1 (copy)
    return Sea.CAST_RIGHT * t1.SIDE_DISTANCE + Vector3.new(0, 0, 0)
end

function t1.WaterIn(p14) -- line: 312
    local Cinematic = p14.Cinematic
    local ContactRemaining = rawget(Cinematic, "ContactRemaining")

    return if ContactRemaining and not rawget(Cinematic, "ImpactApproach") then ContactRemaining / math.max(Cinematic:CastSpeed(), 0.001) else nil
end

local function convergeRate(p15, p16) -- line: 322
    if p16 then
        return (math.max(p15, 3 / math.max(p16, 0.001)))
    end

    return p15
end

function t1.SideForHeight(p17, p18) -- line: 328
    -- upvalues: t1 (copy), v1 (copy)
    local v17 = math.min(math.max(p18 - 25, 0) * 1.1, 280)

    return (math.min(t1.SIDE_DISTANCE + 14 + v17, p17.SideMax or v1))
end

function t1.StopFollow(p19) -- line: 333
    p19.Following = false
    p19:StartGlide()
end

function t1.SavePlayerCamera(p20, p21) -- line: 339
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    p20.SavedZoom = math.max((p21.CFrame.Position - p21.Focus.Position).Magnitude, 0.5)

    if HumanoidRootPart then
        p20.SavedFocusHeight = math.clamp(p21.Focus.Position.Y - HumanoidRootPart.Position.Y, 0, 5)
    else
        p20.SavedFocusHeight = nil
    end
end

function t1.TrackGlide(p22, p23, p24) -- line: 347
    local Position = p23.Position
    local v21 = Position + p23.LookVector * 20
    local GlideEye, GlideLook = p22.GlideEye, p22.GlideLook

    p22.GlideEye = Position
    p22.GlideLook = v21

    if GlideEye and GlideLook and not (p24 <= 0) then
        local v23 = math.clamp(p24 * 20, 0, 1)

        p22.GlideEyeVel = (p22.GlideEyeVel or Vector3.new(0, 0, 0)):Lerp((Position - GlideEye) / p24, v23)
        p22.GlideLookVel = (p22.GlideLookVel or Vector3.new(0, 0, 0)):Lerp((v21 - GlideLook) / p24, v23)
    end
end

function t1.StopGlide(p25) -- line: 360
    if p25.GlideConn then
        p25.GlideConn:Disconnect()
        p25.GlideConn = nil
    end
end

local function capSpeed(p26) -- line: 367
    local Magnitude = p26.Magnitude

    if Magnitude > 60 then
        return p26 * (60 / Magnitude)
    end

    return p26
end

function t1.StartGlide(p27) -- line: 372
    -- upvalues: RunService (copy)
    p27:StopGlide()

    local GlideEyeVel, GlideLookVel = p27.GlideEyeVel, p27.GlideLookVel

    p27.GlideEye = nil
    p27.GlideLook = nil
    p27.GlideEyeVel = nil
    p27.GlideLookVel = nil

    local CurrentCamera = workspace.CurrentCamera

    if not GlideEyeVel or not GlideLookVel or CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
        return
    end

    local Magnitude = GlideEyeVel.Magnitude
    local v24 = if Magnitude > 60 then GlideEyeVel * (60 / Magnitude) else GlideEyeVel
    local Magnitude2 = GlideLookVel.Magnitude

    if Magnitude2 > 60 then
        GlideLookVel *= 60 / Magnitude2
    end

    local v25 = GlideLookVel
    local CFramePosition = CurrentCamera.CFrame.Position
    local v26 = CFramePosition
    local v27 = CFramePosition + CurrentCamera.CFrame.LookVector * 20

    p27.GlideConn = RunService.RenderStepped:Connect(function(p28) -- line: 383
        -- upvalues: p27 (copy), CurrentCamera (copy), v24 (ref), v25 (ref), v26 (ref), v27 (ref)
        local v29 = math.exp(-p28 * 7)

        v24 *= v29
        v25 *= v29
        v26 += v24 * p28
        v27 += v25 * p28
        CurrentCamera.CFrame = CFrame.lookAt(v26, v27)

        if v24.Magnitude < 0.05 and v25.Magnitude < 0.05 then
            p27:StopGlide()
        end
    end)
end

function t1.Kick(p29, p30) -- line: 397
    if not rawget(p29, "Calm") then
        p29.CameraKick = p30
    end
end

function t1.Shake(p31, p32) -- line: 406
    if not rawget(p31, "Calm") then
        p31.ShakeAmp = math.max(p31.ShakeAmp or 0, p32)
    end
end

function t1.EncounterLook(p33, p34, p35, p36) -- line: 415
    p33.LookFrom = p33:EncounterLookNow()
    p33.LookGoal = Vector2.new(math.clamp(p34, -8, 8), (math.clamp(p35, -8, 8)))
    p33.LookStart = os.clock()
    p33.LookTime = math.max(p36 or 0.6, 0.001)
end

function t1.EncounterLookNow(p37) -- line: 422
    local v34 = p37.LookGoal or Vector2.zero

    return (p37.LookFrom or Vector2.zero):Lerp(v34, (1 - math.cos(math.clamp((os.clock() - (p37.LookStart or 0)) / (p37.LookTime or 0.001), 0, 1) * 3.141592653589793)) / 2)
end

function t1.Dolly(p38, p39) -- line: 432
    if rawget(p38, "Calm") then
        return
    end

    p38.DollyPunch = math.max(p38.DollyPunch or 0, (math.min(p39, 0.2)))
end

function t1.ZoomPunch(p40, p41) -- line: 442
    if rawget(p40, "Calm") then
        return
    end

    p40.ZoomPunchAmp = math.max(p40.ZoomPunchAmp or 0, (math.min(p41, 0.35)))
    workspace.CurrentCamera.FieldOfView -= 10 * p40.ZoomPunchAmp * 0.5
end

function t1.Punch(p42, p43) -- line: 450
    -- upvalues: t3 (copy)
    if rawget(p42, "Calm") then
        return
    end

    local v42 = t3[p43 or "Bad"] or 2

    p42.PunchFOV = v42
    workspace.CurrentCamera.FieldOfView += v42 * 0.5
end

function t1.FocusPoint(p44, p45) -- line: 460
    local v43 = p44.Cinematic.HangPoint or p45.Position
    local ActiveLanding = p44.Cinematic.ActiveLanding

    if not ActiveLanding then
        return v43
    end

    if p44.Cinematic.Returning then
        if not p44.HasDived then
            return v43
        end

        if not p44.ReturnBlendStart then
            p44.ReturnBlendStart = os.clock()
        end

        local v45 = math.clamp((os.clock() - p44.ReturnBlendStart) / 0.4, 0, 1)

        return Vector3.new(ActiveLanding.X, v43.Y, ActiveLanding.Z):Lerp(v43, v45 * v45 * (3 - v45 * 2))
    end

    if p45.Position.Y < ActiveLanding.Y - 0.5 then
        p44.HasDived = true
    end

    if not p44.HasDived then
        return v43
    end

    return (Vector3.new(ActiveLanding.X, v43.Y, ActiveLanding.Z))
end

function t1.BeginCharge(p46) -- line: 496
    -- upvalues: TweenService (copy)
    if p46.OutroConn then
        p46.OutroConn:Disconnect()
        p46.OutroConn = nil
    end

    p46:StopCoast()
    p46:StopGlide()

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera.CameraType == Enum.CameraType.Scriptable then
        if p46.SavedCameraType == nil then
            p46.SavedCameraType = Enum.CameraType.Custom
        end
    else
        p46.SavedCameraType = CurrentCamera.CameraType
        p46.SavedCameraSubject = CurrentCamera.CameraSubject
        p46:SavePlayerCamera(CurrentCamera)
    end

    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    TweenService:Create(CurrentCamera, TweenInfo.new(0), {
        FieldOfView = CurrentCamera.FieldOfView
    }):Play()
    p46.SideOffset = p46:ComputeSideOffset()
    p46.ChargeStart = os.clock()
    p46.ShakeAmp = 0
    p46.ChargeEye = CurrentCamera.CFrame.Position
    p46.ChargeFocus = nil
    p46.ChargeEyeVel = Vector3.new(0, 0, 0)
    p46.ChargeFocusVel = Vector3.new(0, 0, 0)
end

function t1.StepChargeRig(p47, p48, p49, p50) -- line: 532
    local v46 = p47.ChargeEye or p48
    local v47 = p47.ChargeEyeVel or Vector3.new(0, 0, 0)
    local v48 = p50 * 2 * 6.5 + 1
    local v49 = p50 * 6.5 * 6.5
    local v50 = p50 * v49
    local v51 = 1 / (v48 + v50)
    local v52 = (v46 * v48 + v47 * p50 + p48 * v50) * v51
    local v53 = (v47 + (p48 - v46) * v49) * v51

    p47.ChargeEye = v52
    p47.ChargeEyeVel = v53

    local v54 = p47.ChargeFocus or p49
    local v55 = p47.ChargeFocusVel or Vector3.new(0, 0, 0)
    local v56 = p50 * 2 * 6.5 + 1
    local v57 = p50 * 6.5 * 6.5
    local v58 = p50 * v57
    local v59 = 1 / (v56 + v58)
    local v60 = (v54 * v56 + v55 * p50 + p49 * v58) * v59
    local v61 = (v55 + (p49 - v54) * v57) * v59

    p47.ChargeFocus = v60
    p47.ChargeFocusVel = v61
    workspace.CurrentCamera.CFrame = CFrame.lookAt(p47.ChargeEye, p47.ChargeFocus)
end

function t1.UpdateCharge(p51, p52, p53) -- line: 541
    -- upvalues: Players (copy)
    if p51.ChargeStart then
        local Character = Players.LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        if not HumanoidRootPart then
            return
        end

        local CurrentCamera = workspace.CurrentCamera
        local v63 = math.clamp((os.clock() - p51.ChargeStart) / 1.6, 0, 1)
        local v64 = v63 * v63 * (3 - v63 * 2)
        local v65 = HumanoidRootPart.Position + Vector3.new(0, 2, 0)
        local elapsed = os.clock()
        local v69 = Vector3.new(math.noise(elapsed * 0.35, 0.1), math.noise(0.4, elapsed * 0.35), math.noise(elapsed * 0.35, 0.8)) * (if rawget(p51, "Calm") then 0 else 0.9)

        p51:StepChargeRig(v65 + (p51.SideOffset or Vector3.new(0, 0, 0)) * 0.85 + Vector3.new(0, 3.2, 0) + v69, v65, p52)

        local v70 = p51.ShakeAmp or 0

        if v70 > 0.01 then
            local elapsed = os.clock()

            CurrentCamera.CFrame = CurrentCamera.CFrame * CFrame.Angles(math.rad(math.noise(elapsed * 14, 0.3) * 2 * v70), math.rad(math.noise(0.7, elapsed * 14) * 2 * v70), 0)
            p51.ShakeAmp = v70 * math.exp(-p52 * 6)
        end

        local v75 = 70 - v64 * 9

        if p53 == "Perfect" then
            v75 -= 5
        end

        if rawget(p51, "Calm") then
            v75 = 70
        end

        CurrentCamera.FieldOfView = CurrentCamera.FieldOfView + (v75 - CurrentCamera.FieldOfView) * (1 - math.exp(-p52 * 6))
    end
end

function t1.StopCoast(p54) -- line: 592
    if p54.CoastConn then
        p54.CoastConn:Disconnect()
        p54.CoastConn = nil
    end
end

function t1.Release(p55, p56) -- line: 603
    -- upvalues: RunService (copy), t4 (copy), t5 (copy)
    p55:StopCoast()
    p55.ChargeStart = nil

    local CurrentCamera = workspace.CurrentCamera
    local v78 = if rawget(p55, "Calm") then 0 else t4[p56 or "Bad"] or 1

    p55.PunchFOV = v78
    CurrentCamera.FieldOfView += v78 * 0.5
    p55:Shake(t5[p56 or "Bad"] or 0.5)
    p55.CoastStart = os.clock()
    p55.CoastConn = RunService.RenderStepped:Connect(function(p57) -- line: 615
        -- upvalues: p55 (copy)
        p55:UpdateCoast(p57)
    end)
end

function t1.UpdateCoast(p58, p59) -- line: 620
    -- upvalues: Players (copy), Sea (copy)
    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return
    end

    local CurrentCamera = workspace.CurrentCamera
    local v80 = 1 - (1 - math.clamp((os.clock() - (p58.CoastStart or 0)) / 0.55, 0, 1)) ^ 2
    local v81 = Sea.CAST_AXIS * (v80 * 9)
    local v82 = HumanoidRootPart.Position + Vector3.new(0, 2, 0) + v81
    local v83 = v80 * 0.15000000000000002 + 0.85

    p58:StepChargeRig(v82 + (p58.SideOffset or Vector3.new(0, 0, 0)) * v83 + Vector3.new(0, 3.2, 0), v82, p59)

    local v84 = p58.ShakeAmp or 0

    if v84 > 0.01 then
        local elapsed = os.clock()

        CurrentCamera.CFrame = CurrentCamera.CFrame * CFrame.Angles(math.rad(math.noise(elapsed * 14, 0.3) * 2 * v84), math.rad(math.noise(0.7, elapsed * 14) * 2 * v84), 0)
        p58.ShakeAmp = v84 * math.exp(-p59 * 6)
    end

    p58.PunchFOV = (p58.PunchFOV or 0) * math.exp(-p59 * 5)

    local v91 = 70 + p58.PunchFOV

    CurrentCamera.FieldOfView = CurrentCamera.FieldOfView + (v91 - CurrentCamera.FieldOfView) * (1 - math.exp(-p59 * 6))
end

function t1.EndCharge(p60) -- line: 654
    p60:StopCoast()
    p60.ChargeStart = nil
    p60.CoastStart = nil
    p60.ChargeEye = nil
    p60.ChargeFocus = nil
    p60.ChargeEyeVel = nil
    p60.ChargeFocusVel = nil
end

function t1.Begin(p61, _) -- line: 666
    -- upvalues: TweenService (copy), t1 (copy), v1 (copy)
    if p61.OutroConn then
        p61.OutroConn:Disconnect()
        p61.OutroConn = nil
    end

    p61.IntroVel = p61.ChargeEyeVel or Vector3.new(0, 0, 0)
    p61:StopGlide()
    p61.GlideEye = nil
    p61.GlideLook = nil
    p61.GlideEyeVel = nil
    p61.GlideLookVel = nil
    p61.HasDived = false
    p61.ReturnBlendStart = nil
    p61.CameraFocus = nil
    p61.FocusOffset = nil
    p61.CameraKick = 0
    p61.PunchFOV = 0
    p61.ShakeAmp = 0
    p61.DollyPunch = 0
    p61.DollyHold = 0
    p61.FightPan = 0

    local zero, zero2 = Vector2.zero, Vector2.zero

    p61.LookFrom = zero
    p61.LookGoal = zero2
    p61.LookStart = 0
    p61.LookTime = 0.001
    p61.DriftAmp = 0
    p61.ZoomPunchAmp = 0

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera.CameraType == Enum.CameraType.Scriptable then
        if p61.SavedCameraType == nil then
            p61.SavedCameraType = Enum.CameraType.Custom
        end
    else
        p61.SavedCameraType = CurrentCamera.CameraType
        p61.SavedCameraSubject = CurrentCamera.CameraSubject
        p61:SavePlayerCamera(CurrentCamera)
    end

    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    p61.SideOffset = p61:ComputeSideOffset()
    p61.IntroFrom = CurrentCamera.CFrame
    p61.IntroStart = os.clock()
    p61.PrevTarget = nil
    p61.Zoom = 0
    p61.AltZoom = 0
    p61.FrameZoom = 0
    p61.FrameShift = Vector3.new(0, 0, 0)
    p61.FrameWeight = 0
    p61.ZoomScale = 1
    p61.SideGoal = t1.SIDE_DISTANCE
    p61.Budget = p61:DrawBudget()

    local ViewportSize = CurrentCamera.ViewportSize
    local v95 = 1.0355303137905696 * ViewportSize.X / math.max(ViewportSize.Y, 1)

    p61.SideMax = math.min(v1, p61.Budget - 70, p61.Budget * 1.12 / math.sqrt(1 + v95 * v95))
    p61.FovVel = 0
    p61.LaneLead = Vector3.new(0, 0, 0)
    TweenService:Create(CurrentCamera, TweenInfo.new(0), {
        FieldOfView = CurrentCamera.FieldOfView
    }):Play()
    p61.Following = true
end

function t1.IntoDive(p63) -- line: 727
    local Cinematic = p63.Cinematic
    local BounceList = rawget(Cinematic, "BounceList")

    if rawget(Cinematic, "BounceStart") then
        return BounceList ~= nil and BounceList[(rawget(Cinematic, "BounceIndex") or 1) + 1] == nil
    end

    return rawget(Cinematic, "ArcStart") ~= nil and not (BounceList and #BounceList > 0)
end

function t1.LeadInFrame(p64, p65, p66, p67) -- line: 739
    -- upvalues: t1 (copy)
    local CurrentCamera = workspace.CurrentCamera
    local ViewportSize = CurrentCamera.ViewportSize
    local v102 = t1.SIDE_DISTANCE * (p64.ZoomScale or 1) * (1 - p66) * math.tan(math.rad(CurrentCamera.FieldOfView) / 2)
    local v104 = v102 * ViewportSize.X / math.max(ViewportSize.Y, 1)
    local Unit = p64.SideOffset.Unit:Cross((Vector3.new(0, 1, 0))).Unit
    local v105 = p65:Dot(Unit)
    local v107 = math.min((p64.AltZoom or 0) * 0.45, 150)
    local v110 = math.clamp(v105, -p67 * v104, p67 * v104) - v105
    local v113 = math.clamp(p65.Y, v107 - p67 * v102, v107 + p67 * v102) - p65.Y

    return p65 + Unit * v110 + Vector3.new(0, 1, 0) * v113
end

function t1.Update(p68, p69, p70) -- line: 757
    -- upvalues: TweenService (copy), t1 (copy), v1 (copy)
    if not (p68.Following and p69.Parent) then
        return
    end

    if p68.CoastConn then
        p68:StopCoast()
    end

    local CurrentCamera = workspace.CurrentCamera
    local v114 = p68:FocusPoint(p69)
    local v115 = if p68.PrevTarget then (v114 - p68.PrevTarget) / math.max(p70, 1E-04) else Vector3.new(0, 0, 0)

    p68.PrevTarget = v114

    local Magnitude = v115.Magnitude
    local v116, v117, v118, v119, v120 = p68.Cinematic:FrameTarget()

    if rawget(p68, "Calm") then
        v116 = nil
        v117 = nil
        v118 = 0
        v119 = false
        v120 = false
    end

    local v121, v122, Unit, v123, v124, v125, v126, v127, v128, v129, ActiveLanding, v130

    if v116 and v117 and v118 > 0 then
        v129 = CurrentCamera.ViewportSize
        v122 = 0.7002075382097097 * v129.X
        v123 = v129.Y
        v121 = v122 / math.max(v123, 1)

        local v131 = (v116 - v114) * (0.35 * v118)
        local v132

        if v120 then
            Unit = 30 + 0.7 * v117
            Unit = math.min(Unit, 52) - (t1.SIDE_DISTANCE + (p68.Zoom or 0) + (p68.AltZoom or 0))
            v132 = math.max(Unit, 0) * v118
        else
            v122 = v116 - (v114 + v131)
            Unit = p68.SideOffset.Unit
            v123 = Unit:Cross((Vector3.new(0, 1, 0)))
            v124 = (p68.AltZoom or 0) * 0.45
            v125 = math.min(v124, 150)
            v126 = v122:Dot(Unit) + v117
            v127 = (math.abs(v122.Y + v125) + v117) / 0.5601660305677678
            v128 = v126 + math.max(v127, (math.abs((v122:Dot(v123))) + v117) / (v121 * 0.8)) - (t1.SIDE_DISTANCE + (p68.Zoom or 0) + (p68.AltZoom or 0))
            v132 = math.max(v128, 0) * v118
        end

        local v136, v137

        if v119 then
            if not v120 then
                v123 = p68.FrameZoom or 0
                v132 = math.min(v132, v123)
            end

            v137 = v132
            v136 = (v116 - v114) * (0.5 * v118)
        else
            v136 = v131
            v137 = v132
        end

        v122 = t1.SIDE_DISTANCE * (p68.ZoomScale or 1) * v121 * 0.45
        v130 = v137
        ActiveLanding = if (v119 or v120) and v122 < v136.Magnitude then v136.Unit * v122 else v136
    else
        v130 = 0
        ActiveLanding = Vector3.new(0, 0, 0)
    end

    v129 = p68:WaterIn()

    if not v129 and v120 and not v119 then
        v121 = p68.Cinematic
        v129 = rawget(v121, "ContactRemaining")

        if v129 then
            v121 = p68.Cinematic:CastSpeed()
            v129 /= math.max(v121, 0.001)
        else
            v129 = nil
        end
    end

    Unit = -p70
    v123 = if (p68.FrameZoom or 0) < v130 then 4 else 2.2

    if v129 then
        v127 = 3 / math.max(v129, 0.001)
        v123 = math.max(v123, v127)
    end

    v122 = Unit * v123

    local v138 = 1 - math.exp(v122)

    p68.FrameZoom = (p68.FrameZoom or 0) + (v130 - (p68.FrameZoom or 0)) * v138
    v121 = p68.FrameShift or Vector3.new(0, 0, 0)

    if v119 then
        v124 = -p70 * 7
        v123 = 1 - math.exp(v124)
    else
        v123 = v138
    end

    p68.FrameShift = v121:Lerp(ActiveLanding, v123)

    if v120 then
        v118 = 0
    end

    p68.FrameWeight = (p68.FrameWeight or 0) + (v118 - (p68.FrameWeight or 0)) * v138
    v121 = Magnitude * 0.045
    v138 = math.min(v121, 12)
    ActiveLanding = v114 + p68.FrameShift

    if Magnitude > 1 then
        ActiveLanding += v115.Unit * v138
    end

    v120 = v115 * Vector3.new(1, 0, 1)

    if not (v120.Magnitude > 1) or p68.Cinematic.Returning then
        v119 = Vector3.new(0, 0, 0)
    else
        v121 = 0.7002075382097097 * CurrentCamera.ViewportSize.X
        Unit = CurrentCamera.ViewportSize.Y
        v118 = v121 / math.max(Unit, 1)
        v121 = t1.SIDE_DISTANCE * (p68.ZoomScale or 1) * v118
        v122 = v120.Unit
        v124 = v120.Magnitude - 500
        v123 = math.max(v124, 0) * 0.06
        v125 = v121 * 0.3
        v119 = v122 * math.min(v123, v125)
    end

    v121 = p68.LaneLead or Vector3.new(0, 0, 0)
    v124 = -p70 * 2.5
    p68.LaneLead = v121:Lerp(v119, 1 - math.exp(v124))
    ActiveLanding += p68.LaneLead
    v120 = if not rawget(p68, "Calm") and p68.HasDived and not p68.Cinematic.Returning and p68.Cinematic.Sub.CatchMinigame:IsActive() then 0.7 else 0
    v122 = p68.FightPan or 0
    v123 = v120 - (p68.FightPan or 0)
    v126 = -p70 * 3
    p68.FightPan = v122 + v123 * (1 - math.exp(v126))
    v120 = p68.Cinematic.HangPoint

    if not (v120 and p68.FightPan > 0.001) then
        v119 = Vector3.new(0, 0, 0)
    else
        Unit = v120.X
        v123 = v114.Y
        v125 = v120.Z
        v119 = (Vector3.new(Unit, v123, v125) - v114) * p68.FightPan
    end

    ActiveLanding += v119
    v120 = 1 - math.exp(-p70 * 9)
    v121 = v138 + 5 + p68.FrameShift.Magnitude + p68.LaneLead.Magnitude + v119.Magnitude

    local v139, v140, v141

    if p68.HasDived or p68.Cinematic.Returning then
        v140 = (p68.CameraFocus or v114):Lerp(ActiveLanding, v120)
        v138 = v140 - v114

        if v121 < v138.Magnitude then
            v140 = v114 + v138.Unit * v121
        end
    else
        local v142 = (p68.ZoomPunchAmp or 0) * (1 - 0.85 * (p68.FrameWeight or 0))

        if Magnitude > 1 then
            v123 = v115.Unit
            v124 = Magnitude / 9
            v139 = v123 * math.min(v124, 5)
        else
            v139 = Vector3.new(0, 0, 0)
        end

        v123 = p68:LeadInFrame(ActiveLanding - v114 - v139, v142, 0.6)
        v125 = p68:WaterIn()

        if not (v125 and p68:IntoDive()) then
            v125 = 1
        else
            v124 = v125 / 0.4
            v125 = math.min(v124, 1)
        end

        if v125 < 1 then
            v140 = ActiveLanding - v114 - v115 / 9

            if v121 < v140.Magnitude then
                v140 = v140.Unit * v121
            end

            v141 = v140:Lerp(v123, v125)
        else
            v141 = v123
        end

        v140 = v114 + p68:LeadInFrame((p68.FocusOffset or Vector3.new(0, 0, 0)):Lerp(v141, v120), v142, 0.85 / math.max(v125, 0.001))
    end

    p68.CameraFocus = v140
    p68.FocusOffset = v140 - v114

    if rawget(p68, "Calm") then
        v121 = 0
    else
        v141 = Magnitude * 0.018
        v121 = math.min(v141, 14)
    end

    v141 = p68.Zoom or 0
    v124 = v121 - (p68.Zoom or 0)
    p68.Zoom = v141 + v124 * (1 - math.exp(-p70 * 3))
    ActiveLanding = p68.Cinematic.ActiveLanding

    if ActiveLanding then
        v141 = v114.Y - ActiveLanding.Y - 25
        v120 = math.max(v141, 0)
    else
        v120 = 0
    end

    v139 = math.min(v120 * 1.1, 280)

    if v139 < (p68.AltZoom or 0) then
        if v129 then
            v124 = 3 / math.max(v129, 0.001)
            v120 = math.max(4.5, v124)
        else
            v120 = 4.5
        end
    else
        v120 = 2.2
    end

    p68.AltZoom = (p68.AltZoom or 0) + (v139 - (p68.AltZoom or 0)) * (1 - math.exp(-p70 * v120))
    v120 = p68.SideMax or v1
    v117 = math.min(t1.SIDE_DISTANCE + p68.Zoom + p68.AltZoom + p68.FrameZoom, v120) / t1.SIDE_DISTANCE
    p68.SideGoal = math.min(t1.SIDE_DISTANCE + v121 + v139 + v130, v120)
    p68.ZoomScale = v117
    p68.DollyPunch = (p68.DollyPunch or 0) * math.exp(-p70 * 4)
    v121 = if rawget(p68, "Calm") or not p68.Cinematic.Sub.CatchMinigame:IsActive() then 0 else 0.09
    v141 = p68.DollyHold or 0
    v124 = v121 - (p68.DollyHold or 0)
    p68.DollyHold = v141 + v124 * (1 - math.exp(-p70 * 4))
    v121 = 1 - math.min(p68.DollyPunch + p68.DollyHold, 0.2)
    v130 = p68.ZoomPunchAmp or 0
    v125 = -p70 * 3.2
    p68.ZoomPunchAmp = v130 * math.exp(v125)
    v130 *= 1 - 0.85 * p68.FrameWeight
    v120 = v140 + p68.SideOffset * (v117 * v121 * (1 - v130))
    v121 = p68.DriftAmp or 0

    if p68.Cinematic.Sub.Effects.Submerged then
        v141 = v121 + p70 / 0.6
        v121 = math.min(v141, 1)
    else
        v141 = v121 - p70 / 0.6
        v121 = math.max(v141, 0)
    end

    p68.DriftAmp = v121

    if v121 > 0 then
        v117 = os.clock() * 0.22
        v125 = math.noise(v117, 0.37)
        v124 = math.noise(0.61, v117)
        v126 = math.noise
        v120 += Vector3.new(v125, v124, v126(v117, 0.83)) * (0.55 * v121)
    end

    v121 = p68.CameraKick or 0

    if v121 > 0.005 then
        p68.CameraKick = v121 * 0.82
        v125 = math.random() - 0.5
        v124 = math.random() - 0.5
        v120 += Vector3.new(v125, v124, 0) * v121
    end

    v141 = (p68.AltZoom or 0) * 0.45
    v139 = math.min(v141, 150)
    v140 = CFrame.lookAt(v120, v140 - Vector3.new(0, v139, 0))
    v139 = (os.clock() - (p68.IntroStart or 0)) / 0.3
    v122 = math.min(v139, 1)

    if v122 < 1 then
        v139 = TweenService:GetValue(v122, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        CurrentCamera.CFrame = ((p68.IntroFrom or v140) + (p68.IntroVel or Vector3.new(0, 0, 0)) * (v122 * 0.3)):Lerp(v140, v139)
    else
        CurrentCamera.CFrame = v140
    end

    p68:TrackGlide(CurrentCamera.CFrame, p70)
    v122 = p68.ShakeAmp or 0

    if v122 > 0.01 then
        v139 = os.clock()
        v140 = CurrentCamera.CFrame
        v141 = CFrame.Angles
        v124 = math.noise(v139 * 14, 0.3) * 2 * v122
        v125 = math.rad(v124)
        v126 = math.noise(0.7, v139 * 14) * 2 * v122
        CurrentCamera.CFrame = v140 * v141(v125, math.rad(v126), 0)
        v125 = -p70 * 6
        p68.ShakeAmp = v122 * math.exp(v125)
    end

    v122 = p68:EncounterLookNow()

    if v122.Magnitude > 0.001 then
        v140 = CurrentCamera.CFrame
        v141 = CFrame.Angles
        v124 = v122.X
        v125 = math.rad(v124)
        v126 = -v122.Y
        CurrentCamera.CFrame = v140 * v141(v125, math.rad(v126), 0)
    end

    v141 = p68.PunchFOV or 0
    v124 = -p70 * 5
    p68.PunchFOV = v141 * math.exp(v124)

    if ActiveLanding and v114.Y < ActiveLanding.Y - 0.5 then
        v140 = 70 + (p68.ShowcaseFOV or 0)
        v141 = 14
    else
        local n1 = 0

        if rawget(p68, "Calm") then
        elseif p68.Cinematic.ImpactApproach then
            v124 = p68.Cinematic
            n1 = if rawget(v124, "BounceStart") then 6 else 12
        end

        v124 = (p68.AltZoom or 0) / 1.1 * 0.045
        v124 = n1 + math.min(v124, 13) + p68.PunchFOV
        v140 = math.min(v124, 22) + 70 + (p68.ShowcaseFOV or 0) - 10 * v130
        v141 = 9
    end

    v126 = CurrentCamera.FieldOfView
    v128 = p68.FovVel or 0
    ActiveLanding = p70 * 2 * v141 + 1
    v130 = p70 * v141 * v141
    v115 = p70 * v130
    v114 = 1 / (ActiveLanding + v115)
    v125 = (v126 * ActiveLanding + v128 * p70 + v140 * v115) * v114
    v124 = (v128 + (v140 - v126) * v130) * v114
    CurrentCamera.FieldOfView = v125
    p68.FovVel = v124
end

function t1.Restore(p71) -- line: 997
    -- upvalues: Players (copy), RunService (copy), TweenService (copy)
    p71:StopGlide()

    local CurrentCamera = workspace.CurrentCamera

    if p71.SavedCameraType ~= nil then
        local Character = Players.LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart then
            local LookVector = HumanoidRootPart.CFrame.LookVector
            local v144 = HumanoidRootPart.Position + Vector3.new(0, p71.SavedFocusHeight or 1.5, 0)
            local v145 = LookVector * 10 - Vector3.new(0, 2.5, 0)
            local v146 = p71.SavedZoom or v145.Magnitude
            local v147 = CFrame.lookAt(v144 - v145.Unit * v146, v144)
            local _CFrame, FieldOfView = CurrentCamera.CFrame, CurrentCamera.FieldOfView
            local elapsed = os.clock()

            if p71.OutroConn then
                p71.OutroConn:Disconnect()
            end

            p71.OutroConn = RunService.RenderStepped:Connect(function() -- line: 1032
                -- upvalues: p71 (copy), CurrentCamera (copy), v147 (copy), _CFrame (copy), FieldOfView (copy), elapsed (copy), Players (copy), TweenService (copy)
                local v149 = math.min((os.clock() - elapsed) / 0.45, 1)
                local Value = TweenService:GetValue(v149, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)

                CurrentCamera.CFrame = _CFrame:Lerp(v147, Value)
                CurrentCamera.FieldOfView = FieldOfView + (70 - FieldOfView) * Value

                if not (v149 >= 1 and p71.OutroConn) then
                    return
                end

                p71.OutroConn:Disconnect()
                p71.OutroConn = nil
                CurrentCamera.CameraType = p71.SavedCameraType or Enum.CameraType.Custom

                local SavedCameraSubject = p71.SavedCameraSubject

                if not (SavedCameraSubject and SavedCameraSubject:IsDescendantOf(workspace)) then
                    local Character = Players.LocalPlayer.Character

                    SavedCameraSubject = Character and Character:FindFirstChildOfClass("Humanoid")
                end

                CurrentCamera.CameraSubject = SavedCameraSubject
                p71.SavedCameraType = nil
                p71.SavedCameraSubject = nil
                p71.SavedZoom = nil

                if not p71.Cinematic.Active then
                    p71.Cinematic.Sub.CharacterLock:Unlock()
                end
            end)
        else
            CurrentCamera.CameraType = p71.SavedCameraType or Enum.CameraType.Custom

            local SavedCameraSubject = p71.SavedCameraSubject

            if not (SavedCameraSubject and SavedCameraSubject:IsDescendantOf(workspace)) then
                local Character = Players.LocalPlayer.Character

                SavedCameraSubject = Character and Character:FindFirstChildOfClass("Humanoid")
            end

            CurrentCamera.CameraSubject = SavedCameraSubject
            CurrentCamera.FieldOfView = 70
            p71.SavedCameraType = nil
            p71.SavedCameraSubject = nil
            p71.SavedZoom = nil

            if not p71.Cinematic.Active then
                p71.Cinematic.Sub.CharacterLock:Unlock()
            end
        end
    elseif not p71.Cinematic.Active then
        p71.Cinematic.Sub.CharacterLock:Unlock()
    end
end

return t1
