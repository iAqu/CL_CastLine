-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PrefabFolder = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder)
local t1 = {}
local t2 = {
    Sea = {
        {
            Name = "Buoye",
            Source = "Obstacle",
            Weight = 2,
            MaxScale = 2.5
        },
        {
            Name = "Lily Pad",
            Source = "Obstacle",
            Weight = 2,
            MaxScale = 2
        },
        {
            Name = "Canoe",
            Source = "Obstacle",
            Weight = 1.5,
            MaxScale = 3
        },
        {
            Name = "Raft",
            Source = "Obstacle",
            Weight = 1,
            MaxScale = 3
        },
        {
            Name = "Raft_Sail",
            Source = "Obstacle",
            Weight = 1.5,
            MaxScale = 4
        },
        {
            Name = "Surfboard",
            Source = "Obstacle",
            Weight = 1,
            MaxScale = 2.5
        },
        {
            Name = "Ice Floe",
            Source = "Obstacle",
            Weight = 2,
            MaxScale = 4
        },
        {
            Name = "Frozen Fish",
            Source = "Obstacle",
            Weight = 1,
            MaxScale = 3
        },
        {
            Name = "Boat",
            Source = "Scenery",
            Weight = 2,
            MaxScale = 5,
            Sink = 0.25
        },
        {
            Name = "Rocks",
            Source = "Scenery",
            Weight = 1,
            MaxScale = 5,
            Sink = 0.2
        }
    },
    Sky = {
        {
            Name = "Hot Air Balloon",
            Source = "Obstacle",
            Weight = 3,
            MaxScale = 6
        },
        {
            Name = "Kite",
            Source = "Obstacle",
            Weight = 1.5,
            MaxScale = 5
        },
        {
            Name = "Bird Flock",
            Source = "Obstacle",
            Weight = 2,
            MaxScale = 5
        },
        {
            Name = "Plane",
            Source = "Obstacle",
            Weight = 1,
            MaxScale = 6
        }
    },
    Cloud = {
        {
            Name = "Cloud",
            Source = "Scenery",
            Weight = 1,
            MaxScale = 10
        }
    },
    Far = {
        {
            Name = "Island",
            Source = "Obstacle",
            Weight = 2,
            MaxScale = 9
        },
        {
            Name = "Lighthouse",
            Source = "Scenery",
            Weight = 1,
            MaxScale = 7,
            Sink = 0.03
        },
        {
            Name = "Rocks",
            Source = "Scenery",
            Weight = 1.5,
            MaxScale = 9,
            Sink = 0.2
        },
        {
            Name = "Iceberg",
            Source = "Obstacle",
            Weight = 2,
            MaxScale = 8
        }
    },
    Under = {
        {
            Name = "Island",
            Source = "Obstacle",
            Weight = 1.5,
            MaxScale = 6
        },
        {
            Name = "Flat_Island",
            Source = "Obstacle",
            Weight = 1.5,
            MaxScale = 6
        },
        {
            Name = "Boat",
            Source = "Scenery",
            Weight = 2,
            MaxScale = 6,
            Sink = 0.25
        },
        {
            Name = "Raft_Sail",
            Source = "Obstacle",
            Weight = 1,
            MaxScale = 5
        },
        {
            Name = "Icebreaker",
            Source = "Obstacle",
            Weight = 1,
            MaxScale = 5
        },
        {
            Name = "Iceberg",
            Source = "Obstacle",
            Weight = 1,
            MaxScale = 5
        },
        {
            Name = "Rocks",
            Source = "Scenery",
            Weight = 1,
            MaxScale = 6,
            Sink = 0.2
        }
    }
}
local t3 = {
    Sea = {
        Catalog = "Sea",
        Visible = 2.5,
        DepthMin = 0.2,
        DepthMax = 1,
        DepthFloor = 12,
        Angle = 0.045
    },
    SeaFront = {
        Catalog = "Sea",
        Visible = 1,
        DepthMin = -0.55,
        DepthMax = -0.3,
        DepthFloor = 0,
        Angle = 0.05,
        FlightClearance = 45,
        MinSide = 150
    },
    Sky = {
        Catalog = "Sky",
        Visible = 1.5,
        DepthMin = 0.45,
        DepthMax = 1.1,
        DepthFloor = 24,
        Angle = 0.07,
        RiseMin = 0.22,
        RiseMax = 0.7,
        RiseBothWays = true,
        MinAltitude = 24
    },
    Cloud = {
        Catalog = "Cloud",
        Visible = 1.5,
        DepthMin = 0.6,
        DepthMax = 1.4,
        DepthFloor = 45,
        Angle = 0.15,
        RiseMin = 0.2,
        RiseMax = 1,
        MinAltitude = 75,
        NoFarBoost = true
    },
    Far = {
        Catalog = "Far",
        Visible = 1,
        DepthMin = 1.3,
        DepthMax = 2.2,
        DepthFloor = 80,
        Angle = 0.11,
        MinDepthRoom = 180
    },
    Under = {
        Catalog = "Under",
        Visible = 1,
        DepthMin = 0,
        DepthMax = 0.25,
        DepthFloor = 0,
        Angle = 0.07,
        FlightClearance = 60
    }
}
local t4 = {
    ["Hot Air Balloon"] = 1.9,
    Kite = 2.2,
    ["Bird Flock"] = 1.6,
    Plane = 1.2,
    Island = 0.25,
    Flat_Island = 0.3,
    Iceberg = 0.3,
    Icebreaker = 0.4
}

local function growCap(p1) -- line: 207
    return (math.clamp(42.00000000000001 / math.max(p1, 0.001), 1, 4))
end

local t5 = {}

local function sceneryFolder() -- line: 218
    -- upvalues: PrefabFolder (copy)
    return PrefabFolder.Get("Scenery", 0)
end

function t1.Template(p2, p3) -- line: 222
    -- upvalues: PrefabFolder (copy), t5 (copy)
    local v2 = p3.Source .. ":" .. p3.Name
    local v3 = t5[v2]

    if v3 ~= nil then
        return v3 or nil
    end

    local result

    if p3.Source == "Obstacle" then
        local GetInstance = p2.Content.Item.Obstacle.GetInstance
        local Obstacle = p2.Content.Item.Obstacle
        local Name = p3.Name
        local ok

        ok, result = pcall(GetInstance, Obstacle, Name)

        if not ok or not result then
            result = nil
        end
    else
        local v4 = PrefabFolder.Get("Scenery", 0)
        local v5 = v4 and v4:FindFirstChild(p3.Name)

        result = v5 and v5:Clone()
    end

    if result and result:IsA("Model") then
        t5[v2] = result

        return result
    end

    return nil
end

local t6 = {}

function t1.Metrics(p4, p5) -- line: 247
    -- upvalues: t6 (copy)
    local v6 = p5.Source .. ":" .. p5.Name
    local v7 = t6[v6]

    if v7 ~= nil then
        return v7 or nil
    end

    local v8 = p4:Template(p5)

    if v8 then
        local Position = v8:GetPivot().Position
        local BoundingBox, BoundingBox2 = v8:GetBoundingBox()
        local t7 = {
            Radius = BoundingBox2.Magnitude / 2 + ((BoundingBox.Position - Position) * Vector3.new(1, 0, 1)).Magnitude,
            CentreY = BoundingBox.Position.Y - Position.Y,
            Height = BoundingBox2.Y
        }

        t6[v6] = t7

        return t7
    end

    t6[v6] = false

    return nil
end

function t1.Acquire(p6, p7, p8, p9) -- line: 270
    local v9 = p7.Source .. ":" .. p7.Name
    local v10 = p6.Pools[v9]
    local v11 = v10 and table.remove(v10)

    if not v11 then
        local v12

        if p7.Source == "Obstacle" then
            v12 = p6.Content.Item.Obstacle:Build(p7.Name, p8, p9)
        else
            local v13 = p6:Template(p7)

            v12 = v13 and v13:Clone()
        end

        if not v12 then
            return nil
        end

        local t8 = {}
        local t9 = {}

        for _, v14 in ipairs(v12:QueryDescendants("BasePart")) do
            v14.Anchored = true
            v14.CanCollide = false
            v14.CanQuery = false
            v14.CanTouch = false
            table.insert(t8, v14)
            table.insert(t9, v14.Transparency)
        end

        v11 = {
            Key = v9,
            Model = v12,
            Parts = t8,
            Base = t9
        }
    end

    local Model = v11.Model

    if math.abs(Model:GetScale() - p9) > 0.001 then
        Model:ScaleTo(p9)
    end

    Model:PivotTo(p8)

    return v11
end

function t1.Release(p10, p11) -- line: 304
    if p11.Fade or p11.Alpha and p11.Alpha < 1 then
        p11.Fade = nil

        for v16, v17 in ipairs(p11.Parts) do
            v17.Transparency = p11.Base[v16]
        end
    end

    p11.Alpha = nil
    p11.Model.Parent = nil

    local v18 = p10.Pools[p11.Key]

    if not v18 then
        v18 = {}
        p10.Pools[p11.Key] = v18
    end

    if #v18 < 10 then
        table.insert(v18, p11)
    else
        p11.Model:Destroy()
    end
end

local function buildPath(p12) -- line: 328
    local t10 = {}
    local v19 = p12.start

    local function push(p13, p14) -- line: 331
        -- upvalues: t10 (copy), v19 (ref)
        if p13 then
            table.insert(t10, {
                From = v19,
                To = p13,
                Height = p14 or 0
            })
            v19 = p13
        end
    end

    local v20 = p12.firstLanding or p12.landing
    local arcHeight = p12.arcHeight

    if v20 then
        table.insert(t10, {
            From = v19,
            To = v20,
            Height = arcHeight or 0
        })
        v19 = v20
    end

    for _, v21 in ipairs(p12.bounces or {}) do
        local Position, Height = v21.Position, v21.Height

        if Position then
            table.insert(t10, {
                From = v19,
                To = Position,
                Height = Height or 0
            })
            v19 = Position
        end
    end

    return t10
end

function t1.PathAt(p15, p16) -- line: 345
    local State = p15.State

    for _, v22 in ipairs(State.Legs) do
        local v23 = p15:Along(v22.From)
        local v24 = p15:Along(v22.To)

        if v23 < v24 and v23 <= p16 and p16 <= v24 then
            local v25 = (p16 - v23) / (v24 - v23)

            return v22.From:Lerp(v22.To, v25) + Vector3.new(0, 4 * v22.Height * v25 * (1 - v25), 0)
        end
    end

    local v28 = if p16 <= 0 then State.Origin else State.Landing

    return v28 + State.Axis * (p16 - p15:Along(v28)) * Vector3.new(1, 0, 1) + Vector3.new(0, State.WaterY - v28.Y, 0)
end

function t1.Along(p17, p18) -- line: 360
    local State = p17.State

    return ((p18 - State.Origin) * Vector3.new(1, 0, 1)):Dot(State.Axis)
end

function t1.Begin(p19, p20, p21) -- line: 365
    -- upvalues: t2 (copy), t3 (copy), buildPath (copy)
    p19:Clear()

    if not (p20 and p20.start and p20.landing and p20.swimAxis) then
        return
    end

    local v31 = p20.swimAxis * Vector3.new(1, 0, 1)

    if v31.Magnitude < 0.001 then
        return
    end

    local Unit = v31.Unit
    local v32 = p19.Sub.ThrowCamera:ComputeSideOffset() * Vector3.new(1, 0, 1)
    local v33 = if v32.Magnitude > 0.001 then v32.Unit else Unit:Cross((Vector3.new(0, 1, 0)))
    local v34 = p20.surface or p20.landing.Y - 1

    p19.State = {
        FrontierStarted = false,
        Axis = Unit,
        Behind = -v33,
        Origin = p20.start,
        Landing = p20.landing,
        WaterY = p20.landing.Y,
        SurfaceY = v34,
        World = p21,
        Legs = buildPath(p20),
        Blocked = {},
        Layers = {},
        Live = {},
        Rng = Random.new(),
        Started = os.clock()
    }

    for _, v35 in ipairs(p20.obstacles or {}) do
        local v36 = p19:Metrics({
            Source = "Obstacle",
            Name = v35.Name
        })

        if v36 then
            local v37 = v35.Scale or 1
            local v38 = v36.Radius * v37

            table.insert(p19.State.Blocked, {
                Centre = v35.CFrame.Position + Vector3.new(0, v36.CentreY * v37, 0),
                Radius = v38,
                Grown = v38 * math.clamp(42.00000000000001 / math.max(v38, 0.001), 1, 4)
            })
        end
    end

    for v41, v42 in pairs(t3) do
        local t15 = {}
        local n1 = 0

        for _, v43 in ipairs(t2[v42.Catalog]) do
            local v44 = true

            if v43.Source == "Obstacle" then
                local v45 = p19.Content.Item.Obstacle.Items[v43.Name]

                v44 = v45 ~= nil and (v45.World == nil or v45.World == p21)
            end

            if v44 and p19:Metrics(v43) then
                table.insert(t15, v43)
                n1 += v43.Weight
            end
        end

        p19.State.Layers[v41] = {
            Frontier = nil,
            Config = v42,
            Pool = t15,
            Total = n1,
            Pieces = {}
        }
    end
end

function t1.Pick(p22, p23) -- line: 426
    if p23.Total <= 0 then
        return nil
    end

    local v46 = p22.State.Rng:NextNumber() * p23.Total

    for _, v47 in ipairs(p23.Pool) do
        v46 -= v47.Weight

        if v46 <= 0 then
            return v47
        end
    end

    return p23.Pool[#p23.Pool]
end

local function layerDepth(p24, p25, p26, p27) -- line: 442
    local v48 = (p24.DepthMin + (p24.DepthMax - p24.DepthMin) * p26) * p25 + p24.DepthFloor

    if v48 >= 0 then
        local v49 = p27 - p25

        return if not p24.MinDepthRoom or not (v49 < p24.MinDepthRoom) then math.min(v48, (math.max(v49, 0))) else nil
    end

    return (math.max(v48, -p25 * 0.7))
end

function t1.Place(p28, p29, p30, p31) -- line: 459
    local State = p28.State
    local Config = p29.Config
    local v52 = p28:Pick(p29)
    local v53 = v52 and p28:Metrics(v52)

    if not v53 then
        return nil
    end

    local Rng = State.Rng
    local v54 = p28:PathAt(p30)
    local v55 = v54.Y - State.SurfaceY

    if Config.FlightClearance and v55 < Config.FlightClearance or Config.MinSide and p31 < Config.MinSide then
        return nil
    end

    local v56 = Rng:NextNumber()
    local v57 = State.Budget or 430
    local v58 = (Config.DepthMin + (Config.DepthMax - Config.DepthMin) * v56) * p31 + Config.DepthFloor
    local v59

    if v58 >= 0 then
        local v60 = v57 - p31

        v59 = if Config.MinDepthRoom and v60 < Config.MinDepthRoom then nil else math.min(v58, (math.max(v60, 0)))
    else
        v59 = math.max(v58, -p31 * 0.7)
    end

    if not v59 then
        return nil
    end

    local v64 = math.tan(math.rad(workspace.CurrentCamera.FieldOfView) / 2) / 0.7002075382097097
    local v65 = if Config.NoFarBoost then 0 else math.clamp((p31 - 120) / 200, 0, 1)
    local v69 = math.clamp(Config.Angle * math.max(v64, 1) * (v65 * 0.3500000000000001 + 1) * (p31 + v59) / v53.Radius, 1, v52.MaxScale * (v65 * 1.5 + 1))
    local v70 = v53.Radius * v69

    if v59 >= 0 and Config.Catalog ~= "Under" and v59 < v70 + 14 then
        v59 = v70 + 14
    end

    local v71 = p31 + v59
    local v72 = ((v54 - State.Origin) * Vector3.new(1, 0, 1)):Dot(-State.Behind)
    local v73 = State.Origin + State.Axis * p30 * Vector3.new(1, 0, 1) - State.Behind * v72 + State.Behind * v59
    local v74

    if Config.RiseMin then
        local v75 = Config.RiseMin + (Config.RiseMax - Config.RiseMin) * Rng:NextNumber()

        if Config.RiseBothWays and Rng:NextNumber() < 0.5 then
            v75 = -v75
        end

        v74 = math.max(v54.Y + v75 * p31, State.SurfaceY + Config.MinAltitude + v70 * 0.5) - v53.CentreY * v69
    elseif v52.Source == "Obstacle" then
        local v78 = p28.Content.Item.Obstacle.Items[v52.Name]

        v74 = State.SurfaceY + (v78.Altitude and v78.Altitude[1] or 0) * v69
    else
        v74 = State.SurfaceY - (v52.Sink or 0) * v53.Height * v69
    end

    local v79 = Vector3.new(v73.X, v74, v73.Z)
    local v81 = v79 + Vector3.new(0, v53.CentreY * v69, 0)

    if v71 + v70 > (State.Budget or 430) + v70 * 0.5 and v59 >= 0 then
        return nil
    end

    if math.abs(v59) < v70 + 14 then
        for _, v82 in ipairs({
                p30 - v70,
                p30,
                p30 + v70
            }) do
            if math.abs(v81.Y - p28:PathAt(v82).Y) < v70 + 22 then
                return nil
            end
        end
    end

    local v84 = -State.Behind

    for _, v85 in ipairs(State.Blocked) do
        if (v85.Centre - v81).Magnitude < v85.Grown + v70 + 20 then
            return nil
        end

        local v87 = v85.Centre + v84 * math.max(p31, v85.Radius * 2.6)
        local v88 = v85.Centre - v87
        local v89 = v81 - v87
        local v92 = math.asin((math.min(v85.Radius / math.max(v88.Magnitude, 0.001), 1)))
        local v95 = math.asin((math.min(v70 / math.max(v89.Magnitude, 0.001), 1)))

        if math.acos((math.clamp(v88.Unit:Dot(v89.Unit), -1, 1))) < v92 + v95 + 0.05235987755982989 then
            return nil
        end
    end

    for _, v98 in pairs(State.Layers) do
        local Pieces = v98.Pieces

        for i = #Pieces, 1, -1 do
            local v99 = Pieces[i]

            if v99.Along < p30 - v70 - 400 then
                break
            end

            if (v99.Centre - v81).Magnitude < v99.Radius + v70 + 6 then
                return nil
            end
        end
    end

    local v100 = if v52.Name ~= "Cloud" and Config.Catalog ~= "Far" and Config.Catalog ~= "Under" then (Rng:NextNumber() - 0.5) * 0.8726646259971648 else Rng:NextNumber() * 3.141592653589793 * 2
    local v101 = CFrame.lookAt(Vector3.new(0, 0, 0), State.Axis) * CFrame.Angles(0, v100, 0)

    return {
        Entry = v52,
        CFrame = CFrame.new(v79) * v101,
        Scale = v69,
        Centre = v81,
        Radius = v70,
        Along = p30
    }
end

function t1.Extend(p32, p33, p34, p35, p36, p37) -- line: 572
    local Config = p33.Config
    local v102 = p32.State.Budget or 430
    local v103 = (Config.DepthMin + (Config.DepthMax - Config.DepthMin) * 0.5) * p35 + Config.DepthFloor
    local v104

    if v103 >= 0 then
        local v105 = v102 - p35

        v104 = if Config.MinDepthRoom and v105 < Config.MinDepthRoom then nil else math.min(v103, (math.max(v105, 0)))
    else
        v104 = math.max(v103, -p35 * 0.7)
    end

    local v109 = (p35 + math.max(v104 or 0, 0)) * p36
    local v111 = (p37 + math.max(v104 or 0, 0)) * p36 * 2 * 1.25 + 120

    if not p33.Frontier then
        p33.Frontier = p34 - v111
    end

    local v113 = math.max(v109 * 2 / Config.Visible, 6)
    local n2 = 0

    while p33.Frontier < p34 + v111 and n2 < 24 do
        n2 += 1

        local v114 = (p32.State.Rng:NextNumber() - 0.5) * v113 * 0.8
        local v115 = if v104 then p32:Place(p33, p33.Frontier + v113 * 0.5 + v114, p35) else nil

        if v115 then
            table.insert(p33.Pieces, v115)
        end

        p33.Frontier += v113
    end
end

local function firstAtOrAfter(p38, p39) -- line: 595
    local v116 = 1
    local v117 = #p38 + 1

    while v116 < v117 do
        local v118 = (v116 + v117) // 2

        if p38[v118].Along < p39 then
            v116 = v118 + 1
        else
            v117 = v118
        end
    end

    return v116
end

function t1.Update(p40, p41) -- line: 608
    -- upvalues: firstAtOrAfter (copy)
    local State = p40.State

    if not State then
        return
    end

    p40:StepReactions()
    p40:StepTargets()

    local CurrentCamera = workspace.CurrentCamera
    local HangPoint = p40.Cinematic.HangPoint

    if not CurrentCamera or not HangPoint or p40.Cinematic.ReturnStart then
        return
    end

    local _CFrame = CurrentCamera.CFrame
    local ThrowCamera = p40.Cinematic.Sub.ThrowCamera
    local Budget = rawget(ThrowCamera, "Budget")
    local v119 = if Budget then Budget - 10 else 430

    State.Budget = v119

    local v121 = math.tan(math.rad(CurrentCamera.FieldOfView) / 2)
    local ViewportSize = CurrentCamera.ViewportSize
    local v123 = v121 * ViewportSize.X / math.max(ViewportSize.Y, 1)
    local v124 = ViewportSize.Y / (v121 * 2)
    local v126 = math.max((_CFrame.Position - HangPoint):Dot(-State.Behind), 12)
    local v127 = p40:Along(_CFrame.Position)
    local v129 = math.max(v126, rawget(ThrowCamera, "SideGoal") or 0)
    local SideForHeight = rawget(ThrowCamera, "SideForHeight")

    if SideForHeight then
        local v131 = math.max(v126 * v123 * 2, 300)

        for i = 1, 4 do
            v129 = math.max(v129, SideForHeight(ThrowCamera, p40:PathAt(v127 + v131 * i / 4).Y - State.SurfaceY))
        end
    end

    local v133 = CFrame.lookAt(HangPoint - State.Behind * v129, HangPoint)

    local function test(p42, p43, p44) -- line: 655
        -- upvalues: v119 (copy), v121 (copy), v123 (copy), v124 (copy)
        local v134 = p42:PointToObjectSpace(p43.Centre)
        local v135 = -v134.Z

        if v135 < -p43.Radius or v119 + 190 < v135 then
            return false, false, 0
        end

        local v136 = math.max(v135, 1)
        local v137 = math.abs(v134.X) <= v136 * v123 * p44 + p43.Radius
        local v138 = math.abs(v134.Y) <= v136 * v121 * p44 + p43.Radius
        local v139 = math.abs(v134.X) <= v136 * v123 + p43.Radius and math.abs(v134.Y) <= v136 * v121 + p43.Radius

        return v137 and v138, v139, p43.Radius / v136 * v124
    end

    local v140 = os.clock() - (State.Started or 0) < 1.2
    local Live = State.Live

    for i = #Live, 1, -1 do
        local v141 = Live[i]

        if not test(_CFrame, v141, 2.6) and not test(v133, v141, 2.6) then
            p40:Release(v141.Record)
            v141.Record = nil
            table.remove(Live, i)
        end
    end

    local v142 = if v140 then 10 else 4
    local n3 = 0

    for _, v143 in pairs(State.Layers) do
        p40:Extend(v143, v127, v129, v123, v129)

        if not (v142 <= n3 or #Live >= 64) then
            local Config = v143.Config
            local v144 = (Config.DepthMin + (Config.DepthMax - Config.DepthMin) * 1) * v126 + Config.DepthFloor
            local v145

            if v144 >= 0 then
                local v146 = v119 - v126

                if not Config.MinDepthRoom or not (v146 < Config.MinDepthRoom) then
                    v145 = math.min(v144, (math.max(v146, 0)))
                end
            else
                v145 = math.max(v144, -v126 * 0.7)
            end

            local v150 = (v129 + math.abs(v145 or 0)) * v123 * 2 + 150
            local Pieces = v143.Pieces

            for j = firstAtOrAfter(Pieces, v127 - v150), #Pieces do
                local v151 = Pieces[j]

                if v151.Along > v127 + v150 then
                    break
                end

                local v152, v153, v154

                if not v151.Record then
                    v152, v153, v154 = test(_CFrame, v151, 2)

                    if not v153 or not (v154 >= 8) or not ((v119 - (v151.Centre - _CFrame.Position).Magnitude) / 80 > 0.25) then
                        local v156, _, v157 = test(v133, v151, 2)

                        if v152 and v154 >= 3 or v156 and v157 >= 3 then
                            local v158 = p40:Acquire(v151.Entry, v151.CFrame, v151.Scale)

                            if v158 then
                                v151.Record = v158

                                if v153 then
                                    v158.Fade = 0
                                    v158.Alpha = 0

                                    for _, v159 in ipairs(v158.Parts) do
                                        v159.Transparency = 1
                                    end
                                end

                                v158.Model.Parent = State.Folder or p40:Folder()
                                table.insert(Live, v151)
                                n3 += 1

                                if v142 <= n3 or #Live >= 64 then
                                    break
                                end
                            end
                        end
                    end
                end

                n3 = n3
            end
        end
    end

    local CFramePosition = _CFrame.Position

    for _, v160 in ipairs(Live) do
        local Record = v160.Record

        if Record then
            if Record.Fade then
                Record.Fade = math.min(Record.Fade + p41 / 0.35, 1)
            end

            local v163 = math.clamp((v119 - (v160.Centre - CFramePosition).Magnitude) / 80, 0, 1)
            local v164 = (Record.Fade or 1) * v163
            local v165 = Record.Alpha or 1

            if math.abs(v164 - v165) > 0.03 then
                Record.Alpha = v164

                for v167, v168 in ipairs(Record.Parts) do
                    v168.Transparency = 1 - (1 - Record.Base[v167]) * v164
                end
            elseif v164 == 1 and v165 ~= 1 or v164 == 0 and v165 ~= 0 then
                Record.Alpha = v164

                for v171, v172 in ipairs(Record.Parts) do
                    v172.Transparency = 1 - (1 - Record.Base[v171]) * v164
                end
            end

            if Record.Fade and Record.Fade >= 1 then
                Record.Fade = nil
            end
        end
    end
end

function t1.Folder(p45) -- line: 760
    local State = p45.State

    if not State.Folder then
        local Folder = Instance.new("Folder")

        Folder.Name = "ThrowScenery"
        Folder.Parent = workspace
        State.Folder = Folder
    end

    return State.Folder
end

function t1.React(p46, p47, p48, p49, p50, p51) -- line: 773
    -- upvalues: t4 (copy)
    if not p48 then
        return
    end

    local v175 = p46.Cinematic:ObstacleAt(p47)

    if v175 then
        for _, v176 in ipairs(p46.Reactions) do
            if v176.Model == v175 then
                return
            end
        end

        local v177 = p46.Targets[v175]

        if v177 then
            v177.Struck = true
        end

        local v178 = p48:Cross(if not (p49 and p49.Magnitude > 0.001) then Vector3.new(0, 0, 1) else p49.Unit)
        local GetScale = v175.GetScale
        local ok, result = pcall(GetScale, v175)
        local v181 = (t4[v175.Name] or 1) * (if p50 then 1.8 else 1) * math.clamp(p51 or 1, 0.75, 2.2)
        local Reactions = p46.Reactions
        local t16 = {
            Model = v175
        }

        t16.Base = if v177 then v177.Base else v175:GetPivot()

        local v182 = -p48 * 1.6

        if not ok then
            result = 1
        end

        t16.Push = v182 * result * v181
        t16.Spin = if v178.Magnitude > 0.001 then v178.Unit else Vector3.new(1, 0, 0)
        t16.Tilt = 0.19198621771937624 * v181
        t16.Start = os.clock()
        table.insert(Reactions, t16)
    end
end

function t1.StepTargets(p52) -- line: 808
    local Cinematic = p52.Cinematic
    local Obstacles = Cinematic.Obstacles

    if not Obstacles then
        return
    end

    local ApproachPoint = rawget(Cinematic, "ApproachPoint")
    local v183 = if ApproachPoint then Cinematic:ObstacleAt(ApproachPoint) else nil
    local v184 = if not (v183 and Cinematic.ContactRemaining) then nil else Cinematic.ContactRemaining / Cinematic:CastSpeed()
    local v185 = os.clock() * 0.45 * 3.141592653589793 * 2
    local CurrentCamera = workspace.CurrentCamera
    local CFramePosition = CurrentCamera.CFrame.Position
    local v188 = math.max(math.tan(math.rad(CurrentCamera.FieldOfView) / 2) / 0.7002075382097097, 1) * 0.07
    local HangPoint = rawget(Cinematic, "HangPoint")

    for _, v189 in ipairs(Obstacles) do
        if v189.Parent then
            local v190 = p52.Targets[v189]

            if not v190 then
                local GetScale = v189.GetScale
                local ok, result = pcall(GetScale, v189)
                local v191 = p52.Content.Item.Obstacle.Items[v189.Name]

                if not ok then
                    result = 1
                end

                local BoundingBox, BoundingBox2 = v189:GetBoundingBox()
                local Pivot = v189:GetPivot()

                v190 = {
                    Struck = false,
                    Grow = 1,
                    Base = Pivot,
                    Phase = math.random() * 3.141592653589793 * 2,
                    Scale = result
                }
                v190.Amp = (v191 and v191.Air and 0.9 or 0.35) * result
                v190.Radius = BoundingBox2.Magnitude / 2
                v190.CentreOffset = BoundingBox.Position - Pivot.Position
                v190.Cap = math.clamp(42.00000000000001 / math.max(v190.Radius, 0.001), 1, 4)
                p52.Targets[v189] = v190
            end

            if not v190.Struck then
                local v193, v194

                if v189 == v183 and v184 then
                    v193 = math.clamp(v184 / 0.7, 0, 1)

                    if v184 < 0.35 then
                        local v196 = 1 - v184 / 0.35

                        v194 = -(0.6 * v190.Scale * (if rawget(Cinematic, "ApproachSuper") then 1.8 else 1)) * math.sin(3.141592653589793 * v196)
                    else
                        v194 = 0
                    end
                else
                    v193 = 1
                    v194 = 0
                end

                local v199 = v190.Base.Position + v190.CentreOffset
                local v201 = math.clamp(v188 * (v199 - CFramePosition).Magnitude / v190.Radius, 1, v190.Cap)

                if HangPoint then
                    v201 = math.min(v201, (math.max(((v199 - HangPoint).Magnitude - 12) / v190.Radius, 1)))
                end

                if v189 == v183 and v184 then
                    v201 = (v201 - 1) * math.clamp((v184 - 0.2) / 0.49999999999999994, 0, 1) + 1
                end

                if v201 < 1.02 then
                    v201 = 1
                end

                if math.abs(v201 - v190.Grow) > 0.02 * v190.Grow or v201 == 1 and v190.Grow ~= 1 then
                    v189:ScaleTo(v190.Scale * v201)
                    v190.Grow = v201
                end

                local v207 = v185 + v190.Phase
                local v208 = math.sin(v207) * v190.Amp * v193 + v194
                local v210 = math.sin(v207 * 0.77 + 1.3) * 0.061086523819801536 * v193
                local Base = v190.Base

                v189:PivotTo(CFrame.new(Base.Position + Vector3.new(0, v208, 0)) * CFrame.Angles(v210, 0, v210 * 0.6) * Base.Rotation)
            end
        end
    end
end

function t1.StepReactions(p53) -- line: 885
    local Reactions = p53.Reactions

    if #Reactions == 0 then
        return
    end

    local elapsed = os.clock()

    for i = #Reactions, 1, -1 do
        local v211 = Reactions[i]
        local Model = v211.Model
        local v212 = elapsed - v211.Start

        if Model.Parent then
            if v212 >= 1.6 then
                Model:PivotTo(v211.Base)
                table.remove(Reactions, i)
            else
                local v216 = math.exp(-3.2 * v212) * math.sin(v212 * 1.6 * 3.141592653589793 * 2)
                local v217 = CFrame.fromAxisAngle(v211.Spin, v211.Tilt * v216)

                Model:PivotTo(CFrame.new(v211.Base.Position + v211.Push * v216) * v217 * v211.Base.Rotation)
            end
        else
            table.remove(Reactions, i)
        end
    end
end

function t1.Clear(p54) -- line: 908
    local State = p54.State

    if State then
        for _, v218 in ipairs(State.Live) do
            if v218.Record then
                p54:Release(v218.Record)
                v218.Record = nil
            end
        end

        if State.Folder then
            State.Folder:Destroy()
        end
    end

    p54.State = false
    p54.Reactions = {}
    p54.Targets = {}
end

function t1.Init(p55) -- line: 928
    p55.Pools = {}
    p55.State = false
    p55.Reactions = {}
    p55.Targets = {}
end

return t1
