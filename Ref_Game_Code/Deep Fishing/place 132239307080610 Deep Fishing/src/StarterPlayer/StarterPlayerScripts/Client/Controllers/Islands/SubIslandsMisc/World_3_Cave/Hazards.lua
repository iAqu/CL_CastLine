-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local FXSprites = require(ReplicatedStorage.Shared.Modules.VFX.FXSprites)
local v1 = Color3.fromRGB(70, 150, 255)
local v2 = Color3.fromRGB(40, 36, 90)
local v3 = Color3.fromRGB(240, 247, 252)
local v4 = Color3.fromRGB(212, 218, 252)
local t1 = {}

local function alive() -- line: 62
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local v5 = Character

    if Character then
        v5 = Character:FindFirstChildOfClass("Humanoid")
        Character = Character:FindFirstChild("HumanoidRootPart")
    end

    if v5 and Character and Character:IsA("BasePart") and v5.Health > 0 then
        return v5, Character
    end

    return nil, nil
end

local function isLocal(p1) -- line: 72
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    return Character ~= nil and (p1:IsDescendantOf(Character))
end

local function jitter(p2) -- line: 77
    return CFrame.new((math.random() - 0.5) * 2 * p2, 0, (math.random() - 0.5) * 2 * p2)
end

local function snapshot(p3) -- line: 82
    local t2 = {}

    for _, descendant in ipairs(p3:GetDescendants()) do
        if descendant:IsA("BasePart") then
            table.insert(t2, {
                Part = descendant,
                Transparency = descendant.Transparency,
                CanCollide = descendant.CanCollide,
                Color = descendant.Color,
                CFrame = descendant.CFrame
            })
        end
    end

    return {
        Model = p3,
        Pivot = p3:GetPivot(),
        Parts = t2,
        Tweens = {}
    }
end

local function fade(p4, p5) -- line: 92
    for _, v6 in ipairs(p4.Parts) do
        v6.Part.Transparency = v6.Transparency + (1 - v6.Transparency) * p5
    end
end

local function solid(p6, p7) -- line: 98
    for _, v7 in ipairs(p6.Parts) do
        v7.Part.CanCollide = p7 and v7.CanCollide
    end
end

local function tint(p8, p9, p10) -- line: 104
    for _, v8 in ipairs(p8.Parts) do
        v8.Part.Color = v8.Color:Lerp(p9, p10)
    end
end

local function restore(p11) -- line: 111
    -- upvalues: fade (copy), tint (copy)
    for _, v9 in ipairs(p11.Tweens) do
        v9:Cancel()
    end

    table.clear(p11.Tweens)

    for _, v10 in ipairs(p11.Parts) do
        v10.Part.CFrame = v10.CFrame
    end

    fade(p11, 0)

    for _, v11 in ipairs(p11.Parts) do
        v11.Part.CanCollide = v11.CanCollide
    end

    tint(p11, Color3.new(), 0)
end

local function stageHazards(p12, p13) -- line: 124
    local v12 = p12:FindFirstChild(p13)

    return v12 and v12:FindFirstChild("Hazards")
end

local function soundAt(p14, p15, p16, p17, p18) -- line: 132
    -- upvalues: Debris (copy), SoundService (copy)
    local v13 = SoundService:FindFirstChild(p14, true)

    if not (v13 and v13:IsA("Sound")) then
        return nil
    end

    local Attachment = p15

    if typeof(p15) == "Vector3" then
        Attachment = Instance.new("Attachment")
        Attachment.Name = "CaveSound"
        Attachment.Position = p15
        Attachment.Parent = workspace.Terrain
        Debris:AddItem(Attachment, 3)
    end

    local clone = v13:Clone()

    clone.Volume = v13.Volume * (p16 or 1)
    clone.PlaybackSpeed = p17 or 1
    clone.TimePosition = p18 or 0
    clone.Parent = Attachment

    if not clone.Looped then
        clone.Ended:Once(function() -- line: 154
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end

    clone:Play()

    return clone
end

local function fadeAway(p19) -- line: 162
    -- upvalues: TweenService (copy)
    if p19 and p19.Parent then
        local tween = TweenService:Create(p19, TweenInfo.new(0.25), {
            Volume = 0
        })

        tween.Completed:Once(function() -- line: 167
            -- upvalues: p19 (copy)
            p19:Destroy()
        end)
        tween:Play()
    end
end

local function vary() -- line: 173
    return 0.92 + math.random() * 0.16
end

function t1.SnowPuff(_, p21, p22, p23) -- line: 181
    -- upvalues: Debris (copy), FXSprites (copy), v3 (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "CaveSnowPuff"
    Attachment.Position = p21
    Attachment.Parent = workspace.Terrain

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = FXSprites.Smoke
    ParticleEmitter.Color = ColorSequence.new(v3)
    ParticleEmitter.LightEmission = 0
    ParticleEmitter.LightInfluence = 0.7
    ParticleEmitter.Rate = 0
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.RotSpeed = NumberRange.new(-40, 40)

    if p23 then
        ParticleEmitter.EmissionDirection = Enum.NormalId.Bottom
        ParticleEmitter.SpreadAngle = Vector2.new(15, 15)
        ParticleEmitter.Speed = NumberRange.new(0.5, 1.5)
        ParticleEmitter.Acceleration = Vector3.new(0, -14, 0)
        ParticleEmitter.Lifetime = NumberRange.new(0.7, 1.1)
        ParticleEmitter.Size = NumberSequence.new(0.25, 0.15)
        ParticleEmitter.Transparency = NumberSequence.new(0.2, 0.8)
    else
        ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
        ParticleEmitter.Speed = NumberRange.new(2, 5)
        ParticleEmitter.Drag = 3
        ParticleEmitter.Acceleration = Vector3.new(0, -2, 0)
        ParticleEmitter.Lifetime = NumberRange.new(0.8, 1.3)
        ParticleEmitter.Size = NumberSequence.new(0.5, 1.8)
        ParticleEmitter.Transparency = NumberSequence.new(0.35, 1)
    end

    ParticleEmitter.Parent = Attachment
    ParticleEmitter:Emit(p22)
    Debris:AddItem(Attachment, 1.6)
end

function t1.FXPart(p24, p25, p26, p27, p28) -- line: 216
    local Part = Instance.new("Part")

    Part.Name = p25
    Part.Size = p26
    Part.CFrame = p27
    Part.Color = p28
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.CastShadow = false
    Part.Material = Enum.Material.Plastic
    Part.MaterialVariant = "Studs_1"
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.Parent = p24.HazardFX

    return Part
end

function t1.Shatter(p29, p30, p31, p32) -- line: 235
    -- upvalues: TweenService (copy)
    for _ = 1, p32 do
        local v14 = math.random() * 0.5 + 0.4
        local v15 = CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6)
        local v16 = p29:FXPart("Shard", Vector3.new(1, 1, 1) * v14, CFrame.new(p30) * v15, p31)
        local v20 = Vector3.new(math.random() - 0.5, math.random() * 0.8 + 0.4, math.random() - 0.5).Unit * (math.random() * 4 + 3)

        TweenService:Create(v16, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 1,
            CFrame = v16.CFrame + v20
        }):Play()
        task.delay(0.55, function() -- line: 242
            -- upvalues: v16 (copy)
            v16:Destroy()
        end)
    end
end

function t1.BindPlatforms(p33, p34) -- line: 250
    -- upvalues: Players (copy), snapshot (copy), soundAt (copy)
    local Stage1_Platforms = p34:FindFirstChild("Stage1_Platforms")
    local Hazards = Stage1_Platforms and Stage1_Platforms:FindFirstChild("Hazards")

    if Hazards then
        for _, child in ipairs(Hazards:GetChildren()) do
            local v21 = child:IsA("Model") and child:FindFirstChild("Top")

            if v21 and v21:IsA("BasePart") then
                local t4 = {
                    Phase = "Idle",
                    Since = 0,
                    Shot = snapshot(child),
                    Top = v21
                }

                p33.HazardShots[child] = t4.Shot
                table.insert(p33.Platforms, t4)
                table.insert(p33.HazardConnections, v21.Touched:Connect(function(p35) -- line: 261
                    -- upvalues: v21 (copy), t4 (copy), Players (copy), soundAt (copy)
                    if t4.Phase == "Idle" then
                        local Character = Players.LocalPlayer.Character

                        if Character ~= nil and p35:IsDescendantOf(Character) then
                            t4.Phase = "Cracking"
                            t4.Since = os.clock()
                            t4.Crackle = soundAt("CaveIceCrackle", v21, 1, 0.92 + math.random() * 0.16, math.random() * 40)
                        end
                    end
                end))
            end
        end
    end
end

function t1.BurstPlatform(_, p37, p38) -- line: 275
    -- upvalues: TweenService (copy)
    local Position = p38.Position

    for _, v23 in ipairs(p37.Parts) do
        local Part = v23.Part
        local v24 = Part.Position - Position
        local v25 = Vector3.new(v24.X, 0, v24.Z)

        if v25.Magnitude < 0.3 then
            v25 = Vector3.new(math.random() - 0.5, 0, math.random() - 0.5)
        end

        local v28 = math.random() * 0.4 + 0.9
        local v30 = Vector3.new(0, -(math.random() * 10 + 18), 0)
        local v31 = CFrame.new(Part.Position + v25.Unit * (math.random() * 3 + 3) + v30) * Part.CFrame.Rotation * CFrame.Angles(math.random() * 5, math.random() * 5, math.random() * 5)
        local tween = TweenService:Create(Part, TweenInfo.new(v28, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Transparency = 1,
            CFrame = v31
        })

        table.insert(p37.Tweens, tween)
        tween:Play()
    end
end

function t1.StepPlatforms(p39, p40) -- line: 293
    -- upvalues: v1 (copy), tint (copy), restore (copy), soundAt (copy), fadeAway (copy)
    local Hazards = p39.Config.CaveConfig.Hazards

    for _, v32 in ipairs(p39.Platforms) do
        local Shot = v32.Shot
        local v33 = p40 - v32.Since

        if v32.Phase == "Cracking" then
            if Hazards.PlatformBreak <= v33 then
                v32.Phase = "Gone"
                v32.Since = p40
                Shot.Model:PivotTo(Shot.Pivot)

                for _, v34 in ipairs(Shot.Parts) do
                    v34.Part.CanCollide = false
                end

                fadeAway(v32.Crackle)
                v32.Crackle = nil
                soundAt("CaveIceShatter", v32.Top.Position, 1, 0.92 + math.random() * 0.16)
                p39:SnowPuff(v32.Top.Position, 12)
                p39:BurstPlatform(Shot, v32.Top)
            else
                local v35 = v33 / Hazards.PlatformBreak

                tint(Shot, v1, (math.min(v35 * 1.2, 1)))

                local Model, Pivot = Shot.Model, Shot.Pivot
                local v37 = 0.14 * (0.3 + v35)

                Model:PivotTo(Pivot * CFrame.new((math.random() - 0.5) * 2 * v37, 0, (math.random() - 0.5) * 2 * v37))
            end
        elseif v32.Phase == "Gone" and Hazards.PlatformRespawn <= v33 then
            restore(Shot)
            v32.Phase = "Idle"
        end
    end
end

function t1.BindIcicles(p41, p42) -- line: 323
    -- upvalues: v2 (copy), snapshot (copy)
    local Stage2_IcicleRun = p42:FindFirstChild("Stage2_IcicleRun")
    local Hazards = Stage2_IcicleRun and Stage2_IcicleRun:FindFirstChild("Hazards")
    local v38 = p42:FindFirstChild("Stage2_IcicleRun") and p42.Stage2_IcicleRun:FindFirstChild("Shell")

    if Hazards and v38 then
        local v39 = RaycastParams.new()

        v39.FilterType = Enum.RaycastFilterType.Include
        v39.FilterDescendantsInstances = { v38 }

        local IcicleRadius = p41.Config.CaveConfig.Hazards.IcicleRadius

        for _, child in ipairs(Hazards:GetChildren()) do
            local Spike = child:FindFirstChild("Spike")
            local Tip = Spike and Spike:FindFirstChild("Tip")
            local v40 = tonumber(string.match(child.Name, "%d+"))

            if Spike and Spike:IsA("Model") and Tip and Tip:IsA("BasePart") and v40 then
                local v41 = Tip.Position.Y - Tip.Size.Y / 2
                local v42 = workspace:Raycast(Tip.Position, Vector3.new(0, -60, 0), v39)
                local v44 = (if v42 then v42.Position.Y else v41 - 10) + (tonumber(string.match(child.Name, "_(%d+)$")) or 0) * 0.015
                local BoundingBox, BoundingBox2 = Spike:GetBoundingBox()
                local v47 = p41:FXPart("IcicleShadow", Vector3.new(0.2, IcicleRadius * 2, IcicleRadius * 2), CFrame.new(Tip.Position.X, v44 + 0.12, Tip.Position.Z) * CFrame.Angles(0, 0, 1.5707963267948966), v2)

                v47.Shape = Enum.PartType.Cylinder
                v47.Material = Enum.Material.SmoothPlastic
                v47.Transparency = 1

                local t5 = {
                    Shot = snapshot(Spike),
                    Index = v40,
                    X = Tip.Position.X,
                    Z = Tip.Position.Z,
                    Floor = v44,
                    TipBottom = v41,
                    Drop = v41 - v44,
                    Shadow = v47,
                    Roof = BoundingBox.Position.Y + BoundingBox2.Y / 2
                }

                p41.HazardShots[Spike] = t5.Shot
                table.insert(p41.Icicles, t5)
            end
        end
    end
end

function t1.RowCue(p43, p44, p45, p46, p47) -- line: 368
    local v48 = p43.IcicleRows[p44.Index]

    if not v48 then
        v48 = {}
        p43.IcicleRows[p44.Index] = v48
    end

    if v48[p46] == p45 then
        return false
    end

    v48[p46] = p45

    if not p47 or Vector2.new(p47.Position.X - p44.X, p47.Position.Z - p44.Z).Magnitude >= 16 then
        return false
    end

    local elapsed = os.clock()

    if elapsed - (p43.IcicleLast[p46] or 0) < 0.8 then
        return false
    end

    p43.IcicleLast[p46] = elapsed

    return true
end

function t1.IcicleWarn(p48, p49, p50, p51) -- line: 390
    -- upvalues: soundAt (copy), fadeAway (copy)
    if p51 and Vector2.new(p51.Position.X - p49.X, p51.Position.Z - p49.Z).Magnitude < 20 then
        p48:SnowPuff(Vector3.new(p49.X, p49.Roof - 0.3, p49.Z), 5, true)
    end

    if p48:RowCue(p49, p50, "Warn", p51) then
        local v50 = p48.IcicleRows[p49.Index]

        fadeAway(v50.Crackle)
        v50.Crackle = soundAt("CaveIceCrackle", Vector3.new(p49.X, p49.Roof - 1, p49.Z), 0.65, (0.92 + math.random() * 0.16) * 1.2, math.random() * 40)
    end
end

function t1.IcicleSmash(p52, p53, p54, p55) -- line: 401
    -- upvalues: soundAt (copy), fadeAway (copy)
    local v52 = p52.IcicleRows[p53.Index]

    if v52 then
        fadeAway(v52.Crackle)
        v52.Crackle = nil
    end

    if not p52:RowCue(p53, p54, "Smash", p55) then
        return
    end

    soundAt("CaveIceShatter", Vector3.new(p53.X, p53.Floor + 0.6, p53.Z), 0.65, (0.92 + math.random() * 0.16) * 1.08)
end

function t1.StepIcicles(p56, p57) -- line: 414
    -- upvalues: Players (copy), v4 (copy), fade (copy), restore (copy)
    local Hazards = p56.Config.CaveConfig.Hazards
    local v54 = Hazards.IcicleCycle - Hazards.IcicleRegrow - Hazards.IcicleGone - Hazards.IcicleFall
    local v55 = v54 - Hazards.IcicleShake
    local v56 = v54 + Hazards.IcicleFall
    local v57 = v56 + Hazards.IcicleGone
    local Character = Players.LocalPlayer.Character
    local v58 = Character

    if Character then
        v58 = Character:FindFirstChildOfClass("Humanoid")
        Character = Character:FindFirstChild("HumanoidRootPart")
    end

    if not (v58 and Character and Character:IsA("BasePart") and v58.Health > 0) then
        v58 = nil
        Character = nil
    end

    for _, v59 in ipairs(p56.Icicles) do
        local Shot = v59.Shot
        local v60 = p57 - (v59.Index - 1) * Hazards.IcicleStagger
        local v62 = math.floor(v60 / Hazards.IcicleCycle)
        local v63 = v60 - v62 * Hazards.IcicleCycle

        if v63 < v55 then
            if v59.Phase ~= "Hang" then
                v59.Phase = "Hang"
                restore(Shot)
                v59.Shadow.Transparency = 1
            end
        elseif v63 < v54 then
            if v59.Phase ~= "Shake" then
                p56:IcicleWarn(v59, v62, Character)
            end

            v59.Phase = "Shake"

            local v64 = (v63 - v55) / Hazards.IcicleShake
            local Model, Pivot = Shot.Model, Shot.Pivot
            local v65 = 0.14 * v64

            Model:PivotTo(Pivot * CFrame.new((math.random() - 0.5) * 2 * v65, 0, (math.random() - 0.5) * 2 * v65))
            v59.Shadow.Transparency = 1 - 0.5 * v64
        elseif v63 < v56 then
            v59.Phase = "Fall"

            local v66 = (v63 - v54) / Hazards.IcicleFall
            local v67 = v59.Drop * v66 * v66

            Shot.Model:PivotTo(Shot.Pivot - Vector3.new(0, v67, 0))
            v59.Shadow.Transparency = 0.5

            if v58 and Character and v59.HitCycle ~= v62 then
                local v68 = v59.TipBottom - v67

                if Vector2.new(Character.Position.X - v59.X, Character.Position.Z - v59.Z).Magnitude < Hazards.IcicleRadius and v68 < Character.Position.Y + 2.6 and Character.Position.Y - 3.2 < v68 then
                    v59.HitCycle = v62
                    v58:TakeDamage(Hazards.IcicleDamage)
                end
            end
        elseif v63 < v57 then
            if v59.Phase ~= "Gone" then
                v59.Phase = "Gone"
                fade(Shot, 1)
                v59.Shadow.Transparency = 1
                p56:Shatter(Vector3.new(v59.X, v59.Floor + 0.6, v59.Z), v4, 6)
                p56:IcicleSmash(v59, v62, Character)
            end
        else
            if v59.Phase ~= "Regrow" then
                v59.Phase = "Regrow"
                Shot.Model:PivotTo(Shot.Pivot)
            end

            fade(Shot, 1 - (v63 - v57) / Hazards.IcicleRegrow)
        end
    end
end

function t1.BindBridge(p58, p59) -- line: 474
    -- upvalues: Players (copy), snapshot (copy)
    local Stage3_Bridge = p59:FindFirstChild("Stage3_Bridge")
    local Hazards = Stage3_Bridge and Stage3_Bridge:FindFirstChild("Hazards")

    if Hazards then
        for _, child in ipairs(Hazards:GetChildren()) do
            local v70 = child:IsA("Model") and string.match(child.Name, "^Section_(%d+)$")

            if v70 then
                local t6 = {
                    Shot = snapshot(child),
                    Index = tonumber(v70),
                    Tilt = math.random() < 0.5 and -1 or 1
                }

                p58.HazardShots[child] = t6.Shot
                p58.Sections[t6.Index] = t6

                for _, descendant in ipairs(child:GetDescendants()) do
                    if descendant:IsA("BasePart") and descendant.Name == "Plank" and descendant.CanCollide then
                        table.insert(p58.HazardConnections, descendant.Touched:Connect(function(p60) -- line: 488
                            -- upvalues: p58 (copy), t6 (copy), Players (copy)
                            local Character = Players.LocalPlayer.Character

                            if Character ~= nil and p60:IsDescendantOf(Character) then
                                p58:ReachSection(t6.Index)
                            end
                        end))
                    end
                end
            end
        end
    end
end

function t1.ReachSection(p61, p62) -- line: 500
    -- upvalues: soundAt (copy)
    if p62 <= p61.BridgeReached then
        return
    end

    local v72 = os.clock() + p61.Config.CaveConfig.Hazards.BridgeDelay
    local v73 = p62 - 1
    local v74

    for i = 1, v73 do
        local v75 = p61.Sections[i]

        if v75 and not v75.FallAt then
            v74 = v75
            v75.FallAt = v72
        end
    end

    if v74 then
        soundAt("U9WoodCreak", v74.Shot.Pivot.Position, 4, 0.92 + math.random() * 0.16)
    end

    p61.BridgeReached = p62
end

function t1.StepBridge(p63, p64) -- line: 520
    -- upvalues: fade (copy), soundAt (copy)
    for _, v76 in pairs(p63.Sections) do
        if v76.FallAt and not v76.Done then
            local Shot = v76.Shot

            if p64 < v76.FallAt then
                Shot.Model:PivotTo(Shot.Pivot * CFrame.new((math.random() - 0.5) * 2 * 0.14, 0, (math.random() - 0.5) * 2 * 0.14))
            else
                if not v76.Dropped then
                    v76.Dropped = true

                    for _, v77 in ipairs(Shot.Parts) do
                        v77.Part.CanCollide = false
                    end

                    soundAt("U9WoodCrack", Shot.Pivot.Position, 0.9, 0.92 + math.random() * 0.16)
                    p63:SnowPuff(Shot.Pivot.Position, 6)
                end

                local v79 = math.min((p64 - v76.FallAt) / 1.4, 1)

                Shot.Model:PivotTo(Shot.Pivot * CFrame.new(0, v79 * -55 * v79, 0) * CFrame.Angles(v79 * 0.5 * v76.Tilt, 0, v79 * 0.4))
                fade(Shot, (math.max(0, (v79 - 0.5) * 2)))
                v76.Done = v79 >= 1
            end
        end
    end
end

function t1.BindSnowballs(p65, p66) -- line: 544
    local Stage4_SnowballSlope = p66:FindFirstChild("Stage4_SnowballSlope")
    local Hazards = Stage4_SnowballSlope and Stage4_SnowballSlope:FindFirstChild("Hazards")
    local Stage4_SnowballSlope2 = p66:FindFirstChild("Stage4_SnowballSlope")

    Stage4_SnowballSlope2 = Stage4_SnowballSlope2 and Stage4_SnowballSlope2:FindFirstChild("Shell") and Stage4_SnowballSlope2.Shell:FindFirstChild("Structure")

    if Hazards then
        local SnowballEnd = Hazards:FindFirstChild("SnowballEnd")

        if Stage4_SnowballSlope2 and SnowballEnd then
            for i = 1, 9 do
                local v81 = Hazards:FindFirstChild("Chute" .. i)
                local Launch = v81 and v81:FindFirstChild("Launch")

                if Launch and Launch:IsA("BasePart") then
                    table.insert(p65.Chutes, Launch.Position)
                end
            end

            if #p65.Chutes ~= 0 then
                local v82 = RaycastParams.new()

                v82.FilterType = Enum.RaycastFilterType.Include
                v82.FilterDescendantsInstances = { Stage4_SnowballSlope2 }

                local v83 = p65.Chutes[1]
                local Position = SnowballEnd.Position
                local v84 = v83.X - 2
                local v85 = Position.X + 4
                local v86 = workspace:Raycast(Vector3.new(v84, v83.Y, v83.Z), Vector3.new(0, -80, 0), v82)
                local v87 = workspace:Raycast(Vector3.new(v85, v83.Y, v83.Z), Vector3.new(0, -80, 0), v82)

                if not v86 or not v87 then
                    table.clear(p65.Chutes)
                else
                    local Y = v86.Position.Y
                    local v88 = (v86.Position.Y - v87.Position.Y) / (v84 - v85)

                    p65.BallGround = function(p67) -- line: 575
                        -- upvalues: v84 (copy), Y (copy), v88 (copy)
                        return Y + (p67 - v84) * v88
                    end

                    p65.BallEndX = Position.X
                end
            end
        end
    end
end

function t1.Fired(p68, p69) -- line: 582
    local v89 = p68.BallSlots[p69]

    if v89 then
        return v89
    end

    local Hazards = p68.Config.CaveConfig.Hazards
    local v90 = Random.new(p69)
    local v91 = #p68.Chutes
    local v92 = v90:NextInteger(1, v91)
    local t7 = {
        v92
    }

    if v91 > 1 and v90:NextNumber() < Hazards.SnowballDoubleChance then
        local v93 = v90:NextInteger(1, v91 - 1)

        if v92 <= v93 then
            v93 += 1
        end

        table.insert(t7, v93)
    end

    p68.BallSlots[p69] = t7

    return t7
end

function t1.StepSnowballs(p70, p71) -- line: 604
    -- upvalues: Players (copy), FXSprites (copy), v3 (copy), soundAt (copy)
    if #p70.Chutes == 0 or not p70.BallGround then
        return
    end

    local Hazards = p70.Config.CaveConfig.Hazards
    local v94 = Hazards.SnowballSize / 2
    local n1 = 0

    for _, v95 in ipairs(p70.Chutes) do
        n1 = math.max(n1, Hazards.SnowballDrop + (v95.X - p70.BallEndX) / Hazards.SnowballSpeed)
    end

    local v98 = math.floor((p71 - n1) / Hazards.SnowballInterval)
    local v100 = math.floor(p71 / Hazards.SnowballInterval)
    local Character = Players.LocalPlayer.Character
    local v101 = Character

    if Character then
        v101 = Character:FindFirstChildOfClass("Humanoid")
        Character = Character:FindFirstChild("HumanoidRootPart")
    end

    if not (v101 and Character and Character:IsA("BasePart") and v101.Health > 0) then
        v101 = nil
        Character = nil
    end

    local t8 = {}

    for i = v98, v100 do
        for _, v102 in ipairs(p70:Fired(i)) do
            local v103 = p70.Chutes[v102]
            local v104 = p71 - i * Hazards.SnowballInterval
            local v105 = Hazards.SnowballDrop + (v103.X - p70.BallEndX) / Hazards.SnowballSpeed

            if v104 >= 0 and v104 < v105 then
                local v106 = i * 10 + v102

                t8[v106] = true

                local v107 = p70.Balls[v106]

                if not v107 then
                    local v108 = p70:FXPart("Snowball", Vector3.new(1, 1, 1) * Hazards.SnowballSize, CFrame.new(v103), v3)

                    v108.Shape = Enum.PartType.Ball
                    v107 = {
                        Part = v108
                    }
                    p70.Balls[v106] = v107
                end

                local v109, v110, v111

                if v104 < Hazards.SnowballDrop then
                    local v112 = v104 / Hazards.SnowballDrop

                    v109 = v103.X
                    v110 = v103.Y + (p70.BallGround(v109) + v94 - v103.Y) * v112 * v112
                    v111 = 0
                else
                    if not v107.Landed then
                        v107.Landed = true

                        local v114 = Vector3.new(v103.X, p70.BallGround(v103.X) + 0.5, v103.Z)

                        p70:Shatter(v114, v3, 4)

                        if Character ~= nil then
                            v107.Heard = (Character.Position - v114).Magnitude < 130
                        else
                            v107.Heard = false
                        end
                    end

                    if v107.Heard and not v107.Rolling then
                        v107.Rolling = true
                        soundAt("CaveSnowThud", Vector3.new(v103.X, p70.BallGround(v103.X) + 0.5, v103.Z), 1, 0.92 + math.random() * 0.16)
                        soundAt("CaveSnowballRoll", v107.Part, 1, (0.92 + math.random() * 0.16) * 1.35, math.random() * 40)

                        local ParticleEmitter = Instance.new("ParticleEmitter")

                        ParticleEmitter.Texture = FXSprites.Smoke
                        ParticleEmitter.Color = ColorSequence.new(v3)
                        ParticleEmitter.LightEmission = 0
                        ParticleEmitter.LightInfluence = 0.7
                        ParticleEmitter.Rate = 18
                        ParticleEmitter.EmissionDirection = Enum.NormalId.Top
                        ParticleEmitter.SpreadAngle = Vector2.new(40, 40)
                        ParticleEmitter.Speed = NumberRange.new(1.5, 3.5)
                        ParticleEmitter.Drag = 2
                        ParticleEmitter.Acceleration = Vector3.new(0, -4, 0)
                        ParticleEmitter.Lifetime = NumberRange.new(0.5, 0.9)
                        ParticleEmitter.Rotation = NumberRange.new(0, 360)
                        ParticleEmitter.Size = NumberSequence.new(0.6, 1.4)
                        ParticleEmitter.Transparency = NumberSequence.new(0.4, 1)
                        ParticleEmitter.Parent = v107.Part
                    end

                    local v117 = (v104 - Hazards.SnowballDrop) * Hazards.SnowballSpeed

                    v109 = v103.X - v117
                    v110 = p70.BallGround(v109) + v94
                    v111 = v117 / v94
                end

                local v118 = Vector3.new(v109, v110, v103.Z)

                v107.Part.CFrame = CFrame.new(v118) * CFrame.Angles(0, 0, v111)
                v107.Last = v118

                if v101 and Character and not v107.Hit and (Character.Position - v118).Magnitude < v94 + 1.6 then
                    v107.Hit = true
                    soundAt("CaveSnowBurst", v118, 0.8, 0.92 + math.random() * 0.16)
                    v101:TakeDamage(Hazards.SnowballDamage)
                    Character.AssemblyLinearVelocity = Vector3.new(-Hazards.SnowballKnock, Hazards.SnowballKnock * 0.5, 0)
                end
            end
        end
    end

    for v121, v122 in pairs(p70.Balls) do
        if not t8[v121] then
            if v122.Last then
                p70:Shatter(v122.Last, v3, 7)

                if v122.Heard then
                    soundAt("CaveSnowBurst", v122.Last, 1, 0.92 + math.random() * 0.16)
                end
            end

            v122.Part:Destroy()
            p70.Balls[v121] = nil
        end
    end

    for v123 in pairs(p70.BallSlots) do
        if v123 < v98 then
            p70.BallSlots[v123] = nil
        end
    end
end

function t1.BindKillZones(p72, p73) -- line: 707
    -- upvalues: Players (copy)
    for _, descendant in ipairs(p73:GetDescendants()) do
        if descendant.Name == "KillZone" and descendant:IsA("BasePart") then
            table.insert(p72.HazardConnections, descendant.Touched:Connect(function(p74) -- line: 710
                -- upvalues: Players (copy)
                local Character = Players.LocalPlayer.Character

                if Character == nil or not p74:IsDescendantOf(Character) then
                    return
                end

                local Character2 = Players.LocalPlayer.Character
                local v125 = Character2

                if Character2 then
                    v125 = Character2:FindFirstChildOfClass("Humanoid")
                    Character2 = Character2:FindFirstChild("HumanoidRootPart")
                end

                if not (v125 and Character2 and Character2:IsA("BasePart") and v125.Health > 0) then
                    v125 = nil
                end

                if v125 then
                    v125.Health = 0
                end
            end))
        end
    end
end

function t1.ResetRun(p75) -- line: 726
    -- upvalues: restore (copy), fadeAway (copy)
    for _, v126 in ipairs(p75.Platforms) do
        restore(v126.Shot)
        v126.Phase = "Idle"
        fadeAway(v126.Crackle)
        v126.Crackle = nil
    end

    for _, v127 in pairs(p75.Sections) do
        restore(v127.Shot)
        v127.FallAt = nil
        v127.Dropped = nil
        v127.Done = nil
    end

    p75.BridgeReached = 0
end

function t1.Bind(p76, p77) -- line: 740
    -- upvalues: Time (copy), Players (copy), RunService (copy)
    p76:Unbind()
    p76.HazardConnections = {}
    p76.HazardShots = {}
    p76.Platforms = {}
    p76.Icicles = {}
    p76.Sections = {}
    p76.Chutes = {}
    p76.Balls = {}
    p76.BallSlots = {}
    p76.IcicleRows = {}
    p76.IcicleLast = {}
    p76.BridgeReached = 0

    local Folder = Instance.new("Folder")

    Folder.Name = "CaveHazardFX"
    Folder.Parent = workspace
    p76.HazardFX = Folder
    p76:BindPlatforms(p77)
    p76:BindIcicles(p77)
    p76:BindBridge(p77)
    p76:BindSnowballs(p77)
    p76:BindKillZones(p77)
    table.insert(p76.HazardConnections, Players.LocalPlayer.CharacterAdded:Connect(function() -- line: 764
        -- upvalues: p76 (copy)
        p76:ResetRun()
    end))
    table.insert(p76.HazardConnections, RunService.Heartbeat:Connect(function() -- line: 767
        -- upvalues: p76 (copy), Time (copy)
        local elapsed = os.clock()
        local v130 = Time.Now(true)

        p76:StepPlatforms(elapsed)
        p76:StepBridge(elapsed)
        p76:StepIcicles(v130)
        p76:StepSnowballs(v130)
    end))
end

function t1.Unbind(p78) -- line: 777
    -- upvalues: restore (copy)
    for _, v131 in ipairs(rawget(p78, "HazardConnections") or {}) do
        v131:Disconnect()
    end

    p78.HazardConnections = {}

    for _, v132 in ipairs(rawget(p78, "Platforms") or {}) do
        if v132.Crackle then
            v132.Crackle:Destroy()
            v132.Crackle = nil
        end
    end

    for _, v133 in pairs(rawget(p78, "IcicleRows") or {}) do
        if v133.Crackle then
            v133.Crackle:Destroy()
        end
    end

    p78.IcicleRows = {}

    for _, v134 in pairs(rawget(p78, "HazardShots") or {}) do
        restore(v134)
    end

    p78.HazardShots = {}

    local HazardFX = rawget(p78, "HazardFX")

    if HazardFX then
        HazardFX:Destroy()
        p78.HazardFX = nil
    end

    local t9 = {}
    local t10 = {}
    local t11 = {}
    local t12 = {}
    local t13 = {}

    p78.Platforms = {}
    p78.Icicles = t9
    p78.Sections = t10
    p78.Chutes = t11
    p78.Balls = t12
    p78.BallSlots = t13
    p78.BallGround = nil
end

return t1
