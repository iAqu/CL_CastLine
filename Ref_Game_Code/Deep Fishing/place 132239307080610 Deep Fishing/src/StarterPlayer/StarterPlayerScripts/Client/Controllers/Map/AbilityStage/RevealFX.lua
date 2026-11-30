-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Sound = require(ReplicatedStorage.Shared.Modules.Sound)
local AbilityFX = script.Parent.Parent.Parent:WaitForChild("ThrowCinematic"):WaitForChild("AbilityFX")
local Kit = require(AbilityFX:WaitForChild("Kit"))
local Seq, Emitter, With, Amount = Kit.Seq, Kit.Emitter, Kit.With, Kit.Amount
local TEX = Kit.TEX
local t1 = {
    Common = 1,
    Uncommon = 2,
    Rare = 3,
    Epic = 4,
    Legendary = 5,
    Mythic = 6,
    Secret = 7
}
local v1 = Color3.fromRGB(190, 230, 255)
local t2 = {}
local t3 = {}

for _, child in ipairs(AbilityFX:GetChildren()) do
    if child:IsA("ModuleScript") and child.Name ~= "Kit" then
        local _require = require
        local ok, result = pcall(_require, child)

        if ok and type(result) == "table" then
            t3[child.Name] = result
        else
            warn(string.format("[RevealFX] %s failed to load: %s", child.Name, (tostring(result))))
        end
    end
end

local t4 = nil
local t5 = {}

local function lightsOf(p1) -- line: 66
    local Lights = p1.Folder:FindFirstChild("Lights")

    return Lights and Lights:FindFirstChildOfClass("PointLight"), p1.Rim
end

local function remember(p2) -- line: 72
    -- upvalues: t5 (copy)
    if p2 and t5[p2] == nil then
        t5[p2] = p2.Brightness
    end
end

local function restore(p3, p4) -- line: 78
    -- upvalues: Kit (copy), t5 (copy)
    local Lights = p3.Folder:FindFirstChild("Lights")
    local PointLight = Lights and Lights:FindFirstChildOfClass("PointLight")
    local Rim = p3.Rim

    if PointLight and t5[PointLight] ~= nil then
        Kit.Tween(PointLight, p4, {
            Brightness = t5[PointLight]
        })
    end

    if Rim and t5[Rim] ~= nil then
        Kit.Tween(Rim, p4, {
            Brightness = t5[Rim]
        })
    end
end

local function dim(p5, p6, p7) -- line: 88
    -- upvalues: Kit (copy), t5 (copy)
    local Lights = p5.Folder:FindFirstChild("Lights")
    local PointLight = Lights and Lights:FindFirstChildOfClass("PointLight")
    local Rim = p5.Rim

    if PointLight and t5[PointLight] == nil then
        t5[PointLight] = PointLight.Brightness
    end

    if Rim and t5[Rim] == nil then
        t5[Rim] = Rim.Brightness
    end

    if PointLight then
        Kit.Tween(PointLight, p7, {
            Brightness = t5[PointLight] * p6
        }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
    end

    if Rim then
        Kit.Tween(Rim, p7, {
            Brightness = t5[Rim] * p6
        }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
    end
end

local function settle(p8) -- line: 100
    local Avatar = p8.Avatar

    if p8.Swollen and Avatar and Avatar.Model.Parent then
        Avatar.Model:ScaleTo(1)
        Avatar.Model:PivotTo(Avatar.Pivot)
    end

    p8.Swollen = false
end

local function retire(p9, p10) -- line: 109
    -- upvalues: Debris (copy), TweenService (copy)
    local Avatar = p9.Avatar

    if p9.Swollen and Avatar and Avatar.Model.Parent then
        Avatar.Model:ScaleTo(1)
        Avatar.Model:PivotTo(Avatar.Pivot)
    end

    p9.Swollen = false

    local Folder = p9.Folder

    for _, descendant in ipairs(Folder:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false
        elseif descendant:IsA("BasePart") and descendant.Transparency < 1 then
            TweenService:Create(descendant, TweenInfo.new(p10), {
                Transparency = 1
            }):Play()
        end
    end

    Debris:AddItem(Folder, if p10 > 0 then p10 + 1.2 else 0)
end

local function gather(p11) -- line: 122
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), v1 (copy)
    local v3 = Kit.Host("Gather", CFrame.new(p11.Origin), Vector3.new(12, 12, 12), nil, p11.Folder)
    local v4 = p11.Charge * 0.55
    local v5 = Emitter(v3, With(Kit.Spark(v1), {
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
        SpreadAngle = Vector2.new(0, 0),
        Rate = 36 * p11.Tier,
        Lifetime = NumberRange.new(v4 * 0.8, v4),
        Speed = NumberRange.new(6 / v4),
        Size = Seq({
            { 0, 0 },
            { 0.3, 0.3, 0.1 },
            { 1, 0.08 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.3, 0.2 },
            { 1, 0.5 }
        })
    }))

    v5.Enabled = true

    local v6 = Emitter(v3, With(Kit.Streak(v1), {
        Enabled = false,
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
        SpreadAngle = Vector2.new(0, 0),
        Rate = 26 * p11.Tier,
        Lifetime = NumberRange.new(0.2, 0.28),
        Speed = NumberRange.new(21.428571428571427),
        Size = Seq({
            { 0, 0.2 },
            { 0.5, 1.1, 0.3 },
            { 1, 0.2 }
        }),
        Transparency = Seq({
            { 0, 1 },
            { 0.4, 0.35 },
            { 1, 1 }
        })
    }))

    Kit.Later(p11.Charge * 0.6, p11.Alive, function() -- line: 149
        -- upvalues: v6 (copy)
        v6.Enabled = true
    end)
    Kit.Later(p11.Charge - v4 * 0.5, p11.Alive, function() -- line: 152
        -- upvalues: v5 (copy)
        v5.Enabled = false
    end)
    Kit.Later(p11.Charge - 0.12, p11.Alive, function() -- line: 155
        -- upvalues: v6 (copy)
        v6.Enabled = false
    end)
end

local function darken(p12) -- line: 160
    -- upvalues: Kit (copy), t5 (copy)
    local v8 = math.min(0.6, p12.Charge * 0.7)

    Kit.Later(p12.Charge - v8, p12.Alive, function() -- line: 162
        -- upvalues: p12 (copy), v8 (copy), Kit (copy), t5 (copy)
        local Stage = p12.Stage
        local Lights = Stage.Folder:FindFirstChild("Lights")
        local PointLight = Lights and Lights:FindFirstChildOfClass("PointLight")
        local Rim = Stage.Rim

        if PointLight and t5[PointLight] == nil then
            t5[PointLight] = PointLight.Brightness
        end

        if Rim and t5[Rim] == nil then
            t5[Rim] = Rim.Brightness
        end

        if PointLight then
            Kit.Tween(PointLight, v8, {
                Brightness = t5[PointLight] * 0.12
            }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        end

        if Rim then
            Kit.Tween(Rim, v8, {
                Brightness = t5[Rim] * 0.15
            }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        end

        p12.GlowRest = Stage.Glow.ImageTransparency
        Kit.Tween(Stage.Glow, v8, {
            ImageTransparency = 0.96
        }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
    end)
end

local function burst(p13) -- line: 178
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), Amount (copy), TEX (copy)
    local Scale, Color = p13.Scale, p13.Color
    local v9 = Color:Lerp(Color3.new(1, 1, 1), 0.6)
    local _, v10 = Kit.Host("Burst", CFrame.new(p13.Ground + Vector3.new(0, 0.1, 0)), Vector3.new(1, 1, 1), nil, p13.Folder)

    Emitter(v10, With(Kit.Streak(v9, Color), {
        Drag = 3,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(9, 9),
        Lifetime = NumberRange.new(0.3, 0.55),
        Speed = NumberRange.new(14 * Scale, 30 * Scale),
        Size = Seq({
            {
                0,
                0.5 * Scale
            },
            {
                0.3,
                1.8 * Scale,
                0.5 * Scale
            },
            { 1, 0.3 }
        }),
        Transparency = Seq({
            { 0, 0.2 },
            { 0.6, 0.45 },
            { 1, 1 }
        })
    })):Emit(Amount(12 * Scale, p13.Tier))
    Emitter(v10, With(Kit.Flat(TEX.Ring, ColorSequence.new(v9, Color)), {
        Lifetime = NumberRange.new(0.55),
        Size = Seq({
            { 0, 1.5 },
            {
                0.4,
                9 * Scale * 0.8
            },
            {
                1,
                9 * Scale
            }
        }),
        Transparency = Seq({
            { 0, 0.25 },
            { 1, 1 }
        })
    })):Emit(1)
    Emitter(v10, With(Kit.Spark(v9, Color), {
        Drag = 2,
        Acceleration = Vector3.new(0, -34, 0),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(55, 55),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(9 * Scale, 20 * Scale),
        Size = Seq({
            {
                0,
                0.34 * Scale,
                0.12
            },
            { 1, 0 }
        })
    })):Emit(Amount(18 * Scale, p13.Tier))
end

local function grand(p14) -- line: 208
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), With (copy), TEX (copy)
    local Color = p14.Color
    local v11 = Color:Lerp(Color3.new(1, 1, 1), 0.5)

    Kit.Later(0.25, p14.Alive, function() -- line: 211
        -- upvalues: p14 (copy), Color (copy), v11 (copy), Kit (copy), Seq (copy), Emitter (copy), With (copy), TEX (copy)
        local _, v12 = Kit.Host("Echo", CFrame.new(p14.Ground + Vector3.new(0, 0.14, 0)), Vector3.new(1, 1, 1), nil, p14.Folder)

        Emitter(v12, With(Kit.Flat(TEX.Ring, ColorSequence.new(v11, Color)), {
            Lifetime = NumberRange.new(0.8),
            Size = Seq({
                { 0, 2 },
                {
                    0.5,
                    13 * p14.Scale * 0.85
                },
                {
                    1,
                    13 * p14.Scale
                }
            }),
            Transparency = Seq({
                { 0, 0.4 },
                { 1, 1 }
            })
        })):Emit(1)
    end)
end

local function rain(p15) -- line: 221
    -- upvalues: Kit (copy), Seq (copy), Emitter (copy), TEX (copy)
    local Color = p15.Color
    local v13 = Color:Lerp(Color3.new(1, 1, 1), 0.7)
    local v15 = Emitter(Kit.Host("Rain", CFrame.new(p15.Origin + Vector3.new(0, 7.5, 0) + p15.Back * 1.5), Vector3.new(14, 0.5, 5), nil, p15.Folder), {
        Texture = TEX.Glint,
        Color = ColorSequence.new(v13, Color),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Bottom,
        SpreadAngle = Vector2.new(4, 4),
        Rate = 16 * p15.Tier,
        Lifetime = NumberRange.new(1.4, 2.2),
        Speed = NumberRange.new(4, 9),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-60, 60),
        Size = Seq({
            { 0, 0 },
            { 0.15, 1.1, 0.44000000000000006 },
            { 0.8, 0.77, 0.33 },
            { 1, 0 }
        }),
        Transparency = Seq({
            { 0, 0.1 },
            { 0.8, 0.3 },
            { 1, 1 }
        })
    })

    v15.Enabled = true
    Kit.Later(3, p15.Alive, function() -- line: 241
        -- upvalues: v15 (copy)
        v15.Enabled = false
    end)
end

function t2.Begin(p16) -- line: 246
    -- upvalues: Sound (copy), Kit (copy), t1 (copy), t2 (copy), t3 (copy), t4 (ref), t5 (copy), restore (copy), dim (copy), gather (copy)
    t2.Clear(0.2)

    local Stage, Avatar = p16.Stage, p16.Avatar

    if not (Stage and Avatar and Avatar.Model.Parent) then
        return nil
    end

    local Folder = Instance.new("Folder")

    Folder.Name = "RevealFX"
    Folder.Parent = Stage.Folder

    local v16 = t1[p16.Rarity] or 1
    local PivotPosition = Avatar.Pivot.Position
    local t6 = {
        Back = Vector3.new(0, 0, -1),
        Right = Vector3.new(1, 0, 0),
        Swollen = false,
        Name = p16.Name,
        Kind = t3[p16.Name],
        Stage = Stage,
        Avatar = Avatar,
        Folder = Folder,
        Origin = Avatar.Focus,
        Ground = Vector3.new(PivotPosition.X, Stage.Top, PivotPosition.Z),
        FloorY = Stage.Top - 1.2,
        Level = v16,
        Scale = 0.75 + 0.09 * (v16 - 1),
        Tier = Kit.TierScale(),
        Color = p16.Color,
        Charge = p16.Charge,
        Short = p16.Short == true
    }

    t6.Alive = function() -- line: 276
        -- upvalues: Folder (copy), t6 (copy), t4 (ref)
        if t4 == t6 then
            return Folder.Parent ~= nil
        end

        return false
    end

    t6.Play = function(p17, p18, p19) -- line: 279
        -- upvalues: v16 (copy), t6 (copy), Sound (copy)
        if v16 >= 4 and not t6.Short then
            Sound.Play({
                Name = p17,
                Volume = p18,
                PlaybackSpeed = p19
            })
        end
    end

    t6.Dim = function(p20, p21) -- line: 284
        -- upvalues: Stage (copy), dim (copy)
        dim(Stage, p20, p21)
    end

    t6.Undim = function(p22) -- line: 287
        -- upvalues: Stage (copy), restore (copy)
        restore(Stage, p22)
    end

    t4 = t6

    if not t6.Short then
        gather(t6)

        if v16 >= 7 then
            local v19 = math.min(0.6, t6.Charge * 0.7)

            Kit.Later(t6.Charge - v19, t6.Alive, function() -- line: 162
                -- upvalues: t6 (copy), v19 (copy), Kit (copy), t5 (copy)
                local Stage = t6.Stage
                local Lights = Stage.Folder:FindFirstChild("Lights")
                local PointLight = Lights and Lights:FindFirstChildOfClass("PointLight")
                local Rim = Stage.Rim

                if PointLight and t5[PointLight] == nil then
                    t5[PointLight] = PointLight.Brightness
                end

                if Rim and t5[Rim] == nil then
                    t5[Rim] = Rim.Brightness
                end

                if PointLight then
                    Kit.Tween(PointLight, v19, {
                        Brightness = t5[PointLight] * 0.12
                    }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                end

                if Rim then
                    Kit.Tween(Rim, v19, {
                        Brightness = t5[Rim] * 0.15
                    }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                end

                t6.GlowRest = Stage.Glow.ImageTransparency
                Kit.Tween(Stage.Glow, v19, {
                    ImageTransparency = 0.96
                }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
            end)
        end
    end

    return t6
end

function t2.Release(p23) -- line: 300
    -- upvalues: Debris (copy), t2 (copy), t4 (ref), restore (copy), burst (copy), grand (copy), rain (copy)
    if not p23 or t4 ~= p23 or not p23.Folder.Parent then
        return
    end

    p23.Released = true
    restore(p23.Stage, 0.5)
    burst(p23)

    if p23.Level >= 5 then
        grand(p23)
    end

    if p23.Level >= 7 and not p23.Short then
        rain(p23)
    end

    local Kind = p23.Kind

    if Kind and Kind.Reveal then
        local Reveal = Kind.Reveal
        local ok, result = pcall(Reveal, p23)

        if not ok then
            warn(string.format("[RevealFX] %s failed: %s", tostring(p23.Name), (tostring(result))))
        end
    end

    Debris:AddItem(p23.Folder, 5.2)
    task.delay(3.8, function() -- line: 321
        -- upvalues: p23 (copy), t2 (copy), t4 (ref)
        if t4 == p23 then
            t2.Clear(0.2)
        end
    end)
end

function t2.Clear(p24) -- line: 328
    -- upvalues: Kit (copy), t4 (ref), restore (copy), retire (copy)
    local t7 = t4

    if not t7 then
        return
    end

    t4 = nil
    restore(t7.Stage, p24 or 0)

    local Glow = t7.Stage.Glow

    if t7.GlowRest and not t7.Released and Glow and Glow.Parent then
        Kit.Tween(Glow, p24 or 0, {
            ImageTransparency = t7.GlowRest
        })
    end

    if t7.Folder.Parent then
        retire(t7, p24 or 0)
    else
        local Avatar = t7.Avatar

        if t7.Swollen and Avatar and Avatar.Model.Parent then
            Avatar.Model:ScaleTo(1)
            Avatar.Model:PivotTo(Avatar.Pivot)
        end

        t7.Swollen = false
    end
end

return t2
