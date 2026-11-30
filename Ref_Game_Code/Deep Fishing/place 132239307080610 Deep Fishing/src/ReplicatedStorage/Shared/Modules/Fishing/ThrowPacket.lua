-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}
local t2 = {
    "landing",
    "swimAxis",
    "depth",
    "school",
    "sizes",
    "mutations",
    "specials",
    "golden",
    "patience",
    "ability",
    "abilityHooks",
    "boss",
    "throwId",
    "request",
    "start",
    "skip",
    "boat",
    "maxed",
    "firstLanding",
    "bounces",
    "obstacles",
    "arcDuration",
    "arcHeight",
    "arcImpact",
    "arcDestroy",
    "arcNormal",
    "arcSuper",
    "world",
    "surface",
    "diveDuration",
    "holdDuration",
    "returnDuration",
    "returnArcHeight",
    "pullUpDuration",
    "potionCap",
    "bait"
}
local t3 = {}

for v1, v2 in ipairs(t2) do
    t3[v2] = v1
end

assert(#t2 <= 50, "ThrowPacket: the field mask holds 50 keys")

local function has(p1, p2) -- line: 18
    return math.floor(p1 / 2 ^ p2) % 2 == 1
end

function t1.Pack(p3) -- line: 22
    -- upvalues: t2 (copy), t3 (copy)
    local v5

    for v6, v7 in pairs(p3) do
        if t3[v6] == nil then
            v5 = v5 or {}
            v5[v6] = v7
        end
    end

    local v8 = if v5 then 1 else 0
    local t4 = {
        0
    }

    if v5 then
        table.insert(t4, v5)
    end

    for v9, v10 in ipairs(t2) do
        local v11 = p3[v10]

        if v11 ~= nil then
            v8 += 2 ^ v9
            table.insert(t4, v11)
        end
    end

    t4[1] = v8

    return t4
end

function t1.Unpack(p4) -- line: 47
    -- upvalues: t2 (copy)
    local v12, t5, v13, v14

    if type(p4) == "table" then
        if type(p4[1]) == "number" then
            v12 = p4[1]
            t5 = {}
            v13 = math.floor(v12 / 1) % 2 == 1
            v14 = false
        else
            v14 = true
        end
    else
        v14 = true
    end

    if v14 then
        return nil
    end

    local v17

    if v13 then
        v17 = 1 + 1

        if type(p4[v17]) == "table" then
            for v19, v20 in pairs(p4[v17]) do
                t5[v19] = v20
            end
        end
    else
        v17 = 1
    end

    for v21, v22 in ipairs(t2) do
        if math.floor(v12 / 2 ^ v21) % 2 == 1 then
            v17 += 1
            t5[v22] = p4[v17]
        end
    end

    return t5
end

return t1
