-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")

return function(p1, p2) -- line: 5
    -- upvalues: RunService (copy)
    local v1 = p2 or 15
    local connection = RunService.RenderStepped:Connect(function(p3) -- line: 8
        -- upvalues: p1 (copy), v1 (copy)
        p1.Rotation += v1 * p3
    end)

    return function() -- line: 12
        -- upvalues: connection (copy)
        connection:Disconnect()
    end
end
