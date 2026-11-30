-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local v1 = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v2 = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v3 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v4 = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local v5 = TweenInfo.new(1.6, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
local v6 = Color3.fromRGB(255, 140, 60)
local v7 = Color3.fromRGB(110, 90, 80)
local t1 = {
    RingOuter = 0.35,
    RingMid = -0.6,
    RingInner = 1
}
local t2 = {
    Progress = function(p1) -- Progress | line: 33
        local v8 = p1.PlayerData:Get()
        local v9, v10

        if v8 then
            if type(v8.Volcano) == "table" then
                local Volcano = v8.Volcano

                if Volcano then
                    v9 = Volcano
                    v10 = true
                else
                    v10 = false
                end
            else
                v10 = false
            end
        else
            v10 = false
        end

        if not v10 then
            v9 = {}
        end

        return v9
    end,
    HoldsKey = function(p2) -- HoldsKey | line: 38
        local v11 = p2.PlayerData:Get()
        local Key = p2.Config.VolcanoConfig.Key

        for _, v12 in pairs(v11 and v11.Inventory or {}) do
            if type(v12) == "table" and v12.Type == "Key" and v12.Name == Key then
                return true
            end
        end

        return false
    end,
    Leaves = function(p3) -- Leaves | line: 51
        local v13 = p3.WorldModel and p3.WorldModel:FindFirstChild("ForgeGate", true)

        if not v13 then
            return nil
        end

        p3.Shut = p3.Shut or {}

        local t3 = {}

        for v14, v15 in pairs({
                LeafL = -1,
                LeafR = 1
            }) do
            local v16 = v13:FindFirstChild(v14)

            if v16 then
                p3.Shut[v16] = p3.Shut[v16] or v16:GetPivot()
                table.insert(t3, {
                    Model = v16,
                    Side = v15
                })
            end
        end

        return t3, v13
    end,
    SetGate = function(p4, p5) -- SetGate | line: 68
        local v17 = p4:Leaves()

        if v17 then
            local GateSlide = p4.Config.VolcanoConfig.GateSlide

            for _, v18 in ipairs(v17) do
                v18.Model:PivotTo(p4.Shut[v18.Model] + Vector3.new(v18.Side * GateSlide * p5, 0, 0))

                local v21 = if p5 >= 1 then 1 else 0

                for _, descendant in ipairs(v18.Model:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.LocalTransparencyModifier = v21
                    end
                end
            end
        end
    end,
    SyncGate = function(p6) -- SyncGate | line: 87
        if not p6.Opening then
            p6:SetGate(p6:Progress().KeyInserted and 1 or 0)
        end
    end
}

function t2.Rumble(_) -- line: 94
    -- upvalues: Players (copy), RunService (copy)
    local Character = Players.LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return
    end

    local v22 = os.clock() + 1.4
    local connection

    connection = RunService.RenderStepped:Connect(function() -- line: 102
        -- upvalues: Humanoid (copy), v22 (copy), connection (ref)
        if os.clock() >= v22 or not Humanoid.Parent then
            connection:Disconnect()
            Humanoid.CameraOffset = Vector3.new(0, 0, 0)
        else
            local v23 = (v22 - os.clock()) / 1.4

            Humanoid.CameraOffset = Vector3.new(math.random() - 0.5, math.random() - 0.5, 0) * 0.12 * 2 * v23
        end
    end)
end

function t2.Dust(_, p9) -- line: 114
    -- upvalues: v7 (copy)
    local BoundingBox, BoundingBox2 = p9:GetBoundingBox()
    local Part = Instance.new("Part")

    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(BoundingBox2.X, 1, 1)
    Part.CFrame = CFrame.new(BoundingBox.Position.X, BoundingBox.Position.Y - BoundingBox2.Y / 2 + 0.5, BoundingBox.Position.Z - BoundingBox2.Z / 2 - 0.5)
    Part.Parent = workspace

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Color = ColorSequence.new(v7)
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1.2),
        NumberSequenceKeypoint.new(1, 3)
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.35),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Lifetime = NumberRange.new(1, 1.6)
    ParticleEmitter.Speed = NumberRange.new(3, 6)
    ParticleEmitter.SpreadAngle = Vector2.new(60, 20)
    ParticleEmitter.Acceleration = Vector3.new(0, 1.5, 0)
    ParticleEmitter.Drag = 2
    ParticleEmitter.EmissionDirection = Enum.NormalId.Front
    ParticleEmitter.Parent = Part

    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Rate = 0
    ParticleEmitter2.Color = ColorSequence.new(Color3.fromRGB(255, 200, 90), Color3.fromRGB(255, 70, 20))
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.3),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter2.Lifetime = NumberRange.new(0.8, 1.4)
    ParticleEmitter2.Speed = NumberRange.new(4, 9)
    ParticleEmitter2.SpreadAngle = Vector2.new(60, 30)
    ParticleEmitter2.Acceleration = Vector3.new(0, 4, 0)
    ParticleEmitter2.Drag = 1.5
    ParticleEmitter2.EmissionDirection = Enum.NormalId.Front
    ParticleEmitter2.Parent = Part
    ParticleEmitter:Emit(40)
    ParticleEmitter2:Emit(50)
    task.delay(1.2, function() -- line: 152
        -- upvalues: Part (copy), ParticleEmitter (copy), ParticleEmitter2 (copy)
        if Part.Parent then
            ParticleEmitter:Emit(20)
            ParticleEmitter2:Emit(25)
        end
    end)
    task.delay(4, function() -- line: 158
        -- upvalues: Part (copy)
        Part:Destroy()
    end)
end

function t2.SpawnKey(p10) -- line: 163
    local function v26() -- line: 164
        -- upvalues: p10 (copy)
        return p10.Content.Item.Key:GetInstance(p10.Config.VolcanoConfig.Key)
    end

    local ok, result = pcall(v26)

    if not (ok and result and result.PrimaryPart) then
        return nil
    end

    for _, descendant in ipairs(result:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end

    local function v27() -- line: 178
        -- upvalues: result (copy)
        result:ScaleTo(0.8)
    end

    pcall(v27)
    result.Parent = workspace

    return result
end

local v28 = CFrame.Angles(0, 0, -1.5707963267948966) * CFrame.Angles(-1.5707963267948966, 0, 0)
local v29 = CFrame.Angles(0, 0, -1.5707963267948966)

function t2.PlayOpening(p11) -- line: 190
    -- upvalues: TweenService (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v28 (copy), v29 (copy)
    local v30, v31 = p11:Leaves()
    local KeyAnchor = v31 and v31:FindFirstChild("KeyAnchor")
    local KeySlot = KeyAnchor and KeyAnchor:FindFirstChild("KeySlot")

    if not v30 or not KeySlot then
        p11:SetGate(1)

        return
    end

    p11.Opening = true

    local v32 = CFrame.new(KeySlot.WorldPosition + Vector3.new(0, 0, 0.4))
    local v33 = p11:SpawnKey()

    if v33 then
        local CFrameValue = Instance.new("CFrameValue")

        CFrameValue.Value = v32 * CFrame.new(0, 0, -3) * v28
        v33:PivotTo(CFrameValue.Value)
        CFrameValue.Changed:Connect(function(p12) -- line: 206
            -- upvalues: v33 (copy)
            v33:PivotTo(p12)
        end)

        local tween = TweenService:Create(CFrameValue, v1, {
            Value = v32 * v28
        })

        tween:Play()
        tween.Completed:Wait()

        local tween2 = TweenService:Create(CFrameValue, v2, {
            Value = v32 * v29 * v28
        })

        tween2:Play()
        tween2.Completed:Wait()
        CFrameValue:Destroy()
    end

    local PointLight = Instance.new("PointLight")

    PointLight.Color = v6
    PointLight.Range = 16
    PointLight.Brightness = 0
    PointLight.Shadows = false
    PointLight.Parent = KeyAnchor
    TweenService:Create(PointLight, v3, {
        Brightness = 8
    }):Play()
    task.delay(v3.Time, function() -- line: 225
        -- upvalues: PointLight (copy), TweenService (copy), v4 (copy)
        TweenService:Create(PointLight, v4, {
            Brightness = 0
        }):Play()
        task.delay(v4.Time, function() -- line: 227
            -- upvalues: PointLight (copy)
            PointLight:Destroy()
        end)
    end)
    task.wait(0.25)

    if v33 then
        v33:Destroy()
    end

    p11:Rumble()
    p11:Dust(v31)

    local NumberValue = Instance.new("NumberValue")

    NumberValue.Changed:Connect(function(p13) -- line: 241
        -- upvalues: p11 (copy)
        p11:SetGate(p13)
    end)

    local tween = TweenService:Create(NumberValue, v5, {
        Value = 1
    })

    tween:Play()
    tween.Completed:Wait()
    NumberValue:Destroy()
    p11.Opening = false
    p11:SyncGate()
end

function t2.PlayUnlockScene(p14) -- line: 255
    -- upvalues: v6 (copy), v28 (copy), v29 (copy)
    local v34, v35 = p14:Leaves()
    local KeyAnchor = v35 and v35:FindFirstChild("KeyAnchor")
    local KeySlot = KeyAnchor and KeyAnchor:FindFirstChild("KeySlot")

    if not v34 or not KeySlot then
        p14:PlayOpening()
    else
        p14.Opening = true

        local v36 = p14.Controllers.Cutscene:PlayScene("GateUnlock", {
            KeyDepth = 0.4,
            Gate = v35,
            Slot = KeySlot,
            KeyAim = v28,
            KeyTurned = v29,
            SpawnKey = function() -- SpawnKey | line: 270
                -- upvalues: p14 (copy)
                return p14:SpawnKey()
            end,
            SetGate = function(p15) -- SetGate | line: 273
                -- upvalues: p14 (copy)
                p14:SetGate(p15)
            end,
            Dust = function() -- Dust | line: 276
                -- upvalues: p14 (copy), v35 (copy)
                p14:Dust(v35)
            end,
            Color = v6,
            Title = string.upper(p14.Config.WorldsConfig.DisplayNameOf("World_4_Volcano") or "World_4_Volcano")
        })

        p14.Opening = false

        if v36 then
            p14:SyncGate()
        else
            p14:PlayOpening()
        end
    end
end

function t2.Greeting(p16) -- line: 290
    if p16:Progress().KeyInserted then
        return "The forge remembers you. The way is right here."
    end

    return "Only those who carry the Lava Key may pass."
end

function t2.UseKey(p17, p18) -- line: 297
    if p17:Progress().KeyInserted then
        p18:Talk("The gate is already open for you. Go on in!")
    elseif p17:HoldsKey() then
        p17.Reply = nil
        p17.AwaitingKey = true
        p17.Events.Client("Volcano"):Fire(true, "GiveKey")

        local v37 = os.clock() + 5

        while p17.Reply == nil and os.clock() < v37 do
            task.wait(0.05)
        end

        p17.AwaitingKey = false

        if p17.KeeperDialog == p18 then
            if p17.Reply == "KeyGiven" then
                p18.Default.HeaderText = p17:Greeting()
                p18:Close()
                task.spawn(p17.PlayUnlockScene, p17)
            else
                p18:Talk("The key won't turn... come closer and try again.")
                p17:SyncGate()
            end
        else
            p17:SyncGate()
        end
    else
        p18:Talk("You have no Lava Key. Get it in Emberdeep's waters, keep fishing!")
    end
end

function t2.BindKeeper(p19) -- line: 333
    local Interactable = p19.WorldModel:FindFirstChild("Interactable")
    local v38 = Interactable and Interactable:FindFirstChild(p19.Config.VolcanoConfig.Keeper)

    if not v38 or p19.KeeperNPC == v38 then
        return
    elseif p19.KeeperDialog then
        p19.KeeperDialog:Clean()

        if p19.KeeperDialog.Proximity and p19.KeeperDialog.Proximity.Instance then
            p19.KeeperDialog.Proximity.Instance:Destroy()
        end
    end

    p19.KeeperNPC = v38
    p19.KeeperDialog = p19.Modules.Interaction.Dialog.New(v38):AddHeader({
        Text = p19:Greeting()
    }):AddProximity({
        Name = "TalkProximity",
        ActionText = "Talk",
        MaxActivationDistance = 12,
        RequiresLineOfSight = false,
        Parent = v38
    }):AddSelection({
        Text = "Use the Lava Key",
        Button = Enum.KeyCode.DPadRight,
        Callback = function(p20) -- Callback | line: 361
            -- upvalues: p19 (copy)
            p19:UseKey(p20)
        end
    }):AddSelection({
        Text = "What lies inside?",
        Button = Enum.KeyCode.DPadDown,
        Callback = function(p21) -- Callback | line: 368
            p21:Talk("The heart of the volcano. Climb it, pull the four levers, and the great door will open.")
        end
    }):AddSelection({
        Text = "Exit",
        Button = Enum.KeyCode.ButtonB,
        Callback = function(p22) -- Callback | line: 375
            p22:Talk("Farewell.")
        end
    })
end

function t2.StopPortal(p23) -- line: 381
    if p23.PortalConnection then
        p23.PortalConnection:Disconnect()
        p23.PortalConnection = nil
    end
end

function t2.BindPortal(p24) -- line: 388
    -- upvalues: Players (copy), RunService (copy), t1 (copy)
    p24:StopPortal()

    local v41 = p24.WorldModel:FindFirstChild("ForgePortal", true)
    local v42 = v41 and v41:FindFirstChild("PortalCore", true)

    if not v42 then
        return
    end

    local v43 = v42:FindFirstChild("Glow") or v42:FindFirstChildOfClass("PointLight")

    p24.RingHome = p24.RingHome or {}

    local t7 = {}

    for v44, v45 in pairs(t1) do
        local v46 = v41:FindFirstChild(v44, true)

        if v46 and v46:IsA("Model") then
            p24.RingHome[v46] = p24.RingHome[v46] or v46:GetPivot()
            table.insert(t7, {
                Model = v46,
                Speed = v45
            })
        end
    end

    p24.PortalConnection = RunService.Heartbeat:Connect(function() -- line: 407
        -- upvalues: p24 (copy), v42 (copy), t7 (copy), v43 (copy), Players (copy)
        local Character = Players.LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart and not ((HumanoidRootPart.Position - v42.Position).Magnitude > 90) then
            local elapsed = os.clock()

            for _, v47 in ipairs(t7) do
                v47.Model:PivotTo(p24.RingHome[v47.Model] * CFrame.Angles(0, 0, elapsed * v47.Speed))
            end

            if v43 then
                v43.Brightness = math.sin(elapsed * 2) * 0.2 + 0.6
            end
        end
    end)
end

function t2.HookOnce(p25) -- line: 423
    if p25.Hooked then
        return
    end

    p25.Hooked = true
    p25.Events.Client("Volcano"):Connect(function(p26) -- line: 429
        -- upvalues: p25 (copy)
        p25.Reply = p26
    end)
    p25.PlayerData:OnUpdate("Volcano", function() -- line: 433
        -- upvalues: p25 (copy)
        if p25.Started then
            if p25.KeeperDialog then
                p25.KeeperDialog.Default.HeaderText = p25:Greeting()
            end

            if not p25.AwaitingKey then
                p25:SyncGate()
            end
        end
    end)
end

function t2.Start(p27, p28) -- line: 446
    p27.Started = true
    p27.WorldModel = p28
    p27:HookOnce()
    p27:SyncGate()
    p27:BindKeeper()
    p27:BindPortal()
end

function t2.Stop(p29) -- line: 455
    p29.Started = false
    p29:StopPortal()
end

return t2
