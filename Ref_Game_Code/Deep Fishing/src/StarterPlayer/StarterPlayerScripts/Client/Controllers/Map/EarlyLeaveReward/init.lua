-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Debris = game:GetService("Debris")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local ContentProvider = game:GetService("ContentProvider")
local Arc = require(ReplicatedStorage.Shared.Modules.Fishing.Arc)
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local SFXFolder = require(ReplicatedStorage.Shared.Utils.Common.SFXFolder)
local LuckCharm = require(script.LuckCharm)
local Emitter = require(ReplicatedStorage.Shared.Modules.VFX.Procedural).Emitter
local v1 = Color3.fromRGB(215, 245, 255)
local v2 = Color3.fromRGB(255, 196, 64)
local v3 = Color3.fromRGB(255, 238, 158)
local t1 = {
    Post = Color3.fromRGB(198, 142, 32),
    LidRail = v2,
    LidBar = v2,
    Hinge = Color3.fromRGB(255, 214, 96),
    Latch = Color3.fromRGB(255, 214, 96),
    LatchPin = Color3.fromRGB(255, 214, 96),
    Handle = Color3.fromRGB(255, 214, 96)
}
local v4 = UDim2.fromScale(8, 2.4)
local v5 = Color3.fromRGB(226, 38, 52)
local v6 = Color3.fromRGB(176, 22, 38)
local t2 = {
    Handle = true,
    Latch = true,
    LatchPin = true,
    Hinge = true
}
local t3 = {
    (Vector3.new(-1, -1, -1)),
    (Vector3.new(-1, -1, 1)),
    (Vector3.new(-1, 1, -1)),
    (Vector3.new(-1, 1, 1)),
    (Vector3.new(1, -1, -1)),
    (Vector3.new(1, -1, 1)),
    (Vector3.new(1, 1, -1)),
    (Vector3.new(1, 1, 1))
}
local v7 = Color3.fromRGB(255, 200, 90)

return {
    StartCamera = function(p1) -- StartCamera | line: 153
        -- upvalues: RunService (copy)
        local CurrentCamera = workspace.CurrentCamera
        local CurrentCamera2 = CurrentCamera

        p1.SavedCameraType = CurrentCamera.CameraType
        p1.SavedCameraSubject = CurrentCamera.CameraSubject
        CurrentCamera.CameraType = Enum.CameraType.Scriptable
        p1.SavedFov = CurrentCamera.FieldOfView
        p1.CameraFov = CurrentCamera.FieldOfView
        p1.CameraCFrame = CurrentCamera.CFrame
        RunService:BindToRenderStep("EarlyLeaveCamera", Enum.RenderPriority.Camera.Value + 10, function(p2) -- line: 163
            -- upvalues: p1 (copy), CurrentCamera2 (ref)
            CurrentCamera2 = workspace.CurrentCamera
            CurrentCamera2.CameraType = Enum.CameraType.Scriptable

            local CurrentCamera3 = CurrentCamera2

            CurrentCamera3.FieldOfView = CurrentCamera3.FieldOfView + ((p1.CameraFov or 70) - CurrentCamera2.FieldOfView) * math.clamp(p2 * 4, 0, 1)

            local CameraFocus = p1.CameraFocus

            if CameraFocus then
                local v11 = CFrame.lookAt(CameraFocus + (p1.CameraOffset or Vector3.new(0, 6, 15)), CameraFocus)

                if p1.CameraSnap then
                    p1.CameraSnap = false
                    p1.CameraCFrame = v11
                else
                    p1.CameraCFrame = p1.CameraCFrame:Lerp(v11, (math.clamp(p2 * (p1.CameraSpeed or 5), 0, 1)))
                end
            end

            local CameraCFrame = p1.CameraCFrame
            local v13 = p1.CameraShake or 0

            if v13 > 0.01 then
                local elapsed = os.clock()

                CameraCFrame *= CFrame.Angles(math.rad(math.noise(elapsed * 18, 0.5) * 2 * v13), math.rad(math.noise(0.5, elapsed * 18) * 2 * v13), 0)
                p1.CameraShake = v13 * math.exp(-p2 * 5)
            end

            CurrentCamera2.CFrame = CameraCFrame

            if p1.Charm then
                p1.Charm:Project()
            end
        end)
        p1.CameraBound = true
    end,
    Sting = function(p3, p4, p5, p6) -- Sting | line: 200
        p3.Modules.Sound.Play({
            Name = p4,
            PlaybackSpeed = p5 or 1,
            VolumeScale = p6
        })
    end,
    StartBed = function(p7, p8, p9, p10) -- StartBed | line: 204
        -- upvalues: TweenService (copy), SoundService (copy), SFXFolder (copy)
        p7:StopBed()

        local v18 = SoundService:FindFirstChild("Wind", true)

        if not v18 then
            return
        end

        local clone = v18:Clone()

        clone.Name = "EarlyLeaveBed"
        clone.Looped = true
        clone.Volume = 0
        clone.PlaybackSpeed = p9
        clone.Parent = SFXFolder()
        clone:Play()
        TweenService:Create(clone, TweenInfo.new(0.12), {
            Volume = v18.Volume * p8
        }):Play()
        p7.Bed = clone
        p7.BedFrom = p9
        p7.BedTo = p10
    end,
    BedPitch = function(p11, p12) -- BedPitch | line: 223
        local Bed = p11.Bed

        if Bed then
            Bed.PlaybackSpeed = p11.BedFrom + (p11.BedTo - p11.BedFrom) * math.clamp(p12, 0, 1)
        end
    end,
    StopBed = function(p13) -- StopBed | line: 231
        -- upvalues: Debris (copy), TweenService (copy)
        local Bed = p13.Bed

        p13.Bed = nil

        if Bed then
            TweenService:Create(Bed, TweenInfo.new(0.25), {
                Volume = 0
            }):Play()
            Debris:AddItem(Bed, 0.3)
        end
    end,
    DuckMusic = function(p14) -- DuckMusic | line: 241
        -- upvalues: TweenService (copy), SoundService (copy)
        local Music = SoundService:FindFirstChild("Music")

        if Music and not p14.MusicVolume then
            p14.MusicVolume = Music.Volume
            TweenService:Create(Music, TweenInfo.new(0.4), {
                Volume = Music.Volume * 0.25
            }):Play()
        end
    end,
    RestoreMusic = function(p15) -- RestoreMusic | line: 250
        -- upvalues: TweenService (copy), SoundService (copy)
        local MusicVolume = p15.MusicVolume

        p15.MusicVolume = nil

        if MusicVolume then
            local Music = SoundService:FindFirstChild("Music")

            if Music then
                TweenService:Create(Music, TweenInfo.new(1.6), {
                    Volume = MusicVolume
                }):Play()
            end
        end
    end,
    Impact = function(p16, p17) -- Impact | line: 262
        -- upvalues: Debris (copy)
        p16.Modules.Sound.Play("Magic_Explosion")
        p16:Sting("Magic_Explosion", 0.5, 0.9)
        p16:Sting("EarlyLeaveSub", 0.9, 1.6)
        p16:Sting("EarlyLeaveRattle", 1, 1.4)
        p16:Shake(1.2)
        p16:KickFov()
        p16:Shockwave(p17, 24, 0.5)

        local Part = Instance.new("Part")

        Part.Name = "EarlyLeaveImpact"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.CFrame = CFrame.new(p17)
        Part.Parent = workspace

        local Attachment = Instance.new("Attachment")

        Attachment.Parent = Part

        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Texture = "rbxassetid://99582998515060"
        ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(206, 180, 138), Color3.fromRGB(138, 116, 88))
        ParticleEmitter.LightInfluence = 1
        ParticleEmitter.Lifetime = NumberRange.new(0.45, 0.9)
        ParticleEmitter.Speed = NumberRange.new(16, 34)
        ParticleEmitter.SpreadAngle = Vector2.new(75, 75)
        ParticleEmitter.Acceleration = Vector3.new(0, -70, 0)
        ParticleEmitter.Rate = 0
        ParticleEmitter.Rotation = NumberRange.new(0, 360)
        ParticleEmitter.RotSpeed = NumberRange.new(-260, 260)
        ParticleEmitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.75),
            NumberSequenceKeypoint.new(1, 0.1)
        })
        ParticleEmitter.Parent = Attachment
        ParticleEmitter:Emit(28)

        local ParticleEmitter2 = Instance.new("ParticleEmitter")

        ParticleEmitter2.Texture = "rbxassetid://99582998515060"
        ParticleEmitter2.Color = ColorSequence.new(Color3.fromRGB(228, 214, 184))
        ParticleEmitter2.LightInfluence = 1
        ParticleEmitter2.Lifetime = NumberRange.new(0.6, 1.1)
        ParticleEmitter2.Speed = NumberRange.new(20, 36)
        ParticleEmitter2.SpreadAngle = Vector2.new(180, 18)
        ParticleEmitter2.Acceleration = Vector3.new(0, 5, 0)
        ParticleEmitter2.Rate = 0
        ParticleEmitter2.Rotation = NumberRange.new(0, 360)
        ParticleEmitter2.RotSpeed = NumberRange.new(-90, 90)
        ParticleEmitter2.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1.6),
            NumberSequenceKeypoint.new(1, 5)
        })
        ParticleEmitter2.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.3),
            NumberSequenceKeypoint.new(1, 1)
        })
        ParticleEmitter2.Parent = Attachment
        ParticleEmitter2:Emit(22)
        Debris:AddItem(Part, 1.8)
    end,
    Shake = function(p18, p19) -- Shake | line: 329
        p18.CameraShake = math.max(p18.CameraShake or 0, p19)
    end,
    KickFov = function(p20) -- KickFov | line: 333
        if p20.CameraBound then
            workspace.CurrentCamera.FieldOfView += 7
        end
    end,
    Ghost = function(_, p22, p23, p24) -- Ghost | line: 339
        local Part = Instance.new("Part")

        Part.Name = p22
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = p24 or Vector3.new(0.2, 0.2, 0.2)
        Part.CFrame = CFrame.new(p23)
        Part.Parent = workspace

        return Part
    end,
    StartGlow = function(p25, p26, p27) -- StartGlow | line: 354
        -- upvalues: Debris (copy), Emitter (copy), v3 (copy), v7 (copy)
        p25:StopGlow()

        local v21 = p25:Ghost("EarlyLeaveGlow", (Vector3.new(p26.X, p27 + 0.3, p26.Z)))

        Debris:AddItem(v21, 20)

        local v23 = p25:Ghost("EarlyLeaveBoil", Vector3.new(p26.X, p27 - 2, p26.Z), (Vector3.new(3, 1, 3)))

        v23.Parent = v21

        local v24 = p25.GlowTexture == "rbxassetid://5076152048"

        p25.Glow = {
            Host = v21,
            Glow = Emitter(v21, {
                LockedToPart = true,
                Texture = p25.GlowTexture or "rbxassetid://115477331088510",
                LightEmission = v24 and 1 or 0.4,
                Color = ColorSequence.new(v7),
                Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
                EmissionDirection = Enum.NormalId.Top,
                Speed = NumberRange.new(0.01),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-20, 20),
                Lifetime = NumberRange.new(0.8, 1.1),
                Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 6, 1),
                    NumberSequenceKeypoint.new(0.5, 11, 2),
                    NumberSequenceKeypoint.new(1, 13, 2)
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.3, 0.35),
                    NumberSequenceKeypoint.new(0.7, 0.5),
                    NumberSequenceKeypoint.new(1, 1)
                })
            }),
            Boil = Emitter(v23, {
                Texture = "rbxassetid://77024587778878",
                Acceleration = Vector3.new(0, 4, 0),
                Color = ColorSequence.new(v3),
                EmissionDirection = Enum.NormalId.Top,
                Speed = NumberRange.new(2, 5),
                SpreadAngle = Vector2.new(20, 20),
                Lifetime = NumberRange.new(0.5, 0.8),
                Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.2),
                    NumberSequenceKeypoint.new(0.5, 0.55, 0.15),
                    NumberSequenceKeypoint.new(1, 0)
                }),
                Transparency = NumberSequence.new(0.25, 1)
            })
        }
        p25:GlowLevel(0)
    end,
    GlowLevel = function(p28, p29) -- GlowLevel | line: 403
        local Glow = p28.Glow

        if Glow then
            Glow.Glow.Rate = p29 * 7 + 2
            Glow.Boil.Rate = p29 * 37 + 8
        end
    end,
    StopGlow = function(p30) -- StopGlow | line: 412
        -- upvalues: Debris (copy)
        local Glow = p30.Glow

        p30.Glow = nil

        if not Glow then
            return
        end

        Glow.Glow.Rate = 0
        Glow.Boil.Rate = 0
        Debris:AddItem(Glow.Host, 1.2)
    end,
    Shockwave = function(_, p32, p33, p34, p35) -- Shockwave | line: 423
        -- upvalues: Debris (copy), v1 (copy)
        local Part = Instance.new("Part")

        Part.Name = "EarlyLeaveShockwave"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.CFrame = CFrame.new(p32 + Vector3.new(0, 0.15, 0))
        Part.Parent = workspace

        local Attachment = Instance.new("Attachment")

        Attachment.Parent = Part

        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Texture = "rbxassetid://10176632695"
        ParticleEmitter.Color = ColorSequence.new(p35 or v1)
        ParticleEmitter.LightEmission = 1
        ParticleEmitter.LightInfluence = 0
        ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
        ParticleEmitter.EmissionDirection = Enum.NormalId.Top
        ParticleEmitter.Speed = NumberRange.new(0.01)
        ParticleEmitter.Lifetime = NumberRange.new(p34)
        ParticleEmitter.Rate = 0
        ParticleEmitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, p33 * 0.1),
            NumberSequenceKeypoint.new(1, p33 * 0.55)
        })
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.05),
            NumberSequenceKeypoint.new(0.6, 0.45),
            NumberSequenceKeypoint.new(1, 1)
        })
        ParticleEmitter.Parent = Attachment
        ParticleEmitter:Emit(1)
        task.delay(0.09, function() -- line: 460
            -- upvalues: p33 (copy), ParticleEmitter (copy)
            if ParticleEmitter.Parent then
                ParticleEmitter.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, p33 * 0.06),
                    NumberSequenceKeypoint.new(1, p33 * 0.35)
                })
                ParticleEmitter:Emit(1)
            end
        end)
        Debris:AddItem(Part, p34 + 0.3)
    end,
    StopCamera = function(p36) -- StopCamera | line: 472
        -- upvalues: RunService (copy)
        if p36.CameraBound then
            RunService:UnbindFromRenderStep("EarlyLeaveCamera")
            p36.CameraBound = false
        end

        local CurrentCamera = workspace.CurrentCamera
        local SavedCameraType, SavedCameraSubject, SavedFov = p36.SavedCameraType, p36.SavedCameraSubject, p36.SavedFov

        p36.SavedCameraType = nil
        p36.SavedCameraSubject = nil
        p36.SavedFov = nil
        p36.CameraFocus = nil
        p36.CameraShake = 0

        if not SavedCameraType then
            return
        end

        local v25 = p36:Character()

        CurrentCamera.CameraType = if SavedCameraType == Enum.CameraType.Scriptable then Enum.CameraType.Custom else SavedCameraType

        local Humanoid = v25 and v25:FindFirstChildOfClass("Humanoid")

        CurrentCamera.CameraSubject = if not (SavedCameraSubject and SavedCameraSubject:IsDescendantOf(workspace)) then Humanoid or CurrentCamera.CameraSubject else SavedCameraSubject
        p36:Glide(p36.Config.EarlyLeaveRewardConfig.GlideSeconds, SavedFov or 70)
    end,
    Glide = function(_, p38, p39) -- Glide | line: 502
        -- upvalues: RunService (copy), TweenService (copy)
        local CurrentCamera = workspace.CurrentCamera
        local CFrame, FieldOfView = CurrentCamera.CFrame, CurrentCamera.FieldOfView
        local elapsed = os.clock()
        local CFrame2, v26

        local function stop() -- line: 507
            -- upvalues: RunService (copy)
            RunService:UnbindFromRenderStep("EarlyLeaveGlideFirst")
            RunService:UnbindFromRenderStep("EarlyLeaveGlide")
        end

        RunService:UnbindFromRenderStep("EarlyLeaveGlideFirst")
        RunService:UnbindFromRenderStep("EarlyLeaveGlide")
        RunService:BindToRenderStep("EarlyLeaveGlideFirst", Enum.RenderPriority.First.Value, function() -- line: 512
            -- upvalues: CFrame2 (ref)
            if CFrame2 then
                workspace.CurrentCamera.CFrame = CFrame2
            end
        end)
        RunService:BindToRenderStep("EarlyLeaveGlide", Enum.RenderPriority.Camera.Value + 1, function() -- line: 517
            -- upvalues: p38 (copy), p39 (copy), CFrame (copy), FieldOfView (copy), elapsed (copy), CFrame2 (ref), v26 (ref), RunService (copy), TweenService (copy)
            local CurrentCamera = workspace.CurrentCamera
            local v29 = math.clamp((os.clock() - elapsed) / p38, 0, 1)

            v26 = v26 or CurrentCamera.CameraSubject

            if CurrentCamera.CameraSubject == v26 and CurrentCamera.CameraType ~= Enum.CameraType.Scriptable and not (v29 >= 1) then
                CFrame2 = CurrentCamera.CFrame

                local Value = TweenService:GetValue(v29, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

                CurrentCamera.CFrame = CFrame:Lerp(CFrame2, Value)
                CurrentCamera.FieldOfView = FieldOfView + (p39 - FieldOfView) * Value
            else
                RunService:UnbindFromRenderStep("EarlyLeaveGlideFirst")
                RunService:UnbindFromRenderStep("EarlyLeaveGlide")

                if CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                    CurrentCamera.FieldOfView = p39
                end
            end
        end)
    end,
    EquipRod = function(p40, p41) -- EquipRod | line: 535
        -- upvalues: Players (copy)
        if p41:FindFirstChildOfClass("Tool") then
            p40.RodEquippedByUs = false
        else
            local Humanoid = p41:FindFirstChildOfClass("Humanoid")
            local v30 = p40.PlayerData:Get()
            local RodEquipped = v30 and v30.RodEquipped or "Wooden Rod"
            local Backpack = Players.LocalPlayer:FindFirstChild("Backpack")
            local v31 = Backpack and Backpack:FindFirstChild(RodEquipped)

            if not (Humanoid and v31 and v31:IsA("Tool")) then
                return false
            end

            Humanoid:EquipTool(v31)
            p40.RodEquippedByUs = true
        end

        return true
    end,
    UnequipRod = function(p42) -- UnequipRod | line: 554
        if p42.RodEquippedByUs then
            local v32 = p42:Character()
            local Humanoid = v32 and v32:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                Humanoid:UnequipTools()
            end
        end

        p42.RodEquippedByUs = nil
    end,
    RodTip = function(p43) -- RodTip | line: 565
        local v33 = p43:Character()
        local Tool = v33 and v33:FindFirstChildOfClass("Tool")

        if Tool then
            for _, descendant in ipairs(Tool:GetDescendants()) do
                if descendant:IsA("Attachment") and descendant.Name == "RodAttachment" then
                    return descendant
                end
            end
        end

        return nil
    end,
    Character = function(_) -- Character | line: 579
        -- upvalues: Players (copy)
        local Character = Players.LocalPlayer.Character

        return if Character and Character:FindFirstChild("HumanoidRootPart") then Character else nil
    end,
    WaterY = function(_, p46, p47) -- WaterY | line: 587
        local Water = workspace:FindFirstChild("Water")
        local Water2 = Water and Water:FindFirstChild("Water")

        if Water2 then
            local v34 = RaycastParams.new()

            v34.FilterType = Enum.RaycastFilterType.Include
            v34.FilterDescendantsInstances = { Water2 }

            local v35 = workspace:Raycast(p46 + Vector3.new(0, 60, 0), Vector3.new(0, -200, 0), v34)

            if v35 then
                return v35.Position.Y
            end
        end

        return p47
    end,
    Anchor = function(_, p49) -- Anchor | line: 600
        for _, descendant in ipairs(p49:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
                descendant.CastShadow = false
            end
        end
    end,
    MakeBait = function(p50, p51) -- MakeBait | line: 612
        local Part = Instance.new("Part")

        Part.Name = "EarlyLeaveBait"
        Part.Shape = Enum.PartType.Ball
        Part.Size = Vector3.new(1.1, 1.1, 1.1)
        Part.Color = Color3.fromRGB(255, 245, 210)
        Part.Material = Enum.Material.Neon
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.CFrame = CFrame.new(p51)

        local Attachment = Instance.new("Attachment")

        Attachment.Name = "Top"
        Attachment.Position = Vector3.new(0, 0.5, 0)
        Attachment.Parent = Part

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Name = "Bottom"
        Attachment2.Position = Vector3.new(0, -0.5, 0)
        Attachment2.Parent = Part

        local Trail = Instance.new("Trail")

        Trail.Attachment0 = Attachment
        Trail.Attachment1 = Attachment2
        Trail.Lifetime = 0.4
        Trail.LightEmission = 0.6
        Trail.FaceCamera = true
        Trail.Color = ColorSequence.new(Color3.fromRGB(255, 240, 190))
        Trail.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(1, 1)
        })
        Trail.Parent = Part
        Part.Parent = workspace

        local v36 = p50:RodTip()

        if v36 then
            local Beam = Instance.new("Beam")

            Beam.Name = "EarlyLeaveLine"
            Beam.Attachment0 = v36
            Beam.Attachment1 = Attachment
            Beam.Width0 = 0.06
            Beam.Width1 = 0.06
            Beam.FaceCamera = true
            Beam.Segments = 12
            Beam.CurveSize0 = 0
            Beam.CurveSize1 = 0
            Beam.Color = ColorSequence.new(Color3.fromRGB(245, 245, 245))
            Beam.Transparency = NumberSequence.new(0)
            Beam.Parent = Part
        end

        return Part
    end,
    Tween = function(_, p53, p54) -- Tween | line: 671
        -- upvalues: RunService (copy)
        local elapsed = os.clock()

        while true do
            local v38 = math.clamp((os.clock() - elapsed) / p53, 0, 1)

            p54(v38)

            if v38 >= 1 then
                break
            end

            RunService.RenderStepped:Wait()
        end
    end,
    Effects = function(p55) -- Effects | line: 683
        local ThrowCinematic = p55.Controllers.ThrowCinematic

        return ThrowCinematic and ThrowCinematic.Sub and ThrowCinematic.Sub.Effects
    end,
    RodAnimations = function(p56) -- RodAnimations | line: 688
        local ThrowCinematic = p56.Controllers.ThrowCinematic

        return ThrowCinematic and ThrowCinematic.Sub and ThrowCinematic.Sub.RodAnimations
    end,
    CanRun = function(p57) -- CanRun | line: 693
        if p57.Running or p57.Started or p57.Done or p57.Cage or not p57:Character() then
            return false
        end

        local ThrowCinematic = p57.Controllers.ThrowCinematic

        if ThrowCinematic and ThrowCinematic.Active or workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then
            return false
        end

        return p57.Config.EarlyLeaveRewardConfig.CanRun(p57.PlayerData:Get())
    end,
    Cleanup = function(p58) -- Cleanup | line: 710
        -- upvalues: HideAll (copy)
        p58:StopBed()
        p58:StopGlow()
        p58:RestoreMusic()

        local function v39() -- line: 715
            -- upvalues: p58 (copy)
            p58:StopCamera()
        end

        pcall(v39)

        if p58.Charm then
            p58:Luck("Close", p58.Config.EarlyLeaveRewardConfig.GlideSeconds)
            p58.Charm = nil
        end

        if p58.Pushed then
            p58.Pushed = false

            local Pop = HideAll.Pop

            pcall(Pop, "EarlyLeaveReward")
        end

        local Character = p58.Controllers.Character

        Character.LookAtToken = (Character.LookAtToken or 0) + 1
        Character:Unfreeze()

        local function v40() -- line: 733
            -- upvalues: p58 (copy)
            p58:UnequipRod()
        end

        pcall(v40)

        local v41 = p58:RodAnimations()

        if v41 then
            v41:Stop(0.2)
        end

        if p58.Bait then
            p58.Bait:Destroy()
            p58.Bait = nil
        end
    end,
    Windup = function(p59) -- Windup | line: 747
        local EarlyLeaveRewardConfig = p59.Config.EarlyLeaveRewardConfig
        local v42 = p59:RodAnimations()

        if v42 then
            v42:PlayCharge()
        end

        p59.Modules.Sound.Play({
            Name = "SwishReverse",
            Volume = 0.55,
            Delay = math.max(EarlyLeaveRewardConfig.LookSeconds - 0.6, 0)
        })
        p59.WindupStarted = os.clock()
    end,
    Throw = function(p60, _, p62, p63) -- Throw | line: 761
        -- upvalues: Arc (copy)
        local v44 = p60:RodAnimations()
        local EarlyLeaveRewardConfig = p60.Config.EarlyLeaveRewardConfig

        if v44 then
            local v45 = os.clock() - (p60.WindupStarted or os.clock())

            if v45 < EarlyLeaveRewardConfig.HoldSeconds then
                task.wait(EarlyLeaveRewardConfig.HoldSeconds - v45)
            end

            v44:Stop(0.08)
            v44:PlayRodAnim("Rod Throw (Hold To Throw)", false, 0.08)
            task.wait(0.15)
        end

        local Magnitude = ((p63 - p62) * Vector3.new(1, 0, 1)).Magnitude
        local v46, v47 = Arc.Solve(Magnitude)
        local v48 = p60:MakeBait(p62)

        p60.Bait = v48
        p60:Luck("Ride", v48)
        p60.Modules.Sound.Play("Throw")
        p60.Modules.Sound.Play("ThrowPerfect")
        p60:StartBed(2.4, 0.85, 1.3)
        p60.CameraFov = 84
        p60.CameraSpeed = 9
        p60:Tween(v47, function(p64) -- line: 787
            -- upvalues: p60 (copy), p62 (copy), p63 (copy), v46 (copy), v48 (copy)
            if v48.Parent then
                local v51 = p62:Lerp(p63, p64) + Vector3.new(0, 4 * v46 * p64 * (1 - p64), 0)

                v48.CFrame = CFrame.new(v51)
                p60.CameraFocus = v51
                p60.CameraOffset = p60.SideOffset:Lerp(p60.ChaseOffset, (math.min(p64 * 2, 1)))
                p60:BedPitch(p64 * p64)
            end
        end)
        p60.CameraSpeed = 5
        p60:StopBed()

        if v44 then
            v44:PlayRodAnim("Rod Idle", true, 0.2)
        end

        local v53 = p60:Effects()

        if v53 then
            local function v54() -- line: 806
                -- upvalues: p63 (copy), v53 (copy)
                v53:Splash(p63, 1)
            end

            pcall(v54)
        end

        p60.Modules.Sound.Play("CastImpact")
        p60.Modules.Sound.Play("WaterPop")
        p60:Luck("Dive", p63)
        p60:Shake(0.6)
    end,
    Tension = function(p65, p66) -- Tension | line: 816
        local EarlyLeaveRewardConfig = p65.Config.EarlyLeaveRewardConfig
        local v55 = p65:Effects()

        if v55 then
            local function v56() -- line: 821
                -- upvalues: v55 (copy)
                v55:StartReelLoop()
            end

            pcall(v56)
        end

        local v57 = p65.SideOffset * 1.5
        local v58 = p65.SideOffset * 0.55 + Vector3.new(0, -1, 0)
        local n1 = 0
        local n2 = 0

        p65:StartBed(2.8, 0.55, 0.95)
        p65:StartGlow(p66, p66.Y)
        task.delay(math.max(EarlyLeaveRewardConfig.TensionSeconds + 0.25 - 1.14, 0), function() -- line: 833
            -- upvalues: p65 (copy)
            if p65.Running then
                p65:Sting("EarlyLeaveRiser", 1, 1.4)
            end
        end)
        p65.CameraFov = 52
        p65:Tween(EarlyLeaveRewardConfig.TensionSeconds, function(p67) -- line: 840
            -- upvalues: p65 (copy), p66 (copy), v55 (copy), v57 (copy), v58 (copy), n1 (ref), n2 (ref)
            local v60 = p67 * p67

            p65.CameraFocus = p66 + Vector3.new(0, 1 + p67, 0)
            p65.CameraOffset = v57:Lerp(v58, v60)
            p65:BedPitch(p67)
            p65:GlowLevel(v60)

            if not (n1 <= p67) then
                return
            end

            n1 += 0.3 - 0.19999999999999998 * p67
            n2 += 1
            p65:Shake(0.25 + p67 * 0.9)

            if n2 > 1 and p65.Charm then
                p65:Luck("Tick", p67)
            elseif n2 > 1 then
                p65:Sting("Tick", 1 + p67 * 0.9, 2.2)
            end

            if v55 then
                local function v64() -- line: 857
                    -- upvalues: p66 (copy), v55 (copy)
                    v55:BounceSplash(p66)
                end

                pcall(v64)
            end
        end)
        p65:StopBed()

        if v55 then
            local function v65() -- line: 866
                -- upvalues: v55 (copy)
                v55:StopReelLoop()
            end

            pcall(v65)
        end
    end,
    Gild = function(_, p69) -- Gild | line: 872
        -- upvalues: t1 (copy)
        for _, descendant in ipairs(p69:GetDescendants()) do
            if descendant:IsA("BasePart") then
                local v66 = t1[descendant.Name]

                if v66 then
                    descendant.Color = v66
                    descendant.Material = Enum.Material.Metal
                    descendant.Reflectance = 0.25
                end
            end
        end
    end,
    GoldShine = function(p70, p71) -- GoldShine | line: 885
        -- upvalues: Debris (copy), TweenService (copy), v2 (copy), v3 (copy)
        local v67 = p71:FindFirstChild("Interior", true) or p71.PrimaryPart or p71:FindFirstChildWhichIsA("BasePart")

        if not v67 then
            return
        end

        local BoundingBox, BoundingBox2 = p71:GetBoundingBox()

        p70.Modules.Sound.Play("Twinkle")
        p70:Shockwave(BoundingBox.Position - Vector3.new(0, BoundingBox2.Y / 2 - 0.15, 0), 20, 0.6, v2)

        local Highlight = Instance.new("Highlight")

        Highlight.Name = "EarlyLeaveShine"
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
        Highlight.FillColor = v2
        Highlight.OutlineColor = v3
        Highlight.FillTransparency = 1
        Highlight.OutlineTransparency = 1
        Highlight.Adornee = p71
        Highlight.Parent = p71
        TweenService:Create(Highlight, TweenInfo.new(0.12), {
            FillTransparency = 0.45,
            OutlineTransparency = 0
        }):Play()
        task.delay(0.2, function() -- line: 908
            -- upvalues: Highlight (copy), TweenService (copy)
            if Highlight.Parent then
                TweenService:Create(Highlight, TweenInfo.new(0.9), {
                    FillTransparency = 1,
                    OutlineTransparency = 1
                }):Play()
            end
        end)
        Debris:AddItem(Highlight, 1.3)

        local PointLight = Instance.new("PointLight")

        PointLight.Color = v2
        PointLight.Brightness = 0.55
        PointLight.Range = 12
        PointLight.Parent = v67
        TweenService:Create(PointLight, TweenInfo.new(0.7), {
            Brightness = 0
        }):Play()
        Debris:AddItem(PointLight, 0.8)

        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Texture = "rbxassetid://6967022163"
        ParticleEmitter.Color = ColorSequence.new(v3)
        ParticleEmitter.LightEmission = 1
        ParticleEmitter.LightInfluence = 0
        ParticleEmitter.LockedToPart = true
        ParticleEmitter.Lifetime = NumberRange.new(0.3)
        ParticleEmitter.Speed = NumberRange.new(0)
        ParticleEmitter.Rate = 0
        ParticleEmitter.Rotation = NumberRange.new(0, 360)
        ParticleEmitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, BoundingBox2.Y * 0.6),
            NumberSequenceKeypoint.new(1, BoundingBox2.Y * 1.6)
        })
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(1, 1)
        })
        ParticleEmitter.Parent = v67
        ParticleEmitter:Emit(1)
        task.delay(0.09, function() -- line: 946
            -- upvalues: ParticleEmitter (copy)
            if ParticleEmitter.Parent then
                ParticleEmitter:Emit(1)
            end
        end)
        Debris:AddItem(ParticleEmitter, 0.6)
        p70:LightThroughBars(v67, 1)

        local ParticleEmitter2 = Instance.new("ParticleEmitter")

        ParticleEmitter2.Name = "EarlyLeaveGlimmer"
        ParticleEmitter2.Texture = "rbxassetid://122774206578249"
        ParticleEmitter2.Color = ColorSequence.new(v3, v2)
        ParticleEmitter2.LightEmission = 1
        ParticleEmitter2.LightInfluence = 0
        ParticleEmitter2.Lifetime = NumberRange.new(0.6, 1)
        ParticleEmitter2.Rate = 3
        ParticleEmitter2.Speed = NumberRange.new(0.5, 1.5)
        ParticleEmitter2.SpreadAngle = Vector2.new(180, 180)
        ParticleEmitter2.Rotation = NumberRange.new(0, 360)
        ParticleEmitter2.RotSpeed = NumberRange.new(-40, 40)
        ParticleEmitter2.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.3, 1.1, 0.3),
            NumberSequenceKeypoint.new(1, 0)
        })
        ParticleEmitter2.Parent = v67
    end,
    LightThroughBars = function(_, p73, p74) -- LightThroughBars | line: 975
        -- upvalues: Debris (copy), Emitter (copy), v2 (copy), v3 (copy)
        local v69 = Emitter(p73, {
            Texture = "rbxassetid://10439119562",
            Drag = 4,
            Color = ColorSequence.new(v3, v2),
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Rotation = NumberRange.new(90),
            Speed = NumberRange.new(9, 17),
            SpreadAngle = Vector2.new(180, 180),
            Lifetime = NumberRange.new(0.35, 0.55),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1.1, 0.3),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Transparency = NumberSequence.new(0.1, 1)
        })

        v69:Emit((math.floor(p74 * 24)))

        local v71 = Emitter(p73, {
            Texture = "rbxassetid://122774206578249",
            Drag = 2,
            Color = ColorSequence.new(v3),
            Speed = NumberRange.new(3, 8),
            SpreadAngle = Vector2.new(180, 180),
            Lifetime = NumberRange.new(0.5, 0.9),
            Rotation = NumberRange.new(0, 360),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.25, 1.6, 0.4),
                NumberSequenceKeypoint.new(1, 0)
            })
        })

        v71:Emit((math.floor(p74 * 8)))
        Debris:AddItem(v69, 1)
        Debris:AddItem(v71, 1.2)
    end,
    Wrap = function(_, p76) -- Wrap | line: 1011
        -- upvalues: v5 (copy), v6 (copy), t2 (copy), t3 (copy)
        local Pivot = p76:GetPivot()
        local v73 = Vector3.new(1, 1, 1) * 1e999
        local v74 = Vector3.new(-1, -1, -1, -0) * 1e999

        for _, descendant in ipairs(p76:GetDescendants()) do
            if descendant:IsA("BasePart") and not t2[descendant.Name] then
                for _, v77 in ipairs(t3) do
                    local v78 = Pivot:PointToObjectSpace(descendant.CFrame:PointToWorldSpace(v77 * descendant.Size / 2))

                    v73 = v73:Min(v78)
                    v74 = v74:Max(v78)
                end
            end
        end

        if v73.X > v74.X then
            return nil
        end

        local v79 = Pivot * CFrame.new((v73 + v74) / 2)
        local v80 = v74 - v73
        local v81 = v80 / 2

        local function strip(p77, p78, p79, p80, p81) -- line: 1031
            -- upvalues: v79 (copy)
            local Part = Instance.new("Part")

            Part.Name = p77
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.CastShadow = false
            Part.Material = Enum.Material.SmoothPlastic
            Part.Color = p80
            Part.Size = p79
            Part.CFrame = v79 * p78
            Part.Parent = p81

            return Part
        end

        local v82 = CFrame.new(0, v81.Y + 0.07, 0)
        local v84 = Vector3.new(0.7, 0.14, v80.Z + 0.28)
        local Part = Instance.new("Part")

        Part.Name = "Ribbon"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Material = Enum.Material.SmoothPlastic
        Part.Color = v5
        Part.Size = v84
        Part.CFrame = v79 * v82
        Part.Parent = p76

        local v85 = CFrame.new(0, v81.Y + 0.07, 0)
        local v87 = Vector3.new(v80.X + 0.28, 0.14, 0.7)
        local Part2 = Instance.new("Part")

        Part2.Name = "Ribbon"
        Part2.Anchored = true
        Part2.CanCollide = false
        Part2.CanQuery = false
        Part2.CanTouch = false
        Part2.CastShadow = false
        Part2.Material = Enum.Material.SmoothPlastic
        Part2.Color = v5
        Part2.Size = v87
        Part2.CFrame = v79 * v85
        Part2.Parent = p76

        for _, v88 in ipairs({ -1, 1 }) do
            local v89 = CFrame.new(0, 0, v88 * (v81.Z + 0.07))
            local v90 = Vector3.new(0.7, v80.Y, 0.14)
            local Part = Instance.new("Part")

            Part.Name = "Ribbon"
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.CastShadow = false
            Part.Material = Enum.Material.SmoothPlastic
            Part.Color = v5
            Part.Size = v90
            Part.CFrame = v79 * v89
            Part.Parent = p76

            local v91 = CFrame.new(v88 * (v81.X + 0.07), 0, 0)
            local v92 = Vector3.new(0.14, v80.Y, 0.7)
            local Part2 = Instance.new("Part")

            Part2.Name = "Ribbon"
            Part2.Anchored = true
            Part2.CanCollide = false
            Part2.CanQuery = false
            Part2.CanTouch = false
            Part2.CastShadow = false
            Part2.Material = Enum.Material.SmoothPlastic
            Part2.Color = v5
            Part2.Size = v92
            Part2.CFrame = v79 * v91
            Part2.Parent = p76
        end

        local Model = Instance.new("Model")

        Model.Name = "Bow"

        local v93 = v81.Y + 0.14
        local v94 = CFrame.new(0, v93 + 0.3, 0)
        local Part3 = Instance.new("Part")

        Part3.Name = "Knot"
        Part3.Anchored = true
        Part3.CanCollide = false
        Part3.CanQuery = false
        Part3.CanTouch = false
        Part3.CastShadow = false
        Part3.Material = Enum.Material.SmoothPlastic
        Part3.Color = v6
        Part3.Size = Vector3.new(0.62, 0.62, 0.62)
        Part3.CFrame = v79 * v94
        Part3.Parent = Model

        for _, v95 in ipairs({ -1, 1 }) do
            local v98 = CFrame.new(v95 * 0.78, v93 + 0.55, 0) * CFrame.Angles(0, 0, (math.rad(v95 * 32)))
            local Part = Instance.new("Part")

            Part.Name = "Loop"
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.CastShadow = false
            Part.Material = Enum.Material.SmoothPlastic
            Part.Color = v5
            Part.Size = Vector3.new(1.5, 0.75, 0.38)
            Part.CFrame = v79 * v98
            Part.Parent = Model

            local v101 = CFrame.new(v95 * 0.32, v93 - 0.2, v81.Z + 0.14 + 0.08) * CFrame.Angles(0, 0, (math.rad(v95 * 14)))
            local Part2 = Instance.new("Part")

            Part2.Name = "Tail"
            Part2.Anchored = true
            Part2.CanCollide = false
            Part2.CanQuery = false
            Part2.CanTouch = false
            Part2.CastShadow = false
            Part2.Material = Enum.Material.SmoothPlastic
            Part2.Color = v6
            Part2.Size = Vector3.new(0.42, 1.1, 0.12)
            Part2.CFrame = v79 * v101
            Part2.Parent = Model
        end

        Model.PrimaryPart = Part3
        Model.Parent = p76
        Model:ScaleTo(0.15)

        return Model
    end,
    PopBow = function(p82, p83) -- PopBow | line: 1067
        -- upvalues: Debris (copy), TweenService (copy), Emitter (copy), v3 (copy)
        local Bow = p83:FindFirstChild("Bow")

        if not (Bow and Bow:IsA("Model") and Bow.PrimaryPart) then
            return
        end

        p82:Sting("BrightPop", 1.05, 1.2)
        p82:Sting("EarlyLeaveChime", 1, 1.1)

        local v102 = Emitter(Bow.PrimaryPart, {
            Texture = "rbxassetid://122774206578249",
            Drag = 3,
            Color = ColorSequence.new(v3),
            Speed = NumberRange.new(4, 9),
            SpreadAngle = Vector2.new(70, 70),
            EmissionDirection = Enum.NormalId.Top,
            Lifetime = NumberRange.new(0.45, 0.8),
            Rotation = NumberRange.new(0, 360),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.25, 1.3, 0.3),
                NumberSequenceKeypoint.new(1, 0)
            })
        })

        v102:Emit(10)
        Debris:AddItem(v102, 1)
        task.spawn(function() -- line: 1092
            -- upvalues: p82 (copy), Bow (copy), TweenService (copy)
            p82:Tween(0.5, function(p84) -- line: 1093
                -- upvalues: Bow (copy), TweenService (copy)
                if Bow.Parent then
                    Bow:ScaleTo(0.15 + 0.85 * TweenService:GetValue(p84, Enum.EasingStyle.Back, Enum.EasingDirection.Out))
                end
            end)
        end)
    end,
    Unwrap = function(p85, p86) -- Unwrap | line: 1101
        -- upvalues: TweenService (copy)
        local EarlyLeaveTag = p86:FindFirstChild("EarlyLeaveTag")

        if EarlyLeaveTag then
            EarlyLeaveTag:Destroy()
        end

        local Position = p86:GetBoundingBox().Position
        local t7 = {}
        local Bow = p86:FindFirstChild("Bow")

        for _, descendant in ipairs(p86:GetDescendants()) do
            if descendant:IsA("BasePart") and (descendant.Name == "Ribbon" or Bow ~= nil and descendant:IsDescendantOf(Bow)) then
                local v103 = descendant.Position - Position
                local Unit = if v103.Magnitude > 0.01 then v103.Unit else Vector3.new(0, 1, 0)

                table.insert(t7, {
                    Part = descendant,
                    From = descendant.CFrame,
                    Away = Unit + Vector3.new(0, 0.6, 0)
                })
            end
        end

        p85:Sting("EarlyLeaveChime", 1.12, 1)
        p85:Sting("CashCollect", 1, 1.2)

        local v104 = p86:FindFirstChild("Interior", true) or p86.PrimaryPart

        if v104 then
            p85:LightThroughBars(v104, 1.6)
        end

        task.spawn(function() -- line: 1123
            -- upvalues: p85 (copy), p86 (copy), t7 (copy), TweenService (copy)
            p85:Tween(0.4, function(p87) -- line: 1124
                -- upvalues: t7 (copy), TweenService (copy)
                local Value = TweenService:GetValue(p87, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

                for _, v105 in ipairs(t7) do
                    if v105.Part.Parent then
                        v105.Part.CFrame = (v105.From + v105.Away * 2.4 * Value) * CFrame.Angles(0, Value * 3.141592653589793, Value * 0.6)
                        v105.Part.Transparency = Value
                    end
                end
            end)

            local Pivot = p86:GetPivot()
            local Scale = p86:GetScale()

            p85:Tween(0.35, function(p88) -- line: 1135
                -- upvalues: Pivot (copy), Scale (copy), p86 (copy), TweenService (copy)
                if p86.Parent then
                    p86:ScaleTo((math.max(Scale * (1 - TweenService:GetValue(p88, Enum.EasingStyle.Back, Enum.EasingDirection.In)), 0.02)))
                    p86:PivotTo(Pivot)
                end
            end)
        end)
    end,
    PullCage = function(p89, p90, p91, p92, p93) -- PullCage | line: 1145
        -- upvalues: Debris (copy), Arc (copy), Emitter (copy), v3 (copy)
        local EarlyLeaveRewardConfig = p89.Config.EarlyLeaveRewardConfig

        local function v107() -- line: 1147
            -- upvalues: p89 (copy), EarlyLeaveRewardConfig (copy)
            return p89.Content.FishingObjects:GetInstance(EarlyLeaveRewardConfig.CageName)
        end

        local ok, result = pcall(v107)

        if ok and result then
            p89:Anchor(result)
            p89:Gild(result)

            local BoundingBox, BoundingBox2 = result:GetBoundingBox()
            local v108 = BoundingBox2.Y / 2
            local v109 = result:GetPivot().Position.Y - (BoundingBox.Position.Y - v108)
            local v111 = Vector3.new(p91.X, p92 + v109, p91.Z)
            local v113 = Vector3.new(p90.X, p93 - BoundingBox2.Y, p90.Z)
            local v115 = Vector3.new(p90.X, p93 + v108, p90.Z)

            result:PivotTo(CFrame.new(v113))
            p89:Wrap(result)
            result.Parent = workspace
            p89.Hauling = result

            local CameraOffset = p89.CameraOffset

            if CameraOffset then
                p89:Tween(0.25, function(p94) -- line: 1171
                    -- upvalues: p89 (copy), CameraOffset (copy)
                    p89.CameraOffset = CameraOffset:Lerp(CameraOffset * 0.85, p94)
                end)
            end

            local v116 = p89.SideOffset.Unit * 11 + Vector3.new(0, -2.5, 0)

            p89.CameraFov = 88
            p89.CameraSpeed = 11
            p89:Shake(1.8)
            p89:StopGlow()
            p89:KickFov()
            p89:Luck("Release", result)

            local v118 = p89:Ghost("EarlyLeaveGilt", Vector3.new(p90.X, p93 + 0.4, p90.Z), (Vector3.new(3, 1, 3)))

            Debris:AddItem(v118, 1.6)
            Emitter(v118, {
                Texture = "rbxassetid://16865903588",
                Acceleration = Vector3.new(0, -55, 0),
                Drag = 0.4,
                Color = ColorSequence.new(v3, Color3.fromRGB(214, 244, 255)),
                EmissionDirection = Enum.NormalId.Top,
                Speed = NumberRange.new(18, 34),
                SpreadAngle = Vector2.new(22, 22),
                Lifetime = NumberRange.new(0.8, 1.3),
                Size = NumberSequence.new(0.55, 0.3),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.05),
                    NumberSequenceKeypoint.new(0.8, 0.3),
                    NumberSequenceKeypoint.new(1, 1)
                })
            }):Emit(40)
            p89:Shockwave(Vector3.new(p90.X, p93, p90.Z), 26, 0.55)
            p89:Sting("EarlyLeaveSub", 1, 1.8)
            p89:Sting("CastImpact", 0.62, 1.2)
            p89:Sting("Magical_Shield", 1.1, 0.7)

            if p89:Effects() then
                local function v119() -- line: 1206
                    -- upvalues: p89 (copy), p90 (copy), p93 (copy)
                    p89:Effects():Splash(Vector3.new(p90.X, p93, p90.Z), 2.4)
                end

                pcall(v119)
            end

            p89:Tween(EarlyLeaveRewardConfig.RiseSeconds, function(p95) -- line: 1211
                -- upvalues: p89 (copy), result (copy), v113 (copy), v115 (copy), v116 (copy)
                local v122 = v113:Lerp(v115, 1 - (1 - p95) ^ 3)

                result:PivotTo(CFrame.new(v122) * CFrame.Angles(0, p95 * 3.141592653589793, 0))
                p89.CameraFocus = v122
                p89.CameraOffset = v116
            end)

            local v123 = p89:Effects()

            if v123 then
                local function v124() -- line: 1221
                    -- upvalues: p90 (copy), p93 (copy), v123 (copy)
                    v123:Splash(Vector3.new(p90.X, p93, p90.Z), 1.6)
                end

                pcall(v124)
            end

            p89.Modules.Sound.Play("WaterDrop")
            p89.Modules.Sound.Play("WaterPop")

            if p89.Bait then
                p89.Bait:Destroy()
                p89.Bait = nil
            end

            local Magnitude = ((v111 - v115) * Vector3.new(1, 0, 1)).Magnitude
            local v125 = Arc.Solve(Magnitude) * 2.2

            p89:Sting("WindWoosh", 0.9)
            p89.CameraFov = 62

            local v126 = result.PrimaryPart or result:FindFirstChildWhichIsA("BasePart")
            local v127 = v126 and Emitter(v126, {
                Texture = "rbxassetid://16865903588",
                LockedToPart = false,
                Acceleration = Vector3.new(0, -50, 0),
                Rate = 45,
                Color = ColorSequence.new(Color3.fromRGB(214, 244, 255)),
                Speed = NumberRange.new(0.5, 2),
                SpreadAngle = Vector2.new(180, 180),
                Lifetime = NumberRange.new(0.5, 0.8),
                Size = NumberSequence.new(0.35, 0.2),
                Transparency = NumberSequence.new(0.15, 1)
            })

            p89:Tween(EarlyLeaveRewardConfig.CageSeconds, function(p96) -- line: 1250
                -- upvalues: p89 (copy), result (copy), v111 (copy), v115 (copy), v116 (copy), v125 (copy)
                local v131 = v115:Lerp(v111, p96 ^ 0.6) + Vector3.new(0, 4 * v125 * p96 * (1 - p96), 0)

                result:PivotTo(CFrame.new(v131) * CFrame.Angles(0, p96 * 3.141592653589793 * 2, 0))
                p89.CameraFocus = v131
                p89.CameraOffset = p89.SideOffset:Lerp(v116, 1 - p96)
            end)
            p89.CameraSpeed = 5

            local v132 = CFrame.new(v111)

            result:PivotTo(v132)

            if v127 then
                v127.Rate = 0
                Debris:AddItem(v127, 1)
            end

            p89:Impact((Vector3.new(v111.X, p92 + 0.2, v111.Z)))
            p89:Tween(0.34, function(p97) -- line: 1267
                -- upvalues: result (copy), v132 (copy)
                local v135 = math.sin(p97 * 3.141592653589793)

                result:PivotTo(v132 * CFrame.new(0, v135 * 1.1, 0) * CFrame.Angles(v135 * 0.08726646259971647, 0, -v135 * 0.04363323129985824))
            end)
            p89:Sting("EarlyLeaveRattle", 1.2, 0.5)
            p89:Tween(0.2, function(p98) -- line: 1272
                -- upvalues: result (copy), v132 (copy)
                result:PivotTo(v132 * CFrame.new(0, math.sin(p98 * 3.141592653589793) * 0.25, 0))
            end)
            result:PivotTo(v132)
            p89:PopBow(result)
            p89:GoldShine(result)
            p89:GiftTag(result)

            return result
        end

        warn("early_leave_cage_prefab_missing:", EarlyLeaveRewardConfig.CageName)

        return nil
    end,
    GiftTag = function(_, p100) -- GiftTag | line: 1283
        -- upvalues: TweenService (copy), v2 (copy), v3 (copy), v4 (copy)
        local v137 = p100.PrimaryPart or p100:FindFirstChildWhichIsA("BasePart")

        if not v137 then
            return
        end

        local BoundingBox, BoundingBox2 = p100:GetBoundingBox()
        local BillboardGui = Instance.new("BillboardGui")

        BillboardGui.Name = "EarlyLeaveTag"
        BillboardGui.Size = v4
        BillboardGui.StudsOffsetWorldSpace = BoundingBox.Position - v137.Position + Vector3.new(0, BoundingBox2.Y / 2 + 1.4, 0)
        BillboardGui.AlwaysOnTop = false
        BillboardGui.LightInfluence = 0
        BillboardGui.MaxDistance = 150
        BillboardGui.Adornee = v137

        local Frame = Instance.new("Frame")

        Frame.BackgroundTransparency = 1
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.Position = UDim2.fromScale(0.5, 0.5)
        Frame.Size = UDim2.fromScale(1, 1)
        Frame.Parent = BillboardGui

        local UIScale = Instance.new("UIScale")

        UIScale.Scale = 0
        UIScale.Parent = Frame

        local TextLabel = Instance.new("TextLabel")

        TextLabel.BackgroundTransparency = 1
        TextLabel.Size = UDim2.fromScale(1, 1)
        TextLabel.Font = Enum.Font.FredokaOne
        TextLabel.TextScaled = true
        TextLabel.Text = "FREE GIFT!"
        TextLabel.TextColor3 = Color3.new(1, 1, 1)
        TextLabel.Parent = Frame

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Color = ColorSequence.new(v3, v2)
        UIGradient.Rotation = 90
        UIGradient.Parent = TextLabel

        local UIStroke = Instance.new("UIStroke")

        UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
        UIStroke.Thickness = 0.04
        UIStroke.Color = Color3.fromRGB(70, 36, 6)
        UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
        UIStroke.Parent = TextLabel

        local TextLabel2 = Instance.new("TextLabel")

        TextLabel2.Name = "Shine"
        TextLabel2.BackgroundTransparency = 1
        TextLabel2.Size = UDim2.fromScale(1, 1)
        TextLabel2.Font = TextLabel.Font
        TextLabel2.TextScaled = true
        TextLabel2.Text = "FREE GIFT!"
        TextLabel2.TextColor3 = Color3.new(1, 1, 1)
        TextLabel2.ZIndex = TextLabel.ZIndex + 1
        TextLabel2.Parent = Frame

        local UIGradient2 = Instance.new("UIGradient")

        UIGradient2.Rotation = 20
        UIGradient2.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.4, 1),
            NumberSequenceKeypoint.new(0.5, 0.15),
            NumberSequenceKeypoint.new(0.6, 1),
            NumberSequenceKeypoint.new(1, 1)
        })
        UIGradient2.Offset = Vector2.new(-1, 0)
        UIGradient2.Parent = TextLabel2
        BillboardGui.Parent = p100
        TweenService:Create(UIScale, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play()
        task.delay(0.45, function() -- line: 1355
            -- upvalues: UIScale (copy), UIGradient2 (copy), TweenService (copy)
            if UIScale.Parent then
                TweenService:Create(UIScale, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                    Scale = 1.08
                }):Play()
                TweenService:Create(UIGradient2, TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, false, 0.8999999999999999), {
                    Offset = Vector2.new(1, 0)
                }):Play()
            end
        end)
    end,
    Prompt = function(p101, p102) -- Prompt | line: 1371
        -- upvalues: Debris (copy)
        local v140 = p102:FindFirstChild("Interior", true) or p102.PrimaryPart or p102:FindFirstChildWhichIsA("BasePart")

        if v140 then
            p101.Proximity = p101.Modules.Interaction.Proximity.Create(function(p103) -- line: 1377
                -- upvalues: p101 (copy), p102 (copy), Debris (copy)
                if p101.Done then
                    return
                end

                if p101.Services.Backpack:GetCap().IsCapped then
                    p101.Utils.Messaging.Notification({
                        Text = "Backpack full! Sell some fish",
                        Style = "Error",
                        Duration = 3
                    })
                else
                    p101.Done = true
                    p101.Events.Client("EarlyLeaveReward"):Fire(true, "Claim")

                    if p103 and p103.Clear then
                        p103.Clear()
                    end

                    p101.Proximity = nil
                    Debris:AddItem(p102, 0.9)
                    p101:Unwrap(p102)
                end
            end, {
                Name = "EarlyLeaveCagePrompt",
                ObjectText = "Fish Cage",
                ActionText = "Open",
                MaxActivationDistance = 14,
                RequiresLineOfSight = false,
                Parent = v140,
                HighlightParent = p102
            })
        end
    end,
    Luck = function(p104, p105, ...) -- Luck | line: 1408
        local Charm = p104.Charm

        if not Charm then
            return
        end

        local v141 = Charm[p105]
        local ok, result = pcall(v141, Charm, ...)

        if not ok then
            warn(string.format("early_leave_luck_failed: %s %s", p105, (tostring(result))))
        end
    end,
    Cut = function(p106, p107, p108, p109) -- Cut | line: 1419
        p106.CameraFocus = p107
        p106.CameraOffset = p108
        p106.CameraSnap = true
        p106.CameraShake = 0
        p106.CameraFov = p109
        workspace.CurrentCamera.FieldOfView = p109
    end,
    CloseShot = function(p110, p111, p112) -- CloseShot | line: 1428
        local v142 = p111.Position + Vector3.new(0, 2, 0) + p112 * 6
        local v143 = -p112 * 15 + Vector3.new(0, 3.5, 0)

        p110:Cut(v142, v143, 70)
        p110:Tween(0.3, function(p113) -- line: 1432
            -- upvalues: p110 (copy), v143 (copy)
            p110.CameraOffset = v143 * (1 - 0.04 * p113)
        end)
    end,
    WatchForChestDrop = function(p114, p115) -- WatchForChestDrop | line: 1437
        local ChestDrop = p114.Config.EarlyLeaveRewardConfig.ChestDrop

        if not ChestDrop then
            return
        end

        p114.DropToken += 1

        local DropToken = p114.DropToken

        task.delay(ChestDrop.DelaySeconds, function() -- line: 1444
            -- upvalues: p114 (copy), p115 (copy), ChestDrop (copy), DropToken (copy)
            local v144 = os.clock() + ChestDrop.WindowSeconds
            local n3 = 0
            local v145

            while p114.DropToken == DropToken and os.clock() < v144 do
                local v147 = p114:WaterAhead(ChestDrop.Distance, ChestDrop.Visual and ChestDrop.Visual.DropHeight or 0)
                local v148, v149

                if v147 then
                    if not v145 or (v147 - v145).Magnitude > 20 then
                        v148 = v147
                        v149 = os.clock()
                    else
                        if os.clock() - n3 >= 0.75 then
                            local DropChest = p114.DropChest
                            local ok, result = pcall(DropChest, p114, v147, p115)

                            if not ok then
                                warn(string.format("early_leave_chest_drop_failed: %s", (tostring(result))))
                            end

                            return
                        end

                        v149 = n3
                        v148 = v145
                    end
                else
                    v149 = n3
                end

                n3 = v149
                task.wait(0.25)
                v145 = v148
            end
        end)
    end,
    Visible = function(_, p117, p118, p119) -- Visible | line: 1465
        local CurrentCamera = workspace.CurrentCamera
        local v150, v151 = CurrentCamera:WorldToViewportPoint(p117)
        local ViewportSize = CurrentCamera.ViewportSize

        if not v151
            or v150.Z <= 0
            or v150.X < ViewportSize.X * 0.12
            or v150.X > ViewportSize.X * 0.88
            or v150.Y < ViewportSize.Y * 0.12
            or v150.Y > ViewportSize.Y * 0.88 then
            return false
        end

        local t9 = {
            p118,
            p119
        }
        local CFramePosition = CurrentCamera.CFrame.Position

        for _ = 1, 6 do
            local v152 = RaycastParams.new()

            v152.FilterType = Enum.RaycastFilterType.Exclude
            v152.FilterDescendantsInstances = t9

            local v153 = workspace:Raycast(CFramePosition, p117 - CFramePosition, v152)

            if not v153 then
                return true
            end

            if not (v153.Instance:IsA("BasePart") and v153.Instance.Transparency >= 0.95) then
                return false
            end

            table.insert(t9, v153.Instance)
        end

        return false
    end,
    WaterAhead = function(p120, p121, p122) -- WaterAhead | line: 1495
        local CurrentCamera = workspace.CurrentCamera

        if p120.Running or CurrentCamera.CameraType == Enum.CameraType.Scriptable then
            return nil
        end

        local v154 = p120:Character()
        local HumanoidRootPart = v154 and v154:FindFirstChild("HumanoidRootPart")
        local Water = workspace:FindFirstChild("Water")
        local Water2 = Water and Water:FindFirstChild("Water")

        if HumanoidRootPart and Water2 then
            local LookVector = CurrentCamera.CFrame.LookVector
            local v155 = Vector3.new(LookVector.X, 0, LookVector.Z)

            if not (math.abs(LookVector.Y) > 0.6 or v155.Magnitude < 0.01) then
                local v156 = HumanoidRootPart.Position + v155.Unit * p121
                local BoundingBox, BoundingBox2 = Water2:GetBoundingBox()
                local v157 = BoundingBox:PointToObjectSpace(v156)
                local v158 = math.abs(v157.X) > BoundingBox2.X / 2
                local v159 = if not v158 then math.abs(v157.Z) > BoundingBox2.Z / 2 else nil

                if not (v158 or v159) then
                    local v160 = BoundingBox.Position.Y + BoundingBox2.Y / 2
                    local v161 = RaycastParams.new()

                    v161.FilterType = Enum.RaycastFilterType.Exclude
                    v161.FilterDescendantsInstances = { v154, Water2 }
                    v161.RespectCanCollide = true

                    local v163 = workspace:Raycast(Vector3.new(v156.X, v160 + 300, v156.Z), Vector3.new(0, -600, 0), v161)

                    if not (v163 and v163.Position.Y > v160 - 1) then
                        local v164 = Vector3.new(v156.X, v160, v156.Z)

                        if p120:Visible(v164 + Vector3.new(0, 3, 0), v154, Water2) and p120:Visible(v164 + Vector3.new(0, (p122 or 0) * 0.5, 0), v154, Water2) then
                            return v164
                        end
                    end
                end
            end

            return nil
        end

        return nil
    end,
    DropChest = function(p123, p124, p125) -- DropChest | line: 1537
        local ChestDrop = p123.Config.EarlyLeaveRewardConfig.ChestDrop
        local AdminChest = p123.Controllers.Map.AdminChest
        local Instance = p123.Content.FishingObjects:GetInstance(ChestDrop.Item)

        if Instance and AdminChest then
            if not p125 then
                p123.Events.Client("EarlyLeaveReward"):Fire(true, "ChestDropped")
            end

            Instance:ScaleTo(ChestDrop.Scale)

            local BoundingBox, BoundingBox2 = Instance:GetBoundingBox()
            local v167 = p124 + Vector3.new(0, Instance:GetPivot().Position.Y - (BoundingBox.Position.Y - BoundingBox2.Y / 2), 0)
            local v168 = p123:Character()
            local v169 = if v168 then v168:GetPivot().Position else v167 + Vector3.new(0, 0, 1)
            local v170 = CFrame.lookAt(v167, (Vector3.new(v169.X, v167.Y, v169.Z))) * CFrame.Angles(0, 3.141592653589793, 0)

            task.spawn(function() -- line: 1554
                -- upvalues: ChestDrop (copy), AdminChest (copy), Instance (copy), v170 (copy)
                local PlayAt = AdminChest.PlayAt
                local Scale, Visual = ChestDrop.Scale, ChestDrop.Visual
                local ok, result = pcall(PlayAt, AdminChest, Instance, v170, Scale, Visual)

                if not ok then
                    warn(string.format("early_leave_chest_drop_failed: %s", (tostring(result))))
                end

                Instance:Destroy()
            end)
        else
            warn(string.format("early_leave_chest_drop_missing: %s", (tostring(ChestDrop.Item))))
        end
    end,
    Run = function(p126, p127) -- Run | line: 1563
        -- upvalues: Debris (copy), HideAll (copy), LuckCharm (copy)
        p126.Running = true

        if not p127 then
            p126.Started = true
        end

        p126.RunToken = (p126.RunToken or 0) + 1

        local RunToken = p126.RunToken

        task.delay(20, function() -- line: 1570
            -- upvalues: p126 (copy), RunToken (copy)
            if p126.Running and p126.RunToken == RunToken then
                warn("early_leave_reward_timeout")
                p126.Running = false
                p126:DropHauled()
                p126:Cleanup()
            end
        end)

        local function v171() -- line: 1579
            -- upvalues: p126 (copy), p127 (copy), RunToken (copy), Debris (copy), HideAll (copy), LuckCharm (copy)
            local v172 = p126:Character()
            local HumanoidRootPart = v172 and v172:FindFirstChild("HumanoidRootPart")
            local v173 = p126.Modules.World.WorldFolder.Get()
            local SpawnLocation = v173 and v173:FindFirstChild("SpawnLocation")
            local Interactable = v173 and v173:FindFirstChild("Interactable")
            local Throw = Interactable and Interactable:FindFirstChild("Throw")
            local Part = Throw and Throw:FindFirstChild("Part")

            if HumanoidRootPart and SpawnLocation and Part then
                local EarlyLeaveRewardConfig = p126.Config.EarlyLeaveRewardConfig

                if not p127 then
                    p126.Events.Client("EarlyLeaveReward"):Fire(true, "Seen")
                end

                p126.Modules.Interaction.Dialog.CloseAll()
                HumanoidRootPart.CFrame = CFrame.new(SpawnLocation.Position + Vector3.new(0, SpawnLocation.Size.Y / 2 + 3, 0))

                local v176 = p126.Config.PotionConfig.Get(EarlyLeaveRewardConfig.LuckPotion)

                if v176 then
                    local new = LuckCharm.new
                    local v178 = math.round((v176.Luck or 0) * 100)
                    local v180 = math.round(v176.Duration / 60)
                    local ok, result = pcall(new, v178, v180)

                    if ok then
                        p126.Charm = result
                    else
                        warn(string.format("early_leave_luck_failed: new %s", (tostring(result))))
                    end
                end

                p126.Controllers.Character:Freeze()
                p126:DuckMusic()

                if not p126.Pushed then
                    p126.Pushed = true
                    HideAll.Push("EarlyLeaveReward", if p126.Charm then { p126.Charm.Gui } else {})
                end

                local Unit = (Vector3.new(0, 1, 0)):Cross((Vector3.new(0, 0, -1))).Unit

                p126.SideOffset = Unit * 15 + Vector3.new(0, 6, 0) - Vector3.new(0, 0, -6)
                p126.ChaseOffset = Unit * 7 + Vector3.new(0, 4.5, 0) - Vector3.new(0, 0, -11)
                p126:EquipRod(v172)
                p126.CameraFov = 70
                p126.CameraFocus = HumanoidRootPart.Position + Vector3.new(0, 2.5, 0)
                p126.CameraOffset = CFrame.Angles(0, -1.2217304763960306, 0) * p126.SideOffset
                p126.CameraSnap = true
                p126:StartCamera()

                local Part2 = Instance.new("Part")

                Part2.Name = "EarlyLeaveLookTarget"
                Part2.Anchored = true
                Part2.CanCollide = false
                Part2.CanQuery = false
                Part2.CanTouch = false
                Part2.Transparency = 1
                Part2.Size = Vector3.new(0.2, 0.2, 0.2)
                Part2.CFrame = CFrame.new(HumanoidRootPart.Position + Vector3.new(0, 0, -60))
                Part2.Parent = workspace
                Debris:AddItem(Part2, 10)
                p126.Controllers.Character:LookAt(Part2)
                p126:Windup()

                local v181 = p126:RodTip()

                p126:Luck("Open", function() -- line: 1646
                    -- upvalues: v181 (ref), HumanoidRootPart (copy), p126 (copy)
                    if not (v181 and v181.Parent) then
                        v181 = p126:RodTip()
                    end

                    if v181 then
                        return v181.WorldPosition
                    end

                    return HumanoidRootPart.Position + Vector3.new(0, 3, 0)
                end)
                p126:Tween(EarlyLeaveRewardConfig.LookSeconds, function(p128) -- line: 1653
                    -- upvalues: HumanoidRootPart (copy), p126 (copy)
                    local v182 = p128 * p128 * (3 - 2 * p128)

                    p126.CameraFocus = HumanoidRootPart.Position + Vector3.new(0, 2.5, 0)
                    p126.CameraOffset = CFrame.Angles(0, math.rad(-70 * (1 - v182)), 0) * p126.SideOffset
                end)

                local Position2 = HumanoidRootPart.Position
                local v184 = Position2 + Vector3.new(0, 0, -1) * EarlyLeaveRewardConfig.ThrowDistance
                local v185 = p126:WaterY(v184, Part.Position.Y)
                local v186 = Vector3.new(v184.X, v185, v184.Z)
                local v187 = p126:RodTip()

                p126:Throw(v172, if v187 then v187.WorldPosition else Position2 + Vector3.new(0, 3, 0), v186)
                p126:Tension(v186)

                local v189 = RaycastParams.new()

                v189.FilterType = Enum.RaycastFilterType.Exclude
                v189.FilterDescendantsInstances = { v172 }

                local v190 = Position2 + Vector3.new(0, 0, -1) * EarlyLeaveRewardConfig.CageDistance + Unit * 6
                local v191 = workspace:Raycast(v190 + Vector3.new(0, 30, 0), Vector3.new(0, -120, 0), v189)
                local v193 = p126:PullCage(v186, v190, if v191 then v191.Position.Y else Position2.Y - 3, v185)

                p126.Hauling = nil

                if p126.RunToken == RunToken then
                    if v193 then
                        local Position = v193:GetPivot().Position
                        local v194 = (Position + HumanoidRootPart.Position) * 0.5 + Vector3.new(0, 1.5, 0)
                        local v195 = Unit * 9 + Vector3.new(0, 4, 0) - Vector3.new(0, 0, -4)

                        p126.CameraFov = 62
                        p126:Tween(EarlyLeaveRewardConfig.RevealSeconds, function(p129) -- line: 1689
                            -- upvalues: Position (copy), v194 (copy), v195 (copy), p126 (copy)
                            p126.CameraFocus = Position:Lerp(v194, p129)
                            p126.CameraOffset = v195
                        end)
                    end

                    p126:CloseShot(HumanoidRootPart, (Vector3.new(0, 0, -1)))

                    if v176 then
                        task.spawn(function() -- line: 1697
                            -- upvalues: v176 (copy), p126 (copy)
                            p126:Luck("Collect", v176.Button)
                        end)
                    end

                    p126:Cleanup()

                    local v196 = if v193 then p127 else nil

                    if not v193 or not v196 then
                        if v193 then
                            p126.Cage = v193
                            p126:Prompt(v193)
                            p126.Utils.Messaging.Notification({
                                Text = "<font color=\"#FFC800\">Fish Cage</font> caught! Open it before you go",
                                Duration = 6,
                                Sound = "Magic_Logo"
                            })
                        end
                    else
                        Debris:AddItem(v193, 6)
                    end

                    p126:WatchForChestDrop(p127)
                elseif v193 then
                    v193:Destroy()
                end
            elseif not p127 then
                p126.Started = false
            end
        end

        local ok, result = pcall(v171)

        if p126.RunToken ~= RunToken then
            return
        end

        p126.Running = false
        p126.NeedsUnfreeze = true

        if ok then
            return
        end

        warn("early_leave_reward_failed:", result)
        p126:DropHauled()
        p126:Cleanup()
    end,
    DropHauled = function(p130) -- DropHauled | line: 1729
        local Hauling = p130.Hauling

        p130.Hauling = nil

        if Hauling and Hauling ~= p130.Cage then
            Hauling:Destroy()
        end
    end,
    Replay = function(p131) -- Replay | line: 1737
        if not p131.Running then
            if p131.Cage then
                warn("[CMDR] EscGift cutscene: this player still has the real cage unopened")
            elseif not p131:Character() or workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                warn("[CMDR] EscGift cutscene: no character, or another scene has the camera")
            else
                task.spawn(function() -- line: 1749
                    -- upvalues: p131 (copy)
                    p131:Run(true)
                end)
            end
        end
    end,
    Init = function(p132) -- Init | line: 1754
        -- upvalues: Players (copy), GuiService (copy), ContentProvider (copy)
        p132.Running = false
        p132.Done = false
        p132.Started = false
        p132.NeedsUnfreeze = false
        p132.Pushed = false
        p132.Bait = nil
        p132.Cage = nil
        p132.Bed = nil
        p132.MusicVolume = nil
        p132.WindupStarted = nil
        p132.RodEquippedByUs = nil
        p132.Proximity = nil
        p132.CameraFocus = nil
        p132.CameraOffset = nil
        p132.CameraSnap = false
        p132.SideOffset = Vector3.new(0, 6, 15)
        p132.Glow = nil
        p132.Hauling = nil
        p132.Charm = nil
        p132.CameraBound = false
        p132.DropToken = 0
        p132.GlowTexture = "rbxassetid://115477331088510"
        task.spawn(function() -- line: 1777
            -- upvalues: p132 (copy), ContentProvider (copy)
            local function v197() -- line: 1778
                -- upvalues: p132 (copy), ContentProvider (copy)
                ContentProvider:PreloadAsync({
                    "rbxassetid://115477331088510"
                }, function(_, p134) -- line: 1779
                    -- upvalues: p132 (copy)
                    if p134 ~= Enum.AssetFetchStatus.Success then
                        p132.GlowTexture = "rbxassetid://5076152048"
                    end
                end)
            end

            pcall(v197)
        end)
        GuiService.MenuOpened:Connect(function() -- line: 1787
            -- upvalues: p132 (copy)
            if p132:CanRun() then
                task.spawn(function() -- line: 1791
                    -- upvalues: p132 (copy)
                    p132:Run()
                end)
            end
        end)
        GuiService.MenuClosed:Connect(function() -- line: 1796
            -- upvalues: p132 (copy)
            if p132.NeedsUnfreeze and not p132.Running then
                p132.NeedsUnfreeze = false
                p132.Controllers.Character:Unfreeze()
            end
        end)
        p132.PlayerData:OnUpdate("IsEarlyLeaveRewardClaimed", function(p135) -- line: 1803
            -- upvalues: p132 (copy)
            if p135 then
                p132.Done = true
            end
        end)
        Players.LocalPlayer.CharacterAdded:Connect(function() -- line: 1809
            -- upvalues: p132 (copy)
            if p132.Running then
                p132.Running = false
                p132:Cleanup()
            end
        end)
    end
}
