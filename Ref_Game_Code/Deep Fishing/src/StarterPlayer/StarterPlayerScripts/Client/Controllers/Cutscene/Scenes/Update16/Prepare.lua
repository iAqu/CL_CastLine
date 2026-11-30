-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ContentProvider = game:GetService("ContentProvider")
local SoundService = game:GetService("SoundService")
local Players = game:GetService("Players")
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
    Interactable = true,
    Status = true
}
local t5 = {
    { "Chests", "Hero Lucky Chest" },
    { "Eggs", "Dino Egg" },
    { "Chests", "Pharaoh Bottle" },
    { "Chests", "Pirate Lucky Chest" },
    { "Eggs", "Roast Turkey Egg" },
    { "Chests", "Charm Lucky Chest" }
}
local t6 = {
    ["Cranberry Bog Bass"] = 3.2,
    ["Golden Gobbler"] = 6.5,
    ["Harvest Moon Leviathan"] = 22,
    ["Maple Leaf Flounder"] = 1.6
}
local t7 = {
    "U16VoCaptain01",
    "U16VoMitex01",
    "U16VoCaptain02",
    "U16VoChef01",
    "U16VoKatie01",
    "U16VoJojo01",
    "U16VoCaptain03",
    "U16VoChef02",
    "U16VoCaptain04",
    "U16MusicFeast",
    "U16Sizzle",
    "U16PanClang",
    "U16Steam",
    "U16Pop",
    "U15MusicCrews",
    "U15MusicGhost",
    "U15ShipBell",
    "U15Cheer",
    "U15Ooh",
    "U15Flag",
    "U15PierSwell",
    "U15Lantern",
    "Swoosh",
    "U9TitleHit",
    "U11GenSlowBoom",
    "U11GenBigWhoosh",
    "SeaSplash",
    "Reel",
    "WaterDrop",
    "U9Plop",
    "WindWoosh",
    "HollowBrewBubbles",
    "U16SleighBells",
    "U9BootThud",
    "RodEquipShing"
}

local function cleanRig(p1) -- line: 38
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

local function characterRig(p2) -- line: 62
    -- upvalues: ReplicatedStorage (copy)
    local Cutscenes = ReplicatedStorage.Prefabs.Assets:FindFirstChild("Cutscenes")
    local Characters = Cutscenes and Cutscenes:FindFirstChild("Characters")
    local v1 = Characters and Characters:FindFirstChild(p2)

    if v1 and v1:IsA("Model") and v1:FindFirstChildOfClass("Humanoid") and v1:FindFirstChild("HumanoidRootPart") then
        return v1:Clone()
    end

    return nil
end

local function skinRig(p3) -- line: 72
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

local function prop(p4, p5, p6, p7) -- line: 101
    -- upvalues: Places (copy)
    if not (p4 and p4:IsA("Model")) then
        return nil
    end

    local clone = p4:Clone()

    for _, descendant in ipairs(clone:GetDescendants()) do
        if descendant:IsA("LuaSourceContainer") or descendant:IsA("BillboardGui") or descendant:IsA("ProximityPrompt") or descendant:IsA("Sound") or descendant:IsA("ClickDetector") then
            descendant:Destroy()
        elseif descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            descendant.CastShadow = false
        end
    end

    local _, BoundingBox = clone:GetBoundingBox()
    local v4 = if p7 == "Y" then BoundingBox.Y else math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z)

    if v4 > 0 then
        clone:ScaleTo(clone:GetScale() * p5 / v4)
    end

    clone:PivotTo(Places.PARK)
    clone.Parent = p6

    return clone
end

local t8 = {
    Masts = true,
    Sails = true,
    Lanterns = true,
    Rigging = true
}

local function trimShip(p8, p9) -- line: 130
    -- upvalues: Places (copy), t8 (copy)
    local SHIP_CUT = Places.SHIP_CUT

    for _, descendant in ipairs(p8:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Parent then
            local Parent = descendant.Parent
            local v5

            while true do
                if Parent then
                    if Parent == p8 then
                        v5 = false
                        break
                    end

                    if t8[Parent.Name] then
                        v5 = true
                        break
                    end

                    Parent = Parent.Parent
                    continue
                end

                v5 = false
                break
            end

            if v5 then
                local v6 = p9:PointToObjectSpace(descendant.Position)

                if math.abs(v6.X) < 14 and v6.Y > 10 and v6.Z > SHIP_CUT[1] and v6.Z < SHIP_CUT[2] then
                    descendant:Destroy()
                end
            end
        end
    end
end

local function findWorld(p10) -- line: 152
    -- upvalues: WorldFolder (copy)
    local World = workspace:FindFirstChild("World")

    return WorldFolder.Prefab(p10) or World and World:FindFirstChild(p10)
end

local function build(p11, p12) -- line: 157
    -- upvalues: ReplicatedStorage (copy), ContentProvider (copy), SoundService (copy), Players (copy), Places (copy), WorldFolder (copy), t1 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), t7 (copy), cleanRig (copy), characterRig (copy), skinRig (copy), prop (copy), trimShip (copy)
    local Stage = p11.Sub.Stage
    local Folder = p12.Folder

    p12.SeaLevel = Stage.SeaLevel() or 15.55

    local v7 = false

    task.spawn(function() -- line: 163
        -- upvalues: v7 (ref), ContentProvider (copy), SoundService (copy), t7 (copy)
        local t9 = {}

        for _, v8 in ipairs(t7) do
            local v9 = SoundService:FindFirstChild(v8, true)

            if v9 then
                table.insert(t9, v9)
            end
        end

        local PreloadAsync = ContentProvider.PreloadAsync

        pcall(PreloadAsync, ContentProvider, t9)
        v7 = true
    end)

    p12.SoundsReady = function() -- line: 174
        -- upvalues: v7 (ref)
        return v7
    end

    p12.Cast = {}

    local n1 = 0

    for v10, v11 in pairs(t1) do
        n1 += 1
        task.spawn(function() -- line: 182
            -- upvalues: p12 (copy), Folder (copy), n1 (ref), v10 (copy), v11 (copy), Players (copy), Places (copy), cleanRig (copy), characterRig (copy), skinRig (copy)
            local ok, result = pcall(characterRig, v10)

            if not ok or not result then
                ok, result = pcall(skinRig, v10)
            end

            if not ok or not result then
                local CreateHumanoidModelFromUserIdAsync = Players.CreateHumanoidModelFromUserIdAsync

                ok, result = pcall(CreateHumanoidModelFromUserIdAsync, Players, v11)
            end

            if not ok or not result then
                local CreateHumanoidModelFromDescriptionAsync = Players.CreateHumanoidModelFromDescriptionAsync
                local HumanoidDescription = Instance.new("HumanoidDescription")
                local R15 = Enum.HumanoidRigType.R15

                ok, result = pcall(CreateHumanoidModelFromDescriptionAsync, Players, HumanoidDescription, R15)
            end

            if ok and result and Folder.Parent then
                result.Name = v10
                cleanRig(result)
                result:PivotTo(Places.PARK)
                result.Parent = Folder
                p12.Cast[v10] = result
            end

            n1 -= 1
        end)
    end

    local World = workspace:FindFirstChild("World")
    local v12 = WorldFolder.Prefab("World 1") or World and World:FindFirstChild("World 1")
    local FathomCove = v12 and v12:FindFirstChild("FathomCove")
    local NPC_Fathom = FathomCove and FathomCove:FindFirstChild("NPC_Fathom")

    if NPC_Fathom then
        local Captain_Hat = NPC_Fathom:FindFirstChild("Captain_Hat")

        if Captain_Hat then
            p12.HatSource = Captain_Hat:Clone()
        end

        local clone = NPC_Fathom:Clone()

        clone.Name = "Captain"
        cleanRig(clone)
        clone:PivotTo(Places.PARK)
        clone.Parent = Folder
        p12.Cast.Captain = clone
    else
        warn("[Cutscene] Update16: NPC_Fathom missing")
    end

    local Interactable = v12 and v12:FindFirstChild("Interactable")
    local ThanksgivingIsland = Interactable and Interactable:FindFirstChild("ThanksgivingIsland") or v12 and v12:FindFirstChild("ThanksgivingIsland", true)
    local v13 = ThanksgivingIsland and ThanksgivingIsland:FindFirstChild("NPC_Harvest", true)

    if v13 then
        local clone = v13:Clone()

        clone.Name = "Chef"
        cleanRig(clone)
        clone:PivotTo(Places.PARK)
        clone.Parent = Folder
        p12.Cast.Chef = clone
    else
        warn("[Cutscene] Update16: NPC_Harvest missing")
    end

    if FathomCove then
        p12.Cove = Stage.Build(FathomCove, Places.OFF_W1, Folder, function(p13) -- line: 237
            -- upvalues: t3 (copy)
            return not t3[p13.Name]
        end)
        p12.Cove.Name = "CoveSet"
        trimShip(p12.Cove, Places.SHIP + Places.OFF_W1)
    else
        warn("[Cutscene] Update16: FathomCove missing")
    end

    p12.CoveSea = Stage.Sea(Places.COVE_SEA + Places.OFF_W1, Folder)

    if ThanksgivingIsland then
        p12.Island = Stage.Build(ThanksgivingIsland, Places.OFF_W1, Folder, function(p14) -- line: 247
            -- upvalues: t4 (copy)
            return not t4[p14.Name]
        end)
        p12.Island.Name = "IslandSet"

        for _, descendant in ipairs(p12.Island:GetDescendants()) do
            if descendant:IsA("BillboardGui") then
                descendant:Destroy()
            end
        end
    else
        warn("[Cutscene] Update16: ThanksgivingIsland missing")
    end

    p12.IslandSea = Stage.Sea(Places.ISLAND_SEA + Places.OFF_W1, Folder)

    local Items = ReplicatedStorage.Prefabs.Items
    local v14 = Items:FindFirstChild("Fish") and Items.Fish:FindFirstChild("Thanksgiving")
    local Mutation = require(ReplicatedStorage.Shared.Modules.Items.Mutation)

    p12.Fish = {}

    for v15, v16 in pairs(t6) do
        local v17, v18

        if v14 then
            v18 = v14:FindFirstChild("Default") and v14.Default:FindFirstChild(v15)
            v17 = v14:FindFirstChild("Mutated") and v14.Mutated:FindFirstChild(v15)
        else
            v17 = v14
            v18 = v14
        end

        local t10 = {
            Raw = prop(v18, v16, Folder)
        }

        if v17 then
            local v19 = prop(v17, v16, Folder)

            if v19 then
                local Apply = Mutation.Apply

                if pcall(Apply, v19, "Roasted") then
                    t10.Roast = v19
                else
                    v19:Destroy()
                end
            end
        end

        if not t10.Raw then
            warn(string.format("[Cutscene] Update16: fish %s missing", v15))
        end

        p12.Fish[v15] = t10
    end

    local Eggs = Items:FindFirstChild("Eggs")

    p12.Egg = prop(Eggs and Eggs:FindFirstChild("Roast Turkey Egg"), 2.6, Folder, "Y")
    p12.Apple = prop(Eggs and Eggs:FindFirstChild("Caramel Apple Egg"), 2.6, Folder, "Y")

    local SunkenTokens = Items:FindFirstChild("SunkenTokens")

    p12.Token = prop(SunkenTokens and SunkenTokens:FindFirstChild("Sunken Token"), 1.4, Folder)

    local Chests = Items:FindFirstChild("Chests")

    p12.Loot = {}

    for _, v20 in ipairs(t5) do
        local v21 = if v20[1] == "Eggs" then Eggs else Chests
        local v22 = prop(v21 and v21:FindFirstChild(v20[2]), 1.7, Folder)

        if v22 then
            table.insert(p12.Loot, v22)
        end
    end

    local elapsed = os.clock()

    while n1 > 0 and os.clock() - elapsed < 12 do
        task.wait(0.1)
    end
end

return function(p15) -- line: 308
    -- upvalues: Places (copy), build (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = "Update16Set"
    Folder.Parent = workspace

    local t11 = {
        Off = Vector3.new(0, 0, 0),
        Folder = Folder,
        Park = Places.PARK,
        Places = Places
    }
    local t12 = {
        "Cove",
        "CoveSea",
        "Island",
        "IslandSea",
        "HatSource"
    }

    function t11.Show(p16, p17, p18) -- line: 319
        -- upvalues: Folder (copy)
        for _, v23 in ipairs(p18 or {}) do
            local v24 = p16[v23]

            if typeof(v24) == "Instance" then
                v24.Parent = nil
            end
        end

        for _, v25 in ipairs(p17) do
            local v26 = p16[v25]

            if typeof(v26) == "Instance" then
                v26.Parent = Folder
            end
        end
    end

    function t11.Destroy(p19) -- line: 333
        -- upvalues: Folder (copy), t12 (copy)
        Folder:Destroy()

        for _, v27 in ipairs(t12) do
            local v28 = p19[v27]

            if typeof(v28) == "Instance" then
                v28:Destroy()
            end
        end
    end

    local ok, result = pcall(build, p15, t11)

    if not ok then
        t11:Destroy()
        error(result, 0)
    end

    return t11
end
