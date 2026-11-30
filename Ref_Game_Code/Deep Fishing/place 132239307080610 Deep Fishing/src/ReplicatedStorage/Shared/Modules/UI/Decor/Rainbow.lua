-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local t1 = {
    Color3.fromRGB(255, 50, 50),
    Color3.fromRGB(255, 150, 0),
    Color3.fromRGB(255, 255, 0),
    Color3.fromRGB(0, 255, 100),
    Color3.fromRGB(0, 200, 255),
    Color3.fromRGB(80, 100, 255),
    Color3.fromRGB(180, 50, 255),
    Color3.fromRGB(255, 50, 150)
}

return function(p1) -- line: 17
    -- upvalues: RunService (copy), t1 (copy)
    local v1 = #t1
    local n1 = 0

    p1.Rotation = -120

    local connection = RunService.RenderStepped:Connect(function(p2) -- line: 23
        -- upvalues: p1 (copy), v1 (copy), n1 (ref), t1 (copy)
        n1 = (n1 + p2 / 3) % 1

        local v4 = math.floor(n1 * v1)
        local v5 = n1 * v1 % 1
        local v6 = table.create(v1 + 1)

        for i = 0, v1 do
            local v7 = (i + v4) % v1 + 1
            local v8 = v7 % v1 + 1
            local v9 = t1[v7]:Lerp(t1[v8], v5)

            table.insert(v6, ColorSequenceKeypoint.new(i / v1, v9))
        end

        p1.Color = ColorSequence.new(v6)
    end)

    return function() -- line: 40
        -- upvalues: connection (copy)
        connection:Disconnect()
    end
end
