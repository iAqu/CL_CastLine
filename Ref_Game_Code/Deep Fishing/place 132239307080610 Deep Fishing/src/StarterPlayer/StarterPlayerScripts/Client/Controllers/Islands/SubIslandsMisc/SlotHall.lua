-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local v1 = Color3.fromRGB(255, 200, 70)
local v2 = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v3 = Color3.fromRGB(100, 210, 255)
local v4 = Color3.new(1, 1, 1)
local t1 = {}

t1.__index = function(p1, p2) -- line: 69
    -- upvalues: t1 (copy)
    local v5 = rawget(t1, p2)

    if v5 ~= nil then
        return v5
    end

    local HallOwner = rawget(p1, "HallOwner")

    return HallOwner and HallOwner[p2]
end

function t1.new(p3) -- line: 81
    -- upvalues: t1 (copy)
    return (setmetatable({
        HallOwner = p3.Owner,
        HallSpec = p3
    }, t1))
end

local function slotKey(p4) -- line: 85
    return "Slot" .. p4
end

local function easeInOut(p5) -- line: 89
    if p5 < 0.5 then
        return p5 ^ 5 * 16
    end

    return 1 - (p5 * -2 + 2) ^ 5 / 2
end

local function rampFor(p6) -- line: 95
    -- upvalues: v4 (copy)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, v4:Lerp(p6, 0.35)),
        ColorSequenceKeypoint.new(0.45, p6),
        ColorSequenceKeypoint.new(1, p6:Lerp(Color3.new(), 0.35))
    })
end

local function burstEmitter(p7, p8) -- line: 103
    -- upvalues: v4 (copy)
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Color = ColorSequence.new(v4)
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.05),
        NumberSequenceKeypoint.new(1, 1)
    })

    for v6, v7 in pairs(p8) do
        if v6 == "Color" and typeof(v7) == "Color3" then
            ParticleEmitter.Color = ColorSequence.new(v7)
        else
            ParticleEmitter[v6] = v7
        end
    end

    if p8.Rotation and not p8.RotSpeed then
        ParticleEmitter.RotSpeed = NumberRange.new(0)
    end

    ParticleEmitter.Parent = p7

    return ParticleEmitter
end

function t1.Anchor(p9, p10, p11) -- line: 132
    -- upvalues: Debris (copy)
    local Part = Instance.new("Part")

    Part.Name = "FXAnchor"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Position = p10
    Part.Parent = p9.HallFX
    Debris:AddItem(Part, p11)

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    return Attachment
end

function t1.Burst(p12, p13, p14, p15, p16, p17) -- line: 152
    -- upvalues: v4 (copy), rampFor (copy), burstEmitter (copy)
    local v8 = p12:Anchor(p13, 3)
    local v9 = p14 * (p15 * 0.21 + 0.13)
    local v10 = rampFor(p16)
    local v11 = burstEmitter(v8, {
        Texture = "rbxassetid://6967022163",
        ZOffset = 0.5,
        Color = v10,
        Lifetime = NumberRange.new(0.34, 0.46),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.25, v9 * 5),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.6, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Rotation = NumberRange.new(0, 360)
    })
    local v12 = burstEmitter(v8, {
        Texture = "rbxassetid://10176632695",
        ZOffset = -1,
        Color = v10,
        Lifetime = NumberRange.new(0.5, 0.62),
        Size = NumberSequence.new(v9 * 0.6, v9 * (p15 * 3 + 3)),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.5, 0.45),
            NumberSequenceKeypoint.new(1, 1)
        })
    })
    local v14 = math.min(1, p15 * 0.275 + 0.45)
    local v16 = burstEmitter(v8, {
        Texture = "rbxassetid://8068783649",
        Drag = 2.2,
        Color = ColorSequence.new(p16, v4),
        Lifetime = NumberRange.new(0.6, 1.15),
        Speed = NumberRange.new(p14 * 2.2 * v14, p14 * 5 * v14),
        Size = NumberSequence.new(v9 * 0.5, 0),
        Acceleration = Vector3.new(0, -p14 * 3, 0),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-320, 320)
    })
    local v17 = burstEmitter(v8, {
        Texture = "rbxassetid://10439119562",
        Drag = 3,
        Color = v10,
        Lifetime = NumberRange.new(0.4, 0.7),
        Speed = NumberRange.new(p14 * 4 * v14, p14 * 8 * v14),
        Size = NumberSequence.new(v9 * 0.9, 0),
        Orientation = Enum.ParticleOrientation.VelocityParallel
    })

    v11:Emit(p15 >= 2 and 3 or 2)
    v12:Emit(1)
    v16:Emit((math.max(10, (math.round((p15 - 1) * 56 + 34)))))
    v17:Emit((math.max(4, (math.round((p15 - 1) * 16 + 10)))))
    task.delay(0.09, function() -- line: 198
        -- upvalues: v11 (copy), v12 (copy)
        if v11.Parent then
            v11:Emit(2)
            v12:Emit(1)
        end
    end)

    if not p17 then
        return
    end

    burstEmitter(v8, {
        Texture = "rbxassetid://10439119562",
        Drag = 2,
        Acceleration = Vector3.new(0, 8, 0),
        Color = v10,
        Lifetime = NumberRange.new(0.4, 0.65),
        Speed = NumberRange.new(p14 * 3 * v14, p14 * 5 * v14),
        SpreadAngle = Vector2.new(14, 14),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Size = NumberSequence.new(v9 * 1.1, 0)
    }):Emit((math.round(p15 * 4 + 8)))
end

function t1.FloorRing(p18, p19, p20, p21, p22) -- line: 220
    -- upvalues: burstEmitter (copy)
    burstEmitter(p18:Anchor(p19, 2), {
        Texture = "rbxassetid://10176632695",
        Color = p22,
        Lifetime = NumberRange.new(0.7),
        Speed = NumberRange.new(0.25),
        SpreadAngle = Vector2.new(0, 0),
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Size = NumberSequence.new(p20, p21),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.25),
            NumberSequenceKeypoint.new(0.6, 0.55),
            NumberSequenceKeypoint.new(1, 1)
        })
    }):Emit(1)
end

function t1.Column(p23, p24, p25, p26) -- line: 235
    -- upvalues: rampFor (copy), burstEmitter (copy)
    burstEmitter(p23:Anchor(p24, 2), {
        Texture = "rbxassetid://10439119562",
        Drag = 1.5,
        Color = rampFor(p25),
        Lifetime = NumberRange.new(0.5, 0.8),
        Speed = NumberRange.new(p26, p26 * 1.6),
        SpreadAngle = Vector2.new(6, 6),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Size = NumberSequence.new(1.2, 0),
        EmissionDirection = Enum.NormalId.Top
    }):Emit(10)
end

local function flashHighlight(p27, p28, p29) -- line: 250
    -- upvalues: Debris (copy), TweenService (copy)
    local Highlight = Instance.new("Highlight")

    Highlight.Name = "FlashHighlight"
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.Adornee = p27
    Highlight.FillColor = p28
    Highlight.OutlineColor = p28
    Highlight.FillTransparency = 0.3
    Highlight.OutlineTransparency = 0
    Highlight.Parent = p27
    TweenService:Create(Highlight, TweenInfo.new(p29, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FillTransparency = 1,
        OutlineTransparency = 1
    }):Play()
    Debris:AddItem(Highlight, p29 + 0.1)
end

local function beamPair(p30, p31, p32, p33) -- line: 264
    local function make(p34, p35, p36, p37, p38) -- line: 265
        -- upvalues: p30 (copy), p31 (copy), p32 (copy), p33 (copy)
        local Beam = Instance.new("Beam")

        Beam.Attachment0 = p30
        Beam.Attachment1 = p31
        Beam.Texture = p34
        Beam.TextureMode = Enum.TextureMode.Wrap
        Beam.TextureLength = p35
        Beam.TextureSpeed = p36
        Beam.FaceCamera = true
        Beam.LightEmission = 1
        Beam.LightInfluence = 0
        Beam.Brightness = p37
        Beam.Color = ColorSequence.new(p32)
        Beam.Transparency = p38
        Beam.Width0 = 0
        Beam.Width1 = 0
        Beam.Parent = p33

        return Beam
    end

    return {
        make("rbxassetid://5310883966", 5, 2.2, 1.4, NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.6, 0.45),
            NumberSequenceKeypoint.new(1, 1)
        })),
        (make("rbxassetid://10171855090", 7, 1.32, 1, NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.55),
            NumberSequenceKeypoint.new(0.7, 0.75),
            NumberSequenceKeypoint.new(1, 1)
        })))
    }
end

function t1.HallConfig(p39) -- line: 292
    return p39.Config[p39.HallSpec.Config]
end

function t1.SlotLabel(p40, p41) -- line: 296
    local v26 = p40.Content.Item.Fish:Get(p41, true)
    local v27 = v26 and v26.Rarity

    if v27 then
        return string.format("<font color=\"%s\">%s</font>", p40.Content.Colors:RarityToHTML(v27), v27)
    end

    return ""
end

function t1.Notify(p42, p43, p44, p45, p46) -- line: 305
    p42.Utils.Messaging.Notification({
        Duration = 3,
        Text = p43,
        Style = p44,
        TextColor3 = p46,
        Sound = p45
    })
end

function t1.Sound(p47, p48) -- line: 309
    local function v28() -- line: 310
        -- upvalues: p47 (copy), p48 (copy)
        p47.Modules.Sound.Play(p48)
    end

    pcall(v28)
end

function t1.AllPlaced(p49, p50) -- line: 315
    return p49:PlacedCount(p50) >= #p49:HallConfig().Slots
end

function t1.RodGate(p51, p52) -- line: 319
    local Gate = p51.HallSpec.Gate

    if Gate == nil then
        return true
    end

    return (Gate(p52))
end

function t1.PlacedCount(p53, p54) -- line: 324
    local v29 = p53:HallConfig()
    local n1 = 0

    for v30 in ipairs(v29.Slots) do
        if v29.Filled(p54.Slots, v30) then
            n1 += 1
        end
    end

    return n1
end

local function inert(p55) -- line: 335
    for _, descendant in ipairs(p55:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanTouch = false
            descendant.CanQuery = false
        end
    end
end

local function alignment(p56, p57) -- line: 348
    local BoundingBox, BoundingBox2 = p56:GetBoundingBox()
    local v31 = BoundingBox:ToObjectSpace(p56:GetPivot())
    local v32 = if BoundingBox2.X >= BoundingBox2.Y and BoundingBox2.X >= BoundingBox2.Z then "X" elseif BoundingBox2.Y >= BoundingBox2.Z then "Y" else "Z"
    local _ = CFrame.identity

    if p57 == "X" then
        if v32 == "Y" then
            return CFrame.Angles(0, 0, 1.5707963267948966), v31
        end

        if v32 == "Z" then
            return CFrame.Angles(0, 1.5707963267948966, 0), v31
        end
    else
        if v32 == "X" then
            return CFrame.Angles(0, 0, 1.5707963267948966), v31
        end

        if v32 == "Z" then
            return CFrame.Angles(1.5707963267948966, 0, 0), v31
        end
    end

    return CFrame.identity, v31
end

local function beamSource(p58, p59) -- line: 362
    local v33 = p58:FindFirstChild("Beacon") or p58:FindFirstChild("CrownTop")

    if v33 and v33:IsA("BasePart") then
        return (v33.CFrame * CFrame.new(0, v33.Size.Y / 2, 0)).Position
    end

    return p59.Position + Vector3.new(0, 8, 0)
end

function t1.ShowFish(p60, p61, p62, p63, p64, p65) -- line: 373
    -- upvalues: inert (copy), alignment (copy)
    if p60.HallPlaced[p61] then
        return
    end

    local function v34() -- line: 377
        -- upvalues: p60 (copy), p64 (copy)
        return p60.Content.Item.Fish:GetInstance({
            Name = p64
        })
    end

    local ok, result = pcall(v34)

    if ok and result and result:IsA("Model") then
        inert(result)

        local _, BoundingBox = result:GetBoundingBox()

        local function v35() -- line: 388
            -- upvalues: result (copy), BoundingBox (copy)
            result:ScaleTo(3.6 / math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z, 0.1))
        end

        pcall(v35)

        local X, X2 = alignment(result, "X")
        local _, BoundingBox2 = result:GetBoundingBox()
        local v36 = math.min(BoundingBox2.X, BoundingBox2.Y, BoundingBox2.Z)
        local v37 = p63.CFrame * CFrame.new(0, p63.Size.Y / 2 + v36 / 2 + 0.05, 0) * X * X2

        result.Name = "PlacedFish"
        p60.HallPlaced[p61] = result

        if p65 then
            p60:FlyFish(result, v37, p62, p63)
        else
            result:PivotTo(v37)
        end

        result.Parent = p63.Parent
    elseif p65 then
        p60:LandFish(p62, p63)
    end
end

function t1.FlyFish(p66, p67, p68, p69, p70) -- line: 405
    -- upvalues: Players (copy), RunService (copy)
    local Character = Players.LocalPlayer.Character

    Character = Character and (Character:FindFirstChild("RightHand") or Character:FindFirstChild("HumanoidRootPart"))

    local v38 = if not (Character and Character:IsA("BasePart")) then p68.Position + Vector3.new(0, 6, 0) else Character.Position
    local Rotation = p68.Rotation
    local elapsed = os.clock()

    p67:PivotTo(CFrame.new(v38) * Rotation)
    p66:Sound("Swoosh")

    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 414
        -- upvalues: p66 (copy), p67 (copy), p68 (copy), p69 (copy), p70 (copy), Rotation (copy), elapsed (copy), v38 (copy), connection (ref)
        local v40 = math.min((os.clock() - elapsed) / 0.75, 1)
        local v41 = 1 - (1 - v40) ^ 2
        local v45 = v38:Lerp(p68.Position, v41) + Vector3.new(0, math.sin(v40 * 3.141592653589793) * 4, 0)

        p67:PivotTo(CFrame.new(v45) * CFrame.Angles(0, (1 - v41) * 3.141592653589793 * 3, 0) * Rotation)

        if not (v40 >= 1) then
            return
        end

        connection:Disconnect()
        p67:PivotTo(p68)
        p66:LandFish(p69, p70)
    end)
    table.insert(p66.HallConnections, connection)
end

function t1.LandFish(p71, p72, p73) -- line: 429
    -- upvalues: flashHighlight (copy)
    local Colour = p71.HallSpec.Colour
    local v47 = p73.Position + Vector3.new(0, p73.Size.Y / 2 + 0.4, 0)

    p71:Burst(v47, 3.2, 1.5, Colour)
    p71:FloorRing(v47 - Vector3.new(0, 0.3, 0), 2, 16, Colour)

    local v48 = if p71.HallSpec.Frame then p72:FindFirstChild(p71.HallSpec.Frame) else p72

    if v48 then
        flashHighlight(v48, Colour, 0.9)
    end

    if not p71:RaiseBeacon(p72) then
        p71:Column(v47, Colour, 18)
    end

    p71:Sound("Magical_Pop")

    local v49 = p71:Progress()
    local v50 = p71:PlacedCount(v49)
    local v51 = #p71:HallConfig().Slots

    if v51 <= v50 then
        p71:Notify(string.format("All %d fish placed!", v51), "Success")
    else
        p71:Notify(string.format("Fish placed %d/%d. %s", v50, v51, p71:StillNeeded(v49)), "Success", nil, Colour)
    end

    if p71.HallRevealQueued then
        p71.HallRevealQueued = false

        local HallRoom, HallConnections = p71.HallRoom, p71.HallConnections

        task.delay(0.6, function() -- line: 455
            -- upvalues: p71 (copy), HallRoom (copy), HallConnections (copy)
            if HallRoom and p71.HallRoom == HallRoom and p71.HallConnections == HallConnections then
                p71:PlayReveal()
            end
        end)
    end
end

function t1.LightBeacon(p74, p75, p76) -- line: 464
    local Beacon = p75:FindFirstChild("Beacon")

    if not (Beacon and Beacon:IsA("BasePart")) then
        return nil
    end

    local Light = Beacon:FindFirstChildWhichIsA("Light")
    local v52 = p74.BeaconDefaults[Beacon]

    if not v52 then
        v52 = {
            Transparency = Beacon.Transparency
        }
        v52.Brightness = Light and Light.Brightness
        v52.Size = Beacon.Size
        v52.CFrame = Beacon.CFrame
        p74.BeaconDefaults[Beacon] = v52
    end

    if p76 then
        Beacon.Transparency = 0
    else
        Beacon.Transparency = v52.Transparency
    end

    if Light and v52.Brightness then
        if p76 then
            Light.Brightness = v52.Brightness * 3
        else
            Light.Brightness = v52.Brightness
        end
    end

    return Beacon, v52
end

function t1.RaiseBeacon(p77, p78) -- line: 483
    -- upvalues: TweenService (copy), v2 (copy)
    local v53, v54 = p77:LightBeacon(p78, true)

    if not v53 then
        return false
    end

    local Size, _CFrame = v54.Size, v54.CFrame

    v53.Size = Vector3.new(Size.X, 0.05, Size.Z)
    v53.CFrame = _CFrame * CFrame.new(0, -Size.Y / 2 + 0.025, 0)
    TweenService:Create(v53, v2, {
        Size = Size,
        CFrame = _CFrame
    }):Play()
    p77:Column((_CFrame * CFrame.new(0, -Size.Y / 2, 0)).Position, p77.HallSpec.Colour, 14)

    return true
end

function t1.StillNeeded(p79, p80) -- line: 498
    local v55 = p79:HallConfig()
    local v56 = p80.Slots or {}
    local t4 = {}

    for v57, v58 in ipairs(v55.Slots) do
        if not v55.Filled(v56, v57) then
            table.insert(t4, v58)
        end
    end

    return "Need: " .. table.concat(t4, ", ")
end

function t1.PlaceFish(p81, p82) -- line: 510
    local v59 = p81:HallConfig().Slots[p82]
    local EquippedItemData = p81.Services.Backpack:GetEquippedItemData()

    if not EquippedItemData or EquippedItemData.Type ~= "Fish" then
        p81:Notify(string.format("Hold a <font color=\"#FFC800\">%s</font> to place it. %s", v59, p81:StillNeeded(p81:Progress())), "Error", "Error")
    elseif EquippedItemData.Name == v59 then
        if p81.Modules.Items.Lock.IsLocked(EquippedItemData) then
            p81:Notify("Unlock that fish first", "Error", "Error")
        else
            p81.Events.Client(p81.HallSpec.Event):Fire(true, "PlaceFish", p82)
        end
    else
        p81:Notify(string.format("This slot needs a <font color=\"#FFC800\">%s</font>. %s", v59, p81:StillNeeded(p81:Progress())), "Error", "Error")
    end
end

function t1.HologramSpot(p83, p84) -- line: 533
    local v60 = RaycastParams.new()

    v60.FilterType = Enum.RaycastFilterType.Include
    v60.FilterDescendantsInstances = { p83.HallWorld }

    local function nearest(p85) -- line: 537
        -- upvalues: v60 (copy)
        local n2 = 1e999
        local v61 = Vector3.new(0, 0, 0)

        for i = 0, 15 do
            local v66 = Vector3.new(math.cos(i * 3.141592653589793 / 8), 0, (math.sin(i * 3.141592653589793 / 8)))
            local v67 = workspace:Raycast(p85, v66 * 8, v60)

            if v67 and v67.Distance < n2 then
                n2 = v67.Distance
                v61 = -v66
            end
        end

        return n2, v61
    end

    local v68, v69 = nearest(p84)
    local v70 = p84

    if v68 < 2.5999999999999996 then
        v70 = p84 + v69 * (2.5999999999999996 - v68)
        v68 = nearest(v70)
    end

    return v70, (math.clamp((v68 - 0.3) * 2, 1.5, 4.6))
end

function t1.ShowHologram(p86, p87, p88, p89) -- line: 559
    -- upvalues: RunService (copy), v3 (copy), inert (copy), alignment (copy)
    if p86.HallHolograms[p87] then
        return
    end

    local function v72() -- line: 563
        -- upvalues: p86 (copy), p89 (copy)
        return p86.Content.Item.Fish:GetInstance({
            Name = p89
        })
    end

    local ok, result = pcall(v72)

    if not (ok and result and result:IsA("Model")) then
        return
    end

    inert(result)

    local v74 = p88.Position + Vector3.new(0, p88.Size.Y / 2, 0)
    local v75, v76 = p86:HologramSpot(v74 + Vector3.new(0, 3, 0))
    local _, BoundingBox = result:GetBoundingBox()

    local function v77() -- line: 573
        -- upvalues: result (copy), v76 (copy), BoundingBox (copy)
        result:ScaleTo(v76 / math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z, 0.1))
    end

    pcall(v77)

    local v78 = p86.HallSpec.HologramColour or v3
    local t5 = {}

    for _, descendant in ipairs(result:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CastShadow = false

            if descendant.Transparency < 0.95 then
                descendant.Material = Enum.Material.Neon
                descendant.Color = v78

                if descendant:IsA("UnionOperation") then
                    descendant.UsePartColor = true
                end

                descendant.Transparency = 0.4

                if descendant:IsA("MeshPart") then
                    local function v79() -- line: 589
                        -- upvalues: descendant (copy)
                        descendant.TextureID = ""
                    end

                    pcall(v79)
                end

                table.insert(t5, descendant)
            end
        elseif descendant:IsA("SurfaceAppearance")
            or descendant:IsA("Decal")
            or descendant:IsA("Texture")
            or descendant:IsA("ParticleEmitter")
            or descendant:IsA("Light")
            or descendant:IsA("Beam")
            or descendant:IsA("Trail") then
            descendant:Destroy()
        end
    end

    local X, X2 = alignment(result, "X")

    result.Name = "Hologram"
    result.Parent = p86.HallFX

    local Part = Instance.new("Part")

    Part.Name = "HologramBase"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Position = v74
    Part.Parent = p86.HallFX

    local Attachment = Instance.new("Attachment")
    local Attachment2 = Instance.new("Attachment")

    Attachment.Parent = Part
    Attachment2.Parent = Part
    Attachment.WorldPosition = v74 + Vector3.new(0, 0.1, 0)
    Attachment2.WorldPosition = v75

    local Beam = Instance.new("Beam")

    Beam.Attachment0 = Attachment
    Beam.Attachment1 = Attachment2
    Beam.FaceCamera = true
    Beam.LightEmission = 1
    Beam.LightInfluence = 0
    Beam.Color = ColorSequence.new(v78)
    Beam.Transparency = NumberSequence.new(0.7, 0.92)

    local v80 = v76 * 0.8

    Beam.Width0 = 0.8
    Beam.Width1 = v80
    Beam.Segments = 1
    Beam.Parent = Part
    p86.HallHolograms[p87] = {
        Model = result,
        Base = Part,
        Parts = t5,
        Centre = v75,
        Turn = X,
        Offset = X2,
        Phase = p87 * 1.7
    }

    if not p86.HallHoloStep then
        p86.HallHoloStep = RunService.Heartbeat:Connect(function() -- line: 628
            -- upvalues: p86 (copy)
            local elapsed = os.clock()

            for _, v81 in pairs(p86.HallHolograms) do
                local v82 = elapsed + v81.Phase

                v81.Model:PivotTo(CFrame.new(v81.Centre + Vector3.new(0, math.sin(v82 * 1.6) * 0.25, 0)) * CFrame.Angles(0, v82 * 0.6, 0) * v81.Turn * v81.Offset)

                local v88 = math.sin(v82 * 9) * math.sin(v82 * 2.3) * 0.06 + 0.4

                for _, v89 in ipairs(v81.Parts) do
                    v89.Transparency = v88
                end
            end
        end)
        table.insert(p86.HallConnections, p86.HallHoloStep)
    end
end

function t1.HideHologram(p90, p91) -- line: 644
    local v90 = p90.HallHolograms[p91]

    if not v90 then
        return
    end

    p90.HallHolograms[p91] = nil
    v90.Model:Destroy()
    v90.Base:Destroy()
end

function t1.RodPrompt(p92, p93) -- line: 656
    -- upvalues: v1 (copy)
    local Rod, v91, v92

    if p92.HallRodPrompt then
        v92 = true
    elseif p92.HallRod then
        Rod = p92:HallConfig().Rod

        local v93 = p92.Content.Item.Rod:Get(Rod, true)

        v91 = v93 and v93.Price or 0
        v92 = false
    else
        v92 = true
    end

    if v92 then
        return
    end

    p92.HallRodPrompt = p92.Modules.Interaction.Proximity.Create(function() -- line: 663
        -- upvalues: p92 (copy)
        p92:BuyRod()
    end, {
        Name = "BuyRodPrompt",
        HoldDuration = 0.6,
        MaxActivationDistance = 12,
        ActionText = string.format("Buy <font color=\"%s\">$%s</font>", p92.Content.Colors:Color3ToHTML(v1), p92.Vendors.MoneyLib.HandleMillion(v91)),
        ObjectText = Rod,
        Parent = p93
    })
end

function t1.ShowRod(p94, p95, p96) -- line: 677
    -- upvalues: RunService (copy), inert (copy), alignment (copy)
    if p94.HallRod then
        return
    end

    local Rod = p94:HallConfig().Rod

    local function v94() -- line: 682
        -- upvalues: p94 (copy), Rod (copy)
        return p94.Content.Item.Rod:GetInstance(Rod)
    end

    local ok, result = pcall(v94)

    if ok and result then
        local Model = Instance.new("Model")

        Model.Name = p94.HallSpec.RodModel

        for _, child in ipairs(result:GetChildren()) do
            child.Parent = Model
        end

        result:Destroy()

        if not Model:FindFirstChildWhichIsA("BasePart", true) then
            Model:Destroy()

            return
        end

        inert(Model)

        local Y, Y2 = alignment(Model, "Y")
        local _, BoundingBox = Model:GetBoundingBox()
        local v95 = math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z) / 2
        local v97 = p95.WorldPosition + Vector3.new(0, v95 + 1.2, 0)
        local elapsed = if p96 then os.clock() else nil

        local function place() -- line: 705
            -- upvalues: Model (copy), Y (copy), Y2 (copy), v95 (copy), v97 (copy), elapsed (copy)
            local elapsed2 = os.clock()
            local v98 = elapsed2 * 0.8
            local v99, v100

            if elapsed then
                v99 = 1 - (1 - math.min((elapsed2 - elapsed) / 1, 1)) ^ 3
                v100 = -(1 - v99) * (v95 * 2 + 1.5)
                v98 += v99 * 10
            else
                v100 = 0
                v99 = 1
            end

            Model:PivotTo(CFrame.new(v97 + Vector3.new(0, v100 + math.sin(elapsed2 * 2) * 0.3 * v99, 0)) * CFrame.Angles(0, v98, 0) * Y * Y2)
        end

        place()
        Model.Parent = p94.HallWorld
        p94.HallRod = Model

        if not p96 then
            p94:RodPrompt(p95)
        end

        table.insert(p94.HallConnections, RunService.Heartbeat:Connect(function() -- line: 723
            -- upvalues: Model (copy), place (copy)
            if Model.Parent then
                place()
            end
        end))
    end
end

function t1.HideRod(p97) -- line: 730
    if p97.HallRodPrompt then
        p97.HallRodPrompt.Clear()
        p97.HallRodPrompt = nil
    end

    if p97.HallRod then
        p97.HallRod:Destroy()
        p97.HallRod = nil
    end
end

function t1.BuyRod(p98) -- line: 741
    local Rod = p98:HallConfig().Rod
    local v105 = p98.Content.Item.Rod:Get(Rod, true)
    local v106 = p98.PlayerData:Get()
    local Price = v105 and v105.Price or 0

    if (v106 and v106.Cash or 0) < Price then
        p98:Notify(string.format("The %s costs <font color=\"#FFC800\">$%s</font>", Rod, p98.Vendors.MoneyLib.HandleMillion(Price)), "Error", "Error")
    else
        p98:ExpectRodHype(Rod)
        p98.Events.Client(p98.HallSpec.Event):Fire(true, "ClaimRod")
    end
end

function t1.ExpectRodHype(p99, p100) -- line: 756
    if p99.Config.PolishConfig.P07.Enabled then
        local v107 = p99.UI and p99.UI:Get("Rods")
        local v108 = v107 and rawget(v107, "Hype")

        if v108 then
            v108:Expect(p100)
        end
    end
end

function t1.Controls(_) -- line: 769
    -- upvalues: Players (copy)
    local function v109() -- line: 770
        -- upvalues: Players (copy)
        local PlayerModule = Players.LocalPlayer:WaitForChild("PlayerScripts"):FindFirstChild("PlayerModule")

        return PlayerModule and require(PlayerModule):GetControls()
    end

    local ok, result = pcall(v109)

    return if ok then result else nil
end

function t1.Display(p102) -- line: 777
    local HallRoom = p102.HallRoom
    local v110 = HallRoom and HallRoom:FindFirstChild("RodPedestal", true)
    local v111 = v110 and v110:FindFirstChild("RodDisplay", true)

    return if v111 and v111:IsA("Attachment") then v111 else nil
end

function t1.PlayReveal(p103, p104) -- line: 785
    -- upvalues: Players (copy), RunService (copy), TweenService (copy), beamPair (copy), beamSource (copy)
    local v112 = p103:Display()
    local CurrentCamera = workspace.CurrentCamera
    local RevealColour, t6, v113, v114

    if p103.HallReveal then
        v114 = true
    elseif v112 and CurrentCamera then
        RevealColour = p103.HallSpec.RevealColour
        t6 = {
            Token = {},
            Beams = {}
        }
        v113 = p104 or CurrentCamera.CFrame
        v114 = false
    else
        v114 = true
    end

    if v114 then
        p103:Render()

        return
    end

    t6.Saved = v113
    t6.SavedType = CurrentCamera.CameraType
    t6.Controls = p103:Controls()
    p103.HallReveal = t6

    if t6.Controls then
        t6.Controls:Disable()
    end

    local v115 = v112.WorldPosition + Vector3.new(0, 3.7, 0)
    local _CFrame = CurrentCamera.CFrame
    local CFramePosition = _CFrame.Position
    local v118 = math.atan2(CFramePosition.Z - v115.Z, CFramePosition.X - v115.X)

    local function orbit(p105) -- line: 802
        -- upvalues: v115 (copy), v118 (copy)
        local v119 = v118 + p105 * 0.22

        return CFrame.lookAt(v115 + Vector3.new(math.cos(v119) * 17, 6, math.sin(v119) * 17), v115)
    end

    local elapsed = os.clock()

    CurrentCamera.CameraType = Enum.CameraType.Scriptable

    local RenderStepped = RunService.RenderStepped
    local t7 = t6

    t6.Render = RenderStepped:Connect(function() -- line: 808
        -- upvalues: p103 (copy), CurrentCamera (copy), v115 (copy), _CFrame (copy), v118 (copy), elapsed (copy), t7 (copy)
        local v122 = os.clock() - elapsed

        if v122 < 1.2 then
            local v123 = v118 + v122 * 0.22
            local v126 = CFrame.lookAt(v115 + Vector3.new(math.cos(v123) * 17, 6, math.sin(v123) * 17), v115)
            local v127 = v122 / 1.2

            CurrentCamera.CFrame = _CFrame:Lerp(v126, if v127 < 0.5 then v127 ^ 5 * 16 else 1 - (v127 * -2 + 2) ^ 5 / 2)
        elseif v122 < 4.8 then
            local v129 = v118 + v122 * 0.22

            CurrentCamera.CFrame = CFrame.lookAt(v115 + Vector3.new(math.cos(v129) * 17, 6, math.sin(v129) * 17), v115)
        else
            local v133 = math.min((v122 - 4.8) / 1, 1)
            local v134 = v118 + v122 * 0.22

            CurrentCamera.CFrame = CFrame.lookAt(v115 + Vector3.new(math.cos(v134) * 17, 6, math.sin(v134) * 17), v115):Lerp(t7.Saved, if v133 < 0.5 then v133 ^ 5 * 16 else 1 - (v133 * -2 + 2) ^ 5 / 2)

            if v133 >= 1 then
                p103:EndReveal()
            end
        end
    end)

    local Character = Players.LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        t6.Died = Humanoid.Died:Connect(function() -- line: 825
            -- upvalues: p103 (copy)
            p103:EndReveal()
        end)
    end

    local function after(p106, p107) -- line: 830
        -- upvalues: p103 (copy), t7 (copy)
        local Token = t7.Token

        task.delay(p106, function() -- line: 832
            -- upvalues: p107 (copy), Token (copy), p103 (copy), t7 (copy)
            if p103.HallReveal == t7 and t7.Token == Token then
                p107()
            end
        end)
    end

    local v139 = p103:Anchor(v115, 6.8)

    for i = 1, #p103:HallConfig().Slots do
        local v140 = (i - 1) * 0.3 + 1.2
        local RevealColour2 = RevealColour
        local t8 = t6

        local function v141() -- line: 842
            -- upvalues: p103 (copy), v139 (copy), i (copy), RevealColour2 (copy), t8 (copy), TweenService (copy), beamPair (copy), beamSource (copy)
            local v142 = p103.HallRoom and p103.HallRoom:FindFirstChild("Slot" .. i)
            local Tray = v142 and v142:FindFirstChild("Tray")

            if Tray and Tray:IsA("BasePart") then
                local Attachment = Instance.new("Attachment")

                Attachment.Parent = v139.Parent
                Attachment.WorldPosition = beamSource(v142, Tray)

                for _, v143 in ipairs((beamPair(Attachment, v139, RevealColour2, v139.Parent))) do
                    table.insert(t8.Beams, v143)

                    local v144 = if v143.Texture == "rbxassetid://5310883966" then 0.8 else 1.8

                    TweenService:Create(v143, TweenInfo.new(0.12), {
                        Width0 = v144,
                        Width1 = v144 * 0.6
                    }):Play()
                end

                if i == 1 then
                    p103:Sound("Power_Upgrade")
                end
            end
        end

        local Token = t6.Token

        task.delay(v140, function() -- line: 832
            -- upvalues: p103 (copy), v141 (copy), t8 (copy), Token (copy)
            if p103.HallReveal == t8 and t8.Token == Token then
                v141()
            end
        end)
    end

    local RevealColour2 = RevealColour

    local function v145() -- line: 862
        -- upvalues: p103 (copy), v112 (copy), v115 (copy), t7 (copy), RevealColour2 (copy), TweenService (copy)
        p103:Burst(v115, 6, 2, RevealColour2, true)
        p103:FloorRing(v112.WorldPosition, 3, 30, RevealColour2)
        p103:Sound("Magic_Explosion")

        for _, v146 in ipairs(t7.Beams) do
            TweenService:Create(v146, TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Width0 = 0,
                Width1 = 0
            }):Play()
        end
    end

    local Token = t6.Token

    task.delay(2.9, function() -- line: 832
        -- upvalues: p103 (copy), t7 (copy), v145 (copy), Token (copy)
        if p103.HallReveal == t7 and t7.Token == Token then
            v145()
        end
    end)

    local function v147() -- line: 871
        -- upvalues: p103 (copy), v112 (copy)
        p103:ShowRod(v112, true)
        p103:Sound("Twinkle")
    end

    local Token2 = t6.Token

    task.delay(3, function() -- line: 832
        -- upvalues: p103 (copy), t7 (copy), v147 (copy), Token2 (copy)
        if p103.HallReveal == t7 and t7.Token == Token2 then
            v147()
        end
    end)
end

function t1.EndReveal(p108) -- line: 877
    local HallReveal = rawget(p108, "HallReveal")

    if not HallReveal then
        return
    end

    p108.HallReveal = nil
    HallReveal.Token = nil

    if HallReveal.Render then
        HallReveal.Render:Disconnect()
    end

    if HallReveal.Died then
        HallReveal.Died:Disconnect()
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        if HallReveal.SavedType == Enum.CameraType.Scriptable then
            CurrentCamera.CameraType = Enum.CameraType.Custom
        else
            CurrentCamera.CameraType = HallReveal.SavedType
        end
    end

    if HallReveal.Controls then
        HallReveal.Controls:Enable()
    end

    for _, v148 in ipairs(HallReveal.Beams) do
        v148:Destroy()
    end

    if p108.HallRoom then
        p108:Render()

        local v149 = p108:Display()

        if v149 and p108.HallRod then
            p108:RodPrompt(v149)
        end
    end
end

function t1.Render(p109) -- line: 914
    local HallRoom = p109.HallRoom

    if not HallRoom then
        return
    end

    local v150 = p109:Progress()
    local v151 = v150.Slots or {}
    local v152 = not p109.HallRendered

    p109.HallRendered = true

    local v153 = p109:HallConfig()
    local v154 = false

    for v155, v156 in ipairs(v153.Slots) do
        local v157 = HallRoom:FindFirstChild("Slot" .. v155)
        local Tray = v157 and v157:FindFirstChild("Tray")

        if Tray and Tray:IsA("BasePart") then
            local v158 = v153.Filled(v151, v155)
            local v159 = v158 and not v152 and not p109.HallFilled[v155]

            p109.HallFilled[v155] = v158
            v154 = v154 or v159

            local v160 = p109.HallPrompts[v155]

            if v158 then
                if v160 then
                    v160.Clear()
                    p109.HallPrompts[v155] = nil
                end

                p109:HideHologram(v155)

                if not v159 and not p109.HallPlaced[v155] then
                    p109:LightBeacon(v157, true)
                end

                p109:ShowFish(v155, v157, Tray, v151["Slot" .. v155], v159)
            else
                p109:LightBeacon(v157, false)
                p109:ShowHologram(v155, Tray, v156)

                if not v160 then
                    p109.HallPrompts[v155] = p109.Modules.Interaction.Proximity.Create(function() -- line: 948
                        -- upvalues: p109 (copy), v155 (copy)
                        p109:PlaceFish(v155)
                    end, {
                        Name = "PlaceFishPrompt",
                        HoldDuration = 0.4,
                        MaxActivationDistance = 10,
                        ActionText = "Place " .. v156,
                        ObjectText = p109:SlotLabel(v156),
                        Parent = Tray
                    })
                end
            end
        end
    end

    local v161 = p109:AllPlaced(v150) and p109:RodGate(v150) and not v150.RodUnlocked

    if v154 and v161 then
        p109.HallRevealQueued = true
    end

    local v162 = p109:Display()

    if not v162 or not v161 then
        p109:HideRod()
    elseif not p109.HallRevealQueued and not p109.HallReveal then
        p109:ShowRod(v162)
    end
end

function t1.OnReply(p110, p111, p112) -- line: 978
    if p110.HallRoom then
        local Rod = p110:HallConfig().Rod

        if p111 == "Placed" then
            p110:Sound("Sell")
            p110:Render()
        elseif p111 == "Refused" and type(p112) == "string" then
            p110:Notify(p112, "Error", "Error")
        elseif p111 == "NoCash" then
            p110:Notify(string.format("The %s costs <font color=\"#FFC800\">$%s</font>", Rod, p110.Vendors.MoneyLib.HandleMillion(tonumber(p112) or 0)), "Error", "Error")
        elseif p111 == "RodClaimed" then
            p110:HideRod()
            p110:Notify(string.format("You got the <font color=\"#FFC800\">%s</font>!", Rod), "Success", "Buy")

            local HallOwner = p110.HallOwner
            local P07 = p110.Config.PolishConfig.P07

            task.delay(if P07.Enabled then P07.LeaveDelay else 1.5, function() -- line: 996
                -- upvalues: HallOwner (copy)
                HallOwner:Leave()
            end)
        end
    end
end

function t1.HookOnce(p113) -- line: 1004
    if p113.HallHooked then
        return
    end

    p113.HallHooked = true
    p113.Events.Client(p113.HallSpec.Event):Connect(function(p114, p115) -- line: 1009
        -- upvalues: p113 (copy)
        p113:OnReply(p114, p115)
    end)
    p113.PlayerData:OnUpdate(p113.HallSpec.Event, function() -- line: 1012
        -- upvalues: p113 (copy)
        p113:Render()
    end)
end

function t1.Bind(p116, p117) -- line: 1018
    p116:Unbind()
    p116.HallWorld = p117
    p116.HallRoom = p117:FindFirstChild(p116.HallSpec.Room, true)
    p116.HallConnections = {}
    p116.HallPrompts = {}
    p116.HallPlaced = {}
    p116.HallFilled = {}
    p116.HallRendered = false
    p116.HallRevealQueued = false
    p116.BeaconDefaults = {}
    p116.HallHolograms = {}
    p116.HallHoloStep = nil

    local Folder = Instance.new("Folder")

    Folder.Name = p116.HallSpec.Room .. "FX"
    Folder.Parent = workspace
    p116.HallFX = Folder
    p116:HookOnce()
    p116:Render()
end

function t1.Unbind(p118) -- line: 1039
    p118.HallRoom = nil
    p118:EndReveal()

    for _, v163 in ipairs(rawget(p118, "HallConnections") or {}) do
        v163:Disconnect()
    end

    p118.HallConnections = {}

    for _, v164 in pairs(rawget(p118, "HallPrompts") or {}) do
        v164.Clear()
    end

    p118.HallPrompts = {}
    p118:HideRod()

    for _, v165 in pairs(rawget(p118, "HallPlaced") or {}) do
        v165:Destroy()
    end

    p118.HallPlaced = {}
    p118.HallHolograms = {}
    p118.HallHoloStep = nil

    for v166, v167 in pairs(rawget(p118, "BeaconDefaults") or {}) do
        v166.Transparency = v167.Transparency
        v166.Size = v167.Size
        v166.CFrame = v167.CFrame

        local Light = v166:FindFirstChildWhichIsA("Light")

        if Light and v167.Brightness then
            Light.Brightness = v167.Brightness
        end
    end

    p118.BeaconDefaults = {}

    local HallFX = rawget(p118, "HallFX")

    if HallFX then
        HallFX:Destroy()
        p118.HallFX = nil
    end

    p118.HallRevealQueued = false
    p118.HallWorld = nil
end

return t1
