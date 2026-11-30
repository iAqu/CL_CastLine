-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local FXSprites = require(ReplicatedStorage.Shared.Modules.VFX.FXSprites)

return {
    Entries = {},
    PlayerConnections = {},
    SharesWorld = function(p1, p2) -- SharesWorld | line: 22
        return p1.Controllers.Islands:SharesWorld(p2)
    end,
    Resolve = function(p3, p4) -- Resolve | line: 26
        local v1 = p3.Utils.Common.WaitFor.Child(p4, "HumanoidRootPart", 10)

        if not (v1 and v1:IsA("BasePart")) then
            return nil
        end

        local v2 = p3.Utils.Common.WaitFor.Child(v1, "PlayerAttachment", 10)

        if not v2 then
            return nil
        end

        local v3 = p3.Utils.Common.WaitFor.Child(v2, "StreakAttachment", 10)

        return if v3 and v3:IsA("Attachment") then v3 else nil
    end,
    Apply = function(p5, p6) -- Apply | line: 45
        local Attachment = p6.Attachment

        if not (Attachment and Attachment.Parent) then
            return
        end

        local v4 = p6.Player:GetAttribute("Streak") or 0
        local Count = p6.Count

        p6.Count = v4

        if p6.Ready and Count > 0 then
            p5:Milestone(p6, Count, v4)
        end

        p6.Ready = true

        local v5 = p6.Player:GetAttribute("HideTags") == true
        local v6 = not v5 and ((p6.Player:GetAttribute("Title") or "") ~= "" or (p6.Player:GetAttribute("Role") or "") ~= "")

        Attachment.CFrame = p6.BaseCFrame + Vector3.new(0, v6 and 0.5 or 0, 0)

        local v8 = p6.Player:GetAttribute("StreakPaused") == true
        local v9 = v4 > 0 and not v5 and not v8 and p5:SharesWorld(p6.Player)
        local BillboardGui = Attachment:FindFirstChildOfClass("BillboardGui")

        if BillboardGui then
            BillboardGui.Enabled = v9

            local TextLabel = BillboardGui:FindFirstChildOfClass("TextLabel")

            if TextLabel then
                TextLabel.Text = tostring(v4)
            end
        end

        for _, child in ipairs(Attachment:GetChildren()) do
            if child:IsA("ParticleEmitter") and child.Name ~= "AuraPulse" then
                child.Enabled = v9
            end
        end

        if v9 and Count < v4 then
            local AuraPulse = Attachment:FindFirstChild("AuraPulse")

            if AuraPulse and AuraPulse:IsA("ParticleEmitter") then
                AuraPulse:Emit(1)
            end
        end
    end,
    Milestone = function(p7, p8, p9, p10) -- Milestone | line: 89
        -- upvalues: Players (copy)
        local S02 = p7.Config.PolishConfig.S02

        if S02.Enabled then
            local Player = p8.Player
            local v10 = S02.Milestones[1]

            if p10 < v10 and v10 <= p9 then
                if Player == Players.LocalPlayer then
                    p7.Modules.Sound.Play({
                        Name = S02.Deflate,
                        Volume = S02.DeflateVolume,
                        PlaybackSpeed = S02.DeflatePitch
                    })
                end
            else
                local v11

                for v12, v13 in ipairs(S02.Milestones) do
                    if p9 < v13 and v13 <= p10 then
                        v11 = v12
                    end
                end

                if v11 then
                    if Player == Players.LocalPlayer then
                        p7.Modules.Sound.Play({
                            Name = S02.Chime,
                            Volume = S02.ChimeVolume,
                            PlaybackSpeed = S02.ChimeStep ^ (v11 - 1)
                        })
                    elseif p7:SharesWorld(Player) and Player:GetAttribute("HideTags") ~= true then
                        p7:MilestoneFX(p8, S02.Milestones[v11], v11)
                    end
                end
            end
        end
    end,
    MilestoneFX = function(p11, p12, p13, p14) -- MilestoneFX | line: 118
        -- upvalues: TweenService (copy), Debris (copy), FXSprites (copy)
        local S02 = p11.Config.PolishConfig.S02
        local Character = p12.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local CurrentCamera = workspace.CurrentCamera

        if not HumanoidRootPart or not HumanoidRootPart:IsA("BasePart") or not CurrentCamera or (HumanoidRootPart.Position - CurrentCamera.CFrame.Position).Magnitude > S02.Range then
            return
        end

        local v14 = S02.TierScale[p14] or 1
        local Part = Instance.new("Part")

        Part.Name = "StreakMilestone"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(1, 0.2, 1)
        Part.CFrame = CFrame.new(HumanoidRootPart.Position - Vector3.new(0, 3, 0))
        Part.Parent = workspace

        local Attachment = Instance.new("Attachment")

        Attachment.Parent = Part

        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Texture = FXSprites.Ripple
        ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
        ParticleEmitter.Color = ColorSequence.new(S02.HaloColor, S02.HaloTip)
        ParticleEmitter.LightEmission = S02.HaloGlow
        ParticleEmitter.LightInfluence = 0
        ParticleEmitter.Rate = 0
        ParticleEmitter.Speed = NumberRange.new(S02.HaloSpeed)
        ParticleEmitter.SpreadAngle = Vector2.new(0, 0)
        ParticleEmitter.Drag = S02.HaloDrag
        ParticleEmitter.Lifetime = NumberRange.new(S02.HaloLife)
        ParticleEmitter.Rotation = NumberRange.new(0, 360)
        ParticleEmitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, S02.HaloSize * v14),
            NumberSequenceKeypoint.new(0.4, S02.HaloSize * v14 * 0.8),
            NumberSequenceKeypoint.new(1, S02.HaloSize * v14 * 0.45)
        })
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.7, 0.45),
            NumberSequenceKeypoint.new(1, 1)
        })
        ParticleEmitter.Parent = Attachment
        ParticleEmitter:Emit(1)
        task.delay(S02.HaloGap, function() -- line: 165
            -- upvalues: ParticleEmitter (copy)
            if ParticleEmitter.Parent then
                ParticleEmitter:Emit(1)
            end
        end)
        Debris:AddItem(Part, S02.HaloGap + S02.HaloLife + 0.3)

        local BillboardGui = Instance.new("BillboardGui")

        BillboardGui.Name = "StreakMilestoneText"
        BillboardGui.Adornee = HumanoidRootPart
        BillboardGui.Size = UDim2.fromScale(S02.PopWidth * v14, S02.PopHeight * v14)
        BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, S02.PopAbove, 0)
        BillboardGui.LightInfluence = 0
        BillboardGui.MaxDistance = S02.Range
        BillboardGui.Parent = HumanoidRootPart

        local TextLabel = Instance.new("TextLabel")

        TextLabel.BackgroundTransparency = 1
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        TextLabel.Position = UDim2.fromScale(0.5, 0.5)
        TextLabel.Size = UDim2.fromScale(1, 1)
        TextLabel.Font = Enum.Font.FredokaOne
        TextLabel.TextScaled = true
        TextLabel.Text = string.format(S02.PopFormat, p13)
        TextLabel.TextColor3 = S02.PopColor
        TextLabel.Parent = BillboardGui

        local UIStroke = Instance.new("UIStroke")

        UIStroke.Color = S02.PopStrokeColor
        UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
        UIStroke.Thickness = S02.PopStroke
        UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
        UIStroke.Parent = TextLabel

        local UIScale = Instance.new("UIScale")

        UIScale.Scale = S02.PopFrom
        UIScale.Parent = TextLabel
        TweenService:Create(UIScale, TweenInfo.new(S02.PopTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play()
        TweenService:Create(BillboardGui, TweenInfo.new(S02.FloatTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            StudsOffsetWorldSpace = Vector3.new(0, S02.PopAbove + S02.FloatRise, 0)
        }):Play()

        local v17 = TweenInfo.new(S02.FloatTime / 2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, S02.FloatTime / 2)

        TweenService:Create(TextLabel, v17, {
            TextTransparency = 1
        }):Play()
        TweenService:Create(UIStroke, v17, {
            Transparency = 1
        }):Play()
        Debris:AddItem(BillboardGui, S02.FloatTime + 0.1)
    end,
    Bind = function(p15, p16, p17) -- Bind | line: 208
        local t3 = {
            Count = 0,
            Player = p16,
            Character = p17
        }

        p15.Entries[p16] = t3
        task.spawn(function() -- line: 212
            -- upvalues: p15 (copy), p16 (copy), p17 (copy), t3 (copy)
            local v18 = p15:Resolve(p17)

            if v18 and p15.Entries[p16] == t3 and p17.Parent then
                t3.Attachment = v18
                t3.BaseCFrame = v18.CFrame
                p15:Apply(t3)
            end
        end)
    end,
    Watch = function(p18, p19) -- Watch | line: 224
        local function onCharacter(p20) -- line: 225
            -- upvalues: p18 (copy), p19 (copy)
            p18:Bind(p19, p20)
        end

        local t4 = {}

        p18.PlayerConnections[p19] = t4
        table.insert(t4, p19.CharacterAdded:Connect(onCharacter))

        if p19.Character then
            task.spawn(onCharacter, p19.Character)
        end

        local function refresh() -- line: 237
            -- upvalues: p18 (copy), p19 (copy)
            local v19 = p18.Entries[p19]

            if v19 then
                p18:Apply(v19)
            end
        end

        for _, v20 in ipairs({ "Streak", "StreakPaused", "Title", "Role", "HideTags" }) do
            table.insert(t4, p19:GetAttributeChangedSignal(v20):Connect(refresh))
        end
    end,
    RefreshAll = function(p21) -- RefreshAll | line: 249
        for _, v21 in pairs(p21.Entries) do
            p21:Apply(v21)
        end
    end,
    Init = function(p22) -- Init | line: 255
        -- upvalues: Players (copy)
        for _, player in ipairs(Players:GetPlayers()) do
            p22:Watch(player)
        end

        Players.PlayerAdded:Connect(function(p23) -- line: 260
            -- upvalues: p22 (copy)
            p22:Watch(p23)
        end)
        Players.PlayerRemoving:Connect(function(p24) -- line: 264
            -- upvalues: p22 (copy)
            p22.Entries[p24] = nil

            for _, v22 in p22.PlayerConnections[p24] or {} do
                v22:Disconnect()
            end

            p22.PlayerConnections[p24] = nil
        end)
        p22.Controllers.Islands:OnWorldChanged(function(p25) -- line: 272
            -- upvalues: p22 (copy), Players (copy)
            if p25 == Players.LocalPlayer then
                p22:RefreshAll()
            else
                local v23 = p22.Entries[p25]

                if v23 then
                    p22:Apply(v23)
                end
            end
        end)
        p22.Controllers.Islands:OnPondsChanged(function() -- line: 282
            -- upvalues: p22 (copy)
            p22:RefreshAll()
        end)
        p22.Controllers.Islands:OnShown(function(p26) -- line: 285
            -- upvalues: p22 (copy)
            local v24 = p22.Entries[p26]

            if v24 then
                p22:Apply(v24)
            end
        end)
    end
}
