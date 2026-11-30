-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local t1 = {}

local function waterSheet() -- line: 17
    local Water = workspace:FindFirstChild("Water")
    local Water2 = Water and Water:FindFirstChild("Water")

    return if Water2 and Water2:IsA("Model") then Water2 else nil
end

local function pack(p1, p2, p3, p4, p5) -- line: 23
    return {
        p1.R,
        p1.G,
        p1.B,
        p2.R,
        p2.G,
        p2.B,
        p3,
        p4,
        p5
    }
end

local function lerpLook(p6, p7, p8) -- line: 43
    local v1 = table.create(9)

    for i = 1, 9 do
        v1[i] = p6[i] + (p7[i] - p6[i]) * p8
    end

    return v1
end

local function smoothstep(p9) -- line: 51
    local v2 = math.clamp(p9, 0, 1)

    return v2 * v2 * (3 - v2 * 2)
end

function t1.Capture(p10) -- line: 56
    if p10.Parts then
        return true
    end

    local Water = workspace:FindFirstChild("Water")
    local Water2 = Water and Water:FindFirstChild("Water")

    if not (Water2 and Water2:IsA("Model")) then
        Water2 = nil
    end

    if Water2 then
        local t2 = {}

        for _, child in ipairs(Water2:GetChildren()) do
            if child:IsA("BasePart") then
                local Texture = child:FindFirstChildOfClass("Texture")
                local t3 = {
                    Part = child,
                    Texture = Texture,
                    Color = child.Color,
                    Reflectance = child.Reflectance,
                    Transparency = child.Transparency
                }

                if Texture then
                    t3.TextureColor = Texture.Color3
                    t3.TextureTransparency = Texture.Transparency
                else
                    t3.TextureColor = nil
                    t3.TextureTransparency = nil
                end

                table.insert(t2, t3)
            end
        end

        local v3 = t2[1]

        if v3 then
            p10.Parts = t2
            p10.SurfaceY = v3.Part.Position.Y + v3.Part.Size.Y / 2

            local Color = v3.Color
            local v4 = v3.TextureColor or Color3.new(1, 1, 1)
            local Reflectance, Transparency = v3.Reflectance, v3.Transparency
            local v5 = v3.TextureTransparency or 1

            p10.Home = {
                Color.R,
                Color.G,
                Color.B,
                v4.R,
                v4.G,
                v4.B,
                Reflectance,
                Transparency,
                v5
            }
            p10.Mid = table.clone(p10.Home)
            p10.Current = table.clone(p10.Home)
            p10.Written = table.clone(p10.Home)

            return true
        end

        warn(string.format("[WaterZones] Water.Water has no slabs -- the sea will not change colour"))
    end

    return false
end

function t1.ZoneLook(p11, p12, p13) -- line: 101
    local Home = p11.Home
    local v6 = p12.TextureColor or Color3.new(Home[4], Home[5], Home[6])

    if p12.Shimmer then
        v6 = Color3.fromHSV(p13 / p12.Shimmer.Period % 1, p12.Shimmer.Saturation, 1)
    end

    local v7 = p12.Color or Color3.new(Home[1], Home[2], Home[3])
    local v8 = p12.Reflectance or Home[7]
    local v9 = p12.Transparency or Home[8]
    local v10 = p12.TextureTransparency or Home[9]

    return {
        v7.R,
        v7.G,
        v7.B,
        v6.R,
        v6.G,
        v6.B,
        v8,
        v9,
        v10
    }
end

function t1.LookAt(p14, p15, p16) -- line: 116
    -- upvalues: lerpLook (copy)
    local WaterZonesConfig = p14.Config.WaterZonesConfig
    local Zones = WaterZonesConfig.Zones

    if p15 <= Zones[1].Start then
        return p14:ZoneLook(Zones[1], p16)
    end

    for i = 2, #Zones do
        local v11 = Zones[i - 1]
        local v12 = Zones[i]

        if p15 < v12.Start then
            local v17 = math.clamp((math.log(p15 / v11.Start) / math.log(v12.Start / v11.Start) - WaterZonesConfig.Hold) / (1 - WaterZonesConfig.Hold), 0, 1)
            local v18 = v17 * v17 * (3 - v17 * 2)

            return (lerpLook(p14:ZoneLook(v11, p16), p14:ZoneLook(v12, p16), v18))
        end
    end

    return p14:ZoneLook(Zones[#Zones], p16)
end

function t1.OverlayAlpha(p17, p18) -- line: 133
    -- upvalues: TweenService (copy)
    local Overlay = p17.Overlay

    if not Overlay then
        return 0
    end

    local v19 = if Overlay.Duration > 0 then math.clamp((p18 - Overlay.Start) / Overlay.Duration, 0, 1) else 1

    return Overlay.From + (Overlay.To - Overlay.From) * TweenService:GetValue(v19, Enum.EasingStyle.Sine, Overlay.Direction)
end

function t1.Write(p19, p20, p21, p22) -- line: 144
    local v21 = Color3.new(p20[1], p20[2], p20[3])
    local v22 = Color3.new(p20[4], p20[5], p20[6])
    local v23 = p20[7]
    local v24 = p20[8]
    local v25, v26
    local v27 = v23
    local v28 = v24

    if p21 and p22 > 0 then
        local v29 = p22 * (p21.Strength or 1)
        local v30 = v21:Lerp(p21.Color, v29)
        local v31 = if p21.TextureColor then v22:Lerp(p21.TextureColor, v29) else v22
        local CurrentCamera = workspace.CurrentCamera

        v25 = v30
        v26 = v31

        if CurrentCamera and p19.SurfaceY and CurrentCamera.CFrame.Position.Y >= p19.SurfaceY then
            v27 = if p21.Reflectance then v23 + (p21.Reflectance - v23) * v29 else v23

            if p21.Transparency then
                v28 = v24 + (p21.Transparency - v24) * v29
            end
        end
    else
        v25 = v21
        v26 = v22
    end

    local v33 = p20[9]
    local t4 = {
        v25.R,
        v25.G,
        v25.B,
        v26.R,
        v26.G,
        v26.B,
        v27,
        v28,
        v33
    }
    local v34 = false

    for i = 1, 9 do
        if math.abs(t4[i] - p19.Written[i]) > 0.0007843137254901962 then
            v34 = true
            break
        end
    end

    if not v34 then
        return
    end

    p19.Written = t4

    local v36 = Color3.new(t4[4], t4[5], t4[6])

    for _, v37 in ipairs(p19.Parts) do
        local Part = v37.Part

        if Part.Parent then
            Part.Color = v25
            Part.Reflectance = t4[7]
            Part.Transparency = t4[8]

            local Texture = v37.Texture

            if Texture then
                Texture.Color3 = v36
                Texture.Transparency = t4[9]
            end
        end
    end
end

function t1.Restore(p23) -- line: 194
    for _, v38 in ipairs(p23.Parts) do
        local Part = v38.Part

        if Part.Parent then
            Part.Color = v38.Color
            Part.Reflectance = v38.Reflectance
            Part.Transparency = v38.Transparency

            local Texture = v38.Texture

            if Texture then
                Texture.Color3 = v38.TextureColor
                Texture.Transparency = v38.TextureTransparency
            end
        end
    end

    p23.Mid = table.clone(p23.Home)
    p23.Current = table.clone(p23.Home)
    p23.Written = table.clone(p23.Home)
end

function t1.Step(p24, p25) -- line: 215
    local WaterZonesConfig = p24.Config.WaterZonesConfig
    local elapsed = os.clock()
    local CurrentCamera = workspace.CurrentCamera
    local v39 = CurrentCamera ~= nil and CurrentCamera.CFrame.Position.Y < p24.SurfaceY
    local v40 = not p24.Following or v39
    local v41 = if v40 then p24.Home else p24:LookAt(p24.Distance, elapsed)
    local v43 = 1 - math.exp(-p25 / (if v40 then WaterZonesConfig.HomeSmoothing else WaterZonesConfig.Smoothing))
    local Mid, Current = p24.Mid, p24.Current
    local v44 = true

    for i = 1, 9 do
        Mid[i] += (v41[i] - Mid[i]) * v43
        Current[i] += (Mid[i] - Current[i]) * v43

        local v46 = math.abs(Mid[i] - v41[i]) > 0.00196078431372549
        local v47 = if not v46 then math.abs(Current[i] - v41[i]) > 0.00196078431372549 else nil

        if v46 or v47 then
            v44 = false
        end
    end

    local v49 = p24:OverlayAlpha(elapsed)
    local Overlay = p24.Overlay

    if Overlay and Overlay.To == 0 and elapsed - Overlay.Start >= Overlay.Duration then
        Overlay = false
        p24.Overlay = false
    end

    if not v44 or p24.Following or Overlay then
        p24:Write(Current, Overlay or nil, v49)

        return
    end

    p24.Conn:Disconnect()
    p24.Conn = false
    p24:Restore()
end

function t1.Run(p26) -- line: 250
    -- upvalues: RunService (copy)
    if not p26.Conn then
        p26.Conn = RunService.RenderStepped:Connect(function(p27) -- line: 254
            -- upvalues: p26 (copy)
            p26:Step(p27)
        end)
    end
end

function t1.Start(p28) -- line: 259
    if not p28:Capture() then
        return
    end

    p28.Following = true
    p28.Distance = 0
    p28:Run()
end

function t1.SetDistance(p29, p30) -- line: 269
    p29.Distance = p30
end

function t1.Release(p31) -- line: 273
    p31.Following = false
end

function t1.SetOverlay(p32, p33, p34, p35, p36) -- line: 283
    if (p33 or p32.Overlay) and p32:Capture() then
        local elapsed = os.clock()
        local v50 = p32.Overlay or {}
        local t5 = {}

        t5.Color = p33 or v50.Color

        local Strength

        if p33 then
            if p36 then
                Strength = p36.Strength
            end

            if not p36 or not Strength then
                Strength = 1
            end
        else
            Strength = v50.Strength
        end

        t5.Strength = Strength

        if p33 then
            t5.TextureColor = p36 and p36.TextureColor
            t5.Reflectance = p36 and p36.Reflectance
            t5.Transparency = p36 and p36.Transparency
        else
            t5.TextureColor = v50.TextureColor
            t5.Reflectance = v50.Reflectance
            t5.Transparency = v50.Transparency
        end

        t5.From = p32:OverlayAlpha(elapsed)
        t5.To = p33 and 1 or 0
        t5.Start = elapsed
        t5.Duration = p34
        t5.Direction = p35
        p32.Overlay = t5
        p32:Run()
    end
end

function t1.Init(p37) -- line: 309
    p37.Parts = false
    p37.Following = false
    p37.Distance = 0
    p37.Overlay = false
    p37.Conn = false
end

return t1
