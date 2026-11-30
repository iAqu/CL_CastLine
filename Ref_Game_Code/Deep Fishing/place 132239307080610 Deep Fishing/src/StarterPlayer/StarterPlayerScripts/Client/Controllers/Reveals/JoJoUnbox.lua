-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local StrokeSize = require(game:GetService("ReplicatedStorage").Shared.Utils.Text.StrokeSize)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")
local LocalPlayer = Players.LocalPlayer
local _ = {
    TICK = "rbxassetid://156286438",
    WINNER_BUILDUP = "rbxassetid://138801259832254",
    GROW = "rbxassetid://90061558264096",
    EXPLOSION = "rbxassetid://89509387558646",
    LANDING = "rbxassetid://115624513042963",
    SHAKE = "rbxassetid://117945572498547",
    SHOOT = "rbxassetid://1289263994",
    FADE = "rbxassetid://131775198580089",
    MAGIC_REVEAL = "rbxassetid://119323012119178"
}
local t1 = {
    [1] = {
        Distance = 16,
        Height = 12,
        Volume = 1
    },
    [3] = {
        Distance = 20,
        Height = 15,
        Volume = 0.5
    },
    [10] = {
        Distance = 32,
        Height = 25,
        Volume = 0.3
    },
    Default = {
        Distance = 25,
        Height = 20,
        Volume = 0.5
    }
}
local t2 = {
    [1] = 0,
    [3] = 0.2,
    [10] = 0.35,
    Default = 0.15
}
local v1 = UDim2.fromScale(6, 1.2)
local t3 = {}

local function getCamera() -- line: 61
    return workspace.CurrentCamera
end

local function getSpawnDelay(p1) -- line: 65
    -- upvalues: t2 (copy)
    return t2[p1] or t2.Default
end

local t4 = {}

local function getShakeMultiplier(p2) -- line: 71
    if p2 <= 1 then
        return 1
    end

    if p2 <= 3 then
        return 0.5
    end

    if p2 <= 5 then
        return 0.3
    end

    return 0.15
end

function t4.Shake(p3, p4, p5) -- line: 82
    -- upvalues: RunService (copy)
    local elapsed = os.clock()

    p5 = p5 or 1

    local v3 = p3 * (if p5 <= 1 then 1
        elseif p5 <= 3 then 0.5
        elseif p5 <= 5 then 0.3
        else 0.15)
    local connection

    connection = RunService.RenderStepped:Connect(function() -- line: 87
        -- upvalues: p4 (copy), elapsed (copy), v3 (copy), connection (ref)
        local CurrentCamera = workspace.CurrentCamera
        local v4 = os.clock() - elapsed

        if p4 <= v4 or not CurrentCamera then
            connection:Disconnect()
        else
            local v6 = v3 * (1 - v4 / p4)
            local v7 = (math.random() - 0.5) * 2 * v6
            local v8 = (math.random() - 0.5) * 2 * v6
            local v9 = (math.random() - 0.5) * v6 * 0.015
            local v10 = (math.random() - 0.5) * v6 * 0.015

            CurrentCamera.CFrame = CurrentCamera.CFrame * CFrame.new(v7, v8, 0) * CFrame.Angles(v9, 0, v10)
        end
    end)
end

function t4.FOVPunch(p6, p7, p8) -- line: 104
    -- upvalues: TweenService (copy)
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local v11 = p7 / 2

    p8 = p8 or 1

    local v13 = p6 * (if p8 <= 1 then 1
        elseif p8 <= 3 then 0.5
        elseif p8 <= 5 then 0.3
        else 0.15)

    TweenService:Create(CurrentCamera, TweenInfo.new(v11 * 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FieldOfView = v13 + 70
    }):Play()
    task.delay(v11 * 0.3, function() -- line: 115
        -- upvalues: v11 (copy), TweenService (copy)
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            TweenService:Create(CurrentCamera, TweenInfo.new(v11 * 1.7, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
                FieldOfView = 70
            }):Play()
        end
    end)
end

function t4.FlashScreen(p9, p10) -- line: 125
    -- upvalues: TweenService (copy), Debris (copy), LocalPlayer (copy)
    p10 = p10 or 0.85

    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "JoJoUnboxFlash"
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 999
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

    local Frame = Instance.new("Frame")

    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame.BackgroundTransparency = p10
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    TweenService:Create(Frame, TweenInfo.new(p9, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    }):Play()
    Debris:AddItem(ScreenGui, p9 + 0.1)
end

local function playSound(p11, p12, p13, p14) -- line: 147
    -- upvalues: SoundService (copy)
    if not p11 then
        return nil
    end

    local Sound = Instance.new("Sound")

    Sound.SoundId = p11
    Sound.SoundGroup = SoundService:FindFirstChild("SFX")
    Sound.Volume = (p13 or 1) * (p14 or 1) * 2

    if p12 and (p12:IsA("BasePart") or p12:IsA("Attachment")) then
        Sound.Parent = p12
        Sound.RollOffMaxDistance = 100
        Sound.RollOffMinDistance = 40
        Sound.RollOffMode = Enum.RollOffMode.InverseTapered
        p12.Destroying:Connect(function() -- line: 160
            -- upvalues: p12 (copy), Sound (copy), SoundService (copy)
            if Sound and Sound.Parent == p12 then
                Sound.Parent = SoundService
            end
        end)
    else
        Sound.Parent = SoundService
    end

    Sound:Play()
    Sound.Ended:Once(function() -- line: 169
        -- upvalues: Sound (copy)
        Sound:Destroy()
    end)
    task.delay(20, function() -- line: 172
        -- upvalues: Sound (copy)
        Sound:Destroy()
    end)

    return Sound
end

local function playSoundWithPitch(p15, p16, p17, p18, p19) -- line: 178
    -- upvalues: playSound (copy)
    local v15 = playSound(p15, p16, p17, p18)

    if v15 then
        v15.PlaybackSpeed = p19 or 1
    end

    return v15
end

local function anchorModel(p20) -- line: 186
    for _, descendant in ipairs(p20:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end
end

local function addBlackHighlight(p21) -- line: 197
    local Highlight = Instance.new("Highlight")

    Highlight.Name = "SmoothHighlight"
    Highlight.FillColor = Color3.new(0, 0, 0)
    Highlight.FillTransparency = 0
    Highlight.OutlineColor = Color3.new(0, 0, 0)
    Highlight.OutlineTransparency = 1
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.Parent = p21

    return Highlight
end

local function addWinnerHighlight(p22, p23) -- line: 209
    -- upvalues: RunService (copy)
    local Highlight = Instance.new("Highlight")

    Highlight.Name = "WinnerHighlight"
    Highlight.FillColor = p23 or Color3.new(1, 1, 1)
    Highlight.FillTransparency = 1
    Highlight.OutlineColor = p23 or Color3.new(1, 1, 1)
    Highlight.OutlineTransparency = 0
    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    Highlight.Parent = p22

    local elapsed = os.clock()
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 221
        -- upvalues: Highlight (copy), elapsed (copy), connection (ref)
        if not (Highlight and Highlight.Parent) then
            connection:Disconnect()
        else
            Highlight.OutlineTransparency = (math.sin((os.clock() - elapsed) * 6) + 1) / 2 * 0.3
        end
    end)
    Highlight.Destroying:Once(function() -- line: 230
        -- upvalues: connection (ref)
        if connection then
            connection:Disconnect()
        end
    end)

    return Highlight
end

local function scaleModel(p24, p25) -- line: 239
    local v18 = p24:GetAttribute("JoJoBaseScale") or 1

    local function v19() -- line: 241
        -- upvalues: p24 (copy), p25 (copy), v18 (copy)
        p24:ScaleTo((math.max(v18 * p25, 0.001)))
    end

    pcall(v19)
end

local function normaliseModel(p26, p27) -- line: 246
    local _, BoundingBox = p26:GetBoundingBox()
    local v21 = math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z)
    local v22 = if v21 > 0 then p27 / v21 else 1

    p26:SetAttribute("JoJoBaseScale", v22)

    local function v23() -- line: 251
        -- upvalues: p26 (copy), v22 (copy)
        p26:ScaleTo(v22)
    end

    pcall(v23)
end

local function tweenModelScale(p28, p29, p30, p31, p32, p33) -- line: 256
    -- upvalues: TweenService (copy)
    p32 = p32 or Enum.EasingStyle.Quad
    p33 = p33 or Enum.EasingDirection.Out

    local ScaleDriver = p28:FindFirstChild("ScaleDriver")

    if ScaleDriver then
        ScaleDriver:Destroy()
    end

    local NumberValue = Instance.new("NumberValue")

    NumberValue.Name = "ScaleDriver"
    NumberValue.Value = p29
    NumberValue.Parent = p28

    local connection = NumberValue.Changed:Connect(function(p34) -- line: 271
        -- upvalues: p28 (copy)
        if not (p28 and p28.Parent) then
            return
        end

        local v26 = p28:GetAttribute("JoJoBaseScale") or 1

        local function v27() -- line: 241
            -- upvalues: p34 (copy), v26 (copy), p28 (copy)
            p28:ScaleTo((math.max(v26 * p34, 0.001)))
        end

        pcall(v27)
    end)
    local tween = TweenService:Create(NumberValue, TweenInfo.new(p31, p32, p33), {
        Value = p30
    })

    tween:Play()
    tween.Completed:Once(function() -- line: 280
        -- upvalues: NumberValue (copy), connection (copy)
        if connection then
            connection:Disconnect()
        end

        if NumberValue and NumberValue.Parent then
            NumberValue:Destroy()
        end
    end)
    NumberValue.Destroying:Once(function() -- line: 289
        -- upvalues: connection (copy), tween (copy)
        if connection then
            connection:Disconnect()
        end

        if tween then
            tween:Cancel()
        end
    end)

    return tween
end

local function fadeOutModel(p35, p36) -- line: 300
    -- upvalues: TweenService (copy)
    local v29 = TweenInfo.new(p36, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    for _, descendant in ipairs(p35:GetDescendants()) do
        if descendant:IsA("BasePart") then
            TweenService:Create(descendant, v29, {
                Transparency = 1
            }):Play()
        elseif descendant:IsA("Decal") then
            TweenService:Create(descendant, v29, {
                Transparency = 1
            }):Play()
        elseif descendant:IsA("Texture") then
            TweenService:Create(descendant, v29, {
                Transparency = 1
            }):Play()
        end
    end
end

local function disableParticles(p37) -- line: 309
    for _, descendant in ipairs(p37:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false
        end
    end
end

local function whitenModel(p38, p39) -- line: 317
    local t5 = {}

    for _, descendant in ipairs(p38:GetDescendants()) do
        if descendant:IsA("BasePart") then
            table.insert(t5, {
                Part = descendant,
                Color = descendant.Color
            })
        end
    end

    task.spawn(function() -- line: 324
        -- upvalues: p38 (copy), p39 (copy), t5 (copy)
        local v30 = Color3.new(1, 1, 1)
        local elapsed = os.clock()

        while p38.Parent do
            local v32 = math.min((os.clock() - elapsed) / p39, 1)

            for _, v33 in ipairs(t5) do
                if v33.Part.Parent then
                    v33.Part.Color = v33.Color:Lerp(v30, v32)
                end
            end

            if v32 >= 1 then
                return
            end

            task.wait()
        end
    end)
end

local function hideModel(p40) -- line: 345
    for _, descendant in ipairs(p40:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") or descendant:IsA("Texture") then
            descendant.Transparency = 1
        end
    end
end

local function pivotModelBottomTo(p41, p42, p43) -- line: 353
    local Pivot = p41:GetPivot()
    local BoundingBox, BoundingBox2 = p41:GetBoundingBox()
    local v34 = BoundingBox.Position.Y - BoundingBox2.Y / 2 - Pivot.Position.Y

    p41:PivotTo(CFrame.new(p42 - Vector3.new(0, v34, 0)) * (p43 or CFrame.new()))
end

local function fastPivotBottomTo(p44, p45, p46) -- line: 360
    p44:PivotTo(CFrame.new(p45) * (p46 or CFrame.new()))
end

local function setPivotToBottom(p47) -- line: 364
    if p47.PrimaryPart then
        p47.PrimaryPart = nil
    end

    local BoundingBox, BoundingBox2 = p47:GetBoundingBox()
    local v35 = BoundingBox.Position.Y - BoundingBox2.Y / 2
    local v36 = CFrame.new(BoundingBox.Position.X, v35, BoundingBox.Position.Z)

    p47.WorldPivot = v36

    return v36
end

local function quadraticBezier(p48, p49, p50, p51) -- line: 375
    local v37 = 1 - p48

    return v37 * v37 * p49 + v37 * 2 * p48 * p50 + p48 * p48 * p51
end

local function buildConveyorAnchors(p52, p53, p54) -- line: 380
    local v38 = p54 - p53
    local v39 = Vector3.new(v38.X, 0, v38.Z)

    if v39.Magnitude < 0.01 then
        v39 = Vector3.new(0, 0, -1)
    end

    local Unit = v39.Unit
    local v41 = Vector3.new(-Unit.Z, 0, Unit.X)
    local v42 = p53.Y + 0.5
    local v43 = Vector3.new(p53.X, v42, p53.Z)
    local t7 = {
        FakeStartPart = v43 + v41 * -8 * 2,
        StartPart = v43 + v41 * -8,
        MiddlePart = v43,
        EndPart = v43 + v41 * 8,
        FakeEndPart = v43 + v41 * 8 * 2
    }
    local t8 = {}

    for v44, v45 in pairs(t7) do
        local Part = Instance.new("Part")

        Part.Name = v44
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Transparency = 1
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.CFrame = CFrame.new(v45)
        Part.Parent = p52
        t8[v44] = Part
    end

    local v46 = Vector3.new(p54.X, v43.Y, p54.Z)

    return t8, CFrame.lookAt(v43, v46).Rotation * CFrame.Angles(0, 3.141592653589793, 0)
end

local function skinToModel(p55) -- line: 423
    if not (p55 and p55:IsA("Tool")) then
        return nil
    end

    local Handle = p55:FindFirstChild("Handle")

    if not (Handle and Handle:IsA("BasePart")) then
        p55:Destroy()

        return nil
    end

    local Model = Instance.new("Model")

    Model.Name = p55.Name

    for _, child in ipairs(p55:GetChildren()) do
        child.Parent = Model
    end

    Model.PrimaryPart = Handle
    p55:Destroy()

    return Model
end

local function sweepOrphanClones() -- line: 443
    for _, child in ipairs(workspace:GetChildren()) do
        if child:IsA("Model") and child:GetAttribute("_JoJoUnboxClone") then
            child:Destroy()
        end
    end
end

function t3.Sound(p56, p57, p58) -- line: 451
    local function v47() -- line: 452
        -- upvalues: p56 (copy), p57 (copy), p58 (copy)
        p56.Modules.Sound.Play({
            Name = p57,
            Volume = p58
        })
    end

    pcall(v47)
end

function t3.RarestOf(p59, p60, p61) -- line: 457
    local n1 = 1e999
    local Skin

    for _, v48 in ipairs(p59.Config.SkinSourceConfig.ChestPools[p60] or {}) do
        if (p61 == nil or table.find(p61, v48.Skin) ~= nil) and v48.Weight < n1 then
            Skin = v48.Skin
            n1 = v48.Weight
        end
    end

    return Skin
end

function t3.BestOf(p62, p63, p64) -- line: 468
    return p62:RarestOf(p63, p64)
end

function t3.BuildSkinClone(p65, p66, p67) -- line: 472
    -- upvalues: anchorModel (copy), addBlackHighlight (copy), normaliseModel (copy), skinToModel (copy)
    local function v49() -- line: 473
        -- upvalues: p65 (copy), p66 (copy)
        return p65.Content.Item.Skin:GetInstance(p66)
    end

    local ok, result = pcall(v49)

    if not ok then
        return nil
    end

    local v50 = skinToModel(result)

    if not v50 then
        return nil
    end

    anchorModel(v50)
    normaliseModel(v50, 5)

    if v50.PrimaryPart then
        v50.PrimaryPart = nil
    end

    local BoundingBox, BoundingBox2 = v50:GetBoundingBox()
    local v51 = BoundingBox.Position.Y - BoundingBox2.Y / 2

    v50.WorldPivot = CFrame.new(BoundingBox.Position.X, v51, BoundingBox.Position.Z)
    v50:SetAttribute("_JoJoUnboxClone", true)
    v50.Parent = workspace

    return v50, if p67 then addBlackHighlight(v50) else nil
end

function t3.RequestOpen(p68, p69) -- line: 494
    if p68._busy or type(p69) ~= "string" then
        return
    end

    p68._busy = true
    p68:Sound("Buy")

    local v52 = (p68._requestToken or 0) + 1

    p68._requestToken = v52
    p68.Events.Client("JoJoUnbox"):Fire(true, "Open", p69, 1)
    task.delay(6, function() -- line: 507
        -- upvalues: p68 (copy), v52 (copy)
        if p68._requestToken == v52 then
            p68._requestToken = nil
            p68._busy = false
        end
    end)
end

function t3.Finish(p70, p71, p72) -- line: 515
    -- upvalues: sweepOrphanClones (copy)
    if p72 then
        p70._busy = false
    end

    pcall(sweepOrphanClones)

    if p72 and p71 then
        p70:SendDone(p71)
    end
end

function t3.SendDone(p73, p74) -- line: 527
    if p73._acked[p74] or p73._sending[p74] then
        return
    end

    p73._sending[p74] = true
    task.spawn(function() -- line: 533
        -- upvalues: p73 (copy), p74 (copy)
        local JoJoUnboxConfig = p73.Config.JoJoUnboxConfig

        for _ = 1, JoJoUnboxConfig.DoneRetries do
            if p73._acked[p74] then
                break
            end

            p73.Events.Client("JoJoUnbox"):Fire(true, "Done", p74)
            task.wait(JoJoUnboxConfig.DoneRetryInterval)
        end

        p73._sending[p74] = nil
    end)
end

function t3.OnGranted(p75, p76) -- line: 546
    if type(p76) ~= "table" then
        return
    end

    if type(p76.Ticket) == "string" then
        local Ticket = p76.Ticket

        p75._acked[Ticket] = true
        task.delay(p75.Config.JoJoUnboxConfig.AckMemory, function() -- line: 553
            -- upvalues: p75 (copy), Ticket (copy)
            p75._acked[Ticket] = nil
        end)
    end

    if type(p76.Skins) == "table" then
        p75.PlayerData.Client:Write("Skins", p76.Skins)
    end
end

function t3.AnimateWinnerReveal(p77, p78, p79, p80, p81, p82, p83) -- line: 562
    -- upvalues: StrokeSize (copy), RunService (copy), TweenService (copy), Debris (copy), v1 (copy), playSound (copy), addWinnerHighlight (copy), tweenModelScale (copy), fadeOutModel (copy), pivotModelBottomTo (copy)
    local MiddlePart = p78.MiddlePart
    local MiddlePartPosition = MiddlePart.Position
    local v53 = p77:BuildSkinClone(p79, false)

    if not v53 then
        return
    end

    local v54 = v53:GetAttribute("JoJoBaseScale") or 1
    local n2 = 0.05

    local function v55() -- line: 241
        -- upvalues: v53 (copy), v54 (copy), n2 (copy)
        v53:ScaleTo((math.max(v54 * n2, 0.001)))
    end

    pcall(v55)
    pivotModelBottomTo(v53, MiddlePartPosition, p80)
    playSound("rbxassetid://119323012119178", MiddlePart, 0.8, p81)

    local v57 = p77.Content.Item.Skin:Get(p79, true)
    local v58 = p77.Content.Colors:RarityToColor3(v57 and v57.Rarity or "Exclusive")
    local v59 = addWinnerHighlight(v53, v58)

    for _, descendant in ipairs(v53:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant:Emit(20)
        end
    end

    local Part = Instance.new("Part")

    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(MiddlePartPosition)
    Part.Parent = workspace

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxassetid://6490035152"
    ParticleEmitter.Rate = 0
    ParticleEmitter.Lifetime = NumberRange.new(0.7, 1.2)
    ParticleEmitter.Speed = NumberRange.new(18, 38)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.9),
        NumberSequenceKeypoint.new(0.5, 0.6),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.7, 0.3),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Color = ColorSequence.new(v58)
    ParticleEmitter.Parent = Attachment
    ParticleEmitter:Emit(40)

    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Texture = "rbxassetid://6490035152"
    ParticleEmitter2.Rate = 0
    ParticleEmitter2.Lifetime = NumberRange.new(0.5)
    ParticleEmitter2.Speed = NumberRange.new(35, 50)
    ParticleEmitter2.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter2.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.4),
        NumberSequenceKeypoint.new(1, 9)
    })
    ParticleEmitter2.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.Color = ColorSequence.new(v58)
    ParticleEmitter2.Parent = Attachment
    ParticleEmitter2:Emit(8)
    Debris:AddItem(Part, 2.5)

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "SkinName"
    BillboardGui.Size = v1
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 7, 0)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.Adornee = v53:FindFirstChild("Handle") or v53:FindFirstChildWhichIsA("BasePart", true)
    BillboardGui.Parent = v53.Parent

    local TextLabel = Instance.new("TextLabel")

    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.Font = Enum.Font.FredokaOne
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = v58
    TextLabel.Text = v57 and v57.UIName or p79
    TextLabel.Parent = BillboardGui

    local UIStroke = Instance.new("UIStroke")

    StrokeSize.Apply(UIStroke, 2)
    UIStroke.Color = Color3.new(0, 0, 0)
    UIStroke.Parent = TextLabel
    v53.Destroying:Once(function() -- line: 672
        -- upvalues: BillboardGui (copy)
        if BillboardGui then
            BillboardGui:Destroy()
        end
    end)
    tweenModelScale(v53, 0.05, 1.5, 0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

    local CurrentCamera = workspace.CurrentCamera
    local v60 = p82 and p83 == 1 and CurrentCamera ~= nil
    local FieldOfView = CurrentCamera and CurrentCamera.FieldOfView or 70

    if v60 then
        TweenService:Create(CurrentCamera, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FieldOfView = math.max(40, FieldOfView - 12)
        }):Play()
    end

    local elapsed = os.clock()
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 693
        -- upvalues: p80 (copy), MiddlePartPosition (copy), v53 (copy), elapsed (copy), connection (ref)
        if not v53 or not v53.Parent then
            connection:Disconnect()

            return
        end

        local v63 = os.clock() - elapsed
        local v70 = Vector3.new(MiddlePartPosition.X + math.sin(v63 * 1.5) * 0.2, MiddlePartPosition.Y + math.sin(v63 * 2.5) * 0.6, MiddlePartPosition.Z + math.cos(v63 * 1.8) * 0.2)
        local v71 = CFrame.Angles(0, v63 * 1.7951958020513104, 0)
        local v75 = CFrame.Angles(math.sin(v63 * 3) * 0.1, 0, math.cos(v63 * 2) * 0.08)
        local v76 = p80 * v71 * v75

        v53:PivotTo(CFrame.new(v70) * (v76 or CFrame.new()))
    end)
    task.wait(2.9027777777777777)
    playSound("rbxassetid://131775198580089", MiddlePart, 0.6, p81)

    if v60 then
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            TweenService:Create(CurrentCamera, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                FieldOfView = FieldOfView
            }):Play()
        end
    end

    task.wait(0.5)

    if v59 then
        TweenService:Create(v59, TweenInfo.new(0.4), {
            OutlineTransparency = 1,
            FillTransparency = 1
        }):Play()
    end

    tweenModelScale(v53, 1.5, 0.05, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In)
    fadeOutModel(v53, 0.4)

    if TextLabel and TextLabel.Parent then
        local v79 = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

        TweenService:Create(TextLabel, v79, {
            TextTransparency = 1
        }):Play()
        TweenService:Create(UIStroke, v79, {
            Transparency = 1
        }):Play()
    end

    task.wait(0.4)

    if connection then
        connection:Disconnect()
    end

    if v53.Parent then
        v53:Destroy()
    end
end

function t3.ProcessSingleChest(p84, p85, p86, p87, p88, p89, p90, p91, p92, p93) -- line: 747
    -- upvalues: Debris (copy), t4 (copy), playSound (copy), anchorModel (copy), tweenModelScale (copy), disableParticles (copy), whitenModel (copy), hideModel (copy), buildConveyorAnchors (copy)
    local function v80() -- line: 748
        -- upvalues: p84 (copy), p85 (copy)
        return p84.Content.FishingObjects:GetInstance(p85)
    end

    local ok, result = pcall(v80)

    if not ok or not result then
        warn(string.format("jojo_unbox_box_model_missing: %s", (tostring(p85))))

        return
    end

    result:SetAttribute("_JoJoUnboxClone", true)
    anchorModel(result)
    result.Parent = workspace

    if result.PrimaryPart then
        result.PrimaryPart = nil
    end

    local BoundingBox, BoundingBox2 = result:GetBoundingBox()
    local v81 = BoundingBox.Position.Y - BoundingBox2.Y / 2

    result.WorldPivot = CFrame.new(BoundingBox.Position.X, v81, BoundingBox.Position.Z)
    result:PivotTo(CFrame.new(p87))

    local Hitbox = result:FindFirstChild("Hitbox")
    local v82 = if Hitbox then Hitbox.CFrame.Rotation else CFrame.new()

    task.delay(30, function() -- line: 765
        -- upvalues: result (copy)
        if result and result.Parent then
            result:Destroy()
        end
    end)

    local v83 = result.PrimaryPart or result:FindFirstChildWhichIsA("BasePart", true)

    task.spawn(function() -- line: 773
        -- upvalues: p87 (copy), p88 (copy), p90 (copy), result (copy)
        local v84 = (p87 + p88) / 2 + Vector3.new(0, p90, 0)
        local elapsed = os.clock()
        local v85 = math.random(8, 12)

        while true do
            local v86 = os.clock() - elapsed
            local v88 = math.min(v86 / 0.8, 1)
            local v90 = 1 - math.pow(1 - v88, 2.5)
            local v91 = 1 - v90
            local v92 = v91 * v91 * p87 + v91 * 2 * v90 * v84 + v90 * v90 * p88
            local v94 = math.sin(v86 * 3) * 0.15 * (1 - v88)
            local v96 = math.cos(v86 * 2) * 0.15 * (1 - v88)

            if result.Parent then
                result:PivotTo(CFrame.new(v92) * CFrame.Angles(v94, v86 * v85, v96))

                if v88 >= 1 then
                    return
                end

                task.wait()
                continue
            end

            break
        end
    end)

    if p93 > 1 then
        playSound("rbxassetid://1289263994", v83, 1, p91)
    end

    task.wait(0.20000000000000007)
    playSound("rbxassetid://115624513042963", v83, 1, p91)

    if p92 then
        t4.Shake(0.15, 0.2, p93)
    end

    task.wait(0.6)
    result:PivotTo(CFrame.lookAt(p88, (Vector3.new(p89.X, p88.Y, p89.Z))) * v82:Inverse())
    playSound("rbxassetid://117945572498547", v83, 1, p91)
    tweenModelScale(result, 1, 0.75, 0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    task.wait(0.08)
    tweenModelScale(result, 0.75, 1.15, 0.12, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out)
    task.wait(0.12)
    tweenModelScale(result, 1.15, 1, 0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    task.wait(0.08)

    local elapsed = os.clock()
    local Pivot = result:GetPivot()

    while os.clock() - elapsed < 0.6 do
        local v97 = (os.clock() - elapsed) / 0.6
        local v99 = math.sin(v97 * 3.141592653589793) * 0.3

        result:PivotTo(Pivot * CFrame.Angles((math.random() - 0.5) * v99, (math.random() - 0.5) * v99 * 0.5, (math.random() - 0.5) * v99))

        if p92 and v97 < 0.8 then
            t4.Shake(v99 * 0.3, 0.02, p93)
        end

        task.wait(0.025)
    end

    result:PivotTo(Pivot)
    playSound("rbxassetid://90061558264096", v83, 1, p91)
    task.wait(0.5)
    tweenModelScale(result, 1, 2, 5.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    whitenModel(result, 5.5)
    task.wait(5.3)

    local v100, v101 = buildConveyorAnchors(result, result:GetPivot().Position, p89)

    playSound("rbxassetid://89509387558646", v100.MiddlePart, 1, p91)

    if p92 then
        t4.FlashScreen(0.3)
        t4.FOVPunch(12, 0.4, p93)
        t4.Shake(0.5, 0.4, p93)
    end

    local ScaleDriver = result:FindFirstChild("ScaleDriver")

    if ScaleDriver then
        ScaleDriver:Destroy()
    end

    local v102 = result:GetAttribute("JoJoBaseScale") or 1
    local n3 = 1

    local function v103() -- line: 241
        -- upvalues: result (copy), v102 (copy), n3 (copy)
        result:ScaleTo((math.max(v102 * n3, 0.001)))
    end

    pcall(v103)
    hideModel(result)
    disableParticles(result)

    local Reveal = Hitbox and Hitbox:FindFirstChild("Reveal")

    if Reveal then
        local EmitModule = p84.Vendors.EmitModule

        if not EmitModule.setup then
            EmitModule.init()
        end

        EmitModule.emit(Reveal)
    end

    if p86 then
        local function v105() -- line: 874
            -- upvalues: p84 (copy), p86 (copy), p91 (copy), p92 (copy), p93 (copy), v100 (copy), v101 (copy)
            p84:AnimateWinnerReveal(v100, p86, v101, p91, p92, p93)
        end

        local ok, result = pcall(v105)

        if not ok then
            warn(string.format("jojo_unbox_reveal_error: %s", (tostring(result))))
        end
    end

    Debris:AddItem(result, 1)
end

function t3.RunChestAnimation(p94, p95, p96, p97) -- line: 885
    -- upvalues: LocalPlayer (copy), t1 (copy), t2 (copy)
    local t10 = {}
    local Character = p95.Character

    if Character then
        local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart then
            local v106 = p95 == LocalPlayer
            local v107 = #p97
            local v108 = HumanoidRootPart.Position + Vector3.new(0, 4, 0)
            local HumanoidRootPartPosition = HumanoidRootPart.Position
            local v109 = t1[v107] or t1.Default
            local v110 = RaycastParams.new()

            v110.FilterDescendantsInstances = { Character }
            v110.FilterType = Enum.RaycastFilterType.Exclude
            v110.RespectCanCollide = true

            local v111 = workspace:Raycast(HumanoidRootPartPosition + Vector3.new(0, 5, 0), Vector3.new(0, -120, 0), v110)
            local v112 = if v111 then v111.Position.Y else HumanoidRootPartPosition.Y - 3
            local n4 = 0
            local t11 = t10

            for i = 1, v107 do
                local v113

                if v107 == 1 then
                    v113 = HumanoidRootPartPosition + HumanoidRootPart.CFrame.LookVector * v109.Distance
                else
                    local v114 = i / v107 * 6.283185307179586

                    v113 = HumanoidRootPartPosition + Vector3.new(math.cos(v114) * v109.Distance, 0, math.sin(v114) * v109.Distance)
                end

                local v117 = workspace:Raycast(v113 + Vector3.new(0, 50, 0), Vector3.new(0, -100, 0), v110)
                local Position, t12

                if v117 then
                    t12 = {}
                    Position = v117.Position
                    t12[1] = Position
                end

                local v118

                if not v117 or not Position then
                    if v117 then
                        t11 = t12
                    end

                    v118 = Vector3.new(v113.X, v112, v113.Z)
                    t11[1] = v118
                else
                    t11 = t12
                    v118 = Position
                end

                if v118.Y > v112 + 6 then
                    t11[1] = Vector3.new(v118.X, v112, v118.Z)
                end

                n4 += 1

                local v119 = p97[i]

                task.spawn(((function(p98)
                    return function() -- line: 931
                        -- upvalues: p98 (copy), p94 (copy), p96 (copy), v107 (copy), v108 (copy), HumanoidRootPartPosition (copy), n4 (ref), v119 (copy), v109 (copy), v106 (copy)
                        local function v120() -- line: 932
                            -- upvalues: p98 (copy), p94 (copy), p96 (copy), v107 (copy), v108 (copy), HumanoidRootPartPosition (copy), v119 (copy), v109 (copy), v106 (copy)
                            p94:ProcessSingleChest(p96, v119, v108, p98[1], HumanoidRootPartPosition, v109.Height, v109.Volume, v106, v107)
                        end

                        local ok, result = pcall(v120)

                        if not ok then
                            warn(string.format("jojo_unbox_chest_error: %s", (tostring(result))))
                        end

                        n4 -= 1
                    end
                end)(t11)))
                task.wait(t2[v107] or t2.Default)
                t11 = {}
            end

            local elapsed = os.clock()

            while n4 > 0 do
                if os.clock() - elapsed > 60 then
                    warn(string.format("jojo_unbox_join_timeout: %d chest task(s) still alive", n4))
                    break
                end

                task.wait(0.1)
            end
        end
    end
end

function t3.OnRolled(p99, p100) -- line: 957
    -- upvalues: LocalPlayer (copy)
    if type(p100) ~= "table" then
        return
    end

    local Rewards = p100.Rewards

    if type(Rewards) == "table" and #Rewards ~= 0 then
        local Player = p100.Player

        if typeof(Player) == "Instance" and Player:IsA("Player") then
            local v122 = Player == LocalPlayer

            if v122 or p99.Controllers.Islands:SharesWorld(Player) then
                local Ticket2 = if type(p100.Ticket) == "string" then p100.Ticket else nil

                if v122 then
                    p99._requestToken = nil
                    p99._busy = true

                    if Ticket2 then
                        task.delay(p99.Config.JoJoUnboxConfig.RevealCap, function() -- line: 980
                            -- upvalues: p99 (copy), Ticket2 (copy)
                            p99:SendDone(Ticket2)
                        end)
                    end
                end

                local v123 = p99.Config.JoJoUnboxConfig.Get(p100.Box)
                local Reveal

                if v123 then
                    Reveal = v123.Reveal
                    Reveal = Reveal and rawget(p99.Controllers.Reveals, v123.Reveal)
                else
                    Reveal = v123
                end

                task.spawn(function() -- line: 989
                    -- upvalues: p99 (copy), p100 (copy), Rewards (copy), Player (copy), v122 (copy), Reveal (ref), Ticket2 (copy)
                    local function v124() -- line: 990
                        -- upvalues: p99 (copy), p100 (copy), Rewards (copy), Player (copy), Reveal (ref)
                        if Reveal then
                            local Box = p100.Box

                            Reveal:Play(Player, Box, Rewards)
                        else
                            p99:RunChestAnimation(Player, p100.Box, Rewards)
                        end
                    end

                    local ok, result = pcall(v124)

                    if not ok then
                        warn(string.format("jojo_unbox_anim_error: %s", (tostring(result))))
                    end

                    p99:Finish(Ticket2, v122)
                end)
            end
        end
    end
end

function t3.Init(p101) -- line: 1004
    p101._busy = false
    p101._acked = {}
    p101._sending = {}
    p101.Events.Client("JoJoUnbox"):Connect(function(p102, p103) -- line: 1009
        -- upvalues: p101 (copy)
        if p102 == "Rolled" then
            p101:OnRolled(p103)
        elseif p102 == "Granted" then
            p101:OnGranted(p103)
        end
    end)
end

return t3
