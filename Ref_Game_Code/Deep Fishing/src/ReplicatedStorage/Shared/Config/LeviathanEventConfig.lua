-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local BossEventConfig = require(ReplicatedStorage.Shared.Config.BossEventConfig)
local t1 = {
    EventName = "Leviathan",
    FishName = "Crownbreaker Leviathan",
    PrefabFolder = "AdminAbuse",
    PrefabParent = "Models",
    Prefab = "CrownbreakerLeviathanModel",
    Scale = 4.5,
    DropPart = { "Stuff", "SpawnParts", "CrownbreakerSpawn" },
    Anchor = Vector3.new(-1249, 0, 88.5),
    Heading = Vector3.new(0, 0, -1),
    Path = {
        CenterOut = 600,
        Across = 400,
        Along = 300
    }
}

function t1.Entry() -- line: 26
    -- upvalues: BossEventConfig (copy), t1 (copy)
    return BossEventConfig.Events[t1.EventName]
end

function t1.IsActive() -- line: 30
    -- upvalues: BossEventConfig (copy), t1 (copy)
    return BossEventConfig.IsActive(t1.EventName)
end

function t1.Remaining() -- line: 34
    -- upvalues: BossEventConfig (copy), t1 (copy)
    return BossEventConfig.Remaining(t1.EventName)
end

function t1.ShownHere() -- line: 38
    -- upvalues: BossEventConfig (copy), t1 (copy)
    return BossEventConfig.DrawnHere(t1.EventName)
end

return t1
