-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local PrefabFolder = require(script.Parent.Parent.World.PrefabFolder)
local t1 = {
    Clear = function(p1) -- Clear | line: 9
        for _, descendant in ipairs(p1:GetDescendants()) do
            if descendant:GetAttribute("RodBodyVFX") then
                descendant:Destroy()
            end
        end
    end
}

function t1.Apply(p2, p3) -- line: 17
    -- upvalues: PrefabFolder (copy), t1 (copy)
    t1.Clear(p2)

    local RodBodyVFX = PrefabFolder.Get("RodBodyVFX")
    local v1 = RodBodyVFX and RodBodyVFX:FindFirstChild(p3 or "")

    if v1 then
        local Humanoid = p2:FindFirstChildOfClass("Humanoid")

        for _, child in ipairs(v1:GetChildren()) do
            local v2 = p2:FindFirstChild(child.Name, true)

            if v2 then
                if child:IsA("ParticleEmitter") and v2:IsA("BasePart") then
                    local clone = child:Clone()

                    clone:SetAttribute("RodBodyVFX", true)
                    clone.Parent = v2
                elseif child:IsA("Attachment") and v2:IsA("BasePart") then
                    local clone = child:Clone()

                    clone:SetAttribute("RodBodyVFX", true)

                    if Humanoid and v2 == Humanoid.RootPart and child.Position.Y < -v2.Size.Y * 0.5 then
                        local v3 = Humanoid.HipHeight + v2.Size.Y * 0.5

                        clone.Position = clone.Position + Vector3.new(0, 3 - v3 + 0.15, 0)
                    end

                    clone.Parent = v2
                elseif child:IsA("Attachment") and v2:IsA("Attachment") then
                    for _, child in ipairs(child:GetChildren()) do
                        local clone = child:Clone()

                        clone:SetAttribute("RodBodyVFX", true)
                        clone.Parent = v2
                    end
                end
            end
        end
    end
end

return t1
