-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local TweenService = game:GetService("TweenService")
local AbilityFX = script.Parent.Parent.Parent.Parent.ThrowCinematic.AbilityFX
local Kit = require(AbilityFX.Kit)
local t1 = {
    AK = Kit,
    TEX = Kit.TEX
}
local Seq, With, Emitter = Kit.Seq, Kit.With, Kit.Emitter
local v1 = Color3.fromRGB(225, 245, 255)
local v2 = Color3.fromRGB(120, 200, 255)
local v3 = false
local t2 = {}

function t1.SetKeepAll(p1) -- line: 19
    -- upvalues: v3 (ref)
    v3 = p1
end

function t1.Tween(p2, p3, p4, p5, p6) -- line: 23
    -- upvalues: TweenService (copy)
    local tween = TweenService:Create(p2, TweenInfo.new(math.max(p3, 0.01), p5 or Enum.EasingStyle.Quad, p6 or Enum.EasingDirection.Out), p4)

    tween:Play()

    return tween
end

function t1.Kind(p7) -- line: 29
    -- upvalues: AbilityFX (copy), t2 (copy)
    if t2[p7] ~= nil then
        return t2[p7] or nil
    end

    local v4 = AbilityFX:FindFirstChild(p7)
    local _require = require
    local ok, result = pcall(_require, v4)

    if not ok or type(result) ~= "table" then
        result = false
    end

    t2[p7] = result

    return t2[p7] or nil
end

function t1.Part(p8, p9) -- line: 38
    local v5 = Instance.new(p9.ClassName or "Part")

    v5.Anchored = true
    v5.CanCollide = false
    v5.CanQuery = false
    v5.CanTouch = false
    v5.CastShadow = false
    v5.TopSurface = Enum.SurfaceType.Smooth
    v5.BottomSurface = Enum.SurfaceType.Smooth
    v5.Material = Enum.Material.SmoothPlastic

    for v6, v7 in pairs(p9) do
        if v6 ~= "ClassName" then
            v5[v6] = v7
        end
    end

    v5.Parent = p8

    return v5
end

function t1.Host(p10, p11, p12) -- line: 57
    -- upvalues: Kit (copy), v3 (ref)
    local _, v8 = Kit.Host("FX", CFrame.new(p11), Vector3.new(1, 1, 1), if v3 then nil else p12, p10.Folder)

    return v8
end

function t1.Emit(p13, p14, p15, p16, p17) -- line: 62
    -- upvalues: t1 (copy), Emitter (copy)
    local v9 = Emitter(t1.Host(p13, p14, p17 or 4), p15)

    v9.TimeScale = p13.TimeScale
    v9:Emit(p16)

    return v9
end

function t1.Stream(p18, p19, p20) -- line: 69
    -- upvalues: Emitter (copy)
    local v10 = Emitter(p19, p20)

    table.insert(p18.Emitters, v10)
    v10.TimeScale = p18.TimeScale

    return v10
end

function t1.Ripple(p21, p22, p23, p24, p25, p26, p27) -- line: 76
    -- upvalues: Kit (copy), t1 (copy), Seq (copy), With (copy), Emitter (copy), v1 (copy)
    local v12 = Emitter(t1.Host(p21, p22 + Vector3.new(0, 0.08, 0), (p24 or 1) + (p26 or 1) * (p27 or 0.25) + 1), With(Kit.Ripple(p25 or v1), {
        Lifetime = NumberRange.new(p24 or 1),
        Size = Seq({
            {
                0,
                p23 * 0.12
            },
            { 1, p23 }
        }),
        Transparency = Seq({
            { 0, 0.15 },
            { 0.6, 0.5 },
            { 1, 1 }
        })
    }))

    v12.TimeScale = p21.TimeScale
    v12:Emit(1)

    for i = 2, p26 or 1 do
        task.delay((i - 1) * (p27 or 0.25), function() -- line: 85
            -- upvalues: v12 (copy)
            if v12.Parent then
                v12:Emit(1)
            end
        end)
    end

    return v12
end

function t1.Plip(p28, p29) -- line: 94
    -- upvalues: Kit (copy), t1 (copy), Seq (copy), With (copy), v1 (copy)
    t1.Emit(p28, p29 + Vector3.new(0, 0.1, 0), With(Kit.Drop(v1), {
        Acceleration = Vector3.new(0, -34, 0),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(6, 6),
        Lifetime = NumberRange.new(0.5, 0.6),
        Speed = NumberRange.new(6, 7),
        Size = Seq({
            { 0, 0.3 },
            { 1, 0.16 }
        })
    }), 1, 2)
    t1.Ripple(p28, p29, 2.4, 0.8)
end

function t1.Splash(p30, p31, p32, p33) -- line: 106
    -- upvalues: Kit (copy), t1 (copy), Seq (copy), With (copy), Emitter (copy), v1 (copy), v2 (copy)
    local v13 = t1.Host(p30, p31 + Vector3.new(0, 0.12, 0), 5)
    local v16 = Emitter(v13, With(Kit.Sheet(p33 or v1), {
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(34, 34),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(p32 * 13, p32 * 22),
        Acceleration = Vector3.new(0, p32 * -60, 0),
        Size = Seq({
            {
                0,
                p32 * 0.4
            },
            {
                0.3,
                p32 * 1.4,
                p32 * 0.3
            },
            {
                1,
                p32 * 0.5
            }
        })
    }))

    v16.TimeScale = p30.TimeScale
    v16:Emit((math.clamp(math.round(p32 * 6 + 10), 8, 60)))

    local v21 = Emitter(v13, With(Kit.Drop(p33 or v2), {
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(50, 50),
        Lifetime = NumberRange.new(0.5, 1),
        Speed = NumberRange.new(p32 * 9, p32 * 20),
        Acceleration = Vector3.new(0, p32 * -55, 0),
        Size = Seq({
            {
                0,
                p32 * 0.26,
                p32 * 0.08
            },
            {
                1,
                p32 * 0.09
            }
        })
    }))

    v21.TimeScale = p30.TimeScale
    v21:Emit((math.clamp(math.round(p32 * 8 + 14), 10, 80)))
    t1.Ripple(p30, p31, p32 * 6, 0.9, nil, 3, 0.22)
end

function t1.Mist(p34, p35, p36, p37, p38) -- line: 131
    -- upvalues: t1 (copy), Seq (copy), v1 (copy)
    return t1.Emit(p34, p35, {
        LightEmission = 0.15,
        LightInfluence = 0.8,
        Drag = 1.5,
        Texture = t1.TEX.Soft,
        Color = ColorSequence.new(p37 or v1),
        SpreadAngle = Vector2.new(70, 70),
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(1.2, 2.2),
        Speed = NumberRange.new(p36 * 2, p36 * 7),
        Rotation = NumberRange.new(0, 360),
        Size = Seq({
            {
                0,
                p36 * 1.5
            },
            {
                1,
                p36 * 5
            }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.15, 0.55 },
            { 1, 1 }
        })
    }, p38 or 14, 4)
end

function t1.Pour(p39, p40, p41, p42, p43) -- line: 148
    -- upvalues: Kit (copy), t1 (copy), Seq (copy), With (copy), v1 (copy)
    return t1.Stream(p39, p40, With(Kit.Sheet(p43 or v1), {
        Acceleration = Vector3.new(0, -50, 0),
        EmissionDirection = Enum.NormalId.Bottom,
        SpreadAngle = Vector2.new(12, 12),
        Rate = p42,
        Lifetime = NumberRange.new(0.8, 1.4),
        Speed = NumberRange.new(p41 * 2, p41 * 8),
        Size = Seq({
            {
                0,
                p41 * 0.6
            },
            {
                0.4,
                p41 * 1.8,
                p41 * 0.4
            },
            {
                1,
                p41 * 0.8
            }
        })
    }))
end

function t1.Sparkle(p44, p45, p46, p47, p48) -- line: 160
    -- upvalues: Kit (copy), t1 (copy), Seq (copy), With (copy)
    p48 = p48 or 1

    return t1.Emit(p44, p45, With(Kit.Spark(p46), {
        Drag = 3,
        Texture = t1.TEX.Glint,
        Lifetime = NumberRange.new(0.5, 1.1),
        Speed = NumberRange.new(3 * p48, 12 * p48),
        Size = Seq({
            { 0, 0 },
            {
                0.2,
                0.7 * p48,
                0.2 * p48
            },
            { 1, 0 }
        }),
        Transparency = Seq({
            { 0, 0 },
            { 0.7, 0 },
            { 1, 1 }
        })
    }), p47, 3)
end

function t1.Glow(p49, p50, p51, p52, p53) -- line: 172
    -- upvalues: t1 (copy), Seq (copy)
    local v25 = t1.Stream(p49, p50, {
        LightEmission = 1,
        LightInfluence = 0,
        LockedToPart = true,
        Texture = t1.TEX.Glow,
        Color = ColorSequence.new(p51),
        Rate = p53 or 4,
        Lifetime = NumberRange.new(0.8, 1.2),
        Speed = NumberRange.new(0),
        Rotation = NumberRange.new(0, 360),
        Size = Seq({
            {
                0,
                p52 * 0.8
            },
            { 0.5, p52 },
            {
                1,
                p52 * 0.8
            }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.3, 0.55 },
            { 0.7, 0.55 },
            { 1, 1 }
        })
    })

    v25.Enabled = true

    return v25
end

function t1.Light(p54, p55, p56, p57) -- line: 190
    local PointLight = Instance.new("PointLight")

    PointLight.Color = p55
    PointLight.Range = p56
    PointLight.Brightness = p57
    PointLight.Shadows = false
    PointLight.Parent = p54

    return PointLight
end

function t1.Bolt(p58, p59, p60, p61, p62, p63) -- line: 200
    -- upvalues: Kit (copy)
    return Kit.Strike(p59, p60, {
        Segments = 9,
        Forks = 3,
        Fade = 0.15,
        Flicker = 0.05,
        Jitter = (p60 - p59).Magnitude * 0.05,
        Thickness = p62 or 0.5,
        ForkLength = (p60 - p59).Magnitude * 0.22,
        ForkThickness = (p62 or 0.5) * 0.5,
        Life = p63 or 0.35
    }, p61, p58.Folder)
end

function t1.Reveal(p64, p65, p66, p67) -- line: 207
    -- upvalues: t1 (copy)
    local v26 = t1.Kind(p65)

    if not (v26 and v26.Reveal) then
        return
    end

    local D = p64.D

    p67 = p67 or {}

    local v28 = p66:FeetPosition()
    local Pivot = p66.Model:GetPivot()
    local v29 = p67.Level or 1
    local v30 = true

    D:Track(function() -- line: 218
        -- upvalues: v30 (ref)
        v30 = false
    end)

    local t6 = {
        Tier = 1,
        Name = p65,
        Kind = v26,
        Avatar = {
            Model = p66.Model,
            Pivot = Pivot,
            Focus = Pivot.Position
        },
        Folder = D.Folder,
        Origin = p67.Origin or v28 + Vector3.new(0, 3, 0),
        Ground = p67.Ground or v28,
        FloorY = v28.Y,
        Back = p67.Back or -Pivot.LookVector,
        Right = p67.Right or Pivot.RightVector,
        Level = v29,
        Scale = p67.Scale or 0.75 + 0.09 * (v29 - 1),
        Color = p67.Color or Color3.new(1, 1, 1),
        Short = p67.Short == true,
        Swollen = {},
        Alive = function() -- Alive | line: 237
            -- upvalues: p64 (copy), v30 (ref)
            return v30 and not p64.Skipped()
        end,
        Play = function(p68, p69, p70) -- Play | line: 240
            -- upvalues: p64 (copy)
            p64.Sfx(p68, p69, p70)
        end,
        Dim = function() -- Dim | line: 243
        end,
        Undim = function() -- Undim | line: 244
        end
    }
    local Reveal = v26.Reveal
    local ok, result = pcall(Reveal, t6)

    if not ok then
        warn(string.format("[Cutscene] Update15 reveal %s: %s", p65, (tostring(result))))
    end

    return t6
end

function t1.Charge(p71, p72, p73, p74) -- line: 253
    -- upvalues: t1 (copy)
    local v31 = t1.Kind(p72)

    if not (v31 and v31.Charge) then
        return function() -- line: 256
        end
    end

    local D = p71.D
    local v32 = true
    local RodModel, Tip = p73.RodModel, p73.Tip
    local t7 = {
        Line = nil,
        Tier = 1,
        Name = p72,
        Kind = v31,
        Character = p73.Model,
        Root = p73.Root,
        Rod = Tip and Tip.Parent or RodModel and RodModel:FindFirstChild("Handle"),
        Tip = Tip,
        Ground = p74 or p73:FeetPosition(),
        Folder = D.Folder,
        Live = {},
        Alive = function() -- Alive | line: 274
            -- upvalues: p71 (copy), v32 (ref)
            return v32 and not p71.Skipped()
        end
    }
    local v33 = setmetatable({
        ChargeRun = t7,
        Modules = {
            Sound = {
                PlayAt = function() -- PlayAt | line: 278
                end,
                Play = function() -- Play | line: 278
                end
            }
        },
        Cinematic = {
            Sub = {
                FishSchool = {
                    Fish = {}
                },
                ThrowCamera = {
                    Shake = function() -- Shake | line: 279
                    end
                }
            }
        }
    }, {
        __index = p71.AbilityFX or {}
    })
    local Charge = v31.Charge
    local ok, result = pcall(Charge, v33, t7)

    if not ok then
        warn(string.format("[Cutscene] Update15 charge %s: %s", p72, (tostring(result))))
    end

    for _, v34 in ipairs(t7.Live) do
        if typeof(v34) == "Instance" and v34:IsA("ParticleEmitter") then
            v34.Enabled = true
        end
    end

    return function(p75) -- line: 289
        -- upvalues: v31 (copy), v32 (ref), t7 (copy), v33 (copy)
        if not v32 then
            return
        end

        for _, v35 in ipairs(t7.Live) do
            if typeof(v35) == "Instance" and v35:IsA("ParticleEmitter") then
                v35.Enabled = false
            end
        end

        if p75 ~= false and v31.Release then
            local Release = v31.Release

            pcall(Release, v33, t7)
        end

        v33.ChargeRun = nil
        v32 = false
    end
end

function t1.Fade(p76, p77, p78) -- line: 306
    -- upvalues: t1 (copy)
    for _, descendant in ipairs(p76:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            t1.Tween(descendant, p77, {
                Transparency = p78
            })
        end
    end
end

function t1.Life(p79, p80) -- line: 314
    -- upvalues: Debris (copy), v3 (ref)
    if not v3 then
        Debris:AddItem(p79, p80)
    end
end

return t1
