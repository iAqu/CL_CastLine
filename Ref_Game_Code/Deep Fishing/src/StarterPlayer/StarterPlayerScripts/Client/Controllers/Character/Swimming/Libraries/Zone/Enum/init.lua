-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t2 = {}
local t1 = {
    enums = t2,
    createEnum = function(p1, p2) -- createEnum | line: 20
        -- upvalues: t2 (copy)
        assert(typeof(p1) == "string", "bad argument #1 - enums must be created using a string name!")
        assert(typeof(p2) == "table", "bad argument #2 - enums must be created using a table!")
        assert(not t2[p1], ("enum '%s' already exists!"):format(p1))

        local t3 = {}
        local t4 = {}
        local t5 = {}
        local t6 = {}
        local t7 = {
            getName = function(p3) -- getName | line: 30
                -- upvalues: p2 (copy), t5 (copy), t6 (copy)
                local v4 = tostring(p3)
                local v5 = t5[v4] or t6[v4]

                if v5 then
                    return p2[v5][1]
                end
            end,
            getValue = function(p4) -- getValue | line: 40
                -- upvalues: p2 (copy), t4 (copy), t6 (copy)
                local v6 = tostring(p4)
                local v7 = t4[v6] or t6[v6]

                if v7 then
                    return p2[v7][2]
                end
            end,
            getProperty = function(p5) -- getProperty | line: 50
                -- upvalues: p2 (copy), t4 (copy), t5 (copy)
                local v8 = tostring(p5)
                local v9 = t4[v8] or t5[v8]

                if v9 then
                    return p2[v9][3]
                end
            end
        }

        for v10, v11 in pairs(p2) do
            assert(typeof(v11) == "table", ("bad argument #2.%s - details must only be comprised of tables!"):format(v10))

            local v13 = v11[1]

            assert(typeof(v13) == "string", ("bad argument #2.%s.1 - detail name must be a string!"):format(v10))
            assert(typeof(not t4[v13]), ("bad argument #2.%s.1 - the detail name '%s' already exists!"):format(v10, v13))
            assert(typeof(not t7[v13]), ("bad argument #2.%s.1 - that name is reserved."):format(v10, v13))
            t4[tostring(v13)] = v10

            local v19 = v11[2]
            local v20 = tostring(v19)

            assert(typeof(not t5[v20]), ("bad argument #2.%s.2 - the detail value '%s' already exists!"):format(v10, v20))
            t5[v20] = v10

            local v23 = v11[3]

            if v23 then
                assert(typeof(not t6[v23]), ("bad argument #2.%s.3 - the detail property '%s' already exists!"):format(v10, (tostring(v23))))
                t6[tostring(v23)] = v10
            end

            t3[v13] = v19
            setmetatable(t3, {
                __index = function(_, p7) -- __index | line: 80
                    -- upvalues: t7 (copy)
                    return t7[p7]
                end
            })
        end

        t2[p1] = t3

        return t3
    end,
    getEnums = function() -- getEnums | line: 90
        -- upvalues: t2 (copy)
        return t2
    end
}
local createEnum = t1.createEnum

for _, child in pairs(script:GetChildren()) do
    if child:IsA("ModuleScript") then
        local v27 = require(child)

        createEnum(child.Name, v27)
    end
end

return t1
