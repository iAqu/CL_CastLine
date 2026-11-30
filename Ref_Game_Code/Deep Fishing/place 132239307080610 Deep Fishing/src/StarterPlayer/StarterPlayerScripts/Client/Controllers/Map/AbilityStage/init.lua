-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local AbilityConfig = require(ReplicatedStorage.Shared.Config.AbilityConfig)
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local RevealFX = require(script:WaitForChild("RevealFX"))
local t1 = {
    "Vignette",
    "Misc"
}
local v1 = Color3.fromRGB(80, 200, 255)
local v2 = Color3.fromRGB(3, 10, 26)
local v3 = Color3.fromRGB(8, 32, 62)
local v4 = Color3.fromRGB(10, 46, 78)
local v5 = Color3.fromRGB(8, 26, 50)
local v6 = Color3.fromRGB(14, 40, 74)
local v7 = Color3.fromRGB(9, 27, 52)
local v8 = Color3.fromRGB(150, 215, 255)
local v9 = Color3.fromRGB(150, 220, 255)
local t2 = {
    {
        X = -17,
        Z = -20,
        Width = 7
    },
    {
        X = -8,
        Z = -14,
        Width = 5
    },
    {
        X = 3,
        Z = -24,
        Width = 9
    },
    {
        X = 12,
        Z = -13,
        Width = 5
    },
    {
        X = 20,
        Z = -19,
        Width = 7
    }
}
local t3 = {
    "LuaSourceContainer",
    "Tool",
    "ForceField",
    "BillboardGui",
    "Sound",
    "ProximityPrompt",
    "Highlight",
    "Trail",
    "Beam"
}
local t4 = {
    Orbs = "Not enough Spirit Orbs",
    Busy = "Still rolling, one moment",
    NotOwned = "You don't own that ability yet",
    Timeout = "No answer, try again"
}
local LocalPlayer = Players.LocalPlayer
local t5 = {}

local function part(p1, p2, p3, p4) -- line: 84
    local Part = Instance.new("Part")

    Part.Name = p1
    Part.Size = p2
    Part.CFrame = p3
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.SmoothPlastic
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.Parent = p4

    return Part
end

local function surface(p5, p6) -- line: 101
    local SurfaceGui = Instance.new("SurfaceGui")

    SurfaceGui.Face = p6
    SurfaceGui.LightInfluence = 0
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    SurfaceGui.PixelsPerStud = 4
    SurfaceGui.Parent = p5

    return SurfaceGui
end

local function isStripped(p7) -- line: 111
    -- upvalues: t3 (copy)
    for _, v10 in ipairs(t3) do
        if p7:IsA(v10) then
            return true
        end
    end

    return false
end

function t5.Panel(p8) -- line: 120
    return p8.UI:Get("Abilities")
end

function t5.Refuse(p9, p10) -- line: 124
    p9.Utils.Messaging.Notification({
        Style = "Error",
        Duration = 4,
        Text = p10
    })
end

function t5.ColorOf(p11, p12) -- line: 128
    -- upvalues: AbilityConfig (copy), v1 (copy)
    local v11 = AbilityConfig.Get(p12)

    if not v11 then
        return v1
    end

    local v12 = p11.Content.Colors:RarityToColor3(v11.Rarity)
    local _, _, v13 = v12:ToHSV()

    if v13 < 0.3 then
        return (Color3.fromRGB(235, 235, 255))
    end

    return v12
end

function t5.Open(p13) -- line: 138
    local v14 = p13:Panel()

    if v14 and not v14:IsOpened() then
        if workspace.CurrentCamera.CameraType ~= Enum.CameraType.Scriptable or p13.Saved then
            v14:Open()
        else
            p13:Refuse("Close what you have open first!")
        end
    end
end

function t5.BuildStage(_) -- line: 150
    -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy), v9 (copy), t2 (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = "AbilityStage"

    local v15 = CFrame.new((Vector3.new(20000, 3000, 20000)))
    local v16 = v15 * CFrame.new(0, 0, 13)
    local v17 = v15 * CFrame.new(0, 80, 0)
    local Part = Instance.new("Part")

    Part.Name = "Roof"
    Part.Size = Vector3.new(600, 2, 600)
    Part.CFrame = v17
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.SmoothPlastic
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.Parent = Folder
    Part.Color = Color3.new(0, 0, 0)
    Part.CastShadow = true

    local v18 = CFrame.lookAt(Vector3.new(20000, 3010, 19966), v16.Position + Vector3.new(0, 10, 0))
    local Part2 = Instance.new("Part")

    Part2.Name = "Backdrop"
    Part2.Size = Vector3.new(260, 160, 1)
    Part2.CFrame = v18
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Material = Enum.Material.SmoothPlastic
    Part2.TopSurface = Enum.SurfaceType.Smooth
    Part2.BottomSurface = Enum.SurfaceType.Smooth
    Part2.Parent = Folder
    Part2.Color = v2

    local Front = Enum.NormalId.Front
    local SurfaceGui = Instance.new("SurfaceGui")

    SurfaceGui.Face = Front
    SurfaceGui.LightInfluence = 0
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    SurfaceGui.PixelsPerStud = 4
    SurfaceGui.Parent = Part2

    local Frame = Instance.new("Frame")

    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame.BorderSizePixel = 0
    Frame.Parent = SurfaceGui

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Rotation = 90
    UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, v2),
        ColorSequenceKeypoint.new(0.45, v3),
        ColorSequenceKeypoint.new(1, v4)
    })
    UIGradient.Parent = Frame

    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.Name = "Glow"
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Position = UDim2.fromScale(0.5, 0.55)
    ImageLabel.Size = UDim2.fromScale(0.4, 0.6)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = "rbxassetid://102187711571999"
    ImageLabel.ImageColor3 = v1
    ImageLabel.ImageTransparency = 0.6
    ImageLabel.Parent = Frame

    for v19, v20 in ipairs({ 0, 90 }) do
        local Frame = Instance.new("Frame")

        Frame.Name = "Shade" .. v19
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.Position = UDim2.fromScale(0.5, 0.5)
        Frame.Size = UDim2.fromScale(1, 1)
        Frame.BackgroundColor3 = Color3.new(0, 0, 0)
        Frame.BorderSizePixel = 0
        Frame.ZIndex = 2
        Frame.Parent = SurfaceGui

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Rotation = v20

        if v20 == 0 then
            UIGradient.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.1),
                NumberSequenceKeypoint.new(0.35, 1),
                NumberSequenceKeypoint.new(0.65, 1),
                NumberSequenceKeypoint.new(1, 0.1)
            })
        else
            UIGradient.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.2),
                NumberSequenceKeypoint.new(0.35, 1),
                NumberSequenceKeypoint.new(0.45, 1),
                NumberSequenceKeypoint.new(0.58, 0.4),
                NumberSequenceKeypoint.new(1, 0.4)
            })
        end

        UIGradient.Parent = Frame
    end

    local v21 = v15 * CFrame.new(0, -2.7, 0)
    local Part3 = Instance.new("Part")

    Part3.Name = "Floor"
    Part3.Size = Vector3.new(300, 1, 300)
    Part3.CFrame = v21
    Part3.Anchored = true
    Part3.CanCollide = false
    Part3.CanQuery = false
    Part3.CanTouch = false
    Part3.CastShadow = false
    Part3.Material = Enum.Material.SmoothPlastic
    Part3.TopSurface = Enum.SurfaceType.Smooth
    Part3.BottomSurface = Enum.SurfaceType.Smooth
    Part3.Parent = Folder
    Part3.Color = v5

    local Top = Enum.NormalId.Top
    local SurfaceGui2 = Instance.new("SurfaceGui")

    SurfaceGui2.Face = Top
    SurfaceGui2.LightInfluence = 0
    SurfaceGui2.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    SurfaceGui2.PixelsPerStud = 4
    SurfaceGui2.Parent = Part3
    SurfaceGui2.PixelsPerStud = 2

    local Frame2 = Instance.new("Frame")

    Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame2.Position = UDim2.fromScale(0.5, 0.5)
    Frame2.Size = UDim2.fromScale(1, 1)
    Frame2.BackgroundColor3 = v5
    Frame2.BorderSizePixel = 0
    Frame2.Parent = SurfaceGui2

    local clone = ImageLabel:Clone()

    clone.Name = "Pool"
    clone.Position = UDim2.fromScale(0.5, 0.5)
    clone.Size = UDim2.fromScale(0.08, 0.08)
    clone.ImageTransparency = 0.55
    clone.Parent = Frame2

    for v22, v23 in ipairs({ 0, 90 }) do
        local Frame = Instance.new("Frame")

        Frame.Name = "Shade" .. v22
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.Position = UDim2.fromScale(0.5, 0.5)
        Frame.Size = UDim2.fromScale(1, 1)
        Frame.BackgroundColor3 = Color3.new(0, 0, 0)
        Frame.BorderSizePixel = 0
        Frame.ZIndex = 2
        Frame.Parent = SurfaceGui2

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Rotation = v23
        UIGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.55),
            NumberSequenceKeypoint.new(0.38, 0.7),
            NumberSequenceKeypoint.new(0.47, 1),
            NumberSequenceKeypoint.new(0.53, 1),
            NumberSequenceKeypoint.new(0.62, 0.7),
            NumberSequenceKeypoint.new(1, 0.55)
        })
        UIGradient.Parent = Frame
    end

    local v24 = v15 * CFrame.new(0, -1.9000000000000001, 0) * CFrame.Angles(0, 0, 1.5707963267948966)
    local Part4 = Instance.new("Part")

    Part4.Name = "PedestalBase"
    Part4.Size = Vector3.new(0.6, 10, 10)
    Part4.CFrame = v24
    Part4.Anchored = true
    Part4.CanCollide = false
    Part4.CanQuery = false
    Part4.CanTouch = false
    Part4.CastShadow = false
    Part4.Material = Enum.Material.SmoothPlastic
    Part4.TopSurface = Enum.SurfaceType.Smooth
    Part4.BottomSurface = Enum.SurfaceType.Smooth
    Part4.Parent = Folder
    Part4.Shape = Enum.PartType.Cylinder
    Part4.Color = v7

    local v25 = v15 * CFrame.new(0, -1.3, 0) * CFrame.Angles(0, 0, 1.5707963267948966)
    local Part5 = Instance.new("Part")

    Part5.Name = "Pedestal"
    Part5.Size = Vector3.new(0.6, 7.5, 7.5)
    Part5.CFrame = v25
    Part5.Anchored = true
    Part5.CanCollide = false
    Part5.CanQuery = false
    Part5.CanTouch = false
    Part5.CastShadow = false
    Part5.Material = Enum.Material.SmoothPlastic
    Part5.TopSurface = Enum.SurfaceType.Smooth
    Part5.BottomSurface = Enum.SurfaceType.Smooth
    Part5.Parent = Folder
    Part5.Shape = Enum.PartType.Cylinder
    Part5.Color = v6

    local t6 = {}

    for _, v26 in ipairs({
            {
                Size = 10.12,
                Y = -1.9000000000000001,
                Transparency = 0.6
            },
            {
                Size = 7.62,
                Y = -1.3,
                Transparency = 0.35
            }
        }) do
        local v27 = Vector3.new(0.12, v26.Size, v26.Size)
        local v28 = v15 * CFrame.new(0, v26.Y, 0) * CFrame.Angles(0, 0, 1.5707963267948966)
        local Part = Instance.new("Part")

        Part.Name = "Ring"
        Part.Size = v27
        Part.CFrame = v28
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Material = Enum.Material.SmoothPlastic
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        Part.Parent = Folder
        Part.Shape = Enum.PartType.Cylinder
        Part.Material = Enum.Material.Neon
        Part.Color = v1
        Part.Transparency = v26.Transparency
        table.insert(t6, Part)
    end

    local v29 = v15 * CFrame.new(0, -1, 0)
    local Part6 = Instance.new("Part")

    Part6.Name = "Sparkles"
    Part6.Size = Vector3.new(6, 0.2, 6)
    Part6.CFrame = v29
    Part6.Anchored = true
    Part6.CanCollide = false
    Part6.CanQuery = false
    Part6.CanTouch = false
    Part6.CastShadow = false
    Part6.Material = Enum.Material.SmoothPlastic
    Part6.TopSurface = Enum.SurfaceType.Smooth
    Part6.BottomSurface = Enum.SurfaceType.Smooth
    Part6.Parent = Folder
    Part6.Transparency = 1

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    ParticleEmitter.Rate = 3
    ParticleEmitter.Lifetime = NumberRange.new(2, 3)
    ParticleEmitter.Speed = NumberRange.new(1, 2)
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top
    ParticleEmitter.SpreadAngle = Vector2.new(10, 10)
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.2, 0.22),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.Transparency = NumberSequence.new(0.35)
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.Color = ColorSequence.new(v1)
    ParticleEmitter.Parent = Part6

    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, 3, 0)
    Attachment.Parent = Part6

    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    ParticleEmitter2.Rate = 0
    ParticleEmitter2.Lifetime = NumberRange.new(0.6, 1.1)
    ParticleEmitter2.Speed = NumberRange.new(8, 14)
    ParticleEmitter2.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter2.Drag = 4
    ParticleEmitter2.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.5),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter2.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.Color = ColorSequence.new(v1)
    ParticleEmitter2.Parent = Attachment

    local v30 = v15 * CFrame.new(0, -2.2, -16)
    local Part7 = Instance.new("Part")

    Part7.Name = "Bubbles"
    Part7.Size = Vector3.new(56, 0.2, 18)
    Part7.CFrame = v30
    Part7.Anchored = true
    Part7.CanCollide = false
    Part7.CanQuery = false
    Part7.CanTouch = false
    Part7.CastShadow = false
    Part7.Material = Enum.Material.SmoothPlastic
    Part7.TopSurface = Enum.SurfaceType.Smooth
    Part7.BottomSurface = Enum.SurfaceType.Smooth
    Part7.Parent = Folder
    Part7.Transparency = 1

    local ParticleEmitter3 = Instance.new("ParticleEmitter")

    ParticleEmitter3.Texture = "rbxassetid://118811675581971"
    ParticleEmitter3.Rate = 7
    ParticleEmitter3.Lifetime = NumberRange.new(6, 9)
    ParticleEmitter3.Speed = NumberRange.new(2, 3.5)
    ParticleEmitter3.EmissionDirection = Enum.NormalId.Top
    ParticleEmitter3.SpreadAngle = Vector2.new(6, 6)
    ParticleEmitter3.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.15),
        NumberSequenceKeypoint.new(1, 0.45)
    })
    ParticleEmitter3.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.1, 0.45),
        NumberSequenceKeypoint.new(0.8, 0.55),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter3.LightEmission = 0.5
    ParticleEmitter3.Color = ColorSequence.new(v9)
    ParticleEmitter3.Parent = Part7

    local v31 = v15 * CFrame.new(0, 6, -9)
    local Part8 = Instance.new("Part")

    Part8.Name = "Motes"
    Part8.Size = Vector3.new(44, 18, 14)
    Part8.CFrame = v31
    Part8.Anchored = true
    Part8.CanCollide = false
    Part8.CanQuery = false
    Part8.CanTouch = false
    Part8.CastShadow = false
    Part8.Material = Enum.Material.SmoothPlastic
    Part8.TopSurface = Enum.SurfaceType.Smooth
    Part8.BottomSurface = Enum.SurfaceType.Smooth
    Part8.Parent = Folder
    Part8.Transparency = 1

    local ParticleEmitter4 = Instance.new("ParticleEmitter")

    ParticleEmitter4.Texture = "rbxassetid://12930785601"
    ParticleEmitter4.Rate = 4
    ParticleEmitter4.Lifetime = NumberRange.new(4, 6)
    ParticleEmitter4.Speed = NumberRange.new(0.2, 0.5)
    ParticleEmitter4.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter4.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.3),
        NumberSequenceKeypoint.new(1, 0.6)
    })
    ParticleEmitter4.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.3, 0.6),
        NumberSequenceKeypoint.new(0.7, 0.6),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter4.LightEmission = 1
    ParticleEmitter4.Color = ColorSequence.new(v9)
    ParticleEmitter4.Parent = Part8

    local Part9 = Instance.new("Part")

    Part9.Name = "Rays"
    Part9.Size = Vector3.new(1, 1, 1)
    Part9.CFrame = v15
    Part9.Anchored = true
    Part9.CanCollide = false
    Part9.CanQuery = false
    Part9.CanTouch = false
    Part9.CastShadow = false
    Part9.Material = Enum.Material.SmoothPlastic
    Part9.TopSurface = Enum.SurfaceType.Smooth
    Part9.BottomSurface = Enum.SurfaceType.Smooth
    Part9.Parent = Folder
    Part9.Transparency = 1

    local t7 = {}

    for v32, v33 in ipairs(t2) do
        local Attachment = Instance.new("Attachment")

        Attachment.Position = Vector3.new(v33.X - 6, 45, v33.Z)
        Attachment.Parent = Part9

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Position = Vector3.new(v33.X, -2.2, v33.Z)
        Attachment2.Parent = Part9

        local Beam = Instance.new("Beam")

        Beam.Attachment0 = Attachment
        Beam.Attachment1 = Attachment2
        Beam.FaceCamera = true
        Beam.Width0 = v33.Width * 0.6
        Beam.Width1 = v33.Width
        Beam.LightEmission = 1
        Beam.LightInfluence = 0
        Beam.Color = ColorSequence.new(v8)
        Beam.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.35, 0.9),
            NumberSequenceKeypoint.new(0.75, 0.93),
            NumberSequenceKeypoint.new(1, 1)
        })
        Beam.Segments = 2
        Beam.Parent = Part9
        table.insert(t7, {
            Attachment = Attachment,
            Rest = Attachment.Position,
            Phase = v32 * 1.7
        })
    end

    local v35 = v15 * CFrame.new(0, 4, 6)
    local Part10 = Instance.new("Part")

    Part10.Name = "Lights"
    Part10.Size = Vector3.new(1, 1, 1)
    Part10.CFrame = v35
    Part10.Anchored = true
    Part10.CanCollide = false
    Part10.CanQuery = false
    Part10.CanTouch = false
    Part10.CastShadow = false
    Part10.Material = Enum.Material.SmoothPlastic
    Part10.TopSurface = Enum.SurfaceType.Smooth
    Part10.BottomSurface = Enum.SurfaceType.Smooth
    Part10.Parent = Folder
    Part10.Transparency = 1

    local PointLight = Instance.new("PointLight")

    PointLight.Brightness = 1
    PointLight.Range = 18
    PointLight.Color = Color3.fromRGB(220, 235, 255)
    PointLight.Parent = Part10

    local v36 = v15 * CFrame.new(0, 3, -3)
    local Part11 = Instance.new("Part")

    Part11.Name = "Rim"
    Part11.Size = Vector3.new(1, 1, 1)
    Part11.CFrame = v36
    Part11.Anchored = true
    Part11.CanCollide = false
    Part11.CanQuery = false
    Part11.CanTouch = false
    Part11.CastShadow = false
    Part11.Material = Enum.Material.SmoothPlastic
    Part11.TopSurface = Enum.SurfaceType.Smooth
    Part11.BottomSurface = Enum.SurfaceType.Smooth
    Part11.Parent = Folder
    Part11.Transparency = 1

    local PointLight2 = Instance.new("PointLight")

    PointLight2.Brightness = 1.5
    PointLight2.Range = 10
    PointLight2.Color = v1
    PointLight2.Parent = Part11

    return {
        Top = 2999,
        Folder = Folder,
        Base = v15,
        Glow = ImageLabel,
        Pool = clone,
        Rings = t6,
        Rays = t7,
        Sparkles = ParticleEmitter,
        Burst = ParticleEmitter2,
        Rim = PointLight2
    }
end

function t5.StepRays(p15) -- line: 371
    local Stage = p15.Stage

    if p15.Live and Stage then
        local elapsed = os.clock()

        for _, v37 in ipairs(Stage.Rays) do
            v37.Attachment.Position = v37.Rest + Vector3.new(math.sin(elapsed * 0.12 + v37.Phase) * 2.5, 0, 0)
        end
    end
end

function t5.GuardTools(p16) -- line: 382
    -- upvalues: LocalPlayer (copy)
    p16:DropGuard()

    local Character = LocalPlayer.Character

    if Character then
        local Humanoid = Character:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            Humanoid:UnequipTools()
            p16.ToolGuard = Character.ChildAdded:Connect(function(p17) -- line: 390
                -- upvalues: p16 (copy), Humanoid (copy)
                if p17:IsA("Tool") then
                    task.defer(function() -- line: 392
                        -- upvalues: p16 (copy), Humanoid (copy)
                        if p16.Active and Humanoid.Parent then
                            Humanoid:UnequipTools()
                        end
                    end)
                end
            end)
        end
    end
end

function t5.DropGuard(p18) -- line: 401
    if p18.ToolGuard then
        p18.ToolGuard:Disconnect()
        p18.ToolGuard = nil
    end
end

function t5.SpawnClone(p19) -- line: 408
    -- upvalues: v1 (copy), t3 (copy), LocalPlayer (copy)
    local Stage = p19.Stage
    local Character = LocalPlayer.Character

    if Stage and Character then
        local Animate = Character:FindFirstChild("Animate")
        local idle = Animate and Animate:FindFirstChild("idle")
        local Animation = idle and idle:FindFirstChildWhichIsA("Animation")
        local v40 = if Animation then Animation.AnimationId else "rbxassetid://507766388"
        local Archivable = Character.Archivable

        Character.Archivable = true

        local clone = Character:Clone()

        Character.Archivable = Archivable

        if not clone then
            return
        end

        for _, descendant in ipairs(clone:GetDescendants()) do
            local v41 = false
            local v42

            for _, v43 in ipairs(t3) do
                if descendant:IsA(v43) then
                    v42 = true
                    v41 = true
                    break
                end
            end

            if not v41 then
                v42 = false
            end

            if v42 then
                descendant:Destroy()
            end
        end

        local Humanoid = clone:FindFirstChildOfClass("Humanoid")
        local HumanoidRootPart = clone:FindFirstChild("HumanoidRootPart")

        if not Humanoid or not HumanoidRootPart or not HumanoidRootPart:IsA("BasePart") then
            clone:Destroy()

            return
        end

        clone.Name = "AbilityAvatar"
        clone.PrimaryPart = HumanoidRootPart
        Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        Humanoid.EvaluateStateMachine = false

        for _, descendant in ipairs(clone:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = descendant == HumanoidRootPart
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
                descendant.LocalTransparencyModifier = 0
            end
        end

        local v44 = if Humanoid.RigType == Enum.HumanoidRigType.R6 then 2 else Humanoid.HipHeight
        local v46 = Vector3.new(20000, Stage.Top + v44 + HumanoidRootPart.Size.Y / 2, 20000)
        local v47 = CFrame.lookAt(v46, v46 + Vector3.new(0, 0, 1)) * CFrame.Angles(0, -0.20943951023931956, 0)

        clone:PivotTo(v47)
        clone.Parent = Stage.Folder

        local Highlight = Instance.new("Highlight")

        Highlight.Adornee = clone
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
        Highlight.FillTransparency = 1
        Highlight.OutlineTransparency = 1
        Highlight.FillColor = Color3.new(1, 1, 1)
        Highlight.OutlineColor = v1
        Highlight.Parent = clone

        local Animator = Humanoid:FindFirstChildOfClass("Animator")
        local Animator2 = Animator

        if not Animator then
            local Animator = Instance.new("Animator")

            Animator2 = Animator
            Animator.Parent = Humanoid
        end

        local Animation2 = Instance.new("Animation")

        Animation2.AnimationId = v40

        local function v48() -- line: 472
            -- upvalues: Animator2 (ref), Animation2 (copy)
            return Animator2:LoadAnimation(Animation2)
        end

        local ok, result = pcall(v48)

        if not ok or not result then
            warn(string.format("ability_stage_idle_failed: %s", (tostring(result))))
        else
            result.Looped = true
            result:Play(0)
        end

        p19.Avatar = {
            Model = clone,
            Pivot = v47,
            Focus = v46 + Vector3.new(0, 0.4, 0),
            Highlight = Highlight
        }
    end
end

function t5.ClearClone(p20) -- line: 485
    if p20.Avatar then
        p20.Avatar.Model:Destroy()
        p20.Avatar = nil
    end
end

function t5.Preview(p21, p22) -- line: 492
    -- upvalues: TweenService (copy)
    local Stage = p21.Stage

    if not Stage then
        return
    end

    local v49 = p21:ColorOf(p22)
    local v50 = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    TweenService:Create(Stage.Glow, v50, {
        ImageColor3 = v49
    }):Play()
    TweenService:Create(Stage.Pool, v50, {
        ImageColor3 = v49
    }):Play()

    for _, v51 in ipairs(Stage.Rings) do
        TweenService:Create(v51, v50, {
            Color = v49
        }):Play()
    end

    TweenService:Create(Stage.Rim, v50, {
        Color = v49
    }):Play()
    Stage.Sparkles.Color = ColorSequence.new(v49)
    Stage.Burst.Color = ColorSequence.new(v49)

    if p21.Avatar then
        p21.Avatar.Highlight.OutlineColor = v49
    end
end

function t5.FadeGui(p23) -- line: 512
    -- upvalues: LocalPlayer (copy)
    if p23.Fade and p23.Fade.Parent then
        return p23.Fade
    end

    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "AbilityFade"
    ScreenGui.DisplayOrder = 100
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ResetOnSpawn = false

    local Frame = Instance.new("Frame")

    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Active = false
    Frame.Parent = ScreenGui
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    p23.Fade = Frame

    return Frame
end

function t5.FadeTo(p24, p25, p26) -- line: 535
    -- upvalues: TweenService (copy)
    local tween = TweenService:Create(p24:FadeGui(), TweenInfo.new(p26, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
        BackgroundTransparency = p25
    })

    tween:Play()

    return tween
end

function t5.HideInterface(p27) -- line: 541
    -- upvalues: HideAll (copy), t1 (copy), LocalPlayer (copy)
    local t9 = {}
    local LayerCollector = p27:Panel().Frame:FindFirstAncestorWhichIsA("LayerCollector")

    if LayerCollector then
        table.insert(t9, LayerCollector)
    end

    local LayerCollector2 = p27:FadeGui():FindFirstAncestorWhichIsA("LayerCollector")

    if LayerCollector2 then
        table.insert(t9, LayerCollector2)
    end

    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

    for _, v52 in ipairs(t1) do
        local v53 = PlayerGui and PlayerGui:FindFirstChild(v52)

        if v53 then
            table.insert(t9, v53)
        end
    end

    HideAll.Push("AbilityStage", t9)
end

function t5.ClearScreenEffect(_) -- line: 561
    -- upvalues: Lighting (copy), TweenService (copy)
    local Blur = Lighting:FindFirstChild("Blur")

    if Blur and Blur:IsA("BlurEffect") then
        Blur.Enabled = false
    end

    TweenService:Create(workspace.CurrentCamera, TweenInfo.new(0), {
        FieldOfView = 50
    }):Play()
end

function t5.TakeCamera(p29) -- line: 570
    local CurrentCamera = workspace.CurrentCamera

    if not p29.Saved then
        local CameraType = CurrentCamera.CameraType

        if CameraType == Enum.CameraType.Scriptable then
            CameraType = Enum.CameraType.Custom
        end

        p29.Saved = {
            Type = CameraType,
            CFrame = CurrentCamera.CFrame,
            Fov = CurrentCamera.FieldOfView
        }
    end

    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    p29.Push = 0
    p29.PushTarget = 0
    p29:ClearScreenEffect()
    p29.Live = true
    p29:StepCamera(0)
end

function t5.GiveCamera(p30) -- line: 587
    -- upvalues: TweenService (copy)
    local CurrentCamera = workspace.CurrentCamera
    local Saved = p30.Saved

    p30.Live = false
    p30.Saved = nil

    if not Saved then
        return
    end

    TweenService:Create(CurrentCamera, TweenInfo.new(0), {
        FieldOfView = Saved.Fov
    }):Play()
    CurrentCamera.CFrame = Saved.CFrame
    CurrentCamera.CameraType = Saved.Type
end

function t5.StepCamera(p31, p32) -- line: 600
    local Avatar = p31.Avatar

    if not p31.Live or not Avatar then
        return
    end

    p31.Push = p31.Push + (p31.PushTarget - p31.Push) * (1 - math.exp(-p32 * 5))

    local elapsed = os.clock()
    local v60 = Vector3.new(math.sin(elapsed * 0.35) * 0.25, math.sin(elapsed * 0.35 * 0.7) * 0.25 * 0.4, 0)
    local v62 = Avatar.Focus + Vector3.new(0, 1.2, 13 - p31.Push) + v60

    workspace.CurrentCamera.CFrame = CFrame.lookAt(v62, Avatar.Focus)
end

function t5.StepSpin(p33) -- line: 612
    -- upvalues: Smoothstep (copy)
    local Avatar, Spin = p33.Avatar, p33.Spin

    if Avatar and Spin then
        local v64 = Smoothstep((math.clamp((os.clock() - Spin.Start) / Spin.Duration, 0, 1)))

        Avatar.Model:PivotTo(Avatar.Pivot * CFrame.Angles(0, v64 * 3.141592653589793 * 2, 0))

        if v64 >= 1 then
            p33.Spin = nil
        end
    end
end

function t5.Enter(p34) -- line: 625
    -- upvalues: AbilityConfig (copy)
    if p34.Active then
        return
    end

    local v65 = p34:Panel()

    if workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable and not p34.Saved then
        v65:Close()
        p34:Refuse("Close what you have open first!")

        return
    end

    p34.Active = true
    p34.Transition = {}

    if not p34.Frozen then
        p34.Frozen = true
        p34.Controllers.Character:Freeze()
    end

    p34:GuardTools()
    p34:HideInterface()

    if not p34.Stage then
        p34.Stage = p34:BuildStage()
    end

    p34:ClearClone()
    p34:SpawnClone()
    p34:Preview(AbilityConfig.Equipped(p34.PlayerData:Get() or {}))
    p34:FadeGui().BackgroundTransparency = 0
    p34.Stage.Folder.Parent = workspace
    p34:TakeCamera()
    p34:FadeTo(1, 0.3)
end

function t5.Exit(p35) -- line: 656
    -- upvalues: HideAll (copy), RevealFX (copy)
    if p35.Active then
        p35.Active = false
        p35:DropGuard()
        p35.Waiting = nil
        p35.RevealToken = {}
        p35.Revealing = false
        p35.Spin = nil
        RevealFX.Clear(0.2)

        local t10 = {}

        p35.Transition = t10
        p35:FadeTo(0, 0.2).Completed:Once(function() -- line: 670
            -- upvalues: p35 (copy), t10 (copy), HideAll (copy)
            if p35.Transition ~= t10 then
                return
            end

            p35:GiveCamera()

            if p35.Frozen then
                p35.Frozen = false
                p35.Controllers.Character:Unfreeze()
            end

            p35:ClearClone()

            if p35.Stage then
                p35.Stage.Folder.Parent = nil
            end

            HideAll.Pop("AbilityStage")
            p35.UI.Screen:Effect(#p35.UI.Manager.Opened.Frames > 0)
            p35:FadeTo(1, 0.3)
        end)
    end
end

function t5.Release(p36) -- line: 689
    local v66 = p36:Panel()

    if v66 and v66:IsOpened() then
        v66:Close()
    end

    p36:Exit()
end

function t5.RequestRoll(p37, p38) -- line: 697
    if not p37.Active or p37.Waiting or p37.Revealing then
        return false
    end

    local t11 = {}

    p37.Waiting = t11
    p37.Events.Client("Ability"):Fire(true, "Roll", p38)
    task.delay(6, function() -- line: 704
        -- upvalues: p37 (copy), t11 (copy)
        if p37.Waiting == t11 then
            p37.Waiting = nil
            p37:Panel():OnDenied("No answer, try again")
        end
    end)

    return true
end

function t5.Reveal(p39, p40) -- line: 713
    -- upvalues: TweenService (copy), AbilityConfig (copy), RevealFX (copy)
    local t12 = {}

    p39.RevealToken = t12
    p39.Revealing = true

    local v67 = p39:Panel()
    local v68 = (p40.Results or {})[p40.Best or 1]
    local v69 = if v67.Skip then 0.25 else 0.9
    local Stage = p39.Stage

    p39.PushTarget = 2.2
    p39.Spin = {
        Start = os.clock(),
        Duration = v69
    }

    local Begin, t13, v70, v71

    if v68 then
        local v72 = AbilityConfig.Get(v68.Name)

        if v72 then
            Begin = RevealFX.Begin
            t13 = {
                Stage = Stage,
                Avatar = p39.Avatar,
                Name = v68.Name,
                Rarity = v72.Rarity,
                Color = p39:ColorOf(v68.Name),
                Charge = v69
            }
            v70 = v67.Skip == true
            v71 = false
        else
            v71 = true
        end
    else
        v71 = true
    end

    local v73

    if not v71 then
        t13.Short = v70
        v73 = Begin(t13)
    end

    if Stage then
        TweenService:Create(Stage.Glow, TweenInfo.new(v69, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            ImageTransparency = 0.2
        }):Play()
    end

    task.delay(v69, function() -- line: 737
        -- upvalues: p39 (copy), p40 (copy), t12 (copy), v67 (copy), v68 (copy), Stage (copy), v73 (ref), TweenService (copy), RevealFX (copy)
        if p39.RevealToken ~= t12 then
            return
        end

        p39.Revealing = false
        p39.PushTarget = 0

        if v68 then
            p39:Preview(v68.Name)
        end

        RevealFX.Release(v73)

        if Stage then
            Stage.Burst:Emit(30)
            TweenService:Create(Stage.Glow, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageTransparency = 0.6
            }):Play()
        end

        local Avatar = p39.Avatar

        if Avatar then
            Avatar.Highlight.FillTransparency = 0.35
            Avatar.Highlight.OutlineTransparency = 0.2
            TweenService:Create(Avatar.Highlight, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                FillTransparency = 1
            }):Play()
            TweenService:Create(Avatar.Highlight, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                OutlineTransparency = 1
            }):Play()
        end

        v67:OnResult(p40)
    end)
end

function t5.OnResult(p41, p42) -- line: 762
    p41.Waiting = nil

    if p41.Active then
        p41:Reveal(p42)
    end
end

function t5.OnEquipped(p43, p44) -- line: 770
    if p43.Active then
        p43:Preview(p44)
        p43:Panel():SetStatus("Equipped " .. p44)
    end
end

function t5.OnDenied(p45, p46) -- line: 778
    -- upvalues: t4 (copy)
    p45.Waiting = nil

    local v74 = t4[p46] or "No answer, try again"

    if p45.Active then
        p45:Panel():OnDenied(v74)
    else
        p45:Refuse(v74)
    end
end

function t5.WatchPanel(p47) -- line: 788
    local v75 = os.clock() + 10

    while os.clock() < v75 and not p47.UI.OnFrameOpened do
        task.wait(0.1)
    end

    if p47.UI.OnFrameOpened then
        p47.UI.OnFrameOpened.Event:Connect(function() -- line: 797
            -- upvalues: p47 (copy)
            task.defer(function() -- line: 798
                -- upvalues: p47 (copy)
                if p47:Panel():IsOpened() then
                    p47:Enter()
                else
                    p47:Exit()
                end
            end)
        end)
    else
        warn("ability_stage_no_ui_event: UI.OnFrameOpened never arrived, the ability screen cannot take the camera")
    end
end

function t5.WatchCharacter(p48, p49) -- line: 808
    local v76 = p49:WaitForChild("Humanoid", 10)

    if v76 and v76:IsA("Humanoid") then
        v76.Died:Connect(function() -- line: 813
            -- upvalues: p48 (copy)
            p48:Release()
        end)
    end
end

function t5.Init(p50) -- line: 818
    -- upvalues: RunService (copy), LocalPlayer (copy)
    p50.Stage = nil
    p50.Avatar = nil
    p50.Fade = nil
    p50.Saved = nil
    p50.Live = false
    p50.Active = false
    p50.Frozen = false
    p50.Waiting = nil
    p50.Revealing = false
    p50.RevealToken = {}
    p50.Transition = {}
    p50.Spin = nil
    p50.ToolGuard = nil
    p50.Push = 0
    p50.PushTarget = 0
    RunService.RenderStepped:Connect(function(p51) -- line: 834
        -- upvalues: p50 (copy)
        p50:StepSpin()
        p50:StepRays()
        p50:StepCamera(p51)
    end)
    task.spawn(function() -- line: 839
        -- upvalues: p50 (copy)
        p50:WatchPanel()
    end)

    if LocalPlayer.Character then
        task.spawn(function() -- line: 843
            -- upvalues: p50 (copy), LocalPlayer (copy)
            p50:WatchCharacter(LocalPlayer.Character)
        end)
    end

    LocalPlayer.CharacterAdded:Connect(function(p52) -- line: 847
        -- upvalues: p50 (copy)
        p50:Release()
        p50:WatchCharacter(p52)
    end)
end

return t5
