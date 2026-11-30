-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Submodule = function(p1, p2) -- Submodule | line: 3
        if not p2:IsA("ModuleScript") then
            return nil
        end

        local v1 = require(p2)

        if not getmetatable(v1) then
            setmetatable(v1, {
                __index = p1
            })
        end

        return v1
    end,
    Start = function(p3, p4) -- Start | line: 14
        for _, child in ipairs(script:GetChildren()) do
            local v2 = p3:Submodule(child)

            if v2 and rawget(v2, "Start") then
                v2:Start(p4)
            end
        end
    end,
    Stop = function(p5) -- Stop | line: 23
        for _, child in ipairs(script:GetChildren()) do
            local v3 = p5:Submodule(child)

            if v3 and rawget(v3, "Stop") then
                v3:Stop()
            end
        end
    end
}
