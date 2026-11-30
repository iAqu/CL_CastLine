-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Debris = game:GetService("Debris")
local TweenService = game:GetService("TweenService")
local Sound = require(ReplicatedStorage.Shared.Modules.Sound)
local t1 = {}
local t2 = {
    ["Mythical Lucky Chest"] = 1,
    ["Godly Lucky Chest"] = 1.3,
    ["Secret Lucky Chest"] = 1.6,
    ["Admin Lucky Chest"] = 2,
    ["Like Gift"] = 1.15
}
local t3 = {
    ["Like Gift"] = Color3.fromRGB(255, 110, 190)
}
local t4 = {
    "Chests",
    "Cages",
    "Exclusive"
}
local v1 = Color3.fromRGB(255, 214, 70)
local v2 = Color3.fromRGB(90, 235, 110)
local v3 = Color3.fromRGB(200, 140, 255)
local v4 = Color3.fromRGB(235, 215, 170)
local t5 = {
    TopColorPart = true,
    TopColorPart2 = true,
    FrontColorPart = true,
    FrontColorPart2 = true,
    Question = true,
    SpecTop = true
}

local function easeOutBack(p1) -- line: 81
    return (p1 - 1) ^ 3 * 2.70158 + 1 + (p1 - 1) ^ 2 * 1.70158
end

local function easeInBack(p2) -- line: 87
    return p2 ^ 3 * 2.70158 - p2 ^ 2 * 1.70158
end

local function playSound(p3, p4, p5) -- line: 92
    -- upvalues: Sound (copy)
    Sound.Play({
        Name = p3,
        Volume = p4,
        PlaybackSpeed = p5 or 1
    })
end

local function ghostPart(p6, p7) -- line: 96
    -- upvalues: Debris (copy)
    local Part = Instance.new("Part")

    Part.Name = "ChestOpenFX"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(p6)
    Part.Parent = workspace
    Debris:AddItem(Part, p7)

    return Part
end

local function coinSpray(p8, p9) -- line: 112
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxassetid://128844569431434"
    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top
    ParticleEmitter.SpreadAngle = Vector2.new(38, 38)
    ParticleEmitter.Speed = NumberRange.new(11, 17)
    ParticleEmitter.Acceleration = Vector3.new(0, -42, 0)
    ParticleEmitter.Drag = 1.5
    ParticleEmitter.Lifetime = NumberRange.new(0.6, 0.95)
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.RotSpeed = NumberRange.new(-260, 260)
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(0.12, 0.75),
        NumberSequenceKeypoint.new(1, 0.45)
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.75, 0),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Parent = p8
    ParticleEmitter:Emit((math.floor(p9 * 10 + 0.5)))
end

local function floatLabel(p10, p11, p12, p13, p14, p15) -- line: 142
    -- upvalues: Debris (copy), TweenService (copy)
    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "ChestOpenLabel"
    BillboardGui.Size = UDim2.fromScale(p13 * 7, p13 * 1.3)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = 120
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 2.2 - p15 * 1.05, 0)
    BillboardGui.Adornee = p10
    BillboardGui.Enabled = false

    local TextLabel = Instance.new("TextLabel")

    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.Font = Enum.Font.FredokaOne
    TextLabel.TextScaled = true
    TextLabel.Text = p11
    TextLabel.TextColor3 = p12
    TextLabel.TextStrokeTransparency = 1
    TextLabel.Parent = BillboardGui

    local UIStroke = Instance.new("UIStroke")

    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.Thickness = 0.08
    UIStroke.Color = Color3.new(0, 0, 0)
    UIStroke.LineJoinMode = Enum.LineJoinMode.Round
    UIStroke.Parent = TextLabel

    local UIScale = Instance.new("UIScale")

    UIScale.Scale = 0
    UIScale.Parent = TextLabel
    BillboardGui.Parent = p10
    task.delay(p14, function() -- line: 176
        -- upvalues: BillboardGui (copy), TextLabel (copy), UIStroke (copy), UIScale (copy), TweenService (copy)
        if BillboardGui.Parent then
            BillboardGui.Enabled = true
            TweenService:Create(UIScale, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play()
            TweenService:Create(BillboardGui, TweenInfo.new(1.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                StudsOffsetWorldSpace = BillboardGui.StudsOffsetWorldSpace + Vector3.new(0, 1.8, 0)
            }):Play()

            local v7 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 1)

            TweenService:Create(TextLabel, v7, {
                TextTransparency = 1
            }):Play()
            TweenService:Create(UIStroke, v7, {
                Transparency = 1
            }):Play()
        end
    end)
    Debris:AddItem(BillboardGui, p14 + 1.3 + 0.1)
end

local t6 = {}

t6.__index = t6

function t1.FindTemplate(p16, p17) -- line: 195
    -- upvalues: t4 (copy)
    local Items = p16.Prefabs:FindFirstChild("Items")

    if Items then
        for _, v8 in ipairs(t4) do
            local v9 = Items:FindFirstChild(v8)
            local v10 = v9 and v9:FindFirstChild(p17)

            if v10 and v10:IsA("Model") then
                return v10
            end
        end
    end

    return nil
end

function t1.LevelFor(p18, p19) -- line: 210
    -- upvalues: t2 (copy)
    if t2[p19] then
        return t2[p19]
    end

    local v11 = p18.Content.FishingObjects:Get(p19, true)

    return (math.clamp(1 + ((tonumber(v11 and p18.Config.RarityConfig.GetOrder(v11.Rarity) or 5) or 5) - 5) * 0.3, 0.8, 2))
end

function t1.Money(p20, p21) -- line: 219
    local function v14() -- line: 220
        -- upvalues: p20 (copy), p21 (copy)
        return p20.Vendors.MoneyLib.HandleMillion(p21)
    end

    local ok, result = pcall(v14)

    return "+$" .. (if not ok or not result then tostring(p21) else tostring(result))
end

function t1.LandingSpot(_, p23, p24) -- line: 229
    local LookVector = p24.CFrame.LookVector
    local v15 = Vector3.new(LookVector.X, 0, LookVector.Z)
    local v16 = if v15.Magnitude > 0.001 then v15.Unit else Vector3.new(0, 0, -1)
    local v18 = Vector3.new(-v16.Z, 0, v16.X)
    local v19 = p24.Position + v16 * 5 + v18 * ((math.random() * 2 - 1) * 1.2)
    local v20 = RaycastParams.new()

    v20.FilterType = Enum.RaycastFilterType.Exclude
    v20.FilterDescendantsInstances = { p23 }
    v20.RespectCanCollide = true

    local v21 = workspace:Raycast(v19 + Vector3.new(0, 6, 0), Vector3.new(0, -18, 0), v20)

    if v21 then
        return v21.Position
    end

    local Humanoid = p23:FindFirstChildOfClass("Humanoid")
    local v22 = p24.Size.Y * 0.5 + (if Humanoid then Humanoid.HipHeight else 2)

    return (Vector3.new(v19.X, p24.Position.Y - v22, v19.Z))
end

function t1.Play(p25, p26, p27, p28) -- line: 250
    -- upvalues: Players (copy), RunService (copy), Sound (copy), t3 (copy), v1 (copy), t5 (copy), t6 (copy)
    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v24 = p25:FindTemplate(p26)

    if Character and HumanoidRootPart and v24 then
        if p25.Current then
            p25.Current:Exit(true)
        end

        local clone = v24:Clone()
        local t7 = {}
        local descendant

        for _, descendant2 in ipairs(clone:GetDescendants()) do
            if descendant2:IsA("BasePart") then
                descendant2.CanCollide = false
                descendant2.CanQuery = false
                descendant2.CanTouch = false
                descendant2.CastShadow = false

                if t5[descendant2.Name] then
                    table.insert(t7, {
                        Part = descendant2,
                        Base = descendant2.Transparency
                    })
                end
            elseif descendant2:IsA("Motor6D") and descendant2.Name == "TopColorPart" then
                descendant = descendant2
            end
        end

        local BoundingBox, BoundingBox2 = clone:GetBoundingBox()
        local v25 = clone:GetPivot().Position.Y - (BoundingBox.Position.Y - BoundingBox2.Y * 0.5)
        local v26 = clone:FindFirstChild("TopColorPart2", true) or clone:FindFirstChildWhichIsA("BasePart", true)
        local v27 = Character:FindFirstChild("RightHand") or Character:FindFirstChild("Right Arm")
        local Position = if not (v27 and v27:IsA("BasePart")) then HumanoidRootPart.Position else v27.Position
        local t9 = {
            ExitAt = 1.65,
            ExitTime = 0.3,
            Landed = false,
            Burst = false,
            Owner = p25,
            Model = clone,
            Hand = Position,
            Ground = p25:LandingSpot(Character, HumanoidRootPart),
            PivotHeight = v25,
            ChestHeight = BoundingBox2.Y,
            LidMotor = descendant
        }

        t9.LidBase = descendant and descendant.C0
        t9.LidParts = t7
        t9.Loot = p27 or {}
        t9.OnBurst = p28

        local v28 = t3[p26]

        if not v28 then
            v28 = if not (v26 and v26:IsA("BasePart")) then v1 else v26.Color
        end

        t9.Color = v28
        t9.Level = p25:LevelFor(p26)
        t9.Start = os.clock()

        local v29 = setmetatable(t9, t6)

        clone:ScaleTo(0.3)
        clone:PivotTo(CFrame.new(Position))
        clone.Parent = workspace
        p25.Current = v29
        Sound.Play({
            Name = "Throw",
            Volume = 0.25,
            PlaybackSpeed = 1.1
        })
        v29.Connection = RunService.RenderStepped:Connect(function() -- line: 318
            -- upvalues: v29 (copy)
            v29:Step()
        end)
    elseif p28 then
        task.spawn(p28)
    end
end

function t6.Centre(p29, p30) -- line: 324
    return p29.Ground + Vector3.new(0, p29.ChestHeight * p30 * 0.5, 0)
end

function t6.Step(p31) -- line: 328
    if not p31.Model.Parent then
        p31:Destroy()

        return
    end

    local v31 = os.clock() - p31.Start
    local v33 = p31.Ground + Vector3.new(0, p31.PivotHeight * 0.8, 0)
    local v34, v35

    if v31 < 0.5 then
        local v36 = v31 / 0.5

        v34 = math.min(v36 * 1.6, 1) * 0.5 + 0.3

        local v39 = p31.Ground + Vector3.new(0, p31.PivotHeight * v34, 0)

        v33 = p31.Hand:Lerp(v39, v36) + Vector3.new(0, 12 * v36 * (1 - v36), 0)
        v35 = 5.235987755982989 * (1 - v36)
    else
        if not p31.Landed then
            p31:Land()
        end

        local v42 = v31 - 0.5

        if v42 < 0.3 then
            local v43 = v42 / 0.3

            v34 = 0.8 * (1 - math.exp(-4 * v43) * 0.16000000000000003 * math.cos(v43 * 3.141592653589793 * 2))
        else
            v34 = 0.8
        end

        v35 = 0
    end

    local n1 = 0

    if v31 >= 0.85 and v31 < 1.15 then
        local v47 = (v31 - 0.85) / 0.29999999999999993

        n1 = math.sin(v31 * 42) * 0.15707963267948966 * v47

        if v31 > 1.0699999999999998 then
            v34 *= 0.9
        end
    elseif v31 >= 1.15 and v31 < 1.5 then
        local v49 = (v31 - 1.15) / 0.35

        v34 *= math.exp(-5 * v49) * 0.17999999999999994 * math.cos(v49 * 3.141592653589793 * 2.5) + 1
    end

    if not p31.Burst and v31 >= 1.15 then
        p31:Pop()
    end

    local v53 = p31.ExitAt <= v31
    local v54, v55

    if v53 then
        local v57 = math.clamp((v31 - p31.ExitAt) / p31.ExitTime, 0, 1)

        v54 = v34 * math.max(1 - (v57 ^ 3 * 2.70158 - v57 ^ 2 * 1.70158), 0.01)
        v55 = v57 >= 1
    end

    if v53 and v55 then
        p31:Finish()

        return
    end

    if not v53 then
        v54 = v34
    end

    if v31 >= 0.5 then
        v33 = p31.Ground + Vector3.new(0, p31.PivotHeight * v54, 0)
    end

    local CurrentCamera = workspace.CurrentCamera
    local v60 = if CurrentCamera then Vector3.new(CurrentCamera.CFrame.Position.X, v33.Y, CurrentCamera.CFrame.Position.Z) else v33 + Vector3.new(0, 0, 1)

    if (v60 - v33).Magnitude < 0.001 then
        v60 = v33 + Vector3.new(0, 0, 1)
    end

    p31.Model:ScaleTo((math.max(v54, 0.01)))
    p31.Model:PivotTo(CFrame.lookAt(v33, v60) * CFrame.Angles(v35, 0, n1))
    p31:StepLid(v31, v54)
end

function t6.StepLid(p32, p33, p34) -- line: 397
    if not (p32.LidMotor and p32.LidBase) then
        return
    end

    local LidBase = p32.LidBase
    local v61 = CFrame.new(LidBase.Position * p34) * LidBase.Rotation

    if p33 < 1.15 then
        p32.LidMotor.C0 = v61
    else
        local v63 = math.clamp((p33 - 1.15) / 0.45, 0, 1)
        local v64 = p34 * 2.4 * (1 - (1 - v63) ^ 3)

        p32.LidMotor.C0 = v61 * CFrame.new(0, v64, v64 * 0.35) * CFrame.Angles(v63 * -0.6632251157578453, 0, v63 * 0.2652900463031381)

        local v66 = math.clamp((v63 - 0.45) / 0.55, 0, 1)

        for _, v67 in ipairs(p32.LidParts) do
            v67.Part.Transparency = v67.Base + (1 - v67.Base) * v66
        end
    end
end

function t6.Collect(p35) -- line: 416
    return p35.Owner.Controllers.ThrowCinematic.Sub.FishCollect
end

function t6.Land(p36) -- line: 420
    -- upvalues: Sound (copy), v4 (copy)
    p36.Landed = true
    p36:Collect():Burst(p36.Ground + Vector3.new(0, 0.3, 0), v4, 0.55, false, nil, true)

    local v68 = 1.15 - (p36.Level - 1) * 0.1

    Sound.Play({
        Name = "CastImpact",
        Volume = 0.3,
        PlaybackSpeed = v68 or 1
    })
end

function t6.FireBurst(p37) -- line: 426
    local OnBurst = p37.OnBurst

    if OnBurst then
        p37.OnBurst = nil
        task.spawn(OnBurst)
    end
end

function t6.Pop(p38) -- line: 434
    -- upvalues: Sound (copy), v1 (copy), v2 (copy), v3 (copy), ghostPart (copy), coinSpray (copy), floatLabel (copy)
    p38.Burst = true
    p38:FireBurst()

    local Level, Loot = p38.Level, p38.Loot
    local v69 = p38:Centre(0.8)
    local v70 = p38:Collect()

    v70:Burst(v69, p38.Color, 0.85 * Level, Level >= 1.5)

    local v71 = 1.05 - (Level - 1) * 0.08

    Sound.Play({
        Name = "Magical_Pop",
        Volume = 0.45,
        PlaybackSpeed = v71 or 1
    })

    local v72 = ghostPart(v69, 2.8)
    local Coins = Loot.Coins
    local v73 = 0

    if tonumber(Coins) then
        coinSpray(v72, Level)
        Sound.Play({
            Name = "CashCollect",
            Volume = 0.3,
            PlaybackSpeed = 1
        })
        floatLabel(v72, p38.Owner:Money(Loot.Coins), v2, 1, 0.04, 0)
        v73 = 0 + 1
    end

    if tonumber(Loot.Fish) then
        floatLabel(v72, string.format("+%d Fish", Loot.Fish), v1, 1, 0.04, v73)
        v73 += 1
    end

    if Loot.Bait then
        floatLabel(v72, string.format("+%dx %s", tonumber(Loot.BaitAmount) or 1, (tostring(Loot.Bait))), v1, 0.8, v73 * 0.08 + 0.04, v73)
        v73 += 1
    end

    if Loot.Item and not Loot.Rare then
        floatLabel(v72, "+" .. tostring(Loot.Item), v1, 0.9, v73 * 0.08 + 0.04, v73)
        v73 += 1
    end

    local Stone = Loot.Stone or Loot.Scroll or Loot.Rare and Loot.Item

    if not Stone then
        return
    end

    floatLabel(v72, "+" .. tostring(Stone), v3, 0.95, 0.16, v73)
    task.delay(0.16, function() -- line: 471
        -- upvalues: Level (copy), v69 (copy), v70 (copy), Sound (copy), v3 (copy)
        v70:Burst(v69, v3, 0.8 * Level, true)
        Sound.Play({
            Name = "Magic_Logo",
            Volume = 0.4,
            PlaybackSpeed = 1
        })
    end)
end

function t6.Exit(p39, p40) -- line: 480
    local v75 = os.clock() - p39.Start

    if v75 < 1.15 then
        p39.Start -= 1.15 - v75
        v75 = 1.15
    end

    if not p39.Landed then
        p39.Landed = true
    end

    if not p39.Burst then
        p39:Pop()
    end

    if not p40 then
        return
    end

    p39.ExitAt = math.min(p39.ExitAt, v75)
    p39.ExitTime = 0.16
end

function t6.Finish(p41) -- line: 498
    p41:Collect():Burst(p41:Centre(0.4), p41.Color, 0.5, false, nil, true)
    p41:Destroy()
end

function t6.Destroy(p42) -- line: 503
    p42:FireBurst()

    if p42.Connection then
        p42.Connection:Disconnect()
        p42.Connection = nil
    end

    if p42.Owner.Current == p42 then
        p42.Owner.Current = nil
    end

    p42.Model:Destroy()
end

function t1.Init(p43) -- line: 515
    p43.Events.Client("FishingObject"):Connect(function(p44, p45, p46) -- line: 516
        -- upvalues: p43 (copy)
        if p44 ~= "Opened" or type(p45) ~= "string" then
            return
        end

        p43:Play(p45, if type(p46) == "table" then p46 else nil)
    end)
end

return t1
