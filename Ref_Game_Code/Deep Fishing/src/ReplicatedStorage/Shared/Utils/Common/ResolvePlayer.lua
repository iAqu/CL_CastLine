-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

return function(p1) -- line: 5
    -- upvalues: Players (copy), RunService (copy)
    p1 = p1 or (if RunService:IsClient() then Players.LocalPlayer else p1)
    assert(p1, "Player is nil")

    return p1
end
