-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SafeRequire = require(ReplicatedStorage.Shared.Utils.Common.SafeRequire)
local t1 = {}

for _, child in pairs(script:GetChildren()) do
    if child:IsA("ModuleScript") then
        local v1 = SafeRequire(child)

        if v1 then
            t1[child.Name] = v1
        end
    else
        t1[child.Name] = child
    end
end

return t1
