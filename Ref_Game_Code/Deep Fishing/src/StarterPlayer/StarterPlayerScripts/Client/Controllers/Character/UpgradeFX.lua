-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local FXSprites = require(ReplicatedStorage.Shared.Modules.VFX.FXSprites)
local RandomRange = require(ReplicatedStorage.Shared.Modules.Math.RandomRange)
local Sequence = require(ReplicatedStorage.Shared.Modules.VFX.Procedural).Sequence
local t1 = {}
local t2 = {
    Capacity = Color3.fromRGB(255, 210, 80),
    Strength = Color3.fromRGB(255, 125, 60),
    Weight = Color3.fromRGB(140, 125, 255),
    Bounce = Color3.fromRGB(90, 230, 140)
}
local v1 = Color3.fromRGB(120, 230, 255)
local v2 = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v3 = TweenInfo.new(0.38, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local t3 = {
    Back = Color3.fromRGB(120, 235, 255),
    Fin = Color3.fromRGB(90, 200, 255),
    Belly = Color3.fromRGB(225, 250, 255),
    Eye = Color3.fromRGB(40, 70, 110)
}
local v4 = Color3.fromRGB(150, 240, 255)
local v5 = Color3.fromRGB(255, 230, 150)
local v6 = Color3.new(1, 1, 1)

local function emitter(p1, p2) -- line: 61
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)

    for v7, v8 in pairs(p2) do
        ParticleEmitter[v7] = v8
    end

    ParticleEmitter.Parent = p1

    return ParticleEmitter
end

local function punch(p3, p4) -- line: 75
    -- upvalues: TweenService (copy), v2 (copy), v3 (copy)
    local TemperPunch = p3:FindFirstChild("TemperPunch")

    if not TemperPunch then
        if p3:FindFirstChildOfClass("UIScale") then
            return
        end

        TemperPunch = Instance.new("UIScale")
        TemperPunch.Name = "TemperPunch"
        TemperPunch.Parent = p3
    end

    TemperPunch.Scale = 1

    local tween = TweenService:Create(TemperPunch, v2, {
        Scale = p4
    })

    tween.Completed:Connect(function(p5) -- line: 89
        -- upvalues: TemperPunch (ref), TweenService (copy), v3 (copy)
        if p5 == Enum.PlaybackState.Completed then
            TweenService:Create(TemperPunch, v3, {
                Scale = 1
            }):Play()
        end
    end)
    tween:Play()
end

function t1.Init(p6) -- line: 97
    p6.UpgradeLevels = false
    p6.UpgradeWorld = false
    p6.UpgradeMastered = false
    p6.MasteryQueued = false

    local function v9() -- line: 104
        -- upvalues: p6 (copy)
        p6:TakeSnapshot()
    end

    local ok, result = pcall(v9)

    if not ok then
        warn(string.format("upgrade_fx_snapshot_failed: %s", (tostring(result))))
    end

    local function onLevels() -- line: 110
        -- upvalues: p6 (copy)
        p6:OnLevels()
    end

    p6.PlayerData:OnUpdate("Upgrades", onLevels)
    p6.PlayerData:OnUpdate("WorldUpgrades", onLevels)
    p6.PlayerData:OnUpdate("World", onLevels)
end

function t1.Snapshot(p7) -- line: 118
    local v10 = p7.PlayerData:Get()

    if not v10 then
        return nil
    end

    local UpgradesConfig = p7.Config.UpgradesConfig
    local v11 = UpgradesConfig.KeyForData(v10)
    local t4 = {}

    for v12, v13 in pairs(UpgradesConfig.LevelsFor(v10, v11)) do
        t4[v12] = v13
    end

    return t4, v11, UpgradesConfig.IsMastered(v10, v11)
end

function t1.TakeSnapshot(p8) -- line: 132
    local v14, v15, v16 = p8:Snapshot()

    if not v14 then
        return
    end

    p8.UpgradeLevels = v14
    p8.UpgradeWorld = v15
    p8.UpgradeMastered = v16
end

function t1.OnLevels(p9) -- line: 140
    local v17, v18, v19 = p9:Snapshot()

    if not v17 then
        return
    end

    local UpgradeLevels, UpgradeWorld, UpgradeMastered = p9.UpgradeLevels, p9.UpgradeWorld, p9.UpgradeMastered

    p9.UpgradeLevels = v17
    p9.UpgradeWorld = v18
    p9.UpgradeMastered = v19

    if UpgradeLevels and UpgradeWorld == v18 then
        for v20, v21 in pairs(v17) do
            if (UpgradeLevels[v20] or 0) < v21 then
                p9:Temper(v20)
            end
        end

        if v19 and not UpgradeMastered then
            p9:QueueMastery()
        end
    end
end

function t1.Card(p10, p11) -- line: 160
    local function v22() -- line: 161
        -- upvalues: p10 (copy)
        return p10.UI:Get("Upgrades")
    end

    local ok, result = pcall(v22)
    local v23 = ok and result and result.Frame
    local Content = v23 and v23:FindFirstChild("Content")
    local v24 = Content and Content:FindFirstChild(p11)

    return if v24 and v24:IsA("GuiObject") and v23.Visible then v24 else nil
end

function t1.Temper(p12, p13) -- line: 173
    -- upvalues: Debris (copy), TweenService (copy), FXSprites (copy), Sequence (copy), t2 (copy), v1 (copy), v6 (copy), punch (copy)
    local v25 = p12:Card(p13)

    if not v25 then
        return
    end

    local v26 = t2[p13] or v1
    local TemperFX = v25:FindFirstChild("TemperFX")

    if TemperFX then
        TemperFX:Destroy()
    end

    local Frame = Instance.new("Frame")

    Frame.Name = "TemperFX"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundTransparency = 1
    Frame.ClipsDescendants = true
    Frame.Interactable = false
    Frame.ZIndex = v25.ZIndex + 5

    local UICorner = v25:FindFirstChildOfClass("UICorner")

    if UICorner then
        UICorner:Clone().Parent = Frame
    end

    local Frame2 = Instance.new("Frame")

    Frame2.Name = "Sheen"
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame2.Position = UDim2.fromScale(-0.32, 0.5)
    Frame2.Size = UDim2.fromScale(0.32, 2.4)
    Frame2.Rotation = 18
    Frame2.BorderSizePixel = 0
    Frame2.BackgroundColor3 = v6:Lerp(v26, 0.35)
    Frame2.ZIndex = Frame.ZIndex

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Transparency = Sequence({
        { 0, 1 },
        { 0.4, 0.4 },
        { 0.5, 0.12 },
        { 0.6, 0.4 },
        { 1, 1 }
    })
    UIGradient.Parent = Frame2
    Frame2.Parent = Frame
    Frame.Parent = v25
    TweenService:Create(Frame2, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
        Position = UDim2.fromScale(1.32, 0.5)
    }):Play()

    local ImageLabel = v25:FindFirstChild("ImageLabel")

    if ImageLabel and ImageLabel:IsA("GuiObject") then
        for v27, v28 in ipairs({ 2.6, 1.8199999999999998 }) do
            local ImageLabel2 = Instance.new("ImageLabel")

            ImageLabel2.Name = "TemperRing"
            ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
            ImageLabel2.Position = UDim2.fromScale(ImageLabel.Position.X.Scale + (0.5 - ImageLabel.AnchorPoint.X) * ImageLabel.Size.X.Scale, ImageLabel.Position.Y.Scale + (0.5 - ImageLabel.AnchorPoint.Y) * ImageLabel.Size.Y.Scale)
            ImageLabel2.Size = ImageLabel.Size
            ImageLabel2.SizeConstraint = ImageLabel.SizeConstraint
            ImageLabel2.BackgroundTransparency = 1
            ImageLabel2.Image = FXSprites.Ripple
            ImageLabel2.ImageColor3 = v26
            ImageLabel2.ImageTransparency = 0
            ImageLabel2.Interactable = false
            ImageLabel2.ZIndex = Frame.ZIndex
            ImageLabel2.Parent = v25

            local v29 = (v27 - 1) * 0.08

            TweenService:Create(ImageLabel2, TweenInfo.new(0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false, v29), {
                ImageTransparency = 1,
                Size = UDim2.new(ImageLabel.Size.X.Scale * v28, ImageLabel.Size.X.Offset, ImageLabel.Size.Y.Scale * v28, ImageLabel.Size.Y.Offset)
            }):Play()
            Debris:AddItem(ImageLabel2, 0.6 + v29 + 0.1)
        end

        punch(ImageLabel, 1.22)
    end

    local Amount = v25:FindFirstChild("Amount")

    if Amount and Amount:IsA("GuiObject") then
        punch(Amount, 1.12)
    end

    Debris:AddItem(Frame, 0.65)
end

function t1.PanelsOpen(p14) -- line: 251
    local v30 = p14.UI and p14.UI.Manager
    local v31 = v30 and v30.Opened

    return v31 ~= nil and #v31.Frames > 0
end

function t1.QueueMastery(p15) -- line: 257
    if p15.MasteryQueued then
        return
    end

    p15.MasteryQueued = true
    task.spawn(function() -- line: 262
        -- upvalues: p15 (copy)
        local elapsed = os.clock()

        while true do
            if os.clock() - elapsed < 90 then
                local ThrowCinematic = rawget(p15.Controllers, "ThrowCinematic")

                if p15:PanelsOpen() or ThrowCinematic and ThrowCinematic.Active then
                    task.wait(0.25)
                    continue
                end
            end

            break
        end

        task.wait(0.5)
        p15.MasteryQueued = false
        p15:PlayMastery()
    end)
end

function t1.PlayMastery(p16) -- line: 278
    -- upvalues: Debris (copy), RunService (copy), FXSprites (copy), RandomRange (copy), Sequence (copy), t3 (copy), v4 (copy), v6 (copy), emitter (copy)
    local Character = p16.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local Map = p16.Controllers.Map

    Map = Map and rawget(p16.Controllers.Map, "SeaLife")

    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") and Map and Map.BuildFish then
        local Folder = Instance.new("Folder")

        Folder.Name = "MasterySchool"
        Folder.Parent = workspace

        local Attachment = Instance.new("Attachment")

        Attachment.Name = "MasteryFloor"
        Attachment.Position = Vector3.new(0, -2.9, 0)
        Attachment.Parent = HumanoidRootPart
        emitter(Attachment, {
            LightEmission = 0.6,
            Texture = FXSprites.Ripple,
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Color = ColorSequence.new(v4),
            SpreadAngle = Vector2.new(0, 0),
            Speed = NumberRange.new(0.01),
            Lifetime = NumberRange.new(1.4),
            Rotation = NumberRange.new(0, 360),
            Size = Sequence({
                { 0, 1.5 },
                { 0.4, 10 },
                { 1, 16 }
            }),
            Transparency = Sequence({
                { 0, 0.2 },
                { 0.5, 0.5 },
                { 1, 1 }
            })
        }):Emit(1)
        Debris:AddItem(Attachment, 1.6)

        local t5 = {}

        for i = 1, 7 do
            local v32 = Map.BuildFish(RandomRange(1.6, 2.4), Folder, t3)
            local t6 = {}

            for _, descendant in ipairs(v32:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Material = Enum.Material.ForceField
                    descendant.Transparency = 1
                    table.insert(t6, descendant)
                end
            end

            v32:PivotTo(HumanoidRootPart.CFrame * CFrame.new(0, -3, 0))

            local PrimaryPart = v32.PrimaryPart
            local Attachment = Instance.new("Attachment")

            Attachment.Position = Vector3.new(0, PrimaryPart.Size.Y * 0.3, 0)
            Attachment.Parent = PrimaryPart

            local Attachment2 = Instance.new("Attachment")

            Attachment2.Position = Vector3.new(0, -PrimaryPart.Size.Y * 0.3, 0)
            Attachment2.Parent = PrimaryPart

            local Trail = Instance.new("Trail")

            Trail.Attachment0 = Attachment
            Trail.Attachment1 = Attachment2
            Trail.FaceCamera = true
            Trail.LightEmission = 0.6
            Trail.LightInfluence = 0
            Trail.Lifetime = 0.4
            Trail.MinLength = 0.05
            Trail.Color = ColorSequence.new(v6, v4)
            Trail.Transparency = Sequence({
                { 0, 0.35 },
                { 1, 1 }
            })
            Trail.WidthScale = Sequence({
                { 0, 1 },
                { 1, 0 }
            })
            Trail.Parent = PrimaryPart
            table.insert(t5, {
                Model = v32,
                Parts = t6,
                Phase = (i - 1) / 7 * 3.141592653589793 * 2 + RandomRange(-0.35, 0.35),
                Radius = RandomRange(3.4, 5.2),
                Turns = RandomRange(1.2, 1.7) * (math.random() < 0.5 and 1 or -1),
                Delay = (i - 1) * 0.12 * RandomRange(0.6, 1.4),
                Bob = RandomRange(0, 6.283185307179586)
            })
        end

        local elapsed = os.clock()
        local v35 = false
        local connection

        local function place(p17, p18) -- line: 355
            -- upvalues: HumanoidRootPart (copy)
            local v36 = 1 - (1 - p18) * (1 - p18)
            local v37 = p17.Phase + v36 * p17.Turns * 3.141592653589793 * 2
            local v38 = p17.Radius + (0.9 - p17.Radius) * p18 ^ 1.6
            local v41 = v36 * 7.2 + -3 + math.sin(p18 * 9 + p17.Bob) * 0.25

            return HumanoidRootPart.Position + Vector3.new(math.cos(v37) * v38, v41, math.sin(v37) * v38)
        end

        connection = RunService.Heartbeat:Connect(function() -- line: 362
            -- upvalues: p16 (copy), Folder (copy), t5 (copy), elapsed (copy), v35 (ref), connection (ref), place (copy), HumanoidRootPart (copy), Debris (copy)
            if not HumanoidRootPart.Parent then
                connection:Disconnect()
                Folder:Destroy()

                return
            end

            local v44 = os.clock() - elapsed
            local v45 = false

            for _, v46 in ipairs(t5) do
                local v48 = math.clamp((v44 - v46.Delay) / 2.3, 0, 1)
                local v49 = place(v46, v48)
                local v51 = place(v46, (math.min(v48 + 0.02, 1))) - v49

                v46.Model:PivotTo(if v51.Magnitude > 0.001 then CFrame.lookAt(v49, v49 + v51) else CFrame.new(v49))

                local v55 = math.clamp(v48 / 0.12, 0, 1) * (1 - math.clamp((v48 - 0.8) / 0.2, 0, 1))

                for _, v56 in ipairs(v46.Parts) do
                    v56.Transparency = 1 - v55 * 0.85
                end

                v45 = v45 or v48 < 1
            end

            if not v35 and v44 >= 2.116 then
                v35 = true
                p16:MasteryBurst(HumanoidRootPart)
            end

            if not v45 then
                connection:Disconnect()

                for _, v57 in ipairs(t5) do
                    for _, v58 in ipairs(v57.Parts) do
                        v58.Transparency = 1
                    end
                end

                Debris:AddItem(Folder, 0.5)
            end
        end)
    end
end

function t1.MasteryBurst(p19, p20) -- line: 401
    -- upvalues: Debris (copy), FXSprites (copy), Sequence (copy), v4 (copy), v5 (copy), v6 (copy), emitter (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "MasteryBurst"
    Attachment.Position = Vector3.new(0, 4.2, 0)
    Attachment.Parent = p20
    emitter(Attachment, {
        LightEmission = 0.7,
        LockedToPart = true,
        Texture = FXSprites.SoftBall,
        Color = ColorSequence.new(v6:Lerp(v4, 0.5)),
        Lifetime = NumberRange.new(0.55),
        Size = Sequence({
            { 0, 0.5 },
            { 0.3, 3.2 },
            { 1, 3.8 }
        }),
        Transparency = Sequence({
            { 0, 0.55 },
            { 0.3, 0.5 },
            { 1, 1 }
        })
    }):Emit(1)
    emitter(Attachment, {
        LightEmission = 1,
        Drag = 2.2,
        Acceleration = Vector3.new(0, -4, 0),
        Texture = FXSprites.Spark,
        Color = ColorSequence.new(v5, v4),
        Lifetime = NumberRange.new(1.4, 2.2),
        Speed = NumberRange.new(4, 9),
        Rotation = NumberRange.new(0, 90),
        RotSpeed = NumberRange.new(-90, 90),
        Size = Sequence({
            { 0, 0 },
            { 0.15, 0.5 },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 0.7, 0.35 },
            { 1, 1 }
        })
    }):Emit(26)
    emitter(Attachment, {
        LightEmission = 0.3,
        Brightness = 1.6,
        Drag = 3,
        Acceleration = Vector3.new(0, -3, 0),
        Texture = FXSprites.GoldLeaf,
        Color = ColorSequence.new(v5),
        Lifetime = NumberRange.new(1.6, 2.4),
        Speed = NumberRange.new(3, 6),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-200, 200),
        Size = Sequence({
            { 0, 0.35 },
            { 1, 0.25 }
        }),
        Transparency = Sequence({
            { 0, 0.1 },
            { 0.75, 0.3 },
            { 1, 1 }
        })
    }):Emit(10)
    p19.Modules.Sound.Play("Twinkle")
    Debris:AddItem(Attachment, 2.6)
end

return t1
