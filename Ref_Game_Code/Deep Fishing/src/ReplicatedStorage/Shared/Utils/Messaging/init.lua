-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SafeRequire = require(ReplicatedStorage.Shared.Utils.Common.SafeRequire)
local t1 = {}

for _, child in pairs(script:GetChildren()) do
    if child:IsA("ModuleScript") then
        t1[child.Name] = SafeRequire(child)
    elseif child:IsA("Folder") then
        t1[child.Name] = {}

        for _, child2 in pairs(child:GetChildren()) do
            if child2:IsA("ModuleScript") then
                t1[child.Name][child2.Name] = SafeRequire(child2)
            end
        end
    end
end

return t1
