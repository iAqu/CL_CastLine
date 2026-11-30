-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local v1 = Color3.fromRGB(90, 235, 100)
local v2 = Color3.fromRGB(255, 255, 255)

return {
    Played = function(p1) -- Played | line: 20
        if p1.PlayedAt then
            return (p1.PlayedBase or 0) + (os.clock() - p1.PlayedAt)
        end

        return p1.PlayedBase or 0
    end,
    Anchor = function(p2) -- Anchor | line: 27
        local v3 = p2.PlayerData:Get()
        local v4 = v3 and v3.Stats
        local SecondsPlayed = v4 and v4.SecondsPlayed or 0

        if not p2.PlayedAt or SecondsPlayed ~= p2.PlayedBase then
            p2.PlayedBase = SecondsPlayed
            p2.PlayedAt = os.clock()
        end
    end,
    Stage = function(p3) -- Stage | line: 38
        local v5 = p3.PlayerData:Get()

        return v5 and v5.PlaytimeGiftStage or 0
    end,
    Remaining = function(p4) -- Remaining | line: 43
        local v6 = p4.PlayerData:Get()

        return (math.max((v6 and v6.PlaytimeGiftReadyAt or 0) - p4:Played(), 0))
    end,
    ShakeCamera = function(_) -- ShakeCamera | line: 49
        -- upvalues: Players (copy), RunService (copy)
        local Character = Players.LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            task.spawn(function() -- line: 55
                -- upvalues: Humanoid (copy), RunService (copy)
                local n1 = 0

                while n1 < 0.45 and Humanoid.Parent do
                    n1 += RunService.Heartbeat:Wait()

                    local v9 = math.max(1 - n1 / 0.45, 0)

                    Humanoid.CameraOffset = Vector3.new((math.random() - 0.5) * 2, (math.random() - 0.5) * 2, 0) * (v9 * 0.7)
                end

                if Humanoid.Parent then
                    Humanoid.CameraOffset = Vector3.new(0, 0, 0)
                end
            end)
        end
    end,
    ApplyScale = function(p6, p7, p8) -- ApplyScale | line: 72
        p7:ScaleTo((math.max(p8, 0.05)))

        if p6.BottomY then
            local BoundingBox, BoundingBox2 = p7:GetBoundingBox()
            local v12 = BoundingBox.Position.Y - BoundingBox2.Y / 2

            p7:PivotTo(p7:GetPivot() + Vector3.new(0, p6.BottomY - v12, 0))
        end
    end,
    ScaleOver = function(p9, p10, p11, p12, p13, p14, p15) -- ScaleOver | line: 82
        -- upvalues: RunService (copy), TweenService (copy)
        task.spawn(function() -- line: 83
            -- upvalues: p9 (copy), p10 (copy), p11 (copy), p12 (copy), p13 (copy), p14 (copy), p15 (copy), RunService (copy), TweenService (copy)
            local Scale = p10:GetScale()
            local n2 = 0

            while true do
                if n2 < p12 then
                    n2 += RunService.Heartbeat:Wait()

                    if p9.Gift == p10 then
                        local Value = TweenService:GetValue(math.min(n2 / p12, 1), p13, p14)

                        p9:ApplyScale(p10, Scale + (p11 - Scale) * Value)
                        continue
                    end

                    return
                end

                break
            end

            if p15 then
                p15()
            end
        end)
    end,
    OnPrompt = function(p16) -- OnPrompt | line: 100
        local v15 = p16.Config.PlaytimeGiftConfig.Stages[p16:Stage()]

        if v15 then
            if p16:Remaining() <= 0 then
                p16.Events.Client("PlaytimeGift"):Fire(true, "Claim")
            else
                p16.Services.Monetization:Prompt({
                    Name = v15.Product
                })
            end
        end
    end,
    Release = function(p17) -- Release | line: 112
        if p17.PromptConnection then
            p17.PromptConnection:Disconnect()
            p17.PromptConnection = nil
        end

        local Gift = p17.Gift

        if Gift and p17.AuthoredPivot then
            Gift:ScaleTo(p17.BaseScale)
            Gift:PivotTo(p17.AuthoredPivot)

            if p17.Prompt then
                p17.Modules.Interaction.Proximity.SetEnabled(p17.Prompt, true)
            end

            if p17.Billboard then
                p17.Billboard.Enabled = true
            end
        end

        p17.Gift = nil
        p17.Timer = nil
        p17.Prompt = nil
        p17.Billboard = nil
        p17.AuthoredPivot = nil
        p17.State = nil
        p17.DropAt = nil
        p17.SeenStage = nil
    end,
    Adopt = function(p18, p19) -- Adopt | line: 138
        p18:Release()

        local Interactable = p19:FindFirstChild("Interactable")
        local Gift = Interactable and Interactable:FindFirstChild("Gift")

        if not Gift then
            return
        end

        local v16 = Gift:FindFirstChildWhichIsA("BillboardGui", true)
        local Timer = v16 and v16:FindFirstChild("Timer")
        local v17 = Gift:FindFirstChildWhichIsA("ProximityPrompt", true)

        if not Timer or not v17 then
            warn("playtime_gift_model_malformed")

            return
        end

        v17.Style = Enum.ProximityPromptStyle.Custom
        p18.Modules.Interaction.Proximity.Register(v17)
        p18.Gift = Gift
        p18.Billboard = v16
        p18.Timer = Timer
        p18.Prompt = v17
        p18.AuthoredPivot = Gift:GetPivot()
        p18.BaseScale = Gift:GetScale()

        local BoundingBox, BoundingBox2 = Gift:GetBoundingBox()

        p18.BottomY = BoundingBox.Position.Y - BoundingBox2.Y / 2
        p18.VisualStage = -1
        p18.PromptConnection = v17.Triggered:Connect(function() -- line: 168
            -- upvalues: p18 (copy)
            p18:OnPrompt()
        end)
        p18:Hide()
    end,
    Hide = function(p20) -- Hide | line: 175
        if p20.Gift then
            p20.State = "hidden"
            p20.Modules.Interaction.Proximity.SetEnabled(p20.Prompt, false)
            p20.Billboard.Enabled = false
            p20.Gift:ScaleTo(p20.BaseScale)
            p20.Gift:PivotTo(p20.AuthoredPivot - Vector3.new(0, 500, 0))
        end
    end,
    Show = function(p21, p22, p23) -- Show | line: 186
        -- upvalues: RunService (copy), TweenService (copy)
        if p21.Gift then
            p21.State = "shown"
            p21.VisualStage = p22

            local PlaytimeGiftConfig = p21.Config.PlaytimeGiftConfig
            local v18 = PlaytimeGiftConfig.Stages[p22]
            local Gift = p21.Gift

            Gift:PivotTo(p21.AuthoredPivot)
            p21:ApplyScale(Gift, p21.BaseScale * (v18 and v18.Scale or 1))
            p21.Modules.Interaction.Proximity.SetEnabled(p21.Prompt, true)
            p21.Billboard.Enabled = true

            if not p23 then
                return
            end

            local Pivot = Gift:GetPivot()
            local v19 = Pivot + Vector3.new(0, PlaytimeGiftConfig.SkyOffset, 0)

            Gift:PivotTo(v19)
            task.spawn(function() -- line: 209
                -- upvalues: p21 (copy), Gift (copy), Pivot (copy), v19 (copy), RunService (copy), TweenService (copy)
                local n3 = 0

                while true do
                    if n3 < 0.7 then
                        n3 += RunService.Heartbeat:Wait()

                        if p21.Gift == Gift and p21.State == "shown" then
                            Gift:PivotTo(v19:Lerp(Pivot, (TweenService:GetValue(math.min(n3 / 0.7, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.In))))
                            continue
                        end

                        break
                    end

                    Gift:PivotTo(Pivot)
                    p21:ShakeCamera()

                    return
                end
            end)
        end
    end,
    Grow = function(p24, p25) -- Grow | line: 224
        local Gift = p24.Gift
        local v21 = p24.Config.PlaytimeGiftConfig.Stages[p25]

        if Gift and p24.State == "shown" and v21 then
            p24.VisualStage = p25
            task.delay(2, function() -- line: 231
                -- upvalues: p24 (copy), Gift (copy), v21 (copy)
                if p24.Gift == Gift and p24.State == "shown" then
                    p24.Modules.Sound.Play({
                        Name = "Growth",
                        Parent = Gift:FindFirstChildWhichIsA("BasePart")
                    })
                    p24:ScaleOver(Gift, (p24.BaseScale or 1) * v21.Scale, 2, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                end
            end)
        end
    end,
    Vanish = function(p26) -- Vanish | line: 240
        local Gift = p26.Gift

        if Gift and p26.State == "shown" then
            p26.State = "vanishing"
            p26.Modules.Interaction.Proximity.SetEnabled(p26.Prompt, false)
            task.delay(2, function() -- line: 247
                -- upvalues: p26 (copy), Gift (copy)
                if p26.Gift == Gift and p26.State == "vanishing" then
                    p26:ScaleOver(Gift, 0.05, 0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, function() -- line: 251
                        -- upvalues: p26 (copy), Gift (copy)
                        if p26.Gift == Gift and p26.State == "vanishing" then
                            p26:Hide()
                        end
                    end)
                end
            end)
        end
    end,
    HeldByTutorialGift = function(p27) -- HeldByTutorialGift | line: 259
        local TutorialGift = p27.Controllers.Hud.TutorialGift
        local v22 = TutorialGift and TutorialGift:HoldState()

        if v22 == "Revealing" then
            return true
        end

        if v22 == "Waiting" then
            return os.clock() < p27.DropAt + 20
        end

        return false
    end,
    Watching = function(p28) -- Watching | line: 265
        local Moments = rawget(p28.Controllers, "Moments")

        if not (Moments and Moments:IsCalm() and p28.AuthoredPivot) then
            return true
        end

        local MomentsConfig = p28.Config.MomentsConfig

        if os.clock() - p28.DropAt >= MomentsConfig.GIFT_LOOK_MAX then
            return true
        end

        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return true
        end

        local v23 = p28.AuthoredPivot.Position - CurrentCamera.CFrame.Position

        if v23.Magnitude < 1 then
            return true
        end

        return CurrentCamera.CFrame.LookVector:Dot(v23.Unit) >= MomentsConfig.GIFT_LOOK_DOT
    end,
    Update = function(p29) -- Update | line: 285
        -- upvalues: v1 (copy), v2 (copy)
        if p29.Gift then
            local v24 = p29:Stage()
            local PlaytimeGiftConfig = p29.Config.PlaytimeGiftConfig
            local SeenStage = p29.SeenStage

            p29.SeenStage = v24

            if PlaytimeGiftConfig.Stages[v24] then
                if p29.State == "hidden" then
                    if SeenStage == 0 then
                        local Moments = rawget(p29.Controllers, "Moments")
                        local v25 = if Moments and Moments:IsCalm() then p29.Config.MomentsConfig.AFTER_TUTORIAL else 5

                        p29.DropAt = os.clock() + v25
                    end

                    if p29.DropAt then
                        if os.clock() >= p29.DropAt and not p29:HeldByTutorialGift() and not p29.Config.MomentsConfig.PromiseQuiet(p29.PlayerData:Get(), p29:Played()) and p29:Watching() then
                            p29.DropAt = nil
                            p29:Show(v24, true)
                        end
                    else
                        p29:Show(v24, false)
                    end
                elseif p29.State == "shown" and (p29.VisualStage or v24) < v24 then
                    p29:Grow(v24)
                end
            elseif v24 == -1 then
                p29.DropAt = nil
                p29:Vanish()
            end

            if p29.State ~= "shown" then
                return
            end

            local v26 = p29:Remaining()

            if v26 > 0 then
                p29.Timer.Text = PlaytimeGiftConfig.Format(v26)
                p29.Timer.TextColor3 = v2
            else
                p29.Timer.Text = "Ready!"
                p29.Timer.TextColor3 = v1
            end

            p29.Prompt.ActionText = v26 > 0 and "Skip Timer" or "Claim"
        end
    end,
    EnsureWatch = function(p30) -- EnsureWatch | line: 334
        if p30.StatsHooked then
            return
        end

        p30.StatsHooked = true
        p30.VisualStage = -1
        p30:Anchor()
        p30.PlayerData:OnUpdate("Stats", function() -- line: 342
            -- upvalues: p30 (copy)
            p30:Anchor()
        end)
    end,
    Start = function(p31, p32) -- Start | line: 347
        p31:EnsureWatch()
        p31:Adopt(p32)

        if p31.UpdateThread then
            task.cancel(p31.UpdateThread)
        end

        p31.UpdateThread = task.spawn(function() -- line: 354
            -- upvalues: p31 (copy)
            while true do
                p31:Update()
                task.wait(0.25)
            end
        end)
    end,
    Stop = function(p33) -- Stop | line: 362
        if p33.UpdateThread then
            task.cancel(p33.UpdateThread)
            p33.UpdateThread = nil
        end

        p33:Release()
    end
}
