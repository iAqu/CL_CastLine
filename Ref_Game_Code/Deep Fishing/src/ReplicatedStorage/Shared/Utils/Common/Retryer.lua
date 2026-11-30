-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local function WAIT(p1) -- line: 2
    local elapsed = os.clock()
    local v1 = elapsed + (p1 or 1)
    local elapsed2

    repeat
        math.sqrt(5)
        elapsed2 = os.clock()
    until v1 <= elapsed2

    return elapsed2 - elapsed
end

local v2 = if task then task.wait elseif wait then wait else WAIT

local function retry_with_delay(p2, p3, p4, ...) -- line: 18
    -- upvalues: v2 (copy)
    local t1 = { pcall(p4, ...) }
    local v3 = t1[1]

    if not t1[1] then
        v2(p2)

        local n1 = 1

        repeat
            t1 = { pcall(p4, ...) }
            v3 = t1[1]
            n1 += 1
            v2(p2)
        until t1[1] or n1 == p3
    end

    return v3, unpack(t1, 2)
end

local function retry(_, p6, p7, ...) -- line: 36
    local t2 = { pcall(p7, ...) }
    local v4 = t2[1]

    if not v4 then
        local n2 = 1

        repeat
            t2 = { pcall(p7, ...) }
            v4 = t2[1]
            n2 += 1
        until v4 or n2 == p6
    end

    return v4, unpack(t2, 2)
end

local function infretry_with_delay(p8, p9, ...) -- line: 52
    -- upvalues: v2 (copy)
    local t3 = { pcall(p9, ...) }

    if not t3[1] then
        v2(p8)

        repeat
            t3 = { pcall(p9, ...) }

            local v5 = t3[1]

            v2(p8)
        until v5
    end

    return unpack(t3, 2)
end

local function infretry(p10, ...) -- line: 68
    -- upvalues: v2 (copy)
    local t4 = { pcall(p10, ...) }

    if not t4[1] then
        v2()

        repeat
            t4 = { pcall(p10, ...) }

            local v6 = t4[1]

            v2()
        until v6
    end

    return unpack(t4, 2)
end

local t5 = {
    __call = retry
}

t5.__index = t5

local t6 = {
    infdelay = infretry_with_delay,
    delay = retry_with_delay,
    inf = infretry
}

return (table.freeze((setmetatable(t6, table.freeze(t5)))))
