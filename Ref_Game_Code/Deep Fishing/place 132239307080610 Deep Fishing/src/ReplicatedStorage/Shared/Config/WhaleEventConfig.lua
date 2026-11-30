-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local BossEventConfig = require(ReplicatedStorage.Shared.Config.BossEventConfig)
local PetConfig = require(ReplicatedStorage.Shared.Config.PetConfig)
local Time = require(ReplicatedStorage.Shared.Modules.Time)
local t1 = {
    EventName = "EggDrop",
    FishName = "Blossomisle Whale",
    Eggs = {
        {
            Item = "Default Egg",
            OneIn = 20
        },
        {
            Item = "Forest Egg",
            OneIn = 32
        },
        {
            Item = "Safari Egg",
            OneIn = 40
        },
        {
            Item = "Wild Egg",
            OneIn = 60
        },
        {
            Item = "Primal Egg",
            OneIn = 80
        },
        {
            Item = "Jungle Egg",
            OneIn = 100
        }
    }
}

function t1.Entry() -- line: 23
    -- upvalues: BossEventConfig (copy), t1 (copy)
    return BossEventConfig.Events[t1.EventName]
end

function t1.LeadSeconds() -- line: 27
    -- upvalues: t1 (copy)
    local v1 = t1.Entry()

    return v1 and v1.LeadSeconds or 0
end

function t1.StartedAt(p1) -- line: 32
    -- upvalues: BossEventConfig (copy), t1 (copy)
    return BossEventConfig.StartedAt(t1.EventName, p1)
end

function t1.IsActive(p2) -- line: 36
    -- upvalues: BossEventConfig (copy), t1 (copy)
    return BossEventConfig.IsActive(t1.EventName, p2)
end

function t1.ShownHere() -- line: 40
    -- upvalues: BossEventConfig (copy), t1 (copy)
    return BossEventConfig.DrawnHere(t1.EventName)
end

function t1.EggsOpen(p3) -- line: 44
    -- upvalues: Time (copy), t1 (copy)
    p3 = p3 or Time.Now()

    if not t1.IsActive(p3) then
        return false
    end

    local v3 = t1.StartedAt(p3)

    if v3 == nil then
        return true
    end

    return v3 + t1.LeadSeconds() <= p3
end

function t1.EggWindowEnd(p4) -- line: 53
    -- upvalues: BossEventConfig (copy), Time (copy), t1 (copy)
    p4 = p4 or Time.Now()

    if t1.EggsOpen(p4) then
        return BossEventConfig.EndsAt(t1.EventName, p4)
    end

    return nil
end

function t1.EndsAt(p5) -- line: 61
    -- upvalues: BossEventConfig (copy), t1 (copy)
    return BossEventConfig.EndsAt(t1.EventName, p5)
end

function t1.RunEndsAt(p6) -- line: 65
    -- upvalues: BossEventConfig (copy), t1 (copy)
    return BossEventConfig.RunEndsAt(t1.EventName, p6)
end

function t1.Stays(p7) -- line: 69
    -- upvalues: BossEventConfig (copy), t1 (copy)
    return BossEventConfig.Stays(t1.EventName, p7)
end

function t1.Staying(p8) -- line: 73
    -- upvalues: BossEventConfig (copy), t1 (copy)
    return BossEventConfig.Staying(t1.EventName, p8)
end

function t1.OneIn(p9) -- line: 77
    -- upvalues: t1 (copy)
    for _, v5 in ipairs(t1.Eggs) do
        if v5.Item == p9 then
            return v5.OneIn
        end
    end

    return nil
end

function t1.WorldEggs(p10) -- line: 86
    -- upvalues: PetConfig (copy), t1 (copy)
    if p10 == nil then
        return t1.Eggs
    end

    local t2 = {}

    for _, v6 in ipairs(t1.Eggs) do
        local v7 = PetConfig.EggOfItem(v6.Item)

        if v7 and v7.World == p10 then
            table.insert(t2, v6)
        end
    end

    return t2
end

function t1.RollEgg(p11, p12, p13) -- line: 100
    -- upvalues: t1 (copy)
    local v8 = (p11 or math.random)()

    for _, v9 in ipairs(t1.WorldEggs(p12)) do
        local v10 = (p13 or 1) / v9.OneIn

        if v8 < v10 then
            return v9.Item
        end

        v8 -= v10
    end

    return nil
end

return t1
