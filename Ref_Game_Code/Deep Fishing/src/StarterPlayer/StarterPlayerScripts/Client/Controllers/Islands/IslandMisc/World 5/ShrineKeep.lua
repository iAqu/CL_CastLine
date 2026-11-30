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
local v6 = Color3.fromRGB(120, 230, 90)
local v7 = Color3.fromRGB(150, 130, 95)
local v8 = CFrame.Angles(0, 0, -1.5707963267948966) * CFrame.Angles(-1.5707963267948966, 0, 0)
local v9 = CFrame.Angles(0, 0, -1.5707963267948966)

return {
    Progress = function(p1) -- Progress | line: 25
        local v10 = p1.PlayerData:Get()
        local v11, v12

        if v10 then
            if type(v10.Jungle) == "table" then
                local Jungle = v10.Jungle

                if Jungle then
                    v11 = Jungle
                    v12 = true
                else
                    v12 = false
                end
            else
                v12 = false
            end
        else
            v12 = false
        end

        if not v12 then
            v11 = {}
        end

        return v11
    end,
    RootsAwake = function(p2) -- RootsAwake | line: 30
        local WorldGateConfig = p2.Config.WorldGateConfig

        return WorldGateConfig.Unlocked(p2.PlayerData:Get(), WorldGateConfig.Get(p2.Config.JungleConfig.World))
    end,
    HoldsKey = function(p3) -- HoldsKey | line: 35
        local v13 = p3.PlayerData:Get()
        local Key = p3.Config.JungleConfig.Key

        for _, v14 in pairs(v13 and v13.Inventory or {}) do
            if type(v14) == "table" and v14.Type == "Key" and v14.Name == Key then
                return true
            end
        end

        return false
    end,
    Leaves = function(p4) -- Leaves | line: 46
        local v15 = p4.WorldModel and p4.WorldModel:FindFirstChild("ShrineGate", true)

        if not v15 then
            return nil
        end

        p4.Shut = p4.Shut or {}

        local t2 = {}

        for v16, v17 in pairs({
                LeafL = -1,
                LeafR = 1
            }) do
            local v18 = v15:FindFirstChild(v16)

            if v18 then
                p4.Shut[v18] = p4.Shut[v18] or v18:GetPivot()
                table.insert(t2, {
                    Model = v18,
                    Side = v17
                })
            end
        end

        return t2, v15
    end,
    SetGate = function(p5, p6) -- SetGate | line: 63
        local v19 = p5:Leaves()

        if not v19 then
            return
        end

        local GateSlide = p5.Config.JungleConfig.GateSlide
        local v20 = if p6 >= 1 then 1 else 0

        for _, v21 in ipairs(v19) do
            v21.Model:PivotTo(p5.Shut[v21.Model] + Vector3.new(v21.Side * GateSlide * p6, 0, 0))

            for _, descendant in ipairs(v21.Model:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.LocalTransparencyModifier = v20
                end
            end
        end
    end,
    SyncGate = function(p7) -- SyncGate | line: 80
        if not p7.Opening then
            p7:SetGate(p7:Progress().KeyInserted and 1 or 0)
        end
    end,
    Rumble = function(_) -- Rumble | line: 87
        -- upvalues: Players (copy), RunService (copy)
        local Character = Players.LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if not Humanoid then
            return
        end

        local v24 = os.clock() + 1.4
        local connection

        connection = RunService.RenderStepped:Connect(function() -- line: 95
            -- upvalues: Humanoid (copy), v24 (copy), connection (ref)
            if os.clock() >= v24 or not Humanoid.Parent then
                connection:Disconnect()
                Humanoid.CameraOffset = Vector3.new(0, 0, 0)
            else
                local v25 = (v24 - os.clock()) / 1.4

                Humanoid.CameraOffset = Vector3.new(math.random() - 0.5, math.random() - 0.5, 0) * 0.12 * 2 * v25
            end
        end)
    end,
    Dust = function(_, p10) -- Dust | line: 106
        -- upvalues: v7 (copy)
        local BoundingBox, BoundingBox2 = p10:GetBoundingBox()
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
            NumberSequenceKeypoint.new(0, 0.4),
            NumberSequenceKeypoint.new(1, 1)
        })
        ParticleEmitter.Lifetime = NumberRange.new(1, 1.6)
        ParticleEmitter.Speed = NumberRange.new(3, 6)
        ParticleEmitter.SpreadAngle = Vector2.new(60, 20)
        ParticleEmitter.Acceleration = Vector3.new(0, 1, 0)
        ParticleEmitter.Drag = 2
        ParticleEmitter.EmissionDirection = Enum.NormalId.Front
        ParticleEmitter.Parent = Part

        local ParticleEmitter2 = Instance.new("ParticleEmitter")

        ParticleEmitter2.Rate = 0
        ParticleEmitter2.Color = ColorSequence.new(Color3.fromRGB(150, 235, 100), Color3.fromRGB(70, 160, 60))
        ParticleEmitter2.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.35),
            NumberSequenceKeypoint.new(1, 0.2)
        })
        ParticleEmitter2.Lifetime = NumberRange.new(1.2, 2)
        ParticleEmitter2.Speed = NumberRange.new(3, 7)
        ParticleEmitter2.SpreadAngle = Vector2.new(70, 40)
        ParticleEmitter2.Rotation = NumberRange.new(0, 360)
        ParticleEmitter2.RotSpeed = NumberRange.new(-120, 120)
        ParticleEmitter2.Acceleration = Vector3.new(0, -3, 0)
        ParticleEmitter2.Drag = 1.5
        ParticleEmitter2.EmissionDirection = Enum.NormalId.Front
        ParticleEmitter2.Parent = Part
        ParticleEmitter:Emit(40)
        ParticleEmitter2:Emit(35)
        task.delay(1.2, function() -- line: 145
            -- upvalues: Part (copy), ParticleEmitter (copy), ParticleEmitter2 (copy)
            if Part.Parent then
                ParticleEmitter:Emit(20)
                ParticleEmitter2:Emit(15)
            end
        end)
        task.delay(4, function() -- line: 151
            -- upvalues: Part (copy)
            Part:Destroy()
        end)
    end,
    SpawnKey = function(p11) -- SpawnKey | line: 156
        local function v28() -- line: 157
            -- upvalues: p11 (copy)
            return p11.Content.Item.Key:GetInstance(p11.Config.JungleConfig.Key)
        end

        local ok, result = pcall(v28)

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

        local function v29() -- line: 171
            -- upvalues: result (copy)
            result:ScaleTo(0.8)
        end

        pcall(v29)
        result.Parent = workspace

        return result
    end,
    PlayOpening = function(p12) -- PlayOpening | line: 178
        -- upvalues: TweenService (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v8 (copy), v9 (copy)
        local v30, v31 = p12:Leaves()
        local KeyAnchor = v31 and v31:FindFirstChild("KeyAnchor")
        local KeySlot = KeyAnchor and KeyAnchor:FindFirstChild("KeySlot")

        if not v30 or not KeySlot then
            p12:SetGate(1)

            return
        end

        p12.Opening = true

        local v32 = CFrame.new(KeySlot.WorldPosition + Vector3.new(0, 0, 0.4))
        local v33 = p12:SpawnKey()

        if v33 then
            local CFrameValue = Instance.new("CFrameValue")

            CFrameValue.Value = v32 * CFrame.new(0, 0, -3) * v8
            v33:PivotTo(CFrameValue.Value)
            CFrameValue.Changed:Connect(function(p13) -- line: 194
                -- upvalues: v33 (copy)
                v33:PivotTo(p13)
            end)

            local tween = TweenService:Create(CFrameValue, v1, {
                Value = v32 * v8
            })

            tween:Play()
            tween.Completed:Wait()

            local tween2 = TweenService:Create(CFrameValue, v2, {
                Value = v32 * v9 * v8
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
            Brightness = 6
        }):Play()
        task.delay(v3.Time, function() -- line: 213
            -- upvalues: PointLight (copy), TweenService (copy), v4 (copy)
            TweenService:Create(PointLight, v4, {
                Brightness = 0
            }):Play()
            task.delay(v4.Time, function() -- line: 215
                -- upvalues: PointLight (copy)
                PointLight:Destroy()
            end)
        end)
        task.wait(0.25)

        if v33 then
            v33:Destroy()
        end

        p12:Rumble()
        p12:Dust(v31)

        local NumberValue = Instance.new("NumberValue")

        NumberValue.Changed:Connect(function(p14) -- line: 228
            -- upvalues: p12 (copy)
            p12:SetGate(p14)
        end)

        local tween = TweenService:Create(NumberValue, v5, {
            Value = 1
        })

        tween:Play()
        tween.Completed:Wait()
        NumberValue:Destroy()
        p12.Opening = false
        p12:SyncGate()
    end,
    PlayUnlockScene = function(p15) -- PlayUnlockScene | line: 240
        -- upvalues: v6 (copy), v8 (copy), v9 (copy)
        local v34, v35 = p15:Leaves()
        local KeyAnchor = v35 and v35:FindFirstChild("KeyAnchor")
        local KeySlot = KeyAnchor and KeyAnchor:FindFirstChild("KeySlot")

        if not v34 or not KeySlot then
            p15:PlayOpening()
        else
            p15.Opening = true

            local PlayScene = p15.Controllers.Cutscene.PlayScene
            local Cutscene = p15.Controllers.Cutscene
            local t4 = {
                KeyDepth = 0.4,
                Gate = v35,
                Slot = KeySlot,
                KeyAim = v8,
                KeyTurned = v9,
                SpawnKey = function() -- SpawnKey | line: 255
                    -- upvalues: p15 (copy)
                    return p15:SpawnKey()
                end,
                SetGate = function(p16) -- SetGate | line: 258
                    -- upvalues: p15 (copy)
                    p15:SetGate(p16)
                end,
                Dust = function() -- Dust | line: 261
                    -- upvalues: p15 (copy), v35 (copy)
                    p15:Dust(v35)
                end,
                Color = v6,
                Title = string.upper(p15.Config.WorldsConfig.DisplayNameOf("World_5_Jungle") or "World_5_Jungle")
            }
            local ok, result = pcall(PlayScene, Cutscene, "GateUnlock", t4)

            p15.Opening = false

            if not ok or not result then
                p15:PlayOpening()
            else
                p15:SyncGate()
            end
        end
    end,
    Greeting = function(p17) -- Greeting | line: 275
        if p17:Progress().KeyInserted then
            return p17.Config.JungleConfig.Text.Remembers
        end

        return p17.Config.WorldGateConfig.Get(p17.Config.JungleConfig.World).Text.KeeperHello
    end,
    OptionText = function(p18) -- OptionText | line: 282
        return p18.Config.JungleConfig.Text.Option
    end,
    Inside = function(p19) -- Inside | line: 286
        local Text = p19.Config.JungleConfig.Text

        if p19:Progress().KeyInserted then
            return Text.InsideOpen
        end

        return Text.InsideSealed
    end,
    Attach = function(p20, p21) -- Attach | line: 291
        p20.Dialog = p21
    end,
    UseKey = function(p22, p23) -- UseKey | line: 295
        local Text = p22.Config.JungleConfig.Text

        if p22:Progress().KeyInserted then
            p23:Talk(Text.Open)
        elseif p22:RootsAwake() then
            if p22:HoldsKey() then
                if not p22.AwaitingKey then
                    p22.Reply = nil
                    p22.AwaitingKey = true
                    p22.Events.Client("Jungle"):Fire(true, "GiveKey")

                    local v36 = os.clock() + 5

                    while p22.Reply == nil and os.clock() < v36 do
                        task.wait(0.05)
                    end

                    p22.AwaitingKey = false

                    if p22.Dialog == p23 then
                        if p22.Reply == "KeyGiven" then
                            p23.Default.HeaderText = p22:Greeting()
                            p23:Close()
                            task.spawn(p22.PlayUnlockScene, p22)
                        else
                            p23:Talk(Text.TooFar)
                            p22:SyncGate()
                        end
                    else
                        p22:SyncGate()
                    end
                end
            else
                p23:Talk(Text.NoKey)
            end
        else
            p23:Talk(Text.RootsFirst)
        end
    end,
    HookOnce = function(p24) -- HookOnce | line: 336
        if p24.Hooked then
            return
        end

        p24.Hooked = true
        p24.Events.Client("Jungle"):Connect(function(p25) -- line: 342
            -- upvalues: p24 (copy)
            if p24.AwaitingKey then
                p24.Reply = p25
            end
        end)
        p24.PlayerData:OnUpdate("Jungle", function() -- line: 348
            -- upvalues: p24 (copy)
            if p24.Started then
                if p24.Dialog then
                    p24.Dialog.Default.HeaderText = p24:Greeting()
                end

                if not p24.AwaitingKey then
                    p24:SyncGate()
                end
            end
        end)
    end,
    Start = function(p26, p27) -- Start | line: 361
        p26.Started = true
        p26.WorldModel = p27
        p26:HookOnce()
        p26:SyncGate()
    end,
    Stop = function(p28) -- Stop | line: 368
        p28.Started = false
        p28.Opening = false
    end
}
