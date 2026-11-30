-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local v1 = Color3.fromRGB(60, 255, 90)
local v2 = Color3.fromRGB(255, 190, 90)
local v3 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v4 = TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, 0)
local v5 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local t1 = {}

local function ease(p1) -- line: 33
    local v6 = math.clamp(p1, 0, 1)

    if v6 < 0.5 then
        return v6 * 2 * v6
    end

    return 1 - (v6 * -2 + 2) ^ 2 / 2
end

function t1.VolcanoConfig(p2) -- line: 38
    return p2.Config.VolcanoConfig
end

function t1.Mask(p3) -- line: 42
    -- upvalues: Players (copy)
    local Attribute = Players.LocalPlayer:GetAttribute(p3:VolcanoConfig().LeverAttribute)

    if type(Attribute) == "number" then
        return Attribute
    end

    return 0
end

function t1.Sound(p4, p5) -- line: 47
    local function v7() -- line: 48
        -- upvalues: p4 (copy), p5 (copy)
        p4.Modules.Sound.Play(p5)
    end

    pcall(v7)
end

function t1.Notify(p6, p7, p8) -- line: 53
    p6.Utils.Messaging.Notification({
        Duration = 3,
        Text = p7,
        Style = p8
    })
end

function t1.Controls(_) -- line: 57
    -- upvalues: Players (copy)
    local function v8() -- line: 58
        -- upvalues: Players (copy)
        local PlayerModule = Players.LocalPlayer:WaitForChild("PlayerScripts"):FindFirstChild("PlayerModule")

        return PlayerModule and require(PlayerModule):GetControls()
    end

    local ok, result = pcall(v8)

    return if ok then result else nil
end

function t1.Save(p10, p11, p12) -- line: 66
    local LeverSaved = p10.LeverSaved

    LeverSaved[p11] = LeverSaved[p11] or {}

    if LeverSaved[p11][p12] == nil then
        LeverSaved[p11][p12] = p11[p12]
    end

    return LeverSaved[p11][p12]
end

function t1.MakePrompt(p13, p14) -- line: 77
    if p13.LeverPrompts[p14] then
        return
    end

    local Model = p13.LeverParts[p14].Model
    local v9 = Model and Model.PrimaryPart
    local Prompt = v9 and v9:FindFirstChild("Prompt")

    if not Prompt then
        return
    end

    p13.LeverPrompts[p14] = p13.Modules.Interaction.Proximity.Create(function() -- line: 87
        -- upvalues: p13 (copy), p14 (copy)
        p13:Pull(p14)
    end, {
        Name = "LeverPrompt",
        ActionText = "Pull",
        HoldDuration = 0.4,
        MaxActivationDistance = 8,
        Parent = Prompt,
        HighlightParent = Model,
        ObjectText = "Lever " .. p14
    })
end

function t1.ClearPrompt(p15, p16) -- line: 100
    local v10 = p15.LeverPrompts[p16]

    if v10 then
        v10.Clear()
        p15.LeverPrompts[p16] = nil
    end
end

function t1.Pull(p17, p18) -- line: 109
    local v11 = p17.LeverPrompts[p18]

    if v11 then
        p17.Modules.Interaction.Proximity.SetEnabled(v11.Instance, false)
    end

    p17.Events.Client("Volcano"):Fire(true, "PullLever", p18)

    local LeverToken = p17.LeverToken

    task.delay(1.5, function() -- line: 118
        -- upvalues: p17 (copy), p18 (copy), LeverToken (copy)
        local v12 = p17.LeverToken == LeverToken and p17.LeverPrompts[p18]

        if v12 and v12.Instance then
            p17.Modules.Interaction.Proximity.SetEnabled(v12.Instance, true)
        end
    end)
end

function t1.ShowPulled(p19, p20, p21) -- line: 128
    -- upvalues: TweenService (copy), Debris (copy), v1 (copy), v3 (copy), v4 (copy), v5 (copy)
    local v13 = p19.LeverParts[p20]
    local Model = v13.Model
    local v14 = Model and Model:FindFirstChild("Handle")
    local v15 = Model and Model:FindFirstChild("Grip")
    local v16 = Model and Model:FindFirstChild("Axle")
    local v17 = Model and Model:FindFirstChild("Lamp")

    if v14 and v15 and v16 then
        local v18 = v16.CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
        local v19 = v18:ToObjectSpace(p19:Save(v14, "CFrame"))
        local v20 = v18:ToObjectSpace(p19:Save(v15, "CFrame"))
        local v21 = 2 * (Model:GetAttribute("Tilt") or 35)

        local function swing(p22) -- line: 141
            -- upvalues: v18 (copy), v19 (copy), v20 (copy), v14 (copy), v15 (copy)
            local v24 = v18 * CFrame.Angles(0, 0, (math.rad(p22)))

            v14.CFrame = v24 * v19
            v15.CFrame = v24 * v20
        end

        p19:Save(v15, "Color")

        if p21 then
            local NumberValue = Instance.new("NumberValue")

            NumberValue.Changed:Connect(swing)

            local tween = TweenService:Create(NumberValue, v3, {
                Value = -8
            })
            local Completed = tween.Completed

            Completed:Once(function() -- line: 151
                -- upvalues: p19 (copy), Model (copy), v21 (copy), NumberValue (copy), v15 (copy), v16 (copy), TweenService (copy), v1 (copy), v4 (copy)
                local tween = TweenService:Create(NumberValue, v4, {
                    Value = v21
                })

                tween.Completed:Once(function() -- line: 153
                    -- upvalues: NumberValue (copy)
                    NumberValue:Destroy()
                end)
                tween:Play()
                p19:Sound("Swoosh")
                v15.Color = Color3.new(1, 1, 1)
                TweenService:Create(v15, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Color = v1
                }):Play()
                task.delay(v4.Time * 0.6, function() -- line: 161
                    -- upvalues: p19 (copy), Model (copy), v16 (copy)
                    p19:LeverClick(Model, v16)
                end)
            end)
            tween:Play()
        else
            local v27 = v18 * CFrame.Angles(0, 0, (math.rad(v21)))

            v14.CFrame = v27 * v19
            v15.CFrame = v27 * v20
            v15.Color = v1
        end
    end

    if v17 then
        p19:Save(v17, "Color")
        v17.Color = v1
    end

    local Orb = v13.Orb

    if not Orb then
        return
    end

    p19:Save(Orb, "Color")

    local PointLight = Orb:FindFirstChildOfClass("PointLight")
    local Beam = Orb:FindFirstChildOfClass("Beam")

    if PointLight then
        p19:Save(PointLight, "Color")
        p19:Save(PointLight, "Brightness")
        PointLight.Color = v1
    end

    if Beam then
        p19:Save(Beam, "Color")
        Beam.Color = ColorSequence.new(v1)
    end

    if not p21 then
        Orb.Color = v1

        return
    end

    TweenService:Create(Orb, v5, {
        Color = v1
    }):Play()

    if PointLight then
        local Brightness = PointLight.Brightness

        PointLight.Brightness = Brightness * 4
        TweenService:Create(PointLight, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Brightness = Brightness
        }):Play()
    end

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Orb

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Lifetime = NumberRange.new(0.6, 1.2)
    ParticleEmitter.Speed = NumberRange.new(8, 16)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Drag = 3
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.4),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.Color = ColorSequence.new(v1, Color3.fromRGB(200, 255, 120))
    ParticleEmitter.Parent = Attachment
    ParticleEmitter:Emit(40)
    Debris:AddItem(Attachment, 2)
    p19:Sound("Power_Upgrade")
end

function t1.LeverClick(p23, p24, p25) -- line: 219
    -- upvalues: RunService (copy), Debris (copy)
    if p24 and p24.Parent and p25 then
        local Attachment = Instance.new("Attachment")

        Attachment.Parent = p25

        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Rate = 0
        ParticleEmitter.Lifetime = NumberRange.new(0.3, 0.6)
        ParticleEmitter.Speed = NumberRange.new(6, 12)
        ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
        ParticleEmitter.Drag = 4
        ParticleEmitter.LightEmission = 1
        ParticleEmitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.25),
            NumberSequenceKeypoint.new(1, 0)
        })
        ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 230, 150), Color3.fromRGB(255, 120, 40))
        ParticleEmitter.Parent = Attachment
        ParticleEmitter:Emit(18)
        Debris:AddItem(Attachment, 1)
        p23:Sound("Magical_Pop")

        if p24.PrimaryPart then
            local t2 = {}

            for _, v28 in { "Base", "CheekFront", "CheekBack", "Axle", "Lamp" } do
                local v29 = p24:FindFirstChild(v28)

                if v29 then
                    t2[v29] = p23:Save(v29, "CFrame")
                end
            end

            local v30 = os.clock() + 0.18
            local connection

            connection = RunService.Heartbeat:Connect(function() -- line: 249
                -- upvalues: p24 (copy), t2 (copy), v30 (copy), connection (ref)
                local v31 = v30 - os.clock()

                if v31 <= 0 or not p24.Parent then
                    connection:Disconnect()

                    for v32, v33 in t2 do
                        v32.CFrame = v33
                    end
                else
                    local v34 = v31 / 0.18 * 0.08
                    local v35 = CFrame.new((math.random() - 0.5) * v34, (math.random() - 0.5) * v34 * 0.5, (math.random() - 0.5) * v34)

                    for v36, v37 in t2 do
                        v36.CFrame = v35 * v37
                    end
                end
            end)
        end
    end
end

function t1.RestoreLever(p26, p27) -- line: 267
    local v38 = p26.LeverParts[p27]
    local t3 = {}

    for _, v39 in { "Handle", "Grip", "Lamp" } do
        local v40 = v38.Model and v38.Model:FindFirstChild(v39)

        if v40 then
            table.insert(t3, v40)
        end
    end

    if v38.Orb then
        table.insert(t3, v38.Orb)
        table.insert(t3, v38.Orb:FindFirstChildOfClass("PointLight"))
        table.insert(t3, v38.Orb:FindFirstChildOfClass("Beam"))
    end

    for _, v41 in t3 do
        for v42, v43 in p26.LeverSaved[v41] or {} do
            v41[v42] = v43
        end
    end
end

function t1.SetDoor(p28, p29) -- line: 291
    local Door = p28.Door

    if Door then
        for _, child in Door:GetChildren() do
            local v44 = child:IsA("Model") and child.PrimaryPart
            local Side = child:GetAttribute("Side")

            if v44 and Side then
                local v45 = p28:Save(v44, "CFrame") * CFrame.new(Side * v44.Size.X / 2, 0, v44.Size.Z / 2)
                local v47 = v45 * CFrame.Angles(0, math.rad(Side * 85 * p29), 0)

                for _, descendant in child:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        descendant.CFrame = v47 * v45:ToObjectSpace(p28:Save(descendant, "CFrame"))

                        if p29 >= 1 then
                            p28:Save(descendant, "CanCollide")
                            descendant.CanCollide = false
                        end
                    end
                end
            end
        end
    end
end

function t1.Seams(p30) -- line: 317
    local t4 = {}

    for _, v48 in p30.Door and p30.Door:GetDescendants() or {} do
        if v48:IsA("BasePart") and v48.Name == "Seam" then
            p30:Save(v48, "Color")
            table.insert(t4, v48)
        end
    end

    return t4
end

function t1.Glow(p31) -- line: 328
    if p31.DoorGlow then
        return p31.DoorGlow
    end

    local Slab = p31.Door.LeafL.Slab
    local Slab2 = p31.Door.LeafR.Slab
    local v49 = (p31:Save(Slab, "CFrame").Position + p31:Save(Slab2, "CFrame").Position) / 2
    local LookVector = Slab.CFrame.LookVector
    local Part = Instance.new("Part")

    Part.Name = "DoorGlow"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.CFrame = CFrame.new(v49 - LookVector * 6)
    Part.Parent = p31.LeverFX

    local PointLight = Instance.new("PointLight")

    PointLight.Color = Color3.fromRGB(255, 160, 80)
    PointLight.Brightness = 0
    PointLight.Range = 0
    PointLight.Shadows = false
    PointLight.Parent = Part
    p31.DoorGlow = PointLight

    return PointLight
end

function t1.PlayDoor(p32) -- line: 354
    -- upvalues: Players (copy), RunService (copy), v2 (copy)
    local CurrentCamera = workspace.CurrentCamera
    local Door = p32.Door
    local Humanoid, v50

    if rawget(p32, "DoorShow") then
        v50 = true
    elseif CurrentCamera and Door and Door:FindFirstChild("LeafL") and Door:FindFirstChild("LeafR") then
        local Character = Players.LocalPlayer.Character

        Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        v50 = false
    else
        v50 = true
    end

    if v50 then
        p32:SetDoor(1)

        return
    end

    local Slab, v51, v52, v53, t5

    if not Humanoid or Humanoid.Health <= 0 then
        p32:PlayDoorAfterRespawn()

        return
    else
        Slab = Door.LeafL.Slab

        local Slab2 = Door.LeafR.Slab

        v51 = (Slab.Position + Slab2.Position) / 2

        local LookVector = Slab.CFrame.LookVector

        v52 = CFrame.lookAt(v51 + LookVector * 34 + Vector3.new(0, 2, 0), v51 + Vector3.new(0, 2, 0))
        v53 = CFrame.lookAt(v51 + LookVector * 15 - Vector3.new(0, 5, 0), v51 - LookVector * 8 - Vector3.new(0, 4, 0))
        t5 = {
            Saved = CurrentCamera.CFrame,
            SavedType = CurrentCamera.CameraType,
            Controls = p32:Controls()
        }
        p32.DoorShow = t5

        if t5.Controls then
            t5.Controls:Disable()
        end
    end

    CurrentCamera.CameraType = Enum.CameraType.Scriptable

    local v55 = p32:Seams()
    local v56 = p32:Glow()
    local t6 = {}

    local function beat(p33, p34, p35, p36) -- line: 381
        -- upvalues: t6 (copy)
        if p34 <= p35 and not t6[p33] then
            t6[p33] = true
            p36()
        end
    end

    local elapsed = os.clock()
    local RenderStepped = RunService.RenderStepped
    local t7 = t5
    local v57 = v52
    local v58 = v53
    local v59 = v51
    local Slab2 = Slab

    t5.Render = RenderStepped:Connect(function() -- line: 388
        -- upvalues: p32 (copy), CurrentCamera (copy), v55 (copy), v56 (copy), t6 (copy), elapsed (copy), t7 (copy), v57 (copy), v58 (copy), v59 (copy), Slab2 (copy), v2 (copy)
        local v60 = os.clock() - elapsed
        local v61

        if v60 < 1 then
            local Saved = t7.Saved
            local v63 = math.clamp(v60 / 1, 0, 1)

            v61 = Saved:Lerp(v57, if v63 < 0.5 then v63 * 2 * v63 else 1 - (v63 * -2 + 2) ^ 2 / 2)
        elseif v60 < 2.3 then
            v61 = v57
        elseif v60 < 5.2 then
            local v66 = math.clamp((v60 - 2.3) / 2.9000000000000004, 0, 1)

            v61 = v57:Lerp(v58, if v66 < 0.5 then v66 * 2 * v66 else 1 - (v66 * -2 + 2) ^ 2 / 2)
        else
            local Saved = t7.Saved
            local v69 = math.clamp((v60 - 5.2) / 1, 0, 1)

            v61 = v58:Lerp(Saved, if v69 < 0.5 then v69 * 2 * v69 else 1 - (v69 * -2 + 2) ^ 2 / 2)
        end

        local n1 = 0

        if v60 > 0.7 and v60 < 2.3 then
            n1 = math.clamp((v60 - 0.7) / 1.6, 0, 1) * 0.35
        elseif v60 >= 2.3 and v60 < 3.0999999999999996 then
            n1 = 0.35 * (1 - (v60 - 2.3) / 0.8)
        end

        if n1 > 0 then
            v61 *= CFrame.new(math.noise(v60 * 20, 0.3) * n1, math.noise(0.7, v60 * 20) * n1, 0) * CFrame.Angles(0, 0, math.noise(v60 * 15, 5.1) * n1 * 0.05)
        end

        CurrentCamera.CFrame = v61

        local v73 = math.clamp((v60 - 0.7) / 1.6, 0, 1)

        for _, v74 in v55 do
            v74.Color = p32.LeverSaved[v74].Color:Lerp(v2, v73)
        end

        if v60 >= 2.3 then
            local v76 = math.clamp((v60 - 2.3) / 2.4, 0, 1)
            local v77 = if v76 < 0.5 then v76 * 2 * v76 else 1 - (v76 * -2 + 2) ^ 2 / 2

            p32:SetDoor(v77)

            if v56 then
                v56.Brightness = v77 * 1.2
                v56.Range = v77 * 24
            end
        end

        if v60 >= 0.7 and not t6.rumble then
            t6.rumble = true
            p32:Sound("Power_Upgrade")
        end

        if v60 >= 2.3 and not t6.open then
            t6.open = true
            p32:Sound("Magic_Explosion")
            p32:DoorBurst(v59 - Vector3.new(0, Slab2.Size.Y / 2 - 0.5, 0))
        end

        if v60 >= 4.699999999999999 and not t6.wide then
            t6.wide = true
            p32:Sound("Twinkle")
        end

        if v60 >= 6.2 then
            p32:EndDoor()
        end
    end)
    t5.Died = Humanoid.Died:Connect(function() -- line: 439
        -- upvalues: p32 (copy)
        p32:EndDoor()
    end)
    t5.Respawned = Players.LocalPlayer.CharacterAdded:Connect(function() -- line: 442
        -- upvalues: p32 (copy)
        p32:EndDoor()
    end)
end

function t1.PlayDoorAfterRespawn(p37) -- line: 447
    -- upvalues: Players (copy)
    local LeverToken = p37.LeverToken
    local connection

    connection = Players.LocalPlayer.CharacterAdded:Connect(function(p38) -- line: 450
        -- upvalues: p37 (copy), LeverToken (copy), connection (ref)
        connection:Disconnect()
        p38:WaitForChild("HumanoidRootPart", 10)
        task.wait(1)

        if p37.LeverToken == LeverToken then
            p37:PlayDoor()
        end
    end)
    table.insert(p37.LeverConnections, connection)
end

function t1.DoorBurst(p39, p40) -- line: 462
    -- upvalues: Debris (copy)
    local Part = Instance.new("Part")

    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(14, 0.2, 2)
    Part.CFrame = CFrame.new(p40)
    Part.Parent = p39.LeverFX

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Lifetime = NumberRange.new(1, 2)
    ParticleEmitter.Speed = NumberRange.new(6, 14)
    ParticleEmitter.SpreadAngle = Vector2.new(60, 60)
    ParticleEmitter.Acceleration = Vector3.new(0, 4, 0)
    ParticleEmitter.Drag = 1.5
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.4),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 200, 90), Color3.fromRGB(255, 70, 20))
    ParticleEmitter.Parent = Part
    ParticleEmitter:Emit(90)

    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Rate = 0
    ParticleEmitter2.Lifetime = NumberRange.new(1.5, 2.5)
    ParticleEmitter2.Speed = NumberRange.new(2, 5)
    ParticleEmitter2.SpreadAngle = Vector2.new(80, 80)
    ParticleEmitter2.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 2),
        NumberSequenceKeypoint.new(1, 6)
    })
    ParticleEmitter2.Color = ColorSequence.new(Color3.fromRGB(90, 70, 60))
    ParticleEmitter2.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.5),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter2.Parent = Part
    ParticleEmitter2:Emit(25)
    Debris:AddItem(Part, 3)
end

function t1.EndDoor(p41) -- line: 495
    -- upvalues: Players (copy), v2 (copy)
    local DoorShow = rawget(p41, "DoorShow")

    if not DoorShow then
        return
    end

    p41.DoorShow = nil

    if DoorShow.Render then
        DoorShow.Render:Disconnect()
    end

    if DoorShow.Died then
        DoorShow.Died:Disconnect()
    end

    if DoorShow.Respawned then
        DoorShow.Respawned:Disconnect()
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        local Character = Players.LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            CurrentCamera.CameraSubject = Humanoid
        end

        if DoorShow.SavedType == Enum.CameraType.Scriptable then
            CurrentCamera.CameraType = Enum.CameraType.Custom
        else
            CurrentCamera.CameraType = DoorShow.SavedType
        end
    end

    if DoorShow.Controls then
        DoorShow.Controls:Enable()
    end

    if p41.Door then
        p41:SetDoor(1)

        for _, v79 in p41:Seams() do
            v79.Color = v2
        end

        local v80 = p41:Glow()

        if v80 then
            v80.Brightness = 1.2
            v80.Range = 24
        end
    end

    p41:Notify("The door is open!", "Success")
end

function t1.Render(p42, p43) -- line: 538
    -- upvalues: v2 (copy)
    if not rawget(p42, "LeverWorld") then
        return
    end

    local v81 = p42:VolcanoConfig()
    local v82 = p42:Mask()

    for v83 in p42.LeverParts do
        if v81.Pulled(v82, v83) then
            if not p42.LeverState[v83] then
                p42.LeverState[v83] = true
                p42:ClearPrompt(v83)
                p42:ShowPulled(v83, p43)

                if p43 then
                    p42:Notify(string.format("Lever %d/%d pulled", v81.Count(v82), v81.Levers), "Success")
                end
            end
        else
            if p42.LeverState[v83] then
                p42.LeverState[v83] = nil
                p42:RestoreLever(v83)
            end

            p42:MakePrompt(v83)
        end
    end

    if v81.AllPulled(v82) and not p42.DoorOpen then
        p42.DoorOpen = true

        if p43 then
            local LeverToken = p42.LeverToken

            task.delay(0.9, function() -- line: 566
                -- upvalues: p42 (copy), LeverToken (copy)
                if p42.LeverToken == LeverToken then
                    p42:PlayDoor()
                end
            end)
        else
            p42:SetDoor(1)

            for _, v84 in p42:Seams() do
                v84.Color = v2
            end
        end
    end
end

function t1.Bind(p44, p45) -- line: 583
    -- upvalues: Players (copy)
    p44:Unbind()
    p44.LeverWorld = p45
    p44.LeverSaved = {}
    p44.LeverConnections = {}
    p44.LeverPrompts = {}
    p44.LeverState = {}
    p44.LeverToken = {}
    p44.DoorOpen = false
    p44.DoorGlow = nil

    local Folder = Instance.new("Folder")

    Folder.Name = "VolcanoFX"
    Folder.Parent = workspace
    p44.LeverFX = Folder

    local v85 = p44:VolcanoConfig()
    local v86 = p45:FindFirstChild("RimHall", true)
    local LightRow = v86 and v86:FindFirstChild("LightRow")
    local Door2 = v86 and v86:FindFirstChild("Door")

    p44.Door = Door2
    p44.LeverParts = {}

    for i = 1, v85.Levers do
        p44.LeverParts[i] = {
            Model = p45:FindFirstChild("Lever" .. i, true),
            Orb = LightRow and LightRow:FindFirstChild("Light" .. i, true)
        }
    end

    table.insert(p44.LeverConnections, Players.LocalPlayer:GetAttributeChangedSignal(v85.LeverAttribute):Connect(function() -- line: 608
        -- upvalues: p44 (copy)
        p44:Render(true)
    end))
    p44:Render(false)
end

function t1.Unbind(p46) -- line: 614
    if not rawget(p46, "LeverWorld") then
        return
    end

    p46:EndDoor()
    p46.LeverWorld = nil
    p46.LeverToken = nil

    for _, v89 in p46.LeverConnections do
        v89:Disconnect()
    end

    p46.LeverConnections = {}

    for v90 in p46.LeverPrompts do
        p46:ClearPrompt(v90)
    end

    for v91, v92 in p46.LeverSaved do
        if v91.Parent then
            for v93, v94 in v92 do
                v91[v93] = v94
            end
        end
    end

    p46.LeverSaved = {}

    if p46.LeverFX then
        p46.LeverFX:Destroy()
        p46.LeverFX = nil
    end

    p46.DoorGlow = nil
end

return t1
