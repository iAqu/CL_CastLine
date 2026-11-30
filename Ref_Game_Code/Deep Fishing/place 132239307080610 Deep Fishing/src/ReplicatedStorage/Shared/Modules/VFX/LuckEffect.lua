-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

game:GetService("Players")

local t1 = {}

t1.__index = t1

local v1, Clover
local t2 = {}
local Sunburst, UIScale, Amount, v2, v3, CloverBass, CloverPrice, CloverTick
local t3 = {}
local t4 = {}

t4.__index = t4

function t4.new() -- line: 25
    -- upvalues: t4 (copy)
    return (setmetatable({
        _connections = {}
    }, t4))
end

function t4.Add(p1, p2, p3) -- line: 29
    p1:Remove(p2)
    p1._connections[p2] = p3
end

function t4.Remove(p4, p5) -- line: 34
    local v4 = p4._connections[p5]

    if v4 then
        v4:Disconnect()
        p4._connections[p5] = nil
    end
end

function t4.Clear(p6) -- line: 42
    for v5 in pairs(p6._connections) do
        p6:Remove(v5)
    end
end

local v6 = t4.new()
local t6 = {
    initialized = false,
    effectRunning = false,
    currentTextAnimId = 0,
    originalStrokeThickness = nil,
    originalCloverRotation = 0,
    serverLuckBinding = nil,
    lastProcessedEventTime = 0,
    originalCloverPosition = UDim2.new(0.5, 0, 0.5, 0),
    clientJoinTime = tick()
}
local t7 = {
    FadeOutDelay = 2.2,
    FadeOutDelayX24 = 3.5,
    FadeOutDelayX36 = 4.5,
    FadeOutDelayX48 = 5.2,
    VignetteBaseTransparency = 0.35,
    VignetteMaxTransparency = 0.6,
    JoinGracePeriod = 2,
    Tiers = {
        x2 = {
            shakeDuration = 0.3,
            shakeIntensity = 2,
            evolveDuration = 0.5,
            textDuration = 0.7,
            pulseCount = 2,
            rotationSpeed = 60,
            iconGlowPulse = true,
            screenShake = false,
            screenFlash = true,
            particleBurst = false,
            holdDuration = 0,
            soundPitchRange = { 0.95, 1.05 }
        },
        x4 = {
            shakeDuration = 0.5,
            shakeIntensity = 4,
            evolveDuration = 0.9,
            textDuration = 0.9,
            pulseCount = 3,
            rotationSpeed = 240,
            iconGlowPulse = true,
            screenShake = true,
            screenFlash = true,
            particleBurst = true,
            holdDuration = 0.05,
            soundPitchRange = { 1, 1.15 }
        },
        x8 = {
            shakeDuration = 1.4,
            shakeIntensity = 9,
            evolveDuration = 1.4,
            textDuration = 1.4,
            pulseCount = 4,
            rotationSpeed = 540,
            iconGlowPulse = true,
            screenShake = true,
            screenFlash = true,
            particleBurst = true,
            holdDuration = 0.15,
            soundPitchRange = { 1.1, 1.3 }
        },
        x16 = {
            shakeDuration = 3.8,
            shakeIntensity = 10,
            evolveDuration = 3.8,
            textDuration = 3.8,
            pulseCount = 6,
            rotationSpeed = 900,
            iconGlowPulse = true,
            screenShake = true,
            screenFlash = true,
            particleBurst = true,
            holdDuration = 0.25,
            soundPitchRange = { 0.7, 1 }
        },
        x24 = {
            shakeDuration = 5.2,
            shakeIntensity = 14,
            evolveDuration = 5.2,
            textDuration = 5.2,
            pulseCount = 8,
            rotationSpeed = 1200,
            iconGlowPulse = true,
            screenShake = true,
            screenFlash = true,
            particleBurst = true,
            holdDuration = 0.5,
            darkPulse = true,
            voidEffect = true,
            chromaticAberration = true,
            soundPitchRange = { 0.5, 0.85 }
        },
        x36 = {
            shakeDuration = 6.5,
            shakeIntensity = 18,
            evolveDuration = 6.5,
            textDuration = 6.5,
            pulseCount = 10,
            rotationSpeed = 1500,
            iconGlowPulse = true,
            screenShake = true,
            screenFlash = true,
            particleBurst = true,
            holdDuration = 0.75,
            auraPulse = true,
            auraEffect = true,
            chromaticAberration = true,
            soundPitchRange = { 0.4, 0.75 }
        },
        x48 = {
            shakeDuration = 7.2,
            shakeIntensity = 20,
            evolveDuration = 7.2,
            textDuration = 7.2,
            pulseCount = 12,
            rotationSpeed = 1800,
            iconGlowPulse = true,
            screenShake = true,
            screenFlash = true,
            particleBurst = true,
            holdDuration = 0.9,
            stormEffect = true,
            lightningStrikes = true,
            chromaticAberration = true,
            soundPitchRange = { 0.35, 0.7 }
        }
    },
    Colors = {
        x2 = {
            primary = Color3.fromRGB(255, 255, 255),
            glow = Color3.fromRGB(200, 255, 200)
        },
        x4 = {
            primary = Color3.fromRGB(255, 235, 100),
            glow = Color3.fromRGB(255, 200, 50)
        },
        x8 = {
            primary = Color3.fromRGB(180, 100, 255),
            glow = Color3.fromRGB(220, 150, 255)
        },
        x16 = {
            primary = Color3.fromRGB(255, 70, 70),
            glow = Color3.fromRGB(255, 150, 100)
        },
        x24 = {
            primary = Color3.fromRGB(255, 255, 255),
            glow = Color3.fromRGB(160, 50, 255),
            accent = Color3.fromRGB(255, 200, 50),
            void = Color3.fromRGB(20, 0, 40),
            highlight = Color3.fromRGB(255, 220, 100),
            stroke = Color3.fromRGB(100, 0, 180)
        },
        x36 = {
            primary = Color3.fromRGB(255, 85, 185),
            glow = Color3.fromRGB(255, 165, 228),
            accent = Color3.fromRGB(80, 108, 220),
            secondary = Color3.fromRGB(130, 152, 255),
            void = Color3.fromRGB(18, 5, 38),
            highlight = Color3.fromRGB(255, 208, 243),
            stroke = Color3.fromRGB(182, 58, 198)
        },
        x48 = {
            primary = Color3.fromRGB(168, 85, 255),
            glow = Color3.fromRGB(255, 150, 40),
            accent = Color3.fromRGB(38, 52, 145),
            secondary = Color3.fromRGB(88, 110, 235),
            void = Color3.fromRGB(12, 8, 34),
            highlight = Color3.fromRGB(255, 205, 130),
            stroke = Color3.fromRGB(120, 40, 200)
        }
    },
    Easing = {
        popIn = TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        popOut = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In),
        smooth = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        elastic = TweenInfo.new(0.6, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out),
        bounce = TweenInfo.new(0.5, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out),
        dramatic = TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
    }
}
local t8 = {
    GetTierValue = function(p7) -- GetTierValue | line: 242
        return tonumber(p7:sub(2)) or 2
    end,
    GetPreviousTier = function(p8) -- GetPreviousTier | line: 246
        return ({
            x2 = "x2",
            x4 = "x2",
            x8 = "x4",
            x16 = "x8",
            x24 = "x16",
            x36 = "x24",
            x48 = "x36"
        })[p8]
    end
}

function t8.GetVignetteTransparency(p9) -- line: 251
    -- upvalues: t7 (copy), t8 (copy)
    local v7 = t8.GetTierValue(p9)

    if p9 ~= "x24" and p9 ~= "x36" and p9 ~= "x48" then
        return t7.VignetteBaseTransparency + v7 / 16 * 0.25
    end

    return 0.15
end

function t8.Lerp(p10, p11, p12) -- line: 259
    return p10 + (p11 - p10) * p12
end

function t8.RandomInRange(p13, p14) -- line: 263
    return p13 + math.random() * (p14 - p13)
end

function t8.LayeredNoise(p15, p16) -- line: 267
    local n1 = 0
    local n2 = 1

    for _, v8 in ipairs(p16) do
        n1 += math.sin(p15 * v8) * n2
        n2 *= 0.5
    end

    return n1
end

function t8.SmoothStep(p17, p18, p19) -- line: 277
    local v11 = math.clamp((p19 - p17) / (p18 - p17), 0, 1)

    return v11 * v11 * (3 - v11 * 2)
end

local t9 = {}

function t9.Quick(p20, p21, p22, p23, p24) -- line: 288
    -- upvalues: TweenService (copy)
    p23 = p23 or Enum.EasingStyle.Quad
    p24 = p24 or Enum.EasingDirection.Out

    local tween = TweenService:Create(p20, TweenInfo.new(p21, p23, p24), p22)

    tween:Play()

    return tween
end

function t9.Sequence(p25) -- line: 300
    -- upvalues: t9 (copy)
    task.spawn(function() -- line: 301
        -- upvalues: p25 (copy), t9 (copy)
        for _, v14 in ipairs(p25) do
            if v14.delay then
                task.wait(v14.delay)
            end

            if v14.func then
                v14.func()
            end

            if v14.tween then
                local v15 = t9.Quick(unpack(v14.tween))

                if v14.wait then
                    v15.Completed:Wait()
                end
            end
        end
    end)
end

local function ResetIcons() -- line: 323
    -- upvalues: t3 (copy)
    for _, v16 in pairs(t3) do
        if v16 then
            v16.ImageTransparency = 1
            v16.ImageColor3 = Color3.new(1, 1, 1)
        end
    end
end

local function CleanupX24Effects() -- line: 332
    -- upvalues: v1 (ref)
    local DarkOverlay = v1:FindFirstChild("DarkOverlay")

    if DarkOverlay then
        DarkOverlay:Destroy()
    end

    local ChromaticLeft = v1:FindFirstChild("ChromaticLeft")

    if ChromaticLeft then
        ChromaticLeft:Destroy()
    end

    local ChromaticRight = v1:FindFirstChild("ChromaticRight")

    if ChromaticRight then
        ChromaticRight:Destroy()
    end

    local VoidRing = v1:FindFirstChild("VoidRing")

    if VoidRing then
        VoidRing:Destroy()
    end
end

local function CleanupX36Effects() -- line: 346
    -- upvalues: v1 (ref)
    if not v1 then
        return
    end

    local AuroraOverlay = v1:FindFirstChild("AuroraOverlay")

    if AuroraOverlay then
        AuroraOverlay:Destroy()
    end

    local ChromaticLeft36 = v1:FindFirstChild("ChromaticLeft36")

    if ChromaticLeft36 then
        ChromaticLeft36:Destroy()
    end

    local ChromaticRight36 = v1:FindFirstChild("ChromaticRight36")

    if ChromaticRight36 then
        ChromaticRight36:Destroy()
    end

    local BlackFlashImpact = v1:FindFirstChild("BlackFlashImpact")

    if BlackFlashImpact then
        BlackFlashImpact:Destroy()
    end

    for _, child in pairs(v1:GetChildren()) do
        if child.Name == "AuraRing" or child.Name == "CrownPulseRing" or child.Name == "CrownBurstRing" or child.Name == "TierRing" then
            child:Destroy()
        end
    end
end

local function CleanupX48Effects() -- line: 372
    -- upvalues: v1 (ref)
    if not v1 then
        return
    end

    local StormOverlay = v1:FindFirstChild("StormOverlay")

    if StormOverlay then
        StormOverlay:Destroy()
    end

    local ChromaticLeft48 = v1:FindFirstChild("ChromaticLeft48")

    if ChromaticLeft48 then
        ChromaticLeft48:Destroy()
    end

    local ChromaticRight48 = v1:FindFirstChild("ChromaticRight48")

    if ChromaticRight48 then
        ChromaticRight48:Destroy()
    end

    local ThunderclapImpact = v1:FindFirstChild("ThunderclapImpact")

    if ThunderclapImpact then
        ThunderclapImpact:Destroy()
    end

    for _, child in pairs(v1:GetChildren()) do
        if child.Name == "LightningBolt" or child.Name == "LightningFlash" or child.Name == "StormRing" or child.Name == "StormBurstRing" then
            child:Destroy()
        end
    end
end

local function FullReset() -- line: 398
    -- upvalues: Clover (ref), t2 (copy), Sunburst (ref), UIScale (ref), Amount (ref), v6 (copy), t6 (copy), ResetIcons (copy), CleanupX24Effects (copy), CleanupX36Effects (copy), CleanupX48Effects (copy)
    v6:Clear()
    CleanupX24Effects()
    CleanupX36Effects()
    CleanupX48Effects()

    local Clover2 = Clover

    Clover2.Position = t6.originalCloverPosition

    local Clover3 = Clover

    Clover3.Rotation = t6.originalCloverRotation
    UIScale.Scale = 0
    ResetIcons()

    for _, v17 in pairs(t2) do
        if v17 then
            v17.ImageTransparency = 1
        end
    end

    Sunburst.ImageTransparency = 1

    local Sunburst2 = Sunburst

    Sunburst2.ImageColor3 = Color3.new(1, 1, 1)
    Sunburst.Rotation = 0
    Amount.Text = "x1"
    Amount.TextTransparency = 0
    Amount.TextStrokeTransparency = 1
    Amount.Rotation = 0

    local Amount2 = Amount

    Amount2.TextColor3 = Color3.new(1, 1, 1)

    if t6.originalStrokeThickness then
        local UIStroke = Amount:FindFirstChildOfClass("UIStroke")

        if UIStroke then
            UIStroke.Thickness = t6.originalStrokeThickness
        end
    end

    t6.effectRunning = false
end

local t10 = {}

function t10.HideAll(p26) -- line: 442
    -- upvalues: t2 (copy)
    for v18, v19 in pairs(t2) do
        if v18 ~= p26 and v19 then
            v19.ImageTransparency = 1
        end
    end
end

function t10.Transition(p27, p28) -- line: 450
    -- upvalues: t2 (copy), t8 (copy), t9 (copy), t10 (copy)
    t10.HideAll(p27)
    t10.HideAll(p28)

    local v20 = t2[p27]
    local v21 = t2[p28]

    if not v20 or p27 == p28 then
        if v21 then
            v21.ImageTransparency = 1
            t9.Quick(v21, 0.4, {
                ImageTransparency = t8.GetVignetteTransparency(p28)
            })
        end
    else
        local v22 = t8.GetVignetteTransparency(p28)

        v20.ImageTransparency = 1
        v21.ImageTransparency = 1
        t9.Sequence({
            {
                wait = true,
                tween = {
                    v20,
                    0.25,
                    {
                        ImageTransparency = t8.GetVignetteTransparency(p27)
                    }
                }
            },
            {
                wait = true,
                tween = {
                    v20,
                    0.3,
                    {
                        ImageTransparency = 1
                    },
                    Enum.EasingStyle.Quad,
                    Enum.EasingDirection.In
                }
            },
            {
                tween = {
                    v21,
                    0.4,
                    {
                        ImageTransparency = v22
                    }
                }
            }
        })
    end
end

function t10.PulseVignette(p29, p30, p31) -- line: 477
    -- upvalues: t2 (copy), t8 (copy), t9 (copy)
    local v23 = t2[p29]

    if not v23 then
        return
    end

    local v24 = t8.GetVignetteTransparency(p29)
    local v26 = math.max(0, v24 - p30)

    t9.Quick(v23, p31 * 0.3, {
        ImageTransparency = v26
    }, Enum.EasingStyle.Quad)
    task.delay(p31 * 0.3, function() -- line: 485
        -- upvalues: p31 (copy), v23 (copy), v24 (copy), t9 (copy)
        if v23 and v23.Parent then
            t9.Quick(v23, p31 * 0.7, {
                ImageTransparency = v24
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        end
    end)
end

local t11 = {
    Enhanced = function(p32, p33, p34) -- Enhanced | line: 498
        -- upvalues: RunService (copy), Clover (ref), v6 (copy), t8 (copy), t9 (copy)
        local Position, Rotation = Clover.Position, Clover.Rotation
        local n3 = 0
        local v27 = p34 == "x24"

        v6:Add("shake", RunService.RenderStepped:Connect(function(p35) -- line: 504
            -- upvalues: p32 (copy), p33 (copy), Position (copy), Rotation (copy), n3 (ref), v27 (copy), Clover (ref), v6 (copy), t8 (copy), t9 (copy)
            n3 += p35

            if n3 >= p32 then
                v6:Remove("shake")
                t9.Quick(Clover, 0.5, {
                    Position = Position,
                    Rotation = Rotation
                }, Enum.EasingStyle.Elastic)
            else
                local v28 = n3 / p32
                local v34 = p33 * (if v27 then math.sin(v28 * 3.141592653589793) * (math.sin(v28 * 3.141592653589793 * 4) * 0.3 + 1) else math.sin(v28 * 3.141592653589793))
                local v35 = if v27 then 1.5 else 1
                local v36 = t8.LayeredNoise(n3, {
                    18 * v35,
                    23 * v35,
                    31 * v35
                }) * v34
                local v37 = t8.LayeredNoise(n3, {
                    20 * v35,
                    17 * v35,
                    29 * v35
                }) * v34
                local v38 = t8.LayeredNoise(n3, {
                    12 * v35,
                    15 * v35,
                    22 * v35
                }) * (v34 * 0.8)

                Clover.Position = Position + UDim2.new(0, v36, 0, v37)
                Clover.Rotation = Rotation + v38
            end
        end))
    end,
    MicroShake = function(p36, p37) -- MicroShake | line: 533
        -- upvalues: RunService (copy), Clover (ref), v6 (copy)
        local Rotation = Clover.Rotation
        local n4 = 0

        v6:Add("microshake", RunService.RenderStepped:Connect(function(p38) -- line: 537
            -- upvalues: p36 (copy), p37 (copy), Rotation (copy), n4 (ref), Clover (ref), v6 (copy)
            n4 += p38

            if n4 >= p36 then
                v6:Remove("microshake")
                Clover.Rotation = Rotation
            else
                local v39 = 1 - n4 / p36

                Clover.Rotation = math.sin(n4 * 30) * p37 * v39
            end
        end))
    end,
    VoidPulse = function(p39, p40) -- VoidPulse | line: 550
        -- upvalues: RunService (copy), Clover (ref), v6 (copy)
        local Position = Clover.Position
        local n5 = 0

        v6:Add("voidpulse", RunService.RenderStepped:Connect(function(p41) -- line: 554
            -- upvalues: p39 (copy), p40 (copy), Position (copy), n5 (ref), Clover (ref), v6 (copy)
            n5 += p41

            if n5 >= p39 then
                v6:Remove("voidpulse")
                Clover.Position = Position
            else
                local v41 = n5 / p39
                local v45 = math.sin(v41 * 3.141592653589793 * 6) * math.exp(-v41 * 2) * p40 * 0.5
                local v49 = math.cos(v41 * 3.141592653589793 * 8) * p40 * 0.3 * math.exp(-v41 * 2)

                Clover.Position = Position + UDim2.new(0, v45, 0, v49)
            end
        end))
    end
}
local t12 = {
    GlowPulse = function(p42, p43, p44) -- GlowPulse | line: 577
        -- upvalues: t7 (copy), t9 (copy)
        if not p42 then
            return
        end

        local v50 = t7.Colors[p44]
        local glow = v50 and v50.glow or Color3.new(1, 1, 1)
        local v51 = if p44 == "x24" then 5 else 3

        for i = 1, v51 do
            task.delay(i * (p43 / (v51 + 1)), function() -- line: 585
                -- upvalues: p42 (copy), p44 (copy), v50 (copy), glow (copy), t9 (copy)
                if not (p42 and p42.Parent) then
                    return
                end

                local ImageColor3 = p42.ImageColor3
                local accent = p44 == "x24" and v50.accent or glow

                t9.Quick(p42, 0.15, {
                    ImageColor3 = accent
                })
                task.wait(0.15)

                if p42 and p42.Parent then
                    t9.Quick(p42, 0.15, {
                        ImageColor3 = ImageColor3
                    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                end
            end)
        end
    end,
    RainbowShimmer = function(p45, p46) -- RainbowShimmer | line: 598
        -- upvalues: RunService (copy), v6 (copy)
        if not p45 then
            return
        end

        local n6 = 0
        local ImageColor3 = p45.ImageColor3

        v6:Add("shimmer", RunService.RenderStepped:Connect(function(p47) -- line: 604
            -- upvalues: p45 (copy), p46 (copy), n6 (ref), ImageColor3 (copy), v6 (copy)
            n6 += p47

            if n6 >= p46 then
                v6:Remove("shimmer")
                p45.ImageColor3 = ImageColor3
            else
                local v52 = n6 * 2 % 1

                p45.ImageColor3 = Color3.fromHSV(v52, 0.3, 1)
            end
        end))
    end,
    DarkPulse = function(p48, p49) -- DarkPulse | line: 617
        -- upvalues: RunService (copy), v6 (copy), t7 (copy), t8 (copy)
        if not p48 then
            return
        end

        local x24 = t7.Colors.x24
        local n7 = 0

        v6:Add("darkpulse", RunService.RenderStepped:Connect(function(p50) -- line: 623
            -- upvalues: p48 (copy), p49 (copy), x24 (copy), n7 (ref), v6 (copy), t8 (copy)
            n7 += p50

            if n7 >= p49 then
                v6:Remove("darkpulse")
                p48.ImageColor3 = x24.primary
            else
                local v54 = math.sin(n7 / p49 * 3.141592653589793 * 8) * 0.5 + 0.5
                local v55 = t8.Lerp(x24.primary.R, x24.glow.R, v54 * 0.6)
                local v56 = t8.Lerp(x24.primary.G, x24.glow.G, v54 * 0.6)
                local v57 = t8.Lerp(x24.primary.B, x24.glow.B, v54 * 0.6)

                p48.ImageColor3 = Color3.new(v55, v56, v57)
            end
        end))
    end,
    VoidInversion = function(p51, p52) -- VoidInversion | line: 642
        -- upvalues: t7 (copy), t9 (copy)
        if not p51 then
            return
        end

        local x24 = t7.Colors.x24

        for i = 1, 3 do
            task.delay(p52 * (i / 4), function() -- line: 648
                -- upvalues: p51 (copy), x24 (copy), t9 (copy)
                if p51 and p51.Parent then
                    t9.Quick(p51, 0.08, {
                        ImageColor3 = x24.accent
                    })
                    task.wait(0.08)

                    if p51 and p51.Parent then
                        t9.Quick(p51, 0.12, {
                            ImageColor3 = x24.primary
                        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                    end
                end
            end)
        end
    end,
    AuraPulse = function(p53, p54) -- AuraPulse | line: 659
        -- upvalues: RunService (copy), v6 (copy), t7 (copy), t8 (copy)
        if not p53 then
            return
        end

        local x36 = t7.Colors.x36
        local n8 = 0

        v6:Add("aurapulse", RunService.RenderStepped:Connect(function(p55) -- line: 665
            -- upvalues: p53 (copy), p54 (copy), x36 (copy), n8 (ref), v6 (copy), t8 (copy)
            n8 += p55

            if n8 >= p54 then
                v6:Remove("aurapulse")
                p53.ImageColor3 = x36.primary
            else
                local v59 = (math.sin(n8 * 3.5) + 1) / 2

                p53.ImageColor3 = Color3.new(t8.Lerp(x36.accent.R, x36.primary.R, v59), t8.Lerp(x36.accent.G, x36.primary.G, v59), t8.Lerp(x36.accent.B, x36.primary.B, v59))
            end
        end))
    end,
    TierShimmer = function(p56, p57, p58) -- TierShimmer | line: 683
        -- upvalues: RunService (copy), v6 (copy), t7 (copy), t8 (copy)
        if not p56 then
            return
        end

        local v60 = t7.Colors[p58]

        if v60 and v60.glow then
            local n9 = 0

            v6:Add("tiershimmer", RunService.RenderStepped:Connect(function(p59) -- line: 690
                -- upvalues: p56 (copy), p57 (copy), v60 (copy), n9 (ref), v6 (copy), t8 (copy)
                n9 += p59

                if n9 >= p57 then
                    v6:Remove("tiershimmer")

                    if p56 and p56.Parent then
                        p56.ImageColor3 = v60.primary
                    end
                else
                    local v62 = (math.sin(n9 * 5) + 1) / 2

                    p56.ImageColor3 = Color3.new(t8.Lerp(v60.primary.R, v60.glow.R, v62), t8.Lerp(v60.primary.G, v60.glow.G, v62), t8.Lerp(v60.primary.B, v60.glow.B, v62))
                end
            end))
        end
    end,
    CrownPulse = function(p60, p61) -- CrownPulse | line: 709
        -- upvalues: t7 (copy), t9 (copy)
        if not p60 then
            return
        end

        local x36 = t7.Colors.x36
        local ImageColor3 = p60.ImageColor3

        for i = 1, 4 do
            task.delay((i - 1) * (p61 / 4), function() -- line: 717
                -- upvalues: p60 (copy), x36 (copy), i (copy), t9 (copy)
                if not (p60 and p60.Parent) then
                    return
                end

                local v63 = if i % 2 == 0 then x36.glow else x36.secondary

                t9.Quick(p60, 0.16, {
                    ImageColor3 = v63
                }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                task.wait(0.16)

                if p60 and p60.Parent then
                    t9.Quick(p60, 0.22, {
                        ImageColor3 = x36.primary
                    }, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
                end
            end)
        end

        task.delay(p61 + 0.1, function() -- line: 736
            -- upvalues: p60 (copy), ImageColor3 (copy), t9 (copy)
            if p60 and p60.Parent then
                t9.Quick(p60, 0.25, {
                    ImageColor3 = ImageColor3
                }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            end
        end)
    end
}
local t13 = {
    Animate = function(p62) -- Animate | line: 749
        -- upvalues: RunService (copy), Sunburst (ref), v6 (copy), t7 (copy), t8 (copy), t9 (copy)
        v6:Remove("sunburst")

        local v64 = t7.Tiers[p62]
        local v65 = t7.Colors[p62]
        local rotationSpeed = v64.rotationSpeed

        Sunburst.Rotation = 0
        Sunburst.ImageTransparency = 1

        local Sunburst2 = Sunburst

        Sunburst2.ImageColor3 = v65.primary

        local v66 = if p62 ~= "x24" and p62 ~= "x36" and p62 ~= "x48" then 0.1 else 0.28

        t9.Quick(Sunburst, 0.35, {
            ImageTransparency = v66
        })

        if not (rotationSpeed > 0) then
            task.delay(0.8, function() -- line: 806
                -- upvalues: Sunburst (ref), t9 (copy)
                t9.Quick(Sunburst, 0.3, {
                    ImageTransparency = 1
                })
            end)

            return
        end

        local n10 = 0
        local v67 = p62 == "x24" or p62 == "x36" or p62 == "x48"
        local x36, x48 = t7.Colors.x36, t7.Colors.x48

        v6:Add("sunburst", RunService.RenderStepped:Connect(function(p63) -- line: 769
            -- upvalues: p62 (copy), rotationSpeed (copy), v66 (copy), n10 (ref), x36 (copy), x48 (copy), v67 (copy), Sunburst (ref), t8 (copy)
            n10 += p63

            local v69 = math.sin(n10 * 3) * 0.1 + 1
            local v70 = if v67 then -1 else 1

            Sunburst.Rotation = n10 * rotationSpeed * v69 * v70 % 360

            if p62 == "x24" then
                local v72 = math.sin(n10 * 5) * 0.1

                Sunburst.ImageTransparency = v66 + v72
            elseif p62 == "x36" then
                local v74 = (math.sin(n10 * 2.8) + 1) / 2

                Sunburst.ImageColor3 = Color3.new(t8.Lerp(x36.accent.R, x36.primary.R, v74), t8.Lerp(x36.accent.G, x36.primary.G, v74), t8.Lerp(x36.accent.B, x36.primary.B, v74))
                Sunburst.ImageTransparency = v66 + math.sin(n10 * 4.5) * 0.08
            elseif p62 == "x48" then
                local v77 = (math.sin(n10 * 3.2) + 1) / 2
                local v80 = math.max(0, (math.sin(n10 * 7.3))) ^ 6
                local v81 = t8.Lerp(x48.accent.R, x48.primary.R, v77)
                local v82 = t8.Lerp(x48.accent.G, x48.primary.G, v77)
                local v83 = t8.Lerp(x48.accent.B, x48.primary.B, v77)

                Sunburst.ImageColor3 = Color3.new(t8.Lerp(v81, x48.glow.R, v80), t8.Lerp(v82, x48.glow.G, v80), t8.Lerp(v83, x48.glow.B, v80))
                Sunburst.ImageTransparency = v66 + math.sin(n10 * 5.2) * 0.08
            end
        end))
        task.delay(v64.evolveDuration + 0.5, function() -- line: 801
            -- upvalues: Sunburst (ref), v6 (copy), t9 (copy)
            v6:Remove("sunburst")
            t9.Quick(Sunburst, 0.6, {
                ImageTransparency = 1
            })
        end)
    end,
    Explosion = function() -- Explosion | line: 812
        -- upvalues: Sunburst (ref), t9 (copy)
        local Rotation = Sunburst.Rotation

        t9.Quick(Sunburst, 0.12, {
            ImageTransparency = 0,
            Rotation = Rotation + 45
        })
        task.wait(0.12)
        t9.Quick(Sunburst, 0.5, {
            ImageTransparency = 0.1
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    end,
    VoidCollapse = function() -- VoidCollapse | line: 819
        -- upvalues: RunService (copy), Sunburst (ref), v6 (copy), t7 (copy), t9 (copy)
        local x24 = t7.Colors.x24
        local Sunburst2 = Sunburst

        Sunburst2.ImageColor3 = x24.void
        Sunburst.ImageTransparency = 0

        local n11 = 0

        v6:Add("voidcollapse_spin", RunService.RenderStepped:Connect(function(p64) -- line: 827
            -- upvalues: n11 (ref), Sunburst (ref), v6 (copy)
            n11 += p64

            if n11 >= 0.8 then
                v6:Remove("voidcollapse_spin")
            else
                local v85 = n11 / 0.8
                local v86 = (1 - v85) * 2000 * v85 * 4

                Sunburst.Rotation = (Sunburst.Rotation + v86 * p64) % 360
            end
        end))
        task.delay(0.1, function() -- line: 838
            -- upvalues: x24 (copy), Sunburst (ref), t9 (copy)
            t9.Quick(Sunburst, 0.15, {
                ImageColor3 = x24.glow
            })
        end)
        task.delay(0.25, function() -- line: 841
            -- upvalues: x24 (copy), Sunburst (ref), t9 (copy)
            t9.Quick(Sunburst, 0.1, {
                ImageColor3 = x24.accent
            })
        end)
        task.delay(0.35, function() -- line: 844
            -- upvalues: Sunburst (ref), t9 (copy)
            t9.Quick(Sunburst, 0.05, {
                ImageTransparency = 0,
                ImageColor3 = Color3.new(1, 1, 1)
            })
        end)
        task.delay(0.4, function() -- line: 847
            -- upvalues: x24 (copy), Sunburst (ref), t9 (copy)
            t9.Quick(Sunburst, 0.6, {
                ImageTransparency = 0.3,
                ImageColor3 = x24.glow
            }, Enum.EasingStyle.Exponential)
        end)
    end,
    AuraCollapse = function() -- AuraCollapse | line: 852
        -- upvalues: RunService (copy), Sunburst (ref), v6 (copy), t7 (copy), t9 (copy)
        local x36 = t7.Colors.x36
        local Sunburst2 = Sunburst

        Sunburst2.ImageColor3 = x36.accent
        Sunburst.ImageTransparency = 0

        local n12 = 0

        v6:Add("auracollapse_spin", RunService.RenderStepped:Connect(function(p65) -- line: 860
            -- upvalues: n12 (ref), Sunburst (ref), v6 (copy)
            n12 += p65

            if n12 >= 0.65 then
                v6:Remove("auracollapse_spin")
            else
                local v87 = n12 / 0.65
                local v88 = (1 - v87) * 2800 * v87 * 4

                Sunburst.Rotation = (Sunburst.Rotation + v88 * p65) % 360
            end
        end))
        task.delay(0.06, function() -- line: 871
            -- upvalues: x36 (copy), Sunburst (ref), t9 (copy)
            t9.Quick(Sunburst, 0.12, {
                ImageColor3 = x36.primary
            })
        end)
        task.delay(0.18, function() -- line: 874
            -- upvalues: x36 (copy), Sunburst (ref), t9 (copy)
            t9.Quick(Sunburst, 0.09, {
                ImageColor3 = x36.secondary
            })
        end)
        task.delay(0.27, function() -- line: 877
            -- upvalues: x36 (copy), Sunburst (ref), t9 (copy)
            t9.Quick(Sunburst, 0.07, {
                ImageTransparency = 0,
                ImageColor3 = x36.glow
            })
        end)
        task.delay(0.34, function() -- line: 880
            -- upvalues: Sunburst (ref), t9 (copy)
            t9.Quick(Sunburst, 0.05, {
                ImageTransparency = 0,
                ImageColor3 = Color3.new(1, 1, 1)
            })
        end)
        task.delay(0.39, function() -- line: 883
            -- upvalues: x36 (copy), Sunburst (ref), t9 (copy)
            t9.Quick(Sunburst, 0.8, {
                ImageTransparency = 0.22,
                ImageColor3 = x36.primary
            }, Enum.EasingStyle.Exponential)
        end)
    end,
    StormCollapse = function() -- StormCollapse | line: 891
        -- upvalues: RunService (copy), Sunburst (ref), v6 (copy), t7 (copy), t9 (copy)
        local x48 = t7.Colors.x48
        local Sunburst2 = Sunburst

        Sunburst2.ImageColor3 = x48.void
        Sunburst.ImageTransparency = 0

        local n13 = 0

        v6:Add("stormcollapse_spin", RunService.RenderStepped:Connect(function(p66) -- line: 899
            -- upvalues: n13 (ref), Sunburst (ref), v6 (copy)
            n13 += p66

            if n13 >= 0.7 then
                v6:Remove("stormcollapse_spin")
            else
                local v89 = n13 / 0.7
                local v90 = (1 - v89) * 3200 * v89 * 4

                Sunburst.Rotation = (Sunburst.Rotation + v90 * p66) % 360
            end
        end))
        task.delay(0.06, function() -- line: 910
            -- upvalues: x48 (copy), Sunburst (ref), t9 (copy)
            t9.Quick(Sunburst, 0.1, {
                ImageColor3 = x48.accent
            })
        end)
        task.delay(0.16, function() -- line: 913
            -- upvalues: x48 (copy), Sunburst (ref), t9 (copy)
            t9.Quick(Sunburst, 0.09, {
                ImageColor3 = x48.primary
            })
        end)
        task.delay(0.25, function() -- line: 916
            -- upvalues: x48 (copy), Sunburst (ref), t9 (copy)
            t9.Quick(Sunburst, 0.06, {
                ImageTransparency = 0,
                ImageColor3 = x48.glow
            })
        end)
        task.delay(0.31, function() -- line: 919
            -- upvalues: Sunburst (ref), t9 (copy)
            t9.Quick(Sunburst, 0.05, {
                ImageTransparency = 0,
                ImageColor3 = Color3.new(1, 1, 1)
            })
        end)
        task.delay(0.36, function() -- line: 922
            -- upvalues: x48 (copy), Sunburst (ref), t9 (copy)
            t9.Quick(Sunburst, 0.8, {
                ImageTransparency = 0.22,
                ImageColor3 = x48.primary
            }, Enum.EasingStyle.Exponential)
        end)
    end
}
local t14 = {
    CreateDarkOverlay = function() -- CreateDarkOverlay | line: 936
        -- upvalues: v1 (ref)
        local DarkOverlay = v1:FindFirstChild("DarkOverlay")

        if not DarkOverlay then
            DarkOverlay = Instance.new("Frame")
            DarkOverlay.Name = "DarkOverlay"
            DarkOverlay.Size = UDim2.new(1, 0, 1, 0)
            DarkOverlay.Position = UDim2.new(0, 0, 0, 0)
            DarkOverlay.BackgroundColor3 = Color3.new(0, 0, 0)
            DarkOverlay.BackgroundTransparency = 1
            DarkOverlay.ZIndex = 50
            DarkOverlay.Parent = v1
        end

        return DarkOverlay
    end
}

function t14.DarkPulseOverlay(p67) -- line: 951
    -- upvalues: RunService (copy), v6 (copy), t8 (copy), t9 (copy), t14 (copy)
    local v91 = t14.CreateDarkOverlay()

    v91.BackgroundTransparency = 1

    local n14 = 0

    v6:Add("darkoverlay", RunService.RenderStepped:Connect(function(p68) -- line: 956
        -- upvalues: p67 (copy), v91 (copy), n14 (ref), v6 (copy), t8 (copy), t9 (copy)
        n14 += p68

        if n14 >= p67 then
            v6:Remove("darkoverlay")
            t9.Quick(v91, 0.5, {
                BackgroundTransparency = 1
            })
        else
            local v92 = n14 / p67
            local v94 = math.sin(v92 * 3.141592653589793 * 6) * 0.15

            v91.BackgroundTransparency = 1 - t8.SmoothStep(0, 0.3, v92) * t8.SmoothStep(1, 0.7, v92) * 0.35 - v94
        end
    end))
end

function t14.ChromaticAberration(p69) -- line: 971
    -- upvalues: RunService (copy), v1 (ref), v6 (copy), t9 (copy)
    local v96 = v1:FindFirstChild("ChromaticLeft") or Instance.new("Frame")

    v96.Name = "ChromaticLeft"
    v96.Size = UDim2.new(1, 0, 1, 0)
    v96.BackgroundColor3 = Color3.fromRGB(255, 0, 100)
    v96.BackgroundTransparency = 1
    v96.ZIndex = 45
    v96.Parent = v1

    local v97 = v1:FindFirstChild("ChromaticRight") or Instance.new("Frame")

    v97.Name = "ChromaticRight"
    v97.Size = UDim2.new(1, 0, 1, 0)
    v97.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
    v97.BackgroundTransparency = 1
    v97.ZIndex = 44
    v97.Parent = v1

    local n15 = 0

    v6:Add("chromatic", RunService.RenderStepped:Connect(function(p70) -- line: 989
        -- upvalues: p69 (copy), v96 (copy), v97 (copy), n15 (ref), v6 (copy), t9 (copy)
        n15 += p70

        if n15 >= p69 then
            v6:Remove("chromatic")
            t9.Quick(v96, 0.3, {
                BackgroundTransparency = 1
            })
            t9.Quick(v97, 0.3, {
                BackgroundTransparency = 1
            })
        else
            local v99 = math.sin(n15 / p69 * 3.141592653589793) * 0.08
            local v100 = math.random() * 0.02

            v96.BackgroundTransparency = 1 - v99 - v100
            v97.BackgroundTransparency = 1 - v99 - v100

            local v102 = math.sin(n15 * 20) * 3

            v96.Position = UDim2.new(0, -v102, 0, 0)
            v97.Position = UDim2.new(0, v102, 0, 0)
        end
    end))
end

function t14.VoidRing(p71) -- line: 1011
    -- upvalues: v1 (ref), t7 (copy), t9 (copy)
    local Frame = Instance.new("Frame")

    Frame.Name = "VoidRing"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    Frame.Size = UDim2.new(0, 0, 0, 0)
    Frame.BackgroundTransparency = 1
    Frame.ZIndex = 60
    Frame.Parent = v1

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Frame

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Thickness = 6
    UIStroke.Color = t7.Colors.x24.accent
    UIStroke.Transparency = 0
    UIStroke.Parent = Frame
    t9.Quick(Frame, p71 * 0.7, {
        Size = UDim2.new(3, 0, 3, 0)
    }, Enum.EasingStyle.Exponential)
    task.delay(p71 * 0.1, function() -- line: 1035
        -- upvalues: p71 (copy), UIStroke (copy), t7 (copy), t9 (copy)
        t9.Quick(UIStroke, p71 * 0.3, {
            Color = t7.Colors.x24.glow
        })
    end)
    task.delay(p71 * 0.3, function() -- line: 1039
        -- upvalues: p71 (copy), UIStroke (copy), t9 (copy)
        t9.Quick(UIStroke, p71 * 0.4, {
            Transparency = 1,
            Thickness = 2
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    end)
    task.delay(p71, function() -- line: 1043
        -- upvalues: Frame (copy)
        if Frame and Frame.Parent then
            Frame:Destroy()
        end
    end)
end

local t15 = {}

function t15.AuroraOverlay(p72) -- line: 1056
    -- upvalues: RunService (copy), v1 (ref), v6 (copy), t7 (copy), t9 (copy)
    local AuroraOverlay = v1:FindFirstChild("AuroraOverlay")

    if AuroraOverlay then
        AuroraOverlay:Destroy()
    end

    local Frame = Instance.new("Frame")

    Frame.Name = "AuroraOverlay"
    Frame.Size = UDim2.new(1.5, 0, 1.5, 0)
    Frame.Position = UDim2.new(-0.25, 0, -0.25, 0)
    Frame.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame.BackgroundTransparency = 1
    Frame.ZIndex = 46
    Frame.Parent = v1

    local x36 = t7.Colors.x36
    local UIGradient = Instance.new("UIGradient")

    UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, x36.accent),
        ColorSequenceKeypoint.new(0.28, x36.primary),
        ColorSequenceKeypoint.new(0.52, x36.secondary),
        ColorSequenceKeypoint.new(0.76, x36.glow),
        ColorSequenceKeypoint.new(1, x36.accent)
    })
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.08, 0),
        NumberSequenceKeypoint.new(0.42, 0),
        NumberSequenceKeypoint.new(0.5, 1),
        NumberSequenceKeypoint.new(0.58, 0),
        NumberSequenceKeypoint.new(0.92, 0),
        NumberSequenceKeypoint.new(1, 1)
    })
    UIGradient.Rotation = 92
    UIGradient.Parent = Frame
    t9.Quick(Frame, 0.65, {
        BackgroundTransparency = 0.5
    }, Enum.EasingStyle.Quad)

    local n16 = 0

    v6:Add("aurora", RunService.RenderStepped:Connect(function(p73) -- line: 1094
        -- upvalues: p72 (copy), Frame (copy), UIGradient (copy), n16 (ref), v6 (copy), t9 (copy)
        n16 += p73

        if n16 >= p72 then
            v6:Remove("aurora")
            t9.Quick(Frame, 0.9, {
                BackgroundTransparency = 1
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            task.delay(1, function() -- line: 1099
                -- upvalues: Frame (copy)
                if Frame and Frame.Parent then
                    Frame:Destroy()
                end
            end)
        else
            local v108 = math.sin(n16 / p72 * 3.141592653589793)
            local v110 = math.sin(n16 * 2.2) * 0.1

            Frame.BackgroundTransparency = math.clamp(0.5 - v108 * 0.2 + v110, 0, 1)
            UIGradient.Rotation = math.sin(n16 * 0.55) * 22 + 90
            UIGradient.Offset = Vector2.new(math.sin(n16 * 0.38) * 0.18, math.sin(n16 * 0.29) * 0.12)
        end
    end))
end

function t15.AuraRing(p74, p75, p76) -- line: 1118
    -- upvalues: v1 (ref), t7 (copy), t9 (copy), t15 (copy)
    if p76 and p76 > 0 then
        task.delay(p76, function() -- line: 1120
            -- upvalues: p74 (copy), p75 (copy), t15 (copy)
            t15.AuraRing(p74, p75, 0)
        end)

        return
    end

    local Frame = Instance.new("Frame")

    Frame.Name = "AuraRing"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    Frame.Size = UDim2.new(0, 0, 0, 0)
    Frame.BackgroundTransparency = 1
    Frame.ZIndex = 62
    Frame.Parent = v1

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Frame

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Thickness = 9
    UIStroke.Color = p75 or t7.Colors.x36.primary
    UIStroke.Transparency = 0
    UIStroke.Parent = Frame
    t9.Quick(Frame, p74 * 0.72, {
        Size = UDim2.new(3.8, 0, 3.8, 0)
    }, Enum.EasingStyle.Exponential)
    task.delay(p74 * 0.18, function() -- line: 1149
        -- upvalues: p74 (copy), UIStroke (copy), t7 (copy), t9 (copy)
        t9.Quick(UIStroke, p74 * 0.28, {
            Color = t7.Colors.x36.glow
        })
    end)
    task.delay(p74 * 0.3, function() -- line: 1153
        -- upvalues: p74 (copy), UIStroke (copy), t9 (copy)
        t9.Quick(UIStroke, p74 * 0.42, {
            Transparency = 1,
            Thickness = 3
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    end)
    task.delay(p74, function() -- line: 1160
        -- upvalues: Frame (copy)
        if Frame and Frame.Parent then
            Frame:Destroy()
        end
    end)
end

function t15.PinkBlueChromatic(p77) -- line: 1165
    -- upvalues: RunService (copy), v1 (ref), v6 (copy), t7 (copy), t8 (copy), t9 (copy)
    local x36 = t7.Colors.x36
    local v116 = v1:FindFirstChild("ChromaticLeft36") or Instance.new("Frame")

    v116.Name = "ChromaticLeft36"
    v116.Size = UDim2.new(1, 0, 1, 0)
    v116.BackgroundColor3 = x36.primary
    v116.BackgroundTransparency = 1
    v116.ZIndex = 45
    v116.Parent = v1

    local v117 = v1:FindFirstChild("ChromaticRight36") or Instance.new("Frame")

    v117.Name = "ChromaticRight36"
    v117.Size = UDim2.new(1, 0, 1, 0)
    v117.BackgroundColor3 = x36.accent
    v117.BackgroundTransparency = 1
    v117.ZIndex = 44
    v117.Parent = v1

    local n17 = 0

    v6:Add("chromatic36", RunService.RenderStepped:Connect(function(p78) -- line: 1185
        -- upvalues: p77 (copy), x36 (copy), v116 (copy), v117 (copy), n17 (ref), v6 (copy), t8 (copy), t9 (copy)
        n17 += p78

        if n17 >= p77 then
            v6:Remove("chromatic36")
            t9.Quick(v116, 0.35, {
                BackgroundTransparency = 1
            })
            t9.Quick(v117, 0.35, {
                BackgroundTransparency = 1
            })
            task.delay(0.4, function() -- line: 1191
                -- upvalues: v116 (copy), v117 (copy)
                if v116 and v116.Parent then
                    v116:Destroy()
                end

                if v117 and v117.Parent then
                    v117:Destroy()
                end
            end)
        else
            local v119 = math.sin(n17 / p77 * 3.141592653589793) * 0.11
            local v120 = math.random() * 0.025
            local v122 = math.sin(n17 * 20) * 5

            v116.BackgroundTransparency = 1 - v119 - v120
            v117.BackgroundTransparency = 1 - v119 - v120
            v116.Position = UDim2.new(0, -v122 - 3, 0, 0)
            v117.Position = UDim2.new(0, v122 + 3, 0, 0)

            local v124 = (math.sin(n17 * 6) + 1) / 2

            v116.BackgroundColor3 = Color3.new(t8.Lerp(x36.primary.R, x36.secondary.R, v124), t8.Lerp(x36.primary.G, x36.secondary.G, v124), t8.Lerp(x36.primary.B, x36.secondary.B, v124))
            v117.BackgroundColor3 = Color3.new(t8.Lerp(x36.accent.R, x36.primary.R, v124), t8.Lerp(x36.accent.G, x36.primary.G, v124), t8.Lerp(x36.accent.B, x36.primary.B, v124))
        end
    end))
end

function t15.CrownPulseRing(p79, p80, p81) -- line: 1222
    -- upvalues: v1 (ref), t7 (copy), t9 (copy), t15 (copy)
    if p81 and p81 > 0 then
        task.delay(p81, function() -- line: 1224
            -- upvalues: p79 (copy), p80 (copy), t15 (copy)
            t15.CrownPulseRing(p79, p80, 0)
        end)

        return
    end

    local Frame = Instance.new("Frame")

    Frame.Name = "CrownPulseRing"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.new(0.5, 0, 0.5, -20)
    Frame.Size = UDim2.new(0, 0, 0, 0)
    Frame.BackgroundTransparency = 1
    Frame.ZIndex = 64
    Frame.Parent = v1

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Frame

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Thickness = 7
    UIStroke.Color = p80 or t7.Colors.x36.glow
    UIStroke.Transparency = 0
    UIStroke.Parent = Frame
    t9.Quick(Frame, p79 * 0.7, {
        Size = UDim2.new(2.6, 0, 2.6, 0),
        Position = UDim2.new(0.5, 0, 0.5, -32)
    }, Enum.EasingStyle.Exponential)
    task.delay(p79 * 0.22, function() -- line: 1254
        -- upvalues: p79 (copy), UIStroke (copy), t9 (copy)
        if UIStroke and UIStroke.Parent then
            t9.Quick(UIStroke, p79 * 0.4, {
                Transparency = 1,
                Thickness = 2
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        end
    end)
    task.delay(p79, function() -- line: 1263
        -- upvalues: Frame (copy)
        if Frame and Frame.Parent then
            Frame:Destroy()
        end
    end)
end

function t15.BlackFlashImpact() -- line: 1270
    -- upvalues: v1 (ref), Clover (ref), t7 (copy), t9 (copy)
    local x36 = t7.Colors.x36
    local Frame = Instance.new("Frame")

    Frame.Name = "BlackFlashImpact"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    Frame.Size = UDim2.new(0, 40, 0, 40)
    Frame.BackgroundColor3 = Color3.fromRGB(5, 3, 12)
    Frame.BackgroundTransparency = 0.15
    Frame.ZIndex = math.max((Clover and Clover.ZIndex or 2) - 1, 1)
    Frame.Parent = v1

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Frame

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Thickness = 8
    UIStroke.Color = x36.primary
    UIStroke.Transparency = 0.35
    UIStroke.Parent = Frame

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, x36.secondary),
        ColorSequenceKeypoint.new(0.5, x36.primary),
        ColorSequenceKeypoint.new(1, x36.glow)
    })
    UIGradient.Rotation = 35
    UIGradient.Parent = Frame
    t9.Quick(Frame, 0.05, {
        BackgroundTransparency = 0.05,
        Size = UDim2.new(0, 24, 0, 24)
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    task.delay(0.05, function() -- line: 1307
        -- upvalues: Frame (copy), UIStroke (copy), t9 (copy)
        if Frame and Frame.Parent then
            t9.Quick(Frame, 0.18, {
                BackgroundTransparency = 0.82,
                Size = UDim2.new(0, 420, 0, 420)
            }, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
            t9.Quick(UIStroke, 0.18, {
                Thickness = 2,
                Transparency = 1
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        end
    end)
    task.delay(0.26, function() -- line: 1321
        -- upvalues: Frame (copy)
        if Frame and Frame.Parent then
            Frame:Destroy()
        end
    end)
end

function t15.CrownBurst() -- line: 1329
    -- upvalues: v1 (ref), t7 (copy), t9 (copy)
    local x36 = t7.Colors.x36
    local t16 = {
        {
            targetSize = 2.8,
            duration = 1.55,
            thickness = 14,
            color = x36.primary
        },
        {
            targetSize = 3.7,
            duration = 1.85,
            thickness = 9,
            color = x36.secondary
        },
        {
            targetSize = 4.8,
            duration = 2.15,
            thickness = 6,
            color = x36.glow
        },
        {
            targetSize = 6,
            duration = 2.45,
            thickness = 4,
            color = x36.accent
        }
    }

    for _, v126 in ipairs(t16) do
        local Frame = Instance.new("Frame")

        Frame.Name = "CrownBurstRing"
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
        Frame.Size = UDim2.new(0, 0, 0, 0)
        Frame.BackgroundTransparency = 1
        Frame.ZIndex = 63
        Frame.Parent = v1

        local UICorner = Instance.new("UICorner")

        UICorner.CornerRadius = UDim.new(1, 0)
        UICorner.Parent = Frame

        local UIStroke = Instance.new("UIStroke")

        UIStroke.Thickness = v126.thickness
        UIStroke.Color = v126.color
        UIStroke.Transparency = 0
        UIStroke.Parent = Frame
        t9.Quick(Frame, v126.duration, {
            Size = UDim2.new(v126.targetSize, 0, v126.targetSize, 0)
        }, Enum.EasingStyle.Exponential)
        task.delay(v126.duration * 0.5, function() -- line: 1362
            -- upvalues: UIStroke (copy), v126 (copy), t9 (copy)
            if UIStroke and UIStroke.Parent then
                t9.Quick(UIStroke, v126.duration * 0.5, {
                    Transparency = 1,
                    Thickness = math.max(1, v126.thickness * 0.18)
                }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            end
        end)
        task.delay(v126.duration + 0.15, function() -- line: 1371
            -- upvalues: Frame (copy)
            if Frame and Frame.Parent then
                Frame:Destroy()
            end
        end)
    end
end

local t18 = {}

function t18.StormOverlay(p82) -- line: 1383
    -- upvalues: RunService (copy), v1 (ref), v6 (copy), t7 (copy), t9 (copy)
    local StormOverlay = v1:FindFirstChild("StormOverlay")

    if StormOverlay then
        StormOverlay:Destroy()
    end

    local Frame = Instance.new("Frame")

    Frame.Name = "StormOverlay"
    Frame.Size = UDim2.new(1.5, 0, 1.5, 0)
    Frame.Position = UDim2.new(-0.25, 0, -0.25, 0)
    Frame.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame.BackgroundTransparency = 1
    Frame.ZIndex = 46
    Frame.Parent = v1

    local x48 = t7.Colors.x48
    local UIGradient = Instance.new("UIGradient")

    UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, x48.void),
        ColorSequenceKeypoint.new(0.25, x48.accent),
        ColorSequenceKeypoint.new(0.5, x48.primary),
        ColorSequenceKeypoint.new(0.72, x48.secondary),
        ColorSequenceKeypoint.new(0.88, x48.glow),
        ColorSequenceKeypoint.new(1, x48.void)
    })
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.35, 0.2),
        NumberSequenceKeypoint.new(0.5, 0.65),
        NumberSequenceKeypoint.new(0.65, 0.2),
        NumberSequenceKeypoint.new(1, 0)
    })
    UIGradient.Rotation = 88
    UIGradient.Parent = Frame
    t9.Quick(Frame, 0.65, {
        BackgroundTransparency = 0.45
    }, Enum.EasingStyle.Quad)

    local n18 = 0

    v6:Add("storm", RunService.RenderStepped:Connect(function(p83) -- line: 1420
        -- upvalues: p82 (copy), Frame (copy), UIGradient (copy), n18 (ref), v6 (copy), t9 (copy)
        n18 += p83

        if n18 >= p82 then
            v6:Remove("storm")
            t9.Quick(Frame, 0.9, {
                BackgroundTransparency = 1
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            task.delay(1, function() -- line: 1425
                -- upvalues: Frame (copy)
                if Frame and Frame.Parent then
                    Frame:Destroy()
                end
            end)
        else
            local v135 = math.sin(n18 / p82 * 3.141592653589793)
            local v137 = math.sin(n18 * 1.8) * 0.08
            local v142 = math.max(0, math.sin(n18 * 9.7) * math.sin(n18 * 3.1)) ^ 8 * 0.25

            Frame.BackgroundTransparency = math.clamp(0.45 - v135 * 0.18 + v137 - v142, 0, 1)
            UIGradient.Rotation = math.sin(n18 * 0.7) * 16 + 88
            UIGradient.Offset = Vector2.new(math.sin(n18 * 0.5) * 0.2, math.sin(n18 * 0.34) * 0.14)
        end
    end))
end

function t18.LightningStrike(p84) -- line: 1445
    -- upvalues: v1 (ref), CloverTick (ref), t7 (copy), t8 (copy), t9 (copy), t11 (copy), t18 (copy)
    if p84 and p84 > 0 then
        task.delay(p84, function() -- line: 1447
            -- upvalues: t18 (copy)
            t18.LightningStrike(0)
        end)
    elseif v1 then
        local AbsoluteSize = v1.AbsoluteSize

        if not (AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0) then
            local x48 = t7.Colors.x48
            local Frame = Instance.new("Frame")

            Frame.Name = "LightningBolt"
            Frame.Size = UDim2.new(1, 0, 1, 0)
            Frame.BackgroundTransparency = 1
            Frame.ZIndex = 90
            Frame.Parent = v1

            local v148 = t8.RandomInRange(0.15, 0.85) * AbsoluteSize.X
            local v149 = -0.02 * AbsoluteSize.Y
            local v150 = math.random(4, 6)
            local v151 = t8.RandomInRange(0.45, 0.7) * AbsoluteSize.Y

            for i = 1, v150 do
                local v152 = v151 / v150 * t8.RandomInRange(0.8, 1.25)
                local v153 = t8.RandomInRange(-34, 34)
                local v154 = math.rad(v153)
                local v155 = math.sin(v154) * v152
                local v156 = math.cos(v154) * v152
                local Frame2 = Instance.new("Frame")

                Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
                Frame2.Position = UDim2.new(0, v148 + v155 * 0.5, 0, v149 + v156 * 0.5)
                Frame2.Size = UDim2.new(0, math.max(3, 7 - i), 0, v152)
                Frame2.Rotation = -v153
                Frame2.BackgroundColor3 = x48.highlight
                Frame2.BorderSizePixel = 0
                Frame2.ZIndex = 90
                Frame2.Parent = Frame

                local UIStroke = Instance.new("UIStroke")

                UIStroke.Thickness = 2
                UIStroke.Color = x48.primary
                UIStroke.Transparency = 0.25
                UIStroke.Parent = Frame2
                v148 += v155
                v149 += v156
            end

            local Frame2 = Instance.new("Frame")

            Frame2.Name = "LightningFlash"
            Frame2.Size = UDim2.new(1, 0, 1, 0)
            Frame2.BackgroundColor3 = x48.glow
            Frame2.BackgroundTransparency = 0.78
            Frame2.ZIndex = 89
            Frame2.Parent = v1

            if CloverTick then
                CloverTick.PlaybackSpeed = t8.RandomInRange(0.45, 0.6)
                CloverTick:Play()
            end

            t11.MicroShake(0.22, 4)
            task.spawn(function() -- line: 1512
                -- upvalues: Frame (copy), Frame2 (copy), t9 (copy)
                task.wait(0.05)

                if Frame.Parent then
                    Frame.Visible = false
                end

                if Frame2.Parent then
                    Frame2.BackgroundTransparency = 0.92
                end

                task.wait(0.04)

                if Frame.Parent then
                    Frame.Visible = true
                end

                if Frame2.Parent then
                    Frame2.BackgroundTransparency = 0.7
                end

                task.wait(0.09)

                for _, child in ipairs(Frame:GetChildren()) do
                    if child:IsA("Frame") then
                        t9.Quick(child, 0.16, {
                            BackgroundTransparency = 1
                        })

                        local UIStroke = child:FindFirstChildOfClass("UIStroke")

                        if UIStroke then
                            t9.Quick(UIStroke, 0.16, {
                                Transparency = 1
                            })
                        end
                    end
                end

                if Frame2.Parent then
                    t9.Quick(Frame2, 0.2, {
                        BackgroundTransparency = 1
                    })
                end

                task.wait(0.24)

                if Frame.Parent then
                    Frame:Destroy()
                end

                if Frame2.Parent then
                    Frame2:Destroy()
                end
            end)
        end
    end
end

function t18.LightningBarrage(p85, p86) -- line: 1538
    -- upvalues: t8 (copy), t18 (copy)
    for i = 1, p85 do
        t18.LightningStrike((i - 1) * p86 + t8.RandomInRange(0, p86 * 0.5))
    end
end

function t18.StormChromatic(p87) -- line: 1544
    -- upvalues: RunService (copy), v1 (ref), v6 (copy), t7 (copy), t8 (copy), t9 (copy)
    local x48 = t7.Colors.x48
    local v157 = v1:FindFirstChild("ChromaticLeft48") or Instance.new("Frame")

    v157.Name = "ChromaticLeft48"
    v157.Size = UDim2.new(1, 0, 1, 0)
    v157.BackgroundColor3 = x48.primary
    v157.BackgroundTransparency = 1
    v157.ZIndex = 45
    v157.Parent = v1

    local v158 = v1:FindFirstChild("ChromaticRight48") or Instance.new("Frame")

    v158.Name = "ChromaticRight48"
    v158.Size = UDim2.new(1, 0, 1, 0)
    v158.BackgroundColor3 = x48.glow
    v158.BackgroundTransparency = 1
    v158.ZIndex = 44
    v158.Parent = v1

    local n19 = 0

    v6:Add("chromatic48", RunService.RenderStepped:Connect(function(p88) -- line: 1564
        -- upvalues: p87 (copy), x48 (copy), v157 (copy), v158 (copy), n19 (ref), v6 (copy), t8 (copy), t9 (copy)
        n19 += p88

        if n19 >= p87 then
            v6:Remove("chromatic48")
            t9.Quick(v157, 0.35, {
                BackgroundTransparency = 1
            })
            t9.Quick(v158, 0.35, {
                BackgroundTransparency = 1
            })
            task.delay(0.4, function() -- line: 1570
                -- upvalues: v157 (copy), v158 (copy)
                if v157 and v157.Parent then
                    v157:Destroy()
                end

                if v158 and v158.Parent then
                    v158:Destroy()
                end
            end)
        else
            local v160 = math.sin(n19 / p87 * 3.141592653589793) * 0.11
            local v161 = math.random() * 0.03
            local v163 = math.sin(n19 * 22) * 5

            v157.BackgroundTransparency = 1 - v160 - v161
            v158.BackgroundTransparency = 1 - v160 - v161
            v157.Position = UDim2.new(0, -v163 - 3, 0, 0)
            v158.Position = UDim2.new(0, v163 + 3, 0, 0)

            local v165 = (math.sin(n19 * 6) + 1) / 2

            v157.BackgroundColor3 = Color3.new(t8.Lerp(x48.primary.R, x48.secondary.R, v165), t8.Lerp(x48.primary.G, x48.secondary.G, v165), t8.Lerp(x48.primary.B, x48.secondary.B, v165))
            v158.BackgroundColor3 = Color3.new(t8.Lerp(x48.glow.R, x48.accent.R, v165), t8.Lerp(x48.glow.G, x48.accent.G, v165), t8.Lerp(x48.glow.B, x48.accent.B, v165))
        end
    end))
end

function t18.StormRing(p89, p90, p91) -- line: 1601
    -- upvalues: v1 (ref), t7 (copy), t9 (copy), t18 (copy)
    if p91 and p91 > 0 then
        task.delay(p91, function() -- line: 1603
            -- upvalues: p89 (copy), p90 (copy), t18 (copy)
            t18.StormRing(p89, p90, 0)
        end)

        return
    end

    local Frame = Instance.new("Frame")

    Frame.Name = "StormRing"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    Frame.Size = UDim2.new(0, 0, 0, 0)
    Frame.BackgroundTransparency = 1
    Frame.ZIndex = 62
    Frame.Parent = v1

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Frame

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Thickness = 10
    UIStroke.Color = p90 or t7.Colors.x48.primary
    UIStroke.Transparency = 0
    UIStroke.Parent = Frame
    t9.Quick(Frame, p89 * 0.72, {
        Size = UDim2.new(3.8, 0, 3.8, 0)
    }, Enum.EasingStyle.Exponential)
    task.delay(p89 * 0.18, function() -- line: 1632
        -- upvalues: p89 (copy), UIStroke (copy), t7 (copy), t9 (copy)
        if UIStroke and UIStroke.Parent then
            t9.Quick(UIStroke, p89 * 0.28, {
                Color = t7.Colors.x48.glow
            })
        end
    end)
    task.delay(p89 * 0.3, function() -- line: 1638
        -- upvalues: p89 (copy), UIStroke (copy), t9 (copy)
        if UIStroke and UIStroke.Parent then
            t9.Quick(UIStroke, p89 * 0.42, {
                Transparency = 1,
                Thickness = 3
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        end
    end)
    task.delay(p89, function() -- line: 1647
        -- upvalues: Frame (copy)
        if Frame and Frame.Parent then
            Frame:Destroy()
        end
    end)
end

function t18.ThunderclapImpact() -- line: 1652
    -- upvalues: v1 (ref), Clover (ref), t7 (copy), t9 (copy)
    local x48 = t7.Colors.x48
    local Frame = Instance.new("Frame")

    Frame.Name = "ThunderclapImpact"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    Frame.Size = UDim2.new(0, 40, 0, 40)
    Frame.BackgroundColor3 = Color3.fromRGB(6, 4, 16)
    Frame.BackgroundTransparency = 0.15
    Frame.ZIndex = math.max((Clover and Clover.ZIndex or 2) - 1, 1)
    Frame.Parent = v1

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Frame

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Thickness = 8
    UIStroke.Color = x48.glow
    UIStroke.Transparency = 0.35
    UIStroke.Parent = Frame

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, x48.accent),
        ColorSequenceKeypoint.new(0.5, x48.primary),
        ColorSequenceKeypoint.new(1, x48.glow)
    })
    UIGradient.Rotation = 35
    UIGradient.Parent = Frame
    t9.Quick(Frame, 0.05, {
        BackgroundTransparency = 0.05,
        Size = UDim2.new(0, 24, 0, 24)
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    task.delay(0.05, function() -- line: 1689
        -- upvalues: Frame (copy), UIStroke (copy), t9 (copy)
        if Frame and Frame.Parent then
            t9.Quick(Frame, 0.18, {
                BackgroundTransparency = 0.82,
                Size = UDim2.new(0, 460, 0, 460)
            }, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
            t9.Quick(UIStroke, 0.18, {
                Thickness = 2,
                Transparency = 1
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        end
    end)
    task.delay(0.26, function() -- line: 1703
        -- upvalues: Frame (copy)
        if Frame and Frame.Parent then
            Frame:Destroy()
        end
    end)
end

function t18.StormBurst() -- line: 1711
    -- upvalues: v1 (ref), t7 (copy), t9 (copy)
    local x48 = t7.Colors.x48
    local t19 = {
        {
            targetSize = 2.8,
            duration = 1.55,
            thickness = 14,
            color = x48.glow
        },
        {
            targetSize = 3.7,
            duration = 1.85,
            thickness = 9,
            color = x48.primary
        },
        {
            targetSize = 4.8,
            duration = 2.15,
            thickness = 6,
            color = x48.secondary
        },
        {
            targetSize = 6,
            duration = 2.45,
            thickness = 4,
            color = x48.highlight
        }
    }

    for _, v167 in ipairs(t19) do
        local Frame = Instance.new("Frame")

        Frame.Name = "StormBurstRing"
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
        Frame.Size = UDim2.new(0, 0, 0, 0)
        Frame.BackgroundTransparency = 1
        Frame.ZIndex = 63
        Frame.Parent = v1

        local UICorner = Instance.new("UICorner")

        UICorner.CornerRadius = UDim.new(1, 0)
        UICorner.Parent = Frame

        local UIStroke = Instance.new("UIStroke")

        UIStroke.Thickness = v167.thickness
        UIStroke.Color = v167.color
        UIStroke.Transparency = 0
        UIStroke.Parent = Frame
        t9.Quick(Frame, v167.duration, {
            Size = UDim2.new(v167.targetSize, 0, v167.targetSize, 0)
        }, Enum.EasingStyle.Exponential)
        task.delay(v167.duration * 0.5, function() -- line: 1744
            -- upvalues: UIStroke (copy), v167 (copy), t9 (copy)
            if UIStroke and UIStroke.Parent then
                t9.Quick(UIStroke, v167.duration * 0.5, {
                    Transparency = 1,
                    Thickness = math.max(1, v167.thickness * 0.18)
                }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            end
        end)
        task.delay(v167.duration + 0.15, function() -- line: 1753
            -- upvalues: Frame (copy)
            if Frame and Frame.Parent then
                Frame:Destroy()
            end
        end)
    end
end

local function playClone(p92, p93, p94, p95) -- line: 1759
    if p92 then
        task.delay(p95 or 0, function() -- line: 1761
            -- upvalues: p92 (copy), p93 (copy), p94 (copy)
            local clone = p92:Clone()

            clone.PlaybackSpeed = p93
            clone.Volume = math.min(10, p92.Volume * (p94 or 1))
            clone.Parent = p92.Parent
            clone:Play()
            clone.Ended:Once(function() -- line: 1767
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
            task.delay(8, function() -- line: 1770
                -- upvalues: clone (copy)
                if clone and clone.Parent then
                    clone:Destroy()
                end
            end)
        end)
    end
end

function t18.Thunderclap() -- line: 1777
    -- upvalues: v3 (ref), CloverBass (ref), CloverPrice (ref), CloverTick (ref), t8 (copy)
    local CloverBass2 = CloverBass

    if CloverBass2 then
        local delay = task.delay
        local n20 = 0.36
        local n21 = 1.5

        delay(0, function() -- line: 1761
            -- upvalues: CloverBass2 (copy), n20 (copy), n21 (copy)
            local clone = CloverBass2:Clone()

            clone.PlaybackSpeed = n20
            clone.Volume = math.min(10, CloverBass2.Volume * (n21 or 1))
            clone.Parent = CloverBass2.Parent
            clone:Play()
            clone.Ended:Once(function() -- line: 1767
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
            task.delay(8, function() -- line: 1770
                -- upvalues: clone (copy)
                if clone and clone.Parent then
                    clone:Destroy()
                end
            end)
        end)
    end

    local v172 = v3

    if v172 then
        local delay = task.delay
        local n22 = 1.15
        local n23 = 1

        delay(0.02, function() -- line: 1761
            -- upvalues: v172 (copy), n22 (copy), n23 (copy)
            local clone = v172:Clone()

            clone.PlaybackSpeed = n22
            clone.Volume = math.min(10, v172.Volume * (n23 or 1))
            clone.Parent = v172.Parent
            clone:Play()
            clone.Ended:Once(function() -- line: 1767
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
            task.delay(8, function() -- line: 1770
                -- upvalues: clone (copy)
                if clone and clone.Parent then
                    clone:Destroy()
                end
            end)
        end)
    end

    local v174 = v3

    if v174 then
        local delay = task.delay
        local n24 = 0.62
        local n25 = 0.9

        delay(0.07, function() -- line: 1761
            -- upvalues: v174 (copy), n24 (copy), n25 (copy)
            local clone = v174:Clone()

            clone.PlaybackSpeed = n24
            clone.Volume = math.min(10, v174.Volume * (n25 or 1))
            clone.Parent = v174.Parent
            clone:Play()
            clone.Ended:Once(function() -- line: 1767
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
            task.delay(8, function() -- line: 1770
                -- upvalues: clone (copy)
                if clone and clone.Parent then
                    clone:Destroy()
                end
            end)
        end)
    end

    local v176 = v3

    if v176 then
        local delay = task.delay
        local n26 = 0.48
        local n27 = 0.55

        delay(0.32, function() -- line: 1761
            -- upvalues: v176 (copy), n26 (copy), n27 (copy)
            local clone = v176:Clone()

            clone.PlaybackSpeed = n26
            clone.Volume = math.min(10, v176.Volume * (n27 or 1))
            clone.Parent = v176.Parent
            clone:Play()
            clone.Ended:Once(function() -- line: 1767
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
            task.delay(8, function() -- line: 1770
                -- upvalues: clone (copy)
                if clone and clone.Parent then
                    clone:Destroy()
                end
            end)
        end)
    end

    local v178 = v3

    if v178 then
        local delay = task.delay
        local n28 = 0.4
        local n29 = 0.3

        delay(0.7, function() -- line: 1761
            -- upvalues: v178 (copy), n28 (copy), n29 (copy)
            local clone = v178:Clone()

            clone.PlaybackSpeed = n28
            clone.Volume = math.min(10, v178.Volume * (n29 or 1))
            clone.Parent = v178.Parent
            clone:Play()
            clone.Ended:Once(function() -- line: 1767
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
            task.delay(8, function() -- line: 1770
                -- upvalues: clone (copy)
                if clone and clone.Parent then
                    clone:Destroy()
                end
            end)
        end)
    end

    for i = 1, 5 do
        local CloverTick2 = CloverTick
        local v180 = t8.RandomInRange(0.35, 0.6)
        local v181 = 0.05 + i * t8.RandomInRange(0.05, 0.1)

        if CloverTick2 then
            local delay = task.delay
            local v182 = v181 or 0
            local n30 = 0.8

            delay(v182, function() -- line: 1761
                -- upvalues: CloverTick2 (copy), v180 (copy), n30 (copy)
                local clone = CloverTick2:Clone()

                clone.PlaybackSpeed = v180
                clone.Volume = math.min(10, CloverTick2.Volume * (n30 or 1))
                clone.Parent = CloverTick2.Parent
                clone:Play()
                clone.Ended:Once(function() -- line: 1767
                    -- upvalues: clone (copy)
                    clone:Destroy()
                end)
                task.delay(8, function() -- line: 1770
                    -- upvalues: clone (copy)
                    if clone and clone.Parent then
                        clone:Destroy()
                    end
                end)
            end)
        end
    end

    local CloverPrice2 = CloverPrice

    if not CloverPrice2 then
        return
    end

    local delay = task.delay
    local n31 = 1.05
    local n32 = 1

    delay(0.42, function() -- line: 1761
        -- upvalues: CloverPrice2 (copy), n31 (copy), n32 (copy)
        local clone = CloverPrice2:Clone()

        clone.PlaybackSpeed = n31
        clone.Volume = math.min(10, CloverPrice2.Volume * (n32 or 1))
        clone.Parent = CloverPrice2.Parent
        clone:Play()
        clone.Ended:Once(function() -- line: 1767
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
        task.delay(8, function() -- line: 1770
            -- upvalues: clone (copy)
            if clone and clone.Parent then
                clone:Destroy()
            end
        end)
    end)
end

function t18.StormIconFlicker(p96, p97) -- line: 1791
    -- upvalues: RunService (copy), v6 (copy), t7 (copy), t8 (copy), t9 (copy)
    if not p96 then
        return
    end

    local x48 = t7.Colors.x48
    local n33 = 0
    local n34 = 0

    v6:Add("stormicon", RunService.RenderStepped:Connect(function(p98) -- line: 1798
        -- upvalues: p96 (copy), p97 (copy), x48 (copy), n33 (ref), n34 (ref), v6 (copy), t8 (copy), t9 (copy)
        n33 += p98

        if n33 >= p97 then
            v6:Remove("stormicon")
            p96.ImageColor3 = Color3.new(1, 1, 1)
        elseif n33 >= n34 then
            n34 = n33 + t8.RandomInRange(0.25, 0.7)
            p96.ImageColor3 = x48.glow
            t9.Quick(p96, 0.28, {
                ImageColor3 = Color3.new(1, 1, 1)
            })
        end
    end))
end

local function TierRing(p99, p100, p101, p102) -- line: 1818
    -- upvalues: v1 (ref), t7 (copy), t9 (copy)
    local v186 = t7.Colors[p99]

    if v186 and v1 then
        local Frame = Instance.new("Frame")

        Frame.Name = "TierRing"
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
        Frame.Size = UDim2.new(0, 0, 0, 0)
        Frame.BackgroundTransparency = 1
        Frame.ZIndex = 60
        Frame.Parent = v1

        local UICorner = Instance.new("UICorner")

        UICorner.CornerRadius = UDim.new(1, 0)
        UICorner.Parent = Frame

        local UIStroke = Instance.new("UIStroke")

        UIStroke.Thickness = p102 or 7
        UIStroke.Color = v186.glow or v186.primary
        UIStroke.Transparency = 0
        UIStroke.Parent = Frame
        t9.Quick(Frame, p101, {
            Size = UDim2.new(p100, 0, p100, 0)
        }, Enum.EasingStyle.Exponential)
        task.delay(p101 * 0.5, function() -- line: 1845
            -- upvalues: p101 (copy), p102 (copy), UIStroke (copy), t9 (copy)
            if UIStroke and UIStroke.Parent then
                t9.Quick(UIStroke, p101 * 0.5, {
                    Transparency = 1,
                    Thickness = math.max(1, (p102 or 7) * 0.2)
                }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            end
        end)
        task.delay(p101 + 0.15, function() -- line: 1854
            -- upvalues: Frame (copy)
            if Frame and Frame.Parent then
                Frame:Destroy()
            end
        end)
    end
end

local t22 = {
    Scale = function(p103, p104, p105) -- Scale | line: 1865
        -- upvalues: UIScale (ref), t9 (copy), t10 (copy)
        local v190 = p104 / p103
        local v191 = p105 == "x24"

        for i = 1, p103 do
            task.delay((i - 1) * v190, function() -- line: 1870
                -- upvalues: i (copy), v191 (copy), UIScale (ref), t9 (copy), t10 (copy)
                local Scale = UIScale.Scale
                local v194 = Scale * ((if v191 then 1.08 else 1.12) + i * (if v191 then 0.02 else 0.03))

                t9.Quick(UIScale, 0.18, {
                    Scale = v194
                }, Enum.EasingStyle.Back)
                task.wait(0.18)
                t9.Quick(UIScale, 0.18, {
                    Scale = Scale
                }, Enum.EasingStyle.Back, Enum.EasingDirection.In)

                if v191 and i % 2 == 0 then
                    t10.PulseVignette("x24", 0.1, 0.3)
                end
            end)
        end
    end
}

local function CreateScreenFlash(p106) -- line: 1891
    -- upvalues: v1 (ref), t7 (copy), t9 (copy)
    local v195 = t7.Colors[p106]
    local ScreenFlash = v1:FindFirstChild("ScreenFlash")

    if not ScreenFlash then
        ScreenFlash = Instance.new("Frame")
        ScreenFlash.Name = "ScreenFlash"
        ScreenFlash.Size = UDim2.new(1, 0, 1, 0)
        ScreenFlash.Position = UDim2.new(0, 0, 0, 0)
        ScreenFlash.BackgroundColor3 = Color3.new(1, 1, 1)
        ScreenFlash.BackgroundTransparency = 1
        ScreenFlash.ZIndex = 100
        ScreenFlash.Parent = v1
    end

    if p106 == "x48" then
        ScreenFlash.BackgroundColor3 = v195.glow
        ScreenFlash.BackgroundTransparency = 0.6
        t9.Quick(ScreenFlash, 0.05, {
            BackgroundTransparency = 0.45,
            BackgroundColor3 = Color3.new(1, 1, 1)
        })
        task.delay(0.05, function() -- line: 1911
            -- upvalues: v195 (copy), ScreenFlash (ref), t9 (copy)
            t9.Quick(ScreenFlash, 0.07, {
                BackgroundTransparency = 0.75,
                BackgroundColor3 = v195.primary
            })
        end)
        task.delay(0.12, function() -- line: 1914
            -- upvalues: v195 (copy), ScreenFlash (ref), t9 (copy)
            t9.Quick(ScreenFlash, 0.05, {
                BackgroundTransparency = 0.5,
                BackgroundColor3 = v195.glow
            })
        end)
        task.delay(0.17, function() -- line: 1917
            -- upvalues: ScreenFlash (ref), t9 (copy)
            t9.Quick(ScreenFlash, 0.55, {
                BackgroundTransparency = 1
            }, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)
        end)
    elseif p106 == "x36" then
        ScreenFlash.BackgroundColor3 = v195.glow
        ScreenFlash.BackgroundTransparency = 0.82
        t9.Quick(ScreenFlash, 0.18, {
            BackgroundTransparency = 0.9,
            BackgroundColor3 = v195.primary
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        task.delay(0.18, function() -- line: 1929
            -- upvalues: ScreenFlash (ref), t9 (copy)
            if ScreenFlash and ScreenFlash.Parent then
                t9.Quick(ScreenFlash, 0.45, {
                    BackgroundTransparency = 1
                }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            end
        end)
    elseif p106 == "x24" then
        ScreenFlash.BackgroundColor3 = v195.void
        ScreenFlash.BackgroundTransparency = 0.3
        t9.Quick(ScreenFlash, 0.06, {
            BackgroundTransparency = 0.2,
            BackgroundColor3 = v195.glow
        })
        task.delay(0.06, function() -- line: 1941
            -- upvalues: v195 (copy), ScreenFlash (ref), t9 (copy)
            t9.Quick(ScreenFlash, 0.08, {
                BackgroundTransparency = 0.1,
                BackgroundColor3 = v195.accent
            })
        end)
        task.delay(0.14, function() -- line: 1944
            -- upvalues: ScreenFlash (ref), t9 (copy)
            t9.Quick(ScreenFlash, 0.06, {
                BackgroundTransparency = 0.3,
                BackgroundColor3 = Color3.new(1, 1, 1)
            })
        end)
        task.delay(0.2, function() -- line: 1947
            -- upvalues: ScreenFlash (ref), t9 (copy)
            t9.Quick(ScreenFlash, 0.5, {
                BackgroundTransparency = 1
            }, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)
        end)
    else
        ScreenFlash.BackgroundColor3 = v195.glow
        ScreenFlash.BackgroundTransparency = 0.7
        t9.Quick(ScreenFlash, 0.3, {
            BackgroundTransparency = 1
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    end
end

local function Evolve(p107, p108, p109, p110, p111) -- line: 1961
    -- upvalues: RunService (copy), Clover (ref), v6 (copy), t8 (copy), t9 (copy), t12 (copy), t22 (copy)
    local Position, Rotation = Clover.Position, Clover.Rotation
    local n35 = 0
    local v196 = p111 == "x24"

    v6:Add("evolve", RunService.RenderStepped:Connect(function(p112) -- line: 1967
        -- upvalues: p109 (copy), Position (copy), Rotation (copy), n35 (ref), v196 (copy), Clover (ref), v6 (copy), t8 (copy), t9 (copy)
        n35 += p112

        if n35 >= p109 then
            v6:Remove("evolve")
            t9.Quick(Clover, 0.55, {
                Position = Position,
                Rotation = Rotation
            }, Enum.EasingStyle.Elastic)
        else
            local v197 = n35 / p109
            local v200 = (if v196 then 7 else 5) * math.sin(v197 * 3.141592653589793)
            local v201 = t8.LayeredNoise(n35, { 16, 24 }) * v200
            local v202 = t8.LayeredNoise(n35, { 18, 22 }) * v200
            local v203 = t8.LayeredNoise(n35, { 11, 17 }) * v200 * 0.75

            Clover.Position = Position + UDim2.new(0, v201, 0, v202)
            Clover.Rotation = v203
        end
    end))
    p108.ImageTransparency = 1

    local v204 = if v196 then p109 * 0.25 or p109 * 0.35 else p109 * 0.35
    local v205 = if v196 then p109 * 0.85 or p109 * 0.75 else p109 * 0.75

    t9.Quick(p107, v204, {
        ImageTransparency = 1
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    task.wait(p109 * 0.15)
    t9.Quick(p108, v205, {
        ImageTransparency = 0
    }, Enum.EasingStyle.Back)
    t22.Scale(p110.pulseCount, p109 * 0.75, p111)

    if p110.iconGlowPulse then
        t12.GlowPulse(p108, p109 * 0.75, p111)
    end
end

local function FinalBoomEffect(p113) -- line: 2007
    -- upvalues: v1 (ref), UIScale (ref), v3 (ref), CloverPrice (ref), t3 (copy), t7 (copy), t9 (copy), t10 (copy), t11 (copy), t12 (copy), t13 (copy), t14 (copy), t15 (copy), t18 (copy), TierRing (copy), CreateScreenFlash (copy)
    local v206 = t7.Tiers[p113]
    local v207 = t7.Colors[p113]
    local v208, v209, v210

    if p113 == "x48" then
        v209 = 3.2
        v208 = 0.9
        v210 = 1.9
    elseif p113 == "x36" then
        v209 = 2.9
        v208 = 0.82
        v210 = 1.7
    elseif p113 == "x24" then
        v209 = 2.2
        v208 = 0.6
        v210 = 1
    elseif p113 == "x16" then
        v209 = 1.65
        v208 = 0.36
        v210 = 0.65
    else
        v209 = 1.4
        v208 = 0.22
        v210 = 0.4
    end

    t9.Quick(UIScale, v208, {
        Scale = v209
    }, Enum.EasingStyle.Back)
    task.wait(v208)

    if p113 == "x48" then
        t9.Quick(UIScale, 0.08, {
            Scale = 0.55
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.wait(0.08)
        t9.Quick(UIScale, 0.12, {
            Scale = 2.2
        }, Enum.EasingStyle.Exponential)
        t18.LightningStrike(0)
        task.wait(0.12)
        t9.Quick(UIScale, 0.06, {
            Scale = 0.4
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.wait(0.06)
        t9.Quick(UIScale, 0.1, {
            Scale = 1.8
        }, Enum.EasingStyle.Exponential)
        t18.LightningStrike(0)
        task.wait(0.1)
        t9.Quick(UIScale, 0.06, {
            Scale = 0.3
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.wait(0.06)

        if t3.x36 then
            t9.Quick(t3.x36, 0.12, {
                ImageColor3 = v207.glow
            })
        end

        task.wait(0.12)
        t9.Quick(UIScale, 0.16, {
            Scale = 5.2
        }, Enum.EasingStyle.Exponential)

        local v211 = v1:FindFirstChild("ScreenFlash") or Instance.new("Frame")

        v211.Name = "ScreenFlash"
        v211.Size = UDim2.new(1, 0, 1, 0)
        v211.BackgroundColor3 = v207.glow
        v211.BackgroundTransparency = 0.05
        v211.ZIndex = 100
        v211.Parent = v1
        t9.Quick(v211, 0.09, {
            BackgroundTransparency = 0,
            BackgroundColor3 = Color3.new(1, 1, 1)
        })
        task.delay(0.09, function() -- line: 2070
            -- upvalues: v211 (copy), t9 (copy)
            if v211 and v211.Parent then
                t9.Quick(v211, 1, {
                    BackgroundTransparency = 1
                }, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)
            end
        end)
        t18.Thunderclap()
        task.delay(0.09, function() -- line: 2079
            -- upvalues: t3 (copy)
            if t3.x36 then
                t3.x36.ImageTransparency = 1
                t3.x36.ImageColor3 = Color3.new(1, 1, 1)
            end

            if t3.x48 then
                t3.x48.ImageTransparency = 0
                t3.x48.ImageColor3 = Color3.new(1, 1, 1)
            end
        end)
        task.wait(0.16)
        t9.Quick(UIScale, 0.09, {
            Scale = 0.55
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.wait(0.09)
        t9.Quick(UIScale, v210, {
            Scale = 1
        }, Enum.EasingStyle.Elastic)
        task.delay(0.03, function() -- line: 2096
            -- upvalues: t13 (copy)
            t13.StormCollapse()
        end)
        t18.StormBurst()

        local t23 = {
            v207.glow,
            v207.primary,
            v207.secondary,
            v207.highlight
        }

        for v212, v213 in ipairs(t23) do
            t18.StormRing(2.6 - v212 * 0.18, v213, (v212 - 1) * 0.1)
        end

        task.delay(0.14, function() -- line: 2107
            -- upvalues: t18 (copy)
            t18.ThunderclapImpact()
        end)
        t18.LightningBarrage(5, 0.16)
        t11.VoidPulse(1.3, 17)
        task.delay(0.3, function() -- line: 2115
            -- upvalues: t11 (copy)
            t11.MicroShake(0.7, 8)
        end)
        task.delay(0.9, function() -- line: 2118
            -- upvalues: t11 (copy)
            t11.MicroShake(0.35, 4)
        end)

        if t3.x48 then
            t18.StormIconFlicker(t3.x48, 2.2)
        end

        t18.StormChromatic(0.7)
        t10.PulseVignette("x48", 0.28, 0.55)
        task.delay(0.3, function() -- line: 2129
            -- upvalues: t10 (copy)
            t10.PulseVignette("x48", 0.2, 0.45)
        end)
        task.delay(0.7, function() -- line: 2132
            -- upvalues: t10 (copy)
            t10.PulseVignette("x48", 0.14, 0.35)
        end)
    elseif p113 == "x36" then
        t9.Quick(UIScale, 0.07, {
            Scale = 0.5
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.wait(0.07)
        t9.Quick(UIScale, 0.13, {
            Scale = 2
        }, Enum.EasingStyle.Exponential)
        task.wait(0.13)
        t9.Quick(UIScale, 0.06, {
            Scale = 0.35
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.wait(0.1)
        t9.Quick(UIScale, 0.17, {
            Scale = 4.8
        }, Enum.EasingStyle.Exponential)

        local v214 = v1:FindFirstChild("ScreenFlash") or Instance.new("Frame")

        v214.Name = "ScreenFlash"
        v214.Size = UDim2.new(1, 0, 1, 0)
        v214.BackgroundColor3 = v207.primary
        v214.BackgroundTransparency = 0.05
        v214.ZIndex = 100
        v214.Parent = v1
        t9.Quick(v214, 0.1, {
            BackgroundTransparency = 0,
            BackgroundColor3 = Color3.new(1, 1, 1)
        })
        task.delay(0.1, function() -- line: 2157
            -- upvalues: v214 (copy), t9 (copy)
            if v214 and v214.Parent then
                t9.Quick(v214, 0.9, {
                    BackgroundTransparency = 1
                }, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)
            end
        end)

        if v3 then
            v3.PlaybackSpeed = 0.52
            v3:Play()
        end

        task.delay(0.1, function() -- line: 2167
            -- upvalues: CloverPrice (ref)
            if not CloverPrice then
                return
            end

            CloverPrice.PlaybackSpeed = 0.9
            CloverPrice:Play()
        end)
        task.wait(0.17)
        t9.Quick(UIScale, 0.09, {
            Scale = 0.6
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.wait(0.09)
        t9.Quick(UIScale, v210, {
            Scale = 1
        }, Enum.EasingStyle.Elastic)
        task.delay(0.03, function() -- line: 2182
            -- upvalues: t13 (copy)
            t13.AuraCollapse()
        end)
        t15.CrownBurst()

        local t24 = {
            v207.glow,
            v207.secondary,
            v207.primary,
            v207.accent
        }

        for v215, v216 in ipairs(t24) do
            t15.CrownPulseRing(2.5 - v215 * 0.18, v216, (v215 - 1) * 0.11)
        end

        task.delay(0.15, function() -- line: 2196
            -- upvalues: t15 (copy)
            t15.BlackFlashImpact()
        end)
        t11.VoidPulse(1.1, 15)
        task.delay(0.32, function() -- line: 2202
            -- upvalues: t11 (copy)
            t11.MicroShake(0.6, 7)
        end)
        task.delay(0.85, function() -- line: 2205
            -- upvalues: t11 (copy)
            t11.MicroShake(0.3, 4)
        end)

        if t3.x36 then
            t12.CrownPulse(t3.x36, 1.5)
            task.delay(0.72, function() -- line: 2212
                -- upvalues: t3 (copy), t12 (copy)
                t12.AuraPulse(t3.x36, 2.5)
            end)
        end

        t15.PinkBlueChromatic(0.65)
        t10.PulseVignette("x36", 0.28, 0.55)
        task.delay(0.3, function() -- line: 2222
            -- upvalues: t10 (copy)
            t10.PulseVignette("x36", 0.2, 0.45)
        end)
        task.delay(0.68, function() -- line: 2225
            -- upvalues: t10 (copy)
            t10.PulseVignette("x36", 0.14, 0.35)
        end)
    elseif p113 == "x24" then
        if v3 then
            v3.PlaybackSpeed = 0.7
            v3:Play()
        end

        task.delay(0.08, function() -- line: 2234
            -- upvalues: CloverPrice (ref)
            if not CloverPrice then
                return
            end

            CloverPrice.PlaybackSpeed = 1
            CloverPrice:Play()
        end)
        CreateScreenFlash(p113)
        task.delay(0.15, function() -- line: 2242
            -- upvalues: p113 (copy), CreateScreenFlash (copy)
            CreateScreenFlash(p113)
        end)
        t9.Quick(UIScale, 0.08, {
            Scale = 0.6
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.wait(0.08)
        t9.Quick(UIScale, 0.15, {
            Scale = 2.5
        }, Enum.EasingStyle.Exponential)
        task.wait(0.15)
        t9.Quick(UIScale, v210, {
            Scale = 1
        }, Enum.EasingStyle.Elastic)
        task.wait(0.1)
        t13.VoidCollapse()
        t14.VoidRing(1.5)
        task.delay(0.2, function() -- line: 2255
            -- upvalues: t14 (copy)
            t14.VoidRing(1.2)
        end)
        task.delay(0.4, function() -- line: 2258
            -- upvalues: t14 (copy)
            t14.VoidRing(0.9)
        end)
        t11.VoidPulse(0.8, 12)
        task.delay(0.3, function() -- line: 2263
            -- upvalues: t11 (copy)
            t11.MicroShake(0.5, 6)
        end)
        t12.VoidInversion(t3.x24, 1)
        task.delay(0.5, function() -- line: 2268
            -- upvalues: t3 (copy), t12 (copy)
            t12.DarkPulse(t3.x24, 2)
        end)
        t14.ChromaticAberration(0.6)
        task.delay(0.1, function() -- line: 2274
            -- upvalues: t10 (copy)
            t10.PulseVignette("x24", 0.25, 0.4)
        end)
        task.delay(0.4, function() -- line: 2277
            -- upvalues: t10 (copy)
            t10.PulseVignette("x24", 0.15, 0.3)
        end)
    elseif p113 == "x16" then
        if v3 then
            v3.PlaybackSpeed = 0.82
            v3:Play()
        end

        CreateScreenFlash(p113)
        task.delay(0.15, function() -- line: 2289
            -- upvalues: p113 (copy), CreateScreenFlash (copy)
            CreateScreenFlash(p113)
        end)
        t9.Quick(UIScale, 0.06, {
            Scale = 0.72
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.wait(0.06)
        t9.Quick(UIScale, 0.18, {
            Scale = 2.1
        }, Enum.EasingStyle.Exponential)
        task.wait(0.18)
        t9.Quick(UIScale, v210, {
            Scale = 1
        }, Enum.EasingStyle.Elastic)
        TierRing("x16", 3.2, 1.4, 11)
        task.delay(0.2, function() -- line: 2302
            -- upvalues: TierRing (copy)
            TierRing("x16", 2.4, 1, 7)
        end)
        task.delay(0.42, function() -- line: 2305
            -- upvalues: TierRing (copy)
            TierRing("x16", 1.8, 0.75, 5)
        end)
        task.wait(v210 * 0.2)
        t13.Explosion()
        t11.MicroShake(0.45, 5)
        task.delay(0.22, function() -- line: 2312
            -- upvalues: t11 (copy)
            t11.MicroShake(0.3, 3)
        end)

        if t3.x16 then
            t12.TierShimmer(t3.x16, 1.1, "x16")
        end
    else
        if v3 then
            v3.PlaybackSpeed = 1.05
            v3:Play()
        end

        if v206.screenFlash then
            CreateScreenFlash(p113)
        end

        t9.Quick(UIScale, v210, {
            Scale = 1
        }, Enum.EasingStyle.Elastic)
    end
end

local function AnimateText(p114, p115, p116, p117) -- line: 2338
    -- upvalues: Amount (ref), CloverTick (ref), t6 (copy), t7 (copy), t8 (copy), t9 (copy)
    t6.currentTextAnimId += 1

    local currentTextAnimId = t6.currentTextAnimId
    local v217 = t8.GetTierValue(p114)
    local v218 = t7.Colors[p114]
    local TextSize = Amount.TextSize
    local v219 = p114 == "x24"

    if not t6.originalStrokeThickness then
        local UIStroke = Amount:FindFirstChildOfClass("UIStroke")

        if UIStroke then
            t6.originalStrokeThickness = UIStroke.Thickness
        end
    end

    Amount.Text = "x1"
    Amount.TextTransparency = 0
    Amount.TextStrokeTransparency = 1

    local Amount2 = Amount

    Amount2.TextColor3 = Color3.new(1, 1, 1)

    local Amount3 = Amount

    Amount3.Rotation = math.random(-18, 18)

    local Amount4 = Amount

    Amount4.TextSize = TextSize + 24
    t9.Quick(Amount, 0.35, {
        TextStrokeTransparency = 0,
        Rotation = 0,
        TextSize = TextSize
    }, Enum.EasingStyle.Back)
    task.spawn(function() -- line: 2367
        -- upvalues: p115 (copy), p116 (copy), p117 (copy), currentTextAnimId (copy), v217 (copy), v218 (copy), TextSize (copy), v219 (copy), Amount (ref), CloverTick (ref), t6 (copy), t7 (copy), t9 (copy)
        task.wait(0.35)

        if currentTextAnimId ~= t6.currentTextAnimId then
            return
        end

        local v221 = math.max(0.15, p115 - 0.35) / (v217 - 1)
        local v222 = p116.holdDuration or 0

        for i = 2, v217 do
            if currentTextAnimId ~= t6.currentTextAnimId then
                return
            end

            local v223 = "x" .. i
            local v224 = t7.Colors[v223] or v218

            Amount.Text = v223
            Amount.TextSize = TextSize + (v219 and 14 or 10)
            Amount.Rotation = math.random(-7, 7)

            local v225 = v221 * (if v219 then 0.55 else 0.65)

            t9.Quick(Amount, v225, {
                Rotation = 0,
                TextSize = TextSize,
                TextColor3 = v224.primary
            }, Enum.EasingStyle.Back)

            if CloverTick and i < v217 then
                local v226 = v217 - 2
                local v227 = (i - 2) / math.max(1, v226)

                CloverTick.PlaybackSpeed = v227 * 0.8 + 0.7
                CloverTick:Play()
            end

            if not (v219 and i >= 16) then
                task.wait(v221)
            else
                task.wait(v221 + v222 * 0.1)
            end
        end

        if currentTextAnimId ~= t6.currentTextAnimId then
            return
        end

        local v228 = if v219 then 5 else 3
        local v229 = if v219 then 8 else 6

        for _ = 1, v228 do
            task.wait(0.08)
            Amount.TextSize = TextSize + v229
            Amount.Rotation = math.random(-3, 3)
            task.wait(0.08)
            Amount.TextSize = TextSize
            Amount.Rotation = 0
        end

        if p117 then
            p117()
        end
    end)
end

local function FadeOutEffect(p118) -- line: 2430
    -- upvalues: Clover (ref), t2 (copy), Sunburst (ref), UIScale (ref), t7 (copy), t9 (copy), FullReset (copy)
    local v230, v231

    if p118 == "x48" then
        local FadeOutDelayX48 = t7.FadeOutDelayX48

        if FadeOutDelayX48 then
            v230 = FadeOutDelayX48
            v231 = true
        elseif p118 == "x36" then
            local FadeOutDelayX36 = t7.FadeOutDelayX36

            if FadeOutDelayX36 then
                v230 = FadeOutDelayX36
                v231 = true
            else
                v231 = false
            end
        else
            v231 = false
        end
    elseif p118 == "x36" then
        local FadeOutDelayX36 = t7.FadeOutDelayX36

        if FadeOutDelayX36 then
            v230 = FadeOutDelayX36
            v231 = true
        else
            v231 = false
        end
    else
        v231 = false
    end

    if not v231 then
        local v232 = p118 == "x24"
        local FadeOutDelayX24 = if v232 then t7.FadeOutDelayX24 else nil

        v230 = if not v232 or not FadeOutDelayX24 then t7.FadeOutDelay else FadeOutDelayX24
    end

    task.wait(v230)

    local v233 = t2[p118]

    if v233 then
        t9.Quick(v233, 0.5, {
            ImageTransparency = 1
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    end

    local v234 = t9.Quick(Clover, 0.5, {
        Position = UDim2.new(0.982, 0, 0.961, 0)
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

    t9.Quick(UIScale, 0.5, {
        Scale = 0
    }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
    t9.Quick(Sunburst, 0.45, {
        ImageTransparency = 1
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    v234.Completed:Once(function() -- line: 2447
        -- upvalues: FullReset (copy)
        FullReset()
    end)
end

local function PlayEffect(p119) -- line: 2456
    -- upvalues: v1 (ref), UIScale (ref), v2 (ref), v3 (ref), CloverBass (ref), t3 (copy), v6 (copy), t6 (copy), t7 (copy), t8 (copy), t9 (copy), ResetIcons (copy), CleanupX24Effects (copy), CleanupX36Effects (copy), CleanupX48Effects (copy), t10 (copy), t11 (copy), t12 (copy), t13 (copy), t14 (copy), t15 (copy), t18 (copy), TierRing (copy), t22 (copy), CreateScreenFlash (copy), Evolve (copy), FinalBoomEffect (copy), AnimateText (copy), FadeOutEffect (copy)
    if not t6.initialized then
        warn("[LuckEffect] Module not initialized! Call LuckEffect.Init(uiRoot) first.")

        return
    end

    if not t6.effectRunning then
        t6.effectRunning = true
        v6:Clear()
        ResetIcons()
        CleanupX24Effects()
        CleanupX36Effects()
        CleanupX48Effects()

        if p119 ~= "x2" then
            UIScale.Scale = 0
        end

        local v235 = t7.Tiers[p119]
        local v236 = t8.GetPreviousTier(p119)
        local v237 = t3[v236]
        local v238 = t3[p119]

        v237.ImageTransparency = 0

        if v2 then
            v2.PlaybackSpeed = 1
            v2:Play()
        end

        t10.Transition(v236, p119)
        t13.Animate(p119)

        if p119 == "x2" then
            UIScale.Scale = 0
            t9.Quick(UIScale, 0.4, {
                Scale = 1.15
            }, Enum.EasingStyle.Back)
            task.wait(0.4)
            t9.Quick(UIScale, 0.15, {
                Scale = 1.25
            }, Enum.EasingStyle.Quad)
            task.wait(0.15)
            t9.Quick(UIScale, 0.2, {
                Scale = 1
            }, Enum.EasingStyle.Back, Enum.EasingDirection.In)

            if v235.screenFlash then
                CreateScreenFlash(p119)
            end

            if v235.shakeDuration > 0 then
                t11.MicroShake(v235.shakeDuration, v235.shakeIntensity)
            end

            AnimateText("x2", v235.textDuration, v235)
            t22.Scale(v235.pulseCount, 0.6, p119)

            if v235.iconGlowPulse then
                t12.GlowPulse(t3.x2, 0.5, p119)
            end

            task.spawn(function() -- line: 2517
                -- upvalues: p119 (copy), FadeOutEffect (copy)
                FadeOutEffect(p119)
            end)
        else
            t9.Quick(UIScale, 0.55, {
                Scale = 1
            }, Enum.EasingStyle.Back)
            task.delay(0.4, function() -- line: 2525
                -- upvalues: p119 (copy), v235 (copy), v237 (copy), v238 (copy), v1 (ref), UIScale (ref), v3 (ref), CloverBass (ref), t3 (copy), t7 (copy), t9 (copy), t10 (copy), t11 (copy), t12 (copy), t13 (copy), t14 (copy), t15 (copy), t18 (copy), TierRing (copy), t22 (copy), CreateScreenFlash (copy), Evolve (copy), FinalBoomEffect (copy), AnimateText (copy), FadeOutEffect (copy)
                if p119 == "x4" then
                    if v235.screenShake then
                        t11.Enhanced(v235.shakeDuration, v235.shakeIntensity, p119)
                    end

                    Evolve(v237, v238, v235.evolveDuration, v235, p119)
                    AnimateText("x4", v235.textDuration, v235, function() -- line: 2532
                        -- upvalues: p119 (copy), v235 (copy), UIScale (ref), v3 (ref), t3 (copy), t9 (copy), t11 (copy), t12 (copy), TierRing (copy), CreateScreenFlash (copy), FadeOutEffect (copy)
                        if v3 then
                            v3.PlaybackSpeed = 1.1
                            v3:Play()
                        end

                        if v235.screenFlash then
                            CreateScreenFlash(p119)
                        end

                        TierRing("x4", 2.4, 0.85, 8)
                        t9.Quick(UIScale, 0.1, {
                            Scale = 1.42
                        }, Enum.EasingStyle.Back)
                        task.wait(0.1)
                        t9.Quick(UIScale, 0.07, {
                            Scale = 0.92
                        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                        task.wait(0.07)
                        t9.Quick(UIScale, 0.28, {
                            Scale = 1
                        }, Enum.EasingStyle.Elastic)
                        t11.MicroShake(0.3, 2)

                        if t3.x4 then
                            t12.TierShimmer(t3.x4, 0.65, "x4")
                        end

                        task.spawn(function() -- line: 2558
                            -- upvalues: p119 (copy), FadeOutEffect (copy)
                            FadeOutEffect(p119)
                        end)
                    end)
                elseif p119 == "x8" then
                    t11.Enhanced(v235.shakeDuration, v235.shakeIntensity, p119)
                    Evolve(v237, v238, v235.evolveDuration, v235, p119)
                    AnimateText("x8", v235.textDuration, v235, function() -- line: 2569
                        -- upvalues: p119 (copy), UIScale (ref), v3 (ref), t3 (copy), t9 (copy), t11 (copy), t12 (copy), t13 (copy), TierRing (copy), CreateScreenFlash (copy), FadeOutEffect (copy)
                        if v3 then
                            v3.PlaybackSpeed = 0.95
                            v3:Play()
                        end

                        CreateScreenFlash(p119)
                        task.delay(0.12, function() -- line: 2576
                            -- upvalues: p119 (copy), CreateScreenFlash (copy)
                            CreateScreenFlash(p119)
                        end)
                        TierRing("x8", 3, 1.1, 10)
                        task.delay(0.2, function() -- line: 2582
                            -- upvalues: TierRing (copy)
                            TierRing("x8", 2.2, 0.8, 6)
                        end)
                        t9.Quick(UIScale, 0.08, {
                            Scale = 0.72
                        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                        task.wait(0.08)
                        t9.Quick(UIScale, 0.16, {
                            Scale = 1.7
                        }, Enum.EasingStyle.Exponential)
                        task.wait(0.16)
                        t9.Quick(UIScale, 0.07, {
                            Scale = 0.88
                        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                        task.wait(0.07)
                        t9.Quick(UIScale, 0.45, {
                            Scale = 1
                        }, Enum.EasingStyle.Elastic)
                        t13.Explosion()
                        t11.MicroShake(0.5, 5)
                        task.delay(0.18, function() -- line: 2597
                            -- upvalues: t11 (copy)
                            t11.MicroShake(0.28, 3)
                        end)

                        if t3.x8 then
                            t12.TierShimmer(t3.x8, 0.85, "x8")
                        end

                        task.spawn(function() -- line: 2605
                            -- upvalues: p119 (copy), FadeOutEffect (copy)
                            FadeOutEffect(p119)
                        end)
                    end)
                elseif p119 == "x16" then
                    t11.Enhanced(v235.shakeDuration, v235.shakeIntensity, p119)
                    v238.ImageTransparency = 1
                    t9.Quick(v238, v235.evolveDuration, {
                        ImageTransparency = 0
                    }, Enum.EasingStyle.Sine)
                    t9.Quick(v237, v235.evolveDuration * 0.25, {
                        ImageTransparency = 1
                    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                    AnimateText("x16", v235.textDuration, v235, function() -- line: 2619
                        -- upvalues: p119 (copy), FinalBoomEffect (copy), FadeOutEffect (copy)
                        FinalBoomEffect("x16")
                        task.spawn(function() -- line: 2621
                            -- upvalues: p119 (copy), FadeOutEffect (copy)
                            FadeOutEffect(p119)
                        end)
                    end)
                    t22.Scale(v235.pulseCount, v235.evolveDuration, p119)

                    if v235.iconGlowPulse then
                        t12.GlowPulse(v238, v235.evolveDuration, p119)
                    end
                elseif p119 == "x24" then
                    if CloverBass then
                        CloverBass.PlaybackSpeed = 0.9
                        CloverBass:Play()
                    end

                    t14.DarkPulseOverlay(v235.evolveDuration)
                    task.delay(0.3, function() -- line: 2642
                        -- upvalues: v235 (copy), t14 (copy)
                        t14.ChromaticAberration(v235.evolveDuration - 0.5)
                    end)
                    t11.Enhanced(v235.shakeDuration, v235.shakeIntensity, p119)
                    v238.ImageTransparency = 1
                    v238.ImageColor3 = t7.Colors.x24.primary
                    t9.Quick(v237, v235.evolveDuration * 0.2, {
                        ImageTransparency = 1
                    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                    task.delay(v235.evolveDuration * 0.15, function() -- line: 2653
                        -- upvalues: v235 (copy), v238 (copy), t7 (copy), t9 (copy)
                        t9.Quick(v238, v235.evolveDuration * 0.9, {
                            ImageTransparency = 0
                        }, Enum.EasingStyle.Exponential)
                        task.delay(0.3, function() -- line: 2656
                            -- upvalues: v238 (copy), t7 (copy), t9 (copy)
                            t9.Quick(v238, 0.2, {
                                ImageColor3 = t7.Colors.x24.glow
                            })
                            task.wait(0.2)
                            t9.Quick(v238, 0.3, {
                                ImageColor3 = t7.Colors.x24.primary
                            })
                        end)
                    end)
                    AnimateText("x24", v235.textDuration, v235, function() -- line: 2663
                        -- upvalues: p119 (copy), FinalBoomEffect (copy), FadeOutEffect (copy)
                        FinalBoomEffect("x24")
                        task.spawn(function() -- line: 2665
                            -- upvalues: p119 (copy), FadeOutEffect (copy)
                            FadeOutEffect(p119)
                        end)
                    end)
                    t22.Scale(v235.pulseCount, v235.evolveDuration, p119)

                    if v235.iconGlowPulse then
                        task.delay(0.5, function() -- line: 2673
                            -- upvalues: p119 (copy), v235 (copy), v238 (copy), t12 (copy)
                            t12.GlowPulse(v238, v235.evolveDuration - 0.5, p119)
                        end)
                    end
                elseif p119 == "x36" then
                    local v239 = v1:FindFirstChild("ScreenFlash") or Instance.new("Frame")

                    v239.Name = "ScreenFlash"
                    v239.Size = UDim2.new(1, 0, 1, 0)
                    v239.BackgroundColor3 = t7.Colors.x36.accent
                    v239.BackgroundTransparency = 0.72
                    v239.ZIndex = 100
                    v239.Parent = v1
                    t9.Quick(v239, 0.45, {
                        BackgroundTransparency = 1
                    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

                    if CloverBass then
                        CloverBass.PlaybackSpeed = 0.72
                        CloverBass:Play()
                    end

                    t15.AuroraOverlay(v235.evolveDuration + 2)
                    task.delay(0.08, function() -- line: 2697
                        -- upvalues: t7 (copy), t15 (copy)
                        t15.AuraRing(2.2, t7.Colors.x36.accent)
                    end)
                    task.delay(0.28, function() -- line: 2701
                        -- upvalues: v235 (copy), t15 (copy)
                        t15.PinkBlueChromatic(v235.evolveDuration - 0.28)
                    end)
                    t11.Enhanced(v235.shakeDuration, v235.shakeIntensity, p119)

                    if v238 then
                        v238.ImageTransparency = 1
                        v238.ImageColor3 = t7.Colors.x36.accent
                        t9.Quick(v237, v235.evolveDuration * 0.18, {
                            ImageTransparency = 1
                        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                        task.delay(v235.evolveDuration * 0.12, function() -- line: 2713
                            -- upvalues: v235 (copy), v238 (copy), t7 (copy), t9 (copy)
                            t9.Quick(v238, v235.evolveDuration * 0.88, {
                                ImageTransparency = 0
                            }, Enum.EasingStyle.Exponential)
                            task.delay(0.25, function() -- line: 2716
                                -- upvalues: v238 (copy), t7 (copy), t9 (copy)
                                t9.Quick(v238, 0.18, {
                                    ImageColor3 = t7.Colors.x36.secondary
                                })
                                task.wait(0.18)
                                t9.Quick(v238, 0.22, {
                                    ImageColor3 = t7.Colors.x36.primary
                                })
                            end)
                        end)
                    end

                    task.delay(0.9, function() -- line: 2724
                        -- upvalues: t7 (copy), t15 (copy)
                        t15.AuraRing(1.9, t7.Colors.x36.primary)
                    end)
                    task.delay(1.9, function() -- line: 2727
                        -- upvalues: t7 (copy), t15 (copy)
                        t15.AuraRing(1.7, t7.Colors.x36.secondary)
                    end)
                    task.delay(3, function() -- line: 2730
                        -- upvalues: t7 (copy), t15 (copy)
                        t15.AuraRing(1.5, t7.Colors.x36.accent)
                    end)
                    task.delay(4.2, function() -- line: 2733
                        -- upvalues: t7 (copy), t15 (copy)
                        t15.AuraRing(1.3, t7.Colors.x36.glow)
                    end)
                    task.delay(1.2, function() -- line: 2737
                        -- upvalues: t10 (copy)
                        t10.PulseVignette("x36", 0.14, 0.55)
                    end)
                    task.delay(2.8, function() -- line: 2740
                        -- upvalues: t10 (copy)
                        t10.PulseVignette("x36", 0.18, 0.55)
                    end)
                    task.delay(4.5, function() -- line: 2743
                        -- upvalues: t10 (copy)
                        t10.PulseVignette("x36", 0.2, 0.5)
                    end)

                    if v235.iconGlowPulse and v238 then
                        task.delay(0.7, function() -- line: 2748
                            -- upvalues: v235 (copy), v238 (copy), t12 (copy)
                            t12.AuraPulse(v238, v235.evolveDuration - 0.7)
                        end)
                    end

                    t22.Scale(v235.pulseCount, v235.evolveDuration, p119)
                    AnimateText("x36", v235.textDuration, v235, function() -- line: 2755
                        -- upvalues: p119 (copy), FinalBoomEffect (copy), FadeOutEffect (copy)
                        FinalBoomEffect("x36")
                        task.spawn(function() -- line: 2757
                            -- upvalues: p119 (copy), FadeOutEffect (copy)
                            FadeOutEffect(p119)
                        end)
                    end)
                elseif p119 == "x48" then
                    local v240 = v1:FindFirstChild("ScreenFlash") or Instance.new("Frame")

                    v240.Name = "ScreenFlash"
                    v240.Size = UDim2.new(1, 0, 1, 0)
                    v240.BackgroundColor3 = t7.Colors.x48.void
                    v240.BackgroundTransparency = 0.55
                    v240.ZIndex = 100
                    v240.Parent = v1
                    t9.Quick(v240, 0.6, {
                        BackgroundTransparency = 1
                    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

                    if CloverBass then
                        CloverBass.PlaybackSpeed = 0.6
                        CloverBass:Play()
                    end

                    t18.StormOverlay(v235.evolveDuration + 2.2)
                    task.delay(0.1, function() -- line: 2782
                        -- upvalues: t7 (copy), t18 (copy)
                        t18.StormRing(2.3, t7.Colors.x48.accent)
                    end)
                    task.delay(0.32, function() -- line: 2786
                        -- upvalues: v235 (copy), t18 (copy)
                        t18.StormChromatic(v235.evolveDuration - 0.32)
                    end)
                    t11.Enhanced(v235.shakeDuration, v235.shakeIntensity, p119)

                    if v238 then
                        v238.ImageTransparency = 1
                        v238.ImageColor3 = Color3.new(1, 1, 1)
                    end

                    t18.LightningStrike(0.8)
                    t18.LightningStrike(1.9)
                    t18.LightningStrike(2.7)
                    t18.LightningStrike(3.4)
                    t18.LightningStrike(4)
                    t18.LightningStrike(4.5)
                    t18.LightningStrike(4.9)
                    t18.LightningStrike(5.3)
                    t18.LightningStrike(5.6)
                    task.delay(1, function() -- line: 2809
                        -- upvalues: t7 (copy), t18 (copy)
                        t18.StormRing(1.9, t7.Colors.x48.primary)
                    end)
                    task.delay(2.1, function() -- line: 2812
                        -- upvalues: t7 (copy), t18 (copy)
                        t18.StormRing(1.7, t7.Colors.x48.glow)
                    end)
                    task.delay(3.2, function() -- line: 2815
                        -- upvalues: t7 (copy), t18 (copy)
                        t18.StormRing(1.5, t7.Colors.x48.secondary)
                    end)
                    task.delay(4.4, function() -- line: 2818
                        -- upvalues: t7 (copy), t18 (copy)
                        t18.StormRing(1.3, t7.Colors.x48.highlight)
                    end)
                    task.delay(1.3, function() -- line: 2822
                        -- upvalues: t10 (copy)
                        t10.PulseVignette("x48", 0.14, 0.55)
                    end)
                    task.delay(3, function() -- line: 2825
                        -- upvalues: t10 (copy)
                        t10.PulseVignette("x48", 0.18, 0.55)
                    end)
                    task.delay(4.8, function() -- line: 2828
                        -- upvalues: t10 (copy)
                        t10.PulseVignette("x48", 0.22, 0.5)
                    end)

                    if v235.iconGlowPulse and v237 then
                        task.delay(0.7, function() -- line: 2833
                            -- upvalues: v235 (copy), v237 (copy), t18 (copy)
                            t18.StormIconFlicker(v237, v235.evolveDuration - 0.7)
                        end)
                    end

                    t22.Scale(v235.pulseCount, v235.evolveDuration, p119)
                    AnimateText("x48", v235.textDuration, v235, function() -- line: 2840
                        -- upvalues: p119 (copy), FinalBoomEffect (copy), FadeOutEffect (copy)
                        FinalBoomEffect("x48")
                        task.spawn(function() -- line: 2842
                            -- upvalues: p119 (copy), FadeOutEffect (copy)
                            FadeOutEffect(p119)
                        end)
                    end)
                end
            end)
        end
    end
end

local t25 = {
    x2 = true,
    x4 = true,
    x8 = true,
    x16 = true,
    x24 = true,
    x36 = true,
    x48 = true
}

local function ValidateTier(p120) -- line: 2865
    -- upvalues: t25 (copy)
    if type(p120) ~= "string" then
        warn("[LuckEffect] Invalid tier type: expected string, got " .. type(p120))

        return nil
    end

    local v241 = p120:lower()

    if not v241:match("^x") then
        v241 = "x" .. v241
    end

    if t25[v241] then
        return v241
    end

    warn("[LuckEffect] Invalid tier: " .. tostring(p120) .. ". Valid tiers: x2, x4, x8, x16, x24, x36, x48")

    return nil
end

local function GetServerLuckData() -- line: 2888
    -- upvalues: ReplicatedStorage (copy)
    return ReplicatedStorage:FindFirstChild("ServerLuckData")
end

local function ShouldPlayEffect(p121) -- line: 2892
    -- upvalues: t6 (copy)
    if not p121 or p121 <= t6.lastProcessedEventTime then
        return false
    end

    return not (p121 < t6.clientJoinTime - 1)
end

local function OnServerLuckChanged() -- line: 2909
    -- upvalues: ReplicatedStorage (copy), t1 (copy), t6 (copy)
    local ServerLuckData = ReplicatedStorage:FindFirstChild("ServerLuckData")

    if not ServerLuckData then
        return
    end

    local LuckMultiplier = ServerLuckData:GetAttribute("LuckMultiplier")
    local LuckStartTime = ServerLuckData:GetAttribute("LuckStartTime")

    if not LuckMultiplier or not LuckStartTime or LuckStartTime <= t6.lastProcessedEventTime or LuckStartTime < t6.clientJoinTime - 1 then
        return
    end

    t6.lastProcessedEventTime = LuckStartTime

    local v242 = "x" .. tostring(LuckMultiplier)

    t1.Play(v242)
end

function t1.Init(p122) -- line: 2930
    -- upvalues: v1 (ref), Clover (ref), t2 (copy), Sunburst (ref), UIScale (ref), Amount (ref), v2 (ref), v3 (ref), CloverBass (ref), CloverPrice (ref), CloverTick (ref), t3 (copy), t6 (copy), FullReset (copy)
    if t6.initialized then
        warn("[LuckEffect] Already initialized!")

        return false
    end

    v1 = p122

    if t6.clientJoinTime == 0 then
        t6.clientJoinTime = tick()
    end

    Clover = v1:FindFirstChild("Clover")

    if not Clover then
        error("[LuckEffect] Missing 'Clover' element in UI!")
    end

    UIScale = Clover:FindFirstChild("UIScale")
    Amount = Clover:FindFirstChild("Amount")
    v2 = Clover:FindFirstChild("Cloversfx")
    v3 = Clover:FindFirstChild("CloverBoom")
    CloverBass = Clover:FindFirstChild("CloverBass")
    CloverPrice = Clover:FindFirstChild("CloverPrice")
    CloverTick = Clover:FindFirstChild("CloverTick")

    if not UIScale then
        error("[LuckEffect] Missing 'UIScale' in Clover!")
    end

    if not Amount then
        error("[LuckEffect] Missing 'Amount' in Clover!")
    end

    t3.x2 = Clover:FindFirstChild("x2")
    t3.x4 = Clover:FindFirstChild("x4")
    t3.x8 = Clover:FindFirstChild("x8")
    t3.x16 = Clover:FindFirstChild("x16")
    t3.x24 = Clover:FindFirstChild("x24")
    t3.x36 = Clover:FindFirstChild("x36")
    t3.x48 = Clover:FindFirstChild("x48")

    for v243, v244 in pairs(t3) do
        if not v244 then
            if v243 == "x24" then
                warn("[LuckEffect] Missing icon: x24 - x24 effects will be limited")
            elseif v243 == "x36" then
                warn("[LuckEffect] Missing icon: x36 - x36 effects will be limited")
            elseif v243 == "x48" then
                warn("[LuckEffect] Missing icon: x48 - x48 effects will be limited")
            else
                error("[LuckEffect] Missing icon: " .. v243)
            end
        end
    end

    t2.x2 = v1:FindFirstChild("LuckVignette2")
    t2.x4 = v1:FindFirstChild("LuckVignette4")
    t2.x8 = v1:FindFirstChild("LuckVignette8")
    t2.x16 = v1:FindFirstChild("LuckVignette16")
    t2.x24 = v1:FindFirstChild("LuckVignette24")
    t2.x36 = v1:FindFirstChild("LuckVignette36")
    t2.x48 = v1:FindFirstChild("LuckVignette48")

    for v245, v246 in pairs(t2) do
        if not v246 then
            if v245 == "x24" then
                warn("[LuckEffect] Missing vignette: LuckVignette24 - x24 vignette effects will be limited")
            elseif v245 == "x36" then
                warn("[LuckEffect] Missing vignette: LuckVignette36 - x36 vignette effects will be limited")
            elseif v245 == "x48" then
                warn("[LuckEffect] Missing vignette: LuckVignette48 - x48 vignette effects will be limited")
            else
                error("[LuckEffect] Missing vignette: LuckVignette" .. v245:sub(2))
            end
        end
    end

    Sunburst = v1:FindFirstChild("Sunburst")

    if not Sunburst then
        error("[LuckEffect] Missing 'Sunburst' element!")
    end

    t6.originalCloverPosition = Clover.Position
    t6.originalCloverRotation = Clover.Rotation
    FullReset()
    t6.initialized = true

    return true
end

function t1.BindToServerLuck() -- line: 3015
    -- upvalues: ReplicatedStorage (copy), t1 (copy), t6 (copy), OnServerLuckChanged (copy)
    if not t6.initialized then
        warn("[LuckEffect] Must call Init() before BindToServerLuck()")

        return false
    end

    if t6.serverLuckBinding then
        t6.serverLuckBinding:Disconnect()
    end

    local ServerLuckData = ReplicatedStorage:FindFirstChild("ServerLuckData")

    if ServerLuckData then
        t6.serverLuckBinding = ServerLuckData:GetAttributeChangedSignal("LuckStartTime"):Connect(OnServerLuckChanged)

        return true
    end

    warn("[LuckEffect] ServerLuckData not found in ReplicatedStorage. Creating listener...")

    local connection

    connection = ReplicatedStorage.ChildAdded:Connect(function(p123) -- line: 3030
        -- upvalues: connection (ref), t1 (copy)
        if p123.Name == "ServerLuckData" then
            connection:Disconnect()
            t1.BindToServerLuck()
        end
    end)

    return false
end

function t1.UnbindFromServerLuck() -- line: 3044
    -- upvalues: t6 (copy)
    if t6.serverLuckBinding then
        t6.serverLuckBinding:Disconnect()
        t6.serverLuckBinding = nil
    end
end

function t1.Play(p124, p125) -- line: 3051
    -- upvalues: v2 (ref), v3 (ref), t6 (copy), FullReset (copy), PlayEffect (copy), ValidateTier (copy)
    local v247 = ValidateTier(p124)

    if v247 then
        if p125 and type(p125) == "table" then
            if p125.sound == false then
                local v248 = v2
                local v249 = v3

                v2 = nil
                v3 = nil
                PlayEffect(v247)
                task.defer(function() -- line: 3064
                    -- upvalues: v248 (copy), v249 (copy), v2 (ref), v3 (ref)
                    v2 = v248
                    v3 = v249
                end)

                return
            end

            if p125.force == true and t6.effectRunning then
                FullReset()
                task.wait()
            end
        end

        PlayEffect(v247)
    end
end

function t1.Reset() -- line: 3080
    -- upvalues: FullReset (copy)
    FullReset()
end

function t1.IsRunning() -- line: 3084
    -- upvalues: t6 (copy)
    return t6.effectRunning
end

function t1.IsInitialized() -- line: 3088
    -- upvalues: t6 (copy)
    return t6.initialized
end

function t1.GetValidTiers() -- line: 3092
    return { "x2", "x4", "x8", "x16", "x24", "x36", "x48" }
end

function t1.SetJoinGracePeriod(p126) -- line: 3096
    -- upvalues: t7 (copy)
    t7.JoinGracePeriod = p126
end

function t1.PlayIfNewEvent(p127, p128) -- line: 3100
    -- upvalues: t1 (copy), t6 (copy)
    if t6.initialized then
        if not p128 or p128 <= t6.lastProcessedEventTime or p128 < t6.clientJoinTime - 1 then
            return false
        end

        t6.lastProcessedEventTime = p128
        t1.Play(p127, {
            force = true
        })

        return true
    end

    warn("[LuckEffect] Module not initialized!")

    return false
end

function t1.GetJoinTime() -- line: 3115
    -- upvalues: t6 (copy)
    return t6.clientJoinTime
end

t1.Config = t7
t1.Effects = {
    Shake = t11,
    Pulse = t22,
    Icon = t12,
    Sunburst = t13,
    Vignette = t10,
    X24 = t14,
    X36 = t15,
    X48 = t18,
    TierRing = TierRing
}

return t1
