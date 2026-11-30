-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

for _, child in pairs(script:GetChildren()) do
    if child:IsA("ModuleScript") then
        t1[child.Name] = require(child)
    end
end

return t1
