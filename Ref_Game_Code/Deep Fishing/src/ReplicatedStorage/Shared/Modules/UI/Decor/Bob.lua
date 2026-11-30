-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")

return function(p1) -- line: 6
    -- upvalues: RunService (copy)
    local Position = p1.Position
    local n1 = 0
    local connection = RunService.RenderStepped:Connect(function(p2) -- line: 10
        -- upvalues: p1 (copy), Position (copy), n1 (ref)
        n1 += p2

        local v2 = math.sin(n1 * 3.141592653589793 * 2 * 0.2) * 6

        p1.Position = Position + UDim2.fromOffset(0, v2)
    end)

    return function() -- line: 16
        -- upvalues: p1 (copy), Position (copy), connection (copy)
        connection:Disconnect()
        p1.Position = Position
    end
end
