-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local TrailConfig = require(ReplicatedStorage.Shared.Config.TrailConfig)
local Trail = require(ReplicatedStorage.Shared.Modules.Items.Trail)
local TrailFX = require(ReplicatedStorage.Shared.Modules.Items.TrailFX)
local Visuals = require(ReplicatedStorage.Shared.Utils.Text.Visuals)
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local VoicesFolder = require(ReplicatedStorage.Shared.Utils.Common.VoicesFolder)
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local t1 = {
    "Vignette",
    "Misc"
}
local t2 = {
    "Map",
    "TrailSpin"
}
local t3 = {
    Spin = 4,
    Turns = 6,
    Names = 28,
    Loop = 1.6,
    Hold = 2
}
local t4 = {
    Spin = 0.7,
    Turns = 1.5,
    Names = 8,
    Loop = 0.45,
    Hold = 1
}
local v1 = UDim2.fromScale(4.6, 1.1)
local t5 = {
    NoRod = "Equip a rod first",
    NoPrice = "This rod can't get a trail",
    Cash = "Not enough cash",
    Busy = "The ring is still settling",
    Casting = "Finish your cast first",
    Far = "Stand by the ring to roll",
    Timeout = "No answer from the ring, try again"
}
local LocalPlayer = Players.LocalPlayer
local t6 = {}

local function ease(p1) -- line: 69
    return (1 - math.exp(p1 * -5)) / 0.9932620530009145
end

local function rarityColor(p2, p3) -- line: 73
    local v3 = p2.Content.Colors:RarityToColor3(p3)
    local _, _, v4 = v3:ToHSV()

    if v4 < 0.3 then
        return (Color3.fromRGB(235, 235, 255))
    end

    return v3
end

function t6.Panel(p4) -- line: 79
    return p4.UI:Get("TrailRoll")
end

function t6.Refuse(p5, p6) -- line: 83
    p5.Utils.Messaging.Notification({
        Style = "Error",
        Duration = 4,
        Text = p6
    })
end

function t6.Announce(p7, p8) -- line: 87
    p7.Utils.Messaging.Notification({
        Style = "Success",
        Duration = 4,
        Text = p8
    })
end

function t6.Trigger(p9) -- line: 91
    -- upvalues: Trail (copy)
    if not p9.Active and not p9.Spin and p9.Rig then
        if workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then
            p9:Refuse("Close what you have open first!")
        elseif Trail.PriceFor(p9.PlayerData:Get().RodEquipped) then
            p9:Panel():Open()
        else
            p9:Refuse("This rod can't get a trail")
        end
    end
end

function t6.RequestRoll(p10, p11) -- line: 106
    if not p10.Active or p10.Spin or p10.Waiting then
        return false
    end

    local t7 = {}

    p10.Waiting = t7
    p10.Fast = p11
    p10.Events.Client("Trail"):Fire(true, "Roll")
    task.delay(6, function() -- line: 114
        -- upvalues: p10 (copy), t7 (copy)
        if p10.Waiting == t7 then
            p10.Waiting = nil
            p10:Panel():OnDenied("No answer from the ring, try again")
        end
    end)

    return true
end

function t6.OnDenied(p12, p13) -- line: 123
    -- upvalues: t5 (copy)
    p12.Waiting = nil

    local v5 = t5[p13] or "No answer from the ring, try again"

    if p12.Active then
        p12:Panel():OnDenied(v5)
    else
        p12:Refuse(v5)
    end
end

function t6.BuildRig(_, p15) -- line: 133
    -- upvalues: v1 (copy), LocalPlayer (copy)
    local Ring = p15:FindFirstChild("Ring")
    local LightCore = Ring and Ring:FindFirstChild("LightCore")
    local PreviewBait = p15:FindFirstChild("PreviewBait")
    local v6 = PreviewBait and PreviewBait.PrimaryPart

    if not (LightCore and LightCore:IsA("BasePart") and v6) then
        return nil
    end

    v6.Anchored = true

    for _, descendant in PreviewBait:GetDescendants() do
        if descendant:IsA("BasePart") and descendant ~= v6 and not descendant:FindFirstChild("TrailSpinWeld") then
            local WeldConstraint = Instance.new("WeldConstraint")

            WeldConstraint.Name = "TrailSpinWeld"
            WeldConstraint.Part0 = v6
            WeldConstraint.Part1 = descendant
            WeldConstraint.Parent = descendant
            descendant.Anchored = false
        end
    end

    local t8 = {}

    for _, child in Ring:GetChildren() do
        if child.Name == "Glow" and child:IsA("BasePart") then
            table.insert(t8, child)
        end
    end

    local n1 = 0

    for _, child in Ring:GetChildren() do
        if child.Name == "Seg" and child:IsA("BasePart") then
            n1 = math.max(n1, (child.Position - LightCore.Position).Magnitude)
        end
    end

    for _, v7 in { "TrailSpinStreak", "TrailSpinStreakA", "TrailSpinStreakB" } do
        local v8 = v6:FindFirstChild(v7)

        if v8 then
            v8:Destroy()
        end
    end

    local TrailSpinName = LightCore:FindFirstChild("TrailSpinName")

    if TrailSpinName then
        TrailSpinName:Destroy()
    end

    local Attachment = Instance.new("Attachment")

    Attachment.Name = "TrailSpinStreakA"
    Attachment.Position = Vector3.new(0, 0.25, 0)
    Attachment.Parent = v6

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Name = "TrailSpinStreakB"
    Attachment2.Position = Vector3.new(0, -0.25, 0)
    Attachment2.Parent = v6

    local Trail = Instance.new("Trail")

    Trail.Name = "TrailSpinStreak"
    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.Color = ColorSequence.new(Color3.new(1, 1, 1))
    Trail.Transparency = NumberSequence.new(0.3, 1)
    Trail.LightEmission = 0.6
    Trail.Lifetime = 0.3
    Trail.FaceCamera = true
    Trail.Enabled = false
    Trail.Parent = v6

    local Attachment3 = Instance.new("Attachment")

    Attachment3.Name = "TrailSpinName"
    Attachment3.Position = Vector3.new(0, 0, -1.5)
    Attachment3.Parent = LightCore

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "TrailName"
    BillboardGui.Size = v1
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = 80
    BillboardGui.Adornee = Attachment3
    BillboardGui.Enabled = false
    BillboardGui.ResetOnSpawn = false

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextScaled = true
    TextLabel.Font = Enum.Font.FredokaOne
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextTransparency = 1
    TextLabel.Parent = BillboardGui

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = Color3.fromRGB(20, 20, 30)
    UIStroke.Thickness = 3
    UIStroke.Transparency = 1
    UIStroke.Parent = TextLabel
    BillboardGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

    local CameraAnchor = p15:FindFirstChild("CameraAnchor")
    local PointLight = LightCore:FindFirstChildOfClass("PointLight")

    return {
        Angle = 0,
        Effect = nil,
        EffectIndex = 0,
        SwapAt = 0,
        Last = nil,
        Cave = p15,
        Core = LightCore,
        Centre = LightCore.Position,
        Radius = n1,
        Handle = v6,
        Glows = t8,
        GlowColor = t8[1] and t8[1].Color or Color3.new(1, 1, 1),
        Light = PointLight,
        LightBrightness = PointLight and PointLight.Brightness or 1,
        Streak = Trail,
        Gui = BillboardGui,
        Label = TextLabel,
        Stroke = UIStroke,
        Camera = if not (CameraAnchor and CameraAnchor:IsA("BasePart")) then CFrame.lookAt(LightCore.Position + Vector3.new(0, -1, -13.4), LightCore.Position + Vector3.new(0, -1, 0)) else CameraAnchor.CFrame
    }
end

function t6.OrbitCFrame(_, p17, p18, p19) -- line: 246
    p19 = p19 or Vector3.new(0, 0, 0)

    local v10 = p17.Radius + 0.1
    local v11 = math.cos(p18) * (v10 + p19.X)
    local v12 = math.sin(p18) * (v10 + p19.Y)
    local v14 = p17.Centre + Vector3.new(v11, v12, -0.9 - p19.Z)
    local v17 = Vector3.new(-math.sin(p18), math.cos(p18), 0)
    local v20 = Vector3.new(math.cos(p18), math.sin(p18), 0)

    return CFrame.lookAt(v14, v14 + v17, v20)
end

function t6.ShowEffect(_, p21, p22, p23) -- line: 257
    -- upvalues: TrailFX (copy)
    if p21.Effect then
        p21.Effect:Stop()
        p21.Effect = nil
    end

    if p22 then
        p21.Effect = TrailFX.Attach(p21.Handle, p22)

        if p21.Effect and p23 then
            p21.Effect:Launch()
        end
    end
end

function t6.SetGlow(_, p25, p26, p27) -- line: 270
    -- upvalues: TweenService (copy)
    local v21 = TweenInfo.new(p27, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    for _, v22 in p25.Glows do
        TweenService:Create(v22, v21, {
            Color = p26
        }):Play()
    end
end

function t6.FadeLabel(_, p29, p30) -- line: 277
    -- upvalues: TweenService (copy)
    local v23 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    if p30 then
        p29.Gui.Enabled = true
    end

    TweenService:Create(p29.Label, v23, {
        TextTransparency = p30 and 0 or 1
    }):Play()

    local tween = TweenService:Create(p29.Stroke, v23, {
        Transparency = p30 and 0 or 1
    })

    tween:Play()

    if p30 then
        return
    end

    local Gui = p29.Gui

    tween.Completed:Once(function(p31) -- line: 287
        -- upvalues: p29 (copy), Gui (copy)
        if p31 == Enum.PlaybackState.Completed and p29.Label.TextTransparency >= 0.99 then
            Gui.Enabled = false
        end
    end)
end

function t6.SetName(p32, p33, p34) -- line: 295
    -- upvalues: TrailConfig (copy), Visuals (copy)
    local v24 = TrailConfig.Get(p34)

    p33.Label.Text = p34
    Visuals.Clear(p33.Label)

    local Label = p33.Label
    local v25

    if v24 then
        local Rarity = v24.Rarity

        v25 = p32.Content.Colors:RarityToColor3(Rarity)

        local _, _, v26 = v25:ToHSV()

        if v26 < 0.3 then
            v25 = Color3.fromRGB(235, 235, 255)
        end
    else
        v25 = Color3.new(1, 1, 1)
    end

    Label.TextColor3 = v25
end

function t6.Tick(p35) -- line: 302
    -- upvalues: SoundService (copy), VoicesFolder (copy)
    local elapsed = os.clock()

    if elapsed - (p35.LastTick or 0) < 0.05 then
        return
    end

    p35.LastTick = elapsed

    local TickVoices = p35.TickVoices

    if not TickVoices then
        TickVoices = {}

        local Economy = SoundService:FindFirstChild("Economy")
        local Tick = Economy and Economy:FindFirstChild("Tick")

        if Tick and Tick:IsA("Sound") then
            for _ = 1, 3 do
                local clone = Tick:Clone()

                clone.Volume = 0.25

                local Rig = p35.Rig
                local Core = if Rig then p35.Rig.Core else nil

                if not Rig or not Core then
                    clone.Parent = VoicesFolder()
                else
                    clone.Parent = Core
                end

                table.insert(TickVoices, clone)
            end
        end

        p35.TickVoices = TickVoices
        p35.TickIndex = 0
    end

    if #TickVoices > 0 then
        p35.TickIndex = p35.TickIndex % #TickVoices + 1
        TickVoices[p35.TickIndex]:Play()
    end
end

local function focusOf() -- line: 330
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    return if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then HumanoidRootPart.Position + Vector3.new(0, 1.5, 0) else nil
end

function t6.HandbackCFrame(p36) -- line: 336
    -- upvalues: LocalPlayer (copy)
    local CameraSaved = p36.CameraSaved
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v27 = if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then nil else HumanoidRootPart.Position + Vector3.new(0, 1.5, 0)

    if CameraSaved and v27 then
        return CFrame.lookAt(v27 - CameraSaved.CFrame.LookVector * CameraSaved.Zoom, v27)
    end

    return CameraSaved and CameraSaved.CFrame
end

function t6.CameraIn(p37, p38) -- line: 345
    -- upvalues: LocalPlayer (copy)
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local CameraType = CurrentCamera.CameraType

    if CameraType == Enum.CameraType.Scriptable then
        CameraType = if p37.CameraSaved then p37.CameraSaved.Type else Enum.CameraType.Custom
    end

    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v28 = if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then nil else HumanoidRootPart.Position + Vector3.new(0, 1.5, 0)
    local v29 = if v28 then (CurrentCamera.CFrame.Position - v28).Magnitude else 12

    if p37.CameraSaved and p37.Cam and p37.Cam.Phase == "Out" then
        p37.CameraSaved.Type = CameraType
    else
        p37.CameraSaved = {
            Type = CameraType,
            CFrame = CurrentCamera.CFrame,
            Zoom = v29
        }
    end

    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    p37.Cam = {
        Phase = "In",
        Start = os.clock(),
        From = CurrentCamera.CFrame,
        Target = p38
    }
end

function t6.CameraOut(p39) -- line: 365
    local CurrentCamera = workspace.CurrentCamera

    if not (p39.CameraSaved and CurrentCamera and p39.Cam) then
        return
    end

    p39.Cam.Phase = "Out"
    p39.Cam.Start = os.clock()
    p39.Cam.From = CurrentCamera.CFrame
end

function t6.StepCamera(p40) -- line: 375
    -- upvalues: Smoothstep (copy)
    local Cam = p40.Cam
    local CurrentCamera = workspace.CurrentCamera

    if Cam and CurrentCamera then
        local elapsed = os.clock()

        if Cam.Phase == "In" then
            local v30 = Smoothstep((elapsed - Cam.Start) / 0.8)

            CurrentCamera.CFrame = Cam.From:Lerp(Cam.Target, v30)

            if v30 >= 1 then
                Cam.Phase = "Hold"
            end
        elseif Cam.Phase == "Hold" then
            CurrentCamera.CFrame = Cam.Target
        elseif Cam.Phase == "Out" then
            local v31 = p40:HandbackCFrame() or Cam.From
            local v32 = Smoothstep((elapsed - Cam.Start) / 0.7)

            CurrentCamera.CFrame = Cam.From:Lerp(v31, v32)

            if v32 >= 1 then
                local CameraSaved = p40.CameraSaved

                p40.Cam = nil
                p40.CameraSaved = nil

                if CameraSaved then
                    CurrentCamera.CameraType = CameraSaved.Type
                else
                    CurrentCamera.CameraType = Enum.CameraType.Custom
                end
            end
        end
    end
end

function t6.HideInterface(p41) -- line: 403
    -- upvalues: HideAll (copy), t1 (copy), LocalPlayer (copy)
    local t13 = {}
    local LayerCollector = p41:Panel().Frame:FindFirstAncestorWhichIsA("LayerCollector")

    if LayerCollector then
        table.insert(t13, LayerCollector)
    end

    if p41.Rig then
        table.insert(t13, p41.Rig.Gui)
    end

    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

    for _, v33 in ipairs(t1) do
        local v34 = PlayerGui and PlayerGui:FindFirstChild(v33)

        if v34 then
            table.insert(t13, v34)
        end
    end

    HideAll.Push("TrailSpin", t13)
end

function t6.ClearScreenEffect(_) -- line: 422
    -- upvalues: Lighting (copy), TweenService (copy)
    local Blur = Lighting:FindFirstChild("Blur")

    if Blur and Blur:IsA("BlurEffect") then
        Blur.Enabled = false
    end

    local CurrentCamera = workspace.CurrentCamera

    TweenService:Create(CurrentCamera, TweenInfo.new(0), {
        FieldOfView = CurrentCamera.FieldOfView
    }):Play()
end

function t6.HideCharacter(_, p44) -- line: 431
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character

    if Character then
        for _, descendant in Character:GetDescendants() do
            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                descendant.LocalTransparencyModifier = p44 and 1 or 0
            end
        end
    end
end

function t6.Enter(p45) -- line: 443
    -- upvalues: Trail (copy)
    local Rig = p45.Rig

    if p45.Active or not Rig then
        return
    end

    p45.Active = true
    p45.Controllers.Character:Freeze()
    p45:HideInterface()
    p45:ClearScreenEffect()
    p45:HideCharacter(true)
    p45:CameraIn(Rig.Camera)
    Rig.SwapAt = 1e999
    p45:ShowEffect(Rig, Trail.Equipped(p45.PlayerData:Get()), false)
end

function t6.Exit(p46) -- line: 458
    -- upvalues: HideAll (copy)
    if p46.Active then
        p46.Active = false
        p46.Waiting = nil

        if p46.Spin then
            p46:EndSpin(true)
        end

        p46.Controllers.Character:Unfreeze()
        HideAll.Pop("TrailSpin")
        p46:HideCharacter(false)
        p46:CameraOut()

        if p46.Rig then
            p46.Rig.SwapAt = os.clock() + 8
        end

        p46.UI.Screen:Effect(#p46.UI.Manager.Opened.Frames > 0)
    end
end

function t6.Release(p47) -- line: 477
    local v35 = p47:Panel()

    if v35 and v35:IsOpened() then
        v35:Close()
    end

    p47:Exit()
end

function t6.NameStrip(_, p49, p50) -- line: 485
    -- upvalues: TrailConfig (copy)
    local t14 = {}
    local v36 = table.clone(TrailConfig.Order)

    while #t14 < p50 - 2 do
        for i = #v36, 2, -1 do
            local v37 = math.random(1, i)
            local v38 = v36[v37]
            local v39 = v36[i]

            v36[i] = v38
            v36[v37] = v39
        end

        for _, v40 in v36 do
            if #t14 >= p50 - 2 then
                break
            end

            if t14[#t14] ~= v40 then
                table.insert(t14, v40)
            end
        end
    end

    local Rarest = TrailConfig.Rarest
    local v41, v42

    if p49 == Rarest then
        v41 = t14[#t14]

        if v41 == p49 then
            v41 = TrailConfig.Order[1] == p49 and TrailConfig.Order[2] or TrailConfig.Order[1]
        end

        v42 = false
    elseif math.random() < 0.15 then
        v42 = true
    else
        v41 = t14[#t14]

        if v41 == p49 then
            v41 = TrailConfig.Order[1] == p49 and TrailConfig.Order[2] or TrailConfig.Order[1]
        end

        v42 = false
    end

    if v42 then
        table.insert(t14, Rarest)
    else
        table.insert(t14, v41)
    end

    table.insert(t14, p49)

    return t14
end

function t6.OnResult(p51, p52) -- line: 516
    -- upvalues: TrailConfig (copy), t3 (copy), t4 (copy)
    p51.Waiting = nil

    local Rig = p51.Rig

    if type(p52) ~= "table" or not TrailConfig.Get(p52.Trail) then
        return
    end

    local t15

    if not Rig or not p51.Active or p51.Spin then
        p51:Announce(string.format("Your rod got the <font color=\"#FFC800\">%s</font> trail!", p52.Trail))

        return
    else
        t15 = if p51.Fast then t4 else t3
    end

    p51:ShowEffect(Rig, nil)
    Rig.Streak.Lifetime = 0.3
    Rig.Streak.Enabled = true

    local v44 = p51:NameStrip(p52.Trail, t15.Names)

    p51:SetName(Rig, v44[1])
    p51:FadeLabel(Rig, true)
    p51.Spin = {
        Index = 1,
        Phase = "Spin",
        Payload = p52,
        Pace = t15,
        Names = v44,
        Start = os.clock(),
        StartAngle = Rig.Angle
    }
    p51:Panel():Spinning(t15 == t4)
end

function t6.StepSpin(p53, p54, p55, p56) -- line: 545
    -- upvalues: TrailConfig (copy)
    local v45 = p56 - p55.Start
    local Pace = p55.Pace

    if p55.Phase == "Spin" then
        local v47 = math.clamp(v45 / Pace.Spin, 0, 1)
        local v49 = (1 - math.exp(v47 * -5)) / 0.9932620530009145

        p54.Angle = p55.StartAngle + v49 * Pace.Turns * 3.141592653589793 * 2
        p54.Handle.CFrame = p53:OrbitCFrame(p54, p54.Angle)

        local v53 = math.clamp(math.floor(v49 * (#p55.Names - 1) + 0.5) + 1, 1, #p55.Names)

        if v53 ~= p55.Index then
            p55.Index = v53

            local v54 = p55.Names[v53]

            p53:SetName(p54, v54)

            local v55 = TrailConfig.Get(v54)
            local v56 = v55 and v55.Rarity or "Common"
            local v57 = p53.Content.Colors:RarityToColor3(v56)
            local _, _, v58 = v57:ToHSV()

            if v58 < 0.3 then
                v57 = Color3.fromRGB(235, 235, 255)
            end

            p53:SetGlow(p54, v57, 0.08)
            p53:Tick()
        end

        if v47 >= 1 then
            p53:Reveal(p54, p55, p56)
        end
    elseif p55.Phase == "Reveal" then
        local v60 = math.clamp((p56 - p55.RevealAt) / Pace.Loop, 0, 1)
        local v62 = math.sin(3.141592653589793 * v60)

        p54.Angle = p55.RevealAngle + v60 * 3.141592653589793 * 2
        p54.Handle.CFrame = p53:OrbitCFrame(p54, p54.Angle, Vector3.new(2.2, 0.5, 2.4) * v62)

        if v60 >= 1 then
            p53:EndSpin(false)
        end
    end
end

function t6.Reveal(p57, p58, p59, p60) -- line: 576
    -- upvalues: TweenService (copy), TrailConfig (copy), Visuals (copy), v1 (copy)
    local Trail = p59.Payload.Trail
    local v63 = TrailConfig.Get(Trail)

    p59.Phase = "Reveal"
    p59.RevealAt = p60
    p59.RevealAngle = p58.Angle
    p57:SetName(p58, Trail)

    if v63 then
        local function v64() -- line: 584
            -- upvalues: p58 (copy), v63 (copy), Visuals (copy)
            Visuals.PaintRarity(p58.Label, v63.Rarity)
        end

        local ok, result = pcall(v64)

        if not ok then
            warn(string.format("[TrailSpin] trail_paint_failed %s: %s", v63.Rarity, (tostring(result))))
        end
    end

    local v65 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local v66 = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local tween = TweenService:Create(p58.Gui, v65, {
        Size = UDim2.fromScale(v1.X.Scale * 1.15, v1.Y.Scale * 1.15)
    })

    tween:Play()
    tween.Completed:Once(function() -- line: 595
        -- upvalues: p58 (copy), v66 (copy), TweenService (copy), v1 (copy)
        TweenService:Create(p58.Gui, v66, {
            Size = v1
        }):Play()
    end)

    if p58.Light then
        local tween = TweenService:Create(p58.Light, v65, {
            Brightness = p58.LightBrightness * 3
        })

        tween:Play()
        tween.Completed:Once(function() -- line: 601
            -- upvalues: p58 (copy), v66 (copy), TweenService (copy)
            TweenService:Create(p58.Light, v66, {
                Brightness = p58.LightBrightness
            }):Play()
        end)
    end

    local Rarity = v63 and v63.Rarity or "Common"
    local v67 = p57.Content.Colors:RarityToColor3(Rarity)
    local _, _, v68 = v67:ToHSV()

    if v68 < 0.3 then
        v67 = Color3.fromRGB(235, 235, 255)
    end

    p57:SetGlow(p58, v67, 0.15)
    p58.Streak.Enabled = false
    p57:ShowEffect(p58, Trail, true)
    p57.Modules.Sound.Play({
        Name = "Magic_Logo",
        Volume = 0.35,
        Parent = p58.Core
    })
    task.delay(p59.Pace.Hold, function() -- line: 610
        -- upvalues: p57 (copy), p58 (copy), p59 (copy)
        if p57.Rig == p58 and (p57.Spin == p59 or p57.Spin == nil) then
            p57:FadeLabel(p58, false)
        end
    end)
end

function t6.Skip(p61) -- line: 617
    local Spin, Rig = p61.Spin, p61.Rig

    if not (Spin and Rig) then
        return
    end

    if Spin.Phase == "Spin" then
        p61:Reveal(Rig, Spin, os.clock())
    end

    p61:EndSpin(false)
end

function t6.EndSpin(p62, p63) -- line: 629
    -- upvalues: TrailConfig (copy)
    local Spin, Rig = p62.Spin, p62.Rig

    if not Spin then
        return
    end

    p62.Spin = nil

    if Rig then
        Rig.Streak.Enabled = false

        if p63 then
            p62:FadeLabel(Rig, false)
            p62:ShowEffect(Rig, Spin.Payload.Trail, false)
        end

        p62:SetGlow(Rig, Rig.GlowColor, 1.2)

        if p62.Active then
            Rig.SwapAt = 1e999
        else
            Rig.SwapAt = os.clock() + 8
        end

        Rig.EffectIndex = table.find(TrailConfig.Order, Spin.Payload.Trail) or Rig.EffectIndex
    end

    if p63 then
        p62:Announce(string.format("Your rod got the <font color=\"#FFC800\">%s</font> trail!", Spin.Payload.Trail))
    elseif p62.Active then
        p62:Panel():OnLanded(Spin.Payload)
    end
end

function t6.Step(p64, p65) -- line: 654
    -- upvalues: TrailConfig (copy), LocalPlayer (copy)
    local Rig = p64.Rig

    if not (Rig and Rig.Handle.Parent) then
        return
    end

    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v69 = if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then 1e999 else (HumanoidRootPart.Position - Rig.Centre).Magnitude
    local elapsed = os.clock()
    local Spin = p64.Spin

    if Spin then
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if not (v69 > 25) and Humanoid and not (Humanoid.Health <= 0) then
            p64:StepSpin(Rig, Spin, elapsed)
        elseif p64.Active then
            p64:Release()
        else
            p64:EndSpin(true)
        end
    else
        if not (v69 <= 80) then
            if Rig.Effect then
                p64:ShowEffect(Rig, nil)
                Rig.SwapAt = 0
            end

            return
        end

        Rig.Angle += p65 * 3.141592653589793 * 2 / 6
        Rig.Handle.CFrame = p64:OrbitCFrame(Rig, Rig.Angle)

        if Rig.SwapAt <= elapsed then
            Rig.SwapAt = elapsed + 4
            Rig.EffectIndex = Rig.EffectIndex % #TrailConfig.Order + 1
            p64:ShowEffect(Rig, TrailConfig.Order[Rig.EffectIndex], false)
        end
    end

    if Rig.Effect then
        local HandlePosition = Rig.Handle.Position
        local v70 = if Rig.Last and p65 > 0 then (HandlePosition - Rig.Last) / p65 else Vector3.new(0, 0, 0)

        Rig.Effect:Step(v70, 1)
    end

    Rig.Last = Rig.Handle.Position
end

function t6.Clear(p66) -- line: 698
    if p66.Active then
        p66:Release()
    end

    if p66.Spin then
        p66:EndSpin(true)
    end

    if p66.Prompt then
        p66.Prompt.Clear()
        p66.Prompt = nil
    end

    local Rig = p66.Rig

    p66.Rig = nil

    if Rig then
        p66:ShowEffect(Rig, nil)
        Rig.Gui:Destroy()
    end

    for _, v71 in p66.TickVoices or {} do
        v71:Destroy()
    end

    p66.TickVoices = nil
end

function t6.Bind(p67) -- line: 721
    -- upvalues: t2 (copy)
    p67:Clear()

    local v72 = p67.Modules.World.WorldFolder.Path(t2)

    if not v72 then
        return
    end

    local v73 = v72:FindFirstChild("PromptAttachment", true)

    if v73 then
        p67.Prompt = p67.Modules.Interaction.Proximity.Create(function() -- line: 729
            -- upvalues: p67 (copy)
            p67:Trigger()
        end, {
            Name = "TrailProximity",
            MaxActivationDistance = 12,
            ActionText = "Roll Trail",
            ObjectText = "",
            Parent = v73
        })
    end

    p67.Rig = p67:BuildRig(v72)
    p67:HintTrails()
end

function t6.HintTrails(p68) -- line: 743
    -- upvalues: Trail (copy)
    local U11_05 = p68.Config.PolishConfig.U11_05

    if U11_05.Enabled and not p68.Hinted then
        local v74 = p68.PlayerData:Get()

        if v74 then
            for v75 in pairs(v74.Rods or {}) do
                if Trail.Get(v74, v75) then
                    return
                end
            end

            p68.Hinted = true
            task.delay(U11_05.Delay, function() -- line: 758
                -- upvalues: p68 (copy), U11_05 (copy)
                if p68.Prompt then
                    p68.Controllers.Hud.MapNotifications:Line(U11_05.Text, U11_05.Tint)
                end
            end)
        end
    end
end

function t6.WatchPanel(p69) -- line: 765
    local v76 = os.clock() + 10

    while os.clock() < v76 and not p69.UI.OnFrameOpened do
        task.wait(0.1)
    end

    if p69.UI.OnFrameOpened then
        p69.UI.OnFrameOpened.Event:Connect(function() -- line: 774
            -- upvalues: p69 (copy)
            task.defer(function() -- line: 775
                -- upvalues: p69 (copy)
                if p69:Panel():IsOpened() then
                    p69:Enter()
                else
                    p69:Exit()
                end
            end)
        end)
    else
        warn("trail_spin_no_ui_event: UI.OnFrameOpened never arrived, the roll screen cannot take the camera")
    end
end

function t6.WatchCharacter(p70, p71) -- line: 785
    local v77 = p71:WaitForChild("Humanoid", 10)

    if v77 and v77:IsA("Humanoid") then
        v77.Died:Connect(function() -- line: 790
            -- upvalues: p70 (copy)
            p70:Release()
        end)
    end
end

function t6.Init(p72) -- line: 795
    -- upvalues: RunService (copy), LocalPlayer (copy)
    p72.Prompt = nil
    p72.Rig = nil
    p72.Spin = nil
    p72.Cam = nil
    p72.Hinted = false
    p72.Active = false
    p72.Fast = false
    p72.Waiting = nil
    p72.Controllers.Map:OnWorldReady(function() -- line: 804
        -- upvalues: p72 (copy)
        p72:Bind()
    end)
    RunService.Heartbeat:Connect(function(p73) -- line: 807
        -- upvalues: p72 (copy)
        p72:Step(p73)
    end)
    RunService.RenderStepped:Connect(function() -- line: 810
        -- upvalues: p72 (copy)
        p72:StepCamera()
    end)
    task.spawn(function() -- line: 813
        -- upvalues: p72 (copy)
        p72:WatchPanel()
    end)

    if LocalPlayer.Character then
        task.spawn(function() -- line: 817
            -- upvalues: p72 (copy), LocalPlayer (copy)
            p72:WatchCharacter(LocalPlayer.Character)
        end)
    end

    LocalPlayer.CharacterAdded:Connect(function(p74) -- line: 821
        -- upvalues: p72 (copy)
        p72:Release()
        p72:WatchCharacter(p74)
    end)
end

return t6
