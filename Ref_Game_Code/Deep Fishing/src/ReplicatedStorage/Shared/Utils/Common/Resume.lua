-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Time = require(ReplicatedStorage.Shared.Modules.Time)

return function(p1) -- line: 7
    -- upvalues: Time (copy)
    local v1 = type(p1) == "table" and p1.TeleportData

    return if type(v1) == "table" and type(v1.At) == "number" then if not (Time.Now() - v1.At > 600) then v1 else nil else nil
end
