-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local Splash = require(script:FindFirstAncestor("Controllers").Pets.Fishing.Splash)
local t1 = {
    { "Terrain", "Pond", "Deck" }
}

local function inPond(p1, p2, p3, p4) -- line: 21
    return Vector2.new(p1.Y / p2, p1.Z / p3).Magnitude <= p4 + 1E-06
end

local function turnToward(p5, p6, p7) -- line: 25
    return p5 + math.clamp((p6 - p5 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793, -p7, p7)
end

local t2 = {
    Container = false,
    Water = false,
    KeepOut = false,
    Entries = false,
    Active = false,
    Watching = false,
    Thread = false,
    Seeded = false,
    SideHeading = 0,
    Showing = false,
    SizeShown = false,
    Bounds = function(_, p9) -- Bounds | line: 44
        local _, BoundingBox = p9:GetBoundingBox()

        return Vector3.new(BoundingBox.X, 0, BoundingBox.Z).Magnitude / 2, BoundingBox.Y / 2
    end,
    Reach = function(p10, p11) -- Reach | line: 49
        local Size = p10.Water.Size
        local v3 = Size.Y / 2
        local v4 = Size.Z / 2

        return v3, v4, (math.max(1 - (p11 + 0.5) / math.min(v3, v4), 0.05))
    end,
    ReadKeepOut = function(p12, p13) -- ReadKeepOut | line: 56
        -- upvalues: t1 (copy)
        local t3 = {}

        for _, v6 in t1 do
            local v7 = p13

            for _, v8 in v6 do
                v7 = v7 and v7:FindFirstChild(v8)
            end

            if v7 then
                local n1 = 1e999
                local n2 = (-1e999)
                local n3 = 1e999
                local n4 = (-1e999)

                for _, descendant in v7:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        local v9 = descendant.Size / 2
                        local v10 = n1
                        local v11 = n2
                        local v12 = n3
                        local v13 = n4

                        for _, v14 in { -1, 1 } do
                            local v15 = v10
                            local v16 = v11
                            local v17 = v12
                            local v18 = v13

                            for _, v19 in { -1, 1 } do
                                for _, v24 in { -1, 1 } do
                                    local v28 = descendant.CFrame:PointToWorldSpace((Vector3.new(v9.X * v14, v9.Y * v19, v9.Z * v24)))
                                    local v29 = p12.Water.CFrame:PointToObjectSpace(v28)

                                    v15 = math.min(v15, v29.Y)
                                    v16 = math.max(v16, v29.Y)
                                    v17 = math.min(v17, v29.Z)
                                    v18 = math.max(v18, v29.Z)
                                end

                                v13 = v18
                                v10 = v15
                                v11 = v16
                                v12 = v17
                            end

                            n4 = v13
                            n1 = v10
                            n2 = v11
                            n3 = v12
                        end
                    end
                end

                if n1 < n2 then
                    table.insert(t3, {
                        MinY = n1,
                        MaxY = n2,
                        MinZ = n3,
                        MaxZ = n4
                    })
                end
            end
        end

        return t3
    end,
    Blocked = function(p14, p15, p16) -- Blocked | line: 90
        local v30 = p16 + 1

        for _, v31 in p14.KeepOut or {} do
            if p15.Y > v31.MinY - v30 and p15.Y < v31.MaxY + v30 and p15.Z > v31.MinZ - v30 and p15.Z < v31.MaxZ + v30 then
                return true
            end
        end

        return false
    end,
    RandomTarget = function(p17, p18) -- RandomTarget | line: 100
        local v32, v33, v34 = p17:Reach(p18)
        local v35 = Vector3.new(0, 0, 0)

        for _ = 1, 8 do
            local v36 = math.random() * 3.141592653589793 * 2
            local v38 = math.sqrt((math.random())) * v34

            v35 = Vector3.new(0, v32 * v38 * math.cos(v36), v33 * v38 * math.sin(v36))

            if not p17:Blocked(v35, p18) then
                break
            end
        end

        return v35
    end
}

function t2.Contain(p19, p20, p21) -- line: 116
    local v41, v42, v43 = p19:Reach(p21)
    local v44

    if Vector2.new(p20.Y / v41, p20.Z / v42).Magnitude <= v43 + 1E-06 then
        v44 = p20
    else
        local v45 = Vector2.new(p20.Y / v41, p20.Z / v42).Unit * v43

        v44 = Vector3.new(0, v45.X * v41, v45.Y * v42)
    end

    local v48 = p21 + 1

    for _, v49 in p19.KeepOut or {} do
        local Y, Z = v44.Y, v44.Z

        if v49.MinY - v48 < Y and Y < v49.MaxY + v48 and v49.MinZ - v48 < Z and Z < v49.MaxZ + v48 then
            local v51 = Vector3.new(0, v49.MinY - v48, Z)
            local v53 = Vector3.new(0, v49.MaxY + v48, Z)
            local v55 = Vector3.new(0, Y, v49.MinZ - v48)
            local v56 = v49.MaxZ + v48
            local n5 = 1e999
            local v57

            for _, v58 in {
                    v51,
                    v53,
                    v55,
                    (Vector3.new(0, Y, v56))
                } do
                local Magnitude = (v58 - v44).Magnitude

                if Magnitude < n5 and Vector2.new(v58.Y / v41, v58.Z / v42).Magnitude <= v43 + 1E-06 then
                    n5 = Magnitude
                    v57 = v58
                end
            end

            if v57 then
                return v57, true
            end
        end
    end

    return v44, false
end

function t2.WorldPoint(p22, p23, p24) -- line: 147
    local v59 = p22.Water.CFrame:PointToWorldSpace(p23)

    return (Vector3.new(v59.X, p22.Water.Position.Y + p24, v59.Z))
end

function t2.ThrowOrigin(_) -- line: 152
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    return if HumanoidRootPart then HumanoidRootPart.Position + Vector3.new(0, 2, 0) else nil
end

function t2.SizeSetting(p26) -- line: 161
    local v61 = p26.PlayerData:Get()
    local v62 = v61 and v61.Settings

    return v62 and v62.PondFishSize or "Default"
end

function t2.Add(p27, p28, p29) -- line: 167
    local function v63() -- line: 168
        -- upvalues: p27 (copy), p29 (copy)
        return p27.Content.Item.Fish:GetInstance(p29)
    end

    local ok, result = pcall(v63)

    if not (ok and result) then
        return
    end

    local v64 = type(p29.Data) == "table" and p29.Data.Size or 1
    local v65 = p27.Modules.Pond.Sim:MaxSize(p29.Name)
    local v66 = p27.Config.PondConfig.FishDisplay[p27:SizeSetting()]

    if v66 then
        local _, BoundingBox = result:GetBoundingBox()
        local v67 = math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z) / result:GetScale()

        v65 = math.min(v65, v66.MaxSize, v66.MaxStuds / v67)
    end

    if v65 < v64 then
        result:ScaleTo(v65)
    end

    for _, descendant in ipairs(result:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end

    local v69, v70 = p27:Bounds(result)
    local v72 = math.max(p27.Water.Size.X / 2 - v70, 0)
    local v73, v74, v75 = p27:Reach(v69)
    local t5 = {
        Flight = false,
        Model = result,
        Dead = p29.Dead == true,
        Radius = v69,
        Parked = math.min(v73, v74) * v75 <= 3,
        Bob = math.min(0.3, v72),
        Headroom = v72,
        Hunger = p27.Modules.Pond.Sim:HungerOf(p29),
        Surface = math.min(0.8, v72),
        Speed = 2 + math.random() * 2,
        Phase = math.random() * 3.141592653589793 * 2,
        Position = p27:RandomTarget(v69),
        Target = p27:RandomTarget(v69)
    }

    t5.Heading = if t5.Parked then p27.SideHeading else math.atan2(t5.Target.Z - t5.Position.Z, t5.Target.Y - t5.Position.Y)

    local v78 = p27.Seeded and p27:ThrowOrigin()

    if v78 then
        t5.Flight = {
            From = v78,
            To = p27:WorldPoint(t5.Position, 0),
            Start = os.clock()
        }
        p27.Modules.Sound.Play("Throw")
    end

    result.Parent = p27.Container
    p27.Entries[p28] = t5
end

function t2.Source(p30) -- line: 234
    if p30:AtHome() then
        local v79 = p30.PlayerData:Get()
        local v80 = v79 and v79.Pond

        return v80 and v80.Fish or {}
    end

    local v81 = p30:PondData(p30:CurrentPond())
    local v82, v83

    if v81 and v81.Data then
        local Fishes = v81.Data.Fishes

        if Fishes then
            v82 = Fishes
            v83 = true
        else
            v83 = false
        end
    else
        v83 = false
    end

    if not v83 then
        v82 = {}
    end

    return v82
end

function t2.Clear(p31) -- line: 245
    for _, v84 in pairs(p31.Entries or {}) do
        v84.Model:Destroy()
    end

    p31.Entries = {}
    p31.Seeded = false
end

function t2.Build(p32) -- line: 253
    if p32.Container then
        local v85 = p32:CurrentPond() or false

        if v85 ~= p32.Showing then
            p32.Showing = v85
            p32:Clear()
        end

        local v86 = p32:Source()

        for v87, v88 in pairs(p32.Entries) do
            local v89 = v86[v87]

            if type(v89) == "table" then
                v88.Dead = v89.Dead == true
                v88.Hunger = p32.Modules.Pond.Sim:HungerOf(v89)
            else
                v88.Model:Destroy()
                p32.Entries[v87] = nil
            end
        end

        for v90, v91 in pairs(v86) do
            if type(v91) == "table" and not p32.Entries[v90] then
                p32:Add(v90, v91)
            end
        end

        p32.Seeded = true
    end
end

function t2.StepFlight(p33, p34, p35) -- line: 281
    local Flight = p34.Flight
    local v93 = math.clamp((p35 - Flight.Start) / 0.8, 0, 1)
    local v95 = math.max(((Flight.To - Flight.From) * Vector3.new(1, 0, 1)).Magnitude * 0.28, 5)

    local function sample(p36) -- line: 286
        -- upvalues: p33 (copy), Flight (copy), v95 (copy)
        return Flight.From:Lerp(Flight.To, p36) + Vector3.new(0, p33.Modules.Fishing.Arc.Height(v95, p36), 0)
    end

    local v100 = Flight.From:Lerp(Flight.To, v93) + Vector3.new(0, p33.Modules.Fishing.Arc.Height(v95, v93), 0)
    local v102 = math.min(v93 + 0.02, 1)
    local v105 = Flight.From:Lerp(Flight.To, v102) + Vector3.new(0, p33.Modules.Fishing.Arc.Height(v95, v102), 0)
    local v107 = math.max(v102 - 0.02, 0)
    local v110 = v105 - (Flight.From:Lerp(Flight.To, v107) + Vector3.new(0, p33.Modules.Fishing.Arc.Height(v95, v107), 0))

    if v110.Magnitude > 0.01 then
        p34.Model:PivotTo(CFrame.lookAt(v100, v100 + v110))
    else
        p34.Model:PivotTo(CFrame.new(v100))
    end

    if not (v93 >= 1) then
        return
    end

    p34.Flight = false
    p33:Splashdown(Flight.To, p34.Radius)

    local v111 = p33.Water.CFrame:VectorToObjectSpace(Flight.To - Flight.From)

    if not (math.abs(v111.Y) + math.abs(v111.Z) > 0.001) then
        return
    end

    p34.Heading = math.atan2(v111.Z, v111.Y)
end

function t2.Splashdown(p37, p38, p39) -- line: 309
    -- upvalues: Splash (copy)
    local PE08 = p37.Config.PolishConfig.PE08
    local Water = p37.Water

    if PE08.Enabled and Water and Splash.Folder then
        local v114 = Vector3.new(p38.X, Water.Position.Y + Water.Size.X / 2, p38.Z)
        local v116 = math.min(PE08.SplashSize * math.max(p39, 1) * PE08.FishSplashPer, PE08.FishSplashMax)

        Splash.Splash(v114, v116, PE08.SplashStrength)
        Splash.Sound("Splash", v114, PE08.SoundVolume)
    end
end

function t2.Frenzy(p40, p41, p42, p43) -- line: 322
    local Water = p40.Water

    if Water and p40.Entries then
        local v117 = Water.CFrame:PointToObjectSpace(p41)
        local v118 = os.clock() + p42

        for _, v119 in pairs(p40.Entries) do
            if not v119.Dead and not v119.Parked and not v119.Flight then
                v119.Target = p40:Contain(Vector3.new(0, v117.Y, v117.Z), v119.Radius)
                v119.RushUntil = v118
                v119.Rush = p43
            end
        end
    end
end

function t2.Pace(p44, p45, p46) -- line: 340
    local PE08 = p44.Config.PolishConfig.PE08

    if not PE08.Enabled then
        return 1, 0
    end

    local HungerMax = p44.Config.PondConfig.HungerMax
    local v121 = math.clamp((p45.Hunger or HungerMax) / HungerMax, 0, 1)

    return (if not (p45.RushUntil and p46 < p45.RushUntil) then 1 else p45.Rush) * (PE08.HungrySpeed + (1 - PE08.HungrySpeed) * v121), (math.min(PE08.HungryDrop * (1 - v121), p45.Headroom or 0))
end

function t2.Step(p47, p48) -- line: 352
    local Water = p47.Water

    if Water and Water.Parent then
        local elapsed = os.clock()

        for _, v125 in pairs(p47.Entries or {}) do
            if v125.Model.Parent then
                if v125.Flight then
                    p47:StepFlight(v125, elapsed)
                elseif v125.Dead then
                    local v126 = p47:WorldPoint(v125.Position, v125.Surface)

                    v125.Model:PivotTo(CFrame.new(v126) * CFrame.Angles(0, v125.Phase, 3.141592653589793))
                else
                    if v125.Parked then
                        local Heading = v125.Heading
                        local SideHeading = p47.SideHeading
                        local v127 = p48 * 2.5

                        v125.Heading = Heading + math.clamp((SideHeading - Heading + 3.141592653589793) % 6.283185307179586 - 3.141592653589793, -v127, v127)
                    end

                    local v132 = Vector3.new(0, math.cos(v125.Heading), (math.sin(v125.Heading)))
                    local v133, v134 = p47:Pace(v125, elapsed)

                    if not v125.Parked then
                        local v135 = v125.Target - v125.Position

                        if v135.Magnitude < 3 then
                            v125.Target = p47:RandomTarget(v125.Radius)
                            v135 = v125.Target - v125.Position
                        end

                        local Heading = v125.Heading
                        local v136 = math.atan2(v135.Z, v135.Y)
                        local v137 = math.max(v133, 1) * 2.5 * p48

                        v125.Heading = Heading + math.clamp((v136 - Heading + 3.141592653589793) % 6.283185307179586 - 3.141592653589793, -v137, v137)
                        v132 = Vector3.new(0, math.cos(v125.Heading), (math.sin(v125.Heading)))

                        local v142, v143 = p47:Contain(v125.Position + v132 * v125.Speed * v133 * p48, v125.Radius)

                        v125.Position = v142

                        if v143 then
                            v125.Target = p47:RandomTarget(v125.Radius)
                        end
                    end

                    local v145 = p47:WorldPoint(v125.Position, math.sin(elapsed * 2 + v125.Phase) * v125.Bob - v134)
                    local v146 = p47:WorldPoint(v125.Position + v132, 0)
                    local v147 = Vector3.new(v146.X, v145.Y, v146.Z)

                    if (v147 - v145).Magnitude > 0.1 then
                        v125.Model:PivotTo(CFrame.lookAt(v145, v147))
                    end
                end
            end
        end
    end
end

function t2.EnsureWatch(p49) -- line: 401
    if p49.Watching then
        return
    end

    p49.Watching = true
    p49.PlayerData:OnUpdate("Pond", function() -- line: 406
        -- upvalues: p49 (copy)
        if p49.Active and p49:AtHome() then
            p49:Build()
        end
    end)
    p49:OnPondsChanged(function() -- line: 411
        -- upvalues: p49 (copy)
        if p49.Active then
            p49:Build()
        end
    end)
    p49.PlayerData:OnUpdate("Settings", function() -- line: 416
        -- upvalues: p49 (copy)
        local v148 = p49:SizeSetting()

        if p49.Active and v148 ~= p49.SizeShown then
            p49.SizeShown = v148
            p49:Clear()
            p49:Build()
        end
    end)
end

function t2.Start(p50, p51) -- line: 427
    p50:Stop()

    local Interactable = p51:FindFirstChild("Interactable")
    local PondWater = Interactable and Interactable:FindFirstChild("PondWater")

    if not (PondWater and PondWater:IsA("BasePart")) then
        return
    end

    p50.Active = true
    p50.Water = PondWater
    p50.KeepOut = p50:ReadKeepOut(p51)
    p50.Entries = {}
    p50.Seeded = false
    p50.Showing = p50:CurrentPond() or false
    p50.SizeShown = p50:SizeSetting()

    local v149 = Interactable:FindFirstChild("Input") or Interactable:FindFirstChild("Collect")

    if v149 then
        local v150 = PondWater.CFrame:PointToObjectSpace(v149:GetPivot().Position)

        p50.SideHeading = math.atan2(v150.Z, v150.Y) + 1.5707963267948966
    else
        p50.SideHeading = 0
    end

    local Model = Instance.new("Model")

    Model.Name = "PondFish"
    Model.Parent = PondWater
    p50.Container = Model
    p50:EnsureWatch()
    p50:Build()
    p50.Thread = task.spawn(function() -- line: 455
        -- upvalues: p50 (copy)
        while p50.Active do
            p50:Step((task.wait()))
        end
    end)
end

function t2.Stop(p52) -- line: 463
    p52.Active = false

    if p52.Thread then
        local cancel = task.cancel
        local Thread = p52.Thread

        pcall(cancel, Thread)
        p52.Thread = false
    end

    if p52.Container then
        p52.Container:Destroy()
        p52.Container = false
    end

    p52.Entries = false
    p52.Seeded = false
    p52.Water = false
    p52.KeepOut = false
end

return t2
