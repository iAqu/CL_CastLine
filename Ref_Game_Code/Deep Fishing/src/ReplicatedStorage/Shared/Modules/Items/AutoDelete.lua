-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local AutoDeleteConfig = require(ReplicatedStorage.Shared.Config.AutoDeleteConfig)
local MutationConfig = require(ReplicatedStorage.Shared.Config.MutationConfig)
local Lock = require(ReplicatedStorage.Shared.Modules.Items.Lock)
local t1 = {}

function t1.MutationKey(p1) -- line: 27
    -- upvalues: AutoDeleteConfig (copy)
    if p1 ~= nil and p1 ~= "" and p1 ~= false then
        return p1
    end

    return AutoDeleteConfig.NONE_KEY
end

local t2 = {}
local t3 = {}

local function buildLadder() -- line: 37
    -- upvalues: AutoDeleteConfig (copy), t1 (copy), t2 (ref), t3 (copy)
    if #t2 > 0 then
        return
    end

    t2 = { AutoDeleteConfig.NONE_KEY }

    for _, v1 in ipairs(t1.MutationKeys()) do
        table.insert(t2, v1)
    end

    for v2, v3 in ipairs(t2) do
        t3[v3] = v2
    end

    t3[AutoDeleteConfig.KEEP_NOTHING] = #t2 + 1
end

function t1.Ladder() -- line: 52
    -- upvalues: t2 (ref), buildLadder (copy)
    buildLadder()

    return t2
end

function t1.IsKeepFrom(p2) -- line: 59
    -- upvalues: AutoDeleteConfig (copy), t3 (copy), buildLadder (copy)
    buildLadder()

    if type(p2) ~= "string" or p2 == AutoDeleteConfig.NONE_KEY then
        return false
    end

    return t3[p2] ~= nil
end

function t1.KeepFrom(p3, p4) -- line: 68
    -- upvalues: AutoDeleteConfig (copy), t1 (copy), t2 (ref), buildLadder (copy)
    buildLadder()

    local v4 = type(p3) == "table"
    local v5 = if v4 then type(p3.KeepFrom) == "table" else nil
    local v6 = if not v4 or not v5 then nil else p3.KeepFrom[p4]

    if t1.IsKeepFrom(v6) then
        return v6
    end

    local v7 = type(p3) == "table"
    local v8 = if v7 then type(p3.Mutations) == "table" else nil
    local v9 = if not v7 or not v8 then {} else p3.Mutations

    for i = 2, #t2 do
        if v9[t2[i]] ~= true then
            return t2[i]
        end
    end

    return AutoDeleteConfig.KEEP_NOTHING
end

function t1.Matches(p5, p6, p7) -- line: 88
    -- upvalues: t1 (copy), t3 (copy), buildLadder (copy)
    if type(p5) ~= "table" or not p5.Enabled then
        return false
    end

    if type(p5.Rarities) == "table" and p6 and p5.Rarities[p6] then
        buildLadder()

        local v10 = t3[t1.MutationKey(p7)]

        if v10 then
            return v10 < t3[t1.KeepFrom(p5, p6)]
        end
    end

    return false
end

t1.ShouldDelete = t1.Matches

function t1.WouldSell(p8, p9, p10) -- line: 117
    -- upvalues: Lock (copy), t1 (copy)
    if type(p8) ~= "table" or type(p8.Gamepasses) ~= "table" or p8.Gamepasses["Auto Sell"] ~= true or Lock.ShouldAutoLock(p8.AutoLock, p9) then
        return false
    end

    return t1.Matches(p8.AutoSell, p9, p10)
end

function t1.MutationKeys() -- line: 137
    -- upvalues: MutationConfig (copy)
    local t5 = {}

    for v11 in pairs(MutationConfig.Mutations) do
        table.insert(t5, v11)
    end

    table.sort(t5, function(p11, p12) -- line: 142
        -- upvalues: MutationConfig (copy)
        local v12 = MutationConfig.Mutations[p11].SellMultiplier or 0
        local v13 = MutationConfig.Mutations[p12].SellMultiplier or 0

        if v12 == v13 then
            return p11 < p12
        end

        return v12 < v13
    end)

    return t5
end

function t1.IsRarity(p13) -- line: 153
    -- upvalues: AutoDeleteConfig (copy)
    if type(p13) == "string" then
        return table.find(AutoDeleteConfig.Rarities, p13) ~= nil
    end

    return false
end

function t1.IsMutation(p14) -- line: 157
    -- upvalues: AutoDeleteConfig (copy), MutationConfig (copy)
    if type(p14) ~= "string" then
        return false
    end

    if p14 == AutoDeleteConfig.NONE_KEY then
        return true
    end

    return MutationConfig.Mutations[p14] ~= nil
end

function t1.Verify(p15) -- line: 168
    -- upvalues: t1 (copy)
    for v14 in pairs(p15) do
        if not t1.IsRarity(v14) then
            warn(string.format("AutoDelete: rarity %q exists in Content.Fish.RarityDepth but is missing from Config.AutoDeleteConfig.Rarities -- it cannot be auto-deleted", v14))
        end
    end
end

return t1
