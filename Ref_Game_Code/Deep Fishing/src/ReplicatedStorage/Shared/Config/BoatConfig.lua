-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Folder = "Boats",
    Default = "Bass Boat",
    SpawnFolder = "BoatSpawns",
    SpawnFreeRadius = 4,
    SpawnAnchor = "NPC_Boat",
    SpawnRange = 20,
    SpawnCooldown = 2,
    SitRange = 14,
    SeatPromptDistance = 8,
    EmptyDespawn = 60,
    FuelSyncInterval = 1,
    OccupancyInterval = 0.5,
    StoppedSpeed = 1,
    StopWindow = 0.5,
    StopDistance = 1,
    DeckProbe = 6,
    SpeedWindowMin = 0.5,
    SpeedWindow = 1.5,
    LagAllowance = 0.3,
    SpeedTolerance = 1.25,
    PositionSlack = 6,
    ReachSlack = 25,
    WaterlineTolerance = 5,
    SeaCheckInterval = 0.25,
    HoldTime = 1,
    StrikeLimit = 3,
    ChargeLockTimeout = 6,
    Handling = {
        ["Bass Boat"] = {
            ReverseSpeed = 8,
            Acceleration = 20,
            Braking = 50,
            Friction = 15,
            TurnSpeed = 0.6,
            TurnSmoothing = 4,
            LeanDegrees = 6
        }
    }
}

function t1.HandlingFor(p1) -- line: 61
    -- upvalues: t1 (copy)
    return p1 and t1.Handling[p1] or t1.Handling[t1.Default]
end

function t1.Shipyards(p2) -- line: 65
    -- upvalues: t1 (copy)
    local t2 = { p2:FindFirstChild("Interactable") }

    for _, child in ipairs(p2:GetChildren()) do
        local Interactable = child:FindFirstChild("Interactable")

        if Interactable then
            table.insert(t2, Interactable)
        end
    end

    local t3 = {}

    for _, v1 in ipairs(t2) do
        local v2 = v1:FindFirstChild(t1.SpawnAnchor)
        local v3 = v1:FindFirstChild(t1.SpawnFolder)

        if v2 and v2:IsA("Model") and v3 then
            table.insert(t3, {
                Npc = v2,
                Spawns = v3
            })
        end
    end

    return t3
end

function t1.Landings(p3) -- line: 86
    local t5 = {}

    for _, child in ipairs(p3:GetChildren()) do
        local BoatLanding = child:FindFirstChild("BoatLanding")

        if BoatLanding and BoatLanding:IsA("BasePart") then
            table.insert(t5, BoatLanding)
        end
    end

    return t5
end

return t1
