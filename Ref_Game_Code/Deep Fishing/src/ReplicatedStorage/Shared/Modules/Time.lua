-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Math = require(ReplicatedStorage.Shared.Modules.Math)
local t1 = {
    Exact = function() -- Exact | line: 12
        local ServerTimeNow = workspace:GetServerTimeNow()

        if ServerTimeNow < 1E+09 then
            return DateTime.now().UnixTimestampMillis / 1000
        end

        return ServerTimeNow
    end
}

function t1.Now(p1) -- line: 20
    -- upvalues: Math (copy), t1 (copy)
    local v1 = t1.Exact()

    if not p1 then
        return (Math.Round(v1, 0))
    end

    return math.round(v1 * 100) / 100
end

return t1
