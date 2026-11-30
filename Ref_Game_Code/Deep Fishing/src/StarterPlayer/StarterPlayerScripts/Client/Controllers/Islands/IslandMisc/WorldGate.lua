-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

return {
    Gate = function(p1) -- Gate | line: 16
        return p1.Config.WorldGateConfig.Get(p1.WorldKey)
    end,
    State = function(p2) -- State | line: 20
        return p2.Config.WorldGateConfig.State(p2.PlayerData:Get(), p2:Gate())
    end,
    Notify = function(p3, p4, p5, p6, p7) -- Notify | line: 24
        p3.Utils.Messaging.Notification({
            Duration = 3,
            Text = p4,
            Style = p7,
            TextColor3 = p5
        })

        if p6 then
            local function v1() -- line: 27
                -- upvalues: p3 (copy), p6 (copy)
                p3.Modules.Sound.Play(p6)
            end

            pcall(v1)
        end
    end,
    Map = function(p8) -- Map | line: 33
        return p8.WorldModel and p8.WorldModel:FindFirstChild("Map")
    end,
    Room = function(p9) -- Room | line: 37
        local v2 = p9:Map()

        return v2 and v2:FindFirstChild(p9:Gate().Root)
    end,
    StepModel = function(p10, p11) -- StepModel | line: 42
        local v3 = p10:Room()
        local v4 = v3 and v3:FindFirstChild(p10:Gate().StepFolder)

        return v4 and v4:FindFirstChild(p11)
    end,
    GateModel = function(p12) -- GateModel | line: 48
        local v5 = p12:Map()

        return v5 and v5:FindFirstChild(p12:Gate().Gate)
    end,
    StopTint = function(p13, p14) -- StopTint | line: 53
        local v6 = p13.TintTweens and p13.TintTweens[p14]

        if v6 then
            v6:Cancel()
            p13.TintTweens[p14] = nil
        end
    end,
    Paint = function(p15, p16, p17, p18) -- Paint | line: 61
        p15:StopTint(p16)
        p15.Authored = p15.Authored or {}

        local v7 = p15.Authored[p16]

        if not v7 then
            v7 = {
                Color = p16.Color,
                Material = p16.Material
            }
            p15.Authored[p16] = v7
        end

        if p17 ~= nil then
            p16.Color = p17

            if p18 then
                p16.Material = Enum.Material.Neon
            else
                p16.Material = v7.Material
            end
        else
            p16.Color = v7.Color
            p16.Material = v7.Material
        end
    end,
    Glow = function(p19, p20, p21) -- Glow | line: 78
        if not p20 then
            return
        end

        for _, descendant in ipairs(p20:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Name == "Glow" then
                p19:Paint(descendant, p21, p21 ~= nil)
            end
        end
    end,
    Tint = function(p22, p23, p24, p25, p26) -- Tint | line: 89
        -- upvalues: TweenService (copy)
        if not p23 then
            return
        end

        p22.Authored = p22.Authored or {}

        for _, descendant in ipairs(p23:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Name == "Glow" then
                local v8 = p22.Authored[descendant]

                if not v8 then
                    v8 = {
                        Color = descendant.Color,
                        Material = descendant.Material
                    }
                    p22.Authored[descendant] = v8
                end

                p22:StopTint(descendant)
                descendant.Material = v8.Material

                local v9 = v8.Color:Lerp(p24, (math.clamp(p25, 0, 1)))

                if p26 then
                    p22.TintTweens = p22.TintTweens or {}

                    local tween = TweenService:Create(descendant, TweenInfo.new(p26), {
                        Color = v9
                    })

                    p22.TintTweens[descendant] = tween
                    tween:Play()
                else
                    descendant.Color = v9
                end
            end
        end
    end,
    RefreshPhase = function(p27) -- RefreshPhase | line: 116
        if p27.ShowPhase then
            local v10 = p27.PlayerData:Get()
            local v11 = p27.Config.DayNightConfig.At(workspace:GetServerTimeNow(), p27.Config.WorldsConfig.ForPlayerData(v10)) == "Day"

            if p27.ShownDay ~= v11 then
                p27.ShownDay = v11
                p27:ShowPhase(v11)
            end
        end
    end,
    Light = function(_, p29, p30, p31) -- Light | line: 128
        -- upvalues: TweenService (copy)
        if not p29 then
            return
        end

        for _, descendant in ipairs(p29:GetDescendants()) do
            if descendant:IsA("PointLight") and descendant.Parent and descendant.Parent.Name == "LightPart" then
                descendant.Enabled = p30

                if p30 and p31 then
                    descendant.Brightness = 0
                    TweenService:Create(descendant, TweenInfo.new(0.6), {
                        Brightness = p31
                    }):Play()
                end
            end
        end
    end,
    Burst = function(_, p33, p34, p35) -- Burst | line: 143
        local Part = Instance.new("Part")

        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Transparency = 1
        Part.Size = Vector3.new(1, 1, 1)
        Part.Position = p33
        Part.Parent = workspace

        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Rate = 0
        ParticleEmitter.Color = ColorSequence.new(p34)
        ParticleEmitter.LightEmission = 0.6
        ParticleEmitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.5),
            NumberSequenceKeypoint.new(1, 0)
        })
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1),
            NumberSequenceKeypoint.new(1, 1)
        })
        ParticleEmitter.Lifetime = NumberRange.new(0.7, 1.3)
        ParticleEmitter.Speed = NumberRange.new(6, 12)
        ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
        ParticleEmitter.Drag = 3
        ParticleEmitter.Acceleration = Vector3.new(0, 4, 0)
        ParticleEmitter.Parent = Part
        ParticleEmitter:Emit(p35 or 36)
        task.delay(2.5, function() -- line: 166
            -- upvalues: Part (copy)
            Part:Destroy()
        end)
    end,
    Leaves = function(p36) -- Leaves | line: 171
        local v12 = p36:GateModel()
        local v13, v14

        if v12 then
            v13 = v12:FindFirstChild("LeafL")
            v14 = v12:FindFirstChild("LeafR")
        else
            v14 = v12
            v13 = v12
        end

        if not (v13 and v14) then
            return nil
        end

        p36.Shut = p36.Shut or {}
        p36.Shut[v13] = p36.Shut[v13] or v13:GetPivot()
        p36.Shut[v14] = p36.Shut[v14] or v14:GetPivot()

        local Unit = (p36.Shut[v14].Position - p36.Shut[v13].Position).Unit

        return {
            {
                Side = -1,
                Model = v13
            },
            {
                Side = 1,
                Model = v14
            }
        }, Unit, v12
    end,
    SetGate = function(p37, p38) -- SetGate | line: 185
        local v15, v16 = p37:Leaves()

        if v15 then
            local v17 = p38 >= 1

            for _, v18 in ipairs(v15) do
                v18.Model:PivotTo(p37.Shut[v18.Model] + v16 * (v18.Side * 8.2 * p38))

                for _, descendant in ipairs(v18.Model:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.LocalTransparencyModifier = v17 and 1 or 0

                        if descendant.Name ~= "Glow" then
                            descendant.CanCollide = not v17
                        end
                    end
                end
            end
        end
    end,
    Rumble = function(_) -- Rumble | line: 204
        -- upvalues: Players (copy), RunService (copy)
        local Character = Players.LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if not Humanoid then
            return
        end

        local v19 = os.clock() + 1.6
        local connection

        connection = RunService.Heartbeat:Connect(function() -- line: 212
            -- upvalues: Humanoid (copy), v19 (copy), connection (ref)
            if os.clock() >= v19 or not Humanoid.Parent then
                connection:Disconnect()
                Humanoid.CameraOffset = Vector3.new(0, 0, 0)
            else
                local v20 = (v19 - os.clock()) / 1.6

                Humanoid.CameraOffset = Vector3.new(math.random() - 0.5, math.random() - 0.5, 0) * 0.12 * 2 * v20
            end
        end)
    end,
    PlayOpening = function(p40) -- PlayOpening | line: 223
        -- upvalues: RunService (copy)
        local v23, _, v24 = p40:Leaves()

        if not v23 then
            return
        end

        p40.Opening = true
        task.wait(0.6)
        p40:Rumble()

        local BoundingBox, BoundingBox2 = v24:GetBoundingBox()

        p40:Burst(BoundingBox.Position - Vector3.new(0, BoundingBox2.Y / 2 - 2, 0), p40.Palette and p40.Palette.Burst or Color3.fromRGB(190, 150, 255), 60)

        local elapsed = os.clock()

        while true do
            local v27 = math.clamp((os.clock() - elapsed) / 1.8, 0, 1)

            if v27 >= 1 then
                break
            end

            local v28 = v27 < 0.5
            local v29 = if v28 then v27 * 2 * v27 else nil

            p40:SetGate((math.min(if not v28 or not v29 then 1 - (v27 * -2 + 2) ^ 2 / 2 else v29, 0.999)))
            RunService.Heartbeat:Wait()
        end

        p40:SetGate(1)
        p40.Opening = false
    end,
    MakePrompt = function(p41, p42, p43, p44, p45, p46) -- MakePrompt | line: 246
        if not p43 then
            return
        end

        local v31 = p43:FindFirstChild("PromptAnchor", true)
        local Prompt = v31 and v31:FindFirstChild("Prompt")

        if not Prompt then
            return
        end

        local v32 = p41.Prompts[p42]

        if v32 then
            if v32.Instance and v32.Instance.Parent == Prompt then
                return
            end

            v32.Clear()
        end

        p41.Prompts[p42] = p41.Modules.Interaction.Proximity.Create(p46, {
            Name = "GatePrompt",
            HoldDuration = 0.3,
            MaxActivationDistance = 10,
            RequiresLineOfSight = false,
            Parent = Prompt,
            HighlightParent = p43,
            ActionText = p44,
            ObjectText = p45
        })
    end,
    EnablePrompt = function(p47, p48, p49) -- EnablePrompt | line: 274
        local v33 = p47.Prompts[p48]

        if v33 and v33.Instance then
            p47.Modules.Interaction.Proximity.SetEnabled(v33.Instance, p49)
        end
    end,
    Ask = function(p50, p51, p52, p53) -- Ask | line: 281
        p50:EnablePrompt(p51, false)
        p50.Events.Client("WorldGate"):Fire(true, p52, p50.WorldKey, p53)
        task.delay(1.2, function() -- line: 284
            -- upvalues: p50 (copy)
            if p50.Started then
                p50:RefreshPrompts()
            end
        end)
    end,
    Press = function(p54, p55) -- Press | line: 291
        local v34 = p54:Gate()
        local WorldGateConfig = p54.Config.WorldGateConfig
        local v35 = WorldGateConfig.Goal(v34, p55)

        if v35 and v35.Kind == "Pour" and not WorldGateConfig.GoalMet(p54.PlayerData:Get(), v34, p55) then
            local PendingPour = p54.PendingPour

            if not (PendingPour and os.clock() <= PendingPour.Until) then
                p54:Ask(p55, "PourQuote")
            else
                p54.PendingPour = nil
                p54:Ask(p55, "Pour")
            end
        else
            p54:Ask(p55, "Step", p55)
        end
    end,
    WarnPour = function(p56, p57) -- WarnPour | line: 308
        local v36 = p56:Gate()
        local WorldGateConfig = p56.Config.WorldGateConfig
        local t2 = {}

        p56.PendingPour = {
            Until = os.clock() + 6,
            Token = t2
        }
        p56.Utils.Messaging.Notification({
            Style = "Warning",
            Duration = 6,
            Text = string.format(v36.Text.PourAsk, WorldGateConfig.Commas(p57))
        })
        p56:RefreshTexts()
        task.delay(6, function() -- line: 319
            -- upvalues: p56 (copy), t2 (copy)
            local PendingPour = p56.PendingPour

            if PendingPour and PendingPour.Token == t2 then
                p56.PendingPour = nil
                p56:RefreshTexts()
            end
        end)
    end,
    BindPrompts = function(p58) -- BindPrompts | line: 328
        local v37 = p58:Gate()

        p58.Prompts = p58.Prompts or {}

        for _, v38 in ipairs(v37.Steps) do
            p58:MakePrompt(v38, p58:StepModel(v38), v37.Action, v37.Labels[v38] or v38, function() -- line: 332
                -- upvalues: p58 (copy), v38 (copy)
                p58:Press(v38)
            end)
        end

        if v37.Finish then
            local v41 = p58:Room()

            p58:MakePrompt("Finish", v41 and v41:FindFirstChild(v37.Finish), v37.FinishAction, v37.FinishLabel, function() -- line: 338
                -- upvalues: p58 (copy), v37 (copy)
                local v43 = p58:State()

                if p58.Config.WorldGateConfig.AllDone(v37, v43.Steps) then
                    p58:Ask("Finish", "Finish")
                else
                    p58:Notify(v37.Text.NotReady, nil, "Error", "Error")
                end
            end)
        end

        p58:MakePrompt("Gate", p58:GateModel(), "Open", v37.GateLabel, function() -- line: 347
            -- upvalues: p58 (copy), v37 (copy)
            local v45 = p58:State()

            if not v45.Unlocked then
                local v46 = p58.Config.WorldGateConfig.DoneCount(v37, v45.Steps)

                p58:Notify(string.format("%s (%d/%d)", v37.Text.GateLocked, v46, #v37.Steps), nil, "Error", "Error")
            end
        end)
    end,
    RefreshPrompts = function(p59) -- RefreshPrompts | line: 357
        local v47 = p59:Gate()
        local v48 = p59:State()
        local WorldGateConfig = p59.Config.WorldGateConfig

        for _, v49 in ipairs(v47.Steps) do
            local v50 = not v48.Unlocked and (v47.Kind == "Dial" or not WorldGateConfig.StepDone(v47, v48.Steps, v49))

            p59:EnablePrompt(v49, v50)
        end

        if v47.Finish then
            p59:EnablePrompt("Finish", not v48.Unlocked)
        end

        p59:EnablePrompt("Gate", not v48.Unlocked)
        p59:RefreshTexts()
    end,
    PromptObject = function(p60, p61) -- PromptObject | line: 372
        local v51 = p60:Gate()
        local WorldGateConfig = p60.Config.WorldGateConfig
        local v52 = p60.PlayerData:Get()

        if WorldGateConfig.GoalMet(v52, v51, p61) then
            return v51.Text.PromptReady
        end

        return WorldGateConfig.ProgressText(v52, v51, p61)
    end,
    PromptAction = function(p62, p63) -- PromptAction | line: 382
        local v53 = p62:Gate()
        local WorldGateConfig = p62.Config.WorldGateConfig
        local v54 = WorldGateConfig.Goal(v53, p63)

        if not v54 or not v54.Action or WorldGateConfig.GoalMet(p62.PlayerData:Get(), v53, p63) then
            return v53.Action
        end

        local PendingPour = p62.PendingPour

        if not (PendingPour and os.clock() <= PendingPour.Until) then
            return v54.Action
        end

        return "Confirm"
    end,
    RefreshTexts = function(p64) -- RefreshTexts | line: 393
        local v55 = p64:Gate()

        if v55.Goals and p64.Prompts then
            for _, v56 in ipairs(v55.Steps) do
                local v57 = p64.Prompts[v56]

                if v57 and v57.Instance and v55.Goals[v56] then
                    v57.Instance.ObjectText = p64:PromptObject(v56)
                    v57.Instance.ActionText = p64:PromptAction(v56)
                end
            end
        end
    end,
    Tick = function(p65) -- Tick | line: 407
        if p65.Ticking or not p65:Gate().Goals then
            return
        end

        p65.Ticking = true
        task.spawn(function() -- line: 412
            -- upvalues: p65 (copy)
            while p65.Started and not p65:State().Unlocked do
                p65:RefreshTexts()
                p65:RefreshPhase()
                task.wait(1)
            end

            p65.Ticking = false
        end)
    end,
    GoalSummary = function(p66) -- GoalSummary | line: 422
        local v58 = p66:Gate()
        local WorldGateConfig = p66.Config.WorldGateConfig
        local v59 = p66.PlayerData:Get()
        local v60 = WorldGateConfig.State(v59, v58)

        if v60.Unlocked then
            return v58.Text.KeeperDone
        end

        local t3 = {}

        for _, v61 in ipairs(v58.Steps) do
            if v58.Goals[v61] then
                table.insert(t3, if v60.Steps[v61] == true then string.format(v58.Text.SummaryOpen, v61) elseif WorldGateConfig.GoalMet(v59, v58, v61) then string.format(v58.Text.SummaryReady, v61) else WorldGateConfig.SummaryText(v59, v58, v61))
            end
        end

        return table.concat(t3, " · ")
    end,
    BindKeeper = function(p67) -- BindKeeper | line: 442
        local v63 = p67:Gate()
        local Interactable = p67.WorldModel:FindFirstChild("Interactable")
        local v64 = v63.Keeper and Interactable and Interactable:FindFirstChild(v63.Keeper)

        if not v64 or p67.KeeperNPC == v64 then
            return
        elseif p67.KeeperDialog then
            p67.KeeperDialog:Clean()

            if p67.KeeperDialog.Proximity and p67.KeeperDialog.Proximity.Instance then
                p67.KeeperDialog.Proximity.Instance:Destroy()
            end
        end

        p67.KeeperNPC = v64

        local KeeperKey = p67.KeeperKey
        local v67 = p67.Modules.Interaction.Dialog.New(v64):AddHeader({
            Text = if KeeperKey then KeeperKey:Greeting() else v63.Text.KeeperHello
        }):AddProximity({
            Name = "TalkProximity",
            ActionText = "Talk",
            MaxActivationDistance = 12,
            RequiresLineOfSight = false,
            Parent = v64
        })

        if v63.Goals then
            v67 = v67:AddSelection({
                Text = "How do I wake the sluices?",
                Button = Enum.KeyCode.DPadUp,
                Callback = function(p68) -- Callback | line: 470
                    -- upvalues: p67 (copy)
                    p68:Talk(p67:GoalSummary())
                end
            })
        end

        if KeeperKey then
            v67 = v67:AddSelection({
                Text = KeeperKey:OptionText(),
                Button = Enum.KeyCode.DPadRight,
                Callback = function(p69) -- Callback | line: 479
                    -- upvalues: KeeperKey (copy)
                    KeeperKey:UseKey(p69)
                end
            })
        end

        p67.KeeperDialog = v67:AddSelection({
            Text = "What lies inside?",
            Button = Enum.KeyCode.DPadDown,
            Callback = function(p70) -- Callback | line: 488
                -- upvalues: v63 (copy), KeeperKey (copy)
                p70:Talk(if KeeperKey then KeeperKey:Inside() else v63.Text.KeeperInside)
            end
        }):AddSelection({
            Text = "Exit",
            Button = Enum.KeyCode.ButtonB,
            Callback = function(p71) -- Callback | line: 495
                p71:Talk("Safe travels.")
            end
        })

        if KeeperKey then
            KeeperKey:Attach(p67.KeeperDialog)
        end
    end,
    Apply = function(p72, p73) -- Apply | line: 504
        local v68 = p72:Gate()
        local v69 = p72:State()
        local v70

        if p72.ShownFor == p72.WorldModel then
            v70 = p73
        else
            p72.ShownFor = p72.WorldModel
            p72.Shown = {}
            p72.ShownUnlocked = nil
            p72.ShownFinish = nil
            p72.ShownProgress = {}
            v70 = false
            p72.ShownDay = nil
        end

        for _, v71 in ipairs(v68.Steps) do
            local v72 = v69.Steps[v71]
            local v73 = v72 ~= nil and v72

            if p72.Shown[v71] ~= v73 then
                local v74 = v70 and p72.Shown[v71] ~= nil

                p72.Shown[v71] = v73

                if p72.ShowStep then
                    p72:ShowStep(v71, v72, v74)
                end
            end
        end

        if v68.Goals and p72.ShowProgress then
            for _, v75 in ipairs(v68.Steps) do
                local v76 = v68.Goals[v75]

                if v76 then
                    local v79 = math.min(tonumber(v69.Progress[v75]) or 0, v76.Target)
                    local v80 = v69.Steps[v75] == true
                    local v81 = string.format("%d/%s", math.floor(v79), (tostring(v80)))
                    local v82 = p72.ShownProgress[v75]

                    if v82 ~= v81 then
                        p72.ShownProgress[v75] = v81
                        p72:ShowProgress(v75, v79 / v76.Target, v80, v70 and v82 ~= nil)
                    end
                end
            end
        end

        local v84 = tostring(p72.Config.WorldGateConfig.AllDone(v68, v69.Steps)) .. "/" .. tostring(v69.Unlocked)

        if p72.ShownFinish ~= v84 then
            local v85 = v70 and p72.ShownFinish ~= nil

            p72.ShownFinish = v84

            if p72.ShowFinish then
                p72:ShowFinish(v69, v85)
            end
        end

        if p72.ShownUnlocked ~= v69.Unlocked then
            local v86 = v70 and p72.ShownUnlocked == false and v69.Unlocked

            p72.ShownUnlocked = v69.Unlocked

            if v86 then
                task.spawn(p72.PlayOpening, p72)
            elseif not p72.Opening then
                p72:SetGate(v69.Unlocked and 1 or 0)
            end
        end

        p72:RefreshPrompts()
    end,
    HookOnce = function(p74) -- HookOnce | line: 562
        if p74.Hooked then
            return
        end

        p74.Hooked = true

        local v87 = p74:Gate()

        p74.Events.Client("WorldGate"):Connect(function(p75, p76, p77, p78) -- line: 568
            -- upvalues: p74 (copy), v87 (copy)
            if p76 ~= p74.WorldKey or not p74.Started then
                return
            end

            if p75 == "Refused" then
                p74:Notify(tostring(p77), nil, "Error", "Error")
            elseif p75 == "Unlocked" then
                if not p74.UnlockScene then
                    p74:Notify(v87.Text.Unlocked, p74.Palette and p74.Palette.Text or nil, "Buy", "Success")
                end
            elseif p75 == "Quote" then
                p74:WarnPour(p77)
            elseif p75 == "Poured" then
                local WorldGateConfig = p74.Config.WorldGateConfig

                p74:Notify(string.format(v87.Text.Poured, WorldGateConfig.Commas(p77)), p74.Palette and p74.Palette.Text or nil, nil, "Success")
            else
                local v91, v92, v93

                if p75 == "Step" and p74.StepText then
                    v91 = p74:StepText(p77, p78)

                    if v91 then
                        v92 = p74
                        v93 = p74.Palette and p74.Palette.Text or nil
                        v92:Notify(v91, v93, nil, "Success")
                    end
                end
            end
        end)
        p74.PlayerData:OnUpdate(v87.Data, function() -- line: 590
            -- upvalues: p74 (copy)
            if p74.Started then
                p74:Apply(true)
            end
        end)
    end,
    StepText = function(p79, p80, _) -- StepText | line: 597
        local v94 = p79:Gate()
        local v95 = p79:State()
        local WorldGateConfig = p79.Config.WorldGateConfig

        if v95.Unlocked then
            return nil
        end

        if not (v94.Finish and WorldGateConfig.AllDone(v94, v95.Steps)) then
            return string.format(v94.Text.Step, v94.Labels[p80] or p80, WorldGateConfig.DoneCount(v94, v95.Steps), #v94.Steps)
        end

        return v94.Text.Ready
    end,
    Start = function(p82, p83) -- Start | line: 610
        p82.Started = true
        p82.WorldModel = p83
        p82:HookOnce()
        p82:BindPrompts()
        p82:BindKeeper()
        p82:Apply(false)
        p82:Tick()
    end,
    Stop = function(p84) -- Stop | line: 620
        p84.Started = false
    end
}
