-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ContentProvider = game:GetService("ContentProvider")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")

game:GetService("TweenService")

local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local Show = require(script:WaitForChild("Show"))
local Quick = require(script:WaitForChild("Quick"))
local LocalPlayer = Players.LocalPlayer
local v1 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy)
local t1 = {
    Yin = Color3.fromRGB(205, 200, 255),
    Yang = Color3.fromRGB(255, 220, 130)
}
local v2 = UDim2.fromScale(8, 1.05)
local v3 = Color3.fromRGB(255, 214, 120)
local t2 = {
    "Yin",
    "Yang"
}
local v4 = Color3.fromRGB(118, 104, 220)
local v5 = Color3.fromRGB(196, 132, 48)
local t3 = {
    Yin = "YinYangKoi",
    Yang = "YinYangChime"
}
local t4 = {
    Yin = 0.5,
    Yang = 0.35
}
local t5 = {
    Brightness = -0.05,
    Contrast = 0.1,
    Saturation = -0.24,
    Tint = Color3.fromRGB(216, 214, 240)
}
local t6 = {
    Brightness = 0.03,
    Contrast = 0.02,
    Saturation = 0.05,
    Tint = Color3.fromRGB(255, 250, 236)
}
local v6 = Color3.new(1, 1, 1)
local t7 = {
    TimeScale = 1,
    Active = false,
    Near = false,
    Running = false,
    Scene = false,
    Show = false,
    Merging = false,
    Loop = false,
    PoolPrompts = false,
    AltarFolder = false,
    Fusing = false,
    FuseAt = false,
    FusingUntil = 0,
    LastPlaced = false,
    HeldSeen = false,
    EventOn = false,
    TipDone = false,
    TipDirty = true,
    TipSeen = false,
    TipIn = 0,
    DiscBoost = 1,
    ValidateIn = 0,
    Grade = false,
    BedYin = false,
    BedYang = false,
    SeamBeams = false,
    CollectedFor = false,
    Connected = false,
    Unlocked = false,
    LockedWorld = false,
    Stashed = false,
    Preloaded = false,
    DiscAngle = 0,
    RimAngle = 0,
    Placed = {},
    Entries = {},
    Hints = {},
    Returning = {},
    Charge = {
        Yin = 0,
        Yang = 0
    },
    ChargeApplied = {
        Yin = 0,
        Yang = 0
    },
    Flows = {},
    PoolRise = {},
    TuskInlays = {},
    PoolBeams = {},
    BeamShare = {
        Yin = 0,
        Yang = 0
    },
    Labels = {},
    Splashes = {}
}

local function distanceToSeam(p1, p2) -- line: 173
    local v7 = if p2 >= 0 then math.min(1e999, (math.abs(math.sqrt((p1 - 20) ^ 2 + p2 * p2) - 20))) else 1e999

    if p2 <= 0 then
        v7 = math.min(v7, (math.abs(math.sqrt((p1 + 20) ^ 2 + p2 * p2) - 20)))
    end

    return v7
end

local function sideOf(p3, p4) -- line: 184
    if not (math.sqrt((p3 - 20) ^ 2 + p4 * p4) <= 20) and (math.sqrt((p3 + 20) ^ 2 + p4 * p4) <= 20 or p4 > 0) then
        return -1
    end

    return 1
end

function t7.Remote(p5) -- line: 194
    return p5.Events.Client("YinYangFusion")
end

function t7.Fusion(p6) -- line: 198
    return p6.Config.FusionConfig
end

function t7.BuildFish(p7, p8, p9) -- line: 202
    local function v16() -- line: 203
        -- upvalues: p7 (copy), p8 (copy)
        return p7.Content.Item.Fish:GetInstance({
            Name = p8.Name,
            Data = {
                Mutation = p8.Data and p8.Data.Mutation
            }
        })
    end

    local ok, result = pcall(v16)

    if not ok or not result then
        warn(string.format("yinyang_fusion_no_fish: %s (%s)", tostring(p8.Name), (tostring(result))))

        return nil
    end

    for _, descendant in ipairs(result:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            descendant.CastShadow = false
        elseif descendant:IsA("LuaSourceContainer") then
            descendant:Destroy()
        elseif descendant:IsA("BillboardGui") then
            descendant:Destroy()
        elseif descendant:IsA("ProximityPrompt") then
            descendant:Destroy()
        end
    end

    local _, BoundingBox = result:GetBoundingBox()
    local v17 = math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z, 0.1)

    result:ScaleTo(result:GetScale() * p9 / v17)

    return result
end

function t7.Aura(p10, p11, p12) -- line: 227
    local ParticleVFX = p10.Modules.VFX.ParticleVFX
    local v18 = if p12 then ParticleVFX.Mutation(p12) else nil

    if v18 and p11.PrimaryPart then
        ParticleVFX.Wear(p11.PrimaryPart, v18)
    end
end

function t7.Collect(p13, p14) -- line: 235
    -- upvalues: t2 (copy)
    local Plaza = p14:FindFirstChild("Plaza")
    local v19, v20

    if Plaza then
        v19 = Plaza:FindFirstChild("Anchors")
        v20 = Plaza:FindFirstChild("Monument")
    else
        v20 = Plaza
        v19 = Plaza
    end

    local FX = p14:FindFirstChild("FX")

    if not (v19 and v20 and FX) then
        return false
    end

    for _, v21 in ipairs({ "Centre", "Disc", "YinEye", "YangEye", "Stand" }) do
        if not v19:FindFirstChild(v21) then
            return false
        end
    end

    if not (v20:FindFirstChild("DiscRoot") and v20:FindFirstChild("Disc") and v20:FindFirstChild("Rim")) then
        return false
    end

    local function point(p15) -- line: 251
        -- upvalues: v19 (ref)
        return v19:FindFirstChild(p15).WorldPosition
    end

    p13.Centre = v19:FindFirstChild("Centre").WorldPosition
    p13.DiscCentre = v19:FindFirstChild("Disc").WorldPosition
    p13.YinEye = v19:FindFirstChild("YinEye").WorldPosition
    p13.YangEye = v19:FindFirstChild("YangEye").WorldPosition
    p13.YinAnchor = v19:FindFirstChild("YinEye")
    p13.YangAnchor = v19:FindFirstChild("YangEye")
    p13.StandPoint = v19:FindFirstChild("Stand").WorldPosition

    if p13.CollectedFor ~= p14 then
        p13.CollectedFor = p14

        local DiscRoot = v20:FindFirstChild("DiscRoot")

        p13.Turn = DiscRoot.CFrame.Rotation
        p13.DiscBase = CFrame.new(p13.DiscCentre) * p13.Turn

        local t10 = {}

        p13.Cells = {}
        p13.Teeth = t10

        for _, child in ipairs(v20:FindFirstChild("Disc"):GetChildren()) do
            if child:IsA("BasePart") then
                table.insert(p13.Cells, {
                    Part = child,
                    Home = DiscRoot.CFrame:ToObjectSpace(child.CFrame)
                })
            end
        end

        for _, child in ipairs(v20:FindFirstChild("Rim"):GetChildren()) do
            if child:IsA("BasePart") then
                table.insert(p13.Teeth, {
                    Part = child,
                    Home = DiscRoot.CFrame:ToObjectSpace(child.CFrame)
                })
            end
        end

        p13.Floaters = {}

        local function addFloaters(p16, p17, p18, p19, p20) -- line: 279
            -- upvalues: p13 (copy)
            if not p16 then
                return
            end

            for v22, child in ipairs(p16:GetChildren()) do
                local t13 = {}
                local PrimaryPart = child.PrimaryPart

                if PrimaryPart then
                    for _, descendant in ipairs(child:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            table.insert(t13, {
                                Part = descendant,
                                Home = PrimaryPart.CFrame:ToObjectSpace(descendant.CFrame)
                            })
                        end
                    end

                    table.insert(p13.Floaters, {
                        Root = PrimaryPart.CFrame,
                        Parts = t13,
                        Bob = p17,
                        Rate = p18 * (0.8 + 0.4 * (v22 * 37 % 10) / 10),
                        Spin = p19 * (v22 % 2 == 0 and 1 or -1),
                        Drift = p20,
                        Phase = v22 * 1.7
                    })
                end
            end
        end

        local Yin = p14:FindFirstChild("Yin")
        local Yang = p14:FindFirstChild("Yang")

        addFloaters(Yin and Yin:FindFirstChild("Shards"), 1.4, 0.55, 0.12, 0)
        addFloaters(Yang and Yang:FindFirstChild("Clouds"), 0.8, 0.28, 0, 2.2)

        local t16 = {}

        p13.SeamBeams = {}
        p13.AirEmitters = t16

        for _, descendant in ipairs(FX:GetDescendants()) do
            if descendant:IsA("Beam") then
                table.insert(p13.SeamBeams, descendant)
            elseif descendant:IsA("ParticleEmitter") then
                table.insert(p13.AirEmitters, descendant)
            end
        end

        local SeamRoot = FX:FindFirstChild("SeamRoot")

        for _, v23 in ipairs(t2) do
            p13.Flows[v23] = {}

            local v24 = SeamRoot and SeamRoot:FindFirstChild(v23 .. "Flow")
            local _ipairs = ipairs
            local v25 = if v24 then v24:GetChildren() else {}

            for _, v26 in _ipairs(v25) do
                if v26:IsA("Beam") then
                    table.insert(p13.Flows[v23], {
                        Beam = v26,
                        Width = v26.Width0,
                        Speed = v26.TextureSpeed,
                        Alpha = v26.Transparency.Keypoints[1].Value
                    })
                end
            end

            local v28 = FX:FindFirstChild("Pool" .. v23)
            local Rise = v28 and v28:FindFirstChild("Rise")
            local PoolRise = p13.PoolRise

            if Rise then
                PoolRise[v23] = {
                    Emitter = Rise,
                    Rate = Rise.Rate
                }
            else
                PoolRise[v23] = false
            end

            p13.TuskInlays[v23] = {}

            local v29 = Plaza:FindFirstChild("Tusk" .. v23)
            local _ipairs2 = ipairs
            local v30 = if v29 then v29:GetChildren() else {}

            for _, v31 in _ipairs2(v30) do
                if v31.Name == "Inlay" then
                    table.insert(p13.TuskInlays[v23], {
                        Part = v31,
                        Color = v31.Color,
                        Material = v31.Material
                    })
                end
            end
        end
    end

    return true
end

function t7.Busy(p21) -- line: 347
    local Scene = p21.Scene

    if not Scene then
        Scene = p21.Running

        if not Scene then
            Scene = p21.Merging ~= false or p21.Fusing
        end
    end

    return Scene
end

function t7.Owned(p22, p23) -- line: 351
    if not p23 then
        return nil
    end

    local v33 = p22.PlayerData:Get()

    return v33 and v33.Inventory and v33.Inventory[p23]
end

function t7.EyeOf(p24, p25) -- line: 359
    if p25 == "Yin" then
        return p24.YinEye
    end

    return p24.YangEye
end

function t7.MutationOf(p26, p27) -- line: 363
    local v34 = p26:Fusion()

    if p27 == "Yin" then
        return v34.Yin
    end

    return v34.Yang
end

function t7.UsableFish(_, p29, p30) -- line: 368
    local v35, v36

    if type(p29) ~= "table" or p29.Type ~= "Fish" or type(p29.Data) ~= "table" or p29.Data.Mutation ~= p30 then
        v36 = false

        return v36
    end

    v35 = type(p29.Data.HideTags) == "table" and next(p29.Data.HideTags)

    return not v35
end

function t7.BestOwned(p31, p32, p33) -- line: 373
    local v37 = p31:MutationOf(p32)
    local v38 = p31.PlayerData:Get()
    local v39, v40
    local n1 = -1

    for v41, v42 in pairs(v38 and v38.Inventory or {}) do
        if p31:UsableFish(v42, v37) and (p33 == nil or v42.Name == p33) then
            local v43 = tonumber(v42.Data.Size) or 1

            if n1 < v43 then
                n1 = v43
                v39 = v41
                v40 = v42
            end
        end
    end

    return v39, v40
end

function t7.Refusal(p34, p35, p36) -- line: 388
    if type(p36) ~= "table" or p36.Type ~= "Fish" then
        return "Gone"
    end

    if type(p36.Data) == "table" then
        if type(p36.Data.HideTags) == "table" and next(p36.Data.HideTags) then
            return "Gone"
        end

        if p36.Data.Mutation == p34:MutationOf(p35) then
            local Placed, v44

            if not p34.Content.Item.Fish:CanMutate(p36.Name) or p34.Config.IceFishingConfig.IsIceFish(p36.Name) then
                return "Unmutatable"
            else
                Placed = p34.Placed
                v44 = if p35 == "Yin" then "Yang" else "Yin"
            end

            local v46 = p34:Owned(Placed[v44])

            return if v46 and v46.Name ~= p36.Name then "Species" else nil
        end

        if p35 == "Yin" then
            return "NotYin"
        end

        return "NotYang"
    end

    return "Gone"
end

function t7.NewEntry(p37, p38, p39) -- line: 408
    local v47 = p37:BuildFish(p38, p39)

    if not v47 then
        return nil
    end

    local BoundingBox = v47:GetBoundingBox()

    return {
        Model = v47,
        Offset = v47:GetPivot():ToObjectSpace(BoundingBox).Position,
        Scale = v47:GetScale()
    }
end

function t7.PoseEntry(_, p41, p42, p43, p44, p45) -- line: 421
    p41.Position = p42
    p41.Heading = p43
    p41.Model:PivotTo(CFrame.new(p42) * CFrame.lookAt(Vector3.new(0, 0, 0), p43) * CFrame.Angles(0, p44, 0) * CFrame.new(-p41.Offset * (p45 or 1)))
end

function t7.HandPosition(_) -- line: 427
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    return if HumanoidRootPart then HumanoidRootPart.Position + Vector3.new(0, 1.2, 0) else nil
end

function t7.BuildSplash(p47, p48) -- line: 433
    -- upvalues: t1 (copy)
    local Part = Instance.new("Part")

    Part.Name = p48 .. "Splash"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(p47:EyeOf(p48) + Vector3.new(0, 0.3, 0))
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Parent = p47.AltarFolder

    local function emitter(p49, p50) -- line: 444
        -- upvalues: Part (copy)
        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Name = p49
        ParticleEmitter.Enabled = false
        ParticleEmitter.Rate = 0
        ParticleEmitter.LightInfluence = 0
        ParticleEmitter.LockedToPart = false

        for v48, v49 in pairs(p50) do
            ParticleEmitter[v48] = v49
        end

        ParticleEmitter.Parent = Part

        return ParticleEmitter
    end

    local Attachment = Instance.new("Attachment")

    Attachment.CFrame = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(0, 1, 0), (Vector3.new(1, 0, 0)))
    Attachment.Parent = Part

    local Attachment2 = Instance.new("Attachment")

    Attachment2.CFrame = CFrame.fromMatrix(Vector3.new(0, 9, 0), Vector3.new(0, 1, 0), (Vector3.new(1, 0, 0)))
    Attachment2.Parent = Part

    local Beam = Instance.new("Beam")

    Beam.Attachment0 = Attachment
    Beam.Attachment1 = Attachment2
    Beam.FaceCamera = true
    Beam.Segments = 1
    Beam.Width0 = 0
    Beam.Width1 = 0
    Beam.Texture = "rbxassetid://14050983225"
    Beam.TextureMode = Enum.TextureMode.Stretch
    Beam.TextureLength = 1
    Beam.TextureSpeed = 0
    Beam.LightEmission = 1
    Beam.LightInfluence = 0
    Beam.Color = ColorSequence.new(t1[p48])
    Beam.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.35),
        NumberSequenceKeypoint.new(0.7, 0.6),
        NumberSequenceKeypoint.new(1, 1)
    })
    Beam.Enabled = false
    Beam.Parent = Part
    p47.PoolBeams[p48] = Beam

    local v50 = p48 == "Yin"

    local function sizes(p51, p52, p53) -- line: 482
        return NumberSequence.new({
            NumberSequenceKeypoint.new(0, p51, p53),
            NumberSequenceKeypoint.new(1, p52)
        })
    end

    local function fades(p54, p55) -- line: 485
        return NumberSequence.new({
            NumberSequenceKeypoint.new(0, p54),
            NumberSequenceKeypoint.new(1, p55)
        })
    end

    local Splashes = p47.Splashes
    local t19 = {}
    local t20 = {
        Texture = "rbxassetid://16865903588",
        LightEmission = 0,
        Acceleration = Vector3.new(0, -22, 0),
        Lifetime = NumberRange.new(0.6, 1),
        Speed = NumberRange.new(7, 13),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(30, 30),
        Rotation = NumberRange.new(0, 360),
        Size = sizes(0.5, 0.2, 0.12),
        Transparency = fades(0, 0.3),
        Color = ColorSequence.new(if v50 then Color3.fromRGB(250, 246, 234) else Color3.fromRGB(14, 14, 20))
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Name = "Droplets"
    ParticleEmitter.Enabled = false
    ParticleEmitter.Rate = 0
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false

    for v51, v52 in pairs(t20) do
        ParticleEmitter[v51] = v52
    end

    ParticleEmitter.Parent = Part
    t19.Droplets = ParticleEmitter

    local t21 = {
        Texture = "rbxassetid://10176632695",
        LightEmission = 0.7,
        Lifetime = NumberRange.new(0.6),
        Speed = NumberRange.new(0.01),
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Size = sizes(1, 9, 0),
        Transparency = fades(0.1, 1),
        Color = ColorSequence.new(t1[p48])
    }
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Name = "Ring"
    ParticleEmitter2.Enabled = false
    ParticleEmitter2.Rate = 0
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.LockedToPart = false

    for v53, v54 in pairs(t21) do
        ParticleEmitter2[v53] = v54
    end

    ParticleEmitter2.Parent = Part
    t19.Ring = ParticleEmitter2

    local t22 = {
        Texture = "rbxassetid://6490035152",
        LightEmission = 0.8,
        Drag = 1.5,
        Lifetime = NumberRange.new(0.7, 1.2),
        Speed = NumberRange.new(3, 8),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(50, 50),
        Rotation = NumberRange.new(0, 360),
        Size = sizes(0.4, 0, 0.1),
        Transparency = fades(0, 0.4),
        Color = ColorSequence.new(t1[p48])
    }
    local ParticleEmitter3 = Instance.new("ParticleEmitter")

    ParticleEmitter3.Name = "Sparks"
    ParticleEmitter3.Enabled = false
    ParticleEmitter3.Rate = 0
    ParticleEmitter3.LightInfluence = 0
    ParticleEmitter3.LockedToPart = false

    for v55, v56 in pairs(t22) do
        ParticleEmitter3[v55] = v56
    end

    ParticleEmitter3.Parent = Part
    t19.Sparks = ParticleEmitter3
    Splashes[p48] = t19
end

function t7.FireSplash(p56, p57) -- line: 508
    local v57 = p56.Splashes[p57]

    if not v57 then
        return
    end

    v57.Droplets:Emit(18)
    v57.Ring:Emit(1)
    v57.Sparks:Emit(12)
end

function t7.BuildLabel(p58, p59) -- line: 517
    -- upvalues: v1 (copy), t1 (copy), v2 (copy)
    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = p59 .. "Label"

    if p59 == "Yin" then
        BillboardGui.Adornee = p58.YinAnchor
    else
        BillboardGui.Adornee = p58.YangAnchor
    end

    BillboardGui.Size = v2
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 8.2, 0)
    BillboardGui.MaxDistance = 75
    BillboardGui.LightInfluence = 0
    BillboardGui.ResetOnSpawn = false
    BillboardGui.Parent = p58.AltarFolder

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "Text"
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.fromScale(0.5, 0.5)
    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v1
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = t1[p59]
    TextLabel.Parent = BillboardGui

    local UIStroke = Instance.new("UIStroke")

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.Thickness = 0.1
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Color = Color3.fromRGB(12, 12, 18)
    UIStroke.Parent = TextLabel
    p58.Labels[p59] = BillboardGui
end

function t7.OtherSide(_, p61) -- line: 546
    if p61 == "Yin" then
        return "Yang"
    end

    return "Yin"
end

function t7.Say(p62, p63) -- line: 550
    p62.Utils.Messaging.Notification({
        Style = "Error",
        Sound = "Error",
        Duration = 3,
        Text = p63
    })
end

function t7.UpdateHints(p64) -- line: 554
    -- upvalues: t2 (copy)
    for _, v58 in ipairs(t2) do
        local v59 = p64:Owned(p64.Placed[p64:OtherSide(v58)])
        local Name = if v59 and not p64.Placed[v58] and not p64:Busy() then v59.Name else nil
        local v60 = p64.Hints[v58]

        if v60 and v60.Species ~= Name then
            v60.Model:Destroy()
            v60 = nil
            p64.Hints[v58] = nil
        end

        if Name and not v60 then
            local v61 = p64:NewEntry({
                Name = Name,
                Data = {
                    Mutation = p64:MutationOf(v58)
                }
            }, 6)

            if v61 then
                for _, descendant in ipairs(v61.Model:GetDescendants()) do
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") or descendant:IsA("Texture") then
                        descendant.Transparency = math.max(descendant.Transparency, 0.6)
                    end
                end

                v61.Species = Name
                v61.Born = os.clock() - 0.6
                v61.Phase = v58 == "Yin" and 0 or 1.7
                v61.Model.Parent = p64.AltarFolder
                p64.Hints[v58] = v61
            end
        end
    end
end

function t7.FishName(p65, p66) -- line: 582
    local v62 = p65.Content.Item.Fish:Get(p66.Name, true)

    return v62 and v62.UIName or p66.Name
end

function t7.Refresh(p67) -- line: 587
    -- upvalues: t2 (copy)
    local v63 = p67:Busy()
    local Proximity = p67.Modules.Interaction.Proximity
    local v64 = p67:Owned(p67.Controllers.Backpack.EquippedGUID)

    p67.HeldSeen = p67.Controllers.Backpack.EquippedGUID or false

    for _, v65 in ipairs(t2) do
        local v66 = p67:Owned(p67.Placed[v65])
        local v67 = p67:Owned(p67.Placed[p67:OtherSide(v65)])
        local v68 = p67.PoolPrompts and p67.PoolPrompts[v65]

        if v68 then
            local v69 = v64 ~= nil and not p67.Placed[v65] and not p67:Refusal(v65, v64)
            local v70 = v69 and v67 ~= nil

            if p67.Placed[v65] then
                v68.Instance.ActionText = "Take Back"
            elseif v70 then
                v68.Instance.ActionText = "Fuse"
            elseif v69 then
                v68.Instance.ActionText = string.format("Place %s %s", v65, p67:FishName(v64))
            else
                v68.Instance.ActionText = string.format("Place %s Fish", v65)
            end

            v68.Instance.HoldDuration = v70 and 0.5 or 0
            Proximity.SetEnabled(v68.Instance, not v63)
        end

        local v71 = p67.Labels[v65]

        if v71 then
            v71.Enabled = not v63

            if v66 then
                v71.Text.Text = string.format("%s %s", v65, p67:FishName(v66))
            elseif v67 then
                local v72 = p67:BestOwned(v65, v67.Name) ~= nil

                v71.Text.Text = string.format(v72 and "Place a %s %s" or "You need a %s %s", v65, p67:FishName(v67))
            else
                v71.Text.Text = string.format("Place a %s fish", v65)
            end
        end
    end

    p67:UpdateHints()
end

function t7.Place(p68, p69, p70) -- line: 627
    if not p68.Active or p68:Busy() or p68.Placed[p69] then
        return false
    end

    local v73 = p68:Owned(p70)
    local v74 = p68:Refusal(p69, v73)

    if v74 == "Species" then
        p68:Say(string.format("You need a %s %s to match", p69, p68:Owned(p68.Placed[p68:OtherSide(p69)]).Name))

        return false
    end

    if v74 then
        p68:Say(p68:Fusion().Messages[v74] or "That didn't work. Try again.")

        return false
    end

    local v75 = p68:NewEntry({
        Name = v73.Name,
        Data = {
            Mutation = v73.Data.Mutation
        }
    }, 6)

    if not v75 then
        return false
    end

    v75.Born = os.clock()
    v75.Phase = p69 == "Yin" and 0 or 1.7
    v75.FlyFrom = p68:HandPosition()
    v75.Side = p69
    v75.Model.Parent = p68.AltarFolder
    p68:Aura(v75.Model, v73.Data.Mutation)
    p68.Placed[p69] = p70
    p68.Entries[p69] = v75
    p68.LastPlaced = p69
    p68.Modules.Sound.Play({
        Name = "U11GenCometWhooshA",
        PlaybackSpeed = 1.2,
        VolumeScale = 0.4
    })

    local v76 = p68:OtherSide(p69)

    if p68.Placed[v76] then
        p68.Fusing = true
        p68.FuseAt = os.clock() + 0.5 + 0.7
    else
        p68:OfferMatch(v76, v73)
    end

    p68.Controllers.Backpack:Unequip(p70)
    p68:StepPlaced()
    p68:Refresh()

    return true
end

function t7.OfferMatch(p71, p72, p73) -- line: 668
    local v77 = p71:BestOwned(p72, p73.Name)

    if v77 then
        task.delay(0.35, function() -- line: 674
            -- upvalues: p71 (copy), p72 (copy), p73 (copy), v77 (copy)
            local v78 = p71:Owned(p71.Placed[p71:OtherSide(p72)])

            if p71.Active and not p71:Busy() and not p71.Placed[p72] and v78 and v78.Name == p73.Name and not p71.Controllers.Backpack.EquippedGUID then
                p71.Controllers.Backpack:SelectGUID(v77)
            end
        end)
    else
        p71:Say(string.format("You don't have a %s %s yet. Take this one back, or catch one in the event.", p72, p71:FishName(p73)))
    end
end

function t7.TakeBack(p74, p75, p76) -- line: 682
    local v79 = p74.Entries[p75]

    p74.Placed[p75] = nil
    p74.Entries[p75] = nil

    if v79 then
        v79.BackFrom = v79.Position
        v79.BackAt = os.clock()
        v79.BackPool = p76 == true
        v79.BackSide = p75
        table.insert(p74.Returning, v79)
        p74:FireSplash(p75)
        p74.Modules.Sound.Play({
            Name = "FishLeapPlop",
            PlaybackSpeed = 0.8
        })
    end

    p74:Refresh()
end

function t7.ClearPlaced(p77) -- line: 698
    -- upvalues: t2 (copy)
    for _, v80 in ipairs(t2) do
        for _, v81 in ipairs({
                p77.Entries,
                p77.Hints
            }) do
            if v81[v80] then
                v81[v80].Model:Destroy()
                v81[v80] = nil
            end
        end

        p77.Placed[v80] = nil
    end

    for _, v82 in ipairs(p77.Returning) do
        v82.Model:Destroy()
    end

    table.clear(p77.Returning)
end

function t7.ValidatePlaced(p78) -- line: 714
    -- upvalues: t2 (copy)
    if p78:Busy() then
        return
    end

    local EquippedGUID = p78.Controllers.Backpack.EquippedGUID

    for _, v83 in ipairs(t2) do
        local v84 = p78.Placed[v83]

        if v84 == EquippedGUID then
            if v84 then
                p78:TakeBack(v83)
            end
        elseif v84 and p78:Refusal(v83, p78:Owned(v84)) then
            p78:TakeBack(v83, true)
        end
    end
end

function t7.FuseFailed(p79, p80) -- line: 729
    p79.Fusing = false
    p79.FuseAt = false
    p79:Say(p80)

    if not (p79.LastPlaced and p79.Placed[p79.LastPlaced]) then
        p79:Refresh()
    else
        p79:TakeBack(p79.LastPlaced)
    end
end

function t7.StepFuse(p81) -- line: 740
    if p81.Fusing then
        local elapsed = os.clock()

        if p81.FuseAt then
            if p81.FuseAt <= elapsed then
                p81.FuseAt = false
                p81.FusingUntil = elapsed + 5
                p81:Remote():Fire(true, "Fuse", p81.Placed.Yin, p81.Placed.Yang)
            end
        elseif p81.FusingUntil <= elapsed then
            p81:FuseFailed("That didn't work. Try again.")
        end
    end
end

function t7.PoseFloating(p82, p83, p84, p85) -- line: 756
    -- upvalues: Smoothstep (copy), t3 (copy), t4 (copy)
    local v85 = p82:EyeOf(p83)
    local v86 = v85 + Vector3.new(0, 5, 0)
    local Unit = Vector3.new(p82.Centre.X - v85.X, 0, p82.Centre.Z - v85.Z).Unit
    local v89 = p85 - p84.Born

    if p84.FlyFrom and v89 < 0.5 then
        local v90 = Smoothstep(v89 / 0.5)
        local v91 = p84.FlyFrom:Lerp(v86, 0.5) + Vector3.new(0, 4, 0)
        local v92 = p84.FlyFrom:Lerp(v91, v90)
        local v93 = v91:Lerp(v86, v90)
        local v94 = v93 - v92
        local v95 = Vector3.new(v94.X, 0, v94.Z)

        p82:PoseEntry(p84, v92:Lerp(v93, v90), if v95.Magnitude > 0.05 then v95.Unit else Unit, 0)
    else
        if p84.FlyFrom then
            p84.FlyFrom = nil
            p82:FireSplash(p83)
            p82.Modules.Sound.Play({
                Name = "FishLeapPlop"
            })
            p82.Modules.Sound.Play({
                Name = t3[p83],
                VolumeScale = t4[p83]
            })

            if p82.Entries.Yin and p82.Entries.Yang then
                p82.Modules.Sound.Play({
                    Name = "U9Shimmer",
                    VolumeScale = 0.6
                })
            end
        end

        local v97 = math.clamp((v89 - 0.5) / 0.6, 0, 1)

        p82:PoseEntry(p84, v85 + Vector3.new(0, 1, 0) * (math.sin(v89 * 1.5 + p84.Phase) * 0.3 * v97 + 5), Unit, math.sin(v89 * 0.7 + p84.Phase) * 0.20943951023931956 * v97)
    end
end

function t7.StepPlaced(p86) -- line: 785
    -- upvalues: Smoothstep (copy), t2 (copy)
    local elapsed = os.clock()

    for _, v101 in ipairs(t2) do
        if p86.Entries[v101] then
            p86:PoseFloating(v101, p86.Entries[v101], elapsed)
        end

        if p86.Hints[v101] then
            p86:PoseFloating(v101, p86.Hints[v101], elapsed)
        end
    end

    for i = #p86.Returning, 1, -1 do
        local v102 = p86.Returning[i]
        local v103 = (elapsed - v102.BackAt) / 0.4

        if v103 >= 1 then
            v102.Model:Destroy()
            table.remove(p86.Returning, i)
        else
            local v104 = Smoothstep(v103)
            local v105 = (if v102.BackPool then nil else p86:HandPosition()) or p86:EyeOf(v102.BackSide) - Vector3.new(0, 1, 0)
            local v106 = v102.BackFrom:Lerp(v105, 0.5) + (if v102.BackPool then Vector3.new(0, 0, 0) else Vector3.new(0, 4, 0))
            local v107 = v102.BackFrom:Lerp(v106, v104)
            local v108 = v106:Lerp(v105, v104)
            local v109 = 1 - 0.9 * v104

            v102.Model:ScaleTo((math.max(v102.Scale * v109, 0.01)))
            p86:PoseEntry(v102, v107:Lerp(v108, v104), v102.Heading, 0, v109)
        end
    end
end

function t7.ApplyCharge(p87, p88, p89) -- line: 815
    -- upvalues: v4 (copy), v5 (copy)
    p87.ChargeApplied[p88] = p89

    for _, v111 in ipairs(p87.Flows[p88] or {}) do
        local v112 = v111.Width + (2.4 - v111.Width) * p89

        v111.Beam.Width0 = v112
        v111.Beam.Width1 = v112
        v111.Beam.TextureSpeed = v111.Speed + (2.2 - v111.Speed) * p89
        v111.Beam.Transparency = NumberSequence.new(v111.Alpha * (1 - p89))
    end

    local v113 = p87.PoolRise[p88]

    if v113 then
        v113.Emitter.Rate = v113.Rate + (20 - v113.Rate) * p89
    end

    local v114 = p89 >= 0.5

    for _, v115 in ipairs(p87.TuskInlays[p88] or {}) do
        local Part = v115.Part

        if v114 then
            Part.Material = Enum.Material.Neon
        else
            Part.Material = v115.Material
        end

        local Part2 = v115.Part

        if v114 then
            if p88 == "Yin" then
                Part2.Color = v4
            else
                Part2.Color = v5
            end
        else
            Part2.Color = v115.Color
        end
    end
end

function t7.ApplyBeam(p90, p91, p92) -- line: 835
    p90.BeamShare[p91] = p92

    local v116 = p90.PoolBeams[p91]

    if not v116 then
        return
    end

    v116.Enabled = p92 > 0.01
    v116.Width0 = p92 * 2.2
    v116.Width1 = p92 * 3.4
end

function t7.ResetCharge(p93) -- line: 845
    -- upvalues: t2 (copy)
    for _, v117 in ipairs(t2) do
        p93.Charge[v117] = 0
        p93:ApplyCharge(v117, 0)
        p93:ApplyBeam(v117, 0)
    end
end

function t7.StepCharge(p94, p95) -- line: 853
    -- upvalues: t2 (copy)
    if p94.Running then
        return
    end

    local v118 = p94.Merging ~= false
    local v119 = p95 * 2.5

    for _, v120 in ipairs(t2) do
        local v121 = if p94.Entries[v120] or v118 then 1 elseif p94.EventOn then 0.35 else 0
        local v122 = p94.Charge[v120]
        local v125 = v122 + math.clamp(v121 - v122, -v119, v119)

        p94.Charge[v120] = v125

        if math.abs(v125 - p94.ChargeApplied[v120]) >= 0.02 or v125 == v121 and v125 ~= p94.ChargeApplied[v120] then
            p94:ApplyCharge(v120, v125)
        end

        local v127 = if p94.Entries[v120] or v118 then 1 else 0
        local v128 = p94.BeamShare[v120]

        if v128 ~= v127 then
            p94:ApplyBeam(v120, v128 + math.clamp(v127 - v128, -v119, v119))
        end
    end

    local v131 = 1 + (p94.Charge.Yin + p94.Charge.Yang) * 1.5 + (if v118 then 26 else 0)

    p94.DiscBoost = p94.DiscBoost + (v131 - p94.DiscBoost) * math.min(p95 * 3, 1)
end

function t7.CheckTip(p96) -- line: 877
    -- upvalues: HideAll (copy)
    if p96.TipDone or not p96.TipDirty or p96:Busy() then
        return
    end

    local ThrowCinematic = p96.Controllers.ThrowCinematic

    if not (p96.Controllers.Cutscene:IsBusy() or ThrowCinematic and ThrowCinematic.Active) and not HideAll.IsPushed() then
        local v134 = p96.PlayerData:Get()

        if v134 and v134.Inventory then
            p96.TipDirty = false

            local Stats = v134.Stats

            if not (type(Stats) == "table" and (tonumber(Stats.YinYangFusions) or 0) > 0) then
                local v137 = p96:Fusion()
                local t23 = {}
                local t24 = {}

                for _, v138 in pairs(v134.Inventory) do
                    if p96:UsableFish(v138, v137.Yin) then
                        t23[v138.Name] = v138
                    elseif p96:UsableFish(v138, v137.Yang) then
                        t24[v138.Name] = v138
                    end
                end

                if p96.TipSeen then
                    for v139, v140 in pairs(t23) do
                        if t24[v139] and not p96.TipSeen[v139] then
                            p96.TipDone = true
                            p96.Utils.Messaging.Notification({
                                Style = "Success",
                                Duration = 7,
                                Text = string.format("You have a Yin and a Yang %s! Fuse them on Yin Yang Island, left of Fern Shore.", p96:FishName(v140))
                            })

                            return
                        end
                    end
                else
                    p96.TipSeen = {}

                    for v141 in pairs(t23) do
                        if t24[v141] then
                            p96.TipSeen[v141] = true
                        end
                    end
                end
            else
                p96.TipDone = true
            end
        end
    end
end

function t7.SetNear(p97, p98) -- line: 922
    if p97.Near == p98 then
        return
    end

    p97.Near = p98

    for _, v142 in ipairs(p97.SeamBeams) do
        v142.Enabled = p98
    end

    for _, v143 in ipairs(p97.AirEmitters) do
        v143.Enabled = p98
    end
end

function t7.Animate(p99, p100) -- line: 935
    local t25 = {}
    local t26 = {}

    if not p99.Running then
        local v144 = CFrame.Angles(p99.DiscAngle, 0, 0)
        local v145 = CFrame.Angles(p99.RimAngle, 0, 0)
        local DiscBase = p99.DiscBase

        for _, v146 in ipairs(p99.Cells) do
            table.insert(t25, v146.Part)
            table.insert(t26, DiscBase * v144 * v146.Home)
        end

        for _, v148 in ipairs(p99.Teeth) do
            table.insert(t25, v148.Part)
            table.insert(t26, DiscBase * v145 * v148.Home)
        end
    end

    for _, v150 in ipairs(p99.Floaters) do
        local v151 = p100 * v150.Rate + v150.Phase
        local v156 = CFrame.new(v150.Drift * math.sin(v151 * 0.6), v150.Bob * math.sin(v151), v150.Drift * math.cos(v151 * 0.45))
        local v157 = CFrame.Angles(0, p100 * v150.Spin, 0)
        local v158 = CFrame.new(v150.Root.Position) * v156 * v157 * v150.Root.Rotation

        for _, v159 in ipairs(v150.Parts) do
            table.insert(t25, v159.Part)
            table.insert(t26, v158 * v159.Home)
        end
    end

    if #t25 > 0 then
        workspace:BulkMoveTo(t25, t26, Enum.BulkMoveMode.FireCFrameChanged)
    end
end

function t7.EnsureAmbience(p101) -- line: 965
    -- upvalues: Lighting (copy), SoundService (copy)
    if not (p101.Grade and p101.Grade.Parent) then
        local YinYangIslandGrade = Lighting:FindFirstChild("YinYangIslandGrade")

        if not YinYangIslandGrade then
            YinYangIslandGrade = Instance.new("ColorCorrectionEffect")
            YinYangIslandGrade.Name = "YinYangIslandGrade"
            YinYangIslandGrade.Parent = Lighting
        end

        p101.Grade = YinYangIslandGrade
    end

    if p101.BedYin then
        return
    end

    local function bed(p102) -- line: 976
        -- upvalues: SoundService (copy)
        local v161 = SoundService:FindFirstChild(p102, true)

        if not (v161 and v161:IsA("Sound")) then
            return nil
        end

        local clone = v161:Clone()

        clone.Name = "Island" .. p102
        clone.Looped = true
        clone.Volume = 0
        clone.Parent = SoundService

        return clone
    end

    local v162 = SoundService:FindFirstChild("YinYangBed", true)
    local clone

    if v162 and v162:IsA("Sound") then
        clone = v162:Clone()
        clone.Name = "IslandYinYangBed"
        clone.Looped = true
        clone.Volume = 0
        clone.Parent = SoundService
    end

    p101.BedYin = clone

    local v163 = SoundService:FindFirstChild("YinYangChimes", true)
    local clone2

    if v163 and v163:IsA("Sound") then
        clone2 = v163:Clone()
        clone2.Name = "IslandYinYangChimes"
        clone2.Looped = true
        clone2.Volume = 0
        clone2.Parent = SoundService
    end

    p101.BedYang = clone2
end

function t7.SetBed(_, p104, p105) -- line: 993
    if p104 then
        p104.Volume = p105

        if not (p105 > 0.005) or p104.IsPlaying then
            if p105 <= 0.005 and p104.IsPlaying then
                p104:Stop()
            end
        else
            p104:Play()
        end
    end
end

function t7.StepAmbience(p106, p107) -- line: 1005
    -- upvalues: LocalPlayer (copy), v3 (copy), t5 (copy), t6 (copy), v6 (copy)
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
        local v164 = p106.Turn:VectorToObjectSpace(HumanoidRootPart.Position - p106.Centre)
        local X, Z = v164.X, v164.Z
        local v166 = math.sqrt(X * X + Z * Z)
        local v168 = 1 - math.clamp((v166 - 40) / 30, 0, 1)
        local v169 = v168 * v168 * (3 - v168 * 2)

        if p106.Running and p106.Scene then
            v169 = 0
        end

        local v170 = if Z >= 0 then math.min(1e999, (math.abs(math.sqrt((X - 20) ^ 2 + Z * Z) - 20))) else 1e999

        if Z <= 0 then
            v170 = math.min(v170, (math.abs(math.sqrt((X + 20) ^ 2 + Z * Z) - 20)))
        end

        local v178 = math.clamp(v170 / 8, 0, 1)
        local v179 = (X - 20) ^ 2 + Z * Z
        local v180 = if math.sqrt(v179) <= 20 then 1 elseif math.sqrt((X + 20) ^ 2 + Z * Z) <= 20 or Z > 0 then -1 else 1
        local v182 = (v180 * v178 + 1) / 2

        p106.Presence = p106.Presence + (v169 - p106.Presence) * math.min(p107 * 2.2, 1)
        p106.YangShare = p106.YangShare + (v182 - p106.YangShare) * math.min(p107 * 2.2, 1)

        local Presence2, YangShare2 = p106.Presence, p106.YangShare

        if Presence2 < 0.002 then
            if p106.Grade then
                p106.Grade.Enabled = false
            end

            p106:SetBed(p106.BedYin, 0)
            p106:SetBed(p106.BedYang, 0)

            if p106.Greeted and v166 > 100 then
                p106.Greeted = false
            end
        else
            p106:EnsureAmbience()

            local Grade = p106.Grade

            Grade.Enabled = true

            local function mix(p108, p109) -- line: 1041
                -- upvalues: Presence2 (copy), YangShare2 (copy)
                return (p108 + (p109 - p108) * YangShare2) * Presence2
            end

            local Brightness = t5.Brightness

            Grade.Brightness = (Brightness + (t6.Brightness - Brightness) * YangShare2) * Presence2

            local Contrast = t5.Contrast

            Grade.Contrast = (Contrast + (t6.Contrast - Contrast) * YangShare2) * Presence2

            local Saturation = t5.Saturation

            Grade.Saturation = (Saturation + (t6.Saturation - Saturation) * YangShare2) * Presence2
            Grade.TintColor = v6:Lerp(t5.Tint:Lerp(t6.Tint, YangShare2), Presence2)
            p106:SetBed(p106.BedYin, 0.55 * Presence2 * (1 - YangShare2))
            p106:SetBed(p106.BedYang, 0.8 * Presence2 * YangShare2)

            if not p106.Greeted and Presence2 > 0.5 then
                p106.Greeted = true

                local Hud = p106.Controllers.Hud

                if Hud and Hud.MapNotifications then
                    Hud.MapNotifications:Line("Yin Yang Island", v3)
                end
            end
        end
    end
end

function t7.Step(p110, p111) -- line: 1060
    local CurrentCamera = workspace.CurrentCamera

    if not (CurrentCamera and p110.Centre) then
        return
    end

    local Magnitude = (CurrentCamera.CFrame.Position - p110.Centre).Magnitude

    if p110.Near then
        if Magnitude > 480 and not p110.Running then
            p110:SetNear(false)
        end
    elseif Magnitude < 420 then
        p110:SetNear(true)
    end

    if p110.Running and p110.Show then
        p110.Show:Step(p111 * p110.ShowRate * p110.TimeScale)
    end

    if p110.Merging then
        p110.Merging:Step(p111 * p110.TimeScale)
    end

    p110:StepPlaced()
    p110:StepFuse()
    p110.ValidateIn -= p111

    if p110.ValidateIn <= 0 then
        p110.ValidateIn = 0.5
        p110:ValidatePlaced()

        local MutationEvent = p110.Controllers.Map.MutationEvent

        if MutationEvent == nil or MutationEvent.Started == nil then
            p110.EventOn = false
        else
            p110.EventOn = MutationEvent.Started.YinYang == true
        end
    end

    if (p110.Controllers.Backpack.EquippedGUID or false) ~= p110.HeldSeen then
        p110:Refresh()
    end

    p110.TipIn -= p111

    if p110.TipIn <= 0 then
        p110.TipIn = 3
        p110:CheckTip()
    end

    p110:StepCharge(p111)

    if p110.Near then
        p110.DiscAngle += 0.12 * p110.DiscBoost * p111
        p110.RimAngle += -0.18 * p110.DiscBoost * p111
        p110.AnimateIn -= p111

        if p110.AnimateIn <= 0 then
            p110.AnimateIn = 0.03333333333333333
            p110:Animate(os.clock())
        end
    end

    p110.AmbienceIn -= p111

    if p110.AmbienceIn <= 0 then
        p110:StepAmbience(0.1)
        p110.AmbienceIn = 0.1
    end
end

function t7.MakeShow(p112, p113, p114) -- line: 1122
    -- upvalues: Show (copy)
    local function item(p115, p116) -- line: 1123
        -- upvalues: p113 (copy)
        return {
            Type = "Fish",
            Name = p113.Name,
            Data = {
                Mutation = p115,
                Size = p116 or 1
            }
        }
    end

    local v187 = p112:Fusion()
    local t27 = {
        SeaLevel = 15.55,
        Island = p112.CollectedFor,
        Parent = workspace,
        Centre = p112.Centre,
        DiscCentre = p112.DiscCentre,
        Turn = p112.Turn,
        YinEye = p112.YinEye,
        YangEye = p112.YangEye,
        Cells = p112.Cells,
        Teeth = p112.Teeth,
        DiscAngle = p112.DiscAngle,
        RimAngle = p112.RimAngle
    }
    local Yin = v187.Yin
    local YinSize = p113.YinSize

    t27.Yin = {
        Type = "Fish",
        Name = p113.Name,
        Data = {
            Mutation = Yin,
            Size = YinSize or 1
        }
    }

    local Yang = v187.Yang
    local YangSize = p113.YangSize

    t27.Yang = {
        Type = "Fish",
        Name = p113.Name,
        Data = {
            Mutation = Yang,
            Size = YangSize or 1
        }
    }

    local Result = v187.Result
    local Size = p113.Size

    t27.Result = {
        Type = "Fish",
        Name = p113.Name,
        Data = {
            Mutation = Result,
            Size = Size or 1
        }
    }

    function t27.Build(p117, p118) -- line: 1143
        -- upvalues: p112 (copy)
        return p112:BuildFish(p117, p118)
    end

    function t27.Aura(p119, p120) -- line: 1146
        -- upvalues: p112 (copy)
        p112:Aura(p119, p120)
    end

    function t27.OnFinished(p121, p122) -- line: 1149
        -- upvalues: p112 (copy)
        p112.DiscAngle = p121
        p112.RimAngle = p122
        p112.Running = false
        p112.Show = false
        p112.Scene = false
        p112.ShowRate = 1

        for _, v188 in ipairs(p112.SeamBeams) do
            v188.Enabled = p112.Near == true
        end

        p112:Refresh()
    end

    for v189, v190 in pairs(p114 or {}) do
        t27[v189] = v190
    end

    p112.ShowRate = 1
    p112.Running = true

    local new = Show.new
    local ok, result = pcall(new, t27)

    if ok then
        p112.Show = result

        return result
    end

    warn(string.format("yinyang_fusion_show_failed: %s", (tostring(result))))
    p112.Running = false
    p112.Scene = false

    local YinYangShow = workspace:FindFirstChild("YinYangShow")

    if YinYangShow then
        YinYangShow:Destroy()
    end

    return nil
end

function t7.CanPlayScene(p123) -- line: 1181
    -- upvalues: HideAll (copy), LocalPlayer (copy)
    local Cutscene, ThrowCinematic = p123.Controllers.Cutscene, p123.Controllers.ThrowCinematic

    if not Cutscene or Cutscene:IsBusy() or ThrowCinematic and ThrowCinematic.Active or HideAll.IsPushed() then
        return false
    end

    local Character = LocalPlayer.Character

    return Character ~= nil and Character:FindFirstChild("HumanoidRootPart") ~= nil
end

function t7.Announce(p124, p125) -- line: 1191
    local Fish = p124.Content.Item.Fish
    local v191 = p124:Fusion()
    local t28 = {
        Type = "Fish",
        Name = p125.Name,
        Data = {
            Mutation = v191.Result,
            Size = p125.Size
        }
    }

    local function v192() -- line: 1195
        -- upvalues: p124 (copy), t28 (copy)
        return p124.Services.Item:FullName(t28)
    end

    local ok, result = pcall(v192)
    local Notification = p124.Utils.Messaging.Notification
    local t29 = {
        Style = "Success",
        Duration = 5
    }
    local format = string.format

    if not ok then
        result = p125.Name
    end

    t29.Text = format("You fused a %s! (%s)", result, Fish:FormatWeight(Fish:GetWeight(t28)))
    Notification(t29)
end

function t7.EquipResult(p126, p127) -- line: 1205
    local ThrowCinematic = p126.Controllers.ThrowCinematic

    if not p127 or p126.Controllers.Backpack.EquippedGUID or ThrowCinematic and ThrowCinematic.Active then
        return
    end

    local function v193() -- line: 1210
        -- upvalues: p126 (copy), p127 (copy)
        p126.Events.Client("EquipTool"):Fire(true, p127, "Equip")
    end

    local ok, result = pcall(v193)

    if not ok then
        warn(string.format("yinyang_fusion_equip_failed: %s", (tostring(result))))
    end
end

function t7.StopShow(p128) -- line: 1218
    if p128.Show then
        p128.Show:Finish()
    end
end

function t7.PlayQuick(p129, p130) -- line: 1224
    -- upvalues: Quick (copy)
    local v194 = p129:Fusion()

    local function landed() -- line: 1226
        -- upvalues: p129 (copy), p130 (copy)
        p129.Merging = false
        p129:Refresh()
        p129:Announce(p130)
        p129:EquipResult(p130.GUID)
    end

    if not (p129.Active and p129.AltarFolder) then
        p129.Merging = false
        p129:Refresh()
        p129:Announce(p130)
        p129:EquipResult(p130.GUID)
    else
        local function item(p131, p132) -- line: 1236
            -- upvalues: p130 (copy)
            return {
                Type = "Fish",
                Name = p130.Name,
                Data = {
                    Mutation = p131,
                    Size = p132 or 1
                }
            }
        end

        local t30 = {}

        local function take(p133, p134, p135) -- line: 1240
            -- upvalues: p129 (copy), p130 (copy), t30 (copy)
            local v195 = p129.Entries[p133]

            p129.Entries[p133] = nil
            p129.Placed[p133] = nil

            if not v195 then
                v195 = p129:NewEntry({
                    Type = "Fish",
                    Name = p130.Name,
                    Data = {
                        Mutation = p134,
                        Size = p135 or 1
                    }
                }, 6)

                if v195 then
                    v195.Model.Parent = p129.AltarFolder
                    p129:Aura(v195.Model, p134)
                    v195.Position = p129:EyeOf(p133) + Vector3.new(0, 5, 0)
                end
            end

            table.insert(t30, v195)

            return v195
        end

        local function v196() -- line: 1255
            -- upvalues: p129 (copy), p130 (copy), v194 (copy), landed (copy), take (copy), Quick (copy)
            local v197 = take("Yin", v194.Yin, p130.YinSize)
            local v198 = take("Yang", v194.Yang, p130.YangSize)
            local LastPlaced = p129.LastPlaced
            local new = Quick.new
            local t31 = {
                Parent = p129.AltarFolder
            }

            t31.Merge = if LastPlaced then p129:EyeOf(LastPlaced) + Vector3.new(0, 6.5, 0) else p129.Centre + Vector3.new(0, 6, 0)
            t31.Yin = v197
            t31.Yang = v198

            local Result = v194.Result
            local Size = p130.Size

            t31.Result = p129:NewEntry({
                Type = "Fish",
                Name = p130.Name,
                Data = {
                    Mutation = Result,
                    Size = Size or 1
                }
            }, 7)

            function t31.Aura(p136) -- line: 1265
                -- upvalues: p129 (copy), v194 (copy)
                p129:Aura(p136, v194.Result)
            end

            function t31.Sound(p137, p138, p139) -- line: 1268
                -- upvalues: p129 (copy)
                p129.Modules.Sound.Play({
                    Name = p137,
                    PlaybackSpeed = p138,
                    VolumeScale = p139
                })
            end

            function t31.DiveTarget() -- line: 1271
                -- upvalues: p129 (copy)
                return p129:HandPosition() or p129.Centre
            end

            t31.OnLanded = landed

            return new(t31)
        end

        local ok, result = pcall(v196)

        if ok then
            p129.Merging = result
            p129:Refresh()
        else
            warn(string.format("yinyang_fusion_quick_failed: %s", (tostring(result))))

            for _, v199 in ipairs(t30) do
                v199.Model:Destroy()
            end

            local YinYangMerge = p129.AltarFolder:FindFirstChild("YinYangMerge")

            if YinYangMerge then
                YinYangMerge:Destroy()
            end

            p129:ClearPlaced()
            p129.Merging = false
            p129:Refresh()
            p129:Announce(p130)
            p129:EquipResult(p130.GUID)
        end
    end
end

function t7.PlayOwn(p140, p141) -- line: 1294
    -- upvalues: Show (copy)
    p140:StopShow()

    local v200

    if p141.First and p140:CanPlayScene() then
        p140.Scene = true
        p140:Refresh()

        local t32 = {
            Payload = p141,
            Stand = p140.StandPoint,
            Centre = p140.Centre,
            Disc = p140.DiscCentre,
            Turn = p140.Turn,
            YinEye = p140.YinEye,
            YangEye = p140.YangEye,
            Times = Show.Times,
            Island = p140,
            MakeShow = function(p142) -- MakeShow | line: 1311
                -- upvalues: p140 (copy), p141 (copy)
                if not p140.Active then
                    return nil
                end

                p140:ClearPlaced()
                p140:ResetCharge()
                p140.Scene = true

                return p140:MakeShow(p141, p142)
            end,
            SetRate = function(p143) -- SetRate | line: 1320
                -- upvalues: p140 (copy)
                p140.ShowRate = p143
            end
        }

        v200 = p140.Controllers.Cutscene:PlayScene("YinYangFusion", t32)
        p140.ShowRate = 1
        p140.Scene = false
    else
        v200 = false
    end

    if not v200 then
        p140:StopShow()
        p140:PlayQuick(p141)

        return
    end

    p140:Refresh()
    p140:Announce(p141)
    p140:EquipResult(p141.GUID)
end

function t7.OnEvent(p144, p145, p146) -- line: 1338
    if p145 == "Denied" then
        if p144.Fusing then
            p144:FuseFailed(p144:Fusion().Messages[p146] or "That didn't work. Try again.")
        end
    elseif p145 == "Fused" then
        if type(p146) ~= "table" then
            return
        end

        p144.Fusing = false
        p144.FuseAt = false

        if not p144.Active then
            p144:Announce(p146)
            p144:EquipResult(p146.GUID)
        else
            task.spawn(function() -- line: 1354
                -- upvalues: p144 (copy), p146 (copy)
                p144:PlayOwn(p146)
            end)
        end
    end
end

function t7.OnPool(p147, p148) -- line: 1360
    if p147:Busy() then
        return
    end

    if p147.Placed[p148] then
        p147:TakeBack(p148)
    else
        local EquippedGUID = p147.Controllers.Backpack.EquippedGUID
        local v201 = p147:Owned(EquippedGUID)

        if not v201 or v201.Type ~= "Fish" then
            local v202 = p147:BestOwned(p148) ~= nil

            p147:Say(string.format(v202 and "Hold a %s fish in your hand first" or "You have no %s fish. Catch them during the Yin Yang event.", p148))
        else
            p147:Place(p148, EquippedGUID)
        end
    end
end

function t7.HasUnlocked(p149) -- line: 1378
    local v203 = p149.PlayerData:Get()

    if v203 then
        local v204 = p149:Fusion()
        local Stats = v203.Stats

        if type(Stats) == "table" then
            if (tonumber(Stats.YinYangFusions) or 0) > 0 then
                return true
            end

            local Mutations = Stats.Mutations

            if type(Mutations) == "table" and ((tonumber(Mutations[v204.Yin]) or 0) > 0 or (tonumber(Mutations[v204.Yang]) or 0) > 0) then
                return true
            end
        end

        local Index = v203.Index

        for _, v208 in pairs(type(Index) == "table" and Index.Fish or {}) do
            local v209 = type(v208) == "table" and v208.Mutations

            if type(v209) == "table" and (v209[v204.Yin] or v209[v204.Yang]) then
                return true
            end
        end

        for _, v210 in pairs(v203.Inventory or {}) do
            local v211 = type(v210) == "table" and v210.Data

            if type(v211) == "table" and (v211.Mutation == v204.Yin or v211.Mutation == v204.Yang) then
                return true
            end
        end
    end

    return false
end

function t7.BoatWalls(p150, p151) -- line: 1410
    local BoatCollision = p151:FindFirstChild("BoatCollision")
    local Boat_Collision_1 = BoatCollision and BoatCollision:FindFirstChild("Boat_Collision_1")

    if not Boat_Collision_1 then
        local BoatCollision = p150.Modules.World.PrefabFolder.Get("BoatCollision")

        Boat_Collision_1 = BoatCollision and BoatCollision:FindFirstChild("Boat_Collision_1")
    end

    return Boat_Collision_1 and Boat_Collision_1:FindFirstChild("YinYangIsland"), Boat_Collision_1
end

function t7.StashIsland(p152, p153) -- line: 1420
    if p152.Stashed then
        return
    end

    local YinYangIsland = p153:FindFirstChild("YinYangIsland")

    if not YinYangIsland then
        warn(string.format("yinyang_island_not_ready: %s", p153.Name))

        return
    end

    local v212, v213 = p152:BoatWalls(p153)

    p152.Stashed = {
        Island = YinYangIsland,
        Home = p153,
        Walls = v212,
        WallsHome = v213
    }
    YinYangIsland.Parent = nil

    if v212 then
        v212.Parent = nil
    end
end

function t7.RestoreIsland(p154) -- line: 1437
    local Stashed = p154.Stashed

    if not Stashed then
        return
    end

    p154.Stashed = false
    Stashed.Island.Parent = Stashed.Home

    if Stashed.Walls then
        Stashed.Walls.Parent = Stashed.WallsHome
    end
end

function t7.AnnounceIsland(p155) -- line: 1449
    -- upvalues: HideAll (copy)
    task.spawn(function() -- line: 1450
        -- upvalues: p155 (copy), HideAll (copy)
        while true do
            task.wait(1)

            local ThrowCinematic = p155.Controllers.ThrowCinematic

            if p155.Controllers.Cutscene:IsBusy() then
                continue
            end

            if ThrowCinematic and ThrowCinematic.Active then
                continue
            end

            if not HideAll.IsPushed() then
                break
            end
        end

        p155.Utils.Messaging.Notification({
            Text = "Yin Yang Island rose from the sea, left of Fern Shore.",
            Style = "Success",
            Duration = 7
        })
    end)
end

function t7.CheckUnlock(p156) -- line: 1462
    if p156.Unlocked or not p156.Stashed or not p156:HasUnlocked() then
        return
    end

    p156.Unlocked = true

    local LockedWorld = p156.LockedWorld

    p156:RestoreIsland()
    p156:AnnounceIsland()

    if LockedWorld then
        p156:Start(LockedWorld)
    end
end

function t7.Start(p157, p158) -- line: 1475
    -- upvalues: ContentProvider (copy), RunService (copy), Show (copy), t1 (copy), t2 (copy)
    p157:Stop()

    if not p157.Connected then
        p157.Connected = true
        p157:Remote():Connect(function(p159, p160) -- line: 1479
            -- upvalues: p157 (copy)
            p157:OnEvent(p159, p160)
        end)
        p157.PlayerData:OnUpdate("Inventory", function() -- line: 1482
            -- upvalues: p157 (copy)
            p157.TipDirty = true
            p157:CheckUnlock()
        end)

        for _, v214 in ipairs({ "Stats", "Index" }) do
            p157.PlayerData:OnUpdate(v214, function() -- line: 1487
                -- upvalues: p157 (copy)
                p157:CheckUnlock()
            end)
        end
    end

    if not p157.Unlocked and not p157:HasUnlocked() then
        p157:StashIsland(p158)
        p157.LockedWorld = p158

        return
    end

    p157.Unlocked = true
    p157:RestoreIsland()

    local YinYangIsland = p158:FindFirstChild("YinYangIsland")

    if not (YinYangIsland and p157:Collect(YinYangIsland)) then
        warn(string.format("yinyang_island_not_ready: %s", p158.Name))
    else
        p157.Active = true
        p157.Near = false
        p157.Running = false
        p157.Scene = false
        p157.Show = false
        p157.ShowRate = 1
        p157.AnimateIn = 0
        p157.AmbienceIn = 0
        p157.Presence = 0
        p157.YangShare = 0.5
        p157.Greeted = false
        p157.Fusing = false
        p157.FuseAt = false
        p157.ValidateIn = 0

        local Folder = Instance.new("Folder")

        Folder.Name = "YinYangAltar"
        Folder.Parent = workspace
        p157.AltarFolder = Folder
        p157.PoolPrompts = {}

        for _, v215 in ipairs(t2) do
            p157:BuildSplash(v215)
            p157:BuildLabel(v215)
            p157.PoolPrompts[v215] = p157.Modules.Interaction.Proximity.Create(function() -- line: 1526
                -- upvalues: p157 (copy), v215 (copy)
                p157:OnPool(v215)
            end, {
                Name = "YinYangPoolPrompt",
                Parent = if v215 == "Yin" then p157.YinAnchor else p157.YangAnchor,
                ActionText = string.format("Place %s Fish", v215),
                ObjectText = string.format("%s Pool", v215),
                MaxActivationDistance = p157:Fusion().PoolDistance
            })
            p157.PoolPrompts[v215].SetObjectColor(t1[v215])
        end

        p157:Refresh()

        if not p157.Preloaded then
            p157.Preloaded = true
            task.spawn(function() -- line: 1540
                -- upvalues: ContentProvider (copy), Show (copy)
                local t34 = {}

                for _, v217 in ipairs(Show.Sprites()) do
                    local Decal = Instance.new("Decal")

                    Decal.Texture = v217
                    table.insert(t34, Decal)
                end

                local function v218() -- line: 1547
                    -- upvalues: t34 (copy), ContentProvider (copy)
                    ContentProvider:PreloadAsync(t34)
                end

                local ok, result = pcall(v218)

                if not ok then
                    warn(string.format("yinyang_island_preload_failed: %s", (tostring(result))))
                end
            end)
        end

        p157.Loop = RunService.Heartbeat:Connect(function(p161) -- line: 1555
            -- upvalues: p157 (copy)
            local function v219() -- line: 1556
                -- upvalues: p161 (copy), p157 (copy)
                p157:Step(p161)
            end

            local ok, result = pcall(v219)

            if not ok then
                warn(string.format("yinyang_island_step_failed: %s", (tostring(result))))
                p157:Recover()
            end
        end)
    end
end

function t7.Recover(p162) -- line: 1566
    for _, v220 in ipairs({
            p162.Show,
            p162.Merging
        }) do
        if v220 then
            local function v221() -- line: 1569
                -- upvalues: v220 (copy)
                v220:Finish()
            end

            local ok, result = pcall(v221)

            if not ok then
                warn(string.format("yinyang_island_finish_failed: %s", (tostring(result))))
            end
        end
    end

    p162.Show = false
    p162.Running = false
    p162.Merging = false

    local function v222() -- line: 1580
        -- upvalues: p162 (copy)
        p162:Refresh()
    end

    local ok, result = pcall(v222)

    if not ok then
        warn(string.format("yinyang_island_refresh_failed: %s", (tostring(result))))
    end
end

function t7.Stop(p163) -- line: 1588
    p163.Active = false
    p163.LockedWorld = false

    if p163.Loop then
        p163.Loop:Disconnect()
        p163.Loop = false
    end

    if p163.Show then
        local function v223() -- line: 1596
            -- upvalues: p163 (copy)
            p163.Show:Finish()
        end

        local ok, result = pcall(v223)

        if not ok then
            warn(string.format("yinyang_island_finish_failed: %s", (tostring(result))))
        end
    end

    p163.Show = false
    p163.Running = false
    p163.Scene = false

    if p163.Merging then
        local function v224() -- line: 1607
            -- upvalues: p163 (copy)
            p163.Merging:Finish()
        end

        local ok, result = pcall(v224)

        if not ok then
            warn(string.format("yinyang_island_finish_failed: %s", (tostring(result))))
        end

        p163.Merging = false
    end

    p163:ClearPlaced()
    p163.Fusing = false
    p163.FuseAt = false

    if p163.Flows.Yin then
        p163:ResetCharge()
    end

    p163.DiscBoost = 1
    table.clear(p163.PoolBeams)

    if p163.PoolPrompts then
        for _, v225 in pairs(p163.PoolPrompts) do
            v225.Clear()
        end

        p163.PoolPrompts = false
    end

    table.clear(p163.Labels)
    table.clear(p163.Splashes)

    if p163.AltarFolder then
        p163.AltarFolder:Destroy()
        p163.AltarFolder = false
    end

    if p163.SeamBeams then
        p163:SetNear(false)
    end

    if p163.Grade then
        p163.Grade.Enabled = false
    end

    p163:SetBed(p163.BedYin, 0)
    p163:SetBed(p163.BedYang, 0)
end

return t7
