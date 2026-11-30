-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    SubWorldModules = function(p1) -- SubWorldModules | line: 12
        local t1 = {}

        for _, child in ipairs(script:GetChildren()) do
            if child:IsA("ModuleScript") then
                local v1 = require(child)

                if type(v1) == "table" and rawget(v1, "World") ~= nil then
                    if not getmetatable(v1) then
                        setmetatable(v1, {
                            __index = p1
                        })
                    end

                    table.insert(t1, v1)
                end
            end
        end

        return t1
    end,
    IsEntrance = function(p2, p3) -- IsEntrance | line: 33
        for _, v2 in ipairs(p2:SubWorldModules()) do
            if rawget(v2, "Entrance") == p3.Name then
                return true
            end
        end

        return false
    end,
    Contains = function(p4, p5) -- Contains | line: 42
        for _, v3 in ipairs(p4:SubWorldModules()) do
            if rawget(v3, "Contains") and v3:Contains(p5) then
                return true
            end
        end

        return false
    end,
    Init = function(p6) -- Init | line: 51
        p6.ActiveWorld = false
        p6:OnWorldReady(function(p7) -- line: 54
            -- upvalues: p6 (copy)
            if p6.ActiveWorld == p7.Name then
                return
            end

            p6.ActiveWorld = p7.Name

            for _, v4 in ipairs(p6:SubWorldModules()) do
                if rawget(v4, "World") == p7.Name or rawget(v4, "Parent") == p7.Name then
                    v4:Start(p7)
                elseif rawget(v4, "Stop") then
                    v4:Stop()
                end
            end
        end)
    end
}
