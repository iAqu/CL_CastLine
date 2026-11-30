-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local v1 = Color3.new(1, 1, 1)
local t1 = {}

local function lerp(p1, p2, p3) -- line: 11
    return p1 + (p2 - p1) * p3
end

local function multiply(p4, p5) -- line: 15
    return Color3.new(p4.R * p5.R, p4.G * p5.G, p4.B * p5.B)
end

local function luminance(p6) -- line: 19
    return 0.2126 * p6.R + 0.7152 * p6.G + 0.0722 * p6.B
end

local function matched(p7, p8) -- line: 23
    local v2 = 0.2126 * p7.R + 0.7152 * p7.G + 0.0722 * p7.B

    if v2 <= 0 then
        return p8
    end

    local v3 = (0.2126 * p8.R + 0.7152 * p8.G + 0.0722 * p8.B) / v2

    return Color3.new(math.min(p7.R * v3, 1), math.min(p7.G * v3, 1), (math.min(p7.B * v3, 1)))
end

local function normalized(p9) -- line: 32
    -- upvalues: v1 (copy)
    local v9 = math.max(p9.R, p9.G, p9.B)

    if v9 > 0 then
        return (Color3.new(p9.R / v9, p9.G / v9, p9.B / v9))
    end

    return v1
end

local function ease(p10) -- line: 37
    return TweenInfo.new(p10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end

function t1.Settings(p11) -- line: 41
    return p11.Config.UnderwaterLookConfig
end

function t1.Effects(p12) -- line: 45
    return p12.Cinematic.Sub.Effects
end

function t1.HarpoonDive(p13) -- line: 49
    local Harpoon = rawget(p13.Controllers, "Harpoon")
    local v10 = Harpoon and Harpoon.Dive

    if type(v10) ~= "table" then
        return false
    end

    if v10.Pending == true or v10.Active == true then
        return true
    end

    return v10.Surfacing == true
end

function t1.Night(p14) -- line: 55
    local DayNight = rawget(p14.Controllers.Map, "DayNight")

    return DayNight and DayNight.NightAlpha or 0
end

function t1.EventAccent(p15) -- line: 60
    -- upvalues: v1 (copy)
    local MutationEvent = rawget(p15.Controllers.Map, "MutationEvent")

    if MutationEvent then
        local function v11() -- line: 65
            -- upvalues: MutationEvent (copy)
            return MutationEvent:PrimaryEvent()
        end

        local ok, result = pcall(v11)

        if ok then
            local v12 = result and p15:Settings().Events[result]

            if v12 then
                return v12.Color, v12.Strength
            end
        else
            warn(string.format("depth_look_event_failed: %s", (tostring(result))))
        end
    end

    return v1, 0
end

function t1.Segment(p16, p17) -- line: 79
    local Stops = p16:Settings().Stops

    if p17 <= Stops[1].Depth then
        return Stops[1], Stops[1], 0
    end

    for i = 2, #Stops do
        local v13 = Stops[i]

        if p17 < v13.Depth then
            local v14 = Stops[i - 1]

            return v14, v13, (p17 - v14.Depth) / (v13.Depth - v14.Depth)
        end
    end

    local v15 = Stops[#Stops]

    return v15, v15, 0
end

function t1.Look(p18, p19) -- line: 95
    -- upvalues: v1 (copy), matched (copy)
    local v16 = p18:Settings()

    if p18.Legacy then
        local Harpoon = v16.Harpoon

        return {
            Sun = 1,
            Lure = 0,
            Water = Harpoon.Water,
            Density = Harpoon.Density,
            Haze = Harpoon.Haze,
            Offset = Harpoon.Offset,
            TintColor = Harpoon.Tint,
            Saturation = Harpoon.Saturation,
            Brightness = Harpoon.Brightness,
            Contrast = Harpoon.Contrast
        }
    end

    local v17, v18, v19 = p18:Segment(p19)
    local v20 = p18.AccentColor or v1
    local v21 = p18.AccentStrength or 0
    local v22 = p18:Night()
    local Sun = v17.Sun
    local v23 = Sun + (v18.Sun - Sun) * v19
    local v24 = v17.Water:Lerp(v18.Water, v19)
    local NightWater = v16.NightWater
    local v25 = v22 * v23
    local v26 = (NightWater - 1) * v25 + 1
    local v27 = v24:Lerp(matched(v20, v24), v21)
    local t2 = {
        Water = Color3.new(v27.R * v26, v27.G * v26, v27.B * v26)
    }
    local Density = v17.Density

    t2.Density = Density + (v18.Density - Density) * v19
    t2.Haze = v16.Haze
    t2.Offset = v16.Offset

    local v28 = v17.Tint:Lerp(v18.Tint, v19)
    local v29 = math.max(v20.R, v20.G, v20.B)
    local v31 = v1:Lerp(if v29 > 0 then Color3.new(v20.R / v29, v20.G / v29, v20.B / v29) else v1, v21 * v16.EventGrade)

    t2.TintColor = Color3.new(v28.R * v31.R, v28.G * v31.G, v28.B * v31.B)

    local Saturation = v17.Saturation

    t2.Saturation = Saturation + (v18.Saturation - Saturation) * v19

    local Brightness = v17.Brightness

    t2.Brightness = Brightness + (v18.Brightness - Brightness) * v19 + v16.NightLift * v22

    local Contrast = v17.Contrast

    t2.Contrast = Contrast + (v18.Contrast - Contrast) * v19
    t2.Sun = v23

    local Lure = v17.Lure

    t2.Lure = Lure + (v18.Lure - Lure) * v19

    return t2
end

function t1.Layer(p20) -- line: 134
    local v32 = p20:Settings()

    if p20.Legacy then
        return {
            Lighting = {
                Ambient = v32.Harpoon.Ambient
            }
        }
    end

    local v33 = p20.Controllers.Map.LightingDirector:BaseCopy()

    return {
        Lighting = {
            Ambient = v32.Ambient
        },
        ColorCorrection = v33.ColorCorrection,
        Bloom = v33.Bloom
    }
end

function t1.LureBrightness(p21, p22) -- line: 147
    local Lure = p21:Settings().Lure

    return Lure.Brightness * math.max(p22.Lure, Lure.Night * p21:Night())
end

function t1.SetSun(p23, p24) -- line: 152
    local _ipairs = ipairs
    local v35 = p23:Effects()

    for _, v36 in _ipairs(rawget(v35, "UnderwaterSunlight") or {}) do
        local v37 = v36[1]
        local v38 = v36[2]

        if v37.Parent then
            v37.Rate = v38 * p24
        end
    end
end

function t1.SetHaze(p25, p26) -- line: 161
    -- upvalues: TweenService (copy), Lighting (copy)
    local v39 = p25:Effects()
    local v40 = p25:Settings()
    local UnderwaterHazeTween = rawget(v39, "UnderwaterHazeTween")

    if UnderwaterHazeTween then
        UnderwaterHazeTween:Cancel()
        v39.UnderwaterHazeTween = nil
    end

    local UnderwaterHaze = rawget(v39, "UnderwaterHaze")

    if p26 then
        local v41 = p25:Look(p25.Depth or 0)
        local Parent = if UnderwaterHaze then UnderwaterHaze.Parent else nil
        local Atmosphere

        if not UnderwaterHaze or not Parent then
            Atmosphere = Instance.new("Atmosphere")
            Atmosphere.Name = "UnderwaterHaze"
            Atmosphere.Density = 0
            Atmosphere.Haze = 0
            Atmosphere.Glare = 0
            Atmosphere.Color = v41.Water
            Atmosphere.Decay = v40.Harpoon.Decay
            Atmosphere.Parent = Lighting
            v39.UnderwaterHaze = Atmosphere
        else
            Atmosphere = UnderwaterHaze
        end

        Atmosphere.Offset = v41.Offset

        local EnterTime = v40.EnterTime
        local tween = TweenService:Create(Atmosphere, TweenInfo.new(EnterTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Density = v41.Density,
            Haze = v41.Haze,
            Color = v41.Water
        })

        v39.UnderwaterHazeTween = tween
        tween:Play()
    else
        local Parent = if UnderwaterHaze then UnderwaterHaze.Parent else nil

        if UnderwaterHaze and Parent then
            local HazeOutTime = v40.HazeOutTime
            local tween = TweenService:Create(UnderwaterHaze, TweenInfo.new(HazeOutTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Density = 0,
                Haze = 0
            })

            v39.UnderwaterHazeTween = tween
            tween.Completed:Connect(function(p27) -- line: 201
                -- upvalues: v39 (copy), UnderwaterHaze (copy)
                if p27 == Enum.PlaybackState.Completed and not v39.Submerged and UnderwaterHaze.Parent then
                    UnderwaterHaze:Destroy()
                end
            end)
            tween:Play()
        end
    end
end

function t1.StartLure(p28, p29) -- line: 209
    -- upvalues: TweenService (copy)
    p28:StopLure(0)

    local ActiveBait = p28.Cinematic.ActiveBait

    if p28.Legacy or not ActiveBait or not ActiveBait.Parent then
        return
    end

    local Lure = p28:Settings().Lure
    local Part = Instance.new("Part")

    Part.Name = "DepthLure"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.CFrame = CFrame.new(ActiveBait.Position)

    local PointLight = Instance.new("PointLight")

    PointLight.Color = Lure.Color
    PointLight.Range = Lure.Range
    PointLight.Brightness = 0
    PointLight.Shadows = false
    PointLight.Parent = Part
    Part.Parent = workspace
    p28.Lure = PointLight

    local EnterTime = p28:Settings().EnterTime

    TweenService:Create(PointLight, TweenInfo.new(EnterTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = p28:LureBrightness(p29)
    }):Play()
end

function t1.FollowLure(p30) -- line: 237
    local Lure = p30.Lure
    local v42 = Lure and Lure.Parent
    local ActiveBait = p30.Cinematic.ActiveBait
    local CurrentCamera = workspace.CurrentCamera

    if not (not Lure or ActiveBait and ActiveBait.Parent) then
        p30:StopLure(p30:Settings().ExitTime)
    elseif not Lure and ActiveBait and ActiveBait.Parent then
        p30:StartLure(p30:Look(p30.Depth or 0))
    else
        if not (v42 and ActiveBait and CurrentCamera) then
            return
        end

        local v43 = CurrentCamera.CFrame.Position - ActiveBait.Position
        local v44 = if v43.Magnitude > 0.01 then v43.Unit * p30:Settings().Lure.TowardCamera else Vector3.new(0, 0, 0)

        v42.CFrame = CFrame.new(ActiveBait.Position + v44)
    end
end

function t1.StopLure(p31, p32) -- line: 258
    -- upvalues: TweenService (copy)
    local Lure = p31.Lure

    p31.Lure = nil

    if Lure then
        local LureParent = Lure.Parent

        if p32 <= 0 or not LureParent then
            if LureParent then
                LureParent:Destroy()
            else
                Lure:Destroy()
            end
        else
            local tween = TweenService:Create(Lure, TweenInfo.new(p32, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0
            })

            tween.Completed:Connect(function() -- line: 274
                -- upvalues: LureParent (copy)
                LureParent:Destroy()
            end)
            tween:Play()
        end
    end
end

function t1.Enter(p33) -- line: 280
    -- upvalues: TweenService (copy), v1 (copy)
    local v45 = p33:Settings()

    p33.Legacy = p33:HarpoonDive()
    p33.Depth = 0
    p33.Written = nil
    p33.Stepped = nil

    if p33.Legacy then
        p33.AccentColor = v1
        p33.AccentStrength = 0
    else
        local v46, v47 = p33:EventAccent()

        p33.AccentColor = v46
        p33.AccentStrength = v47
    end

    local AccentColor, AccentStrength = p33.AccentColor, p33.AccentStrength

    p33.TargetColor = AccentColor
    p33.TargetStrength = AccentStrength
    p33.AccentPoll = 0

    local LightingDirector = p33.Controllers.Map.LightingDirector

    LightingDirector:Set("Underwater", LightingDirector.Priority.Underwater, p33:Layer(), v45.EnterTime)
    p33:SetHaze(true)

    local v48 = p33:Look(0)
    local v49 = p33:Effects():EnsureUnderwaterEffects()
    local EnterTime = v45.EnterTime

    TweenService:Create(v49, TweenInfo.new(EnterTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TintColor = v48.TintColor,
        Saturation = v48.Saturation,
        Brightness = v48.Brightness,
        Contrast = v48.Contrast
    }):Play()
    p33:SetSun(v48.Sun)
    p33:StartLure(v48)

    local DepthAmbience = p33.Cinematic.Sub.DepthAmbience

    if DepthAmbience then
        DepthAmbience:Enter(p33.Legacy)
    end
end

function t1.Exit(p34) -- line: 313
    -- upvalues: TweenService (copy), v1 (copy)
    local v50 = p34:Settings()

    p34.Controllers.Map.LightingDirector:Clear("Underwater", v50.ExitTime)
    p34:SetHaze(false)

    local v51 = p34:Effects():EnsureUnderwaterEffects()
    local ExitTime = v50.ExitTime

    TweenService:Create(v51, TweenInfo.new(ExitTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Saturation = 0,
        Brightness = 0,
        Contrast = 0,
        TintColor = v1
    }):Play()
    p34:StopLure(v50.ExitTime)

    local DepthAmbience = p34.Cinematic.Sub.DepthAmbience

    if DepthAmbience then
        DepthAmbience:Exit()
    end
end

function t1.StepAccent(p35, p36, p37) -- line: 330
    -- upvalues: v1 (copy)
    local v52 = p35:Settings()

    if (p35.AccentPoll or 0) <= p36 then
        p35.AccentPoll = p36 + v52.EventPoll

        local v53, v54 = p35:EventAccent()

        p35.TargetColor = v53
        p35.TargetStrength = v54
    end

    local v55 = p35.AccentColor or v1
    local v56 = p35.AccentStrength or 0
    local v57 = p35.TargetColor or v1
    local v58 = p35.TargetStrength or 0

    if math.abs(v57.R - v55.R) + math.abs(v57.G - v55.G) + math.abs(v57.B - v55.B) + math.abs(v58 - v56) < 0.002 then
        p35.AccentColor = v57
        p35.AccentStrength = v58

        return false
    end

    local v67 = 1 - math.exp(-p37 / v52.EventSmoothing)

    p35.AccentColor = v55:Lerp(v57, v67)
    p35.AccentStrength = v56 + (v58 - v56) * v67

    return true
end

function t1.Apply(p38, p39) -- line: 349
    local v68 = p38:Effects()
    local v69 = v68:EnsureUnderwaterEffects()

    v69.TintColor = p39.TintColor
    v69.Saturation = p39.Saturation
    v69.Brightness = p39.Brightness
    v69.Contrast = p39.Contrast

    local UnderwaterHaze = rawget(v68, "UnderwaterHaze")

    if UnderwaterHaze and UnderwaterHaze.Parent then
        UnderwaterHaze.Color = p39.Water
        UnderwaterHaze.Density = p39.Density
    end

    p38:SetSun(p39.Sun)

    if p38.Lure then
        p38.Lure.Brightness = p38:LureBrightness(p39)
    end
end

function t1.Update(p40, p41) -- line: 367
    local v70 = p40:Effects()

    if v70.Submerged and not p40.Legacy then
        local v71 = p40:Settings()
        local elapsed = os.clock()
        local v73 = math.clamp(elapsed - (p40.Stepped or elapsed), 0, 0.1)

        p40.Stepped = elapsed
        p40:FollowLure()

        if elapsed - (v70.SubmergedAt or 0) < v71.Settle then
            return
        end

        local v74 = p40.Depth or 0
        local v75 = if v74 < p41 then v71.DescendSmoothing else v71.AscendSmoothing
        local v78 = v74 + (p41 - v74) * (1 - math.exp(-v73 / v75))

        p40.Depth = v78

        local v79 = p40:StepAccent(elapsed, v73)

        if p40.Written and math.abs(v78 - p40.Written) < v71.WriteStep and not v79 then
            return
        end

        p40.Written = v78
        p40:Apply(p40:Look(v78))
    end
end

return t1
