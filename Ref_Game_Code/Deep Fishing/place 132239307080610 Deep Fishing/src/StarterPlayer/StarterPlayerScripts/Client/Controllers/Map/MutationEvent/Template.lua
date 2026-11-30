-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local v1 = RunService:IsClient()
local t1 = {
    Atmosphere = {
        Density = 0.25,
        Glare = 0.2,
        Haze = 1.5,
        Color = Color3.fromRGB(180, 50, 50),
        Decay = Color3.fromRGB(100, 25, 35)
    },
    ColorCorrection = {
        Saturation = 0.1,
        Brightness = 0.08,
        Contrast = 0.15,
        TintColor = Color3.fromRGB(255, 230, 225)
    },
    Bloom = {
        Intensity = 0.6,
        Size = 24,
        Threshold = 0.95
    },
    Blur = {
        Size = 0
    },
    SunRays = {
        Intensity = 0,
        Spread = 0.5
    },
    Lighting = {
        Brightness = 2.5,
        ClockTime = 0,
        Ambient = Color3.fromRGB(255, 210, 211),
        OutdoorAmbient = Color3.fromRGB(100, 25, 35)
    },
    Sky = {
        MoonAngularSize = 0,
        SunAngularSize = 21
    }
}
local t2 = {
    Defaults = {},
    Pivots = {},
    DefaultsCaptured = false
}

local function tweenModel(p1, p2, p3, p4, p5) -- line: 68
    -- upvalues: TweenService (copy)
    local CFrameValue = Instance.new("CFrameValue")

    CFrameValue.Value = p1:GetPivot()
    CFrameValue.Parent = p1
    CFrameValue.Changed:Connect(function(p6) -- line: 73
        -- upvalues: p1 (copy)
        if p1 and p1.Parent then
            p1:PivotTo(p6)
        end
    end)
    TweenService:Create(CFrameValue, TweenInfo.new(p3, p4, p5), {
        Value = p2
    }):Play()
end

local function applyLighting(p7, p8) -- line: 85
    -- upvalues: TweenService (copy), Lighting (copy), v1 (copy)
    if not v1 then
        return
    end

    local v2 = TweenInfo.new(p8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local Atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

    if Atmosphere and p7.Atmosphere then
        TweenService:Create(Atmosphere, v2, p7.Atmosphere):Play()
    end

    local ColorCorrectionEffect = Lighting:FindFirstChildOfClass("ColorCorrectionEffect")

    if ColorCorrectionEffect and p7.ColorCorrection then
        TweenService:Create(ColorCorrectionEffect, v2, p7.ColorCorrection):Play()
    end

    local BloomEffect = Lighting:FindFirstChildOfClass("BloomEffect")

    if BloomEffect and p7.Bloom then
        TweenService:Create(BloomEffect, v2, p7.Bloom):Play()
    end

    local BlurEffect = Lighting:FindFirstChildOfClass("BlurEffect")

    if BlurEffect and p7.Blur then
        TweenService:Create(BlurEffect, v2, p7.Blur):Play()
    end

    local SunRaysEffect = Lighting:FindFirstChildOfClass("SunRaysEffect")

    if SunRaysEffect and p7.SunRays then
        TweenService:Create(SunRaysEffect, v2, p7.SunRays):Play()
    end

    local Sky = Lighting:FindFirstChildOfClass("Sky")

    if Sky and p7.Sky then
        TweenService:Create(Sky, v2, p7.Sky):Play()
    end

    if p7.Lighting then
        TweenService:Create(Lighting, v2, p7.Lighting):Play()
    end
end

local function setParticles(p9) -- line: 128
    -- upvalues: CollectionService (copy)
    for _, v3 in pairs(CollectionService:GetTagged("EventVFX")) do
        for _, descendant in pairs(v3:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = p9
            end
        end
    end
end

local function captureDefaults(p10) -- line: 139
    -- upvalues: Lighting (copy)
    if p10.DefaultsCaptured then
        return
    end

    p10.Defaults = {}

    local Atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

    if Atmosphere then
        p10.Defaults.Atmosphere = {
            Density = Atmosphere.Density,
            Glare = Atmosphere.Glare,
            Haze = Atmosphere.Haze,
            Color = Atmosphere.Color,
            Decay = Atmosphere.Decay
        }
    end

    local ColorCorrectionEffect = Lighting:FindFirstChildOfClass("ColorCorrectionEffect")

    if ColorCorrectionEffect then
        p10.Defaults.ColorCorrection = {
            TintColor = ColorCorrectionEffect.TintColor,
            Saturation = ColorCorrectionEffect.Saturation,
            Brightness = ColorCorrectionEffect.Brightness,
            Contrast = ColorCorrectionEffect.Contrast
        }
    end

    local BloomEffect = Lighting:FindFirstChildOfClass("BloomEffect")

    if BloomEffect then
        p10.Defaults.Bloom = {
            Intensity = BloomEffect.Intensity,
            Size = BloomEffect.Size,
            Threshold = BloomEffect.Threshold
        }
    end

    local BlurEffect = Lighting:FindFirstChildOfClass("BlurEffect")

    if BlurEffect then
        p10.Defaults.Blur = {
            Size = BlurEffect.Size
        }
    end

    local SunRaysEffect = Lighting:FindFirstChildOfClass("SunRaysEffect")

    if SunRaysEffect then
        p10.Defaults.SunRays = {
            Intensity = SunRaysEffect.Intensity,
            Spread = SunRaysEffect.Spread
        }
    end

    local Sky = Lighting:FindFirstChildOfClass("Sky")

    if Sky then
        p10.Defaults.Sky = {
            MoonAngularSize = Sky.MoonAngularSize,
            SunAngularSize = Sky.SunAngularSize
        }
    end

    p10.Defaults.Lighting = {
        Ambient = Lighting.Ambient,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        Brightness = Lighting.Brightness,
        ClockTime = Lighting.ClockTime
    }
    p10.DefaultsCaptured = true
end

function t2.End(p11) -- line: 213
    -- upvalues: tweenModel (copy), applyLighting (copy), setParticles (copy)
    setParticles(false)
    p11:Task(task.delay(3, function() -- line: 218
        -- upvalues: p11 (copy), applyLighting (copy)
        applyLighting(p11.Defaults, 3)
    end))

    local EventModel_Client = workspace:FindFirstChild("EventModel_Client")

    if EventModel_Client then
        p11:Task(task.delay(4, function() -- line: 225
            -- upvalues: p11 (copy), EventModel_Client (copy), tweenModel (copy)
            if EventModel_Client and EventModel_Client.Parent then
                tweenModel(EventModel_Client, p11.Pivots.Despawn, 1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            end
        end))
        p11:Task(task.delay(5.5, function() -- line: 231
            -- upvalues: EventModel_Client (copy)
            if EventModel_Client and EventModel_Client.Parent then
                EventModel_Client:Destroy()
            end
        end))
    end

    p11:Task(task.delay(6, function() -- line: 239
        -- upvalues: p11 (copy)
        p11:Clean()
    end))
end

function t2.Start(p12) -- line: 244
    -- upvalues: t1 (copy), tweenModel (copy), applyLighting (copy), setParticles (copy), captureDefaults (copy)
    local EventName = p12.Modules.World.PrefabFolder.Get("MutationEvents"):FindFirstChild("EventName")

    if not EventName then
        warn("[Event] Prefab not found")

        return
    end

    if not p12.DefaultsCaptured then
        captureDefaults(p12)
    end

    local clone = EventName:Clone()

    clone.Name = "EventModel_Client"

    local Pivot = clone:GetPivot()

    p12.Pivots = {
        End = Pivot,
        Initial = Pivot * CFrame.new(0, -30, 0),
        Despawn = Pivot * CFrame.new(0, -70, 0)
    }
    clone:PivotTo(p12.Pivots.Initial)
    clone.Parent = workspace
    p12:AddInstance(clone)
    tweenModel(clone, p12.Pivots.End, 1.8, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
    applyLighting(t1, 3)
    setParticles(true)
    p12:Connect(workspace:GetAttributeChangedSignal("example"), function() -- line: 281
    end)
    p12:Task(task.spawn(function() -- line: 285
        while true do
            task.wait(1)
        end
    end))
end

function t2.Init(p13) -- line: 292
    -- upvalues: v1 (copy), captureDefaults (copy)
    if v1 then
        captureDefaults(p13)
    end
end

return t2
