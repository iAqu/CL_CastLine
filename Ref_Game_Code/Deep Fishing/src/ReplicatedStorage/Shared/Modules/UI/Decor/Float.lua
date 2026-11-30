-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")

return function(p1) -- line: 8
    -- upvalues: RunService (copy)
    local Position, Rotation = p1.Position, p1.Rotation
    local v1 = math.random() * 3.141592653589793 * 2
    local connection = RunService.RenderStepped:Connect(function() -- line: 16
        -- upvalues: p1 (copy), Position (copy), Rotation (copy), v1 (copy)
        local v2 = os.clock() + v1

        p1.Position = Position + UDim2.fromScale(0, math.sin(v2 * 3.141592653589793 * 2 / 2.8) * 0.022)
        p1.Rotation = Rotation + math.sin(v2 * 3.141592653589793 * 2 / 4.3) * 1.5
    end)

    return function() -- line: 22
        -- upvalues: p1 (copy), Position (copy), Rotation (copy), connection (copy)
        connection:Disconnect()
        p1.Position = Position
        p1.Rotation = Rotation
    end
end
