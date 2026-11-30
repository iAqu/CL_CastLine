-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PrefabFolder = require(script.Parent.Parent.World.PrefabFolder)
local EmitModule = require(ReplicatedStorage.Shared.Vendors.EmitModule)

return {
    Play = function(p1, p2) -- Play | line: 8
        -- upvalues: PrefabFolder (copy), EmitModule (copy)
        local HumanoidRootPart = p1 and p1:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart and p2 then
            local RodThrowVFX = PrefabFolder.Get("RodThrowVFX")
            local v1 = RodThrowVFX and RodThrowVFX:FindFirstChild(p2)

            if not v1 then
                return
            end

            if not EmitModule.setup then
                EmitModule.init()
            end

            local clone = v1:Clone()

            clone.Parent = HumanoidRootPart
            EmitModule.emit(clone).Finished:finally(function() -- line: 23
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end
    end
}
