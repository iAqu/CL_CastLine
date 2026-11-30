-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Lighting = game:GetService("Lighting")
local Atmosphere = script:WaitForChild("Atmosphere")
local Sky = script:WaitForChild("Sky")
local t1 = {
    Enabled = false
}
local t2 = {}

function t1.Add(p1) -- line: 14
    -- upvalues: Lighting (copy), Atmosphere (copy), Sky (copy), t2 (copy)
    if p1.Enabled then
        return
    end

    p1.Enabled = true

    for _, child in Lighting:GetChildren() do
        if child:IsA("Sky") then
            table.insert(t2, child)
            child.Parent = script
        end
    end

    Atmosphere.Parent = Lighting
    Sky.Parent = Lighting
end

function t1.Remove(p2) -- line: 29
    -- upvalues: Lighting (copy), Atmosphere (copy), Sky (copy), t2 (copy)
    if p2.Enabled then
        p2.Enabled = false
        Atmosphere.Parent = script
        Sky.Parent = script

        for _, v1 in t2 do
            if v1.Parent == script then
                v1.Parent = Lighting
            end
        end

        table.clear(t2)
    end
end

return t1
