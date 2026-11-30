-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local Kit = require(script.Parent.Kit)
local PrefabFolder = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder)
local WorldsConfig = require(ReplicatedStorage.Shared.Config.WorldsConfig)
local t1 = {
    "Gold",
    "Diamond",
    "Cosmic"
}
local t2 = {
    Gold = Color3.fromRGB(255, 205, 60),
    Diamond = Color3.fromRGB(150, 235, 255),
    Cosmic = Color3.fromRGB(180, 140, 255),
    Electro = Color3.fromRGB(255, 220, 40)
}
local t3 = {
    {
        Key = "World 2",
        Offset = Vector3.new(9000, 0, 0),
        LaneZ = -18,
        Island = Vector3.new(-1300, 30, 70)
    },
    {
        Key = "World 3",
        Offset = Vector3.new(9000, 0, 6000),
        LaneZ = -14,
        Island = Vector3.new(-1305, 40, 75)
    },
    {
        Key = "World 4",
        Offset = Vector3.new(-9000, 0, 0),
        LaneZ = -40,
        Island = Vector3.new(-1300, 45, 40)
    }
}
local t4 = {
    {
        Name = "Bloodmoon",
        Sting = "Bloodmoon",
        Camera = Vector3.new(-5, 1.4, 11),
        Look = Vector3.new(-26, 40, -120),
        Bring = { { "Fins", nil, -40, 170 } }
    },
    {
        Name = "Cosmic",
        Sting = "Cosmic",
        Camera = Vector3.new(-6, 2.2, 13),
        Look = Vector3.new(-30, 70, -420),
        Bring = { { "Astronaut", "Astronaut", -86, 239 } }
    },
    {
        Name = "Thunder",
        Sting = "Thunder",
        Camera = Vector3.new(-9, 3.4, 16),
        Look = Vector3.new(-12, 30, -150),
        Bring = {
            { "Lighthouse", "Lighthouse", -190, 420 },
            { "Boats", "Boat", -110, 200 },
            { "Spires", "Spire1", -40, 900 }
        }
    }
}
local t5 = {
    1.1, 1.1, 1.2
}

return function(p1) -- line: 86
    -- upvalues: ReplicatedStorage (copy), Lighting (copy), Kit (copy), PrefabFolder (copy), WorldsConfig (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy)
    local D, B, Fx, Sets = p1.D, p1.B, p1.Fx, p1.Sets
    local Actor, Ui, STAND, FORWARD = p1.Actor, p1.Ui, p1.STAND, p1.FORWARD
    local RIGHT, UP, WATER_Y = p1.RIGHT, p1.UP, p1.WATER_Y
    local v1 = -FORWARD
    local v2 = CFrame.lookAt(STAND, STAND + FORWARD)
    local Controllers = p1.Cutscene.Controllers
    local v3 = Controllers and Controllers.ThrowCinematic

    v3 = v3 and v3.Sub and v3.Sub.MutationStrike

    local v4 = Controllers and Controllers.Map
    local v5 = v4 and rawget(v4, "MutationEvent")
    local v6 = Vector3.new(STAND.X, WATER_Y, STAND.Z) + FORWARD * 220 - UP * 60
    local t6

    p1.at(B.Mutations - 0.1, function() -- line: 100
        -- upvalues: p1 (copy), Sets (copy), t6 (ref)
        local v7 = Sets.Fish(p1, "Crestbreaker Thresher", nil, 1.1)

        if v7 then
            t6 = {
                name = "Crestbreaker Thresher",
                size = 1.1,
                model = v7.Model,
                Fish = v7
            }
        end
    end, true)
    p1.at(B.Mutations, function() -- line: 106
        -- upvalues: p1 (copy), D (copy), Fx (copy)
        Fx:Submerge(true)
        D:Muffle(true)
        p1.bed("U9UnderwaterBed", 0.25, 0.1)
        Fx:Depth(90)
    end)
    p1.every(function(p2, p3) -- line: 112
        -- upvalues: B (copy), RIGHT (copy), v6 (copy), t6 (ref)
        local v8 = p2 - B.Mutations

        if not (v8 < 0 or v8 > 1) and t6 then
            local v9 = v6 + RIGHT * (-6 + v8 * 9)
            local v10 = CFrame.lookAt(v9, v9 + RIGHT)
            local model = t6.model

            if model and model.PrimaryPart then
                local v12 = math.sin(p3 * 13) * 0.10471975511965978

                model.PrimaryPart.CFrame = v10 * CFrame.Angles(0, v12, 0)
            end
        end
    end)
    p1.at(B.Mutations + 0.32, function() -- line: 125
        -- upvalues: D (copy), v3 (ref), t6 (ref)
        if not (t6 and v3) then
            return
        end

        t6.pendingMutation = "Electro"

        local Fire = v3.Fire
        local t7 = t6
        local ok, result = pcall(Fire, v3, t7)

        if not ok then
            warn(string.format("[Trailer] MutationStrike: %s", (tostring(result))))
        end

        D:Punch(0.18, 6, 0.35)
        D:Shake(0.006, 4)
        task.delay(0.12, function() -- line: 136
            -- upvalues: D (copy), t6 (ref)
            local v13 = t6 and t6.model

            if v13 and v13.Parent and not v13:IsDescendantOf(D.Folder) then
                v13.Parent = D.Folder
            end
        end)
    end)
    p1.shot(B.Mutations, function(p4) -- line: 143
        -- upvalues: RIGHT (copy), UP (copy), v1 (copy), v6 (copy), Kit (copy)
        local v14 = v6 + RIGHT * (math.min(p4, 1) * 9 + -6)
        local v15 = v14 + v1 * 16 + UP * 2 + RIGHT * -3

        return Kit.look(v15 - (v15 - v14).Unit * (1.5 * Kit.smooth(p4 / 1)), v14), 44
    end)

    local v16 = STAND + FORWARD * 9 + UP * 7 + RIGHT * -7
    local v17
    local n1 = 0
    local v18

    local function reroll(p5) -- line: 154
        -- upvalues: p1 (copy), D (copy), Fx (copy), Sets (copy), Ui (copy), v17 (ref), n1 (ref), v18 (ref), t1 (copy), t2 (copy)
        local v19 = t1[p5]

        if v17 then
            v17.Destroy()
        end

        v17 = Sets.Fish(p1, "Crestbreaker Thresher", v19, 0.77)
        n1 = p1.Clock.T

        if v18 then
            v18(0.06)
        end

        v18 = Ui:Tag(v19, t2[v19] or Color3.new(1, 1, 1), Vector2.new(0.5, 0.8))
        D:Punch(0.22, 5, 0.3)
        p1.sfx(p5 == #t1 and "Magic_Logo" or "Swirly_Beep", 0.6, p5 * 0.08 + 1)
        p1.sfx("Twinkle", 0.45, p5 * 0.1 + 1)

        local Effects = Fx.Effects

        if not (Effects and v17 and v17.Primary) then
            return
        end

        local HookFlash = Effects.HookFlash
        local Model = v17.Model
        local v21 = t2[v19] or Color3.new(1, 1, 1)

        pcall(HookFlash, Effects, Model, v21, 1.5)
    end

    p1.at(B.Mutations + 1, function() -- line: 173
        -- upvalues: D (copy), Fx (copy), Actor (copy), v2 (copy), t6 (ref), v16 (copy), reroll (copy)
        Fx:Submerge(false)
        D:Muffle(false)

        for _, v22 in ipairs(D.Loops or {}) do
            if v22.Name == "U9UnderwaterBed" then
                D:FadeSound(v22, 0, 0.1, true)
            end
        end

        if t6 and t6.model then
            t6.model:Destroy()
        end

        t6 = nil
        Actor:Place(v2)
        Actor:Rod("Galaxy Rod")
        Actor:Idle(0)
        Actor:Look(v16)
        reroll(1)
    end)

    for i = 2, #t1 do
        p1.at(B.Mutations + 1 + (i - 1) * 0.53, function() -- line: 192
            -- upvalues: reroll (copy), i (copy)
            reroll(i)
        end)
    end

    p1.every(function(p6, p7) -- line: 196
        -- upvalues: B (copy), v16 (copy), v17 (ref), n1 (ref), Kit (copy)
        local v23 = p6 - (B.Mutations + 1)
        local v24 = true

        if v23 < 0 or B.Worlds < p6 then
        elseif v17 then
            local v25 = p6 - n1
            local v26 = 1.1 * (0.7 + 0.30000000000000004 * Kit.ease(v25 / 0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out))

            if math.abs(v17.Model:GetScale() - v26) > 0.005 then
                v17.Scale(v26)
            end

            v24 = false
        end

        if v24 then
            return
        end

        local v28 = v23 * 1.8
        local v29 = CFrame.new(v16) * CFrame.Angles(0, v28, 0) * CFrame.Angles(-1.2217304763960306, 0, 0)

        v17.Pose(v29 * CFrame.new(0, 0, math.sin(p7 * 5) * 0.2))
    end)
    p1.shot(B.Mutations + 1, function(p8) -- line: 215
        -- upvalues: Actor (copy), FORWARD (copy), RIGHT (copy), UP (copy), v16 (copy), Kit (copy)
        local v32 = math.rad(-22 + 28 * Kit.smooth(p8 / 1.6))
        local v33 = v16 + RIGHT * (math.sin(v32) * 44) + FORWARD * (math.cos(v32) * 44) + UP * -1

        return Kit.look(v33, v16:Lerp(Actor:Eyes(), 0.35) + UP * 0.5), 34
    end)
    p1.at(B.Worlds, function() -- line: 221
        -- upvalues: v17 (ref), v18 (ref)
        if v18 then
            v18(0.1)
            v18 = nil
        end

        if v17 then
            v17.Destroy()
            v17 = nil
        end
    end)

    local t8 = {}
    local t9 = t8

    for v34, v35 in ipairs(t3) do
        local v36 = Sets.World(p1, v35.Key, v35.Offset)

        t8[v34] = v36

        if v36 then
            for _, descendant in ipairs(v36:GetDescendants()) do
                if descendant:IsA("SurfaceGui") or descendant:IsA("BillboardGui") then
                    descendant.Enabled = false
                end
            end
        end
    end

    local v37 = ReplicatedStorage:FindFirstChild("Prefabs") and ReplicatedStorage.Prefabs:FindFirstChild("Assets")
    local v38 = v37 and v37:FindFirstChild("Cutscenes")

    v37 = v38 and v38:FindFirstChild("Vehicles")

    local clone, PrimaryPart
    local n2 = 2
    local n3 = 0
    local n4 = 0.7

    if v37 and v37:FindFirstChild("Wave Rider Jet Ski") then
        local clone2 = v37["Wave Rider Jet Ski"]:Clone()

        clone = clone2

        for _, descendant in ipairs(clone2:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
            elseif descendant:IsA("Seat") or descendant:IsA("VehicleSeat") then
                descendant.Disabled = true
            end
        end

        local PrimaryPart2 = clone2.PrimaryPart

        PrimaryPart = PrimaryPart2

        local v39 = clone2:FindFirstChild("MainSeat", true)

        if PrimaryPart2 then
            if v39 and v39:IsA("BasePart") then
                local v40 = PrimaryPart2.CFrame:PointToObjectSpace(v39.Position)

                n2 = v40.Y + v39.Size.Y / 2
                n3 = v40.Z
            end

            v38 = PrimaryPart2:FindFirstChild("Depth")
        else
            v38 = PrimaryPart2
        end

        if v38 and v38:IsA("Attachment") then
            n4 = -v38.Position.Y
        end

        clone2:PivotTo(CFrame.new(0, -5000, 0))
        clone2.Parent = D.Folder
    end

    local n5 = 0
    local v41

    local function ride(p9, p10) -- line: 283
        -- upvalues: Actor (copy), PrimaryPart (ref), n2 (ref), n3 (ref), n4 (ref)
        if not PrimaryPart then
            return
        end

        local v43 = math.sin(p10 * 2.3) * 0.16 + math.noise(p10 * 0.9, 3) * 0.22
        local v46 = math.rad(math.sin(p10 * 2.9) * 2.2 + 3)
        local v48 = math.rad(math.noise(p10 * 1.1, 9) * 3 - 6)
        local v49 = p9 * CFrame.new(0, n4 + v43, 0) * CFrame.Angles(v46, 0, v48)

        PrimaryPart.CFrame = v49
        Actor.Root.CFrame = v49 * CFrame.new(0, n2 + 1.55, n3)
    end

    local function mount(p11) -- line: 294
        -- upvalues: Actor (copy), v2 (copy), clone (ref)
        if p11 then
            if Actor.RodModel then
                Actor.RodModel.Parent = nil
            end

            Actor:Stop("Idle", 0)
            Actor:Play("Sit", 0, 1, true, Enum.AnimationPriority.Action)
            Actor:Look(nil)
        else
            Actor:Stop("Sit", 0)

            if Actor.RodModel then
                Actor.RodModel.Parent = Actor.Model
            end

            if clone then
                local clone2 = clone

                clone2:PivotTo(CFrame.new(0, -5000, 0))
            end

            Actor:Place(v2)
            Actor:Idle(0)
        end
    end

    p1.at(B.Events + 0.05, function() -- line: 315
        -- upvalues: t9 (ref), clone (ref), PrimaryPart (ref)
        for _, v50 in pairs(t9) do
            v50:Destroy()
        end

        t9 = {}

        if clone then
            clone:Destroy()
            clone = nil
            PrimaryPart = nil
        end
    end, true)
    p1.at(B.Worlds, function() -- line: 327
        -- upvalues: p1 (copy), Actor (copy), RIGHT (copy), WATER_Y (copy), v41 (ref), ride (copy)
        if Actor.RodModel then
            Actor.RodModel.Parent = nil
        end

        Actor:Stop("Idle", 0)
        Actor:Play("Sit", 0, 1, true, Enum.AnimationPriority.Action)
        Actor:Look(nil)

        v41 = function(p12, p13) -- line: 329
            -- upvalues: RIGHT (copy), WATER_Y (copy), ride (copy)
            local v52 = Vector3.new(-1290 + p12 * 62 * 1.4, WATER_Y, 20)

            ride(CFrame.lookAt(v52, v52 + RIGHT), p13)
        end

        p1.sfx("U9GenJetSkiPass", 0.75, 1.05)
    end)
    p1.shot(B.Worlds, function(_) -- line: 336
        -- upvalues: FORWARD (copy), UP (copy), PrimaryPart (ref), Kit (copy)
        local v53 = if PrimaryPart then PrimaryPart.Position else Vector3.new(-1238, 17.2, 26) + FORWARD * 6

        return Kit.look(Vector3.new(-1238, 17.2, 26), v53 + UP * 1.5), 52
    end)

    local n6 = 0

    p1.every(function(p15, p16) -- line: 341
        -- upvalues: B (copy), Fx (copy), Actor (copy), WATER_Y (copy), v2 (copy), clone (ref), PrimaryPart (ref), n5 (ref), v41 (ref), n6 (ref)
        if v41 then
            if B.Events < p15 then
                v41 = nil
                Actor:Stop("Sit", 0)

                if Actor.RodModel then
                    Actor.RodModel.Parent = Actor.Model
                end

                if clone then
                    clone:PivotTo(CFrame.new(0, -5000, 0))
                end

                Actor:Place(v2)
                Actor:Idle(0)
            else
                v41(p15 - n6, p16)

                if PrimaryPart and p15 - n5 >= 0.12 then
                    n5 = p15

                    local Position = (PrimaryPart.CFrame * CFrame.new(0, 0, 6.5)).Position

                    Fx:Splash(Vector3.new(Position.X, WATER_Y, Position.Z), 0.9, -PrimaryPart.CFrame.LookVector, 0.6108652381980153)
                end
            end
        end
    end)
    p1.at(B.Worlds, function() -- line: 357
        -- upvalues: p1 (copy), n6 (ref)
        n6 = p1.Clock.T
    end)

    local t10 = {
        0.7, 1.7, 2.7
    }
    local v54

    local function worldName(p17) -- line: 363
        -- upvalues: Ui (copy), v54 (ref), WorldsConfig (copy)
        if v54 then
            v54(0.12)
            v54 = nil
        end

        local DisplayNameOf = WorldsConfig.DisplayNameOf
        local ok, result = pcall(DisplayNameOf, p17)

        if ok and type(result) == "string" then
            v54 = Ui:Rarity("World", result)
        end
    end

    p1.at(B.Worlds, function() -- line: 373
        -- upvalues: Ui (copy), v54 (ref), WorldsConfig (copy)
        if v54 then
            v54(0.12)
            v54 = nil
        end

        local DisplayNameOf = WorldsConfig.DisplayNameOf
        local ok, result = pcall(DisplayNameOf, "World 1")

        if ok and type(result) == "string" then
            v54 = Ui:Rarity("World", result)
        end
    end)
    p1.at(B.Events, function() -- line: 376
        -- upvalues: v54 (ref)
        if v54 then
            v54(0.1)
            v54 = nil
        end
    end)

    for v55, v56 in ipairs(t3) do
        local v57 = B.Worlds + t10[v55]
        local Offset = v56.Offset

        p1.at(v57, function() -- line: 385
            -- upvalues: p1 (copy), Ui (copy), RIGHT (copy), WATER_Y (copy), v41 (ref), ride (copy), n6 (ref), v54 (ref), v55 (copy), v56 (copy), Offset (copy), WorldsConfig (copy)
            local Key = v56.Key

            if v54 then
                v54(0.12)
                v54 = nil
            end

            local DisplayNameOf = WorldsConfig.DisplayNameOf
            local ok, result = pcall(DisplayNameOf, Key)

            if ok and type(result) == "string" then
                v54 = Ui:Rarity("World", result)
            end

            n6 = p1.Clock.T

            v41 = function(p18, p19) -- line: 388
                -- upvalues: RIGHT (copy), WATER_Y (copy), ride (copy), v56 (copy), Offset (copy)
                local v59 = Vector3.new(-1340 + p18 * 62, WATER_Y, v56.LaneZ) + Offset

                ride(CFrame.lookAt(v59, v59 + RIGHT), p19)
            end

            p1.sfx("U9GenJetSkiBoost", 0.5, 0.95 + v55 * 0.05)
            p1.sfx("TravelSplash", 0.4, 1)
        end)
        p1.shot(v57, function(_) -- line: 396
            -- upvalues: FORWARD (copy), RIGHT (copy), UP (copy), WATER_Y (copy), PrimaryPart (ref), v56 (copy), Offset (copy), Kit (copy)
            local v60 = if PrimaryPart then PrimaryPart.Position else Vector3.new(-1340, WATER_Y, v56.LaneZ) + Offset
            local v61 = v60 + RIGHT * -14 + UP * 3.200000047683716 + FORWARD * 30
            local v62 = v60:Lerp(v56.Island + Offset, 0.18) + UP * 1

            return Kit.look(v61, v62), 46
        end)
    end

    local t11 = {
        Folder = nil,
        Sky = nil,
        Held = {}
    }

    local function clearLook() -- line: 407
        -- upvalues: D (copy), t11 (copy), Lighting (copy)
        if t11.Folder then
            t11.Folder:Destroy()
            t11.Folder = nil
        end

        if t11.Sky then
            t11.Sky:Destroy()
            t11.Sky = nil
        end

        for v63 in pairs(t11.Held) do
            if v63.Parent == nil then
                v63.Parent = Lighting
            end
        end

        t11.Held = {}
        t11.Night = false
        D:Atmosphere(nil)
        D:Light(nil)
    end

    D:Track(clearLook)

    local function bring(p21, p22) -- line: 431
        -- upvalues: STAND (copy), FORWARD (copy), RIGHT (copy)
        local Seascape = p21:FindFirstChild("Seascape")
        local v64 = Seascape and Seascape:FindFirstChild(p22[1])

        if v64 and p22[2] then
            v64 = v64:FindFirstChild(p22[2])
        end

        if v64 then
            local v65 = v64:FindFirstChild("Root", true) or v64:FindFirstChildWhichIsA("BasePart", true)

            if v65 and v65:IsA("BasePart") then
                local v66 = STAND + RIGHT * p22[3] + FORWARD * p22[4]
                local v69 = Vector3.new(v66.X - v65.Position.X, 0, v66.Z - v65.Position.Z)

                if v64:IsA("Model") then
                    v64:PivotTo(v64:GetPivot() + v69)
                else
                    for _, descendant in ipairs(v64:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CFrame += v69
                        end
                    end
                end
            end
        end
    end

    local function prepare(p23) -- line: 454
        -- upvalues: bring (copy), PrefabFolder (copy), t4 (copy)
        local MutationEvents = PrefabFolder.Get("MutationEvents")
        local v70 = MutationEvents and MutationEvents:FindFirstChild(p23)

        if v70 then
            local clone = v70:Clone()
            local Stage = clone:FindFirstChild("Stage")

            if Stage then
                for _, v71 in ipairs({ "Near", "Lane", "Far", "Props" }) do
                    local v72 = Stage:FindFirstChild(v71)

                    if v72 then
                        v72:Destroy()
                    end
                end

                for _, v73 in ipairs(t4) do
                    if v73.Name == p23 then
                        for _, v74 in ipairs(v73.Bring or {}) do
                            bring(Stage, v74)
                        end
                    end
                end
            end

            for _, descendant in ipairs(clone:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = true
                    descendant.CanCollide = false
                    descendant.CanQuery = false
                    descendant.CanTouch = false
                end
            end

            return clone
        end

        warn(string.format("[Trailer] event %s not found", p23))

        return nil
    end

    local v75 = CFrame.new(0, -20000, 0)
    local t12 = {}
    local t13 = {}

    for _, v76 in ipairs(t4) do
        local v77 = prepare(v76.Name)

        if v77 then
            local Sky = v77:FindFirstChildOfClass("Sky")

            if Sky then
                Sky.Parent = nil
                t13[v77] = {
                    Pivot = v77:GetPivot(),
                    Sky = Sky
                }
            else
                t13[v77] = {
                    Pivot = v77:GetPivot()
                }
            end

            for _, descendant in ipairs(v77:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                    descendant.Enabled = false
                end
            end

            v77:PivotTo(v75)
            v77.Parent = D.Folder
            t12[v76.Name] = v77
        end
    end

    D:Track(function() -- line: 514
        -- upvalues: t12 (copy)
        for _, v78 in pairs(t12) do
            v78:Destroy()
        end
    end)

    local function applyLook(p24) -- line: 519
        -- upvalues: D (copy), t11 (copy), clearLook (copy), prepare (copy), t12 (copy), t13 (copy), v5 (copy), Lighting (copy)
        clearLook()

        local v79 = t12[p24] or prepare(p24)

        t12[p24] = nil

        if not v79 then
            return nil
        end

        local v80 = t13[v79]

        if v80 then
            v79:PivotTo(v80.Pivot)

            if v80.Sky then
                v80.Sky.Parent = v79
            end
        end

        for _, descendant in ipairs(v79:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                descendant.Enabled = true
            end
        end

        local Sky = v79:FindFirstChildOfClass("Sky")

        if Sky then
            for _, child in ipairs(Lighting:GetChildren()) do
                if child:IsA("Sky") then
                    t11.Held[child] = true
                    child.Parent = nil
                end
            end

            Sky.Parent = Lighting
            t11.Sky = Sky
        end

        v79.Parent = D.Folder
        t11.Folder = v79

        local v81 = v5 and rawget(v5, p24)

        if v81 then
            if v81.Lighting then
                D:Light(v81.Lighting, 0)
            end

            if v81.Atmosphere then
                D:Atmosphere(v81.Atmosphere, 0)
            end

            t11.Night = v81.NightClock ~= nil
        end

        return v79
    end

    p1.every(function() -- line: 564
        -- upvalues: t11 (copy), Lighting (copy)
        if t11.Night then
            Lighting.ClockTime = 17
        end
    end)

    local Events = B.Events

    for v82, v83 in ipairs(t4) do
        local v84 = Events + t5[v82]

        p1.at(Events, function() -- line: 573
            -- upvalues: p1 (copy), D (copy), Actor (copy), STAND (copy), v2 (copy), applyLook (copy), v83 (copy)
            Actor:Place(v2)
            Actor:Look(STAND + v83.Look * 0.4)
            applyLook(v83.Name)
            p1.sfx(v83.Sting, 0.7, 1)
            D:Punch(0.12, 0, 0.4)
        end)
        p1.shot(Events, function(p25) -- line: 580
            -- upvalues: STAND (copy), FORWARD (copy), RIGHT (copy), UP (copy), v1 (copy), v83 (copy), Kit (copy)
            local v85 = STAND + RIGHT * v83.Camera.X + UP * v83.Camera.Y + v1 * v83.Camera.Z
            local v86 = STAND + RIGHT * v83.Look.X + UP * v83.Look.Y + FORWARD * -v83.Look.Z

            return Kit.look(v85 + UP * (0.5 * Kit.smooth(p25 / 1.2)), v86), 58
        end)
        Events = v84
    end

    Events = B.Events + t5[1] + t5[2]
    p1.at(Events + 0.35, function() -- line: 588
        -- upvalues: p1 (copy), D (copy), Fx (copy), Actor (copy), UP (copy), Kit (copy), PrefabFolder (copy)
        local MutationEvents = PrefabFolder.Get("MutationEvents")
        local Thunder = MutationEvents and MutationEvents:FindFirstChild("Thunder")
        local ThunderBolt = Thunder and Thunder:FindFirstChild("ThunderBolt")

        if ThunderBolt then
            local v87 = Kit.prop(ThunderBolt, D.Folder)

            v87:ScaleTo(1.6)

            local ExtentsSize = v87:GetExtentsSize()

            v87:PivotTo(CFrame.new(Vector3.new(-1252, 15.6, 22) + UP * ExtentsSize.Y * 0.5))

            for _, descendant in ipairs(v87:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Transparency = 0
                end
            end

            task.delay(0.08, function() -- line: 603
                -- upvalues: v87 (copy)
                for _, descendant in ipairs(v87:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.Transparency = 1
                    end
                end
            end)
            task.delay(0.12, function() -- line: 610
                -- upvalues: v87 (copy)
                for _, descendant in ipairs(v87:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.Transparency = 0
                    end
                end
            end)
            task.delay(0.32, function() -- line: 617
                -- upvalues: v87 (copy)
                v87:Destroy()
            end)
        end

        Fx:Splash(Vector3.new(-1252, 15.6, 22), 1.8)
        Fx:Mist(Vector3.new(-1252, 15.6, 22), 1.5, 8)
        D:Punch(0.55, 3, 0.35)
        D:Fade(0.75, 0.02, Color3.new(1, 1, 1))
        task.delay(0.06, function() -- line: 625
            -- upvalues: D (copy)
            D:Fade(1, 0.25)
        end)
        D:Shake(0.01, 5)
        p1.sfx("Thunder", 0.9, 1)
        p1.sfx("Zap", 0.6, 1)
        Actor:Kick("Waist", {
            14, 0, 0
        })
    end)
    p1.at(B.Leviathan, function() -- line: 633
        -- upvalues: clearLook (copy)
        clearLook()
    end)
end
