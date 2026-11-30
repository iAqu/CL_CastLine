-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local v1 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local t1 = {}

local function easeOut(p1) -- line: 35
    return 1 - (1 - p1) ^ 3
end

local function easeInOut(p2) -- line: 39
    if p2 < 0.5 then
        return p2 ^ 3 * 4
    end

    return 1 - (p2 * -2 + 2) ^ 3 / 2
end

local function backOut(p3) -- line: 43
    return (p3 - 1) ^ 3 * 2.70158 + 1 + (p3 - 1) ^ 2 * 1.70158
end

local function inert(p4) -- line: 47
    for _, descendant in ipairs(p4:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            descendant.CastShadow = false
        end
    end
end

local function holoPose(p5, p6) -- line: 59
    local v2 = p6 + p5.Phase

    return CFrame.new(p5.Centre + Vector3.new(0, math.sin(v2 * 1.4) * 0.2, 0)) * CFrame.Angles(0, v2 * 0.7, 0) * CFrame.new(-p5.Lift)
end

function t1.Socket(p7, p8) -- line: 65
    local v5 = p7.KeySockets and p7.KeySockets:FindFirstChild(p7.Config.JungleConfig.SocketKey(p8))

    return if v5 and v5:IsA("Model") then v5 else nil
end

function t1.Keyhole(_, p10) -- line: 70
    local Plate = p10:FindFirstChild("Plate")
    local Keyhole = Plate and Plate:FindFirstChild("Keyhole")

    return if Keyhole and Keyhole:IsA("Attachment") then Keyhole else nil
end

function t1.KeyModel(p11, p12) -- line: 76
    -- upvalues: inert (copy)
    local v6 = p11.Config.JungleConfig.Keys[p12]
    local Keys = p11.Modules.World.PrefabFolder.Get("Keys")
    local v7 = Keys and Keys:FindFirstChild(v6)

    if v7 and v7:IsA("Model") then
        local clone = v7:Clone()

        inert(clone)

        return clone
    end

    warn(string.format("jungle_key_model_missing: %s", v6))

    return nil
end

function t1.KeyPose(_, p14, p15, p16) -- line: 89
    local LookVector = p14.WorldCFrame.LookVector

    return CFrame.fromMatrix(p14.WorldPosition + LookVector * (p15 - 0.42), Vector3.new(0, 1, 0), LookVector) * CFrame.Angles(0, math.rad(p16), 0)
end

function t1.Ready(p17, p18) -- line: 94
    if not p17.Config.JungleConfig.AllInserted(p18.Keys) then
        return false
    end

    for v8 in ipairs(p17.Config.JungleConfig.Keys) do
        if not p17.KeySettled or not p17.KeySettled[v8] then
            return false
        end
    end

    return true
end

function t1.Light(p19, p20, p21, p22) -- line: 106
    -- upvalues: TweenService (copy), v1 (copy)
    local v9 = p19:Socket(p20)
    local v10, v11, v12

    if v9 then
        v11 = v9:FindFirstChild("Ring")
        v10 = v9:FindFirstChild("Gem")
        v12 = v9:FindFirstChild("Crest")
    else
        v12 = v9
        v11 = v9
        v10 = v9
    end

    local PointLight = v10 and v10:FindFirstChildWhichIsA("PointLight")

    if not (v11 and v10 and v12 and PointLight) then
        return
    end

    local v13 = p19.KeyDefaults[v9]

    if not v13 then
        v13 = {
            Ring = v11.Color,
            RingTransparency = v11.Transparency,
            Gem = v10.Color,
            Crest = v12.Color,
            Light = PointLight.Brightness
        }
        p19.KeyDefaults[v9] = v13
    end

    local v14 = p19.Config.JungleConfig.KeyColours[p20]
    local t4 = {}

    if p21 then
        t4.Color = v14:Lerp(Color3.new(), 0.5)
        t4.Transparency = 0.65
    else
        t4.Color = v13.Ring
        t4.Transparency = v13.RingTransparency
    end

    local t2 = {
        {
            v11,
            t4
        },
        {
            v10,
            {
                Color = if p21 then v14 else v13.Gem
            }
        },
        {
            v12,
            {
                Color = if p21 then v14:Lerp(Color3.new(), 0.5) else v13.Crest
            }
        },
        {
            PointLight,
            {
                Brightness = if p21 then 0.8 else v13.Light
            }
        }
    }

    for _, v15 in ipairs(t2) do
        if p22 then
            TweenService:Create(v15[1], v1, v15[2]):Play()
        else
            for v16, v17 in pairs(v15[2]) do
                v15[1][v16] = v17
            end
        end
    end
end

function t1.RestoreLights(p23) -- line: 138
    for v18, v19 in pairs(p23.KeyDefaults or {}) do
        local Ring = v18:FindFirstChild("Ring")
        local Gem = v18:FindFirstChild("Gem")
        local PointLight = Gem and Gem:FindFirstChildWhichIsA("PointLight")

        if Ring then
            Ring.Color = v19.Ring
            Ring.Transparency = v19.RingTransparency
        end

        if Gem then
            Gem.Color = v19.Gem
        end

        local Crest = v18:FindFirstChild("Crest")

        if Crest then
            Crest.Color = v19.Crest
        end

        if PointLight then
            PointLight.Brightness = v19.Light
        end
    end

    p23.KeyDefaults = {}
end

function t1.ShowHologram(p24, p25) -- line: 161
    -- upvalues: RunService (copy), holoPose (copy)
    if p24.KeyHolograms[p25] then
        return
    end

    local v20 = p24:Socket(p25)
    local v21 = v20 and v20:FindFirstChild("Hologram", true)
    local v22 = v21 and p24:KeyModel(p25)

    if v22 then
        v22:ScaleTo(0.55)

        local v23 = p24.Config.JungleConfig.KeyColours[p25]:Lerp(Color3.new(), 0.62)
        local t11 = {}

        for _, descendant in ipairs(v22:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Material = Enum.Material.Neon
                descendant.Color = v23
                descendant.Transparency = 0.62
                table.insert(t11, descendant)
            elseif descendant:IsA("Decal") or descendant:IsA("Texture") or descendant:IsA("SurfaceAppearance") or descendant:IsA("Light") or descendant:IsA("ParticleEmitter") then
                descendant:Destroy()
            end
        end

        local BoundingBox = v22:GetBoundingBox()
        local v24 = v22:GetPivot():PointToObjectSpace(BoundingBox.Position)

        v22.Name = "KeyHologram"

        local v25 = t11[1]

        if not v25 then
            v22:Destroy()

            return
        end

        local t12 = {
            Model = v22,
            Root = v25,
            Centre = v21.WorldPosition,
            Lift = v24,
            Phase = p25 * 1.3
        }

        v22:PivotTo((holoPose(t12, os.clock())))
        t12.RootOffset = v22:GetPivot():ToObjectSpace(v25.CFrame)

        for i = 2, #t11 do
            local WeldConstraint = Instance.new("WeldConstraint")

            WeldConstraint.Part0 = v25
            WeldConstraint.Part1 = t11[i]
            WeldConstraint.Parent = t11[i]
            t11[i].Anchored = false
            t11[i].Massless = true
        end

        v22.Parent = p24.KeyFX
        p24.KeyHolograms[p25] = t12

        if not p24.KeyHoloStep then
            p24.KeyHoloStep = RunService.Heartbeat:Connect(function() -- line: 208
                -- upvalues: p24 (copy), holoPose (copy)
                local CurrentCamera = workspace.CurrentCamera

                if not CurrentCamera then
                    return
                end

                local CFramePosition = CurrentCamera.CFrame.Position
                local elapsed = os.clock()

                for _, v26 in pairs(p24.KeyHolograms) do
                    if not ((v26.Centre - CFramePosition).Magnitude > 200) then
                        v26.Root.CFrame = holoPose(v26, elapsed) * v26.RootOffset
                    end
                end
            end)
        end
    end
end

function t1.HideHologram(p26, p27) -- line: 224
    local v27 = p26.KeyHolograms[p27]

    if not v27 then
        return
    end

    p26.KeyHolograms[p27] = nil
    v27.Model:Destroy()

    if next(p26.KeyHolograms) == nil and p26.KeyHoloStep then
        p26.KeyHoloStep:Disconnect()
        p26.KeyHoloStep = nil
    end
end

function t1.MakePrompt(p28, p29) -- line: 237
    if p28.KeyPrompts[p29] then
        return
    end

    local v28 = p28:Socket(p29)
    local v29 = v28 and p28:Keyhole(v28)

    if not v29 then
        return
    end

    p28.KeyPrompts[p29] = p28.Modules.Interaction.Proximity.Create(function() -- line: 246
        -- upvalues: p28 (copy), p29 (copy)
        p28.Events.Client("Jungle"):Fire(true, "InsertKey", p29)
    end, {
        Name = "KeyPrompt",
        ActionText = "Insert",
        HoldDuration = 0.4,
        MaxActivationDistance = 8,
        RequiresLineOfSight = false,
        ObjectText = p28.Config.JungleConfig.Keys[p29],
        Parent = v29,
        HighlightParent = v28
    })
end

function t1.ClearPrompt(p30, p31) -- line: 260
    local v30 = p30.KeyPrompts[p31]

    if v30 then
        v30.Clear()
        p30.KeyPrompts[p31] = nil
    end
end

function t1.PlaceKey(p32, p33) -- line: 268
    local v31 = p32:Socket(p33)
    local v32 = v31 and p32:Keyhole(v31)
    local v33 = v32 and p32:KeyModel(p33)

    if v33 then
        v33:ScaleTo(0.66)
        v33:PivotTo(p32:KeyPose(v32, 0, 0))
        v33.Parent = p32.KeyFX
        p32.KeyPlaced[p33] = v33
    end
end

function t1.Locked(p34, p35, p36, p37, p38) -- line: 281
    local JungleConfig = p34.Config.JungleConfig
    local v34 = JungleConfig.KeyColours[p35]

    p34:Light(p35, true, true)
    p34.Hall:Burst(p37.WorldPosition + p37.WorldCFrame.LookVector * 0.4, 2.2, 1.2, v34)

    local PrimaryPart = p36.PrimaryPart

    if PrimaryPart then
        p34.Hall:FloorRing(PrimaryPart.Position - Vector3.new(0, PrimaryPart.Size.Y / 2 - 0.05, 0), 2, 9, v34)
    end

    p34:Sound("DeliveryShine")

    if p38 then
        return
    end

    p34.KeySettled[p35] = true

    local Keys = p34:Progress().Keys

    if JungleConfig.AllInserted(Keys) then
        p34:Notify(JungleConfig.Text.KeysDone, "Success")
    else
        p34:Notify(string.format(JungleConfig.Text.KeyIn, JungleConfig.KeyCount(Keys), #JungleConfig.Keys), "Success")
    end
end

function t1.PlayInsert(p39, p40) -- line: 303
    -- upvalues: RunService (copy)
    local v36 = p39:Socket(p40)
    local v37 = v36 and p39:Keyhole(v36)
    local v38 = v37 and p39:KeyModel(p40)

    if not v36 or not v37 or not v38 then
        p39.KeySettled[p40] = true

        return
    end

    local JungleConfig = p39.Config.JungleConfig
    local v39 = p39:Progress()
    local v40 = JungleConfig.AllInserted(v39.Keys) and p39.Hall:AllPlaced(v39) and not v39.RodUnlocked

    v38:ScaleTo(0.66)
    v38:PivotTo(p39:KeyPose(v37, 3.8, 90))
    v38.Parent = p39.KeyFX
    p39.KeyPlaced[p40] = v38
    p39.Hall:Burst(v38:GetPivot().Position, 1.6, 0.8, JungleConfig.KeyColours[p40])
    p39:Sound("Twinkle")

    local v41 = os.clock() + (if v40 then 0.6 else 0)
    local v42 = false
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 324
        -- upvalues: p39 (copy), p40 (copy), v36 (copy), v37 (copy), v40 (copy), v41 (copy), v42 (ref), connection (ref), v38 (copy)
        local v43 = os.clock() - v41

        if not (v43 < 0) then
            if v38.Parent then
                if v43 < 0.9 then
                    local v44 = 1 - (1 - v43 / 0.9) ^ 3

                    v38:PivotTo(p39:KeyPose(v37, (1 - v44) * 3.8, 90 - (1 - v44) * 360))
                elseif v43 < 1.25 then
                    if not v42 then
                        v42 = true
                        p39:Sound("GateKeyLock")
                    end

                    local v45 = (v43 - 0.9) / 0.35

                    v38:PivotTo(p39:KeyPose(v37, 0, (1 - ((v45 - 1) ^ 3 * 2.70158 + 1 + (v45 - 1) ^ 2 * 1.70158)) * 90))
                else
                    v38:PivotTo(p39:KeyPose(v37, 0, 0))
                    connection:Disconnect()
                    p39:Locked(p40, v36, v37, v40)
                end
            else
                connection:Disconnect()
            end
        end
    end)
    table.insert(p39.KeyConnections, connection)

    if v40 then
        p39:PlayFinal(p40, v36, v37)
    end
end

function t1.Beam(_, p42, p43, p44) -- line: 354
    -- upvalues: TweenService (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Parent = p42.Parent
    Attachment.WorldPosition = p43

    local Beam = Instance.new("Beam")

    Beam.Attachment0 = Attachment
    Beam.Attachment1 = p42
    Beam.Texture = "rbxassetid://5310883966"
    Beam.TextureSpeed = 2
    Beam.TextureLength = 4
    Beam.LightEmission = 1
    Beam.LightInfluence = 0
    Beam.FaceCamera = true
    Beam.Segments = 1
    Beam.Color = ColorSequence.new(p44)
    Beam.Transparency = NumberSequence.new(0.15, 0.45)
    Beam.Width0 = 0
    Beam.Width1 = 0
    Beam.Parent = p42.Parent
    TweenService:Create(Beam, TweenInfo.new(0.15), {
        Width0 = 1.1,
        Width1 = 0.7
    }):Play()

    return Beam
end

function t1.PlayFinal(p45, p46, p47, p48) -- line: 375
    -- upvalues: Players (copy), RunService (copy), TweenService (copy)
    local CurrentCamera = workspace.CurrentCamera
    local v46 = p45.Hall:Display()

    if not CurrentCamera or not v46 then
        p45.KeySettled[p46] = true

        return
    end

    local t13 = {
        Back = CurrentCamera.CFrame,
        Controls = p45.Hall:Controls()
    }

    p45.KeyShow = t13

    if t13.Controls then
        t13.Controls:Disable()
    end

    local LookVector = p48.WorldCFrame.LookVector
    local v47 = LookVector:Cross((Vector3.new(0, 1, 0)))
    local WorldPosition = p48.WorldPosition
    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart and (HumanoidRootPart.Position - WorldPosition):Dot(v47) > 0 then
        v47 = -v47
    end

    local v48 = v46.WorldPosition + Vector3.new(0, 2.5, 0)
    local v49 = CFrame.lookAt(WorldPosition + LookVector * 5 + v47 * 3.2 + Vector3.new(0, 1.6, 0), WorldPosition + LookVector * 0.8)
    local v50 = CFrame.lookAt(p47:GetPivot().Position - LookVector * 5 + Vector3.new(0, 11, 0), v48)

    CurrentCamera.CameraType = Enum.CameraType.Scriptable

    local elapsed = os.clock()

    t13.Render = RunService.RenderStepped:Connect(function() -- line: 401
        -- upvalues: CurrentCamera (copy), t13 (copy), v49 (copy), v50 (copy), elapsed (copy)
        local v51 = os.clock() - elapsed

        if v51 < 0.9 then
            local Back = t13.Back
            local v52 = v51 / 0.9

            CurrentCamera.CFrame = Back:Lerp(v49, if v52 < 0.5 then v52 ^ 3 * 4 else 1 - (v52 * -2 + 2) ^ 3 / 2)
        elseif v51 < 2.1 then
            CurrentCamera.CFrame = v49
        else
            local v55 = math.min((v51 - 2.1) / 1.3, 1)

            CurrentCamera.CFrame = v49:Lerp(v50, if v55 < 0.5 then v55 ^ 3 * 4 else 1 - (v55 * -2 + 2) ^ 3 / 2)
        end
    end)

    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        t13.Died = Humanoid.Died:Connect(function() -- line: 413
            -- upvalues: p45 (copy)
            p45:EndFinal(true)
        end)
    end

    local function after(p49, p50) -- line: 418
        -- upvalues: p45 (copy), t13 (copy)
        task.delay(p49, function() -- line: 419
            -- upvalues: p50 (copy), p45 (copy), t13 (copy)
            if p45.KeyShow == t13 then
                p50()
            end
        end)
    end

    local Part = Instance.new("Part")

    Part.Name = "KeyBeams"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Position = v48
    Part.Parent = p45.KeyFX
    t13.Holder = Part

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local t14 = {}

    local function v57() -- line: 437
        -- upvalues: p45 (copy)
        p45:Sound("TravelWhoosh")
    end

    task.delay(2.1, function() -- line: 419
        -- upvalues: p45 (copy), t13 (copy), v57 (copy)
        if p45.KeyShow == t13 then
            v57()
        end
    end)

    for i = 1, #p45.Config.JungleConfig.Keys do
        local v58 = (i - 1) * 0.18 + 2.4

        local function v59() -- line: 441
            -- upvalues: p45 (copy), Attachment (copy), t14 (copy), i (copy)
            local v60 = p45:Socket(i)
            local Gem = v60 and v60:FindFirstChild("Gem")

            if not (Gem and Gem:IsA("BasePart")) then
                return
            end

            local v61 = p45.Config.JungleConfig.KeyColours[i]

            table.insert(t14, p45:Beam(Attachment, Gem.Position, v61))
            p45.Hall:Burst(Gem.Position, 1.2, 0.8, v61)

            if i == 1 then
                p45:Sound("Power_Upgrade")
            end
        end

        task.delay(v58, function() -- line: 419
            -- upvalues: p45 (copy), t13 (copy), v59 (copy)
            if p45.KeyShow == t13 then
                v59()
            end
        end)
    end

    local function v62() -- line: 455
        -- upvalues: p45 (copy), p46 (copy), v46 (copy), t13 (copy), Part (copy), t14 (copy), TweenService (copy)
        p45.Hall:FloorRing(v46.WorldPosition, 2, 12, p45.Hall.HallSpec.Colour)
        p45.Hall:Column(v46.WorldPosition, p45.Hall.HallSpec.Colour, 16)

        for _, v63 in ipairs(t14) do
            TweenService:Create(v63, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Width0 = 0,
                Width1 = 0
            }):Play()
        end

        task.delay(1.2, function() -- line: 461
            -- upvalues: Part (copy)
            Part:Destroy()
        end)
        p45.KeySettled[p46] = true
        p45:EndFinal(false)
        p45.Hall:PlayReveal(t13.Back)

        if not rawget(p45.Hall, "HallReveal") then
            p45:RestoreView(t13)
        end
    end

    task.delay(3.6, function() -- line: 419
        -- upvalues: p45 (copy), t13 (copy), v62 (copy)
        if p45.KeyShow == t13 then
            v62()
        end
    end)
end

function t1.RestoreView(_, p52) -- line: 473
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        CurrentCamera.CameraType = Enum.CameraType.Custom
    end

    if p52.Controls then
        p52.Controls:Enable()
    end
end

function t1.EndFinal(p53, p54) -- line: 483
    local KeyShow = p53.KeyShow

    if not KeyShow then
        return
    end

    p53.KeyShow = nil

    if KeyShow.Render then
        KeyShow.Render:Disconnect()
    end

    if KeyShow.Died then
        KeyShow.Died:Disconnect()
    end

    if not p54 then
        return
    end

    if KeyShow.Holder then
        KeyShow.Holder:Destroy()
    end

    p53:RestoreView(KeyShow)

    local JungleConfig = p53.Config.JungleConfig
    local Keys = p53:Progress().Keys

    for v64 in ipairs(JungleConfig.Keys) do
        if JungleConfig.Inserted(Keys, v64) then
            p53.KeySettled[v64] = true
        end
    end

    p53.Hall:Render()
end

function t1.Render(p55, p56) -- line: 512
    if p55.KeySockets then
        local JungleConfig = p55.Config.JungleConfig
        local Keys = p55:Progress().Keys

        for v65 in ipairs(JungleConfig.Keys) do
            local v66 = JungleConfig.Inserted(Keys, v65)

            if p55.KeyShown[v65] ~= v66 then
                local v67 = p56 and v66 and p55.KeyShown[v65] == false

                p55.KeyShown[v65] = v66

                if v66 then
                    p55:ClearPrompt(v65)
                    p55:HideHologram(v65)

                    if v67 then
                        p55.KeySettled[v65] = false
                        p55:PlayInsert(v65)
                    else
                        p55:PlaceKey(v65)
                        p55:Light(v65, true, false)
                        p55.KeySettled[v65] = true
                    end
                else
                    p55.KeySettled[v65] = false
                    p55:Light(v65, false, false)
                    p55:ShowHologram(v65)
                    p55:MakePrompt(v65)
                end
            end
        end
    end
end

function t1.Bind(p57, p58) -- line: 545
    p57:Unbind()

    local JungleConfig = p57.Config.JungleConfig
    local v68 = p58:FindFirstChild(JungleConfig.Room, true)

    p57.KeySockets = v68 and v68:FindFirstChild(JungleConfig.Sockets)
    p57.KeyShown = {}
    p57.KeySettled = {}
    p57.KeyPrompts = {}
    p57.KeyHolograms = {}
    p57.KeyPlaced = {}
    p57.KeyDefaults = {}
    p57.KeyConnections = {}

    local Folder = Instance.new("Folder")

    Folder.Name = "JungleKeysFX"
    Folder.Parent = workspace
    p57.KeyFX = Folder
    p57:Render(false)
end

function t1.Unbind(p59) -- line: 564
    p59:EndFinal(true)

    for _, v69 in ipairs(p59.KeyConnections or {}) do
        v69:Disconnect()
    end

    p59.KeyConnections = {}

    if p59.KeyHoloStep then
        p59.KeyHoloStep:Disconnect()
        p59.KeyHoloStep = nil
    end

    for _, v70 in pairs(p59.KeyPrompts or {}) do
        v70.Clear()
    end

    p59.KeyPrompts = {}
    p59:RestoreLights()

    if p59.KeyFX then
        p59.KeyFX:Destroy()
        p59.KeyFX = nil
    end

    p59.KeyHolograms = {}
    p59.KeyPlaced = {}
    p59.KeyShown = {}
    p59.KeySettled = {}
    p59.KeySockets = nil
end

return t1
