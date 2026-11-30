-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Players = game:GetService("Players")

game:GetService("ReplicatedStorage")

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local v1 = Color3.fromRGB(255, 221, 80)
local v2 = UDim2.fromScale(4.6, 1.84)
local v3 = Color3.fromRGB(255, 255, 255)
local v4 = Color3.fromRGB(255, 215, 80)
local v5 = "#" .. v4:ToHex()
local v6 = Color3.fromRGB(40, 28, 18)
local t1 = {
    SubModules = script:GetChildren()
}

t1.Folder = false
t1.Ponds = {}
t1.Eggs = {}
t1.ViewedOwner = false
t1.Prompts = {}
t1.Busy = {}
t1.Claimed = {}
t1.Guides = {}
t1.Beam = false
t1.Guiding = false
t1.Announced = {}
t1.ReadyScanned = false

local function formatTime(p1) -- line: 150
    local v8 = math.max(0, (math.ceil(p1)))
    local v9 = v8 // 3600
    local v10 = v8 % 3600 // 60
    local v11 = v8 % 60

    if v9 > 0 then
        return string.format("%d:%02d:%02d", v9, v10, v11)
    end

    return string.format("%d:%02d", v10, v11)
end

local function bounceOut(p2) -- line: 162
    if p2 < 0.36363636363636365 then
        return p2 * 7.5625 * p2
    end

    if p2 < 0.7272727272727273 then
        local v12 = p2 - 0.5454545454545454

        return v12 * 7.5625 * v12 + 0.75
    end

    if p2 < 0.9090909090909091 then
        local v13 = p2 - 0.8181818181818182

        return v13 * 7.5625 * v13 + 0.9375
    end

    local v14 = p2 - 0.9545454545454546

    return v14 * 7.5625 * v14 + 0.984375
end

local function stripRecord(p3) -- line: 177
    if p3.PulseTween then
        p3.PulseTween:Cancel()
    end

    if p3.Glow then
        p3.Glow:Destroy()
        p3.Glow = nil
    end

    if p3.Label then
        p3.Label:Destroy()
        p3.Label = nil
    end
end

local function flatDistance(p4, p5) -- line: 192
    local v15 = p4.CFrame:PointToObjectSpace(p5)
    local v16 = p4.Size / 2
    local v18 = math.max(math.abs(v15.X) - v16.X, 0)
    local v20 = math.max(math.abs(v15.Z) - v16.Z, 0)

    return (math.sqrt(v18 * v18 + v20 * v20))
end

function t1.Bed(p6) -- line: 201
    local World = workspace:FindFirstChild("World")
    local Pond = World and World:FindFirstChild("Pond")
    local Interactable = Pond and Pond:FindFirstChild("Interactable")
    local v22 = Interactable and Interactable:FindFirstChild(p6.Config.PetConfig.Hatchery.Anchor, true)

    return if v22 and v22:IsA("BasePart") then v22 else nil
end

function t1.Anchors(p7) -- line: 211
    local Hatchery = p7.Config.PetConfig.Hatchery
    local v23 = p7:Bed()

    if not v23 then
        return nil
    end

    local t2 = {}

    for i = 1, Hatchery.Slots do
        local v24 = v23:FindFirstChild("Slot" .. i)

        if v24 and v24:IsA("BasePart") then
            t2[tostring(i)] = v24
        end
    end

    return t2
end

local function textLabel(p8, p9, p10, p11) -- line: 229
    -- upvalues: v3 (copy), v6 (copy)
    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = p8
    TextLabel.BackgroundTransparency = 1
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.fromScale(0.5, p9)
    TextLabel.Size = UDim2.fromScale(1, p10)
    TextLabel.Font = Enum.Font.FredokaOne
    TextLabel.TextScaled = true
    TextLabel.Text = ""
    TextLabel.TextColor3 = v3
    TextLabel.Parent = p11

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = v6
    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Thickness = 0.08
    UIStroke.Parent = TextLabel

    return TextLabel
end

function t1.BuildLabel(p12, p13) -- line: 252
    -- upvalues: v2 (copy), v6 (copy), textLabel (copy)
    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "EggLabel"
    BillboardGui.Size = v2
    BillboardGui.MaxDistance = 70
    BillboardGui.LightInfluence = 0
    BillboardGui.ResetOnSpawn = false
    BillboardGui.Adornee = p13.Anchor

    local v25 = textLabel("EggName", 0.19, 0.38, BillboardGui)

    v25.Text = p13.DisplayName

    if p13.Rarity then
        p12.Utils.Text.Visuals.PaintRarity(v25, p13.Rarity)
    end

    local v26 = textLabel("Timer", 0.5700000000000001, 0.38, BillboardGui)
    local UIScale = Instance.new("UIScale")

    UIScale.Parent = v26

    local Frame = Instance.new("Frame")

    Frame.Name = "GrowBar"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.865)
    Frame.Size = UDim2.fromScale(0.72, 0.13)
    Frame.BackgroundColor3 = v6
    Frame.BackgroundTransparency = 0.25
    Frame.BorderSizePixel = 0
    Frame.Parent = BillboardGui

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(0.5, 0)
    UICorner.Parent = Frame

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = v6
    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.Thickness = 0.12
    UIStroke.Parent = Frame

    local Frame2 = Instance.new("Frame")

    Frame2.Name = "Fill"
    Frame2.AnchorPoint = Vector2.new(0, 0.5)
    Frame2.Position = UDim2.fromScale(0, 0.5)
    Frame2.Size = UDim2.fromScale(0, 1)
    Frame2.BackgroundColor3 = p13.Color
    Frame2.BorderSizePixel = 0
    Frame2.Parent = Frame

    local UICorner2 = Instance.new("UICorner")

    UICorner2.CornerRadius = UDim.new(0.5, 0)
    UICorner2.Parent = Frame2
    BillboardGui.Parent = p13.Model
    p13.Label = BillboardGui
    p13.Timer = v26
    p13.Pulse = UIScale
    p13.Fill = Frame2
end

function t1.BuildEgg(p14, p15, p16, p17) -- line: 304
    -- upvalues: Exact (copy)
    local PetConfig = p14.Config.PetConfig
    local v27 = PetConfig.GetEgg(p16.Egg)

    if not v27 then
        return nil
    end

    local Egg = p14.Content.Item.Egg
    local GetInstance = Egg.GetInstance
    local ItemName = PetConfig.ItemName
    local ok, result = pcall(GetInstance, Egg, ItemName(v27))

    if not ok or not result then
        return nil
    end

    for _, descendant in ipairs(result:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        elseif descendant:IsA("LuaSourceContainer") then
            descendant:Destroy()
        elseif descendant:IsA("ProximityPrompt") then
            descendant:Destroy()
        elseif descendant:IsA("BillboardGui") then
            descendant:Destroy()
        end
    end

    local _, BoundingBox = result:GetBoundingBox()

    result.Name = "Egg" .. p15

    local Position = (p17.CFrame * CFrame.new(0, p17.Size.Y / 2, 0)).Position
    local v28 = PetConfig.GrowTime(v27)
    local t3 = {
        Scale = -1,
        Lift = 0,
        Landed = false,
        Shown = "",
        FillK = -1,
        Ready = false,
        PopAt = false,
        Slot = p15,
        Egg = p16.Egg,
        ReadyAt = p16.ReadyAt,
        GrowTime = v28,
        Model = result,
        Anchor = p17,
        Full = result:GetScale() * (v27.EggSize or PetConfig.Hatchery.EggSize) / math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z, 0.001),
        Base = p14:FaceEast(Position),
        BornAt = os.clock(),
        Drop = Exact() - (p16.ReadyAt - v28) < 2,
        Phase = math.random() * 4,
        DisplayName = v27.DisplayName,
        Rarity = v27.Rarity,
        Color = p14.Reveal:RarityColor(v27.Rarity)
    }

    result.Parent = p14.Folder
    p14:BuildLabel(t3)

    return t3
end

function t1.SeatPrompts(p18, p19, p20) -- line: 359
    local v30 = p18.Prompts[p19]

    if not (v30 and v30.Attachment.Parent) then
        return
    end

    local v31 = if p20 then p20 / 2 else 1.2

    v30.Attachment.Position = Vector3.new(0, v30.Anchor.Size.Y / 2 + v31, 0)
end

function t1.DropEgg(p21, p22) -- line: 367
    local v33 = p21.Eggs[p22]

    p21.Eggs[p22] = nil
    p21:SeatPrompts(p22)

    if not v33 then
        return
    end

    if v33.PulseTween then
        v33.PulseTween:Cancel()
    end

    if v33.Glow then
        v33.Glow:Destroy()
        v33.Glow = nil
    end

    if v33.Label then
        v33.Label:Destroy()
        v33.Label = nil
    end

    if v33.Model then
        v33.Model:Destroy()
    end
end

function t1.Take(p23, p24) -- line: 380
    local v34 = p23.Eggs[p24]

    if not v34 then
        return nil, nil
    end

    p23.Eggs[p24] = nil
    p23.Claimed[p24] = v34.ReadyAt
    p23:SeatPrompts(p24)

    if v34.PulseTween then
        v34.PulseTween:Cancel()
    end

    if v34.Glow then
        v34.Glow:Destroy()
        v34.Glow = nil
    end

    if v34.Label then
        v34.Label:Destroy()
        v34.Label = nil
    end

    return v34.Model, v34.Base
end

function t1.FaceEast(_, p26) -- line: 394
    return CFrame.lookAt(p26, p26 - Vector3.new(1, 0, 0))
end

function t1.SlotBase(p27, p28) -- line: 399
    local v35 = p27:Anchors()
    local v36 = v35 and v35[p28]

    if v36 then
        return p27:FaceEast((v36.CFrame * CFrame.new(0, v36.Size.Y / 2, 0)).Position)
    end

    return nil
end

function t1.Refresh(p29, p30) -- line: 410
    local v37 = p29.Controllers.Islands:CurrentPond()
    local v38 = v37 and p29.Ponds[tostring(v37)]
    local v39 = v38 and p29:Anchors()

    if p30 or v37 ~= p29.ViewedOwner or not v39 then
        for v40 in pairs(p29.Eggs) do
            p29:DropEgg(v40)
        end

        p29.ViewedOwner = v37 or false
    end

    if v39 then
        p29:EnsurePrompts(v39)
    end

    if not (v38 and v39) then
        return
    end

    local v41 = v38.Data.Eggs or {}

    for v42, v43 in pairs(p29.Eggs) do
        local v44 = v41[v42]

        if (type(v44) ~= "table" or v44.Egg ~= v43.Egg or v44.ReadyAt ~= v43.ReadyAt) and not v43.LeavingAt then
            if v44 ~= nil then
                p29:DropEgg(v42)
            else
                v43.LeavingAt = os.clock()
            end
        end
    end

    for v45, v46 in pairs(p29.Claimed) do
        local v47 = v41[v45]

        if type(v47) ~= "table" or v47.ReadyAt ~= v46 then
            p29.Claimed[v45] = nil
        end
    end

    for v48, v49 in pairs(v41) do
        local v50 = p29.Eggs[v48]

        if v50 and v50.LeavingAt then
            v50 = nil
            p29:DropEgg(v48)
        end

        local v51 = type(v49) == "table" and p29.Claimed[v48] == v49.ReadyAt

        if not v50 and not v51 and type(v49) == "table" and v39[v48] then
            p29.Eggs[v48] = p29:BuildEgg(v48, v49, v39[v48])
        end
    end
end

function t1.BuildGlow(p31, p32) -- line: 460
    -- upvalues: v4 (copy)
    local BoundingBox, BoundingBox2 = p32.Model:GetBoundingBox()
    local Part = Instance.new("Part")

    Part.Name = "EggGlow" .. p32.Slot
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = BoundingBox2 * 0.8
    Part.CFrame = CFrame.new(BoundingBox.Position)

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Name = "ReadySparkles"
    ParticleEmitter.Texture = p31.Reveal.Textures.Glint
    ParticleEmitter.Color = ColorSequence.new(v4, Color3.new(1, 1, 1))
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.2, 0.45),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.Transparency = NumberSequence.new(0.1, 1)
    ParticleEmitter.Lifetime = NumberRange.new(1, 1.6)
    ParticleEmitter.Speed = NumberRange.new(0.4, 1.2)
    ParticleEmitter.Acceleration = Vector3.new(0, 1.6, 0)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.RotSpeed = NumberRange.new(-90, 90)
    ParticleEmitter.Rate = 5
    ParticleEmitter.Parent = Part

    local PointLight = Instance.new("PointLight")

    PointLight.Color = v4
    PointLight.Range = 9
    PointLight.Brightness = 1.2
    PointLight.Shadows = false
    PointLight.Parent = Part

    local Attachment = Instance.new("Attachment")

    Attachment.Name = "ReadyRing"
    Attachment.Position = Vector3.new(0, p32.Base.Position.Y + 0.08 - BoundingBox.Position.Y, 0)
    Attachment.Parent = Part

    local v53 = math.max(BoundingBox2.X, BoundingBox2.Z)
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Name = "ReadyRings"
    ParticleEmitter2.Texture = p31.Reveal.Textures.Ring
    ParticleEmitter2.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
    ParticleEmitter2.Rate = 1.4
    ParticleEmitter2.Lifetime = NumberRange.new(1.4)
    ParticleEmitter2.Speed = NumberRange.new(0)
    ParticleEmitter2.Rotation = NumberRange.new(0, 360)
    ParticleEmitter2.RotSpeed = NumberRange.new(-24, 24)
    ParticleEmitter2.Size = NumberSequence.new(v53 * 1.1, v53 * 1.6)
    ParticleEmitter2.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.3, 0.55),
        NumberSequenceKeypoint.new(0.7, 0.6),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter2.LightEmission = 0.8
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.Color = ColorSequence.new(v4)
    ParticleEmitter2.ZOffset = -1
    ParticleEmitter2.Parent = Attachment
    Part.Parent = p31.Folder

    return Part
end

function t1.MarkReady(p33, p34, p35) -- line: 535
    -- upvalues: TweenService (copy), v4 (copy)
    p34.Ready = true
    p34.Fill.BackgroundColor3 = v4
    p34.PulseTween = TweenService:Create(p34.Pulse, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Scale = 1.1
    })
    p34.PulseTween:Play()
    p34.Glow = p33:BuildGlow(p34)

    if not p35 then
        return
    end

    p34.PopAt = os.clock()

    local GlowPosition = p34.Glow.Position

    p33.Reveal:Sound("Ready", GlowPosition)
    p33.Reveal:Burst(GlowPosition, v4, 24, 3.5, p33.Folder)
end

function t1.Landed(p36, p37) -- line: 551
    local BasePosition = p37.Base.Position

    p36.Reveal:Sound("Place", BasePosition)
    p36.Reveal:Sound("PlaceThud", BasePosition)
    p36.Reveal:Dust(BasePosition, 3, nil, p36.Folder)
end

function t1.Knock(p38, p39) -- line: 559
    local PE06 = p38.Config.PolishConfig.PE06
    local Anchor = p39.Anchor or p39.Model and p39.Model.PrimaryPart

    if Anchor then
        p38.Modules.Sound.Play({
            Name = PE06.Knock,
            Parent = Anchor,
            Volume = PE06.KnockVolume
        })
    end
end

function t1.Step(p40) -- line: 567
    -- upvalues: Exact (copy), v2 (copy), v3 (copy), v4 (copy)
    local v54 = Exact()
    local elapsed = os.clock()
    local GrowFrom = p40.Config.PetConfig.Hatchery.GrowFrom

    for v55, v56 in pairs(p40.Eggs) do
        local Model = v56.Model

        if v56.LeavingAt then
            if elapsed - v56.LeavingAt > 1.5 then
                p40:DropEgg(v55)
            end
        elseif Model.Parent then
            local v57 = v56.ReadyAt - v54
            local v58 = v57 <= 0
            local v59 = elapsed - v56.BornAt
            local v60 = if v56.GrowTime > 0 then math.clamp(1 - v57 / v56.GrowTime, 0, 1) else 1
            local v62 = GrowFrom + (1 - GrowFrom) * (1 - (1 - v60) ^ 2)
            local v63

            if v56.PopAt then
                local v64 = (elapsed - v56.PopAt) / 0.55

                if v64 < 1 then
                    v63 = math.sin(3.141592653589793 * v64) * 0.14
                else
                    v63 = 0
                    v56.PopAt = false
                end
            else
                v63 = 0
            end

            local v66 = v56.Full * v62 * (v63 + 1)

            if math.abs(v66 - v56.Scale) > 0.004 * v56.Full or v60 >= 1 and v66 ~= v56.Scale then
                Model:ScaleTo(v66)
                v56.Scale = v66
                Model:PivotTo(v56.Base)

                local BoundingBox, BoundingBox2 = Model:GetBoundingBox()

                v56.Lift = v56.Base.Position.Y - (BoundingBox.Position.Y - BoundingBox2.Y / 2)

                if v56.Label then
                    v56.Label.Size = v2
                    v56.Label.StudsOffsetWorldSpace = Vector3.new(0, v56.Anchor.Size.Y / 2 + BoundingBox2.Y + 1.8, 0)
                end

                p40:SeatPrompts(v55, BoundingBox2.Y)
            end

            if v56.Drop and not v56.Landed and v59 >= 0.2727272727272727 then
                v56.Landed = true
                p40:Landed(v56)
            end

            local v69, v70, v71

            if v56.Drop and v59 < 0.75 then
                local v72 = v59 / 0.75
                local v73

                if v72 < 0.36363636363636365 then
                    v73 = v72 * 7.5625 * v72
                elseif v72 < 0.7272727272727273 then
                    local v74 = v72 - 0.5454545454545454

                    v73 = v74 * 7.5625 * v74 + 0.75
                elseif v72 < 0.9090909090909091 then
                    local v75 = v72 - 0.8181818181818182

                    v73 = v75 * 7.5625 * v75 + 0.9375
                else
                    local v76 = v72 - 0.9545454545454546

                    v73 = v76 * 7.5625 * v76 + 0.984375
                end

                v69 = 0
                v70 = 0
                v71 = (1 - v73) * 3
            else
                local PE06 = p40.Config.PolishConfig.PE06
                local v77, v78

                if v58 then
                    local n1 = 1.8

                    v77 = math.rad(10)
                    v78 = (elapsed + v56.Phase) % n1
                elseif PE06.Enabled then
                    v56.NextJiggle = v56.NextJiggle or elapsed + v56.Phase

                    if v56.NextJiggle <= elapsed then
                        v56.JiggleAt = elapsed
                        v56.NextJiggle = elapsed + PE06.EveryFrom + (PE06.EveryTo - PE06.EveryFrom) * v60

                        if PE06.KnockFrom <= v60 then
                            p40:Knock(v56)
                        end
                    end

                    v78 = elapsed - (v56.JiggleAt or (-1e999))
                    v77 = math.rad(PE06.DegFrom + (PE06.DegTo - PE06.DegFrom) * v60)
                else
                    local n2 = 4

                    v77 = math.rad(6)
                    v78 = (elapsed + v56.Phase) % n2
                end

                if v78 < 0.7 then
                    v70 = v77 * math.sin(v78 / 0.7 * 3.141592653589793 * 3) * (1 - v78 / 0.7)
                    v69 = v70 * 0.4
                else
                    v69 = 0
                    v70 = 0
                end

                v71 = 0
            end

            Model:PivotTo(v56.Base * CFrame.Angles(v69, 0, v70) * CFrame.new(0, v56.Lift + v71, 0))

            if v58 and not v56.Ready then
                p40:MarkReady(v56, v59 > 1)
            end

            local v81

            if v58 then
                v81 = "Ready!"
            else
                local v83 = math.max(0, (math.ceil(v57)))
                local v84 = v83 // 3600
                local v85 = v83 % 3600 // 60
                local v86 = v83 % 60

                v81 = if v84 > 0 then string.format("%d:%02d:%02d", v84, v85, v86) else string.format("%d:%02d", v85, v86)
            end

            if v81 ~= v56.Shown then
                v56.Shown = v81
                v56.Timer.Text = v81

                local Timer = v56.Timer

                if v58 then
                    Timer.TextColor3 = v4
                else
                    Timer.TextColor3 = v3
                end
            end

            if v58 then
                v60 = 1
            end

            if math.abs(v60 - v56.FillK) >= 0.004 or v60 == 1 and v56.FillK ~= 1 then
                v56.FillK = v60
                v56.Fill.Size = UDim2.fromScale(v60, 1)
            end
        else
            p40.Eggs[v55] = nil
            p40:SeatPrompts(v55)

            if v56.PulseTween then
                v56.PulseTween:Cancel()
            end

            if v56.Glow then
                v56.Glow:Destroy()
                v56.Glow = nil
            end

            if v56.Label then
                v56.Label:Destroy()
                v56.Label = nil
            end
        end
    end
end

function t1.EnsurePrompts(p41, p42) -- line: 669
    local PromptDistance = p41.Config.PetConfig.Hatchery.PromptDistance

    for v88, v89 in pairs(p42) do
        local v90 = p41.Prompts[v88]

        if v90 then
            if v90.Anchor == v89 then
                if not v90.Place.Parent then
                    v90.Attachment:Destroy()

                    local Attachment = Instance.new("Attachment")

                    Attachment.Name = "HatcheryPrompts"
                    Attachment.Position = Vector3.new(0, v89.Size.Y / 2 + 1.2, 0)
                    Attachment.Parent = v89

                    local function make(p43) -- line: 683
                        -- upvalues: PromptDistance (copy), Attachment (copy)
                        local ProximityPrompt = Instance.new("ProximityPrompt")

                        ProximityPrompt.Name = p43:gsub(" ", "")
                        ProximityPrompt.Style = Enum.ProximityPromptStyle.Custom
                        ProximityPrompt.ActionText = p43
                        ProximityPrompt.HoldDuration = 0
                        ProximityPrompt.MaxActivationDistance = PromptDistance
                        ProximityPrompt.RequiresLineOfSight = false
                        ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.E
                        ProximityPrompt.Enabled = false
                        ProximityPrompt.Parent = Attachment

                        return ProximityPrompt
                    end

                    local ProximityPrompt = Instance.new("ProximityPrompt")

                    ProximityPrompt.Name = ("Place Egg"):gsub(" ", "")
                    ProximityPrompt.Style = Enum.ProximityPromptStyle.Custom
                    ProximityPrompt.ActionText = "Place Egg"
                    ProximityPrompt.HoldDuration = 0
                    ProximityPrompt.MaxActivationDistance = PromptDistance
                    ProximityPrompt.RequiresLineOfSight = false
                    ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.E
                    ProximityPrompt.Enabled = false
                    ProximityPrompt.Parent = Attachment

                    local ProximityPrompt2 = Instance.new("ProximityPrompt")

                    ProximityPrompt2.Name = ("Hatch"):gsub(" ", "")
                    ProximityPrompt2.Style = Enum.ProximityPromptStyle.Custom
                    ProximityPrompt2.ActionText = "Hatch"
                    ProximityPrompt2.HoldDuration = 0
                    ProximityPrompt2.MaxActivationDistance = PromptDistance
                    ProximityPrompt2.RequiresLineOfSight = false
                    ProximityPrompt2.KeyboardKeyCode = Enum.KeyCode.E
                    ProximityPrompt2.Enabled = false
                    ProximityPrompt2.Parent = Attachment

                    local SkipProduct = p41.Config.PetConfig.Hatchery.SkipProduct
                    local ProximityPrompt3 = Instance.new("ProximityPrompt")

                    ProximityPrompt3.Name = SkipProduct:gsub(" ", "")
                    ProximityPrompt3.Style = Enum.ProximityPromptStyle.Custom
                    ProximityPrompt3.ActionText = SkipProduct
                    ProximityPrompt3.HoldDuration = 0
                    ProximityPrompt3.MaxActivationDistance = PromptDistance
                    ProximityPrompt3.RequiresLineOfSight = false
                    ProximityPrompt3.KeyboardKeyCode = Enum.KeyCode.E
                    ProximityPrompt3.Enabled = false
                    ProximityPrompt3.Parent = Attachment

                    local ProximityPrompt4 = Instance.new("ProximityPrompt")

                    ProximityPrompt4.Name = ("Place Egg"):gsub(" ", "")
                    ProximityPrompt4.Style = Enum.ProximityPromptStyle.Custom
                    ProximityPrompt4.ActionText = "Place Egg"
                    ProximityPrompt4.HoldDuration = 0
                    ProximityPrompt4.MaxActivationDistance = PromptDistance
                    ProximityPrompt4.RequiresLineOfSight = false
                    ProximityPrompt4.KeyboardKeyCode = Enum.KeyCode.E
                    ProximityPrompt4.Enabled = false
                    ProximityPrompt4.Parent = Attachment
                    ProximityPrompt4.Name = "PickEgg"
                    ProximityPrompt4.ObjectText = "Pick an egg"
                    ProximityPrompt.Triggered:Connect(function() -- line: 701
                        -- upvalues: p41 (copy), v88 (copy)
                        p41:Request("Place", v88)
                    end)
                    ProximityPrompt4.Triggered:Connect(function() -- line: 704
                        -- upvalues: p41 (copy)
                        p41:OpenEggs()
                    end)
                    ProximityPrompt2.Triggered:Connect(function() -- line: 707
                        -- upvalues: p41 (copy), v88 (copy)
                        p41:Request("Hatch", v88)
                    end)
                    ProximityPrompt3.Triggered:Connect(function() -- line: 710
                        -- upvalues: p41 (copy), v88 (copy)
                        p41:OfferSkip(v88)
                    end)
                    p41.Prompts[v88] = {
                        Place = ProximityPrompt,
                        Hatch = ProximityPrompt2,
                        Skip = ProximityPrompt3,
                        Pick = ProximityPrompt4,
                        Anchor = v89,
                        Attachment = Attachment
                    }

                    local v92 = p41.Eggs[v88]

                    if v92 then
                        v92.Scale = -1
                    end
                end
            else
                v90.Attachment:Destroy()

                local Attachment = Instance.new("Attachment")

                Attachment.Name = "HatcheryPrompts"
                Attachment.Position = Vector3.new(0, v89.Size.Y / 2 + 1.2, 0)
                Attachment.Parent = v89

                local function make(p44) -- line: 683
                    -- upvalues: PromptDistance (copy), Attachment (copy)
                    local ProximityPrompt = Instance.new("ProximityPrompt")

                    ProximityPrompt.Name = p44:gsub(" ", "")
                    ProximityPrompt.Style = Enum.ProximityPromptStyle.Custom
                    ProximityPrompt.ActionText = p44
                    ProximityPrompt.HoldDuration = 0
                    ProximityPrompt.MaxActivationDistance = PromptDistance
                    ProximityPrompt.RequiresLineOfSight = false
                    ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.E
                    ProximityPrompt.Enabled = false
                    ProximityPrompt.Parent = Attachment

                    return ProximityPrompt
                end

                local ProximityPrompt = Instance.new("ProximityPrompt")

                ProximityPrompt.Name = ("Place Egg"):gsub(" ", "")
                ProximityPrompt.Style = Enum.ProximityPromptStyle.Custom
                ProximityPrompt.ActionText = "Place Egg"
                ProximityPrompt.HoldDuration = 0
                ProximityPrompt.MaxActivationDistance = PromptDistance
                ProximityPrompt.RequiresLineOfSight = false
                ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.E
                ProximityPrompt.Enabled = false
                ProximityPrompt.Parent = Attachment

                local ProximityPrompt2 = Instance.new("ProximityPrompt")

                ProximityPrompt2.Name = ("Hatch"):gsub(" ", "")
                ProximityPrompt2.Style = Enum.ProximityPromptStyle.Custom
                ProximityPrompt2.ActionText = "Hatch"
                ProximityPrompt2.HoldDuration = 0
                ProximityPrompt2.MaxActivationDistance = PromptDistance
                ProximityPrompt2.RequiresLineOfSight = false
                ProximityPrompt2.KeyboardKeyCode = Enum.KeyCode.E
                ProximityPrompt2.Enabled = false
                ProximityPrompt2.Parent = Attachment

                local SkipProduct = p41.Config.PetConfig.Hatchery.SkipProduct
                local ProximityPrompt3 = Instance.new("ProximityPrompt")

                ProximityPrompt3.Name = SkipProduct:gsub(" ", "")
                ProximityPrompt3.Style = Enum.ProximityPromptStyle.Custom
                ProximityPrompt3.ActionText = SkipProduct
                ProximityPrompt3.HoldDuration = 0
                ProximityPrompt3.MaxActivationDistance = PromptDistance
                ProximityPrompt3.RequiresLineOfSight = false
                ProximityPrompt3.KeyboardKeyCode = Enum.KeyCode.E
                ProximityPrompt3.Enabled = false
                ProximityPrompt3.Parent = Attachment

                local ProximityPrompt4 = Instance.new("ProximityPrompt")

                ProximityPrompt4.Name = ("Place Egg"):gsub(" ", "")
                ProximityPrompt4.Style = Enum.ProximityPromptStyle.Custom
                ProximityPrompt4.ActionText = "Place Egg"
                ProximityPrompt4.HoldDuration = 0
                ProximityPrompt4.MaxActivationDistance = PromptDistance
                ProximityPrompt4.RequiresLineOfSight = false
                ProximityPrompt4.KeyboardKeyCode = Enum.KeyCode.E
                ProximityPrompt4.Enabled = false
                ProximityPrompt4.Parent = Attachment
                ProximityPrompt4.Name = "PickEgg"
                ProximityPrompt4.ObjectText = "Pick an egg"
                ProximityPrompt.Triggered:Connect(function() -- line: 701
                    -- upvalues: p41 (copy), v88 (copy)
                    p41:Request("Place", v88)
                end)
                ProximityPrompt4.Triggered:Connect(function() -- line: 704
                    -- upvalues: p41 (copy)
                    p41:OpenEggs()
                end)
                ProximityPrompt2.Triggered:Connect(function() -- line: 707
                    -- upvalues: p41 (copy), v88 (copy)
                    p41:Request("Hatch", v88)
                end)
                ProximityPrompt3.Triggered:Connect(function() -- line: 710
                    -- upvalues: p41 (copy), v88 (copy)
                    p41:OfferSkip(v88)
                end)
                p41.Prompts[v88] = {
                    Place = ProximityPrompt,
                    Hatch = ProximityPrompt2,
                    Skip = ProximityPrompt3,
                    Pick = ProximityPrompt4,
                    Anchor = v89,
                    Attachment = Attachment
                }

                local v94 = p41.Eggs[v88]

                if v94 then
                    v94.Scale = -1
                end
            end
        else
            local Attachment = Instance.new("Attachment")

            Attachment.Name = "HatcheryPrompts"
            Attachment.Position = Vector3.new(0, v89.Size.Y / 2 + 1.2, 0)
            Attachment.Parent = v89

            local function make(p45) -- line: 683
                -- upvalues: PromptDistance (copy), Attachment (copy)
                local ProximityPrompt = Instance.new("ProximityPrompt")

                ProximityPrompt.Name = p45:gsub(" ", "")
                ProximityPrompt.Style = Enum.ProximityPromptStyle.Custom
                ProximityPrompt.ActionText = p45
                ProximityPrompt.HoldDuration = 0
                ProximityPrompt.MaxActivationDistance = PromptDistance
                ProximityPrompt.RequiresLineOfSight = false
                ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.E
                ProximityPrompt.Enabled = false
                ProximityPrompt.Parent = Attachment

                return ProximityPrompt
            end

            local ProximityPrompt = Instance.new("ProximityPrompt")

            ProximityPrompt.Name = ("Place Egg"):gsub(" ", "")
            ProximityPrompt.Style = Enum.ProximityPromptStyle.Custom
            ProximityPrompt.ActionText = "Place Egg"
            ProximityPrompt.HoldDuration = 0
            ProximityPrompt.MaxActivationDistance = PromptDistance
            ProximityPrompt.RequiresLineOfSight = false
            ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.E
            ProximityPrompt.Enabled = false
            ProximityPrompt.Parent = Attachment

            local ProximityPrompt2 = Instance.new("ProximityPrompt")

            ProximityPrompt2.Name = ("Hatch"):gsub(" ", "")
            ProximityPrompt2.Style = Enum.ProximityPromptStyle.Custom
            ProximityPrompt2.ActionText = "Hatch"
            ProximityPrompt2.HoldDuration = 0
            ProximityPrompt2.MaxActivationDistance = PromptDistance
            ProximityPrompt2.RequiresLineOfSight = false
            ProximityPrompt2.KeyboardKeyCode = Enum.KeyCode.E
            ProximityPrompt2.Enabled = false
            ProximityPrompt2.Parent = Attachment

            local SkipProduct = p41.Config.PetConfig.Hatchery.SkipProduct
            local ProximityPrompt3 = Instance.new("ProximityPrompt")

            ProximityPrompt3.Name = SkipProduct:gsub(" ", "")
            ProximityPrompt3.Style = Enum.ProximityPromptStyle.Custom
            ProximityPrompt3.ActionText = SkipProduct
            ProximityPrompt3.HoldDuration = 0
            ProximityPrompt3.MaxActivationDistance = PromptDistance
            ProximityPrompt3.RequiresLineOfSight = false
            ProximityPrompt3.KeyboardKeyCode = Enum.KeyCode.E
            ProximityPrompt3.Enabled = false
            ProximityPrompt3.Parent = Attachment

            local ProximityPrompt4 = Instance.new("ProximityPrompt")

            ProximityPrompt4.Name = ("Place Egg"):gsub(" ", "")
            ProximityPrompt4.Style = Enum.ProximityPromptStyle.Custom
            ProximityPrompt4.ActionText = "Place Egg"
            ProximityPrompt4.HoldDuration = 0
            ProximityPrompt4.MaxActivationDistance = PromptDistance
            ProximityPrompt4.RequiresLineOfSight = false
            ProximityPrompt4.KeyboardKeyCode = Enum.KeyCode.E
            ProximityPrompt4.Enabled = false
            ProximityPrompt4.Parent = Attachment
            ProximityPrompt4.Name = "PickEgg"
            ProximityPrompt4.ObjectText = "Pick an egg"
            ProximityPrompt.Triggered:Connect(function() -- line: 701
                -- upvalues: p41 (copy), v88 (copy)
                p41:Request("Place", v88)
            end)
            ProximityPrompt4.Triggered:Connect(function() -- line: 704
                -- upvalues: p41 (copy)
                p41:OpenEggs()
            end)
            ProximityPrompt2.Triggered:Connect(function() -- line: 707
                -- upvalues: p41 (copy), v88 (copy)
                p41:Request("Hatch", v88)
            end)
            ProximityPrompt3.Triggered:Connect(function() -- line: 710
                -- upvalues: p41 (copy), v88 (copy)
                p41:OfferSkip(v88)
            end)
            p41.Prompts[v88] = {
                Place = ProximityPrompt,
                Hatch = ProximityPrompt2,
                Skip = ProximityPrompt3,
                Pick = ProximityPrompt4,
                Anchor = v89,
                Attachment = Attachment
            }

            local v96 = p41.Eggs[v88]

            if v96 then
                v96.Scale = -1
            end
        end
    end
end

function t1.Request(p46, p47, p48) -- line: 721
    p46.Busy[p48] = os.clock() + 2
    p46:UpdatePrompts()
    p46.Events.Client("HatchEgg"):Fire(true, p47, p48)
end

function t1.OfferSkip(p49, p50) -- line: 729
    p49.Busy[p50] = os.clock() + 2
    p49:UpdatePrompts()
    p49.Services.Monetization:Prompt({
        Name = p49.Config.PetConfig.Hatchery.SkipProduct,
        Slot = p50
    })
end

function t1.SkipPrice(p51) -- line: 736
    local Get = p51.Services.Monetization.Get
    local Monetization = p51.Services.Monetization
    local SkipProduct = p51.Config.PetConfig.Hatchery.SkipProduct
    local ok, result = pcall(Get, Monetization, SkipProduct)

    return if ok and type(result) == "table" and result.Id ~= 0 and not p51.Services.Policy:Blocked(result.Name) then "" .. tostring(result.Price or "") else nil
end

function t1.HeldEgg(p52) -- line: 746
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character
    local Tool = Character and Character:FindFirstChildOfClass("Tool")

    if not Tool then
        return nil
    end

    local v98 = p52.PlayerData:Get()

    v98 = v98 and v98.Inventory and v98.Inventory[Tool.Name]

    return if type(v98) == "table" and v98.Type == "Egg" then v98.Name else nil
end

function t1.OwnsEgg(_, p54) -- line: 760
    for _, v99 in pairs(p54 and p54.Inventory or {}) do
        if type(v99) == "table" and v99.Type == "Egg" then
            return true
        end
    end

    return false
end

function t1.OpenEggs(p55) -- line: 770
    local Inventory = p55.UI:Get("Inventory")

    if not Inventory or not Inventory.Shown or Inventory.Tab ~= "Items" then
        p55.Controllers.Backpack:OpenInventory("Items")
    end

    Inventory = Inventory and Inventory.Tabs and Inventory.Tabs.Items

    if Inventory and Inventory.ScrollTo then
        Inventory:ScrollTo("Egg")
    end
end

function t1.UpdatePrompts(p56) -- line: 781
    -- upvalues: Exact (copy), LocalPlayer (copy)
    if not next(p56.Prompts) then
        return
    end

    local v100 = p56.Controllers.Islands:CurrentPond() == LocalPlayer.UserId
    local v101 = p56.PlayerData:Get()
    local PlacedEggs = v101 and v101.PlacedEggs or {}
    local v102 = if v100 then p56:HeldEgg() else nil
    local v103 = v102 and p56.Content.Item.Egg.Items[v102]
    local v104 = Exact()
    local elapsed = os.clock()
    local PetConfig = p56.Config.PetConfig
    local v105, v106

    if v100 then
        v105 = p56:SkipPrice()
        v106 = v102 == nil and p56:OwnsEgg(v101)
    else
        v106 = v100
    end

    for v107, v108 in pairs(p56.Prompts) do
        local v109 = PlacedEggs[v107]
        local v110 = elapsed < (p56.Busy[v107] or 0)
        local v111 = v100

        if v100 then
            v111 = not v110

            if v111 then
                v111 = v109 == nil and v102 ~= nil
            end
        end

        local v112 = v100

        if v100 then
            v112 = not v110

            if v112 then
                v112 = type(v109) == "table" and (tonumber(v109.ReadyAt) or 1e999) <= v104
            end
        end

        local v113

        if v105 ~= nil then
            v113 = not v110

            if v113 then
                v113 = type(v109) == "table" and (tonumber(v109.ReadyAt) or 0) - v104 > PetConfig.Hatchery.SkipMinLeft
            end
        else
            v113 = false
        end

        if v113 and v108.Skip.ObjectText ~= v105 then
            v108.Skip.ObjectText = v105
        end

        if v108.Skip.Enabled ~= v113 then
            v108.Skip.Enabled = v113
        end

        if v111 then
            v108.Place.ObjectText = v103 and v103.UIName or v102
        end

        if v112 then
            local v114 = PetConfig.GetEgg(v109.Egg)

            v108.Hatch.ObjectText = v114 and v114.DisplayName or ""
        end

        if v108.Place.Enabled ~= v111 then
            v108.Place.Enabled = v111
        end

        if v108.Hatch.Enabled ~= v112 then
            v108.Hatch.Enabled = v112
        end

        local v115 = v106 and not v110 and v109 == nil

        if v108.Pick and v108.Pick.Enabled ~= v115 then
            v108.Pick.Enabled = v115
        end
    end

    p56:UpdateGuides(v102 ~= nil, PlacedEggs)
end

function t1.BuildGuide(p57, p58) -- line: 830
    -- upvalues: TweenService (copy), v1 (copy)
    local Part = Instance.new("Part")

    Part.Name = "SlotGlow"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.Neon
    Part.Color = v1
    Part.Transparency = 0.8
    Part.Size = Vector3.new(p58.Size.X * 0.82, 0.05, p58.Size.Z * 0.82)
    Part.CFrame = p58.CFrame * CFrame.new(0, p58.Size.Y / 2 + 0.03, 0)
    Part.Parent = p57.Folder

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "SlotArrow"
    BillboardGui.Adornee = Part
    BillboardGui.Size = UDim2.fromScale(2.4, 2.4)
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 5.2, 0)
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = 90
    BillboardGui.Parent = Part

    local TextLabel = Instance.new("TextLabel")

    TextLabel.BackgroundTransparency = 1
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.fromScale(0.5, 0.5)
    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.Font = Enum.Font.FredokaOne
    TextLabel.TextScaled = true
    TextLabel.Text = "V"
    TextLabel.TextColor3 = v1
    TextLabel.Parent = BillboardGui

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = Color3.new(0, 0, 0)
    UIStroke.Thickness = 3
    UIStroke.Parent = TextLabel

    local tween = TweenService:Create(Part, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Transparency = 0.35
    })
    local tween2 = TweenService:Create(BillboardGui, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        StudsOffsetWorldSpace = Vector3.new(0, 4.2, 0)
    })

    tween:Play()
    tween2:Play()

    return {
        Pad = Part,
        Anchor = p58,
        Tweens = { tween, tween2 }
    }
end

function t1.ClearGuide(p59, p60) -- line: 877
    local v118 = p59.Guides[p60]

    p59.Guides[p60] = nil

    if not v118 then
        return
    end

    if p59.Beam and p59.Beam.Pad == v118.Pad then
        p59:ClearBeam()
    end

    for _, v119 in ipairs(v118.Tweens) do
        v119:Cancel()
    end

    v118.Pad:Destroy()
end

function t1.UpdateGuides(p61, p62, p63) -- line: 893
    for v120, v121 in pairs(p61.Prompts) do
        local v122 = p61.Guides[v120]
        local v123 = p62 and p63[v120] == nil and v121.Anchor.Parent ~= nil

        if v122 and (not v123 or v122.Anchor ~= v121.Anchor) then
            v122 = nil
            p61:ClearGuide(v120)
        end

        if v123 and not v122 then
            p61.Guides[v120] = p61:BuildGuide(v121.Anchor)
        end
    end

    p61:UpdateBeam(p62)
end

function t1.BuildBeam(p64, p65, p66) -- line: 908
    p64.Controllers.UserGuide:PathTo("Hatchery", (p66.CFrame * CFrame.new(0, 1, 0)).Position, false)

    return {
        Pad = p66,
        Root = p65
    }
end

function t1.ClearBeam(p67) -- line: 913
    local Beam = p67.Beam

    p67.Beam = false

    if Beam then
        p67.Controllers.UserGuide:ClearPath("Hatchery")
    end
end

function t1.UpdateBeam(p68, p69) -- line: 923
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v124, v125

    if HumanoidRootPart then
        local Pad = nil

        v125 = 1e999

        for _, v126 in pairs(p68.Guides) do
            local Pad2 = v126.Pad
            local Position = HumanoidRootPart.Position
            local v127 = Pad2.CFrame:PointToObjectSpace(Position)
            local v128 = Pad2.Size / 2
            local v130 = math.max(math.abs(v127.X) - v128.X, 0)
            local v132 = math.max(math.abs(v127.Z) - v128.Z, 0)
            local v134 = math.sqrt(v130 * v130 + v132 * v132)

            if v134 < v125 then
                v125 = v134
                Pad = v126.Pad
            end
        end

        v124 = if Pad ~= nil or not p68.Guiding then nil else p68:Bed()

        if v124 then
            local Position = HumanoidRootPart.Position
            local v135 = v124.CFrame:PointToObjectSpace(Position)
            local v136 = v124.Size / 2
            local v138 = math.max(math.abs(v135.X) - v136.X, 0)
            local v140 = math.max(math.abs(v135.Z) - v136.Z, 0)

            v125 = math.sqrt(v138 * v138 + v140 * v140)
        else
            v124 = Pad
        end
    else
        v125 = 1e999
    end

    if p68.Guiding and (not p69 or v125 <= 6) then
        p68.Guiding = false
    end

    local Beam = p68.Beam
    local Guiding

    if v124 ~= nil then
        Guiding = p68.Guiding

        if not Guiding then
            Guiding = v125 > 26 or Beam ~= false and v125 > 16
        end
    else
        Guiding = false
    end

    local v142

    if not Beam or Guiding and Beam.Pad == v124 and Beam.Root == HumanoidRootPart then
        v142 = Beam
    else
        v142 = false
        p68:ClearBeam()
    end

    if Guiding and not v142 then
        p68.Beam = p68:BuildBeam(HumanoidRootPart, v124)
    end
end

function t1.PointTheWay(p70) -- line: 956
    p70.Guiding = true
    p70:UpdatePrompts()

    return p70.Beam ~= false
end

function t1.NearHatchery(p71) -- line: 963
    -- upvalues: LocalPlayer (copy)
    if p71.Controllers.Islands:CurrentPond() ~= LocalPlayer.UserId then
        return false
    end

    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart then
        for _, v143 in pairs(p71.Prompts) do
            if v143.Anchor.Parent and (v143.Anchor.Position - HumanoidRootPart.Position).Magnitude < 45 then
                return true
            end
        end
    end

    return false
end

function t1.NotifyReady(p72, p73) -- line: 980
    -- upvalues: v5 (copy)
    local v144 = #p73

    p72.Utils.Messaging.Notification({
        Style = "Success",
        Duration = 4,
        Text = string.format("<font color=\"%s\">%d %s</font> ready to hatch!", v5, v144, v144 == 1 and "egg" or "eggs")
    })
end

function t1.CheckReady(p74) -- line: 991
    -- upvalues: Exact (copy)
    local v145 = p74.PlayerData:Get()
    local v146 = v145 and v145.PlacedEggs

    if type(v146) ~= "table" then
        return
    end

    local v147 = Exact()
    local t5 = {}
    local t6 = {}

    for v148, v149 in pairs(v146) do
        if type(v149) == "table" then
            local v151 = tostring(v148) .. ":" .. tostring(v149.ReadyAt)

            t6[v151] = true

            if (tonumber(v149.ReadyAt) or 1e999) <= v147 and not p74.Announced[v151] then
                p74.Announced[v151] = true
                table.insert(t5, v149)
            end
        end
    end

    for v152 in pairs(p74.Announced) do
        if not t6[v152] then
            p74.Announced[v152] = nil
        end
    end

    local v153 = not p74.ReadyScanned

    p74.ReadyScanned = true

    if #t5 ~= 0 then
        if v153 then
            task.delay(6, function() -- line: 1020
                -- upvalues: p74 (copy), t5 (copy)
                p74:NotifyReady(t5)
            end)
        elseif not p74:NearHatchery() then
            p74:NotifyReady(t5)
        end
    end
end

function t1.AttachPond(p75, p76) -- line: 1028
    local v154 = tostring(p76.Data.Owner)

    p75.Ponds[v154] = p76
    p76:OnChange(function() -- line: 1031
        -- upvalues: p75 (copy)
        p75:Refresh()
    end)
    p76.Maid:Add(function() -- line: 1034
        -- upvalues: p75 (copy), p76 (copy), v154 (copy)
        if p75.Ponds[v154] == p76 then
            p75.Ponds[v154] = nil
        end

        p75:Refresh()
    end)
    p75:Refresh()
end

function t1.OnHatched(p77, p78) -- line: 1045
    -- upvalues: LocalPlayer (copy)
    if type(p78) == "table" and type(p78.Ticket) == "string" then
        local v155 = p78.Owner == LocalPlayer.UserId

        if p77.Controllers.Islands:CurrentPond() == p78.Owner then
            local v156 = tostring(p78.Slot)
            local v157, v158 = p77:Take(v156)
            local v159 = v158 or p77:SlotBase(v156)
            local spawn = task.spawn

            spawn(function() -- line: 1059
                -- upvalues: p77 (copy), p78 (copy), v157 (copy), v159 (copy), v155 (copy)
                local Folder = Instance.new("Folder")
                local Play = p77.Reveal.Play
                local Reveal = p77.Reveal
                local ok, result = pcall(Play, Reveal, p78, v157, v159, Folder)

                if ok then
                    return
                end

                warn(string.format("hatchery_reveal_failed: %s", (tostring(result))))
                Folder:Destroy()

                if v157 then
                    v157:Destroy()
                end

                if v155 then
                    p77.Events.Client("HatchEgg"):Fire(true, "Done", p78.Ticket)
                end
            end)
        elseif v155 then
            p77.Events.Client("HatchEgg"):Fire(true, "Done", p78.Ticket)
        end
    end
end

function t1.Init(p79) -- line: 1075
    -- upvalues: RunService (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = "HatcheryEggs"
    Folder.Parent = workspace
    p79.Folder = Folder
    p79:InitSubModules()
    p79.Events.Client("HatchEgg"):Connect(function(p80, p81) -- line: 1083
        -- upvalues: p79 (copy)
        if p80 == "Hatched" then
            p79:OnHatched(p81)
        end
    end)
    p79.Controllers.Replica.OnNew("PondPets", function(p82) -- line: 1088
        -- upvalues: p79 (copy)
        p79:AttachPond(p82)
    end)
    p79.Controllers.Islands:OnPondsChanged(function() -- line: 1091
        -- upvalues: p79 (copy)
        p79:Refresh()
    end)
    p79.Controllers.Islands:OnWorldReady(function() -- line: 1095
        -- upvalues: p79 (copy)
        p79:Refresh(true)
    end)
    RunService.Heartbeat:Connect(function() -- line: 1099
        -- upvalues: p79 (copy)
        if next(p79.Eggs) then
            p79:Step()
        end
    end)
    task.spawn(function() -- line: 1104
        -- upvalues: p79 (copy)
        while true do
            task.wait(0.2)

            local UpdatePrompts = p79.UpdatePrompts
            local ok, result = pcall(UpdatePrompts, p79)

            if not ok then
                warn(string.format("hatchery_prompts_failed: %s", (tostring(result))))
            end

            local CheckReady = p79.CheckReady
            local ok2, result2 = pcall(CheckReady, p79)

            if not ok2 then
                warn(string.format("hatchery_ready_check_failed: %s", (tostring(result2))))
            end
        end
    end)
end

return t1
