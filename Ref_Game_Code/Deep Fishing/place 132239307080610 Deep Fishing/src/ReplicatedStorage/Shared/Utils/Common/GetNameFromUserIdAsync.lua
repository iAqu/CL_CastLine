-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local t1 = {}
local n1 = 0

return function(p1) -- line: 9
    -- upvalues: Players (copy), t1 (copy), n1 (ref)
    local v1 = t1[p1]

    if type(v1) == "string" then
        return v1
    end

    if not (v1 and os.clock() - v1 < 60) then
        local GetNameFromUserIdAsync = Players.GetNameFromUserIdAsync
        local ok, result = pcall(GetNameFromUserIdAsync, Players, p1)

        if t1[p1] == nil then
            if n1 >= 1000 then
                table.clear(t1)
                n1 = 0
            end

            n1 += 1
        end

        if ok then
            t1[p1] = result

            return result
        end

        t1[p1] = os.clock()
    end

    return nil
end
