-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}
local t2 = {}

local function load(p1) -- line: 5
    local _require = require
    local ok, result = pcall(_require, p1)

    if ok and type(result) == "table" then
        return result
    end

    warn(string.format("island_misc_load_failed: %s: %s", p1.Name, (tostring(result))))

    return nil
end

function t1.ModuleFor(p2, p3) -- line: 14
    -- upvalues: t2 (copy)
    if t2[p3] then
        return nil
    end

    local v1 = script:FindFirstChild(p3)

    if not (v1 and v1:IsA("ModuleScript")) then
        return nil
    end

    local _require = require
    local ok, result = pcall(_require, v1)

    if not ok or type(result) ~= "table" then
        warn(string.format("island_misc_load_failed: %s: %s", v1.Name, (tostring(result))))
        result = nil
    end

    if not result then
        local clone = v1:Clone()

        v1:Destroy()
        clone.Parent = script

        local _require = require
        local ok

        ok, result = pcall(_require, clone)

        if not ok or type(result) ~= "table" then
            warn(string.format("island_misc_load_failed: %s: %s", clone.Name, (tostring(result))))
            result = nil
        end
    end

    if result then
        if not getmetatable(result) then
            setmetatable(result, {
                __index = p2
            })
        end

        return result
    end

    t2[p3] = true

    return nil
end

function t1.Init(p4) -- line: 39
    p4.ActiveName = false
    p4:OnWorldReady(function(p5) -- line: 42
        -- upvalues: p4 (copy)
        if p4.ActiveName == p5.Name then
            return
        end

        local v2 = p4.ActiveName and p4:ModuleFor(p4.ActiveName)

        if v2 and rawget(v2, "Stop") then
            v2:Stop()
        end

        p4.ActiveName = p5.Name

        local v3 = p4:ModuleFor(p5.Name)

        if v3 and rawget(v3, "Start") then
            v3:Start(p5)
        end
    end)
end

return t1
