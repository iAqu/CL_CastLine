-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local WindLines = require(script.WindLines)
local WindShake = require(script.WindShake)

WindLines:Init({
    Direction = Vector3.new(0, 0, 1),
    Speed = 10,
    Lifetime = 3,
    SpawnRate = 8
})
WindShake:SetDefaultSettings({
    WindSpeed = 10,
    WindDirection = Vector3.new(0, 0, 1),
    WindPower = 0.3
})
WindShake:Init({
    MatchWorkspaceWind = true
})
