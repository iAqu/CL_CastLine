-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local t1 = {
    "Left",
    "Right"
}
local v1 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v2 = Color3.fromRGB(70, 70, 70)
local v3 = Color3.fromRGB(255, 205, 90)
local v4 = Color3.fromRGB(255, 240, 200)
local v5 = Color3.fromRGB(235, 180, 70)
local t2 = {
    mismatch = "Those pets don't match",
    changed = "That pet changed",
    invalid = "That pet can't be merged",
    saving = "Saving, try again in a moment"
}
local _ = {
    BeamCore = "rbxassetid://5310883966",
    BeamWisp = "rbxassetid://10171855090",
    Draw = "rbxassetid://10213978205",
    Streak = "rbxassetid://10439119562",
    Ring = "rbxassetid://10176632695",
    Glint = "rbxassetid://122774206578249",
    Glow = "rbxassetid://5076152048"
}
local t3 = {
    Active = false,
    Thread = false,
    Machine = false,
    Folder = false,
    Connected = false,
    Busy = false,
    Finish = false,
    Attachments = {},
    Prompts = {},
    Shown = {}
}

local function ease(p1, p2, p3) -- line: 82
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p3, 0, 1), p1, p2)
end

local function ghostPart(p4, p5, p6) -- line: 86
    local Part = Instance.new("Part")

    Part.Name = p4
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CFrame = p6
    Part.Parent = p5

    return Part
end

local function emitter(p7, p8) -- line: 100
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Enabled = false
    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0

    for v6, v7 in pairs(p8) do
        ParticleEmitter[v6] = v7
    end

    ParticleEmitter.Parent = p7

    return ParticleEmitter
end

function t3.Remote(p9) -- line: 113
    return p9.Events.Client("StarMerge")
end

function t3.Inventory(p10) -- line: 117
    return p10.UI:Get("Inventory")
end

function t3.On(p11, p12) -- line: 122
    local v8 = p11.Shown[p12]

    return v8 and v8.GUID or nil
end

function t3.Front(p13) -- line: 128
    local v9 = p13.Machine and p13.Machine:FindFirstChild("Deck")
    local FrameFront = v9 and v9:FindFirstChild("FrameFront")
    local FrameBack = v9 and v9:FindFirstChild("FrameBack")

    if FrameFront and FrameBack then
        local v11 = (FrameFront.Position - FrameBack.Position) * Vector3.new(1, 0, 1)

        if v11.Magnitude > 0.01 then
            return v11.Unit
        end
    end

    return (Vector3.new(0, 0, -1))
end

function t3.BuildPet(p14, p15) -- line: 142
    local Pet = p14.Content.Item.Pet
    local v12 = Pet.Items[p15.Name]

    local function v13() -- line: 145
        -- upvalues: p15 (copy), Pet (copy)
        return Pet:GetInstance({
            Name = p15.Name,
            Data = {
                Shiny = Pet:IsShiny(p15)
            }
        })
    end

    local ok, result = pcall(v13)

    if not (v12 and ok and result) then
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
        elseif descendant:IsA("BillboardGui") then
            descendant:Destroy()
        elseif descendant:IsA("ProximityPrompt") then
            descendant:Destroy()
        end
    end

    local _, BoundingBox = result:GetBoundingBox()
    local v14 = math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z)
    local v15 = p14.Config.PetConfig.LevelOf(p15)

    if v14 > 0 then
        result:ScaleTo(result:GetScale() * p14.Config.PetConfig.SizeOf(v12, v15) / v14)
    end

    return result
end

function t3.FootOf(_, p17) -- line: 171
    local Pivot = p17:GetPivot()

    p17:PivotTo(CFrame.new(Pivot.Position))

    local BoundingBox, BoundingBox2 = p17:GetBoundingBox()
    local v17 = CFrame.new(BoundingBox.Position - Vector3.new(0, BoundingBox2.Y / 2, 0))
    local v18 = CFrame.new(Pivot.Position):ToObjectSpace(v17)

    p17:PivotTo(Pivot)

    return CFrame.new(v18.Position)
end

function t3.StandAt(p18, p19, p20, p21, p22, p23) -- line: 183
    local v19 = CFrame.lookAt(p22, p22 + p18:Front()) * CFrame.Angles(0, p23 or 0, 0)
    local v20 = p19:GetScale() / p21

    p19:PivotTo(v19 * CFrame.new(-p20.Position * v20))
end

function t3.PlayIdle(p24, p25, p26) -- line: 189
    local v21 = p24.Config.PetConfig.Animations[p26]
    local v22 = p25:FindFirstChildWhichIsA("AnimationController", true)
    local Animator = v22 and v22:FindFirstChildWhichIsA("Animator")

    if not (v21 and v21.Idle and Animator) then
        return
    end

    local function v23() -- line: 196
        -- upvalues: v21 (copy), Animator (copy)
        local Animation = Instance.new("Animation")

        Animation.AnimationId = v21.Idle

        local track = Animator:LoadAnimation(Animation)

        track.Looped = true
        track:Play(0)
    end

    pcall(v23)
end

function t3.Fade(_, p28, p29, p30) -- line: 205
    -- upvalues: TweenService (copy), v1 (copy)
    for _, descendant in ipairs(p28:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
            local v24 = if p30 then 0.3 else descendant.Transparency

            if p29 then
                descendant.Transparency = 1
                TweenService:Create(descendant, v1, {
                    Transparency = v24
                }):Play()
            else
                TweenService:Create(descendant, v1, {
                    Transparency = 1
                }):Play()
            end
        end
    end
end

function t3.Unshow(p31, p32) -- line: 219
    -- upvalues: v1 (copy)
    if not p32 then
        return
    end

    p31:Fade(p32, false)
    task.delay(v1.Time, function() -- line: 224
        -- upvalues: p32 (copy)
        p32:Destroy()
    end)
end

function t3.Display(p33, p34, p35, p36) -- line: 229
    -- upvalues: v2 (copy)
    local v25 = p33:BuildPet(p35)

    if not v25 then
        return nil
    end

    if p36 then
        for _, descendant in ipairs(v25:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Color = v2
                descendant.Material = Enum.Material.SmoothPlastic

                if descendant:IsA("MeshPart") then
                    descendant.TextureID = ""
                end
            elseif descendant:IsA("SurfaceAppearance") then
                descendant:Destroy()
            end
        end
    end

    p33:StandAt(v25, p33:FootOf(v25), v25:GetScale(), p33.Attachments[p34].WorldPosition)

    if p36 then
        local _, BoundingBox = v25:GetBoundingBox()
        local BillboardGui = Instance.new("BillboardGui")

        BillboardGui.Name = "Question"
        BillboardGui.Size = UDim2.fromScale(1.6, 1.6)
        BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, BoundingBox.Y * 0.5 + 1, 0)
        BillboardGui.LightInfluence = 0
        BillboardGui.Adornee = v25.PrimaryPart

        local TextLabel = Instance.new("TextLabel")

        TextLabel.BackgroundTransparency = 1
        TextLabel.Size = UDim2.fromScale(1, 1)
        TextLabel.Text = "?"
        TextLabel.TextScaled = true
        TextLabel.TextColor3 = Color3.new(1, 1, 1)
        TextLabel.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json")

        local UIStroke = Instance.new("UIStroke")

        UIStroke.Color = Color3.fromRGB(82, 53, 30)
        UIStroke.Thickness = 2
        UIStroke.Parent = TextLabel
        TextLabel.Parent = BillboardGui
        BillboardGui.Parent = v25
    else
        p33:PlayIdle(v25, p35.Name)
    end

    v25.Parent = p33.Folder
    p33:Fade(v25, true, p36)

    return v25
end

function t3.ClearGhost(p37, p38) -- line: 278
    local v27 = p37.Shown[p38]

    if v27 and v27.Ghost then
        p37:Unshow(v27.Model)
        p37.Shown[p38] = nil
    end
end

function t3.Show(p39, p40, p41) -- line: 286
    local v28 = (p39.PlayerData:Get().Inventory or {})[p41]

    if type(v28) ~= "table" then
        return
    end

    p39:ClearGhost(p40)

    local v29 = p39.Shown[p40]

    if v29 then
        p39:Unshow(v29.Model)
    end

    local v30 = p39:Display(p40, v28, false)

    if not v30 then
        return
    end

    p39.Shown[p40] = {
        Ghost = false,
        GUID = p41,
        Model = v30
    }

    local v31 = if p40 == "Left" then "Right" else "Left"

    if not p39.Shown[v31] then
        local v32 = p39:Display(v31, v28, true)

        if v32 then
            p39.Shown[v31] = {
                GUID = nil,
                Ghost = true,
                Model = v32
            }
        end
    end
end

function t3.Hide(p42, p43) -- line: 310
    local v33 = p42.Shown[p43]

    p42.Shown[p43] = nil

    if v33 then
        p42:Unshow(v33.Model)
    end

    local v34 = if p43 == "Left" then "Right" else "Left"
    local v35 = p42.Shown[v34]

    if v35 and v35.Ghost then
        p42:ClearGhost(v34)
    elseif v35 then
        local v36 = (p42.PlayerData:Get().Inventory or {})[v35.GUID]
        local v37 = v36 and p42:Display(p43, v36, true)

        if v37 then
            p42.Shown[p43] = {
                GUID = nil,
                Ghost = true,
                Model = v37
            }
        end
    end
end

function t3.HideAll(p44) -- line: 329
    -- upvalues: t1 (copy)
    for _, v38 in ipairs(t1) do
        local v39 = p44.Shown[v38]

        p44.Shown[v38] = nil

        if v39 then
            p44:Unshow(v39.Model)
        end
    end
end

function t3.UpdatePrompts(p45) -- line: 339
    -- upvalues: t1 (copy)
    for _, v40 in ipairs(t1) do
        local v41 = p45.Prompts[v40]

        if v41 and v41.Instance then
            v41.Instance.ActionText = p45:On(v40) and "Remove" or "Add Pet"
        end
    end
end

function t3.Refusal(p46, p47, p48, p49) -- line: 349
    local Pet = p46.Content.Item.Pet
    local PetConfig = p46.Config.PetConfig

    if type(p48) ~= "table" or p48.Type ~= "Pet" or not Pet.Items[p48.Name] then
        return "Pick a pet"
    end

    if PetConfig.StarsOf(p48) >= PetConfig.Stars.Max then
        return "This pet has max stars"
    end

    local Data = p48.Data

    if type(Data) == "table" and type(Data.HideTags) == "table" and next(Data.HideTags) then
        return "That pet is still hatching"
    end

    local v42 = p46:On(if p47 == "Left" then "Right" else "Left")

    if v42 == p49 then
        return "That pet is already on the machine"
    end

    local v43 = v42 and (p46.PlayerData:Get().Inventory or {})[v42]

    return if v43 and (v43.Name ~= p48.Name or Pet:IsShiny(v43) ~= Pet:IsShiny(p48) or PetConfig.StarsOf(v43) ~= PetConfig.StarsOf(p48)) then "Needs the same pet with the same stars" else nil
end

function t3.OnPrompt(p50, p51) -- line: 373
    if p50.Busy or not p50:AtHome() then
        return
    end

    if p50:On(p51) then
        p50:Remote():Fire(true, "Remove", p51)
    else
        local v44 = p50:Inventory()

        if v44 then
            v44:StartPick({
                Tab = "Pets",
                Text = "Pick a pet to merge",
                Verb = "Merge",
                Check = function(p52, p53) -- Check | line: 389
                    -- upvalues: p50 (copy), p51 (copy)
                    return p50:Refusal(p51, p52, p53)
                end,
                OnPick = function(p54) -- OnPick | line: 392
                    -- upvalues: p50 (copy), p51 (copy)
                    p50:Remote():Fire(true, "Add", p51, p54)
                end
            })
        end
    end
end

function t3.OnEvent(p55, p56, p57, p58) -- line: 398
    -- upvalues: t2 (copy)
    if p56 == "Added" then
        p55:Show(p57, p58)
        p55.Modules.Sound.Play({
            Name = "BubblePop",
            Parent = p55.Folder:FindFirstChild(p57 .. "Prompt")
        })
    elseif p56 == "Removed" then
        p55:Hide(p57)
    elseif p56 == "Reset" then
        p55:HideAll()
    elseif p56 == "Rejected" then
        if p57 ~= "invalid" and p57 ~= "mismatch" then
            p55:HideAll()
            p55:Remote():Fire(true, "Reset")
        end

        p55.Utils.Messaging.Notification({
            Style = "Error",
            Duration = 3,
            Text = t2[p57] or "That pet can't be merged"
        })
    elseif p56 == "Merged" then
        task.spawn(function() -- line: 414
            -- upvalues: p55 (copy), p57 (copy), p58 (copy)
            p55:PlayMerge(p57, p58)
        end)
    end

    p55:UpdatePrompts()
end

function t3.Spinner(_, p60) -- line: 423
    local StarCore = p60:FindFirstChild("StarCore")

    if not (StarCore and StarCore:IsA("BasePart")) then
        return nil
    end

    local v45 = CFrame.new(StarCore.Position)
    local _CFrame = StarCore.CFrame
    local t5 = {}
    local t6 = {}
    local t7 = {}

    for _, descendant in ipairs(p60:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name:find("^Ring") or descendant.Name:find("^Star") or descendant.Name:find("^Spike")) then
            table.insert(t5, descendant)

            local v46 = not descendant.Name:find("^Ring")

            t7[#t5] = v46
            t6[#t5] = if v46 then _CFrame:ToObjectSpace(descendant.CFrame) else v45:ToObjectSpace(descendant.CFrame)
        end
    end

    local v49 = v45:ToObjectSpace(_CFrame)

    return t5, function(p61, p62) -- at | line: 440
        -- upvalues: v45 (copy), t5 (copy), t6 (copy), t7 (copy), v49 (copy)
        local v50 = v45 * CFrame.Angles(0, p61, 0)
        local v51 = v50 * v49 * CFrame.Angles(0, 0, p62)
        local v52 = table.create(#t5)

        for i = 1, #t5 do
            v52[i] = (if t7[i] then v51 else v50) * t6[i]
        end

        return v52
    end, StarCore
end

function t3.StarThread(_, p64, p65, p66, p67) -- line: 453
    -- upvalues: v3 (copy), v4 (copy)
    local t8 = {}

    for _, v53 in ipairs({
            {
                Texture = "rbxassetid://5310883966",
                Width = 0.35,
                Peak = 0.25,
                Speed = 2.2
            },
            {
                Texture = "rbxassetid://10171855090",
                Width = 1.1,
                Peak = 0.65,
                Speed = -1.2
            }
        }) do
        local Beam = Instance.new("Beam")

        Beam.Attachment0 = p64
        Beam.Attachment1 = p65
        Beam.Texture = v53.Texture
        Beam.TextureMode = Enum.TextureMode.Wrap
        Beam.TextureLength = 3
        Beam.TextureSpeed = v53.Speed
        Beam.Width0 = v53.Width
        Beam.Width1 = v53.Width * 0.45
        Beam.CurveSize0 = p67 * (2 + math.random() * 1.5)
        Beam.CurveSize1 = -p67 * (1 + math.random())
        Beam.FaceCamera = true
        Beam.LightEmission = 1
        Beam.LightInfluence = 0
        Beam.Color = ColorSequence.new(v3, v4)
        Beam.Transparency = NumberSequence.new(1)
        Beam.Segments = 20
        Beam.Parent = p66
        table.insert(t8, {
            Beam = Beam,
            Peak = v53.Peak
        })
    end

    return t8
end

local function setBeams(p68, p69) -- line: 482
    for _, v54 in ipairs(p68) do
        local v55 = 1 - (1 - v54.Peak) * p69

        v54.Beam.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, (math.min(1, v55 + 0.15))),
            NumberSequenceKeypoint.new(0.5, v55),
            NumberSequenceKeypoint.new(1, (math.min(1, v55 + 0.1)))
        })
    end
end

function t3.Trail(_, p71) -- line: 494
    -- upvalues: v3 (copy), v4 (copy)
    local v60 = p71.PrimaryPart or p71:FindFirstChildWhichIsA("BasePart", true)

    if not v60 then
        return nil, nil
    end

    local _, BoundingBox = p71:GetBoundingBox()
    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, BoundingBox.Y * 0.3, 0)
    Attachment.Parent = v60

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, -BoundingBox.Y * 0.3, 0)
    Attachment2.Parent = v60

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.Lifetime = 0.45
    Trail.LightEmission = 1
    Trail.LightInfluence = 0
    Trail.FaceCamera = true
    Trail.Color = ColorSequence.new(v4, v3)
    Trail.Transparency = NumberSequence.new(0.25, 1)
    Trail.WidthScale = NumberSequence.new(1, 0)
    Trail.Parent = v60

    return Attachment, Attachment2
end

function t3.FlyStar(p72, p73, p74, p75, p76) -- line: 521
    -- upvalues: RunService (copy), TweenService (copy), v3 (copy)
    local v63 = CFrame.new(p74)
    local Part = Instance.new("Part")

    Part.Name = "FlyingStar"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CFrame = v63
    Part.Parent = p73

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local t10 = {
        Texture = "rbxassetid://122774206578249",
        Color = ColorSequence.new(v3),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.35),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new(0.2, 1),
        Lifetime = NumberRange.new(0.25, 0.4),
        Speed = NumberRange.new(0.5, 1.5),
        SpreadAngle = Vector2.new(180, 180),
        RotSpeed = NumberRange.new(-90, 90),
        Rotation = NumberRange.new(0, 360)
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Enabled = false
    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0

    for v64, v65 in pairs(t10) do
        ParticleEmitter[v64] = v65
    end

    ParticleEmitter.Parent = Attachment
    ParticleEmitter.Rate = 45
    ParticleEmitter.Enabled = true

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Size = UDim2.fromScale(1.1, 1.1)
    BillboardGui.LightInfluence = 0
    BillboardGui.AlwaysOnTop = false

    local TextLabel = Instance.new("TextLabel")

    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.TextScaled = true
    TextLabel.Text = p72.Utils.Stars.GLYPH
    TextLabel.TextColor3 = p72.Utils.Stars.COLOR
    TextLabel.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json")

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = Color3.fromRGB(82, 53, 30)
    UIStroke.Thickness = 1.5
    UIStroke.Parent = TextLabel
    TextLabel.Parent = BillboardGui
    BillboardGui.Parent = Attachment

    local elapsed = os.clock()
    local connection

    connection = RunService.RenderStepped:Connect(function() -- line: 557
        -- upvalues: p74 (copy), p75 (copy), p76 (copy), Part (copy), ParticleEmitter (copy), BillboardGui (copy), elapsed (copy), connection (ref), TweenService (copy)
        local v67 = math.clamp((os.clock() - elapsed) / 0.55, 0, 1)
        local Quad = Enum.EasingStyle.Quad
        local InOut = Enum.EasingDirection.InOut
        local Value = TweenService:GetValue(math.clamp(v67, 0, 1), Quad, InOut)
        local v68 = p75()
        local v69 = (p74 + v68) / 2 + Vector3.new(0, 3, 0)
        local v70 = p74:Lerp(v69, Value):Lerp(v69:Lerp(v68, Value), Value)

        Part.CFrame = CFrame.new(v70)

        if not (v67 >= 1) and Part.Parent then
            return
        end

        connection:Disconnect()
        ParticleEmitter.Enabled = false
        BillboardGui:Destroy()
        task.delay(0.4, function() -- line: 568
            -- upvalues: Part (copy)
            Part:Destroy()
        end)
        p76()
    end)
end

function t3.Release(_, p78, p79, p80) -- line: 578
    -- upvalues: v3 (copy), v4 (copy)
    local v71 = CFrame.new(p79)
    local Part = Instance.new("Part")

    Part.Name = "Release"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CFrame = v71
    Part.Parent = p78

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local v72 = CFrame.new(p79.X, p80 + 0.15, p79.Z)
    local Part2 = Instance.new("Part")

    Part2.Name = "Shockwave"
    Part2.Size = Vector3.new(0.2, 0.2, 0.2)
    Part2.Transparency = 1
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CFrame = v72
    Part2.Parent = p78

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Parent = Part2

    local t11 = {
        Texture = "rbxassetid://10439119562",
        Drag = 3,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Rotation = NumberRange.new(90),
        Squash = NumberSequence.new(1.6),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(14, 14),
        Speed = NumberRange.new(18, 34),
        Lifetime = NumberRange.new(0.4, 0.75),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.55, 0.2),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Color = ColorSequence.new(v4, v3),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1),
            NumberSequenceKeypoint.new(1, 1)
        })
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Enabled = false
    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0

    for v73, v74 in pairs(t11) do
        ParticleEmitter[v73] = v74
    end

    ParticleEmitter.Parent = Attachment

    local t12 = {
        Texture = "rbxassetid://10176632695",
        ZOffset = 0.2,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.zero,
        Speed = NumberRange.new(0.05),
        Lifetime = NumberRange.new(0.55),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(1, 11)
        }),
        Color = ColorSequence.new(v3),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.25),
            NumberSequenceKeypoint.new(1, 1)
        })
    }
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Enabled = false
    ParticleEmitter2.Rate = 0
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0

    for v75, v76 in pairs(t12) do
        ParticleEmitter2[v75] = v76
    end

    ParticleEmitter2.Parent = Attachment2

    local clone = ParticleEmitter2:Clone()

    clone.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.6),
        NumberSequenceKeypoint.new(1, 6.5)
    })
    clone.Lifetime = NumberRange.new(0.45)
    clone.Parent = Attachment2

    local t13 = {
        Texture = "rbxassetid://122774206578249",
        Acceleration = Vector3.new(0, -10, 0),
        Drag = 1.5,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(70, 70),
        Speed = NumberRange.new(6, 12),
        Lifetime = NumberRange.new(1, 1.6),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.45, 0.15),
            NumberSequenceKeypoint.new(0.8, 0.3),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-60, 60),
        Color = ColorSequence.new(v3, v4),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.7, 0.3),
            NumberSequenceKeypoint.new(1, 1)
        })
    }
    local ParticleEmitter3 = Instance.new("ParticleEmitter")

    ParticleEmitter3.Enabled = false
    ParticleEmitter3.Rate = 0
    ParticleEmitter3.LightEmission = 1
    ParticleEmitter3.LightInfluence = 0

    for v77, v78 in pairs(t13) do
        ParticleEmitter3[v77] = v78
    end

    ParticleEmitter3.Parent = Attachment

    local t14 = {
        Texture = "rbxassetid://5076152048",
        ZOffset = 1,
        Speed = NumberRange.new(0),
        Lifetime = NumberRange.new(0.35),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.25, 9),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Color = ColorSequence.new(v4),
        Transparency = NumberSequence.new(0.2)
    }
    local ParticleEmitter4 = Instance.new("ParticleEmitter")

    ParticleEmitter4.Enabled = false
    ParticleEmitter4.Rate = 0
    ParticleEmitter4.LightEmission = 1
    ParticleEmitter4.LightInfluence = 0

    for v79, v80 in pairs(t14) do
        ParticleEmitter4[v79] = v80
    end

    ParticleEmitter4.Parent = Attachment
    ParticleEmitter:Emit(22)
    ParticleEmitter3:Emit(10)
    ParticleEmitter4:Emit(1)
    ParticleEmitter2:Emit(1)
    task.delay(0.08, function() -- line: 643
        -- upvalues: clone (copy)
        clone:Emit(1)
    end)
    task.delay(2, function() -- line: 646
        -- upvalues: Part (copy), Part2 (copy)
        Part:Destroy()
        Part2:Destroy()
    end)
end

function t3.StarTag(p81, p82, p83, p84, p85) -- line: 655
    -- upvalues: TweenService (copy), v3 (copy)
    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "StarTag"
    BillboardGui.Size = UDim2.fromScale(p85 * 1.1 + 0.6, 1.7000000000000002)
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, p84, 0)
    BillboardGui.LightInfluence = 0
    BillboardGui.Adornee = p83
    BillboardGui.ClipsDescendants = false

    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.Name = "Glow"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = "rbxassetid://5076152048"
    ImageLabel.ImageColor3 = v3
    ImageLabel.ImageTransparency = 1
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel.Size = UDim2.fromScale(1.5, 2.2)
    ImageLabel.ZIndex = 1
    ImageLabel.Parent = BillboardGui

    local Frame = Instance.new("Frame")

    Frame.Name = "Row"
    Frame.BackgroundTransparency = 1
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.ZIndex = 2
    Frame.Parent = BillboardGui

    local UIListLayout = Instance.new("UIListLayout")

    UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = Frame

    local t15 = {}

    for i = 1, p85 do
        local Frame2 = Instance.new("Frame")

        Frame2.Name = "Slot" .. i
        Frame2.LayoutOrder = i
        Frame2.BackgroundTransparency = 1
        Frame2.Size = UDim2.fromScale(1 / (p85 + 0.5454545454545454), 1)
        Frame2.Parent = Frame

        local TextLabel = Instance.new("TextLabel")

        TextLabel.Name = "Star"
        TextLabel.BackgroundTransparency = 1
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        TextLabel.Position = UDim2.fromScale(0.5, 0.5)
        TextLabel.Size = UDim2.fromScale(0, 0)
        TextLabel.Text = p81.Utils.Stars.GLYPH
        TextLabel.TextScaled = true
        TextLabel.TextColor3 = Color3.new(1, 1, 1)
        TextLabel.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json")
        TextLabel.ZIndex = 3

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Rotation = 25
        UIGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 170, 30)),
            ColorSequenceKeypoint.new(0.42, Color3.fromRGB(255, 215, 0)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 252, 225)),
            ColorSequenceKeypoint.new(0.58, Color3.fromRGB(255, 215, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 170, 30))
        })
        UIGradient.Parent = TextLabel

        local UIStroke = Instance.new("UIStroke")

        UIStroke.Color = Color3.fromRGB(82, 53, 30)
        UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
        UIStroke.Thickness = 0.05
        UIStroke.Parent = TextLabel
        TextLabel.Parent = Frame2
        table.insert(t15, {
            PoppedAt = nil,
            Big = false,
            Label = TextLabel,
            Gradient = UIGradient,
            Stroke = UIStroke,
            Phase = (i - 1) * 0.18
        })
    end

    BillboardGui.Parent = p82

    local t17 = {
        Fading = nil,
        Gui = BillboardGui,
        Glow = ImageLabel,
        Stars = t15
    }

    function t17.Pop(p86, p87) -- line: 729
        -- upvalues: t15 (copy)
        local v81 = t15[p86]

        if v81 then
            v81.PoppedAt = os.clock()
            v81.Big = p87
        end
    end

    function t17.Step(p88) -- line: 737
        -- upvalues: ImageLabel (copy), t15 (copy), t17 (copy), TweenService (copy)
        local v82 = false

        for _, v83 in ipairs(t15) do
            if v83.PoppedAt then
                local v84 = p88 - v83.PoppedAt
                local v85 = if v83.Big then 1.7 else 1.25
                local Back = Enum.EasingStyle.Back
                local Out = Enum.EasingDirection.Out
                local Value = TweenService:GetValue(math.clamp(v84 / 0.35, 0, 1), Back, Out)
                local Quad = Enum.EasingStyle.Quad
                local Out2 = Enum.EasingDirection.Out
                local Value2 = TweenService:GetValue(math.clamp((v84 - 0.35) / 0.3, 0, 1), Quad, Out2)
                local v88 = Value * (v85 + (1 - v85) * Value2)

                v83.Label.Size = UDim2.fromScale(v88, v88)
                v83.Label.Rotation = (1 - Value) * -40 + math.sin(p88 * 2.2 + v83.Phase * 6) * 5
                v82 = true
                v83.Gradient.Offset = Vector2.new((p88 * 0.6 + v83.Phase) % 1.6 - 0.8, 0)
            end
        end

        if v82 then
            local v92 = math.sin(p88 * 3) * 0.12 + 0.45

            ImageLabel.ImageTransparency = if t17.Fading then 1 else v92
        end

        if t17.Fading then
            local v94 = math.clamp((p88 - t17.Fading) / 0.3, 0, 1)

            for _, v95 in ipairs(t15) do
                v95.Label.TextTransparency = v94
                v95.Stroke.Transparency = v94
            end
        end
    end

    function t17.Fade() -- line: 764
        -- upvalues: t17 (copy)
        t17.Fading = os.clock()
    end

    return t17
end

function t3.MergedQuietly(p89, p90) -- line: 772
    local v96 = type(p90) == "table"
    local v97 = if v96 then type(p90.Name) == "string" else nil

    if v96 and v97 then
        p89.Utils.Messaging.Notification({
            Style = "Success",
            Duration = 5,
            Text = string.format("Pets merged! <font color=\"#FFC800\">%s</font> is now %s (Lv %d)", p90.Name, string.rep("★", tonumber(p90.Stars) or 1), tonumber(p90.Level) or 1)
        })
    end
end

function t3.PlayMerge(p91, _, p93) -- line: 783
    -- upvalues: RunService (copy), TweenService (copy), t1 (copy), v3 (copy), v4 (copy), v5 (copy), setBeams (copy)
    local v99 = true

    if p91.Busy then
    elseif p91.Machine and p91.Attachments.Middle then
        p91.Busy = true

        local v100 = p91:Inventory()

        if v100 then
            v100:EndPick()
        end

        v99 = false
    end

    if v99 then
        p91:HideAll()
        p91:MergedQuietly(p93)

        return
    end

    local Machine = p91.Machine
    local WorldPosition = p91.Attachments.Middle.WorldPosition
    local Folder = Instance.new("Folder")

    Folder.Name = "Merge"
    Folder.Parent = p91.Folder

    local Pet = p91.Content.Item.Pet
    local Stars = if p93 then p93.Stars else nil

    if not p93 or not Stars then
        Stars = 1
    end

    local v101 = math.max(Stars, 1)
    local t19 = {}

    for v102, v103 in ipairs(t1) do
        local v104 = p91.Shown[v103]

        p91.Shown[v103] = nil

        if v104 and v104.Model then
            local Model = v104.Model
            local Pivot = Model:GetPivot()
            local v105 = (Pivot.Position - WorldPosition) * Vector3.new(1, 0, 1)
            local Highlight = Instance.new("Highlight")

            Highlight.FillTransparency = 1
            Highlight.OutlineColor = v3
            Highlight.OutlineTransparency = 1
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
            Highlight.Parent = Model

            local Attachment = Instance.new("Attachment")

            Attachment.Parent = Model.PrimaryPart or Model:FindFirstChildWhichIsA("BasePart", true)
            table.insert(t19, {
                Model = Model,
                Side = v103,
                From = Pivot,
                Scale = Model:GetScale(),
                Angle = math.atan2(v105.Z, v105.X),
                Radius = v105.Magnitude,
                Highlight = Highlight,
                Target = Attachment,
                Sign = v102 == 1 and 1 or -1
            })
        end
    end

    local t21 = {}
    local t22 = {}

    for v106, v107 in ipairs({ "StarLeft", "StarRight" }) do
        local v108 = Machine:FindFirstChild(v107)
        local v109, v110, v111

        if v108 then
            v109, v110, v111 = p91:Spinner(v108)
        end

        if v109 then
            table.insert(t21, {
                Parts = v109,
                At = v110,
                Home = v110(0, 0),
                Core = v111
            })

            local v112 = t19[v106]

            if v112 and v111 then
                local Attachment = Instance.new("Attachment")

                Attachment.Name = "ThreadSource"
                Attachment.Parent = v111
                table.insert(t22, {
                    Beams = p91:StarThread(Attachment, v112.Target, Folder, v112.Sign),
                    Source = Attachment
                })
            end
        end
    end

    local Stage = Machine:FindFirstChild("Stage")
    local t25 = {}
    local GlowRing = Stage and Stage:FindFirstChild("GlowRing")
    local v113 = WorldPosition.Y

    if Stage then
        local Center = Stage:FindFirstChild("Center")

        if Center and Center:IsA("BasePart") then
            v113 = Center.Position.Y + Center.Size.X / 2
        end

        for _, child in ipairs(Stage:GetChildren()) do
            if child:IsA("BasePart") and (child.Name == "Point" or child.Name == "PointTip") then
                table.insert(t25, {
                    Part = child,
                    Normal = child.Color,
                    LightAt = 0.2 + math.random() * 1.1
                })
            end
        end
    end

    local v114 = CFrame.new(WorldPosition + Vector3.new(0, 2.2, 0))
    local Part = Instance.new("Part")

    Part.Name = "Draw"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CFrame = v114
    Part.Parent = Folder

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local t27 = {
        Texture = "rbxassetid://10213978205",
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Rotation = NumberRange.new(90),
        SpreadAngle = Vector2.new(180, 180),
        Speed = NumberRange.new(-9, -6),
        Lifetime = NumberRange.new(0.45, 0.6),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.5, 0.2),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Color = ColorSequence.new(v3, v4),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.3, 0.45),
            NumberSequenceKeypoint.new(1, 1)
        })
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Enabled = false
    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0

    for v115, v116 in pairs(t27) do
        ParticleEmitter[v115] = v116
    end

    ParticleEmitter.Parent = Attachment
    ParticleEmitter.Rate = 18

    local v117 = false
    local v118
    local v119 = CFrame.identity
    local n1 = 1
    local n2 = 1
    local Highlight, v120, v121, elapsed
    local elapsed2 = os.clock()
    local connection

    local function restore() -- line: 894
        -- upvalues: t21 (copy), t22 (copy), t25 (copy)
        for _, v122 in ipairs(t21) do
            workspace:BulkMoveTo(v122.Parts, v122.Home, Enum.BulkMoveMode.FireCFrameChanged)
        end

        for _, v123 in ipairs(t25) do
            v123.Part.Color = v123.Normal
        end

        for _, v124 in ipairs(t22) do
            v124.Source:Destroy()
        end
    end

    local function finish() -- line: 906
        -- upvalues: p91 (copy), Folder (copy), v118 (ref), connection (ref), restore (copy)
        connection:Disconnect()
        p91.Finish = false
        restore()

        if v118 and v118.Parent then
            p91:Fade(v118, false)
        end

        task.delay(0.6, function() -- line: 913
            -- upvalues: Folder (copy)
            Folder:Destroy()
        end)
        p91.Busy = false
        p91:HideAll()
        p91:UpdatePrompts()
    end

    local function absorb(p94) -- line: 922
        -- upvalues: Folder (copy), v3 (copy), v4 (copy)
        local v126 = CFrame.new(p94)
        local Part = Instance.new("Part")

        Part.Name = "Absorb"
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.Transparency = 1
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CFrame = v126
        Part.Parent = Folder

        local Attachment = Instance.new("Attachment")

        Attachment.Parent = Part

        local t28 = {
            Texture = "rbxassetid://122774206578249",
            Drag = 3,
            SpreadAngle = Vector2.new(180, 180),
            Speed = NumberRange.new(3, 7),
            Lifetime = NumberRange.new(0.35, 0.6),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.4, 0.15),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-90, 90),
            Color = ColorSequence.new(v3, v4),
            Transparency = NumberSequence.new(0.15, 1)
        }
        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Enabled = false
        ParticleEmitter.Rate = 0
        ParticleEmitter.LightEmission = 1
        ParticleEmitter.LightInfluence = 0

        for v127, v128 in pairs(t28) do
            ParticleEmitter[v127] = v128
        end

        ParticleEmitter.Parent = Attachment

        local t29 = {
            Texture = "rbxassetid://5076152048",
            Speed = NumberRange.new(0),
            Lifetime = NumberRange.new(0.25),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.3, 4),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Color = ColorSequence.new(v4),
            Transparency = NumberSequence.new(0.35)
        }
        local ParticleEmitter2 = Instance.new("ParticleEmitter")

        ParticleEmitter2.Enabled = false
        ParticleEmitter2.Rate = 0
        ParticleEmitter2.LightEmission = 1
        ParticleEmitter2.LightInfluence = 0

        for v129, v130 in pairs(t29) do
            ParticleEmitter2[v129] = v130
        end

        ParticleEmitter2.Parent = Attachment
        ParticleEmitter:Emit(9)
        ParticleEmitter2:Emit(1)
    end

    local function rootPosition() -- line: 950
        local Character = game:GetService("Players").LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        return HumanoidRootPart and HumanoidRootPart.Position or nil
    end

    local function reveal() -- line: 956
        -- upvalues: p91 (copy), p93 (copy), Folder (copy), Pet (copy), v101 (copy), v118 (ref), v119 (ref), n1 (ref), n2 (ref), Highlight (ref), v120 (ref), v3 (copy)
        if p93 and p93.Name and Pet.Items[p93.Name] then
            local v131 = p91:BuildPet({
                Name = p93.Name,
                Data = {
                    Shiny = p93.Shiny,
                    Level = p93.Level
                }
            })

            if not v131 then
                return
            end

            n2 = v131:GetScale()
            v119 = p91:FootOf(v131)
            n1 = n2

            local _, BoundingBox = v131:GetBoundingBox()

            v131:ScaleTo(n2 * 0.05)
            Highlight = Instance.new("Highlight")

            local Highlight2 = Highlight

            Highlight2.FillColor = Color3.new(1, 1, 1)
            Highlight.FillTransparency = 0
            Highlight.OutlineColor = v3
            Highlight.OutlineTransparency = 0.3

            local Highlight3 = Highlight

            Highlight3.DepthMode = Enum.HighlightDepthMode.Occluded
            Highlight.Parent = v131
            v131.Parent = Folder
            p91:PlayIdle(v131, p93.Name)
            v118 = v131

            local v132 = v131.PrimaryPart or v131:FindFirstChildWhichIsA("BasePart", true)

            if v132 then
                v120 = p91:StarTag(Folder, v132, BoundingBox.Y * 0.5 + 1.4, v101)

                for i = 1, v101 - 1 do
                    task.delay((i - 1) * 0.22 + 0.45, function() -- line: 984
                        -- upvalues: i (copy), v120 (ref)
                        v120.Pop(i, false)
                    end)
                end
            end
        end
    end

    local function headPosition() -- line: 991
        -- upvalues: WorldPosition (copy), v120 (ref)
        if v120 and v120.Gui.Adornee and v120.Gui.Adornee.Parent then
            return v120.Gui.Adornee.Position + v120.Gui.StudsOffsetWorldSpace
        end

        return WorldPosition + Vector3.new(0, 4.7, 0)
    end

    local function release() -- line: 998
        -- upvalues: p91 (copy), WorldPosition (copy), Folder (copy), v101 (copy), t19 (copy), t21 (copy), t22 (copy), v113 (ref), Part (copy), ParticleEmitter (copy), v117 (ref), v120 (ref), absorb (copy), reveal (copy), headPosition (copy), GlowRing (copy), TweenService (copy), v5 (copy)
        v117 = true
        ParticleEmitter.Enabled = false

        for _, v133 in ipairs(t22) do
            for _, v134 in ipairs(v133.Beams) do
                TweenService:Create(v134.Beam, TweenInfo.new(0.15), {
                    Width0 = 0,
                    Width1 = 0
                }):Play()
            end
        end

        for _, v135 in ipairs(t19) do
            local Pivot = v135.Model:GetPivot()
            local Part = Instance.new("Part")

            Part.Name = "TrailTail"
            Part.Size = Vector3.new(0.2, 0.2, 0.2)
            Part.Transparency = 1
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.CFrame = Pivot
            Part.Parent = Folder

            local v136 = v135.Model.PrimaryPart or v135.Model:FindFirstChildWhichIsA("BasePart", true)

            if v136 then
                for _, child in ipairs(v136:GetChildren()) do
                    if child:IsA("Attachment") or child:IsA("Trail") then
                        child.Parent = Part
                    end
                end
            end

            v135.Model:Destroy()
        end

        local v137 = WorldPosition + Vector3.new(0, 2.2, 0)

        p91:Release(Folder, v137, v113)
        p91.Modules.Sound.Play({
            Name = "StarMerge",
            Parent = Part
        })

        if GlowRing then
            local Color = GlowRing.Color

            GlowRing.Color = v5
            TweenService:Create(GlowRing, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Color = Color
            }):Play()
        end

        reveal()

        local n3 = 0
        local v140 = math.max(#t21, 1)

        task.delay((v101 - 1) * 0.22 + 0.35, function() -- line: 1030
            -- upvalues: n3 (ref), v140 (copy), p91 (copy), WorldPosition (copy), Folder (copy), v101 (copy), t21 (copy), Part (copy), v120 (ref), absorb (copy), headPosition (copy)
            for i = 1, v140 do
                local v141 = t21[i]

                p91:FlyStar(Folder, if not (v141 and v141.Core) then WorldPosition + Vector3.new(0, 6, 0) else v141.Core.Position, headPosition, function() -- line: 1034
                    -- upvalues: n3 (ref), v140 (copy), p91 (copy), WorldPosition (copy), v101 (copy), Part (copy), v120 (ref), absorb (copy)
                    n3 += 1

                    if n3 == v140 and v120 then
                        v120.Pop(v101, true)
                        absorb(if v120 and v120.Gui.Adornee and v120.Gui.Adornee.Parent then v120.Gui.Adornee.Position + v120.Gui.StudsOffsetWorldSpace else WorldPosition + Vector3.new(0, 4.7, 0))
                        p91.Modules.Sound.Play({
                            Name = "Levelup",
                            Volume = 0.25,
                            Parent = Part
                        })
                    end
                end)
            end
        end)
    end

    for _, v144 in ipairs(t19) do
        p91:Trail(v144.Model)
    end

    connection = RunService.RenderStepped:Connect(function() -- line: 1050
        -- upvalues: p91 (copy), WorldPosition (copy), t19 (copy), t21 (copy), t22 (copy), t25 (copy), ParticleEmitter (copy), v117 (ref), v118 (ref), v119 (ref), n1 (ref), n2 (ref), Highlight (ref), v120 (ref), v121 (ref), elapsed (ref), elapsed2 (copy), finish (copy), absorb (copy), release (copy), TweenService (copy), v5 (copy), setBeams (copy)
        if p91.Finish then
            finish()
        else
            local elapsed3 = os.clock()
            local v145 = elapsed3 - elapsed2
            local v146 = v145 - 1.4
            local Sine = Enum.EasingStyle.Sine
            local InOut = Enum.EasingDirection.InOut
            local Value = TweenService:GetValue(math.clamp(v145 / 5.6, 0, 1), Sine, InOut)

            for _, v148 in ipairs(t21) do
                workspace:BulkMoveTo(v148.Parts, v148.At(Value * 4 * 2 * 3.141592653589793, Value * -3 * 2 * 3.141592653589793), Enum.BulkMoveMode.FireCFrameChanged)
            end

            for _, v149 in ipairs(t25) do
                local v151 = math.clamp((v145 - v149.LightAt) / 0.25, 0, 1)
                local v153 = math.clamp((v145 - 4.6) / 1, 0, 1)

                v149.Part.Color = v149.Normal:Lerp(v5, v151 * (1 - v153))
            end

            if not v117 then
                local Quad = Enum.EasingStyle.Quad
                local Out = Enum.EasingDirection.Out
                local Value = TweenService:GetValue(math.clamp(v145 / 0.84, 0, 1), Quad, Out)

                for _, v155 in ipairs(t22) do
                    setBeams(v155.Beams, Value)
                end

                if v145 >= 0.6 and not ParticleEmitter.Enabled then
                    ParticleEmitter.Enabled = true
                end
            end

            if not v117 then
                for _, v156 in ipairs(t19) do
                    local Model = v156.Model
                    local Sine = Enum.EasingStyle.Sine
                    local Out = Enum.EasingDirection.Out
                    local v158 = TweenService:GetValue(math.clamp(v145 / 1.4, 0, 1), Sine, Out) * 1.5

                    v156.Highlight.OutlineTransparency = 1 - math.clamp(v145 / 1.4, 0, 1) * 0.8

                    local Quad = Enum.EasingStyle.Quad
                    local In = Enum.EasingDirection.In
                    local Value = TweenService:GetValue(math.clamp(v146 / 1.3, 0, 1), Quad, In)
                    local v161 = v156.Angle + Value * 1.25 * 2 * 3.141592653589793
                    local v162 = v156.Radius * (1 - Value)
                    local v163 = v156.From.Position.Y + v158
                    local v164 = WorldPosition.Y + 2.2 - v163
                    local Sine2 = Enum.EasingStyle.Sine
                    local InOut = Enum.EasingDirection.InOut
                    local v166 = v163 + v164 * TweenService:GetValue(math.clamp(v146 / 1.3, 0, 1), Sine2, InOut)
                    local v169 = Vector3.new(WorldPosition.X + math.cos(v161) * v162, v166, WorldPosition.Z + math.sin(v161) * v162)
                    local v170 = v145 * 1.2 + Value * 6

                    Model:PivotTo(CFrame.new(v169) * v156.From.Rotation * CFrame.Angles(0, v170, 0))
                    Model:ScaleTo((math.max(v156.Scale * (1 - Value * 0.95), 0.001)))
                end

                if v146 >= 1.3 then
                    release()
                end
            end

            if v120 then
                v120.Step(elapsed3)
            end

            if v118 and v118.Parent then
                local v172 = v145 - 1.4 - 1.3

                if elapsed then
                    local Character = game:GetService("Players").LocalPlayer.Character
                    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
                    local Position = HumanoidRootPart and HumanoidRootPart.Position or nil
                    local v174 = math.clamp((elapsed3 - elapsed) / 0.65, 0, 1)

                    if not Position then
                        finish()
                    else
                        local Position2 = v121.Position
                        local Sine = Enum.EasingStyle.Sine
                        local InOut = Enum.EasingDirection.InOut
                        local v178 = Position2:Lerp(Position, (TweenService:GetValue(math.clamp(v174, 0, 1), Sine, InOut))) + Vector3.new(0, math.sin(v174 * 3.141592653589793) * 4, 0)
                        local v179 = (Position - Position2) * Vector3.new(1, 0, 1)
                        local v180 = if v179.Magnitude > 0.05 then CFrame.lookAt(v178, v178 + v179.Unit) else CFrame.new(v178) * v121.Rotation

                        v118:PivotTo(v180)

                        local Quad = Enum.EasingStyle.Quad
                        local In = Enum.EasingDirection.In
                        local Value = TweenService:GetValue(math.clamp((v174 - 0.55) / 0.45, 0, 1), Quad, In)
                        local v182 = v118
                        local v184 = n2

                        v182:ScaleTo((math.max(v184 * (1 - Value * 0.9), n2 * 0.05)))

                        if v174 >= 1 then
                            absorb(Position)
                            v118:Destroy()
                            finish()
                        end
                    end
                else
                    local Back = Enum.EasingStyle.Back
                    local Out = Enum.EasingDirection.Out
                    local Value = TweenService:GetValue(math.clamp(v172 / 0.55, 0, 1), Back, Out)
                    local v187 = v118
                    local v189 = n2

                    v187:ScaleTo((math.max(v189 * (Value * 0.95 + 0.05), n2 * 0.05)))

                    local Quint = Enum.EasingStyle.Quint
                    local Out2 = Enum.EasingDirection.Out
                    local v192 = TweenService:GetValue(math.clamp(v172 / 1.8, 0, 1), Quint, Out2) * 2 * 2 * 3.141592653589793
                    local Quad = Enum.EasingStyle.Quad
                    local InOut = Enum.EasingDirection.InOut
                    local Value2 = TweenService:GetValue(math.clamp((v145 - 4.6) / 0.5, 0, 1), Quad, InOut)
                    local v195 = math.sin(v172 * 3) * 0.12 * (1 - Value2)
                    local v196 = (1 - Value2) * 2.2 + v195

                    p91:StandAt(v118, v119, n1, WorldPosition + Vector3.new(0, v196, 0), v192)

                    if Highlight then
                        Highlight.FillTransparency = math.clamp(v172 / 0.9, 0, 1)
                        Highlight.OutlineTransparency = math.clamp((v145 - 4.6) / 0.5, 0, 1) * 0.7 + 0.3
                    end

                    if v145 >= 6.3999999999999995 then
                        elapsed = elapsed3
                        v121 = v118:GetPivot()

                        if v120 then
                            v120.Fade()
                        end
                    end
                end
            elseif v117 and v145 >= 6.3999999999999995 then
                finish()
            end
        end
    end)
end

function t3.ClosePick(p95) -- line: 1158
    local v202 = p95:Inventory()

    if v202 and v202.Pick and v202.Pick.Text == "Pick a pet to merge" then
        v202:EndPick()
    end
end

function t3.Start(p96, p97) -- line: 1165
    -- upvalues: t1 (copy)
    p96:Stop()

    local Interactable = p97:FindFirstChild("Interactable")
    local Star = Interactable and Interactable:FindFirstChild("Star")

    if not Star then
        return
    end

    for _, v203 in ipairs(t1) do
        local v204 = Star:FindFirstChild(v203 .. "Attachment")

        if not v204 or not v204:IsA("Attachment") then
            return
        end

        p96.Attachments[v203] = v204
    end

    p96.Attachments.Middle = Star:FindFirstChild("MiddleAttachment")
    p96.Machine = Star
    p96.Active = true
    p96.Folder = Instance.new("Folder")
    p96.Folder.Name = "StarMergeDisplay"
    p96.Folder.Parent = workspace

    for _, v205 in ipairs(t1) do
        local v206 = v205 .. "Prompt"
        local Folder = p96.Folder
        local v207 = CFrame.new(p96.Attachments[v205].WorldPosition + Vector3.new(0, 1.5, 0))
        local Part = Instance.new("Part")

        Part.Name = v206
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.Transparency = 1
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CFrame = v207
        Part.Parent = Folder

        local Attachment = Instance.new("Attachment")

        Attachment.Parent = Part
        p96.Prompts[v205] = p96.Modules.Interaction.Proximity.Create(function() -- line: 1190
            -- upvalues: p96 (copy), v205 (copy)
            p96:OnPrompt(v205)
        end, {
            ActionText = "Add Pet",
            MaxActivationDistance = 10,
            Parent = Attachment,
            ObjectText = if p96.Config.PolishConfig.U7_05.Enabled then p96.Config.PolishConfig.U7_05.ObjectText else ""
        })
    end

    if not p96.Connected then
        p96.Connected = true
        p96:Remote():Connect(function(p98, p99, p100) -- line: 1202
            -- upvalues: p96 (copy)
            if p96.Active then
                p96:OnEvent(p98, p99, p100)
            elseif p98 == "Merged" then
                p96:MergedQuietly(p100)
            end
        end)
    end

    p96:Remote():Fire(true, "Reset")
    p96.Thread = task.spawn(function() -- line: 1211
        -- upvalues: p96 (copy), t1 (copy)
        local v209

        while p96.Active do
            local v210 = p96:AtHome()

            for _, v211 in ipairs(t1) do
                local v212 = p96.Prompts[v211]

                if v212 and v212.Instance then
                    p96.Modules.Interaction.Proximity.SetEnabled(v212.Instance, v210 and not p96.Busy)
                end
            end

            if v209 and not v210 then
                p96:ClosePick()
                p96:HideAll()
                p96:Remote():Fire(true, "Reset")
            end

            v209 = v210
            task.wait(0.25)
        end
    end)
end

function t3.Stop(p101) -- line: 1232
    if p101.Busy then
        p101.Finish = true
    end

    p101.Active = false

    if p101.Thread then
        local cancel = task.cancel
        local Thread = p101.Thread

        pcall(cancel, Thread)
        p101.Thread = false
    end

    for v213, v214 in pairs(p101.Prompts) do
        if v214 then
            v214.Clear()
        end

        p101.Prompts[v213] = nil
    end

    p101:ClosePick()
    p101:HideAll()

    if p101.Folder then
        local Folder = p101.Folder

        p101.Folder = false
        task.delay(0.7, function() -- line: 1252
            -- upvalues: Folder (copy)
            Folder:Destroy()
        end)
    end

    p101.Machine = false
end

return t3
