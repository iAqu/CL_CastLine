-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ContentProvider = game:GetService("ContentProvider")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local t1 = {
    "Rekin",
    "BigMouthFish"
}
local t2 = {
    "Vignette",
    "Misc"
}
local LocalPlayer = Players.LocalPlayer

return {
    Active = false,
    Busy = false,
    Panel = function(p1) -- Panel | line: 49
        return p1.UI:Get("MutationReroll")
    end,
    HoldingFish = function(p2) -- HoldingFish | line: 53
        -- upvalues: LocalPlayer (copy)
        local EquippedItemData, EquippedItemData2 = p2.Services.Backpack:GetEquippedItemData()

        if not EquippedItemData or not EquippedItemData2 then
            return false
        end

        return (p2.Services.Backpack:CanUseItem(LocalPlayer, EquippedItemData2, {
            ExpectedType = "Fish",
            AllowLocked = true
        }))
    end,
    Refuse = function(p3, p4, p5) -- Refuse | line: 65
        p3.Utils.Messaging.Notification({
            Duration = 4,
            Text = p4,
            Style = p5 or "Error"
        })
    end,
    Resolve = function(p6, p7) -- Resolve | line: 73
        -- upvalues: t1 (copy)
        local Interactable = p7 and p7:FindFirstChild("Interactable") or p6.Modules.World.WorldFolder.Interactable()
        local MutationDealer = Interactable and Interactable:FindFirstChild("MutationDealer")

        if not MutationDealer then
            return nil, nil
        end

        local v1

        for _, v2 in ipairs(t1) do
            v1 = MutationDealer:FindFirstChild(v2)

            if v1 and v1:IsA("Model") then
                break
            end

            v1 = nil
        end

        local ProximityAttachment = MutationDealer:FindFirstChild("ProximityAttachment")
        local v3 = if ProximityAttachment and ProximityAttachment:IsA("Attachment") then ProximityAttachment else v1 and v1:FindFirstChild("ProximityAttachment")

        if not (v3 and v3:IsA("Attachment")) then
            v3 = nil
        end

        return v3, v1
    end,
    PromptAttachment = function(p8) -- PromptAttachment | line: 96
        local v4 = p8.Prompt and p8.Prompt.Instance
        local v5 = v4 and v4.Parent

        if not (v5 and v5:IsA("Attachment")) then
            return (p8:Resolve())
        end

        return v5
    end,
    Trigger = function(p9) -- Trigger | line: 107
        if not p9.Active then
            if workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                p9:Refuse("Close what you have open first!")
            elseif p9:HoldingFish() then
                local EquippedItemData = p9.Services.Backpack:GetEquippedItemData()

                if not (EquippedItemData and p9.Config.IceFishingConfig.IsIceFish(EquippedItemData.Name)) then
                    local v6 = if EquippedItemData then p9.Content.Item.Fish:CanMutate(EquippedItemData.Name) else nil

                    if not EquippedItemData or v6 then
                        p9:Panel():Open()
                    else
                        p9:Refuse("This fish can't be mutated")
                    end
                else
                    p9:Refuse("Ice fish keep the mutation they were caught with")
                end
            else
                p9:Refuse("Equip a <font color=\"#FFC800\">fish</font> to reroll its mutation")
            end
        end
    end,
    Clear = function(p10) -- Clear | line: 136
        if p10.Prompt then
            p10.Prompt.Clear()
            p10.Prompt = nil
        end

        p10.DealerModel = nil
    end,
    Bind = function(p11, p12) -- Bind | line: 144
        p11:Clear()

        local v7, v8 = p11:Resolve(p12)

        p11.DealerModel = v8

        if v7 then
            p11.Prompt = p11.Modules.Interaction.Proximity.Create(function() -- line: 154
                -- upvalues: p11 (copy)
                p11:Trigger()
            end, {
                Name = "MutationRerollProximity",
                MaxActivationDistance = 12,
                ActionText = "Reroll",
                ObjectText = "Mutation Dealer",
                Parent = v7,
                HighlightParent = v8
            })
        end
    end,
    Island = function(p13) -- Island | line: 166
        if p13.IslandModel then
            return p13.IslandModel
        end

        local MutationIsland = p13.Modules.World.PrefabFolder.Get("MutationIsland")

        if not MutationIsland then
            return nil
        end

        p13.IslandModel = MutationIsland:Clone()

        return p13.IslandModel
    end,
    WarmIsland = function(p14) -- WarmIsland | line: 180
        -- upvalues: ContentProvider (copy)
        local v9 = p14:Island()

        if not v9 then
            return
        end

        local function v10() -- line: 186
            -- upvalues: v9 (copy), ContentProvider (copy)
            ContentProvider:PreloadAsync({
                v9
            })
        end

        local ok, result = pcall(v10)

        if not ok then
            warn(string.format("mutation_island_preload_failed: %s", (tostring(result))))
        end
    end,
    ShowIsland = function(p15) -- ShowIsland | line: 194
        local v11 = p15:Island()

        if v11 then
            v11.Parent = workspace

            return v11
        end

        warn(string.format("mutation_island_missing: no %s under ReplicatedStorage.Prefabs", "MutationIsland"))

        return nil
    end,
    HideIsland = function(p16) -- HideIsland | line: 205
        if p16.IslandModel then
            p16.IslandModel.Parent = nil
        end
    end,
    CameraAnchor = function(p17) -- CameraAnchor | line: 211
        local v12 = p17:Island()
        local CameraAnchor = v12 and v12:FindFirstChild("CameraAnchor")

        return if CameraAnchor and CameraAnchor:IsA("BasePart") then CameraAnchor else nil
    end,
    Drama = function(p18, p19, p20) -- Drama | line: 220
        p18.DollyTarget = p19
        p18.FovTarget = p20
    end,
    Shake = function(p21, p22) -- Shake | line: 225
        p21.ShakeStart = os.clock()
        p21.ShakeScale = p22
    end,
    TakeCamera = function(p23) -- TakeCamera | line: 230
        -- upvalues: RunService (copy)
        local v13 = p23:CameraAnchor()

        if not v13 then
            warn("mutation_dealer_no_anchor: the island prefab has no CameraAnchor")

            return
        end

        local CurrentCamera = workspace.CurrentCamera

        p23.SavedCameraType = CurrentCamera.CameraType
        p23.SavedCameraSubject = CurrentCamera.CameraSubject
        p23.SavedCameraCFrame = CurrentCamera.CFrame
        p23.SavedFov = CurrentCamera.FieldOfView
        CurrentCamera.CameraType = Enum.CameraType.Scriptable
        CurrentCamera.CFrame = v13.CFrame * CFrame.new(0, 0, 4.5)
        p23.EnterAt = os.clock()
        p23.Dolly = 0
        p23.DollyTarget = 0
        p23.FovOff = 0
        p23.FovTarget = 0
        p23.ShakeStart = nil
        RunService:BindToRenderStep("MutationDealerCamera", Enum.RenderPriority.Camera.Value + 1, function(p24) -- line: 251
            -- upvalues: p23 (copy), v13 (copy)
            if v13.Parent then
                local v15 = os.clock() - p23.EnterAt
                local v17 = 1 - (1 - math.clamp(v15 / 0.9, 0, 1)) ^ 4

                local function chase(p25, p26) -- line: 259
                    -- upvalues: p24 (copy)
                    local v18 = if math.abs(p26) > math.abs(p25) then 5 else 3

                    return p25 + (p26 - p25) * math.min(v18 * p24, 1)
                end

                local v21 = p23.Dolly or 0
                local v22 = p23.DollyTarget or 0
                local v23 = if math.abs(v22) > math.abs(v21) then 5 else 3

                p23.Dolly = v21 + (v22 - v21) * math.min(v23 * p24, 1)

                local v26 = p23.FovOff or 0
                local v27 = p23.FovTarget or 0
                local v28 = if math.abs(v27) > math.abs(v26) then 5 else 3

                p23.FovOff = v26 + (v27 - v26) * math.min(v28 * p24, 1)

                local identity = CFrame.identity

                if p23.ShakeStart then
                    local v31 = p23.ShakeScale or 1
                    local v32 = 0.4 * v31
                    local v33 = os.clock() - p23.ShakeStart

                    if v33 < v32 then
                        local v34 = 1 - v33 / v32
                        local v35 = 0.28 * v31 * v34 * v34

                        identity = CFrame.new(math.sin(v33 * 71) * v35, math.sin(v33 * 89 + 1.3) * v35 * 0.7, 0) * CFrame.Angles(0, 0, 0.010471975511965976 * v31 * v34 * math.sin(v33 * 53))
                    else
                        p23.ShakeStart = nil
                        p23.ShakeScale = nil
                    end
                end

                local _CFrame = v13.CFrame
                local v42 = _CFrame * CFrame.new(0, 0, 4.5)
                local CurrentCamera = workspace.CurrentCamera

                CurrentCamera.CFrame = v42:Lerp(_CFrame, v17) * CFrame.new(0, 0, -p23.Dolly) * identity
                CurrentCamera.FieldOfView = v17 * -6 + 76 + p23.FovOff

                local Stage = rawget(p23, "Stage")

                if Stage then
                    Stage:Step(p24, v15)
                end
            end
        end)
    end,
    RestoreCamera = function(p27) -- RestoreCamera | line: 295
        -- upvalues: RunService (copy), LocalPlayer (copy)
        RunService:UnbindFromRenderStep("MutationDealerCamera")

        if p27.SavedCameraType == nil then
            return
        end

        local CurrentCamera = workspace.CurrentCamera
        local SavedCameraSubject = p27.SavedCameraSubject

        if not SavedCameraSubject or not SavedCameraSubject.Parent then
            local Character = LocalPlayer.Character

            SavedCameraSubject = Character and Character:FindFirstChildOfClass("Humanoid")
        end

        if p27.SavedCameraType == Enum.CameraType.Scriptable then
            CurrentCamera.CameraType = Enum.CameraType.Custom
        else
            CurrentCamera.CameraType = p27.SavedCameraType
        end

        CurrentCamera.CameraSubject = SavedCameraSubject

        if p27.SavedCameraCFrame then
            CurrentCamera.CFrame = p27.SavedCameraCFrame
        end

        if p27.SavedFov then
            CurrentCamera.FieldOfView = p27.SavedFov
        end

        p27.SavedCameraType = nil
        p27.SavedCameraSubject = nil
        p27.SavedCameraCFrame = nil
        p27.SavedFov = nil
    end,
    ClearScreenEffect = function(_) -- ClearScreenEffect | line: 325
        -- upvalues: Lighting (copy), TweenService (copy)
        local Blur = Lighting:FindFirstChild("Blur")

        if Blur then
            Blur.Enabled = false
        end

        local CurrentCamera = workspace.CurrentCamera

        TweenService:Create(CurrentCamera, TweenInfo.new(0), {
            FieldOfView = CurrentCamera.FieldOfView
        }):Play()
    end,
    VignetteLabel = function(_) -- VignetteLabel | line: 334
        -- upvalues: LocalPlayer (copy)
        local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        local Vignette = PlayerGui and PlayerGui:FindFirstChild("Vignette")
        local Vignette2 = Vignette and Vignette:FindFirstChild("Vignette")

        return if Vignette2 and Vignette2:IsA("ImageLabel") then Vignette2 else nil
    end,
    SnapshotVignette = function(p30, p31) -- SnapshotVignette | line: 344
        if not p30.VignetteAuthored then
            p30.VignetteAuthored = {
                Color = p31.ImageColor3,
                Transparency = p31.ImageTransparency,
                Visible = p31.Visible
            }
        end
    end,
    PrimeVignette = function(p32, p33, p34) -- PrimeVignette | line: 355
        if p32.VignetteLive then
            return false
        end

        p32.VignetteLive = true
        p33.ImageColor3 = p34
        p33.ImageTransparency = 1

        return true
    end,
    Vignette = function(p35, p36, p37, p38) -- Vignette | line: 365
        -- upvalues: TweenService (copy)
        local v43 = p35:VignetteLabel()

        if not v43 then
            return
        end

        p35:SnapshotVignette(v43)
        p35:PrimeVignette(v43, p37)
        p35.VignetteLevel = p36
        v43.Visible = true

        if p35.VignetteTween then
            p35.VignetteTween:Cancel()
        end

        p35.VignetteTween = TweenService:Create(v43, TweenInfo.new(p38, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            ImageTransparency = p36,
            ImageColor3 = p37
        })
        p35.VignetteTween:Play()
    end,
    VignettePulse = function(p39, p40, p41, p42) -- VignettePulse | line: 385
        -- upvalues: TweenService (copy)
        local v44 = p39:VignetteLabel()

        if not v44 then
            return
        end

        p39:SnapshotVignette(v44)

        if p39.VignetteTween then
            p39.VignetteTween:Cancel()
        end

        local v45 = p39:PrimeVignette(v44, p40)

        v44.Visible = true
        v44.ImageColor3 = p40

        local function easeBack() -- line: 398
            -- upvalues: p39 (copy), p42 (copy), v44 (copy), TweenService (copy)
            p39.VignetteTween = TweenService:Create(v44, TweenInfo.new(p42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageTransparency = p39.VignetteLevel or 1
            })
            p39.VignetteTween:Play()
        end

        if not v45 then
            v44.ImageTransparency = p41
            easeBack()

            return
        end

        local tween = TweenService:Create(v44, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageTransparency = p41
        })

        p39.VignetteTween = tween
        tween.Completed:Once(function(p43) -- line: 419
            -- upvalues: p39 (copy), easeBack (copy), tween (copy)
            if p43 == Enum.PlaybackState.Completed and p39.VignetteTween == tween then
                easeBack()
            end
        end)
        tween:Play()
    end,
    RestoreVignette = function(p44) -- RestoreVignette | line: 427
        if p44.VignetteTween then
            p44.VignetteTween:Cancel()
            p44.VignetteTween = nil
        end

        local v46 = p44:VignetteLabel()
        local VignetteAuthored = p44.VignetteAuthored

        if v46 and VignetteAuthored then
            v46.ImageColor3 = VignetteAuthored.Color
            v46.ImageTransparency = VignetteAuthored.Transparency
            v46.Visible = VignetteAuthored.Visible
        end

        p44.VignetteAuthored = nil
        p44.VignetteLevel = nil
        p44.VignetteLive = nil
    end,
    HoldDaylight = function(p45, p46) -- HoldDaylight | line: 444
        local Map = p45.Controllers.Map
        local v47 = Map and rawget(Map, "DayNight")

        if v47 then
            v47:SetForcedDay(p46, "MutationDealer")
        end

        local v48 = Map and rawget(Map, "LightingDirector")

        if v48 then
            if p46 then
                v48:Set("MutationDealer", v48.Priority.Cutscene, v48:BaseCopy(), 0.3)
            else
                v48:Clear("MutationDealer", 0.3)
            end
        end

        local v49 = Map and rawget(Map, "MutationEvent")

        if v49 then
            v49.SkySuppressed = p46
            v49:RefreshSky()
        end
    end,
    BuildGrade = function(p47) -- BuildGrade | line: 467
        -- upvalues: Lighting (copy)
        p47:DestroyGrade()

        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

        ColorCorrectionEffect.Name = "MutationRerollGrade"
        ColorCorrectionEffect.Brightness = 0
        ColorCorrectionEffect.Contrast = 0
        ColorCorrectionEffect.Saturation = 0
        ColorCorrectionEffect.TintColor = Color3.new(1, 1, 1)
        ColorCorrectionEffect.Parent = Lighting
        p47.GradeEffect = ColorCorrectionEffect
    end,
    DestroyGrade = function(p48) -- DestroyGrade | line: 479
        if p48.GradeEffect then
            p48.GradeEffect:Destroy()
            p48.GradeEffect = nil
        end
    end,
    Grade = function(p49, p50, p51) -- Grade | line: 486
        -- upvalues: TweenService (copy)
        local GradeEffect = p49.GradeEffect

        if GradeEffect then
            TweenService:Create(GradeEffect, TweenInfo.new(p51, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), p50):Play()
        end
    end,
    HideInterface = function(p52) -- HideInterface | line: 494
        -- upvalues: HideAll (copy), t2 (copy), LocalPlayer (copy)
        local t4 = {}
        local LayerCollector = p52:Panel().Frame:FindFirstAncestorWhichIsA("LayerCollector")

        if LayerCollector then
            table.insert(t4, LayerCollector)
        end

        local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

        for _, v50 in ipairs(t2) do
            local v51 = PlayerGui and PlayerGui:FindFirstChild(v50)

            if v51 then
                table.insert(t4, v51)
            end
        end

        HideAll.Push("MutationDealer", t4)
    end,
    ShowInterface = function(_) -- ShowInterface | line: 510
        -- upvalues: HideAll (copy)
        HideAll.Pop("MutationDealer")
    end,
    Enter = function(p54) -- Enter | line: 514
        if p54.Active then
            return
        end

        p54.Active = true
        p54.Busy = false

        local v52 = p54:ShowIsland()
        local Stage = rawget(p54, "Stage")
        local EquippedItemData = p54.Services.Backpack:GetEquippedItemData()

        if v52 and Stage and EquippedItemData then
            Stage:Enter(v52, EquippedItemData)
        end

        p54:HoldDaylight(true)
        p54:BuildGrade()
        p54:TakeCamera()
        p54:HideInterface()
        p54:ClearScreenEffect()
        p54.Controllers.Character:Freeze()
    end,
    Exit = function(p55) -- Exit | line: 536
        if p55.Active then
            p55.Active = false
            p55.Busy = false
            p55.SpinToken = nil
            p55.AutoToken = nil

            local v53 = p55:Panel()

            if v53 and v53:AutoSpinOn() then
                v53:SetAutoSpin(false)
            end

            local Stage = rawget(p55, "Stage")

            if Stage then
                Stage:Exit()
            end

            p55.CooldownToken = nil
            p55:HoldDaylight(false)
            p55.Controllers.Character:Unfreeze()
            p55:ShowInterface()
            p55:RestoreVignette()
            p55:DestroyGrade()
            p55:RestoreCamera()
            p55:StandBeforeDealer()
            p55:HideIsland()
            p55.UI.Screen:Effect(#p55.UI.Manager.Opened.Frames > 0)
        end
    end,
    StandBeforeDealer = function(p56) -- StandBeforeDealer | line: 567
        -- upvalues: LocalPlayer (copy)
        local Character = LocalPlayer.Character
        local v54 = Character

        if Character then
            v54 = Character:FindFirstChild("HumanoidRootPart")
            Character = Character:FindFirstChildOfClass("Humanoid")
        end

        if not (v54 and v54:IsA("BasePart") and Character and Character.Health > 0) then
            return
        end

        local v55 = p56.Prompt and p56.Prompt.Instance
        local v56 = v55 and v55.Parent

        if not (v56 and v56:IsA("Attachment")) then
            return
        end

        local DealerModel = p56.DealerModel

        if DealerModel and not DealerModel.Parent then
            DealerModel = nil
        end

        local v57 = if DealerModel then DealerModel:GetPivot().Position else v56.WorldPosition
        local v58 = v56.WorldPosition - v57
        local v59 = Vector3.new(v58.X, 0, v58.Z)

        if v59.Magnitude < 0.5 and DealerModel then
            local LookVector = DealerModel:GetPivot().LookVector

            v59 = Vector3.new(LookVector.X, 0, LookVector.Z)
        end

        if v59.Magnitude < 0.01 then
            v59 = Vector3.new(0, 0, 1)
        end

        local Unit = v59.Unit
        local v60 = v56.WorldPosition + Unit * 5
        local Y = v54.Position.Y

        if (Vector3.new(v54.Position.X, 0, v54.Position.Z) - Vector3.new(v60.X, 0, v60.Z)).Magnitude > 20 then
            Y = v56.WorldPosition.Y + 2.5
        end

        v54.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        v54.CFrame = CFrame.lookAt(Vector3.new(v60.X, Y, v60.Z), (Vector3.new(v57.X, Y, v57.Z)))
    end,
    Release = function(p57) -- Release | line: 607
        local v63 = p57:Panel()

        if v63 and v63:IsOpened() then
            v63:Close()
        end

        p57:Exit()
    end,
    PromptScroll = function(p58, p59) -- PromptScroll | line: 616
        local v64 = p58.Config.MutationRerollConfig.SmallestProduct(p59)

        if v64 then
            p58.Services.Monetization:Prompt({
                Name = v64
            })
        end
    end,
    SetBusy = function(p60, p61) -- SetBusy | line: 623
        p60.Busy = p61

        local v65 = p60:Panel()

        if v65 then
            if p61 then
                v65:SetState("Pending")
            else
                v65:Freeze(false)
                v65:SetState("Idle")
                v65:Render()
            end
        end
    end,
    RequestSkip = function(p62) -- RequestSkip | line: 638
        local Stage = rawget(p62, "Stage")

        if not (p62.Active and p62.Busy and Stage and Stage.Playing) then
            return
        end

        Stage:Skip()
        p62.LockedUntil = 0
        p62.Events.Client("MutationReroll"):Fire(true, "Skip")
    end,
    AutoContinue = function(p63, p64) -- AutoContinue | line: 648
        local v66 = p63:Panel()

        if p63.Active and v66 and v66:IsOpened() and v66:AutoSpinOn() then
            if p64 and v66:ShouldStopFor(p64.To) then
                v66:SetAutoSpin(false, "Found", p64.To)
            elseif p63:HoldingFish() then
                local v67 = v66:AutoUltra()
                local v68 = p63.PlayerData:Get()

                if p63.Config.MutationRerollConfig.CountFor(v68 and v68.Inventory, v67) < 1 then
                    v66:SetAutoSpin(false, "Empty")
                else
                    local t5 = {}

                    p63.AutoToken = t5
                    task.delay(0.6, function() -- line: 671
                        -- upvalues: p63 (copy), t5 (copy)
                        if p63.AutoToken == t5 and not p63.Busy and p63.Active then
                            local v69 = p63:Panel()

                            if v69 and v69:IsOpened() and v69:AutoSpinOn() then
                                p63:RequestSpin()
                            end
                        end
                    end)
                end
            else
                v66:SetAutoSpin(false)
            end
        end
    end,
    RequestSpin = function(p65) -- RequestSpin | line: 682
        if p65.Active and not p65.Busy then
            if p65:HoldingFish() then
                if not p65:PearlGuard() then
                    local v70 = p65:Panel()

                    if v70 then
                        local v71 = v70:UltraOn()
                        local v72 = p65.PlayerData:Get()

                        if p65.Config.MutationRerollConfig.CountFor(v72 and v72.Inventory, v71) < 1 then
                            p65:PromptScroll(v71)
                        else
                            p65.AutoToken = nil
                            p65.Busy = true
                            v70:Freeze(true)
                            v70:SetState("Pending")

                            local Stage = rawget(p65, "Stage")

                            if Stage then
                                Stage:React()
                            end

                            p65.Events.Client("MutationReroll"):Fire(true, "Spin", v71)

                            local t6 = {}

                            p65.SpinToken = t6
                            task.delay(6, function() -- line: 723
                                -- upvalues: p65 (copy), Stage (copy), t6 (copy)
                                if p65.SpinToken == t6 and p65.Busy and (not Stage or not Stage.Playing) then
                                    warn(string.format("mutation_reroll_no_reply: nothing came back within %ds", 6))
                                    p65.SpinToken = nil
                                    p65:SetBusy(false)
                                end
                            end)
                        end
                    end
                end
            else
                p65:Refuse("Equip a <font color=\"#FFC800\">fish</font> to reroll its mutation")
            end
        end
    end,
    PearlGuard = function(p66) -- PearlGuard | line: 736
        local U4_01 = p66.Config.PolishConfig.U4_01

        if U4_01.Enabled then
            local EquippedItemData, EquippedItemData2 = p66.Services.Backpack:GetEquippedItemData()
            local v73 = EquippedItemData and EquippedItemData.Data
            local v74 = if type(v73) ~= "table" then nil elseif v73.Mutation == U4_01.Mutation then U4_01.Text else U4_01.Guards[v73.Mutation]

            if v74 then
                if p66.PearlConfirm ~= EquippedItemData2 or not (os.clock() < (p66.PearlConfirmUntil or 0)) then
                    local v75 = os.clock() + U4_01.Window

                    p66.PearlConfirm = EquippedItemData2
                    p66.PearlConfirmUntil = v75
                    p66:Refuse(v74, "Warning")

                    return true
                end

                p66.PearlConfirm = nil
            end
        end

        return false
    end,
    NotifyResult = function(p67, p68) -- NotifyResult | line: 759
        local v76 = p67.Content.Item.Fish:FormatWeight(p68.Kg or 0)
        local v77 = string.format("Your <font color=\"#FFC800\">%s</font> is now <font color=\"#FFC800\">%s</font>", tostring(p68.Name), v76)
        local v78 = p67.Config.MutationConfig.Get(p68.To)
        local v79 = if v78 then "#" .. v78.SurfaceColor:ToHex() else "#C8C8C8"
        local v80 = string.format("<font color=\"%s\">%s</font>", v79, (tostring(v78 and v78.Prefix or p68.To)))
        local v81 = p68.Change or "None"

        if v81 == "Gained" then
            v77 ..= string.format(" and %s", v80)
        elseif v81 == "Replaced" then
            v77 ..= string.format(" and %s now", v80)
        elseif v81 == "Removed" then
            v77 ..= " and lost its mutation"
        end

        p67.Utils.Messaging.Notification({
            Style = "Success",
            Duration = 5,
            Text = v77 .. "!"
        })

        if p68.Rekin then
            p67:OnRekin(p68)
        end
    end,
    OnRekin = function(p69, p70) -- OnRekin | line: 789
        local v82 = p70 and p70.Rekin

        if not v82 then
            return
        end

        local Exclusive = p69.Content.Colors:RarityToHTML("Exclusive")
        local v83 = p69.Content.Item.Fish:FormatWeight(v82.Kg or 0)

        p69.Utils.Messaging.Notification({
            Style = "Reward",
            Duration = 6,
            Sound = "CatchSecret",
            Confetti = true,
            Text = string.format("The dealer gave you a <font color=\"%s\">REKIN</font> (%s)!", Exclusive, v83)
        })
    end,
    OnResult = function(p71, p72) -- OnResult | line: 809
        p71.SpinToken = nil

        if type(p72) ~= "table" then
            p71:SetBusy(false)

            return
        end

        local Stage = rawget(p71, "Stage")

        if not p71.Active or not Stage then
            p71:NotifyResult(p72)
            p71.Busy = false

            return
        end

        p71.Busy = true
        p71.LockedUntil = os.clock() + p71.Config.MutationRerollConfig.RevealAt() + 0.25

        local v84 = p71:Panel()

        if v84 then
            v84:SetState("Rolling")
        end

        Stage:Play(p72)

        if v84 and v84:AutoSkipOn() then
            task.defer(function() -- line: 832
                -- upvalues: p71 (copy), v84 (copy)
                if p71.Active and v84:AutoSkipOn() then
                    p71:RequestSkip()
                end
            end)
        end
    end,
    OnDenied = function(p73, p74) -- OnDenied | line: 840
        p73.SpinToken = nil
        p73:SetBusy(false)

        local v85 = p73:Panel()
        local v86 = p74 == "Spins" or p74 == "UltraSpins"

        if v85 and v85:AutoSpinOn() then
            v85:SetAutoSpin(false, if v86 then "Empty" else nil)
        end

        if p74 == "Fish" then
            p73:Refuse("Equip a <font color=\"#FFC800\">fish</font> to reroll its mutation")
        elseif v86 then
            p73:PromptScroll(p74 == "UltraSpins")
        elseif p74 == "Busy" then
            p73:Refuse("Your fish is still transforming")
        elseif p74 == "Unmutatable" then
            p73:Refuse("This fish can't be mutated")
        end
    end,
    OnReveal = function(p75, p76) -- OnReveal | line: 861
        local v87 = p75:Panel()

        if v87 then
            v87:RevealHeader(p76)
        end
    end,
    OnSequenceDone = function(p77, p78) -- OnSequenceDone | line: 868
        local v88 = (p77.LockedUntil or 0) - os.clock()

        if v88 <= 0.05 then
            p77:SetBusy(false)
            p77:AutoContinue(p78)
        else
            local v89 = p77:Panel()

            if v89 then
                v89:Freeze(false)
                v89:SetState("Pending")
                v89:Render()
            end

            local t7 = {}

            p77.CooldownToken = t7
            task.delay(v88, function() -- line: 884
                -- upvalues: p77 (copy), p78 (copy), t7 (copy)
                if p77.CooldownToken ~= t7 or not p77.Active then
                    return
                end

                p77.CooldownToken = nil
                p77:SetBusy(false)
                p77:AutoContinue(p78)
            end)
        end
    end,
    WatchCharacter = function(p79, p80) -- WatchCharacter | line: 893
        -- upvalues: LocalPlayer (copy)
        if p79.DiedConnection then
            p79.DiedConnection:Disconnect()
            p79.DiedConnection = nil
        end

        local v90 = p79.Utils.Common.WaitFor.Child(p80, "Humanoid", 10)

        if v90 and v90:IsA("Humanoid") and p80 == LocalPlayer.Character then
            p79.DiedConnection = v90.Died:Connect(function() -- line: 903
                -- upvalues: p79 (copy)
                p79:Release()
            end)
        end
    end,
    WatchPanel = function(p81) -- WatchPanel | line: 908
        local v91 = os.clock() + 10

        while os.clock() < v91 and not p81.UI.OnFrameOpened do
            task.wait(0.1)
        end

        if p81.UI.OnFrameOpened then
            p81.UI.OnFrameOpened.Event:Connect(function() -- line: 919
                -- upvalues: p81 (copy)
                task.defer(function() -- line: 920
                    -- upvalues: p81 (copy)
                    if p81:Panel():IsOpened() then
                        p81:Enter()
                    else
                        p81:Exit()
                    end
                end)
            end)
        else
            warn("mutation_dealer_no_ui_event: UI.OnFrameOpened never arrived, the sequence cannot restore")
        end
    end,
    Init = function(p82) -- Init | line: 930
        -- upvalues: LocalPlayer (copy)
        p82:LoadChildren(script)

        local Stage = rawget(p82, "Stage")

        if Stage then
            Stage.Dealer = p82
        end

        p82.Controllers.Map:OnWorldReady(function(p83) -- line: 937
            -- upvalues: p82 (copy)
            p82:Bind(p83)
        end)
        task.spawn(function() -- line: 941
            -- upvalues: p82 (copy)
            p82:WatchPanel()
        end)
        task.spawn(function() -- line: 945
            -- upvalues: p82 (copy)
            p82:WarmIsland()
        end)

        local Character = LocalPlayer.Character

        if Character then
            task.spawn(function() -- line: 951
                -- upvalues: p82 (copy), Character (copy)
                p82:WatchCharacter(Character)
            end)
        end

        LocalPlayer.CharacterAdded:Connect(function(p84) -- line: 956
            -- upvalues: p82 (copy)
            p82:Release()
            p82:WatchCharacter(p84)
        end)
    end
}
