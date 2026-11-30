-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

game:GetService("Players")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local EasyVisuals = ReplicatedStorage.Shared.Vendors.EasyVisuals
local EasyVisuals2 = require(EasyVisuals)
local Colors = require(ReplicatedStorage.Shared.Content.Colors)
local StrokeSize = require(ReplicatedStorage.Shared.Utils.Text.StrokeSize)

local function whiteBand(p1) -- line: 12
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, p1),
        ColorSequenceKeypoint.new(0.3, p1),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.7, p1),
        ColorSequenceKeypoint.new(1, p1)
    })
end

local v1 = whiteBand(Color3.fromRGB(0, 255, 140))
local v2 = whiteBand(Color3.fromRGB(255, 215, 60))
local t1 = {
    Mythic = {
        Ramp = "Rainbow",
        Speed = 0.45
    },
    Mythical = {
        Ramp = "Rainbow",
        Speed = 0.45
    },
    Secret = {
        Ramp = "Zebra",
        Speed = 0.5,
        Rotation = 90
    },
    Exotic = {
        Speed = 0.8,
        Rotation = 0,
        Strokes = true,
        Names = true,
        Band = true,
        Color = v1
    },
    Divine = {
        Speed = 0.8,
        Rotation = 0,
        Strokes = true,
        Names = true,
        Band = true,
        Color = v2
    }
}
local v3 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 200, 0)),
    ColorSequenceKeypoint.new(0.15, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.3, Color3.fromRGB(255, 240, 140)),
    ColorSequenceKeypoint.new(0.45, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.6, Color3.fromRGB(255, 215, 40)),
    ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.9, Color3.fromRGB(250, 220, 60)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 200, 0))
})
local v4 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(140, 70, 240)),
    ColorSequenceKeypoint.new(0.14, Color3.fromRGB(180, 140, 255)),
    ColorSequenceKeypoint.new(0.26, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.38, Color3.fromRGB(190, 160, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(140, 70, 240)),
    ColorSequenceKeypoint.new(0.62, Color3.fromRGB(205, 180, 255)),
    ColorSequenceKeypoint.new(0.74, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.87, Color3.fromRGB(165, 110, 250)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(140, 70, 240))
})
local v5 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 235, 255)),
    ColorSequenceKeypoint.new(0.22, Color3.fromRGB(150, 235, 255)),
    ColorSequenceKeypoint.new(0.37, Color3.fromRGB(110, 200, 240)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(140, 225, 252)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.69, Color3.fromRGB(170, 240, 255)),
    ColorSequenceKeypoint.new(0.79, Color3.fromRGB(150, 235, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 235, 255))
})
local v6 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 255, 50)),
    ColorSequenceKeypoint.new(0.3, Color3.fromRGB(150, 255, 50)),
    ColorSequenceKeypoint.new(0.46, Color3.fromRGB(190, 255, 110)),
    ColorSequenceKeypoint.new(0.52, Color3.fromRGB(235, 255, 200)),
    ColorSequenceKeypoint.new(0.58, Color3.fromRGB(170, 255, 80)),
    ColorSequenceKeypoint.new(0.8, Color3.fromRGB(150, 255, 50)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 255, 50))
})
local v7 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 96, 20)),
    ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 110, 30)),
    ColorSequenceKeypoint.new(0.42, Color3.fromRGB(255, 160, 55)),
    ColorSequenceKeypoint.new(0.52, Color3.fromRGB(255, 232, 150)),
    ColorSequenceKeypoint.new(0.62, Color3.fromRGB(255, 150, 50)),
    ColorSequenceKeypoint.new(0.8, Color3.fromRGB(255, 104, 26)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 96, 20))
})
local v8 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 100, 205)),
    ColorSequenceKeypoint.new(0.24, Color3.fromRGB(255, 100, 205)),
    ColorSequenceKeypoint.new(0.4, Color3.fromRGB(190, 60, 150)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(255, 120, 215)),
    ColorSequenceKeypoint.new(0.6, Color3.fromRGB(255, 236, 248)),
    ColorSequenceKeypoint.new(0.66, Color3.fromRGB(240, 80, 190)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 100, 205))
})
local v9 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(205, 140, 95)),
    ColorSequenceKeypoint.new(0.28, Color3.fromRGB(205, 140, 95)),
    ColorSequenceKeypoint.new(0.42, Color3.fromRGB(160, 98, 58)),
    ColorSequenceKeypoint.new(0.54, Color3.fromRGB(225, 172, 120)),
    ColorSequenceKeypoint.new(0.6, Color3.fromRGB(255, 238, 205)),
    ColorSequenceKeypoint.new(0.67, Color3.fromRGB(215, 152, 100)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(205, 140, 95))
})
local v10 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 232, 244)),
    ColorSequenceKeypoint.new(0.25, Color3.fromRGB(246, 232, 244)),
    ColorSequenceKeypoint.new(0.4, Color3.fromRGB(205, 182, 228)),
    ColorSequenceKeypoint.new(0.52, Color3.fromRGB(196, 226, 236)),
    ColorSequenceKeypoint.new(0.62, Color3.fromRGB(255, 252, 255)),
    ColorSequenceKeypoint.new(0.78, Color3.fromRGB(240, 222, 240)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(246, 232, 244))
})
local t2 = {
    Frozen = {
        Ramp = "Ice",
        Speed = 0.3
    },
    Toxic = {
        Speed = 0.5,
        Band = true,
        Color = v6
    },
    Electro = {
        Speed = 0.8,
        Color = v3
    },
    Cursed = {
        Speed = 0.4,
        Band = true,
        Color = v8
    },
    Roasted = {
        Speed = 0.35,
        Band = true,
        Color = v9
    },
    Diamond = {
        Speed = 0.35,
        Band = true,
        Color = v5
    },
    Bloodlit = {
        Ramp = "Death",
        Speed = 0.45
    },
    Lava = {
        Speed = 0.35,
        Band = true,
        Color = v7
    },
    Cosmic = {
        Speed = 0.25,
        Color = v4
    },
    Pearl = {
        Speed = 0.3,
        Band = true,
        Color = v10
    },
    Yang = {
        Ramp = "Gold",
        Speed = 0.35
    },
    Yin = {
        Ramp = "Silver",
        Speed = 0.3
    },
    YinYang = {
        Ramp = "Zebra",
        Speed = 0.3,
        Rotation = 90
    }
}
local t3 = {
    TextLabel = true,
    TextButton = true,
    TextBox = true
}
local t4 = {
    TextLabel = "TextColor3",
    TextButton = "TextColor3",
    TextBox = "TextColor3",
    ImageLabel = "ImageColor3",
    ImageButton = "ImageColor3",
    UIStroke = "Color"
}
local t6 = {}
local t5 = {}

t5.Presets = {}

for _, descendant in ipairs(EasyVisuals.Presets:GetDescendants()) do
    if descendant:IsA("ModuleScript") then
        t6[descendant.Name] = true
        table.insert(t5.Presets, descendant.Name)
    end
end

table.sort(t5.Presets)

local self = setmetatable({}, {
    __mode = "k"
})
local connection
local self2 = setmetatable({}, {
    __mode = "k"
})
local connection2

local function strokeScale() -- line: 178
    -- upvalues: StrokeSize (copy)
    return StrokeSize.ScreenPixels(1)
end

local function colorProperty(p2) -- line: 182
    -- upvalues: t4 (copy)
    local v13 = t4[p2.ClassName]

    if v13 then
        return v13
    end

    return if p2:IsA("GuiObject") then "BackgroundColor3" else nil
end

local function scaled(p3, p4) -- line: 194
    local t11 = {}

    for v14, v15 in ipairs(p3.Keypoints) do
        local v16, v17, v18 = v15.Value:ToHSV()

        t11[v14] = ColorSequenceKeypoint.new(v15.Time, Color3.fromHSV(v16, v17, v18 * p4))
    end

    return ColorSequence.new(t11)
end

local function worldInView(p5) -- line: 204
    local CurrentCamera = workspace.CurrentCamera
    local v19 = p5.Adornee or p5.Parent
    local v20

    if not (v19 and v19:IsA("Attachment")) then
        local BasePart = if v19 then v19:IsA("BasePart") else nil

        if not v19 or not BasePart then
            local Model = if v19 then v19:IsA("Model") else nil

            if v19 and Model then
                v20 = v19:GetPivot().Position
            end
        else
            v20 = v19.Position
        end
    else
        v20 = v19.WorldPosition
    end

    if not CurrentCamera or not v20 then
        return true
    end

    local Magnitude = (v20 - CurrentCamera.CFrame.Position).Magnitude
    local MaxDistance = p5.MaxDistance

    if MaxDistance > 0 and MaxDistance < Magnitude then
        return false
    end

    local v21 = if not (v19 and v19:IsA("BasePart")) then 0 else v19.Size.Magnitude / 2

    if Magnitude < v21 then
        return true
    end

    local v22 = CurrentCamera:WorldToViewportPoint(v20)
    local ViewportSize = CurrentCamera.ViewportSize
    local v23 = if v22.Z > 0 then v21 / v22.Z * ViewportSize.Y / (math.tan(math.rad(CurrentCamera.FieldOfView) / 2) * 2) else 0
    local v26 = ViewportSize.X * 0.15 + v23
    local v27 = ViewportSize.Y * 0.15 + v23

    if v22.Z > 0 and v22.X > -v26 and v22.X < ViewportSize.X + v26 and v22.Y > -v27 then
        return v22.Y < ViewportSize.Y + v27
    end

    return false
end

local function cut(p6, p7, p8, p9, p10) -- line: 237
    local AbsolutePosition, AbsoluteSize = p6.AbsolutePosition, p6.AbsoluteSize

    return math.max(p7, AbsolutePosition.X), math.max(p8, AbsolutePosition.Y), math.min(p9, AbsolutePosition.X + AbsoluteSize.X), (math.min(p10, AbsolutePosition.Y + AbsoluteSize.Y))
end

local function isShown(p11) -- line: 243
    -- upvalues: worldInView (copy)
    local v33 = p11
    local n1 = (-1e999)
    local n2 = (-1e999)
    local n3 = 1e999
    local n4 = 1e999

    while v33 do
        if v33:IsA("LayerCollector") then
            if not v33.Enabled then
                return false
            end

            local v34, v35, v36, v37

            if v33:IsA("ScreenGui") then
                local AbsolutePosition, AbsoluteSize = v33.AbsolutePosition, v33.AbsoluteSize

                v34 = math.max(n1, AbsolutePosition.X)
                v36 = math.max(n2, AbsolutePosition.Y)
                v35 = math.min(n3, AbsolutePosition.X + AbsoluteSize.X)
                v37 = math.min(n4, AbsolutePosition.Y + AbsoluteSize.Y)
            elseif not v33:IsA("BillboardGui") and not v33:IsA("SurfaceGui") or (v33.Adornee or v33):IsDescendantOf(workspace) and worldInView(v33) then
                v37 = n4
                v34 = n1
                v36 = n2
                v35 = n3
            else
                return false
            end

            if v34 < v35 then
                return v36 < v37
            end

            return false
        end

        if v33:IsA("GuiObject") then
            if not v33.Visible then
                return false
            end

            if v33 == p11 or v33.ClipsDescendants then
                local AbsolutePosition, AbsoluteSize = v33.AbsolutePosition, v33.AbsoluteSize

                n1 = math.max(n1, AbsolutePosition.X)
                n2 = math.max(n2, AbsolutePosition.Y)
                n3 = math.min(n3, AbsolutePosition.X + AbsoluteSize.X)
                n4 = math.min(n4, AbsolutePosition.Y + AbsoluteSize.Y)
            end
        end

        v33 = v33.Parent
    end

    return false
end

local function refresh(p12, p13) -- line: 277
    -- upvalues: isShown (copy)
    local v42 = isShown(p12)

    p13.IsPaused = not v42

    if v42 then
        p13:Resume()
    else
        p13:Pause()
    end
end

local function watchWorldGuis() -- line: 289
    -- upvalues: RunService (copy), self (copy), self2 (copy), connection2 (ref), isShown (copy)
    if not connection2 then
        local n5 = 0

        connection2 = RunService.Heartbeat:Connect(function(p14) -- line: 295
            -- upvalues: n5 (ref), self (copy), self2 (copy), isShown (copy)
            n5 += p14

            if not (n5 < 0.25) then
                n5 = 0

                for v43 in pairs(self2) do
                    local v44 = self[v43]

                    if v44 and v44.Anchor and v44.Target.IsPaused == isShown(v44.Anchor) then
                        local Anchor, Target = v44.Anchor, v44.Target
                        local v45 = isShown(Anchor)

                        Target.IsPaused = not v45

                        if v45 then
                            Target:Resume()
                        else
                            Target:Pause()
                        end
                    end
                end
            end
        end)
    end
end

local function watchScale() -- line: 314
    -- upvalues: StrokeSize (copy), self (copy), connection (ref)
    if not connection then
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- line: 324
                -- upvalues: StrokeSize (copy), self (copy)
                local v46 = StrokeSize.ScreenPixels(1)

                for _, v47 in pairs(self) do
                    for _, v48 in ipairs(v47.Strokes) do
                        v48:SetSize(v47.Size * v46, 1)
                    end
                end
            end)
        end
    end
end

local t12 = {}
local v49

local function flush() -- line: 337
    -- upvalues: self (copy), isShown (copy), t12 (ref), v49 (ref)
    if v49 then
        v49:Disconnect()
        v49 = nil
    end

    local t13 = t12

    t12 = {}

    for v50 in pairs(t13) do
        local v51 = self[v50]

        if v51 then
            if v51.Moved then
                v51.Moved = false
                v51.Rewatch()
            elseif v51.Anchor then
                local Anchor, Target = v51.Anchor, v51.Target
                local v52 = isShown(Anchor)

                Target.IsPaused = not v52

                if v52 then
                    Target:Resume()
                else
                    Target:Pause()
                end
            end
        end
    end
end

local function markDirty(p15) -- line: 361
    -- upvalues: RunService (copy), t12 (ref), v49 (ref), flush (copy)
    local t14 = t12

    t14[p15] = true
    v49 = v49 or RunService.Heartbeat:Connect(flush)
end

local function register(p16, p17) -- line: 369
    -- upvalues: RunService (copy), StrokeSize (copy), t5 (copy), self (copy), connection (ref), self2 (copy), connection2 (ref), isShown (copy), t12 (ref), v49 (ref), flush (copy)
    p17.Connections = {}
    p17.Chain = {}

    local function anchorOf() -- line: 373
        -- upvalues: p16 (copy)
        if p16:IsA("GuiObject") then
            return p16
        end

        return p16.Parent
    end

    local function rewatch() -- line: 377
        -- upvalues: p16 (copy), p17 (copy), RunService (copy), self (copy), self2 (copy), connection2 (ref), isShown (copy), t12 (ref), v49 (ref), flush (copy)
        for _, v53 in ipairs(p17.Chain) do
            v53:Disconnect()
        end

        table.clear(p17.Chain)

        local v54 = if p16:IsA("GuiObject") then p16 else p16.Parent

        if not v54 then
            return
        end

        local function changed() -- line: 388
            -- upvalues: p16 (copy), RunService (copy), t12 (ref), v49 (ref), flush (copy)
            t12[p16] = true
            v49 = v49 or RunService.Heartbeat:Connect(flush)
        end

        table.insert(p17.Chain, v54:GetPropertyChangedSignal("AbsolutePosition"):Connect(changed))
        table.insert(p17.Chain, v54:GetPropertyChangedSignal("AbsoluteSize"):Connect(changed))

        local v55 = v54

        while v55 and not v55:IsA("LayerCollector") do
            if v55:IsA("GuiObject") then
                table.insert(p17.Chain, v55:GetPropertyChangedSignal("Visible"):Connect(changed))
            end

            if v55:IsA("ScrollingFrame") then
                table.insert(p17.Chain, v55:GetPropertyChangedSignal("CanvasPosition"):Connect(changed))
            end

            v55 = v55.Parent
        end

        if v55 then
            table.insert(p17.Chain, v55:GetPropertyChangedSignal("Enabled"):Connect(changed))
        end

        p17.Anchor = v54

        if v55 and (v55:IsA("BillboardGui") or v55:IsA("SurfaceGui")) then
            self2[p16] = true

            if not connection2 then
                local n6 = 0

                connection2 = RunService.Heartbeat:Connect(function(p18) -- line: 295
                    -- upvalues: n6 (ref), self (copy), self2 (copy), isShown (copy)
                    n6 += p18

                    if not (n6 < 0.25) then
                        n6 = 0

                        for v56 in pairs(self2) do
                            local v57 = self[v56]

                            if v57 and v57.Anchor and v57.Target.IsPaused == isShown(v57.Anchor) then
                                local Anchor, Target = v57.Anchor, v57.Target
                                local v58 = isShown(Anchor)

                                Target.IsPaused = not v58

                                if v58 then
                                    Target:Resume()
                                else
                                    Target:Pause()
                                end
                            end
                        end
                    end
                end)
            end
        else
            self2[p16] = nil
        end

        local Target = p17.Target
        local v59 = isShown(v54)

        Target.IsPaused = not v59

        if v59 then
            Target:Resume()
        else
            Target:Pause()
        end
    end

    table.insert(p17.Connections, p16.AncestryChanged:Connect(function() -- line: 422
        -- upvalues: p16 (copy), p17 (copy), RunService (copy), t12 (ref), v49 (ref), flush (copy)
        p17.Moved = true
        t12[p16] = true
        v49 = v49 or RunService.Heartbeat:Connect(flush)
    end))
    table.insert(p17.Connections, p16.Destroying:Connect(function() -- line: 426
        -- upvalues: p16 (copy), t5 (copy)
        t5.Clear(p16)
    end))
    p17.Rewatch = rewatch
    self[p16] = p17

    if not connection then
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- line: 324
                -- upvalues: StrokeSize (copy), self (copy)
                local v62 = StrokeSize.ScreenPixels(1)

                for _, v63 in pairs(self) do
                    for _, v64 in ipairs(v63.Strokes) do
                        v64:SetSize(v63.Size * v62, 1)
                    end
                end
            end)
        end
    end

    rewatch()
end

function t5.Apply(p19, p20, p21) -- line: 436
    -- upvalues: EasyVisuals2 (copy), StrokeSize (copy), t5 (copy), t6 (copy), register (copy)
    if typeof(p19) ~= "Instance" or not p19:IsA("GuiObject") then
        warn(string.format("visuals_bad_target: %s", (tostring(p19))))
    elseif t6[p20] then
        t5.Clear(p19)

        local v65 = p21 or {}
        local v66 = v65.Size or 1
        local new = EasyVisuals2.new
        local Speed = v65.Speed
        local v67 = v66 * StrokeSize.ScreenPixels(1)
        local Color, Transparency = v65.Color, v65.Transparency
        local ok, result = pcall(new, p19, p20, Speed, v67, true, Color, Transparency)

        if ok then
            local t17 = {
                Target = result,
                Size = v66,
                Strokes = {},
                Teardown = function() -- Teardown | line: 472
                    -- upvalues: result (copy)
                    result:Destroy()
                end
            }

            for _, v68 in ipairs(result.EffectObjects) do
                local Instance = v68.Instance

                if typeof(Instance) == "Instance" and Instance:IsA("UIStroke") then
                    table.insert(t17.Strokes, v68)
                end
            end

            register(p19, t17)

            return result
        end

        warn(string.format("visuals_apply_failed: %s on %s -- %s", p20, p19:GetFullName(), (tostring(result))))
    else
        warn(string.format("visuals_unknown_preset: %s", (tostring(p20))))
    end

    return nil
end

function t5.HasRamp(p22) -- line: 489
    -- upvalues: t1 (copy)
    return t1[p22] ~= nil
end

function t5.RaritySequence(p23) -- line: 493
    -- upvalues: EasyVisuals2 (copy), Colors (copy), t1 (copy)
    local v69 = t1[p23]

    if not v69 then
        return ColorSequence.new(Colors:RarityToColor3(p23))
    end

    return v69.Color or EasyVisuals2.Templates[v69.Ramp].Color
end

function t5.HasMutationRamp(p24) -- line: 501
    -- upvalues: t2 (copy)
    return p24 ~= nil and t2[p24] ~= nil
end

local function periodic(p25) -- line: 508
    local Keypoints = p25.Keypoints
    local v70 = Keypoints[1]
    local v71 = Keypoints[#Keypoints]
    local t18 = {}

    for i = 1, #Keypoints - 1 do
        local Time = Keypoints[i].Time

        if t18[#t18] and Time <= t18[#t18].Time then
            Time = t18[#t18].Time + 1E-04
        end

        table.insert(t18, ColorSequenceKeypoint.new(Time, Keypoints[i].Value))
    end

    if v71.Value ~= v70.Value then
        table.insert(t18, ColorSequenceKeypoint.new(math.max(0.995, t18[#t18].Time + 1E-04), v71.Value))
    end

    table.insert(t18, ColorSequenceKeypoint.new(1, v70.Value))

    return ColorSequence.new(t18)
end

local t19 = {}
local v74
local n7 = 0
local self3 = setmetatable({}, {
    __mode = "k"
})
local self4 = setmetatable({}, {
    __mode = "k"
})

local function rampSource(p26, p27) -- line: 536
    -- upvalues: EasyVisuals2 (copy), scaled (copy), periodic (copy), self3 (copy)
    local v77 = self3[p26]

    if not v77 then
        v77 = {}
        self3[p26] = v77
    end

    local v78 = p27 or 1
    local v79 = v77[v78]
    local v80

    if v79 then
        v80 = v79
    else
        local v81 = p26.Color or EasyVisuals2.Templates[p26.Ramp].Color

        v80 = if p27 then scaled(v81, p27) else v81

        if not p26.Band then
            v80 = periodic(v80)
        end

        v77[v78] = v80
    end

    return v80
end

local function bandEdges(p28) -- line: 559
    local Keypoints = p28.Keypoints
    local Value = Keypoints[1].Value
    local n8 = 0
    local n9 = 0

    for v82, v83 in ipairs(Keypoints) do
        local Value2 = v83.Value

        if math.max(math.abs(Value2.R - Value.R), math.abs(Value2.G - Value.G), (math.abs(Value2.B - Value.B))) > 0.1 then
            n9 = v82

            if n8 == 0 then
                n8 = v82
            end
        end
    end

    if n8 == 0 then
        return 0, 1
    end

    return Keypoints[n8 - 1].Time, Keypoints[math.min(n9 + 1, #Keypoints)].Time
end

local function shifted(p29, p30) -- line: 579
    local Keypoints = p29.Keypoints
    local t24 = {}

    for i = 1, #Keypoints - 1 do
        table.insert(t24, {
            Time = (Keypoints[i].Time + p30) % 1,
            Value = Keypoints[i].Value
        })
    end

    table.sort(t24, function(p31, p32) -- line: 585
        return p31.Time < p32.Time
    end)

    local v92 = t24[1]
    local v93 = t24[#t24]
    local v94 = v93.Value:Lerp(v92.Value, (1 - v93.Time) / (v92.Time + 1 - v93.Time))
    local t26 = { ColorSequenceKeypoint.new(0, v94) }

    for _, v95 in ipairs(t24) do
        if v95.Time > 0 and v95.Time < 1 then
            table.insert(t26, ColorSequenceKeypoint.new(v95.Time, v95.Value))
        end
    end

    table.insert(t26, ColorSequenceKeypoint.new(1, v94))

    return ColorSequence.new(t26)
end

local function stepSequence(p33, p34) -- line: 602
    -- upvalues: self4 (copy), shifted (copy)
    local v96 = self4[p33]

    if not v96 then
        v96 = {}
        self4[p33] = v96
    end

    local v97 = v96[p34]

    if not v97 then
        v97 = shifted(p33, p34 / 60)
        v96[p34] = v97
    end

    return v97
end

local t27 = {}

t27.__index = t27

local function stepRamps(p35) -- line: 621
    -- upvalues: t19 (copy), n7 (ref)
    n7 += p35

    if n7 < 0.05 then
        return
    end

    n7 = 0

    local elapsed = os.clock()

    for v98 in pairs(t19) do
        v98:Draw(elapsed)
    end
end

function t27.new(p36, p37, p38, p39, p40) -- line: 634
    -- upvalues: bandEdges (copy), t27 (copy)
    local UIGradient = Instance.new("UIGradient")

    UIGradient.Color = p37
    UIGradient.Transparency = p39
    UIGradient.Rotation = p40

    local v99 = setmetatable({
        IsPaused = true,
        Step = -1,
        Gradient = UIGradient,
        Source = p37,
        Speed = p38.Speed
    }, t27)

    if p38.Band then
        local v100, v101 = bandEdges(p37)
        local v102 = math.rad(p40)

        v99.Axis = Vector2.new(math.cos(v102), (math.sin(v102)))
        v99.Start = -v101
        v99.Span = 1 - v100 + v101
    end

    v99:Draw(os.clock())
    UIGradient.Parent = p36

    return v99
end

function t27.Draw(p41, p42) -- line: 661
    -- upvalues: self4 (copy), shifted (copy)
    local v103 = p42 * p41.Speed

    if p41.Axis then
        p41.Gradient.Offset = p41.Axis * (p41.Start + v103 % p41.Span)
    else
        local v105 = math.floor(v103 % 1 * 60)

        if v105 ~= p41.Step then
            p41.Step = v105

            local Gradient, Source = p41.Gradient, p41.Source
            local v106 = self4[Source]

            if not v106 then
                v106 = {}
                self4[Source] = v106
            end

            local v107 = v106[v105]

            if not v107 then
                v107 = shifted(Source, v105 / 60)
                v106[v105] = v107
            end

            Gradient.Color = v107
        end
    end
end

function t27.Resume(p43) -- line: 676
    -- upvalues: RunService (copy), t19 (copy), v74 (ref), stepRamps (copy)
    p43.IsPaused = false

    if t19[p43] then
        return
    end

    t19[p43] = true
    p43:Draw(os.clock())
    v74 = v74 or RunService.Heartbeat:Connect(stepRamps)
end

function t27.Pause(p44) -- line: 689
    -- upvalues: t19 (copy), v74 (ref)
    p44.IsPaused = true

    if t19[p44] then
        t19[p44] = nil

        if v74 and next(t19) == nil then
            v74:Disconnect()
            v74 = nil
        end
    end
end

function t27.Destroy(p45) -- line: 702
    p45:Pause()
    p45.Gradient:Destroy()
end

local function hangRamp(p46, p47, p48, p49, p50) -- line: 707
    -- upvalues: t5 (copy), self (copy), register (copy), rampSource (copy), t27 (copy)
    local v108 = self[p46]

    if v108 and v108.Key == p47 then
        return true
    end

    t5.Clear(p46)

    local v109 = p46[p49]
    local UIGradient = p46:FindFirstChildWhichIsA("UIGradient")
    local v110

    if UIGradient then
        UIGradient.Parent = nil
        v110 = UIGradient.Transparency
    else
        v110 = NumberSequence.new(0)
    end

    local Rotation = p48.Rotation

    if not Rotation then
        Rotation = if UIGradient then UIGradient.Rotation else 0
    end

    local new = t27.new
    local v111 = rampSource(p48, p50)
    local ok, result = pcall(new, p46, v111, p48, v110, Rotation)

    if ok then
        p46[p49] = Color3.new(1, 1, 1)
        register(p46, {
            Target = result,
            Key = p47,
            Strokes = {},
            Teardown = function() -- Teardown | line: 741
                -- upvalues: p46 (copy), p49 (copy), v109 (copy), UIGradient (copy), result (copy)
                result:Destroy()
                p46[p49] = v109

                if UIGradient then
                    local function v112() -- line: 745
                        -- upvalues: p46 (copy), UIGradient (copy)
                        UIGradient.Parent = p46
                    end

                    pcall(v112)
                end
            end
        })

        return true
    end

    if UIGradient then
        UIGradient.Parent = p46
    end

    warn(string.format("visuals_ramp_failed: %s on %s -- %s", p47, p46:GetFullName(), (tostring(result))))

    return false
end

function t5.PaintRarity(p51, p52, p53) -- line: 755
    -- upvalues: Colors (copy), t1 (copy), t3 (copy), t4 (copy), t5 (copy), hangRamp (copy)
    local v113

    if typeof(p51) == "Instance" then
        v113 = t4[p51.ClassName]

        if not v113 then
            v113 = if p51:IsA("GuiObject") then "BackgroundColor3" else nil
        end
    end

    if not v113 then
        warn(string.format("visuals_bad_rarity_target: %s", (tostring(p51))))

        return false
    end

    local v114 = t1[p52]
    local v115 = if not v114 or t3[p51.ClassName] or v114.Strokes and p51:IsA("UIStroke") then v114 else nil

    if v115 then
        return (hangRamp(p51, p52, v115, v113, p53))
    end

    t5.Clear(p51)
    p51[v113] = Colors:RarityToColor3(p52, p53)

    return false
end

function t5.PaintName(p54, p55) -- line: 775
    -- upvalues: t1 (copy), t5 (copy), hangRamp (copy)
    local v116 = if p55 then t1[p55] else nil

    if not (v116 and v116.Names) then
        t5.Clear(p54)
    else
        hangRamp(p54, p55, v116, "TextColor3", nil)
    end
end

function t5.PaintFavourite(p56, p57, p58) -- line: 785
    -- upvalues: whiteBand (copy), t1 (copy), t5 (copy), hangRamp (copy)
    local v117 = if p57 then t1[p57] else nil

    if not (v117 and v117.Strokes) then
        t5.Clear(p56)

        return false
    end

    local t30 = {
        Band = true,
        Color = whiteBand(p58),
        Speed = v117.Speed,
        Rotation = v117.Rotation
    }

    return (hangRamp(p56, "Favourite" .. p57, t30, "Color", nil))
end

function t5.PaintMutation(p59, p60) -- line: 796
    -- upvalues: t2 (copy), t3 (copy), t4 (copy), t5 (copy), hangRamp (copy)
    local v118

    if typeof(p59) == "Instance" then
        v118 = t4[p59.ClassName]

        if not v118 then
            v118 = if p59:IsA("GuiObject") then "BackgroundColor3" else nil
        end
    end

    local v119 = if v118 and p60 and t3[p59.ClassName] then t2[p60] else nil

    if v119 then
        return (hangRamp(p59, p60, v119, v118, nil))
    end

    t5.Clear(p59)

    return false
end

function t5.PaintTitle(p61, p62) -- line: 808
    -- upvalues: t5 (copy), hangRamp (copy)
    local Visual = p62.Visual

    if Visual and Visual.Rarity then
        t5.PaintRarity(p61, Visual.Rarity)
    elseif Visual then
        hangRamp(p61, p62.Name, Visual, "TextColor3", nil)
    else
        t5.Clear(p61)
        p61.TextColor3 = p62.Color
    end
end

function t5.Clear(p63) -- line: 824
    -- upvalues: self (copy), self2 (copy)
    local v120 = self[p63]

    if not v120 then
        return
    end

    self[p63] = nil
    self2[p63] = nil

    for _, v121 in ipairs(v120.Connections) do
        v121:Disconnect()
    end

    for _, v122 in ipairs(v120.Chain) do
        v122:Disconnect()
    end

    local Teardown = v120.Teardown
    local ok, result = pcall(Teardown)

    if not ok then
        warn(string.format("visuals_clear_failed: %s -- %s", p63:GetFullName(), (tostring(result))))
    end
end

return t5
