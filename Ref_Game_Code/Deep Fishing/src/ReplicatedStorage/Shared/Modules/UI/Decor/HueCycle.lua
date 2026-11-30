-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")

return function(p1) -- line: 7
    -- upvalues: RunService (copy)
    local n1 = 0
    local connection = RunService.RenderStepped:Connect(function(p2) -- line: 10
        -- upvalues: p1 (copy), n1 (ref)
        n1 = (n1 + p2 / 5) % 1
        p1.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromHSV(n1, 1, 1)),
            ColorSequenceKeypoint.new(0.5, Color3.fromHSV((n1 + 0.2) % 1, 1, 1)),
            ColorSequenceKeypoint.new(1, Color3.fromHSV((n1 + 0.4) % 1, 1, 1))
        })
    end)

    return function() -- line: 20
        -- upvalues: connection (copy)
        connection:Disconnect()
    end
end
