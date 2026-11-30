-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Smoothstep = require(game:GetService("ReplicatedStorage").Shared.Modules.Math.Smoothstep)
local v1 = Color3.fromRGB(255, 70, 20)
local v2 = Color3.fromRGB(255, 150, 50)
local v3 = Color3.fromRGB(255, 225, 150)
local v4 = Color3.fromRGB(46, 44, 48)
local v5 = Color3.fromRGB(226, 89, 18)
local v6 = CFrame.Angles(0, 0, 1.5707963267948966)
local t1 = {
    1, 5, 9, 2, 6, 10, 3, 7,
    11, 4, 8
}
local t2 = {}

local function alive() -- line: 47
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local v7 = Character

    if Character then
        v7 = Character:FindFirstChildOfClass("Humanoid")
        Character = Character:FindFirstChild("HumanoidRootPart")
    end

    if v7 and Character and Character:IsA("BasePart") and v7.Health > 0 then
        return v7, Character
    end

    return nil, nil
end

local function isLocalBody(p1) -- line: 58
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    return Character ~= nil and p1.Parent == Character
end

local function jitter(p2) -- line: 63
    return CFrame.new((math.random() - 0.5) * 2 * p2, 0, (math.random() - 0.5) * 2 * p2)
end

local function halfHeight(p3) -- line: 68
    local CFrame = p3.CFrame
    local v8 = p3.Size / 2

    return math.abs(CFrame.RightVector.Y) * v8.X + math.abs(CFrame.UpVector.Y) * v8.Y + math.abs(CFrame.LookVector.Y) * v8.Z
end

local function snapshot(p4) -- line: 74
    local t3 = {}

    for _, v11 in ipairs(p4) do
        table.insert(t3, {
            Part = v11,
            CFrame = v11.CFrame,
            Size = v11.Size,
            Color = v11.Color,
            Transparency = v11.Transparency,
            CanCollide = v11.CanCollide,
            Material = v11.Material,
            MaterialVariant = v11.MaterialVariant
        })
    end

    return {
        Parts = t3,
        Tweens = {}
    }
end

local function restore(p5) -- line: 91
    for _, v12 in ipairs(p5.Tweens) do
        v12:Cancel()
    end

    table.clear(p5.Tweens)

    for _, v13 in ipairs(p5.Parts) do
        local Part = v13.Part

        Part.CFrame = v13.CFrame
        Part.Size = v13.Size
        Part.Color = v13.Color
        Part.Transparency = v13.Transparency
        Part.CanCollide = v13.CanCollide
        Part.Material = v13.Material
        Part.MaterialVariant = v13.MaterialVariant
        Part.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
    end
end

local function tint(p6, p7, p8) -- line: 109
    for _, v14 in ipairs(p6.Parts) do
        v14.Part.Color = v14.Color:Lerp(p7, p8)
    end
end

local function emitter(p9, p10) -- line: 115
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.LightEmission = 1
    ParticleEmitter.Rate = 0

    for v15, v16 in pairs(p10) do
        ParticleEmitter[v15] = v16
    end

    ParticleEmitter.Parent = p9

    return ParticleEmitter
end

local function embers(p11, p12) -- line: 127
    local t5 = {
        Name = "Embers",
        Acceleration = Vector3.new(0, 4, 0),
        Rate = p12 or 0,
        Lifetime = NumberRange.new(0.6, 1.2),
        Speed = NumberRange.new(4, 9),
        SpreadAngle = Vector2.new(25, 25),
        EmissionDirection = Enum.NormalId.Top,
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.35),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Color = ColorSequence.new(Color3.fromRGB(255, 200, 90), Color3.fromRGB(255, 60, 10)),
        Transparency = NumberSequence.new(0.1, 1)
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.LightEmission = 1
    ParticleEmitter.Rate = 0

    for v17, v18 in pairs(t5) do
        ParticleEmitter[v17] = v18
    end

    ParticleEmitter.Parent = p11

    return ParticleEmitter
end

local function smoke(p13, p14) -- line: 142
    local t6 = {
        Name = "Smoke",
        LightEmission = 0,
        Rate = p14 or 0,
        Lifetime = NumberRange.new(1, 1.6),
        Speed = NumberRange.new(3, 6),
        SpreadAngle = Vector2.new(15, 15),
        EmissionDirection = Enum.NormalId.Top,
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1.2),
            NumberSequenceKeypoint.new(1, 3.5)
        }),
        Color = ColorSequence.new(Color3.fromRGB(90, 80, 76)),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.5),
            NumberSequenceKeypoint.new(1, 1)
        })
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.LightEmission = 1
    ParticleEmitter.Rate = 0

    for v19, v20 in pairs(t6) do
        ParticleEmitter[v19] = v20
    end

    ParticleEmitter.Parent = p13

    return ParticleEmitter
end

function t2.HazPart(p15, p16, p17, p18, p19, p20) -- line: 159
    local Part = Instance.new("Part")

    Part.Name = p16
    Part.Size = p17
    Part.CFrame = p18
    Part.Color = p19
    Part.Material = p20 or Enum.Material.Neon
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.CastShadow = false
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.Parent = p15.HazardFX

    return Part
end

function t2.HazLava(_, p22, p23) -- line: 178
    -- upvalues: v5 (copy)
    p22.Material = Enum.Material.SmoothPlastic
    p22.Color = v5

    for _, v21 in ipairs(p23) do
        local Texture = Instance.new("Texture")

        Texture.Texture = "rbxassetid://107043091666878"
        Texture.Face = v21
        Texture.StudsPerTileU = 8
        Texture.StudsPerTileV = 8
        Texture.Color3 = Color3.fromRGB(255, 149, 46)
        Texture.Transparency = 0.65
        Texture.Parent = p22
    end
end

function t2.HazSound(p24, p25, p26) -- line: 193
    -- upvalues: Players (copy)
    if p26 then
        local Character = Players.LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        if not (Humanoid and HumanoidRootPart and HumanoidRootPart:IsA("BasePart") and Humanoid.Health > 0) then
            HumanoidRootPart = nil
        end

        if not HumanoidRootPart or (HumanoidRootPart.Position - p26).Magnitude > 45 then
            return
        end
    end

    local function v22() -- line: 200
        -- upvalues: p24 (copy), p25 (copy)
        p24.Modules.Sound.Play(p25)
    end

    pcall(v22)
end

function t2.Hurt(p27, p28, p29, p30) -- line: 205
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local v23 = Character

    if Character then
        v23 = Character:FindFirstChildOfClass("Humanoid")
        Character = Character:FindFirstChild("HumanoidRootPart")
    end

    if not (v23 and Character and Character:IsA("BasePart") and v23.Health > 0) then
        v23 = nil
        Character = nil
    end

    if v23 and Character then
        local elapsed = os.clock()

        if not (elapsed - (p27.HazardHits[p28] or (-1e999)) < 0.8) then
            p27.HazardHits[p28] = elapsed
            v23:TakeDamage(p29)

            if p30 then
                v23:ChangeState(Enum.HumanoidStateType.Freefall)
                Character.AssemblyLinearVelocity = p30
            end
        end
    end
end

function t2.Kill(_) -- line: 223
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local v24 = Character

    if Character then
        v24 = Character:FindFirstChildOfClass("Humanoid")
        Character = Character:FindFirstChild("HumanoidRootPart")
    end

    if not (v24 and Character and Character:IsA("BasePart") and v24.Health > 0) then
        v24 = nil
    end

    if v24 then
        v24.Health = 0
    end
end

function t2.Explode(p32, p33) -- line: 230
    -- upvalues: TweenService (copy), v1 (copy), v2 (copy), embers (copy)
    local v25 = p32:HazPart("Burst", Vector3.new(0.2, 0.2, 0.2), CFrame.new(p33), v1)

    v25.Transparency = 1

    local v26 = embers(v25)

    v26.Speed = NumberRange.new(12, 24)
    v26.SpreadAngle = Vector2.new(180, 180)
    v26.Lifetime = NumberRange.new(0.4, 0.9)
    v26:Emit(40)

    local v27 = p32:HazPart("Flash", Vector3.new(1, 1, 1), CFrame.new(p33), v2)

    v27.Shape = Enum.PartType.Ball
    TweenService:Create(v27, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = Vector3.new(8, 8, 8),
        Transparency = 1
    }):Play()
    task.delay(1.2, function() -- line: 241
        -- upvalues: v25 (copy), v27 (copy)
        v25:Destroy()
        v27:Destroy()
    end)
end

function t2.BindStage1(p34, p35) -- line: 249
    -- upvalues: Players (copy), v2 (copy), v5 (copy), snapshot (copy), embers (copy)
    local Stage1_LavaLake = p35:FindFirstChild("Stage1_LavaLake")

    if not Stage1_LavaLake then
        return
    end

    local t7 = {}

    for _, child in ipairs(Stage1_LavaLake:GetChildren()) do
        if child:IsA("BasePart") then
            if child.Name:match("^Collapse_%d+$") then
                local t8 = {
                    Phase = "Idle",
                    Since = 0,
                    Part = child,
                    Shot = snapshot({ child })
                }

                table.insert(p34.HazCollapse, t8)
                table.insert(p34.HazardShots, t8.Shot)
                table.insert(p34.HazardConnections, child.Touched:Connect(function(p36) -- line: 263
                    -- upvalues: p34 (copy), t8 (copy), Players (copy)
                    if t8.Phase == "Idle" then
                        local Character = Players.LocalPlayer.Character

                        if Character ~= nil and p36.Parent == Character then
                            t8.Phase = "Cracking"
                            t8.Since = os.clock()
                            p34:HazSound("U9RockCrack")
                        end
                    end
                end))
            elseif child.Name:match("^Tide_%d+$") then
                table.insert(t7, child)
            end
        end
    end

    table.sort(t7, function(p37, p38) -- line: 274
        return p37.Name < p38.Name
    end)

    for _, v29 in ipairs(t7) do
        local Y = v29.Position.Y
        local CFrame = v29.CFrame
        local v30 = v29.Size / 2
        local v33 = Y + (math.abs(CFrame.RightVector.Y) * v30.X + math.abs(CFrame.UpVector.Y) * v30.Y + math.abs(CFrame.LookVector.Y) * v30.Z)
        local v34 = v29.CFrame.Rotation + Vector3.new(v29.Position.X, 0, v29.Position.Z)
        local v38 = p34:HazPart("Flood", Vector3.new(v29.Size.X + 0.6, 0.2, v29.Size.Z + 0.6), v34 + Vector3.new(0, p34.HazLavaY, 0), v5)

        p34:HazLava(v38, {
            Enum.NormalId.Top,
            Enum.NormalId.Front,
            Enum.NormalId.Back,
            Enum.NormalId.Left,
            Enum.NormalId.Right
        })
        v38.Transparency = 1

        local v41 = p34:HazPart("TideBubbles", Vector3.new(v29.Size.X, 0.3, v29.Size.Z), v34 + Vector3.new(0, v33 + 0.2, 0), v2)

        v41.Transparency = 1

        local t9 = {
            Part = v29,
            Shot = snapshot({ v29 }),
            Flood = v38,
            Yaw = v34,
            Top = v33,
            Floor = p34.HazLavaY - 0.3,
            Bubbles = embers(v41)
        }

        table.insert(p34.HazTides, t9)
        table.insert(p34.HazardShots, t9.Shot)
    end
end

function t2.StepCollapse(p39, p40) -- line: 299
    -- upvalues: TweenService (copy), v1 (copy), restore (copy), tint (copy)
    local Hazards = p39.Config.VolcanoConfig.Hazards

    for _, v42 in ipairs(p39.HazCollapse) do
        local Part = v42.Part
        local _CFrame = v42.Shot.Parts[1].CFrame
        local v43 = p40 - v42.Since

        if v42.Phase == "Cracking" then
            if Hazards.CollapseHold <= v43 then
                v42.Phase = "Sinking"
                v42.Since = p40
                Part.CFrame = _CFrame
                Part.CanCollide = false

                local tween = TweenService:Create(Part, TweenInfo.new(Hazards.CollapseSink, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    CFrame = _CFrame - Vector3.new(0, Part.Size.Y + 1, 0)
                })

                table.insert(v42.Shot.Tweens, tween)
                tween:Play()
                p39:HazSound("Sizzle")
            else
                local v46 = v43 / Hazards.CollapseHold

                tint(v42.Shot, v1, (math.min(v46 * 1.2, 1)))

                local v48 = 0.12 * (0.3 + v46)

                Part.CFrame = _CFrame * CFrame.new((math.random() - 0.5) * 2 * v48, 0, (math.random() - 0.5) * 2 * v48)
            end
        elseif v42.Phase == "Sinking" and Hazards.CollapseSink + Hazards.CollapseBack <= v43 then
            restore(v42.Shot)
            Part.CFrame = _CFrame - Vector3.new(0, Part.Size.Y + 1, 0)

            local tween = TweenService:Create(Part, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                CFrame = _CFrame
            })

            table.insert(v42.Shot.Tweens, tween)
            tween:Play()
            v42.Phase = "Idle"
        end
    end
end

function t2.StepTides(p41, p42, p43) -- line: 333
    -- upvalues: Smoothstep (copy), v2 (copy), tint (copy)
    local Hazards = p41.Config.VolcanoConfig.Hazards
    local v50 = Hazards.TideCycle - Hazards.TideWarn - 2 * Hazards.TideRise - Hazards.TideHold

    for v51, v52 in ipairs(p41.HazTides) do
        local v53 = (p42 - (v51 - 1) * Hazards.TideStagger) % Hazards.TideCycle
        local v54, v55

        if v53 < v50 then
            v55 = 0
            v54 = 0
        elseif v53 < v50 + Hazards.TideWarn then
            v55 = 0
            v54 = (v53 - v50) / Hazards.TideWarn
        elseif v53 < v50 + Hazards.TideWarn + Hazards.TideRise then
            v55 = Smoothstep((v53 - v50 - Hazards.TideWarn) / Hazards.TideRise)
            v54 = 1
        elseif v53 < v50 + Hazards.TideWarn + Hazards.TideRise + Hazards.TideHold then
            v55 = 1
            v54 = 1
        else
            v55 = 1 - Smoothstep((v53 - v50 - Hazards.TideWarn - Hazards.TideRise - Hazards.TideHold) / Hazards.TideRise)
            v54 = v55
        end

        tint(v52.Shot, v2, v54 * 0.8)
        v52.Bubbles.Rate = v54 > 0 and v55 < 1 and 30 or 0

        local v56 = v52.Floor + (v52.Top + 0.35 - v52.Floor) * v55

        if v55 > 0.01 then
            v52.Flood.Transparency = 0
            v52.Flood.Size = Vector3.new(v52.Flood.Size.X, v56 - v52.Floor, v52.Flood.Size.Z)
            v52.Flood.CFrame = v52.Yaw + Vector3.new(0, (v52.Floor + v56) / 2, 0)
        else
            v52.Flood.Transparency = 1
        end

        if p43 and v55 >= 0.85 then
            local v59 = v52.Part.CFrame:PointToObjectSpace(p43.Position)
            local v60 = v52.Part.Size / 2

            if math.abs(v59.X) < v60.X + 0.6 and math.abs(v59.Z) < v60.Z + 0.6 and v59.Y < v60.Y + 4.5 then
                p41:Kill()
            end
        end
    end
end

local function ledgeTop(p44) -- line: 374
    local Position, CFrame = p44.Position, p44.CFrame
    local v61 = p44.Size / 2

    return Position + Vector3.new(0, math.abs(CFrame.RightVector.Y) * v61.X + math.abs(CFrame.UpVector.Y) * v61.Y + math.abs(CFrame.LookVector.Y) * v61.Z, 0)
end

function t2.BindStage2(p45, p46) -- line: 378
    -- upvalues: v2 (copy), v6 (copy), snapshot (copy), embers (copy), smoke (copy)
    local Stage2_VentWall = p46:FindFirstChild("Stage2_VentWall")

    if Stage2_VentWall then
        local Hazards = p45.Config.VolcanoConfig.Hazards

        for _, child in ipairs(Stage2_VentWall:GetChildren()) do
            local v65 = tonumber(child.Name:match("^Geyser_(%d+)$"))
            local v66 = v65

            if v65 then
                v66 = child:FindFirstChild("Pad")
                v65 = Stage2_VentWall:FindFirstChild(string.format("Walk_%02d", v65 + 1))
            end

            if v66 and v66:IsA("BasePart") and v65 and v65:IsA("BasePart") then
                local Position, _CFrame = v66.Position, v66.CFrame
                local v67 = v66.Size / 2
                local v71 = Position + Vector3.new(0, math.abs(_CFrame.RightVector.Y) * v67.X + math.abs(_CFrame.UpVector.Y) * v67.Y + math.abs(_CFrame.LookVector.Y) * v67.Z, 0)
                local v72 = p45:HazPart("GeyserColumn", Vector3.new(0.1, 3.6, 3.6), CFrame.new(v71) * v6, Color3.fromRGB(255, 120, 30))

                v72.Shape = Enum.PartType.Cylinder
                v72.Transparency = 1

                local v73 = p45:HazPart("GeyserVent", Vector3.new(3.4, 0.2, 3.4), CFrame.new(v71 + Vector3.new(0, 0.15, 0)), v2)

                v73.Transparency = 1

                local t11 = {
                    Blast = -1,
                    Launched = -1,
                    Pad = v66,
                    Shot = snapshot({ v66 }),
                    Top = v71
                }
                local Position2, _CFrame2 = v65.Position, v65.CFrame
                local v74 = v65.Size / 2

                t11.Target = Position2 + Vector3.new(0, math.abs(_CFrame2.RightVector.Y) * v74.X + math.abs(_CFrame2.UpVector.Y) * v74.Y + math.abs(_CFrame2.LookVector.Y) * v74.Z, 0) + Vector3.new(0, 3, 0)
                t11.Column = v72
                t11.Smoke = smoke(v73, 2)
                t11.Fire = embers(v73)
                t11.Offset = #p45.HazGeysers * 1.1
                table.insert(p45.HazGeysers, t11)
                table.insert(p45.HazardShots, t11.Shot)
            end

            local v78 = child.Name:match("^FireBar_%d+$") and child:FindFirstChild("Bar")

            if v78 then
                local Pillar = child:FindFirstChild("Pillar")

                if v78:IsA("BasePart") and Pillar and Pillar:IsA("BasePart") then
                    local v79 = snapshot({ v78 })

                    v78.Size = Vector3.new(Hazards.BarLength, v78.Size.Y, v78.Size.Z)

                    local t12 = {
                        Name = "Flames",
                        Rate = 60,
                        Lifetime = NumberRange.new(0.25, 0.45),
                        Speed = NumberRange.new(1, 3),
                        SpreadAngle = Vector2.new(180, 180),
                        Size = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0.9),
                            NumberSequenceKeypoint.new(1, 0)
                        }),
                        Color = ColorSequence.new(Color3.fromRGB(255, 210, 90), Color3.fromRGB(255, 60, 10)),
                        Transparency = NumberSequence.new(0.2, 1)
                    }
                    local ParticleEmitter = Instance.new("ParticleEmitter")

                    ParticleEmitter.LightEmission = 1
                    ParticleEmitter.Rate = 0

                    for v80, v81 in pairs(t12) do
                        ParticleEmitter[v80] = v81
                    end

                    ParticleEmitter.Parent = v78
                    table.insert(p45.HazCreated, ParticleEmitter)
                    table.insert(p45.HazBars, {
                        Bar = v78,
                        Shot = v79,
                        Centre = Vector3.new(Pillar.Position.X, v78.Position.Y, Pillar.Position.Z),
                        Phase = #p45.HazBars * 1.3
                    })
                    table.insert(p45.HazardShots, v79)
                end
            end

            local v82 = child.Name:match("^Lavafall_%d+$") and child:FindFirstChild("Fall")

            if v82 and v82:IsA("BasePart") then
                local t14 = {
                    Fall = v82,
                    Shot = snapshot({ v82 })
                }

                table.insert(p45.HazFalls, t14)
                table.insert(p45.HazardShots, t14.Shot)
            end
        end
    end
end

function t2.Launch(p47, p48, p49, p50) -- line: 447
    local Gravity = workspace.Gravity
    local Position = p49.Position
    local v83 = p50.Y - Position.Y
    local v84 = math.max(v83, 0) + p47.Config.VolcanoConfig.Hazards.GeyserApex
    local v86 = math.sqrt(2 * Gravity * v84)
    local v89 = v86 / Gravity + math.sqrt(2 * (v84 - v83) / Gravity)
    local v92 = Vector3.new(p50.X - Position.X, 0, p50.Z - Position.Z) / v89

    p48:ChangeState(Enum.HumanoidStateType.Freefall)
    p49.AssemblyLinearVelocity = v92 + Vector3.new(0, v86, 0)
    p47.HazLaunch = {
        Root = p49,
        Flat = v92,
        Until = os.clock() + v89
    }
    p47:HazSound("Swoosh")
end

function t2.StepLaunch(p51, p52) -- line: 461
    local HazLaunch = p51.HazLaunch

    if HazLaunch then
        if p52 ~= HazLaunch.Root or os.clock() > HazLaunch.Until then
            p51.HazLaunch = nil
        else
            local AssemblyLinearVelocity = p52.AssemblyLinearVelocity

            p52.AssemblyLinearVelocity = Vector3.new(HazLaunch.Flat.X, AssemblyLinearVelocity.Y, HazLaunch.Flat.Z)
        end
    end
end

function t2.StepGeysers(p53, p54, p55, p56) -- line: 474
    -- upvalues: v3 (copy), v6 (copy), tint (copy)
    local Hazards = p53.Config.VolcanoConfig.Hazards
    local v93 = Hazards.GeyserCycle - Hazards.GeyserBlast
    local v94 = v93 - Hazards.GeyserWarn

    for _, v95 in ipairs(p53.HazGeysers) do
        local v96 = p54 + v95.Offset
        local v97 = v96 % Hazards.GeyserCycle
        local v99 = math.floor(v96 / Hazards.GeyserCycle)

        if v93 <= v97 then
            local v100 = (v97 - v93) / Hazards.GeyserBlast
            local v105 = math.sin(math.min(v100 * 2, 1) * 3.141592653589793 / 2) * 16 * (1 - math.max(0, v100 - 0.7) / 0.3 * 0.7)

            v95.Column.Transparency = 0.35 + 0.5 * v100
            v95.Column.Size = Vector3.new(math.max(v105, 0.1), 3.6, 3.6)
            v95.Column.CFrame = CFrame.new(v95.Top + Vector3.new(0, v105 / 2, 0)) * v6
            v95.Fire.Rate = 60
            v95.Smoke.Rate = 10
            tint(v95.Shot, v3, 1)

            if v95.Blast ~= v99 then
                v95.Blast = v99
                p53:HazSound("U9GenEruptionBoom", v95.Top)
            end

            if p55 and p56 and v95.Launched ~= v99 then
                local v108 = p56.Position - v95.Top

                if Vector3.new(v108.X, 0, v108.Z).Magnitude < 2.8 and v108.Y > -0.5 and v108.Y < 6 then
                    v95.Launched = v99
                    p53:Launch(p55, p56, v95.Target)
                end
            end
        else
            v95.Column.Transparency = 1
            v95.Fire.Rate = 0

            if v94 <= v97 then
                v95.Smoke.Rate = 18
                tint(v95.Shot, v3, (v97 - v94) / Hazards.GeyserWarn * 0.6)
            else
                v95.Smoke.Rate = 2
                tint(v95.Shot, v3, 0)
            end
        end
    end
end

function t2.StepBars(p57, p58, p59) -- line: 516
    local Hazards = p57.Config.VolcanoConfig.Hazards

    for v109, v110 in ipairs(p57.HazBars) do
        local v111 = (p58 * Hazards.BarSpeed + v110.Phase) % 6.283185307179586

        v110.Bar.CFrame = CFrame.new(v110.Centre) * CFrame.Angles(0, v111, 0)

        if p59 then
            local v112 = p59.Position - v110.Centre

            if math.abs(v112.Y) < 2.6 then
                local RightVector = v110.Bar.CFrame.RightVector
                local v113 = Vector3.new(v112.X, 0, v112.Z)
                local v117 = v113 - RightVector * math.clamp(v113:Dot(RightVector), -Hazards.BarLength / 2, Hazards.BarLength / 2)

                if v117.Magnitude < 1.7 then
                    local v118 = if v117.Magnitude > 0.05 then v117.Unit else Vector3.new(-RightVector.Z, 0, RightVector.X)

                    p57:Hurt("Bar" .. v109, Hazards.BarDamage, v118 * Hazards.BarKnock + Vector3.new(0, 25, 0))
                end
            end
        end
    end
end

function t2.StepFalls(p60, p61, p62) -- line: 538
    local Hazards = p60.Config.VolcanoConfig.Hazards
    local v120 = p61 % Hazards.FallCycle

    for _, v121 in ipairs(p60.HazFalls) do
        local v122 = v121.Shot.Parts[1]
        local Fall = v121.Fall

        if v120 < Hazards.FallOn then
            Fall.Transparency = v122.Transparency
            Fall.Size = v122.Size

            if p62 then
                local v123 = Fall.CFrame:PointToObjectSpace(p62.Position)
                local v124 = Fall.Size / 2

                if math.abs(v123.X) < v124.X + 1.1 and math.abs(v123.Y) < v124.Y and math.abs(v123.Z) < v124.Z + 0.2 then
                    p60:Kill()
                end
            end
        elseif Hazards.FallCycle - Hazards.FallWarn <= v120 then
            Fall.Transparency = math.sin(p61 * 40) ^ 2 * 0.3 + 0.55
            Fall.Size = Vector3.new(0.3, v122.Size.Y, v122.Size.Z)
        else
            Fall.Transparency = 1
        end
    end
end

function t2.BindStage3(p63, p64) -- line: 566
    -- upvalues: snapshot (copy)
    local Stage3_Bridge = p64:FindFirstChild("Stage3_Bridge")
    local Deck = Stage3_Bridge and Stage3_Bridge:FindFirstChild("Deck")

    if Deck then
        for _, child in ipairs(Deck:GetChildren()) do
            local v126 = tonumber(child.Name:match("^Section_(%d+)$"))

            if v126 and child:IsA("BasePart") then
                local t15 = {
                    Slot = nil,
                    Dropped = false,
                    Part = child,
                    Shot = snapshot({ child })
                }

                p63.HazPlanks[v126] = t15
                table.insert(p63.HazardShots, t15.Shot)
            end
        end
    end
end

function t2.StepBomb(p65, p66, p67, p68, p69) -- line: 582
    -- upvalues: TweenService (copy), v1 (copy), v2 (copy), v6 (copy), restore (copy), tint (copy), embers (copy)
    local Hazards = p65.Config.VolcanoConfig.Hazards

    if p68.Slot ~= p66 then
        restore(p68.Shot)
        p68.Slot = p66
        p68.Dropped = false
    end

    local Part = p68.Part
    local _CFrame = p68.Shot.Parts[1].CFrame
    local v128 = _CFrame.Position + Vector3.new(0, Part.Size.Y / 2, 0)
    local v129 = p65.HazBombs[p66]

    if not v129 then
        v129 = {}
        p65.HazBombs[p66] = v129
    end

    if p67 < Hazards.BombWarn then
        tint(p68.Shot, v2, p67 / Hazards.BombWarn * 0.7)

        if not v129.Ring then
            v129.Ring = p65:HazPart("BombTarget", Vector3.new(0.12, 5, 5), CFrame.new(v128 + Vector3.new(0, 0.08, 0)) * v6, v1)
            v129.Ring.Shape = Enum.PartType.Cylinder
        end

        v129.Ring.Transparency = 0.75 - math.abs((math.sin(p67 * 9))) * 0.35

        local v132 = Hazards.BombWarn - Hazards.BombFlight

        if v132 <= p67 then
            if not v129.Ball then
                v129.Ball = p65:HazPart("LavaBomb", Vector3.new(2.2, 2.2, 2.2), CFrame.new(v128), v1)
                v129.Ball.Shape = Enum.PartType.Ball
                embers(v129.Ball, 50)

                local v133 = _CFrame.RightVector * (if p66 % 2 == 0 then 9 else -9)

                v129.From = Vector3.new(v128.X, p65.HazLavaY, v128.Z) + v133
                p65:HazSound("U9GenLavaWhistle", v128)
            end

            local v134 = (p67 - v132) / Hazards.BombFlight

            v129.Ball.CFrame = CFrame.new(v129.From:Lerp(v128, v134) + Vector3.new(0, math.sin(v134 * 3.141592653589793) * 18, 0))
        end
    else
        if not v129.Burst then
            v129.Burst = true

            if v129.Ball then
                v129.Ball:Destroy()
                v129.Ball = nil
            end

            if v129.Ring then
                v129.Ring:Destroy()
                v129.Ring = nil
            end

            p65:Explode(v128 + Vector3.new(0, 1, 0))
            p65:HazSound("U9GenShipBurst", v128)

            if p69 and (p69.Position - v128).Magnitude < Hazards.BombRadius then
                local v140 = Vector3.new(p69.Position.X - v128.X, 0, p69.Position.Z - v128.Z)
                local v141 = if v140.Magnitude > 0.1 then v140.Unit * 12 else Vector3.new(0, 0, 0)

                p65:Hurt("Bomb", Hazards.BombDamage, v141 + Vector3.new(0, 40, 0))
            end
        end

        if p67 < Hazards.BombWarn + Hazards.BombBurn then
            tint(p68.Shot, v1, 1)
            Part.Material = Enum.Material.Neon
            Part.CFrame = _CFrame * CFrame.new((math.random() - 0.5) * 2 * 0.12, 0, (math.random() - 0.5) * 2 * 0.12)
        elseif not p68.Dropped then
            p68.Dropped = true
            Part.CFrame = _CFrame
            Part.CanCollide = false

            local tween = TweenService:Create(Part, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Transparency = 1,
                CFrame = _CFrame - Vector3.new(0, 45, 0)
            })

            table.insert(p68.Shot.Tweens, tween)
            tween:Play()
            p65:HazSound("U9WoodCrack", v128)
        end
    end
end

function t2.StepBridge(p70, p71, p72) -- line: 654
    -- upvalues: t1 (copy), restore (copy)
    local Hazards = p70.Config.VolcanoConfig.Hazards
    local v142 = Hazards.BombWarn + Hazards.BombBurn + Hazards.BombGone
    local v144 = math.floor(p71 / Hazards.BombInterval)
    local v146 = v144 - math.ceil(v142 / Hazards.BombInterval)
    local t16 = {}

    for i = v146, v144 do
        local v147 = p71 - i * Hazards.BombInterval

        if v147 >= 0 and v147 < v142 then
            local v148 = t1[i % #t1 + 1]
            local v149 = p70.HazPlanks[v148]

            if v149 then
                t16[v148] = true
                p70:StepBomb(i, v147, v149, p72)
            end
        end
    end

    for v150, v151 in pairs(p70.HazPlanks) do
        if not t16[v150] and v151.Slot then
            restore(v151.Shot)
            v151.Slot = nil
            v151.Dropped = false
        end
    end

    for v152, v153 in pairs(p70.HazBombs) do
        if v152 < v146 then
            if v153.Ball then
                v153.Ball:Destroy()
            end

            if v153.Ring then
                v153.Ring:Destroy()
            end

            p70.HazBombs[v152] = nil
        end
    end
end

function t2.BindStage4(p73, p74) -- line: 693
    -- upvalues: v4 (copy), snapshot (copy)
    local Stage4_Forge = p74:FindFirstChild("Stage4_Forge")

    if not Stage4_Forge then
        return
    end

    local Hazards = p73.Config.VolcanoConfig.Hazards
    local t17 = {}

    for _, child in ipairs(Stage4_Forge:GetChildren()) do
        if child.Name:match("^Hammers_%d+$") then
            local v154 = RaycastParams.new()

            v154.FilterType = Enum.RaycastFilterType.Exclude
            v154.FilterDescendantsInstances = { child }

            for i = 1, 2 do
                local v155 = child:FindFirstChild("Head" .. i)
                local v156 = child:FindFirstChild("Arm" .. i)

                if v155 and v155:IsA("BasePart") and v156 and v156:IsA("BasePart") then
                    local v157 = v155.Position.Y - v155.Size.Y / 2
                    local v158 = workspace:Raycast(v155.Position, Vector3.new(0, -30, 0), v154)
                    local v159 = if v158 then v158.Position.Y else v157 - 7
                    local t18 = {
                        Slam = -1,
                        Head = v155,
                        Arm = v156,
                        Shot = snapshot({ v155, v156 }),
                        Drop = v157 - v159 - 0.05,
                        Offset = (i - 1) * Hazards.HammerCycle / 2
                    }

                    table.insert(p73.HazHammers, t18)
                    table.insert(p73.HazardShots, t18.Shot)
                end
            end
        elseif child.Name:match("^Chain_%d+$") then
            local Platform = child:FindFirstChild("Platform")
            local Chain = child:FindFirstChild("Chain")

            if Platform and Platform:IsA("BasePart") and Chain and Chain:IsA("BasePart") then
                local t19 = {
                    Platform = Platform,
                    Chain = Chain,
                    Shot = snapshot({ Platform, Chain }),
                    Top = Chain.Position + Vector3.new(0, Chain.Size.Y / 2, 0),
                    Hang = Platform.Position + Vector3.new(0, Platform.Size.Y / 2, 0)
                }

                table.insert(p73.HazChains, t19)
                table.insert(p73.HazardShots, t19.Shot)
            end
        elseif child.Name:match("^Obsidian_%d+$") then
            for j = 1, 4 do
                local v162 = child:FindFirstChild("Tile" .. j)

                if v162 and v162:IsA("BasePart") then
                    local t20 = {
                        Tick = 0,
                        Tile = v162,
                        Shot = snapshot({ v162 }),
                        Group = (j + 1) % 2
                    }

                    table.insert(p73.HazTiles, t20)
                    table.insert(p73.HazardShots, t20.Shot)
                    table.insert(t17, v162)
                end
            end
        elseif child.Name:match("^Pistons_%d+$") then
            for k = 1, 2 do
                local v163 = child:FindFirstChild("Piston" .. k)

                if v163 and v163:IsA("BasePart") then
                    local v164 = p73:HazPart("PistonRod", Vector3.new(1.6, 1.6, 0.1), v163.CFrame, v4, Enum.Material.Metal)

                    v164.Transparency = 1

                    local t21 = {
                        Hit = -1,
                        Part = v163,
                        Shot = snapshot({ v163 }),
                        Rod = v164,
                        Offset = (k - 1) * Hazards.PistonCycle / 2
                    }

                    table.insert(p73.HazPistons, t21)
                    table.insert(p73.HazardShots, t21.Shot)
                end
            end
        end
    end

    local v165 = RaycastParams.new()

    v165.FilterType = Enum.RaycastFilterType.Include
    v165.FilterDescendantsInstances = t17
    p73.HazTileRay = v165
end

function t2.StepHammers(p75, p76, p77) -- line: 759
    -- upvalues: Smoothstep (copy)
    local Hazards = p75.Config.VolcanoConfig.Hazards
    local v166 = Hazards.HammerCycle - Hazards.HammerRise - Hazards.HammerHold - Hazards.HammerSlam
    local v167 = v166 - Hazards.HammerShake

    for _, v168 in ipairs(p75.HazHammers) do
        local v169 = p76 + v168.Offset
        local v170 = v169 % Hazards.HammerCycle
        local v172 = math.floor(v169 / Hazards.HammerCycle)
        local Drop, v173, v174

        if v170 < v167 then
            v174 = false
            Drop = 0
            v173 = 0
        elseif v170 < v166 then
            v174 = false
            Drop = 0
            v173 = 0.18
        else
            if v170 < v166 + Hazards.HammerSlam then
                v174 = true
                Drop = v168.Drop * ((v170 - v166) / Hazards.HammerSlam) ^ 2
            elseif v170 < v166 + Hazards.HammerSlam + Hazards.HammerHold then
                Drop = v168.Drop

                if v168.Slam ~= v172 then
                    v168.Slam = v172
                    p75:HazSound("U9ShipSlam", v168.Head.Position)
                end

                v174 = true
            else
                v174 = false
                Drop = v168.Drop * (1 - Smoothstep((v170 - v166 - Hazards.HammerSlam - Hazards.HammerHold) / Hazards.HammerRise))
            end

            v173 = 0
        end

        local v175 = v168.Shot.Parts[1]
        local v176 = v168.Shot.Parts[2]

        v168.Head.CFrame = (v175.CFrame - Vector3.new(0, Drop, 0)) * (if v173 > 0 then CFrame.new((math.random() - 0.5) * 2 * v173, 0, (math.random() - 0.5) * 2 * v173) else CFrame.identity)
        v168.Arm.Size = Vector3.new(v176.Size.X, v176.Size.Y + Drop, v176.Size.Z)
        v168.Arm.CFrame = v176.CFrame - Vector3.new(0, Drop / 2, 0)

        if p77 and v174 and 0.3 * v168.Drop < Drop then
            local v179 = v168.Head.CFrame:PointToObjectSpace(p77.Position)
            local v180 = v168.Head.Size / 2

            if math.abs(v179.X) < v180.X + 0.8 and math.abs(v179.Z) < v180.Z + 0.8 and v179.Y < v180.Y + 0.5 and v179.Y > -(v180.Y + 6) then
                p75:Kill()
            end
        end
    end
end

function t2.StepChains(p78, p79) -- line: 801
    local Hazards = p78.Config.VolcanoConfig.Hazards
    local v181 = 6.283185307179586 / Hazards.ChainPeriod
    local v183 = Hazards.ChainSwing * math.sin(p79 * v181)
    local v186 = Hazards.ChainSwing * v181 * math.cos(p79 * v181)

    for _, v187 in ipairs(p78.HazChains) do
        local _CFrame = v187.Shot.Parts[1].CFrame
        local RightVector = _CFrame.RightVector

        v187.Platform.CFrame = _CFrame + RightVector * v183
        v187.Platform.AssemblyLinearVelocity = RightVector * v186

        local v188 = v187.Hang + RightVector * v183
        local v189 = v187.Top - v188
        local Unit = v189.Unit
        local Unit2 = Unit:Cross(_CFrame.LookVector).Unit

        v187.Chain.Size = Vector3.new(v187.Chain.Size.X, v189.Magnitude, v187.Chain.Size.Z)
        v187.Chain.CFrame = CFrame.fromMatrix((v187.Top + v188) / 2, Unit2, Unit)
    end
end

function t2.StepTiles(p80, p81, p82, p83, p84) -- line: 820
    -- upvalues: v1 (copy)
    local Hazards = p80.Config.VolcanoConfig.Hazards

    if #p80.HazTiles == 0 then
        return
    end

    local v190 = Hazards.ObsidianCycle / 2
    local v191 = p81 % Hazards.ObsidianCycle
    local v192 = if v191 < v190 then 0 else 1
    local v193 = v191 % v190
    local v194

    if p84 then
        local v195 = workspace:Raycast(p84.Position, Vector3.new(0, -4.5, 0), p80.HazTileRay)

        v194 = v195 and v195.Instance
    end

    for _, v196 in ipairs(p80.HazTiles) do
        local v197 = if v196.Group ~= v192 then 0 elseif v193 < Hazards.ObsidianWarm then v193 / Hazards.ObsidianWarm * 0.5 else 1
        local v198 = v196.Shot.Parts[1]

        if v197 >= 1 then
            v196.Tile.Material = Enum.Material.Neon
            v196.Tile.MaterialVariant = ""
            v196.Tile.Color = v1

            if p83 and v194 == v196.Tile and p82 - v196.Tick >= Hazards.ObsidianTick then
                v196.Tick = p82
                p83:TakeDamage(Hazards.ObsidianDamage)
                p80:HazSound("Sizzle")
            end
        else
            v196.Tile.Material = v198.Material
            v196.Tile.MaterialVariant = v198.MaterialVariant
            v196.Tile.Color = v198.Color:Lerp(v1, v197)
        end
    end
end

function t2.StepPistons(p85, p86, p87) -- line: 857
    -- upvalues: Smoothstep (copy)
    local Hazards = p85.Config.VolcanoConfig.Hazards
    local v199 = Hazards.PistonCycle - Hazards.PistonBack - Hazards.PistonHold - Hazards.PistonOut
    local v200 = v199 - Hazards.PistonShake

    for v201, v202 in ipairs(p85.HazPistons) do
        local v203 = p86 + v202.Offset
        local v204 = v203 % Hazards.PistonCycle
        local v206 = math.floor(v203 / Hazards.PistonCycle)
        local v207, v208, v209

        if v204 < v200 then
            v209 = false
            v207 = 0
            v208 = 0
        elseif v204 < v199 then
            v209 = false
            v207 = 0
            v208 = 0.12
        else
            if v204 < v199 + Hazards.PistonOut then
                v209 = true
                v207 = Hazards.PistonReach * Smoothstep((v204 - v199) / Hazards.PistonOut)
            elseif v204 < v199 + Hazards.PistonOut + Hazards.PistonHold then
                v209 = true
                v207 = Hazards.PistonReach
            else
                v209 = false
                v207 = Hazards.PistonReach * (1 - Smoothstep((v204 - v199 - Hazards.PistonOut - Hazards.PistonHold) / Hazards.PistonBack))
            end

            v208 = 0
        end

        local _CFrame = v202.Shot.Parts[1].CFrame
        local LookVector = _CFrame.LookVector

        v202.Part.CFrame = (_CFrame + LookVector * v207) * (if v208 > 0 then CFrame.new((math.random() - 0.5) * 2 * v208, 0, (math.random() - 0.5) * 2 * v208) else CFrame.identity)

        if v207 > 0.05 then
            local v210 = _CFrame.Position - LookVector * (v202.Part.Size.Z / 2)

            v202.Rod.Size = Vector3.new(1.6, 1.6, v207)
            v202.Rod.CFrame = CFrame.lookAt(v210 + LookVector * (v207 / 2), v210 + LookVector * v207)
            v202.Rod.Transparency = 0
        else
            v202.Rod.Transparency = 1
        end

        if v209 and p87 and v202.Hit ~= v206 then
            local v211 = _CFrame:PointToObjectSpace(p87.Position)
            local v212 = v202.Part.Size / 2

            if math.abs(v211.X) < v212.X + 1 and v211.Z < v212.Z and v211.Z > -(v212.Z + v207 + 1) and math.abs(v211.Y) < v212.Y + 2.5 then
                v202.Hit = v206
                p85:HazSound("U9BootThud")
                p85:Hurt("Piston" .. v201, 10, LookVector * Hazards.PistonKnock + Vector3.new(0, 30, 0))
            end
        end
    end
end

function t2.BindKillZones(p88, p89) -- line: 907
    -- upvalues: Players (copy)
    for _, descendant in ipairs(p89:GetDescendants()) do
        if descendant.Name == "KillZone" and descendant:IsA("BasePart") then
            table.insert(p88.HazardConnections, descendant.Touched:Connect(function(p90) -- line: 910
                -- upvalues: p88 (copy), Players (copy)
                local Character = Players.LocalPlayer.Character

                if Character ~= nil and p90.Parent == Character then
                    p88:Kill()
                end
            end))
        end
    end
end

function t2.BindCheckpoint(p91, p92) -- line: 919
    -- upvalues: Players (copy)
    local SpawnLocation = p92:FindFirstChild("SpawnLocation")

    if SpawnLocation and SpawnLocation:IsA("BasePart") then
        local Decal = SpawnLocation:FindFirstChildOfClass("Decal")

        p91.HazSpawn = {
            Part = SpawnLocation,
            CFrame = SpawnLocation.CFrame,
            CanCollide = SpawnLocation.CanCollide,
            Decal = Decal,
            DecalTransparency = Decal and Decal.Transparency
        }

        local VolcanoConfig = p91.Config.VolcanoConfig
        local LocalPlayer = Players.LocalPlayer

        local function mask() -- line: 934
            -- upvalues: VolcanoConfig (copy), LocalPlayer (copy)
            local Attribute = LocalPlayer:GetAttribute(VolcanoConfig.LeverAttribute)

            if type(Attribute) == "number" then
                return Attribute
            end

            return 0
        end

        local Attribute = LocalPlayer:GetAttribute(VolcanoConfig.LeverAttribute)

        p91.HazMask = if type(Attribute) ~= "number" then 0 else Attribute

        for i = VolcanoConfig.Levers, 1, -1 do
            if VolcanoConfig.Pulled(p91.HazMask, i) then
                p91:MoveSpawn(p92, i)
                break
            end
        end

        table.insert(p91.HazardConnections, LocalPlayer:GetAttributeChangedSignal(VolcanoConfig.LeverAttribute):Connect(function() -- line: 946
            -- upvalues: p91 (copy), p92 (copy), VolcanoConfig (copy), LocalPlayer (copy), Players (copy)
            local Attribute = LocalPlayer:GetAttribute(VolcanoConfig.LeverAttribute)

            if type(Attribute) ~= "number" then
                Attribute = 0
            end

            local HazMask = p91.HazMask

            p91.HazMask = Attribute

            if Attribute == 0 then
                p91:ResetSpawn()
            else
                for i = 1, VolcanoConfig.Levers do
                    local Character, Humanoid

                    if VolcanoConfig.Pulled(Attribute, i) and not VolcanoConfig.Pulled(HazMask, i) then
                        p91:MoveSpawn(p92, i)
                        Character = Players.LocalPlayer.Character
                        Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

                        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
                        local Humanoid2 = if Humanoid and HumanoidRootPart and HumanoidRootPart:IsA("BasePart") and Humanoid.Health > 0 then Humanoid else nil

                        if Humanoid2 then
                            Humanoid2.Health = Humanoid2.MaxHealth
                        end
                    end
                end
            end
        end))
    end
end

function t2.MoveSpawn(p93, p94, p95) -- line: 966
    local HazSpawn = rawget(p93, "HazSpawn")
    local v215 = p94:FindFirstChild("Lever" .. p95, true)
    local Base = v215 and v215:FindFirstChild("Base")

    if HazSpawn and Base and Base:IsA("BasePart") then
        local v216 = RaycastParams.new()

        v216.FilterType = Enum.RaycastFilterType.Exclude
        v216.FilterDescendantsInstances = {
            v215,
            p93.HazardFX
        }

        local v217 = workspace:Raycast(Base.Position + Vector3.new(0, 1, 0), Vector3.new(0, -6, 0), v216)
        local v218 = v217 and v217.Instance

        if not (v218 and v218:IsA("BasePart")) then
            return
        end

        local Position, _CFrame = v218.Position, v218.CFrame
        local v219 = v218.Size / 2
        local v223 = Position + Vector3.new(0, math.abs(_CFrame.RightVector.Y) * v219.X + math.abs(_CFrame.UpVector.Y) * v219.Y + math.abs(_CFrame.LookVector.Y) * v219.Z, 0)
        local v224 = -v218.CFrame.RightVector

        HazSpawn.Part.CFrame = CFrame.lookAt(v223, v223 + v224) * CFrame.new(0, -HazSpawn.Part.Size.Y / 2, 0)
        HazSpawn.Part.CanCollide = false

        if HazSpawn.Decal then
            HazSpawn.Decal.Transparency = 1
        end
    end
end

function t2.ResetSpawn(p96) -- line: 990
    local HazSpawn = rawget(p96, "HazSpawn")

    if not HazSpawn then
        return
    end

    HazSpawn.Part.CFrame = HazSpawn.CFrame
    HazSpawn.Part.CanCollide = HazSpawn.CanCollide

    if HazSpawn.Decal then
        HazSpawn.Decal.Transparency = HazSpawn.DecalTransparency
    end
end

function t2.ResetRun(p97) -- line: 1005
    -- upvalues: restore (copy)
    for _, v225 in ipairs(p97.HazCollapse) do
        restore(v225.Shot)
        v225.Phase = "Idle"
    end

    p97.HazLaunch = nil
    table.clear(p97.HazardHits)
end

function t2.Bind(p98, p99) -- line: 1014
    -- upvalues: Time (copy), Players (copy), RunService (copy)
    p98:Unbind()
    p98.HazardConnections = {}
    p98.HazardShots = {}
    p98.HazardHits = {}
    p98.HazCreated = {}

    local t23 = {}

    p98.HazCollapse = {}
    p98.HazTides = t23

    local t24 = {}
    local t25 = {}

    p98.HazGeysers = {}
    p98.HazBars = t24
    p98.HazFalls = t25

    local t26 = {}

    p98.HazPlanks = {}
    p98.HazBombs = t26

    local t27 = {}
    local t28 = {}
    local t29 = {}

    p98.HazHammers = {}
    p98.HazChains = t27
    p98.HazTiles = t28
    p98.HazPistons = t29
    p98.HazLaunch = nil

    local Folder = Instance.new("Folder")

    Folder.Name = "VolcanoHazardFX"
    Folder.Parent = workspace
    p98.HazardFX = Folder

    local Shell = p99:FindFirstChild("Shell")
    local Lava = Shell and Shell:FindFirstChild("Lava")
    local v226

    if not (Lava and Lava:IsA("BasePart")) then
        v226 = -230
    else
        local Y = Lava.Position.Y
        local CFrame = Lava.CFrame
        local v227 = Lava.Size / 2

        v226 = Y + (math.abs(CFrame.RightVector.Y) * v227.X + math.abs(CFrame.UpVector.Y) * v227.Y + math.abs(CFrame.LookVector.Y) * v227.Z)
    end

    p98.HazLavaY = v226
    p98:BindStage1(p99)
    p98:BindStage2(p99)
    p98:BindStage3(p99)
    p98:BindStage4(p99)
    p98:BindKillZones(p99)
    p98:BindCheckpoint(p99)
    table.insert(p98.HazardConnections, Players.LocalPlayer.CharacterAdded:Connect(function() -- line: 1041
        -- upvalues: p98 (copy)
        p98:ResetRun()
    end))
    table.insert(p98.HazardConnections, RunService.Heartbeat:Connect(function() -- line: 1044
        -- upvalues: p98 (copy), Time (copy), Players (copy)
        local v232 = Time.Now(true)
        local elapsed = os.clock()
        local Character = Players.LocalPlayer.Character
        local v233 = Character

        if Character then
            v233 = Character:FindFirstChildOfClass("Humanoid")
            Character = Character:FindFirstChild("HumanoidRootPart")
        end

        if not (v233 and Character and Character:IsA("BasePart") and v233.Health > 0) then
            v233 = nil
            Character = nil
        end

        p98:StepCollapse(elapsed)
        p98:StepTides(v232, Character)
        p98:StepGeysers(v232, v233, Character)
        p98:StepLaunch(Character)
        p98:StepBars(v232, Character)
        p98:StepFalls(v232, Character)
        p98:StepBridge(v232, Character)
        p98:StepHammers(v232, Character)
        p98:StepChains(v232)
        p98:StepTiles(v232, elapsed, v233, Character)
        p98:StepPistons(v232, Character)
    end))
end

function t2.Unbind(p100) -- line: 1062
    -- upvalues: restore (copy)
    for _, v234 in ipairs(rawget(p100, "HazardConnections") or {}) do
        v234:Disconnect()
    end

    p100.HazardConnections = {}

    for _, v235 in ipairs(rawget(p100, "HazardShots") or {}) do
        restore(v235)
    end

    p100.HazardShots = {}

    for _, v236 in ipairs(rawget(p100, "HazCreated") or {}) do
        v236:Destroy()
    end

    p100.HazCreated = {}
    p100:ResetSpawn()
    p100.HazSpawn = nil

    local HazardFX = rawget(p100, "HazardFX")

    if HazardFX then
        HazardFX:Destroy()
        p100.HazardFX = nil
    end

    p100.HazLaunch = nil
    p100.HazBombs = {}
end

return t2
