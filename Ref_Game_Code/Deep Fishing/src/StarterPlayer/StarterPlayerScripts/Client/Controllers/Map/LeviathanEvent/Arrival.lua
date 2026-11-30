-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local Debris = game:GetService("Debris")
local LeviathanEventConfig = require(ReplicatedStorage.Shared.Config.LeviathanEventConfig)
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local Procedural = require(ReplicatedStorage.Shared.Modules.VFX.Procedural)
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local Numbers, Emitter = Procedural.Numbers, Procedural.Emitter
local t1 = {
    Current = nil,
    Ready = nil,
    DoneFor = nil,
    PreparedFor = nil
}
local v1 = Color3.new(1, 1, 1)
local v2 = Color3.new(0, 0, 0)
local t2 = {
    High = 1,
    Medium = 0.6,
    Low = 0.35
}
local _ = {
    Curve = 1,
    Pass = 1.8,
    Tighten = 2.7,
    Dive = 3.4,
    Breath = 3.5,
    Crown = 4,
    Bite = 4.8,
    Settle = 4.85,
    Button = 5.5,
    Reveal = 5.6
}
local _ = {
    Coil = 2
}
local _ = {
    Behind = -30,
    Tight = -20,
    Edge = 20,
    Lens = 16,
    Belly = -2,
    Rise = 6,
    Below = 12,
    Climb = -40
}
local _ = {
    Lag = 0.1,
    UprightMin = 0.12,
    UprightRate = 4,
    Bank = 0.8,
    BankMax = 22,
    BankRate = 2.2,
    Beat = 0.8,
    BeatHz = 1,
    Wave = 1.15
}
local _ = {
    Base = 0.2,
    Rest = 0.45,
    Hold = 0.55,
    Travel = 0.85,
    Width = 0.12,
    Flash = 0.55,
    Period = 0.95,
    Dim = 0.82
}
local _ = {
    From = 2.7,
    Period = 0.5,
    Tug = 2.5
}
local t3 = {
    Orbit = 1.4,
    Burst = 3,
    Radius = { 5, 11 }
}
local _ = {
    Yaw = 6,
    YawIn = 0.6,
    YawOut = 0.7,
    Dolly = 0.05
}
local t4 = {
    Name = "LeviathanArrivalTint",
    Saturation = 0.1,
    Contrast = 0.08,
    Brightness = -0.06,
    In = 0.6,
    Out = 0.8,
    Tint = Color3.fromRGB(222, 240, 228)
}
local _ = {
    After = 6.2,
    Slack = 0.4
}
local v3 = Color3.fromRGB(255, 212, 108)
local v4 = Color3.fromRGB(214, 244, 255)
local _ = {
    Bubbles = 26,
    Burst = 22,
    Motes = 10,
    Glints = 16
}

local function tier() -- line: 108
    -- upvalues: Players (copy), t2 (copy)
    local LocalPlayer = Players.LocalPlayer

    return LocalPlayer and t2[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1
end

local function emit(p1, p2) -- line: 113
    -- upvalues: Players (copy), t2 (copy)
    local LocalPlayer = Players.LocalPlayer

    p1:Emit((math.max(1, (math.floor(p2 * (LocalPlayer and t2[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) + 0.5)))))
end

local function transport(p3, p4, p5) -- line: 117
    local v7 = p4:Cross(p5)
    local Magnitude = v7.Magnitude

    if Magnitude < 1E-06 then
        return p3
    end

    return CFrame.fromAxisAngle(v7 / Magnitude, (math.atan2(Magnitude, (p4:Dot(p5))))):VectorToWorldSpace(p3)
end

local function heartbeat(p6) -- line: 127
    return (math.max(math.exp(-(p6 / 0.08) ^ 2), math.exp(-((p6 - 0.24) / 0.08) ^ 2) * 0.7))
end

function t1.BossFish(p7) -- line: 132
    -- upvalues: LeviathanEventConfig (copy)
    local v14 = p7:Cinematic()

    if v14 and v14.Active and v14.BossIndex and v14.ActiveLanding then
        local v15 = v14.Sub and v14.Sub.FishSchool
        local v16 = v15 and v15:FindByIndex(v14.BossIndex)

        if v16 and v16.name == LeviathanEventConfig.FishName then
            return v16, v15, v14
        end

        return nil
    end

    return nil
end

function t1.Owns(p8) -- line: 147
    -- upvalues: t1 (copy)
    if not t1.BossFish(p8) then
        return false
    end

    local v17 = p8:Prefab()
    local v18 = v17 and v17.PrimaryPart

    return v18 ~= nil and v18:FindFirstChild("BaitAttachment") ~= nil
end

local function toFrame(p9, p10) -- line: 156
    local v19 = p10 - p9.Hang

    return (Vector3.new(v19:Dot(p9.Right), v19.Y, v19:Dot(p9.Toward)))
end

local function finalRoot(p11) -- line: 162
    return CFrame.new(p11.Hang - p11.Turn:VectorToWorldSpace(p11.Ready.Bait1 * p11.FishScale)) * p11.Turn
end

function t1.Prepare(p12, p13) -- line: 167
    -- upvalues: t1 (copy), v2 (copy)
    t1.Discard()

    local v21 = p12:Prefab()
    local v22 = v21 and v21.PrimaryPart
    local BaitAttachment = v22 and v22:FindFirstChild("BaitAttachment")

    if v21 and BaitAttachment and BaitAttachment:IsA("Attachment") then
        local clone = v21:Clone()

        clone.Name = "LeviathanArrival"

        for _, descendant in ipairs(clone:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
            end
        end

        local BuildRig = p12.BuildRig
        local ok, result = pcall(BuildRig, p12, clone)

        if not ok then
            clone:Destroy()
            warn(string.format("[LeviathanEvent.Arrival] no rig: %s", (tostring(result))))

            return
        end

        if result.Light then
            result.Light:Destroy()
            result.Light = nil
        end

        local t5 = {
            ThrowId = p13,
            Model = clone,
            Rig = result,
            BaseRest = table.clone(result.Rest),
            BaseBehind = table.clone(result.Behind),
            BaseLength = result.Length,
            Size1 = v21:GetExtentsSize(),
            Bait1 = BaitAttachment.Position,
            HeadZ1 = result.Rest[1].Position.Z - result.Behind[1],
            Top1 = result.Top,
            Lights = {}
        }
        local n1 = 1e999

        for v23, v24 in ipairs(result.Parts) do
            local v25 = result.Rest[v23]
            local v26 = v24.Size * 0.5

            n1 = math.min(n1, v25.Position.Y - math.abs(v25.RightVector.Y) * v26.X - math.abs(v25.UpVector.Y) * v26.Y - math.abs(v25.LookVector.Y) * v26.Z)

            if v24.Material == Enum.Material.Neon then
                local Name = v24.Name

                table.insert(t5.Lights, {
                    Part = v24,
                    Color = v24.Color,
                    Dim = v24.Color:Lerp(v2, 0.82),
                    Along = result.Behind[v23] / result.Length,
                    Rune = Name == "FlankRune" or Name == "TailRune",
                    Gill = Name == "LuminousGill",
                    Crown = Name == "CrownJewel",
                    Maw = Name == "MawCore",
                    Phase = math.random() * 0.95
                })
            end
        end

        t5.Bottom1 = n1
        t1.Ready = t5
    end
end

function t1.Discard() -- line: 234
    -- upvalues: t1 (copy)
    local Ready = t1.Ready

    t1.Ready = nil

    if Ready and not Ready.Used then
        Ready.Model:Destroy()
    end
end

local function setScale(p14, p15) -- line: 242
    local Scale = p14.Scale
    local v30 = if Scale then math.abs(p15 - p14.Scale) < 0.001 else nil

    if Scale and v30 then
        return
    end

    p14.Scale = p15

    local Ready = p14.Ready
    local Rig = p14.Ready.Rig

    Ready.Model:ScaleTo(p15)

    for v32, v33 in ipairs(Ready.BaseRest) do
        Rig.Rest[v32] = CFrame.new(v33.Position * p15) * v33.Rotation
        Rig.Behind[v32] = Ready.BaseBehind[v32] * p15
    end

    Rig.Length = Ready.BaseLength * p15
    p14.View.Wavenumber = 6.283185307179586 / (1.15 * Rig.Length)
end

local tangents

local function route(p16) -- line: 261
    local CoilScale = p16.CoilScale
    local v34 = p16.Ready.Top1 * CoilScale
    local v35 = -p16.Ready.Bottom1 * CoilScale
    local D = p16.D
    local v38 = math.min(p16.CamY + 6, p16.Ceiling - v34)
    local v39 = p16.CamY + -2 + v35
    local v40 = D - 16
    local v41 = D * p16.Wide + 20
    local v42 = p16.CamY - (D + 22) * p16.Tall - v34 - 12
    local v45 = CFrame.new(p16.Hang - p16.Turn:VectorToWorldSpace(p16.Ready.Bait1 * p16.FishScale)) * p16.Turn * Vector3.new(0, 0, p16.Ready.HeadZ1 * p16.FishScale) - p16.Hang
    local v47 = Vector3.new(v45:Dot(p16.Right), v45.Y, v45:Dot(p16.Toward))

    return {
        {
            0,
            (Vector3.new(-45, v38, -30))
        },
        {
            0.5,
            (Vector3.new(0, v38 + 1, -33))
        },
        {
            1,
            (Vector3.new(45, v38 + 2, -20))
        },
        {
            1.35,
            (Vector3.new(v41, v38 + 2, 0))
        },
        {
            1.8,
            (Vector3.new(0, v39, v40))
        },
        {
            2.25,
            (Vector3.new(-v41, v38, 0))
        },
        {
            2.7,
            (Vector3.new(-25, v38 - 2, -20))
        },
        {
            3.05,
            (Vector3.new(15, v38 - 6, -16))
        },
        {
            3.4,
            (Vector3.new(5, v38 - 30, -12))
        },
        {
            3.9,
            Vector3.new(0, v42, -40),
            true
        },
        {
            4.35,
            Vector3.new(0, v47.Y - 4, v47.Z - 12),
            true
        },
        { 4.8, v47, true }
    }
end

local function placed(p17) -- line: 291
    -- upvalues: tangents (ref)
    local Placed = p17.Placed

    for v57, v58 in ipairs(p17.Route) do
        local v59 = v58[2]
        local v60 = (if v58[3] then p17.Hang else p17.Origin) + p17.Right * v59.X + Vector3.new(0, 1, 0) * v59.Y + p17.Toward * v59.Z
        local v61 = Placed[v57]

        if v61 then
            v61[2] = v60
        else
            Placed[v57] = {
                v58[1],
                v60
            }
        end
    end

    return Placed, tangents(Placed, p17.Slopes)
end

function tangents(p18, p19) -- line: 308
    local v62 = #p18

    for i = 1, v62 do
        if i == v62 then
            p19[i] = Vector3.new(0, 0, 0)
        else
            local v63 = p18[math.max(i - 1, 1)]
            local v64 = p18[i + 1]

            p19[i] = (v64[2] - v63[2]) / math.max(v64[1] - v63[1], 0.001)
        end
    end

    return p19
end

local function sample(p20, p21, p22) -- line: 323
    p22 = p22 or 0

    if p22 <= p20[1][1] then
        return p20[1][2] + p21[1] * (p22 - p20[1][1]), p21[1]
    end

    for i = 1, #p20 - 1 do
        local v68 = p20[i]
        local v69 = p20[i + 1]

        if p22 <= v69[1] then
            local v70 = v69[1] - v68[1]
            local v71 = (p22 - v68[1]) / v70
            local v72 = v71 * v71
            local v73 = v71 * v71 * v71
            local v74 = p21[i] * v70
            local v75 = p21[i + 1] * v70

            return v68[2] * (2 * v73 - 3 * v72 + 1) + v74 * (v73 - 2 * v72 + v71) + v69[2] * (-2 * v73 + 3 * v72) + v75 * (v73 - v72), (v68[2] * (6 * v72 - 6 * v71) + v74 * (3 * v72 - 4 * v71 + 1) + v69[2] * (-6 * v72 + 6 * v71) + v75 * (3 * v72 - 2 * v71)) / v70
        end
    end

    return p20[#p20][2], (Vector3.new(0, 0, 0))
end

local function cue(p23, p24, p25) -- line: 343
    if p23.Cues[p24] or p23.Clock < p25 then
        return false
    end

    p23.Cues[p24] = true

    return true
end

local function lens(p26) -- line: 351
    local Cinematic = p26.Cinematic

    return Cinematic and Cinematic.Sub and Cinematic.Sub.ThrowCamera
end

local function tug(p27, p28) -- line: 356
    if p27.Cinematic then
        p27.Cinematic:BaitTug(p27.Right * p28.X + Vector3.new(0, 1, 0) * p28.Y + p27.Toward * p28.Z)
    end
end

local function host(p29, p30) -- line: 362
    local Part = Instance.new("Part")

    Part.Name = p30
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(4, 1, 4)
    Part.CFrame = CFrame.new(p29.Hang)
    Part.Parent = p29.Folder

    return Part
end

local function buildFX(p31) -- line: 378
    -- upvalues: Numbers (copy), Emitter (copy), v3 (copy), v4 (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = "LeviathanArrivalFX"
    Folder.Parent = workspace
    p31.Folder = Folder

    local t17 = {}
    local Part = Instance.new("Part")

    Part.Name = "Wake"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(4, 1, 4)
    Part.CFrame = CFrame.new(p31.Hang)
    Part.Parent = p31.Folder
    t17.Wake = Part
    t17.Bubbles = Emitter(t17.Wake, {
        Texture = "rbxassetid://77024587778878",
        LightEmission = 0.3,
        Acceleration = Vector3.new(0, 6, 0),
        Color = ColorSequence.new(v4),
        Lifetime = NumberRange.new(1, 2),
        Speed = NumberRange.new(2, 6),
        SpreadAngle = Vector2.new(180, 180),
        Size = Numbers(0, 0.6, 1, 1.4),
        Transparency = Numbers(0, 0.35, 1, 1)
    })

    local Part2 = Instance.new("Part")

    Part2.Name = "Churn"
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Transparency = 1
    Part2.Size = Vector3.new(4, 1, 4)
    Part2.CFrame = CFrame.new(p31.Hang)
    Part2.Parent = p31.Folder
    t17.Churn = Part2
    t17.Burst = Emitter(t17.Churn, {
        Texture = "rbxassetid://77024587778878",
        LightEmission = 0.3,
        Drag = 0.8,
        Acceleration = Vector3.new(0, 8, 0),
        Color = ColorSequence.new(v4),
        Lifetime = NumberRange.new(1.2, 2.2),
        Speed = NumberRange.new(6, 14),
        SpreadAngle = Vector2.new(50, 50),
        EmissionDirection = Enum.NormalId.Top,
        Size = Numbers(0, 0.8, 1, 2),
        Transparency = Numbers(0, 0.3, 1, 1)
    })

    local Part3 = Instance.new("Part")

    Part3.Name = "Crown"
    Part3.Anchored = true
    Part3.CanCollide = false
    Part3.CanQuery = false
    Part3.CanTouch = false
    Part3.CastShadow = false
    Part3.Transparency = 1
    Part3.Size = Vector3.new(4, 1, 4)
    Part3.CFrame = CFrame.new(p31.Hang)
    Part3.Parent = p31.Folder
    t17.Crown = Part3
    t17.Motes = Emitter(t17.Crown, {
        Texture = "rbxassetid://16865903588",
        Drag = 1,
        Color = ColorSequence.new(v3),
        Lifetime = NumberRange.new(0.8, 1.4),
        Speed = NumberRange.new(3, 8),
        SpreadAngle = Vector2.new(40, 40),
        EmissionDirection = Enum.NormalId.Top,
        Size = Numbers(0, 0.5, 1, 0),
        Transparency = Numbers(0, 0.2, 1, 1)
    })

    local Part4 = Instance.new("Part")

    Part4.Name = "Tail"
    Part4.Anchored = true
    Part4.CanCollide = false
    Part4.CanQuery = false
    Part4.CanTouch = false
    Part4.CastShadow = false
    Part4.Transparency = 1
    Part4.Size = Vector3.new(4, 1, 4)
    Part4.CFrame = CFrame.new(p31.Hang)
    Part4.Parent = p31.Folder
    t17.Tail = Part4
    t17.Glints = Emitter(t17.Tail, {
        Texture = "rbxassetid://16865903588",
        Drag = 1.5,
        Color = ColorSequence.new(v3),
        Lifetime = NumberRange.new(0.6, 1),
        Speed = NumberRange.new(3, 8),
        SpreadAngle = Vector2.new(180, 180),
        Size = Numbers(0, 0.7, 1, 0),
        Transparency = Numbers(0, 0.15, 1, 1)
    })
    p31.FX = t17
end

local function tintIn(p32) -- line: 436
    -- upvalues: TweenService (copy), Lighting (copy), t4 (copy)
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

    ColorCorrectionEffect.Name = t4.Name
    ColorCorrectionEffect.Parent = Lighting
    p32.Tint = ColorCorrectionEffect
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(t4.In, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        TintColor = t4.Tint,
        Saturation = t4.Saturation,
        Contrast = t4.Contrast,
        Brightness = t4.Brightness
    }):Play()
end

local function tintOut(p33) -- line: 449
    -- upvalues: TweenService (copy), Debris (copy), v1 (copy), t4 (copy)
    local Tint = p33.Tint

    p33.Tint = nil

    if Tint then
        TweenService:Create(Tint, TweenInfo.new(t4.Out, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Saturation = 0,
            Contrast = 0,
            Brightness = 0,
            TintColor = v1
        }):Play()
        Debris:AddItem(Tint, t4.Out + 0.1)
    end
end

function t1.Start(p34, p35, p36, p37) -- line: 464
    -- upvalues: Sea (copy), t1 (copy), setScale (copy), route (copy), placed (copy), sample (copy), buildFX (copy), tintIn (copy)
    local Ready = t1.Ready

    t1.DoneFor = p37.ThrowId

    if not Ready or Ready.ThrowId ~= p37.ThrowId then
        return
    end

    local v76 = p37.HangPoint or p37.ActiveLanding
    local CurrentCamera = workspace.CurrentCamera
    local v78 = if CurrentCamera then CurrentCamera.CFrame.Position else v76 + Sea.CAST_RIGHT * 34
    local v77 = if CurrentCamera then CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1) else Vector3.new(0, 0, 0)
    local v79 = if v77.Magnitude > 0.1 then v77.Unit else -Sea.CAST_RIGHT
    local v80 = -v79
    local v83 = math.tan((math.rad((if CurrentCamera then CurrentCamera.FieldOfView else 70) / 2)))
    local v84 = if CurrentCamera then CurrentCamera.ViewportSize else Vector2.new(16, 9)
    local t18 = {
        Clock = 0,
        NextTremble = 2.7,
        Lev = p34,
        Fish = p35,
        School = p36,
        Cinematic = p37,
        ThrowId = p37.ThrowId,
        Ready = Ready,
        Cues = {},
        Hang = v76,
        Toward = v80,
        Far = v79,
        Right = v79:Cross((Vector3.new(0, 1, 0))).Unit,
        Turn = CFrame.lookAt(Vector3.new(0, 0, 0), v80),
        D = (v78 - v76):Dot(v80),
        CamX = (v78 - v76):Dot(v79:Cross((Vector3.new(0, 1, 0))).Unit),
        CamY = v78.Y - v76.Y,
        Tall = v83,
        Wide = v83 * v84.X / math.max(v84.Y, 1),
        Ceiling = 9.55 - v76.Y,
        AimWasLocked = p37.AimLocked == true
    }

    t1.Current = t18
    Ready.Used = true
    t1.Ready = nil

    local v86 = p35.model and p35.model:GetExtentsSize()

    t18.FishScale = if not (v86 and Ready.Size1.X > 0) then 0.72 else v86.X / Ready.Size1.X

    local v88 = (t18.Ceiling - t18.CamY - 6) / math.max(Ready.Top1, 1)

    t18.CoilScale = math.max(math.min(2 * t18.FishScale, v88), t18.FishScale)
    t18.Origin = v76 + t18.Right * t18.CamX
    t18.Route = route(t18)
    t18.Placed = table.create(#t18.Route)
    t18.Slopes = table.create(#t18.Route)
    p37.AimLocked = true

    local Rig = Ready.Rig
    local v91, v92 = sample(placed(t18))
    local v93 = if v92.Magnitude > 0.001 then v92.Unit else t18.Right
    local Unit = (Vector3.new(0, 1, 0) - v93 * (Vector3.new(0, 1, 0)):Dot(v93)).Unit
    local t19 = {
        Start = 1,
        Arc = 0,
        Beat = 0.8,
        Phase = 0,
        WaterY = 15.55,
        Veil = 1,
        DeepFade = 0,
        Roll = 0,
        Model = Ready.Model,
        Rig = Rig,
        CFrames = table.create(Rig.Count),
        Trail = {},
        LastPosition = v91,
        Direction = v93,
        Up = Unit
    }

    t18.View = t19
    setScale(t18, t18.CoilScale)

    local v94 = CFrame.lookAt(v91, v91 + v93, Unit)
    local v95 = Rig.Length / 48

    for i = math.ceil((Rig.Length + 80) / v95), 1, -1 do
        table.insert(t19.Trail, {
            Arc = -i * v95,
            CF = v94 - v93 * (i * v95)
        })
    end

    table.insert(t19.Trail, {
        Arc = 0,
        CF = v94
    })
    p34:Pose(t19)
    Ready.Model.Parent = workspace
    buildFX(t18)
    tintIn(t18)
    p34:Play(t19, "Roar", 0.8, 0.8)

    if t18.Cinematic then
        t18.Cinematic:BaitTug(t18.Right * 1.5 + Vector3.new(0, 0, 0) + t18.Toward * 0)
    end
end

local function lightAt(p38, p39) -- line: 561
    if p39 < 1.8 then
        if not p38.Rune then
            return 0.45, 0
        end

        local v97 = p39 / 0.85 % 1 * 1.24 - 0.12
        local v99 = math.exp(-((p38.Along - v97) / 0.12) ^ 2)

        return 0.2 + 0.8 * v99, 0.55 * v99
    end

    if p39 < 2.7 then
        if not p38.Gill then
            return 0.55, 0
        end

        local v102 = math.max(math.sin((p39 - 1.8) * 6.283185307179586 * 2.2 - p38.Along * 6), 0) ^ 2

        return 0.45 + 0.55 * v102, v102 * 0.3
    end

    if p39 < 4 then
        if not p38.Rune then
            return 0.2, 0
        end

        local v103 = (p39 + p38.Phase) % 0.95
        local v108 = math.max(math.exp(-(v103 / 0.08) ^ 2), math.exp(-((v103 - 0.24) / 0.08) ^ 2) * 0.7)

        return 0.2 + 0.8 * v108, v108 * 0.2
    end

    if p39 < 4.8 then
        local v110 = math.exp(-(p39 - 4) / 0.35)

        if p38.Crown then
            return 1, v110
        end

        if p38.Maw then
            return 1, 0.6
        end

        return 1, v110 * 0.4
    end

    return 1, 0
end

local function stepLights(p40, p41) -- line: 597
    -- upvalues: v1 (copy), lightAt (copy)
    for _, v111 in ipairs(p40.Ready.Lights) do
        local v112, v113 = lightAt(v111, p41)
        local v114 = v111.Dim:Lerp(v111.Color, (math.clamp(v112, 0, 1))):Lerp(v1, (math.clamp(v113, 0, 1)))

        if v111.Shown ~= v114 then
            v111.Shown = v114
            v111.Part.Color = v114
        end
    end
end

local function stepCues(p42, _) -- line: 608
    -- upvalues: Players (copy), t2 (copy), t3 (copy)
    local Lev, View, FX, School = p42.Lev, p42.View, p42.FX, p42.School

    if not (p42.Cues.Wake or p42.Clock < 0.4) then
        p42.Cues.Wake = true

        if p42.Cinematic then
            p42.Cinematic:BaitTug(p42.Right * 1.5 + Vector3.new(0, 0.5, 0) + p42.Toward * 0)
        end
    end

    if not (p42.Cues.Curve or p42.Clock < 1) then
        p42.Cues.Curve = true

        local Cinematic = p42.Cinematic

        Cinematic = Cinematic and Cinematic.Sub and Cinematic.Sub.ThrowCamera

        if Cinematic then
            Cinematic:EncounterLook(0, 6, 0.6)
            p42.Looked = true
        end

        if School then
            School:Lure(p42.Hang + Vector3.new(0, 2, 0), nil, {
                Spread = 3.141592653589793,
                Orbit = t3.Orbit,
                Radius = t3.Radius
            })
        end

        Lev:Play(View, "Rumble")
    end

    if not (p42.Cues.Pass or p42.Clock < 1.6500000000000001) then
        p42.Cues.Pass = true

        local Cinematic = p42.Cinematic

        Cinematic = Cinematic and Cinematic.Sub and Cinematic.Sub.ThrowCamera

        if Cinematic then
            Cinematic:EncounterLook(0, 0, 0.7)
        end

        Lev:Play(View, "Whoosh")
        Lev:Play(View, "Swipe", 0.8, 0.5)

        if p42.Cinematic then
            p42.Cinematic:BaitTug(p42.Right * -2 + Vector3.new(0, 1, 0) + p42.Toward * 0)
        end
    end

    if not (p42.Cues.Tighten or p42.Clock < 2.7) then
        p42.Cues.Tighten = true

        local Cinematic = p42.Cinematic

        Cinematic = Cinematic and Cinematic.Sub and Cinematic.Sub.ThrowCamera

        if Cinematic then
            Cinematic:Dolly(0.05)
        end

        Lev:Play(View, "Thump")
    end

    if not (p42.Cues.Thump or p42.Clock < 3) then
        p42.Cues.Thump = true
        Lev:Play(View, "Thump", 0.95, 0.9)
    end

    if not (p42.Cues.Dive or p42.Clock < 3.4) then
        p42.Cues.Dive = true
        FX.Churn.CFrame = CFrame.new(View.LastPosition)

        local Burst = FX.Burst
        local LocalPlayer = Players.LocalPlayer

        Burst:Emit((math.max(1, (math.floor((LocalPlayer and t2[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 22 + 0.5)))))
        FX.Bubbles.Rate = 0
    end

    if not (p42.Cues.Breath or p42.Clock < 3.6) then
        p42.Cues.Breath = true
        Lev:Play(View, "Thump", 0.9, 0.6)
    end

    if not (p42.Cues.Crown or p42.Clock < 4) then
        p42.Cues.Crown = true
        FX.Churn.CFrame = CFrame.new(p42.Hang + Vector3.new(0, -14, 0) - p42.Toward * 12)

        local Burst = FX.Burst
        local LocalPlayer = Players.LocalPlayer

        Burst:Emit((math.max(1, (math.floor((LocalPlayer and t2[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 22 + 0.5)))))
        Lev:Play(View, "Roar", 1, 1.3)
        Lev:Play(View, "Crown")

        if p42.Cinematic then
            p42.Cinematic:BaitTug(p42.Right * 0 + Vector3.new(-0, -4, -0, -0) + p42.Toward * 0)
        end

        if School then
            local Hang = p42.Hang

            School:Scatter(Hang, t3.Burst, function(_, p45) -- line: 664
                -- upvalues: p42 (copy), Hang (copy)
                local v119 = (p45 - Hang) * Vector3.new(1, 0, 1)

                return (if v119.Magnitude > 0.001 then v119.Unit else p42.Right) + Vector3.new(0, 0.8, 0)
            end)
        end
    end

    if not (p42.Cues.Motes or p42.Clock < 4.1) then
        p42.Cues.Motes = true

        for _, v120 in ipairs(p42.Ready.Lights) do
            if v120.Crown then
                FX.Crown.CFrame = CFrame.new(v120.Part.Position)

                local Motes = FX.Motes
                local LocalPlayer = Players.LocalPlayer

                Motes:Emit((math.max(1, (math.floor((LocalPlayer and t2[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 10 + 0.5)))))
                break
            end
        end
    end

    if not (p42.Cues.Bite or p42.Clock < 4.8) then
        p42.Cues.Bite = true
        Lev:Play(View, "Chomp")
        Lev:Play(View, "Swish")

        if p42.Cinematic then
            p42.Cinematic:BaitTug(p42.Right * 0 + Vector3.new(-0, -5, -0, -0) + p42.Toward * 0)
        end

        if p42.Cinematic then
            p42.Cinematic.BiteTwangAt = os.clock()
        end

        local Station = View.Station

        if Station then
            FX.Tail.CFrame = CFrame.new(Station[3])

            local Glints = FX.Glints
            local LocalPlayer = Players.LocalPlayer

            Glints:Emit((math.max(1, (math.floor((LocalPlayer and t2[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) * 16 + 0.5)))))
        end
    end

    if not (p42.Cues.Button or p42.Clock < 5.5) then
        p42.Cues.Button = true
        Lev:Play(View, "Crown", 0.7, 0.6)
    end
end

function t1.Step(p46, p47, p48) -- line: 698
    -- upvalues: Players (copy), Smoothstep (copy), t1 (copy), t2 (copy), setScale (copy), placed (copy), sample (copy), stepLights (copy), stepCues (copy)
    local Cinematic = p47.Cinematic

    p47.Clock += p48

    local v125 = math.min(p48, 0.1)
    local Clock = p47.Clock

    p47.Hang = Cinematic.HangPoint or p47.Hang

    if Cinematic.AimOffset then
        Cinematic.AimOffset = Cinematic.AimOffset * math.exp(v125 * -1.5)
    end

    if p47.NextTremble <= Clock and Clock < 4.8 then
        p47.NextTremble = Clock + 0.5
        Cinematic:BaitTug((Vector3.new(0, -2.5, 0)))
    end

    if Clock >= 5.6 then
        t1.HandOff(p46, p47)
    else
        local View = p46.View

        if View then
            if type(View.Cast) == "table" then
                View.Cast.Struck = true
            end

            if View.State ~= "Hidden" or View.Model.Parent then
                p46:Hide(View)
            else
                View.HiddenFor = 0
            end
        end

        local View2, FishScale, CoilScale = p47.View, p47.FishScale, p47.CoilScale

        setScale(p47, CoilScale + (FishScale - CoilScale) * Smoothstep((Clock - 3.5) / 1.2999999999999998))

        local v127, v128 = placed(p47)
        local v129, v130 = sample(v127, v128, Clock)
        local v131 = if v130.Magnitude > 2 then v130.Unit else View2.Direction
        local v133 = View2.Direction:Lerp(v131, 1 - math.exp(-v125 / 0.1))

        if v133.Magnitude > 0.001 then
            v131 = v133.Unit
        end

        local Up, Direction2 = View2.Up, View2.Direction
        local v134 = Direction2:Cross(v131)
        local Magnitude = v134.Magnitude

        View2.Up = if not (Magnitude < 1E-06) then CFrame.fromAxisAngle(v134 / Magnitude, (math.atan2(Magnitude, (Direction2:Dot(v131))))):VectorToWorldSpace(Up) else Up

        local v137 = Vector3.new(0, 1, 0) - v131 * (Vector3.new(0, 1, 0)):Dot(v131)

        if v137.Magnitude > 0.12 then
            View2.Up = View2.Up:Lerp(v137.Unit, (math.clamp(4 * v125, 0, 1)))
        end

        View2.Up = (View2.Up - v131 * View2.Up:Dot(v131)).Unit

        local v139 = View2.Direction * Vector3.new(1, 0, 1)
        local v140 = v131 * Vector3.new(1, 0, 1)
        local v141 = Smoothstep((Clock - 4) / 0.7999999999999998)

        if v139.Magnitude > 1E-04 and v140.Magnitude > 1E-04 and v125 > 0 then
            local v145 = math.rad((math.clamp(math.deg(v139.Unit:Cross(v140.Unit):Dot((Vector3.new(0, 1, 0))) / v125) * 0.8, -22, 22))) * (1 - v141)

            View2.Roll = View2.Roll + (v145 - View2.Roll) * math.clamp(2.2 * v125, 0, 1)
        end

        View2.Beat = 0.8 * (1 - v141)
        View2.Phase += 6.283185307179586 * v125
        View2.Veil = 1 - Smoothstep(Clock / 0.4)
        View2.Arc += (v129 - View2.LastPosition).Magnitude
        View2.LastPosition = v129
        View2.Direction = v131
        p46:PushTrail(View2, CFrame.lookAt(v129, v129 + v131, View2.Up) * CFrame.Angles(0, 0, View2.Roll))

        if Clock < 4.85 then
            p46:Pose(View2)
        else
            local v148 = Smoothstep((Clock - 4.85) / 0.6500000000000004)
            local Rig = p47.Ready.Rig
            local v149 = CFrame.new(p47.Hang - p47.Turn:VectorToWorldSpace(p47.Ready.Bait1 * p47.FishScale)) * p47.Turn * CFrame.new(0, 0, p47.Ready.HeadZ1 * p47.Scale)
            local CFrames = View2.CFrames

            for i = 1, Rig.Count do
                local v150 = Rig.Behind[i]
                local v151 = Rig.Rest[i]

                CFrames[i] = p46:SampleTrail(View2, View2.Arc - v150):Lerp(v149 * CFrame.new(0, 0, v150), v148) * CFrame.new(0, 0, -v151.Position.Z) * v151
            end

            workspace:BulkMoveTo(Rig.Parts, CFrames, Enum.BulkMoveMode.FireCFrameChanged)
        end

        local FX = p47.FX

        FX.Wake.CFrame = CFrame.new(v129)

        if Clock < 3.4 then
            local Bubbles = FX.Bubbles
            local LocalPlayer = Players.LocalPlayer

            Bubbles.Rate = 26 * (LocalPlayer and t2[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1)
        end

        stepLights(p47, Clock)
        stepCues(p47, Clock)
    end
end

function t1.HandOff(p49, p50) -- line: 791
    -- upvalues: t1 (copy)
    local Fish, School = p50.Fish, p50.School
    local v152 = Fish.model and Fish.model.PrimaryPart
    local BaitAttachment = v152 and v152:FindFirstChild("BaitAttachment")
    local v153 = CFrame.new(p50.Hang - p50.Turn:VectorToWorldSpace(p50.Ready.Bait1 * p50.FishScale)) * p50.Turn

    if BaitAttachment and BaitAttachment:IsA("Attachment") then
        local v154 = Fish.model:GetPivot():PointToObjectSpace(v152.CFrame:PointToWorldSpace(BaitAttachment.Position))

        v153 = CFrame.new(p50.Hang - p50.Turn:VectorToWorldSpace(v154)) * p50.Turn
    end

    School:Lure(nil)
    School:RevealBoss(p50.Far, v153)
    p50.HandedOff = true
    t1.Release(p49)
end

function t1.Release(_) -- line: 809
    -- upvalues: Debris (copy), t1 (copy), tintOut (copy)
    local Current = t1.Current

    t1.Current = nil

    if not Current or Current.Released then
        return
    end

    Current.Released = true
    tintOut(Current)
    Current.Ready.Model:Destroy()

    if Current.Folder then
        for _, descendant in ipairs(Current.Folder:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Rate = 0
            end
        end

        Debris:AddItem(Current.Folder, 4)
    end

    local Cinematic = Current.Cinematic

    if Cinematic and Current.AimWasLocked ~= nil then
        Cinematic.AimLocked = Current.AimWasLocked
    end

    local Cinematic2 = Current.Cinematic

    Cinematic2 = Cinematic2 and Cinematic2.Sub and Cinematic2.Sub.ThrowCamera

    if Cinematic2 and Current.Looked then
        local EncounterLook = Cinematic2.EncounterLook
        local ok, result = pcall(EncounterLook, Cinematic2, 0, 0, 0.5)

        if not ok then
            warn(string.format("[LeviathanEvent.Arrival] look: %s", (tostring(result))))
        end
    end

    if not Current.School or Current.HandedOff then
        return
    end

    local Lure = Current.School.Lure
    local School = Current.School
    local ok, result = pcall(Lure, School, nil)

    if not ok then
        warn(string.format("[LeviathanEvent.Arrival] school: %s", (tostring(result))))
    end
end

function t1.Watchdog(p52) -- line: 847
    -- upvalues: Sea (copy), t1 (copy)
    local v155, v156, v157 = t1.BossFish(p52)
    local v158, v159

    if not v155 or v155.revealed then
        v159 = true
    elseif v157.HoldStart then
        v158 = t1.Current ~= nil
        v159 = false
    else
        v159 = true
    end

    if v159 or os.clock() - v157.HoldStart < 6.2 + (if v158 then 0.4 else 0) then
        return
    end

    t1.Release(p52)
    t1.DoneFor = v157.ThrowId

    local HangPoint = v157.HangPoint
    local v160 = v155.model and v155.model.PrimaryPart
    local BaitAttachment = v160 and v160:FindFirstChild("BaitAttachment")
    local v161

    if HangPoint and BaitAttachment and BaitAttachment:IsA("Attachment") then
        local v162 = CFrame.lookAt(Vector3.new(0, 0, 0), Sea.CAST_RIGHT)
        local v163 = v155.model:GetPivot():PointToObjectSpace(v160.CFrame:PointToWorldSpace(BaitAttachment.Position))

        v161 = CFrame.new(HangPoint - v162:VectorToWorldSpace(v163)) * v162
    end

    v156:RevealBoss(-Sea.CAST_RIGHT, v161)
end

function t1.Update(p53, p54) -- line: 871
    -- upvalues: t1 (copy)
    local Current = t1.Current
    local v164, v165, v166 = t1.BossFish(p53)
    local Current2

    if not Current or v164 == Current.Fish and v166.ThrowId == Current.ThrowId then
        Current2 = Current
    else
        Current2 = nil
        t1.Release(p53)
    end

    if v164 then
        local Current = Current2

        if not Current2 and not v164.revealed and t1.DoneFor ~= v166.ThrowId then
            if t1.PreparedFor ~= v166.ThrowId then
                t1.PreparedFor = v166.ThrowId
                t1.Prepare(p53, v166.ThrowId)
            end

            if v166.HoldStart then
                t1.Start(p53, v164, v165, v166)
                Current = t1.Current
            end
        end

        if Current then
            t1.Step(p53, Current, p54)
        end
    elseif t1.Ready then
        t1.Discard()
    end
end

function t1.Connect(p55) -- line: 901
    -- upvalues: RunService (copy), t1 (copy)
    RunService.Heartbeat:Connect(function(p56) -- line: 902
        -- upvalues: p55 (copy), t1 (copy)
        local Update = t1.Update
        local ok, result = pcall(Update, p55, p56)

        if not ok then
            warn(string.format("[LeviathanEvent.Arrival] stopped: %s", (tostring(result))))

            local Release = t1.Release

            pcall(Release, p55)
        end

        local Watchdog = t1.Watchdog
        local ok2, result2 = pcall(Watchdog, p55)

        if not ok2 then
            warn(string.format("[LeviathanEvent.Arrival] watchdog: %s", (tostring(result2))))
        end
    end)
end

return t1
