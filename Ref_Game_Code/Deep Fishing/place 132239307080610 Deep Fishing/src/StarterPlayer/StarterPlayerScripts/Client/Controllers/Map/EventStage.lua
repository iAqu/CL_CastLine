-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Debris = game:GetService("Debris")
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local SFXFolder = require(ReplicatedStorage.Shared.Utils.Common.SFXFolder)
local t1 = {
    "Air",
    "Close",
    "Surface",
    "Under",
    "Path"
}
local v1 = Color3.fromRGB(206, 198, 150)
local v2 = Color3.fromRGB(150, 214, 255)

Color3.fromRGB(255, 52, 36)

local v3 = Color3.fromRGB(150, 255, 190)
local v4 = Color3.fromRGB(80, 255, 196)
local t2 = {
    { 0, 0.1 },
    { 0.05, 0.55 },
    { 0.09, 0.15 },
    { 0.17, 0.5 },
    { 0.26, 0.78 },
    { 0.36, 1 }
}
local v5 = Color3.fromRGB(14, 14, 20)
local v6 = Color3.fromRGB(255, 220, 140)
local t3 = {
    Entries = {},
    Bound = false,
    Clock = 0,
    Focus = nil,
    Underwater = false,
    LandMin = nil,
    LandMax = nil,
    LandDirty = true,
    NearLive = 0
}
local v7 = Random.new()

local function between(p1) -- line: 171
    -- upvalues: v7 (copy)
    return v7:NextNumber(p1[1], p1[2])
end

local function flat(p2) -- line: 175
    local v8 = Vector3.new(p2.X, 0, p2.Z)

    if v8.Magnitude < 0.001 then
        return (Vector3.new(-1, 0, 0))
    end

    return v8.Unit
end

local function easeOut(p3) -- line: 183
    return 1 - (1 - p3) * (1 - p3)
end

local function easeBack(p4) -- line: 188
    local v9 = p4 - 1

    return v9 * 2.4 * v9 * v9 + 1 + v9 * 1.4 * v9
end

local function ns(...) -- line: 194
    local t4 = {}

    for _, v10 in ipairs({ ... }) do
        table.insert(t4, NumberSequenceKeypoint.new(v10[1], v10[2]))
    end

    return NumberSequence.new(t4)
end

local function findPath(p5, p6) -- line: 202
    for match in string.gmatch(p6, "[^%.]+") do
        p5 = p5 and p5:FindFirstChild(match)
    end

    return p5
end

local function hostPart(p7, p8) -- line: 210
    local Part = Instance.new("Part")

    Part.Name = p7
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.Parent = p8

    return Part
end

local function burstEmitter(p9, p10) -- line: 224
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0

    for v14, v15 in pairs(p10) do
        ParticleEmitter[v14] = v15
    end

    ParticleEmitter.Parent = p9

    return ParticleEmitter
end

function t3.Settings(p11) -- line: 237
    return p11.Config.EventStageConfig
end

function t3.ThrowCamera(p12) -- line: 242
    local Controllers = p12.Controllers
    local v16 = Controllers and rawget(Controllers, "ThrowCinematic")
    local v17 = v16 and rawget(v16, "Sub")

    return v17 and rawget(v17, "ThrowCamera")
end

function t3.DrawBudget(p13) -- line: 252
    -- upvalues: UserInputService (copy)
    local elapsed = os.clock()

    if p13.BudgetAt and elapsed - p13.BudgetAt < 5 then
        return p13.Budget, p13.BudgetCertain
    end

    p13.BudgetAt = elapsed

    local v18 = p13:ThrowCamera()
    local result

    if v18 and v18.DrawBudget then
        local DrawBudget = v18.DrawBudget
        local ok

        ok, result = pcall(DrawBudget, v18)

        if not ok or type(result) ~= "number" then
            result = 440
        end
    else
        result = 440
    end

    local function v19() -- line: 267
        return UserSettings():GetService("UserGameSettings").SavedQualityLevel
    end

    local ok, result2 = pcall(v19)
    local v20 = not not (ok and result2 ~= Enum.SavedQualitySetting.Automatic) or UserInputService.TouchEnabled

    p13.Budget = result
    p13.BudgetCertain = v20

    return result, v20
end

function t3.CulledBeyond(p14) -- line: 277
    local v21, v22 = p14:DrawBudget()

    if v22 then
        return v21 + 120
    end

    return 1e999
end

function t3.WestRoom(p15, p16) -- line: 284
    local v23 = p15:DrawBudget()
    local v24 = p15:ThrowCamera()
    local v25 = v24 and rawget(v24, "SideMax")

    if type(v25) ~= "number" then
        v25 = v23 * p16.SideShare
    end

    return (math.max(v23 - v25 - p16.Margin, p16.Floor))
end

function t3.WestSpan(p17, p18) -- line: 295
    if p17.WestNearest then
        return p17.WestNearest, p17.WestDeepest
    end

    local n1 = 1e999
    local n2 = 0

    for _, v27 in pairs(p17:Settings().Events) do
        local v28 = n1
        local v29 = n2

        for v30, v31 in pairs(v27.Lanes or {}) do
            if p18.Lanes[v30] then
                local v32 = v28
                local v33 = v29

                for _, v34 in ipairs(v31.Lateral) do
                    for _, v37 in ipairs(v34) do
                        if v37 < 0 then
                            v32 = math.min(v32, -v37)
                            v33 = math.max(v33, -v37)
                        end
                    end

                    v29 = v33
                    v28 = v32
                end
            end

            n2 = v29
            n1 = v28
        end
    end

    p17.WestNearest = math.min(n1, n2)
    p17.WestDeepest = n2

    return p17.WestNearest, p17.WestDeepest
end

function t3.FitWest(p19, p20) -- line: 320
    local Fit = p19:Settings().Lane.Fit
    local v40 = p19:WestRoom(Fit)
    local v41, v42 = p19:WestSpan(Fit)

    if v42 <= v40 or v42 <= v41 then
        return p20
    end

    local v44 = math.clamp((p20 - v41) / (v42 - v41), 0, 1)

    return Fit.Floor + (v40 - Fit.Floor) * v44
end

function t3.SeaY(_) -- line: 331
    -- upvalues: Sea (copy)
    return Sea.SurfaceY()
end

function t3.Quality(p22) -- line: 335
    local EventPerformanceManager = p22.EventPerformanceManager

    return EventPerformanceManager and EventPerformanceManager.Quality or 1
end

function t3.Still(p23) -- line: 343
    local EventPerformanceManager = p23.EventPerformanceManager

    if EventPerformanceManager ~= nil and EventPerformanceManager.IsMobile == true then
        return not p23:Settings().Detail.MobileMotion
    end

    return false
end

function t3.Detail(p24) -- line: 351
    local n3 = 0

    for _, v45 in pairs(p24.Entries) do
        if v45.State ~= "Sinking" then
            n3 += 1
        end
    end

    return p24:Quality() * math.max(n3, 1) ^ (-p24:Settings().Detail.StackExponent)
end

function t3.RootFolder(p25) -- line: 361
    local Folder = p25.Folder

    if Folder and Folder.Parent then
        return Folder
    end

    local Folder2 = Instance.new("Folder")

    Folder2.Name = "EventStage_Client"
    Folder2.Parent = workspace
    p25.Folder = Folder2

    return Folder2
end

function t3.RefreshLand(p26) -- line: 376
    p26.LandDirty = false
    p26.LandMin = nil
    p26.LandMax = nil

    local World = workspace:FindFirstChild("World")

    if not World then
        return
    end

    if not p26.LandWatch then
        p26.LandWatch = {
            World.ChildAdded:Connect(function() -- line: 387
                -- upvalues: p26 (copy)
                p26.LandDirty = true
            end),
            World.ChildRemoved:Connect(function() -- line: 390
                -- upvalues: p26 (copy)
                p26.LandDirty = true
            end)
        }
    end

    local v46 = p26:SeaY()
    local n4 = 1e999
    local n5 = 1e999
    local n6 = (-1e999)
    local n7 = (-1e999)

    for _, descendant in ipairs(World:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Size.Magnitude < 2000 and descendant.Position.Y > v46 - 4 then
            local Position = descendant.Position

            n4 = math.min(n4, Position.X)
            n6 = math.max(n6, Position.X)
            n5 = math.min(n5, Position.Z)
            n7 = math.max(n7, Position.Z)
        end
    end

    if n4 < n6 then
        p26.LandMin = Vector3.new(n4, 0, n5)
        p26.LandMax = Vector3.new(n6, 0, n7)
    end
end

function t3.LandDistance(p27, p28) -- line: 411
    if p27.LandDirty then
        p27:RefreshLand()
    end

    local LandMin, LandMax = p27.LandMin, p27.LandMax

    if LandMin and LandMax then
        local v49 = math.max(LandMin.X - p28.X, 0, p28.X - LandMax.X)
        local v52 = math.max(LandMin.Z - p28.Z, 0, p28.Z - LandMax.Z)

        return (math.sqrt(v49 * v49 + v52 * v52))
    end

    return 1e999
end

function t3.Begin(p29, p30, p31) -- line: 424
    -- upvalues: findPath (copy)
    local v54 = p29:Settings()
    local v55 = v54 and v54.Events[p30]
    local Stage = p31:FindFirstChild("Stage")

    if not (v55 and Stage) then
        return
    end

    p29:Drop(p30)

    local Folder = Instance.new("Folder")

    Folder.Name = p30
    Stage.Parent = Folder

    local Props = Stage:FindFirstChild("Props")

    if Props then
        Props.Parent = nil
    end

    local Seascape = Stage:FindFirstChild("Seascape")

    for v56, v57 in pairs(v55.Lift or {}) do
        local v58, v59 = string.match(v57, "^(.*)%.([^%.]+)$")
        local v60 = if v58 then findPath(p31, v58) else p31
        local v61 = v59 or v57

        if v60 and Seascape then
            for _, child in ipairs(v60:GetChildren()) do
                if child.Name == v61 then
                    child.Name = v56
                    child.Parent = Seascape
                end
            end
        end
    end

    local t5 = {
        State = "Rising",
        Presence = 0,
        Alive = true,
        FineShown = true,
        Turn = 0,
        LastBurst = 0,
        Name = p30,
        Spec = v55,
        Container = Folder,
        Stage = Stage,
        Started = p29.Clock,
        Units = {},
        Lanes = {},
        Keepouts = {},
        Spirals = {},
        Near = {},
        Hosts = {},
        HostSizes = {},
        Threads = {},
        Glows = {},
        Flashes = {},
        Sweeps = {},
        ArcTips = {},
        RodTips = {},
        Fine = {},
        FineSet = {},
        Props = Props
    }

    if not (p29.MutationEvent and p29.MutationEvent.Primed) then
        t5.Started = p29.Clock - math.max(v54.RiseTime, v54.SkyRiseTime)
    end

    if Seascape then
        p29:CollectUnits(t5, Seascape)
    end

    p29:CollectLanes(t5)
    t5.Sky = p29:CollectSky(t5, Stage:FindFirstChild("Sky"))
    p29:CollectNear(t5, Stage:FindFirstChild("Near"))
    p29:CollectDetail(t5)
    Folder.Parent = p29:RootFolder()
    p29.Entries[p30] = t5

    local EventPerformanceManager = p29.EventPerformanceManager

    if EventPerformanceManager then
        EventPerformanceManager:Apply(Stage, nil, false, p30)
    end

    p29:StartMoments(t5)
    p29:Bind()

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        p29.CameraPosition = p29.CameraPosition or CurrentCamera.CFrame.Position
        p29:StepLane(CurrentCamera.CFrame.Position)
    end

    p29:StepMotion(0, true)
    p29:StepSky(0)
    p29:StepRates()
end

local function collectEmitters(p32) -- line: 531
    local t6 = {}

    for _, descendant in ipairs(p32:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            table.insert(t6, descendant)
        end
    end

    return t6
end

local function isFine(p33, p34) -- line: 542
    for _, v62 in ipairs(p34 or {}) do
        if string.sub(p33, 1, #v62) == v62 then
            return true
        end
    end

    return false
end

local function collectBeams(p35, p36) -- line: 554
    -- upvalues: isFine (copy)
    local t7 = {}
    local n8 = 0

    for _, descendant in ipairs(p35:GetDescendants()) do
        if descendant:IsA("Beam") and string.sub(descendant.Name, 1, 5) ~= "Flash" and not isFine(descendant.Name, p36) then
            local v64 = descendant.Name == "Rain"

            if v64 then
                n8 += 1
            end

            table.insert(t7, {
                Beam = descendant,
                Rain = v64,
                Rank = if v64 then n8 * 7 % 20 / 20 else 0
            })
        end
    end

    return t7
end

local function byDetail(p37, p38) -- line: 571
    if p37 >= 0.8 then
        return p38.High
    end

    if p37 >= 0.5 then
        return p38.Medium
    end

    return p38.Low
end

local t9 = {
    Next = 1,
    Running = false,
    Queue = {}
}

local function tearDown(p39) -- line: 583
    -- upvalues: t9 (copy)
    local Queue = t9.Queue
    local Descendants = p39:GetDescendants()

    for i = #Descendants, 1, -1 do
        table.insert(Queue, Descendants[i])
    end

    table.insert(Queue, p39)

    if t9.Running then
        return
    end

    t9.Running = true
    task.defer(function() -- line: 594
        -- upvalues: Queue (copy), t9 (copy)
        while t9.Next <= #Queue do
            local v66 = os.clock() + 0.001

            repeat
                Queue[t9.Next]:Destroy()
                t9.Next += 1
            until t9.Next > #Queue or v66 <= os.clock()

            task.wait()
        end

        table.clear(Queue)
        t9.Next = 1
        t9.Running = false
    end)
end

function t3.CollectUnits(_, p41, p42) -- line: 609
    -- upvalues: v7 (copy), collectEmitters (copy), collectBeams (copy)
    for _, child in ipairs(p42:GetChildren()) do
        local v67 = p41.Spec.Motion and p41.Spec.Motion[child.Name] or {
            Kind = "Static"
        }

        for _, child in ipairs(child:GetChildren()) do
            local PrimaryPart, v68, v69

            if child:IsA("Model") then
                PrimaryPart = child.PrimaryPart

                local _, BoundingBox = child:GetBoundingBox()

                v68 = BoundingBox.Y + 6
                v69 = math.max(BoundingBox.X, BoundingBox.Z) / 2
            elseif child:IsA("BasePart") then
                v68 = math.max(child.Size.X, child.Size.Y, child.Size.Z) + 6
                PrimaryPart = child
                v69 = math.max(child.Size.X, child.Size.Z) / 2
            else
                v68 = 10
                v69 = 10
            end

            if PrimaryPart then
                PrimaryPart.Anchored = true

                local t10 = {
                    EmittersOn = true,
                    Root = PrimaryPart,
                    Model = child,
                    Base = PrimaryPart.CFrame,
                    Motion = v67,
                    Depth = v68,
                    Reach = v69,
                    Phase = v7:NextNumber(0, 6.283185307179586)
                }

                if v67.Period then
                    local Period = v67.Period

                    t10.Period = v7:NextNumber(Period[1], Period[2])
                else
                    t10.Period = 8
                end

                t10.YawSign = v7:NextNumber() < 0.5 and -1 or 1
                t10.Stagger = v7:NextInteger(0, 5)
                t10.Emitters = collectEmitters(child)
                t10.Beams = collectBeams(child, p41.Spec.Fine)

                if v67.Kind == "Sway" then
                    t10.Pivot = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y / 2, 0)
                    t10.PivotToBase = t10.Pivot:Inverse() * PrimaryPart.CFrame

                    local v70 = v7:NextNumber(0, 6.283185307179586)

                    t10.Axis = Vector3.new(math.cos(v70), 0, (math.sin(v70)))
                end

                table.insert(p41.Units, t10)

                local v73 = (v67.Kind == "Sail" or v67.Kind == "Wander" or v67.Kind == "Chase") and v67.Radius or 0

                table.insert(p41.Keepouts, {
                    Position = Vector3.new(PrimaryPart.Position.X, 0, PrimaryPart.Position.Z),
                    Radius = v69 + v73
                })

                for _, child in ipairs(PrimaryPart:GetChildren()) do
                    if child:IsA("Attachment") and string.sub(child.Name, 1, 6) == "Spiral" then
                        table.insert(p41.Spirals, {
                            Attachment = child,
                            Base = child.CFrame,
                            Unit = t10
                        })
                    end
                end
            end
        end
    end
end

function t3.CollectLanes(_, p44) -- line: 672
    -- upvalues: v7 (copy), collectEmitters (copy), collectBeams (copy)
    for v74, v75 in pairs(p44.Spec.Lanes or {}) do
        local v76 = p44.Stage:FindFirstChild(v74)

        if v76 then
            local t13 = {}

            for _, child in ipairs(v76:GetChildren()) do
                if child:IsA("Model") and child.PrimaryPart then
                    table.insert(t13, child)
                end
            end

            table.sort(t13, function(p45, p46) -- line: 684
                return p45.Name < p46.Name
            end)

            local v77 = v75.Motion or {
                Kind = "Static"
            }
            local v78 = v75.Grow or {}
            local t14 = {}

            for v79, v80 in ipairs(t13) do
                local PrimaryPart = v80.PrimaryPart

                PrimaryPart.Anchored = true

                local _, BoundingBox = v80:GetBoundingBox()
                local t15 = {
                    Lane = true,
                    Presence = 0,
                    Dirty = true,
                    ScaleShown = 1,
                    EmittersOn = true,
                    Root = PrimaryPart,
                    Model = v80,
                    Base = PrimaryPart.CFrame,
                    Motion = v77,
                    Depth = BoundingBox.Y + 6
                }

                t15.Reach = math.max(BoundingBox.X, BoundingBox.Z) / 2
                t15.Phase = v7:NextNumber(0, 6.283185307179586)

                if v77.Period then
                    local Period = v77.Period

                    t15.Period = v7:NextNumber(Period[1], Period[2])
                else
                    t15.Period = 8
                end

                t15.YawSign = v7:NextNumber() < 0.5 and -1 or 1
                t15.Stagger = v7:NextInteger(0, 5)
                t15.LaneIndex = v79 - 1
                t15.Style = v78.Style or "Rise"
                t15.GrowTime = v78.Time or 1
                t15.Pop = v78.Ease == "Back"
                t15.PivotY = v78.PivotY or 0
                t15.BaseScale = v80:GetScale()
                t15.Emitters = collectEmitters(v80)
                t15.Beams = collectBeams(v80, p44.Spec.Fine)

                if v77.Kind == "Sway" then
                    local v81 = v7:NextNumber(0, 6.283185307179586)

                    t15.Axis = Vector3.new(math.cos(v81), 0, (math.sin(v81)))
                end

                table.insert(p44.Units, t15)
                table.insert(t14, t15)

                for _, child in ipairs(PrimaryPart:GetChildren()) do
                    if child:IsA("Attachment") and string.sub(child.Name, 1, 6) == "Spiral" then
                        table.insert(p44.Spirals, {
                            Attachment = child,
                            Base = child.CFrame,
                            Unit = t15
                        })
                    end
                end
            end

            table.insert(p44.Lanes, {
                Name = v74,
                Spec = v75,
                Units = t14
            })
        end
    end
end

local function pieceOf(p47, p48) -- line: 738
    while true do
        if not p48.Parent or p48.Parent == p47 then
            return p48
        end

        local Parent = p48.Parent

        if not (p48:IsA("Model") and Parent:IsA("Folder")) then
            p48 = Parent
            continue
        end

        break
    end

    return p48
end

function t3.CollectDetail(_, p50) -- line: 753
    -- upvalues: v7 (copy), isFine (copy), pieceOf (copy)
    local Sky = p50.Stage:FindFirstChild("Sky")
    local v85 = p50.Spec.Spins or {}
    local t18 = {}
    local t19 = {}

    for _, descendant in ipairs(p50.Stage:GetDescendants()) do
        local v86 = Sky ~= nil and descendant:IsDescendantOf(Sky)

        if descendant:IsA("BasePart") then
            local Name = descendant.Name
            local v87 = string.sub(Name, 1, 5) == "Blink"

            if v87 then
                table.insert(p50.Glows, {
                    Depth = 0.55,
                    Duty = 0.35,
                    Shown = -1,
                    Part = descendant,
                    Base = descendant.Transparency,
                    Blink = v87,
                    Speed = v7:NextNumber(0.55, 0.85),
                    Phase = v7:NextNumber(0, 6.283185307179586),
                    Sky = v86
                })
            elseif string.sub(Name, 1, 5) == "Pulse" then
                table.insert(p50.Glows, {
                    Depth = 0.55,
                    Duty = 0.35,
                    Shown = -1,
                    Part = descendant,
                    Base = descendant.Transparency,
                    Blink = v87,
                    Speed = v7:NextNumber(1.1, 2.4),
                    Phase = v7:NextNumber(0, 6.283185307179586),
                    Sky = v86
                })
            elseif Name == "Cloud" and not v86 then
                table.insert(t18, descendant)
            end
        elseif descendant:IsA("Attachment") then
            if descendant.Name == "ArcTip" then
                table.insert(p50.ArcTips, descendant)
            elseif not v86 then
                for v88, v89 in pairs(v85) do
                    if string.sub(descendant.Name, 1, #v88) == v88 then
                        table.insert(p50.Sweeps, {
                            Attachment = descendant,
                            Base = descendant.CFrame,
                            Rate = v89 * (string.find(descendant.Name, "Rev", 1, true) and -1 or 1)
                        })
                        break
                    end
                end
            end
        elseif descendant:IsA("Beam") then
            if string.sub(descendant.Name, 1, 5) ~= "Flash" or v86 then
                if isFine(descendant.Name, p50.Spec.Fine) then
                    table.insert(p50.Fine, descendant)
                    p50.FineSet[descendant] = true
                end
            elseif descendant.Attachment0 and descendant.Attachment1 then
                table.insert(t19, descendant)
            elseif isFine(descendant.Name, p50.Spec.Fine) then
                table.insert(p50.Fine, descendant)
                p50.FineSet[descendant] = true
            end
        end

        if descendant:IsA("BasePart") and descendant.Name == "RodTip" then
            table.insert(p50.RodTips, descendant)
        end
    end

    for _, v91 in ipairs(t19) do
        local v92 = pieceOf(p50.Stage, v91)
        local v93 = (v91.Attachment0.WorldPosition + v91.Attachment1.WorldPosition) / 2
        local t23 = {}

        for _, v94 in ipairs(t18) do
            if v94:IsDescendantOf(v92) then
                table.insert(t23, v94)
            end
        end

        table.sort(t23, function(p51, p52) -- line: 816
            -- upvalues: v93 (copy)
            return (p51.Position - v93).Magnitude < (p52.Position - v93).Magnitude
        end)

        local t24 = {
            Token = 0,
            Beam = v91,
            Tint = v91.Color.Keypoints[1].Value,
            Clouds = {}
        }

        v91.Enabled = false

        for i = 1, math.min(2, #t23) do
            table.insert(t24.Clouds, {
                Part = t23[i],
                Color = t23[i].Color
            })
        end

        table.insert(p50.Flashes, t24)
    end
end

function t3.CollectSky(p53, p54, p55) -- line: 829
    -- upvalues: v7 (copy)
    if not (p55 and p55:IsA("Model") and p55.PrimaryPart) then
        return nil
    end

    local Sky = p54.Spec.Sky
    local v96 = p53:Settings()
    local PrimaryPart = p55.PrimaryPart

    PrimaryPart.Anchored = true

    local t26 = {
        Alpha = -1,
        DayAlpha = -1,
        NightAlpha = -1,
        Root = PrimaryPart,
        Relative = CFrame.new(v96.SkyOrigin):Inverse() * PrimaryPart.CFrame,
        Rises = not (Sky and Sky.Rise == false),
        Celestial = Sky ~= nil and Sky.Celestial == true,
        DayBeams = {},
        NightBeams = {},
        Shown = {},
        Beams = {},
        Rays = {},
        Tails = {},
        Spins = {},
        Twinkles = {}
    }

    for _, descendant in ipairs(p55:GetDescendants()) do
        if descendant:IsA("Beam") then
            local Name = descendant.Name

            if string.sub(Name, 1, 4) == "Star" then
                table.insert(t26.Twinkles, {
                    Shown = -1,
                    Beam = descendant,
                    Base = descendant.Transparency.Keypoints[1].Value,
                    Phase = v7:NextNumber(0, 6.283185307179586),
                    Speed = v7:NextNumber(1.5, 3.2)
                })
            else
                t26.Beams[descendant] = descendant.Transparency

                if string.sub(Name, 1, 3) == "Day" then
                    t26.DayBeams[descendant] = true
                elseif string.sub(Name, 1, 5) == "Night" then
                    t26.NightBeams[descendant] = true
                end
            end
        elseif descendant:IsA("Attachment") then
            local Name = descendant.Name

            if string.sub(Name, 1, 3) == "Ray" then
                local v97 = tonumber(string.match(Name, "(%d+)_%d+$")) or 0

                table.insert(t26.Rays, {
                    Attachment = descendant,
                    Base = descendant.CFrame,
                    Top = string.sub(Name, 1, 6) == "RayTop",
                    Wave = v97 * 1.7
                })
            elseif string.sub(Name, 1, 4) == "Tail" then
                table.insert(t26.Tails, {
                    Attachment = descendant,
                    Base = descendant.CFrame,
                    Weight = string.find(Name, "Notch", 1, true) and 0.6 or 1
                })
            elseif string.sub(Name, 1, 4) == "Spin" then
                local SkySpin = p54.Spec.SkySpin

                if type(SkySpin) == "table" then
                    SkySpin = SkySpin[descendant.Parent.Name]
                end

                if SkySpin then
                    local Spins = t26.Spins
                    local t30 = {
                        Attachment = descendant,
                        Base = descendant.CFrame
                    }

                    if string.sub(Name, 1, 7) == "SpinRev" then
                        SkySpin = -SkySpin
                    end

                    t30.Rate = SkySpin
                    table.insert(Spins, t30)
                end
            end
        end
    end

    return t26
end

function t3.CollectNear(_, p57, p58) -- line: 914
    -- upvalues: t1 (copy)
    if not p58 then
        return
    end

    for _, v98 in ipairs(t1) do
        local v99 = p58:FindFirstChild(v98)

        if v99 then
            local Container = p57.Container
            local Part = Instance.new("Part")

            Part.Name = v98
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.CastShadow = false
            Part.Transparency = 1
            Part.Size = Vector3.new(1, 1, 1)
            Part.Parent = Container
            p57.Hosts[v98] = Part

            local t31 = {}

            for _, child in ipairs(v99:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    local clone = child:Clone()

                    clone.Enabled = false
                    clone.LockedToPart = false
                    clone.Parent = Part
                    table.insert(t31, {
                        Scale = 1,
                        Emitter = clone,
                        Rate = child.Rate,
                        Life = (child.Lifetime.Min + child.Lifetime.Max) / 2,
                        Size = child.Size
                    })
                end
            end

            p57.Near[v98] = t31
        end
    end

    p58:Destroy()
end

function t3.Finish(p59, p60) -- line: 946
    local v100 = p59.Entries[p60]

    if v100 and v100.State ~= "Sinking" then
        local v101 = p59:Settings()

        v100.State = "Sinking"
        v100.Ended = p59.Clock
        v100.Alive = false

        for _, descendant in ipairs(v100.Stage:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false
            end
        end

        for _, v102 in pairs(v100.Near) do
            for _, v103 in ipairs(v102) do
                v103.Emitter.Enabled = false
            end
        end

        local EventPerformanceManager = p59.EventPerformanceManager

        if EventPerformanceManager then
            EventPerformanceManager:Release(v100.Stage)
        end

        task.delay(math.max(v101.SinkTime, v101.SkyRiseTime) + 3, function() -- line: 973
            -- upvalues: p59 (copy), p60 (copy), v100 (copy)
            if p59.Entries[p60] == v100 then
                p59:Drop(p60)
            end
        end)
    end
end

function t3.Drop(p61, p62) -- line: 980
    -- upvalues: tearDown (copy)
    local v104 = p61.Entries[p62]

    if not v104 then
        return
    end

    p61.Entries[p62] = nil
    v104.Alive = false

    for _, v105 in ipairs(v104.Threads) do
        local cancel = task.cancel

        pcall(cancel, v105)
    end

    table.clear(v104.Threads)

    if v104.Sky then
        v104.Sky.Root.CFrame -= Vector3.new(0, 5000, 0)
    end

    for _, child in ipairs(v104.Container:GetChildren()) do
        if child ~= v104.Stage then
            child:Destroy()
        end
    end

    tearDown(v104.Container)

    if v104.Props then
        v104.Props:Destroy()
    end

    if next(p61.Entries) == nil then
        p61:Unbind()
    end
end

function t3.Bind(p63) -- line: 1012
    -- upvalues: RunService (copy)
    if p63.Bound then
        return
    end

    p63.Bound = true
    p63.MotionClock = 0
    p63.DetailClock = 0
    p63.RateClock = 0
    p63.FadeClock = 0
    p63.StepConnection = RunService.PreRender:Connect(function(p64) -- line: 1022
        -- upvalues: p63 (copy)
        p63:Step(p64)
    end)
end

function t3.Unbind(p65) -- line: 1027
    if p65.Bound then
        p65.Bound = false

        if p65.StepConnection then
            p65.StepConnection:Disconnect()
            p65.StepConnection = nil
        end
    end
end

function t3.Alpha(p66, p67, p68) -- line: 1039
    if p67.State == "Sinking" then
        return 1 - math.clamp((p66.Clock - p67.Ended) / p68, 0, 1)
    end

    return (math.clamp((p66.Clock - p67.Started) / p68, 0, 1))
end

function t3.SkyAlpha(p69, p70) -- line: 1046
    local Spec = p70.Spec
    local SkyRiseTime = p69:Settings().SkyRiseTime

    return p69:Alpha(p70, if p70.State == "Sinking" then Spec.SkySinkTime or SkyRiseTime else Spec.SkyRiseTime or SkyRiseTime)
end

function t3.Step(p71, p72) -- line: 1052
    p71.Clock += p72

    local v108 = p71:Settings()

    for v109, v110 in pairs(p71.Entries) do
        if not v110.Container.Parent then
            p71:Drop(v109)
        end
    end

    if p71.Bound then
        p71:StepCamera(p72)
        p71:StepSky(p72)
        p71.MotionClock += p72

        if p71.MotionClock >= 1 / (v108.MotionHz * (if p71:Quality() < 0.5 then 0.5 else 1)) then
            p71:StepMotion(p71.MotionClock, false)
            p71.MotionClock = 0
        end

        p71.DetailClock += p72

        if p71.DetailClock >= 1 / v108.DetailHz then
            p71:StepDetail()
            p71.DetailClock = 0
        end

        p71.FadeClock += p72

        if p71.FadeClock >= 0.1 then
            p71:StepFades()
            p71.FadeClock = 0
        end

        p71.RateClock += p72

        if p71.RateClock >= 0.25 then
            p71:StepRates()
            p71.RateClock = 0
        end
    end
end

function t3.CrossSurface(p73, p74) -- line: 1097
    for _, v111 in pairs(p73.Entries) do
        for v112, v113 in pairs(v111.Near) do
            if v112 == "Under" ~= p74 then
                for _, v114 in ipairs(v113) do
                    v114.Emitter.Enabled = false
                    v114.Emitter:Clear()
                end
            end
        end
    end
end

function t3.StepCamera(p75, p76) -- line: 1110
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local Near = p75:Settings().Near
    local _CFrame = CurrentCamera.CFrame
    local CFramePosition, LookVector = _CFrame.Position, _CFrame.LookVector
    local v115 = p75:SeaY()
    local v116 = CFramePosition.Y < v115 - 0.5

    if v116 ~= p75.Underwater then
        p75:CrossSurface(v116)
    end

    p75.Underwater = v116

    local v117 = p75.CameraVelocity or Vector3.new(0, 0, 0)
    local LastCameraPosition = p75.LastCameraPosition

    if LastCameraPosition and p76 > 0 then
        local v118 = (CFramePosition - LastCameraPosition) / p76

        v117 = if v118.Magnitude > Near.CutSpeed then Vector3.new(0, 0, 0) else v117:Lerp(Vector3.new(v118.X, 0, v118.Z), (math.min(p76 * 6, 1)))
    end

    p75.CameraVelocity = v117
    p75.LastCameraPosition = CFramePosition

    local v121 = v117 * Near.Lead
    local v122

    if LookVector.Y < -0.05 then
        local v123 = (v115 - CFramePosition.Y) / LookVector.Y

        if v123 > 0 then
            v122 = CFramePosition + LookVector * math.min(v123, Near.SurfaceReach)
        end
    end

    if not v122 then
        local v124 = Vector3.new(LookVector.X, 0, LookVector.Z)

        v122 = CFramePosition + (if v124.Magnitude < 0.001 then Vector3.new(-1, 0, 0) else v124.Unit) * 120
    end

    local v125 = Vector3.new(v122.X, v115, v122.Z)

    p75.Focus = v125
    p75.Grow = math.clamp((CFramePosition - v125).Magnitude / Near.SizeReference, 1, Near.SizeMax)

    local v127 = math.sqrt(p75.Grow)

    p75.CameraPosition = CFramePosition

    local v128 = Vector3.new(LookVector.X, 0, LookVector.Z)

    if v128.Magnitude < 0.001 then
        p75.CameraFlatLook = Vector3.new(-1, 0, 0)
    else
        p75.CameraFlatLook = v128.Unit
    end

    local RightVector = _CFrame.RightVector
    local v129 = Vector3.new(RightVector.X, 0, RightVector.Z)

    if v129.Magnitude < 0.001 then
        p75.CameraFlatRight = Vector3.new(-1, 0, 0)
    else
        p75.CameraFlatRight = v129.Unit
    end

    p75:StepLane(CFramePosition)

    local CameraFlatLook = p75.CameraFlatLook
    local v131 = (math.abs(CameraFlatLook.X) * Near.AirSize.X + math.abs(CameraFlatLook.Z) * Near.AirSize.Z) / 2
    local v133 = v121 - CameraFlatLook * math.min(v121:Dot(CameraFlatLook), 0)
    local v135 = CFrame.new(CFramePosition + v133 + CameraFlatLook * (Near.AirGap + v131) + Vector3.new(0, Near.AirLift, 0))
    local v137 = (math.abs(CameraFlatLook.X) * Near.CloseSize.X + math.abs(CameraFlatLook.Z) * Near.CloseSize.Z) / 2
    local v139 = CFrame.new(CFramePosition + v133 + CameraFlatLook * (Near.CloseGap + v137) + Vector3.new(0, Near.CloseLift, 0))
    local v140 = CFrame.new(v125 + v121 + Vector3.new(0, 0.3, 0))
    local v141 = CFrame.new(CFramePosition + LookVector * Near.UnderOffset)
    local v144 = Vector3.new(Near.SurfaceSize.X * v127, Near.SurfaceSize.Y, Near.SurfaceSize.Z * v127)
    local v145 = Vector3.new(Near.PathWidth, 0.2, Near.PathLength)
    local t33 = {}
    local t34 = {}

    local function place(p77, p78, p79, p80) -- line: 1186
        -- upvalues: t33 (copy), t34 (copy)
        local v146 = p77.Hosts[p78]

        if not v146 then
            return
        end

        local HostSizes = p77.HostSizes
        local v147 = HostSizes[p78]

        if not v147 or (v147 - p79).Magnitude > 0.5 then
            HostSizes[p78] = p79
            v146.Size = p79
        end

        table.insert(t33, v146)
        table.insert(t34, p80)
    end

    for _, v148 in pairs(p75.Entries) do
        local AirSize = Near.AirSize
        local Air = v148.Hosts.Air

        if Air then
            local HostSizes = v148.HostSizes
            local Air2 = HostSizes.Air

            if not Air2 or (Air2 - AirSize).Magnitude > 0.5 then
                HostSizes.Air = AirSize
                Air.Size = AirSize
            end

            table.insert(t33, Air)
            table.insert(t34, v135)
        end

        local CloseSize = Near.CloseSize
        local Close = v148.Hosts.Close

        if Close then
            local HostSizes = v148.HostSizes
            local Close2 = HostSizes.Close

            if not Close2 or (Close2 - CloseSize).Magnitude > 0.5 then
                HostSizes.Close = CloseSize
                Close.Size = CloseSize
            end

            table.insert(t33, Close)
            table.insert(t34, v139)
        end

        local Surface = v148.Hosts.Surface

        if Surface then
            local HostSizes = v148.HostSizes
            local Surface2 = HostSizes.Surface

            if not Surface2 or (Surface2 - v144).Magnitude > 0.5 then
                HostSizes.Surface = v144
                Surface.Size = v144
            end

            table.insert(t33, Surface)
            table.insert(t34, v140)
        end

        local UnderSize = Near.UnderSize
        local Under = v148.Hosts.Under

        if Under then
            local HostSizes = v148.HostSizes
            local Under2 = HostSizes.Under

            if not Under2 or (Under2 - UnderSize).Magnitude > 0.5 then
                HostSizes.Under = UnderSize
                Under.Size = UnderSize
            end

            table.insert(t33, Under)
            table.insert(t34, v141)
        end

        local PathToward = v148.Spec.PathToward or v148.Sky and v148.Sky.Root.Position - CFramePosition

        if PathToward then
            local v149 = Vector3.new(PathToward.X, 0, PathToward.Z)
            local v150 = if v149.Magnitude < 0.001 then Vector3.new(-1, 0, 0) else v149.Unit
            local v152 = Vector3.new(CFramePosition.X, v115 + 0.3, CFramePosition.Z) + v150 * 30 + v150 * (Near.PathLength / 2)
            local v153 = CFrame.lookAt(v152, v152 + v150)
            local Path = v148.Hosts.Path

            if Path then
                local HostSizes = v148.HostSizes
                local Path2 = HostSizes.Path

                if not Path2 or (Path2 - v145).Magnitude > 0.5 then
                    HostSizes.Path = v145
                    Path.Size = v145
                end

                table.insert(t33, Path)
                table.insert(t34, v153)
            end
        end
    end

    if #t33 > 0 then
        workspace:BulkMoveTo(t33, t34, Enum.BulkMoveMode.FireCFrameChanged)
    end
end

function t3.Blocked(p81, p82, p83) -- line: 1220
    local v154 = Vector3.new(p82.X, 0, p82.Z)

    for _, v155 in pairs(p81.Entries) do
        for _, v156 in ipairs(v155.Keepouts) do
            if (v156.Position - v154).Magnitude < v156.Radius + p83 + 10 then
                return true
            end
        end
    end

    return false
end

function t3.StepLane(p84, p85) -- line: 1239
    local Lane = p84:Settings().Lane

    if not Lane then
        return
    end

    local Axis = Lane.Axis
    local v157 = Axis:Cross((Vector3.new(0, 1, 0)))
    local v158 = (p85 - Lane.Origin):Dot(Axis)
    local v159 = (p84.CameraVelocity or Vector3.new(0, 0, 0)).Magnitude > (Lane.StillSpeed or 60)
    local ViewRange = p84:Settings().Detail.ViewRange
    local Fit = Lane.Fit
    local v160 = p84:CulledBeyond()

    for _, v161 in pairs(p84.Entries) do
        for _, v162 in ipairs(v161.Lanes) do
            local v163 = Fit ~= nil and Fit.Lanes[v162.Name] == true
            local v164 = #v162.Units

            if v164 ~= 0 then
                local Spec = v162.Spec
                local Spacing = Spec.Spacing
                local v165 = Spec.Start or 0
                local v166 = Spec.Behind or Lane.Behind
                local v167 = Spec.Ahead or Lane.Ahead
                local v170 = math.max(math.ceil((v158 - v166 - v165) / Spacing), 0)

                for _, v171 in ipairs(v162.Units) do
                    local v172 = v170 + (v171.LaneIndex - v170) % v164

                    if v172 ~= v171.Slot then
                        v171.Slot = v172

                        local v173 = Random.new(v172 * 7919 + (Spec.Seed or 1))
                        local v174 = Spec.Lateral[v172 % #Spec.Lateral + 1]
                        local v175 = v173:NextNumber(v174[1], v174[2])

                        if v163 and v175 < 0 then
                            v175 = -p84:FitWest(-v175)
                        end

                        local v176 = v173:NextNumber(-(Spec.Jitter or 0), Spec.Jitter or 0)

                        v171.SlotAlong = v165 + v172 * Spacing + v176

                        local v177 = Lane.Origin + Axis * v171.SlotAlong + v157 * v175

                        v171.Base = CFrame.new(v177) * CFrame.Angles(0, v173:NextNumber(0, 6.283185307179586), 0)
                        v171.Phase = v173:NextNumber(0, 6.283185307179586)
                        v171.Blocked = p84:Blocked(v177, v171.Reach)
                        v171.GrowStart = nil
                        v171.Presence = 0
                        v171.Dirty = true
                    end

                    local v178 = if v159 then v167 else ViewRange

                    if not v171.GrowStart and not v171.Blocked and v171.SlotAlong - v158 <= v178 then
                        v171.GrowStart = p84.Clock

                        if p84.CameraPosition ~= nil and v160 < (v171.Base.Position - p84.CameraPosition).Magnitude then
                            v171.GrowStart -= v171.GrowTime
                        elseif not v159 or p84:InView(v171) then
                            p84:GrowBurst(v161, Spec, v171)
                        else
                            v171.GrowStart -= v171.GrowTime
                        end
                    end

                    local v179 = if v171.GrowStart then math.clamp((p84.Clock - v171.GrowStart) / v171.GrowTime, 0, 1) else 0

                    if v179 ~= v171.Presence then
                        v171.Presence = v179
                        v171.Dirty = true
                    end
                end
            end
        end
    end
end

function t3.InView(_, p87) -- line: 1313
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return true
    end

    local v183 = CurrentCamera:WorldToViewportPoint(p87.Base.Position + Vector3.new(0, math.max(p87.PivotY, p87.Depth * 0.5), 0))

    if v183.Z <= 0 then
        return false
    end

    local ViewportSize = CurrentCamera.ViewportSize

    if v183.X > -ViewportSize.X * 0.25 and v183.X < ViewportSize.X * 1.25 and v183.Y > -ViewportSize.Y * 0.25 then
        return v183.Y < ViewportSize.Y * 1.25
    end

    return false
end

function t3.GrowBurst(p88, p89, p90, p91) -- line: 1328
    local v184 = p90.Grow and p90.Grow.Burst
    local CameraPosition = p88.CameraPosition

    if v184 and CameraPosition and p89.State ~= "Sinking" and not (p88.Clock - p89.LastBurst < 0.5) then
        local v186 = Vector3.new(p91.Base.Position.X, p88:SeaY(), p91.Base.Position.Z)

        if (v186 - CameraPosition).Magnitude > 935 then
            return
        end

        p89.LastBurst = p88.Clock
        p88:SeaBurst(p89.Container, v186, v184, (math.clamp(p91.Reach / 8, 1.5, 5)))
    end
end

function t3.StepSky(p92, p93) -- line: 1342
    local CameraPosition = p92.CameraPosition or workspace.CurrentCamera and workspace.CurrentCamera.CFrame.Position

    if not CameraPosition then
        return
    end

    local v188 = p92:Settings()
    local SkyOrigin = v188.SkyOrigin
    local v189 = CFrame.new(CameraPosition.X, SkyOrigin.Y, CameraPosition.Z)
    local v192 = v189 + Vector3.new(0, math.max(CameraPosition.Y - SkyOrigin.Y, 0), 0)
    local v193 = p92.MutationEvent and p92.MutationEvent.SkySuppressed
    local t35 = {}
    local t36 = {}

    for _, v194 in pairs(p92.Entries) do
        local Sky = v194.Sky

        if Sky then
            local v195 = p92:SkyAlpha(v194)
            local v196 = 1 - (1 - v195) * (1 - v195)
            local v197 = if Sky.Celestial then v192 else v189
            local Swim = v194.Spec.Swim
            local v198

            if Swim then
                local v199 = p92.Clock * 3.141592653589793 * 2 / Swim.Period
                local v200 = math.rad(Swim.Swing) * math.sin(v199)
                local v201 = if math.cos(v199) >= 0 then 0 else 3.141592653589793

                v194.Turn = v194.Turn + (v201 - v194.Turn) * math.min(p93 * 1.1, 1)

                local v205 = Swim.Bob * math.sin(p92.Clock * 3.141592653589793 * 2 / Swim.BobPeriod)

                v198 = v197 * CFrame.Angles(0, -v200, 0) * Sky.Relative * CFrame.new(0, v205, 0) * CFrame.Angles(0, v194.Turn, 0)
            else
                v198 = v197 * Sky.Relative
            end

            if Sky.Rises then
                v198 -= Vector3.new(0, v188.SkyDepth * (1 - v196), 0)
            end

            if v193 or p92:EntryIntensity(v194) < 1 then
                v198 -= Vector3.new(0, 5000, 0)
            end

            local Last = Sky.Last

            if not Last or not ((Last.Position - v198.Position).Magnitude < 0.05) or not (Last.LookVector:Dot(v198.LookVector) > 0.999999) then
                Sky.Last = v198
                table.insert(t35, Sky.Root)
                table.insert(t36, v198)
            end
        end
    end

    if #t35 > 0 then
        workspace:BulkMoveTo(t35, t36, Enum.BulkMoveMode.FireCFrameChanged)
    end
end

function t3.UnitPose(_, p95, p96) -- line: 1402
    local Motion = p95.Motion
    local Kind = Motion.Kind
    local Base = p95.Base

    if Kind == "Bob" then
        local v207 = 6.283185307179586 / p95.Period
        local v209 = math.rad(Motion.Tilt or 0)

        return Base * CFrame.new(0, (Motion.Amp or 0) * math.sin(v207 * p96 + p95.Phase), 0) * CFrame.Angles(v209 * math.sin(v207 * 0.8 * p96 + p95.Phase * 1.3), math.rad((Motion.Yaw or 0) * p95.YawSign) * p96, v209 * math.sin(v207 * 0.63 * p96 + p95.Phase * 0.7))
    end

    if Kind == "Sway" then
        local v221 = math.rad(Motion.Angle or 0) * math.sin(6.283185307179586 / p95.Period * p96 + p95.Phase)

        return (p95.Pivot or Base) * CFrame.fromAxisAngle(p95.Axis, v221) * (p95.PivotToBase or CFrame.identity)
    end

    if Kind == "Track" then
        local v222 = (Motion.Span or 0) / 2
        local v223 = (Motion.Speed or 1) / math.max(v222, 1)

        return Base + Base.LookVector * v222 * math.sin(v223 * p96 + p95.Phase)
    end

    if Kind == "Wander" then
        local v226 = 6.283185307179586 / p95.Period
        local v227 = Motion.Radius or 0

        return Base + Vector3.new(math.cos(v226 * p96 + p95.Phase) - math.cos(p95.Phase), 0, math.sin(v226 * p96 + p95.Phase) - math.sin(p95.Phase)) * v227
    end

    if Kind == "Hop" then
        local v234 = Motion.Time or 0.32
        local v235 = (p96 + p95.Phase * p95.Period / 6.283185307179586) % p95.Period
        local v236 = if v235 < v234 then (Motion.Amp or 1) * math.sin(3.141592653589793 * v235 / v234) else 0
        local v242 = math.rad(Motion.Waddle or 5) * math.sin(p96 * 7 + p95.Phase)
        local v246 = math.rad(Motion.Turn or 35) * math.sin(p96 * 0.35 + p95.Phase * 2)

        return Base * CFrame.new(0, v236, 0) * CFrame.Angles(0, v246, v242)
    end

    if Kind == "Sail" then
        local v248 = math.max(Motion.Radius or 100, 1)
        local v249 = (Motion.Speed or 4) / v248 * p96 * p95.YawSign + p95.Phase
        local v252 = Base.Position + Vector3.new(math.cos(v249), 0, (math.sin(v249))) * v248
        local v255 = Vector3.new(-math.sin(v249), 0, (math.cos(v249))) * p95.YawSign
        local v256 = 6.283185307179586 / p95.Period
        local v260 = math.rad(Motion.Roll or 3) * math.sin(v256 * p96 + p95.Phase)
        local v264 = math.rad((Motion.Roll or 3) * 0.5) * math.sin(v256 * 0.7 * p96 + p95.Phase * 1.3)

        return CFrame.lookAt(v252, v252 + v255) * CFrame.new(0, (Motion.Amp or 0.6) * math.sin(v256 * 1.3 * p96 + p95.Phase), 0) * CFrame.Angles(v264, 0, v260)
    end

    if Kind ~= "Chase" then
        return Base
    end

    local v269 = math.max(Motion.Radius or 100, 1)
    local v270 = (Motion.Speed or 10) / v269 * p96 + (Motion.Phases[p95.Model.Name] or 0)
    local v273 = Motion.Center + Vector3.new(math.cos(v270), 0, (math.sin(v270))) * v269
    local v276 = Vector3.new(-math.sin(v270), 0, (math.cos(v270)))
    local v277 = 6.283185307179586 / p95.Period
    local v281 = math.rad(Motion.Roll or 3) * math.sin(v277 * p96 + p95.Phase)

    return CFrame.lookAt(v273, v273 + v276, (Vector3.new(0, 1, 0))) * CFrame.new(0, (Motion.Amp or 1) * math.sin(v277 * 0.7 * p96 + p95.Phase), 0) * CFrame.Angles(v281, 0, -0.12217304763960307)
end

function t3.ViewCone(_) -- line: 1470
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    local ViewportSize = CurrentCamera.ViewportSize
    local v285 = if ViewportSize.Y > 0 then ViewportSize.X / ViewportSize.Y else 1.7777777777777777
    local v290 = math.atan(math.tan(math.rad(CurrentCamera.FieldOfView) / 2) * math.sqrt(1 + v285 * v285)) + 0.3490658503988659

    return {
        Position = CurrentCamera.CFrame.Position,
        Look = CurrentCamera.CFrame.LookVector,
        Half = v290
    }
end

function t3.InViewCone(_, p99, p100) -- line: 1483
    local Motion = p99.Motion
    local v291 = if Motion.Kind == "Track" then (Motion.Span or 0) / 2 else not (Motion.Kind ~= "Sail" and Motion.Kind ~= "Wander" and Motion.Kind ~= "Chase") and Motion.Radius or 0
    local v293 = p99.Base.Position + Vector3.new(0, p99.Depth * 0.5, 0) - p100.Position
    local Magnitude = v293.Magnitude
    local v296 = math.max(p99.Reach or 0, p99.Depth * 0.5) + v291

    if Magnitude <= v296 then
        return true
    end

    return math.acos((math.clamp(v293:Dot(p100.Look) / Magnitude, -1, 1))) - math.asin(v296 / Magnitude) <= p100.Half
end

function t3.StepMotion(p101, _, p103) -- line: 1499
    local v301 = p101:Settings()
    local CameraPosition = p101.CameraPosition
    local v302 = p101:Detail()
    local v303 = p101:ViewCone()
    local v305 = math.min(v301.MotionRange * (if v302 < 0.5 then v301.Detail.MotionRangeLow else 1), p101:CulledBeyond())
    local ScaleStep = v301.Detail.ScaleStep
    local v306 = if v302 >= 0.8 then ScaleStep.High elseif v302 >= 0.5 then ScaleStep.Medium else ScaleStep.Low
    local v307 = p101:Still()
    local t37 = {}
    local t38 = {}

    p101.MotionTick = (p101.MotionTick or 0) + 1

    for _, v308 in pairs(p101.Entries) do
        local v309 = p101:Alpha(v308, if v308.State == "Sinking" then v301.SinkTime else v301.RiseTime)
        local v310 = 1 - (1 - v309) * (1 - v309)
        local v311 = v310 >= 1 and v308.State ~= "Sinking"

        for _, v312 in ipairs(v308.Units) do
            local n9 = 1

            if v312.Lane then
                if v312.Pop then
                    local v313 = v312.Presence - 1

                    n9 = v313 * 2.4 * v313 * v313 + 1 + v313 * 1.4 * v313
                else
                    local Presence = v312.Presence

                    n9 = 1 - (1 - Presence) * (1 - Presence)
                end
            end

            local v314 = if CameraPosition then (v312.Base.Position - CameraPosition).Magnitude else 0
            local v315 = v312.Motion.Kind == "Static" or v305 < v314 or v307
            local v316 = v311 and not p103 and not v312.Dirty and n9 == v312.Shown

            if v315 then
                if (not v316 or not v312.Final) and (not v312.Lane or not (v312.Presence <= 0) or not v312.Parked or p103) then
                    v312.Dirty = false
                    v312.Shown = n9
                    v312.Final = v311

                    local Base = v312.Base
                    local v338 = v310 * n9

                    if v312.Lane and v312.Presence <= 0 then
                        v312.Parked = true
                        Base -= Vector3.new(0, 6000, 0)
                    else
                        local v339 = v312.Style == "Scale"

                        v312.Parked = false

                        if v339 then
                            local v340 = math.max(v338, 0.08)
                            local v341 = v312.Presence >= 1 and v310 >= 1

                            if v306 <= math.abs(v340 - v312.ScaleShown) or v341 and v340 ~= v312.ScaleShown then
                                v312.ScaleShown = v340
                                v312.Model:ScaleTo(v312.BaseScale * v340)
                            end

                            Base += Vector3.new(0, v312.PivotY * (1 - v312.ScaleShown), 0)
                        elseif v338 < 1 then
                            Base -= Vector3.new(0, v312.Depth * (1 - math.max(v338, 0)), 0)
                        end
                    end

                    table.insert(t37, v312.Root)
                    table.insert(t38, Base)
                end
            elseif v316 then
                if not v303 or p101:InViewCone(v312, v303) then
                    local v360 = if v314 < 500 then 1 elseif v314 < 1000 then 2 else 3

                    if (p101.MotionTick + v312.Stagger) % v360 == 0 and (not v312.Lane or not (v312.Presence <= 0) or not v312.Parked or p103) then
                        v312.Dirty = false
                        v312.Shown = n9
                        v312.Final = v311

                        local Base = p101:UnitPose(v312, p101.Clock)
                        local v368 = v310 * n9

                        if v312.Lane and v312.Presence <= 0 then
                            v312.Parked = true
                            Base -= Vector3.new(0, 6000, 0)
                        else
                            local v369 = v312.Style == "Scale"

                            v312.Parked = false

                            if v369 then
                                local v370 = math.max(v368, 0.08)
                                local v371 = v312.Presence >= 1 and v310 >= 1

                                if v306 <= math.abs(v370 - v312.ScaleShown) or v371 and v370 ~= v312.ScaleShown then
                                    v312.ScaleShown = v370
                                    v312.Model:ScaleTo(v312.BaseScale * v370)
                                end

                                Base += Vector3.new(0, v312.PivotY * (1 - v312.ScaleShown), 0)
                            elseif v368 < 1 then
                                Base -= Vector3.new(0, v312.Depth * (1 - math.max(v368, 0)), 0)
                            end
                        end

                        table.insert(t37, v312.Root)
                        table.insert(t38, Base)
                    end
                end
            elseif not v312.Lane or not (v312.Presence <= 0) or not v312.Parked or p103 then
                v312.Dirty = false
                v312.Shown = n9
                v312.Final = v311

                local Base = p101:UnitPose(v312, p101.Clock)
                local v382 = v310 * n9

                if v312.Lane and v312.Presence <= 0 then
                    v312.Parked = true
                    Base -= Vector3.new(0, 6000, 0)
                else
                    local v383 = v312.Style == "Scale"

                    v312.Parked = false

                    if v383 then
                        local v384 = math.max(v382, 0.08)
                        local v385 = v312.Presence >= 1 and v310 >= 1

                        if v306 <= math.abs(v384 - v312.ScaleShown) or v385 and v384 ~= v312.ScaleShown then
                            v312.ScaleShown = v384
                            v312.Model:ScaleTo(v312.BaseScale * v384)
                        end

                        Base += Vector3.new(0, v312.PivotY * (1 - v312.ScaleShown), 0)
                    elseif v382 < 1 then
                        Base -= Vector3.new(0, v312.Depth * (1 - math.max(v382, 0)), 0)
                    end
                end

                table.insert(t37, v312.Root)
                table.insert(t38, Base)
            end
        end
    end

    if #t37 > 0 then
        workspace:BulkMoveTo(t37, t38, Enum.BulkMoveMode.FireCFrameChanged)
    end
end

function t3.StepDetail(p104) -- line: 1585
    local v389 = p104:Settings()
    local CameraPosition, Clock = p104.CameraPosition, p104.Clock
    local v390 = p104:Still()
    local v391 = p104:Detail() >= v389.Detail.GlowAnimate and not v390

    for _, v392 in pairs(p104.Entries) do
        local Spiral = v392.Spec.Spiral

        if Spiral and not v390 then
            local v393 = CFrame.Angles(0, Spiral * Clock, 0)

            for _, v394 in ipairs(v392.Spirals) do
                if not CameraPosition or not ((v394.Unit.Base.Position - CameraPosition).Magnitude > v389.MotionRange) then
                    v394.Attachment.CFrame = v393 * v394.Base
                end
            end
        end

        local _ipairs = ipairs
        local v395 = if v390 then {} else v392.Sweeps

        for _, v396 in _ipairs(v395) do
            local AttachmentParent = v396.Attachment.Parent

            if not CameraPosition or not AttachmentParent or not AttachmentParent:IsA("BasePart") or not ((AttachmentParent.Position - CameraPosition).Magnitude > v389.GlowRange * 1.5) then
                v396.Attachment.CFrame = CFrame.Angles(0, v396.Rate * Clock, 0) * v396.Base
            end
        end

        for _, v397 in ipairs(v392.Glows) do
            local Part = v397.Part
            local v398 = not v391

            if not v398 then
                v398 = not v397.Sky

                if v398 then
                    v398 = CameraPosition ~= nil and (Part.Position - CameraPosition).Magnitude > v389.GlowRange
                end
            end

            local v399 = if v398 then v397.Base
                elseif not v397.Blink then v397.Base + (1 - v397.Base) * v397.Depth * (math.sin(Clock * v397.Speed + v397.Phase) * 0.5 + 0.5)
                elseif (Clock * v397.Speed + v397.Phase) % 1 < v397.Duty then v397.Base
                else 1
            local v403 = math.round(v399 * 20) / 20

            if v403 ~= v397.Shown then
                v397.Shown = v403
                Part.Transparency = v403
            end
        end

        local Sky = v392.Sky

        if Sky then
            local _ipairs = ipairs
            local v404 = if v390 then {} else Sky.Spins

            for _, v405 in _ipairs(v404) do
                v405.Attachment.CFrame = CFrame.Angles(0, v405.Rate * Clock, 0) * v405.Base
            end

            local Rays = v392.Spec.Rays

            if Rays and not v390 then
                local v406 = Clock * Rays.Speed * 3.141592653589793 * 2

                for _, v407 in ipairs(Sky.Rays) do
                    local v409 = Rays.Amp * math.sin(v406 + v407.Base.Position.X * Rays.Wave + v407.Wave)
                    local v410 = if v407.Top then 1.35 else 1

                    v407.Attachment.CFrame = v407.Base + Vector3.new(0, 0, v409 * v410)
                end
            end

            local v412 = v392.Spec.Flap or v392.Spec.Swim

            if v412 and not v390 then
                local v414 = v412.Flap * math.sin(Clock * v412.FlapSpeed)

                for _, v415 in ipairs(Sky.Tails) do
                    v415.Attachment.CFrame = v415.Base + Vector3.new(0, v414 * v415.Weight, 0)
                end
            end

            local v417 = math.max(Sky.Alpha, 0)

            for _, v418 in ipairs(Sky.Twinkles) do
                local v419 = if v390 then 1 else math.sin(Clock * v418.Speed + v418.Phase) * 0.4 + 0.6
                local v422 = math.round((1 - (1 - v418.Base) * v419 * v417) * 25) / 25

                if v422 ~= v418.Shown then
                    v418.Shown = v422
                    v418.Beam.Transparency = NumberSequence.new(v422)
                end
            end
        end
    end
end

function t3.StepFades(p105) -- line: 1677
    p105:Settings()

    local DayNight = p105.DayNight
    local v424 = math.clamp(DayNight and DayNight.NightAlpha or 0, 0, 1)

    for _, v425 in pairs(p105.Entries) do
        local v426 = p105:SkyAlpha(v425)

        for _, v427 in ipairs({ v425.Sky or false }) do
            if v427 then
                local Sky = v425.Spec.Sky
                local v429 = math.round((if Sky and (Sky.DayOnly or Sky.NightOnly) then v426 * (if Sky.DayOnly then 1 - v424 else v424) else v426) * 50) / 50
                local v431 = math.round(v429 * (1 - v424) * 50) / 50
                local v433 = math.round(v429 * v424 * 50) / 50

                if v429 ~= v427.Alpha or v431 ~= v427.DayAlpha or v433 ~= v427.NightAlpha then
                    v427.Alpha = v429
                    v427.DayAlpha = v431
                    v427.NightAlpha = v433

                    for v440, v441 in pairs(v427.Beams) do
                        if v440.Parent then
                            local v442 = v427.DayBeams[v440] or v427.NightBeams[v440]
                            local v443 = if v427.DayBeams[v440] then v431 elseif v427.NightBeams[v440] then v433 else v429

                            if v427.Shown[v440] ~= v443 then
                                v427.Shown[v440] = v443

                                if v442 then
                                    if v443 > 0 then
                                        v440.Enabled = v425.FineShown or not v425.FineSet[v440]
                                    else
                                        v440.Enabled = false
                                    end
                                end

                                if v443 >= 1 then
                                    v440.Transparency = v441
                                else
                                    local t40 = {}

                                    for _, v444 in ipairs(v441.Keypoints) do
                                        table.insert(t40, NumberSequenceKeypoint.new(v444.Time, 1 + (v444.Value - 1) * v443))
                                    end

                                    v440.Transparency = NumberSequence.new(t40)
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end

function t3.EntryIntensity(p106, p107) -- line: 1730
    local MutationEvent = p106.MutationEvent

    if not (MutationEvent and MutationEvent.Intensity) then
        return 1
    end

    return MutationEvent:Intensity(p107.Name)
end

function t3.StepRates(p108) -- line: 1738
    local v446 = p108:Settings()
    local Near = v446.Near
    local EventPerformanceManager = p108.EventPerformanceManager
    local v447 = (if EventPerformanceManager then EventPerformanceManager.Quality else 1) ^ Near.QualityExponent
    local n10 = 0

    for _, v448 in pairs(p108.Entries) do
        if v448.State ~= "Sinking" and next(v448.Near) then
            n10 += 1
        end
    end

    local CameraPosition = p108.CameraPosition
    local v449 = 1

    if CameraPosition then
        local v450 = p108:LandDistance(CameraPosition)

        v449 = Near.IslandFloor + (1 - Near.IslandFloor) * math.clamp((v450 - Near.IslandInner) / (Near.IslandOuter - Near.IslandInner), 0, 1)
    end

    local Underwater = p108.Underwater
    local v453 = p108.Grow or 1
    local v454 = p108:Quality()
    local v456 = math.round((if v454 >= 0.8 then 1 elseif v454 >= 0.5 then 0.65 else 0.35) * (if n10 > 0 then n10 ^ (-0.35) else 1) * 20) / 20
    local v457 = p108:Detail()
    local BeamRange = v446.Detail.BeamRange
    local v458 = if v457 >= 0.8 then BeamRange.High elseif v457 >= 0.5 then BeamRange.Medium else BeamRange.Low
    local v459 = v446.Detail.FineBelow <= v457
    local v460 = math.min(1100, p108:CulledBeyond())
    local v461 = false

    for _, v462 in pairs(p108.Entries) do
        local v463 = v462.State ~= "Sinking"

        for _, v464 in ipairs(v462.Units) do
            local v465 = if CameraPosition then (v464.Base.Position - CameraPosition).Magnitude else 1e999
            local v466 = not v464.Lane or v464.Presence >= 0.6

            if #v464.Emitters > 0 then
                local v467 = v463 and v465 < v460 and v466

                if v467 ~= v464.EmittersOn then
                    v461 = true
                    v464.EmittersOn = v467

                    for _, v468 in ipairs(v464.Emitters) do
                        v468.Enabled = v467
                    end
                end
            end

            if #v464.Beams > 0 then
                if not (v465 < v458) then
                    v466 = false
                end

                local v469 = if v466 then v456 else -1

                if v469 ~= v464.BeamState then
                    v464.BeamState = v469

                    for _, v470 in ipairs(v464.Beams) do
                        local v471 = v466 and (not v470.Rain or v470.Rank < v456)

                        if v470.Beam.Enabled ~= v471 then
                            v470.Beam.Enabled = v471
                        end
                    end
                end
            end
        end

        if v462.FineShown ~= v459 then
            v462.FineShown = v459

            local Sky = v462.Sky

            for _, v472 in ipairs(v462.Fine) do
                local v473 = Sky ~= nil and (Sky.DayBeams[v472] or Sky.NightBeams[v472])

                v472.Enabled = v459 and (not v473 or (Sky.Shown[v472] or 0) > 0)
            end
        end
    end

    if v461 and EventPerformanceManager and EventPerformanceManager.WriteAll then
        EventPerformanceManager:WriteAll()
    end

    local EventPerformanceConfig = p108.Config.EventPerformanceConfig
    local t41 = {}
    local n11 = 0

    for _, v474 in pairs(p108.Entries) do
        local v475 = if v474.State == "Sinking" then 0 else p108:Alpha(v474, v446.RiseTime)
        local v476 = p108:EntryIntensity(v474)
        local v477 = n11

        for v478, v479 in pairs(v474.Near) do
            local v480 = if v478 == "Under" then if Underwater then 1 else 0
                elseif v478 ~= "Close" and not Underwater then v449
                elseif Underwater then 0
                else 1
            local v481 = v447 * v476 * v480 * v475

            t41[v479] = v481

            for _, v483 in ipairs(v479) do
                v477 += v483.Rate * v483.Life * v481
            end

            n11 = v477
        end
    end

    local v484 = EventPerformanceConfig.NearBudget[if EventPerformanceManager then EventPerformanceManager:TierName() else "High"] or 1e999
    local v485 = if v484 < n11 then v484 / n11 else 1

    p108.NearLive = n11 * v485

    for _, v486 in pairs(p108.Entries) do
        for v487, v488 in pairs(v486.Near) do
            local v489 = t41[v488] * v485
            local v490 = if v487 == "Surface" or v487 == "Path" then v453 else 1

            for _, v491 in ipairs(v488) do
                local v492 = v491.Rate * v489
                local Emitter = v491.Emitter

                if math.abs(Emitter.Rate - v492) > v491.Rate * 0.03 + 0.01 then
                    Emitter.Rate = v492
                end

                local v494 = v492 > 0.05

                if Emitter.Enabled ~= v494 then
                    Emitter.Enabled = v494
                end

                if math.abs(v490 - v491.Scale) > v491.Scale * 0.12 then
                    v491.Scale = v490

                    local t42 = {}

                    for _, v496 in ipairs(v491.Size.Keypoints) do
                        table.insert(t42, NumberSequenceKeypoint.new(v496.Time, v496.Value * v490, v496.Envelope * v490))
                    end

                    Emitter.Size = NumberSequence.new(t42)
                end
            end
        end
    end
end

function t3.MomentStretch(p109, p110) -- line: 1885
    if p109:EntryIntensity(p110) >= 1 then
        return 1
    end

    return p109.Config.EventPerformanceConfig.Stack.MomentStretch
end

function t3.StartMoments(p111, p112) -- line: 1892
    -- upvalues: v7 (copy)
    for _, v499 in ipairs(p112.Spec.Moments or {}) do
        table.insert(p112.Threads, task.spawn(function() -- line: 1894
            -- upvalues: p111 (copy), p112 (copy), v499 (copy), v7 (copy)
            while p112.Alive do
                local wait = task.wait
                local Every = v499.Every

                wait(v7:NextNumber(Every[1], Every[2]) * p111:MomentStretch(p112))

                if not p112.Alive then
                    break
                end

                if not (p111:Alpha(p112, p111:Settings().RiseTime) < 0.6) then
                    local FireMoment = p111.FireMoment
                    local ok, result = pcall(FireMoment, p111, p112, v499)

                    if not ok then
                        warn(string.format("[EventStage] %s %s moment failed: %s", p112.Name, v499.Kind, (tostring(result))))
                    end
                end
            end
        end))
    end
end

function t3.NearPoint(p113) -- line: 1913
    -- upvalues: Sea (copy), v7 (copy)
    local Focus = p113.Focus
    local v501

    if not Focus or p113.Underwater then
        return nil
    else
        v501 = Focus + (p113.CameraVelocity or Vector3.new(0, 0, 0)) * 0.9 + p113.CameraFlatLook * v7:NextNumber(70, 240) + p113.CameraFlatRight * v7:NextNumber(-140, 140)

        local CameraPosition = p113.CameraPosition

        if CameraPosition then
            local v504 = math.max(p113:DrawBudget() - 60, 150)
            local v507 = Vector3.new(v501.X - CameraPosition.X, 0, v501.Z - CameraPosition.Z)

            if v504 < v507.Magnitude then
                v501 = Vector3.new(CameraPosition.X, v501.Y, CameraPosition.Z) + v507.Unit * v504
            end
        end
    end

    return if not (p113:LandDistance(v501) < 30) and Sea.SurfaceAt(v501) then Vector3.new(v501.X, p113:SeaY(), v501.Z) else nil
end

function t3.ZonePoint(p114, p115) -- line: 1936
    -- upvalues: v7 (copy)
    if not p115 then
        return nil
    end

    local v511 = Vector3.new(v7:NextNumber(p115.Min.X, p115.Max.X), p114:SeaY(), v7:NextNumber(p115.Min.Z, p115.Max.Z))

    return if not (p114:LandDistance(v511) < 30) then v511 else nil
end

function t3.VentPoint(p116, p117) -- line: 1947
    -- upvalues: v7 (copy)
    local t43 = {}

    for _, descendant in ipairs(p117.Stage:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Name == "Vent" then
            table.insert(t43, descendant)
        end
    end

    if #t43 == 0 then
        return nil
    end

    local v512 = t43[v7:NextInteger(1, #t43)]

    return (Vector3.new(v512.Position.X, p116:SeaY(), v512.Position.Z))
end

function t3.FireMoment(p118, p119, p120) -- line: 1961
    -- upvalues: v7 (copy)
    local Kind = p120.Kind

    if Kind == "Flicker" then
        p118:Flicker(p119, p120)
    elseif Kind == "Arc" then
        p118:Arc(p119)
    else
        if Kind == "Strike" and p120.Rods and v7:NextNumber() < p120.Rods then
            local v514 = p118:RodTip(p119)

            if v514 then
                p118:StrikeRod(p119, v514)

                return
            end
        end

        local v515 = v7:NextNumber() < (p120.Near or 0)
        local v516 = if v515 then p118:NearPoint() else nil

        if not v516 then
            v515 = false
            v516 = if Kind == "Geyser" then p118:VentPoint(p119) else p118:ZonePoint(p120.Zone)
        end

        if v516 then
            if Kind == "Strike" then
                p118:Strike(p119, v516, v515)
            elseif Kind == "Meteor" then
                p118:Meteor(p119, v516, p120)
            elseif Kind == "Geyser" then
                p118:Geyser(p119, v516, p120)
            elseif Kind == "Cloudburst" then
                p118:Cloudburst(p119, v516)
            elseif Kind == "IceSpike" then
                p118:IceSpike(p119, v516)
            elseif Kind == "Eyes" then
                p118:Eyes(p119, v516)
            elseif Kind == "Leap" then
                p118:Leap(p119, v516, p120)
            elseif Kind == "Abduction" then
                p118:Abduction(p119, v516)
            elseif Kind == "Wraith" then
                p118:Wraith(p119, v516)
            elseif Kind == "Hand" then
                p118:Hand(p119, v516)
            elseif Kind == "KoiDance" then
                p118:KoiDance(p119, v516)
            end
        end
    end
end

function t3.ReadScale(p121, p122) -- line: 2018
    local CameraPosition = p121.CameraPosition

    if not CameraPosition then
        return 1
    end

    return (math.clamp((CameraPosition - p122).Magnitude / 140, 1, 4))
end

function t3.Flicker(p123, p124, p125) -- line: 2028
    -- upvalues: v7 (copy)
    local CameraPosition = p123.CameraPosition

    if not CameraPosition or #p124.Flashes == 0 then
        return
    end

    local t44 = {}

    for _, v518 in ipairs(p124.Flashes) do
        local Beam = v518.Beam
        local Attachment0 = Beam.Attachment0

        if Attachment0 and Beam.Parent and (Attachment0.WorldPosition - CameraPosition).Magnitude < 1900 and Attachment0.WorldPosition.Y > p123:SeaY() then
            table.insert(t44, v518)
        end
    end

    if #t44 == 0 then
        return
    end

    local v519 = t44[v7:NextInteger(1, #t44)]

    p123:Flash(v519)

    if v7:NextNumber() < 0.35 then
        task.delay(0.12, function() -- line: 2047
            -- upvalues: p123 (copy), v519 (copy)
            p123:Flash(v519)
        end)
    end

    if p125.Bolt and v7:NextNumber() < p125.Bolt then
        local Beam = v519.Beam
        local v520 = (Beam.Attachment0.WorldPosition + Beam.Attachment1.WorldPosition) / 2
        local v524 = Vector3.new(v520.X + v7:NextNumber(-60, 60), p123:SeaY(), v520.Z + v7:NextNumber(-60, 60))

        p123:Bolt(p124.Container, v520, v524, math.clamp((v520 - CameraPosition).Magnitude * 0.0035, 1.2, 4), 0.32, p125.Color)
    end
end

function t3.Flash(_, p127) -- line: 2061
    -- upvalues: t2 (copy)
    p127.Token += 1

    local Token = p127.Token

    for _, v526 in ipairs(t2) do
        task.delay(v526[1], function() -- line: 2065
            -- upvalues: p127 (copy), Token (copy), v526 (copy)
            local Beam = p127.Beam

            if p127.Token ~= Token or not Beam.Parent then
                return
            end

            Beam.Transparency = NumberSequence.new(v526[2])
            Beam.Enabled = v526[2] < 1

            local v528 = (1 - v526[2]) * 0.6

            for _, v529 in ipairs(p127.Clouds) do
                v529.Part.Color = v529.Color:Lerp(p127.Tint, v528)
            end
        end)
    end
end

function t3.Bolt(_, p129, p130, p131, p132, p133, p134) -- line: 2081
    -- upvalues: Debris (copy), v1 (copy), v7 (copy)
    local v530 = p131 - p130
    local Magnitude = v530.Magnitude

    if Magnitude < 1 then
        return
    end

    local Unit = v530.Unit
    local v531 = Unit:Cross((Vector3.new(0, 1, 0)))
    local v532 = if v531.Magnitude < 0.1 then Vector3.new(1, 0, 0) else v531.Unit
    local Unit2 = Unit:Cross(v532).Unit
    local t45 = {
        p130
    }

    for i = 1, 7 do
        local v533 = i / 8
        local v536 = Magnitude * 0.07 * (1 - math.abs(v533 - 0.5))

        table.insert(t45, p130 + v530 * v533 + v532 * v7:NextNumber(-v536, v536) + Unit2 * v7:NextNumber(-v536, v536))
    end

    table.insert(t45, p131)

    local Model = Instance.new("Model")

    Model.Name = "Bolt"

    local function segment(p135, p136, p137) -- line: 2103
        -- upvalues: p134 (copy), Model (copy), v1 (copy)
        local Part = Instance.new("Part")

        Part.Name = "Segment"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(1, 1, 1)
        Part.Parent = Model
        Part.Transparency = 0
        Part.Material = Enum.Material.Neon
        Part.Color = p134 or v1
        Part.Size = Vector3.new(p137, p137, (p136 - p135).Magnitude + p137 * 0.5)
        Part.CFrame = CFrame.lookAt((p135 + p136) / 2, p136)
    end

    for i = 1, #t45 - 1 do
        segment(t45[i], t45[i + 1], p132)
    end

    local v539 = v7:NextInteger(3, 5)

    segment(t45[v539], t45[v539] + Unit * Magnitude * 0.16 + v532 * v7:NextNumber(-Magnitude, Magnitude) * 0.14, p132 * 0.6)
    Model.Parent = p129
    task.delay(0.08, function() -- line: 2119
        -- upvalues: Model (copy)
        for _, child in ipairs(Model:GetChildren()) do
            child.Transparency = 0.8
        end
    end)
    task.delay(0.13, function() -- line: 2124
        -- upvalues: Model (copy)
        for _, child in ipairs(Model:GetChildren()) do
            child.Transparency = 0
        end
    end)
    Debris:AddItem(Model, p133)
end

function t3.BoltSound(_, p139, p140) -- line: 2132
    -- upvalues: SoundService (copy), Debris (copy), SFXFolder (copy)
    local v540 = SFXFolder()
    local Part = Instance.new("Part")

    Part.Name = "EventStageBolt_Client"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.Parent = v540
    Part.CFrame = CFrame.new(p139)

    local Sound = Instance.new("Sound")

    Sound.SoundId = "rbxassetid://128355632799090"
    Sound.Volume = p140 or 0.45
    Sound.SoundGroup = SoundService:FindFirstChild("SFX")
    Sound.RollOffMode = Enum.RollOffMode.InverseTapered
    Sound.RollOffMinDistance = 80
    Sound.RollOffMaxDistance = 700
    Sound.Parent = Part
    Sound:Play()
    Debris:AddItem(Part, 4)
end

function t3.SeaBurst(_, p142, p143, p144, p145, p146) -- line: 2149
    -- upvalues: Debris (copy), ns (copy)
    local Part = Instance.new("Part")

    Part.Name = "Burst"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.Parent = p142
    Part.Size = Vector3.new(4, 0.2, 4) * p145
    Part.CFrame = CFrame.new(p143 + Vector3.new(0, 0.4, 0))

    local v541 = p144:Lerp(Color3.new(1, 1, 1), 0.45)
    local t46 = {
        Texture = "rbxassetid://6967022163",
        ZOffset = 2,
        Speed = NumberRange.new(0),
        Lifetime = NumberRange.new(0.34, 0.46),
        Size = ns({ 0, 0 }, {
            0.25,
            p145 * 9
        }, { 1, 0 }),
        Rotation = NumberRange.new(0, 360),
        Color = ColorSequence.new(v541)
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0

    for v542, v543 in pairs(t46) do
        ParticleEmitter[v542] = v543
    end

    ParticleEmitter.Parent = Part

    local t47 = {
        Texture = "rbxassetid://10176632695",
        LightEmission = 0.8,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.02),
        Lifetime = NumberRange.new(0.6, 0.7),
        Size = ns({
            0,
            p145 * 1.5
        }, {
            1,
            p145 * 16
        }),
        Transparency = ns({ 0, 0.2 }, { 1, 1 }),
        Color = ColorSequence.new(v541)
    }
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Rate = 0
    ParticleEmitter2.Enabled = false
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0

    for v544, v545 in pairs(t47) do
        ParticleEmitter2[v544] = v545
    end

    ParticleEmitter2.Parent = Part

    local t48 = {
        Texture = "rbxassetid://16865903588",
        Acceleration = Vector3.new(0, -46, 0),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(35, 35),
        Speed = NumberRange.new(math.sqrt(p145) * 12, math.sqrt(p145) * 26),
        Lifetime = NumberRange.new(0.8, 1.3),
        Size = ns({
            0,
            p145 * 0.7
        }, {
            1,
            p145 * 0.2
        }),
        Transparency = ns({ 0, 0.1 }, { 1, 0.8 }),
        Color = ColorSequence.new(Color3.fromRGB(226, 238, 250))
    }
    local ParticleEmitter3 = Instance.new("ParticleEmitter")

    ParticleEmitter3.Rate = 0
    ParticleEmitter3.Enabled = false
    ParticleEmitter3.LightEmission = 1
    ParticleEmitter3.LightInfluence = 0

    for v546, v547 in pairs(t48) do
        ParticleEmitter3[v546] = v547
    end

    ParticleEmitter3.Parent = Part

    local t49 = {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        Acceleration = Vector3.new(0, 1, 0),
        LightEmission = 0.3,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(2, 5),
        Lifetime = NumberRange.new(1.4, 2.2),
        Size = ns({
            0,
            p145 * 3
        }, {
            1,
            p145 * 9
        }),
        Transparency = ns({ 0, 0.55 }, { 1, 1 }),
        Color = ColorSequence.new(v541)
    }
    local ParticleEmitter4 = Instance.new("ParticleEmitter")

    ParticleEmitter4.Rate = 0
    ParticleEmitter4.Enabled = false
    ParticleEmitter4.LightEmission = 1
    ParticleEmitter4.LightInfluence = 0

    for v548, v549 in pairs(t49) do
        ParticleEmitter4[v548] = v549
    end

    ParticleEmitter4.Parent = Part
    ParticleEmitter:Emit(1)
    ParticleEmitter2:Emit(1)
    ParticleEmitter3:Emit((math.round(math.sqrt(p145) * 18)))
    ParticleEmitter4:Emit(4)

    if p146 then
        p146(Part)
    end

    task.delay(0.09, function() -- line: 2205
        -- upvalues: Part (copy), ParticleEmitter (copy), ParticleEmitter2 (copy)
        if Part.Parent then
            ParticleEmitter:Emit(1)
            ParticleEmitter2:Emit(1)
        end
    end)
    Debris:AddItem(Part, 3)

    return Part
end

function t3.Strike(p147, p148, p149, p150) -- line: 2215
    -- upvalues: v7 (copy), ns (copy)
    local Magnitude = ((p147.CameraPosition or p149) - p149).Magnitude
    local v553 = p149 + Vector3.new(v7:NextNumber(-50, 50), v7:NextNumber(200, 260), v7:NextNumber(-50, 50))

    p147:Bolt(p148.Container, v553, p149, math.clamp(Magnitude * 0.0045, 0.45, 3.2), 0.32)
    p147:SeaBurst(p148.Container, p149, Color3.fromRGB(255, 236, 140), p147:ReadScale(p149), function(p151) -- line: 2220
        -- upvalues: ns (copy)
        local t50 = {
            Texture = "rbxassetid://8068783649",
            Drag = 3,
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(70, 70),
            Speed = NumberRange.new(18, 34),
            Lifetime = NumberRange.new(0.4, 0.8),
            RotSpeed = NumberRange.new(-400, 400),
            Rotation = NumberRange.new(0, 360),
            Size = ns({ 0, 0.8 }, { 1, 0 }),
            Color = ColorSequence.new(Color3.fromRGB(255, 232, 110))
        }
        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Rate = 0
        ParticleEmitter.Enabled = false
        ParticleEmitter.LightEmission = 1
        ParticleEmitter.LightInfluence = 0

        for v555, v556 in pairs(t50) do
            ParticleEmitter[v555] = v556
        end

        ParticleEmitter.Parent = p151
        ParticleEmitter:Emit(16)
    end)

    if p150 then
        p147:BoltSound(p149)
    end
end

local v557 = Color3.new(1, 1, 1)

function t3.Geyser(p152, p153, p154, p155) -- line: 2244
    -- upvalues: Debris (copy), ns (copy), v557 (copy)
    local v558 = p152:ReadScale(p154)
    local Container = p153.Container
    local Part = Instance.new("Part")

    Part.Name = "Geyser"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.Parent = Container
    Part.Size = Vector3.new(6, 0.2, 6)
    Part.CFrame = CFrame.new(p154 + Vector3.new(0, 0.4, 0))

    local v559 = p155 and p155.Color
    local v561 = v559 or Color3.fromRGB(150, 255, 70)
    local v560 = if v559 then v559:Lerp(v557, 0.35) else Color3.fromRGB(190, 255, 110)
    local v562 = if v559 then v559:Lerp(v557, 0.55) else Color3.fromRGB(220, 255, 150)
    local v563 = if v559 then v559:Lerp(v557, 0.15) else Color3.fromRGB(170, 255, 90)
    local Mist = p155 and p155.Mist or Color3.fromRGB(176, 220, 110)
    local t51 = {
        Texture = "rbxasset://textures/particles/explosion01_shockwave_main.dds",
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(1, 3),
        Lifetime = NumberRange.new(0.5, 0.9),
        Size = ns({
            0,
            0.8 * v558
        }, {
            1,
            2.4 * v558
        }),
        Transparency = ns({ 0, 0.25 }, { 1, 1 }),
        Color = ColorSequence.new(v560)
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0

    for v564, v565 in pairs(t51) do
        ParticleEmitter[v564] = v565
    end

    ParticleEmitter.Parent = Part

    local t52 = {
        Texture = "rbxassetid://10439119562",
        Acceleration = Vector3.new(0, -40, 0),
        Drag = 0.4,
        LightEmission = 0.8,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(7, 7),
        Speed = NumberRange.new(42, 68),
        Lifetime = NumberRange.new(1.3, 1.8),
        Size = ns({
            0,
            math.sqrt(v558) * 3.2
        }, { 1, 0.8 }),
        Transparency = ns({ 0, 0.1 }, { 0.8, 0.4 }, { 1, 1 }),
        Color = ColorSequence.new(v561, v562)
    }
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Rate = 0
    ParticleEmitter2.Enabled = false
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0

    for v566, v567 in pairs(t52) do
        ParticleEmitter2[v566] = v567
    end

    ParticleEmitter2.Parent = Part

    local t53 = {
        Texture = "rbxassetid://16865903588",
        Acceleration = Vector3.new(0, -50, 0),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(22, 22),
        Speed = NumberRange.new(26, 46),
        Lifetime = NumberRange.new(1.2, 1.8),
        Size = ns({
            0,
            math.sqrt(v558) * 1.1
        }, { 1, 0.3 }),
        Transparency = ns({ 0, 0.1 }, { 1, 0.7 }),
        Color = ColorSequence.new(v563)
    }
    local ParticleEmitter3 = Instance.new("ParticleEmitter")

    ParticleEmitter3.Rate = 0
    ParticleEmitter3.Enabled = false
    ParticleEmitter3.LightEmission = 1
    ParticleEmitter3.LightInfluence = 0

    for v568, v569 in pairs(t53) do
        ParticleEmitter3[v568] = v569
    end

    ParticleEmitter3.Parent = Part

    local t54 = {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        Drag = 0.6,
        LightEmission = 0.2,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(8, 14),
        Lifetime = NumberRange.new(2, 3),
        Size = ns({
            0,
            6 * v558
        }, {
            1,
            20 * v558
        }),
        Transparency = ns({ 0, 0.55 }, { 1, 1 }),
        Color = ColorSequence.new(Mist)
    }
    local ParticleEmitter4 = Instance.new("ParticleEmitter")

    ParticleEmitter4.Rate = 0
    ParticleEmitter4.Enabled = false
    ParticleEmitter4.LightEmission = 1
    ParticleEmitter4.LightInfluence = 0

    for v570, v571 in pairs(t54) do
        ParticleEmitter4[v570] = v571
    end

    ParticleEmitter4.Parent = Part

    local t55 = {
        Texture = "rbxassetid://10176632695",
        LightEmission = 0.8,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.02),
        Lifetime = NumberRange.new(0.7, 0.8),
        Size = ns({
            0,
            2 * v558
        }, {
            1,
            18 * v558
        }),
        Transparency = ns({ 0, 0.2 }, { 1, 1 })
    }
    local new = ColorSequence.new

    if not v559 then
        v560 = Color3.fromRGB(200, 255, 120)
    end

    t55.Color = new(v560)

    local ParticleEmitter5 = Instance.new("ParticleEmitter")

    ParticleEmitter5.Rate = 0
    ParticleEmitter5.Enabled = false
    ParticleEmitter5.LightEmission = 1
    ParticleEmitter5.LightInfluence = 0

    for v572, v573 in pairs(t55) do
        ParticleEmitter5[v572] = v573
    end

    ParticleEmitter5.Parent = Part
    ParticleEmitter:Emit(22)
    task.delay(0.7, function() -- line: 2315
        -- upvalues: Part (copy), ParticleEmitter2 (copy), ParticleEmitter3 (copy), ParticleEmitter4 (copy), ParticleEmitter5 (copy)
        if Part.Parent then
            ParticleEmitter2:Emit(34)
            ParticleEmitter3:Emit(26)
            ParticleEmitter4:Emit(5)
            ParticleEmitter5:Emit(1)
        end
    end)
    task.delay(1.05, function() -- line: 2324
        -- upvalues: Part (copy), ParticleEmitter2 (copy), ParticleEmitter3 (copy), ParticleEmitter5 (copy)
        if Part.Parent then
            ParticleEmitter2:Emit(16)
            ParticleEmitter3:Emit(12)
            ParticleEmitter5:Emit(1)
        end
    end)
    Debris:AddItem(Part, 4.5)
end

function t3.Meteor(p156, p157, p158, p159) -- line: 2335
    -- upvalues: TweenService (copy), Debris (copy), v7 (copy), ns (copy), v557 (copy)
    local v574 = p159 and p159.Color
    local v575 = p156.CameraFlatLook or Vector3.new(-1, 0, 0)
    local v576 = p156.CameraFlatRight or Vector3.new(0, 0, -1)
    local v577 = p158 + v575 * 260 + Vector3.new(0, 300, 0) + v576 * v7:NextNumber(-160, 160)
    local v578 = p156:ReadScale(p158)
    local Container = p157.Container
    local Part = Instance.new("Part")

    Part.Name = "Meteor"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.Parent = Container
    Part.Size = Vector3.new(2, 2, 2)
    Part.CFrame = CFrame.lookAt(v577, p158)

    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, 1.6 * v578, 0)
    Attachment.Parent = Part

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, -1.6 * v578, 0)
    Attachment2.Parent = Part

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.FaceCamera = true
    Trail.Lifetime = 0.45
    Trail.LightEmission = 1
    Trail.LightInfluence = 0

    if v574 then
        Trail.Color = ColorSequence.new(v574:Lerp(v557, 0.3), v574)
    else
        Trail.Color = ColorSequence.new(Color3.fromRGB(240, 230, 255), Color3.fromRGB(140, 90, 255))
    end

    Trail.Transparency = ns({ 0, 0.1 }, { 1, 1 })
    Trail.WidthScale = ns({ 0, 1 }, { 1, 0.1 })
    Trail.Parent = Part

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxassetid://122774206578249"
    ParticleEmitter.Rate = 70
    ParticleEmitter.Speed = NumberRange.new(0, 2)
    ParticleEmitter.Lifetime = NumberRange.new(0.3, 0.6)
    ParticleEmitter.Size = ns({
        0,
        1.6 * v578
    }, { 1, 0 })
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Color = ColorSequence.new(if v574 then v574:Lerp(v557, 0.4) else Color3.fromRGB(220, 200, 255))
    ParticleEmitter.Parent = Part

    local tween = TweenService:Create(Part, TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        CFrame = CFrame.lookAt(p158, p158 + (p158 - v577).Unit)
    })

    tween.Completed:Once(function() -- line: 2377
        -- upvalues: p156 (copy), p157 (copy), p158 (copy), v578 (copy), v574 (copy), ParticleEmitter (copy), ns (copy), v557 (copy)
        ParticleEmitter.Enabled = false

        if p157.Container.Parent then
            p156:SeaBurst(p157.Container, p158, v574 or Color3.fromRGB(170, 120, 255), v578, function(p160) -- line: 2382
                -- upvalues: v578 (copy), v574 (copy), ns (copy), v557 (copy)
                local t56 = {
                    Texture = "rbxassetid://122774206578249",
                    Acceleration = Vector3.new(0, -18, 0),
                    EmissionDirection = Enum.NormalId.Top,
                    SpreadAngle = Vector2.new(60, 60),
                    Speed = NumberRange.new(12, 28),
                    Lifetime = NumberRange.new(0.8, 1.4),
                    Rotation = NumberRange.new(0, 360),
                    Size = ns({
                        0,
                        math.sqrt(v578) * 2.2
                    }, { 1, 0 }),
                    Color = ColorSequence.new(if v574 then v574:Lerp(v557, 0.5) else Color3.fromRGB(236, 226, 255))
                }
                local ParticleEmitter = Instance.new("ParticleEmitter")

                ParticleEmitter.Rate = 0
                ParticleEmitter.Enabled = false
                ParticleEmitter.LightEmission = 1
                ParticleEmitter.LightInfluence = 0

                for v583, v584 in pairs(t56) do
                    ParticleEmitter[v583] = v584
                end

                ParticleEmitter.Parent = p160
                ParticleEmitter:Emit(24)

                local t57 = {
                    Texture = "rbxassetid://10439119562",
                    Drag = 2,
                    Orientation = Enum.ParticleOrientation.VelocityParallel,
                    EmissionDirection = Enum.NormalId.Top,
                    SpreadAngle = Vector2.new(10, 10),
                    Speed = NumberRange.new(30, 50),
                    Lifetime = NumberRange.new(0.5, 0.9),
                    Size = ns({
                        0,
                        math.sqrt(v578) * 2
                    }, { 1, 0 }),
                    Color = ColorSequence.new(if v574 then v574:Lerp(v557, 0.25) else Color3.fromRGB(200, 170, 255))
                }
                local ParticleEmitter2 = Instance.new("ParticleEmitter")

                ParticleEmitter2.Rate = 0
                ParticleEmitter2.Enabled = false
                ParticleEmitter2.LightEmission = 1
                ParticleEmitter2.LightInfluence = 0

                for v585, v586 in pairs(t57) do
                    ParticleEmitter2[v585] = v586
                end

                ParticleEmitter2.Parent = p160
                ParticleEmitter2:Emit(12)
            end)
        end
    end)
    tween:Play()
    Debris:AddItem(Part, 1.9000000000000001)
end

function t3.RodTip(p161, p162) -- line: 2412
    -- upvalues: v7 (copy)
    local CameraPosition = p161.CameraPosition

    if not CameraPosition then
        return nil
    end

    local t58 = {}

    for _, v587 in ipairs(p162.RodTips) do
        if v587.Parent and (v587.Position - CameraPosition).Magnitude < 1120 then
            table.insert(t58, v587)
        end
    end

    return if #t58 ~= 0 then t58[v7:NextInteger(1, #t58)] else nil
end

function t3.SparkBurst(_, p164, p165, p166, p167, p168) -- line: 2429
    -- upvalues: Debris (copy), ns (copy)
    local Part = Instance.new("Part")

    Part.Name = "Sparks"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.Parent = p164
    Part.CFrame = CFrame.new(p165)

    local v588 = p166:Lerp(Color3.new(1, 1, 1), 0.5)
    local t59 = {
        Texture = "rbxassetid://6967022163",
        ZOffset = 2,
        Speed = NumberRange.new(0),
        Lifetime = NumberRange.new(0.25, 0.35),
        Size = ns({ 0, 0 }, {
            0.25,
            p167 * 7
        }, { 1, 0 }),
        Rotation = NumberRange.new(0, 360),
        Color = ColorSequence.new(v588)
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0

    for v589, v590 in pairs(t59) do
        ParticleEmitter[v589] = v590
    end

    ParticleEmitter.Parent = Part

    local t60 = {
        Texture = "rbxassetid://8068783649",
        Drag = 3,
        Acceleration = Vector3.new(0, -26, 0),
        SpreadAngle = Vector2.new(180, 180),
        Speed = NumberRange.new(14, 30),
        Lifetime = NumberRange.new(0.4, 0.8),
        RotSpeed = NumberRange.new(-400, 400),
        Rotation = NumberRange.new(0, 360),
        Size = ns({
            0,
            math.sqrt(p167) * 0.8
        }, { 1, 0 }),
        Color = ColorSequence.new(p166)
    }
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Rate = 0
    ParticleEmitter2.Enabled = false
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0

    for v591, v592 in pairs(t60) do
        ParticleEmitter2[v591] = v592
    end

    ParticleEmitter2.Parent = Part

    local t61 = {
        Texture = "rbxassetid://10439119562",
        Drag = 4,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        SpreadAngle = Vector2.new(180, 180),
        Speed = NumberRange.new(30, 60),
        Lifetime = NumberRange.new(0.2, 0.35),
        Size = ns({
            0,
            math.sqrt(p167) * 1.4
        }, { 1, 0 }),
        Color = ColorSequence.new(v588)
    }
    local ParticleEmitter3 = Instance.new("ParticleEmitter")

    ParticleEmitter3.Rate = 0
    ParticleEmitter3.Enabled = false
    ParticleEmitter3.LightEmission = 1
    ParticleEmitter3.LightInfluence = 0

    for v593, v594 in pairs(t61) do
        ParticleEmitter3[v593] = v594
    end

    ParticleEmitter3.Parent = Part
    ParticleEmitter:Emit(1)
    ParticleEmitter2:Emit(p168)
    ParticleEmitter3:Emit((math.ceil(p168 / 2)))
    task.delay(0.09, function() -- line: 2467
        -- upvalues: Part (copy), ParticleEmitter (copy)
        if Part.Parent then
            ParticleEmitter:Emit(1)
        end
    end)
    Debris:AddItem(Part, 1.5)
end

function t3.StrikeRod(p169, p170, p171) -- line: 2475
    -- upvalues: v7 (copy)
    local Position = p171.Position
    local Magnitude = ((p169.CameraPosition or Position) - Position).Magnitude
    local v598 = Position + Vector3.new(v7:NextNumber(-40, 40), v7:NextNumber(220, 280), v7:NextNumber(-40, 40))

    p169:Bolt(p170.Container, v598, Position, math.clamp(Magnitude * 0.0045, 0.5, 3.2), 0.32)
    p169:SparkBurst(p170.Container, Position, Color3.fromRGB(170, 220, 255), p169:ReadScale(Position) * 1.4, 26)

    if Magnitude < 700 then
        p169:BoltSound(Position)
    end
end

function t3.Arc(p172, p173) -- line: 2488
    -- upvalues: v2 (copy), v7 (copy)
    local CameraPosition = p172.CameraPosition

    if not CameraPosition or p172.Underwater then
        return
    end

    local t62 = {}

    for _, v600 in ipairs(p173.ArcTips) do
        if v600.Parent and (v600.WorldPosition - CameraPosition).Magnitude < 720 and v600.WorldPosition.Y > p172:SeaY() then
            table.insert(t62, v600)
        end
    end

    if #t62 < 2 then
        return
    end

    local v601 = t62[v7:NextInteger(1, #t62)]
    local WorldPosition = v601.WorldPosition
    local n12 = 380
    local v602

    for _, v603 in ipairs(t62) do
        local Magnitude = (v603.WorldPosition - WorldPosition).Magnitude

        if v603.Parent ~= v601.Parent and Magnitude > 30 and Magnitude < n12 then
            n12 = Magnitude
            v602 = v603
        end
    end

    if v602 then
        local WorldPosition2 = v602.WorldPosition
        local v605 = math.clamp(n12 * 0.01, 0.5, 2)

        p172:Bolt(p173.Container, WorldPosition, WorldPosition2, v605, 0.24, v2)
        task.delay(0.11, function() -- line: 2518
            -- upvalues: p172 (copy), p173 (copy), WorldPosition (copy), WorldPosition2 (copy), v605 (copy), v2 (copy)
            if p173.Alive then
                p172:Bolt(p173.Container, WorldPosition, WorldPosition2, v605 * 0.6, 0.16, v2)
            end
        end)

        local v607 = p172:ReadScale(WorldPosition)

        p172:SparkBurst(p173.Container, WorldPosition, v2, v607, 10)
        p172:SparkBurst(p173.Container, WorldPosition2, v2, v607, 10)

        if (WorldPosition - CameraPosition).Magnitude < 260 then
            p172:BoltSound((WorldPosition + WorldPosition2) / 2, 0.12)
        end
    end
end

function t3.SpawnProp(_, p175, p176, p177) -- line: 2532
    local v608 = p175.Props and p175.Props:FindFirstChild(p176)

    if v608 and v608:IsA("Model") and v608.PrimaryPart then
        local clone = v608:Clone()

        if p177 ~= 1 then
            clone:ScaleTo(clone:GetScale() * p177)
        end

        return clone
    end

    return nil
end

function t3.Cloudburst(p178, p179, p180) -- line: 2545
    -- upvalues: TweenService (copy), Debris (copy), v7 (copy), ns (copy)
    local v609 = p178:ReadScale(p180)
    local v610 = p178:SpawnProp(p179, "BurstCloud", (math.sqrt(v609)))
    local NumberValue

    if v610 then
        v610:PivotTo(CFrame.new(p180 + Vector3.new(0, 150, 0)) * CFrame.Angles(0, v7:NextNumber(0, 6.283185307179586), 0))

        local Scale = v610:GetScale()
        local NumberValue2 = Instance.new("NumberValue")

        NumberValue2.Value = 0.05
        NumberValue2.Changed:Connect(function(p181) -- line: 2557
            -- upvalues: v610 (copy), Scale (copy)
            v610:ScaleTo(Scale * math.max(p181, 0.02))
        end)
        NumberValue2.Parent = v610
        v610:ScaleTo(Scale * NumberValue2.Value)
        v610.Parent = p179.Container
        TweenService:Create(NumberValue2, TweenInfo.new(0.7, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Value = 1
        }):Play()
        NumberValue = NumberValue2
    end

    local Container = p179.Container
    local Part = Instance.new("Part")

    Part.Name = "Cloudburst"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.Parent = Container
    Part.Size = Vector3.new(38, 150, 38) * Vector3.new(math.sqrt(v609), 1, (math.sqrt(v609)))
    Part.CFrame = CFrame.new(p180 + Vector3.new(0, 75, 0))

    local t63 = {
        Texture = "rbxassetid://9873202830",
        LightEmission = 0,
        Orientation = Enum.ParticleOrientation.FacingCameraWorldUp,
        EmissionDirection = Enum.NormalId.Bottom,
        Speed = NumberRange.new(210, 250),
        Lifetime = NumberRange.new(0.35, 0.5),
        Size = NumberSequence.new(math.sqrt(v609) * 1.5),
        Squash = NumberSequence.new(2),
        Transparency = ns({ 0, 0.3 }, { 1, 0.4 }),
        Color = ColorSequence.new(Color3.fromRGB(176, 194, 222))
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0

    for v613, v614 in pairs(t63) do
        ParticleEmitter[v613] = v614
    end

    ParticleEmitter.Parent = Part

    local Container2 = p179.Container
    local Part2 = Instance.new("Part")

    Part2.Name = "CloudburstSea"
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CastShadow = false
    Part2.Transparency = 1
    Part2.Size = Vector3.new(1, 1, 1)
    Part2.Parent = Container2
    Part2.Size = Vector3.new(44, 0.2, 44) * Vector3.new(math.sqrt(v609), 1, (math.sqrt(v609)))
    Part2.CFrame = CFrame.new(p180 + Vector3.new(0, 0.35, 0))

    local t64 = {
        Texture = "rbxassetid://10176632695",
        LightEmission = 0.6,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.05),
        Lifetime = NumberRange.new(0.6, 0.9),
        Size = ns({ 0, 0.5 }, {
            1,
            math.sqrt(v609) * 4
        }),
        Transparency = ns({ 0, 0.3 }, { 1, 1 }),
        Color = ColorSequence.new(Color3.fromRGB(226, 238, 255))
    }
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Rate = 0
    ParticleEmitter2.Enabled = false
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0

    for v617, v618 in pairs(t64) do
        ParticleEmitter2[v617] = v618
    end

    ParticleEmitter2.Parent = Part2

    local t65 = {
        Texture = "rbxassetid://16865903588",
        Acceleration = Vector3.new(0, -46, 0),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(30, 30),
        Speed = NumberRange.new(6, 12),
        Lifetime = NumberRange.new(0.35, 0.55),
        Size = ns({
            0,
            math.sqrt(v609) * 0.5
        }, { 1, 0.1 }),
        Transparency = ns({ 0, 0.2 }, { 1, 0.8 }),
        Color = ColorSequence.new(Color3.fromRGB(230, 242, 255))
    }
    local ParticleEmitter3 = Instance.new("ParticleEmitter")

    ParticleEmitter3.Rate = 0
    ParticleEmitter3.Enabled = false
    ParticleEmitter3.LightEmission = 1
    ParticleEmitter3.LightInfluence = 0

    for v619, v620 in pairs(t65) do
        ParticleEmitter3[v619] = v620
    end

    ParticleEmitter3.Parent = Part2

    local v622 = math.max(p178:Quality(), 0.4)
    local v623 = v622 * 520
    local v624 = v622 * 90
    local v625 = v622 * 70

    ParticleEmitter.Rate = v623
    ParticleEmitter2.Rate = v624
    ParticleEmitter3.Rate = v625
    ParticleEmitter.Enabled = true
    ParticleEmitter2.Enabled = true
    ParticleEmitter3.Enabled = true
    task.delay(0.3, function() -- line: 2611
        -- upvalues: p178 (copy), p179 (copy), p180 (copy), v609 (copy), Part2 (copy)
        if Part2.Parent then
            p178:SeaBurst(p179.Container, p180, Color3.fromRGB(200, 222, 255), v609)
        end
    end)
    task.delay(2.4, function() -- line: 2616
        -- upvalues: NumberValue (ref), ParticleEmitter (copy), ParticleEmitter2 (copy), ParticleEmitter3 (copy), TweenService (copy)
        ParticleEmitter.Enabled = false
        ParticleEmitter2.Enabled = false
        ParticleEmitter3.Enabled = false

        if NumberValue and NumberValue.Parent then
            TweenService:Create(NumberValue, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Value = 0.02
            }):Play()
        end
    end)
    Debris:AddItem(Part, 3.4)
    Debris:AddItem(Part2, 3.5999999999999996)

    if v610 then
        Debris:AddItem(v610, 4)
    end
end

function t3.IceSpike(p182, p183, p184) -- line: 2630
    -- upvalues: TweenService (copy), Debris (copy), v7 (copy), ns (copy)
    local v628 = math.clamp(p182:ReadScale(p184), 1, 2.2)
    local v629 = p182:SpawnProp(p183, "IceSpike", v628)

    if not v629 then
        return
    end

    local PrimaryPart = v629.PrimaryPart
    local _, BoundingBox = v629:GetBoundingBox()
    local v630 = CFrame.new(p184) * CFrame.Angles(0, v7:NextNumber(0, 6.283185307179586), 0)
    local v632 = v630 - Vector3.new(0, BoundingBox.Y + 2, 0)

    v629:PivotTo(v632)
    v629.Parent = p183.Container
    TweenService:Create(PrimaryPart, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        CFrame = v630
    }):Play()
    p182:SeaBurst(p183.Container, p184, Color3.fromRGB(196, 234, 255), v628, function(p185) -- line: 2644
        -- upvalues: v628 (copy), ns (copy)
        local t66 = {
            Texture = "rbxassetid://123616693755041",
            Drag = 1.5,
            Acceleration = Vector3.new(0, -8, 0),
            EmissionDirection = Enum.NormalId.Top,
            SpreadAngle = Vector2.new(70, 70),
            Speed = NumberRange.new(10, 24),
            Lifetime = NumberRange.new(1.2, 2),
            RotSpeed = NumberRange.new(-120, 120),
            Rotation = NumberRange.new(0, 360),
            Size = ns({
                0,
                math.sqrt(v628) * 0.9
            }, { 1, 0.3 }),
            Color = ColorSequence.new(Color3.fromRGB(236, 248, 255))
        }
        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Rate = 0
        ParticleEmitter.Enabled = false
        ParticleEmitter.LightEmission = 1
        ParticleEmitter.LightInfluence = 0

        for v633, v634 in pairs(t66) do
            ParticleEmitter[v633] = v634
        end

        ParticleEmitter.Parent = p185
        ParticleEmitter:Emit(30)

        local t67 = {
            Texture = "rbxassetid://122774206578249",
            Shape = Enum.ParticleEmitterShape.Sphere,
            Speed = NumberRange.new(2, 6),
            Lifetime = NumberRange.new(0.6, 1.1),
            Rotation = NumberRange.new(0, 360),
            Size = ns({
                0, 0
            }, {
                0.3,
                math.sqrt(v628) * 2.6
            }, { 1, 0 }),
            Color = ColorSequence.new(Color3.fromRGB(220, 244, 255))
        }
        local ParticleEmitter2 = Instance.new("ParticleEmitter")

        ParticleEmitter2.Rate = 0
        ParticleEmitter2.Enabled = false
        ParticleEmitter2.LightEmission = 1
        ParticleEmitter2.LightInfluence = 0

        for v635, v636 in pairs(t67) do
            ParticleEmitter2[v635] = v636
        end

        ParticleEmitter2.Parent = p185
        ParticleEmitter2:Emit(12)
    end)
    task.delay(3.5500000000000003, function() -- line: 2668
        -- upvalues: v629 (copy), PrimaryPart (copy), v632 (copy), TweenService (copy)
        if PrimaryPart.Parent and v629.Parent then
            TweenService:Create(PrimaryPart, TweenInfo.new(1.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                CFrame = v632
            }):Play()
        end
    end)
    Debris:AddItem(v629, 5.45)
end

function t3.Eyes(p186, p187, p188) -- line: 2677
    -- upvalues: TweenService (copy), Debris (copy), ns (copy)
    local CameraPosition = p186.CameraPosition

    if not CameraPosition then
        return
    end

    local v638 = math.clamp(p186:ReadScale(p188) * 1.2, 1.2, 3)
    local v639 = p186:SpawnProp(p187, "Eyes", v638)

    if not v639 then
        return
    end

    local PrimaryPart = v639.PrimaryPart
    local lookAt = CFrame.lookAt
    local v640 = CameraPosition - p188
    local v641 = Vector3.new(v640.X, 0, v640.Z)
    local v642 = lookAt(p188, p188 + (if v641.Magnitude < 0.001 then Vector3.new(-1, 0, 0) else v641.Unit))
    local _, BoundingBox = v639:GetBoundingBox()
    local v644 = v642 - Vector3.new(0, BoundingBox.Y + 3, 0)

    v639:PivotTo(v644)

    local t69 = {}

    for _, descendant in ipairs(v639:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name == "Eye" or descendant.Name == "Pupil") then
            table.insert(t69, {
                Part = descendant,
                Size = descendant.Size
            })
            descendant.Size = Vector3.new(descendant.Size.X, 0.05, descendant.Size.Z)
        end
    end

    v639.Parent = p187.Container

    local function lid(p189, p190) -- line: 2703
        -- upvalues: t69 (copy), TweenService (copy)
        for _, v645 in ipairs(t69) do
            if v645.Part.Parent then
                local Size = v645.Size

                TweenService:Create(v645.Part, TweenInfo.new(p190, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = Vector3.new(Size.X, math.max(Size.Y * p189, 0.05), Size.Z)
                }):Play()
            end
        end
    end

    local Container = p187.Container
    local Part = Instance.new("Part")

    Part.Name = "EyesRipple"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.Parent = Container
    Part.Size = Vector3.new(30, 0.2, 30) * v638
    Part.CFrame = CFrame.new(p188 + Vector3.new(0, 0.35, 0))

    local t72 = {
        Texture = "rbxassetid://10176632695",
        LightEmission = 0,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.02),
        Lifetime = NumberRange.new(1.6, 2.2),
        Size = ns({
            0,
            v638 * 4
        }, {
            1,
            v638 * 34
        }),
        Transparency = ns({ 0, 0.35 }, { 1, 1 }),
        Color = ColorSequence.new(Color3.fromRGB(120, 10, 16))
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0

    for v649, v650 in pairs(t72) do
        ParticleEmitter[v649] = v650
    end

    ParticleEmitter.Parent = Part
    ParticleEmitter:Emit(2)
    Debris:AddItem(Part, 4)
    TweenService:Create(PrimaryPart, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        CFrame = v642
    }):Play()

    local t73 = {
        {
            1.1,
            function() -- line: 2733
                -- upvalues: lid (copy)
                lid(1, 0.35)
            end
        },
        {
            3,
            function() -- line: 2734
                -- upvalues: lid (copy)
                lid(0.05, 0.08)
            end
        },
        {
            3.14,
            function() -- line: 2735
                -- upvalues: lid (copy)
                lid(1, 0.12)
            end
        },
        {
            4.6,
            function() -- line: 2736
                -- upvalues: lid (copy)
                lid(0.05, 0.25)
            end
        },
        {
            4.9,
            function() -- line: 2737
                -- upvalues: PrimaryPart (copy), v644 (copy), TweenService (copy)
                if PrimaryPart.Parent then
                    TweenService:Create(PrimaryPart, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        CFrame = v644
                    }):Play()
                end
            end
        }
    }

    for _, v651 in ipairs(t73) do
        task.delay(v651[1], function() -- line: 2744
            -- upvalues: v639 (copy), v651 (copy)
            if v639.Parent then
                v651[2]()
            end
        end)
    end

    Debris:AddItem(v639, 6)
end

function t3.Leap(p191, p192, p193, p194) -- line: 2757
    -- upvalues: RunService (copy), Debris (copy), v7 (copy)
    local v654 = math.clamp(p191:ReadScale(p193), 1, 3)
    local v655 = p191:SpawnProp(p192, p194.Prop or "Leaper", v654)

    if not v655 then
        return
    end

    local PrimaryPart = v655.PrimaryPart
    local v656 = p191.CameraFlatRight or Vector3.new(0, 0, -1)

    if v7:NextNumber() < 0.5 then
        v656 = -v656
    end

    local v657 = v7:NextNumber(26, 38) * v654
    local v658 = v7:NextNumber(15, 22) * v654
    local v659 = v654 * 14
    local v660 = (v658 + v659) * 4
    local v662 = (1 - math.sqrt(1 - v659 / (v658 + v659))) / 2
    local v663 = 1 - v662
    local v664 = p193 - v656 * v657 / 2
    local v665 = p193 + v656 * v657 / 2
    local v666 = p194.Tint or Color3.fromRGB(150, 255, 70)

    v655:PivotTo(CFrame.lookAt(v664 - Vector3.new(0, v659, 0), v665))
    v655.Parent = p192.Container

    local elapsed = os.clock()
    local v668 = false
    local v669 = false
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 2785
        -- upvalues: p191 (copy), p192 (copy), v654 (copy), v655 (copy), PrimaryPart (copy), v656 (ref), v657 (copy), v659 (copy), v660 (copy), v662 (copy), v663 (copy), v664 (copy), v665 (copy), elapsed (copy), v668 (ref), v669 (ref), connection (ref), v666 (copy)
        local v670 = (os.clock() - elapsed) / 1.5

        if not PrimaryPart.Parent or v670 >= 1.35 then
            connection:Disconnect()

            if v655.Parent then
                v655:Destroy()
            end
        else
            local v672 = -v659 + v660 * v670 * (1 - v670)
            local v673 = v660 * (1 - 2 * v670)
            local v674 = v664 + (v665 - v664) * v670 + Vector3.new(0, v672, 0)
            local v676 = math.sin(v670 * 3.141592653589793 * 6) * 0.24434609527920614

            PrimaryPart.CFrame = CFrame.lookAt(v674, v674 + v656 * v657 + Vector3.new(0, v673, 0)) * CFrame.Angles(0, v676, 0)

            if not v668 and v662 <= v670 then
                v668 = true
                p191:SeaBurst(p192.Container, v664 + (v665 - v664) * v662, v666, v654 * 0.8)
            end

            if not v669 and v663 <= v670 then
                v669 = true
                p191:SeaBurst(p192.Container, v664 + (v665 - v664) * v663, v666, v654)
            end
        end
    end)
    Debris:AddItem(v655, 3.0250000000000004)
end

function t3.InkBurst(_, p196, p197, p198) -- line: 2813
    -- upvalues: Debris (copy), v5 (copy), ns (copy)
    local Part = Instance.new("Part")

    Part.Name = "InkBurst"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.Parent = p196
    Part.Size = Vector3.new(4, 0.2, 4) * p198
    Part.CFrame = CFrame.new(p197 + Vector3.new(0, 0.4, 0))

    local t74 = {
        Texture = "rbxassetid://124691020584550",
        LightEmission = 0,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
        FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.02),
        Lifetime = NumberRange.new(2.2, 3),
        Size = ns({
            0,
            p198 * 3
        }, {
            1,
            p198 * 24
        }),
        Transparency = ns({ 0, 0.05 }, { 0.6, 0.35 }, { 1, 1 }),
        Rotation = NumberRange.new(0, 360),
        Color = ColorSequence.new(v5)
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0

    for v679, v680 in pairs(t74) do
        ParticleEmitter[v679] = v680
    end

    ParticleEmitter.Parent = Part

    local t75 = {
        Texture = "rbxassetid://124691020584550",
        FlipbookStartRandom = true,
        Acceleration = Vector3.new(0, -46, 0),
        LightEmission = 0,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
        FlipbookMode = Enum.ParticleFlipbookMode.Loop,
        FlipbookFramerate = NumberRange.new(2, 4),
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(38, 38),
        Speed = NumberRange.new(math.sqrt(p198) * 14, math.sqrt(p198) * 30),
        Lifetime = NumberRange.new(0.8, 1.3),
        Size = ns({
            0,
            p198 * 1.3
        }, {
            1,
            p198 * 0.3
        }),
        Transparency = ns({ 0, 0.02 }, { 1, 0.6 }),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-160, 160),
        Color = ColorSequence.new(v5)
    }
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Rate = 0
    ParticleEmitter2.Enabled = false
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0

    for v681, v682 in pairs(t75) do
        ParticleEmitter2[v681] = v682
    end

    ParticleEmitter2.Parent = Part
    ParticleEmitter:Emit(2)
    ParticleEmitter2:Emit((math.round(math.sqrt(p198) * 16)))
    Debris:AddItem(Part, 4)
end

function t3.KoiCrossing(_, p200, p201, p202) -- line: 2854
    -- upvalues: Debris (copy), ns (copy), v557 (copy)
    local Part = Instance.new("Part")

    Part.Name = "KoiCrossing"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.Parent = p200
    Part.CFrame = CFrame.new(p201)

    local t76 = {
        Texture = "rbxassetid://101213066706696",
        LightEmission = 0,
        ZOffset = -2,
        Speed = NumberRange.new(0),
        Lifetime = NumberRange.new(1.3),
        Size = ns({
            0,
            p202 * 3
        }, {
            0.3,
            p202 * 13
        }, {
            1,
            p202 * 17
        }),
        Transparency = ns({ 0, 1 }, { 0.14, 0.04 }, { 0.6, 0.15 }, { 1, 1 }),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(150),
        Color = ColorSequence.new(v557)
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0

    for v684, v685 in pairs(t76) do
        ParticleEmitter[v684] = v685
    end

    ParticleEmitter.Parent = Part

    local t77 = {
        Texture = "rbxassetid://10176632695",
        LightEmission = 0.8,
        ZOffset = -3,
        Speed = NumberRange.new(0),
        Lifetime = NumberRange.new(0.8),
        Size = ns({
            0,
            p202 * 6
        }, {
            1,
            p202 * 28
        }),
        Transparency = ns({ 0, 0.2 }, { 1, 1 }),
        Color = ColorSequence.new(Color3.fromRGB(255, 232, 180))
    }
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Rate = 0
    ParticleEmitter2.Enabled = false
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0

    for v686, v687 in pairs(t77) do
        ParticleEmitter2[v686] = v687
    end

    ParticleEmitter2.Parent = Part
    ParticleEmitter:Emit(1)
    ParticleEmitter2:Emit(1)
    Debris:AddItem(Part, 2)
end

function t3.KoiDance(p203, p204, p205) -- line: 2886
    -- upvalues: RunService (copy), Debris (copy), v6 (copy), v7 (copy)
    local v689 = math.clamp(p203:ReadScale(p205), 1, 3)
    local v690 = p203.CameraFlatRight or Vector3.new(0, 0, -1)

    if v7:NextNumber() < 0.5 then
        v690 = -v690
    end

    local v691 = p203.CameraFlatLook or Vector3.new(-1, 0, 0)
    local v692 = v689 * 44
    local v693 = v689 * 14

    p203:CueSound("YinYangKoi", p205, 70, 700)

    for v694, v695 in ipairs({ "KoiYin", "KoiYang" }) do
        local v696 = p203:SpawnProp(p204, v695, v689)

        if v696 then
            local PrimaryPart = v696.PrimaryPart
            local v697 = v694 == 1
            local v698 = v689 * 26 * (if v697 then 1 else 0.86)
            local v699 = (if v697 then 1 else -1) * 2.4 * v689
            local v700 = if v697 then v690 else -v690
            local v701 = p205 - v700 * v692 / 2 + v691 * v699
            local v702 = p205 + v700 * v692 / 2 + v691 * v699
            local v703 = (v698 + v693) * 4
            local v705 = (1 - math.sqrt(1 - v693 / (v698 + v693))) / 2
            local v706 = 1 - v705

            v696:PivotTo(CFrame.lookAt(v701 - Vector3.new(0, v693, 0), v702))
            v696.Parent = p204.Container

            local elapsed = os.clock()
            local v708 = false
            local v709 = false
            local v710 = false
            local connection

            connection = RunService.Heartbeat:Connect(function() -- line: 2917
                -- upvalues: p203 (copy), p204 (copy), p205 (copy), v689 (copy), v691 (copy), v692 (copy), v693 (copy), v696 (copy), PrimaryPart (copy), v697 (copy), v698 (copy), v700 (copy), v701 (copy), v702 (copy), v703 (copy), v705 (copy), v706 (copy), elapsed (copy), v708 (ref), v709 (ref), v710 (ref), connection (ref), v6 (copy)
                local v711 = (os.clock() - elapsed) / 2.5

                if not PrimaryPart.Parent or v711 >= 1.35 then
                    connection:Disconnect()

                    if v696.Parent then
                        v696:Destroy()
                    end
                else
                    local v713 = -v693 + v703 * v711 * (1 - v711)
                    local v714 = v703 * (1 - 2 * v711)
                    local v715 = v701 + (v702 - v701) * v711 + Vector3.new(0, v713, 0)
                    local v717 = math.sin(v711 * 3.141592653589793 * 6) * 0.20943951023931956

                    PrimaryPart.CFrame = CFrame.lookAt(v715, v715 + v700 * v692 + Vector3.new(0, v714, 0)) * CFrame.Angles(0, v717, 0)

                    if not v708 and v705 <= v711 then
                        v708 = true

                        local v718 = v701 + (v702 - v701) * v705

                        if v697 then
                            p203:InkBurst(p204.Container, v718, v689)
                        else
                            p203:SeaBurst(p204.Container, v718, v6, v689 * 0.8)
                        end
                    end

                    if v697 and not v710 and v711 >= 0.5 then
                        v710 = true
                        p203:KoiCrossing(p204.Container, p205 + Vector3.new(0, v698 * 0.86, 0) + v691 * (v689 * 2.4 * 1.5), v689)
                    end

                    if not v709 and v706 <= v711 then
                        v709 = true

                        local v721 = v701 + (v702 - v701) * v706

                        if v697 then
                            p203:InkBurst(p204.Container, v721, v689)
                        else
                            p203:SeaBurst(p204.Container, v721, v6, v689)
                        end
                    end
                end
            end)
            Debris:AddItem(v696, 4.375)
        end
    end
end

function t3.CueSound(_, p207, p208, p209, p210) -- line: 2960
    -- upvalues: SoundService (copy), Debris (copy), SFXFolder (copy)
    local Mutations = SoundService:FindFirstChild("Mutations")
    local v722 = Mutations and Mutations:FindFirstChild(p207)

    if v722 and v722:IsA("Sound") then
        local v723 = SFXFolder()
        local Part = Instance.new("Part")

        Part.Name = "EventStageCue_Client"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(1, 1, 1)
        Part.Parent = v723
        Part.CFrame = CFrame.new(p208)

        local clone = v722:Clone()

        clone.RollOffMode = Enum.RollOffMode.InverseTapered
        clone.RollOffMinDistance = p209
        clone.RollOffMaxDistance = p210
        clone.Parent = Part
        clone:Play()
        Debris:AddItem(Part, math.max(clone.TimeLength / math.max(clone.PlaybackSpeed, 0.1), 3) + 0.5)
    end
end

local function collectLids(p211) -- line: 2978
    -- upvalues: TweenService (copy)
    local t78 = {}

    for _, descendant in ipairs(p211:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name == "Eye" or descendant.Name == "Pupil") then
            table.insert(t78, {
                Part = descendant,
                Size = descendant.Size
            })
            descendant.Size = Vector3.new(descendant.Size.X, 0.05, descendant.Size.Z)
        end
    end

    return function(p212, p213) -- line: 2986
        -- upvalues: t78 (copy), TweenService (copy)
        for _, v725 in ipairs(t78) do
            if v725.Part.Parent then
                local Size = v725.Size

                TweenService:Create(v725.Part, TweenInfo.new(p213, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = Vector3.new(Size.X, math.max(Size.Y * p212, 0.05), Size.Z)
                }):Play()
            end
        end
    end
end

function t3.Wraith(p214, p215, p216) -- line: 3001
    -- upvalues: RunService (copy), Debris (copy), v4 (copy), v7 (copy), collectLids (copy)
    local CameraPosition = p214.CameraPosition

    if not CameraPosition then
        return
    end

    local v730 = math.clamp(p214:ReadScale(p216), 1, 2.6)
    local v731 = p214:SpawnProp(p215, "Wraith", v730)

    if not v731 then
        return
    end

    local PrimaryPart = v731.PrimaryPart
    local v732 = CameraPosition - p216
    local v733 = Vector3.new(v732.X, 0, v732.Z)
    local v734 = if v733.Magnitude < 0.001 then Vector3.new(-1, 0, 0) else v733.Unit
    local v735 = CFrame.lookAt(p216, p216 + v734)
    local _, BoundingBox = v731:GetBoundingBox()
    local v737 = v735 - Vector3.new(0, BoundingBox.Y + 4, 0)
    local v738 = collectLids(v731)

    v731:PivotTo(v737)
    v731.Parent = p215.Container
    p214:SeaBurst(p215.Container, p216, v4, v730 * 0.8)

    local v739 = v7:NextNumber(0, 6.283185307179586)
    local elapsed = os.clock()
    local v740 = false
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 3025
        -- upvalues: p214 (copy), p215 (copy), p216 (copy), v730 (copy), v731 (copy), PrimaryPart (copy), v734 (copy), v735 (copy), v737 (copy), v739 (copy), elapsed (copy), v740 (ref), connection (ref), v4 (copy)
        local v741 = os.clock() - elapsed
        local v742, v743

        if not PrimaryPart.Parent or v741 >= 5.6 then
            connection:Disconnect()

            if v731.Parent then
                v731:Destroy()
            end
        else
            local v746 = math.clamp(v741 / 1.2, 0, 1) - 1

            v742 = v746 * 2.4 * v746 * v746 + 1 + v746 * 1.4 * v746
            v743 = math.clamp((v741 - 4.3) / 1.3, 0, 1)

            if v743 > 0 and not v740 then
                v740 = true
                p214:SeaBurst(p215.Container, PrimaryPart.Position * Vector3.new(1, 0, 1) + Vector3.new(0, p216.Y, 0), v4, v730 * 0.6)
            end

            local v751 = math.clamp((v741 - 1.2) / 3.0999999999999996, 0, 1)
            local v752 = v751 * v751 * (3 - v751 * 2)

            PrimaryPart.CFrame = (v737:Lerp(v735, v742 * (1 - v743 * v743)) + v734 * (v730 * 7 * v752)) * CFrame.Angles(0, math.sin(v741 * 1.3 + v739) * 0.10471975511965978, math.sin(v741 * 2.1 + v739) * 0.10471975511965978)
        end
    end)

    for _, v758 in ipairs({
            {
                0.96,
                function() -- line: 3048
                    -- upvalues: v738 (copy)
                    v738(1, 0.4)
                end
            },
            {
                1.3,
                function() -- line: 3049
                    -- upvalues: p214 (copy), p216 (copy)
                    p214:CueSound("CursedWraith", p216, 60, 650)
                end
            },
            {
                3.1999999999999997,
                function() -- line: 3050
                    -- upvalues: v738 (copy)
                    v738(0.05, 0.08)
                end
            },
            {
                3.3499999999999996,
                function() -- line: 3051
                    -- upvalues: v738 (copy)
                    v738(1, 0.12)
                end
            },
            {
                4.3,
                function() -- line: 3052
                    -- upvalues: v738 (copy)
                    v738(0.05, 0.3)
                end
            }
        }) do
        task.delay(v758[1], function() -- line: 3054
            -- upvalues: v731 (copy), v758 (copy)
            if v731.Parent then
                v758[2]()
            end
        end)
    end

    Debris:AddItem(v731, 6.6)
end

function t3.Hand(p217, p218, p219) -- line: 3066
    -- upvalues: RunService (copy), Debris (copy), v4 (copy), v7 (copy)
    local CameraPosition = p217.CameraPosition

    if not CameraPosition then
        return
    end

    local v761 = math.clamp(p217:ReadScale(p219) * 1.1, 1.2, 3)
    local v762 = p217:SpawnProp(p218, "Hand", v761)

    if not v762 then
        return
    end

    local PrimaryPart = v762.PrimaryPart
    local t81 = {}

    for _, descendant in ipairs(v762:GetDescendants()) do
        if descendant:IsA("Motor6D") and descendant.Name == "Curl" then
            local v763 = 0
            local Part0 = descendant.Part0

            while Part0 and Part0:FindFirstChild("Curl") and v763 < 8 do
                v763 += 1
                Part0 = Part0:FindFirstChild("Curl").Part0
            end

            local v764 = descendant.Part1 ~= nil and descendant.Part1.Name == "Thumb"

            table.insert(t81, {
                Motor = descendant,
                Base = descendant.C0,
                Delay = v763 * 0.07,
                Angle = v764 and 0.7330382858376184 or 1.2566370614359172
            })
        end
    end

    local v765 = CameraPosition - p219
    local v766 = Vector3.new(v765.X, 0, v765.Z)
    local v767 = if v766.Magnitude < 0.001 then Vector3.new(-1, 0, 0) else v766.Unit
    local v770 = CFrame.lookAt(p219, p219 + v767) * CFrame.Angles(-0.20943951023931956, 0, (math.rad((v7:NextNumber(-14, 14)))))
    local _, BoundingBox = v762:GetBoundingBox()
    local v772 = v770 - Vector3.new(0, BoundingBox.Y + 4, 0)

    v762:PivotTo(v772)
    v762.Parent = p218.Container
    p217:SeaBurst(p218.Container, p219, v4, v761)
    p217:CueSound("CursedBones", p219, 50, 500)

    local elapsed = os.clock()
    local v773 = false
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 3104
        -- upvalues: p217 (copy), p218 (copy), p219 (copy), v761 (copy), v762 (copy), PrimaryPart (copy), t81 (copy), v770 (copy), v772 (copy), elapsed (copy), v773 (ref), connection (ref), v4 (copy)
        local v774 = os.clock() - elapsed
        local v775, v776

        if not PrimaryPart.Parent or v774 >= 4.2 then
            connection:Disconnect()

            if v762.Parent then
                v762:Destroy()
            end
        else
            local v779 = math.clamp(v774 / 0.5, 0, 1)

            v775 = 1 - (1 - v779) * (1 - v779)
            v776 = math.clamp((v774 - 3.1) / 1.1, 0, 1)

            if v776 > 0 and not v773 then
                v773 = true
                p217:SeaBurst(p218.Container, p219, v4, v761 * 0.6)
            end

            local v781 = if v774 > 1.1 then math.sin(v774 * 31) * 0.027925268031909273 else 0

            PrimaryPart.CFrame = v772:Lerp(v770, v775 * (1 - v776 * v776)) * CFrame.Angles(v781, 0, v781 * 0.6)

            for _, v783 in ipairs(t81) do
                local v785 = math.clamp((v774 - 1.1 - v783.Delay) / 0.55, 0, 1) - 1
                local v786 = v785 * 2.4 * v785 * v785 + 1 + v785 * 1.4 * v785

                v783.Motor.C0 = v783.Base * CFrame.Angles(-v783.Angle * v786, 0, 0)
            end
        end
    end)
    Debris:AddItem(v762, 5.2)
end

function t3.AbductionLift(_, p221, p222, p223, p224) -- line: 3133
    -- upvalues: v3 (copy), ns (copy)
    local Part = Instance.new("Part")

    Part.Name = "AbductLift"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.Parent = p221
    Part.Size = Vector3.new(7, 0.2, 7) * p224
    Part.CFrame = CFrame.new(p222 + Vector3.new(0, 0.4, 0))

    local t83 = {
        Name = "Column",
        Texture = "rbxassetid://16865903588",
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(3, 3),
        Speed = NumberRange.new(p223 / 1.15, p223 / 0.85),
        Lifetime = NumberRange.new(0.85, 1.15),
        Rotation = NumberRange.new(0, 360),
        Size = ns({
            0,
            p224 * 4.5
        }, {
            1,
            p224 * 1.5
        }),
        Transparency = ns({ 0, 0.1 }, { 0.8, 0.25 }, { 1, 1 }),
        Color = ColorSequence.new(Color3.fromRGB(226, 250, 240), v3)
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0

    for v787, v788 in pairs(t83) do
        ParticleEmitter[v787] = v788
    end

    ParticleEmitter.Parent = Part
    ParticleEmitter.Rate = 50
    ParticleEmitter.Enabled = true

    local t84 = {
        Name = "Mist",
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 1,
        ZOffset = -1,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(2, 2),
        Speed = NumberRange.new(p223 / 1.3, p223 / 1.1),
        Lifetime = NumberRange.new(1.1, 1.3),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-60, 60),
        Size = ns({
            0,
            p224 * 5
        }, {
            1,
            p224 * 2
        }),
        Transparency = ns({ 0, 0.2 }, { 0.8, 0.4 }, { 1, 1 }),
        Color = ColorSequence.new(Color3.fromRGB(226, 250, 240), v3)
    }
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Rate = 0
    ParticleEmitter2.Enabled = false
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0

    for v789, v790 in pairs(t84) do
        ParticleEmitter2[v789] = v790
    end

    ParticleEmitter2.Parent = Part
    ParticleEmitter2.Rate = 22
    ParticleEmitter2.Enabled = true

    local t85 = {
        Name = "Ripples",
        Texture = "rbxassetid://10176632695",
        LightEmission = 0.8,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        Speed = NumberRange.new(0.02),
        Lifetime = NumberRange.new(0.8, 1),
        Size = ns({
            0,
            p224 * 20
        }, {
            1,
            p224 * 3
        }),
        Transparency = ns({ 0, 1 }, { 0.3, 0.35 }, { 1, 0.2 }),
        Color = ColorSequence.new(v3:Lerp(Color3.new(1, 1, 1), 0.45))
    }
    local ParticleEmitter3 = Instance.new("ParticleEmitter")

    ParticleEmitter3.Rate = 0
    ParticleEmitter3.Enabled = false
    ParticleEmitter3.LightEmission = 1
    ParticleEmitter3.LightInfluence = 0

    for v791, v792 in pairs(t85) do
        ParticleEmitter3[v791] = v792
    end

    ParticleEmitter3.Parent = Part
    ParticleEmitter3.Rate = 2.2
    ParticleEmitter3.Enabled = true

    return Part
end

function t3.Abduction(p225, p226, p227) -- line: 3194
    -- upvalues: TweenService (copy), Debris (copy), v3 (copy), v7 (copy), ns (copy)
    local CameraPosition = p225.CameraPosition

    if not CameraPosition then
        return
    end

    local v794 = math.clamp(p225:ReadScale(p227), 1, 2.6)
    local v795 = p225:SpawnProp(p226, "Saucer", v794)
    local v796 = p225:SpawnProp(p226, "Catch", v794)

    if not v795 or not v796 then
        for _, v797 in ipairs({ v795, v796 }) do
            if v797 then
                v797:Destroy()
            end
        end
    else
        local PrimaryPart = v795.PrimaryPart
        local PrimaryPart2 = v796.PrimaryPart
        local t86 = {}

        for _, child in ipairs(v795:GetChildren()) do
            if child:IsA("BasePart") and child.Name == "Light" then
                table.insert(t86, child)
            end
        end

        local v798
        local t87 = {}

        for _, child in ipairs(PrimaryPart:GetChildren()) do
            if child:IsA("Beam") and string.sub(child.Name, 1, 7) == "Tractor" then
                child.Enabled = false
                table.insert(t87, child)
            end
        end

        local v799 = CameraPosition - p227
        local v800 = Vector3.new(v799.X, 0, v799.Z)
        local v801 = (Vector3.new(0, 1, 0)):Cross(if v800.Magnitude < 0.001 then Vector3.new(-1, 0, 0) else v800.Unit)

        if v7:NextNumber() < 0.5 then
            v801 = -v801
        end

        local v803 = CFrame.new(p227 + Vector3.new(0, v794 * 46, 0))
        local v806 = v803 + v801 * 320 * v794 + Vector3.new(0, v794 * 200, 0)
        local v809 = v803 - v801 * 380 * v794 + Vector3.new(0, v794 * 300, 0)

        v795:PivotTo(v806)
        v795.Parent = p226.Container
        v796:PivotTo(CFrame.new(p227 - Vector3.new(0, v794 * 4, 0)))
        v796.Parent = p226.Container
        TweenService:Create(PrimaryPart, TweenInfo.new(1.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            CFrame = v803
        }):Play()
        task.delay(1.3, function() -- line: 3243
            -- upvalues: p225 (copy), p226 (copy), p227 (copy), v794 (copy), PrimaryPart (copy), PrimaryPart2 (copy), t86 (copy), v798 (ref), t87 (copy), v803 (copy), TweenService (copy), v3 (copy), ns (copy)
            if not (PrimaryPart.Parent and PrimaryPart2.Parent) then
                return
            end

            v798 = p225:AbductionLift(p226.Container, p227, v794 * 40, v794)

            for _, v811 in ipairs(t87) do
                v811.Enabled = true
            end

            local t88 = {
                Name = "Bubble",
                Texture = "rbxasset://textures/particles/explosion01_shockwave_main.dds",
                LockedToPart = true,
                Speed = NumberRange.new(0),
                Lifetime = NumberRange.new(0.5, 0.6),
                Rotation = NumberRange.new(0, 360),
                Size = ns({
                    0,
                    v794 * 8
                }, {
                    0.5,
                    v794 * 9.5
                }, {
                    1,
                    v794 * 8
                }),
                Transparency = ns({ 0, 1 }, { 0.3, 0.35 }, { 0.7, 0.35 }, { 1, 1 }),
                Color = ColorSequence.new(v3:Lerp(Color3.new(1, 1, 1), 0.4))
            }
            local ParticleEmitter = Instance.new("ParticleEmitter")

            ParticleEmitter.Rate = 0
            ParticleEmitter.Enabled = false
            ParticleEmitter.LightEmission = 1
            ParticleEmitter.LightInfluence = 0

            for v812, v813 in pairs(t88) do
                ParticleEmitter[v812] = v813
            end

            ParticleEmitter.Parent = PrimaryPart2
            ParticleEmitter.Rate = 4
            ParticleEmitter.Enabled = true
            task.spawn(function() -- line: 3265
                -- upvalues: PrimaryPart (copy), t86 (copy), v798 (ref)
                local n13 = 0

                while v798 and v798.Parent and PrimaryPart.Parent and #t86 > 0 do
                    n13 = n13 % #t86 + 1

                    for v814, v815 in ipairs(t86) do
                        v815.Transparency = v814 == n13 and 0 or 0.75
                    end

                    task.wait(0.07)
                end

                for _, v816 in ipairs(t86) do
                    if v816.Parent then
                        v816.Transparency = 0
                    end
                end
            end)
            p225:SeaBurst(p226.Container, p227, v3, v794 * 0.8)

            local v817 = v803 * CFrame.new(0, v794 * -8, 0) * CFrame.Angles(0, 9.42477796076938, 0.3490658503988659)

            TweenService:Create(PrimaryPart2, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                CFrame = v817
            }):Play()
        end)
        task.delay(3.1, function() -- line: 3284
            -- upvalues: v796 (copy), PrimaryPart (copy), v798 (ref), t87 (copy), v809 (copy), TweenService (copy), Debris (copy)
            if v796.Parent then
                v796:Destroy()
            end

            for _, v818 in ipairs(t87) do
                if v818.Parent then
                    v818.Enabled = false
                end
            end

            if v798 and v798.Parent then
                for _, child in ipairs(v798:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child.Enabled = false
                    end
                end

                Debris:AddItem(v798, 1.4)
                v798 = nil
            end

            if PrimaryPart.Parent then
                TweenService:Create(PrimaryPart, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    CFrame = v809
                }):Play()
            end
        end)
        Debris:AddItem(v796, 3.3000000000000003)
        Debris:AddItem(v795, 4.1)
    end
end

return t3
