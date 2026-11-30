-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Time = require(ReplicatedStorage.Shared.Modules.Time)
local t1 = {
    DefaultMultiplier = 2,
    MaxMultiplier = 10,
    RollEverySeconds = 1800,
    Scheduled = {
        Secret = {
            Chance = 6,
            Multiplier = 3,
            DurationSeconds = 300,
            DisplayName = "Secret Tide",
            Color = "#FFC800"
        },
        Exotic = {
            Chance = 3,
            Multiplier = 3,
            DurationSeconds = 300,
            DisplayName = "Exotic Swirl",
            Color = "#B366FF"
        }
    }
}
local t2 = {}

for v1 in pairs(t1.Scheduled) do
    table.insert(t2, v1)
end

table.sort(t2)

local t3 = {}

local function drawAt(p1) -- line: 79
    -- upvalues: t1 (copy), t2 (copy), t3 (copy)
    local v2 = t3[p1]

    if v2 then
        return v2
    end

    local v3 = Random.new(p1 + 7331)
    local t4 = {}
    local n1 = 0

    for _, v4 in ipairs(t2) do
        local v5 = t1.Scheduled[v4]

        if v3:NextInteger(1, 100) <= v5.Chance then
            table.insert(t4, v4)
            n1 += v5.Chance
        end
    end

    local t5 = {}

    if #t4 == 1 then
        t5[t4[1]] = p1 + t1.Scheduled[t4[1]].DurationSeconds
    elseif #t4 > 1 then
        local v6 = v3:NextInteger(1, n1)
        local n2 = 0

        for _, v7 in ipairs(t4) do
            n2 += t1.Scheduled[v7].Chance

            if v6 <= n2 then
                t5[v7] = p1 + t1.Scheduled[v7].DurationSeconds
                break
            end
        end
    end

    for v8 in pairs(t3) do
        if v8 < p1 - t1.RollEverySeconds * 2 then
            t3[v8] = nil
        end
    end

    t3[p1] = t5

    return t5
end

function t1.ScheduledAt(p2) -- line: 129
    -- upvalues: t1 (copy), drawAt (copy)
    local RollEverySeconds = t1.RollEverySeconds
    local n3 = 0

    for _, v9 in pairs(t1.Scheduled) do
        n3 = math.max(n3, v9.DurationSeconds)
    end

    local v12 = math.max(math.ceil(n3 / RollEverySeconds), 1)

    if (tonumber(workspace:GetAttribute("ServerLuck")) or 1) >= 4 then
        return {}
    end

    local t6 = {}

    for i = v12 - 1, 0, -1 do
        local v14 = math.floor(p2 / RollEverySeconds) * RollEverySeconds - i * RollEverySeconds

        for v15, v16 in pairs((drawAt(v14))) do
            if p2 < v16 then
                t6[v15] = {
                    Multiplier = t1.Scheduled[v15].Multiplier,
                    ExpiresAt = v16
                }
            end
        end
    end

    return t6
end

function t1.MultiplierAttribute(p3) -- line: 156
    return "RarityBoost_" .. p3
end

function t1.EndAttribute(p4) -- line: 160
    return "RarityBoostEnd_" .. p4
end

function t1.MultiplierFor(p5) -- line: 164
    -- upvalues: Time (copy), t1 (copy)
    if type(p5) ~= "string" then
        return 1
    end

    local v17 = Time.Now()
    local v18 = tonumber(workspace:GetAttribute(t1.MultiplierAttribute(p5)))
    local v19 = tonumber(workspace:GetAttribute(t1.EndAttribute(p5)))

    if not (v18 and v19 and v18 > 1 and v17 < v19) then
        v18 = 1
    end

    local v20 = t1.ScheduledAt(v17)[p5]

    return (math.max(v18, v20 and v20.Multiplier or 1))
end

function t1.Snapshot() -- line: 184
    -- upvalues: Time (copy), t1 (copy)
    local v21 = Time.Now()
    local Attributes = workspace:GetAttributes()
    local t7 = {}

    for v22, v23 in pairs(Attributes) do
        local v24 = string.match(v22, "^RarityBoost_(.+)$")
        local v25 = v24 and tonumber(v23)

        if v25 and v25 > 1 then
            local v27 = tonumber(Attributes["RarityBoostEnd_" .. v24])

            if v27 and v21 < v27 then
                t7[v24] = v25
            end
        end
    end

    for v28, v29 in pairs(t1.ScheduledAt(v21)) do
        t7[v28] = math.max(t7[v28] or 1, v29.Multiplier)
    end

    return t7
end

function t1.Remaining(p6) -- line: 204
    -- upvalues: Time (copy), t1 (copy)
    local v31 = Time.Now()
    local v32 = tonumber(workspace:GetAttribute(t1.EndAttribute(p6))) or 0
    local v33 = t1.ScheduledAt(v31)[p6]

    if v33 then
        v32 = math.max(v32, v33.ExpiresAt)
    end

    return (math.max(v32 - v31, 0))
end

function t1.Open(p7, p8, p9) -- line: 214
    -- upvalues: t1 (copy)
    workspace:SetAttribute(t1.MultiplierAttribute(p7), (math.clamp(p8, 1, t1.MaxMultiplier)))
    workspace:SetAttribute(t1.EndAttribute(p7), p9)
end

function t1.Close(p10) -- line: 222
    -- upvalues: t1 (copy)
    workspace:SetAttribute(t1.MultiplierAttribute(p10), nil)
    workspace:SetAttribute(t1.EndAttribute(p10), nil)
end

return t1
