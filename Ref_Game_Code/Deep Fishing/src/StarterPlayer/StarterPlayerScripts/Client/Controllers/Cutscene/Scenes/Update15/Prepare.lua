-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ContentProvider = game:GetService("ContentProvider")
local SoundService = game:GetService("SoundService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Places = require(script.Parent.Places)
local WorldFolder = require(ReplicatedStorage.Shared.Modules.World.WorldFolder)
local t1 = {
    JoJo = 214865113,
    kkahtie = 247630320,
    mitex = 271040226
}
local t2 = {
    JoJo = "JoJo",
    kkahtie = "Katie",
    mitex = "mitex"
}
local t3 = {
    NPC_Fathom = true
}
local t4 = {
    Leaderboards = true,
    SpawnLocation = true
}
local t5 = {
    "Terrain",
    "Map",
    "Decoration"
}
local t6 = {
    "U15VoJojo01",
    "U15VoKatie01",
    "U15VoMitex01",
    "U15VoCaptain01",
    "U15VoCaptain02",
    "U15VoMitex02",
    "U15VoCaptain03",
    "U15VoCaptain04",
    "U15VoCaptain05",
    "U15VoCaptain06",
    "U15VoMitex03",
    "U15MusicShrine",
    "U15MusicRaid",
    "U15MusicNight",
    "U15MusicCrews",
    "Swoosh",
    "U9TitleHit",
    "U11GenSlowBoom",
    "U11GenBigWhoosh",
    "U10GenThunder",
    "U9GenHollowjawHeartbeat",
    "U9WaterSurge",
    "U9WaterPour",
    "U9Plop",
    "U9RumbleBuild",
    "U10GenShipHorn",
    "WaterDrop",
    "SeaSplash",
    "Reel",
    "Thunder"
}

local function cleanRig(p1) -- line: 28
    for _, descendant in ipairs(p1:GetDescendants()) do
        if descendant:IsA("LuaSourceContainer")
            or descendant:IsA("BillboardGui")
            or descendant:IsA("Tool")
            or descendant:IsA("ProximityPrompt")
            or descendant:IsA("Sound")
            or descendant:IsA("ForceField") then
            descendant:Destroy()
        elseif descendant:IsA("BasePart") then
            descendant.Anchored = false
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end

    local Humanoid = p1:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
        Humanoid.EvaluateStateMachine = false
    end

    local HumanoidRootPart = p1:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
        HumanoidRootPart.Anchored = true
        p1.PrimaryPart = HumanoidRootPart
    end
end

local function characterRig(p2) -- line: 52
    -- upvalues: ReplicatedStorage (copy)
    local Cutscenes = ReplicatedStorage.Prefabs.Assets:FindFirstChild("Cutscenes")
    local Characters = Cutscenes and Cutscenes:FindFirstChild("Characters")
    local v1 = Characters and Characters:FindFirstChild(p2)

    if v1 and v1:IsA("Model") and v1:FindFirstChildOfClass("Humanoid") and v1:FindFirstChild("HumanoidRootPart") then
        return v1:Clone()
    end

    return nil
end

local function skinRig(p3) -- line: 62
    -- upvalues: ReplicatedStorage (copy), t2 (copy)
    local AdminAbuse = ReplicatedStorage.Prefabs.Assets:FindFirstChild("AdminAbuse")
    local v2 = AdminAbuse and AdminAbuse:FindFirstChild(t2[p3])

    if v2 then
        local child

        for _, child2 in ipairs(v2:GetChildren()) do
            if child2:IsA("Model") and (not child or string.find(child2.Name, "x2", 1, true)) then
                child = child2
            end
        end

        if child then
            local clone = child:Clone()
            local Humanoid = clone:FindFirstChildOfClass("Humanoid")
            local HumanoidRootPart = clone:FindFirstChild("HumanoidRootPart")

            if Humanoid and HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
                local v3 = 2 / HumanoidRootPart.Size.Y
                local HipHeight = Humanoid.HipHeight

                clone:ScaleTo(clone:GetScale() * v3)
                Humanoid.HipHeight = HipHeight * v3

                return clone
            end

            clone:Destroy()
        end
    end

    return nil
end

local function buildJaw(p4) -- line: 91
    -- upvalues: ReplicatedStorage (copy), RunService (copy), Places (copy)
    local Cutscenes = ReplicatedStorage.Prefabs.Assets:FindFirstChild("Cutscenes")
    local Hollowjaw = Cutscenes and Cutscenes:FindFirstChild("Hollowjaw")

    if not (Hollowjaw and Hollowjaw:IsA("Model") and Hollowjaw.PrimaryPart) then
        return nil
    end

    local Model = Instance.new("Model")

    Model.Name = "Hollowjaw"

    for v4, child in ipairs(Hollowjaw:GetChildren()) do
        local clone = child:Clone()

        for _, descendant in ipairs(clone:GetDescendants()) do
            if descendant:IsA("WeldConstraint") or descendant:IsA("LuaSourceContainer") then
                descendant:Destroy()
            end
        end

        if clone:IsA("BasePart") then
            clone.Anchored = true
            clone.CanCollide = false
            clone.CanQuery = false
            clone.CanTouch = false
        end

        clone.Parent = Model

        if v4 % 120 == 0 then
            RunService.Heartbeat:Wait()
        end
    end

    local v5 = Model:FindFirstChild(Hollowjaw.PrimaryPart.Name)

    if not (v5 and v5:IsA("BasePart")) then
        Model:Destroy()

        return nil
    end

    Model.PrimaryPart = v5
    Model:ScaleTo(1.6)
    Model:PivotTo(Places.PARK)
    Model.Parent = p4

    return Model
end

local function findWorld(p5) -- line: 129
    -- upvalues: WorldFolder (copy)
    local World = workspace:FindFirstChild("World")

    return WorldFolder.Prefab(p5) or World and World:FindFirstChild(p5)
end

local function build(p6, p7) -- line: 134
    -- upvalues: ReplicatedStorage (copy), ContentProvider (copy), SoundService (copy), Players (copy), Places (copy), WorldFolder (copy), t1 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), cleanRig (copy), characterRig (copy), skinRig (copy), buildJaw (copy)
    local Stage = p6.Sub.Stage
    local Folder = p7.Folder

    p7.SeaLevel = Stage.SeaLevel() or 15.55

    local v6 = false

    task.spawn(function() -- line: 140
        -- upvalues: v6 (ref), ContentProvider (copy), SoundService (copy), t6 (copy)
        local t7 = {}

        for _, v7 in ipairs(t6) do
            local v8 = SoundService:FindFirstChild(v7, true)

            if v8 then
                table.insert(t7, v8)
            end
        end

        local PreloadAsync = ContentProvider.PreloadAsync

        pcall(PreloadAsync, ContentProvider, t7)
        v6 = true
    end)

    p7.SoundsReady = function() -- line: 151
        -- upvalues: v6 (ref)
        return v6
    end

    p7.Cast = {}

    local n1 = 0

    for v9, v10 in pairs(t1) do
        n1 += 1
        task.spawn(function() -- line: 159
            -- upvalues: p7 (copy), Folder (copy), n1 (ref), v9 (copy), v10 (copy), Players (copy), Places (copy), cleanRig (copy), characterRig (copy), skinRig (copy)
            local ok, result = pcall(characterRig, v9)

            if not ok or not result then
                ok, result = pcall(skinRig, v9)
            end

            if not ok or not result then
                local CreateHumanoidModelFromUserIdAsync = Players.CreateHumanoidModelFromUserIdAsync

                ok, result = pcall(CreateHumanoidModelFromUserIdAsync, Players, v10)
            end

            if not ok or not result then
                local CreateHumanoidModelFromDescriptionAsync = Players.CreateHumanoidModelFromDescriptionAsync
                local HumanoidDescription = Instance.new("HumanoidDescription")
                local R15 = Enum.HumanoidRigType.R15

                ok, result = pcall(CreateHumanoidModelFromDescriptionAsync, Players, HumanoidDescription, R15)
            end

            if ok and result and Folder.Parent then
                result.Name = v9
                cleanRig(result)
                result:PivotTo(Places.PARK)
                result.Parent = Folder
                p7.Cast[v9] = result
            end

            n1 -= 1
        end)
    end

    local World = workspace:FindFirstChild("World")
    local v11 = WorldFolder.Prefab("World 1") or World and World:FindFirstChild("World 1")
    local FathomCove = v11 and v11:FindFirstChild("FathomCove")
    local NPC_Fathom = FathomCove and FathomCove:FindFirstChild("NPC_Fathom")

    if NPC_Fathom then
        local clone = NPC_Fathom:Clone()

        clone.Name = "Captain"
        cleanRig(clone)
        clone:PivotTo(Places.PARK)
        clone.Parent = Folder
        p7.Cast.Captain = clone
    else
        warn("[Cutscene] Update15: NPC_Fathom missing")
    end

    local World2 = workspace:FindFirstChild("World")
    local v12 = WorldFolder.Prefab("World 2") or World2 and World2:FindFirstChild("World 2")
    local Map = v12 and v12:FindFirstChild("Map")

    if Map then
        p7.W2 = Stage.Build(Map, Places.OFF_W2, Folder, function(p8) -- line: 198
            -- upvalues: t4 (copy)
            return not t4[p8.Name]
        end)
        p7.W2.Name = "World2Set"
    else
        warn("[Cutscene] Update15: World 2 map missing")
    end

    p7.W2Sea = {}

    for _, v13 in ipairs(Places.W2_SEA) do
        local v14 = Stage.Sea(v13 + Places.OFF_W2, Folder)

        if v14 then
            table.insert(p7.W2Sea, v14)
        end
    end

    if FathomCove then
        p7.Cove = Stage.Build(FathomCove, Places.OFF_W1, Folder, function(p9) -- line: 214
            -- upvalues: t3 (copy)
            return not t3[p9.Name]
        end)
        p7.Cove.Name = "CoveSet"
        p7.Cove.Parent = nil
    else
        warn("[Cutscene] Update15: FathomCove missing")
    end

    p7.CoveSea = Stage.Sea(Places.COVE_SEA + Places.OFF_W1, Folder)

    if p7.CoveSea then
        p7.CoveSea.Parent = nil
    end

    local World3 = workspace:FindFirstChild("World")
    local v15 = WorldFolder.Prefab("IceFishing") or World3 and World3:FindFirstChild("IceFishing")
    local IceFishingStages = ReplicatedStorage.Prefabs.Assets:FindFirstChild("IceFishingStages")
    local v16 = IceFishingStages and IceFishingStages:FindFirstChild("Stage 09 Storm")
    local Anchor = v16 and v16:FindFirstChild("Anchor")

    if v15 and v16 and Anchor and Anchor:IsA("BasePart") then
        local Folder2 = Instance.new("Folder")

        Folder2.Name = "IceSet"
        Folder2.Parent = Folder

        for _, v17 in ipairs(t5) do
            local v18 = v15:FindFirstChild(v17)

            if v18 then
                Stage.Build(v18, Places.OFF_ICE, Folder2)
            end
        end

        Stage.Build(v16, Places.ICE_CENTER + Places.OFF_ICE - Anchor.Position, Folder2)
        Folder2.Parent = nil
        p7.Ice = Folder2
    else
        warn("[Cutscene] Update15: Ice Fishing storm stage missing")
    end

    p7.Hollowjaw = buildJaw(Folder)

    if not p7.Hollowjaw then
        warn("[Cutscene] Update15: Hollowjaw model missing")
    end

    local BossEvents = ReplicatedStorage.Prefabs.Assets:FindFirstChild("BossEvents")

    p7.BossPrefab = BossEvents and BossEvents:FindFirstChild("RiptideSovereignModel")

    local elapsed = os.clock()

    while n1 > 0 and os.clock() - elapsed < 12 do
        task.wait(0.1)
    end
end

return function(p10) -- line: 262
    -- upvalues: Places (copy), build (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = "Update15Set"
    Folder.Parent = workspace

    local t8 = {
        Off = Vector3.new(0, 0, 0),
        Folder = Folder,
        Park = Places.PARK,
        Places = Places
    }
    local t9 = {
        "W2",
        "Cove",
        "CoveSea",
        "Ice"
    }

    function t8.Show(p11, p12, p13) -- line: 273
        -- upvalues: Folder (copy)
        for _, v19 in ipairs(p13 or {}) do
            local v20 = p11[v19]

            if typeof(v20) == "Instance" then
                v20.Parent = nil
            elseif type(v20) == "table" then
                for _, v21 in ipairs(v20) do
                    v21.Parent = nil
                end
            end
        end

        for _, v22 in ipairs(p12) do
            local v23 = p11[v22]

            if typeof(v23) == "Instance" then
                v23.Parent = Folder
            elseif type(v23) == "table" then
                for _, v24 in ipairs(v23) do
                    v24.Parent = Folder
                end
            end
        end
    end

    function t8.Destroy(p14) -- line: 295
        -- upvalues: Folder (copy), t9 (copy)
        Folder:Destroy()

        for _, v25 in ipairs(t9) do
            local v26 = p14[v25]

            if typeof(v26) == "Instance" then
                v26:Destroy()
            end
        end

        for _, v27 in ipairs(p14.W2Sea or {}) do
            v27:Destroy()
        end
    end

    local ok, result = pcall(build, p10, t8)

    if not ok then
        t8:Destroy()
        error(result, 0)
    end

    return t8
end
