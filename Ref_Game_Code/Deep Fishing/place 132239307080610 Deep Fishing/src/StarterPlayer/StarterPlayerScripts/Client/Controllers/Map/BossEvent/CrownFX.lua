-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ContentProvider = game:GetService("ContentProvider")
local Lighting = game:GetService("Lighting")
local Procedural = require(game:GetService("ReplicatedStorage").Shared.Modules.VFX.Procedural)
local Sequence, Emitter = Procedural.Sequence, Procedural.Emitter
local v1 = Color3.new(1, 1, 1)
local v2 = Color3.fromRGB(214, 244, 255)
local t2 = {
    ["rbxassetid://115477331088510"] = "rbxassetid://5076152048",
    ["rbxassetid://112948575743023"] = "rbxassetid://8068783649",
    ["rbxassetid://113765090461980"] = "rbxasset://textures/particles/fire_main.dds",
    ["rbxassetid://112985287696456"] = "rbxassetid://77024587778878"
}
local t3 = {}
local n1 = 0
local v3 = false
local t4 = {
    0, 0.22, 0.5
}
local t5 = {
    Breach = 1,
    Crash = 1.3,
    Veil = 0.8,
    Dive = 0.35,
    Plunge = 0.3,
    Peek = 0.25,
    Clear = 0.2
}
local t1 = {}

t1.Styles = {
    King = {
        Shed = "rbxassetid://112948575743023",
        ShedSize = 8.5,
        ShedRate = 9,
        ShedLift = 5,
        ShedSpin = 90,
        Spray = "rbxassetid://16865903588",
        SpraySize = 4.5,
        Gilt = 70,
        GlowSize = 170,
        CrownAt = Vector3.new(0, 40, 9),
        Roar = "Breath",
        Light = Color3.fromRGB(255, 212, 110),
        Hot = Color3.fromRGB(255, 246, 214),
        Ember = Color3.fromRGB(255, 140, 45),
        Glow = Color3.fromRGB(255, 196, 84),
        Deep = Color3.fromRGB(58, 190, 226),
        Flames = {
            { -2, 54, 10, 22 },
            { 35, 41, 11, 17 },
            { -31, 35, 8, 16 },
            { 9, 34, 6, 13 }
        },
        Grade = {
            Saturation = -0.08,
            Contrast = 0.07,
            Tint = Color3.fromRGB(212, 240, 234)
        }
    },
    Queen = {
        Shed = "rbxassetid://112985287696456",
        ShedSize = 5,
        ShedRate = 5,
        ShedLift = 2,
        ShedSpin = 0,
        Spray = "rbxassetid://112985287696456",
        SpraySize = 2.6,
        Gilt = 50,
        GlowSize = 140,
        CrownAt = Vector3.new(0, 22, 14),
        Roar = "Song",
        Light = Color3.fromRGB(236, 222, 255),
        Hot = Color3.fromRGB(255, 255, 255),
        Ember = Color3.fromRGB(190, 150, 255),
        Glow = Color3.fromRGB(176, 120, 255),
        Deep = Color3.fromRGB(150, 92, 236),
        Flames = {},
        Grade = {
            Saturation = 0.05,
            Contrast = 0.05,
            Tint = Color3.fromRGB(232, 222, 255)
        }
    },
    Tyrant = {
        Shed = "rbxassetid://42427179",
        ShedSize = 4,
        ShedRate = 10,
        ShedLift = -4,
        ShedSpin = 70,
        Spray = "rbxassetid://16865903588",
        SpraySize = 4.5,
        Gilt = 60,
        GlowSize = 170,
        CrownAt = Vector3.new(0, 10, 30),
        Roar = "Breath",
        Light = Color3.fromRGB(214, 242, 255),
        Hot = Color3.fromRGB(255, 255, 255),
        Ember = Color3.fromRGB(120, 196, 255),
        Glow = Color3.fromRGB(120, 210, 255),
        Deep = Color3.fromRGB(60, 150, 220),
        Flames = {},
        Grade = {
            Saturation = -0.12,
            Contrast = 0.06,
            Tint = Color3.fromRGB(218, 234, 255)
        }
    },
    Elder = {
        Shed = "rbxassetid://112985287696456",
        ShedSize = 4,
        ShedRate = 5,
        ShedLift = 3,
        ShedSpin = 0,
        Spray = "rbxassetid://112985287696456",
        SpraySize = 2.6,
        Gilt = 46,
        GlowSize = 150,
        CrownAt = Vector3.new(0, 4, 0),
        Roar = "Song",
        Light = Color3.fromRGB(206, 255, 232),
        Hot = Color3.fromRGB(255, 255, 255),
        Ember = Color3.fromRGB(160, 124, 255),
        Glow = Color3.fromRGB(96, 255, 188),
        Deep = Color3.fromRGB(110, 92, 236),
        Flames = {},
        Grade = {
            Saturation = 0.08,
            Contrast = 0.06,
            Tint = Color3.fromRGB(196, 214, 232)
        }
    }
}

local function ghostPart(p1, p2, p3) -- line: 159
    local Part = Instance.new("Part")

    Part.Name = p1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = p2
    Part.Parent = p3

    return Part
end

local function attach(p4, p5, p6) -- line: 173
    local Attachment = Instance.new("Attachment")

    Attachment.Name = p5
    Attachment.CFrame = p6
    Attachment.Parent = p4

    return Attachment
end

local function findPart(p7, p8) -- line: 181
    for _, v4 in ipairs(p7.Parts) do
        if v4.Name == p8 then
            return v4
        end
    end

    return nil
end

local function setRate(p9, p10, p11) -- line: 190
    if math.abs((p9.Rates[p10] or 0) - p11) > 0.05 then
        p9.Rates[p10] = p11
        p10.Rate = p11
    end
end

local function checkSprites() -- line: 197
    -- upvalues: ContentProvider (copy), t2 (copy), t3 (copy), n1 (ref), v3 (ref)
    if not v3 then
        v3 = true
        task.spawn(function() -- line: 202
            -- upvalues: ContentProvider (copy), t2 (copy), t3 (copy), n1 (ref)
            local t6 = {}

            for v6 in pairs(t2) do
                table.insert(t6, v6)
            end

            local function v7() -- line: 207
                -- upvalues: t6 (copy), ContentProvider (copy), t3 (copy), n1 (ref)
                ContentProvider:PreloadAsync(t6, function(p12, p13) -- line: 208
                    -- upvalues: t3 (copy), n1 (ref)
                    if p13 == Enum.AssetFetchStatus.Success then
                        return
                    end

                    t3[p12] = true
                    n1 += 1
                end)
            end

            local ok, result = pcall(v7)

            if not ok then
                warn(string.format("[CrownFX] sprite preload failed: %s", (tostring(result))))
            end
        end)
    end
end

local function useStock(p14) -- line: 221
    -- upvalues: t2 (copy), t3 (copy), n1 (ref)
    p14.Failures = n1

    for _, v8 in ipairs(p14.Emitters) do
        local v9 = t3[v8.Texture] and t2[v8.Texture]

        if v9 then
            v8.Texture = v9
            v8.LightEmission = 1
        end
    end
end

local function later(p15, p16, p17) -- line: 233
    task.delay(p16 / math.max(p15.TimeScale, 0.1), function() -- line: 234
        -- upvalues: p15 (copy), p17 (copy)
        if p15.Folder.Parent then
            p17()
        end
    end)
end

function t1.Build(p18, p19) -- line: 242
    -- upvalues: ContentProvider (copy), Lighting (copy), Sequence (copy), Emitter (copy), t1 (copy), v1 (copy), v2 (copy), t2 (copy), t3 (copy), n1 (ref), v3 (ref), useStock (copy)
    local v10 = t1.Styles[p19]
    local Rig = p18.Rig
    local v11 = false
    local v12

    for _, v13 in ipairs(Rig.Parts) do
        if v13.Name == "Head" then
            v12 = v13
            v11 = true
            break
        end
    end

    if not v11 then
        v12 = nil
    end

    local v14 = false
    local v15

    for _, v16 in ipairs(Rig.Parts) do
        if v16.Name == "CrownGem" then
            v15 = v16
            v14 = true
            break
        end
    end

    if not v14 then
        v15 = nil
    end

    if v10 then
        if v12 and v15 then
            if not v3 then
                v3 = true
                task.spawn(function() -- line: 202
                    -- upvalues: ContentProvider (copy), t2 (copy), t3 (copy), n1 (ref)
                    local t7 = {}

                    for v17 in pairs(t2) do
                        table.insert(t7, v17)
                    end

                    local function v18() -- line: 207
                        -- upvalues: ContentProvider (copy), t3 (copy), n1 (ref), t7 (copy)
                        ContentProvider:PreloadAsync(t7, function(p20, p21) -- line: 208
                            -- upvalues: t3 (copy), n1 (ref)
                            if p21 == Enum.AssetFetchStatus.Success then
                                return
                            end

                            t3[p20] = true
                            n1 += 1
                        end)
                    end

                    local ok, result = pcall(v18)

                    if not ok then
                        warn(string.format("[CrownFX] sprite preload failed: %s", (tostring(result))))
                    end
                end)
            end

            local Folder = p18.FX.Folder
            local UpVector, LookVector = Rig.Root.UpVector, Rig.Root.LookVector
            local v19 = v12
            local v20 = v15

            local function onCrown(p22) -- line: 258
                -- upvalues: Rig (copy), v19 (copy), v20 (copy)
                return v19.CFrame:PointToObjectSpace(v20.Position + Rig.Root:VectorToWorldSpace(p22))
            end

            local t8 = {
                TimeScale = 1,
                BreathToken = 0,
                BoilToken = 0,
                Failures = 0,
                Style = v10,
                Folder = Folder,
                Gem = v15,
                Rates = {},
                Flames = {}
            }
            local v21 = CFrame.new(onCrown(v10.CrownAt))
            local Attachment = Instance.new("Attachment")

            Attachment.Name = "CrownLight"
            Attachment.CFrame = v21
            Attachment.Parent = v12
            t8.Crown = Attachment

            local Part = Instance.new("Part")

            Part.Name = "Abyss"
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.CastShadow = false
            Part.Transparency = 1
            Part.Size = Vector3.new(4, 1, 4)
            Part.Parent = Folder
            t8.Abyss = Part

            local Part2 = Instance.new("Part")

            Part2.Name = "Rise"
            Part2.Anchored = true
            Part2.CanCollide = false
            Part2.CanQuery = false
            Part2.CanTouch = false
            Part2.CastShadow = false
            Part2.Transparency = 1
            Part2.Size = Vector3.new(50, 1, 50)
            Part2.Parent = Folder
            t8.RisePart = Part2

            local Part3 = Instance.new("Part")

            Part3.Name = "Gilt"
            Part3.Anchored = true
            Part3.CanCollide = false
            Part3.CanQuery = false
            Part3.CanTouch = false
            Part3.CastShadow = false
            Part3.Transparency = 1
            Part3.Size = Vector3.new(60, 1, 60)
            Part3.Parent = Folder
            t8.Wave = Part3

            local Part4 = Instance.new("Part")

            Part4.Name = "Ring"
            Part4.Anchored = true
            Part4.CanCollide = false
            Part4.CanQuery = false
            Part4.CanTouch = false
            Part4.CastShadow = false
            Part4.Transparency = 1
            Part4.Size = Vector3.new(1, 1, 1)
            Part4.Parent = Folder
            t8.RingPart = Part4

            local GlowSize = v10.GlowSize

            t8.Glow = Emitter(t8.Abyss, {
                Texture = "rbxassetid://115477331088510",
                LightEmission = 0.3,
                LockedToPart = true,
                Color = ColorSequence.new(v10.Glow),
                Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
                EmissionDirection = Enum.NormalId.Top,
                Speed = NumberRange.new(0.01),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-6, 6),
                Lifetime = NumberRange.new(1.4, 1.9),
                Size = Sequence({
                    {
                        0,
                        GlowSize * 0.8,
                        GlowSize * 0.1
                    },
                    {
                        0.5,
                        GlowSize,
                        GlowSize * 0.12
                    },
                    {
                        1,
                        GlowSize * 1.08,
                        GlowSize * 0.12
                    }
                }),
                Transparency = Sequence({
                    { 0, 1 },
                    { 0.3, 0.38 },
                    { 0.7, 0.48 },
                    { 1, 1 }
                })
            })

            local RisePart = t8.RisePart
            local v22 = CFrame.new(0, 7.35, 0)
            local Attachment2 = Instance.new("Attachment")

            Attachment2.Name = "Core"
            Attachment2.CFrame = v22
            Attachment2.Parent = RisePart
            t8.Swell = Emitter(Attachment2, {
                Texture = "rbxassetid://115477331088510",
                LightEmission = 0.3,
                LockedToPart = true,
                Color = ColorSequence.new(v10.Glow:Lerp(v1, 0.2)),
                Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
                EmissionDirection = Enum.NormalId.Top,
                Speed = NumberRange.new(0.01),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-10, 10),
                Lifetime = NumberRange.new(1.6, 2),
                Size = Sequence({
                    {
                        0,
                        GlowSize * 0.5
                    },
                    {
                        0.4,
                        GlowSize * 1.5,
                        GlowSize * 0.15
                    },
                    {
                        1,
                        GlowSize * 1.9,
                        GlowSize * 0.2
                    }
                }),
                Transparency = Sequence({
                    { 0, 1 },
                    { 0.25, 0.4 },
                    { 0.7, 0.6 },
                    { 1, 1 }
                })
            })
            t8.Boil = Emitter(t8.RisePart, {
                Texture = "rbxassetid://77024587778878",
                LockedToPart = false,
                Acceleration = Vector3.new(0, 10, 0),
                Color = ColorSequence.new(v10.Deep:Lerp(v1, 0.7)),
                EmissionDirection = Enum.NormalId.Top,
                Speed = NumberRange.new(5, 11),
                SpreadAngle = Vector2.new(15, 15),
                Lifetime = NumberRange.new(0.7, 1.1),
                Size = Sequence({
                    { 0, 1.5 },
                    { 0.5, 4, 1 },
                    { 1, 0 }
                }),
                Transparency = Sequence({
                    { 0, 0.3 },
                    { 0.7, 0.5 },
                    { 1, 1 }
                })
            })
            t8.Shed = Emitter(t8.Crown, {
                LightEmission = 0.25,
                LockedToPart = false,
                Drag = 0.5,
                Texture = v10.Shed,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, v10.Hot),
                    ColorSequenceKeypoint.new(0.3, v10.Light),
                    ColorSequenceKeypoint.new(1, v10.Ember)
                }),
                EmissionDirection = Enum.NormalId.Top,
                Speed = NumberRange.new(5, 14),
                SpreadAngle = Vector2.new(40, 40),
                Acceleration = Vector3.new(0, v10.ShedLift, 0),
                Rotation = NumberRange.new(0, v10.ShedSpin > 0 and 360 or 0),
                RotSpeed = NumberRange.new(-v10.ShedSpin, v10.ShedSpin),
                Lifetime = NumberRange.new(2.2, 3.4),
                Size = Sequence({
                    { 0, 0 },
                    {
                        0.12,
                        v10.ShedSize,
                        v10.ShedSize * 0.25
                    },
                    {
                        0.7,
                        v10.ShedSize * 0.75,
                        v10.ShedSize * 0.2
                    },
                    { 1, 0 }
                }),
                Transparency = Sequence({
                    { 0, 0.1 },
                    { 0.6, 0.35 },
                    { 1, 1 }
                })
            })

            for _, v23 in ipairs(v10.Flames) do
                local v24 = v23[4]
                local v28 = CFrame.new(onCrown((Vector3.new(v23[1], v23[2] + v24 * 0.45, v23[3]))))
                local Attachment = Instance.new("Attachment")

                Attachment.Name = "CrownFlame"
                Attachment.CFrame = v28
                Attachment.Parent = v12
                table.insert(t8.Flames, Emitter(Attachment, {
                    Texture = "rbxassetid://113765090461980",
                    LightEmission = 0.6,
                    LockedToPart = true,
                    Color = ColorSequence.new(v10.Hot, v10.Light),
                    Orientation = Enum.ParticleOrientation.FacingCameraWorldUp,
                    Speed = NumberRange.new(0),
                    Lifetime = NumberRange.new(0.45, 0.75),
                    Size = Sequence({
                        { 0, 0 },
                        {
                            0.25,
                            v24,
                            v24 * 0.2
                        },
                        {
                            1,
                            v24 * 0.5
                        }
                    }),
                    Transparency = Sequence({
                        { 0, 1 },
                        { 0.2, 0.15 },
                        { 0.7, 0.35 },
                        { 1, 1 }
                    })
                }))
            end

            t8.Gilt = Emitter(t8.Wave, {
                LockedToPart = false,
                Acceleration = Vector3.new(0, -95, 0),
                Drag = 0.3,
                Texture = v10.Spray,
                LightEmission = v10.Spray == "rbxassetid://112985287696456" and 0.25 or 1,
                Color = ColorSequence.new(v10.Hot, v10.Light),
                EmissionDirection = Enum.NormalId.Top,
                Speed = NumberRange.new(60, 130),
                SpreadAngle = Vector2.new(32, 32),
                Lifetime = NumberRange.new(1.3, 2.1),
                Size = Sequence({
                    {
                        0,
                        v10.SpraySize,
                        v10.SpraySize * 0.25
                    },
                    {
                        1,
                        v10.SpraySize * 0.55
                    }
                }),
                Transparency = Sequence({
                    { 0, 0.05 },
                    { 0.8, 0.3 },
                    { 1, 1 }
                })
            })
            t8.Ring = Emitter(t8.RingPart, {
                Texture = "rbxassetid://10176632695",
                LockedToPart = true,
                Color = ColorSequence.new(v1:Lerp(v10.Light, 0.5)),
                Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
                EmissionDirection = Enum.NormalId.Top,
                Speed = NumberRange.new(0.25),
                Lifetime = NumberRange.new(1.5),
                Size = Sequence({
                    { 0, 40 },
                    { 1, 520, 60 }
                }),
                Transparency = Sequence({
                    { 0, 0.4 },
                    { 0.55, 0.65 },
                    { 1, 1 }
                })
            })
            t8.Echo = Emitter(t8.RingPart, {
                Texture = "rbxassetid://10176632695",
                LockedToPart = true,
                Color = ColorSequence.new(v1:Lerp(v10.Deep, 0.4)),
                Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
                EmissionDirection = Enum.NormalId.Top,
                Speed = NumberRange.new(2),
                Lifetime = NumberRange.new(1.2),
                Size = Sequence({
                    { 0, 30 },
                    { 1, 340, 40 }
                }),
                Transparency = Sequence({
                    { 0, 0.5 },
                    { 0.5, 0.7 },
                    { 1, 1 }
                })
            })

            if v10.Roar == "Breath" then
                local v29 = false
                local v30

                for _, v31 in ipairs(Rig.Parts) do
                    if v31.Name == "Jaw" then
                        v30 = v31
                        v29 = true
                        break
                    end
                end

                if not v29 then
                    v30 = nil
                end

                local v32 = if v30 then v30.Position + UpVector * (v30.Size.Y * 0.3) + LookVector * (v30.Size.Z * 0.45) else v12.Position + LookVector * (v12.Size.Z * 0.45) - UpVector * (v12.Size.Y * 0.2)
                local v33 = CFrame.new(v12.CFrame:PointToObjectSpace(v32)) * CFrame.Angles(-1.2566370614359172, 0, 0)
                local Attachment = Instance.new("Attachment")

                Attachment.Name = "Mouth"
                Attachment.CFrame = v33
                Attachment.Parent = v12
                t8.Breath = Emitter(Attachment, {
                    Texture = "rbxasset://textures/particles/smoke_main.dds",
                    LockedToPart = false,
                    Drag = 1.6,
                    Acceleration = Vector3.new(0, -6, 0),
                    Color = ColorSequence.new(v1:Lerp(v10.Light, 0.25)),
                    EmissionDirection = Enum.NormalId.Top,
                    Speed = NumberRange.new(70, 120),
                    SpreadAngle = Vector2.new(16, 16),
                    Rotation = NumberRange.new(0, 360),
                    RotSpeed = NumberRange.new(-20, 20),
                    Lifetime = NumberRange.new(1, 1.5),
                    Size = Sequence({
                        { 0, 12 },
                        { 1, 64, 12 }
                    }),
                    Transparency = Sequence({
                        { 0, 0.5 },
                        { 0.4, 0.65 },
                        { 1, 1 }
                    })
                })
                t8.Spit = Emitter(Attachment, {
                    Texture = "rbxassetid://16865903588",
                    LockedToPart = false,
                    Acceleration = Vector3.new(0, -95, 0),
                    Drag = 0.3,
                    Color = ColorSequence.new(v2:Lerp(v10.Light, 0.3)),
                    EmissionDirection = Enum.NormalId.Top,
                    Speed = NumberRange.new(80, 150),
                    SpreadAngle = Vector2.new(22, 22),
                    Lifetime = NumberRange.new(1, 1.6),
                    Size = Sequence({
                        { 0, 3.5 },
                        { 1, 2 }
                    }),
                    Transparency = Sequence({
                        { 0, 0.1 },
                        { 0.8, 0.3 },
                        { 1, 1 }
                    })
                })
            else
                t8.Song = Emitter(t8.Crown, {
                    Texture = "rbxassetid://10176632695",
                    LockedToPart = true,
                    Color = ColorSequence.new(v10.Light),
                    Speed = NumberRange.new(0),
                    Lifetime = NumberRange.new(1.1, 1.3),
                    Size = Sequence({
                        { 0, 6 },
                        { 1, 100, 30 }
                    }),
                    Transparency = Sequence({
                        { 0, 0.35 },
                        { 0.6, 0.65 },
                        { 1, 1 }
                    })
                })
            end

            t8.Emitters = {}

            for _, descendant in ipairs(Folder:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    table.insert(t8.Emitters, descendant)
                end
            end

            for _, descendant in ipairs(v12:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    table.insert(t8.Emitters, descendant)
                end
            end

            if v10.Grade then
                local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

                ColorCorrectionEffect.Name = "CrownBossGrade_" .. p18.Name
                ColorCorrectionEffect.TintColor = v1
                ColorCorrectionEffect.Parent = Lighting
                t8.Grade = ColorCorrectionEffect
                t8.GradeLevel = 0
            end

            p18.Crown = t8
            useStock(t8)

            return t8
        end

        warn(string.format("[CrownFX] %s: the model has no Head or CrownGem part", (tostring(p19))))
    end

    return nil
end

function t1.Grade(p23, p24, p25) -- line: 475
    -- upvalues: v1 (copy)
    local Crown = p23.Crown
    local v34 = Crown and Crown.Grade

    if not v34 then
        return
    end

    local v37 = Crown.GradeLevel + (p24 - Crown.GradeLevel) * (1 - math.exp(p25 * -1.6))

    if math.abs(v37 - Crown.GradeLevel) < 0.002 then
        return
    end

    Crown.GradeLevel = v37

    local Grade = Crown.Style.Grade

    v34.TintColor = v1:Lerp(Grade.Tint, v37)
    v34.Saturation = Grade.Saturation * v37
    v34.Contrast = Grade.Contrast * v37
end

function t1.Dispose(p26) -- line: 493
    local Crown = p26.Crown

    if Crown and Crown.Grade then
        Crown.Grade:Destroy()
        Crown.Grade = nil
    end
end

function t1.Adopt(p27, p28) -- line: 503
    -- upvalues: useStock (copy)
    local Crown = p27.Crown

    if not Crown then
        return
    end

    table.insert(Crown.Emitters, p28)
    p28.TimeScale = Crown.TimeScale
    useStock(Crown)
end

function t1.Step(p29) -- line: 515
    -- upvalues: n1 (ref), useStock (copy)
    local Crown = p29.Crown

    if not Crown then
        return
    end

    if Crown.Failures ~= n1 then
        useStock(Crown)
    end

    local Style = Crown.Style
    local WaterY = p29.WaterY
    local v39 = p29.State == "Stalking" and p29.Stalk ~= nil and p29.Stalk.Phase == "Lurk"
    local v40 = p29.Swim ~= nil and p29.Swim.Leaving == true
    local v41 = p29.Model.Parent ~= nil and (if p29.State ~= "Sinking" or v40 then p29.State ~= "Gone" and not v39 else v40)
    local Swim = p29.Swim

    if Swim then
        if p29.State == "Spawning" or p29.State == "Idle" then
            v40 = true
        end
    else
        v40 = Swim
    end

    local v43 = if v40 then p29.Swim.Show else 1
    local WorldPosition = Crown.Crown.WorldPosition
    local v44 = if v41 then math.clamp((WorldPosition.Y - WaterY) / 6, 0, 1) * v43 else 0
    local Shed = Crown.Shed
    local v46 = Style.ShedRate * v44

    if math.abs((Crown.Rates[Shed] or 0) - v46) > 0.05 then
        Crown.Rates[Shed] = v46
        Shed.Rate = v46
    end

    for _, v48 in ipairs(Crown.Flames) do
        local v49 = 3 * v44

        if math.abs((Crown.Rates[v48] or 0) - v49) > 0.05 then
            Crown.Rates[v48] = v49
            v48.Rate = v49
        end
    end

    local Y = Crown.Gem.Position.Y

    Crown.Abyss.Position = Vector3.new(WorldPosition.X, WaterY + 0.35, WorldPosition.Z)

    local v53 = math.clamp(1 - (WaterY - Y) / 160, 0, 1)
    local v54 = if v43 < 0.5 then 1.6 else 1
    local Glow = Crown.Glow
    local v55 = if v41 then v53 * 3 * v54 else 0

    if math.abs((Crown.Rates[Glow] or 0) - v55) > 0.05 then
        Crown.Rates[Glow] = v55
        Glow.Rate = v55
    end

    local v57 = p29.TimeScale or 1

    if math.abs(v57 - Crown.TimeScale) > 0.01 then
        Crown.TimeScale = v57

        for _, v59 in ipairs(Crown.Emitters) do
            v59.TimeScale = v57
        end
    end
end

function t1.Rise(p30, p31, p32) -- line: 555
    -- upvalues: t1 (copy)
    local Crown = p30.Crown

    if not Crown then
        return
    end

    Crown.RisePart.Position = Vector3.new(p31.X, p30.WaterY - 7, p31.Z)
    Crown.Swell:Emit(1)

    local v61 = p32 * 0.45

    local function v62() -- line: 562
        -- upvalues: Crown (copy)
        Crown.Swell:Emit(1)
    end

    task.delay(v61 / math.max(Crown.TimeScale, 0.1), function() -- line: 234
        -- upvalues: Crown (copy), v62 (copy)
        if Crown.Folder.Parent then
            v62()
        end
    end)
    t1.Boil(Crown, p32)
end

function t1.Boil(p33, p34) -- line: 569
    p33.BoilToken += 1

    local BoilToken = p33.BoilToken

    p33.Boil.Rate = 60

    local function v63() -- line: 573
        -- upvalues: p33 (copy), BoilToken (copy)
        if p33.BoilToken == BoilToken then
            p33.Boil.Rate = 0
        end
    end

    task.delay(p34 / math.max(p33.TimeScale, 0.1), function() -- line: 234
        -- upvalues: p33 (copy), v63 (copy)
        if p33.Folder.Parent then
            v63()
        end
    end)
end

function t1.Splash(p35, p36, p37) -- line: 582
    -- upvalues: t5 (copy)
    local Crown = p35.Crown
    local v64 = Crown and t5[p36]

    if not v64 then
        return
    end

    Crown.Wave.Position = Vector3.new(p37.X, p35.WaterY + 0.5, p37.Z)
    Crown.Gilt:Emit((math.floor(Crown.Style.Gilt * v64)))

    if not (v64 >= 0.8) then
        return
    end

    Crown.RisePart.Position = Vector3.new(p37.X, p35.WaterY - 7, p37.Z)
    Crown.Swell:Emit(1)
    Crown.Shed:Emit((math.floor(24 * v64)))
end

function t1.Roar(p38) -- line: 599
    -- upvalues: t4 (copy)
    local Crown = p38.Crown

    if Crown then
        if Crown.Breath then
            Crown.BreathToken += 1

            local BreathToken = Crown.BreathToken

            Crown.Breath.Rate = 28
            Crown.Spit:Emit(46)

            local function v69() -- line: 609
                -- upvalues: Crown (copy), BreathToken (copy)
                if Crown.BreathToken == BreathToken then
                    Crown.Breath.Rate = 0
                end
            end

            task.delay(0.7 / math.max(Crown.TimeScale, 0.1), function() -- line: 234
                -- upvalues: Crown (copy), v69 (copy)
                if Crown.Folder.Parent then
                    v69()
                end
            end)

            local GemPosition = Crown.Gem.Position

            Crown.RingPart.Position = Vector3.new(GemPosition.X, p38.WaterY + 0.6, GemPosition.Z)
            Crown.Ring:Emit(1)

            local function v71() -- line: 617
                -- upvalues: Crown (copy)
                Crown.Echo:Emit(1)
            end

            task.delay(0.24 / math.max(Crown.TimeScale, 0.1), function() -- line: 234
                -- upvalues: Crown (copy), v71 (copy)
                if Crown.Folder.Parent then
                    v71()
                end
            end)
        elseif Crown.Song then
            for _, v72 in ipairs(t4) do
                local function v73() -- line: 622
                    -- upvalues: Crown (copy)
                    Crown.Song:Emit(1)
                end

                task.delay(v72 / math.max(Crown.TimeScale, 0.1), function() -- line: 234
                    -- upvalues: Crown (copy), v73 (copy)
                    if Crown.Folder.Parent then
                        v73()
                    end
                end)
            end

            Crown.Shed:Emit(18)
        end
    end
end

function t1.Stop(p39) -- line: 632
    local Crown = p39.Crown

    if Crown then
        for _, v74 in ipairs(Crown.Emitters) do
            v74.Rate = 0
            Crown.Rates[v74] = 0
        end
    end
end

function t1.Exit(p40) -- line: 645
    -- upvalues: t1 (copy)
    local Crown = p40.Crown

    if not Crown or Crown.Left then
        return
    end

    Crown.Left = true

    local GemPosition = Crown.Gem.Position

    Crown.RisePart.Position = Vector3.new(GemPosition.X, p40.WaterY - 7, GemPosition.Z)
    Crown.Swell:Emit(2)
    t1.Boil(Crown, 1.5)
    Crown.Shed:Emit(40)
    Crown.RingPart.Position = Vector3.new(GemPosition.X, p40.WaterY + 0.6, GemPosition.Z)
    Crown.Ring:Emit(1)
end

return t1
