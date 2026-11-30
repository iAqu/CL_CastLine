-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local SFXFolder = require(game.ReplicatedStorage.Shared.Utils.Common.SFXFolder)
local v1 = Color3.fromRGB(255, 208, 90)
local v2 = NumberRange.new(0.9, 1.4)
local t2 = {
    High = 1,
    Medium = 0.6,
    Low = 0.35
}
local v3 = Color3.fromRGB(235, 235, 255)

return {
    StartBed = function(p1) -- StartBed | line: 64
        -- upvalues: SoundService (copy), SFXFolder (copy)
        p1:StopBed()

        local v4 = SoundService:FindFirstChild("Wind", true)

        if not v4 then
            return
        end

        local clone = v4:Clone()

        clone.Name = "ChargeBed"
        clone.Looped = true
        clone.Volume = 0
        clone.PlaybackSpeed = 0.7
        clone.Parent = SFXFolder()
        clone:Play()
        p1.Bed = clone
        p1.BedTarget = v4.Volume * 2.6
    end,
    StopBed = function(p2) -- StopBed | line: 81
        -- upvalues: TweenService (copy), Debris (copy)
        local Bed = p2.Bed

        p2.Bed = nil

        if Bed then
            TweenService:Create(Bed, TweenInfo.new(0.45), {
                Volume = 0
            }):Play()
            Debris:AddItem(Bed, 0.5)
        end
    end,
    Gild = function(p3) -- Gild | line: 91
        -- upvalues: Players (copy), SoundService (copy), SFXFolder (copy), v1 (copy), v2 (copy), t2 (copy)
        local C04

        if not p3.Start or p3.Shimmer or p3.Gilt then
            return
        else
            C04 = p3.Config.PolishConfig.C04

            local v6 = SoundService:FindFirstChild("GoldenCastShimmer", true)

            if v6 and v6:IsA("Sound") then
                local clone = v6:Clone()

                clone.Name = "ChargeShimmer"
                clone.Volume = 0
                clone.Parent = SFXFolder()
                clone:Play()
                p3.Shimmer = clone
                p3.ShimmerTarget = v6.Volume * C04.ShimmerGain
            end
        end

        local LocalPlayer = Players.LocalPlayer
        local v7 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

        if not v7 then
            return
        end

        local Attachment = Instance.new("Attachment")

        Attachment.Name = "ChargeGilt"
        Attachment.Position = Vector3.new(0, C04.MoteLift, 0)

        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        ParticleEmitter.Color = ColorSequence.new(v1)
        ParticleEmitter.LightEmission = 0.3
        ParticleEmitter.LockedToPart = true
        ParticleEmitter.Rate = C04.MoteRate * (t2[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1)
        ParticleEmitter.Lifetime = v2
        ParticleEmitter.Speed = NumberRange.new(C04.MoteSpeed * 0.5, C04.MoteSpeed)
        ParticleEmitter.SpreadAngle = Vector2.new(70, 70)
        ParticleEmitter.EmissionDirection = Enum.NormalId.Top
        ParticleEmitter.Acceleration = Vector3.new(0, C04.MoteRise, 0)
        ParticleEmitter.Drag = 1.5
        ParticleEmitter.Rotation = NumberRange.new(0, 360)
        ParticleEmitter.RotSpeed = NumberRange.new(-90, 90)
        ParticleEmitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.2, C04.MoteSize),
            NumberSequenceKeypoint.new(1, 0)
        })
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        })
        ParticleEmitter.Parent = Attachment
        Attachment.Parent = v7
        p3.Gilt = Attachment
    end,
    StopGild = function(p4) -- StopGild | line: 142
        -- upvalues: TweenService (copy), Debris (copy), v2 (copy)
        local Shimmer = p4.Shimmer

        p4.Shimmer = nil

        if Shimmer then
            TweenService:Create(Shimmer, TweenInfo.new(0.45), {
                Volume = 0
            }):Play()
            Debris:AddItem(Shimmer, 0.5)
        end

        local Gilt = p4.Gilt

        p4.Gilt = nil

        if not Gilt then
            return
        end

        local ParticleEmitter = Gilt:FindFirstChildOfClass("ParticleEmitter")

        if ParticleEmitter then
            ParticleEmitter.Enabled = false
        end

        Debris:AddItem(Gilt, v2.Max)
    end,
    Empower = function(p5, p6) -- Empower | line: 160
        -- upvalues: Players (copy), TweenService (copy), v2 (copy), t2 (copy), v3 (copy)
        if p5.Start and not p5.Empowered then
            local v8 = p5.Config.AbilityConfig.Get(p6)

            if v8 then
                local LocalPlayer = Players.LocalPlayer
                local v9 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

                if v9 then
                    local v10 = if v8.Rarity == "Secret" then v3 else p5.Content.Colors:RarityToColor3(v8.Rarity)
                    local BillboardGui = Instance.new("BillboardGui")

                    BillboardGui.Name = "AbilityCharge"
                    BillboardGui.Size = UDim2.fromScale(2.4, 2.4)
                    BillboardGui.StudsOffset = Vector3.new(0, 4.4, 0)
                    BillboardGui.LightInfluence = 0
                    BillboardGui.MaxDistance = 120
                    BillboardGui.Adornee = v9

                    local Frame = Instance.new("Frame")

                    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
                    Frame.Position = UDim2.fromScale(0.5, 0.5)
                    Frame.Size = UDim2.fromScale(1, 1)
                    Frame.BackgroundTransparency = 1
                    Frame.Parent = BillboardGui

                    local UIScale = Instance.new("UIScale")

                    UIScale.Scale = 0
                    UIScale.Parent = Frame

                    local ImageLabel = Instance.new("ImageLabel")

                    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                    ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
                    ImageLabel.Size = UDim2.fromScale(2, 2)
                    ImageLabel.BackgroundTransparency = 1
                    ImageLabel.Image = "rbxassetid://102187711571999"
                    ImageLabel.ImageColor3 = v10
                    ImageLabel.ImageTransparency = 1
                    ImageLabel.ZIndex = 1
                    ImageLabel.Parent = Frame

                    local ImageLabel2 = Instance.new("ImageLabel")

                    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
                    ImageLabel2.Position = UDim2.fromScale(0.5, 0.5)
                    ImageLabel2.Size = UDim2.fromScale(1, 1)
                    ImageLabel2.BackgroundTransparency = 1
                    ImageLabel2.ScaleType = Enum.ScaleType.Fit

                    if type(v8.Icon) ~= "number" or not (v8.Icon > 0) then
                        ImageLabel2.Image = ""
                    else
                        ImageLabel2.Image = "rbxassetid://" .. v8.Icon
                    end

                    ImageLabel2.ZIndex = 2
                    ImageLabel2.Parent = Frame
                    BillboardGui.Parent = v9
                    TweenService:Create(UIScale, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                        Scale = 1
                    }):Play()
                    TweenService:Create(ImageLabel, TweenInfo.new(0.3), {
                        ImageTransparency = 0.45
                    }):Play()

                    local tween = TweenService:Create(Frame, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                        Position = UDim2.fromScale(0.5, 0.44)
                    })

                    tween:Play()

                    local Attachment = Instance.new("Attachment")

                    Attachment.Name = "AbilityMotes"

                    local ParticleEmitter = Instance.new("ParticleEmitter")

                    ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
                    ParticleEmitter.Color = ColorSequence.new(v10)
                    ParticleEmitter.LightEmission = 0.3
                    ParticleEmitter.LockedToPart = true
                    ParticleEmitter.Rate = 12 * (t2[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1)
                    ParticleEmitter.Lifetime = v2
                    ParticleEmitter.Speed = NumberRange.new(1, 3)
                    ParticleEmitter.SpreadAngle = Vector2.new(70, 70)
                    ParticleEmitter.EmissionDirection = Enum.NormalId.Top
                    ParticleEmitter.Acceleration = Vector3.new(0, 2, 0)
                    ParticleEmitter.Drag = 1.5
                    ParticleEmitter.Rotation = NumberRange.new(0, 360)
                    ParticleEmitter.RotSpeed = NumberRange.new(-90, 90)
                    ParticleEmitter.Size = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(0.2, 0.35),
                        NumberSequenceKeypoint.new(1, 0)
                    })
                    ParticleEmitter.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.2),
                        NumberSequenceKeypoint.new(1, 1)
                    })
                    ParticleEmitter.Parent = Attachment
                    Attachment.Parent = v9
                    p5.Empowered = {
                        Billboard = BillboardGui,
                        Scale = UIScale,
                        Glow = ImageLabel,
                        Icon = ImageLabel2,
                        Bob = tween,
                        Motes = Attachment
                    }
                    p5.Cinematic.Sub.AbilityFX:Charge(p6)
                end
            end
        end
    end,
    StopEmpower = function(p7) -- StopEmpower | line: 249
        -- upvalues: TweenService (copy), Debris (copy), v2 (copy)
        local Empowered = p7.Empowered

        p7.Empowered = nil

        if not Empowered then
            return
        end

        p7.Cinematic.Sub.AbilityFX:StopCharge()
        Empowered.Bob:Cancel()

        local v11 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

        TweenService:Create(Empowered.Scale, v11, {
            Scale = 1.35
        }):Play()
        TweenService:Create(Empowered.Icon, v11, {
            ImageTransparency = 1
        }):Play()
        TweenService:Create(Empowered.Glow, v11, {
            ImageTransparency = 1
        }):Play()
        Debris:AddItem(Empowered.Billboard, 0.35)

        local ParticleEmitter = Empowered.Motes:FindFirstChildOfClass("ParticleEmitter")

        if ParticleEmitter then
            ParticleEmitter:Emit(14)
            ParticleEmitter.Enabled = false
        end

        Debris:AddItem(Empowered.Motes, v2.Max)
    end,
    Begin = function(p8) -- Begin | line: 270
        if p8.Start then
            return
        end

        p8.Start = os.clock()
        p8.BaseWind = workspace.GlobalWind
        p8:StartBed()
    end,
    Beat = function(p9) -- Beat | line: 282
        if p9.Start then
            p9.WindPulse = 1
            p9.Cinematic.Sub.ThrowCamera:Shake(0.25)
        end
    end,
    Update = function(p10, p11) -- Update | line: 290
        if p10.Start then
            local v13 = math.clamp((os.clock() - p10.Start) / 1.6, 0, 1)
            local v14 = v13 * v13

            p10.WindPulse = (p10.WindPulse or 0) * math.exp(-p11 * 8)

            local v17 = (p10.BaseWind or Vector3.new(0, 0, 0)):Lerp((Vector3.new(0, 0, 1)).Unit * 40, v14)

            workspace.GlobalWind = v17 + (Vector3.new(0, 0, 1)).Unit * (70 * p10.WindPulse)

            local Shimmer = p10.Shimmer

            if Shimmer then
                Shimmer.Volume = (p10.ShimmerTarget or 0) * v14
            end

            local Bed = p10.Bed

            if not Bed then
                return
            end

            Bed.Volume = (p10.BedTarget or 0) * math.min(v14 + p10.WindPulse * 0.5, 1)
            Bed.PlaybackSpeed = v14 * 0.55 + 0.7 + p10.WindPulse * 0.35
        end
    end,
    End = function(p12) -- End | line: 315
        -- upvalues: TweenService (copy)
        if p12.Start then
            p12.Start = nil
            p12.WindPulse = 0
            TweenService:Create(workspace, TweenInfo.new(0.6), {
                GlobalWind = p12.BaseWind or Vector3.new(0, 0, 0)
            }):Play()
            p12:StopBed()
            p12:StopGild()
            p12:StopEmpower()
        end
    end,
    Init = function(p13) -- Init | line: 328
        p13.Start = nil
        p13.Bed = nil
        p13.WindPulse = 0
        p13.BaseWind = workspace.GlobalWind
    end
}
